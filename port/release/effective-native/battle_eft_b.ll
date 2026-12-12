; ModuleID = '/tmp/bt3-base-armadura-rayos-20261209/port/build/gen/src/src/battle/eft_b.c'
source_filename = "/tmp/bt3-base-armadura-rayos-20261209/port/build/gen/src/src/battle/eft_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.EftBubbleBone = type { i32, i32 }
%struct.Vec4 = type { float, float, float, float }
%struct.EftStageScroll = type { [8 x i8], %struct.EftBTexSet, [144 x i8], float, float, float, float, float, float, float, float, i32, [12 x i8] }
%struct.EftBTexSet = type { [32 x %struct.EftBTex], i32, i32 }
%struct.EftBTex = type { i64, i32, i32 }
%struct.SsProfile = type { i32, i32, i32, i32, i32 }
%struct.Mtx44 = type { [4 x [4 x float]] }
%struct.EftBIVec = type { i32, i32, i32, i32 }
%struct.OtSlot = type { [2 x %struct.OtEntry] }
%struct.OtEntry = type { i32, i32 }
%struct.EftBVert = type { %struct.Vec4, %struct.Vec4, %struct.Vec4 }
%struct.EftBubbleChr = type { i32, i32, float, i8 }
%struct.EftBView = type { %struct.Mtx44, %struct.Mtx44, [192 x i8], %struct.Mtx44, [160 x i8], %struct.Vec4, float, float, [40 x i8], %struct.Vec4, [32 x i8] }
%struct.EftGeyserParam = type { %struct.Vec4, %struct.Vec4, %struct.Vec4, %struct.Vec4, float, float, float, float, float, float, i32, i32, i32, [12 x i8] }
%struct.EftGeyserRec = type { float, float, float, float, float, float, i16, i16, i16, i8, i8, i8, i8, [14 x i8] }

@gBtlCamView = external local_unnamed_addr global i32, align 4
@gOtCur = external local_unnamed_addr global i32, align 4
@gOtZ = external local_unnamed_addr global i32, align 4
@gEftBubble = external local_unnamed_addr global i32, align 4
@__const.EftBubble_EmitBody.bones = private unnamed_addr constant [20 x %struct.EftBubbleBone] [%struct.EftBubbleBone { i32 11, i32 10 }, %struct.EftBubbleBone { i32 10, i32 9 }, %struct.EftBubbleBone { i32 9, i32 8 }, %struct.EftBubbleBone { i32 8, i32 -1 }, %struct.EftBubbleBone { i32 15, i32 14 }, %struct.EftBubbleBone { i32 14, i32 13 }, %struct.EftBubbleBone { i32 13, i32 12 }, %struct.EftBubbleBone { i32 12, i32 -1 }, %struct.EftBubbleBone { i32 18, i32 19 }, %struct.EftBubbleBone { i32 19, i32 20 }, %struct.EftBubbleBone { i32 20, i32 21 }, %struct.EftBubbleBone { i32 21, i32 -1 }, %struct.EftBubbleBone { i32 32, i32 33 }, %struct.EftBubbleBone { i32 33, i32 34 }, %struct.EftBubbleBone { i32 34, i32 35 }, %struct.EftBubbleBone { i32 35, i32 -1 }, %struct.EftBubbleBone { i32 3, i32 16 }, %struct.EftBubbleBone { i32 16, i32 17 }, %struct.EftBubbleBone { i32 17, i32 48 }, %struct.EftBubbleBone { i32 48, i32 -1 }], align 16
@gBtlCam = external local_unnamed_addr global i32, align 4
@gEftBubbleZeroVel = external local_unnamed_addr global %struct.Vec4, align 4
@gEftStageScroll = external local_unnamed_addr global i32, align 4
@sRuinedSky = internal global %struct.EftStageScroll zeroinitializer, align 16, !dbg !0
@sChargeSkySheet = internal unnamed_addr global i32 0, align 4, !dbg !260
@sChargeStormData = internal unnamed_addr global i32 0, align 4, !dbg !286
@sChargeStormTex = internal global %struct.EftBTexSet zeroinitializer, align 8, !dbg !262
@sRuinedWasVisible = internal unnamed_addr global i32 0, align 4, !dbg !288
@gGsFrame = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [35 x i8] c"ruined-ramp(stage,frame,level,max)\00", align 1, !dbg !217
@EftStageScroll_Update.lastStage = internal unnamed_addr global i32 -1, align 4, !dbg !223
@EftStageScroll_Update.lastLevel = internal unnamed_addr global i32 -1, align 4, !dbg !253
@.str.1 = private unnamed_addr constant [38 x i8] c"sky(stage,verified,level,speedx10000)\00", align 1, !dbg !255
@gCommonRes = external local_unnamed_addr global i32, align 4
@gEftGeyserMgr = external local_unnamed_addr global i32, align 4
@gEftGeyserClass = external global [6 x i32], align 16
@gBtlStage = external local_unnamed_addr global i32, align 4
@__const.EftGeyser_DrawColumn.uvInit = private unnamed_addr constant [4 x %struct.Vec4] [%struct.Vec4 { float 0.000000e+00, float 0.000000e+00, float 1.000000e+00, float 1.000000e+00 }, %struct.Vec4 { float 1.000000e+00, float 0.000000e+00, float 1.000000e+00, float 1.000000e+00 }, %struct.Vec4 { float 0.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00 }, %struct.Vec4 { float 1.000000e+00, float 1.000000e+00, float 1.000000e+00, float 1.000000e+00 }], align 16
@.str.2 = private unnamed_addr constant [32 x i8] c"assets/terrain/storm_clouds.tex\00", align 1, !dbg !290
@.str.3 = private unnamed_addr constant [3 x i8] c"rb\00", align 1, !dbg !293
@.str.4 = private unnamed_addr constant [21 x i8] c"%s/pak3us1/01156.bin\00", align 1, !dbg !298
@sRuinedSkyData = internal global [33216 x i8] zeroinitializer, align 16, !dbg !308
@sRuinedMeshData = internal global [3776 x i8] zeroinitializer, align 16, !dbg !313
@sRuinedBoltData = internal global [100672 x i8] zeroinitializer, align 16, !dbg !318
@.str.5 = private unnamed_addr constant [34 x i8] c"ruined-bind(stage,sky,mesh,bolts)\00", align 1, !dbg !303
@sSkyProfiles = internal unnamed_addr constant [29 x %struct.SsProfile] [%struct.SsProfile { i32 2, i32 66944, i32 3776, i32 31196317, i32 209724365 }, %struct.SsProfile { i32 29, i32 66944, i32 3776, i32 255795248, i32 1209812608 }, %struct.SsProfile { i32 0, i32 66944, i32 3776, i32 90829600, i32 79719250 }, %struct.SsProfile { i32 1, i32 66944, i32 3776, i32 -1166886294, i32 1462348088 }, %struct.SsProfile { i32 3, i32 66944, i32 3776, i32 799110363, i32 -125026948 }, %struct.SsProfile { i32 6, i32 66944, i32 9408, i32 1216711480, i32 -2061832529 }, %struct.SsProfile { i32 7, i32 66944, i32 3776, i32 -573695315, i32 -1044720251 }, %struct.SsProfile { i32 9, i32 66944, i32 3776, i32 -2095212993, i32 -1227268082 }, %struct.SsProfile { i32 10, i32 66944, i32 3776, i32 1526106730, i32 -1681460051 }, %struct.SsProfile { i32 39, i32 66944, i32 3776, i32 1526106730, i32 -1681460051 }, %struct.SsProfile { i32 11, i32 66944, i32 3776, i32 988588672, i32 46299364 }, %struct.SsProfile { i32 12, i32 66944, i32 3776, i32 988588672, i32 -1707688922 }, %struct.SsProfile { i32 13, i32 66944, i32 3776, i32 988588672, i32 1022222839 }, %struct.SsProfile { i32 14, i32 33216, i32 3776, i32 -1904335417, i32 1315746432 }, %struct.SsProfile { i32 15, i32 33216, i32 3776, i32 -1904335417, i32 313951734 }, %struct.SsProfile { i32 17, i32 16832, i32 5376, i32 -1042094692, i32 -1422866308 }, %struct.SsProfile { i32 19, i32 66944, i32 9408, i32 -1046530518, i32 -1610129124 }, %struct.SsProfile { i32 20, i32 66944, i32 3776, i32 90829600, i32 79719250 }, %struct.SsProfile { i32 21, i32 66944, i32 3776, i32 -2104457755, i32 1893138062 }, %struct.SsProfile { i32 22, i32 66944, i32 3776, i32 -165439899, i32 -1382507699 }, %struct.SsProfile { i32 23, i32 66944, i32 3776, i32 633936220, i32 -2053448374 }, %struct.SsProfile { i32 24, i32 66944, i32 3776, i32 31196317, i32 822803014 }, %struct.SsProfile { i32 26, i32 33216, i32 3776, i32 -1904335417, i32 1315746432 }, %struct.SsProfile { i32 27, i32 66944, i32 3776, i32 -177193930, i32 1716523781 }, %struct.SsProfile { i32 28, i32 66944, i32 9408, i32 -1046530518, i32 -1610129124 }, %struct.SsProfile { i32 30, i32 66944, i32 5312, i32 -1031636366, i32 -776833991 }, %struct.SsProfile { i32 31, i32 66944, i32 9408, i32 -1046530518, i32 -1610129124 }, %struct.SsProfile { i32 34, i32 66944, i32 3776, i32 1235339619, i32 -951665900 }, %struct.SsProfile { i32 40, i32 66944, i32 3776, i32 1234713920, i32 -1227268082 }], align 16, !dbg !323

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPrim_DrawBillboard(ptr noundef initializes((12, 16)) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3, i64 noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, float noundef %9, float noundef %10, float noundef %11, float noundef %12) local_unnamed_addr #0 !dbg !371 {
  %14 = alloca %struct.Mtx44, align 4, !DIAssignID !435
    #dbg_assign(i1 poison, !389, !DIExpression(), !435, ptr %14, !DIExpression(), !436)
  %15 = alloca %struct.Vec4, align 4, !DIAssignID !437
    #dbg_assign(i1 poison, !390, !DIExpression(), !437, ptr %15, !DIExpression(), !436)
  %16 = alloca %struct.Vec4, align 4, !DIAssignID !438
    #dbg_assign(i1 poison, !391, !DIExpression(), !438, ptr %16, !DIExpression(), !436)
  %17 = alloca %struct.Vec4, align 4, !DIAssignID !439
    #dbg_assign(i1 poison, !392, !DIExpression(), !439, ptr %17, !DIExpression(), !436)
  %18 = alloca %struct.EftBIVec, align 16, !DIAssignID !440
    #dbg_assign(i1 poison, !393, !DIExpression(), !440, ptr %18, !DIExpression(), !436)
  %19 = alloca %struct.EftBIVec, align 16, !DIAssignID !441
    #dbg_assign(i1 poison, !401, !DIExpression(), !441, ptr %19, !DIExpression(), !436)
  %20 = alloca %struct.EftBIVec, align 16, !DIAssignID !442
    #dbg_assign(i1 poison, !402, !DIExpression(), !442, ptr %20, !DIExpression(), !436)
    #dbg_value(ptr %0, !376, !DIExpression(), !436)
    #dbg_value(ptr %1, !377, !DIExpression(), !436)
    #dbg_value(i32 %2, !378, !DIExpression(), !436)
    #dbg_value(i32 %3, !379, !DIExpression(), !436)
    #dbg_value(i64 %4, !380, !DIExpression(), !436)
    #dbg_value(float %5, !381, !DIExpression(), !436)
    #dbg_value(float %6, !382, !DIExpression(), !436)
    #dbg_value(float %7, !383, !DIExpression(), !436)
    #dbg_value(float %8, !384, !DIExpression(), !436)
    #dbg_value(float %9, !385, !DIExpression(), !436)
    #dbg_value(float %10, !386, !DIExpression(), !436)
    #dbg_value(float %11, !387, !DIExpression(), !436)
    #dbg_value(float %12, !388, !DIExpression(), !436)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #13, !dbg !443
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #13, !dbg !444
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #13, !dbg !445
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #13, !dbg !446
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #13, !dbg !447
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #13, !dbg !448
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #13, !dbg !449
  %21 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !450
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 564, !dbg !451
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !452
    #dbg_value(float %23, !403, !DIExpression(), !436)
    #dbg_value(i32 1, !417, !DIExpression(), !436)
    #dbg_value(float 1.000000e+00, !429, !DIExpression(), !453)
    #dbg_value(float 1.000000e+00, !431, !DIExpression(), !453)
  %24 = tail call float @Port_WideFactor() #14, !dbg !454
  %25 = fmul float %24, 0x3FF2AAAAA0000000, !dbg !455
    #dbg_value(float %25, !432, !DIExpression(), !453)
    #dbg_value(float 1.000000e+00, !433, !DIExpression(), !453)
    #dbg_value(ptr %15, !434, !DIExpression(), !453)
  call void @Vec4_Set(ptr noundef nonnull %15, float noundef 1.000000e+00, float noundef %25, float noundef 1.000000e+00, float noundef 1.000000e+00) #14, !dbg !456
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !457
  store float 1.000000e+00, ptr %26, align 4, !dbg !458
  %27 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %18, ptr noundef %0) #14, !dbg !459
  %28 = fptosi float %5 to i32, !dbg !460
    #dbg_value(i32 %28, !404, !DIExpression(), !436)
  %29 = fptosi float %6 to i32, !dbg !461
    #dbg_value(i32 %29, !405, !DIExpression(), !436)
  %30 = fmul float %23, 4.096000e+03, !dbg !462
    #dbg_value(float %30, !403, !DIExpression(), !436)
  %31 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !463
  %32 = load i32, ptr %31, align 8, !dbg !463
  %33 = ashr i32 %32, 8, !dbg !464
    #dbg_value(i32 %33, !406, !DIExpression(), !436)
  %34 = getelementptr inbounds nuw i8, ptr %18, i64 12, !dbg !465
  %35 = load i32, ptr %34, align 4, !dbg !465
  %36 = sitofp i32 %35 to float, !dbg !466
  %37 = fdiv float %30, %36, !dbg !467
    #dbg_value(float %37, !403, !DIExpression(), !436)
  %38 = fptosi float %37 to i32, !dbg !468
  %39 = mul nsw i32 %38, %28, !dbg !469
  %40 = ashr i32 %39, 12, !dbg !470
    #dbg_value(i32 %40, !404, !DIExpression(), !436)
  %41 = mul nsw i32 %38, %29, !dbg !471
  %42 = ashr i32 %41, 12, !dbg !472
    #dbg_value(i32 %42, !405, !DIExpression(), !436)
  %43 = icmp slt i32 %40, 2, !dbg !473
  %44 = icmp slt i32 %42, 2
  %45 = select i1 %43, i1 true, i1 %44, !dbg !475
  br i1 %45, label %185, label %46, !dbg !475

46:                                               ; preds = %13
  %47 = uitofp nneg i32 %40 to float, !dbg !476
    #dbg_value(float %47, !381, !DIExpression(), !436)
  %48 = uitofp nneg i32 %42 to float, !dbg !477
    #dbg_value(float %48, !382, !DIExpression(), !436)
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef %47, float noundef %48, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !478
  %49 = fneg float %47, !dbg !479
  call void @Vec4_Set(ptr noundef nonnull %17, float noundef %49, float noundef %48, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !480
  call void @Mtx_StoreIdentity(ptr noundef nonnull %14) #14, !dbg !481
  call void @Mtx_RotateZ(ptr noundef nonnull %14, ptr noundef nonnull %14, float noundef %11) #14, !dbg !482
  call void @Mtx_MulVec4(ptr noundef nonnull %16, ptr noundef nonnull %14, ptr noundef nonnull %16) #14, !dbg !483
  call void @Mtx_MulVec4(ptr noundef nonnull %17, ptr noundef nonnull %14, ptr noundef nonnull %17) #14, !dbg !484
  call void @Vec4_Mul(ptr noundef nonnull %16, ptr noundef nonnull %16, ptr noundef nonnull %15) #14, !dbg !485
  call void @Vec4_Mul(ptr noundef nonnull %17, ptr noundef nonnull %17, ptr noundef nonnull %15) #14, !dbg !486
  call void @Vec4_ToInt(ptr noundef nonnull %19, ptr noundef nonnull %16) #14, !dbg !487
  call void @Vec4_ToInt(ptr noundef nonnull %20, ptr noundef nonnull %17) #14, !dbg !488
  %50 = load i32, ptr %18, align 16, !dbg !489
  %51 = load i32, ptr %19, align 16, !dbg !491
  %52 = sub nsw i32 %50, %51, !dbg !492
  %53 = getelementptr inbounds nuw i8, ptr %18, i64 4, !dbg !493
  %54 = load i32, ptr %53, align 4, !dbg !493
  %55 = getelementptr inbounds nuw i8, ptr %19, i64 4, !dbg !494
  %56 = load i32, ptr %55, align 4, !dbg !494
  %57 = sub nsw i32 %54, %56, !dbg !495
  %58 = load i32, ptr %31, align 8, !dbg !496
    #dbg_value(i32 %52, !497, !DIExpression(), !504)
    #dbg_value(i32 %57, !502, !DIExpression(), !504)
    #dbg_value(i32 %58, !503, !DIExpression(), !504)
  %59 = icmp slt i32 %58, 1, !dbg !506
  %60 = add i32 %52, -65520, !dbg !508
  %61 = icmp ult i32 %60, -65519, !dbg !508
  %62 = add i32 %57, -65520, !dbg !508
  %63 = icmp ult i32 %62, -65519, !dbg !508
  %64 = or i1 %61, %63, !dbg !508
  %65 = or i1 %59, %64, !dbg !508
  br i1 %65, label %185, label %66, !dbg !509

66:                                               ; preds = %46
  %67 = load i32, ptr %20, align 16, !dbg !510
  %68 = add nsw i32 %67, %50, !dbg !512
  %69 = getelementptr inbounds nuw i8, ptr %20, i64 4, !dbg !513
  %70 = load i32, ptr %69, align 4, !dbg !513
  %71 = add nsw i32 %70, %54, !dbg !514
    #dbg_value(i32 %68, !497, !DIExpression(), !515)
    #dbg_value(i32 %71, !502, !DIExpression(), !515)
    #dbg_value(i32 %58, !503, !DIExpression(), !515)
  %72 = add i32 %68, -65520, !dbg !517
  %73 = icmp ult i32 %72, -65519, !dbg !517
  %74 = add i32 %71, -65520, !dbg !517
  %75 = icmp ult i32 %74, -65519, !dbg !517
  %76 = or i1 %73, %75, !dbg !517
  br i1 %76, label %185, label %77, !dbg !518

77:                                               ; preds = %66
  %78 = sub nsw i32 %50, %67, !dbg !519
  %79 = sub nsw i32 %54, %70, !dbg !521
    #dbg_value(i32 %78, !497, !DIExpression(), !522)
    #dbg_value(i32 %79, !502, !DIExpression(), !522)
    #dbg_value(i32 %58, !503, !DIExpression(), !522)
  %80 = add i32 %78, -65520, !dbg !524
  %81 = icmp ult i32 %80, -65519, !dbg !524
  %82 = add i32 %79, -65520, !dbg !524
  %83 = icmp ult i32 %82, -65519, !dbg !524
  %84 = or i1 %81, %83, !dbg !524
  br i1 %84, label %185, label %85, !dbg !525

85:                                               ; preds = %77
  %86 = add nsw i32 %51, %50, !dbg !526
  %87 = add nsw i32 %56, %54, !dbg !528
    #dbg_value(i32 %86, !497, !DIExpression(), !529)
    #dbg_value(i32 %87, !502, !DIExpression(), !529)
    #dbg_value(i32 %58, !503, !DIExpression(), !529)
  %88 = add i32 %86, -65520, !dbg !531
  %89 = icmp ult i32 %88, -65519, !dbg !531
  %90 = add i32 %87, -65520, !dbg !531
  %91 = icmp ult i32 %90, -65519, !dbg !531
  %92 = or i1 %89, %91, !dbg !531
  br i1 %92, label %185, label %93, !dbg !532

93:                                               ; preds = %85
  %94 = icmp eq i32 %3, 0, !dbg !533
  br i1 %94, label %96, label %95, !dbg !535

95:                                               ; preds = %93
  store i32 16777215, ptr %31, align 8, !dbg !536, !DIAssignID !538
    #dbg_assign(i32 16777215, !393, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !538, ptr %31, !DIExpression(), !436)
  br label %96, !dbg !539

96:                                               ; preds = %95, %93
  %97 = phi i32 [ 16777215, %95 ], [ %58, %93 ]
  %98 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !540
    #dbg_value(ptr addrspace(271) %98, !421, !DIExpression(), !436)
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 128, !dbg !541
  store ptr addrspace(271) %99, ptr @gOtCur, align 4, !dbg !542
    #dbg_value(!DIArgList(i32 poison, i32 poison), !408, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !436)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !409, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !436)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !411, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !436)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !412, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !436)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !413, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !436)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !414, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !436)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !415, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !436)
    #dbg_value(!DIArgList(i32 poison, i32 poison), !416, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !436)
    #dbg_value(i32 poison, !410, !DIExpression(), !436)
  %100 = icmp eq ptr addrspace(271) %98, null, !dbg !543
  br i1 %100, label %185, label %101, !dbg !545

101:                                              ; preds = %96
    #dbg_value(i32 %97, !410, !DIExpression(), !436)
    #dbg_value(!DIArgList(i32 %54, i32 %56), !409, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !436)
    #dbg_value(!DIArgList(i32 %54, i32 %56), !416, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !436)
    #dbg_value(i32 %87, !416, !DIExpression(), !436)
    #dbg_value(!DIArgList(i32 %50, i32 %51), !408, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !436)
    #dbg_value(!DIArgList(i32 %50, i32 %51), !415, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !436)
    #dbg_value(i32 %86, !415, !DIExpression(), !436)
    #dbg_value(!DIArgList(i32 %54, i32 %70), !412, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !436)
    #dbg_value(!DIArgList(i32 %54, i32 %70), !414, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !436)
    #dbg_value(i32 %79, !414, !DIExpression(), !436)
    #dbg_value(!DIArgList(i32 %50, i32 %67), !411, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_plus, DW_OP_stack_value), !436)
    #dbg_value(!DIArgList(i32 %50, i32 %67), !413, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !436)
    #dbg_value(i32 %78, !413, !DIExpression(), !436)
    #dbg_value(i32 %71, !412, !DIExpression(), !436)
    #dbg_value(i32 %68, !411, !DIExpression(), !436)
    #dbg_value(i32 %57, !409, !DIExpression(), !436)
    #dbg_value(i32 %52, !408, !DIExpression(), !436)
  %102 = icmp sgt i32 %2, 1, !dbg !546
    #dbg_value(i1 %102, !418, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !436)
  %103 = select i1 %102, i64 596, i64 84, !dbg !547
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 32, !dbg !548
  store i64 %103, ptr addrspace(271) %104, align 8, !dbg !549
  store i32 536870919, ptr addrspace(271) %98, align 8, !dbg !550
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 8, !dbg !551
  store i32 268435456, ptr addrspace(271) %105, align 8, !dbg !552
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 12, !dbg !553
  store i32 1342177287, ptr addrspace(271) %106, align 4, !dbg !554
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !555
  store i64 -4323455642275643391, ptr addrspace(271) %107, align 8, !dbg !556
  %108 = select i1 %102, i64 268436062347632, i64 268436062347616, !dbg !557
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 24, !dbg !558
  store i64 %108, ptr addrspace(271) %109, align 8, !dbg !559
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 4, !dbg !560
  store ptr addrspace(271) null, ptr addrspace(271) %110, align 4, !dbg !561
  %111 = load float, ptr %1, align 4, !dbg !562
  %112 = fptoui float %111 to i8, !dbg !563
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 48, !dbg !564
  store i8 %112, ptr addrspace(271) %113, align 8, !dbg !565
  %114 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !566
  %115 = load float, ptr %114, align 4, !dbg !567
  %116 = fptoui float %115 to i8, !dbg !568
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 49, !dbg !569
  store i8 %116, ptr addrspace(271) %117, align 1, !dbg !570
  %118 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !571
  %119 = load float, ptr %118, align 4, !dbg !572
  %120 = fptoui float %119 to i8, !dbg !573
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 50, !dbg !574
  store i8 %120, ptr addrspace(271) %121, align 2, !dbg !575
  %122 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !576
  %123 = load float, ptr %122, align 4, !dbg !577
  %124 = fptoui float %123 to i32, !dbg !578
    #dbg_value(i32 %124, !420, !DIExpression(), !436)
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 64, !dbg !579
  %126 = shl nuw i32 %57, 16, !dbg !580
  %127 = or disjoint i32 %126, %52, !dbg !580
  %128 = zext i32 %127 to i64, !dbg !580
    #dbg_value(i32 %2, !419, !DIExpression(), !436)
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 80, !dbg !581
  %130 = shl nuw i32 %71, 16, !dbg !582
  %131 = or disjoint i32 %130, %68, !dbg !582
  %132 = zext i32 %131 to i64, !dbg !582
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 96, !dbg !583
  %134 = shl nuw i32 %79, 16, !dbg !584
  %135 = or disjoint i32 %134, %78, !dbg !584
  %136 = zext i32 %135 to i64, !dbg !584
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 112, !dbg !585
  %138 = shl nuw i32 %87, 16, !dbg !586
  %139 = or disjoint i32 %138, %86, !dbg !586
  %140 = zext i32 %139 to i64, !dbg !586
  %141 = sitofp i32 %33 to float, !dbg !587
  %142 = fmul float %12, %141, !dbg !588
  %143 = fptosi float %142 to i32, !dbg !589
    #dbg_value(i32 %143, !407, !DIExpression(), !436)
  %144 = and i32 %97, 16777215, !dbg !590
  %145 = zext nneg i32 %144 to i64, !dbg !590
  %146 = shl nuw nsw i64 %145, 32, !dbg !590
  %147 = or disjoint i64 %146, %128, !dbg !591
  %148 = or disjoint i64 %146, %132, !dbg !592
  %149 = or disjoint i64 %146, %136, !dbg !593
  %150 = or disjoint i64 %146, %140, !dbg !594
  %151 = add nsw i32 %2, -2
  %152 = select i1 %102, i32 %151, i32 %2, !dbg !595
    #dbg_value(i32 %152, !419, !DIExpression(), !436)
  %153 = trunc i32 %124 to i8, !dbg !597
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 51, !dbg !598
  store i8 %153, ptr addrspace(271) %154, align 1, !dbg !599
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 52, !dbg !600
  store float 1.000000e+00, ptr addrspace(271) %155, align 4, !dbg !601
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 56, !dbg !602
  store float %7, ptr addrspace(271) %156, align 8, !dbg !603
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 60, !dbg !604
  store float %8, ptr addrspace(271) %157, align 4, !dbg !605
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 72, !dbg !606
  store float %7, ptr addrspace(271) %158, align 8, !dbg !607
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 76, !dbg !608
  store float %10, ptr addrspace(271) %159, align 4, !dbg !609
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 88, !dbg !610
  store float %9, ptr addrspace(271) %160, align 8, !dbg !611
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 92, !dbg !612
  store float %8, ptr addrspace(271) %161, align 4, !dbg !613
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 104, !dbg !614
  store float %9, ptr addrspace(271) %162, align 8, !dbg !615
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 108, !dbg !616
  store float %10, ptr addrspace(271) %163, align 4, !dbg !617
  %164 = or disjoint i64 %147, -72057594037927936, !dbg !618
  store i64 %164, ptr addrspace(271) %125, align 8, !dbg !619
  %165 = or disjoint i64 %148, -72057594037927936, !dbg !620
  store i64 %165, ptr addrspace(271) %129, align 8, !dbg !621
  %166 = or disjoint i64 %149, -72057594037927936, !dbg !622
  store i64 %166, ptr addrspace(271) %133, align 8, !dbg !623
  %167 = or disjoint i64 %150, -72057594037927936, !dbg !624
  store i64 %167, ptr addrspace(271) %137, align 8, !dbg !625
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 40, !dbg !626
  store i64 %4, ptr addrspace(271) %168, align 8, !dbg !627
  %169 = icmp slt i32 %143, 0, !dbg !628
  br i1 %169, label %170, label %172, !dbg !630

170:                                              ; preds = %101
  %171 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !631
    #dbg_value(ptr addrspace(271) %181, !422, !DIExpression(), !436)
  br label %179, !dbg !633

172:                                              ; preds = %101
  %173 = icmp samesign ugt i32 %143, 4095, !dbg !634
  %174 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !636
    #dbg_value(ptr addrspace(271) %181, !422, !DIExpression(), !436)
    #dbg_value(ptr addrspace(271) %181, !422, !DIExpression(), !436)
  br i1 %173, label %175, label %177, !dbg !637

175:                                              ; preds = %172
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 65520, !dbg !638
  br label %179, !dbg !640

177:                                              ; preds = %172
  %178 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %174, i32 %143, !dbg !641
  br label %179

179:                                              ; preds = %175, %177, %170
  %180 = phi ptr addrspace(271) [ %176, %175 ], [ %178, %177 ], [ %171, %170 ]
  %181 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %180, i32 %152, !dbg !643
    #dbg_value(ptr addrspace(271) %181, !422, !DIExpression(), !436)
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %181, i32 4, !dbg !644
  %183 = load ptr addrspace(271), ptr addrspace(271) %182, align 4, !dbg !644
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 4, !dbg !645
  store ptr addrspace(271) %98, ptr addrspace(271) %184, align 4, !dbg !646
  store ptr addrspace(271) %98, ptr addrspace(271) %182, align 4, !dbg !647
  br label %185, !dbg !648

185:                                              ; preds = %96, %85, %77, %66, %46, %13, %179
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #13, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #13, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #13, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #13, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #13, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #13, !dbg !648
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #13, !dbg !648
  ret void, !dbg !649
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !650 dso_local float @Port_WideFactor() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !653 dso_local void @Vec4_Set(ptr noundef, float noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !656 dso_local i32 @Vu0Cur_ProjectPoint(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !660 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !664 dso_local void @Mtx_RotateZ(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !667 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !670 dso_local void @Vec4_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !673 dso_local void @Vec4_ToInt(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 2) i32 @EftPrim_IsOffScreen(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #3 !dbg !498 {
    #dbg_value(i32 %0, !497, !DIExpression(), !676)
    #dbg_value(i32 %1, !502, !DIExpression(), !676)
    #dbg_value(i32 %2, !503, !DIExpression(), !676)
  %4 = icmp slt i32 %2, 1, !dbg !677
  %5 = add i32 %0, -65520, !dbg !678
  %6 = icmp ult i32 %5, -65519, !dbg !678
  %7 = or i1 %6, %4, !dbg !678
  %8 = add i32 %1, -65520, !dbg !678
  %9 = icmp ult i32 %8, -65519, !dbg !678
  %10 = or i1 %9, %7, !dbg !678
  %11 = zext i1 %10 to i32, !dbg !678
  ret i32 %11, !dbg !679
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPrim_DrawQuadDepth(ptr noundef %0, ptr noundef %1, i32 noundef %2, i32 noundef %3, i64 noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, float noundef %9, float noundef %10, float noundef %11) local_unnamed_addr #0 !dbg !680 {
  %13 = alloca [9 x %struct.EftBVert], align 16, !DIAssignID !715
    #dbg_assign(i1 poison, !696, !DIExpression(), !715, ptr %13, !DIExpression(), !716)
  %14 = alloca %struct.Mtx44, align 4, !DIAssignID !717
    #dbg_assign(i1 poison, !706, !DIExpression(), !717, ptr %14, !DIExpression(), !716)
  %15 = alloca %struct.Mtx44, align 4, !DIAssignID !718
    #dbg_assign(i1 poison, !707, !DIExpression(), !718, ptr %15, !DIExpression(), !716)
  %16 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !719
    #dbg_assign(i1 poison, !708, !DIExpression(), !719, ptr %16, !DIExpression(), !716)
  %17 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !720
    #dbg_assign(i1 poison, !711, !DIExpression(), !720, ptr %17, !DIExpression(), !716)
  %18 = alloca %struct.EftBIVec, align 16, !DIAssignID !721
    #dbg_assign(i1 poison, !712, !DIExpression(), !721, ptr %18, !DIExpression(), !716)
    #dbg_value(ptr %0, !684, !DIExpression(), !716)
    #dbg_value(ptr %1, !685, !DIExpression(), !716)
    #dbg_value(i32 %2, !686, !DIExpression(), !716)
    #dbg_value(i32 %3, !687, !DIExpression(), !716)
    #dbg_value(i64 %4, !688, !DIExpression(), !716)
    #dbg_value(float %5, !689, !DIExpression(), !716)
    #dbg_value(float %6, !690, !DIExpression(), !716)
    #dbg_value(float %7, !691, !DIExpression(), !716)
    #dbg_value(float %8, !692, !DIExpression(), !716)
    #dbg_value(float %9, !693, !DIExpression(), !716)
    #dbg_value(float %10, !694, !DIExpression(), !716)
    #dbg_value(float %11, !695, !DIExpression(), !716)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #13, !dbg !722
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #13, !dbg !723
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #13, !dbg !724
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #13, !dbg !725
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #13, !dbg !726
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #13, !dbg !727
  %19 = fneg float %5, !dbg !728
  %20 = fneg float %6, !dbg !729
  call void @Vec4_Set(ptr noundef nonnull %16, float noundef %19, float noundef %20, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !730
  %21 = getelementptr inbounds nuw i8, ptr %16, i64 16, !dbg !731
  call void @Vec4_Set(ptr noundef nonnull %21, float noundef %5, float noundef %20, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !732
  %22 = getelementptr inbounds nuw i8, ptr %16, i64 32, !dbg !733
  call void @Vec4_Set(ptr noundef nonnull %22, float noundef %19, float noundef %6, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !734
  %23 = getelementptr inbounds nuw i8, ptr %16, i64 48, !dbg !735
  call void @Vec4_Set(ptr noundef nonnull %23, float noundef %5, float noundef %6, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !736
  call void @Mtx_StoreIdentity(ptr noundef nonnull %14) #14, !dbg !737
  call void @Mtx_RotateZ(ptr noundef nonnull %14, ptr noundef nonnull %14, float noundef %11) #14, !dbg !738
  %24 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !739
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 64, !dbg !740
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !741
  call void @Mtx_InverseRT(ptr noundef nonnull %15, ptr noundef %26) #14, !dbg !742
  %27 = getelementptr inbounds nuw i8, ptr %15, i64 48, !dbg !743
  store float 0.000000e+00, ptr %27, align 4, !dbg !744, !DIAssignID !745
    #dbg_assign(float 0.000000e+00, !707, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !745, ptr %27, !DIExpression(), !716)
  %28 = getelementptr inbounds nuw i8, ptr %15, i64 52, !dbg !746
  store float 0.000000e+00, ptr %28, align 4, !dbg !747, !DIAssignID !748
    #dbg_assign(float 0.000000e+00, !707, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !748, ptr %28, !DIExpression(), !716)
  %29 = getelementptr inbounds nuw i8, ptr %15, i64 56, !dbg !749
  store float 0.000000e+00, ptr %29, align 4, !dbg !750, !DIAssignID !751
    #dbg_assign(float 0.000000e+00, !707, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !751, ptr %29, !DIExpression(), !716)
  call void @Mtx_Mul(ptr noundef nonnull %14, ptr noundef nonnull %15, ptr noundef nonnull %14) #14, !dbg !752
    #dbg_value(i32 0, !713, !DIExpression(), !716)
    #dbg_value(i64 0, !713, !DIExpression(), !716)
  call void @Mtx_MulVec4(ptr noundef nonnull %16, ptr noundef nonnull %14, ptr noundef nonnull %16) #14, !dbg !753
  call void @Vec3_Add(ptr noundef nonnull %16, ptr noundef nonnull %16, ptr noundef %0) #14, !dbg !756
  %30 = getelementptr inbounds nuw i8, ptr %16, i64 12, !dbg !757
  store float 1.000000e+00, ptr %30, align 4, !dbg !758
    #dbg_value(i64 1, !713, !DIExpression(), !716)
  call void @Mtx_MulVec4(ptr noundef nonnull %21, ptr noundef nonnull %14, ptr noundef nonnull %21) #14, !dbg !753
  call void @Vec3_Add(ptr noundef nonnull %21, ptr noundef nonnull %21, ptr noundef %0) #14, !dbg !756
  %31 = getelementptr inbounds nuw i8, ptr %16, i64 28, !dbg !757
  store float 1.000000e+00, ptr %31, align 4, !dbg !759
    #dbg_value(i64 2, !713, !DIExpression(), !716)
  call void @Mtx_MulVec4(ptr noundef nonnull %22, ptr noundef nonnull %14, ptr noundef nonnull %22) #14, !dbg !753
  call void @Vec3_Add(ptr noundef nonnull %22, ptr noundef nonnull %22, ptr noundef %0) #14, !dbg !756
  %32 = getelementptr inbounds nuw i8, ptr %16, i64 44, !dbg !757
  store float 1.000000e+00, ptr %32, align 4, !dbg !760
    #dbg_value(i64 3, !713, !DIExpression(), !716)
  call void @Mtx_MulVec4(ptr noundef nonnull %23, ptr noundef nonnull %14, ptr noundef nonnull %23) #14, !dbg !753
  call void @Vec3_Add(ptr noundef nonnull %23, ptr noundef nonnull %23, ptr noundef %0) #14, !dbg !756
  %33 = getelementptr inbounds nuw i8, ptr %16, i64 60, !dbg !757
  store float 1.000000e+00, ptr %33, align 4, !dbg !761
    #dbg_value(i64 4, !713, !DIExpression(), !716)
  %34 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %18, ptr noundef %0) #14, !dbg !762
  %35 = getelementptr inbounds nuw i8, ptr %18, i64 8, !dbg !763
  %36 = load i32, ptr %35, align 8, !dbg !763
    #dbg_value(i32 %36, !714, !DIExpression(DW_OP_constu, 8, DW_OP_shra, DW_OP_stack_value), !716)
  %37 = icmp sgt i32 %36, -1, !dbg !764
  br i1 %37, label %38, label %45, !dbg !766

38:                                               ; preds = %12
  %39 = lshr i32 %36, 8, !dbg !767
    #dbg_value(i32 %39, !714, !DIExpression(), !716)
  call void @Vec4_Set(ptr noundef nonnull %17, float noundef %7, float noundef %8, float noundef 1.000000e+00, float noundef 0.000000e+00) #14, !dbg !768
  %40 = getelementptr inbounds nuw i8, ptr %17, i64 16, !dbg !770
  call void @Vec4_Set(ptr noundef nonnull %40, float noundef %9, float noundef %8, float noundef 1.000000e+00, float noundef 0.000000e+00) #14, !dbg !771
  %41 = getelementptr inbounds nuw i8, ptr %17, i64 32, !dbg !772
  call void @Vec4_Set(ptr noundef nonnull %41, float noundef %7, float noundef %10, float noundef 1.000000e+00, float noundef 0.000000e+00) #14, !dbg !773
  %42 = getelementptr inbounds nuw i8, ptr %17, i64 48, !dbg !774
  call void @Vec4_Set(ptr noundef nonnull %42, float noundef %9, float noundef %10, float noundef 1.000000e+00, float noundef 0.000000e+00) #14, !dbg !775
    #dbg_value(i32 0, !713, !DIExpression(), !716)
  %43 = getelementptr inbounds nuw i8, ptr %13, i64 48
  %44 = getelementptr inbounds nuw i8, ptr %13, i64 96
    #dbg_value(i64 0, !713, !DIExpression(), !716)
  call void @ClipVtx_Set(ptr noundef nonnull %13, ptr noundef nonnull %16, ptr noundef nonnull %17, ptr noundef %1) #14, !dbg !776
  call void @ClipVtx_Set(ptr noundef nonnull %43, ptr noundef nonnull %21, ptr noundef nonnull %40, ptr noundef %1) #14, !dbg !779
  call void @ClipVtx_Set(ptr noundef nonnull %44, ptr noundef nonnull %22, ptr noundef nonnull %41, ptr noundef %1) #14, !dbg !780
  call void @EftGfx_DrawPolyFixedZ(ptr noundef nonnull %13, i32 noundef %2, i32 noundef 0, i32 noundef 0, i32 noundef %3, i32 noundef 0, i64 noundef %4, i32 noundef %39) #14, !dbg !781
    #dbg_value(i64 1, !713, !DIExpression(), !716)
  call void @ClipVtx_Set(ptr noundef nonnull %13, ptr noundef nonnull %21, ptr noundef nonnull %40, ptr noundef %1) #14, !dbg !776
  call void @ClipVtx_Set(ptr noundef nonnull %43, ptr noundef nonnull %22, ptr noundef nonnull %41, ptr noundef %1) #14, !dbg !779
  call void @ClipVtx_Set(ptr noundef nonnull %44, ptr noundef nonnull %23, ptr noundef nonnull %42, ptr noundef %1) #14, !dbg !780
  call void @EftGfx_DrawPolyFixedZ(ptr noundef nonnull %13, i32 noundef %2, i32 noundef 0, i32 noundef 0, i32 noundef %3, i32 noundef 0, i64 noundef %4, i32 noundef %39) #14, !dbg !781
    #dbg_value(i64 2, !713, !DIExpression(), !716)
  br label %45, !dbg !782

45:                                               ; preds = %38, %12
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #13, !dbg !782
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #13, !dbg !782
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #13, !dbg !782
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #13, !dbg !782
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #13, !dbg !782
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #13, !dbg !782
  ret void, !dbg !783
}

; Function Attrs: noimplicitfloat
declare !dbg !784 dso_local void @Mtx_InverseRT(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !787 dso_local void @Mtx_Mul(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !790 dso_local void @Vec3_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !791 dso_local void @ClipVtx_Set(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !794 dso_local void @EftGfx_DrawPolyFixedZ(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftPrim_DrawQuadDepthScaled(ptr noundef %0, ptr noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, i32 noundef %9, i32 noundef %10, i64 noundef %11, float noundef %12) local_unnamed_addr #0 !dbg !797 {
  %14 = alloca [9 x %struct.EftBVert], align 16, !DIAssignID !822
    #dbg_assign(i1 poison, !814, !DIExpression(), !822, ptr %14, !DIExpression(), !823)
  %15 = alloca %struct.Mtx44, align 4, !DIAssignID !824
    #dbg_assign(i1 poison, !815, !DIExpression(), !824, ptr %15, !DIExpression(), !823)
  %16 = alloca %struct.Mtx44, align 4, !DIAssignID !825
    #dbg_assign(i1 poison, !816, !DIExpression(), !825, ptr %16, !DIExpression(), !823)
  %17 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !826
    #dbg_assign(i1 poison, !817, !DIExpression(), !826, ptr %17, !DIExpression(), !823)
  %18 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !827
    #dbg_assign(i1 poison, !818, !DIExpression(), !827, ptr %18, !DIExpression(), !823)
  %19 = alloca %struct.EftBIVec, align 16, !DIAssignID !828
    #dbg_assign(i1 poison, !819, !DIExpression(), !828, ptr %19, !DIExpression(), !823)
    #dbg_value(ptr %0, !801, !DIExpression(), !823)
    #dbg_value(ptr %1, !802, !DIExpression(), !823)
    #dbg_value(float %2, !803, !DIExpression(), !823)
    #dbg_value(float %3, !804, !DIExpression(), !823)
    #dbg_value(float %4, !805, !DIExpression(), !823)
    #dbg_value(float %5, !806, !DIExpression(), !823)
    #dbg_value(float %6, !807, !DIExpression(), !823)
    #dbg_value(float %7, !808, !DIExpression(), !823)
    #dbg_value(float %8, !809, !DIExpression(), !823)
    #dbg_value(i32 %9, !810, !DIExpression(), !823)
    #dbg_value(i32 %10, !811, !DIExpression(), !823)
    #dbg_value(i64 %11, !812, !DIExpression(), !823)
    #dbg_value(float %12, !813, !DIExpression(), !823)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #13, !dbg !829
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #13, !dbg !830
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #13, !dbg !831
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #13, !dbg !832
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #13, !dbg !833
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #13, !dbg !834
  %20 = fneg float %2, !dbg !835
  %21 = fneg float %3, !dbg !836
  call void @Vec4_Set(ptr noundef nonnull %17, float noundef %20, float noundef %21, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !837
  %22 = getelementptr inbounds nuw i8, ptr %17, i64 16, !dbg !838
  call void @Vec4_Set(ptr noundef nonnull %22, float noundef %2, float noundef %21, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !839
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 32, !dbg !840
  call void @Vec4_Set(ptr noundef nonnull %23, float noundef %20, float noundef %3, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !841
  %24 = getelementptr inbounds nuw i8, ptr %17, i64 48, !dbg !842
  call void @Vec4_Set(ptr noundef nonnull %24, float noundef %2, float noundef %3, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !843
  call void @Mtx_StoreIdentity(ptr noundef nonnull %15) #14, !dbg !844
  call void @Mtx_RotateZ(ptr noundef nonnull %15, ptr noundef nonnull %15, float noundef %8) #14, !dbg !845
  %25 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !846
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 64, !dbg !847
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !848
  call void @Mtx_InverseRT(ptr noundef nonnull %16, ptr noundef %27) #14, !dbg !849
  %28 = getelementptr inbounds nuw i8, ptr %16, i64 48, !dbg !850
  store float 0.000000e+00, ptr %28, align 4, !dbg !851, !DIAssignID !852
    #dbg_assign(float 0.000000e+00, !816, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !852, ptr %28, !DIExpression(), !823)
  %29 = getelementptr inbounds nuw i8, ptr %16, i64 52, !dbg !853
  store float 0.000000e+00, ptr %29, align 4, !dbg !854, !DIAssignID !855
    #dbg_assign(float 0.000000e+00, !816, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !855, ptr %29, !DIExpression(), !823)
  %30 = getelementptr inbounds nuw i8, ptr %16, i64 56, !dbg !856
  store float 0.000000e+00, ptr %30, align 4, !dbg !857, !DIAssignID !858
    #dbg_assign(float 0.000000e+00, !816, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !858, ptr %30, !DIExpression(), !823)
  call void @Mtx_Mul(ptr noundef nonnull %15, ptr noundef nonnull %16, ptr noundef nonnull %15) #14, !dbg !859
    #dbg_value(i32 0, !820, !DIExpression(), !823)
    #dbg_value(i64 0, !820, !DIExpression(), !823)
  call void @Mtx_MulVec4(ptr noundef nonnull %17, ptr noundef nonnull %15, ptr noundef nonnull %17) #14, !dbg !860
  call void @Vec3_Add(ptr noundef nonnull %17, ptr noundef nonnull %17, ptr noundef %0) #14, !dbg !863
  %31 = getelementptr inbounds nuw i8, ptr %17, i64 12, !dbg !864
  store float 1.000000e+00, ptr %31, align 4, !dbg !865
    #dbg_value(i64 1, !820, !DIExpression(), !823)
  call void @Mtx_MulVec4(ptr noundef nonnull %22, ptr noundef nonnull %15, ptr noundef nonnull %22) #14, !dbg !860
  call void @Vec3_Add(ptr noundef nonnull %22, ptr noundef nonnull %22, ptr noundef %0) #14, !dbg !863
  %32 = getelementptr inbounds nuw i8, ptr %17, i64 28, !dbg !864
  store float 1.000000e+00, ptr %32, align 4, !dbg !866
    #dbg_value(i64 2, !820, !DIExpression(), !823)
  call void @Mtx_MulVec4(ptr noundef nonnull %23, ptr noundef nonnull %15, ptr noundef nonnull %23) #14, !dbg !860
  call void @Vec3_Add(ptr noundef nonnull %23, ptr noundef nonnull %23, ptr noundef %0) #14, !dbg !863
  %33 = getelementptr inbounds nuw i8, ptr %17, i64 44, !dbg !864
  store float 1.000000e+00, ptr %33, align 4, !dbg !867
    #dbg_value(i64 3, !820, !DIExpression(), !823)
  call void @Mtx_MulVec4(ptr noundef nonnull %24, ptr noundef nonnull %15, ptr noundef nonnull %24) #14, !dbg !860
  call void @Vec3_Add(ptr noundef nonnull %24, ptr noundef nonnull %24, ptr noundef %0) #14, !dbg !863
  %34 = getelementptr inbounds nuw i8, ptr %17, i64 60, !dbg !864
  store float 1.000000e+00, ptr %34, align 4, !dbg !868
    #dbg_value(i64 4, !820, !DIExpression(), !823)
  %35 = call i32 @Vu0Cur_ProjectPoint(ptr noundef nonnull %19, ptr noundef %0) #14, !dbg !869
  %36 = getelementptr inbounds nuw i8, ptr %19, i64 8, !dbg !870
  %37 = load i32, ptr %36, align 8, !dbg !870
    #dbg_value(i32 %37, !821, !DIExpression(DW_OP_constu, 8, DW_OP_shra, DW_OP_stack_value), !823)
  %38 = icmp sgt i32 %37, -1, !dbg !871
  br i1 %38, label %39, label %49, !dbg !873

39:                                               ; preds = %13
  %40 = lshr i32 %37, 8, !dbg !874
    #dbg_value(i32 %40, !821, !DIExpression(), !823)
  call void @Vec4_Set(ptr noundef nonnull %18, float noundef %4, float noundef %5, float noundef 1.000000e+00, float noundef 0.000000e+00) #14, !dbg !875
  %41 = getelementptr inbounds nuw i8, ptr %18, i64 16, !dbg !877
  call void @Vec4_Set(ptr noundef nonnull %41, float noundef %6, float noundef %5, float noundef 1.000000e+00, float noundef 0.000000e+00) #14, !dbg !878
  %42 = getelementptr inbounds nuw i8, ptr %18, i64 32, !dbg !879
  call void @Vec4_Set(ptr noundef nonnull %42, float noundef %4, float noundef %7, float noundef 1.000000e+00, float noundef 0.000000e+00) #14, !dbg !880
  %43 = getelementptr inbounds nuw i8, ptr %18, i64 48, !dbg !881
  call void @Vec4_Set(ptr noundef nonnull %43, float noundef %6, float noundef %7, float noundef 1.000000e+00, float noundef 0.000000e+00) #14, !dbg !882
    #dbg_value(i32 0, !820, !DIExpression(), !823)
  %44 = getelementptr inbounds nuw i8, ptr %14, i64 48
  %45 = getelementptr inbounds nuw i8, ptr %14, i64 96
  %46 = uitofp nneg i32 %40 to float
  %47 = fmul float %12, %46
  %48 = fptosi float %47 to i32
    #dbg_value(i64 0, !820, !DIExpression(), !823)
  call void @ClipVtx_Set(ptr noundef nonnull %14, ptr noundef nonnull %17, ptr noundef nonnull %18, ptr noundef %1) #14, !dbg !883
  call void @ClipVtx_Set(ptr noundef nonnull %44, ptr noundef nonnull %22, ptr noundef nonnull %41, ptr noundef %1) #14, !dbg !886
  call void @ClipVtx_Set(ptr noundef nonnull %45, ptr noundef nonnull %23, ptr noundef nonnull %42, ptr noundef %1) #14, !dbg !887
  call void @EftGfx_DrawPolyFixedZ(ptr noundef nonnull %14, i32 noundef %9, i32 noundef 0, i32 noundef 0, i32 noundef %10, i32 noundef 0, i64 noundef %11, i32 noundef %48) #14, !dbg !888
    #dbg_value(i64 1, !820, !DIExpression(), !823)
  call void @ClipVtx_Set(ptr noundef nonnull %14, ptr noundef nonnull %22, ptr noundef nonnull %41, ptr noundef %1) #14, !dbg !883
  call void @ClipVtx_Set(ptr noundef nonnull %44, ptr noundef nonnull %23, ptr noundef nonnull %42, ptr noundef %1) #14, !dbg !886
  call void @ClipVtx_Set(ptr noundef nonnull %45, ptr noundef nonnull %24, ptr noundef nonnull %43, ptr noundef %1) #14, !dbg !887
  call void @EftGfx_DrawPolyFixedZ(ptr noundef nonnull %14, i32 noundef %9, i32 noundef 0, i32 noundef 0, i32 noundef %10, i32 noundef 0, i64 noundef %11, i32 noundef %48) #14, !dbg !888
    #dbg_value(i64 2, !820, !DIExpression(), !823)
  br label %49, !dbg !889

49:                                               ; preds = %39, %13
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #13, !dbg !889
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #13, !dbg !889
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #13, !dbg !889
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #13, !dbg !889
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #13, !dbg !889
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #13, !dbg !889
  ret void, !dbg !890
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @EftPrim_DrawTriangle(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef readonly captures(none) %8, i32 %9, i32 %10, i32 noundef %11, i32 noundef %12, i64 noundef %13) local_unnamed_addr #4 !dbg !891 {
    #dbg_value(ptr %0, !895, !DIExpression(), !914)
    #dbg_value(ptr %1, !896, !DIExpression(), !914)
    #dbg_value(ptr %2, !897, !DIExpression(), !914)
    #dbg_value(ptr %3, !898, !DIExpression(), !914)
    #dbg_value(ptr %4, !899, !DIExpression(), !914)
    #dbg_value(ptr %5, !900, !DIExpression(), !914)
    #dbg_value(ptr %6, !901, !DIExpression(), !914)
    #dbg_value(ptr %7, !902, !DIExpression(), !914)
    #dbg_value(ptr %8, !903, !DIExpression(), !914)
    #dbg_value(i32 poison, !904, !DIExpression(), !914)
    #dbg_value(i32 poison, !905, !DIExpression(), !914)
    #dbg_value(i32 %11, !906, !DIExpression(), !914)
    #dbg_value(i32 %12, !907, !DIExpression(), !914)
    #dbg_value(i64 %13, !908, !DIExpression(), !914)
    #dbg_value(i32 1, !909, !DIExpression(), !914)
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !915
  %16 = load float, ptr %15, align 4, !dbg !915
  %17 = fcmp ugt float %16, 0x3F847AE140000000, !dbg !917
  br i1 %17, label %26, label %18, !dbg !918

18:                                               ; preds = %14
  %19 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !919
  %20 = load float, ptr %19, align 4, !dbg !919
  %21 = fcmp ugt float %20, 0x3F847AE140000000, !dbg !920
  br i1 %21, label %26, label %22, !dbg !921

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !922
  %24 = load float, ptr %23, align 4, !dbg !922
  %25 = fcmp ugt float %24, 0x3F847AE140000000, !dbg !923
  br i1 %25, label %26, label %193, !dbg !924

26:                                               ; preds = %22, %18, %14
  %27 = icmp slt i32 %11, 0, !dbg !925
  %28 = select i1 %27, i64 0, i64 64, !dbg !927
  %29 = tail call i32 @llvm.smax.i32(i32 %11, i32 0), !dbg !927
    #dbg_value(i32 %29, !906, !DIExpression(), !914)
    #dbg_value(i64 %28, !909, !DIExpression(), !914)
  %30 = icmp sgt i32 %11, 1, !dbg !928
    #dbg_value(i1 %30, !910, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !914)
  %31 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !929
    #dbg_value(ptr addrspace(271) %31, !912, !DIExpression(), !914)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 128, !dbg !930
  store ptr addrspace(271) %32, ptr @gOtCur, align 4, !dbg !931
  %33 = select i1 %30, i64 539, i64 27, !dbg !932
  %34 = or disjoint i64 %33, %28, !dbg !933
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 32, !dbg !934
  store i64 %34, ptr addrspace(271) %35, align 8, !dbg !935
  store i32 536870919, ptr addrspace(271) %31, align 8, !dbg !936
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 8, !dbg !937
  store i32 268435456, ptr addrspace(271) %36, align 8, !dbg !938
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 12, !dbg !939
  store i32 1342177287, ptr addrspace(271) %37, align 4, !dbg !940
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 16, !dbg !941
  store i64 -4323455642275643391, ptr addrspace(271) %38, align 8, !dbg !942
  %39 = select i1 %30, i64 268423679713648, i64 268423679713632, !dbg !943
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 24, !dbg !944
  store i64 %39, ptr addrspace(271) %40, align 8, !dbg !945
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 4, !dbg !946
  store ptr addrspace(271) null, ptr addrspace(271) %41, align 4, !dbg !947
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 120, !dbg !948
  store i64 0, ptr addrspace(271) %42, align 8, !dbg !949
  %43 = load float, ptr %3, align 4, !dbg !950
  %44 = fptoui float %43 to i8, !dbg !951
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 48, !dbg !952
  store i8 %44, ptr addrspace(271) %45, align 8, !dbg !953
  %46 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !954
  %47 = load float, ptr %46, align 4, !dbg !955
  %48 = fptoui float %47 to i8, !dbg !956
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 49, !dbg !957
  store i8 %48, ptr addrspace(271) %49, align 1, !dbg !958
  %50 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !959
  %51 = load float, ptr %50, align 4, !dbg !960
  %52 = fptoui float %51 to i8, !dbg !961
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 50, !dbg !962
  store i8 %52, ptr addrspace(271) %53, align 2, !dbg !963
  %54 = load float, ptr %15, align 4, !dbg !964
  %55 = fptoui float %54 to i8, !dbg !965
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 51, !dbg !966
  store i8 %55, ptr addrspace(271) %56, align 1, !dbg !967
  %57 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !968
  %58 = load float, ptr %57, align 4, !dbg !969
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 52, !dbg !970
  store float %58, ptr addrspace(271) %59, align 4, !dbg !971
  %60 = load float, ptr %4, align 4, !dbg !972
  %61 = fptoui float %60 to i8, !dbg !973
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 72, !dbg !974
  store i8 %61, ptr addrspace(271) %62, align 8, !dbg !975
  %63 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !976
  %64 = load float, ptr %63, align 4, !dbg !977
  %65 = fptoui float %64 to i8, !dbg !978
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 73, !dbg !979
  store i8 %65, ptr addrspace(271) %66, align 1, !dbg !980
  %67 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !981
  %68 = load float, ptr %67, align 4, !dbg !982
  %69 = fptoui float %68 to i8, !dbg !983
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 74, !dbg !984
  store i8 %69, ptr addrspace(271) %70, align 2, !dbg !985
  %71 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !986
  %72 = load float, ptr %71, align 4, !dbg !987
  %73 = fptoui float %72 to i8, !dbg !988
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 75, !dbg !989
  store i8 %73, ptr addrspace(271) %74, align 1, !dbg !990
  %75 = getelementptr inbounds nuw i8, ptr %7, i64 8, !dbg !991
  %76 = load float, ptr %75, align 4, !dbg !992
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 76, !dbg !993
  store float %76, ptr addrspace(271) %77, align 4, !dbg !994
  %78 = load float, ptr %5, align 4, !dbg !995
  %79 = fptoui float %78 to i8, !dbg !996
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 96, !dbg !997
  store i8 %79, ptr addrspace(271) %80, align 8, !dbg !998
  %81 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !999
  %82 = load float, ptr %81, align 4, !dbg !1000
  %83 = fptoui float %82 to i8, !dbg !1001
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 97, !dbg !1002
  store i8 %83, ptr addrspace(271) %84, align 1, !dbg !1003
  %85 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !1004
  %86 = load float, ptr %85, align 4, !dbg !1005
  %87 = fptoui float %86 to i8, !dbg !1006
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 98, !dbg !1007
  store i8 %87, ptr addrspace(271) %88, align 2, !dbg !1008
  %89 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1009
  %90 = load float, ptr %89, align 4, !dbg !1010
  %91 = fptoui float %90 to i8, !dbg !1011
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 99, !dbg !1012
  store i8 %91, ptr addrspace(271) %92, align 1, !dbg !1013
    #dbg_value(i32 %29, !911, !DIExpression(), !914)
  %93 = add nsw i32 %29, -2, !dbg !1014
  %94 = select i1 %30, i32 %93, i32 %29, !dbg !1014
    #dbg_value(i32 %94, !911, !DIExpression(), !914)
  %95 = getelementptr inbounds nuw i8, ptr %8, i64 8, !dbg !1016
  %96 = load float, ptr %95, align 4, !dbg !1017
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 100, !dbg !1018
  store float %96, ptr addrspace(271) %97, align 4, !dbg !1019
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 40, !dbg !1020
  store i64 %13, ptr addrspace(271) %98, align 8, !dbg !1021
  %99 = load float, ptr %6, align 4, !dbg !1022
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 56, !dbg !1023
  store float %99, ptr addrspace(271) %100, align 8, !dbg !1024
  %101 = getelementptr inbounds nuw i8, ptr %6, i64 4, !dbg !1025
  %102 = load float, ptr %101, align 4, !dbg !1026
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 60, !dbg !1027
  store float %102, ptr addrspace(271) %103, align 4, !dbg !1028
  %104 = load float, ptr %7, align 4, !dbg !1029
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 80, !dbg !1030
  store float %104, ptr addrspace(271) %105, align 8, !dbg !1031
  %106 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1032
  %107 = load float, ptr %106, align 4, !dbg !1033
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 84, !dbg !1034
  store float %107, ptr addrspace(271) %108, align 4, !dbg !1035
  %109 = load float, ptr %8, align 4, !dbg !1036
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 104, !dbg !1037
  store float %109, ptr addrspace(271) %110, align 8, !dbg !1038
  %111 = getelementptr inbounds nuw i8, ptr %8, i64 4, !dbg !1039
  %112 = load float, ptr %111, align 4, !dbg !1040
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 108, !dbg !1041
  store float %112, ptr addrspace(271) %113, align 4, !dbg !1042
  %114 = load i32, ptr %0, align 16, !dbg !1043
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 64, !dbg !1044
  %116 = load i64, ptr addrspace(271) %115, align 8, !dbg !1045
  %117 = and i32 %114, 65535, !dbg !1045
  %118 = zext nneg i32 %117 to i64, !dbg !1045
  %119 = and i64 %116, -65536, !dbg !1045
  %120 = or disjoint i64 %119, %118, !dbg !1046
  store i64 %120, ptr addrspace(271) %115, align 8, !dbg !1047
  %121 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1048
  %122 = load i32, ptr %121, align 4, !dbg !1048
  %123 = shl i32 %122, 16, !dbg !1049
  %124 = zext i32 %123 to i64, !dbg !1049
  %125 = and i64 %120, -4294901761, !dbg !1049
  %126 = or disjoint i64 %125, %124, !dbg !1050
  store i64 %126, ptr addrspace(271) %115, align 8, !dbg !1051
  %127 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1052
  %128 = load i32, ptr %127, align 8, !dbg !1052
  %129 = and i32 %128, 16777215, !dbg !1053
  %130 = zext nneg i32 %129 to i64, !dbg !1053
  %131 = shl nuw nsw i64 %130, 32, !dbg !1053
  %132 = and i64 %126, 4294967295, !dbg !1053
  %133 = or disjoint i64 %131, %132, !dbg !1054
  %134 = or disjoint i64 %133, -72057594037927936, !dbg !1055
  store i64 %134, ptr addrspace(271) %115, align 8, !dbg !1056
  %135 = load i32, ptr %1, align 16, !dbg !1057
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 88, !dbg !1058
  %137 = load i64, ptr addrspace(271) %136, align 8, !dbg !1059
  %138 = and i32 %135, 65535, !dbg !1059
  %139 = zext nneg i32 %138 to i64, !dbg !1059
  %140 = and i64 %137, -65536, !dbg !1059
  %141 = or disjoint i64 %140, %139, !dbg !1060
  store i64 %141, ptr addrspace(271) %136, align 8, !dbg !1061
  %142 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !1062
  %143 = load i32, ptr %142, align 4, !dbg !1062
  %144 = shl i32 %143, 16, !dbg !1063
  %145 = zext i32 %144 to i64, !dbg !1063
  %146 = and i64 %141, -4294901761, !dbg !1063
  %147 = or disjoint i64 %146, %145, !dbg !1064
  store i64 %147, ptr addrspace(271) %136, align 8, !dbg !1065
  %148 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1066
  %149 = load i32, ptr %148, align 8, !dbg !1066
  %150 = and i32 %149, 16777215, !dbg !1067
  %151 = zext nneg i32 %150 to i64, !dbg !1067
  %152 = shl nuw nsw i64 %151, 32, !dbg !1067
  %153 = and i64 %147, 4294967295, !dbg !1067
  %154 = or disjoint i64 %152, %153, !dbg !1068
  %155 = or disjoint i64 %154, -72057594037927936, !dbg !1069
  store i64 %155, ptr addrspace(271) %136, align 8, !dbg !1070
  %156 = load i32, ptr %2, align 16, !dbg !1071
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 112, !dbg !1072
  %158 = load i64, ptr addrspace(271) %157, align 8, !dbg !1073
  %159 = and i32 %156, 65535, !dbg !1073
  %160 = zext nneg i32 %159 to i64, !dbg !1073
  %161 = and i64 %158, -65536, !dbg !1073
  %162 = or disjoint i64 %161, %160, !dbg !1074
  store i64 %162, ptr addrspace(271) %157, align 8, !dbg !1075
  %163 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1076
  %164 = load i32, ptr %163, align 4, !dbg !1076
  %165 = shl i32 %164, 16, !dbg !1077
  %166 = zext i32 %165 to i64, !dbg !1077
  %167 = and i64 %162, -4294901761, !dbg !1077
  %168 = or disjoint i64 %167, %166, !dbg !1078
  store i64 %168, ptr addrspace(271) %157, align 8, !dbg !1079
  %169 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !1080
  %170 = load i32, ptr %169, align 8, !dbg !1080
  %171 = and i32 %170, 16777215, !dbg !1081
  %172 = zext nneg i32 %171 to i64, !dbg !1081
  %173 = shl nuw nsw i64 %172, 32, !dbg !1081
  %174 = and i64 %168, 4294967295, !dbg !1081
  %175 = or disjoint i64 %173, %174, !dbg !1082
  %176 = or disjoint i64 %175, -72057594037927936, !dbg !1083
  store i64 %176, ptr addrspace(271) %157, align 8, !dbg !1084
  %177 = icmp slt i32 %12, 0, !dbg !1085
  br i1 %177, label %178, label %180, !dbg !1087

178:                                              ; preds = %26
  %179 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1088
    #dbg_value(ptr addrspace(271) %189, !913, !DIExpression(), !914)
  br label %187, !dbg !1090

180:                                              ; preds = %26
  %181 = icmp samesign ugt i32 %12, 4095, !dbg !1091
  %182 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !1093
    #dbg_value(ptr addrspace(271) %189, !913, !DIExpression(), !914)
    #dbg_value(ptr addrspace(271) %189, !913, !DIExpression(), !914)
  br i1 %181, label %183, label %185, !dbg !1094

183:                                              ; preds = %180
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 65520, !dbg !1095
  br label %187, !dbg !1097

185:                                              ; preds = %180
  %186 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %182, i32 %12, !dbg !1098
  br label %187

187:                                              ; preds = %183, %185, %178
  %188 = phi ptr addrspace(271) [ %184, %183 ], [ %186, %185 ], [ %179, %178 ]
  %189 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %188, i32 %94, !dbg !1100
    #dbg_value(ptr addrspace(271) %189, !913, !DIExpression(), !914)
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 4, !dbg !1101
  %191 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !1101
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 4, !dbg !1102
  store ptr addrspace(271) %31, ptr addrspace(271) %192, align 4, !dbg !1103
  store ptr addrspace(271) %31, ptr addrspace(271) %190, align 4, !dbg !1104
  br label %193, !dbg !1105

193:                                              ; preds = %22, %187
  ret void, !dbg !1106
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBubble_StartBurst(i32 noundef %0) local_unnamed_addr #0 !dbg !1107 {
    #dbg_value(i32 %0, !1111, !DIExpression(), !1122)
  %2 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1123
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1125
  br i1 %3, label %26, label %4, !dbg !1126

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !1127
  %6 = getelementptr inbounds %struct.EftBubbleChr, ptr addrspace(271) %5, i32 %0, !dbg !1128
    #dbg_value(ptr addrspace(271) %6, !1112, !DIExpression(), !1122)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !1129
  %8 = load i8, ptr addrspace(271) %7, align 4, !dbg !1131
  %9 = and i8 %8, 2, !dbg !1132
  %10 = icmp eq i8 %9, 0, !dbg !1132
  br i1 %10, label %11, label %26, !dbg !1133

11:                                               ; preds = %4
  %12 = tail call float @BtlCharApi_GetSpeed(i32 noundef %0) #14, !dbg !1134
  %13 = fmul float %12, 5.000000e+00, !dbg !1135
    #dbg_value(float %13, !1121, !DIExpression(), !1122)
  store i32 %0, ptr addrspace(271) %6, align 4, !dbg !1136
  %14 = fcmp olt float %13, 4.000000e+01, !dbg !1137
  br i1 %14, label %15, label %17, !dbg !1139

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !1140
  store float 4.000000e+01, ptr addrspace(271) %16, align 4, !dbg !1142
  br label %22, !dbg !1143

17:                                               ; preds = %11
  %18 = fcmp ogt float %13, 6.000000e+01, !dbg !1144
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 8, !dbg !1146
  br i1 %18, label %20, label %21, !dbg !1147

20:                                               ; preds = %17
  store float 6.000000e+01, ptr addrspace(271) %19, align 4, !dbg !1148
  br label %22, !dbg !1150

21:                                               ; preds = %17
  store float %13, ptr addrspace(271) %19, align 4, !dbg !1151
  br label %22

22:                                               ; preds = %20, %21, %15
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !1153
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !1154
  %24 = load i8, ptr addrspace(271) %7, align 4, !dbg !1155
  %25 = or i8 %24, 2, !dbg !1156
  store i8 %25, ptr addrspace(271) %7, align 4, !dbg !1157
  br label %26, !dbg !1158

26:                                               ; preds = %4, %1, %22
  %27 = phi i32 [ 1, %22 ], [ 0, %1 ], [ 0, %4 ], !dbg !1122
  ret i32 %27, !dbg !1159
}

; Function Attrs: noimplicitfloat
declare !dbg !1160 dso_local float @BtlCharApi_GetSpeed(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftBubble_OnBlastRecord(ptr noundef readnone captures(none) %0) local_unnamed_addr #3 !dbg !1163 {
    #dbg_value(ptr %0, !1167, !DIExpression(), !1168)
  ret void, !dbg !1169
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_Init(ptr noundef %0) local_unnamed_addr #0 !dbg !1170 {
    #dbg_value(ptr %0, !1187, !DIExpression(), !1211)
  %2 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1212
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1213
  br i1 %3, label %4, label %10, !dbg !1214

4:                                                ; preds = %1
    #dbg_value(i64 624, !1189, !DIExpression(), !1215)
  %5 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !1216
    #dbg_value(i32 %5, !1193, !DIExpression(), !1215)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 624) #14, !dbg !1217
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1218
  store ptr addrspace(271) %7, ptr @gEftBubble, align 4, !dbg !1219
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 624) #14, !dbg !1220
  %9 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1221
  br label %10, !dbg !1222

10:                                               ; preds = %4, %1
  %11 = phi ptr addrspace(271) [ %9, %4 ], [ %2, %1 ], !dbg !1221
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 8, !dbg !1223
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !1224
  br i1 %13, label %14, label %24, !dbg !1225

14:                                               ; preds = %10
    #dbg_value(i64 192, !1194, !DIExpression(), !1226)
  %15 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !1227
    #dbg_value(i32 %15, !1198, !DIExpression(), !1226)
  %16 = tail call ptr @BtlPool_Alloc(i32 noundef %15, i32 noundef 192) #14, !dbg !1228
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !1229
  %18 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1230
  store ptr addrspace(271) %17, ptr addrspace(271) %18, align 8, !dbg !1231
  %19 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1232
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 8, !dbg !1233
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1232
  %22 = tail call ptr @memset(ptr noundef %21, i32 noundef 0, i32 noundef 192) #14, !dbg !1234
  %23 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1235
  br label %24, !dbg !1236

24:                                               ; preds = %14, %10
  %25 = phi ptr addrspace(271) [ %23, %14 ], [ %11, %10 ], !dbg !1235
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !1237
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !1237
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !1238
  br i1 %28, label %29, label %40, !dbg !1239

29:                                               ; preds = %24
    #dbg_value(i64 11200, !1199, !DIExpression(), !1240)
  %30 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !1241
    #dbg_value(i32 %30, !1203, !DIExpression(), !1240)
  %31 = tail call ptr @BtlPool_Alloc(i32 noundef %30, i32 noundef 11200) #14, !dbg !1242
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !1243
  %33 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1244
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 4, !dbg !1245
  store ptr addrspace(271) %32, ptr addrspace(271) %34, align 4, !dbg !1246
  %35 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1247
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !1248
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !1248
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !1247
  %39 = tail call ptr @memset(ptr noundef %38, i32 noundef 0, i32 noundef 11200) #14, !dbg !1249
  br label %40, !dbg !1250

40:                                               ; preds = %29, %24
  %41 = tail call ptr @BtlScene_GetStageData() #14, !dbg !1251
    #dbg_value(ptr addrspace(271) poison, !1188, !DIExpression(), !1211)
  %42 = tail call i32 @BtlScene_GetPackEntrySize(ptr noundef %41, i32 noundef 18) #14, !dbg !1252
  %43 = icmp sgt i32 %42, 0, !dbg !1253
  br i1 %43, label %44, label %53, !dbg !1254

44:                                               ; preds = %40
  %45 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %41, i32 noundef 18) #14, !dbg !1255
    #dbg_value(ptr %45, !1204, !DIExpression(), !1256)
  %46 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1257
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 104, !dbg !1258
    #dbg_value(ptr addrspace(271) %47, !1209, !DIExpression(), !1256)
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !1259
  tail call void @EftTexSet_Load32(ptr noundef %48, ptr noundef %45) #14, !dbg !1260
  %49 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1261
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 616, !dbg !1263
  %51 = load i32, ptr addrspace(271) %50, align 8, !dbg !1263
  %52 = icmp slt i32 %51, 6, !dbg !1264
  br i1 %52, label %53, label %54, !dbg !1265

53:                                               ; preds = %40, %44
  tail call void @BtlTask_SetDead(ptr noundef %0) #14, !dbg !1266
  br label %54, !dbg !1267

54:                                               ; preds = %53, %44
  ret void, !dbg !1267
}

; Function Attrs: noimplicitfloat
declare !dbg !1268 dso_local i32 @BtlPool_GetCurrent() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1271 dso_local ptr @BtlPool_Alloc(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1274 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1277 dso_local ptr @BtlScene_GetStageData() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1280 dso_local i32 @BtlScene_GetPackEntrySize(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1283 dso_local ptr @BtlScene_GetPackEntry(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1286 dso_local void @EftTexSet_Load32(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1290 dso_local void @BtlTask_SetDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_Term() local_unnamed_addr #0 !dbg !1291 {
  %1 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1350
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !1351
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1351
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1352
  br i1 %4, label %11, label %5, !dbg !1353

5:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %3, !1293, !DIExpression(), !1354)
  %6 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !1355
    #dbg_value(i32 %6, !1325, !DIExpression(), !1354)
  %7 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1356
  tail call void @BtlPool_Free(i32 noundef %6, ptr noundef %7) #14, !dbg !1357
  %8 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1358
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !1359
  store ptr addrspace(271) null, ptr addrspace(271) %9, align 4, !dbg !1360
  %10 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1361
  br label %11, !dbg !1362

11:                                               ; preds = %5, %0
  %12 = phi ptr addrspace(271) [ %10, %5 ], [ %1, %0 ], !dbg !1361
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 8, !dbg !1363
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !1364
  br i1 %14, label %20, label %15, !dbg !1365

15:                                               ; preds = %11
    #dbg_value(ptr addrspace(271) %13, !1326, !DIExpression(), !1366)
  %16 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !1367
    #dbg_value(i32 %16, !1330, !DIExpression(), !1366)
  %17 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1368
  tail call void @BtlPool_Free(i32 noundef %16, ptr noundef %17) #14, !dbg !1369
  %18 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1370
  store ptr addrspace(271) null, ptr addrspace(271) %18, align 8, !dbg !1371
  %19 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1372
  br label %20, !dbg !1373

20:                                               ; preds = %15, %11
  %21 = phi ptr addrspace(271) [ %19, %15 ], [ %12, %11 ], !dbg !1372
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !1374
  br i1 %22, label %26, label %23, !dbg !1375

23:                                               ; preds = %20
    #dbg_value(ptr addrspace(271) %21, !1331, !DIExpression(), !1376)
  %24 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !1377
    #dbg_value(i32 %24, !1349, !DIExpression(), !1376)
  %25 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1378
  tail call void @BtlPool_Free(i32 noundef %24, ptr noundef %25) #14, !dbg !1379
  store ptr addrspace(271) null, ptr @gEftBubble, align 4, !dbg !1380
  br label %26, !dbg !1381

26:                                               ; preds = %23, %20
  ret void, !dbg !1382
}

; Function Attrs: noimplicitfloat
declare !dbg !1383 dso_local void @BtlPool_Free(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_Update() local_unnamed_addr #0 !dbg !1386 {
  tail call void @EftBubble_UpdateChrs() #15, !dbg !1387
  tail call void @EftBubble_UpdateAmbient() #15, !dbg !1388
  %1 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1389
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 8, !dbg !1390
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1391
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !1392
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1393
    #dbg_value(ptr %3, !1394, !DIExpression(), !1404)
    #dbg_value(ptr %5, !1400, !DIExpression(), !1404)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 16, !dbg !1406
  %7 = load i32, ptr addrspace(271) %6, align 8, !dbg !1406
  %8 = icmp eq i32 %7, 0, !dbg !1408
  br i1 %8, label %47, label %9, !dbg !1409

9:                                                ; preds = %0
  %10 = tail call ptr @Battle_GetWork() #14, !dbg !1410
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 6640, !dbg !1412
  %12 = load i64, ptr %11, align 8, !dbg !1412
  %13 = and i64 %12, 256, !dbg !1413
  %14 = icmp eq i64 %13, 0, !dbg !1414
  br i1 %14, label %15, label %47, !dbg !1415

15:                                               ; preds = %9
  %16 = load ptr addrspace(271), ptr %3, align 4, !dbg !1416
    #dbg_value(ptr addrspace(271) %16, !1401, !DIExpression(), !1404)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1417
  br i1 %17, label %47, label %18, !dbg !1418

18:                                               ; preds = %15, %45
  %19 = phi ptr addrspace(271) [ %23, %45 ], [ %16, %15 ]
    #dbg_value(ptr addrspace(271) %19, !1401, !DIExpression(), !1404)
    #dbg_value(ptr addrspace(271) %19, !1402, !DIExpression(), !1404)
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1419
  %21 = tail call i32 @EftBubble_Step(ptr noundef %20) #15, !dbg !1421
    #dbg_value(i32 %21, !1403, !DIExpression(), !1404)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 96, !dbg !1422
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1423
    #dbg_value(ptr addrspace(271) %23, !1401, !DIExpression(), !1404)
  %24 = icmp eq i32 %21, 0, !dbg !1424
  br i1 %24, label %45, label %25, !dbg !1426

25:                                               ; preds = %18
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 88, !dbg !1427
  store i32 0, ptr addrspace(271) %26, align 4, !dbg !1429
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 92, !dbg !1430
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !1430
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !1432
  br i1 %29, label %30, label %31, !dbg !1433

30:                                               ; preds = %25
  store ptr addrspace(271) %23, ptr %3, align 4, !dbg !1434
  br label %33, !dbg !1436

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 96, !dbg !1437
  store ptr addrspace(271) %23, ptr addrspace(271) %32, align 4, !dbg !1439
  br label %33

33:                                               ; preds = %31, %30
  %34 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1440
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !1442
  %36 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !1443
  br i1 %35, label %37, label %38, !dbg !1444

37:                                               ; preds = %33
  store ptr addrspace(271) %36, ptr %5, align 4, !dbg !1445
  br label %40, !dbg !1447

38:                                               ; preds = %33
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 92, !dbg !1448
  store ptr addrspace(271) %36, ptr addrspace(271) %39, align 4, !dbg !1450
  br label %40

40:                                               ; preds = %38, %37
  store ptr addrspace(271) null, ptr addrspace(271) %27, align 4, !dbg !1451
  store ptr addrspace(271) null, ptr addrspace(271) %22, align 4, !dbg !1452
  %41 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1453
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 16, !dbg !1454
  %43 = load i32, ptr addrspace(271) %42, align 8, !dbg !1455
  %44 = add nsw i32 %43, -1, !dbg !1456
  store i32 %44, ptr addrspace(271) %42, align 8, !dbg !1457
  br label %45, !dbg !1458

45:                                               ; preds = %40, %18
    #dbg_value(ptr addrspace(271) %23, !1401, !DIExpression(), !1404)
  %46 = icmp eq ptr addrspace(271) %23, null, !dbg !1459
  br i1 %46, label %47, label %18, !dbg !1460, !llvm.loop !1461

47:                                               ; preds = %45, %0, %9, %15
  ret void, !dbg !1464
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_UpdateChrs() local_unnamed_addr #0 !dbg !1465 {
  %1 = tail call ptr @Battle_GetWork() #14, !dbg !1469
  %2 = getelementptr inbounds nuw i8, ptr %1, i64 6640, !dbg !1471
  %3 = load i64, ptr %2, align 8, !dbg !1471
  %4 = and i64 %3, 256, !dbg !1472
  %5 = icmp eq i64 %4, 0, !dbg !1473
  br i1 %5, label %6, label %45, !dbg !1474

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1475
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 8, !dbg !1476
    #dbg_value(ptr addrspace(271) %8, !1467, !DIExpression(), !1477)
    #dbg_value(i32 0, !1468, !DIExpression(), !1477)
  br label %9, !dbg !1478

9:                                                ; preds = %6, %41
  %10 = phi i32 [ 0, %6 ], [ %42, %41 ]
  %11 = phi ptr addrspace(271) [ %8, %6 ], [ %43, %41 ]
    #dbg_value(i32 %10, !1468, !DIExpression(), !1477)
    #dbg_value(ptr addrspace(271) %11, !1467, !DIExpression(), !1477)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !1479
  %13 = load i8, ptr addrspace(271) %12, align 4, !dbg !1483
  %14 = and i8 %13, 1, !dbg !1483
  %15 = icmp eq i8 %14, 0, !dbg !1484
  br i1 %15, label %20, label %16, !dbg !1485

16:                                               ; preds = %9
  %17 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1486
    #dbg_value(ptr %17, !1488, !DIExpression(), !1494)
  %18 = load i32, ptr %17, align 4, !dbg !1496
  tail call void @EftBubble_EmitBody(i32 noundef %18, i32 noundef 20, i32 noundef %18) #15, !dbg !1497
  %19 = load i8, ptr addrspace(271) %12, align 4, !dbg !1498
  br label %20, !dbg !1500

20:                                               ; preds = %16, %9
  %21 = phi i8 [ %19, %16 ], [ %13, %9 ], !dbg !1498
  %22 = and i8 %21, 2, !dbg !1501
  %23 = icmp eq i8 %22, 0, !dbg !1501
  br i1 %23, label %41, label %24, !dbg !1502

24:                                               ; preds = %20
  %25 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1503
    #dbg_value(ptr %25, !1505, !DIExpression(), !1508)
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 8, !dbg !1510
  %27 = load float, ptr %26, align 4, !dbg !1510
  %28 = fcmp ogt float %27, 0.000000e+00, !dbg !1512
  br i1 %28, label %29, label %34, !dbg !1513

29:                                               ; preds = %24
  %30 = load i32, ptr %25, align 4, !dbg !1514
  %31 = fptosi float %27 to i32, !dbg !1516
  tail call void @EftBubble_EmitBurst(i32 noundef %30, i32 noundef %31) #15, !dbg !1517
  %32 = load float, ptr %26, align 4, !dbg !1518
  %33 = fadd float %32, -8.000000e+00, !dbg !1519
  br label %39, !dbg !1520

34:                                               ; preds = %24
  %35 = getelementptr inbounds nuw i8, ptr %25, i64 12, !dbg !1521
  %36 = addrspacecast ptr %35 to ptr addrspace(271), !dbg !1523
  %37 = load i8, ptr addrspace(271) %36, align 4, !dbg !1524
  %38 = and i8 %37, -3, !dbg !1524
  store i8 %38, ptr addrspace(271) %36, align 4, !dbg !1525
  br label %39

39:                                               ; preds = %29, %34
  %40 = phi float [ %33, %29 ], [ 0.000000e+00, %34 ], !dbg !1526
  store float %40, ptr %26, align 4, !dbg !1526
  br label %41, !dbg !1527

41:                                               ; preds = %20, %39
  %42 = add nuw nsw i32 %10, 1, !dbg !1528
    #dbg_value(i32 %42, !1468, !DIExpression(), !1477)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 16, !dbg !1529
    #dbg_value(ptr addrspace(271) %43, !1467, !DIExpression(), !1477)
  %44 = icmp eq i32 %42, 12, !dbg !1530
  br i1 %44, label %45, label %9, !dbg !1531, !llvm.loop !1532

45:                                               ; preds = %41, %0
  ret void, !dbg !1535
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_UpdateAmbient() local_unnamed_addr #0 !dbg !1536 {
  %1 = alloca float, align 4, !DIAssignID !1542
    #dbg_assign(i1 poison, !1538, !DIExpression(), !1542, ptr %1, !DIExpression(), !1543)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !1544
  store float 0.000000e+00, ptr %1, align 4, !dbg !1545, !DIAssignID !1546
    #dbg_assign(float 0.000000e+00, !1538, !DIExpression(), !1546, ptr %1, !DIExpression(), !1543)
  %2 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1547
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1549
  br i1 %3, label %84, label %4, !dbg !1550

4:                                                ; preds = %0
  %5 = tail call ptr @Battle_GetWork() #14, !dbg !1551
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 6640, !dbg !1553
  %7 = load i64, ptr %6, align 8, !dbg !1553
  %8 = and i64 %7, 256, !dbg !1554
  %9 = icmp eq i64 %8, 0, !dbg !1555
  br i1 %9, label %10, label %84, !dbg !1556

10:                                               ; preds = %4
  %11 = tail call i32 @Battle_IsSplitScreen() #14, !dbg !1557
  %12 = icmp eq i32 %11, 0, !dbg !1559
  br i1 %12, label %13, label %84, !dbg !1560

13:                                               ; preds = %10
  %14 = call i32 @EftWater_GetSurfaceY(ptr noundef nonnull %1) #14, !dbg !1561
  %15 = call i32 @Battle_IsSplitScreen() #14, !dbg !1562
  %16 = icmp eq i32 %15, 0, !dbg !1562
    #dbg_value(i32 poison, !1540, !DIExpression(), !1543)
  %17 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1563
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 8, !dbg !1564
    #dbg_value(ptr addrspace(271) %18, !1539, !DIExpression(), !1543)
    #dbg_value(i32 0, !1541, !DIExpression(), !1543)
    #dbg_value(i32 0, !1541, !DIExpression(), !1543)
  %19 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1565
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 2436, !dbg !1569
  %21 = load float, ptr addrspace(271) %20, align 4, !dbg !1569
  %22 = load float, ptr %1, align 4, !dbg !1570
  %23 = fcmp olt float %21, %22, !dbg !1571
  br i1 %23, label %50, label %24, !dbg !1572

24:                                               ; preds = %13
  %25 = call i32 @Port_Rand() #14, !dbg !1573
  %26 = and i32 %25, 3, !dbg !1575
  %27 = icmp eq i32 %26, 0, !dbg !1576
  %28 = select i1 %27, float 0x3FB9999980000000, float 0x3FA9999980000000, !dbg !1576
  %29 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1577
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 96, !dbg !1578
  %31 = load float, ptr addrspace(271) %30, align 4, !dbg !1579
  %32 = fadd float %31, %28, !dbg !1580
  store float %32, ptr addrspace(271) %30, align 4, !dbg !1581
  %33 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1582
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 96, !dbg !1584
  %35 = load float, ptr addrspace(271) %34, align 4, !dbg !1582
  %36 = fcmp ogt float %35, 1.000000e+00, !dbg !1585
  br i1 %36, label %37, label %39, !dbg !1586

37:                                               ; preds = %24
  %38 = fadd float %35, -1.000000e+00, !dbg !1587
  store float %38, ptr addrspace(271) %34, align 4, !dbg !1589
  call void @EftBubble_EmitCamera(i32 noundef 0) #15, !dbg !1590
  br label %39, !dbg !1591

39:                                               ; preds = %37, %24
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !1592
  %41 = load i8, ptr addrspace(271) %40, align 4, !dbg !1594
  %42 = and i8 %41, 1, !dbg !1594
  %43 = icmp eq i8 %42, 0, !dbg !1595
  br i1 %43, label %44, label %50, !dbg !1596

44:                                               ; preds = %39
  %45 = load i32, ptr addrspace(271) %18, align 4, !dbg !1597
  %46 = call i32 @BtlCharApi_IsInWater(i32 noundef %45) #14, !dbg !1600
  %47 = icmp eq i32 %46, 0, !dbg !1601
  br i1 %47, label %50, label %48, !dbg !1602

48:                                               ; preds = %44
  %49 = load i32, ptr addrspace(271) %18, align 4, !dbg !1603
  call void @EftBubble_EmitBody(i32 noundef %49, i32 noundef 120, i32 noundef 0) #15, !dbg !1605
  br label %50, !dbg !1606

50:                                               ; preds = %48, %44, %39, %13
    #dbg_value(i32 0, !1541, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1543)
  br i1 %16, label %84, label %51, !dbg !1607

51:                                               ; preds = %50
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 16
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 28
    #dbg_value(i32 1, !1541, !DIExpression(), !1543)
  %54 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !1565
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 3092, !dbg !1569
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !1569
  %57 = load float, ptr %1, align 4, !dbg !1570
  %58 = fcmp olt float %56, %57, !dbg !1608
  br i1 %58, label %84, label %59, !dbg !1609

59:                                               ; preds = %51
  %60 = call i32 @Port_Rand() #14, !dbg !1573
  %61 = and i32 %60, 3, !dbg !1575
  %62 = icmp eq i32 %61, 0, !dbg !1576
  %63 = select i1 %62, float 0x3FB9999980000000, float 0x3FA9999980000000, !dbg !1576
  %64 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1577
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 100, !dbg !1577
  %66 = load float, ptr addrspace(271) %65, align 4, !dbg !1579
  %67 = fadd float %66, %63, !dbg !1610
  store float %67, ptr addrspace(271) %65, align 4, !dbg !1611
  %68 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1582
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 100, !dbg !1582
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !1582
  %71 = fcmp ogt float %70, 1.000000e+00, !dbg !1612
  br i1 %71, label %72, label %74, !dbg !1613

72:                                               ; preds = %59
  %73 = fadd float %70, -1.000000e+00, !dbg !1614
  store float %73, ptr addrspace(271) %69, align 4, !dbg !1615
  call void @EftBubble_EmitCamera(i32 noundef 1) #15, !dbg !1590
  br label %74, !dbg !1591

74:                                               ; preds = %72, %59
  %75 = load i8, ptr addrspace(271) %53, align 4, !dbg !1594
  %76 = and i8 %75, 1, !dbg !1594
  %77 = icmp eq i8 %76, 0, !dbg !1616
  br i1 %77, label %78, label %84, !dbg !1617

78:                                               ; preds = %74
  %79 = load i32, ptr addrspace(271) %52, align 4, !dbg !1597
  %80 = call i32 @BtlCharApi_IsInWater(i32 noundef %79) #14, !dbg !1600
  %81 = icmp eq i32 %80, 0, !dbg !1618
  br i1 %81, label %84, label %82, !dbg !1619

82:                                               ; preds = %78
  %83 = load i32, ptr addrspace(271) %52, align 4, !dbg !1603
  call void @EftBubble_EmitBody(i32 noundef %83, i32 noundef 120, i32 noundef 1) #15, !dbg !1605
  br label %84, !dbg !1606

84:                                               ; preds = %50, %74, %82, %78, %51, %10, %4, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !1620
  ret void, !dbg !1621
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_UpdateList(ptr noundef captures(none) %0, ptr noundef writeonly captures(none) %1) local_unnamed_addr #0 !dbg !1395 {
    #dbg_value(ptr %0, !1394, !DIExpression(), !1622)
    #dbg_value(ptr %1, !1400, !DIExpression(), !1622)
  %3 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1623
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1624
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !1624
  %6 = icmp eq i32 %5, 0, !dbg !1625
  br i1 %6, label %45, label %7, !dbg !1626

7:                                                ; preds = %2
  %8 = tail call ptr @Battle_GetWork() #14, !dbg !1627
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 6640, !dbg !1628
  %10 = load i64, ptr %9, align 8, !dbg !1628
  %11 = and i64 %10, 256, !dbg !1629
  %12 = icmp eq i64 %11, 0, !dbg !1630
  br i1 %12, label %13, label %45, !dbg !1631

13:                                               ; preds = %7
  %14 = load ptr addrspace(271), ptr %0, align 4, !dbg !1632
    #dbg_value(ptr addrspace(271) %14, !1401, !DIExpression(), !1622)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !1633
  br i1 %15, label %45, label %16, !dbg !1634

16:                                               ; preds = %13, %43
  %17 = phi ptr addrspace(271) [ %21, %43 ], [ %14, %13 ]
    #dbg_value(ptr addrspace(271) %17, !1401, !DIExpression(), !1622)
    #dbg_value(ptr addrspace(271) %17, !1402, !DIExpression(), !1622)
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1635
  %19 = tail call i32 @EftBubble_Step(ptr noundef %18) #15, !dbg !1636
    #dbg_value(i32 %19, !1403, !DIExpression(), !1622)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 96, !dbg !1637
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !1638
    #dbg_value(ptr addrspace(271) %21, !1401, !DIExpression(), !1622)
  %22 = icmp eq i32 %19, 0, !dbg !1639
  br i1 %22, label %43, label %23, !dbg !1640

23:                                               ; preds = %16
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 88, !dbg !1641
  store i32 0, ptr addrspace(271) %24, align 4, !dbg !1642
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 92, !dbg !1643
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !1643
  %27 = icmp eq ptr addrspace(271) %26, null, !dbg !1644
  br i1 %27, label %28, label %29, !dbg !1645

28:                                               ; preds = %23
  store ptr addrspace(271) %21, ptr %0, align 4, !dbg !1646
  br label %31, !dbg !1647

29:                                               ; preds = %23
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 96, !dbg !1648
  store ptr addrspace(271) %21, ptr addrspace(271) %30, align 4, !dbg !1649
  br label %31

31:                                               ; preds = %29, %28
  %32 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !1650
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !1651
  %34 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !1652
  br i1 %33, label %35, label %36, !dbg !1653

35:                                               ; preds = %31
  store ptr addrspace(271) %34, ptr %1, align 4, !dbg !1654
  br label %38, !dbg !1655

36:                                               ; preds = %31
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 92, !dbg !1656
  store ptr addrspace(271) %34, ptr addrspace(271) %37, align 4, !dbg !1657
  br label %38

38:                                               ; preds = %36, %35
  store ptr addrspace(271) null, ptr addrspace(271) %25, align 4, !dbg !1658
  store ptr addrspace(271) null, ptr addrspace(271) %20, align 4, !dbg !1659
  %39 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1660
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 16, !dbg !1661
  %41 = load i32, ptr addrspace(271) %40, align 8, !dbg !1662
  %42 = add nsw i32 %41, -1, !dbg !1663
  store i32 %42, ptr addrspace(271) %40, align 8, !dbg !1664
  br label %43, !dbg !1665

43:                                               ; preds = %38, %16
    #dbg_value(ptr addrspace(271) %21, !1401, !DIExpression(), !1622)
  %44 = icmp eq ptr addrspace(271) %21, null, !dbg !1666
  br i1 %44, label %45, label %16, !dbg !1667, !llvm.loop !1668

45:                                               ; preds = %43, %13, %7, %2
  ret void, !dbg !1671
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_PostUpdate() local_unnamed_addr #0 !dbg !1672 {
  tail call void @EftBubble_SetTexMode(i32 noundef 1, i32 noundef 0) #15, !dbg !1673
  ret void, !dbg !1674
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_SetTexMode(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1675 {
    #dbg_value(i32 %0, !1679, !DIExpression(), !1682)
    #dbg_value(i32 %1, !1680, !DIExpression(), !1682)
  %3 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1683
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1685
  %5 = load i32, ptr addrspace(271) %4, align 8, !dbg !1685
  %6 = icmp eq i32 %5, 0, !dbg !1686
  br i1 %6, label %31, label %7, !dbg !1687

7:                                                ; preds = %2
    #dbg_value(i32 5, !1681, !DIExpression(), !1682)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 184, !dbg !1688
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1692
  %10 = tail call i64 @EftVram_AddTex(ptr noundef %9, i32 noundef %0, i32 noundef %1) #14, !dbg !1693
  %11 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1694
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 184, !dbg !1694
  store i64 %10, ptr addrspace(271) %12, align 8, !dbg !1695
    #dbg_value(i32 6, !1681, !DIExpression(), !1682)
  %13 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1688
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 200, !dbg !1688
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1692
  %16 = tail call i64 @EftVram_AddTex(ptr noundef %15, i32 noundef %0, i32 noundef %1) #14, !dbg !1696
  %17 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1694
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 200, !dbg !1694
  store i64 %16, ptr addrspace(271) %18, align 8, !dbg !1697
    #dbg_value(i32 7, !1681, !DIExpression(), !1682)
  %19 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1688
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 216, !dbg !1688
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1692
  %22 = tail call i64 @EftVram_AddTex(ptr noundef %21, i32 noundef %0, i32 noundef %1) #14, !dbg !1698
  %23 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1694
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 216, !dbg !1694
  store i64 %22, ptr addrspace(271) %24, align 8, !dbg !1699
    #dbg_value(i32 8, !1681, !DIExpression(), !1682)
  %25 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1688
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 232, !dbg !1688
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !1692
  %28 = tail call i64 @EftVram_AddTex(ptr noundef %27, i32 noundef %0, i32 noundef %1) #14, !dbg !1700
  %29 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1694
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 232, !dbg !1694
  store i64 %28, ptr addrspace(271) %30, align 8, !dbg !1701
    #dbg_value(i32 9, !1681, !DIExpression(), !1682)
  br label %31, !dbg !1702

31:                                               ; preds = %7, %2
  ret void, !dbg !1702
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_Draw() local_unnamed_addr #0 !dbg !1703 {
  %1 = tail call i32 @EftStage_IsDrawOn() #14, !dbg !1704
  %2 = icmp eq i32 %1, 0, !dbg !1706
  br i1 %2, label %23, label %3, !dbg !1707

3:                                                ; preds = %0
  %4 = tail call i32 @BtlStage_IsReady() #14, !dbg !1708
  %5 = icmp eq i32 %4, 0, !dbg !1711
  br i1 %5, label %23, label %6, !dbg !1712

6:                                                ; preds = %3
  %7 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1713
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !1715
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1716
  %10 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1717
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 64, !dbg !1718
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !1719
  tail call void @Mtx_InverseRT(ptr noundef %9, ptr noundef %12) #14, !dbg !1720
  %13 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1721
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 88, !dbg !1721
  store float 0.000000e+00, ptr addrspace(271) %14, align 8, !dbg !1722
  %15 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1723
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 84, !dbg !1723
  store float 0.000000e+00, ptr addrspace(271) %16, align 4, !dbg !1724
  %17 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1725
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 80, !dbg !1725
  store float 0.000000e+00, ptr addrspace(271) %18, align 8, !dbg !1726
  %19 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1727
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !1728
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 8, !dbg !1728
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1727
  tail call void @EftBubble_DrawList(ptr noundef %22) #15, !dbg !1729
  br label %23, !dbg !1730

23:                                               ; preds = %3, %6, %0
  ret void, !dbg !1731
}

; Function Attrs: noimplicitfloat
declare !dbg !1732 dso_local i32 @EftStage_IsDrawOn() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1733 dso_local i32 @BtlStage_IsReady() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_DrawList(ptr noundef %0) local_unnamed_addr #0 !dbg !1734 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !1742
    #dbg_assign(i1 poison, !1740, !DIExpression(), !1742, ptr %2, !DIExpression(), !1743)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1744
    #dbg_assign(i1 poison, !1741, !DIExpression(), !1744, ptr %3, !DIExpression(), !1743)
  %4 = alloca %struct.Vec4, align 4
  %5 = alloca %struct.Mtx44, align 4
    #dbg_value(ptr %0, !1739, !DIExpression(), !1743)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !1745
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !1746
  %6 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !1747
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 320, !dbg !1748
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1749
  call void @Mtx_Copy(ptr noundef nonnull %2, ptr noundef %8) #14, !dbg !1750
  %9 = icmp eq ptr %0, null, !dbg !1751
  br i1 %9, label %52, label %10, !dbg !1753

10:                                               ; preds = %1, %47
  %11 = phi ptr [ %50, %47 ], [ %0, %1 ]
    #dbg_value(ptr %11, !1739, !DIExpression(), !1743)
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 88, !dbg !1754
  %13 = load i32, ptr %12, align 4, !dbg !1754
  %14 = icmp eq i32 %13, 0, !dbg !1757
  br i1 %14, label %47, label %15, !dbg !1758

15:                                               ; preds = %10
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %11) #14, !dbg !1759
  %16 = getelementptr inbounds nuw i8, ptr %11, i64 76, !dbg !1761
  %17 = load i32, ptr %16, align 4, !dbg !1761
  %18 = call i32 @BtlScene_IsSecondView() #14, !dbg !1763
  %19 = icmp eq i32 %17, %18, !dbg !1764
  br i1 %19, label %23, label %20, !dbg !1765

20:                                               ; preds = %15
  %21 = load i32, ptr %16, align 4, !dbg !1766
  %22 = icmp eq i32 %21, -1, !dbg !1767
  br i1 %22, label %23, label %47, !dbg !1768

23:                                               ; preds = %20, %15
  %24 = getelementptr inbounds nuw i8, ptr %11, i64 36, !dbg !1769
  %25 = load float, ptr %24, align 4, !dbg !1769
  %26 = getelementptr inbounds nuw i8, ptr %11, i64 40, !dbg !1771
  %27 = load float, ptr %26, align 4, !dbg !1771
  %28 = getelementptr inbounds nuw i8, ptr %11, i64 80, !dbg !1772
  %29 = load i8, ptr %28, align 4, !dbg !1772
  %30 = getelementptr inbounds nuw i8, ptr %11, i64 81, !dbg !1773
  %31 = load i8, ptr %30, align 1, !dbg !1773
  %32 = getelementptr inbounds nuw i8, ptr %11, i64 82, !dbg !1774
  %33 = load i8, ptr %32, align 2, !dbg !1774
  %34 = getelementptr inbounds nuw i8, ptr %11, i64 44, !dbg !1775
  %35 = load float, ptr %34, align 4, !dbg !1775
  %36 = fptoui float %35 to i32, !dbg !1776
  %37 = trunc i32 %36 to i8, !dbg !1776
  %38 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !1777
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 104, !dbg !1778
  %40 = getelementptr inbounds nuw i8, ptr %11, i64 83, !dbg !1779
  %41 = load i8, ptr %40, align 1, !dbg !1779
  %42 = zext i8 %41 to i32, !dbg !1777
  %43 = getelementptr inbounds nuw %struct.EftBTex, ptr addrspace(271) %39, i32 %42, !dbg !1777
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !1780
  %45 = getelementptr inbounds nuw i8, ptr %11, i64 84, !dbg !1781
  %46 = load i8, ptr %45, align 4, !dbg !1781
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1782
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %4, ptr noundef nonnull align 4 dereferenceable(16) %3, i64 16, i1 false), !dbg !1782
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !1782
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(64) %5, ptr noundef nonnull align 4 dereferenceable(64) %2, i64 64, i1 false), !dbg !1782
  call void @EftBubble_DrawOne(ptr dead_on_return noundef nonnull %4, ptr dead_on_return noundef nonnull %5, float noundef %25, float noundef %27, i8 noundef %29, i8 noundef %31, i8 noundef %33, i8 noundef %37, ptr noundef %44, i8 noundef %46) #15, !dbg !1782
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1782
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !1782
  br label %47, !dbg !1783

47:                                               ; preds = %10, %23, %20
  %48 = getelementptr inbounds nuw i8, ptr %11, i64 96, !dbg !1784
  %49 = load ptr addrspace(271), ptr %48, align 4, !dbg !1785
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !1786
    #dbg_value(ptr %50, !1739, !DIExpression(), !1743)
  %51 = icmp eq ptr %50, null, !dbg !1787
  br i1 %51, label %52, label %10, !dbg !1788, !llvm.loop !1789

52:                                               ; preds = %47, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !1792
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !1792
  ret void, !dbg !1793
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_EmitBody(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1794 {
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1850
    #dbg_assign(i1 poison, !1810, !DIExpression(), !1850, ptr %4, !DIExpression(), !1851)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1852
    #dbg_assign(i1 poison, !1811, !DIExpression(), !1852, ptr %5, !DIExpression(), !1851)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !1853
    #dbg_assign(i1 poison, !1812, !DIExpression(), !1853, ptr %6, !DIExpression(), !1851)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !1854
    #dbg_assign(i1 poison, !1813, !DIExpression(), !1854, ptr %7, !DIExpression(), !1851)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1855
    #dbg_assign(i1 poison, !1814, !DIExpression(), !1855, ptr %8, !DIExpression(), !1851)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !1856
    #dbg_assign(i1 poison, !1815, !DIExpression(), !1856, ptr %9, !DIExpression(), !1851)
    #dbg_assign(i1 poison, !1848, !DIExpression(), !1857, ptr poison, !DIExpression(), !1858)
    #dbg_assign(i1 poison, !1849, !DIExpression(), !1859, ptr poison, !DIExpression(), !1858)
  %10 = alloca %struct.Vec4, align 4
  %11 = alloca %struct.Vec4, align 4
    #dbg_value(i32 %0, !1798, !DIExpression(), !1851)
    #dbg_value(i32 %1, !1799, !DIExpression(), !1851)
    #dbg_value(i32 %2, !1800, !DIExpression(), !1851)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !1860
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !1861
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !1862
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !1863
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !1864
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #13, !dbg !1865
  call void @BtlCharApi_GetDir(i32 noundef %0, ptr noundef nonnull %5) #14, !dbg !1866
  %12 = call float @BtlCharApi_GetHeight(i32 noundef %0) #14, !dbg !1867
  %13 = fmul float %12, 2.500000e-01, !dbg !1868
    #dbg_value(float %13, !1816, !DIExpression(), !1851)
  %14 = fcmp olt float %13, 6.000000e+00, !dbg !1869
  %15 = select i1 %14, float 6.000000e+00, float %13, !dbg !1871
    #dbg_value(float %15, !1816, !DIExpression(), !1851)
    #dbg_value(i32 0, !1822, !DIExpression(), !1851)
  %16 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %17 = getelementptr inbounds nuw i8, ptr %7, i64 4
  %18 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %19 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %20 = getelementptr inbounds nuw i8, ptr %7, i64 8
  %21 = getelementptr inbounds nuw i8, ptr %4, i64 8
  br label %22, !dbg !1872

22:                                               ; preds = %3, %108
  %23 = phi i64 [ 0, %3 ], [ %109, %108 ]
    #dbg_value(i64 %23, !1822, !DIExpression(), !1851)
  %24 = getelementptr inbounds nuw %struct.EftBubbleBone, ptr @__const.EftBubble_EmitBody.bones, i64 %23, !dbg !1873
  %25 = load i32, ptr %24, align 8, !dbg !1874
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %25, ptr noundef nonnull %4) #14, !dbg !1875
  call void @Vec4_Copy(ptr noundef nonnull %6, ptr noundef nonnull %4) #14, !dbg !1876
  %26 = shl nuw nsw i64 1, %23, !dbg !1877
  %27 = and i64 %26, 489335, !dbg !1877
  %28 = icmp eq i64 %27, 0, !dbg !1877
  br i1 %28, label %41, label %29, !dbg !1879

29:                                               ; preds = %22
  %30 = getelementptr inbounds nuw i8, ptr %24, i64 4, !dbg !1880
  %31 = load i32, ptr %30, align 4, !dbg !1880
  call void @BtlCharApi_GetNodePos(i32 noundef %0, i32 noundef %31, ptr noundef nonnull %8) #14, !dbg !1881
  call void @Vec4_Sub(ptr noundef nonnull %8, ptr noundef nonnull %8, ptr noundef nonnull %4) #14, !dbg !1883
  %32 = call float @Vec3_Length(ptr noundef nonnull %8) #14, !dbg !1884
    #dbg_value(float %32, !1817, !DIExpression(), !1851)
  %33 = fcmp olt float %15, %32, !dbg !1885
  br i1 %33, label %34, label %41, !dbg !1887

34:                                               ; preds = %29
  %35 = fdiv float %32, %15, !dbg !1888
  %36 = fadd float %35, 1.000000e+00, !dbg !1890
  %37 = fptosi float %36 to i32, !dbg !1891
    #dbg_value(i32 %37, !1824, !DIExpression(), !1851)
  %38 = sitofp i32 %37 to float, !dbg !1892
  %39 = fdiv float 1.000000e+00, %38, !dbg !1893
  call void @Vec3_Scale(ptr noundef nonnull %7, ptr noundef nonnull %8, float noundef %39) #14, !dbg !1894
    #dbg_value(i32 0, !1823, !DIExpression(), !1851)
  %40 = icmp sgt i32 %37, 0, !dbg !1895
  br i1 %40, label %42, label %108, !dbg !1896

41:                                               ; preds = %22, %29
  call void @Vec4_Set(ptr noundef nonnull %7, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !1897
  br label %42, !dbg !1898

42:                                               ; preds = %41, %34
  %43 = phi i32 [ %37, %34 ], [ 1, %41 ]
  br label %44, !dbg !1898

44:                                               ; preds = %42, %105
  %45 = phi i32 [ %106, %105 ], [ 0, %42 ]
    #dbg_value(i32 %45, !1823, !DIExpression(), !1851)
  %46 = call i32 @Port_Rand() #14, !dbg !1899
  %47 = srem i32 %46, %1, !dbg !1900
  %48 = icmp eq i32 %47, 0, !dbg !1901
  br i1 %48, label %49, label %105, !dbg !1902

49:                                               ; preds = %44
  %50 = call i32 @Port_Rand() #14, !dbg !1903
  %51 = sitofp i32 %50 to float, !dbg !1904
  %52 = fdiv float %51, 0x41DFFFFFE0000000, !dbg !1905
  %53 = fmul float %52, 0x3FD9999980000000, !dbg !1906
  %54 = fadd float %53, 0x3FD9999980000000, !dbg !1907
    #dbg_value(float %54, !1818, !DIExpression(), !1851)
  %55 = call i32 @Port_Rand() #14, !dbg !1908
  %56 = sitofp i32 %55 to float, !dbg !1909
  %57 = fdiv float %56, 0x41DFFFFFE0000000, !dbg !1910
  %58 = fmul float %57, 0x3FC9999980000000, !dbg !1911
  %59 = fadd float %58, 0x3FB9999980000000, !dbg !1912
    #dbg_value(float %59, !1819, !DIExpression(), !1851)
  %60 = call i32 @Port_Rand() #14, !dbg !1913
  %61 = sitofp i32 %60 to float, !dbg !1914
  %62 = fdiv float %61, 0x41DFFFFFE0000000, !dbg !1915
  %63 = fmul float %62, 0x3FA9999980000000, !dbg !1916
  %64 = fsub float 0xBFA9999980000000, %63, !dbg !1917
    #dbg_value(float %64, !1820, !DIExpression(), !1851)
  %65 = call i32 @Port_Rand() #14, !dbg !1918
  %66 = sitofp i32 %65 to float, !dbg !1919
  %67 = fdiv float %66, 0x41DFFFFFE0000000, !dbg !1920
  %68 = fmul float %67, 0x3FD9999980000000, !dbg !1921
  %69 = fadd float %68, 0x3FE3333320000000, !dbg !1922
    #dbg_value(float %69, !1821, !DIExpression(), !1851)
  %70 = call float @BtlCharApi_GetHeight(i32 noundef %0) #14, !dbg !1923
  %71 = fmul float %70, 0x3FA9999980000000, !dbg !1924
  %72 = fmul float %54, %71, !dbg !1925
    #dbg_value(float %72, !1818, !DIExpression(), !1851)
  %73 = call float @BtlCharApi_GetHeight(i32 noundef %0) #14, !dbg !1926
  %74 = fmul float %73, 0x3FA9999980000000, !dbg !1927
  %75 = fmul float %59, %74, !dbg !1928
    #dbg_value(float %75, !1819, !DIExpression(), !1851)
  %76 = call float @BtlCharApi_GetHeight(i32 noundef %0) #14, !dbg !1929
  %77 = fmul float %76, 0x3FA9999980000000, !dbg !1930
  %78 = fmul float %64, %77, !dbg !1931
    #dbg_value(float %78, !1820, !DIExpression(), !1851)
  %79 = call i32 @Port_Rand() #14, !dbg !1932
  %80 = sitofp i32 %79 to float, !dbg !1933
  %81 = fdiv float %80, 0x41DFFFFFE0000000, !dbg !1934
  %82 = fmul float %81, 0x3FD3333320000000, !dbg !1935
  %83 = fadd float %82, 0x3FE6666660000000, !dbg !1936
    #dbg_value(float %83, !1825, !DIExpression(), !1937)
    #dbg_value(ptr %5, !1833, !DIExpression(), !1937)
    #dbg_value(ptr %9, !1834, !DIExpression(), !1937)
  call void @Vec4_Scale(ptr noundef nonnull %9, ptr noundef nonnull %5, float noundef %83) #14, !dbg !1938
  %84 = load float, ptr %6, align 4, !dbg !1939
  %85 = uitofp nneg i32 %45 to float, !dbg !1940
  %86 = load float, ptr %7, align 4, !dbg !1941
  %87 = fmul float %86, %85, !dbg !1942
  %88 = fadd float %84, %87, !dbg !1943
  store float %88, ptr %4, align 4, !dbg !1944, !DIAssignID !1945
    #dbg_assign(float %88, !1810, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1945, ptr %4, !DIExpression(), !1851)
  %89 = load float, ptr %16, align 4, !dbg !1946
  %90 = load float, ptr %17, align 4, !dbg !1947
  %91 = fmul float %90, %85, !dbg !1948
  %92 = fadd float %89, %91, !dbg !1949
  store float %92, ptr %18, align 4, !dbg !1950, !DIAssignID !1951
    #dbg_assign(float %92, !1810, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1951, ptr %18, !DIExpression(), !1851)
  %93 = load float, ptr %19, align 4, !dbg !1952
  %94 = load float, ptr %20, align 4, !dbg !1953
  %95 = fmul float %94, %85, !dbg !1954
  %96 = fadd float %93, %95, !dbg !1955
  store float %96, ptr %21, align 4, !dbg !1956, !DIAssignID !1957
    #dbg_assign(float %96, !1810, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1957, ptr %21, !DIExpression(), !1851)
    #dbg_value(float %69, !1835, !DIExpression(), !1858)
    #dbg_value(float 2.500000e-01, !1837, !DIExpression(), !1858)
    #dbg_value(i32 %2, !1838, !DIExpression(), !1858)
    #dbg_value(i32 %0, !1839, !DIExpression(), !1858)
    #dbg_value(float %75, !1840, !DIExpression(), !1858)
  %97 = call i32 @Port_Rand() #14, !dbg !1958
  %98 = sitofp i32 %97 to float, !dbg !1959
  %99 = fdiv float %98, 0x41DFFFFFE0000000, !dbg !1960
  %100 = fmul float %99, 0x400921FB40000000, !dbg !1961
    #dbg_value(float %100, !1841, !DIExpression(), !1858)
    #dbg_value(float 6.000000e+00, !1842, !DIExpression(), !1858)
    #dbg_value(float %78, !1843, !DIExpression(), !1858)
  %101 = call i32 @Port_Rand() #14, !dbg !1962
  %102 = sitofp i32 %101 to float, !dbg !1963
  %103 = fdiv float %102, 0x41DFFFFFE0000000, !dbg !1964
  %104 = fmul float %103, 3.600000e+02, !dbg !1965
    #dbg_value(float %104, !1844, !DIExpression(), !1858)
    #dbg_value(float 1.280000e+02, !1845, !DIExpression(), !1858)
    #dbg_value(float %72, !1846, !DIExpression(), !1858)
    #dbg_value(float -8.000000e+00, !1847, !DIExpression(), !1858)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #13, !dbg !1966
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %11, ptr noundef nonnull align 4 dereferenceable(16) %9, i64 16, i1 false), !dbg !1967, !DIAssignID !1968
    #dbg_assign(i1 poison, !1848, !DIExpression(), !1968, ptr poison, !DIExpression(), !1858)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #13, !dbg !1966
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %10, ptr noundef nonnull align 4 dereferenceable(16) %4, i64 16, i1 false), !dbg !1969, !DIAssignID !1970
    #dbg_assign(i1 poison, !1849, !DIExpression(), !1970, ptr poison, !DIExpression(), !1858)
  call void @EftBubble_Add(ptr dead_on_return noundef nonnull %10, ptr dead_on_return noundef nonnull %11, float noundef -8.000000e+00, float noundef %72, float noundef 1.280000e+02, float noundef %104, float noundef %78, float noundef 6.000000e+00, float noundef %100, float noundef %75, i8 noundef -128, i8 noundef -128, i8 noundef -128, i32 noundef %0, i32 noundef %2, i8 noundef 5, float noundef 2.500000e-01, float noundef %69, i8 noundef 0) #15, !dbg !1966
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #13, !dbg !1966
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #13, !dbg !1966
  br label %105, !dbg !1971

105:                                              ; preds = %44, %49
  %106 = add nuw nsw i32 %45, 1, !dbg !1972
    #dbg_value(i32 %106, !1823, !DIExpression(), !1851)
  %107 = icmp eq i32 %106, %43, !dbg !1973
  br i1 %107, label %108, label %44, !dbg !1974, !llvm.loop !1975

108:                                              ; preds = %105, %34
  %109 = add nuw nsw i64 %23, 1, !dbg !1977
    #dbg_value(i64 %109, !1822, !DIExpression(), !1851)
  %110 = icmp eq i64 %109, 20, !dbg !1978
  br i1 %110, label %111, label %22, !dbg !1979, !llvm.loop !1980

111:                                              ; preds = %108
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #13, !dbg !1983
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !1983
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !1983
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !1983
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !1983
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !1983
  ret void, !dbg !1984
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat
declare !dbg !1985 dso_local void @BtlCharApi_GetDir(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1988 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1989 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1992 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1995 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1996 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1999 dso_local void @Vec3_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2002 dso_local i32 @Port_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2003 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_Add(ptr dead_on_return noundef %0, ptr dead_on_return noundef %1, float noundef %2, float noundef %3, float noundef %4, float noundef %5, float noundef %6, float noundef %7, float noundef %8, float noundef %9, i8 noundef %10, i8 noundef %11, i8 noundef %12, i32 noundef %13, i32 noundef %14, i8 noundef %15, float noundef %16, float noundef %17, i8 noundef %18) local_unnamed_addr #0 !dbg !2004 {
    #dbg_value(ptr %0, !2009, !DIExpression(DW_OP_deref), !2029)
    #dbg_value(ptr %1, !2010, !DIExpression(DW_OP_deref), !2029)
    #dbg_value(float %2, !2011, !DIExpression(), !2029)
    #dbg_value(float %3, !2012, !DIExpression(), !2029)
    #dbg_value(float %4, !2013, !DIExpression(), !2029)
    #dbg_value(float %5, !2014, !DIExpression(), !2029)
    #dbg_value(float %6, !2015, !DIExpression(), !2029)
    #dbg_value(float %7, !2016, !DIExpression(), !2029)
    #dbg_value(float %8, !2017, !DIExpression(), !2029)
    #dbg_value(float %9, !2018, !DIExpression(), !2029)
    #dbg_value(i8 %10, !2019, !DIExpression(), !2029)
    #dbg_value(i8 %11, !2020, !DIExpression(), !2029)
    #dbg_value(i8 %12, !2021, !DIExpression(), !2029)
    #dbg_value(i32 %13, !2022, !DIExpression(), !2029)
    #dbg_value(i32 %14, !2023, !DIExpression(), !2029)
    #dbg_value(i8 %15, !2024, !DIExpression(), !2029)
    #dbg_value(float %16, !2025, !DIExpression(), !2029)
    #dbg_value(float %17, !2026, !DIExpression(), !2029)
    #dbg_value(i8 %18, !2027, !DIExpression(), !2029)
  %20 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !2030
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !2038
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !2039
    #dbg_value(ptr addrspace(271) %22, !2035, !DIExpression(), !2040)
    #dbg_value(i32 0, !2036, !DIExpression(), !2040)
  br label %23, !dbg !2041

23:                                               ; preds = %57, %19
  %24 = phi i32 [ 0, %19 ], [ %58, %57 ]
  %25 = phi ptr addrspace(271) [ %22, %19 ], [ %59, %57 ]
    #dbg_value(i32 %24, !2036, !DIExpression(), !2040)
    #dbg_value(ptr addrspace(271) %25, !2035, !DIExpression(), !2040)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 88, !dbg !2042
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !2042
  %28 = icmp eq i32 %27, 0, !dbg !2046
  br i1 %28, label %37, label %41, !dbg !2047

29:                                               ; preds = %53
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 448
  br label %37, !dbg !2048

31:                                               ; preds = %49
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 336
  br label %37, !dbg !2048

33:                                               ; preds = %45
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 224
  br label %37, !dbg !2048

35:                                               ; preds = %41
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 112
  br label %37, !dbg !2048

37:                                               ; preds = %23, %35, %33, %31, %29
  %38 = phi ptr addrspace(271) [ %36, %35 ], [ %34, %33 ], [ %32, %31 ], [ %30, %29 ], [ %25, %23 ]
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !2048
  %40 = tail call ptr @memset(ptr noundef %39, i32 noundef 0, i32 noundef 112) #14, !dbg !2050
  br label %61, !dbg !2051

41:                                               ; preds = %23
    #dbg_value(i32 %24, !2036, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2040)
    #dbg_value(ptr addrspace(271) %25, !2035, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !2040)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 200, !dbg !2042
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2042
  %44 = icmp eq i32 %43, 0, !dbg !2052
  br i1 %44, label %35, label %45, !dbg !2053

45:                                               ; preds = %41
    #dbg_value(i32 %24, !2036, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !2040)
    #dbg_value(ptr addrspace(271) %25, !2035, !DIExpression(DW_OP_plus_uconst, 224, DW_OP_stack_value), !2040)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 312, !dbg !2042
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !2042
  %48 = icmp eq i32 %47, 0, !dbg !2054
  br i1 %48, label %33, label %49, !dbg !2055

49:                                               ; preds = %45
    #dbg_value(i32 %24, !2036, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !2040)
    #dbg_value(ptr addrspace(271) %25, !2035, !DIExpression(DW_OP_plus_uconst, 336, DW_OP_stack_value), !2040)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 424, !dbg !2042
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !2042
  %52 = icmp eq i32 %51, 0, !dbg !2056
  br i1 %52, label %31, label %53, !dbg !2057

53:                                               ; preds = %49
    #dbg_value(i32 %24, !2036, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !2040)
    #dbg_value(ptr addrspace(271) %25, !2035, !DIExpression(DW_OP_plus_uconst, 448, DW_OP_stack_value), !2040)
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 536, !dbg !2042
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !2042
  %56 = icmp eq i32 %55, 0, !dbg !2058
  br i1 %56, label %29, label %57, !dbg !2059

57:                                               ; preds = %53
  %58 = add nuw nsw i32 %24, 5, !dbg !2060
    #dbg_value(i32 %58, !2036, !DIExpression(), !2040)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 560, !dbg !2061
    #dbg_value(ptr addrspace(271) %59, !2035, !DIExpression(), !2040)
  %60 = icmp eq i32 %58, 100, !dbg !2062
  br i1 %60, label %61, label %23, !dbg !2063, !llvm.loop !2064

61:                                               ; preds = %57, %37
  %62 = phi ptr [ %39, %37 ], [ null, %57 ], !dbg !2040
  %63 = addrspacecast ptr %62 to ptr addrspace(271), !dbg !2067
    #dbg_value(ptr addrspace(271) %63, !2028, !DIExpression(), !2029)
  %64 = icmp eq ptr addrspace(271) %63, null, !dbg !2068
  br i1 %64, label %125, label %65, !dbg !2070

65:                                               ; preds = %61
  %66 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !2071
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 8, !dbg !2074
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 8, !dbg !2074
  %69 = icmp eq ptr addrspace(271) %68, null, !dbg !2075
  br i1 %69, label %70, label %71, !dbg !2076

70:                                               ; preds = %65
  store ptr addrspace(271) %63, ptr addrspace(271) %67, align 8, !dbg !2077
  br label %74, !dbg !2079

71:                                               ; preds = %65
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 12, !dbg !2080
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !2082
  br label %74

74:                                               ; preds = %71, %70
  %75 = phi ptr addrspace(271) [ null, %70 ], [ %73, %71 ], !dbg !2083
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 92, !dbg !2083
  store ptr addrspace(271) %75, ptr addrspace(271) %76, align 4, !dbg !2083
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 96, !dbg !2083
  store ptr addrspace(271) null, ptr addrspace(271) %77, align 4, !dbg !2083
  %78 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !2084
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 12, !dbg !2086
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !2086
  %81 = icmp eq ptr addrspace(271) %80, null, !dbg !2087
  br i1 %81, label %85, label %82, !dbg !2088

82:                                               ; preds = %74
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 96, !dbg !2089
  store ptr addrspace(271) %63, ptr addrspace(271) %83, align 4, !dbg !2091
  %84 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !2092
  br label %85, !dbg !2093

85:                                               ; preds = %82, %74
  %86 = phi ptr addrspace(271) [ %84, %82 ], [ %78, %74 ], !dbg !2092
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 12, !dbg !2094
  store ptr addrspace(271) %63, ptr addrspace(271) %87, align 4, !dbg !2095
  tail call void @Vec4_Copy(ptr noundef %62, ptr noundef %0) #14, !dbg !2096
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !2097
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !2098
  tail call void @Vec4_Copy(ptr noundef %89, ptr noundef %1) #14, !dbg !2099
  %90 = fcmp oeq float %2, 0.000000e+00, !dbg !2100
  %91 = fdiv float 1.000000e+00, %2, !dbg !2102
  %92 = select i1 %90, float 0.000000e+00, float %91, !dbg !2102
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 32, !dbg !2103
  store float %92, ptr addrspace(271) %93, align 4, !dbg !2103
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 40, !dbg !2104
  store float %5, ptr addrspace(271) %94, align 4, !dbg !2105
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 36, !dbg !2106
  store float %3, ptr addrspace(271) %95, align 4, !dbg !2107
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 44, !dbg !2108
  store float %4, ptr addrspace(271) %96, align 4, !dbg !2109
  %97 = fcmp ugt float %17, 0.000000e+00, !dbg !2110
  br i1 %97, label %98, label %102, !dbg !2112

98:                                               ; preds = %85
  %99 = fneg float %4, !dbg !2113
  %100 = fmul float %17, 3.000000e+01, !dbg !2115
  %101 = fdiv float %99, %100, !dbg !2116
  br label %102

102:                                              ; preds = %85, %98
  %103 = phi float [ %101, %98 ], [ 0.000000e+00, %85 ], !dbg !2117
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 48, !dbg !2117
  store float %103, ptr addrspace(271) %104, align 4, !dbg !2117
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 52, !dbg !2118
  store float %6, ptr addrspace(271) %105, align 4, !dbg !2119
  %106 = fcmp oeq float %7, 0.000000e+00, !dbg !2120
  %107 = fdiv float 1.000000e+00, %7, !dbg !2122
  %108 = select i1 %106, float 0.000000e+00, float %107, !dbg !2122
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 56, !dbg !2123
  store float %108, ptr addrspace(271) %109, align 4, !dbg !2123
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 60, !dbg !2124
  store float %8, ptr addrspace(271) %110, align 4, !dbg !2125
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 64, !dbg !2126
  store float %9, ptr addrspace(271) %111, align 4, !dbg !2127
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 68, !dbg !2128
  store float %16, ptr addrspace(271) %112, align 4, !dbg !2129
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 80, !dbg !2130
  store i8 %10, ptr addrspace(271) %113, align 4, !dbg !2131
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 81, !dbg !2132
  store i8 %11, ptr addrspace(271) %114, align 1, !dbg !2133
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 82, !dbg !2134
  store i8 %12, ptr addrspace(271) %115, align 2, !dbg !2135
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 72, !dbg !2136
  store i32 %13, ptr addrspace(271) %116, align 4, !dbg !2137
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 76, !dbg !2138
  store i32 %14, ptr addrspace(271) %117, align 4, !dbg !2139
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 83, !dbg !2140
  store i8 %15, ptr addrspace(271) %118, align 1, !dbg !2141
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 84, !dbg !2142
  store i8 %18, ptr addrspace(271) %119, align 4, !dbg !2143
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 88, !dbg !2144
  store i32 1, ptr addrspace(271) %120, align 4, !dbg !2145
  %121 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !2146
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 16, !dbg !2147
  %123 = load i32, ptr addrspace(271) %122, align 8, !dbg !2148
  %124 = add nsw i32 %123, 1, !dbg !2149
  store i32 %124, ptr addrspace(271) %122, align 8, !dbg !2150
  br label %125, !dbg !2151

125:                                              ; preds = %102, %61
  ret void, !dbg !2152
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_EmitBurst(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2153 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2188
    #dbg_assign(i1 poison, !2157, !DIExpression(), !2188, ptr %3, !DIExpression(), !2189)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !2190
    #dbg_assign(i1 poison, !2158, !DIExpression(), !2190, ptr %4, !DIExpression(), !2189)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !2191
    #dbg_assign(i1 poison, !2159, !DIExpression(), !2191, ptr %5, !DIExpression(), !2189)
  %6 = alloca %struct.Vec4, align 4
    #dbg_assign(i1 poison, !2186, !DIExpression(), !2192, ptr poison, !DIExpression(), !2193)
    #dbg_assign(i1 poison, !2187, !DIExpression(), !2194, ptr poison, !DIExpression(), !2193)
  %7 = alloca %struct.Vec4, align 4
  %8 = alloca %struct.Vec4, align 4
    #dbg_value(i32 %0, !2155, !DIExpression(), !2189)
    #dbg_value(i32 %1, !2156, !DIExpression(), !2189)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !2195
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !2196
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !2197
  call void @BtlCharApi_GetPos(i32 noundef %0, ptr noundef nonnull %3) #14, !dbg !2198
  call void @BtlCharApi_GetDir(i32 noundef %0, ptr noundef nonnull %4) #14, !dbg !2199
    #dbg_value(i32 0, !2166, !DIExpression(), !2189)
  %9 = icmp sgt i32 %1, 0, !dbg !2200
  br i1 %9, label %10, label %62, !dbg !2201

10:                                               ; preds = %2, %10
  %11 = phi i32 [ %60, %10 ], [ 0, %2 ]
    #dbg_value(i32 %11, !2166, !DIExpression(), !2189)
  %12 = call i32 @Port_Rand() #14, !dbg !2202
  %13 = sitofp i32 %12 to float, !dbg !2203
  %14 = fdiv float %13, 0x41DFFFFFE0000000, !dbg !2204
  %15 = fmul float %14, 4.500000e+00, !dbg !2205
  %16 = fadd float %15, 3.000000e+00, !dbg !2206
    #dbg_value(float %16, !2160, !DIExpression(), !2189)
  %17 = call i32 @Port_Rand() #14, !dbg !2207
  %18 = sitofp i32 %17 to float, !dbg !2208
  %19 = fdiv float %18, 0x41DFFFFFE0000000, !dbg !2209
  %20 = fmul float %19, 0x3FC9999980000000, !dbg !2210
  %21 = fsub float 0xBFC9999980000000, %20, !dbg !2211
    #dbg_value(float %21, !2161, !DIExpression(), !2189)
  %22 = call i32 @Port_Rand() #14, !dbg !2212
  %23 = sitofp i32 %22 to float, !dbg !2213
  %24 = fdiv float %23, 0x41DFFFFFE0000000, !dbg !2214
  %25 = fmul float %24, 5.000000e-01, !dbg !2215
  %26 = fadd float %25, 0x3FD3333320000000, !dbg !2216
    #dbg_value(float %26, !2162, !DIExpression(), !2189)
  %27 = call i32 @Port_Rand() #14, !dbg !2217
  %28 = sitofp i32 %27 to float, !dbg !2218
  %29 = fdiv float %28, 0x41DFFFFFE0000000, !dbg !2219
  %30 = fmul float %29, 1.000000e+01, !dbg !2220
    #dbg_value(float %30, !2163, !DIExpression(), !2189)
  %31 = call float @BtlCharApi_GetHeight(i32 noundef %0) #14, !dbg !2221
  %32 = fmul float %31, 0x3FA9999980000000, !dbg !2222
  %33 = fmul float %16, %32, !dbg !2223
    #dbg_value(float %33, !2160, !DIExpression(), !2189)
  %34 = call float @BtlCharApi_GetHeight(i32 noundef %0) #14, !dbg !2224
  %35 = fmul float %34, 0x3FA9999980000000, !dbg !2225
  %36 = fmul float %21, %35, !dbg !2226
    #dbg_value(float %36, !2161, !DIExpression(), !2189)
  %37 = call float @BtlCharApi_GetHeight(i32 noundef %0) #14, !dbg !2227
  %38 = fmul float %37, 0x3FA9999980000000, !dbg !2228
  %39 = fmul float %26, %38, !dbg !2229
    #dbg_value(float %39, !2162, !DIExpression(), !2189)
  %40 = call float @BtlCharApi_GetHeight(i32 noundef %0) #14, !dbg !2230
  %41 = fmul float %40, 0x3FA9999980000000, !dbg !2231
  %42 = fmul float %30, %41, !dbg !2232
    #dbg_value(float %42, !2163, !DIExpression(), !2189)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !2233
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %6, ptr noundef nonnull align 4 dereferenceable(16) %5, i64 16, i1 false), !dbg !2233
  call void @EftBubble_RandDir(ptr dead_on_return noundef nonnull %6) #15, !dbg !2233
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !2233
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %42) #14, !dbg !2234
  call void @Vec4_Add(ptr noundef nonnull %5, ptr noundef nonnull %5, ptr noundef nonnull %3) #14, !dbg !2235
  %43 = call i32 @Port_Rand() #14, !dbg !2236
  %44 = sitofp i32 %43 to float, !dbg !2237
  %45 = fdiv float %44, 0x41DFFFFFE0000000, !dbg !2238
  %46 = fmul float %45, 0x3FD3333320000000, !dbg !2239
  %47 = fadd float %46, 0x3FE6666660000000, !dbg !2240
    #dbg_value(float %47, !2167, !DIExpression(), !2241)
    #dbg_value(ptr %4, !2171, !DIExpression(), !2241)
    #dbg_value(ptr %4, !2172, !DIExpression(), !2241)
  call void @Vec4_Scale(ptr noundef nonnull %4, ptr noundef nonnull %4, float noundef %47) #14, !dbg !2242
  %48 = call i32 @Port_Rand() #14, !dbg !2243
  %49 = sitofp i32 %48 to float, !dbg !2244
  %50 = fdiv float %49, 0x41DFFFFFE0000000, !dbg !2245
  %51 = fmul float %50, 3.600000e+02, !dbg !2246
    #dbg_value(float %51, !2164, !DIExpression(), !2189)
  %52 = call i32 @Port_Rand() #14, !dbg !2247
  %53 = sitofp i32 %52 to float, !dbg !2248
  %54 = fdiv float %53, 0x41DFFFFFE0000000, !dbg !2249
  %55 = fmul float %54, 0x400921FB40000000, !dbg !2250
    #dbg_value(float %55, !2165, !DIExpression(), !2189)
    #dbg_value(float -1.000000e+00, !2173, !DIExpression(), !2193)
    #dbg_value(float 5.000000e-01, !2175, !DIExpression(), !2193)
  %56 = call i32 @Port_Rand() #14, !dbg !2251
  %57 = and i32 %56, 3, !dbg !2252
  %58 = icmp eq i32 %57, 0, !dbg !2253
    #dbg_value(i32 poison, !2176, !DIExpression(), !2193)
    #dbg_value(i32 %0, !2177, !DIExpression(), !2193)
    #dbg_value(float %39, !2178, !DIExpression(), !2193)
    #dbg_value(float %55, !2179, !DIExpression(), !2193)
    #dbg_value(float 6.000000e+00, !2180, !DIExpression(), !2193)
    #dbg_value(float %36, !2181, !DIExpression(), !2193)
    #dbg_value(float %51, !2182, !DIExpression(), !2193)
    #dbg_value(float 1.120000e+02, !2183, !DIExpression(), !2193)
    #dbg_value(float %33, !2184, !DIExpression(), !2193)
    #dbg_value(float -8.000000e+00, !2185, !DIExpression(), !2193)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !2254
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %8, ptr noundef nonnull align 4 dereferenceable(16) %4, i64 16, i1 false), !dbg !2255, !DIAssignID !2256
    #dbg_assign(i1 poison, !2186, !DIExpression(), !2256, ptr poison, !DIExpression(), !2193)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !2254
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %7, ptr noundef nonnull align 4 dereferenceable(16) %5, i64 16, i1 false), !dbg !2257, !DIAssignID !2258
    #dbg_assign(i1 poison, !2187, !DIExpression(), !2258, ptr poison, !DIExpression(), !2193)
  %59 = select i1 %58, i8 8, i8 7, !dbg !2259
  call void @EftBubble_Add(ptr dead_on_return noundef nonnull %7, ptr dead_on_return noundef nonnull %8, float noundef -8.000000e+00, float noundef %33, float noundef 1.120000e+02, float noundef %51, float noundef %36, float noundef 6.000000e+00, float noundef %55, float noundef %39, i8 noundef -128, i8 noundef -128, i8 noundef -128, i32 noundef %0, i32 noundef -1, i8 noundef %59, float noundef 5.000000e-01, float noundef -1.000000e+00, i8 noundef 0) #15, !dbg !2254
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !2254
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !2254
  %60 = add nuw nsw i32 %11, 1, !dbg !2260
    #dbg_value(i32 %60, !2166, !DIExpression(), !2189)
  %61 = icmp eq i32 %60, %1, !dbg !2261
  br i1 %61, label %62, label %10, !dbg !2262, !llvm.loop !2263

62:                                               ; preds = %10, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !2266
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !2266
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !2266
  ret void, !dbg !2267
}

; Function Attrs: noimplicitfloat
declare !dbg !2268 dso_local void @BtlCharApi_GetPos(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_RandDir(ptr dead_on_return noundef initializes((0, 16)) %0) local_unnamed_addr #0 !dbg !2269 {
  %2 = alloca %struct.Mtx44, align 4, !DIAssignID !2280
    #dbg_assign(i1 poison, !2274, !DIExpression(), !2280, ptr %2, !DIExpression(), !2281)
    #dbg_value(ptr %0, !2273, !DIExpression(DW_OP_deref), !2281)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2282
  %3 = tail call i32 @Port_Rand() #14, !dbg !2283
  %4 = sitofp i32 %3 to float, !dbg !2284
  %5 = fdiv float %4, 0x41DFFFFFE0000000, !dbg !2285
  %6 = fmul float %5, 0x401921FB40000000, !dbg !2286
    #dbg_value(float %6, !2275, !DIExpression(), !2281)
  %7 = tail call float @Mathf_SinFast(float noundef %6) #14, !dbg !2287
  store float %7, ptr %0, align 4, !dbg !2288
  %8 = tail call float @Mathf_CosFast(float noundef %6) #14, !dbg !2289
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2290
  store float %8, ptr %9, align 4, !dbg !2291
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2292
  store float 0.000000e+00, ptr %10, align 4, !dbg !2293
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2294
  store float 0.000000e+00, ptr %11, align 4, !dbg !2295
  %12 = tail call i32 @Port_Rand() #14, !dbg !2296
  %13 = sitofp i32 %12 to float, !dbg !2297
  %14 = fdiv float %13, 0x41DFFFFFE0000000, !dbg !2298
  %15 = fmul float %14, 0x401921FB40000000, !dbg !2299
    #dbg_value(float %15, !2275, !DIExpression(), !2281)
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #14, !dbg !2300
  %16 = call float @EftMath_WrapAngle(float noundef %15) #14, !dbg !2301
    #dbg_value(float %16, !2276, !DIExpression(), !2302)
    #dbg_value(ptr %2, !2278, !DIExpression(), !2302)
    #dbg_value(ptr %2, !2279, !DIExpression(), !2302)
  call void @Mtx_RotateY(ptr noundef nonnull %2, ptr noundef nonnull %2, float noundef %16) #14, !dbg !2303
  call void @Mtx_MulVec4(ptr noundef nonnull %0, ptr noundef nonnull %2, ptr noundef nonnull %0) #14, !dbg !2304
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2305
  ret void, !dbg !2306
}

; Function Attrs: noimplicitfloat
declare !dbg !2307 dso_local void @Vec4_Add(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_EmitCamera(i32 noundef %0) local_unnamed_addr #0 !dbg !2308 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2337
    #dbg_assign(i1 poison, !2313, !DIExpression(), !2337, ptr %2, !DIExpression(), !2338)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2339
    #dbg_assign(i1 poison, !2314, !DIExpression(), !2339, ptr %3, !DIExpression(), !2338)
  %4 = alloca %struct.Mtx44, align 4, !DIAssignID !2340
    #dbg_assign(i1 poison, !2315, !DIExpression(), !2340, ptr %4, !DIExpression(), !2338)
    #dbg_assign(i1 poison, !2335, !DIExpression(), !2341, ptr poison, !DIExpression(), !2342)
    #dbg_assign(i1 poison, !2336, !DIExpression(), !2343, ptr poison, !DIExpression(), !2342)
  %5 = alloca %struct.Vec4, align 4
  %6 = alloca %struct.Vec4, align 4
    #dbg_value(i32 %0, !2312, !DIExpression(), !2338)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2344
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !2345
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !2346
  %7 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2347
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1824, !dbg !2348
  %9 = getelementptr inbounds %struct.EftBView, ptr addrspace(271) %8, i32 %0, !dbg !2349
    #dbg_value(ptr addrspace(271) %9, !2316, !DIExpression(), !2338)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !2350
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !2351
  call void @Mtx_InverseRT(ptr noundef nonnull %4, ptr noundef %11) #14, !dbg !2352
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !2353
  call void @Vec4_Scale(ptr noundef nonnull %2, ptr noundef nonnull %12, float noundef 1.000000e+01) #14, !dbg !2354
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 608, !dbg !2355
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2356
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef %14) #14, !dbg !2357
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2358
  %16 = load float, ptr %15, align 4, !dbg !2359
  %17 = fadd float %16, 2.000000e+01, !dbg !2360
  store float %17, ptr %15, align 4, !dbg !2361, !DIAssignID !2362
    #dbg_assign(float %17, !2313, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2362, ptr %15, !DIExpression(), !2338)
  %18 = call i32 @Port_Rand() #14, !dbg !2363
  %19 = srem i32 %18, 2001, !dbg !2364
  %20 = add nsw i32 %19, -1000, !dbg !2365
  %21 = sitofp i32 %20 to float, !dbg !2366
  %22 = fmul float %21, 0x3F8EB851E0000000, !dbg !2367
    #dbg_value(float %22, !2318, !DIExpression(), !2338)
  %23 = call i32 @Port_Rand() #14, !dbg !2368
  %24 = srem i32 %23, 2001, !dbg !2369
  %25 = add nsw i32 %24, -1000, !dbg !2370
  %26 = sitofp i32 %25 to float, !dbg !2371
  %27 = fmul float %26, 0x3F8EB851E0000000, !dbg !2372
    #dbg_value(float %27, !2319, !DIExpression(), !2338)
  call void @Vec4_Scale(ptr noundef nonnull %3, ptr noundef nonnull %4, float noundef %22) #14, !dbg !2373
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %3) #14, !dbg !2374
  %28 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !2375
  call void @Vec4_Scale(ptr noundef nonnull %3, ptr noundef nonnull %28, float noundef %27) #14, !dbg !2376
  call void @Vec4_Add(ptr noundef nonnull %2, ptr noundef nonnull %2, ptr noundef nonnull %3) #14, !dbg !2377
  %29 = call i32 @Port_Rand() #14, !dbg !2378
  %30 = srem i32 %29, 6, !dbg !2380
  %31 = icmp eq i32 %30, 0, !dbg !2381
  %32 = call i32 @Port_Rand() #14, !dbg !2382
  %33 = sitofp i32 %32 to float, !dbg !2382
  %34 = fdiv float %33, 0x41DFFFFFE0000000, !dbg !2382
    #dbg_value(float %38, !2320, !DIExpression(), !2338)
    #dbg_value(float %38, !2320, !DIExpression(), !2338)
  %35 = select i1 %31, float 1.500000e+00, float 0x3FC3333320000000
  %36 = select i1 %31, i8 6, i8 5
  %37 = fmul float %34, %35, !dbg !2382
  %38 = fadd float %37, %35, !dbg !2382
    #dbg_value(float %38, !2320, !DIExpression(), !2338)
    #dbg_value(i32 poison, !2321, !DIExpression(), !2338)
    #dbg_value(float -1.000000e+00, !2322, !DIExpression(), !2342)
    #dbg_value(float 2.500000e-01, !2324, !DIExpression(), !2342)
    #dbg_value(i32 poison, !2325, !DIExpression(), !2342)
    #dbg_value(i32 %0, !2326, !DIExpression(), !2342)
    #dbg_value(float 0x3FB9999980000000, !2327, !DIExpression(), !2342)
  %39 = call i32 @Port_Rand() #14, !dbg !2383
  %40 = sitofp i32 %39 to float, !dbg !2384
  %41 = fdiv float %40, 0x41DFFFFFE0000000, !dbg !2385
  %42 = fmul float %41, 0x400921FB40000000, !dbg !2386
    #dbg_value(float %42, !2328, !DIExpression(), !2342)
    #dbg_value(float 0.000000e+00, !2329, !DIExpression(), !2342)
    #dbg_value(float 0xBFD3333320000000, !2330, !DIExpression(), !2342)
    #dbg_value(float 0.000000e+00, !2331, !DIExpression(), !2342)
    #dbg_value(float 1.280000e+02, !2332, !DIExpression(), !2342)
    #dbg_value(float %38, !2333, !DIExpression(), !2342)
    #dbg_value(float 0.000000e+00, !2334, !DIExpression(), !2342)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !2387
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %6, ptr noundef nonnull align 4 dereferenceable(16) @gEftBubbleZeroVel, i64 16, i1 false), !dbg !2388, !DIAssignID !2389
    #dbg_assign(i1 poison, !2335, !DIExpression(), !2389, ptr poison, !DIExpression(), !2342)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !2387
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %5, ptr noundef nonnull align 4 dereferenceable(16) %2, i64 16, i1 false), !dbg !2390, !DIAssignID !2391
    #dbg_assign(i1 poison, !2336, !DIExpression(), !2391, ptr poison, !DIExpression(), !2342)
  call void @EftBubble_Add(ptr dead_on_return noundef nonnull %5, ptr dead_on_return noundef nonnull %6, float noundef 0.000000e+00, float noundef %38, float noundef 1.280000e+02, float noundef 0.000000e+00, float noundef 0xBFD3333320000000, float noundef 0.000000e+00, float noundef %42, float noundef 0x3FB9999980000000, i8 noundef -128, i8 noundef -128, i8 noundef -128, i32 noundef -1, i32 noundef %0, i8 noundef %36, float noundef 2.500000e-01, float noundef -1.000000e+00, i8 noundef 0) #15, !dbg !2387
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !2387
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !2387
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !2392
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !2392
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2392
  ret void, !dbg !2393
}

; Function Attrs: noimplicitfloat
declare !dbg !2394 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_UpdateTrail(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !1489 {
    #dbg_value(ptr %0, !1488, !DIExpression(), !2406)
  %2 = load i32, ptr %0, align 4, !dbg !2407
  tail call void @EftBubble_EmitBody(i32 noundef %2, i32 noundef 20, i32 noundef %2) #15, !dbg !2408
  ret void, !dbg !2409
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_UpdateBurst(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !1506 {
    #dbg_value(ptr %0, !1505, !DIExpression(), !2410)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2411
  %3 = load float, ptr %2, align 4, !dbg !2411
  %4 = fcmp ogt float %3, 0.000000e+00, !dbg !2412
  br i1 %4, label %5, label %10, !dbg !2413

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 4, !dbg !2414
  %7 = fptosi float %3 to i32, !dbg !2415
  tail call void @EftBubble_EmitBurst(i32 noundef %6, i32 noundef %7) #15, !dbg !2416
  %8 = load float, ptr %2, align 4, !dbg !2417
  %9 = fadd float %8, -8.000000e+00, !dbg !2418
  br label %15, !dbg !2419

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2420
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !2421
  %13 = load i8, ptr addrspace(271) %12, align 4, !dbg !2422
  %14 = and i8 %13, -3, !dbg !2422
  store i8 %14, ptr addrspace(271) %12, align 4, !dbg !2423
  br label %15

15:                                               ; preds = %10, %5
  %16 = phi float [ %9, %5 ], [ 0.000000e+00, %10 ], !dbg !2424
  store float %16, ptr %2, align 4, !dbg !2424
  ret void, !dbg !2425
}

; Function Attrs: noimplicitfloat
declare !dbg !2426 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2427 dso_local i32 @EftWater_GetSurfaceY(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2431 dso_local i32 @BtlCharApi_IsInWater(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @EftBubble_AllocSlot() local_unnamed_addr #0 !dbg !2031 {
  %1 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !2432
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !2433
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2434
    #dbg_value(ptr addrspace(271) %3, !2035, !DIExpression(), !2435)
    #dbg_value(i32 0, !2036, !DIExpression(), !2435)
  br label %4, !dbg !2436

4:                                                ; preds = %38, %0
  %5 = phi i32 [ 0, %0 ], [ %39, %38 ]
  %6 = phi ptr addrspace(271) [ %3, %0 ], [ %40, %38 ]
    #dbg_value(i32 %5, !2036, !DIExpression(), !2435)
    #dbg_value(ptr addrspace(271) %6, !2035, !DIExpression(), !2435)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 88, !dbg !2437
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2437
  %9 = icmp eq i32 %8, 0, !dbg !2438
  br i1 %9, label %18, label %22, !dbg !2439

10:                                               ; preds = %34
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 448
  br label %18, !dbg !2440

12:                                               ; preds = %30
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 336
  br label %18, !dbg !2440

14:                                               ; preds = %26
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 224
  br label %18, !dbg !2440

16:                                               ; preds = %22
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 112
  br label %18, !dbg !2440

18:                                               ; preds = %4, %16, %14, %12, %10
  %19 = phi ptr addrspace(271) [ %17, %16 ], [ %15, %14 ], [ %13, %12 ], [ %11, %10 ], [ %6, %4 ]
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !2440
  %21 = tail call ptr @memset(ptr noundef %20, i32 noundef 0, i32 noundef 112) #14, !dbg !2441
  br label %42, !dbg !2442

22:                                               ; preds = %4
    #dbg_value(i32 %5, !2036, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2435)
    #dbg_value(ptr addrspace(271) %6, !2035, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !2435)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 200, !dbg !2437
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !2437
  %25 = icmp eq i32 %24, 0, !dbg !2443
  br i1 %25, label %16, label %26, !dbg !2444

26:                                               ; preds = %22
    #dbg_value(i32 %5, !2036, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !2435)
    #dbg_value(ptr addrspace(271) %6, !2035, !DIExpression(DW_OP_plus_uconst, 224, DW_OP_stack_value), !2435)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 312, !dbg !2437
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !2437
  %29 = icmp eq i32 %28, 0, !dbg !2445
  br i1 %29, label %14, label %30, !dbg !2446

30:                                               ; preds = %26
    #dbg_value(i32 %5, !2036, !DIExpression(DW_OP_plus_uconst, 3, DW_OP_stack_value), !2435)
    #dbg_value(ptr addrspace(271) %6, !2035, !DIExpression(DW_OP_plus_uconst, 336, DW_OP_stack_value), !2435)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 424, !dbg !2437
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !2437
  %33 = icmp eq i32 %32, 0, !dbg !2447
  br i1 %33, label %12, label %34, !dbg !2448

34:                                               ; preds = %30
    #dbg_value(i32 %5, !2036, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !2435)
    #dbg_value(ptr addrspace(271) %6, !2035, !DIExpression(DW_OP_plus_uconst, 448, DW_OP_stack_value), !2435)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 536, !dbg !2437
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !2437
  %37 = icmp eq i32 %36, 0, !dbg !2449
  br i1 %37, label %10, label %38, !dbg !2450

38:                                               ; preds = %34
  %39 = add nuw nsw i32 %5, 5, !dbg !2451
    #dbg_value(i32 %39, !2036, !DIExpression(), !2435)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 560, !dbg !2452
    #dbg_value(ptr addrspace(271) %40, !2035, !DIExpression(), !2435)
  %41 = icmp eq i32 %39, 100, !dbg !2453
  br i1 %41, label %42, label %4, !dbg !2454, !llvm.loop !2455

42:                                               ; preds = %38, %18
  %43 = phi ptr [ %20, %18 ], [ null, %38 ], !dbg !2435
  ret ptr %43, !dbg !2458
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @EftBubble_Step(ptr noundef %0) local_unnamed_addr #0 !dbg !2459 {
  %2 = alloca float, align 4, !DIAssignID !2465
    #dbg_assign(i1 poison, !2464, !DIExpression(), !2465, ptr %2, !DIExpression(), !2466)
    #dbg_value(ptr %0, !2463, !DIExpression(), !2466)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !2467
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2468
  tail call void @Vec4_Add(ptr noundef %0, ptr noundef %0, ptr noundef nonnull %3) #14, !dbg !2469
  %4 = load float, ptr %3, align 4, !dbg !2470
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2471
  %6 = load float, ptr %5, align 4, !dbg !2471
  %7 = fmul float %4, %6, !dbg !2472
  %8 = fadd float %4, %7, !dbg !2473
  store float %8, ptr %3, align 4, !dbg !2474
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !2475
  %10 = load float, ptr %9, align 4, !dbg !2475
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2476
  %12 = load float, ptr %11, align 4, !dbg !2477
  %13 = fadd float %10, %12, !dbg !2478
  store float %13, ptr %11, align 4, !dbg !2479
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2480
  %15 = load float, ptr %14, align 4, !dbg !2480
  %16 = fmul float %6, %15, !dbg !2481
  %17 = fadd float %15, %16, !dbg !2482
  store float %17, ptr %14, align 4, !dbg !2483
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !2484
  %19 = load float, ptr %18, align 4, !dbg !2484
  %20 = fmul float %10, %19, !dbg !2485
  %21 = fadd float %10, %20, !dbg !2486
  store float %21, ptr %9, align 4, !dbg !2487
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2488
  %23 = load float, ptr %22, align 4, !dbg !2488
  %24 = fmul float %6, %23, !dbg !2489
  %25 = fadd float %23, %24, !dbg !2490
  store float %25, ptr %22, align 4, !dbg !2491
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !2492
  %27 = load float, ptr %26, align 4, !dbg !2492
  %28 = tail call float @Mathf_CosFast(float noundef %27) #14, !dbg !2493
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !2494
  %30 = load float, ptr %29, align 4, !dbg !2494
  %31 = fmul float %28, %30, !dbg !2495
  %32 = load float, ptr %0, align 4, !dbg !2496
  %33 = fadd float %32, %31, !dbg !2497
  store float %33, ptr %0, align 4, !dbg !2498
  %34 = load float, ptr %26, align 4, !dbg !2499
  %35 = tail call float @Mathf_SinFast(float noundef %34) #14, !dbg !2500
  %36 = load float, ptr %29, align 4, !dbg !2501
  %37 = fmul float %35, %36, !dbg !2502
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2503
  %39 = load float, ptr %38, align 4, !dbg !2504
  %40 = fadd float %39, %37, !dbg !2505
  store float %40, ptr %38, align 4, !dbg !2506
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2507
  %42 = load float, ptr %41, align 4, !dbg !2507
  %43 = load float, ptr %26, align 4, !dbg !2508
  %44 = fadd float %42, %43, !dbg !2509
  %45 = fcmp ogt float %44, 0x400921FB40000000, !dbg !2510
  %46 = fadd float %44, 0xC01921FB40000000, !dbg !2512
  %47 = select i1 %45, float %46, float %44, !dbg !2512
  store float %47, ptr %26, align 4, !dbg !2466
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !2513
  %49 = load float, ptr %48, align 4, !dbg !2513
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !2514
  %51 = load float, ptr %50, align 4, !dbg !2515
  %52 = fadd float %49, %51, !dbg !2516
  store float %52, ptr %50, align 4, !dbg !2517
  %53 = fcmp ugt float %52, 0.000000e+00, !dbg !2518
  br i1 %53, label %55, label %54, !dbg !2520

54:                                               ; preds = %1
  store float 0.000000e+00, ptr %50, align 4, !dbg !2521
  br label %80, !dbg !2523

55:                                               ; preds = %1
  %56 = call i32 @EftWater_GetSurfaceY(ptr noundef nonnull %2) #14, !dbg !2524
  %57 = icmp eq i32 %56, 0, !dbg !2526
  br i1 %57, label %60, label %58, !dbg !2527

58:                                               ; preds = %55
  %59 = load float, ptr %2, align 4, !dbg !2528
  br label %61, !dbg !2527

60:                                               ; preds = %55
  store float 5.000000e+00, ptr %2, align 4, !dbg !2530, !DIAssignID !2532
    #dbg_assign(float 5.000000e+00, !2464, !DIExpression(), !2532, ptr %2, !DIExpression(), !2466)
  br label %61, !dbg !2533

61:                                               ; preds = %58, %60
  %62 = phi float [ %59, %58 ], [ 5.000000e+00, %60 ], !dbg !2528
  %63 = load float, ptr %11, align 4, !dbg !2534
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !2535
  %65 = load float, ptr %64, align 4, !dbg !2535
  %66 = fmul float %65, 5.000000e-01, !dbg !2536
  %67 = fsub float %63, %66, !dbg !2537
  %68 = fcmp olt float %67, %62, !dbg !2538
  br i1 %68, label %80, label %69, !dbg !2539

69:                                               ; preds = %61
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 76, !dbg !2540
  %71 = load i32, ptr %70, align 4, !dbg !2540
  %72 = icmp eq i32 %71, -1, !dbg !2542
  br i1 %72, label %79, label %73, !dbg !2543

73:                                               ; preds = %69
  %74 = load ptr addrspace(271), ptr @gBtlCam, align 4, !dbg !2544
  %75 = getelementptr %struct.EftBView, ptr addrspace(271) %74, i32 %71, !dbg !2544
  %76 = getelementptr i8, ptr addrspace(271) %75, i32 2436, !dbg !2547
  %77 = load float, ptr addrspace(271) %76, align 4, !dbg !2547
  %78 = fcmp olt float %77, %62, !dbg !2548
  br i1 %78, label %80, label %79, !dbg !2549

79:                                               ; preds = %73, %69
  br label %80, !dbg !2550

80:                                               ; preds = %73, %61, %79, %54
  %81 = phi i32 [ 1, %54 ], [ 0, %79 ], [ 1, %61 ], [ 1, %73 ], !dbg !2466
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !2551
  ret i32 %81, !dbg !2552
}

; Function Attrs: noimplicitfloat
declare !dbg !2553 dso_local float @Mathf_CosFast(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2556 dso_local float @Mathf_SinFast(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2557 dso_local void @Mtx_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2558 dso_local i32 @BtlScene_IsSecondView() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftBubble_DrawOne(ptr dead_on_return noundef %0, ptr dead_on_return noundef %1, float noundef %2, float noundef %3, i8 noundef %4, i8 noundef %5, i8 noundef %6, i8 noundef %7, ptr noundef readonly captures(none) %8, i8 noundef %9) local_unnamed_addr #0 !dbg !2559 {
  %11 = alloca %struct.Mtx44, align 4, !DIAssignID !2592
    #dbg_assign(i1 poison, !2575, !DIExpression(), !2592, ptr %11, !DIExpression(), !2593)
  %12 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !2594
    #dbg_assign(i1 poison, !2576, !DIExpression(), !2594, ptr %12, !DIExpression(), !2593)
  %13 = alloca [4 x %struct.EftBIVec], align 16, !DIAssignID !2595
    #dbg_assign(i1 poison, !2577, !DIExpression(), !2595, ptr %13, !DIExpression(), !2593)
  %14 = alloca %struct.Mtx44, align 4, !DIAssignID !2596
    #dbg_assign(i1 poison, !2579, !DIExpression(), !2596, ptr %14, !DIExpression(), !2593)
    #dbg_value(ptr %0, !2565, !DIExpression(DW_OP_deref), !2593)
    #dbg_value(ptr %1, !2566, !DIExpression(DW_OP_deref), !2593)
    #dbg_value(float %2, !2567, !DIExpression(), !2593)
    #dbg_value(float %3, !2568, !DIExpression(), !2593)
    #dbg_value(i8 %4, !2569, !DIExpression(), !2593)
    #dbg_value(i8 %5, !2570, !DIExpression(), !2593)
    #dbg_value(i8 %6, !2571, !DIExpression(), !2593)
    #dbg_value(i8 %7, !2572, !DIExpression(), !2593)
    #dbg_value(ptr %8, !2573, !DIExpression(), !2593)
    #dbg_value(i8 %9, !2574, !DIExpression(), !2593)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #13, !dbg !2597
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #13, !dbg !2598
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #13, !dbg !2599
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #13, !dbg !2600
  %15 = load ptr addrspace(271), ptr @gEftBubble, align 4, !dbg !2601
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 32, !dbg !2602
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !2603
  call void @Mtx_Copy(ptr noundef nonnull %11, ptr noundef %17) #14, !dbg !2604
  %18 = fcmp une float %3, 0.000000e+00, !dbg !2605
  br i1 %18, label %19, label %23, !dbg !2606

19:                                               ; preds = %10
  call void @Mtx_StoreIdentity(ptr noundef nonnull %14) #14, !dbg !2607
  %20 = fmul float %3, 0x400921FB40000000, !dbg !2608
  %21 = fdiv float %20, 1.800000e+02, !dbg !2609
  %22 = call float @EftMath_WrapAngle(float noundef %21) #14, !dbg !2610
    #dbg_value(float %22, !2586, !DIExpression(), !2611)
    #dbg_value(ptr %14, !2590, !DIExpression(), !2611)
    #dbg_value(ptr %14, !2591, !DIExpression(), !2611)
  call void @Mtx_RotateZ(ptr noundef nonnull %14, ptr noundef nonnull %14, float noundef %22) #14, !dbg !2612
  call void @Mtx_Mul(ptr noundef nonnull %11, ptr noundef nonnull %11, ptr noundef nonnull %14) #14, !dbg !2613
  br label %23, !dbg !2614

23:                                               ; preds = %19, %10
  %24 = fmul float %2, 5.000000e-01, !dbg !2615
    #dbg_value(float %24, !2580, !DIExpression(), !2593)
  %25 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !2616
  call void @Vec4_Copy(ptr noundef nonnull %25, ptr noundef %0) #14, !dbg !2617
  %26 = fneg float %24, !dbg !2618
  call void @Vec4_Set(ptr noundef nonnull %12, float noundef %26, float noundef %26, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !2619
  %27 = getelementptr inbounds nuw i8, ptr %12, i64 16, !dbg !2620
  call void @Vec4_Set(ptr noundef nonnull %27, float noundef %24, float noundef %26, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !2621
  %28 = getelementptr inbounds nuw i8, ptr %12, i64 32, !dbg !2622
  call void @Vec4_Set(ptr noundef nonnull %28, float noundef %26, float noundef %24, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !2623
  %29 = getelementptr inbounds nuw i8, ptr %12, i64 48, !dbg !2624
  call void @Vec4_Set(ptr noundef nonnull %29, float noundef %24, float noundef %24, float noundef 0.000000e+00, float noundef 1.000000e+00) #14, !dbg !2625
    #dbg_value(i64 0, !2581, !DIExpression(), !2593)
  call void @Mtx_MulVec4(ptr noundef nonnull %12, ptr noundef nonnull %11, ptr noundef nonnull %12) #14, !dbg !2626
  call void @Mtx_ProjectPoint(ptr noundef nonnull %13, ptr noundef %1, ptr noundef nonnull %12) #14, !dbg !2629
  %30 = load i32, ptr %13, align 16, !dbg !2630
    #dbg_value(i32 %30, !2632, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2637)
  %31 = getelementptr inbounds nuw i8, ptr %13, i64 4, !dbg !2630
  %32 = load i32, ptr %31, align 4, !dbg !2630
    #dbg_value(i32 %32, !2632, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2637)
  %33 = getelementptr inbounds nuw i8, ptr %13, i64 8, !dbg !2630
  %34 = load i32, ptr %33, align 8, !dbg !2630
    #dbg_value(i32 %34, !2632, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2637)
    #dbg_value(i32 poison, !2632, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2637)
    #dbg_value(ptr undef, !2632, !DIExpression(DW_OP_deref), !2637)
  %35 = icmp slt i32 %34, 1, !dbg !2639
  %36 = add i32 %30, -38912
  %37 = icmp ult i32 %36, -12287
  %38 = select i1 %35, i1 true, i1 %37, !dbg !2641
  %39 = add i32 %32, -38144, !dbg !2641
  %40 = icmp ult i32 %39, -10751, !dbg !2641
  %41 = select i1 %38, i1 true, i1 %40, !dbg !2641
    #dbg_value(i64 0, !2581, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2593)
  br i1 %41, label %220, label %42, !dbg !2641

42:                                               ; preds = %23
    #dbg_value(i64 1, !2581, !DIExpression(), !2593)
  call void @Mtx_MulVec4(ptr noundef nonnull %27, ptr noundef nonnull %11, ptr noundef nonnull %27) #14, !dbg !2626
  %43 = getelementptr inbounds nuw i8, ptr %13, i64 16, !dbg !2642
  call void @Mtx_ProjectPoint(ptr noundef nonnull %43, ptr noundef %1, ptr noundef nonnull %27) #14, !dbg !2629
  %44 = load i32, ptr %43, align 16, !dbg !2630
    #dbg_value(i32 %44, !2632, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2637)
  %45 = getelementptr inbounds nuw i8, ptr %13, i64 20, !dbg !2630
  %46 = load i32, ptr %45, align 4, !dbg !2630
    #dbg_value(i32 %46, !2632, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2637)
  %47 = getelementptr inbounds nuw i8, ptr %13, i64 24, !dbg !2630
  %48 = load i32, ptr %47, align 8, !dbg !2630
    #dbg_value(i32 %48, !2632, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2637)
    #dbg_value(i32 poison, !2632, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2637)
    #dbg_value(ptr undef, !2632, !DIExpression(DW_OP_deref), !2637)
  %49 = icmp slt i32 %48, 1, !dbg !2643
  %50 = add i32 %44, -38912
  %51 = icmp ult i32 %50, -12287
  %52 = select i1 %49, i1 true, i1 %51, !dbg !2644
  %53 = add i32 %46, -38144, !dbg !2644
  %54 = icmp ult i32 %53, -10751, !dbg !2644
  %55 = select i1 %52, i1 true, i1 %54, !dbg !2644
    #dbg_value(i64 1, !2581, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2593)
  br i1 %55, label %220, label %56, !dbg !2644

56:                                               ; preds = %42
    #dbg_value(i64 2, !2581, !DIExpression(), !2593)
  call void @Mtx_MulVec4(ptr noundef nonnull %28, ptr noundef nonnull %11, ptr noundef nonnull %28) #14, !dbg !2626
  %57 = getelementptr inbounds nuw i8, ptr %13, i64 32, !dbg !2642
  call void @Mtx_ProjectPoint(ptr noundef nonnull %57, ptr noundef %1, ptr noundef nonnull %28) #14, !dbg !2629
  %58 = load i32, ptr %57, align 16, !dbg !2630
    #dbg_value(i32 %58, !2632, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2637)
  %59 = getelementptr inbounds nuw i8, ptr %13, i64 36, !dbg !2630
  %60 = load i32, ptr %59, align 4, !dbg !2630
    #dbg_value(i32 %60, !2632, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2637)
  %61 = getelementptr inbounds nuw i8, ptr %13, i64 40, !dbg !2630
  %62 = load i32, ptr %61, align 8, !dbg !2630
    #dbg_value(i32 %62, !2632, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2637)
    #dbg_value(i32 poison, !2632, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2637)
    #dbg_value(ptr undef, !2632, !DIExpression(DW_OP_deref), !2637)
  %63 = icmp slt i32 %62, 1, !dbg !2645
  %64 = add i32 %58, -38912
  %65 = icmp ult i32 %64, -12287
  %66 = select i1 %63, i1 true, i1 %65, !dbg !2646
  %67 = add i32 %60, -38144, !dbg !2646
  %68 = icmp ult i32 %67, -10751, !dbg !2646
  %69 = select i1 %66, i1 true, i1 %68, !dbg !2646
    #dbg_value(i64 2, !2581, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2593)
  br i1 %69, label %220, label %70, !dbg !2646

70:                                               ; preds = %56
    #dbg_value(i64 3, !2581, !DIExpression(), !2593)
  call void @Mtx_MulVec4(ptr noundef nonnull %29, ptr noundef nonnull %11, ptr noundef nonnull %29) #14, !dbg !2626
  %71 = getelementptr inbounds nuw i8, ptr %13, i64 48, !dbg !2642
  call void @Mtx_ProjectPoint(ptr noundef nonnull %71, ptr noundef %1, ptr noundef nonnull %29) #14, !dbg !2629
  %72 = load i32, ptr %71, align 16, !dbg !2630
    #dbg_value(i32 %72, !2632, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2637)
  %73 = getelementptr inbounds nuw i8, ptr %13, i64 52, !dbg !2630
  %74 = load i32, ptr %73, align 4, !dbg !2630
    #dbg_value(i32 %74, !2632, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2637)
  %75 = getelementptr inbounds nuw i8, ptr %13, i64 56, !dbg !2630
  %76 = load i32, ptr %75, align 8, !dbg !2630
    #dbg_value(i32 %76, !2632, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2637)
    #dbg_value(i32 poison, !2632, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2637)
    #dbg_value(ptr undef, !2632, !DIExpression(DW_OP_deref), !2637)
  %77 = icmp slt i32 %76, 1, !dbg !2647
  %78 = add i32 %72, -38912
  %79 = icmp ult i32 %78, -12287
  %80 = select i1 %77, i1 true, i1 %79, !dbg !2648
  %81 = add i32 %74, -38144, !dbg !2648
  %82 = icmp ult i32 %81, -10751, !dbg !2648
  %83 = select i1 %80, i1 true, i1 %82, !dbg !2648
    #dbg_value(i64 3, !2581, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2593)
  br i1 %83, label %220, label %84, !dbg !2648

84:                                               ; preds = %70
    #dbg_value(i64 4, !2581, !DIExpression(), !2593)
  %85 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !2649
    #dbg_value(ptr addrspace(271) %85, !2584, !DIExpression(), !2593)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 128, !dbg !2650
  store ptr addrspace(271) %86, ptr @gOtCur, align 4, !dbg !2651
  %87 = icmp eq ptr addrspace(271) %85, null, !dbg !2652
  br i1 %87, label %220, label %88, !dbg !2654

88:                                               ; preds = %84
  %89 = zext i8 %9 to i32, !dbg !2655
    #dbg_value(i32 %89, !2583, !DIExpression(), !2593)
  %90 = icmp ugt i8 %9, 1, !dbg !2656
  %91 = add nsw i32 %89, -2
  %92 = select i1 %90, i32 %91, i32 %89, !dbg !2658
    #dbg_value(i32 %92, !2583, !DIExpression(), !2593)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 32, !dbg !2659
  store i64 84, ptr addrspace(271) %93, align 8, !dbg !2660
  store i32 536870919, ptr addrspace(271) %85, align 8, !dbg !2661
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 8, !dbg !2662
  store i32 268435456, ptr addrspace(271) %94, align 8, !dbg !2663
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 12, !dbg !2664
  store i32 1342177287, ptr addrspace(271) %95, align 4, !dbg !2665
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 16, !dbg !2666
  store i64 -4323455642275643391, ptr addrspace(271) %96, align 8, !dbg !2667
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 24, !dbg !2668
  store i64 268436062347616, ptr addrspace(271) %97, align 8, !dbg !2669
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 48, !dbg !2670
  store i8 %4, ptr addrspace(271) %98, align 8, !dbg !2671
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 49, !dbg !2672
  store i8 %5, ptr addrspace(271) %99, align 1, !dbg !2673
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 50, !dbg !2674
  store i8 %6, ptr addrspace(271) %100, align 2, !dbg !2675
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 51, !dbg !2676
  store i8 %7, ptr addrspace(271) %101, align 1, !dbg !2677
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 4, !dbg !2678
  store ptr addrspace(271) null, ptr addrspace(271) %102, align 4, !dbg !2679
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 52, !dbg !2680
  store float 1.000000e+00, ptr addrspace(271) %103, align 4, !dbg !2681
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 56, !dbg !2682
  store float 0.000000e+00, ptr addrspace(271) %104, align 8, !dbg !2683
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 60, !dbg !2684
  store float 0.000000e+00, ptr addrspace(271) %105, align 4, !dbg !2685
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 72, !dbg !2686
  store float 1.000000e+00, ptr addrspace(271) %106, align 8, !dbg !2687
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 76, !dbg !2688
  store float 0.000000e+00, ptr addrspace(271) %107, align 4, !dbg !2689
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 88, !dbg !2690
  store float 0.000000e+00, ptr addrspace(271) %108, align 8, !dbg !2691
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 92, !dbg !2692
  store float 1.000000e+00, ptr addrspace(271) %109, align 4, !dbg !2693
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 104, !dbg !2694
  store float 1.000000e+00, ptr addrspace(271) %110, align 8, !dbg !2695
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 108, !dbg !2696
  store float 1.000000e+00, ptr addrspace(271) %111, align 4, !dbg !2697
  %112 = load i32, ptr %13, align 16, !dbg !2698
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 64, !dbg !2699
  %114 = load i64, ptr addrspace(271) %113, align 8, !dbg !2700
  %115 = and i32 %112, 65535, !dbg !2700
  %116 = zext nneg i32 %115 to i64, !dbg !2700
  %117 = and i64 %114, -65536, !dbg !2700
  %118 = or disjoint i64 %117, %116, !dbg !2701
  store i64 %118, ptr addrspace(271) %113, align 8, !dbg !2702
  %119 = load i32, ptr %31, align 4, !dbg !2703
  %120 = shl i32 %119, 16, !dbg !2704
  %121 = zext i32 %120 to i64, !dbg !2704
  %122 = and i64 %118, -4294901761, !dbg !2704
  %123 = or disjoint i64 %122, %121, !dbg !2705
  store i64 %123, ptr addrspace(271) %113, align 8, !dbg !2706
  %124 = load i32, ptr %33, align 8, !dbg !2707
  %125 = and i32 %124, 16777215, !dbg !2708
  %126 = zext nneg i32 %125 to i64, !dbg !2708
  %127 = shl nuw nsw i64 %126, 32, !dbg !2708
  %128 = and i64 %123, 4294967295, !dbg !2708
  %129 = or disjoint i64 %127, %128, !dbg !2709
  %130 = or disjoint i64 %129, -72057594037927936, !dbg !2710
  store i64 %130, ptr addrspace(271) %113, align 8, !dbg !2711
  %131 = load i32, ptr %43, align 16, !dbg !2712
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 80, !dbg !2713
  %133 = load i64, ptr addrspace(271) %132, align 8, !dbg !2714
  %134 = and i32 %131, 65535, !dbg !2714
  %135 = zext nneg i32 %134 to i64, !dbg !2714
  %136 = and i64 %133, -65536, !dbg !2714
  %137 = or disjoint i64 %136, %135, !dbg !2715
  store i64 %137, ptr addrspace(271) %132, align 8, !dbg !2716
  %138 = getelementptr inbounds nuw i8, ptr %13, i64 20, !dbg !2717
  %139 = load i32, ptr %138, align 4, !dbg !2717
  %140 = shl i32 %139, 16, !dbg !2718
  %141 = zext i32 %140 to i64, !dbg !2718
  %142 = and i64 %137, -4294901761, !dbg !2718
  %143 = or disjoint i64 %142, %141, !dbg !2719
  store i64 %143, ptr addrspace(271) %132, align 8, !dbg !2720
  %144 = getelementptr inbounds nuw i8, ptr %13, i64 24, !dbg !2721
  %145 = load i32, ptr %144, align 8, !dbg !2721
  %146 = and i32 %145, 16777215, !dbg !2722
  %147 = zext nneg i32 %146 to i64, !dbg !2722
  %148 = shl nuw nsw i64 %147, 32, !dbg !2722
  %149 = and i64 %143, 4294967295, !dbg !2722
  %150 = or disjoint i64 %148, %149, !dbg !2723
  %151 = or disjoint i64 %150, -72057594037927936, !dbg !2724
  store i64 %151, ptr addrspace(271) %132, align 8, !dbg !2725
  %152 = load i32, ptr %57, align 16, !dbg !2726
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 96, !dbg !2727
  %154 = load i64, ptr addrspace(271) %153, align 8, !dbg !2728
  %155 = and i32 %152, 65535, !dbg !2728
  %156 = zext nneg i32 %155 to i64, !dbg !2728
  %157 = and i64 %154, -65536, !dbg !2728
  %158 = or disjoint i64 %157, %156, !dbg !2729
  store i64 %158, ptr addrspace(271) %153, align 8, !dbg !2730
  %159 = getelementptr inbounds nuw i8, ptr %13, i64 36, !dbg !2731
  %160 = load i32, ptr %159, align 4, !dbg !2731
  %161 = shl i32 %160, 16, !dbg !2732
  %162 = zext i32 %161 to i64, !dbg !2732
  %163 = and i64 %158, -4294901761, !dbg !2732
  %164 = or disjoint i64 %163, %162, !dbg !2733
  store i64 %164, ptr addrspace(271) %153, align 8, !dbg !2734
  %165 = getelementptr inbounds nuw i8, ptr %13, i64 40, !dbg !2735
  %166 = load i32, ptr %165, align 8, !dbg !2735
  %167 = and i32 %166, 16777215, !dbg !2736
  %168 = zext nneg i32 %167 to i64, !dbg !2736
  %169 = shl nuw nsw i64 %168, 32, !dbg !2736
  %170 = and i64 %164, 4294967295, !dbg !2736
  %171 = or disjoint i64 %169, %170, !dbg !2737
  %172 = or disjoint i64 %171, -72057594037927936, !dbg !2738
  store i64 %172, ptr addrspace(271) %153, align 8, !dbg !2739
  %173 = load i32, ptr %71, align 16, !dbg !2740
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 112, !dbg !2741
  %175 = load i64, ptr addrspace(271) %174, align 8, !dbg !2742
  %176 = and i32 %173, 65535, !dbg !2742
  %177 = zext nneg i32 %176 to i64, !dbg !2742
  %178 = and i64 %175, -65536, !dbg !2742
  %179 = or disjoint i64 %178, %177, !dbg !2743
  store i64 %179, ptr addrspace(271) %174, align 8, !dbg !2744
  %180 = getelementptr inbounds nuw i8, ptr %13, i64 52, !dbg !2745
  %181 = load i32, ptr %180, align 4, !dbg !2745
  %182 = shl i32 %181, 16, !dbg !2746
  %183 = zext i32 %182 to i64, !dbg !2746
  %184 = and i64 %179, -4294901761, !dbg !2746
  %185 = or disjoint i64 %184, %183, !dbg !2747
  store i64 %185, ptr addrspace(271) %174, align 8, !dbg !2748
  %186 = getelementptr inbounds nuw i8, ptr %13, i64 56, !dbg !2749
  %187 = load i32, ptr %186, align 8, !dbg !2749
  %188 = and i32 %187, 16777215, !dbg !2750
  %189 = zext nneg i32 %188 to i64, !dbg !2750
  %190 = shl nuw nsw i64 %189, 32, !dbg !2750
  %191 = and i64 %185, 4294967295, !dbg !2750
  %192 = or disjoint i64 %190, %191, !dbg !2751
  %193 = or disjoint i64 %192, -72057594037927936, !dbg !2752
  store i64 %193, ptr addrspace(271) %174, align 8, !dbg !2753
  %194 = load i32, ptr %33, align 8, !dbg !2754
  %195 = load i32, ptr %165, align 8, !dbg !2755
  %196 = load i32, ptr %186, align 8, !dbg !2756
  %197 = load i32, ptr %144, align 8, !dbg !2757
  %198 = add i32 %195, %194, !dbg !2758
  %199 = add i32 %198, %196, !dbg !2759
  %200 = add i32 %199, %197, !dbg !2760
  %201 = ashr i32 %200, 10, !dbg !2761
    #dbg_value(i32 %201, !2582, !DIExpression(), !2593)
  %202 = load i64, ptr %8, align 8, !dbg !2762
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 40, !dbg !2763
  store i64 %202, ptr addrspace(271) %203, align 8, !dbg !2764
  %204 = icmp slt i32 %201, 0, !dbg !2765
  br i1 %204, label %205, label %207, !dbg !2767

205:                                              ; preds = %88
  %206 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2768
    #dbg_value(ptr addrspace(271) %216, !2585, !DIExpression(), !2593)
  br label %214, !dbg !2770

207:                                              ; preds = %88
  %208 = icmp samesign ugt i32 %201, 4095, !dbg !2771
  %209 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !2773
    #dbg_value(ptr addrspace(271) %216, !2585, !DIExpression(), !2593)
    #dbg_value(ptr addrspace(271) %216, !2585, !DIExpression(), !2593)
  br i1 %208, label %210, label %212, !dbg !2774

210:                                              ; preds = %207
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 65520, !dbg !2775
  br label %214, !dbg !2777

212:                                              ; preds = %207
  %213 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %209, i32 %201, !dbg !2778
  br label %214

214:                                              ; preds = %210, %212, %205
  %215 = phi ptr addrspace(271) [ %211, %210 ], [ %213, %212 ], [ %206, %205 ]
  %216 = getelementptr inbounds %struct.OtEntry, ptr addrspace(271) %215, i32 %92, !dbg !2780
    #dbg_value(ptr addrspace(271) %216, !2585, !DIExpression(), !2593)
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 4, !dbg !2781
  %218 = load ptr addrspace(271), ptr addrspace(271) %217, align 4, !dbg !2781
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 4, !dbg !2782
  store ptr addrspace(271) %85, ptr addrspace(271) %219, align 4, !dbg !2783
  store ptr addrspace(271) %85, ptr addrspace(271) %217, align 4, !dbg !2784
  br label %220, !dbg !2785

220:                                              ; preds = %23, %42, %56, %70, %84, %214
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #13, !dbg !2785
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #13, !dbg !2785
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #13, !dbg !2785
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #13, !dbg !2785
  ret void, !dbg !2786
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local range(i32 0, 2) i32 @EftBubble_IsOnScreen(ptr dead_on_return noundef readonly captures(none) %0) local_unnamed_addr #6 !dbg !2633 {
    #dbg_value(ptr %0, !2632, !DIExpression(DW_OP_deref), !2787)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2788
  %3 = load i32, ptr %2, align 8, !dbg !2788
  %4 = icmp slt i32 %3, 1, !dbg !2789
  br i1 %4, label %16, label %5, !dbg !2790

5:                                                ; preds = %1
  %6 = load i32, ptr %0, align 16, !dbg !2791
  %7 = add i32 %6, -38912, !dbg !2793
  %8 = icmp ult i32 %7, -12287, !dbg !2793
  br i1 %8, label %16, label %9, !dbg !2793

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2794
  %11 = load i32, ptr %10, align 4, !dbg !2794
  %12 = icmp sgt i32 %11, 38143, !dbg !2796
  br i1 %12, label %16, label %13, !dbg !2797

13:                                               ; preds = %9
  %14 = icmp sgt i32 %11, 27392, !dbg !2798
  %15 = zext i1 %14 to i32, !dbg !2787
  br label %16, !dbg !2787

16:                                               ; preds = %13, %9, %5, %1
  %17 = phi i32 [ 0, %9 ], [ 0, %1 ], [ 0, %5 ], [ %15, %13 ], !dbg !2787
  ret i32 %17, !dbg !2800
}

; Function Attrs: noimplicitfloat
declare !dbg !2801 dso_local float @EftMath_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2802 dso_local void @Mtx_RotateY(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2803 dso_local void @Mtx_ProjectPoint(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2806 dso_local i64 @EftVram_AddTex(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_GeroUsesRuinedLightning() local_unnamed_addr #0 !dbg !2809 {
  %1 = tail call i32 @Battle_GetStage() #14, !dbg !2814
    #dbg_value(i32 %1, !2813, !DIExpression(), !2815)
  switch i32 %1, label %2 [
    i32 42, label %9
    i32 39, label %5
  ], !dbg !2816

2:                                                ; preds = %0
  %3 = tail call i32 @PortStages_ImportedArena(i32 noundef %1) #14, !dbg !2817
  %4 = icmp eq i32 %3, 3, !dbg !2818
  br i1 %4, label %5, label %9, !dbg !2819

5:                                                ; preds = %0, %2
  %6 = tail call i32 @Port_GroundStageMaterial(i32 noundef %1) #14, !dbg !2820
  %7 = icmp eq i32 %6, 1, !dbg !2821
  %8 = zext i1 %7 to i32, !dbg !2822
  br label %9

9:                                                ; preds = %0, %2, %5
  %10 = phi i32 [ 1, %0 ], [ 0, %2 ], [ %8, %5 ]
  ret i32 %10, !dbg !2823
}

; Function Attrs: noimplicitfloat
declare !dbg !2824 dso_local i32 @Battle_GetStage() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2825 dso_local i32 @PortStages_ImportedArena(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2828 dso_local i32 @Port_GroundStageMaterial(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStageScroll_Init() local_unnamed_addr #0 !dbg !2829 {
    #dbg_value(i64 720, !2831, !DIExpression(), !2834)
  %1 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !2835
    #dbg_value(i32 %1, !2833, !DIExpression(), !2834)
  %2 = tail call ptr @BtlPool_Alloc(i32 noundef %1, i32 noundef 720) #14, !dbg !2836
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2837
  store ptr addrspace(271) %3, ptr @gEftStageScroll, align 4, !dbg !2838
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 720) #14, !dbg !2839
  tail call void @EftStageScroll_Load() #15, !dbg !2840
  %5 = tail call i32 @Port_StoryActive() #14, !dbg !2841
  %6 = icmp eq i32 %5, 0, !dbg !2843
  br i1 %6, label %77, label %7, !dbg !2844

7:                                                ; preds = %0
  %8 = tail call ptr @fopen(ptr noundef nonnull @.str.2, ptr noundef nonnull @.str.3) #14, !dbg !2845
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2876
    #dbg_value(ptr addrspace(271) %9, !2848, !DIExpression(), !2877)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !2878
  br i1 %10, label %77, label %11, !dbg !2880

11:                                               ; preds = %7
  %12 = tail call i32 @fseek(ptr noundef %8, i32 noundef 0, i32 noundef 2) #14, !dbg !2881
  %13 = tail call i32 @ftell(ptr noundef %8) #14, !dbg !2882
    #dbg_value(i32 %13, !2862, !DIExpression(), !2877)
  tail call void @rewind(ptr noundef %8) #14, !dbg !2883
  %14 = icmp eq i32 %13, 66944, !dbg !2884
  br i1 %14, label %15, label %75, !dbg !2885

15:                                               ; preds = %11
    #dbg_value(i32 %13, !2864, !DIExpression(), !2886)
  %16 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !2887
    #dbg_value(i32 %16, !2868, !DIExpression(), !2886)
  %17 = tail call ptr @BtlPool_Alloc(i32 noundef %16, i32 noundef 66944) #14, !dbg !2888
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !2889
  store ptr addrspace(271) %18, ptr @sChargeStormData, align 4, !dbg !2890
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !2891
  br i1 %19, label %75, label %20, !dbg !2892

20:                                               ; preds = %15
  %21 = tail call i64 @fread(ptr noundef %17, i64 noundef 1, i64 noundef 66944, ptr noundef %8) #14, !dbg !2893
  %22 = icmp eq i64 %21, 66944, !dbg !2894
  %23 = load ptr addrspace(271), ptr @sChargeStormData, align 4, !dbg !2895
  br i1 %22, label %24, label %70, !dbg !2896

24:                                               ; preds = %20
  %25 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !2897
    #dbg_value(ptr %25, !2898, !DIExpression(), !2916)
    #dbg_value(i32 66944, !2905, !DIExpression(), !2916)
    #dbg_value(ptr %25, !2906, !DIExpression(), !2916)
    #dbg_value(i32 -2128831035, !2910, !DIExpression(), !2916)
  %26 = load i32, ptr %25, align 4, !dbg !2918
    #dbg_value(i32 %26, !2911, !DIExpression(), !2916)
  %27 = getelementptr inbounds nuw i8, ptr %25, i64 4, !dbg !2919
  %28 = load i32, ptr %27, align 4, !dbg !2920
    #dbg_value(i32 %28, !2912, !DIExpression(), !2916)
  %29 = add i32 %26, -33, !dbg !2921
  %30 = icmp ult i32 %29, -32, !dbg !2921
  %31 = icmp ugt i32 %28, 16736
  %32 = select i1 %30, i1 true, i1 %31, !dbg !2921
  br i1 %32, label %70, label %33, !dbg !2921

33:                                               ; preds = %24
  %34 = shl nuw nsw i32 %28, 2, !dbg !2923
    #dbg_value(i32 %34, !2912, !DIExpression(), !2916)
  %35 = sub nuw nsw i32 66944, %34, !dbg !2924
  %36 = lshr i32 %35, 6, !dbg !2926
  %37 = icmp samesign ugt i32 %26, %36, !dbg !2927
  br i1 %37, label %70, label %38, !dbg !2928

38:                                               ; preds = %33
    #dbg_value(i32 -2128831035, !2910, !DIExpression(), !2916)
    #dbg_value(i32 0, !2909, !DIExpression(), !2916)
  %39 = shl nuw nsw i32 %26, 6
  %40 = add nuw nsw i32 %34, %39
  %41 = zext nneg i32 %34 to i64, !dbg !2929
  %42 = zext nneg i32 %40 to i64, !dbg !2929
  br label %43, !dbg !2929

43:                                               ; preds = %60, %38
  %44 = phi i64 [ 0, %38 ], [ %65, %60 ]
  %45 = phi i32 [ -2128831035, %38 ], [ %64, %60 ]
    #dbg_value(i32 %45, !2910, !DIExpression(), !2916)
    #dbg_value(i64 %44, !2909, !DIExpression(), !2916)
  %46 = getelementptr inbounds nuw i8, ptr %25, i64 %44, !dbg !2930
  %47 = load i8, ptr %46, align 1, !dbg !2931
    #dbg_value(i8 %47, !2913, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2932)
  %48 = and i64 %44, 2147483644, !dbg !2933
  %49 = icmp eq i64 %48, 16, !dbg !2933
  br i1 %49, label %59, label %50, !dbg !2933

50:                                               ; preds = %43
  %51 = icmp samesign uge i64 %44, %41, !dbg !2935
  %52 = icmp samesign ult i64 %44, %42
  %53 = select i1 %51, i1 %52, i1 false, !dbg !2936
  br i1 %53, label %54, label %60, !dbg !2936

54:                                               ; preds = %50
  %55 = trunc nuw nsw i64 %44 to i32, !dbg !2937
  %56 = sub nsw i32 %55, %34, !dbg !2937
  %57 = and i32 %56, 56, !dbg !2937
  %58 = icmp eq i32 %57, 56, !dbg !2938
  br i1 %58, label %59, label %60, !dbg !2939

59:                                               ; preds = %54, %43
    #dbg_value(i32 0, !2913, !DIExpression(), !2932)
  br label %60, !dbg !2940

60:                                               ; preds = %59, %54, %50
  %61 = phi i8 [ 0, %59 ], [ %47, %54 ], [ %47, %50 ]
  %62 = zext i8 %61 to i32, !dbg !2941
    #dbg_value(i32 %62, !2913, !DIExpression(), !2932)
  %63 = xor i32 %45, %62, !dbg !2942
  %64 = mul i32 %63, 16777619, !dbg !2943
    #dbg_value(i32 %64, !2910, !DIExpression(), !2916)
  %65 = add nuw nsw i64 %44, 1, !dbg !2944
    #dbg_value(i64 %65, !2909, !DIExpression(), !2916)
  %66 = icmp eq i64 %65, 66944, !dbg !2945
  br i1 %66, label %67, label %43, !dbg !2946, !llvm.loop !2947

67:                                               ; preds = %60
  %68 = icmp eq i32 %64, -1031636366, !dbg !2950
  br i1 %68, label %69, label %70, !dbg !2951

69:                                               ; preds = %67
  tail call void @EftTexSet_Load32(ptr noundef nonnull @sChargeStormTex, ptr noundef nonnull %25) #14, !dbg !2952
  br label %75, !dbg !2954

70:                                               ; preds = %67, %33, %24, %20
  %71 = icmp eq ptr addrspace(271) %23, null, !dbg !2955
  br i1 %71, label %75, label %72, !dbg !2956

72:                                               ; preds = %70
    #dbg_value(ptr addrspace(271) %23, !2869, !DIExpression(), !2957)
  %73 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !2958
    #dbg_value(i32 %73, !2874, !DIExpression(), !2957)
  %74 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !2959
  tail call void @BtlPool_Free(i32 noundef %73, ptr noundef %74) #14, !dbg !2960
  store ptr addrspace(271) null, ptr @sChargeStormData, align 4, !dbg !2961
  br label %75, !dbg !2962

75:                                               ; preds = %72, %70, %69, %15, %11
  %76 = tail call i32 @fclose(ptr noundef %8) #14, !dbg !2963
  br label %77, !dbg !2964

77:                                               ; preds = %75, %7, %0
  tail call fastcc void @charge_ruined_load() #15, !dbg !2965
  ret void, !dbg !2966
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStageScroll_Load() local_unnamed_addr #0 !dbg !2967 {
  %1 = load ptr addrspace(271), ptr @gCommonRes, align 4, !dbg !2987
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !2988
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !2989
    #dbg_value(ptr addrspace(271) %3, !2971, !DIExpression(), !2990)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !2991
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2991
  %6 = and i32 %5, -4, !dbg !2992
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 %6, !dbg !2993
    #dbg_value(ptr addrspace(271) %7, !2972, !DIExpression(), !2990)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !2994
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2994
  %10 = and i32 %9, -4, !dbg !2995
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 %10, !dbg !2996
    #dbg_value(ptr addrspace(271) %11, !2973, !DIExpression(), !2990)
    #dbg_value(i32 %9, !2976, !DIExpression(), !2997)
    #dbg_value(i32 %5, !2978, !DIExpression(), !2997)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !2998
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2999
    #dbg_value(i32 %13, !2979, !DIExpression(), !2997)
  %14 = tail call i32 @Battle_GetStage() #14, !dbg !3000
    #dbg_value(i32 %14, !2980, !DIExpression(), !2997)
  %15 = icmp eq i32 %14, 15, !dbg !3001
  br i1 %15, label %16, label %21, !dbg !3002

16:                                               ; preds = %0
  %17 = tail call i32 @Port_StoryActive() #14, !dbg !3003
  %18 = icmp ne i32 %17, 0, !dbg !3004
  %19 = icmp ugt i32 %9, %5
  %20 = select i1 %18, i1 true, i1 %19, !dbg !3005
  br i1 %20, label %44, label %23, !dbg !3005

21:                                               ; preds = %0
  %22 = icmp ugt i32 %9, %5, !dbg !3006
  br i1 %22, label %44, label %23, !dbg !3007

23:                                               ; preds = %16, %21
  %24 = icmp ule i32 %5, %13, !dbg !3008
  %25 = icmp ult i32 %13, 16777217
  %26 = and i1 %24, %25, !dbg !3009
  br i1 %26, label %27, label %44, !dbg !3009

27:                                               ; preds = %23
  %28 = sub nuw i32 %13, %5, !dbg !3010
    #dbg_value(i32 %28, !2981, !DIExpression(), !3011)
    #dbg_value(ptr addrspace(271) %7, !2983, !DIExpression(), !3011)
  %29 = sub i32 %5, %9, !dbg !3012
    #dbg_value(i32 %29, !2984, !DIExpression(), !3011)
    #dbg_value(ptr addrspace(271) %11, !2985, !DIExpression(), !3011)
  %30 = tail call i32 @PortStages_ImportedArena(i32 noundef %14) #14, !dbg !3013
  %31 = icmp eq i32 %30, 1, !dbg !3014
  br i1 %31, label %39, label %32, !dbg !3015

32:                                               ; preds = %27
  %33 = tail call i32 @PortStages_ImportedArena(i32 noundef %14) #14, !dbg !3016
  %34 = icmp eq i32 %33, 3, !dbg !3017
  br i1 %34, label %39, label %35, !dbg !3018

35:                                               ; preds = %32
  %36 = tail call i32 @PortStages_ImportedArena(i32 noundef %14) #14, !dbg !3019
  %37 = icmp eq i32 %36, 5, !dbg !3020
  %38 = select i1 %37, i32 11, i32 %14, !dbg !3021
  br label %39, !dbg !3016

39:                                               ; preds = %35, %32, %27
  %40 = phi i32 [ 10, %27 ], [ %38, %35 ], [ 39, %32 ], !dbg !3022
    #dbg_value(i32 %40, !2986, !DIExpression(), !3011)
  %41 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !3023
  %42 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !3024
  %43 = tail call fastcc i32 @SS_Verified(i32 noundef %40, ptr noundef %41, i32 noundef %29, ptr noundef %42, i32 noundef %28) #15, !dbg !3025
  br label %44, !dbg !3026

44:                                               ; preds = %16, %21, %23, %39
  %45 = phi i32 [ %43, %39 ], [ 0, %23 ], [ 0, %21 ], [ 0, %16 ], !dbg !3027
  store i32 %45, ptr @sChargeSkySheet, align 4, !dbg !3028
  %46 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3029
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 704, !dbg !3030
  store i32 1, ptr addrspace(271) %47, align 8, !dbg !3031
  %48 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !3032
  %49 = load i32, ptr %48, align 1, !dbg !3033
    #dbg_value(i32 %49, !2970, !DIExpression(), !2990)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !3034
    #dbg_value(ptr addrspace(271) %50, !2972, !DIExpression(), !2990)
  %51 = sitofp i32 %49 to float, !dbg !3035
  %52 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3036
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 692, !dbg !3037
  store float %51, ptr addrspace(271) %53, align 4, !dbg !3038
  %54 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !3039
  %55 = load i32, ptr %54, align 1, !dbg !3040
    #dbg_value(i32 %55, !2970, !DIExpression(), !2990)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !3041
    #dbg_value(ptr addrspace(271) %56, !2972, !DIExpression(), !2990)
  %57 = sitofp i32 %55 to float, !dbg !3042
  %58 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3043
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 696, !dbg !3044
  store float %57, ptr addrspace(271) %59, align 8, !dbg !3045
  %60 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !3046
  %61 = load i32, ptr %60, align 1, !dbg !3047
    #dbg_value(i32 %61, !2970, !DIExpression(), !2990)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !3048
    #dbg_value(ptr addrspace(271) %62, !2972, !DIExpression(), !2990)
  %63 = sitofp i32 %61 to float, !dbg !3049
  %64 = fmul float %63, 0x3EE4F8B580000000, !dbg !3050
  %65 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3051
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 692, !dbg !3052
  %67 = load float, ptr addrspace(271) %66, align 4, !dbg !3052
  %68 = fmul float %64, %67, !dbg !3053
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 688, !dbg !3054
  store float %68, ptr addrspace(271) %69, align 8, !dbg !3055
  %70 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !3056
  %71 = load i32, ptr %70, align 1, !dbg !3057
    #dbg_value(i32 %71, !2970, !DIExpression(), !2990)
    #dbg_value(ptr addrspace(271) %62, !2972, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !2990)
  %72 = sitofp i32 %71 to float, !dbg !3058
  %73 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3059
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 700, !dbg !3060
  store float %72, ptr addrspace(271) %74, align 4, !dbg !3061
  %75 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3062
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 700, !dbg !3064
  %77 = load float, ptr addrspace(271) %76, align 4, !dbg !3064
  %78 = fcmp olt float %77, 0.000000e+00, !dbg !3065
  br i1 %78, label %79, label %84, !dbg !3066

79:                                               ; preds = %44
  %80 = tail call i32 @Port_Rand() #14, !dbg !3067
  %81 = sitofp i32 %80 to float, !dbg !3069
  %82 = fdiv float %81, 0x41DFFFFFE0000000, !dbg !3070
  %83 = fmul float %82, 3.600000e+02, !dbg !3071
    #dbg_value(float %83, !2974, !DIExpression(), !2990)
  br label %84, !dbg !3072

84:                                               ; preds = %44, %79
  %85 = phi float [ %83, %79 ], [ %77, %44 ], !dbg !3073
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !3074
    #dbg_value(ptr addrspace(271) %86, !2972, !DIExpression(), !2990)
    #dbg_value(float %85, !2974, !DIExpression(), !2990)
  %87 = fmul float %85, 0x400921FB40000000, !dbg !3075
  %88 = fdiv float %87, 1.800000e+02, !dbg !3076
  %89 = tail call float @EftMath_WrapAngle(float noundef %88) #14, !dbg !3077
    #dbg_value(float %89, !2975, !DIExpression(), !2990)
  %90 = tail call float @Port_cosf(float noundef %89) #14, !dbg !3078
    #dbg_value(float %90, !2969, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2990)
    #dbg_value(float 0.000000e+00, !2969, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2990)
  %91 = tail call float @Port_sinf(float noundef %89) #14, !dbg !3079
    #dbg_value(float %91, !2969, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2990)
    #dbg_value(float 1.000000e+00, !2969, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2990)
  %92 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3080
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 672, !dbg !3081
  store float %90, ptr addrspace(271) %93, align 8, !dbg !3082
  %94 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3083
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 676, !dbg !3084
  store float %91, ptr addrspace(271) %95, align 4, !dbg !3085
  %96 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3086
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 8, !dbg !3087
  %98 = addrspacecast ptr addrspace(271) %97 to ptr, !dbg !3088
  %99 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !3089
  tail call void @EftTexSet_Load32(ptr noundef %98, ptr noundef %99) #14, !dbg !3090
  %100 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3091
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 528, !dbg !3092
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !3091
  %103 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !3093
  tail call void @EftMesh_Init(ptr noundef %102, ptr noundef %103) #14, !dbg !3094
  %104 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3095
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 528, !dbg !3096
  %106 = addrspacecast ptr addrspace(271) %105 to ptr, !dbg !3095
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 8, !dbg !3097
  %108 = addrspacecast ptr addrspace(271) %107 to ptr, !dbg !3098
  tail call void @EftMesh_SetTex(ptr noundef %106, ptr noundef %108) #14, !dbg !3099
  %109 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3100
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 528, !dbg !3101
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !3100
  tail call void @EftMesh_SetClip(ptr noundef %111, i32 noundef 1) #14, !dbg !3102
  ret void, !dbg !3103
}

; Function Attrs: noimplicitfloat
declare !dbg !3104 dso_local i32 @Port_StoryActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @charge_ruined_load() unnamed_addr #0 !dbg !3105 {
  %1 = alloca [1024 x i8], align 16, !DIAssignID !3127
    #dbg_assign(i1 poison, !3107, !DIExpression(), !3127, ptr %1, !DIExpression(), !3128)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !3129
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 704), align 16, !dbg !3130
  tail call void @IslandPrivate_Port_ChargeBoltsBind(ptr noundef null) #14, !dbg !3131
  %2 = tail call i32 @Battle_GetStage() #14, !dbg !3132
  %3 = tail call i32 @PortStages_GrandTournamentIsland() #14, !dbg !3134
  %4 = icmp eq i32 %2, %3, !dbg !3135
  br i1 %4, label %5, label %6, !dbg !3136

5:                                                ; preds = %0
  tail call void @IslandBoltsStart() #14, !dbg !3137
  br label %85, !dbg !3139

6:                                                ; preds = %0
  %7 = load i32, ptr @sChargeSkySheet, align 4, !dbg !3140
  %8 = icmp eq i32 %7, 0, !dbg !3141
  br i1 %8, label %9, label %12, !dbg !3142

9:                                                ; preds = %6
  %10 = tail call i32 @Battle_GetStage() #14, !dbg !3143
  %11 = icmp eq i32 %10, 42, !dbg !3144
  br i1 %11, label %12, label %85, !dbg !3145

12:                                               ; preds = %9, %6
  %13 = tail call i32 @Port_StoryActive() #14, !dbg !3146
  %14 = icmp eq i32 %13, 0, !dbg !3147
  br i1 %14, label %15, label %85, !dbg !3148

15:                                               ; preds = %12
  %16 = tail call i32 @Battle_GetStage() #14, !dbg !3149
  %17 = icmp eq i32 %16, 15, !dbg !3150
  br i1 %17, label %85, label %18, !dbg !3151

18:                                               ; preds = %15
  %19 = tail call i32 @Battle_GetStage() #14, !dbg !3152
  %20 = icmp eq i32 %19, 42, !dbg !3153
  br i1 %20, label %25, label %21, !dbg !3154

21:                                               ; preds = %18
  %22 = tail call ptr @BtlScene_GetStageData() #14, !dbg !3155
    #dbg_value(ptr %22, !3113, !DIExpression(), !3156)
  %23 = tail call i32 @BtlScene_GetPackEntrySize(ptr noundef %22, i32 noundef 14) #14, !dbg !3157
  %24 = icmp sgt i32 %23, 0, !dbg !3158
  br i1 %24, label %85, label %25, !dbg !3159

25:                                               ; preds = %21, %18
  %26 = tail call ptr @Port_FileRoot() #14, !dbg !3160
    #dbg_value(ptr %26, !3116, !DIExpression(), !3161)
    #dbg_value(ptr @.str.4, !3118, !DIExpression(), !3161)
    #dbg_value(i64 1024, !3119, !DIExpression(), !3161)
    #dbg_value(ptr %1, !3120, !DIExpression(), !3161)
  %27 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr noundef %1, i64 poison, ptr poison, ptr noundef %26) #15, !dbg !3162
    #dbg_value(i32 %27, !3112, !DIExpression(), !3128)
  %28 = icmp ugt i32 %27, 1023
  br i1 %28, label %85, label %29, !dbg !3163

29:                                               ; preds = %25
  %30 = call ptr @fopen(ptr noundef nonnull %1, ptr noundef nonnull @.str.3) #14, !dbg !3165
  %31 = addrspacecast ptr %30 to ptr addrspace(271), !dbg !3166
    #dbg_value(ptr addrspace(271) %31, !3111, !DIExpression(), !3128)
  %32 = icmp eq ptr addrspace(271) %31, null, !dbg !3167
  br i1 %32, label %85, label %33, !dbg !3169

33:                                               ; preds = %29
  %34 = call i32 @fseek(ptr noundef %30, i32 noundef 2821632, i32 noundef 0) #14, !dbg !3170
  %35 = icmp eq i32 %34, 0, !dbg !3172
  br i1 %35, label %36, label %48, !dbg !3173

36:                                               ; preds = %33
  %37 = call i64 @fread(ptr noundef nonnull @sRuinedSkyData, i64 noundef 1, i64 noundef 33216, ptr noundef %30) #14, !dbg !3174
  %38 = icmp eq i64 %37, 33216, !dbg !3175
  br i1 %38, label %39, label %48, !dbg !3176

39:                                               ; preds = %36
  %40 = call i64 @fread(ptr noundef nonnull @sRuinedMeshData, i64 noundef 1, i64 noundef 3776, ptr noundef %30) #14, !dbg !3177
  %41 = icmp eq i64 %40, 3776, !dbg !3178
  br i1 %41, label %42, label %48, !dbg !3179

42:                                               ; preds = %39
  %43 = call i32 @fseek(ptr noundef %30, i32 noundef 3139968, i32 noundef 0) #14, !dbg !3180
  %44 = icmp eq i32 %43, 0, !dbg !3181
  br i1 %44, label %45, label %48, !dbg !3182

45:                                               ; preds = %42
  %46 = call i64 @fread(ptr noundef nonnull @sRuinedBoltData, i64 noundef 1, i64 noundef 100672, ptr noundef %30) #14, !dbg !3183
  %47 = icmp eq i64 %46, 100672, !dbg !3184
  br i1 %47, label %50, label %48, !dbg !3185

48:                                               ; preds = %45, %42, %39, %36, %33
  %49 = call i32 @fclose(ptr noundef %30) #14, !dbg !3186
  br label %85, !dbg !3188

50:                                               ; preds = %45
  %51 = call i32 @fclose(ptr noundef %30) #14, !dbg !3189
  %52 = call fastcc i32 @SS_Verified(i32 noundef 15, ptr noundef nonnull @sRuinedSkyData, i32 noundef 33216, ptr noundef nonnull @sRuinedMeshData, i32 noundef 3776) #15, !dbg !3190
  %53 = icmp eq i32 %52, 0, !dbg !3192
  br i1 %53, label %85, label %54, !dbg !3193

54:                                               ; preds = %50, %54
  %55 = phi i32 [ %78, %54 ], [ -2128831035, %50 ]
  %56 = phi ptr [ %74, %54 ], [ @sRuinedBoltData, %50 ]
  %57 = phi i32 [ %73, %54 ], [ 100672, %50 ]
    #dbg_value(i32 %55, !3194, !DIExpression(), !3200)
    #dbg_value(ptr %56, !3199, !DIExpression(), !3200)
    #dbg_value(i32 %57, !3198, !DIExpression(), !3200)
    #dbg_value(i32 %57, !3198, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3200)
  %58 = getelementptr inbounds nuw i8, ptr %56, i64 1, !dbg !3202
    #dbg_value(ptr %58, !3199, !DIExpression(), !3200)
  %59 = load i8, ptr %56, align 1, !dbg !3203
  %60 = zext i8 %59 to i32, !dbg !3203
  %61 = xor i32 %55, %60, !dbg !3204
  %62 = mul i32 %61, 16777619, !dbg !3205
    #dbg_value(i32 %62, !3194, !DIExpression(), !3200)
    #dbg_value(i32 %57, !3198, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_stack_value), !3200)
  %63 = getelementptr inbounds nuw i8, ptr %56, i64 2, !dbg !3206
    #dbg_value(ptr %63, !3199, !DIExpression(), !3200)
  %64 = load i8, ptr %58, align 1, !dbg !3203
  %65 = zext i8 %64 to i32, !dbg !3203
  %66 = xor i32 %62, %65, !dbg !3204
  %67 = mul i32 %66, 16777619, !dbg !3207
    #dbg_value(i32 %67, !3194, !DIExpression(), !3200)
    #dbg_value(i32 %57, !3198, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !3200)
  %68 = getelementptr inbounds nuw i8, ptr %56, i64 3, !dbg !3208
    #dbg_value(ptr %68, !3199, !DIExpression(), !3200)
  %69 = load i8, ptr %63, align 1, !dbg !3203
  %70 = zext i8 %69 to i32, !dbg !3203
  %71 = xor i32 %67, %70, !dbg !3204
  %72 = mul i32 %71, 16777619, !dbg !3209
    #dbg_value(i32 %72, !3194, !DIExpression(), !3200)
  %73 = add nsw i32 %57, -4, !dbg !3210
    #dbg_value(i32 %73, !3198, !DIExpression(), !3200)
  %74 = getelementptr inbounds nuw i8, ptr %56, i64 4, !dbg !3211
    #dbg_value(ptr %74, !3199, !DIExpression(), !3200)
  %75 = load i8, ptr %68, align 1, !dbg !3203
  %76 = zext i8 %75 to i32, !dbg !3203
  %77 = xor i32 %72, %76, !dbg !3204
  %78 = mul i32 %77, 16777619, !dbg !3212
    #dbg_value(i32 %78, !3194, !DIExpression(), !3200)
    #dbg_value(i32 %73, !3198, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3200)
  %79 = icmp eq i32 %73, 0, !dbg !3213
  br i1 %79, label %80, label %54, !dbg !3214, !llvm.loop !3215

80:                                               ; preds = %54
  %81 = icmp eq i32 %78, 1832134380, !dbg !3218
  br i1 %81, label %82, label %85, !dbg !3219

82:                                               ; preds = %80
  %83 = call ptr @memset(ptr noundef nonnull @sRuinedSky, i32 noundef 0, i32 noundef 720) #14, !dbg !3220
  store float 4.000000e+00, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 692), align 4, !dbg !3221
  store float 0x3F4A36E2E0000000, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 688), align 16, !dbg !3222
  call void @EftTexSet_Load32(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 8), ptr noundef nonnull @sRuinedSkyData) #14, !dbg !3223
  call void @EftMesh_Init(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 528), ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sRuinedMeshData, i64 16)) #14, !dbg !3224
  call void @EftMesh_SetTex(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 528), ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 8)) #14, !dbg !3225
  call void @EftMesh_SetClip(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 528), i32 noundef 1) #14, !dbg !3226
  call void @IslandPrivate_Port_ChargeBoltsBind(ptr noundef nonnull @sRuinedBoltData) #14, !dbg !3227
  store i32 1, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 704), align 16, !dbg !3228
    #dbg_value(i32 100672, !3121, !DIExpression(), !3229)
    #dbg_value(i32 3776, !3123, !DIExpression(), !3229)
    #dbg_value(i32 33216, !3124, !DIExpression(), !3229)
  %84 = call i32 @Battle_GetStage() #14, !dbg !3230
    #dbg_value(i32 %84, !3125, !DIExpression(), !3229)
    #dbg_value(ptr @.str.5, !3126, !DIExpression(), !3229)
  call void @Port_GroundTrace(ptr noundef nonnull @.str.5, i32 noundef %84, i32 noundef 33216, i32 noundef 3776, i32 noundef 100672) #14, !dbg !3231
  br label %85, !dbg !3232

85:                                               ; preds = %50, %80, %29, %25, %9, %12, %15, %21, %82, %48, %5
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !3232
  ret void, !dbg !3233
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStageScroll_Term() local_unnamed_addr #0 !dbg !3234 {
  tail call void @IslandBoltsStop() #14, !dbg !3245
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 704), align 16, !dbg !3246
  tail call void @IslandPrivate_Port_ChargeBoltsBind(ptr noundef null) #14, !dbg !3247
  store i32 0, ptr @sChargeSkySheet, align 4, !dbg !3248
  %1 = load ptr addrspace(271), ptr @sChargeStormData, align 4, !dbg !3249
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !3250
  br i1 %2, label %6, label %3, !dbg !3251

3:                                                ; preds = %0
    #dbg_value(ptr addrspace(271) %1, !3236, !DIExpression(), !3252)
  %4 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !3253
    #dbg_value(i32 %4, !3240, !DIExpression(), !3252)
  %5 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !3254
  tail call void @BtlPool_Free(i32 noundef %4, ptr noundef %5) #14, !dbg !3255
  store ptr addrspace(271) null, ptr @sChargeStormData, align 4, !dbg !3256
  br label %6, !dbg !3257

6:                                                ; preds = %3, %0
  %7 = tail call ptr @memset(ptr noundef nonnull @sChargeStormTex, i32 noundef 0, i32 noundef 520) #14, !dbg !3258
  %8 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3259
    #dbg_value(ptr addrspace(271) %8, !3241, !DIExpression(), !3260)
  %9 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !3261
    #dbg_value(i32 %9, !3244, !DIExpression(), !3260)
  %10 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !3262
  tail call void @BtlPool_Free(i32 noundef %9, ptr noundef %10) #14, !dbg !3263
  store ptr addrspace(271) null, ptr @gEftStageScroll, align 4, !dbg !3264
  ret void, !dbg !3265
}

; Function Attrs: noimplicitfloat
declare !dbg !3266 dso_local void @IslandBoltsStop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3267 dso_local void @IslandPrivate_Port_ChargeBoltsBind(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStageScroll_Update() local_unnamed_addr #0 !dbg !225 {
  %1 = tail call i32 @BtlStage_IsReady() #14, !dbg !3268
  %2 = icmp eq i32 %1, 0, !dbg !3269
  %3 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 704), align 16
  %4 = icmp eq i32 %3, 0
  %5 = select i1 %2, i1 true, i1 %4, !dbg !3270
  br i1 %5, label %11, label %6, !dbg !3270

6:                                                ; preds = %0
  %7 = tail call i32 @Port_StoryActive() #14, !dbg !3271
  %8 = icmp eq i32 %7, 0, !dbg !3274
  br i1 %8, label %9, label %11, !dbg !3275

9:                                                ; preds = %6
  %10 = tail call i32 @Port_GroundChargeSkyLevel() #14, !dbg !3276
  br label %11, !dbg !3277

11:                                               ; preds = %9, %6, %0
  %12 = phi i32 [ 0, %0 ], [ %10, %9 ], [ 0, %6 ], !dbg !3278
    #dbg_value(i32 %12, !229, !DIExpression(), !3279)
  %13 = tail call i32 @BtlScene_IsTimeStopped() #14, !dbg !3280
  %14 = icmp eq i32 %13, 0, !dbg !3281
  br i1 %14, label %15, label %21, !dbg !3282

15:                                               ; preds = %11
  %16 = tail call ptr @Battle_GetWork() #14, !dbg !3283
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 6640, !dbg !3284
  %18 = load i64, ptr %17, align 8, !dbg !3284
  %19 = and i64 %18, 256, !dbg !3285
  %20 = icmp ne i64 %19, 0, !dbg !3286
  br label %21, !dbg !3286

21:                                               ; preds = %15, %11
  %22 = phi i1 [ true, %11 ], [ %20, %15 ]
  %23 = zext i1 %22 to i32, !dbg !3287
    #dbg_value(i32 %23, !230, !DIExpression(), !3279)
  %24 = icmp sgt i32 %12, 0, !dbg !3288
  %25 = zext i1 %24 to i32, !dbg !3288
  %26 = load i32, ptr @sRuinedWasVisible, align 4, !dbg !3289
  %27 = icmp eq i32 %26, %25, !dbg !3290
  br i1 %27, label %32, label %28, !dbg !3291

28:                                               ; preds = %21
  store i32 %25, ptr @sRuinedWasVisible, align 4, !dbg !3292
  %29 = tail call i32 @Port_GroundChargeStormLevel() #14, !dbg !3293
    #dbg_value(i32 %29, !231, !DIExpression(), !3294)
    #dbg_value(i32 %12, !235, !DIExpression(), !3294)
  %30 = load i32, ptr @gGsFrame, align 4, !dbg !3295
    #dbg_value(i32 %30, !236, !DIExpression(), !3294)
  %31 = tail call i32 @Battle_GetStage() #14, !dbg !3296
    #dbg_value(i32 %31, !237, !DIExpression(), !3294)
    #dbg_value(ptr @.str, !238, !DIExpression(), !3294)
  tail call void @Port_GroundTrace(ptr noundef nonnull @.str, i32 noundef %31, i32 noundef %30, i32 noundef %12, i32 noundef %29) #14, !dbg !3297
  br label %32, !dbg !3298

32:                                               ; preds = %28, %21
  %33 = tail call i32 @Battle_GetStage() #14, !dbg !3299
  %34 = tail call i32 @PortStages_GrandTournamentIsland() #14, !dbg !3301
  %35 = icmp eq i32 %33, %34, !dbg !3302
  br i1 %35, label %36, label %38, !dbg !3303

36:                                               ; preds = %32
  br i1 %22, label %57, label %37, !dbg !3304

37:                                               ; preds = %36
  tail call void @IslandBoltsTick() #14, !dbg !3307
  br label %39, !dbg !3307

38:                                               ; preds = %32
  tail call void @IslandPrivate_Port_ChargeBoltsUpdate(i32 noundef %12, i32 noundef %23) #14, !dbg !3308
  br label %39

39:                                               ; preds = %37, %38
  %40 = icmp eq i32 %12, 0, !dbg !3309
  %41 = select i1 %40, i1 true, i1 %22, !dbg !3311
  br i1 %41, label %57, label %42, !dbg !3311

42:                                               ; preds = %39
  %43 = load float, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 688), align 16, !dbg !3312
  %44 = tail call i32 @Battle_GetStage() #14, !dbg !3314
  %45 = icmp eq i32 %44, 42, !dbg !3315
  %46 = select i1 %45, float 0x3FB70A3D60000000, float 0x3F8EB851E0000000, !dbg !3314
  %47 = sitofp i32 %12 to float, !dbg !3316
  %48 = fmul float %46, %47, !dbg !3317
  %49 = fadd float %48, 1.000000e+00, !dbg !3318
  %50 = fmul float %43, %49, !dbg !3319
  %51 = load float, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 680), align 8, !dbg !3320
  %52 = fadd float %51, %50, !dbg !3321
  store float %52, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 680), align 8, !dbg !3322
  %53 = load float, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 692), align 4, !dbg !3323
  %54 = fcmp ult float %52, %53, !dbg !3325
  br i1 %54, label %57, label %55, !dbg !3326

55:                                               ; preds = %42
  %56 = fsub float %52, %53, !dbg !3327
  store float %56, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 680), align 8, !dbg !3328
  br label %57, !dbg !3329

57:                                               ; preds = %36, %42, %55, %39
  %58 = tail call ptr @Battle_GetWork() #14, !dbg !3330
  %59 = getelementptr inbounds nuw i8, ptr %58, i64 6640, !dbg !3332
  %60 = load i64, ptr %59, align 8, !dbg !3332
  %61 = and i64 %60, 256, !dbg !3333
  %62 = icmp eq i64 %61, 0, !dbg !3334
  br i1 %62, label %63, label %156, !dbg !3335

63:                                               ; preds = %57
  %64 = tail call i32 @BtlStage_IsReady() #14, !dbg !3336
  %65 = icmp eq i32 %64, 0, !dbg !3338
  br i1 %65, label %156, label %66, !dbg !3339

66:                                               ; preds = %63
  %67 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3340
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 704, !dbg !3342
  %69 = load i32, ptr addrspace(271) %68, align 8, !dbg !3342
  %70 = icmp eq i32 %69, 0, !dbg !3343
  br i1 %70, label %156, label %71, !dbg !3344

71:                                               ; preds = %66
  %72 = load i32, ptr @sChargeSkySheet, align 4, !dbg !3345
  %73 = icmp eq i32 %72, 0, !dbg !3346
  br i1 %73, label %85, label %74, !dbg !3347

74:                                               ; preds = %71
  %75 = tail call i32 @Port_StoryActive() #14, !dbg !3348
  %76 = icmp eq i32 %75, 0, !dbg !3349
  br i1 %76, label %77, label %83, !dbg !3350

77:                                               ; preds = %74
  %78 = tail call i32 @Battle_GetStage() #14, !dbg !3351
  %79 = icmp eq i32 %78, 15, !dbg !3352
  br i1 %79, label %83, label %80, !dbg !3353

80:                                               ; preds = %77
  %81 = tail call i32 @Battle_GetStage() #14, !dbg !3354
  %82 = icmp eq i32 %81, 42, !dbg !3355
  br i1 %82, label %83, label %85, !dbg !3356

83:                                               ; preds = %80, %77, %74
  %84 = tail call i32 @Port_GroundChargeSkyLevel() #14, !dbg !3357
  br label %85, !dbg !3345

85:                                               ; preds = %71, %80, %83
  %86 = phi i32 [ %84, %83 ], [ 0, %80 ], [ 0, %71 ], !dbg !3358
    #dbg_value(i32 %86, !240, !DIExpression(), !3359)
  %87 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3360
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 688, !dbg !3361
  %89 = load float, ptr addrspace(271) %88, align 8, !dbg !3361
  %90 = sitofp i32 %86 to float, !dbg !3362
  %91 = tail call i32 @Battle_GetStage() #14, !dbg !3363
  %92 = icmp eq i32 %91, 42, !dbg !3364
  %93 = select i1 %92, float 0x3FB70A3D60000000, float 0x3F8EB851E0000000, !dbg !3363
  %94 = fmul float %93, %90, !dbg !3365
  %95 = fadd float %94, 1.000000e+00, !dbg !3366
  %96 = fmul float %89, %95, !dbg !3367
    #dbg_value(float %96, !242, !DIExpression(), !3359)
  %97 = tail call i32 @Battle_GetStage() #14, !dbg !3368
    #dbg_value(i32 %97, !243, !DIExpression(), !3369)
  %98 = load i32, ptr @EftStageScroll_Update.lastStage, align 4, !dbg !3370
  %99 = icmp eq i32 %97, %98, !dbg !3371
  br i1 %99, label %100, label %105, !dbg !3372

100:                                              ; preds = %85
  %101 = icmp sgt i32 %86, 0, !dbg !3373
  %102 = load i32, ptr @EftStageScroll_Update.lastLevel, align 4, !dbg !3374
  %103 = icmp slt i32 %102, 1, !dbg !3375
  %104 = xor i1 %101, %103, !dbg !3375
  br i1 %104, label %110, label %105, !dbg !3376

105:                                              ; preds = %100, %85
  %106 = fmul float %96, 1.000000e+04, !dbg !3377
  %107 = fptosi float %106 to i32, !dbg !3378
    #dbg_value(i32 %107, !245, !DIExpression(), !3379)
  %108 = tail call i32 @Port_GroundChargeSkyLevel() #14, !dbg !3380
    #dbg_value(i32 %108, !249, !DIExpression(), !3379)
  %109 = load i32, ptr @sChargeSkySheet, align 4, !dbg !3381
    #dbg_value(i32 %109, !250, !DIExpression(), !3379)
    #dbg_value(i32 %97, !251, !DIExpression(), !3379)
    #dbg_value(ptr @.str.1, !252, !DIExpression(), !3379)
  tail call void @Port_GroundTrace(ptr noundef nonnull @.str.1, i32 noundef %97, i32 noundef %109, i32 noundef %108, i32 noundef %107) #14, !dbg !3382
  store i32 %97, ptr @EftStageScroll_Update.lastStage, align 4, !dbg !3383
  store i32 %86, ptr @EftStageScroll_Update.lastLevel, align 4, !dbg !3384
  br label %110, !dbg !3385

110:                                              ; preds = %105, %100
  %111 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3386
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 672, !dbg !3387
  %113 = load float, ptr addrspace(271) %112, align 8, !dbg !3387
  %114 = fmul float %96, %113, !dbg !3388
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 680, !dbg !3389
  %116 = load float, ptr addrspace(271) %115, align 8, !dbg !3390
  %117 = fadd float %116, %114, !dbg !3391
  store float %117, ptr addrspace(271) %115, align 8, !dbg !3392
  %118 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3393
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 676, !dbg !3394
  %120 = load float, ptr addrspace(271) %119, align 4, !dbg !3394
  %121 = fmul float %96, %120, !dbg !3395
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 684, !dbg !3396
  %123 = load float, ptr addrspace(271) %122, align 4, !dbg !3397
  %124 = fadd float %123, %121, !dbg !3398
  store float %124, ptr addrspace(271) %122, align 4, !dbg !3399
  %125 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3400
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 680, !dbg !3402
  %127 = load float, ptr addrspace(271) %126, align 8, !dbg !3402
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 692, !dbg !3403
  %129 = load float, ptr addrspace(271) %128, align 4, !dbg !3403
  %130 = fcmp ogt float %127, %129, !dbg !3404
  br i1 %130, label %131, label %133, !dbg !3405

131:                                              ; preds = %110
  %132 = fsub float %127, %129, !dbg !3406
  br label %138, !dbg !3408

133:                                              ; preds = %110
  %134 = fneg float %129, !dbg !3409
  %135 = fcmp olt float %127, %134, !dbg !3411
  br i1 %135, label %136, label %140, !dbg !3412

136:                                              ; preds = %133
  %137 = fadd float %127, %129, !dbg !3413
  br label %138, !dbg !3415

138:                                              ; preds = %131, %136
  %139 = phi float [ %137, %136 ], [ %132, %131 ]
  store float %139, ptr addrspace(271) %126, align 8, !dbg !3416
  br label %140, !dbg !3417

140:                                              ; preds = %138, %133
  %141 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3417
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 684, !dbg !3419
  %143 = load float, ptr addrspace(271) %142, align 4, !dbg !3419
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 692, !dbg !3420
  %145 = load float, ptr addrspace(271) %144, align 4, !dbg !3420
  %146 = fcmp ogt float %143, %145, !dbg !3421
  br i1 %146, label %147, label %149, !dbg !3422

147:                                              ; preds = %140
  %148 = fsub float %143, %145, !dbg !3423
  br label %154, !dbg !3425

149:                                              ; preds = %140
  %150 = fneg float %145, !dbg !3426
  %151 = fcmp olt float %143, %150, !dbg !3428
  br i1 %151, label %152, label %156, !dbg !3429

152:                                              ; preds = %149
  %153 = fadd float %143, %145, !dbg !3430
  br label %154, !dbg !3432

154:                                              ; preds = %152, %147
  %155 = phi float [ %148, %147 ], [ %153, %152 ]
  store float %155, ptr addrspace(271) %142, align 4, !dbg !3433
  br label %156, !dbg !3434

156:                                              ; preds = %154, %149, %66, %63, %57
  ret void, !dbg !3434
}

; Function Attrs: noimplicitfloat
declare !dbg !3435 dso_local i32 @BtlScene_IsTimeStopped() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3436 dso_local i32 @Port_GroundChargeStormLevel() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3437 dso_local void @Port_GroundTrace(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3442 dso_local i32 @PortStages_GrandTournamentIsland() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3443 dso_local void @IslandBoltsTick() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3444 dso_local void @IslandPrivate_Port_ChargeBoltsUpdate(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3447 dso_local i32 @Port_GroundChargeSkyLevel() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStageScroll_Reset() local_unnamed_addr #0 !dbg !3448 {
  tail call void @EftStageScroll_Load() #15, !dbg !3449
  tail call fastcc void @charge_ruined_load() #15, !dbg !3450
  ret void, !dbg !3451
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStageScroll_DrawStub() local_unnamed_addr #0 !dbg !3452 {
  %1 = tail call i32 @BtlStage_IsReady() #14, !dbg !3453
  %2 = icmp ne i32 %1, 0, !dbg !3455
  %3 = load ptr addrspace(271), ptr @gBtlCamView, align 4
  %4 = icmp ne ptr addrspace(271) %3, null
  %5 = select i1 %2, i1 %4, i1 false, !dbg !3456
  br i1 %5, label %6, label %30, !dbg !3456

6:                                                ; preds = %0
  %7 = tail call i32 @EftStage_IsDrawOn() #14, !dbg !3457
  %8 = icmp eq i32 %7, 0, !dbg !3459
  br i1 %8, label %30, label %9, !dbg !3460

9:                                                ; preds = %6
  %10 = tail call ptr @Battle_GetWork() #14, !dbg !3461
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 6640, !dbg !3462
  %12 = load i64, ptr %11, align 8, !dbg !3462
  %13 = and i64 %12, 36028797018963968, !dbg !3463
  %14 = icmp eq i64 %13, 0, !dbg !3464
  br i1 %14, label %15, label %30, !dbg !3465

15:                                               ; preds = %9
  %16 = tail call i32 @Battle_GetStage() #14, !dbg !3466
  %17 = tail call i32 @PortStages_GrandTournamentIsland() #14, !dbg !3469
  %18 = icmp eq i32 %16, %17, !dbg !3470
  br i1 %18, label %19, label %20, !dbg !3471

19:                                               ; preds = %15
  tail call void @IslandBoltsRender() #14, !dbg !3472
  br label %30, !dbg !3472

20:                                               ; preds = %15
  %21 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 704), align 16, !dbg !3473
  %22 = icmp eq i32 %21, 0, !dbg !3475
  br i1 %22, label %28, label %23, !dbg !3476

23:                                               ; preds = %20
  %24 = tail call i32 @Port_StoryActive() #14, !dbg !3477
  %25 = icmp eq i32 %24, 0, !dbg !3478
  br i1 %25, label %26, label %28, !dbg !3479

26:                                               ; preds = %23
  %27 = tail call i32 @Port_GroundChargeSkyLevel() #14, !dbg !3480
  br label %28, !dbg !3481

28:                                               ; preds = %20, %23, %26
  %29 = phi i32 [ %27, %26 ], [ 0, %23 ], [ 0, %20 ], !dbg !3482
  tail call void @IslandPrivate_Port_ChargeBoltsDraw(i32 noundef %29) #14, !dbg !3483
  br label %30

30:                                               ; preds = %19, %28, %0, %9, %6
  ret void, !dbg !3484
}

; Function Attrs: noimplicitfloat
declare !dbg !3485 dso_local void @IslandBoltsRender() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3486 dso_local void @IslandPrivate_Port_ChargeBoltsDraw(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStageScroll_Draw() local_unnamed_addr #0 !dbg !3489 {
  %1 = alloca %struct.Mtx44, align 4, !DIAssignID !3499
    #dbg_assign(i1 poison, !3491, !DIExpression(), !3499, ptr %1, !DIExpression(), !3500)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #13, !dbg !3501
  %2 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3502
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3504
  br i1 %3, label %104, label %4, !dbg !3505

4:                                                ; preds = %0
  %5 = tail call i32 @BtlStage_IsReady() #14, !dbg !3506
  %6 = icmp eq i32 %5, 0, !dbg !3508
  br i1 %6, label %104, label %7, !dbg !3509

7:                                                ; preds = %4
  tail call void @EftGfx_UpdateClipPlanes() #14, !dbg !3510
  %8 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3511
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 704, !dbg !3513
  %10 = load i32, ptr addrspace(271) %9, align 8, !dbg !3513
  %11 = icmp eq i32 %10, 0, !dbg !3514
  br i1 %11, label %104, label %12, !dbg !3515

12:                                               ; preds = %7
  %13 = tail call i32 @EftStage_IsDrawOn() #14, !dbg !3516
  %14 = icmp eq i32 %13, 0, !dbg !3518
  br i1 %14, label %104, label %15, !dbg !3519

15:                                               ; preds = %12
  tail call void @EftStageScroll_PlaceTextures(i32 noundef 1, i32 noundef 0) #15, !dbg !3520
  %16 = tail call ptr @Dma_BeginDirect() #14, !dbg !3521
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !3522
    #dbg_value(ptr addrspace(271) %17, !3492, !DIExpression(), !3500)
  store i64 1152921504606879747, ptr addrspace(271) %17, align 8, !dbg !3523
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !3524
  store i64 14, ptr addrspace(271) %18, align 8, !dbg !3525
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 16, !dbg !3526
    #dbg_value(ptr addrspace(271) %19, !3492, !DIExpression(), !3500)
  store i64 68, ptr addrspace(271) %19, align 8, !dbg !3527
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 24, !dbg !3528
  store i64 66, ptr addrspace(271) %20, align 8, !dbg !3529
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 32, !dbg !3530
    #dbg_value(ptr addrspace(271) %21, !3492, !DIExpression(), !3500)
  store i64 327680, ptr addrspace(271) %21, align 8, !dbg !3531
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 40, !dbg !3532
  store i64 71, ptr addrspace(271) %22, align 8, !dbg !3533
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48, !dbg !3534
    #dbg_value(ptr addrspace(271) %23, !3492, !DIExpression(), !3500)
  store i64 0, ptr addrspace(271) %23, align 8, !dbg !3535
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 56, !dbg !3536
  store i64 8, ptr addrspace(271) %24, align 8, !dbg !3537
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 64, !dbg !3538
    #dbg_value(ptr addrspace(271) %25, !3492, !DIExpression(), !3500)
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !3539
  tail call void @Dma_EndDirect(ptr noundef %26) #14, !dbg !3540
  call void @Mtx_StoreIdentity(ptr noundef nonnull %1) #14, !dbg !3541
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3542
  store float 0.000000e+00, ptr %27, align 4, !dbg !3543, !DIAssignID !3544
    #dbg_assign(float 0.000000e+00, !3491, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !3544, ptr %27, !DIExpression(), !3500)
  %28 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !3545
  store float 0.000000e+00, ptr %28, align 4, !dbg !3546, !DIAssignID !3547
    #dbg_assign(float 0.000000e+00, !3491, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !3547, ptr %28, !DIExpression(), !3500)
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !3548
  store float 0.000000e+00, ptr %29, align 4, !dbg !3549, !DIAssignID !3550
    #dbg_assign(float 0.000000e+00, !3491, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !3550, ptr %29, !DIExpression(), !3500)
  %30 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3551
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 528, !dbg !3552
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !3551
  call void @EftMesh_SetRepeat(ptr noundef %32, i32 noundef 1) #14, !dbg !3553
  %33 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3554
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 528, !dbg !3555
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !3554
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 692, !dbg !3556
  %37 = load float, ptr addrspace(271) %36, align 4, !dbg !3556
  call void @EftMesh_SetUvScale(ptr noundef %35, float noundef %37) #14, !dbg !3557
  %38 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3558
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 528, !dbg !3559
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !3558
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 680, !dbg !3560
  %42 = load float, ptr addrspace(271) %41, align 8, !dbg !3560
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 684, !dbg !3561
  %44 = load float, ptr addrspace(271) %43, align 4, !dbg !3561
  call void @EftMesh_SetUvOfs(ptr noundef %40, float noundef %42, float noundef %44) #14, !dbg !3562
  %45 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3563
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 528, !dbg !3564
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !3563
  call void @EftMesh_SetMtx(ptr noundef %47, ptr noundef nonnull %1) #14, !dbg !3565
  %48 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3566
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 528, !dbg !3567
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !3566
  call void @EftMesh_DrawNow(ptr noundef %50, i32 noundef 1) #14, !dbg !3568
  %51 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 704), align 16, !dbg !3569
  %52 = icmp eq i32 %51, 0, !dbg !3571
  br i1 %52, label %104, label %53, !dbg !3572

53:                                               ; preds = %15
  %54 = call i32 @Port_StoryActive() #14, !dbg !3573
  %55 = icmp eq i32 %54, 0, !dbg !3574
  br i1 %55, label %56, label %104, !dbg !3575

56:                                               ; preds = %53
  %57 = call i32 @Port_GroundChargeSkyLevel() #14, !dbg !3576
    #dbg_value(i32 %57, !3494, !DIExpression(), !3577)
  %58 = icmp eq i32 %57, 0, !dbg !3578
  br i1 %58, label %104, label %59, !dbg !3579

59:                                               ; preds = %56
  %60 = shl nsw i32 %57, 7, !dbg !3580
  %61 = sdiv i32 %60, 225, !dbg !3581
    #dbg_value(i32 %61, !3496, !DIExpression(), !3582)
  %62 = call i32 @llvm.smin.i32(i32 %61, i32 128), !dbg !3583
    #dbg_value(i32 %62, !3496, !DIExpression(), !3582)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 8), !3585, !DIExpression(), !3595)
    #dbg_value(i32 1, !3590, !DIExpression(), !3595)
    #dbg_value(i32 0, !3591, !DIExpression(), !3595)
    #dbg_value(i32 10784, !3592, !DIExpression(), !3595)
    #dbg_value(i32 10752, !3593, !DIExpression(), !3595)
    #dbg_value(i32 0, !3594, !DIExpression(), !3595)
  %63 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 520), align 8, !dbg !3597
  %64 = icmp sgt i32 %63, 0, !dbg !3599
  br i1 %64, label %65, label %92, !dbg !3600

65:                                               ; preds = %59, %65
  %66 = phi i64 [ %88, %65 ], [ 0, %59 ]
  %67 = phi i32 [ %87, %65 ], [ 10752, %59 ]
  %68 = phi i32 [ %84, %65 ], [ 10784, %59 ]
    #dbg_value(i64 %66, !3594, !DIExpression(), !3595)
    #dbg_value(i32 %67, !3593, !DIExpression(), !3595)
    #dbg_value(i32 %68, !3592, !DIExpression(), !3595)
  %69 = getelementptr inbounds nuw %struct.EftBTex, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 8), i64 %66, !dbg !3601
  %70 = load i64, ptr %69, align 8, !dbg !3603
  %71 = and i64 %70, -2251782633832448, !dbg !3604
  %72 = zext i32 %68 to i64, !dbg !3605
  %73 = zext i32 %67 to i64, !dbg !3606
  %74 = shl i64 %73, 37, !dbg !3607
  %75 = or disjoint i64 %74, %72, !dbg !3608
  %76 = or i64 %71, %75, !dbg !3609
  %77 = or disjoint i64 %76, 17179869184, !dbg !3609
  store i64 %77, ptr %69, align 8, !dbg !3610
  %78 = getelementptr inbounds nuw i8, ptr %69, i64 8, !dbg !3611
  %79 = load ptr addrspace(271), ptr %78, align 16, !dbg !3611
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !3612
  call void @Tex_Upload(ptr noundef %80, i32 noundef %68, i32 noundef %67) #14, !dbg !3613
  %81 = load ptr addrspace(271), ptr %78, align 16, !dbg !3614
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 16, !dbg !3615
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !3615
  %84 = add nsw i32 %83, %68, !dbg !3616
    #dbg_value(i32 %84, !3592, !DIExpression(), !3595)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 20, !dbg !3617
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !3617
  %87 = add nsw i32 %86, %67, !dbg !3618
    #dbg_value(i32 %87, !3593, !DIExpression(), !3595)
  %88 = add nuw nsw i64 %66, 1, !dbg !3619
    #dbg_value(i64 %88, !3594, !DIExpression(), !3595)
  %89 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 520), align 8, !dbg !3597
  %90 = sext i32 %89 to i64, !dbg !3620
  %91 = icmp slt i64 %88, %90, !dbg !3620
  br i1 %91, label %65, label %92, !dbg !3621, !llvm.loop !3622

92:                                               ; preds = %65, %59
  %93 = call i32 @Battle_GetStage() #14, !dbg !3625
  %94 = icmp eq i32 %93, 42, !dbg !3627
  br i1 %94, label %95, label %99, !dbg !3628

95:                                               ; preds = %92
  %96 = mul nsw i32 %62, 3, !dbg !3629
  %97 = sdiv i32 %96, 4, !dbg !3630
  %98 = trunc i32 %97 to i8, !dbg !3631
  call void @EftMesh_SetColor(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 528), i8 noundef -128, i8 noundef 112, i8 noundef 62, i8 noundef %98) #14, !dbg !3632
  br label %101, !dbg !3632

99:                                               ; preds = %92
  %100 = trunc i32 %62 to i8, !dbg !3633
  call void @EftMesh_SetColor(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 528), i8 noundef -128, i8 noundef -128, i8 noundef -128, i8 noundef %100) #14, !dbg !3634
  br label %101

101:                                              ; preds = %99, %95
  %102 = load float, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 692), align 4, !dbg !3635
  call void @EftMesh_SetUvScale(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 528), float noundef %102) #14, !dbg !3636
  %103 = load float, ptr getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 680), align 8, !dbg !3637
  call void @EftMesh_SetUvOfs(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 528), float noundef %103, float noundef 0.000000e+00) #14, !dbg !3638
  call void @EftMesh_SetMtx(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 528), ptr noundef nonnull %1) #14, !dbg !3639
  call void @EftMesh_DrawNow(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sRuinedSky, i64 528), i32 noundef 1) #14, !dbg !3640
  br label %104, !dbg !3641

104:                                              ; preds = %15, %53, %56, %101, %12, %7, %4, %0
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #13, !dbg !3642
  ret void, !dbg !3643
}

; Function Attrs: noimplicitfloat
declare !dbg !3644 dso_local void @EftGfx_UpdateClipPlanes() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftStageScroll_PlaceTextures(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3645 {
    #dbg_value(i32 %0, !3647, !DIExpression(), !3650)
    #dbg_value(i32 %1, !3648, !DIExpression(), !3650)
  %3 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3651
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !3652
    #dbg_value(ptr addrspace(271) %4, !3649, !DIExpression(), !3650)
  %5 = tail call i32 @Port_StoryActive() #14, !dbg !3653
  %6 = icmp ne i32 %5, 0, !dbg !3655
  %7 = load i32, ptr @sChargeSkySheet, align 4
  %8 = icmp ne i32 %7, 0
  %9 = select i1 %6, i1 %8, i1 false, !dbg !3656
  %10 = load ptr addrspace(271), ptr @sChargeStormData, align 4
  %11 = icmp ne ptr addrspace(271) %10, null
  %12 = select i1 %9, i1 %11, i1 false, !dbg !3656
  br i1 %12, label %13, label %17, !dbg !3656

13:                                               ; preds = %2
  %14 = tail call i32 @Port_GroundChargeStormLevel() #14, !dbg !3657
  %15 = icmp sgt i32 %14, 0, !dbg !3658
  %16 = select i1 %15, ptr addrspace(271) addrspacecast (ptr @sChargeStormTex to ptr addrspace(271)), ptr addrspace(271) %4, !dbg !3659
  br label %17, !dbg !3659

17:                                               ; preds = %13, %2
  %18 = phi ptr addrspace(271) [ %4, %2 ], [ %16, %13 ], !dbg !3650
    #dbg_value(ptr addrspace(271) %18, !3649, !DIExpression(), !3650)
  %19 = load ptr addrspace(271), ptr @gEftStageScroll, align 4, !dbg !3660
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 528, !dbg !3661
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !3660
  %22 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !3662
  tail call void @EftMesh_SetTex(ptr noundef %21, ptr noundef %22) #14, !dbg !3663
    #dbg_value(ptr %22, !3585, !DIExpression(), !3664)
    #dbg_value(i32 %0, !3590, !DIExpression(), !3664)
    #dbg_value(i32 %1, !3591, !DIExpression(), !3664)
    #dbg_value(i32 10784, !3592, !DIExpression(), !3664)
    #dbg_value(i32 10752, !3593, !DIExpression(), !3664)
    #dbg_value(i32 0, !3594, !DIExpression(), !3664)
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 512
  %24 = load i32, ptr %23, align 8, !dbg !3666
  %25 = icmp sgt i32 %24, 0, !dbg !3667
  br i1 %25, label %26, label %59, !dbg !3668

26:                                               ; preds = %17
  %27 = zext i32 %0 to i64
  %28 = shl i64 %27, 34
  %29 = zext i32 %1 to i64
  %30 = shl i64 %29, 35
  %31 = or i64 %30, %28, !dbg !3668
  br label %32, !dbg !3668

32:                                               ; preds = %32, %26
  %33 = phi i64 [ 0, %26 ], [ %55, %32 ]
  %34 = phi i32 [ 10752, %26 ], [ %54, %32 ]
  %35 = phi i32 [ 10784, %26 ], [ %51, %32 ]
    #dbg_value(i64 %33, !3594, !DIExpression(), !3664)
    #dbg_value(i32 %34, !3593, !DIExpression(), !3664)
    #dbg_value(i32 %35, !3592, !DIExpression(), !3664)
  %36 = getelementptr inbounds nuw %struct.EftBTex, ptr %22, i64 %33, !dbg !3669
  %37 = load i64, ptr %36, align 8, !dbg !3670
  %38 = and i64 %37, -2251782633832448, !dbg !3671
  %39 = zext i32 %35 to i64, !dbg !3672
  %40 = zext i32 %34 to i64, !dbg !3673
  %41 = shl i64 %40, 37, !dbg !3674
  %42 = or disjoint i64 %31, %39
  %43 = or i64 %42, %41, !dbg !3675
  %44 = or i64 %43, %38, !dbg !3676
  store i64 %44, ptr %36, align 8, !dbg !3677
  %45 = getelementptr inbounds nuw i8, ptr %36, i64 8, !dbg !3678
  %46 = load ptr addrspace(271), ptr %45, align 8, !dbg !3678
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !3679
  tail call void @Tex_Upload(ptr noundef %47, i32 noundef %35, i32 noundef %34) #14, !dbg !3680
  %48 = load ptr addrspace(271), ptr %45, align 8, !dbg !3681
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 16, !dbg !3682
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !3682
  %51 = add nsw i32 %50, %35, !dbg !3683
    #dbg_value(i32 %51, !3592, !DIExpression(), !3664)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 20, !dbg !3684
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !3684
  %54 = add nsw i32 %53, %34, !dbg !3685
    #dbg_value(i32 %54, !3593, !DIExpression(), !3664)
  %55 = add nuw nsw i64 %33, 1, !dbg !3686
    #dbg_value(i64 %55, !3594, !DIExpression(), !3664)
  %56 = load i32, ptr %23, align 8, !dbg !3666
  %57 = sext i32 %56 to i64, !dbg !3687
  %58 = icmp slt i64 %55, %57, !dbg !3687
  br i1 %58, label %32, label %59, !dbg !3688, !llvm.loop !3689

59:                                               ; preds = %32, %17
  ret void, !dbg !3692
}

; Function Attrs: noimplicitfloat
declare !dbg !3693 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3697 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3700 dso_local void @EftMesh_SetRepeat(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3703 dso_local void @EftMesh_SetUvScale(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3706 dso_local void @EftMesh_SetUvOfs(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3709 dso_local void @EftMesh_SetMtx(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3712 dso_local void @EftMesh_DrawNow(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3713 dso_local void @EftMesh_SetColor(ptr noundef, i8 noundef, i8 noundef, i8 noundef, i8 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3716 dso_local void @EftMesh_SetTex(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define internal fastcc range(i32 0, 2) i32 @SS_Verified(i32 noundef %0, ptr noundef readonly captures(address_is_null) %1, i32 noundef %2, ptr noundef readonly captures(address_is_null) %3, i32 noundef %4) unnamed_addr #7 !dbg !3719 {
    #dbg_value(i32 %0, !3723, !DIExpression(), !3733)
    #dbg_value(ptr %1, !3724, !DIExpression(), !3733)
    #dbg_value(i32 %2, !3725, !DIExpression(), !3733)
    #dbg_value(ptr %3, !3726, !DIExpression(), !3733)
    #dbg_value(i32 %4, !3727, !DIExpression(), !3733)
  %6 = icmp eq ptr %1, null, !dbg !3734
  %7 = icmp eq ptr %3, null
  %8 = or i1 %6, %7, !dbg !3736
  %9 = add i32 %2, -2097153, !dbg !3736
  %10 = icmp ult i32 %9, -2097121, !dbg !3736
  %11 = or i1 %10, %8, !dbg !3736
  %12 = add i32 %4, -1048577, !dbg !3736
  %13 = icmp ult i32 %12, -1048545, !dbg !3736
  %14 = or i1 %11, %13, !dbg !3736
  br i1 %14, label %154, label %15, !dbg !3736

15:                                               ; preds = %5, %152
  %16 = phi i64 [ %153, %152 ], [ 0, %5 ]
    #dbg_value(i64 %16, !3728, !DIExpression(), !3733)
  %17 = getelementptr inbounds nuw %struct.SsProfile, ptr @sSkyProfiles, i64 %16, !dbg !3737
    #dbg_value(ptr %17, !3729, !DIExpression(), !3738)
  %18 = load i32, ptr %17, align 8, !dbg !3739
  %19 = icmp eq i32 %18, %0, !dbg !3741
  br i1 %19, label %20, label %137, !dbg !3742

20:                                               ; preds = %15
  %21 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !3743
  %22 = load i32, ptr %21, align 4, !dbg !3743
  %23 = icmp eq i32 %22, %2, !dbg !3744
  br i1 %23, label %24, label %137, !dbg !3745

24:                                               ; preds = %20
  %25 = getelementptr inbounds nuw i8, ptr %17, i64 8, !dbg !3746
  %26 = load i32, ptr %25, align 8, !dbg !3746
  %27 = icmp eq i32 %26, %4, !dbg !3747
  br i1 %27, label %30, label %137, !dbg !3748

28:                                               ; preds = %148
  %29 = getelementptr inbounds nuw i8, ptr %140, i64 20
  br label %30, !dbg !3749

30:                                               ; preds = %24, %28
  %31 = phi ptr [ %29, %28 ], [ %17, %24 ], !dbg !3737
    #dbg_value(ptr %1, !2898, !DIExpression(), !3751)
    #dbg_value(i32 %2, !2905, !DIExpression(), !3751)
    #dbg_value(ptr %1, !2906, !DIExpression(), !3751)
    #dbg_value(i32 -2128831035, !2910, !DIExpression(), !3751)
  %32 = load i32, ptr %1, align 4, !dbg !3749
    #dbg_value(i32 %32, !2911, !DIExpression(), !3751)
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3752
  %34 = load i32, ptr %33, align 4, !dbg !3753
    #dbg_value(i32 %34, !2912, !DIExpression(), !3751)
  %35 = add i32 %32, -33, !dbg !3754
  %36 = icmp ult i32 %35, -32, !dbg !3754
  %37 = lshr i32 %2, 2
  %38 = icmp ugt i32 %34, %37
  %39 = select i1 %36, i1 true, i1 %38, !dbg !3754
  br i1 %39, label %77, label %40, !dbg !3754

40:                                               ; preds = %30
  %41 = shl nuw nsw i32 %34, 2, !dbg !3755
    #dbg_value(i32 %41, !2912, !DIExpression(), !3751)
  %42 = icmp samesign ugt i32 %41, %2, !dbg !3756
  br i1 %42, label %77, label %43, !dbg !3757

43:                                               ; preds = %40
  %44 = sub nuw nsw i32 %2, %41, !dbg !3758
  %45 = lshr i32 %44, 6, !dbg !3759
  %46 = icmp samesign ugt i32 %32, %45, !dbg !3760
  br i1 %46, label %77, label %47, !dbg !3761

47:                                               ; preds = %43
    #dbg_value(i32 -2128831035, !2910, !DIExpression(), !3751)
    #dbg_value(i32 0, !2909, !DIExpression(), !3751)
  %48 = shl nuw nsw i32 %32, 6
  %49 = add nuw nsw i32 %41, %48
  %50 = zext nneg i32 %41 to i64, !dbg !3762
  %51 = zext nneg i32 %49 to i64, !dbg !3762
  %52 = zext nneg i32 %2 to i64, !dbg !3763
  br label %53, !dbg !3762

53:                                               ; preds = %70, %47
  %54 = phi i64 [ 0, %47 ], [ %75, %70 ]
  %55 = phi i32 [ -2128831035, %47 ], [ %74, %70 ]
    #dbg_value(i32 %55, !2910, !DIExpression(), !3751)
    #dbg_value(i64 %54, !2909, !DIExpression(), !3751)
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 %54, !dbg !3764
  %57 = load i8, ptr %56, align 1, !dbg !3765
    #dbg_value(i8 %57, !2913, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !3766)
  %58 = and i64 %54, 2147483644, !dbg !3767
  %59 = icmp eq i64 %58, 16, !dbg !3767
  br i1 %59, label %69, label %60, !dbg !3767

60:                                               ; preds = %53
  %61 = icmp samesign uge i64 %54, %50, !dbg !3768
  %62 = icmp samesign ult i64 %54, %51
  %63 = select i1 %61, i1 %62, i1 false, !dbg !3769
  br i1 %63, label %64, label %70, !dbg !3769

64:                                               ; preds = %60
  %65 = trunc nuw nsw i64 %54 to i32, !dbg !3770
  %66 = sub nsw i32 %65, %41, !dbg !3770
  %67 = and i32 %66, 56, !dbg !3770
  %68 = icmp eq i32 %67, 56, !dbg !3771
  br i1 %68, label %69, label %70, !dbg !3772

69:                                               ; preds = %64, %53
    #dbg_value(i32 0, !2913, !DIExpression(), !3766)
  br label %70, !dbg !3773

70:                                               ; preds = %69, %64, %60
  %71 = phi i8 [ 0, %69 ], [ %57, %64 ], [ %57, %60 ]
  %72 = zext i8 %71 to i32, !dbg !3774
    #dbg_value(i32 %72, !2913, !DIExpression(), !3766)
  %73 = xor i32 %55, %72, !dbg !3775
  %74 = mul i32 %73, 16777619, !dbg !3776
    #dbg_value(i32 %74, !2910, !DIExpression(), !3751)
  %75 = add nuw nsw i64 %54, 1, !dbg !3777
    #dbg_value(i64 %75, !2909, !DIExpression(), !3751)
  %76 = icmp eq i64 %75, %52, !dbg !3763
  br i1 %76, label %77, label %53, !dbg !3778, !llvm.loop !3779

77:                                               ; preds = %70, %30, %40, %43
  %78 = phi i32 [ 0, %40 ], [ 0, %30 ], [ 0, %43 ], [ %74, %70 ], !dbg !3751
  %79 = getelementptr inbounds nuw i8, ptr %31, i64 12, !dbg !3782
  %80 = load i32, ptr %79, align 4, !dbg !3782
  %81 = icmp eq i32 %78, %80, !dbg !3783
  br i1 %81, label %82, label %154, !dbg !3784

82:                                               ; preds = %77
  %83 = add nsw i32 %4, -1, !dbg !3785
  %84 = and i32 %4, 3, !dbg !3785
  %85 = icmp ult i32 %83, 3, !dbg !3785
  br i1 %85, label %116, label %86, !dbg !3785

86:                                               ; preds = %82
  %87 = and i32 %4, 2097148, !dbg !3785
  br label %88, !dbg !3785

88:                                               ; preds = %88, %86
  %89 = phi i32 [ -2128831035, %86 ], [ %111, %88 ]
  %90 = phi ptr [ %3, %86 ], [ %107, %88 ]
  %91 = phi i32 [ 0, %86 ], [ %112, %88 ]
    #dbg_value(i32 %89, !3194, !DIExpression(), !3787)
    #dbg_value(ptr %90, !3199, !DIExpression(), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3787)
  %92 = getelementptr inbounds nuw i8, ptr %90, i64 1, !dbg !3788
    #dbg_value(ptr %92, !3199, !DIExpression(), !3787)
  %93 = load i8, ptr %90, align 1, !dbg !3789
  %94 = zext i8 %93 to i32, !dbg !3789
  %95 = xor i32 %89, %94, !dbg !3790
  %96 = mul i32 %95, 16777619, !dbg !3791
    #dbg_value(i32 %96, !3194, !DIExpression(), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_stack_value), !3787)
  %97 = getelementptr inbounds nuw i8, ptr %90, i64 2, !dbg !3792
    #dbg_value(ptr %97, !3199, !DIExpression(), !3787)
  %98 = load i8, ptr %92, align 1, !dbg !3789
  %99 = zext i8 %98 to i32, !dbg !3789
  %100 = xor i32 %96, %99, !dbg !3790
  %101 = mul i32 %100, 16777619, !dbg !3793
    #dbg_value(i32 %101, !3194, !DIExpression(), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(DW_OP_constu, 2, DW_OP_minus, DW_OP_stack_value), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !3787)
  %102 = getelementptr inbounds nuw i8, ptr %90, i64 3, !dbg !3794
    #dbg_value(ptr %102, !3199, !DIExpression(), !3787)
  %103 = load i8, ptr %97, align 1, !dbg !3789
  %104 = zext i8 %103 to i32, !dbg !3789
  %105 = xor i32 %101, %104, !dbg !3790
  %106 = mul i32 %105, 16777619, !dbg !3795
    #dbg_value(i32 %106, !3194, !DIExpression(), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(DW_OP_constu, 3, DW_OP_minus, DW_OP_stack_value), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(DW_OP_constu, 4, DW_OP_minus, DW_OP_stack_value), !3787)
  %107 = getelementptr inbounds nuw i8, ptr %90, i64 4, !dbg !3796
    #dbg_value(ptr %107, !3199, !DIExpression(), !3787)
  %108 = load i8, ptr %102, align 1, !dbg !3789
  %109 = zext i8 %108 to i32, !dbg !3789
  %110 = xor i32 %106, %109, !dbg !3790
  %111 = mul i32 %110, 16777619, !dbg !3797
    #dbg_value(i32 %111, !3194, !DIExpression(), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(DW_OP_constu, 4, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3787)
  %112 = add i32 %91, 4, !dbg !3798
  %113 = icmp eq i32 %112, %87, !dbg !3798
  br i1 %113, label %114, label %88, !dbg !3798, !llvm.loop !3799

114:                                              ; preds = %88
  %115 = icmp eq i32 %84, 0, !dbg !3785
  br i1 %115, label %131, label %116, !dbg !3785

116:                                              ; preds = %114, %82
  %117 = phi i32 [ -2128831035, %82 ], [ %111, %114 ]
  %118 = phi ptr [ %3, %82 ], [ %107, %114 ]
  %119 = icmp ne i32 %84, 0, !dbg !3801
  tail call void @llvm.assume(i1 %119), !dbg !3801
  br label %120, !dbg !3801

120:                                              ; preds = %120, %116
  %121 = phi i32 [ %128, %120 ], [ %117, %116 ]
  %122 = phi ptr [ %124, %120 ], [ %118, %116 ]
  %123 = phi i32 [ %129, %120 ], [ 0, %116 ]
    #dbg_value(i32 %121, !3194, !DIExpression(), !3787)
    #dbg_value(ptr %122, !3199, !DIExpression(), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3787)
  %124 = getelementptr inbounds nuw i8, ptr %122, i64 1, !dbg !3802
    #dbg_value(ptr %124, !3199, !DIExpression(), !3787)
  %125 = load i8, ptr %122, align 1, !dbg !3789
  %126 = zext i8 %125 to i32, !dbg !3789
  %127 = xor i32 %121, %126, !dbg !3790
  %128 = mul i32 %127, 16777619, !dbg !3803
    #dbg_value(i32 %128, !3194, !DIExpression(), !3787)
    #dbg_value(i32 poison, !3198, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !3787)
  %129 = add i32 %123, 1, !dbg !3804
  %130 = icmp eq i32 %129, %84, !dbg !3804
  br i1 %130, label %131, label %120, !dbg !3804, !llvm.loop !3805

131:                                              ; preds = %120, %114
  %132 = phi i32 [ %111, %114 ], [ %128, %120 ], !dbg !3791
  %133 = getelementptr inbounds nuw i8, ptr %31, i64 16, !dbg !3807
  %134 = load i32, ptr %133, align 4, !dbg !3807
  %135 = icmp eq i32 %132, %134, !dbg !3808
  %136 = zext i1 %135 to i32, !dbg !3809
  br label %154

137:                                              ; preds = %24, %20, %15
    #dbg_value(i64 %16, !3728, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !3733)
  %138 = icmp eq i64 %16, 28, !dbg !3810
  br i1 %138, label %154, label %139, !dbg !3811, !llvm.loop !3812

139:                                              ; preds = %137
    #dbg_value(i64 %16, !3728, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !3733)
    #dbg_value(i64 %16, !3728, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !3733)
  %140 = getelementptr inbounds nuw %struct.SsProfile, ptr @sSkyProfiles, i64 %16, !dbg !3815
  %141 = getelementptr inbounds nuw i8, ptr %140, i64 20, !dbg !3815
    #dbg_value(ptr %141, !3729, !DIExpression(), !3738)
  %142 = load i32, ptr %141, align 4, !dbg !3739
  %143 = icmp eq i32 %142, %0, !dbg !3816
  br i1 %143, label %144, label %152, !dbg !3817

144:                                              ; preds = %139
  %145 = getelementptr inbounds nuw i8, ptr %140, i64 24, !dbg !3743
  %146 = load i32, ptr %145, align 8, !dbg !3743
  %147 = icmp eq i32 %146, %2, !dbg !3818
  br i1 %147, label %148, label %152, !dbg !3819

148:                                              ; preds = %144
  %149 = getelementptr inbounds nuw i8, ptr %140, i64 28, !dbg !3746
  %150 = load i32, ptr %149, align 4, !dbg !3746
  %151 = icmp eq i32 %150, %4, !dbg !3820
  br i1 %151, label %28, label %152, !dbg !3821

152:                                              ; preds = %148, %144, %139
  %153 = add nuw nsw i64 %16, 2, !dbg !3822
    #dbg_value(i64 %153, !3728, !DIExpression(), !3733)
  br label %15, !dbg !3823

154:                                              ; preds = %137, %131, %77, %5
  %155 = phi i32 [ 0, %5 ], [ 0, %77 ], [ %136, %131 ], [ 0, %137 ], !dbg !3733
  ret i32 %155, !dbg !3824
}

; Function Attrs: noimplicitfloat
declare !dbg !3825 dso_local float @Port_cosf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3828 dso_local float @Port_sinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3829 dso_local void @EftMesh_Init(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3832 dso_local void @EftMesh_SetClip(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @EftGeyser_Create(ptr noundef %0) local_unnamed_addr #0 !dbg !3833 {
    #dbg_value(ptr %0, !3855, !DIExpression(), !3856)
  %2 = load ptr addrspace(271), ptr @gEftGeyserMgr, align 4, !dbg !3857
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !3859
  br i1 %3, label %8, label %4, !dbg !3860

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr addrspace(271) %2, align 8, !dbg !3861
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !3862
  %7 = tail call ptr @BtlTaskList_AddTail(ptr noundef %6, ptr noundef nonnull @gEftGeyserClass, ptr noundef %0) #14, !dbg !3863
  br label %8, !dbg !3864

8:                                                ; preds = %1, %4
  %9 = phi ptr [ %7, %4 ], [ null, %1 ], !dbg !3856
  ret ptr %9, !dbg !3865
}

; Function Attrs: noimplicitfloat
declare !dbg !3866 dso_local ptr @BtlTaskList_AddTail(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @EftGeyser_GetWork(ptr noundef readonly captures(address_is_null) %0) local_unnamed_addr #8 !dbg !3869 {
    #dbg_value(ptr %0, !3886, !DIExpression(), !3887)
  %2 = icmp eq ptr %0, null, !dbg !3888
  br i1 %2, label %17, label %3, !dbg !3890

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3891
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !3891
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !3893
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftGeyser_Update to ptr addrspace(271)), !dbg !3894
  br i1 %7, label %8, label %17, !dbg !3895

8:                                                ; preds = %3
  %9 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !3896
  %10 = load i8, ptr addrspace(271) %9, align 4, !dbg !3896
  %11 = and i8 %10, 1, !dbg !3896
  %12 = icmp eq i8 %11, 0, !dbg !3898
  br i1 %12, label %13, label %17, !dbg !3899

13:                                               ; preds = %8
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3900
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !3901
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !3902
  br label %17, !dbg !3903

17:                                               ; preds = %8, %3, %1, %13
  %18 = phi ptr [ %16, %13 ], [ null, %1 ], [ null, %3 ], [ null, %8 ], !dbg !3887
  ret ptr %18, !dbg !3904
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGeyser_Update(ptr noundef captures(none) %0) #0 !dbg !3905 {
    #dbg_value(ptr %0, !3907, !DIExpression(), !3910)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3911
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !3912
    #dbg_value(ptr addrspace(271) %3, !3908, !DIExpression(), !3910)
  %4 = tail call i32 @BtlScene_IsTimeStopped() #14, !dbg !3913
  %5 = icmp eq i32 %4, 0, !dbg !3915
  br i1 %5, label %6, label %99, !dbg !3916

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 1, !dbg !3917
  %8 = load i8, ptr %7, align 1, !dbg !3918
  switch i8 %8, label %87 [
    i8 0, label %9
    i8 1, label %14
    i8 2, label %37
    i8 3, label %43
    i8 4, label %64
    i8 5, label %79
  ], !dbg !3919

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 244, !dbg !3920
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !3923
  %12 = add nsw i32 %11, -1, !dbg !3924
  store i32 %12, ptr addrspace(271) %10, align 4, !dbg !3925
  %13 = icmp slt i32 %11, 2, !dbg !3926
  br i1 %13, label %85, label %87, !dbg !3927

14:                                               ; preds = %6
  %15 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3928
    #dbg_value(ptr %0, !3929, !DIExpression(), !3935)
    #dbg_value(ptr %15, !3934, !DIExpression(), !3935)
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 112, !dbg !3937
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(112) %16, ptr noundef nonnull align 16 dereferenceable(112) %15, i64 112, i1 false), !dbg !3938
  %17 = getelementptr inbounds nuw i8, ptr %15, i64 160, !dbg !3939
  %18 = getelementptr inbounds nuw i8, ptr %15, i64 144, !dbg !3940
  tail call void @Vec4_Copy(ptr noundef nonnull %17, ptr noundef nonnull %18) #14, !dbg !3941
  %19 = getelementptr inbounds nuw i8, ptr %15, i64 172, !dbg !3942
  store float 0.000000e+00, ptr %19, align 4, !dbg !3943
  %20 = getelementptr inbounds nuw i8, ptr %15, i64 44, !dbg !3944
  %21 = load float, ptr %20, align 4, !dbg !3944
  %22 = getelementptr inbounds nuw i8, ptr %15, i64 204, !dbg !3945
  %23 = load i32, ptr %22, align 4, !dbg !3945
  %24 = sitofp i32 %23 to float, !dbg !3946
  %25 = fdiv float %21, %24, !dbg !3947
  %26 = getelementptr inbounds nuw i8, ptr %15, i64 224, !dbg !3948
  store float %25, ptr %26, align 16, !dbg !3949
  %27 = getelementptr inbounds nuw i8, ptr %15, i64 240, !dbg !3950
  %28 = load ptr addrspace(271), ptr %27, align 16, !dbg !3950
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !3951
  tail call void @EftSteam_SetPaused(ptr noundef %29, i32 noundef 0) #14, !dbg !3952
  %30 = load ptr addrspace(271), ptr %27, align 16, !dbg !3953
  %31 = addrspacecast ptr addrspace(271) %30 to ptr, !dbg !3954
  tail call void @EftSteam_SetPos(ptr noundef %31, ptr noundef nonnull %15) #14, !dbg !3955
  %32 = getelementptr inbounds nuw i8, ptr %15, i64 236, !dbg !3956
  %33 = load ptr addrspace(271), ptr %32, align 4, !dbg !3956
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !3957
  tail call void @EftSmoke_SetPos(ptr noundef %34, ptr noundef nonnull %15) #14, !dbg !3958
  %35 = load i8, ptr %7, align 1, !dbg !3959
  %36 = add i8 %35, 1, !dbg !3960
  store i8 %36, ptr %7, align 1, !dbg !3961
  br label %37, !dbg !3962

37:                                               ; preds = %6, %14
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 116, !dbg !3963
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !3964
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !3965
  store float %39, ptr addrspace(271) %40, align 4, !dbg !3966
  %41 = load i8, ptr %7, align 1, !dbg !3967
  %42 = add i8 %41, 1, !dbg !3968
  br label %85, !dbg !3969

43:                                               ; preds = %6
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224, !dbg !3970
  %45 = load float, ptr addrspace(271) %44, align 16, !dbg !3970
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 172, !dbg !3971
  %47 = load float, ptr addrspace(271) %46, align 4, !dbg !3972
  %48 = fadd float %45, %47, !dbg !3973
  store float %48, ptr addrspace(271) %46, align 4, !dbg !3974
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 44, !dbg !3975
  %50 = load float, ptr addrspace(271) %49, align 4, !dbg !3975
  %51 = fcmp ogt float %48, %50, !dbg !3977
  br i1 %51, label %52, label %53, !dbg !3978

52:                                               ; preds = %43
  store float %50, ptr addrspace(271) %46, align 4, !dbg !3979
  br label %53, !dbg !3981

53:                                               ; preds = %52, %43
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 200, !dbg !3982
  %55 = load i32, ptr addrspace(271) %54, align 8, !dbg !3984
  %56 = add nsw i32 %55, -1, !dbg !3985
  store i32 %56, ptr addrspace(271) %54, align 8, !dbg !3986
  %57 = icmp slt i32 %55, 2, !dbg !3987
  br i1 %57, label %58, label %87, !dbg !3988

58:                                               ; preds = %53
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 240, !dbg !3989
  %60 = load ptr addrspace(271), ptr addrspace(271) %59, align 16, !dbg !3989
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !3991
  tail call void @EftSteam_SetPaused(ptr noundef %61, i32 noundef 1) #14, !dbg !3992
  store i32 0, ptr addrspace(271) %54, align 8, !dbg !3993
  %62 = load i8, ptr %7, align 1, !dbg !3994
  %63 = add i8 %62, 1, !dbg !3995
  br label %85, !dbg !3996

64:                                               ; preds = %6
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 224, !dbg !3997
  %66 = load float, ptr addrspace(271) %65, align 16, !dbg !3997
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 172, !dbg !3998
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !3999
  %69 = fsub float %68, %66, !dbg !4000
  store float %69, ptr addrspace(271) %67, align 4, !dbg !4001
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 192, !dbg !4002
  %71 = load float, ptr addrspace(271) %70, align 16, !dbg !4002
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 132, !dbg !4003
  %73 = load float, ptr addrspace(271) %72, align 4, !dbg !4004
  %74 = fadd float %71, %73, !dbg !4005
  store float %74, ptr addrspace(271) %72, align 4, !dbg !4006
  %75 = fcmp ugt float %69, 0.000000e+00, !dbg !4007
  br i1 %75, label %87, label %76, !dbg !4009

76:                                               ; preds = %64
  store float 0.000000e+00, ptr addrspace(271) %67, align 4, !dbg !4010
  %77 = load i8, ptr %7, align 1, !dbg !4012
  %78 = add i8 %77, 1, !dbg !4013
  br label %85, !dbg !4014

79:                                               ; preds = %6
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 208, !dbg !4015
  %81 = load i32, ptr addrspace(271) %80, align 16, !dbg !4017
  %82 = add nsw i32 %81, -1, !dbg !4018
  store i32 %82, ptr addrspace(271) %80, align 16, !dbg !4019
  %83 = icmp slt i32 %81, 2, !dbg !4020
  br i1 %83, label %84, label %87, !dbg !4021

84:                                               ; preds = %79
  store i32 0, ptr addrspace(271) %80, align 16, !dbg !4022
  br label %85, !dbg !4024

85:                                               ; preds = %9, %37, %58, %76, %84
  %86 = phi i8 [ 1, %84 ], [ %78, %76 ], [ %63, %58 ], [ %42, %37 ], [ 1, %9 ]
  store i8 %86, ptr %7, align 1, !dbg !4025
  br label %87, !dbg !4026

87:                                               ; preds = %85, %79, %64, %53, %9, %6
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 196, !dbg !4026
  %89 = load float, ptr addrspace(271) %88, align 4, !dbg !4026
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 228, !dbg !4027
  %91 = load float, ptr addrspace(271) %90, align 4, !dbg !4028
  %92 = fsub float %91, %89, !dbg !4029
  %93 = fcmp ogt float %92, 1.000000e+00, !dbg !4030
  %94 = fadd float %92, -1.000000e+00, !dbg !4032
  %95 = select i1 %93, float %94, float %92, !dbg !4032
  %96 = fcmp olt float %95, 0.000000e+00, !dbg !4033
  %97 = fadd float %95, 1.000000e+00, !dbg !4035
  %98 = select i1 %96, float %97, float %95, !dbg !4035
  store float %98, ptr addrspace(271) %90, align 4, !dbg !3910
  br label %99, !dbg !4036

99:                                               ; preds = %1, %87
  ret void, !dbg !4037
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGeyser_Kill(ptr noundef %0) local_unnamed_addr #0 !dbg !4038 {
    #dbg_value(ptr %0, !4040, !DIExpression(), !4041)
  %2 = icmp eq ptr %0, null, !dbg !4042
  br i1 %2, label %14, label %3, !dbg !4044

3:                                                ; preds = %1
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4045
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4045
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !4047
  %7 = icmp eq ptr addrspace(271) %6, addrspacecast (ptr @EftGeyser_Update to ptr addrspace(271)), !dbg !4048
  br i1 %7, label %8, label %14, !dbg !4049

8:                                                ; preds = %3
  %9 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !4050
  %10 = load i8, ptr addrspace(271) %9, align 4, !dbg !4050
  %11 = and i8 %10, 1, !dbg !4050
  %12 = icmp eq i8 %11, 0, !dbg !4052
  br i1 %12, label %13, label %14, !dbg !4053

13:                                               ; preds = %8
  tail call void @BtlTask_SetDead(ptr noundef nonnull %0) #14, !dbg !4054
  br label %14, !dbg !4055

14:                                               ; preds = %8, %3, %1, %13
  ret void, !dbg !4056
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGeyser_MgrInit(ptr noundef %0) local_unnamed_addr #0 !dbg !4057 {
  %2 = alloca %struct.EftGeyserParam, align 16, !DIAssignID !4093
    #dbg_assign(i1 poison, !4060, !DIExpression(), !4093, ptr %2, !DIExpression(), !4094)
    #dbg_value(ptr %0, !4059, !DIExpression(), !4094)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4095
  %3 = tail call ptr @BtlScene_GetStageData() #14, !dbg !4096
    #dbg_value(ptr addrspace(271) poison, !4061, !DIExpression(), !4094)
  %4 = tail call i32 @BtlStage_GetFxResA() #14, !dbg !4097
    #dbg_value(i32 %4, !4062, !DIExpression(), !4094)
    #dbg_value(i64 528, !4087, !DIExpression(), !4098)
  %5 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !4099
    #dbg_value(i32 %5, !4089, !DIExpression(), !4098)
  %6 = tail call ptr @BtlPool_Alloc(i32 noundef %5, i32 noundef 528) #14, !dbg !4100
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !4101
  store ptr addrspace(271) %7, ptr @gEftGeyserMgr, align 4, !dbg !4102
  %8 = tail call ptr @memset(ptr noundef %6, i32 noundef 0, i32 noundef 528) #14, !dbg !4103
  %9 = add nsw i32 %4, 1, !dbg !4104
  %10 = tail call ptr @BtlTask_CreateChildList(ptr noundef %0, i32 noundef %9, i32 noundef 256) #14, !dbg !4105
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !4106
  %12 = load ptr addrspace(271), ptr @gEftGeyserMgr, align 4, !dbg !4107
  store ptr addrspace(271) %11, ptr addrspace(271) %12, align 8, !dbg !4108
  %13 = tail call ptr @BtlScene_GetPackEntry(ptr noundef %3, i32 noundef 18) #14, !dbg !4109
    #dbg_value(ptr %13, !4090, !DIExpression(), !4110)
  %14 = load ptr addrspace(271), ptr @gEftGeyserMgr, align 4, !dbg !4111
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 8, !dbg !4112
    #dbg_value(ptr addrspace(271) %15, !4092, !DIExpression(), !4110)
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !4113
  tail call void @EftTexSet_Load32(ptr noundef %16, ptr noundef %13) #14, !dbg !4114
  %17 = tail call ptr @BtlStage_GetFxResA2() #14, !dbg !4115
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !4116
    #dbg_value(ptr addrspace(271) %18, !4063, !DIExpression(), !4094)
  %19 = icmp ne ptr addrspace(271) %18, null, !dbg !4117
    #dbg_value(i32 0, !4086, !DIExpression(), !4094)
  %20 = icmp sgt i32 %4, 0
  %21 = select i1 %19, i1 %20, i1 false, !dbg !4119
  br i1 %21, label %22, label %87, !dbg !4119

22:                                               ; preds = %1
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 48
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 64
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 68
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 72
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 76
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 80
  %30 = getelementptr inbounds nuw i8, ptr %2, i64 84
  %31 = getelementptr inbounds nuw i8, ptr %2, i64 88
  %32 = getelementptr inbounds nuw i8, ptr %2, i64 92
  %33 = getelementptr inbounds nuw i8, ptr %2, i64 96
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %35 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %36 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %37 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 20
  br label %39, !dbg !4120

39:                                               ; preds = %22, %84
  %40 = phi i32 [ 0, %22 ], [ %85, %84 ]
    #dbg_value(i32 %40, !4086, !DIExpression(), !4094)
  %41 = getelementptr inbounds nuw %struct.EftGeyserRec, ptr addrspace(271) %18, i32 %40, !dbg !4122
    #dbg_value(ptr addrspace(271) %41, !4085, !DIExpression(), !4094)
  %42 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 112) #14, !dbg !4125
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 30, !dbg !4126
  %44 = load i8, ptr addrspace(271) %43, align 2, !dbg !4126
  %45 = uitofp i8 %44 to float, !dbg !4127
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 31, !dbg !4128
  %47 = load i8, ptr addrspace(271) %46, align 1, !dbg !4128
  %48 = uitofp i8 %47 to float, !dbg !4129
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 32, !dbg !4130
  %50 = load i8, ptr addrspace(271) %49, align 4, !dbg !4130
  %51 = uitofp i8 %50 to float, !dbg !4131
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 33, !dbg !4132
  %53 = load i8, ptr addrspace(271) %52, align 1, !dbg !4132
  %54 = uitofp i8 %53 to float, !dbg !4133
  call void @Vec4_Set(ptr noundef nonnull %23, float noundef %45, float noundef %48, float noundef %51, float noundef %54) #14, !dbg !4134
  call void @Vec4_Copy(ptr noundef nonnull %24, ptr noundef nonnull %23) #14, !dbg !4135
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 12, !dbg !4136
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !4137
  store float %56, ptr %25, align 16, !dbg !4138, !DIAssignID !4139
    #dbg_assign(float %56, !4060, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !4139, ptr %25, !DIExpression(), !4094)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 16, !dbg !4140
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !4141
  store float %58, ptr %26, align 4, !dbg !4142, !DIAssignID !4143
    #dbg_assign(float %58, !4060, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !4143, ptr %26, !DIExpression(), !4094)
  store float 1.000000e+00, ptr %27, align 8, !dbg !4144, !DIAssignID !4145
    #dbg_assign(float 1.000000e+00, !4060, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !4145, ptr %27, !DIExpression(), !4094)
  store float 1.000000e+00, ptr %28, align 4, !dbg !4146, !DIAssignID !4147
    #dbg_assign(float 1.000000e+00, !4060, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !4147, ptr %28, !DIExpression(), !4094)
  store float 2.000000e+00, ptr %29, align 16, !dbg !4148, !DIAssignID !4149
    #dbg_assign(float 2.000000e+00, !4060, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !4149, ptr %29, !DIExpression(), !4094)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 20, !dbg !4150
  %60 = load float, ptr addrspace(271) %59, align 4, !dbg !4151
  store float %60, ptr %30, align 4, !dbg !4152, !DIAssignID !4153
    #dbg_assign(float %60, !4060, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !4153, ptr %30, !DIExpression(), !4094)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 24, !dbg !4154
  %62 = load i16, ptr addrspace(271) %61, align 4, !dbg !4155
  %63 = zext i16 %62 to i32, !dbg !4156
  store i32 %63, ptr %31, align 8, !dbg !4157, !DIAssignID !4158
    #dbg_assign(i32 %63, !4060, !DIExpression(DW_OP_LLVM_fragment, 704, 32), !4158, ptr %31, !DIExpression(), !4094)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 26, !dbg !4159
  %65 = load i16, ptr addrspace(271) %64, align 2, !dbg !4160
  %66 = zext i16 %65 to i32, !dbg !4161
  store i32 %66, ptr %32, align 4, !dbg !4162, !DIAssignID !4163
    #dbg_assign(i32 %66, !4060, !DIExpression(DW_OP_LLVM_fragment, 736, 32), !4163, ptr %32, !DIExpression(), !4094)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 28, !dbg !4164
  %68 = load i16, ptr addrspace(271) %67, align 4, !dbg !4165
  %69 = zext i16 %68 to i32, !dbg !4166
  store i32 %69, ptr %33, align 16, !dbg !4167, !DIAssignID !4168
    #dbg_assign(i32 %69, !4060, !DIExpression(DW_OP_LLVM_fragment, 768, 32), !4168, ptr %33, !DIExpression(), !4094)
  %70 = load float, ptr addrspace(271) %41, align 4, !dbg !4169
  store float %70, ptr %2, align 16, !dbg !4170, !DIAssignID !4171
    #dbg_assign(float %70, !4060, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !4171, ptr %2, !DIExpression(), !4094)
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 4, !dbg !4172
  %72 = load float, ptr addrspace(271) %71, align 4, !dbg !4173
  store float %72, ptr %34, align 4, !dbg !4174, !DIAssignID !4175
    #dbg_assign(float %72, !4060, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4175, ptr %34, !DIExpression(), !4094)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 8, !dbg !4176
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !4177
  store float %74, ptr %35, align 8, !dbg !4178, !DIAssignID !4179
    #dbg_assign(float %74, !4060, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !4179, ptr %35, !DIExpression(), !4094)
  store float 1.000000e+00, ptr %36, align 4, !dbg !4180, !DIAssignID !4181
    #dbg_assign(float 1.000000e+00, !4060, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4181, ptr %36, !DIExpression(), !4094)
  call void @Vec4_Copy(ptr noundef nonnull %37, ptr noundef nonnull %2) #14, !dbg !4182
  %75 = load float, ptr %34, align 4, !dbg !4183
  %76 = load float, ptr %26, align 4, !dbg !4184
  %77 = fadd float %75, %76, !dbg !4185
  store float %77, ptr %38, align 4, !dbg !4186, !DIAssignID !4187
    #dbg_assign(float %77, !4060, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4187, ptr %38, !DIExpression(), !4094)
    #dbg_value(ptr %2, !3855, !DIExpression(), !4188)
  %78 = load ptr addrspace(271), ptr @gEftGeyserMgr, align 4, !dbg !4190
  %79 = icmp eq ptr addrspace(271) %78, null, !dbg !4191
  br i1 %79, label %84, label %80, !dbg !4192

80:                                               ; preds = %39
  %81 = load ptr addrspace(271), ptr addrspace(271) %78, align 8, !dbg !4193
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !4194
  %83 = call ptr @BtlTaskList_AddTail(ptr noundef %82, ptr noundef nonnull @gEftGeyserClass, ptr noundef nonnull %2) #14, !dbg !4195
  br label %84, !dbg !4196

84:                                               ; preds = %39, %80
  %85 = add nuw nsw i32 %40, 1, !dbg !4197
    #dbg_value(i32 %85, !4086, !DIExpression(), !4094)
  %86 = icmp eq i32 %85, %4, !dbg !4198
  br i1 %86, label %87, label %39, !dbg !4199, !llvm.loop !4200

87:                                               ; preds = %84, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4203
  ret void, !dbg !4204
}

; Function Attrs: noimplicitfloat
declare !dbg !4205 dso_local i32 @BtlStage_GetFxResA() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4206 dso_local ptr @BtlTask_CreateChildList(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4209 dso_local ptr @BtlStage_GetFxResA2() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGeyser_MgrTerm() local_unnamed_addr #0 !dbg !4213 {
  %1 = load ptr addrspace(271), ptr @gEftGeyserMgr, align 4, !dbg !4225
    #dbg_value(ptr addrspace(271) %1, !4215, !DIExpression(), !4226)
  %2 = tail call i32 @BtlPool_GetCurrent() #14, !dbg !4227
    #dbg_value(i32 %2, !4224, !DIExpression(), !4226)
  %3 = addrspacecast ptr addrspace(271) %1 to ptr, !dbg !4228
  tail call void @BtlPool_Free(i32 noundef %2, ptr noundef %3) #14, !dbg !4229
  store ptr addrspace(271) null, ptr @gEftGeyserMgr, align 4, !dbg !4230
  ret void, !dbg !4231
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGeyser_MgrUpdate() local_unnamed_addr #0 !dbg !4232 {
  %1 = load ptr addrspace(271), ptr @gEftGeyserMgr, align 4, !dbg !4233
  %2 = load ptr addrspace(271), ptr addrspace(271) %1, align 8, !dbg !4235
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !4236
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !4236
  %5 = icmp eq i32 %4, 0, !dbg !4237
  br i1 %5, label %12, label %6, !dbg !4238

6:                                                ; preds = %0
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 24, !dbg !4239
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !4241
  %9 = tail call i64 @EftVram_AddTex(ptr noundef %8, i32 noundef 1, i32 noundef 0) #14, !dbg !4242
  %10 = load ptr addrspace(271), ptr @gEftGeyserMgr, align 4, !dbg !4243
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !4243
  store i64 %9, ptr addrspace(271) %11, align 8, !dbg !4244
  br label %12, !dbg !4245

12:                                               ; preds = %6, %0
  ret void, !dbg !4246
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGeyser_Init(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #0 !dbg !4247 {
    #dbg_value(ptr %0, !4251, !DIExpression(), !4254)
    #dbg_value(ptr %1, !4252, !DIExpression(), !4254)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4255
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !4256
    #dbg_value(ptr addrspace(271) %4, !4253, !DIExpression(), !4254)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4257
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 256) #14, !dbg !4258
  %p32fix.1 = addrspacecast ptr addrspace(271) %4 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 16 dereferenceable(112) %p32fix.1, ptr noundef nonnull align 16 dereferenceable(112) %1, i64 112, i1 false), !dbg !4259
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 112, !dbg !4260
  %p32fix.2 = addrspacecast ptr addrspace(271) %7 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(112) %p32fix.2, ptr noundef nonnull align 16 dereferenceable(112) %1, i64 112, i1 false), !dbg !4261
  %8 = load ptr addrspace(271), ptr @gEftGeyserMgr, align 4, !dbg !4262
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !4263
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 232, !dbg !4264
  store ptr addrspace(271) %9, ptr addrspace(271) %10, align 8, !dbg !4265
  %11 = tail call i32 @Port_Rand() #14, !dbg !4266
  %12 = srem i32 %11, 180, !dbg !4267
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 244, !dbg !4268
  store i32 %12, ptr addrspace(271) %13, align 4, !dbg !4269
    #dbg_value(ptr %0, !3929, !DIExpression(), !4270)
    #dbg_value(ptr %5, !3934, !DIExpression(), !4270)
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 112, !dbg !4272
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(112) %14, ptr noundef nonnull align 16 dereferenceable(112) %5, i64 112, i1 false), !dbg !4273
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 160, !dbg !4274
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 144, !dbg !4275
  tail call void @Vec4_Copy(ptr noundef nonnull %15, ptr noundef nonnull %16) #14, !dbg !4276
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 172, !dbg !4277
  store float 0.000000e+00, ptr %17, align 4, !dbg !4278
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 44, !dbg !4279
  %19 = load float, ptr %18, align 4, !dbg !4279
  %20 = getelementptr inbounds nuw i8, ptr %5, i64 204, !dbg !4280
  %21 = load i32, ptr %20, align 4, !dbg !4280
  %22 = sitofp i32 %21 to float, !dbg !4281
  %23 = fdiv float %19, %22, !dbg !4282
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 224, !dbg !4283
  store float %23, ptr %24, align 16, !dbg !4284
  %25 = getelementptr inbounds nuw i8, ptr %5, i64 240, !dbg !4285
  %26 = load ptr addrspace(271), ptr %25, align 16, !dbg !4285
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !4286
  tail call void @EftSteam_SetPaused(ptr noundef %27, i32 noundef 0) #14, !dbg !4287
  %28 = load ptr addrspace(271), ptr %25, align 16, !dbg !4288
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !4289
  tail call void @EftSteam_SetPos(ptr noundef %29, ptr noundef nonnull %5) #14, !dbg !4290
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 236, !dbg !4291
  %31 = load ptr addrspace(271), ptr %30, align 4, !dbg !4291
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !4292
  tail call void @EftSmoke_SetPos(ptr noundef %32, ptr noundef nonnull %5) #14, !dbg !4293
  tail call void @EftGeyser_StartSmoke(ptr noundef %0) #14, !dbg !4294
  tail call void @EftGeyser_StartSteam(ptr noundef %0) #14, !dbg !4295
  ret void, !dbg !4296
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #5

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGeyser_Restart(ptr noundef readnone captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3930 {
    #dbg_value(ptr %0, !3929, !DIExpression(), !4297)
    #dbg_value(ptr %1, !3934, !DIExpression(), !4297)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 112, !dbg !4298
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(112) %3, ptr noundef nonnull align 16 dereferenceable(112) %1, i64 112, i1 false), !dbg !4299
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 160, !dbg !4300
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 144, !dbg !4301
  tail call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef nonnull %5) #14, !dbg !4302
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 172, !dbg !4303
  store float 0.000000e+00, ptr %6, align 4, !dbg !4304
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !4305
  %8 = load float, ptr %7, align 4, !dbg !4305
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 204, !dbg !4306
  %10 = load i32, ptr %9, align 4, !dbg !4306
  %11 = sitofp i32 %10 to float, !dbg !4307
  %12 = fdiv float %8, %11, !dbg !4308
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 224, !dbg !4309
  store float %12, ptr %13, align 16, !dbg !4310
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 240, !dbg !4311
  %15 = load ptr addrspace(271), ptr %14, align 16, !dbg !4311
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !4312
  tail call void @EftSteam_SetPaused(ptr noundef %16, i32 noundef 0) #14, !dbg !4313
  %17 = load ptr addrspace(271), ptr %14, align 16, !dbg !4314
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !4315
  tail call void @EftSteam_SetPos(ptr noundef %18, ptr noundef nonnull %1) #14, !dbg !4316
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 236, !dbg !4317
  %20 = load ptr addrspace(271), ptr %19, align 4, !dbg !4317
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !4318
  tail call void @EftSmoke_SetPos(ptr noundef %21, ptr noundef nonnull %1) #14, !dbg !4319
  ret void, !dbg !4320
}

; Function Attrs: noimplicitfloat
declare !dbg !4321 dso_local void @EftGeyser_StartSmoke(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4322 dso_local void @EftGeyser_StartSteam(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGeyser_Term(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4323 {
    #dbg_value(ptr %0, !4325, !DIExpression(), !4327)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4328
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4329
    #dbg_value(ptr addrspace(271) %3, !4326, !DIExpression(), !4327)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 240, !dbg !4330
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 16, !dbg !4330
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !4332
  br i1 %6, label %9, label %7, !dbg !4333

7:                                                ; preds = %1
  %8 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !4334
  tail call void @EftSteam_Stop(ptr noundef %8) #14, !dbg !4336
  store ptr addrspace(271) null, ptr addrspace(271) %4, align 16, !dbg !4337
  br label %9, !dbg !4338

9:                                                ; preds = %7, %1
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 236, !dbg !4339
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !4339
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !4341
  br i1 %12, label %15, label %13, !dbg !4342

13:                                               ; preds = %9
  %14 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !4343
  tail call void @EftSmoke_Stop(ptr noundef %14) #14, !dbg !4345
  store ptr addrspace(271) null, ptr addrspace(271) %10, align 4, !dbg !4346
  br label %15, !dbg !4347

15:                                               ; preds = %13, %9
  ret void, !dbg !4348
}

; Function Attrs: noimplicitfloat
declare !dbg !4349 dso_local void @EftSteam_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4350 dso_local void @EftSmoke_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local void @EftGeyser_ResetStub() local_unnamed_addr #3 !dbg !4351 {
  ret void, !dbg !4352
}

; Function Attrs: noimplicitfloat
declare !dbg !4353 dso_local void @EftSteam_SetPaused(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGeyser_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4354 {
    #dbg_value(ptr %0, !4356, !DIExpression(), !4357)
  %2 = load ptr addrspace(271), ptr @gBtlStage, align 4, !dbg !4358
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 8, !dbg !4360
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !4360
  %5 = and i32 %4, 1, !dbg !4361
  %6 = icmp eq i32 %5, 0, !dbg !4362
  br i1 %6, label %7, label %14, !dbg !4363

7:                                                ; preds = %1
  %8 = tail call i32 @EftStage_IsDrawOn() #14, !dbg !4364
  %9 = icmp eq i32 %8, 0, !dbg !4366
  br i1 %9, label %14, label %10, !dbg !4367

10:                                               ; preds = %7
  tail call void @Vu0Cur_Push() #14, !dbg !4368
  %11 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !4369
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 320, !dbg !4370
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4371
  tail call void @Vu0Cur_LoadMtx(ptr noundef %13) #14, !dbg !4372
  tail call void @EftGeyser_DrawColumn(ptr noundef %0) #15, !dbg !4373
  tail call void @Vu0Cur_Pop() #14, !dbg !4374
  br label %14, !dbg !4375

14:                                               ; preds = %7, %1, %10
  ret void, !dbg !4376
}

; Function Attrs: noimplicitfloat
declare !dbg !4377 dso_local void @Vu0Cur_Push() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4378 dso_local void @Vu0Cur_LoadMtx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @EftGeyser_DrawColumn(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !4379 {
  %2 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !4409
    #dbg_assign(i1 poison, !4382, !DIExpression(), !4409, ptr %2, !DIExpression(), !4410)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !4411
    #dbg_assign(i1 poison, !4383, !DIExpression(), !4411, ptr %3, !DIExpression(), !4410)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !4412
    #dbg_assign(i1 poison, !4384, !DIExpression(), !4412, ptr %4, !DIExpression(), !4410)
  %5 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !4413
    #dbg_assign(i1 poison, !4385, !DIExpression(), !4413, ptr %5, !DIExpression(), !4410)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !4414
    #dbg_assign(i1 poison, !4386, !DIExpression(), !4414, ptr %6, !DIExpression(), !4410)
  %7 = alloca [2 x %struct.Vec4], align 16, !DIAssignID !4415
    #dbg_assign(i1 poison, !4387, !DIExpression(), !4415, ptr %7, !DIExpression(), !4410)
  %8 = alloca [4 x %struct.EftBIVec], align 16, !DIAssignID !4416
    #dbg_assign(i1 poison, !4389, !DIExpression(), !4416, ptr %8, !DIExpression(), !4410)
  %9 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !4417
    #dbg_assign(i1 poison, !4390, !DIExpression(), !4417, ptr %9, !DIExpression(), !4410)
  %10 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !4418
    #dbg_assign(i1 poison, !4391, !DIExpression(), !4418, ptr %10, !DIExpression(), !4410)
  %11 = alloca [4 x %struct.Vec4], align 16, !DIAssignID !4419
    #dbg_assign(i1 poison, !4392, !DIExpression(), !4419, ptr %11, !DIExpression(), !4410)
    #dbg_value(ptr %0, !4381, !DIExpression(), !4410)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #13, !dbg !4420
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #13, !dbg !4421
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !4422
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #13, !dbg !4423
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #13, !dbg !4424
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !4425
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #13, !dbg !4426
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #13, !dbg !4427
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #13, !dbg !4428
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #13, !dbg !4429
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(64) %11, ptr noundef nonnull align 16 dereferenceable(64) @__const.EftGeyser_DrawColumn.uvInit, i64 64, i1 false), !dbg !4430, !DIAssignID !4431
    #dbg_assign(i1 poison, !4392, !DIExpression(), !4431, ptr %11, !DIExpression(), !4410)
    #dbg_value(i32 1, !4394, !DIExpression(), !4410)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !4432
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !4433
    #dbg_value(ptr addrspace(271) %13, !4395, !DIExpression(), !4410)
    #dbg_value(float 0x3FD5555540000000, !4396, !DIExpression(), !4410)
    #dbg_value(float 0x3FD5555540000000, !4397, !DIExpression(), !4410)
    #dbg_value(float 0.000000e+00, !4398, !DIExpression(), !4410)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 176, !dbg !4434
  %15 = load float, ptr addrspace(271) %14, align 16, !dbg !4435
    #dbg_value(float %15, !4399, !DIExpression(), !4410)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 228, !dbg !4436
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !4437
    #dbg_value(float %17, !4400, !DIExpression(), !4410)
  %18 = tail call float @EftStage_GetTintScale() #14, !dbg !4438
    #dbg_value(float %18, !4401, !DIExpression(), !4410)
  %19 = load ptr addrspace(271), ptr @gBtlCamView, align 4, !dbg !4439
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 544, !dbg !4440
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !4441
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef %21) #14, !dbg !4442
    #dbg_value(i32 0, !4402, !DIExpression(), !4410)
    #dbg_value(i64 0, !4402, !DIExpression(), !4410)
  call void @Vec4_Copy(ptr noundef nonnull %10, ptr noundef nonnull %11) #14, !dbg !4443
    #dbg_value(i64 1, !4402, !DIExpression(), !4410)
  %22 = getelementptr inbounds nuw i8, ptr %10, i64 16, !dbg !4446
  %23 = getelementptr inbounds nuw i8, ptr %11, i64 16, !dbg !4447
  call void @Vec4_Copy(ptr noundef nonnull %22, ptr noundef nonnull %23) #14, !dbg !4443
    #dbg_value(i64 2, !4402, !DIExpression(), !4410)
  %24 = getelementptr inbounds nuw i8, ptr %10, i64 32, !dbg !4446
  %25 = getelementptr inbounds nuw i8, ptr %11, i64 32, !dbg !4447
  call void @Vec4_Copy(ptr noundef nonnull %24, ptr noundef nonnull %25) #14, !dbg !4443
    #dbg_value(i64 3, !4402, !DIExpression(), !4410)
  %26 = getelementptr inbounds nuw i8, ptr %10, i64 48, !dbg !4446
  %27 = getelementptr inbounds nuw i8, ptr %11, i64 48, !dbg !4447
  call void @Vec4_Copy(ptr noundef nonnull %26, ptr noundef nonnull %27) #14, !dbg !4443
    #dbg_value(i64 4, !4402, !DIExpression(), !4410)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 128
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 132
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 180
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 136
    #dbg_value(i32 0, !4402, !DIExpression(), !4410)
    #dbg_value(i64 0, !4402, !DIExpression(), !4410)
  %32 = load float, ptr addrspace(271) %28, align 16, !dbg !4448
  store float %32, ptr %2, align 16, !dbg !4451
  %33 = load float, ptr addrspace(271) %29, align 4, !dbg !4452
  %34 = load float, ptr addrspace(271) %30, align 4, !dbg !4453
  %35 = fmul float %34, 2.500000e-01, !dbg !4454
  %36 = fmul float %35, 0.000000e+00, !dbg !4455
  %37 = fsub float %33, %36, !dbg !4456
  %38 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !4457
  store float %37, ptr %38, align 4, !dbg !4458
  %39 = load float, ptr addrspace(271) %31, align 8, !dbg !4459
  %40 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !4460
  store float %39, ptr %40, align 8, !dbg !4461
  %41 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !4462
  store float 1.000000e+00, ptr %41, align 4, !dbg !4463
    #dbg_value(i64 1, !4402, !DIExpression(), !4410)
  %42 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !4464
  store float %32, ptr %42, align 16, !dbg !4465
  %43 = fsub float %33, %35, !dbg !4466
  %44 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !4457
  store float %43, ptr %44, align 4, !dbg !4467
  %45 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !4460
  store float %39, ptr %45, align 8, !dbg !4468
  %46 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !4462
  store float 1.000000e+00, ptr %46, align 4, !dbg !4469
    #dbg_value(i64 2, !4402, !DIExpression(), !4410)
  %47 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !4464
  store float %32, ptr %47, align 16, !dbg !4470
  %48 = fmul float %35, 2.000000e+00, !dbg !4455
  %49 = fsub float %33, %48, !dbg !4471
  %50 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !4457
  store float %49, ptr %50, align 4, !dbg !4472
  %51 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !4460
  store float %39, ptr %51, align 8, !dbg !4473
  %52 = getelementptr inbounds nuw i8, ptr %2, i64 44, !dbg !4462
  store float 1.000000e+00, ptr %52, align 4, !dbg !4474
    #dbg_value(i64 3, !4402, !DIExpression(), !4410)
  %53 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !4464
  store float %32, ptr %53, align 16, !dbg !4475
  %54 = fmul float %35, 3.000000e+00, !dbg !4455
  %55 = fsub float %33, %54, !dbg !4476
  %56 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !4457
  store float %55, ptr %56, align 4, !dbg !4477
  %57 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !4460
  store float %39, ptr %57, align 8, !dbg !4478
  %58 = getelementptr inbounds nuw i8, ptr %2, i64 60, !dbg !4462
  store float 1.000000e+00, ptr %58, align 4, !dbg !4479
    #dbg_value(i64 4, !4402, !DIExpression(), !4410)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 160, !dbg !4480
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !4481
  call void @Vec3_Scale(ptr noundef nonnull %5, ptr noundef %60, float noundef %18) #14, !dbg !4482
  %61 = getelementptr inbounds nuw i8, ptr %5, i64 16, !dbg !4483
  call void @Vec3_Scale(ptr noundef nonnull %61, ptr noundef %60, float noundef %18) #14, !dbg !4484
  %62 = getelementptr inbounds nuw i8, ptr %5, i64 32, !dbg !4485
  call void @Vec3_Scale(ptr noundef nonnull %62, ptr noundef %60, float noundef %18) #14, !dbg !4486
  %63 = getelementptr inbounds nuw i8, ptr %5, i64 48, !dbg !4487
  call void @Vec3_Scale(ptr noundef nonnull %63, ptr noundef %60, float noundef %18) #14, !dbg !4488
    #dbg_value(i32 0, !4402, !DIExpression(), !4410)
    #dbg_value(i32 poison, !4394, !DIExpression(), !4410)
    #dbg_value(float 0x3FD5555540000000, !4396, !DIExpression(), !4410)
    #dbg_value(float 0.000000e+00, !4398, !DIExpression(), !4410)
  %64 = getelementptr inbounds nuw i8, ptr %9, i64 16
  %65 = fneg float %15
  %66 = getelementptr inbounds nuw i8, ptr %7, i64 16
  %67 = getelementptr inbounds nuw i8, ptr %9, i64 32
  %68 = getelementptr inbounds nuw i8, ptr %9, i64 48
  %69 = getelementptr inbounds nuw i8, ptr %9, i64 28
  %70 = getelementptr inbounds nuw i8, ptr %9, i64 44
  %71 = getelementptr inbounds nuw i8, ptr %9, i64 60
  %72 = getelementptr inbounds nuw i8, ptr %9, i64 12
  %73 = getelementptr inbounds nuw i8, ptr %10, i64 20
  %74 = getelementptr inbounds nuw i8, ptr %10, i64 52
  %75 = getelementptr inbounds nuw i8, ptr %10, i64 4
  %76 = getelementptr inbounds nuw i8, ptr %8, i64 8
  %77 = getelementptr inbounds nuw i8, ptr %8, i64 32
  %78 = getelementptr inbounds nuw i8, ptr %8, i64 40
  %79 = getelementptr inbounds nuw i8, ptr %8, i64 48
  %80 = getelementptr inbounds nuw i8, ptr %8, i64 56
  %81 = getelementptr inbounds nuw i8, ptr %8, i64 16
  %82 = getelementptr inbounds nuw i8, ptr %8, i64 24
  %83 = getelementptr inbounds nuw i8, ptr %10, i64 36
  %84 = getelementptr inbounds nuw i8, ptr %5, i64 44
  %85 = getelementptr inbounds nuw i8, ptr %5, i64 60
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 232
  %87 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %88 = getelementptr inbounds nuw i8, ptr %5, i64 28
  %89 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %90 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %91 = getelementptr inbounds nuw i8, ptr %10, i64 8
  %92 = getelementptr inbounds nuw i8, ptr %5, i64 20
  %93 = getelementptr inbounds nuw i8, ptr %5, i64 24
  %94 = getelementptr inbounds nuw i8, ptr %10, i64 24
  %95 = getelementptr inbounds nuw i8, ptr %5, i64 36
  %96 = getelementptr inbounds nuw i8, ptr %5, i64 40
  %97 = getelementptr inbounds nuw i8, ptr %10, i64 40
  %98 = getelementptr inbounds nuw i8, ptr %5, i64 52
  %99 = getelementptr inbounds nuw i8, ptr %5, i64 56
  %100 = getelementptr inbounds nuw i8, ptr %10, i64 56
  %101 = getelementptr inbounds nuw i8, ptr %8, i64 4
  %102 = getelementptr inbounds nuw i8, ptr %8, i64 20
  %103 = getelementptr inbounds nuw i8, ptr %8, i64 36
  %104 = getelementptr inbounds nuw i8, ptr %8, i64 52
  br label %105, !dbg !4489

105:                                              ; preds = %1, %347
  %106 = phi i64 [ 0, %1 ], [ %110, %347 ]
  %107 = phi i1 [ false, %1 ], [ true, %347 ]
  %108 = phi float [ 0x3FD5555540000000, %1 ], [ %349, %347 ]
  %109 = phi float [ 0.000000e+00, %1 ], [ %348, %347 ]
    #dbg_value(float %108, !4396, !DIExpression(), !4410)
    #dbg_value(float %109, !4398, !DIExpression(), !4410)
    #dbg_value(i64 %106, !4402, !DIExpression(), !4410)
  %110 = add nuw nsw i64 %106, 1, !dbg !4490
  %111 = getelementptr inbounds nuw %struct.Vec4, ptr %2, i64 %110, !dbg !4493
  %112 = getelementptr inbounds nuw %struct.Vec4, ptr %2, i64 %106, !dbg !4494
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %111, ptr noundef nonnull %112) #14, !dbg !4495
  call void @Vec4_Sub(ptr noundef nonnull %4, ptr noundef nonnull %112, ptr noundef nonnull %3) #14, !dbg !4496
  call void @Vec3_Cross(ptr noundef nonnull %6, ptr noundef nonnull %6, ptr noundef nonnull %4) #14, !dbg !4497
  call void @Vec3_Normalize(ptr noundef nonnull %6, ptr noundef nonnull %6) #14, !dbg !4498
  br i1 %107, label %114, label %113, !dbg !4499

113:                                              ; preds = %105
  call void @Vec3_ScaleAdd(ptr noundef nonnull %9, ptr noundef nonnull %6, ptr noundef nonnull %112, float noundef %15) #14, !dbg !4501
  call void @Vec3_ScaleAdd(ptr noundef nonnull %64, ptr noundef nonnull %6, ptr noundef nonnull %112, float noundef %65) #14, !dbg !4503
    #dbg_value(i32 0, !4394, !DIExpression(), !4410)
  br label %115, !dbg !4504

114:                                              ; preds = %105
  call void @Vec4_Copy(ptr noundef nonnull %9, ptr noundef nonnull %7) #14, !dbg !4505
  call void @Vec4_Copy(ptr noundef nonnull %64, ptr noundef nonnull %66) #14, !dbg !4507
  br label %115

115:                                              ; preds = %114, %113
    #dbg_value(i32 0, !4394, !DIExpression(), !4410)
  call void @Vec3_ScaleAdd(ptr noundef nonnull %67, ptr noundef nonnull %6, ptr noundef nonnull %111, float noundef %15) #14, !dbg !4508
  call void @Vec3_ScaleAdd(ptr noundef nonnull %68, ptr noundef nonnull %6, ptr noundef nonnull %111, float noundef %65) #14, !dbg !4509
  call void @Vec4_Copy(ptr noundef nonnull %7, ptr noundef nonnull %67) #14, !dbg !4510
  call void @Vec4_Copy(ptr noundef nonnull %66, ptr noundef nonnull %68) #14, !dbg !4511
  store float 1.000000e+00, ptr %69, align 4, !dbg !4512, !DIAssignID !4513
    #dbg_assign(float 1.000000e+00, !4390, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !4513, ptr %69, !DIExpression(), !4410)
  store float 1.000000e+00, ptr %70, align 4, !dbg !4514, !DIAssignID !4515
    #dbg_assign(float 1.000000e+00, !4390, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !4515, ptr %70, !DIExpression(), !4410)
  store float 1.000000e+00, ptr %71, align 4, !dbg !4516, !DIAssignID !4517
    #dbg_assign(float 1.000000e+00, !4390, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !4517, ptr %71, !DIExpression(), !4410)
  store float 1.000000e+00, ptr %72, align 4, !dbg !4518, !DIAssignID !4519
    #dbg_assign(float 1.000000e+00, !4390, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !4519, ptr %72, !DIExpression(), !4410)
  %116 = call i32 @Vu0Cur_ProjectPoints(ptr noundef nonnull %8, ptr noundef nonnull %9, i32 noundef 4) #14, !dbg !4520
  %117 = icmp eq i32 %116, 0, !dbg !4522
  br i1 %117, label %347, label %118, !dbg !4523

118:                                              ; preds = %115
  %119 = fadd float %17, %109, !dbg !4524
  store float %119, ptr %73, align 4, !dbg !4526, !DIAssignID !4527
    #dbg_assign(float %119, !4391, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !4527, ptr %73, !DIExpression(), !4410)
  %120 = fadd float %17, %108, !dbg !4528
  store float %120, ptr %74, align 4, !dbg !4529, !DIAssignID !4530
    #dbg_assign(float %120, !4391, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !4530, ptr %74, !DIExpression(), !4410)
  store float %119, ptr %75, align 4, !dbg !4531, !DIAssignID !4532
    #dbg_assign(float %119, !4391, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !4532, ptr %75, !DIExpression(), !4410)
  %121 = load i32, ptr %76, align 8, !dbg !4533
  %122 = load i32, ptr %78, align 8, !dbg !4534
  %123 = load i32, ptr %80, align 8, !dbg !4535
  %124 = load i32, ptr %82, align 8, !dbg !4536
  %125 = add i32 %122, %121, !dbg !4537
  %126 = add i32 %125, %123, !dbg !4538
  %127 = add i32 %126, %124, !dbg !4539
  %128 = ashr i32 %127, 10, !dbg !4540
    #dbg_value(i32 %128, !4403, !DIExpression(), !4410)
  store float %120, ptr %83, align 4, !dbg !4541, !DIAssignID !4542
    #dbg_assign(float %120, !4391, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !4542, ptr %83, !DIExpression(), !4410)
  %129 = icmp eq i64 %106, 2, !dbg !4543
  br i1 %129, label %133, label %130, !dbg !4545

130:                                              ; preds = %118
  %131 = load float, ptr %84, align 4
  %132 = fcmp ole float %131, 0.000000e+00
  br label %134, !dbg !4545

133:                                              ; preds = %118
  store float 0.000000e+00, ptr %84, align 4, !dbg !4546, !DIAssignID !4548
    #dbg_assign(float 0.000000e+00, !4385, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !4548, ptr %84, !DIExpression(), !4410)
  store float 0.000000e+00, ptr %85, align 4, !dbg !4549, !DIAssignID !4550
    #dbg_assign(float 0.000000e+00, !4385, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !4550, ptr %85, !DIExpression(), !4410)
  br label %134, !dbg !4551

134:                                              ; preds = %130, %133
  %135 = phi i1 [ %132, %130 ], [ true, %133 ]
    #dbg_value(i32 1, !4404, !DIExpression(), !4410)
  %136 = load ptr addrspace(271), ptr addrspace(271) %86, align 8, !dbg !4552
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 16, !dbg !4553
  %138 = load i64, ptr addrspace(271) %137, align 8, !dbg !4554
    #dbg_value(i64 %138, !4405, !DIExpression(), !4410)
  %139 = load float, ptr %87, align 4, !dbg !4555
  %140 = fcmp ole float %139, 0.000000e+00, !dbg !4557
  %141 = load float, ptr %88, align 4
  %142 = fcmp ole float %141, 0.000000e+00
  %143 = select i1 %140, i1 %142, i1 false, !dbg !4558
  %144 = select i1 %143, i1 %135, i1 false, !dbg !4558
  br i1 %144, label %343, label %145, !dbg !4558

145:                                              ; preds = %134
  %146 = icmp slt i32 %128, 0, !dbg !4559
  br i1 %146, label %147, label %149, !dbg !4562

147:                                              ; preds = %145
  %148 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !4563
    #dbg_value(ptr addrspace(271) %148, !4408, !DIExpression(), !4410)
  br label %156, !dbg !4565

149:                                              ; preds = %145
  %150 = icmp samesign ugt i32 %128, 4095, !dbg !4566
  %151 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !4568
  br i1 %150, label %152, label %154, !dbg !4569

152:                                              ; preds = %149
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 65520, !dbg !4570
    #dbg_value(ptr addrspace(271) %153, !4408, !DIExpression(), !4410)
  br label %156, !dbg !4572

154:                                              ; preds = %149
  %155 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %151, i32 %128, !dbg !4573
    #dbg_value(ptr addrspace(271) %155, !4408, !DIExpression(), !4410)
  br label %156

156:                                              ; preds = %152, %154, %147
  %157 = phi ptr addrspace(271) [ %148, %147 ], [ %153, %152 ], [ %155, %154 ], !dbg !4575
    #dbg_value(ptr addrspace(271) %157, !4408, !DIExpression(), !4410)
  %158 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !4576
    #dbg_value(ptr addrspace(271) %158, !4406, !DIExpression(), !4410)
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 64, !dbg !4577
  store ptr addrspace(271) %159, ptr @gOtCur, align 4, !dbg !4578
  store i32 536870915, ptr addrspace(271) %158, align 8, !dbg !4579
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 12, !dbg !4580
  store i32 1342177283, ptr addrspace(271) %160, align 4, !dbg !4581
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 16, !dbg !4582
  store i64 1152921504606879746, ptr addrspace(271) %161, align 8, !dbg !4583
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 24, !dbg !4584
  store i64 14, ptr addrspace(271) %162, align 8, !dbg !4585
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 40, !dbg !4586
  store i64 8, ptr addrspace(271) %163, align 8, !dbg !4587
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 56, !dbg !4588
  store i64 9, ptr addrspace(271) %164, align 8, !dbg !4589
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 4, !dbg !4590
  store ptr addrspace(271) null, ptr addrspace(271) %165, align 4, !dbg !4591
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 8, !dbg !4592
  store i32 268435456, ptr addrspace(271) %166, align 8, !dbg !4593
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 32, !dbg !4594
  store i64 0, ptr addrspace(271) %167, align 8, !dbg !4595
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 48, !dbg !4596
  store i64 0, ptr addrspace(271) %168, align 8, !dbg !4597
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 4, !dbg !4598
  %170 = load ptr addrspace(271), ptr addrspace(271) %169, align 4, !dbg !4598
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 4, !dbg !4599
  store ptr addrspace(271) %158, ptr addrspace(271) %171, align 4, !dbg !4600
  store ptr addrspace(271) %158, ptr addrspace(271) %169, align 4, !dbg !4601
  %172 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !4602
    #dbg_value(ptr addrspace(271) %172, !4407, !DIExpression(), !4410)
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 144, !dbg !4603
  store ptr addrspace(271) %173, ptr @gOtCur, align 4, !dbg !4604
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 8, !dbg !4605
  store i32 268435456, ptr addrspace(271) %174, align 8, !dbg !4606
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 32, !dbg !4607
  store i64 92, ptr addrspace(271) %175, align 8, !dbg !4608
  store i32 536870920, ptr addrspace(271) %172, align 8, !dbg !4609
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 12, !dbg !4610
  store i32 1342177288, ptr addrspace(271) %176, align 4, !dbg !4611
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 16, !dbg !4612
  store i64 -2017612633061949439, ptr addrspace(271) %177, align 8, !dbg !4613
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 24, !dbg !4614
  store i64 18599481537995104, ptr addrspace(271) %178, align 8, !dbg !4615
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 4, !dbg !4616
  store ptr addrspace(271) null, ptr addrspace(271) %179, align 4, !dbg !4617
  %180 = load float, ptr %5, align 16, !dbg !4618
  %181 = fptoui float %180 to i8, !dbg !4619
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 48, !dbg !4620
  store i8 %181, ptr addrspace(271) %182, align 8, !dbg !4621
  %183 = load float, ptr %89, align 4, !dbg !4622
  %184 = fptoui float %183 to i8, !dbg !4623
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 49, !dbg !4624
  store i8 %184, ptr addrspace(271) %185, align 1, !dbg !4625
  %186 = load float, ptr %90, align 8, !dbg !4626
  %187 = fptoui float %186 to i8, !dbg !4627
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 50, !dbg !4628
  store i8 %187, ptr addrspace(271) %188, align 2, !dbg !4629
  %189 = load float, ptr %87, align 4, !dbg !4630
  %190 = fptoui float %189 to i8, !dbg !4631
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 51, !dbg !4632
  store i8 %190, ptr addrspace(271) %191, align 1, !dbg !4633
  %192 = load float, ptr %91, align 8, !dbg !4634
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 52, !dbg !4635
  store float %192, ptr addrspace(271) %193, align 4, !dbg !4636
  %194 = load float, ptr %61, align 16, !dbg !4637
  %195 = fptoui float %194 to i8, !dbg !4638
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 72, !dbg !4639
  store i8 %195, ptr addrspace(271) %196, align 8, !dbg !4640
  %197 = load float, ptr %92, align 4, !dbg !4641
  %198 = fptoui float %197 to i8, !dbg !4642
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 73, !dbg !4643
  store i8 %198, ptr addrspace(271) %199, align 1, !dbg !4644
  %200 = load float, ptr %93, align 8, !dbg !4645
  %201 = fptoui float %200 to i8, !dbg !4646
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 74, !dbg !4647
  store i8 %201, ptr addrspace(271) %202, align 2, !dbg !4648
  %203 = load float, ptr %88, align 4, !dbg !4649
  %204 = fptoui float %203 to i8, !dbg !4650
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 75, !dbg !4651
  store i8 %204, ptr addrspace(271) %205, align 1, !dbg !4652
  %206 = load float, ptr %94, align 8, !dbg !4653
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 76, !dbg !4654
  store float %206, ptr addrspace(271) %207, align 4, !dbg !4655
  %208 = load float, ptr %62, align 16, !dbg !4656
  %209 = fptoui float %208 to i8, !dbg !4657
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 96, !dbg !4658
  store i8 %209, ptr addrspace(271) %210, align 8, !dbg !4659
  %211 = load float, ptr %95, align 4, !dbg !4660
  %212 = fptoui float %211 to i8, !dbg !4661
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 97, !dbg !4662
  store i8 %212, ptr addrspace(271) %213, align 1, !dbg !4663
  %214 = load float, ptr %96, align 8, !dbg !4664
  %215 = fptoui float %214 to i8, !dbg !4665
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 98, !dbg !4666
  store i8 %215, ptr addrspace(271) %216, align 2, !dbg !4667
  %217 = load float, ptr %84, align 4, !dbg !4668
  %218 = fptoui float %217 to i8, !dbg !4669
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 99, !dbg !4670
  store i8 %218, ptr addrspace(271) %219, align 1, !dbg !4671
  %220 = load float, ptr %97, align 8, !dbg !4672
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 100, !dbg !4673
  store float %220, ptr addrspace(271) %221, align 4, !dbg !4674
  %222 = load float, ptr %63, align 16, !dbg !4675
  %223 = fptoui float %222 to i8, !dbg !4676
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 120, !dbg !4677
  store i8 %223, ptr addrspace(271) %224, align 8, !dbg !4678
  %225 = load float, ptr %98, align 4, !dbg !4679
  %226 = fptoui float %225 to i8, !dbg !4680
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 121, !dbg !4681
  store i8 %226, ptr addrspace(271) %227, align 1, !dbg !4682
  %228 = load float, ptr %99, align 8, !dbg !4683
  %229 = fptoui float %228 to i8, !dbg !4684
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 122, !dbg !4685
  store i8 %229, ptr addrspace(271) %230, align 2, !dbg !4686
  %231 = load float, ptr %85, align 4, !dbg !4687
  %232 = fptoui float %231 to i8, !dbg !4688
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 123, !dbg !4689
  store i8 %232, ptr addrspace(271) %233, align 1, !dbg !4690
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 40, !dbg !4691
  store i64 %138, ptr addrspace(271) %234, align 8, !dbg !4692
  %235 = load float, ptr %100, align 8, !dbg !4693
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 124, !dbg !4694
  store float %235, ptr addrspace(271) %236, align 4, !dbg !4695
  %237 = load float, ptr %10, align 16, !dbg !4696
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 56, !dbg !4697
  store float %237, ptr addrspace(271) %238, align 8, !dbg !4698
  %239 = load float, ptr %75, align 4, !dbg !4699
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 60, !dbg !4700
  store float %239, ptr addrspace(271) %240, align 4, !dbg !4701
  %241 = load float, ptr %22, align 16, !dbg !4702
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 80, !dbg !4703
  store float %241, ptr addrspace(271) %242, align 8, !dbg !4704
  %243 = load float, ptr %73, align 4, !dbg !4705
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 84, !dbg !4706
  store float %243, ptr addrspace(271) %244, align 4, !dbg !4707
  %245 = load float, ptr %24, align 16, !dbg !4708
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 104, !dbg !4709
  store float %245, ptr addrspace(271) %246, align 8, !dbg !4710
  %247 = load float, ptr %83, align 4, !dbg !4711
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 108, !dbg !4712
  store float %247, ptr addrspace(271) %248, align 4, !dbg !4713
  %249 = load float, ptr %26, align 16, !dbg !4714
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 128, !dbg !4715
  store float %249, ptr addrspace(271) %250, align 8, !dbg !4716
  %251 = load float, ptr %74, align 4, !dbg !4717
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 132, !dbg !4718
  store float %251, ptr addrspace(271) %252, align 4, !dbg !4719
  %253 = load i32, ptr %8, align 16, !dbg !4720
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 64, !dbg !4721
  %255 = load i64, ptr addrspace(271) %254, align 8, !dbg !4722
  %256 = and i32 %253, 65535, !dbg !4722
  %257 = zext nneg i32 %256 to i64, !dbg !4722
  %258 = and i64 %255, -65536, !dbg !4722
  %259 = or disjoint i64 %258, %257, !dbg !4723
  store i64 %259, ptr addrspace(271) %254, align 8, !dbg !4724
  %260 = load i32, ptr %101, align 4, !dbg !4725
  %261 = shl i32 %260, 16, !dbg !4726
  %262 = zext i32 %261 to i64, !dbg !4726
  %263 = and i64 %259, -4294901761, !dbg !4726
  %264 = or disjoint i64 %263, %262, !dbg !4727
  store i64 %264, ptr addrspace(271) %254, align 8, !dbg !4728
  %265 = load i32, ptr %76, align 8, !dbg !4729
  %266 = and i32 %265, 16777215, !dbg !4730
  %267 = zext nneg i32 %266 to i64, !dbg !4730
  %268 = shl nuw nsw i64 %267, 32, !dbg !4730
  %269 = and i64 %264, 4294967295, !dbg !4730
  %270 = or disjoint i64 %268, %269, !dbg !4731
  %271 = or disjoint i64 %270, -72057594037927936, !dbg !4732
  store i64 %271, ptr addrspace(271) %254, align 8, !dbg !4733
  %272 = load i32, ptr %81, align 16, !dbg !4734
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 88, !dbg !4735
  %274 = load i64, ptr addrspace(271) %273, align 8, !dbg !4736
  %275 = and i32 %272, 65535, !dbg !4736
  %276 = zext nneg i32 %275 to i64, !dbg !4736
  %277 = and i64 %274, -65536, !dbg !4736
  %278 = or disjoint i64 %277, %276, !dbg !4737
  store i64 %278, ptr addrspace(271) %273, align 8, !dbg !4738
  %279 = load i32, ptr %102, align 4, !dbg !4739
  %280 = shl i32 %279, 16, !dbg !4740
  %281 = zext i32 %280 to i64, !dbg !4740
  %282 = and i64 %278, -4294901761, !dbg !4740
  %283 = or disjoint i64 %282, %281, !dbg !4741
  store i64 %283, ptr addrspace(271) %273, align 8, !dbg !4742
  %284 = load i32, ptr %82, align 8, !dbg !4743
  %285 = and i32 %284, 16777215, !dbg !4744
  %286 = zext nneg i32 %285 to i64, !dbg !4744
  %287 = shl nuw nsw i64 %286, 32, !dbg !4744
  %288 = and i64 %283, 4294967295, !dbg !4744
  %289 = or disjoint i64 %287, %288, !dbg !4745
  %290 = or disjoint i64 %289, -72057594037927936, !dbg !4746
  store i64 %290, ptr addrspace(271) %273, align 8, !dbg !4747
  %291 = load i32, ptr %77, align 16, !dbg !4748
  %292 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 112, !dbg !4749
  %293 = load i64, ptr addrspace(271) %292, align 8, !dbg !4750
  %294 = and i32 %291, 65535, !dbg !4750
  %295 = zext nneg i32 %294 to i64, !dbg !4750
  %296 = and i64 %293, -65536, !dbg !4750
  %297 = or disjoint i64 %296, %295, !dbg !4751
  store i64 %297, ptr addrspace(271) %292, align 8, !dbg !4752
  %298 = load i32, ptr %103, align 4, !dbg !4753
  %299 = shl i32 %298, 16, !dbg !4754
  %300 = zext i32 %299 to i64, !dbg !4754
  %301 = and i64 %297, -4294901761, !dbg !4754
  %302 = or disjoint i64 %301, %300, !dbg !4755
  store i64 %302, ptr addrspace(271) %292, align 8, !dbg !4756
  %303 = load i32, ptr %78, align 8, !dbg !4757
  %304 = and i32 %303, 16777215, !dbg !4758
  %305 = zext nneg i32 %304 to i64, !dbg !4758
  %306 = shl nuw nsw i64 %305, 32, !dbg !4758
  %307 = and i64 %302, 4294967295, !dbg !4758
  %308 = or disjoint i64 %306, %307, !dbg !4759
  %309 = or disjoint i64 %308, -72057594037927936, !dbg !4760
  store i64 %309, ptr addrspace(271) %292, align 8, !dbg !4761
  %310 = load i32, ptr %79, align 16, !dbg !4762
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 136, !dbg !4763
  %312 = load i64, ptr addrspace(271) %311, align 8, !dbg !4764
  %313 = and i32 %310, 65535, !dbg !4764
  %314 = zext nneg i32 %313 to i64, !dbg !4764
  %315 = and i64 %312, -65536, !dbg !4764
  %316 = or disjoint i64 %315, %314, !dbg !4765
  store i64 %316, ptr addrspace(271) %311, align 8, !dbg !4766
  %317 = load i32, ptr %104, align 4, !dbg !4767
  %318 = shl i32 %317, 16, !dbg !4768
  %319 = zext i32 %318 to i64, !dbg !4768
  %320 = and i64 %316, -4294901761, !dbg !4768
  %321 = or disjoint i64 %320, %319, !dbg !4769
  store i64 %321, ptr addrspace(271) %311, align 8, !dbg !4770
  %322 = load i32, ptr %80, align 8, !dbg !4771
  %323 = and i32 %322, 16777215, !dbg !4772
  %324 = zext nneg i32 %323 to i64, !dbg !4772
  %325 = shl nuw nsw i64 %324, 32, !dbg !4772
  %326 = and i64 %321, 4294967295, !dbg !4772
  %327 = or disjoint i64 %325, %326, !dbg !4773
  %328 = or disjoint i64 %327, -72057594037927936, !dbg !4774
  store i64 %328, ptr addrspace(271) %311, align 8, !dbg !4775
  br i1 %146, label %329, label %331, !dbg !4776

329:                                              ; preds = %156
  %330 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !4778
    #dbg_value(ptr addrspace(271) %330, !4408, !DIExpression(), !4410)
  br label %338, !dbg !4780

331:                                              ; preds = %156
  %332 = icmp samesign ugt i32 %128, 4095, !dbg !4781
  %333 = load ptr addrspace(271), ptr @gOtZ, align 4, !dbg !4783
  br i1 %332, label %334, label %336, !dbg !4784

334:                                              ; preds = %331
  %335 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 65520, !dbg !4785
    #dbg_value(ptr addrspace(271) %335, !4408, !DIExpression(), !4410)
  br label %338, !dbg !4787

336:                                              ; preds = %331
  %337 = getelementptr inbounds nuw %struct.OtSlot, ptr addrspace(271) %333, i32 %128, !dbg !4788
    #dbg_value(ptr addrspace(271) %337, !4408, !DIExpression(), !4410)
  br label %338

338:                                              ; preds = %334, %336, %329
  %339 = phi ptr addrspace(271) [ %330, %329 ], [ %335, %334 ], [ %337, %336 ], !dbg !4790
    #dbg_value(ptr addrspace(271) %339, !4408, !DIExpression(), !4410)
  %340 = getelementptr inbounds nuw i8, ptr addrspace(271) %339, i32 4, !dbg !4791
  %341 = load ptr addrspace(271), ptr addrspace(271) %340, align 4, !dbg !4791
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 4, !dbg !4792
  store ptr addrspace(271) %172, ptr addrspace(271) %342, align 4, !dbg !4793
  store ptr addrspace(271) %172, ptr addrspace(271) %340, align 4, !dbg !4794
  br label %343, !dbg !4795

343:                                              ; preds = %134, %338
  %344 = fadd float %109, 0x3FD5555540000000, !dbg !4796
    #dbg_value(float %344, !4398, !DIExpression(), !4410)
  %345 = fadd float %108, 0x3FD5555540000000, !dbg !4797
    #dbg_value(float %345, !4396, !DIExpression(), !4410)
  %346 = select i1 %129, float 1.000000e+00, float %345, !dbg !4798
    #dbg_value(float %346, !4396, !DIExpression(), !4410)
  br label %347, !dbg !4800

347:                                              ; preds = %115, %343
  %348 = phi float [ %344, %343 ], [ %109, %115 ], !dbg !4410
  %349 = phi float [ %346, %343 ], [ %108, %115 ], !dbg !4410
    #dbg_value(i32 poison, !4394, !DIExpression(), !4410)
    #dbg_value(float %349, !4396, !DIExpression(), !4410)
    #dbg_value(float %348, !4398, !DIExpression(), !4410)
    #dbg_value(i64 %110, !4402, !DIExpression(), !4410)
  %350 = icmp eq i64 %110, 3, !dbg !4801
  br i1 %350, label %351, label %105, !dbg !4802, !llvm.loop !4803

351:                                              ; preds = %347
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #13, !dbg !4806
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #13, !dbg !4806
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #13, !dbg !4806
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #13, !dbg !4806
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !4806
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #13, !dbg !4806
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #13, !dbg !4806
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !4806
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #13, !dbg !4806
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #13, !dbg !4806
  ret void, !dbg !4807
}

; Function Attrs: noimplicitfloat
declare !dbg !4808 dso_local void @Vu0Cur_Pop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4809 dso_local void @EftSteam_SetPos(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4812 dso_local void @EftSmoke_SetPos(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4813 dso_local float @EftStage_GetTintScale() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4814 dso_local void @Vec3_Cross(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4815 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4816 dso_local void @Vec3_ScaleAdd(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4819 dso_local i32 @Vu0Cur_ProjectPoints(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_EftSolidTriangle(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef readonly captures(none) %8, i32 noundef %9) local_unnamed_addr #4 !dbg !4822 {
    #dbg_value(ptr %0, !4826, !DIExpression(), !4837)
    #dbg_value(ptr %1, !4827, !DIExpression(), !4837)
    #dbg_value(ptr %2, !4828, !DIExpression(), !4837)
    #dbg_value(ptr %3, !4829, !DIExpression(), !4837)
    #dbg_value(ptr %4, !4830, !DIExpression(), !4837)
    #dbg_value(ptr %5, !4831, !DIExpression(), !4837)
    #dbg_value(ptr %6, !4832, !DIExpression(), !4837)
    #dbg_value(ptr %7, !4833, !DIExpression(), !4837)
    #dbg_value(ptr %8, !4834, !DIExpression(), !4837)
    #dbg_value(i32 %9, !4835, !DIExpression(), !4837)
  %11 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !4838
    #dbg_value(ptr addrspace(271) %11, !4836, !DIExpression(), !4837)
  tail call void @EftPrim_DrawTriangle(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %7, ptr noundef %8, i32 poison, i32 poison, i32 noundef 0, i32 noundef %9, i64 noundef 0) #15, !dbg !4839
  %12 = load ptr addrspace(271), ptr @gOtCur, align 4, !dbg !4840
  %13 = icmp eq ptr addrspace(271) %12, %11, !dbg !4842
  br i1 %13, label %18, label %14, !dbg !4843

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 32, !dbg !4844
  %16 = load i64, ptr addrspace(271) %15, align 8, !dbg !4845
  %17 = and i64 %16, -17, !dbg !4846
  store i64 %17, ptr addrspace(271) %15, align 8, !dbg !4847
  br label %18, !dbg !4848

18:                                               ; preds = %14, %10
  ret void, !dbg !4849
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_EftGroundTriangle(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %7, ptr noundef %8, i32 noundef %9, i64 noundef %10, i32 noundef %11) local_unnamed_addr #0 !dbg !4850 {
    #dbg_value(ptr %0, !4854, !DIExpression(), !4866)
    #dbg_value(ptr %1, !4855, !DIExpression(), !4866)
    #dbg_value(ptr %2, !4856, !DIExpression(), !4866)
    #dbg_value(ptr %3, !4857, !DIExpression(), !4866)
    #dbg_value(ptr %4, !4858, !DIExpression(), !4866)
    #dbg_value(ptr %5, !4859, !DIExpression(), !4866)
    #dbg_value(ptr %6, !4860, !DIExpression(), !4866)
    #dbg_value(ptr %7, !4861, !DIExpression(), !4866)
    #dbg_value(ptr %8, !4862, !DIExpression(), !4866)
    #dbg_value(i32 %9, !4863, !DIExpression(), !4866)
    #dbg_value(i64 %10, !4864, !DIExpression(), !4866)
    #dbg_value(i32 %11, !4865, !DIExpression(), !4866)
  %13 = icmp eq i32 %11, 0, !dbg !4867
  %14 = zext i1 %13 to i32, !dbg !4867
  %15 = icmp ne i64 %10, 0, !dbg !4868
  %16 = zext i1 %15 to i32, !dbg !4868
  %17 = xor i1 %13, true, !dbg !4869
  %18 = sext i1 %17 to i32, !dbg !4869
  tail call void @EftMesh_QueueTri(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %7, ptr noundef %8, i32 noundef %14, i32 noundef 0, i32 noundef %16, i32 noundef %18, i32 noundef %9, i64 noundef %10) #14, !dbg !4870
  ret void, !dbg !4871
}

; Function Attrs: noimplicitfloat
declare !dbg !4872 dso_local void @EftMesh_QueueTri(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4875 dso_local ptr @fopen(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4880 dso_local i32 @fseek(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4883 dso_local i32 @ftell(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4886 dso_local void @rewind(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4889 dso_local i64 @fread(ptr noundef, i64 noundef, i64 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4894 dso_local i32 @fclose(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4897 dso_local void @IslandBoltsStart() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4898 dso_local ptr @Port_FileRoot() local_unnamed_addr #2

; Function Attrs: inlinehint noimplicitfloat nounwind uwtable
define internal i32 @snprintf(ptr noalias noundef nonnull %0, i64 %1, ptr noalias nonnull readnone captures(none) %2, ...) unnamed_addr #9 !dbg !4901 {
  %4 = alloca ptr, align 8, !DIAssignID !4912
    #dbg_assign(i1 poison, !4910, !DIExpression(), !4912, ptr %4, !DIExpression(), !4913)
    #dbg_value(ptr %0, !4906, !DIExpression(), !4913)
    #dbg_value(i64 1024, !4907, !DIExpression(), !4913)
    #dbg_value(ptr @.str.4, !4908, !DIExpression(), !4913)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #13, !dbg !4914
  call void @llvm.va_start.p0(ptr nonnull %4), !dbg !4915
  %5 = load ptr, ptr %4, align 8, !dbg !4916
  %6 = call i32 @__ms_vsnprintf(ptr noundef nonnull %0, i64 noundef 1024, ptr noundef nonnull @.str.4, ptr noundef %5) #14, !dbg !4917
    #dbg_value(i32 %6, !4909, !DIExpression(), !4913)
  call void @llvm.va_end.p0(ptr nonnull %4), !dbg !4918
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #13, !dbg !4919
  ret i32 %6, !dbg !4920
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_start.p0(ptr) #10

; Function Attrs: noimplicitfloat
declare !dbg !4921 dso_local i32 @__ms_vsnprintf(ptr noundef, i64 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn
declare void @llvm.va_end.p0(ptr) #10

; Function Attrs: noimplicitfloat
declare !dbg !4927 dso_local void @Tex_Upload(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #11

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #11

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #12

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #6 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { inlinehint noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { mustprogress nocallback nofree nosync nounwind willreturn }
attributes #11 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #13 = { nounwind }
attributes #14 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #15 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!363, !364, !365, !366, !367, !368, !369}
!llvm.ident = !{!370}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sRuinedSky", scope: !2, file: !6, line: 1295, type: !338, isLocal: true, isDefinition: true, align: 128)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !12, globals: !216, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3-base-armadura-rayos-20261209/port/build/gen/src/src/battle/eft_b.c", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 1287, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "port/build/gen/src/src/battle/eft_b.c", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11}
!9 = !DIEnumerator(name: "CHARGE_SKY_BYTES", value: 33216)
!10 = !DIEnumerator(name: "CHARGE_MESH_BYTES", value: 3776)
!11 = !DIEnumerator(name: "CHARGE_BOLT_BYTES", value: 100672)
!12 = !{!13, !16, !66, !27, !67, !82, !105, !43, !112, !121, !163, !21, !44, !15, !37, !164, !169, !170, !185, !210, !211, !213, !214}
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !14, line: 17, baseType: !15)
!14 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!15 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBQuadPkt", file: !6, line: 234, baseType: !18)
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBQuadPkt", file: !6, line: 215, size: 1024, elements: !19)
!19 = !{!20, !22, !24, !25, !26, !29, !30, !31, !32, !45, !51, !59, !60, !61, !62, !63, !64, !65}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !18, file: !6, line: 216, baseType: !21, size: 32)
!21 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !14, line: 18, baseType: !7)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !18, file: !6, line: 217, baseType: !23, size: 32, offset: 32)
!23 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !18, file: !6, line: 218, baseType: !21, size: 32, offset: 64)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !18, file: !6, line: 219, baseType: !21, size: 32, offset: 96)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !18, file: !6, line: 220, baseType: !27, size: 64, offset: 128)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !14, line: 20, baseType: !28)
!28 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !18, file: !6, line: 221, baseType: !27, size: 64, offset: 192)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !18, file: !6, line: 222, baseType: !27, size: 64, offset: 256)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !18, file: !6, line: 223, baseType: !27, size: 64, offset: 320)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq", scope: !18, file: !6, line: 224, baseType: !33, size: 64, offset: 384)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBRgbaq", file: !6, line: 208, baseType: !34)
!34 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBRgbaq", file: !6, line: 205, size: 64, elements: !35)
!35 = !{!36, !39, !40, !41, !42}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !34, file: !6, line: 206, baseType: !37, size: 8)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !14, line: 14, baseType: !38)
!38 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !34, file: !6, line: 206, baseType: !37, size: 8, offset: 8)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !34, file: !6, line: 206, baseType: !37, size: 8, offset: 16)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !34, file: !6, line: 206, baseType: !37, size: 8, offset: 24)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "q", scope: !34, file: !6, line: 207, baseType: !43, size: 32, offset: 32)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !14, line: 21, baseType: !44)
!44 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "st0", scope: !18, file: !6, line: 225, baseType: !46, size: 64, offset: 448)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBSt", file: !6, line: 212, baseType: !47)
!47 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBSt", file: !6, line: 210, size: 64, elements: !48)
!48 = !{!49, !50}
!49 = !DIDerivedType(tag: DW_TAG_member, name: "s", scope: !47, file: !6, line: 211, baseType: !43, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !47, file: !6, line: 211, baseType: !43, size: 32, offset: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "xyz0", scope: !18, file: !6, line: 226, baseType: !52, size: 64, offset: 512)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBXyzf", file: !6, line: 203, baseType: !53)
!53 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBXyzf", file: !6, line: 198, size: 64, elements: !54)
!54 = !{!55, !56, !57, !58}
!55 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !53, file: !6, line: 199, baseType: !27, size: 16, flags: DIFlagBitField, extraData: i64 0)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !53, file: !6, line: 200, baseType: !27, size: 16, offset: 16, flags: DIFlagBitField, extraData: i64 0)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !53, file: !6, line: 201, baseType: !27, size: 24, offset: 32, flags: DIFlagBitField, extraData: i64 0)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "f", scope: !53, file: !6, line: 202, baseType: !27, size: 8, offset: 56, flags: DIFlagBitField, extraData: i64 0)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "st1", scope: !18, file: !6, line: 227, baseType: !46, size: 64, offset: 576)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "xyz1", scope: !18, file: !6, line: 228, baseType: !52, size: 64, offset: 640)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "st2", scope: !18, file: !6, line: 229, baseType: !46, size: 64, offset: 704)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "xyz2", scope: !18, file: !6, line: 230, baseType: !52, size: 64, offset: 768)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "st3", scope: !18, file: !6, line: 231, baseType: !46, size: 64, offset: 832)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "xyz3", scope: !18, file: !6, line: 232, baseType: !52, size: 64, offset: 896)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "nop", scope: !18, file: !6, line: 233, baseType: !27, size: 64, offset: 960)
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 32)
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 32)
!68 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtPrim", file: !69, line: 24, baseType: !70)
!69 = !DIFile(filename: "include/sys/gfx_ot.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!70 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtPrim", file: !69, line: 19, size: 128, elements: !71)
!71 = !{!72, !75, !76, !78}
!72 = !DIDerivedType(tag: DW_TAG_member, name: "qwc", scope: !70, file: !69, line: 20, baseType: !73, size: 16)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !14, line: 16, baseType: !74)
!74 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "tagId", scope: !70, file: !69, line: 21, baseType: !73, size: 16, offset: 16)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !70, file: !69, line: 22, baseType: !77, size: 32, offset: 32)
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 32)
!78 = !DIDerivedType(tag: DW_TAG_member, name: "vif", scope: !70, file: !69, line: 23, baseType: !79, size: 64, offset: 64)
!79 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 64, elements: !80)
!80 = !{!81}
!81 = !DISubrange(count: 2)
!82 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !83, size: 32)
!83 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBTriPkt", file: !6, line: 256, baseType: !84)
!84 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBTriPkt", file: !6, line: 237, size: 1024, elements: !85)
!85 = !{!86, !87, !89, !90, !91, !92, !93, !94, !95, !96, !97, !98, !99, !100, !101, !102, !103, !104}
!86 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !84, file: !6, line: 238, baseType: !21, size: 32)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !84, file: !6, line: 239, baseType: !88, size: 32, offset: 32)
!88 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 32)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !84, file: !6, line: 240, baseType: !21, size: 32, offset: 64)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !84, file: !6, line: 241, baseType: !21, size: 32, offset: 96)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !84, file: !6, line: 242, baseType: !27, size: 64, offset: 128)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !84, file: !6, line: 243, baseType: !27, size: 64, offset: 192)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !84, file: !6, line: 244, baseType: !27, size: 64, offset: 256)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !84, file: !6, line: 245, baseType: !27, size: 64, offset: 320)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq0", scope: !84, file: !6, line: 246, baseType: !33, size: 64, offset: 384)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "st0", scope: !84, file: !6, line: 247, baseType: !46, size: 64, offset: 448)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "xyz0", scope: !84, file: !6, line: 248, baseType: !52, size: 64, offset: 512)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq1", scope: !84, file: !6, line: 249, baseType: !33, size: 64, offset: 576)
!99 = !DIDerivedType(tag: DW_TAG_member, name: "st1", scope: !84, file: !6, line: 250, baseType: !46, size: 64, offset: 640)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "xyz1", scope: !84, file: !6, line: 251, baseType: !52, size: 64, offset: 704)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq2", scope: !84, file: !6, line: 252, baseType: !33, size: 64, offset: 768)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "st2", scope: !84, file: !6, line: 253, baseType: !46, size: 64, offset: 832)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "xyz2", scope: !84, file: !6, line: 254, baseType: !52, size: 64, offset: 896)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "nop", scope: !84, file: !6, line: 255, baseType: !27, size: 64, offset: 960)
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 32)
!106 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBubbleChrFlags", file: !107, line: 36, baseType: !108)
!107 = !DIFile(filename: "include/battle/eft_b.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!108 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBubbleChrFlags", file: !107, line: 33, size: 8, elements: !109)
!109 = !{!110, !111}
!110 = !DIDerivedType(tag: DW_TAG_member, name: "trail", scope: !108, file: !107, line: 34, baseType: !37, size: 1, flags: DIFlagBitField, extraData: i64 0)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "bursting", scope: !108, file: !107, line: 35, baseType: !37, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 32)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !114, line: 13, baseType: !115)
!114 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !114, line: 8, size: 128, elements: !116)
!116 = !{!117, !118, !119, !120}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !115, file: !114, line: 9, baseType: !44, size: 32)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !115, file: !114, line: 10, baseType: !44, size: 32, offset: 32)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !115, file: !114, line: 11, baseType: !44, size: 32, offset: 64)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !115, file: !114, line: 12, baseType: !44, size: 32, offset: 96)
!121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 32)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBCamAt", file: !6, line: 72, baseType: !123)
!123 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBCamAt", file: !6, line: 69, size: 19840, elements: !124)
!124 = !{!125, !129}
!125 = !DIDerivedType(tag: DW_TAG_member, name: "layouts", scope: !123, file: !6, line: 70, baseType: !126, size: 14592)
!126 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 14592, elements: !127)
!127 = !{!128}
!128 = !DISubrange(count: 1824)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !123, file: !6, line: 71, baseType: !130, size: 5248, offset: 14592)
!130 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBView", file: !6, line: 48, baseType: !131)
!131 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBView", file: !6, line: 36, size: 5248, elements: !132)
!132 = !{!133, !141, !142, !146, !147, !151, !152, !153, !154, !158, !159}
!133 = !DIDerivedType(tag: DW_TAG_member, name: "world2view", scope: !131, file: !6, line: 37, baseType: !134, size: 512)
!134 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mtx44", file: !114, line: 27, baseType: !135)
!135 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Mtx44", file: !114, line: 25, size: 512, elements: !136)
!136 = !{!137}
!137 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !135, file: !114, line: 26, baseType: !138, size: 512)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 512, elements: !139)
!139 = !{!140, !140}
!140 = !DISubrange(count: 4)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "world2view2", scope: !131, file: !6, line: 38, baseType: !134, size: 512, offset: 512)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !131, file: !6, line: 39, baseType: !143, size: 1536, offset: 1024)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 1536, elements: !144)
!144 = !{!145}
!145 = !DISubrange(count: 192)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "world2screen", scope: !131, file: !6, line: 40, baseType: !134, size: 512, offset: 2560)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unk180", scope: !131, file: !6, line: 41, baseType: !148, size: 1280, offset: 3072)
!148 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 1280, elements: !149)
!149 = !{!150}
!150 = !DISubrange(count: 160)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !131, file: !6, line: 42, baseType: !113, size: 128, offset: 4352)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "aspect", scope: !131, file: !6, line: 43, baseType: !43, size: 32, offset: 4480)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "screenDist", scope: !131, file: !6, line: 44, baseType: !43, size: 32, offset: 4512)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "unk238", scope: !131, file: !6, line: 45, baseType: !155, size: 320, offset: 4544)
!155 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 320, elements: !156)
!156 = !{!157}
!157 = !DISubrange(count: 40)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "camPos", scope: !131, file: !6, line: 46, baseType: !113, size: 128, offset: 4864)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unk270", scope: !131, file: !6, line: 47, baseType: !160, size: 256, offset: 4992)
!160 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 256, elements: !161)
!161 = !{!162}
!162 = !DISubrange(count: 32)
!163 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!164 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !165, size: 32)
!165 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBTaskFlags", file: !107, line: 30, baseType: !166)
!166 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBTaskFlags", file: !107, line: 28, size: 8, elements: !167)
!167 = !{!168}
!168 = !DIDerivedType(tag: DW_TAG_member, name: "dying", scope: !166, file: !107, line: 29, baseType: !37, size: 1, flags: DIFlagBitField, extraData: i64 0)
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!170 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !171, size: 32)
!171 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBClampPkt", file: !6, line: 270, baseType: !172)
!172 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBClampPkt", file: !6, line: 259, size: 512, elements: !173)
!173 = !{!174, !175, !177, !178, !179, !180, !181, !182, !183, !184}
!174 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !172, file: !6, line: 260, baseType: !21, size: 32)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !172, file: !6, line: 261, baseType: !176, size: 32, offset: 32)
!176 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !172, size: 32)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !172, file: !6, line: 262, baseType: !21, size: 32, offset: 64)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !172, file: !6, line: 263, baseType: !21, size: 32, offset: 96)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !172, file: !6, line: 264, baseType: !27, size: 64, offset: 128)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !172, file: !6, line: 265, baseType: !27, size: 64, offset: 192)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "clamp1", scope: !172, file: !6, line: 266, baseType: !27, size: 64, offset: 256)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "clamp1Reg", scope: !172, file: !6, line: 267, baseType: !27, size: 64, offset: 320)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "clamp2", scope: !172, file: !6, line: 268, baseType: !27, size: 64, offset: 384)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "clamp2Reg", scope: !172, file: !6, line: 269, baseType: !27, size: 64, offset: 448)
!185 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !186, size: 32)
!186 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBStripPkt", file: !6, line: 294, baseType: !187)
!187 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBStripPkt", file: !6, line: 273, size: 1152, elements: !188)
!188 = !{!189, !190, !192, !193, !194, !195, !196, !197, !198, !199, !200, !201, !202, !203, !204, !205, !206, !207, !208, !209}
!189 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !187, file: !6, line: 274, baseType: !21, size: 32)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !187, file: !6, line: 275, baseType: !191, size: 32, offset: 32)
!191 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 32)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "vif0", scope: !187, file: !6, line: 276, baseType: !21, size: 32, offset: 64)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "vif1", scope: !187, file: !6, line: 277, baseType: !21, size: 32, offset: 96)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !187, file: !6, line: 278, baseType: !27, size: 64, offset: 128)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "regs", scope: !187, file: !6, line: 279, baseType: !27, size: 64, offset: 192)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "prim", scope: !187, file: !6, line: 280, baseType: !27, size: 64, offset: 256)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !187, file: !6, line: 281, baseType: !27, size: 64, offset: 320)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq0", scope: !187, file: !6, line: 282, baseType: !33, size: 64, offset: 384)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "st0", scope: !187, file: !6, line: 283, baseType: !46, size: 64, offset: 448)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "xyz0", scope: !187, file: !6, line: 284, baseType: !52, size: 64, offset: 512)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq1", scope: !187, file: !6, line: 285, baseType: !33, size: 64, offset: 576)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "st1", scope: !187, file: !6, line: 286, baseType: !46, size: 64, offset: 640)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "xyz1", scope: !187, file: !6, line: 287, baseType: !52, size: 64, offset: 704)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq2", scope: !187, file: !6, line: 288, baseType: !33, size: 64, offset: 768)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "st2", scope: !187, file: !6, line: 289, baseType: !46, size: 64, offset: 832)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "xyz2", scope: !187, file: !6, line: 290, baseType: !52, size: 64, offset: 896)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "rgbaq3", scope: !187, file: !6, line: 291, baseType: !33, size: 64, offset: 960)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "st3", scope: !187, file: !6, line: 292, baseType: !46, size: 64, offset: 1024)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "xyz3", scope: !187, file: !6, line: 293, baseType: !52, size: 64, offset: 1088)
!210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!211 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !212, size: 64)
!212 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !7)
!213 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!214 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !215, line: 40, baseType: !28)
!215 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/corecrt.h", directory: "")
!216 = !{!217, !223, !253, !255, !260, !262, !286, !0, !288, !290, !293, !298, !303, !308, !313, !318, !323}
!217 = !DIGlobalVariableExpression(var: !218, expr: !DIExpression())
!218 = distinct !DIGlobalVariable(scope: null, file: !6, line: 1383, type: !219, isLocal: true, isDefinition: true)
!219 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 280, elements: !221)
!220 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!221 = !{!222}
!222 = !DISubrange(count: 35)
!223 = !DIGlobalVariableExpression(var: !224, expr: !DIExpression())
!224 = distinct !DIGlobalVariable(name: "lastStage", scope: !225, file: !6, line: 1405, type: !15, isLocal: true, isDefinition: true)
!225 = distinct !DISubprogram(name: "EftStageScroll_Update", scope: !6, file: !6, line: 1377, type: !226, scopeLine: 1377, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !228, keyInstructions: true)
!226 = !DISubroutineType(types: !227)
!227 = !{null}
!228 = !{!229, !230, !231, !235, !236, !237, !238, !240, !242, !243, !245, !249, !250, !251, !252}
!229 = !DILocalVariable(name: "ruined", scope: !225, file: !6, line: 1379, type: !15)
!230 = !DILocalVariable(name: "stopped", scope: !225, file: !6, line: 1380, type: !15)
!231 = !DILocalVariable(name: "__r2l94", scope: !232, file: !6, line: 1383, type: !15)
!232 = distinct !DILexicalBlock(scope: !233, file: !6, line: 1383, column: 10)
!233 = distinct !DILexicalBlock(scope: !234, file: !6, line: 1381, column: 44)
!234 = distinct !DILexicalBlock(scope: !225, file: !6, line: 1381, column: 9)
!235 = !DILocalVariable(name: "__r2l95", scope: !232, file: !6, line: 1383, type: !15)
!236 = !DILocalVariable(name: "__r2l96", scope: !232, file: !6, line: 1383, type: !7)
!237 = !DILocalVariable(name: "__r2l97", scope: !232, file: !6, line: 1383, type: !15)
!238 = !DILocalVariable(name: "__r2l98", scope: !232, file: !6, line: 1383, type: !239)
!239 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !220, size: 64)
!240 = !DILocalVariable(name: "level", scope: !241, file: !6, line: 1402, type: !15)
!241 = distinct !DILexicalBlock(scope: !225, file: !6, line: 1402, column: 5)
!242 = !DILocalVariable(name: "speed", scope: !241, file: !6, line: 1403, type: !44)
!243 = !DILocalVariable(name: "stage", scope: !244, file: !6, line: 1405, type: !15)
!244 = distinct !DILexicalBlock(scope: !241, file: !6, line: 1405, column: 6)
!245 = !DILocalVariable(name: "__r2l99", scope: !246, file: !6, line: 1405, type: !15)
!246 = distinct !DILexicalBlock(scope: !247, file: !6, line: 1405, column: 178)
!247 = distinct !DILexicalBlock(scope: !248, file: !6, line: 1405, column: 118)
!248 = distinct !DILexicalBlock(scope: !244, file: !6, line: 1405, column: 75)
!249 = !DILocalVariable(name: "__r2l100", scope: !246, file: !6, line: 1405, type: !15)
!250 = !DILocalVariable(name: "__r2l101", scope: !246, file: !6, line: 1405, type: !15)
!251 = !DILocalVariable(name: "__r2l102", scope: !246, file: !6, line: 1405, type: !15)
!252 = !DILocalVariable(name: "__r2l103", scope: !246, file: !6, line: 1405, type: !239)
!253 = !DIGlobalVariableExpression(var: !254, expr: !DIExpression())
!254 = distinct !DIGlobalVariable(name: "lastLevel", scope: !225, file: !6, line: 1405, type: !15, isLocal: true, isDefinition: true)
!255 = !DIGlobalVariableExpression(var: !256, expr: !DIExpression())
!256 = distinct !DIGlobalVariable(scope: null, file: !6, line: 1405, type: !257, isLocal: true, isDefinition: true)
!257 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 304, elements: !258)
!258 = !{!259}
!259 = !DISubrange(count: 38)
!260 = !DIGlobalVariableExpression(var: !261, expr: !DIExpression())
!261 = distinct !DIGlobalVariable(name: "sChargeSkySheet", scope: !2, file: !6, line: 1257, type: !15, isLocal: true, isDefinition: true)
!262 = !DIGlobalVariableExpression(var: !263, expr: !DIExpression())
!263 = distinct !DIGlobalVariable(name: "sChargeStormTex", scope: !2, file: !6, line: 1259, type: !264, isLocal: true, isDefinition: true)
!264 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBTexSet", file: !107, line: 67, baseType: !265)
!265 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBTexSet", file: !107, line: 63, size: 4160, elements: !266)
!266 = !{!267, !284, !285}
!267 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !265, file: !107, line: 64, baseType: !268, size: 4096)
!268 = !DICompositeType(tag: DW_TAG_array_type, baseType: !269, size: 4096, elements: !161)
!269 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBTex", file: !107, line: 55, baseType: !270)
!270 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBTex", file: !107, line: 51, size: 128, elements: !271)
!271 = !{!272, !273, !283}
!272 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !270, file: !107, line: 52, baseType: !27, size: 64)
!273 = !DIDerivedType(tag: DW_TAG_member, name: "img", scope: !270, file: !107, line: 53, baseType: !274, size: 32, offset: 64)
!274 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !275, size: 32)
!275 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBTexImg", file: !107, line: 57, size: 192, elements: !276)
!276 = !{!277, !281, !282}
!277 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !275, file: !107, line: 58, baseType: !278, size: 128)
!278 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 128, elements: !279)
!279 = !{!280}
!280 = !DISubrange(count: 16)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "texBlocks", scope: !275, file: !107, line: 59, baseType: !13, size: 32, offset: 128)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "clutBlocks", scope: !275, file: !107, line: 60, baseType: !13, size: 32, offset: 160)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !270, file: !107, line: 54, baseType: !13, size: 32, offset: 96)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !265, file: !107, line: 65, baseType: !13, size: 32, offset: 4096)
!285 = !DIDerivedType(tag: DW_TAG_member, name: "unk204", scope: !265, file: !107, line: 66, baseType: !13, size: 32, offset: 4128)
!286 = !DIGlobalVariableExpression(var: !287, expr: !DIExpression())
!287 = distinct !DIGlobalVariable(name: "sChargeStormData", scope: !2, file: !6, line: 1259, type: !163, isLocal: true, isDefinition: true)
!288 = !DIGlobalVariableExpression(var: !289, expr: !DIExpression())
!289 = distinct !DIGlobalVariable(name: "sRuinedWasVisible", scope: !2, file: !6, line: 1298, type: !15, isLocal: true, isDefinition: true)
!290 = !DIGlobalVariableExpression(var: !291, expr: !DIExpression())
!291 = distinct !DIGlobalVariable(scope: null, file: !6, line: 1262, type: !292, isLocal: true, isDefinition: true)
!292 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 256, elements: !161)
!293 = !DIGlobalVariableExpression(var: !294, expr: !DIExpression())
!294 = distinct !DIGlobalVariable(scope: null, file: !6, line: 1262, type: !295, isLocal: true, isDefinition: true)
!295 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 24, elements: !296)
!296 = !{!297}
!297 = !DISubrange(count: 3)
!298 = !DIGlobalVariableExpression(var: !299, expr: !DIExpression())
!299 = distinct !DIGlobalVariable(scope: null, file: !6, line: 1314, type: !300, isLocal: true, isDefinition: true)
!300 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 168, elements: !301)
!301 = !{!302}
!302 = !DISubrange(count: 21)
!303 = !DIGlobalVariableExpression(var: !304, expr: !DIExpression())
!304 = distinct !DIGlobalVariable(scope: null, file: !6, line: 1345, type: !305, isLocal: true, isDefinition: true)
!305 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 272, elements: !306)
!306 = !{!307}
!307 = !DISubrange(count: 34)
!308 = !DIGlobalVariableExpression(var: !309, expr: !DIExpression())
!309 = distinct !DIGlobalVariable(name: "sRuinedSkyData", scope: !2, file: !6, line: 1292, type: !310, isLocal: true, isDefinition: true, align: 128)
!310 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 265728, elements: !311)
!311 = !{!312}
!312 = !DISubrange(count: 33216)
!313 = !DIGlobalVariableExpression(var: !314, expr: !DIExpression())
!314 = distinct !DIGlobalVariable(name: "sRuinedMeshData", scope: !2, file: !6, line: 1293, type: !315, isLocal: true, isDefinition: true, align: 128)
!315 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 30208, elements: !316)
!316 = !{!317}
!317 = !DISubrange(count: 3776)
!318 = !DIGlobalVariableExpression(var: !319, expr: !DIExpression())
!319 = distinct !DIGlobalVariable(name: "sRuinedBoltData", scope: !2, file: !6, line: 1294, type: !320, isLocal: true, isDefinition: true, align: 128)
!320 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 805376, elements: !321)
!321 = !{!322}
!322 = !DISubrange(count: 100672)
!323 = !DIGlobalVariableExpression(var: !324, expr: !DIExpression())
!324 = distinct !DIGlobalVariable(name: "sSkyProfiles", scope: !2, file: !325, line: 12, type: !326, isLocal: true, isDefinition: true)
!325 = !DIFile(filename: "port/include/mod_sky_scroll.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!326 = !DICompositeType(tag: DW_TAG_array_type, baseType: !327, size: 4640, elements: !336)
!327 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !328)
!328 = !DIDerivedType(tag: DW_TAG_typedef, name: "SsProfile", file: !325, line: 11, baseType: !329)
!329 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !325, line: 11, size: 160, elements: !330)
!330 = !{!331, !332, !333, !334, !335}
!331 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !329, file: !325, line: 11, baseType: !15, size: 32)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "textureBytes", scope: !329, file: !325, line: 11, baseType: !7, size: 32, offset: 32)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "scrollBytes", scope: !329, file: !325, line: 11, baseType: !7, size: 32, offset: 64)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "textureHash", scope: !329, file: !325, line: 11, baseType: !7, size: 32, offset: 96)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "scrollHash", scope: !329, file: !325, line: 11, baseType: !7, size: 32, offset: 128)
!336 = !{!337}
!337 = !DISubrange(count: 29)
!338 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftStageScroll", file: !107, line: 146, baseType: !339)
!339 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftStageScroll", file: !107, line: 132, size: 5760, elements: !340)
!340 = !{!341, !345, !346, !350, !351, !352, !353, !354, !355, !356, !357, !358, !359}
!341 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !339, file: !107, line: 133, baseType: !342, size: 64)
!342 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 64, elements: !343)
!343 = !{!344}
!344 = !DISubrange(count: 8)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !339, file: !107, line: 134, baseType: !264, size: 4160, offset: 64)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !339, file: !107, line: 135, baseType: !347, size: 1152, offset: 4224)
!347 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 1152, elements: !348)
!348 = !{!349}
!349 = !DISubrange(count: 144)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "dirX", scope: !339, file: !107, line: 136, baseType: !43, size: 32, offset: 5376)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "dirY", scope: !339, file: !107, line: 137, baseType: !43, size: 32, offset: 5408)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "offX", scope: !339, file: !107, line: 138, baseType: !43, size: 32, offset: 5440)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "offY", scope: !339, file: !107, line: 139, baseType: !43, size: 32, offset: 5472)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !339, file: !107, line: 140, baseType: !43, size: 32, offset: 5504)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !339, file: !107, line: 141, baseType: !43, size: 32, offset: 5536)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "unk2B8", scope: !339, file: !107, line: 142, baseType: !43, size: 32, offset: 5568)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "angle", scope: !339, file: !107, line: 143, baseType: !43, size: 32, offset: 5600)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "enabled", scope: !339, file: !107, line: 144, baseType: !13, size: 32, offset: 5632)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C4", scope: !339, file: !107, line: 145, baseType: !360, size: 96, offset: 5664)
!360 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 96, elements: !361)
!361 = !{!362}
!362 = !DISubrange(count: 12)
!363 = !{i32 7, !"Dwarf Version", i32 4}
!364 = !{i32 2, !"Debug Info Version", i32 3}
!365 = !{i32 1, !"wchar_size", i32 2}
!366 = !{i32 8, !"PIC Level", i32 2}
!367 = !{i32 7, !"uwtable", i32 2}
!368 = !{i32 1, !"MaxTLSAlign", i32 65536}
!369 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!370 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!371 = distinct !DISubprogram(name: "EftPrim_DrawBillboard", scope: !6, file: !6, line: 299, type: !372, scopeLine: 300, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !375, keyInstructions: true)
!372 = !DISubroutineType(types: !373)
!373 = !{null, !374, !374, !13, !13, !27, !43, !43, !43, !43, !43, !43, !43, !43}
!374 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!375 = !{!376, !377, !378, !379, !380, !381, !382, !383, !384, !385, !386, !387, !388, !389, !390, !391, !392, !393, !401, !402, !403, !404, !405, !406, !407, !408, !409, !410, !411, !412, !413, !414, !415, !416, !417, !418, !419, !420, !421, !422, !429, !431, !432, !433, !434}
!376 = !DILocalVariable(name: "pos", arg: 1, scope: !371, file: !6, line: 299, type: !374)
!377 = !DILocalVariable(name: "color", arg: 2, scope: !371, file: !6, line: 299, type: !374)
!378 = !DILocalVariable(name: "layer", arg: 3, scope: !371, file: !6, line: 299, type: !13)
!379 = !DILocalVariable(name: "noDepth", arg: 4, scope: !371, file: !6, line: 299, type: !13)
!380 = !DILocalVariable(name: "tex0", arg: 5, scope: !371, file: !6, line: 299, type: !27)
!381 = !DILocalVariable(name: "w", arg: 6, scope: !371, file: !6, line: 299, type: !43)
!382 = !DILocalVariable(name: "h", arg: 7, scope: !371, file: !6, line: 299, type: !43)
!383 = !DILocalVariable(name: "u0", arg: 8, scope: !371, file: !6, line: 299, type: !43)
!384 = !DILocalVariable(name: "v0", arg: 9, scope: !371, file: !6, line: 299, type: !43)
!385 = !DILocalVariable(name: "u1", arg: 10, scope: !371, file: !6, line: 300, type: !43)
!386 = !DILocalVariable(name: "v1", arg: 11, scope: !371, file: !6, line: 300, type: !43)
!387 = !DILocalVariable(name: "rot", arg: 12, scope: !371, file: !6, line: 300, type: !43)
!388 = !DILocalVariable(name: "zScale", arg: 13, scope: !371, file: !6, line: 300, type: !43)
!389 = !DILocalVariable(name: "m", scope: !371, file: !6, line: 301, type: !134)
!390 = !DILocalVariable(name: "aspect", scope: !371, file: !6, line: 302, type: !113)
!391 = !DILocalVariable(name: "a", scope: !371, file: !6, line: 303, type: !113)
!392 = !DILocalVariable(name: "b", scope: !371, file: !6, line: 304, type: !113)
!393 = !DILocalVariable(name: "scr", scope: !371, file: !6, line: 305, type: !394)
!394 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBIVec", file: !107, line: 80, baseType: !395)
!395 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBIVec", file: !107, line: 75, size: 128, align: 128, elements: !396)
!396 = !{!397, !398, !399, !400}
!397 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !395, file: !107, line: 76, baseType: !13, size: 32)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !395, file: !107, line: 77, baseType: !13, size: 32, offset: 32)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !395, file: !107, line: 78, baseType: !13, size: 32, offset: 64)
!400 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !395, file: !107, line: 79, baseType: !13, size: 32, offset: 96)
!401 = !DILocalVariable(name: "ia", scope: !371, file: !6, line: 306, type: !394)
!402 = !DILocalVariable(name: "ib", scope: !371, file: !6, line: 307, type: !394)
!403 = !DILocalVariable(name: "scale", scope: !371, file: !6, line: 308, type: !43)
!404 = !DILocalVariable(name: "sw", scope: !371, file: !6, line: 309, type: !13)
!405 = !DILocalVariable(name: "sh", scope: !371, file: !6, line: 310, type: !13)
!406 = !DILocalVariable(name: "z", scope: !371, file: !6, line: 311, type: !13)
!407 = !DILocalVariable(name: "oz", scope: !371, file: !6, line: 312, type: !13)
!408 = !DILocalVariable(name: "x0", scope: !371, file: !6, line: 313, type: !13)
!409 = !DILocalVariable(name: "y0", scope: !371, file: !6, line: 313, type: !13)
!410 = !DILocalVariable(name: "zz", scope: !371, file: !6, line: 313, type: !13)
!411 = !DILocalVariable(name: "x1", scope: !371, file: !6, line: 313, type: !13)
!412 = !DILocalVariable(name: "y1", scope: !371, file: !6, line: 313, type: !13)
!413 = !DILocalVariable(name: "x2", scope: !371, file: !6, line: 313, type: !13)
!414 = !DILocalVariable(name: "y2", scope: !371, file: !6, line: 313, type: !13)
!415 = !DILocalVariable(name: "x3", scope: !371, file: !6, line: 313, type: !13)
!416 = !DILocalVariable(name: "y3", scope: !371, file: !6, line: 313, type: !13)
!417 = !DILocalVariable(name: "abe", scope: !371, file: !6, line: 314, type: !13)
!418 = !DILocalVariable(name: "ctx", scope: !371, file: !6, line: 315, type: !13)
!419 = !DILocalVariable(name: "l", scope: !371, file: !6, line: 316, type: !13)
!420 = !DILocalVariable(name: "alpha", scope: !371, file: !6, line: 317, type: !21)
!421 = !DILocalVariable(name: "p", scope: !371, file: !6, line: 318, type: !16)
!422 = !DILocalVariable(name: "e", scope: !371, file: !6, line: 319, type: !423)
!423 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !424, size: 32)
!424 = !DIDerivedType(tag: DW_TAG_typedef, name: "OtEntry", file: !69, line: 30, baseType: !425)
!425 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "OtEntry", file: !69, line: 27, size: 64, elements: !426)
!426 = !{!427, !428}
!427 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !425, file: !69, line: 28, baseType: !67, size: 32)
!428 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !425, file: !69, line: 29, baseType: !67, size: 32, offset: 32)
!429 = !DILocalVariable(name: "__r2l1", scope: !430, file: !6, line: 322, type: !44)
!430 = distinct !DILexicalBlock(scope: !371, file: !6, line: 322, column: 6)
!431 = !DILocalVariable(name: "__r2l2", scope: !430, file: !6, line: 322, type: !44)
!432 = !DILocalVariable(name: "__r2l3", scope: !430, file: !6, line: 322, type: !44)
!433 = !DILocalVariable(name: "__r2l4", scope: !430, file: !6, line: 322, type: !44)
!434 = !DILocalVariable(name: "__r2l5", scope: !430, file: !6, line: 322, type: !374)
!435 = distinct !DIAssignID()
!436 = !DILocation(line: 0, scope: !371)
!437 = distinct !DIAssignID()
!438 = distinct !DIAssignID()
!439 = distinct !DIAssignID()
!440 = distinct !DIAssignID()
!441 = distinct !DIAssignID()
!442 = distinct !DIAssignID()
!443 = !DILocation(line: 301, column: 5, scope: !371)
!444 = !DILocation(line: 302, column: 5, scope: !371)
!445 = !DILocation(line: 303, column: 5, scope: !371)
!446 = !DILocation(line: 304, column: 5, scope: !371)
!447 = !DILocation(line: 305, column: 5, scope: !371)
!448 = !DILocation(line: 306, column: 5, scope: !371)
!449 = !DILocation(line: 307, column: 5, scope: !371)
!450 = !DILocation(line: 308, column: 17, scope: !371)
!451 = !DILocation(line: 308, column: 30, scope: !371)
!452 = !DILocation(line: 308, column: 30, scope: !371, atomGroup: 1, atomRank: 2)
!453 = !DILocation(line: 0, scope: !430)
!454 = !DILocation(line: 322, column: 122, scope: !430)
!455 = !DILocation(line: 322, column: 120, scope: !430, atomGroup: 5, atomRank: 2)
!456 = !DILocation(line: 322, column: 212, scope: !430)
!457 = !DILocation(line: 326, column: 10, scope: !371)
!458 = !DILocation(line: 326, column: 12, scope: !371, atomGroup: 8, atomRank: 1)
!459 = !DILocation(line: 327, column: 5, scope: !371)
!460 = !DILocation(line: 328, column: 10, scope: !371, atomGroup: 9, atomRank: 2)
!461 = !DILocation(line: 329, column: 10, scope: !371, atomGroup: 10, atomRank: 2)
!462 = !DILocation(line: 330, column: 11, scope: !371, atomGroup: 11, atomRank: 2)
!463 = !DILocation(line: 331, column: 13, scope: !371)
!464 = !DILocation(line: 331, column: 15, scope: !371, atomGroup: 12, atomRank: 2)
!465 = !DILocation(line: 332, column: 18, scope: !371)
!466 = !DILocation(line: 332, column: 14, scope: !371)
!467 = !DILocation(line: 332, column: 11, scope: !371, atomGroup: 13, atomRank: 2)
!468 = !DILocation(line: 333, column: 16, scope: !371)
!469 = !DILocation(line: 333, column: 14, scope: !371)
!470 = !DILocation(line: 333, column: 28, scope: !371, atomGroup: 14, atomRank: 2)
!471 = !DILocation(line: 334, column: 14, scope: !371)
!472 = !DILocation(line: 334, column: 28, scope: !371, atomGroup: 15, atomRank: 2)
!473 = !DILocation(line: 335, column: 12, scope: !474, atomGroup: 16, atomRank: 2)
!474 = distinct !DILexicalBlock(scope: !371, file: !6, line: 335, column: 9)
!475 = !DILocation(line: 335, column: 16, scope: !474, atomGroup: 16, atomRank: 1)
!476 = !DILocation(line: 338, column: 9, scope: !371, atomGroup: 19, atomRank: 2)
!477 = !DILocation(line: 339, column: 9, scope: !371, atomGroup: 20, atomRank: 2)
!478 = !DILocation(line: 340, column: 5, scope: !371)
!479 = !DILocation(line: 341, column: 18, scope: !371)
!480 = !DILocation(line: 341, column: 5, scope: !371)
!481 = !DILocation(line: 342, column: 5, scope: !371)
!482 = !DILocation(line: 343, column: 5, scope: !371)
!483 = !DILocation(line: 344, column: 5, scope: !371)
!484 = !DILocation(line: 345, column: 5, scope: !371)
!485 = !DILocation(line: 346, column: 5, scope: !371)
!486 = !DILocation(line: 347, column: 5, scope: !371)
!487 = !DILocation(line: 348, column: 5, scope: !371)
!488 = !DILocation(line: 349, column: 5, scope: !371)
!489 = !DILocation(line: 350, column: 33, scope: !490)
!490 = distinct !DILexicalBlock(scope: !371, file: !6, line: 350, column: 9)
!491 = !DILocation(line: 350, column: 40, scope: !490)
!492 = !DILocation(line: 350, column: 35, scope: !490)
!493 = !DILocation(line: 350, column: 47, scope: !490)
!494 = !DILocation(line: 350, column: 54, scope: !490)
!495 = !DILocation(line: 350, column: 49, scope: !490)
!496 = !DILocation(line: 350, column: 61, scope: !490)
!497 = !DILocalVariable(name: "x", arg: 1, scope: !498, file: !6, line: 609, type: !13)
!498 = distinct !DISubprogram(name: "EftPrim_IsOffScreen", scope: !6, file: !6, line: 609, type: !499, scopeLine: 609, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !501, keyInstructions: true)
!499 = !DISubroutineType(types: !500)
!500 = !{!13, !13, !13, !13}
!501 = !{!497, !502, !503}
!502 = !DILocalVariable(name: "y", arg: 2, scope: !498, file: !6, line: 609, type: !13)
!503 = !DILocalVariable(name: "z", arg: 3, scope: !498, file: !6, line: 609, type: !13)
!504 = !DILocation(line: 0, scope: !498, inlinedAt: !505)
!505 = distinct !DILocation(line: 350, column: 9, scope: !490)
!506 = !DILocation(line: 610, column: 11, scope: !507, inlinedAt: !505, atomGroup: 1, atomRank: 2)
!507 = distinct !DILexicalBlock(scope: !498, file: !6, line: 610, column: 9)
!508 = !DILocation(line: 610, column: 11, scope: !507, inlinedAt: !505, atomGroup: 1, atomRank: 1)
!509 = !DILocation(line: 350, column: 9, scope: !490, atomGroup: 21, atomRank: 1)
!510 = !DILocation(line: 353, column: 40, scope: !511)
!511 = distinct !DILexicalBlock(scope: !371, file: !6, line: 353, column: 9)
!512 = !DILocation(line: 353, column: 35, scope: !511)
!513 = !DILocation(line: 353, column: 54, scope: !511)
!514 = !DILocation(line: 353, column: 49, scope: !511)
!515 = !DILocation(line: 0, scope: !498, inlinedAt: !516)
!516 = distinct !DILocation(line: 353, column: 9, scope: !511)
!517 = !DILocation(line: 610, column: 11, scope: !507, inlinedAt: !516, atomGroup: 1, atomRank: 1)
!518 = !DILocation(line: 353, column: 9, scope: !511, atomGroup: 23, atomRank: 1)
!519 = !DILocation(line: 356, column: 35, scope: !520)
!520 = distinct !DILexicalBlock(scope: !371, file: !6, line: 356, column: 9)
!521 = !DILocation(line: 356, column: 49, scope: !520)
!522 = !DILocation(line: 0, scope: !498, inlinedAt: !523)
!523 = distinct !DILocation(line: 356, column: 9, scope: !520)
!524 = !DILocation(line: 610, column: 11, scope: !507, inlinedAt: !523, atomGroup: 1, atomRank: 1)
!525 = !DILocation(line: 356, column: 9, scope: !520, atomGroup: 25, atomRank: 1)
!526 = !DILocation(line: 359, column: 35, scope: !527)
!527 = distinct !DILexicalBlock(scope: !371, file: !6, line: 359, column: 9)
!528 = !DILocation(line: 359, column: 49, scope: !527)
!529 = !DILocation(line: 0, scope: !498, inlinedAt: !530)
!530 = distinct !DILocation(line: 359, column: 9, scope: !527)
!531 = !DILocation(line: 610, column: 11, scope: !507, inlinedAt: !530, atomGroup: 1, atomRank: 1)
!532 = !DILocation(line: 359, column: 9, scope: !527, atomGroup: 27, atomRank: 1)
!533 = !DILocation(line: 362, column: 9, scope: !534, atomGroup: 29, atomRank: 2)
!534 = distinct !DILexicalBlock(scope: !371, file: !6, line: 362, column: 9)
!535 = !DILocation(line: 362, column: 9, scope: !534, atomGroup: 29, atomRank: 1)
!536 = !DILocation(line: 363, column: 15, scope: !537, atomGroup: 30, atomRank: 1)
!537 = distinct !DILexicalBlock(scope: !534, file: !6, line: 362, column: 18)
!538 = distinct !DIAssignID()
!539 = !DILocation(line: 364, column: 5, scope: !537)
!540 = !DILocation(line: 365, column: 40, scope: !371, atomGroup: 31, atomRank: 2)
!541 = !DILocation(line: 366, column: 40, scope: !371, atomGroup: 32, atomRank: 2)
!542 = !DILocation(line: 366, column: 12, scope: !371, atomGroup: 32, atomRank: 1)
!543 = !DILocation(line: 376, column: 11, scope: !544, atomGroup: 42, atomRank: 2)
!544 = distinct !DILexicalBlock(scope: !371, file: !6, line: 376, column: 9)
!545 = !DILocation(line: 376, column: 11, scope: !544, atomGroup: 42, atomRank: 1)
!546 = !DILocation(line: 379, column: 17, scope: !371, atomGroup: 44, atomRank: 3)
!547 = !DILocation(line: 380, column: 49, scope: !371, atomGroup: 45, atomRank: 2)
!548 = !DILocation(line: 380, column: 8, scope: !371)
!549 = !DILocation(line: 380, column: 13, scope: !371, atomGroup: 45, atomRank: 1)
!550 = !DILocation(line: 381, column: 15, scope: !371, atomGroup: 46, atomRank: 1)
!551 = !DILocation(line: 382, column: 8, scope: !371)
!552 = !DILocation(line: 382, column: 13, scope: !371, atomGroup: 47, atomRank: 1)
!553 = !DILocation(line: 383, column: 8, scope: !371)
!554 = !DILocation(line: 383, column: 13, scope: !371, atomGroup: 48, atomRank: 1)
!555 = !DILocation(line: 384, column: 8, scope: !371)
!556 = !DILocation(line: 384, column: 15, scope: !371, atomGroup: 49, atomRank: 1)
!557 = !DILocation(line: 385, column: 30, scope: !371, atomGroup: 50, atomRank: 2)
!558 = !DILocation(line: 385, column: 8, scope: !371)
!559 = !DILocation(line: 385, column: 13, scope: !371, atomGroup: 50, atomRank: 1)
!560 = !DILocation(line: 386, column: 8, scope: !371)
!561 = !DILocation(line: 386, column: 13, scope: !371, atomGroup: 51, atomRank: 1)
!562 = !DILocation(line: 387, column: 25, scope: !371, atomGroup: 52, atomRank: 3)
!563 = !DILocation(line: 387, column: 18, scope: !371, atomGroup: 52, atomRank: 2)
!564 = !DILocation(line: 387, column: 8, scope: !371)
!565 = !DILocation(line: 387, column: 16, scope: !371, atomGroup: 52, atomRank: 1)
!566 = !DILocation(line: 388, column: 25, scope: !371)
!567 = !DILocation(line: 388, column: 25, scope: !371, atomGroup: 53, atomRank: 3)
!568 = !DILocation(line: 388, column: 18, scope: !371, atomGroup: 53, atomRank: 2)
!569 = !DILocation(line: 388, column: 14, scope: !371)
!570 = !DILocation(line: 388, column: 16, scope: !371, atomGroup: 53, atomRank: 1)
!571 = !DILocation(line: 389, column: 25, scope: !371)
!572 = !DILocation(line: 389, column: 25, scope: !371, atomGroup: 54, atomRank: 3)
!573 = !DILocation(line: 389, column: 18, scope: !371, atomGroup: 54, atomRank: 2)
!574 = !DILocation(line: 389, column: 14, scope: !371)
!575 = !DILocation(line: 389, column: 16, scope: !371, atomGroup: 54, atomRank: 1)
!576 = !DILocation(line: 390, column: 20, scope: !371)
!577 = !DILocation(line: 390, column: 20, scope: !371, atomGroup: 55, atomRank: 3)
!578 = !DILocation(line: 390, column: 13, scope: !371, atomGroup: 55, atomRank: 2)
!579 = !DILocation(line: 391, column: 8, scope: !371)
!580 = !DILocation(line: 392, column: 15, scope: !371)
!581 = !DILocation(line: 394, column: 8, scope: !371)
!582 = !DILocation(line: 395, column: 15, scope: !371)
!583 = !DILocation(line: 396, column: 8, scope: !371)
!584 = !DILocation(line: 397, column: 15, scope: !371)
!585 = !DILocation(line: 398, column: 8, scope: !371)
!586 = !DILocation(line: 399, column: 15, scope: !371)
!587 = !DILocation(line: 400, column: 10, scope: !371)
!588 = !DILocation(line: 400, column: 12, scope: !371, atomGroup: 65, atomRank: 3)
!589 = !DILocation(line: 400, column: 10, scope: !371, atomGroup: 65, atomRank: 2)
!590 = !DILocation(line: 401, column: 15, scope: !371)
!591 = !DILocation(line: 401, column: 15, scope: !371, atomGroup: 66, atomRank: 2)
!592 = !DILocation(line: 402, column: 15, scope: !371, atomGroup: 67, atomRank: 2)
!593 = !DILocation(line: 403, column: 15, scope: !371, atomGroup: 68, atomRank: 2)
!594 = !DILocation(line: 404, column: 15, scope: !371, atomGroup: 69, atomRank: 2)
!595 = !DILocation(line: 405, column: 11, scope: !596, atomGroup: 70, atomRank: 1)
!596 = distinct !DILexicalBlock(scope: !371, file: !6, line: 405, column: 9)
!597 = !DILocation(line: 408, column: 18, scope: !371, atomGroup: 72, atomRank: 2)
!598 = !DILocation(line: 408, column: 14, scope: !371)
!599 = !DILocation(line: 408, column: 16, scope: !371, atomGroup: 72, atomRank: 1)
!600 = !DILocation(line: 409, column: 14, scope: !371)
!601 = !DILocation(line: 409, column: 16, scope: !371, atomGroup: 73, atomRank: 1)
!602 = !DILocation(line: 410, column: 8, scope: !371)
!603 = !DILocation(line: 410, column: 14, scope: !371, atomGroup: 74, atomRank: 1)
!604 = !DILocation(line: 411, column: 12, scope: !371)
!605 = !DILocation(line: 411, column: 14, scope: !371, atomGroup: 75, atomRank: 1)
!606 = !DILocation(line: 412, column: 8, scope: !371)
!607 = !DILocation(line: 412, column: 14, scope: !371, atomGroup: 76, atomRank: 1)
!608 = !DILocation(line: 413, column: 12, scope: !371)
!609 = !DILocation(line: 413, column: 14, scope: !371, atomGroup: 77, atomRank: 1)
!610 = !DILocation(line: 414, column: 8, scope: !371)
!611 = !DILocation(line: 414, column: 14, scope: !371, atomGroup: 78, atomRank: 1)
!612 = !DILocation(line: 415, column: 12, scope: !371)
!613 = !DILocation(line: 415, column: 14, scope: !371, atomGroup: 79, atomRank: 1)
!614 = !DILocation(line: 416, column: 8, scope: !371)
!615 = !DILocation(line: 416, column: 14, scope: !371, atomGroup: 80, atomRank: 1)
!616 = !DILocation(line: 417, column: 12, scope: !371)
!617 = !DILocation(line: 417, column: 14, scope: !371, atomGroup: 81, atomRank: 1)
!618 = !DILocation(line: 418, column: 15, scope: !371, atomGroup: 82, atomRank: 2)
!619 = !DILocation(line: 418, column: 15, scope: !371, atomGroup: 82, atomRank: 1)
!620 = !DILocation(line: 419, column: 15, scope: !371, atomGroup: 83, atomRank: 2)
!621 = !DILocation(line: 419, column: 15, scope: !371, atomGroup: 83, atomRank: 1)
!622 = !DILocation(line: 420, column: 15, scope: !371, atomGroup: 84, atomRank: 2)
!623 = !DILocation(line: 420, column: 15, scope: !371, atomGroup: 84, atomRank: 1)
!624 = !DILocation(line: 421, column: 15, scope: !371, atomGroup: 85, atomRank: 2)
!625 = !DILocation(line: 421, column: 15, scope: !371, atomGroup: 85, atomRank: 1)
!626 = !DILocation(line: 422, column: 8, scope: !371)
!627 = !DILocation(line: 422, column: 13, scope: !371, atomGroup: 86, atomRank: 1)
!628 = !DILocation(line: 423, column: 12, scope: !629, atomGroup: 87, atomRank: 2)
!629 = distinct !DILexicalBlock(scope: !371, file: !6, line: 423, column: 9)
!630 = !DILocation(line: 423, column: 12, scope: !629, atomGroup: 87, atomRank: 1)
!631 = !DILocation(line: 424, column: 14, scope: !632)
!632 = distinct !DILexicalBlock(scope: !629, file: !6, line: 423, column: 17)
!633 = !DILocation(line: 425, column: 5, scope: !632)
!634 = !DILocation(line: 425, column: 19, scope: !635, atomGroup: 89, atomRank: 2)
!635 = distinct !DILexicalBlock(scope: !629, file: !6, line: 425, column: 16)
!636 = !DILocation(line: 0, scope: !635)
!637 = !DILocation(line: 425, column: 19, scope: !635, atomGroup: 89, atomRank: 1)
!638 = !DILocation(line: 426, column: 14, scope: !639)
!639 = distinct !DILexicalBlock(scope: !635, file: !6, line: 425, column: 30)
!640 = !DILocation(line: 427, column: 5, scope: !639)
!641 = !DILocation(line: 428, column: 14, scope: !642)
!642 = distinct !DILexicalBlock(scope: !635, file: !6, line: 427, column: 12)
!643 = !DILocation(line: 0, scope: !629)
!644 = !DILocation(line: 430, column: 8, scope: !371)
!645 = !DILocation(line: 430, column: 14, scope: !371)
!646 = !DILocation(line: 430, column: 19, scope: !371, atomGroup: 92, atomRank: 1)
!647 = !DILocation(line: 431, column: 13, scope: !371, atomGroup: 93, atomRank: 1)
!648 = !DILocation(line: 432, column: 1, scope: !371)
!649 = !DILocation(line: 432, column: 1, scope: !371, atomGroup: 94, atomRank: 1)
!650 = !DISubprogram(name: "Port_WideFactor", scope: !6, file: !6, line: 6, type: !651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!651 = !DISubroutineType(types: !652)
!652 = !{!43}
!653 = !DISubprogram(name: "Vec4_Set", scope: !6, file: !6, line: 87, type: !654, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!654 = !DISubroutineType(types: !655)
!655 = !{null, !374, !43, !43, !43, !43}
!656 = !DISubprogram(name: "Vu0Cur_ProjectPoint", scope: !6, file: !6, line: 107, type: !657, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!657 = !DISubroutineType(types: !658)
!658 = !{!13, !659, !374}
!659 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !394, size: 64)
!660 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !6, file: !6, line: 97, type: !661, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!661 = !DISubroutineType(types: !662)
!662 = !{null, !663}
!663 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !134, size: 64)
!664 = !DISubprogram(name: "Mtx_RotateZ", scope: !6, file: !6, line: 102, type: !665, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!665 = !DISubroutineType(types: !666)
!666 = !{null, !663, !663, !43}
!667 = !DISubprogram(name: "Mtx_MulVec4", scope: !6, file: !6, line: 98, type: !668, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!668 = !DISubroutineType(types: !669)
!669 = !{null, !374, !663, !374}
!670 = !DISubprogram(name: "Vec4_Mul", scope: !6, file: !6, line: 110, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!671 = !DISubroutineType(types: !672)
!672 = !{null, !374, !374, !374}
!673 = !DISubprogram(name: "Vec4_ToInt", scope: !6, file: !6, line: 111, type: !674, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!674 = !DISubroutineType(types: !675)
!675 = !{null, !659, !374}
!676 = !DILocation(line: 0, scope: !498)
!677 = !DILocation(line: 610, column: 11, scope: !507, atomGroup: 1, atomRank: 2)
!678 = !DILocation(line: 610, column: 11, scope: !507, atomGroup: 1, atomRank: 1)
!679 = !DILocation(line: 622, column: 1, scope: !498, atomGroup: 12, atomRank: 1)
!680 = distinct !DISubprogram(name: "EftPrim_DrawQuadDepth", scope: !6, file: !6, line: 443, type: !681, scopeLine: 444, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !683, keyInstructions: true)
!681 = !DISubroutineType(types: !682)
!682 = !{null, !374, !374, !13, !13, !27, !43, !43, !43, !43, !43, !43, !43}
!683 = !{!684, !685, !686, !687, !688, !689, !690, !691, !692, !693, !694, !695, !696, !706, !707, !708, !711, !712, !713, !714}
!684 = !DILocalVariable(name: "pos", arg: 1, scope: !680, file: !6, line: 443, type: !374)
!685 = !DILocalVariable(name: "color", arg: 2, scope: !680, file: !6, line: 443, type: !374)
!686 = !DILocalVariable(name: "arg2", arg: 3, scope: !680, file: !6, line: 443, type: !13)
!687 = !DILocalVariable(name: "arg3", arg: 4, scope: !680, file: !6, line: 443, type: !13)
!688 = !DILocalVariable(name: "tex0", arg: 5, scope: !680, file: !6, line: 443, type: !27)
!689 = !DILocalVariable(name: "w", arg: 6, scope: !680, file: !6, line: 443, type: !43)
!690 = !DILocalVariable(name: "h", arg: 7, scope: !680, file: !6, line: 443, type: !43)
!691 = !DILocalVariable(name: "u0", arg: 8, scope: !680, file: !6, line: 443, type: !43)
!692 = !DILocalVariable(name: "v0", arg: 9, scope: !680, file: !6, line: 443, type: !43)
!693 = !DILocalVariable(name: "u1", arg: 10, scope: !680, file: !6, line: 443, type: !43)
!694 = !DILocalVariable(name: "v1", arg: 11, scope: !680, file: !6, line: 444, type: !43)
!695 = !DILocalVariable(name: "rot", arg: 12, scope: !680, file: !6, line: 444, type: !43)
!696 = !DILocalVariable(name: "vert", scope: !680, file: !6, line: 445, type: !697)
!697 = !DICompositeType(tag: DW_TAG_array_type, baseType: !698, size: 3456, elements: !704)
!698 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBVert", file: !6, line: 439, baseType: !699)
!699 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBVert", file: !6, line: 435, size: 384, elements: !700)
!700 = !{!701, !702, !703}
!701 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !699, file: !6, line: 436, baseType: !113, size: 128)
!702 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !699, file: !6, line: 437, baseType: !113, size: 128, offset: 128)
!703 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !699, file: !6, line: 438, baseType: !113, size: 128, offset: 256)
!704 = !{!705}
!705 = !DISubrange(count: 9)
!706 = !DILocalVariable(name: "m", scope: !680, file: !6, line: 446, type: !134)
!707 = !DILocalVariable(name: "inv", scope: !680, file: !6, line: 447, type: !134)
!708 = !DILocalVariable(name: "corner", scope: !680, file: !6, line: 448, type: !709)
!709 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 512, elements: !710)
!710 = !{!140}
!711 = !DILocalVariable(name: "uv", scope: !680, file: !6, line: 449, type: !709)
!712 = !DILocalVariable(name: "scr", scope: !680, file: !6, line: 450, type: !394)
!713 = !DILocalVariable(name: "i", scope: !680, file: !6, line: 451, type: !13)
!714 = !DILocalVariable(name: "z", scope: !680, file: !6, line: 452, type: !13)
!715 = distinct !DIAssignID()
!716 = !DILocation(line: 0, scope: !680)
!717 = distinct !DIAssignID()
!718 = distinct !DIAssignID()
!719 = distinct !DIAssignID()
!720 = distinct !DIAssignID()
!721 = distinct !DIAssignID()
!722 = !DILocation(line: 445, column: 5, scope: !680)
!723 = !DILocation(line: 446, column: 5, scope: !680)
!724 = !DILocation(line: 447, column: 5, scope: !680)
!725 = !DILocation(line: 448, column: 5, scope: !680)
!726 = !DILocation(line: 449, column: 5, scope: !680)
!727 = !DILocation(line: 450, column: 5, scope: !680)
!728 = !DILocation(line: 454, column: 26, scope: !680)
!729 = !DILocation(line: 454, column: 30, scope: !680)
!730 = !DILocation(line: 454, column: 5, scope: !680)
!731 = !DILocation(line: 455, column: 15, scope: !680)
!732 = !DILocation(line: 455, column: 5, scope: !680)
!733 = !DILocation(line: 456, column: 15, scope: !680)
!734 = !DILocation(line: 456, column: 5, scope: !680)
!735 = !DILocation(line: 457, column: 15, scope: !680)
!736 = !DILocation(line: 457, column: 5, scope: !680)
!737 = !DILocation(line: 458, column: 5, scope: !680)
!738 = !DILocation(line: 459, column: 5, scope: !680)
!739 = !DILocation(line: 460, column: 26, scope: !680)
!740 = !DILocation(line: 460, column: 39, scope: !680)
!741 = !DILocation(line: 460, column: 25, scope: !680)
!742 = !DILocation(line: 460, column: 5, scope: !680)
!743 = !DILocation(line: 461, column: 33, scope: !680)
!744 = !DILocation(line: 461, column: 45, scope: !680, atomGroup: 3, atomRank: 1)
!745 = distinct !DIAssignID()
!746 = !DILocation(line: 461, column: 19, scope: !680)
!747 = !DILocation(line: 461, column: 31, scope: !680, atomGroup: 2, atomRank: 1)
!748 = distinct !DIAssignID()
!749 = !DILocation(line: 461, column: 5, scope: !680)
!750 = !DILocation(line: 461, column: 17, scope: !680, atomGroup: 1, atomRank: 1)
!751 = distinct !DIAssignID()
!752 = !DILocation(line: 462, column: 5, scope: !680)
!753 = !DILocation(line: 464, column: 9, scope: !754)
!754 = distinct !DILexicalBlock(scope: !755, file: !6, line: 463, column: 29)
!755 = distinct !DILexicalBlock(scope: !680, file: !6, line: 463, column: 5)
!756 = !DILocation(line: 465, column: 9, scope: !754)
!757 = !DILocation(line: 466, column: 19, scope: !754)
!758 = !DILocation(line: 466, column: 21, scope: !754, atomGroup: 7, atomRank: 1)
!759 = !DILocation(line: 466, column: 21, scope: !754, atomGroup: 138, atomRank: 1)
!760 = !DILocation(line: 466, column: 21, scope: !754, atomGroup: 142, atomRank: 1)
!761 = !DILocation(line: 466, column: 21, scope: !754, atomGroup: 146, atomRank: 1)
!762 = !DILocation(line: 468, column: 5, scope: !680)
!763 = !DILocation(line: 469, column: 13, scope: !680)
!764 = !DILocation(line: 470, column: 15, scope: !765, atomGroup: 11, atomRank: 2)
!765 = distinct !DILexicalBlock(scope: !680, file: !6, line: 470, column: 9)
!766 = !DILocation(line: 470, column: 15, scope: !765, atomGroup: 11, atomRank: 1)
!767 = !DILocation(line: 469, column: 15, scope: !680, atomGroup: 10, atomRank: 2)
!768 = !DILocation(line: 471, column: 9, scope: !769)
!769 = distinct !DILexicalBlock(scope: !765, file: !6, line: 470, column: 21)
!770 = !DILocation(line: 472, column: 19, scope: !769)
!771 = !DILocation(line: 472, column: 9, scope: !769)
!772 = !DILocation(line: 473, column: 19, scope: !769)
!773 = !DILocation(line: 473, column: 9, scope: !769)
!774 = !DILocation(line: 474, column: 19, scope: !769)
!775 = !DILocation(line: 474, column: 9, scope: !769)
!776 = !DILocation(line: 476, column: 13, scope: !777)
!777 = distinct !DILexicalBlock(scope: !778, file: !6, line: 475, column: 33)
!778 = distinct !DILexicalBlock(scope: !769, file: !6, line: 475, column: 9)
!779 = !DILocation(line: 477, column: 13, scope: !777)
!780 = !DILocation(line: 478, column: 13, scope: !777)
!781 = !DILocation(line: 479, column: 13, scope: !777)
!782 = !DILocation(line: 482, column: 1, scope: !680)
!783 = !DILocation(line: 482, column: 1, scope: !680, atomGroup: 17, atomRank: 1)
!784 = !DISubprogram(name: "Mtx_InverseRT", scope: !6, file: !6, line: 101, type: !785, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!785 = !DISubroutineType(types: !786)
!786 = !{null, !663, !663}
!787 = !DISubprogram(name: "Mtx_Mul", scope: !6, file: !6, line: 99, type: !788, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!788 = !DISubroutineType(types: !789)
!789 = !{null, !663, !663, !663}
!790 = !DISubprogram(name: "Vec3_Add", scope: !6, file: !6, line: 90, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!791 = !DISubprogram(name: "ClipVtx_Set", scope: !6, file: !6, line: 109, type: !792, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!792 = !DISubroutineType(types: !793)
!793 = !{null, !213, !374, !374, !374}
!794 = !DISubprogram(name: "EftGfx_DrawPolyFixedZ", scope: !6, file: !6, line: 116, type: !795, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!795 = !DISubroutineType(types: !796)
!796 = !{null, !213, !13, !13, !13, !13, !13, !27, !13}
!797 = distinct !DISubprogram(name: "EftPrim_DrawQuadDepthScaled", scope: !6, file: !6, line: 489, type: !798, scopeLine: 490, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !800, keyInstructions: true)
!798 = !DISubroutineType(types: !799)
!799 = !{null, !374, !374, !43, !43, !43, !43, !43, !43, !43, !13, !13, !27, !43}
!800 = !{!801, !802, !803, !804, !805, !806, !807, !808, !809, !810, !811, !812, !813, !814, !815, !816, !817, !818, !819, !820, !821}
!801 = !DILocalVariable(name: "pos", arg: 1, scope: !797, file: !6, line: 489, type: !374)
!802 = !DILocalVariable(name: "color", arg: 2, scope: !797, file: !6, line: 489, type: !374)
!803 = !DILocalVariable(name: "w", arg: 3, scope: !797, file: !6, line: 489, type: !43)
!804 = !DILocalVariable(name: "h", arg: 4, scope: !797, file: !6, line: 489, type: !43)
!805 = !DILocalVariable(name: "u0", arg: 5, scope: !797, file: !6, line: 489, type: !43)
!806 = !DILocalVariable(name: "v0", arg: 6, scope: !797, file: !6, line: 489, type: !43)
!807 = !DILocalVariable(name: "u1", arg: 7, scope: !797, file: !6, line: 489, type: !43)
!808 = !DILocalVariable(name: "v1", arg: 8, scope: !797, file: !6, line: 489, type: !43)
!809 = !DILocalVariable(name: "rot", arg: 9, scope: !797, file: !6, line: 489, type: !43)
!810 = !DILocalVariable(name: "arg2", arg: 10, scope: !797, file: !6, line: 490, type: !13)
!811 = !DILocalVariable(name: "arg3", arg: 11, scope: !797, file: !6, line: 490, type: !13)
!812 = !DILocalVariable(name: "tex0", arg: 12, scope: !797, file: !6, line: 490, type: !27)
!813 = !DILocalVariable(name: "zScale", arg: 13, scope: !797, file: !6, line: 490, type: !43)
!814 = !DILocalVariable(name: "vert", scope: !797, file: !6, line: 491, type: !697)
!815 = !DILocalVariable(name: "m", scope: !797, file: !6, line: 492, type: !134)
!816 = !DILocalVariable(name: "inv", scope: !797, file: !6, line: 493, type: !134)
!817 = !DILocalVariable(name: "corner", scope: !797, file: !6, line: 494, type: !709)
!818 = !DILocalVariable(name: "uv", scope: !797, file: !6, line: 495, type: !709)
!819 = !DILocalVariable(name: "scr", scope: !797, file: !6, line: 496, type: !394)
!820 = !DILocalVariable(name: "i", scope: !797, file: !6, line: 497, type: !13)
!821 = !DILocalVariable(name: "z", scope: !797, file: !6, line: 498, type: !13)
!822 = distinct !DIAssignID()
!823 = !DILocation(line: 0, scope: !797)
!824 = distinct !DIAssignID()
!825 = distinct !DIAssignID()
!826 = distinct !DIAssignID()
!827 = distinct !DIAssignID()
!828 = distinct !DIAssignID()
!829 = !DILocation(line: 491, column: 5, scope: !797)
!830 = !DILocation(line: 492, column: 5, scope: !797)
!831 = !DILocation(line: 493, column: 5, scope: !797)
!832 = !DILocation(line: 494, column: 5, scope: !797)
!833 = !DILocation(line: 495, column: 5, scope: !797)
!834 = !DILocation(line: 496, column: 5, scope: !797)
!835 = !DILocation(line: 500, column: 26, scope: !797)
!836 = !DILocation(line: 500, column: 30, scope: !797)
!837 = !DILocation(line: 500, column: 5, scope: !797)
!838 = !DILocation(line: 501, column: 15, scope: !797)
!839 = !DILocation(line: 501, column: 5, scope: !797)
!840 = !DILocation(line: 502, column: 15, scope: !797)
!841 = !DILocation(line: 502, column: 5, scope: !797)
!842 = !DILocation(line: 503, column: 15, scope: !797)
!843 = !DILocation(line: 503, column: 5, scope: !797)
!844 = !DILocation(line: 504, column: 5, scope: !797)
!845 = !DILocation(line: 505, column: 5, scope: !797)
!846 = !DILocation(line: 506, column: 26, scope: !797)
!847 = !DILocation(line: 506, column: 39, scope: !797)
!848 = !DILocation(line: 506, column: 25, scope: !797)
!849 = !DILocation(line: 506, column: 5, scope: !797)
!850 = !DILocation(line: 507, column: 33, scope: !797)
!851 = !DILocation(line: 507, column: 45, scope: !797, atomGroup: 3, atomRank: 1)
!852 = distinct !DIAssignID()
!853 = !DILocation(line: 507, column: 19, scope: !797)
!854 = !DILocation(line: 507, column: 31, scope: !797, atomGroup: 2, atomRank: 1)
!855 = distinct !DIAssignID()
!856 = !DILocation(line: 507, column: 5, scope: !797)
!857 = !DILocation(line: 507, column: 17, scope: !797, atomGroup: 1, atomRank: 1)
!858 = distinct !DIAssignID()
!859 = !DILocation(line: 508, column: 5, scope: !797)
!860 = !DILocation(line: 510, column: 9, scope: !861)
!861 = distinct !DILexicalBlock(scope: !862, file: !6, line: 509, column: 29)
!862 = distinct !DILexicalBlock(scope: !797, file: !6, line: 509, column: 5)
!863 = !DILocation(line: 511, column: 9, scope: !861)
!864 = !DILocation(line: 512, column: 19, scope: !861)
!865 = !DILocation(line: 512, column: 21, scope: !861, atomGroup: 7, atomRank: 1)
!866 = !DILocation(line: 512, column: 21, scope: !861, atomGroup: 156, atomRank: 1)
!867 = !DILocation(line: 512, column: 21, scope: !861, atomGroup: 160, atomRank: 1)
!868 = !DILocation(line: 512, column: 21, scope: !861, atomGroup: 164, atomRank: 1)
!869 = !DILocation(line: 514, column: 5, scope: !797)
!870 = !DILocation(line: 515, column: 13, scope: !797)
!871 = !DILocation(line: 516, column: 15, scope: !872, atomGroup: 11, atomRank: 2)
!872 = distinct !DILexicalBlock(scope: !797, file: !6, line: 516, column: 9)
!873 = !DILocation(line: 516, column: 15, scope: !872, atomGroup: 11, atomRank: 1)
!874 = !DILocation(line: 515, column: 15, scope: !797, atomGroup: 10, atomRank: 2)
!875 = !DILocation(line: 517, column: 9, scope: !876)
!876 = distinct !DILexicalBlock(scope: !872, file: !6, line: 516, column: 21)
!877 = !DILocation(line: 518, column: 19, scope: !876)
!878 = !DILocation(line: 518, column: 9, scope: !876)
!879 = !DILocation(line: 519, column: 19, scope: !876)
!880 = !DILocation(line: 519, column: 9, scope: !876)
!881 = !DILocation(line: 520, column: 19, scope: !876)
!882 = !DILocation(line: 520, column: 9, scope: !876)
!883 = !DILocation(line: 522, column: 13, scope: !884)
!884 = distinct !DILexicalBlock(scope: !885, file: !6, line: 521, column: 33)
!885 = distinct !DILexicalBlock(scope: !876, file: !6, line: 521, column: 9)
!886 = !DILocation(line: 523, column: 13, scope: !884)
!887 = !DILocation(line: 524, column: 13, scope: !884)
!888 = !DILocation(line: 525, column: 13, scope: !884)
!889 = !DILocation(line: 528, column: 1, scope: !797)
!890 = !DILocation(line: 528, column: 1, scope: !797, atomGroup: 17, atomRank: 1)
!891 = distinct !DISubprogram(name: "EftPrim_DrawTriangle", scope: !6, file: !6, line: 533, type: !892, scopeLine: 534, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !894, keyInstructions: true)
!892 = !DISubroutineType(types: !893)
!893 = !{null, !659, !659, !659, !374, !374, !374, !374, !374, !374, !13, !13, !13, !13, !27}
!894 = !{!895, !896, !897, !898, !899, !900, !901, !902, !903, !904, !905, !906, !907, !908, !909, !910, !911, !912, !913}
!895 = !DILocalVariable(name: "v0", arg: 1, scope: !891, file: !6, line: 533, type: !659)
!896 = !DILocalVariable(name: "v1", arg: 2, scope: !891, file: !6, line: 533, type: !659)
!897 = !DILocalVariable(name: "v2", arg: 3, scope: !891, file: !6, line: 533, type: !659)
!898 = !DILocalVariable(name: "c0", arg: 4, scope: !891, file: !6, line: 533, type: !374)
!899 = !DILocalVariable(name: "c1", arg: 5, scope: !891, file: !6, line: 533, type: !374)
!900 = !DILocalVariable(name: "c2", arg: 6, scope: !891, file: !6, line: 533, type: !374)
!901 = !DILocalVariable(name: "uv0", arg: 7, scope: !891, file: !6, line: 533, type: !374)
!902 = !DILocalVariable(name: "uv1", arg: 8, scope: !891, file: !6, line: 533, type: !374)
!903 = !DILocalVariable(name: "uv2", arg: 9, scope: !891, file: !6, line: 534, type: !374)
!904 = !DILocalVariable(name: "unk1", arg: 10, scope: !891, file: !6, line: 534, type: !13)
!905 = !DILocalVariable(name: "unk2", arg: 11, scope: !891, file: !6, line: 534, type: !13)
!906 = !DILocalVariable(name: "layer", arg: 12, scope: !891, file: !6, line: 534, type: !13)
!907 = !DILocalVariable(name: "z", arg: 13, scope: !891, file: !6, line: 534, type: !13)
!908 = !DILocalVariable(name: "tex0", arg: 14, scope: !891, file: !6, line: 534, type: !27)
!909 = !DILocalVariable(name: "abe", scope: !891, file: !6, line: 535, type: !13)
!910 = !DILocalVariable(name: "ctx", scope: !891, file: !6, line: 536, type: !13)
!911 = !DILocalVariable(name: "l", scope: !891, file: !6, line: 537, type: !13)
!912 = !DILocalVariable(name: "p", scope: !891, file: !6, line: 538, type: !82)
!913 = !DILocalVariable(name: "e", scope: !891, file: !6, line: 539, type: !423)
!914 = !DILocation(line: 0, scope: !891)
!915 = !DILocation(line: 541, column: 13, scope: !916)
!916 = distinct !DILexicalBlock(scope: !891, file: !6, line: 541, column: 9)
!917 = !DILocation(line: 541, column: 15, scope: !916, atomGroup: 2, atomRank: 2)
!918 = !DILocation(line: 541, column: 32, scope: !916, atomGroup: 2, atomRank: 1)
!919 = !DILocation(line: 541, column: 39, scope: !916)
!920 = !DILocation(line: 541, column: 41, scope: !916, atomGroup: 3, atomRank: 2)
!921 = !DILocation(line: 541, column: 58, scope: !916, atomGroup: 3, atomRank: 1)
!922 = !DILocation(line: 541, column: 65, scope: !916)
!923 = !DILocation(line: 541, column: 67, scope: !916, atomGroup: 4, atomRank: 2)
!924 = !DILocation(line: 541, column: 58, scope: !916, atomGroup: 4, atomRank: 1)
!925 = !DILocation(line: 544, column: 15, scope: !926, atomGroup: 6, atomRank: 2)
!926 = distinct !DILexicalBlock(scope: !891, file: !6, line: 544, column: 9)
!927 = !DILocation(line: 544, column: 15, scope: !926, atomGroup: 6, atomRank: 1)
!928 = !DILocation(line: 548, column: 17, scope: !891, atomGroup: 9, atomRank: 3)
!929 = !DILocation(line: 549, column: 39, scope: !891, atomGroup: 10, atomRank: 2)
!930 = !DILocation(line: 550, column: 40, scope: !891, atomGroup: 11, atomRank: 2)
!931 = !DILocation(line: 550, column: 12, scope: !891, atomGroup: 11, atomRank: 1)
!932 = !DILocation(line: 551, column: 31, scope: !891)
!933 = !DILocation(line: 551, column: 49, scope: !891, atomGroup: 12, atomRank: 2)
!934 = !DILocation(line: 551, column: 8, scope: !891)
!935 = !DILocation(line: 551, column: 13, scope: !891, atomGroup: 12, atomRank: 1)
!936 = !DILocation(line: 552, column: 15, scope: !891, atomGroup: 13, atomRank: 1)
!937 = !DILocation(line: 553, column: 8, scope: !891)
!938 = !DILocation(line: 553, column: 13, scope: !891, atomGroup: 14, atomRank: 1)
!939 = !DILocation(line: 554, column: 8, scope: !891)
!940 = !DILocation(line: 554, column: 13, scope: !891, atomGroup: 15, atomRank: 1)
!941 = !DILocation(line: 555, column: 8, scope: !891)
!942 = !DILocation(line: 555, column: 15, scope: !891, atomGroup: 16, atomRank: 1)
!943 = !DILocation(line: 556, column: 30, scope: !891, atomGroup: 17, atomRank: 2)
!944 = !DILocation(line: 556, column: 8, scope: !891)
!945 = !DILocation(line: 556, column: 13, scope: !891, atomGroup: 17, atomRank: 1)
!946 = !DILocation(line: 557, column: 8, scope: !891)
!947 = !DILocation(line: 557, column: 13, scope: !891, atomGroup: 18, atomRank: 1)
!948 = !DILocation(line: 558, column: 8, scope: !891)
!949 = !DILocation(line: 558, column: 12, scope: !891, atomGroup: 19, atomRank: 1)
!950 = !DILocation(line: 559, column: 23, scope: !891, atomGroup: 20, atomRank: 3)
!951 = !DILocation(line: 559, column: 19, scope: !891, atomGroup: 20, atomRank: 2)
!952 = !DILocation(line: 559, column: 8, scope: !891)
!953 = !DILocation(line: 559, column: 17, scope: !891, atomGroup: 20, atomRank: 1)
!954 = !DILocation(line: 560, column: 23, scope: !891)
!955 = !DILocation(line: 560, column: 23, scope: !891, atomGroup: 21, atomRank: 3)
!956 = !DILocation(line: 560, column: 19, scope: !891, atomGroup: 21, atomRank: 2)
!957 = !DILocation(line: 560, column: 15, scope: !891)
!958 = !DILocation(line: 560, column: 17, scope: !891, atomGroup: 21, atomRank: 1)
!959 = !DILocation(line: 561, column: 23, scope: !891)
!960 = !DILocation(line: 561, column: 23, scope: !891, atomGroup: 22, atomRank: 3)
!961 = !DILocation(line: 561, column: 19, scope: !891, atomGroup: 22, atomRank: 2)
!962 = !DILocation(line: 561, column: 15, scope: !891)
!963 = !DILocation(line: 561, column: 17, scope: !891, atomGroup: 22, atomRank: 1)
!964 = !DILocation(line: 562, column: 23, scope: !891, atomGroup: 23, atomRank: 3)
!965 = !DILocation(line: 562, column: 19, scope: !891, atomGroup: 23, atomRank: 2)
!966 = !DILocation(line: 562, column: 15, scope: !891)
!967 = !DILocation(line: 562, column: 17, scope: !891, atomGroup: 23, atomRank: 1)
!968 = !DILocation(line: 563, column: 24, scope: !891)
!969 = !DILocation(line: 563, column: 24, scope: !891, atomGroup: 24, atomRank: 2)
!970 = !DILocation(line: 563, column: 15, scope: !891)
!971 = !DILocation(line: 563, column: 17, scope: !891, atomGroup: 24, atomRank: 1)
!972 = !DILocation(line: 564, column: 23, scope: !891, atomGroup: 25, atomRank: 3)
!973 = !DILocation(line: 564, column: 19, scope: !891, atomGroup: 25, atomRank: 2)
!974 = !DILocation(line: 564, column: 8, scope: !891)
!975 = !DILocation(line: 564, column: 17, scope: !891, atomGroup: 25, atomRank: 1)
!976 = !DILocation(line: 565, column: 23, scope: !891)
!977 = !DILocation(line: 565, column: 23, scope: !891, atomGroup: 26, atomRank: 3)
!978 = !DILocation(line: 565, column: 19, scope: !891, atomGroup: 26, atomRank: 2)
!979 = !DILocation(line: 565, column: 15, scope: !891)
!980 = !DILocation(line: 565, column: 17, scope: !891, atomGroup: 26, atomRank: 1)
!981 = !DILocation(line: 566, column: 23, scope: !891)
!982 = !DILocation(line: 566, column: 23, scope: !891, atomGroup: 27, atomRank: 3)
!983 = !DILocation(line: 566, column: 19, scope: !891, atomGroup: 27, atomRank: 2)
!984 = !DILocation(line: 566, column: 15, scope: !891)
!985 = !DILocation(line: 566, column: 17, scope: !891, atomGroup: 27, atomRank: 1)
!986 = !DILocation(line: 567, column: 23, scope: !891)
!987 = !DILocation(line: 567, column: 23, scope: !891, atomGroup: 28, atomRank: 3)
!988 = !DILocation(line: 567, column: 19, scope: !891, atomGroup: 28, atomRank: 2)
!989 = !DILocation(line: 567, column: 15, scope: !891)
!990 = !DILocation(line: 567, column: 17, scope: !891, atomGroup: 28, atomRank: 1)
!991 = !DILocation(line: 568, column: 24, scope: !891)
!992 = !DILocation(line: 568, column: 24, scope: !891, atomGroup: 29, atomRank: 2)
!993 = !DILocation(line: 568, column: 15, scope: !891)
!994 = !DILocation(line: 568, column: 17, scope: !891, atomGroup: 29, atomRank: 1)
!995 = !DILocation(line: 569, column: 23, scope: !891, atomGroup: 30, atomRank: 3)
!996 = !DILocation(line: 569, column: 19, scope: !891, atomGroup: 30, atomRank: 2)
!997 = !DILocation(line: 569, column: 8, scope: !891)
!998 = !DILocation(line: 569, column: 17, scope: !891, atomGroup: 30, atomRank: 1)
!999 = !DILocation(line: 570, column: 23, scope: !891)
!1000 = !DILocation(line: 570, column: 23, scope: !891, atomGroup: 31, atomRank: 3)
!1001 = !DILocation(line: 570, column: 19, scope: !891, atomGroup: 31, atomRank: 2)
!1002 = !DILocation(line: 570, column: 15, scope: !891)
!1003 = !DILocation(line: 570, column: 17, scope: !891, atomGroup: 31, atomRank: 1)
!1004 = !DILocation(line: 571, column: 23, scope: !891)
!1005 = !DILocation(line: 571, column: 23, scope: !891, atomGroup: 32, atomRank: 3)
!1006 = !DILocation(line: 571, column: 19, scope: !891, atomGroup: 32, atomRank: 2)
!1007 = !DILocation(line: 571, column: 15, scope: !891)
!1008 = !DILocation(line: 571, column: 17, scope: !891, atomGroup: 32, atomRank: 1)
!1009 = !DILocation(line: 572, column: 23, scope: !891)
!1010 = !DILocation(line: 572, column: 23, scope: !891, atomGroup: 33, atomRank: 3)
!1011 = !DILocation(line: 572, column: 19, scope: !891, atomGroup: 33, atomRank: 2)
!1012 = !DILocation(line: 572, column: 15, scope: !891)
!1013 = !DILocation(line: 572, column: 17, scope: !891, atomGroup: 33, atomRank: 1)
!1014 = !DILocation(line: 574, column: 11, scope: !1015, atomGroup: 35, atomRank: 1)
!1015 = distinct !DILexicalBlock(scope: !891, file: !6, line: 574, column: 9)
!1016 = !DILocation(line: 577, column: 24, scope: !891)
!1017 = !DILocation(line: 577, column: 24, scope: !891, atomGroup: 37, atomRank: 2)
!1018 = !DILocation(line: 577, column: 15, scope: !891)
!1019 = !DILocation(line: 577, column: 17, scope: !891, atomGroup: 37, atomRank: 1)
!1020 = !DILocation(line: 578, column: 8, scope: !891)
!1021 = !DILocation(line: 578, column: 13, scope: !891, atomGroup: 38, atomRank: 1)
!1022 = !DILocation(line: 579, column: 21, scope: !891, atomGroup: 39, atomRank: 2)
!1023 = !DILocation(line: 579, column: 8, scope: !891)
!1024 = !DILocation(line: 579, column: 14, scope: !891, atomGroup: 39, atomRank: 1)
!1025 = !DILocation(line: 580, column: 21, scope: !891)
!1026 = !DILocation(line: 580, column: 21, scope: !891, atomGroup: 40, atomRank: 2)
!1027 = !DILocation(line: 580, column: 12, scope: !891)
!1028 = !DILocation(line: 580, column: 14, scope: !891, atomGroup: 40, atomRank: 1)
!1029 = !DILocation(line: 581, column: 21, scope: !891, atomGroup: 41, atomRank: 2)
!1030 = !DILocation(line: 581, column: 8, scope: !891)
!1031 = !DILocation(line: 581, column: 14, scope: !891, atomGroup: 41, atomRank: 1)
!1032 = !DILocation(line: 582, column: 21, scope: !891)
!1033 = !DILocation(line: 582, column: 21, scope: !891, atomGroup: 42, atomRank: 2)
!1034 = !DILocation(line: 582, column: 12, scope: !891)
!1035 = !DILocation(line: 582, column: 14, scope: !891, atomGroup: 42, atomRank: 1)
!1036 = !DILocation(line: 583, column: 21, scope: !891, atomGroup: 43, atomRank: 2)
!1037 = !DILocation(line: 583, column: 8, scope: !891)
!1038 = !DILocation(line: 583, column: 14, scope: !891, atomGroup: 43, atomRank: 1)
!1039 = !DILocation(line: 584, column: 21, scope: !891)
!1040 = !DILocation(line: 584, column: 21, scope: !891, atomGroup: 44, atomRank: 2)
!1041 = !DILocation(line: 584, column: 12, scope: !891)
!1042 = !DILocation(line: 584, column: 14, scope: !891, atomGroup: 44, atomRank: 1)
!1043 = !DILocation(line: 585, column: 21, scope: !891)
!1044 = !DILocation(line: 585, column: 8, scope: !891)
!1045 = !DILocation(line: 585, column: 15, scope: !891)
!1046 = !DILocation(line: 585, column: 15, scope: !891, atomGroup: 45, atomRank: 2)
!1047 = !DILocation(line: 585, column: 15, scope: !891, atomGroup: 45, atomRank: 1)
!1048 = !DILocation(line: 586, column: 21, scope: !891)
!1049 = !DILocation(line: 586, column: 15, scope: !891)
!1050 = !DILocation(line: 586, column: 15, scope: !891, atomGroup: 46, atomRank: 2)
!1051 = !DILocation(line: 586, column: 15, scope: !891, atomGroup: 46, atomRank: 1)
!1052 = !DILocation(line: 587, column: 21, scope: !891)
!1053 = !DILocation(line: 587, column: 15, scope: !891)
!1054 = !DILocation(line: 587, column: 15, scope: !891, atomGroup: 47, atomRank: 2)
!1055 = !DILocation(line: 588, column: 15, scope: !891, atomGroup: 48, atomRank: 2)
!1056 = !DILocation(line: 588, column: 15, scope: !891, atomGroup: 48, atomRank: 1)
!1057 = !DILocation(line: 589, column: 21, scope: !891)
!1058 = !DILocation(line: 589, column: 8, scope: !891)
!1059 = !DILocation(line: 589, column: 15, scope: !891)
!1060 = !DILocation(line: 589, column: 15, scope: !891, atomGroup: 49, atomRank: 2)
!1061 = !DILocation(line: 589, column: 15, scope: !891, atomGroup: 49, atomRank: 1)
!1062 = !DILocation(line: 590, column: 21, scope: !891)
!1063 = !DILocation(line: 590, column: 15, scope: !891)
!1064 = !DILocation(line: 590, column: 15, scope: !891, atomGroup: 50, atomRank: 2)
!1065 = !DILocation(line: 590, column: 15, scope: !891, atomGroup: 50, atomRank: 1)
!1066 = !DILocation(line: 591, column: 21, scope: !891)
!1067 = !DILocation(line: 591, column: 15, scope: !891)
!1068 = !DILocation(line: 591, column: 15, scope: !891, atomGroup: 51, atomRank: 2)
!1069 = !DILocation(line: 592, column: 15, scope: !891, atomGroup: 52, atomRank: 2)
!1070 = !DILocation(line: 592, column: 15, scope: !891, atomGroup: 52, atomRank: 1)
!1071 = !DILocation(line: 593, column: 21, scope: !891)
!1072 = !DILocation(line: 593, column: 8, scope: !891)
!1073 = !DILocation(line: 593, column: 15, scope: !891)
!1074 = !DILocation(line: 593, column: 15, scope: !891, atomGroup: 53, atomRank: 2)
!1075 = !DILocation(line: 593, column: 15, scope: !891, atomGroup: 53, atomRank: 1)
!1076 = !DILocation(line: 594, column: 21, scope: !891)
!1077 = !DILocation(line: 594, column: 15, scope: !891)
!1078 = !DILocation(line: 594, column: 15, scope: !891, atomGroup: 54, atomRank: 2)
!1079 = !DILocation(line: 594, column: 15, scope: !891, atomGroup: 54, atomRank: 1)
!1080 = !DILocation(line: 595, column: 21, scope: !891)
!1081 = !DILocation(line: 595, column: 15, scope: !891)
!1082 = !DILocation(line: 595, column: 15, scope: !891, atomGroup: 55, atomRank: 2)
!1083 = !DILocation(line: 596, column: 15, scope: !891, atomGroup: 56, atomRank: 2)
!1084 = !DILocation(line: 596, column: 15, scope: !891, atomGroup: 56, atomRank: 1)
!1085 = !DILocation(line: 597, column: 11, scope: !1086, atomGroup: 57, atomRank: 2)
!1086 = distinct !DILexicalBlock(scope: !891, file: !6, line: 597, column: 9)
!1087 = !DILocation(line: 597, column: 11, scope: !1086, atomGroup: 57, atomRank: 1)
!1088 = !DILocation(line: 598, column: 14, scope: !1089)
!1089 = distinct !DILexicalBlock(scope: !1086, file: !6, line: 597, column: 16)
!1090 = !DILocation(line: 599, column: 5, scope: !1089)
!1091 = !DILocation(line: 599, column: 18, scope: !1092, atomGroup: 59, atomRank: 2)
!1092 = distinct !DILexicalBlock(scope: !1086, file: !6, line: 599, column: 16)
!1093 = !DILocation(line: 0, scope: !1092)
!1094 = !DILocation(line: 599, column: 18, scope: !1092, atomGroup: 59, atomRank: 1)
!1095 = !DILocation(line: 600, column: 14, scope: !1096)
!1096 = distinct !DILexicalBlock(scope: !1092, file: !6, line: 599, column: 29)
!1097 = !DILocation(line: 601, column: 5, scope: !1096)
!1098 = !DILocation(line: 602, column: 14, scope: !1099)
!1099 = distinct !DILexicalBlock(scope: !1092, file: !6, line: 601, column: 12)
!1100 = !DILocation(line: 0, scope: !1086)
!1101 = !DILocation(line: 604, column: 8, scope: !891)
!1102 = !DILocation(line: 604, column: 14, scope: !891)
!1103 = !DILocation(line: 604, column: 19, scope: !891, atomGroup: 62, atomRank: 1)
!1104 = !DILocation(line: 605, column: 13, scope: !891, atomGroup: 63, atomRank: 1)
!1105 = !DILocation(line: 606, column: 1, scope: !891)
!1106 = !DILocation(line: 606, column: 1, scope: !891, atomGroup: 64, atomRank: 1)
!1107 = distinct !DISubprogram(name: "EftBubble_StartBurst", scope: !6, file: !6, line: 625, type: !1108, scopeLine: 625, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1110, keyInstructions: true)
!1108 = !DISubroutineType(types: !1109)
!1109 = !{!13, !13}
!1110 = !{!1111, !1112, !1121}
!1111 = !DILocalVariable(name: "objId", arg: 1, scope: !1107, file: !6, line: 625, type: !13)
!1112 = !DILocalVariable(name: "chr", scope: !1107, file: !6, line: 626, type: !1113)
!1113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1114, size: 32)
!1114 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBubbleChr", file: !107, line: 90, baseType: !1115)
!1115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBubbleChr", file: !107, line: 85, size: 128, elements: !1116)
!1116 = !{!1117, !1118, !1119, !1120}
!1117 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1115, file: !107, line: 86, baseType: !13, size: 32)
!1118 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !1115, file: !107, line: 87, baseType: !13, size: 32, offset: 32)
!1119 = !DIDerivedType(tag: DW_TAG_member, name: "burst", scope: !1115, file: !107, line: 88, baseType: !43, size: 32, offset: 64)
!1120 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1115, file: !107, line: 89, baseType: !37, size: 8, offset: 96)
!1121 = !DILocalVariable(name: "n", scope: !1107, file: !6, line: 627, type: !43)
!1122 = !DILocation(line: 0, scope: !1107)
!1123 = !DILocation(line: 629, column: 9, scope: !1124)
!1124 = distinct !DILexicalBlock(scope: !1107, file: !6, line: 629, column: 9)
!1125 = !DILocation(line: 629, column: 20, scope: !1124, atomGroup: 1, atomRank: 2)
!1126 = !DILocation(line: 629, column: 20, scope: !1124, atomGroup: 1, atomRank: 1)
!1127 = !DILocation(line: 632, column: 24, scope: !1107)
!1128 = !DILocation(line: 632, column: 12, scope: !1107, atomGroup: 3, atomRank: 2)
!1129 = !DILocation(line: 633, column: 55, scope: !1130)
!1130 = distinct !DILexicalBlock(scope: !1107, file: !6, line: 633, column: 9)
!1131 = !DILocation(line: 633, column: 63, scope: !1130)
!1132 = !DILocation(line: 633, column: 9, scope: !1130, atomGroup: 4, atomRank: 2)
!1133 = !DILocation(line: 633, column: 9, scope: !1130, atomGroup: 4, atomRank: 1)
!1134 = !DILocation(line: 636, column: 9, scope: !1107)
!1135 = !DILocation(line: 636, column: 36, scope: !1107, atomGroup: 6, atomRank: 2)
!1136 = !DILocation(line: 637, column: 16, scope: !1107, atomGroup: 7, atomRank: 1)
!1137 = !DILocation(line: 638, column: 11, scope: !1138, atomGroup: 8, atomRank: 2)
!1138 = distinct !DILexicalBlock(scope: !1107, file: !6, line: 638, column: 9)
!1139 = !DILocation(line: 638, column: 11, scope: !1138, atomGroup: 8, atomRank: 1)
!1140 = !DILocation(line: 639, column: 14, scope: !1141)
!1141 = distinct !DILexicalBlock(scope: !1138, file: !6, line: 638, column: 28)
!1142 = !DILocation(line: 639, column: 20, scope: !1141, atomGroup: 9, atomRank: 1)
!1143 = !DILocation(line: 640, column: 5, scope: !1141)
!1144 = !DILocation(line: 640, column: 18, scope: !1145, atomGroup: 10, atomRank: 2)
!1145 = distinct !DILexicalBlock(scope: !1138, file: !6, line: 640, column: 16)
!1146 = !DILocation(line: 0, scope: !1145)
!1147 = !DILocation(line: 640, column: 18, scope: !1145, atomGroup: 10, atomRank: 1)
!1148 = !DILocation(line: 641, column: 20, scope: !1149, atomGroup: 11, atomRank: 1)
!1149 = distinct !DILexicalBlock(scope: !1145, file: !6, line: 640, column: 35)
!1150 = !DILocation(line: 642, column: 5, scope: !1149)
!1151 = !DILocation(line: 643, column: 20, scope: !1152, atomGroup: 12, atomRank: 1)
!1152 = distinct !DILexicalBlock(scope: !1145, file: !6, line: 642, column: 12)
!1153 = !DILocation(line: 645, column: 10, scope: !1107)
!1154 = !DILocation(line: 645, column: 15, scope: !1107, atomGroup: 13, atomRank: 1)
!1155 = !DILocation(line: 646, column: 68, scope: !1107)
!1156 = !DILocation(line: 646, column: 68, scope: !1107, atomGroup: 14, atomRank: 2)
!1157 = !DILocation(line: 646, column: 68, scope: !1107, atomGroup: 14, atomRank: 1)
!1158 = !DILocation(line: 647, column: 5, scope: !1107, atomGroup: 15, atomRank: 1)
!1159 = !DILocation(line: 648, column: 1, scope: !1107, atomGroup: 16, atomRank: 1)
!1160 = !DISubprogram(name: "BtlCharApi_GetSpeed", scope: !6, file: !6, line: 161, type: !1161, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1161 = !DISubroutineType(types: !1162)
!1162 = !{!43, !13}
!1163 = distinct !DISubprogram(name: "EftBubble_OnBlastRecord", scope: !6, file: !6, line: 651, type: !1164, scopeLine: 651, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1166, keyInstructions: true)
!1164 = !DISubroutineType(types: !1165)
!1165 = !{null, !213}
!1166 = !{!1167}
!1167 = !DILocalVariable(name: "rec", arg: 1, scope: !1163, file: !6, line: 651, type: !213)
!1168 = !DILocation(line: 0, scope: !1163)
!1169 = !DILocation(line: 652, column: 1, scope: !1163, atomGroup: 1, atomRank: 1)
!1170 = distinct !DISubprogram(name: "EftBubble_Init", scope: !6, file: !6, line: 663, type: !1171, scopeLine: 663, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1186, keyInstructions: true)
!1171 = !DISubroutineType(types: !1172)
!1172 = !{null, !1173}
!1173 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1174, size: 64)
!1174 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBTask", file: !107, line: 48, baseType: !1175)
!1175 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBTask", file: !107, line: 40, size: 512, elements: !1176)
!1176 = !{!1177, !1178, !1179, !1181, !1183, !1184, !1185}
!1177 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !1175, file: !107, line: 41, baseType: !37, size: 8)
!1178 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !1175, file: !107, line: 42, baseType: !37, size: 8, offset: 8)
!1179 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !1175, file: !107, line: 43, baseType: !1180, size: 304, offset: 16)
!1180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 304, elements: !258)
!1181 = !DIDerivedType(tag: DW_TAG_member, name: "cls", scope: !1175, file: !107, line: 44, baseType: !1182, size: 32, offset: 320)
!1182 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !210, size: 32)
!1183 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !1175, file: !107, line: 45, baseType: !360, size: 96, offset: 352)
!1184 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !1175, file: !107, line: 46, baseType: !210, size: 32, offset: 448)
!1185 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !1175, file: !107, line: 47, baseType: !13, size: 32, offset: 480)
!1186 = !{!1187, !1188, !1189, !1193, !1194, !1198, !1199, !1203, !1204, !1209}
!1187 = !DILocalVariable(name: "task", arg: 1, scope: !1170, file: !6, line: 663, type: !1173)
!1188 = !DILocalVariable(name: "stage", scope: !1170, file: !6, line: 664, type: !169)
!1189 = !DILocalVariable(name: "__r2l6", scope: !1190, file: !6, line: 667, type: !28)
!1190 = distinct !DILexicalBlock(scope: !1191, file: !6, line: 667, column: 23)
!1191 = distinct !DILexicalBlock(scope: !1192, file: !6, line: 666, column: 26)
!1192 = distinct !DILexicalBlock(scope: !1170, file: !6, line: 666, column: 9)
!1193 = !DILocalVariable(name: "__r2l7", scope: !1190, file: !6, line: 667, type: !13)
!1194 = !DILocalVariable(name: "__r2l8", scope: !1195, file: !6, line: 671, type: !28)
!1195 = distinct !DILexicalBlock(scope: !1196, file: !6, line: 671, column: 28)
!1196 = distinct !DILexicalBlock(scope: !1197, file: !6, line: 670, column: 31)
!1197 = distinct !DILexicalBlock(scope: !1170, file: !6, line: 670, column: 9)
!1198 = !DILocalVariable(name: "__r2l9", scope: !1195, file: !6, line: 671, type: !13)
!1199 = !DILocalVariable(name: "__r2l10", scope: !1200, file: !6, line: 675, type: !28)
!1200 = distinct !DILexicalBlock(scope: !1201, file: !6, line: 675, column: 29)
!1201 = distinct !DILexicalBlock(scope: !1202, file: !6, line: 674, column: 32)
!1202 = distinct !DILexicalBlock(scope: !1170, file: !6, line: 674, column: 9)
!1203 = !DILocalVariable(name: "__r2l11", scope: !1200, file: !6, line: 675, type: !13)
!1204 = !DILocalVariable(name: "__r2l12", scope: !1205, file: !6, line: 680, type: !1208)
!1205 = distinct !DILexicalBlock(scope: !1206, file: !6, line: 680, column: 10)
!1206 = distinct !DILexicalBlock(scope: !1207, file: !6, line: 679, column: 53)
!1207 = distinct !DILexicalBlock(scope: !1170, file: !6, line: 679, column: 9)
!1208 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!1209 = !DILocalVariable(name: "__r2l13", scope: !1205, file: !6, line: 680, type: !1210)
!1210 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !264, size: 32)
!1211 = !DILocation(line: 0, scope: !1170)
!1212 = !DILocation(line: 666, column: 9, scope: !1192)
!1213 = !DILocation(line: 666, column: 20, scope: !1192, atomGroup: 1, atomRank: 2)
!1214 = !DILocation(line: 666, column: 20, scope: !1192, atomGroup: 1, atomRank: 1)
!1215 = !DILocation(line: 0, scope: !1190)
!1216 = !DILocation(line: 667, column: 93, scope: !1190, atomGroup: 4, atomRank: 2)
!1217 = !DILocation(line: 667, column: 116, scope: !1190, atomGroup: 2, atomRank: 2)
!1218 = !DILocation(line: 667, column: 22, scope: !1191, atomGroup: 2, atomRank: 2)
!1219 = !DILocation(line: 667, column: 20, scope: !1191, atomGroup: 2, atomRank: 1)
!1220 = !DILocation(line: 668, column: 9, scope: !1191)
!1221 = !DILocation(line: 670, column: 9, scope: !1197)
!1222 = !DILocation(line: 669, column: 5, scope: !1191)
!1223 = !DILocation(line: 670, column: 21, scope: !1197)
!1224 = !DILocation(line: 670, column: 25, scope: !1197, atomGroup: 5, atomRank: 2)
!1225 = !DILocation(line: 670, column: 25, scope: !1197, atomGroup: 5, atomRank: 1)
!1226 = !DILocation(line: 0, scope: !1195)
!1227 = !DILocation(line: 671, column: 102, scope: !1195, atomGroup: 8, atomRank: 2)
!1228 = !DILocation(line: 671, column: 125, scope: !1195, atomGroup: 6, atomRank: 2)
!1229 = !DILocation(line: 671, column: 27, scope: !1196, atomGroup: 6, atomRank: 2)
!1230 = !DILocation(line: 671, column: 9, scope: !1196)
!1231 = !DILocation(line: 671, column: 25, scope: !1196, atomGroup: 6, atomRank: 1)
!1232 = !DILocation(line: 672, column: 16, scope: !1196)
!1233 = !DILocation(line: 672, column: 28, scope: !1196)
!1234 = !DILocation(line: 672, column: 9, scope: !1196)
!1235 = !DILocation(line: 674, column: 9, scope: !1202)
!1236 = !DILocation(line: 673, column: 5, scope: !1196)
!1237 = !DILocation(line: 674, column: 21, scope: !1202)
!1238 = !DILocation(line: 674, column: 26, scope: !1202, atomGroup: 9, atomRank: 2)
!1239 = !DILocation(line: 674, column: 26, scope: !1202, atomGroup: 9, atomRank: 1)
!1240 = !DILocation(line: 0, scope: !1200)
!1241 = !DILocation(line: 675, column: 103, scope: !1200, atomGroup: 12, atomRank: 2)
!1242 = !DILocation(line: 675, column: 126, scope: !1200, atomGroup: 10, atomRank: 2)
!1243 = !DILocation(line: 675, column: 28, scope: !1201, atomGroup: 10, atomRank: 2)
!1244 = !DILocation(line: 675, column: 9, scope: !1201)
!1245 = !DILocation(line: 675, column: 21, scope: !1201)
!1246 = !DILocation(line: 675, column: 26, scope: !1201, atomGroup: 10, atomRank: 1)
!1247 = !DILocation(line: 676, column: 16, scope: !1201)
!1248 = !DILocation(line: 676, column: 28, scope: !1201)
!1249 = !DILocation(line: 676, column: 9, scope: !1201)
!1250 = !DILocation(line: 677, column: 5, scope: !1201)
!1251 = !DILocation(line: 678, column: 13, scope: !1170, atomGroup: 13, atomRank: 3)
!1252 = !DILocation(line: 679, column: 9, scope: !1207)
!1253 = !DILocation(line: 679, column: 48, scope: !1207, atomGroup: 14, atomRank: 2)
!1254 = !DILocation(line: 679, column: 48, scope: !1207, atomGroup: 14, atomRank: 1)
!1255 = !DILocation(line: 680, column: 35, scope: !1205, atomGroup: 15, atomRank: 2)
!1256 = !DILocation(line: 0, scope: !1205)
!1257 = !DILocation(line: 680, column: 96, scope: !1205)
!1258 = !DILocation(line: 680, column: 108, scope: !1205, atomGroup: 16, atomRank: 2)
!1259 = !DILocation(line: 680, column: 131, scope: !1205)
!1260 = !DILocation(line: 680, column: 114, scope: !1205)
!1261 = !DILocation(line: 681, column: 13, scope: !1262)
!1262 = distinct !DILexicalBlock(scope: !1206, file: !6, line: 681, column: 13)
!1263 = !DILocation(line: 681, column: 29, scope: !1262)
!1264 = !DILocation(line: 681, column: 35, scope: !1262, atomGroup: 17, atomRank: 2)
!1265 = !DILocation(line: 681, column: 35, scope: !1262, atomGroup: 17, atomRank: 1)
!1266 = !DILocation(line: 0, scope: !1207)
!1267 = !DILocation(line: 687, column: 1, scope: !1170, atomGroup: 18, atomRank: 1)
!1268 = !DISubprogram(name: "BtlPool_GetCurrent", scope: !6, file: !6, line: 145, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1269 = !DISubroutineType(types: !1270)
!1270 = !{!13}
!1271 = !DISubprogram(name: "BtlPool_Alloc", scope: !6, file: !6, line: 146, type: !1272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1272 = !DISubroutineType(types: !1273)
!1273 = !{!213, !13, !13}
!1274 = !DISubprogram(name: "memset", scope: !6, file: !6, line: 80, type: !1275, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1275 = !DISubroutineType(types: !1276)
!1276 = !{!213, !213, !13, !21}
!1277 = !DISubprogram(name: "BtlScene_GetStageData", scope: !6, file: !6, line: 148, type: !1278, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1278 = !DISubroutineType(types: !1279)
!1279 = !{!1208}
!1280 = !DISubprogram(name: "BtlScene_GetPackEntrySize", scope: !6, file: !6, line: 150, type: !1281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1281 = !DISubroutineType(types: !1282)
!1282 = !{!13, !1208, !13}
!1283 = !DISubprogram(name: "BtlScene_GetPackEntry", scope: !6, file: !6, line: 149, type: !1284, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1284 = !DISubroutineType(types: !1285)
!1285 = !{!1208, !1208, !13}
!1286 = !DISubprogram(name: "EftTexSet_Load32", scope: !6, file: !6, line: 138, type: !1287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1287 = !DISubroutineType(types: !1288)
!1288 = !{null, !1289, !213}
!1289 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !264, size: 64)
!1290 = !DISubprogram(name: "BtlTask_SetDead", scope: !6, file: !6, line: 136, type: !1164, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1291 = distinct !DISubprogram(name: "EftBubble_Term", scope: !6, file: !6, line: 690, type: !226, scopeLine: 690, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1292, keyInstructions: true)
!1292 = !{!1293, !1325, !1326, !1330, !1331, !1349}
!1293 = !DILocalVariable(name: "__r2l14", scope: !1294, file: !6, line: 692, type: !1297)
!1294 = distinct !DILexicalBlock(scope: !1295, file: !6, line: 692, column: 10)
!1295 = distinct !DILexicalBlock(scope: !1296, file: !6, line: 691, column: 32)
!1296 = distinct !DILexicalBlock(scope: !1291, file: !6, line: 691, column: 9)
!1297 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1298, size: 32)
!1298 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBubble", file: !107, line: 114, baseType: !1299)
!1299 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBubble", file: !107, line: 92, size: 896, elements: !1300)
!1300 = !{!1301, !1302, !1303, !1304, !1305, !1306, !1307, !1308, !1309, !1310, !1311, !1312, !1313, !1314, !1315, !1316, !1317, !1318, !1319, !1320, !1321, !1323, !1324}
!1301 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1299, file: !107, line: 93, baseType: !113, size: 128)
!1302 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !1299, file: !107, line: 94, baseType: !113, size: 128, offset: 128)
!1303 = !DIDerivedType(tag: DW_TAG_member, name: "drag", scope: !1299, file: !107, line: 95, baseType: !43, size: 32, offset: 256)
!1304 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !1299, file: !107, line: 96, baseType: !43, size: 32, offset: 288)
!1305 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !1299, file: !107, line: 97, baseType: !43, size: 32, offset: 320)
!1306 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !1299, file: !107, line: 98, baseType: !43, size: 32, offset: 352)
!1307 = !DIDerivedType(tag: DW_TAG_member, name: "alphaStep", scope: !1299, file: !107, line: 99, baseType: !43, size: 32, offset: 384)
!1308 = !DIDerivedType(tag: DW_TAG_member, name: "rise", scope: !1299, file: !107, line: 100, baseType: !43, size: 32, offset: 416)
!1309 = !DIDerivedType(tag: DW_TAG_member, name: "riseGrow", scope: !1299, file: !107, line: 101, baseType: !43, size: 32, offset: 448)
!1310 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !1299, file: !107, line: 102, baseType: !43, size: 32, offset: 480)
!1311 = !DIDerivedType(tag: DW_TAG_member, name: "amp", scope: !1299, file: !107, line: 103, baseType: !43, size: 32, offset: 512)
!1312 = !DIDerivedType(tag: DW_TAG_member, name: "phaseStep", scope: !1299, file: !107, line: 104, baseType: !43, size: 32, offset: 544)
!1313 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !1299, file: !107, line: 105, baseType: !13, size: 32, offset: 576)
!1314 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !1299, file: !107, line: 106, baseType: !13, size: 32, offset: 608)
!1315 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !1299, file: !107, line: 107, baseType: !37, size: 8, offset: 640)
!1316 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !1299, file: !107, line: 107, baseType: !37, size: 8, offset: 648)
!1317 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !1299, file: !107, line: 107, baseType: !37, size: 8, offset: 656)
!1318 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !1299, file: !107, line: 108, baseType: !37, size: 8, offset: 664)
!1319 = !DIDerivedType(tag: DW_TAG_member, name: "layer", scope: !1299, file: !107, line: 109, baseType: !37, size: 8, offset: 672)
!1320 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !1299, file: !107, line: 110, baseType: !13, size: 32, offset: 704)
!1321 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !1299, file: !107, line: 111, baseType: !1322, size: 32, offset: 736)
!1322 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1299, size: 32)
!1323 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !1299, file: !107, line: 112, baseType: !1322, size: 32, offset: 768)
!1324 = !DIDerivedType(tag: DW_TAG_member, name: "unk64", scope: !1299, file: !107, line: 113, baseType: !360, size: 96, offset: 800)
!1325 = !DILocalVariable(name: "__r2l15", scope: !1294, file: !6, line: 692, type: !13)
!1326 = !DILocalVariable(name: "__r2l16", scope: !1327, file: !6, line: 696, type: !1113)
!1327 = distinct !DILexicalBlock(scope: !1328, file: !6, line: 696, column: 10)
!1328 = distinct !DILexicalBlock(scope: !1329, file: !6, line: 695, column: 31)
!1329 = distinct !DILexicalBlock(scope: !1291, file: !6, line: 695, column: 9)
!1330 = !DILocalVariable(name: "__r2l17", scope: !1327, file: !6, line: 696, type: !13)
!1331 = !DILocalVariable(name: "__r2l18", scope: !1332, file: !6, line: 700, type: !1335)
!1332 = distinct !DILexicalBlock(scope: !1333, file: !6, line: 700, column: 10)
!1333 = distinct !DILexicalBlock(scope: !1334, file: !6, line: 699, column: 26)
!1334 = distinct !DILexicalBlock(scope: !1291, file: !6, line: 699, column: 9)
!1335 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1336, size: 32)
!1336 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBubbleWork", file: !107, line: 128, baseType: !1337)
!1337 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBubbleWork", file: !107, line: 118, size: 4992, elements: !1338)
!1338 = !{!1339, !1340, !1341, !1342, !1343, !1344, !1345, !1346, !1348}
!1339 = !DIDerivedType(tag: DW_TAG_member, name: "chr", scope: !1337, file: !107, line: 119, baseType: !1113, size: 32)
!1340 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !1337, file: !107, line: 120, baseType: !1297, size: 32, offset: 32)
!1341 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !1337, file: !107, line: 121, baseType: !1297, size: 32, offset: 64)
!1342 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !1337, file: !107, line: 122, baseType: !1297, size: 32, offset: 96)
!1343 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1337, file: !107, line: 123, baseType: !13, size: 32, offset: 128)
!1344 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !1337, file: !107, line: 124, baseType: !360, size: 96, offset: 160)
!1345 = !DIDerivedType(tag: DW_TAG_member, name: "camMtx", scope: !1337, file: !107, line: 125, baseType: !134, size: 512, offset: 256)
!1346 = !DIDerivedType(tag: DW_TAG_member, name: "camTimer", scope: !1337, file: !107, line: 126, baseType: !1347, size: 64, offset: 768)
!1347 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 64, elements: !80)
!1348 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !1337, file: !107, line: 127, baseType: !264, size: 4160, offset: 832)
!1349 = !DILocalVariable(name: "__r2l19", scope: !1332, file: !6, line: 700, type: !13)
!1350 = !DILocation(line: 691, column: 9, scope: !1296)
!1351 = !DILocation(line: 691, column: 21, scope: !1296)
!1352 = !DILocation(line: 691, column: 26, scope: !1296, atomGroup: 1, atomRank: 2)
!1353 = !DILocation(line: 691, column: 26, scope: !1296, atomGroup: 1, atomRank: 1)
!1354 = !DILocation(line: 0, scope: !1294)
!1355 = !DILocation(line: 692, column: 77, scope: !1294, atomGroup: 3, atomRank: 2)
!1356 = !DILocation(line: 692, column: 122, scope: !1294)
!1357 = !DILocation(line: 692, column: 100, scope: !1294)
!1358 = !DILocation(line: 693, column: 9, scope: !1295)
!1359 = !DILocation(line: 693, column: 21, scope: !1295)
!1360 = !DILocation(line: 693, column: 26, scope: !1295, atomGroup: 4, atomRank: 1)
!1361 = !DILocation(line: 695, column: 9, scope: !1329)
!1362 = !DILocation(line: 694, column: 5, scope: !1295)
!1363 = !DILocation(line: 695, column: 21, scope: !1329)
!1364 = !DILocation(line: 695, column: 25, scope: !1329, atomGroup: 5, atomRank: 2)
!1365 = !DILocation(line: 695, column: 25, scope: !1329, atomGroup: 5, atomRank: 1)
!1366 = !DILocation(line: 0, scope: !1327)
!1367 = !DILocation(line: 696, column: 76, scope: !1327, atomGroup: 7, atomRank: 2)
!1368 = !DILocation(line: 696, column: 121, scope: !1327)
!1369 = !DILocation(line: 696, column: 99, scope: !1327)
!1370 = !DILocation(line: 697, column: 9, scope: !1328)
!1371 = !DILocation(line: 697, column: 25, scope: !1328, atomGroup: 8, atomRank: 1)
!1372 = !DILocation(line: 699, column: 9, scope: !1334)
!1373 = !DILocation(line: 698, column: 5, scope: !1328)
!1374 = !DILocation(line: 699, column: 20, scope: !1334, atomGroup: 9, atomRank: 2)
!1375 = !DILocation(line: 699, column: 20, scope: !1334, atomGroup: 9, atomRank: 1)
!1376 = !DILocation(line: 0, scope: !1332)
!1377 = !DILocation(line: 700, column: 71, scope: !1332, atomGroup: 11, atomRank: 2)
!1378 = !DILocation(line: 700, column: 116, scope: !1332)
!1379 = !DILocation(line: 700, column: 94, scope: !1332)
!1380 = !DILocation(line: 701, column: 20, scope: !1333, atomGroup: 12, atomRank: 1)
!1381 = !DILocation(line: 702, column: 5, scope: !1333)
!1382 = !DILocation(line: 703, column: 1, scope: !1291, atomGroup: 13, atomRank: 1)
!1383 = !DISubprogram(name: "BtlPool_Free", scope: !6, file: !6, line: 147, type: !1384, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1384 = !DISubroutineType(types: !1385)
!1385 = !{null, !13, !213}
!1386 = distinct !DISubprogram(name: "EftBubble_Update", scope: !6, file: !6, line: 706, type: !226, scopeLine: 706, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1387 = !DILocation(line: 707, column: 5, scope: !1386)
!1388 = !DILocation(line: 708, column: 5, scope: !1386)
!1389 = !DILocation(line: 709, column: 27, scope: !1386)
!1390 = !DILocation(line: 709, column: 39, scope: !1386)
!1391 = !DILocation(line: 709, column: 26, scope: !1386)
!1392 = !DILocation(line: 709, column: 58, scope: !1386)
!1393 = !DILocation(line: 709, column: 45, scope: !1386)
!1394 = !DILocalVariable(name: "head", arg: 1, scope: !1395, file: !6, line: 1027, type: !1398)
!1395 = distinct !DISubprogram(name: "EftBubble_UpdateList", scope: !6, file: !6, line: 1027, type: !1396, scopeLine: 1027, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1399, keyInstructions: true)
!1396 = !DISubroutineType(types: !1397)
!1397 = !{null, !1398, !1398}
!1398 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1297, size: 64)
!1399 = !{!1394, !1400, !1401, !1402, !1403}
!1400 = !DILocalVariable(name: "tail", arg: 2, scope: !1395, file: !6, line: 1027, type: !1398)
!1401 = !DILocalVariable(name: "b", scope: !1395, file: !6, line: 1028, type: !1297)
!1402 = !DILocalVariable(name: "cur", scope: !1395, file: !6, line: 1029, type: !1297)
!1403 = !DILocalVariable(name: "dead", scope: !1395, file: !6, line: 1030, type: !13)
!1404 = !DILocation(line: 0, scope: !1395, inlinedAt: !1405)
!1405 = distinct !DILocation(line: 709, column: 5, scope: !1386)
!1406 = !DILocation(line: 1032, column: 21, scope: !1407, inlinedAt: !1405)
!1407 = distinct !DILexicalBlock(scope: !1395, file: !6, line: 1032, column: 9)
!1408 = !DILocation(line: 1032, column: 27, scope: !1407, inlinedAt: !1405, atomGroup: 1, atomRank: 2)
!1409 = !DILocation(line: 1032, column: 27, scope: !1407, inlinedAt: !1405, atomGroup: 1, atomRank: 1)
!1410 = !DILocation(line: 1035, column: 9, scope: !1411, inlinedAt: !1405)
!1411 = distinct !DILexicalBlock(scope: !1395, file: !6, line: 1035, column: 9)
!1412 = !DILocation(line: 1035, column: 27, scope: !1411, inlinedAt: !1405)
!1413 = !DILocation(line: 1035, column: 33, scope: !1411, inlinedAt: !1405)
!1414 = !DILocation(line: 1035, column: 33, scope: !1411, inlinedAt: !1405, atomGroup: 3, atomRank: 2)
!1415 = !DILocation(line: 1035, column: 33, scope: !1411, inlinedAt: !1405, atomGroup: 3, atomRank: 1)
!1416 = !DILocation(line: 1038, column: 9, scope: !1395, inlinedAt: !1405, atomGroup: 5, atomRank: 2)
!1417 = !DILocation(line: 1039, column: 14, scope: !1395, inlinedAt: !1405, atomGroup: 183, atomRank: 1)
!1418 = !DILocation(line: 1039, column: 5, scope: !1395, inlinedAt: !1405, atomGroup: 184, atomRank: 1)
!1419 = !DILocation(line: 1041, column: 31, scope: !1420, inlinedAt: !1405)
!1420 = distinct !DILexicalBlock(scope: !1395, file: !6, line: 1039, column: 20)
!1421 = !DILocation(line: 1041, column: 16, scope: !1420, inlinedAt: !1405, atomGroup: 9, atomRank: 2)
!1422 = !DILocation(line: 1042, column: 16, scope: !1420, inlinedAt: !1405)
!1423 = !DILocation(line: 1042, column: 16, scope: !1420, inlinedAt: !1405, atomGroup: 10, atomRank: 2)
!1424 = !DILocation(line: 1043, column: 13, scope: !1425, inlinedAt: !1405, atomGroup: 11, atomRank: 2)
!1425 = distinct !DILexicalBlock(scope: !1420, file: !6, line: 1043, column: 13)
!1426 = !DILocation(line: 1043, column: 13, scope: !1425, inlinedAt: !1405, atomGroup: 11, atomRank: 1)
!1427 = !DILocation(line: 1044, column: 18, scope: !1428, inlinedAt: !1405)
!1428 = distinct !DILexicalBlock(scope: !1425, file: !6, line: 1043, column: 19)
!1429 = !DILocation(line: 1044, column: 25, scope: !1428, inlinedAt: !1405, atomGroup: 12, atomRank: 1)
!1430 = !DILocation(line: 1045, column: 22, scope: !1431, inlinedAt: !1405)
!1431 = distinct !DILexicalBlock(scope: !1428, file: !6, line: 1045, column: 17)
!1432 = !DILocation(line: 1045, column: 27, scope: !1431, inlinedAt: !1405, atomGroup: 13, atomRank: 2)
!1433 = !DILocation(line: 1045, column: 27, scope: !1431, inlinedAt: !1405, atomGroup: 13, atomRank: 1)
!1434 = !DILocation(line: 1046, column: 23, scope: !1435, inlinedAt: !1405, atomGroup: 14, atomRank: 1)
!1435 = distinct !DILexicalBlock(scope: !1431, file: !6, line: 1045, column: 33)
!1436 = !DILocation(line: 1047, column: 13, scope: !1435, inlinedAt: !1405)
!1437 = !DILocation(line: 1048, column: 28, scope: !1438, inlinedAt: !1405)
!1438 = distinct !DILexicalBlock(scope: !1431, file: !6, line: 1047, column: 20)
!1439 = !DILocation(line: 1048, column: 33, scope: !1438, inlinedAt: !1405, atomGroup: 15, atomRank: 1)
!1440 = !DILocation(line: 1050, column: 22, scope: !1441, inlinedAt: !1405)
!1441 = distinct !DILexicalBlock(scope: !1428, file: !6, line: 1050, column: 17)
!1442 = !DILocation(line: 1050, column: 27, scope: !1441, inlinedAt: !1405, atomGroup: 16, atomRank: 2)
!1443 = !DILocation(line: 0, scope: !1441, inlinedAt: !1405)
!1444 = !DILocation(line: 1050, column: 27, scope: !1441, inlinedAt: !1405, atomGroup: 16, atomRank: 1)
!1445 = !DILocation(line: 1051, column: 23, scope: !1446, inlinedAt: !1405, atomGroup: 17, atomRank: 1)
!1446 = distinct !DILexicalBlock(scope: !1441, file: !6, line: 1050, column: 33)
!1447 = !DILocation(line: 1052, column: 13, scope: !1446, inlinedAt: !1405)
!1448 = !DILocation(line: 1053, column: 28, scope: !1449, inlinedAt: !1405)
!1449 = distinct !DILexicalBlock(scope: !1441, file: !6, line: 1052, column: 20)
!1450 = !DILocation(line: 1053, column: 33, scope: !1449, inlinedAt: !1405, atomGroup: 18, atomRank: 1)
!1451 = !DILocation(line: 1055, column: 23, scope: !1428, inlinedAt: !1405, atomGroup: 19, atomRank: 1)
!1452 = !DILocation(line: 1056, column: 23, scope: !1428, inlinedAt: !1405, atomGroup: 20, atomRank: 1)
!1453 = !DILocation(line: 1057, column: 13, scope: !1428, inlinedAt: !1405)
!1454 = !DILocation(line: 1057, column: 25, scope: !1428, inlinedAt: !1405)
!1455 = !DILocation(line: 1057, column: 30, scope: !1428, inlinedAt: !1405)
!1456 = !DILocation(line: 1057, column: 30, scope: !1428, inlinedAt: !1405, atomGroup: 21, atomRank: 2)
!1457 = !DILocation(line: 1057, column: 30, scope: !1428, inlinedAt: !1405, atomGroup: 21, atomRank: 1)
!1458 = !DILocation(line: 1058, column: 9, scope: !1428, inlinedAt: !1405)
!1459 = !DILocation(line: 1039, column: 14, scope: !1395, inlinedAt: !1405, atomGroup: 6, atomRank: 1)
!1460 = !DILocation(line: 1039, column: 5, scope: !1395, inlinedAt: !1405, atomGroup: 7, atomRank: 1)
!1461 = distinct !{!1461, !1462, !1463}
!1462 = !DILocation(line: 1039, column: 5, scope: !1395, inlinedAt: !1405)
!1463 = !DILocation(line: 1059, column: 5, scope: !1395, inlinedAt: !1405)
!1464 = !DILocation(line: 710, column: 1, scope: !1386, atomGroup: 1, atomRank: 1)
!1465 = distinct !DISubprogram(name: "EftBubble_UpdateChrs", scope: !6, file: !6, line: 886, type: !226, scopeLine: 886, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1466, keyInstructions: true)
!1466 = !{!1467, !1468}
!1467 = !DILocalVariable(name: "chr", scope: !1465, file: !6, line: 887, type: !1113)
!1468 = !DILocalVariable(name: "i", scope: !1465, file: !6, line: 888, type: !13)
!1469 = !DILocation(line: 890, column: 9, scope: !1470)
!1470 = distinct !DILexicalBlock(scope: !1465, file: !6, line: 890, column: 9)
!1471 = !DILocation(line: 890, column: 27, scope: !1470)
!1472 = !DILocation(line: 890, column: 33, scope: !1470)
!1473 = !DILocation(line: 890, column: 33, scope: !1470, atomGroup: 1, atomRank: 2)
!1474 = !DILocation(line: 890, column: 33, scope: !1470, atomGroup: 1, atomRank: 1)
!1475 = !DILocation(line: 893, column: 11, scope: !1465)
!1476 = !DILocation(line: 893, column: 23, scope: !1465, atomGroup: 3, atomRank: 2)
!1477 = !DILocation(line: 0, scope: !1465)
!1478 = !DILocation(line: 894, column: 5, scope: !1465, atomGroup: 180, atomRank: 1)
!1479 = !DILocation(line: 895, column: 59, scope: !1480)
!1480 = distinct !DILexicalBlock(scope: !1481, file: !6, line: 895, column: 13)
!1481 = distinct !DILexicalBlock(scope: !1482, file: !6, line: 894, column: 37)
!1482 = distinct !DILexicalBlock(scope: !1465, file: !6, line: 894, column: 5)
!1483 = !DILocation(line: 895, column: 67, scope: !1480)
!1484 = !DILocation(line: 895, column: 13, scope: !1480, atomGroup: 7, atomRank: 2)
!1485 = !DILocation(line: 895, column: 13, scope: !1480, atomGroup: 7, atomRank: 1)
!1486 = !DILocation(line: 896, column: 35, scope: !1487)
!1487 = distinct !DILexicalBlock(scope: !1480, file: !6, line: 895, column: 74)
!1488 = !DILocalVariable(name: "chr", arg: 1, scope: !1489, file: !6, line: 905, type: !1492)
!1489 = distinct !DISubprogram(name: "EftBubble_UpdateTrail", scope: !6, file: !6, line: 905, type: !1490, scopeLine: 905, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1493, keyInstructions: true)
!1490 = !DISubroutineType(types: !1491)
!1491 = !{null, !1492}
!1492 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1114, size: 64)
!1493 = !{!1488}
!1494 = !DILocation(line: 0, scope: !1489, inlinedAt: !1495)
!1495 = distinct !DILocation(line: 896, column: 13, scope: !1487)
!1496 = !DILocation(line: 906, column: 29, scope: !1489, inlinedAt: !1495)
!1497 = !DILocation(line: 906, column: 5, scope: !1489, inlinedAt: !1495)
!1498 = !DILocation(line: 898, column: 67, scope: !1499)
!1499 = distinct !DILexicalBlock(scope: !1481, file: !6, line: 898, column: 13)
!1500 = !DILocation(line: 897, column: 9, scope: !1487)
!1501 = !DILocation(line: 898, column: 13, scope: !1499, atomGroup: 8, atomRank: 2)
!1502 = !DILocation(line: 898, column: 13, scope: !1499, atomGroup: 8, atomRank: 1)
!1503 = !DILocation(line: 899, column: 35, scope: !1504)
!1504 = distinct !DILexicalBlock(scope: !1499, file: !6, line: 898, column: 77)
!1505 = !DILocalVariable(name: "chr", arg: 1, scope: !1506, file: !6, line: 910, type: !1492)
!1506 = distinct !DISubprogram(name: "EftBubble_UpdateBurst", scope: !6, file: !6, line: 910, type: !1490, scopeLine: 910, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1507, keyInstructions: true)
!1507 = !{!1505}
!1508 = !DILocation(line: 0, scope: !1506, inlinedAt: !1509)
!1509 = distinct !DILocation(line: 899, column: 13, scope: !1504)
!1510 = !DILocation(line: 911, column: 14, scope: !1511, inlinedAt: !1509)
!1511 = distinct !DILexicalBlock(scope: !1506, file: !6, line: 911, column: 9)
!1512 = !DILocation(line: 911, column: 20, scope: !1511, inlinedAt: !1509, atomGroup: 1, atomRank: 2)
!1513 = !DILocation(line: 911, column: 20, scope: !1511, inlinedAt: !1509, atomGroup: 1, atomRank: 1)
!1514 = !DILocation(line: 912, column: 34, scope: !1515, inlinedAt: !1509)
!1515 = distinct !DILexicalBlock(scope: !1511, file: !6, line: 911, column: 30)
!1516 = !DILocation(line: 912, column: 41, scope: !1515, inlinedAt: !1509)
!1517 = !DILocation(line: 912, column: 9, scope: !1515, inlinedAt: !1509)
!1518 = !DILocation(line: 913, column: 20, scope: !1515, inlinedAt: !1509)
!1519 = !DILocation(line: 913, column: 20, scope: !1515, inlinedAt: !1509, atomGroup: 2, atomRank: 2)
!1520 = !DILocation(line: 914, column: 5, scope: !1515, inlinedAt: !1509)
!1521 = !DILocation(line: 916, column: 55, scope: !1522, inlinedAt: !1509)
!1522 = distinct !DILexicalBlock(scope: !1511, file: !6, line: 914, column: 12)
!1523 = !DILocation(line: 916, column: 63, scope: !1522, inlinedAt: !1509)
!1524 = !DILocation(line: 916, column: 72, scope: !1522, inlinedAt: !1509)
!1525 = !DILocation(line: 916, column: 72, scope: !1522, inlinedAt: !1509, atomGroup: 4, atomRank: 1)
!1526 = !DILocation(line: 0, scope: !1511, inlinedAt: !1509)
!1527 = !DILocation(line: 900, column: 9, scope: !1504)
!1528 = !DILocation(line: 894, column: 26, scope: !1482, atomGroup: 9, atomRank: 2)
!1529 = !DILocation(line: 894, column: 33, scope: !1482, atomGroup: 10, atomRank: 2)
!1530 = !DILocation(line: 894, column: 19, scope: !1482, atomGroup: 5, atomRank: 1)
!1531 = !DILocation(line: 894, column: 5, scope: !1465, atomGroup: 6, atomRank: 1)
!1532 = distinct !{!1532, !1533, !1534}
!1533 = !DILocation(line: 894, column: 5, scope: !1465)
!1534 = !DILocation(line: 901, column: 5, scope: !1465)
!1535 = !DILocation(line: 902, column: 1, scope: !1465, atomGroup: 12, atomRank: 1)
!1536 = distinct !DISubprogram(name: "EftBubble_UpdateAmbient", scope: !6, file: !6, line: 921, type: !226, scopeLine: 921, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1537, keyInstructions: true)
!1537 = !{!1538, !1539, !1540, !1541}
!1538 = !DILocalVariable(name: "water", scope: !1536, file: !6, line: 922, type: !43)
!1539 = !DILocalVariable(name: "chr", scope: !1536, file: !6, line: 923, type: !1113)
!1540 = !DILocalVariable(name: "views", scope: !1536, file: !6, line: 924, type: !13)
!1541 = !DILocalVariable(name: "i", scope: !1536, file: !6, line: 925, type: !13)
!1542 = distinct !DIAssignID()
!1543 = !DILocation(line: 0, scope: !1536)
!1544 = !DILocation(line: 922, column: 5, scope: !1536)
!1545 = !DILocation(line: 922, column: 9, scope: !1536, atomGroup: 1, atomRank: 1)
!1546 = distinct !DIAssignID()
!1547 = !DILocation(line: 930, column: 9, scope: !1548)
!1548 = distinct !DILexicalBlock(scope: !1536, file: !6, line: 930, column: 9)
!1549 = !DILocation(line: 930, column: 17, scope: !1548, atomGroup: 2, atomRank: 2)
!1550 = !DILocation(line: 930, column: 17, scope: !1548, atomGroup: 2, atomRank: 1)
!1551 = !DILocation(line: 933, column: 9, scope: !1552)
!1552 = distinct !DILexicalBlock(scope: !1536, file: !6, line: 933, column: 9)
!1553 = !DILocation(line: 933, column: 27, scope: !1552)
!1554 = !DILocation(line: 933, column: 33, scope: !1552)
!1555 = !DILocation(line: 933, column: 33, scope: !1552, atomGroup: 4, atomRank: 2)
!1556 = !DILocation(line: 933, column: 33, scope: !1552, atomGroup: 4, atomRank: 1)
!1557 = !DILocation(line: 936, column: 9, scope: !1558)
!1558 = distinct !DILexicalBlock(scope: !1536, file: !6, line: 936, column: 9)
!1559 = !DILocation(line: 936, column: 9, scope: !1558, atomGroup: 6, atomRank: 2)
!1560 = !DILocation(line: 936, column: 9, scope: !1558, atomGroup: 6, atomRank: 1)
!1561 = !DILocation(line: 939, column: 5, scope: !1536)
!1562 = !DILocation(line: 940, column: 13, scope: !1536)
!1563 = !DILocation(line: 941, column: 11, scope: !1536)
!1564 = !DILocation(line: 941, column: 23, scope: !1536, atomGroup: 9, atomRank: 2)
!1565 = !DILocation(line: 943, column: 68, scope: !1566)
!1566 = distinct !DILexicalBlock(scope: !1567, file: !6, line: 943, column: 13)
!1567 = distinct !DILexicalBlock(scope: !1568, file: !6, line: 942, column: 33)
!1568 = distinct !DILexicalBlock(scope: !1536, file: !6, line: 942, column: 5)
!1569 = !DILocation(line: 943, column: 116, scope: !1566)
!1570 = !DILocation(line: 943, column: 120, scope: !1566)
!1571 = !DILocation(line: 943, column: 118, scope: !1566, atomGroup: 267, atomRank: 2)
!1572 = !DILocation(line: 943, column: 13, scope: !1566, atomGroup: 267, atomRank: 1)
!1573 = !DILocation(line: 944, column: 41, scope: !1574)
!1574 = distinct !DILexicalBlock(scope: !1566, file: !6, line: 943, column: 128)
!1575 = !DILocation(line: 944, column: 53, scope: !1574)
!1576 = !DILocation(line: 944, column: 40, scope: !1574)
!1577 = !DILocation(line: 944, column: 13, scope: !1574)
!1578 = !DILocation(line: 944, column: 25, scope: !1574)
!1579 = !DILocation(line: 944, column: 37, scope: !1574)
!1580 = !DILocation(line: 944, column: 37, scope: !1574, atomGroup: 268, atomRank: 2)
!1581 = !DILocation(line: 944, column: 37, scope: !1574, atomGroup: 268, atomRank: 1)
!1582 = !DILocation(line: 945, column: 17, scope: !1583)
!1583 = distinct !DILexicalBlock(scope: !1574, file: !6, line: 945, column: 17)
!1584 = !DILocation(line: 945, column: 29, scope: !1583)
!1585 = !DILocation(line: 945, column: 41, scope: !1583, atomGroup: 269, atomRank: 2)
!1586 = !DILocation(line: 945, column: 41, scope: !1583, atomGroup: 269, atomRank: 1)
!1587 = !DILocation(line: 946, column: 41, scope: !1588, atomGroup: 270, atomRank: 2)
!1588 = distinct !DILexicalBlock(scope: !1583, file: !6, line: 945, column: 58)
!1589 = !DILocation(line: 946, column: 41, scope: !1588, atomGroup: 270, atomRank: 1)
!1590 = !DILocation(line: 947, column: 17, scope: !1588)
!1591 = !DILocation(line: 948, column: 13, scope: !1588)
!1592 = !DILocation(line: 949, column: 68, scope: !1593)
!1593 = distinct !DILexicalBlock(scope: !1574, file: !6, line: 949, column: 17)
!1594 = !DILocation(line: 949, column: 76, scope: !1593)
!1595 = !DILocation(line: 949, column: 18, scope: !1593, atomGroup: 271, atomRank: 2)
!1596 = !DILocation(line: 949, column: 17, scope: !1593, atomGroup: 271, atomRank: 1)
!1597 = !DILocation(line: 950, column: 49, scope: !1598)
!1598 = distinct !DILexicalBlock(scope: !1599, file: !6, line: 950, column: 21)
!1599 = distinct !DILexicalBlock(scope: !1593, file: !6, line: 949, column: 83)
!1600 = !DILocation(line: 950, column: 21, scope: !1598)
!1601 = !DILocation(line: 950, column: 21, scope: !1598, atomGroup: 272, atomRank: 2)
!1602 = !DILocation(line: 950, column: 21, scope: !1598, atomGroup: 272, atomRank: 1)
!1603 = !DILocation(line: 951, column: 47, scope: !1604)
!1604 = distinct !DILexicalBlock(scope: !1598, file: !6, line: 950, column: 57)
!1605 = !DILocation(line: 951, column: 21, scope: !1604)
!1606 = !DILocation(line: 952, column: 17, scope: !1604)
!1607 = !DILocation(line: 942, column: 5, scope: !1536, atomGroup: 274, atomRank: 1)
!1608 = !DILocation(line: 943, column: 118, scope: !1566, atomGroup: 13, atomRank: 2)
!1609 = !DILocation(line: 943, column: 13, scope: !1566, atomGroup: 13, atomRank: 1)
!1610 = !DILocation(line: 944, column: 37, scope: !1574, atomGroup: 14, atomRank: 2)
!1611 = !DILocation(line: 944, column: 37, scope: !1574, atomGroup: 14, atomRank: 1)
!1612 = !DILocation(line: 945, column: 41, scope: !1583, atomGroup: 15, atomRank: 2)
!1613 = !DILocation(line: 945, column: 41, scope: !1583, atomGroup: 15, atomRank: 1)
!1614 = !DILocation(line: 946, column: 41, scope: !1588, atomGroup: 16, atomRank: 2)
!1615 = !DILocation(line: 946, column: 41, scope: !1588, atomGroup: 16, atomRank: 1)
!1616 = !DILocation(line: 949, column: 18, scope: !1593, atomGroup: 17, atomRank: 2)
!1617 = !DILocation(line: 949, column: 17, scope: !1593, atomGroup: 17, atomRank: 1)
!1618 = !DILocation(line: 950, column: 21, scope: !1598, atomGroup: 18, atomRank: 2)
!1619 = !DILocation(line: 950, column: 21, scope: !1598, atomGroup: 18, atomRank: 1)
!1620 = !DILocation(line: 956, column: 1, scope: !1536)
!1621 = !DILocation(line: 956, column: 1, scope: !1536, atomGroup: 21, atomRank: 1)
!1622 = !DILocation(line: 0, scope: !1395)
!1623 = !DILocation(line: 1032, column: 9, scope: !1407)
!1624 = !DILocation(line: 1032, column: 21, scope: !1407)
!1625 = !DILocation(line: 1032, column: 27, scope: !1407, atomGroup: 1, atomRank: 2)
!1626 = !DILocation(line: 1032, column: 27, scope: !1407, atomGroup: 1, atomRank: 1)
!1627 = !DILocation(line: 1035, column: 9, scope: !1411)
!1628 = !DILocation(line: 1035, column: 27, scope: !1411)
!1629 = !DILocation(line: 1035, column: 33, scope: !1411)
!1630 = !DILocation(line: 1035, column: 33, scope: !1411, atomGroup: 3, atomRank: 2)
!1631 = !DILocation(line: 1035, column: 33, scope: !1411, atomGroup: 3, atomRank: 1)
!1632 = !DILocation(line: 1038, column: 9, scope: !1395, atomGroup: 5, atomRank: 2)
!1633 = !DILocation(line: 1039, column: 14, scope: !1395, atomGroup: 183, atomRank: 1)
!1634 = !DILocation(line: 1039, column: 5, scope: !1395, atomGroup: 184, atomRank: 1)
!1635 = !DILocation(line: 1041, column: 31, scope: !1420)
!1636 = !DILocation(line: 1041, column: 16, scope: !1420, atomGroup: 9, atomRank: 2)
!1637 = !DILocation(line: 1042, column: 16, scope: !1420)
!1638 = !DILocation(line: 1042, column: 16, scope: !1420, atomGroup: 10, atomRank: 2)
!1639 = !DILocation(line: 1043, column: 13, scope: !1425, atomGroup: 11, atomRank: 2)
!1640 = !DILocation(line: 1043, column: 13, scope: !1425, atomGroup: 11, atomRank: 1)
!1641 = !DILocation(line: 1044, column: 18, scope: !1428)
!1642 = !DILocation(line: 1044, column: 25, scope: !1428, atomGroup: 12, atomRank: 1)
!1643 = !DILocation(line: 1045, column: 22, scope: !1431)
!1644 = !DILocation(line: 1045, column: 27, scope: !1431, atomGroup: 13, atomRank: 2)
!1645 = !DILocation(line: 1045, column: 27, scope: !1431, atomGroup: 13, atomRank: 1)
!1646 = !DILocation(line: 1046, column: 23, scope: !1435, atomGroup: 14, atomRank: 1)
!1647 = !DILocation(line: 1047, column: 13, scope: !1435)
!1648 = !DILocation(line: 1048, column: 28, scope: !1438)
!1649 = !DILocation(line: 1048, column: 33, scope: !1438, atomGroup: 15, atomRank: 1)
!1650 = !DILocation(line: 1050, column: 22, scope: !1441)
!1651 = !DILocation(line: 1050, column: 27, scope: !1441, atomGroup: 16, atomRank: 2)
!1652 = !DILocation(line: 0, scope: !1441)
!1653 = !DILocation(line: 1050, column: 27, scope: !1441, atomGroup: 16, atomRank: 1)
!1654 = !DILocation(line: 1051, column: 23, scope: !1446, atomGroup: 17, atomRank: 1)
!1655 = !DILocation(line: 1052, column: 13, scope: !1446)
!1656 = !DILocation(line: 1053, column: 28, scope: !1449)
!1657 = !DILocation(line: 1053, column: 33, scope: !1449, atomGroup: 18, atomRank: 1)
!1658 = !DILocation(line: 1055, column: 23, scope: !1428, atomGroup: 19, atomRank: 1)
!1659 = !DILocation(line: 1056, column: 23, scope: !1428, atomGroup: 20, atomRank: 1)
!1660 = !DILocation(line: 1057, column: 13, scope: !1428)
!1661 = !DILocation(line: 1057, column: 25, scope: !1428)
!1662 = !DILocation(line: 1057, column: 30, scope: !1428)
!1663 = !DILocation(line: 1057, column: 30, scope: !1428, atomGroup: 21, atomRank: 2)
!1664 = !DILocation(line: 1057, column: 30, scope: !1428, atomGroup: 21, atomRank: 1)
!1665 = !DILocation(line: 1058, column: 9, scope: !1428)
!1666 = !DILocation(line: 1039, column: 14, scope: !1395, atomGroup: 6, atomRank: 1)
!1667 = !DILocation(line: 1039, column: 5, scope: !1395, atomGroup: 7, atomRank: 1)
!1668 = distinct !{!1668, !1669, !1670}
!1669 = !DILocation(line: 1039, column: 5, scope: !1395)
!1670 = !DILocation(line: 1059, column: 5, scope: !1395)
!1671 = !DILocation(line: 1060, column: 1, scope: !1395, atomGroup: 22, atomRank: 1)
!1672 = distinct !DISubprogram(name: "EftBubble_PostUpdate", scope: !6, file: !6, line: 713, type: !226, scopeLine: 713, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1673 = !DILocation(line: 714, column: 5, scope: !1672)
!1674 = !DILocation(line: 715, column: 1, scope: !1672, atomGroup: 1, atomRank: 1)
!1675 = distinct !DISubprogram(name: "EftBubble_SetTexMode", scope: !6, file: !6, line: 1241, type: !1676, scopeLine: 1241, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1678, keyInstructions: true)
!1676 = !DISubroutineType(types: !1677)
!1677 = !{null, !13, !13}
!1678 = !{!1679, !1680, !1681}
!1679 = !DILocalVariable(name: "a", arg: 1, scope: !1675, file: !6, line: 1241, type: !13)
!1680 = !DILocalVariable(name: "b", arg: 2, scope: !1675, file: !6, line: 1241, type: !13)
!1681 = !DILocalVariable(name: "i", scope: !1675, file: !6, line: 1242, type: !13)
!1682 = !DILocation(line: 0, scope: !1675)
!1683 = !DILocation(line: 1244, column: 9, scope: !1684)
!1684 = distinct !DILexicalBlock(scope: !1675, file: !6, line: 1244, column: 9)
!1685 = !DILocation(line: 1244, column: 21, scope: !1684)
!1686 = !DILocation(line: 1244, column: 27, scope: !1684, atomGroup: 1, atomRank: 2)
!1687 = !DILocation(line: 1244, column: 27, scope: !1684, atomGroup: 1, atomRank: 1)
!1688 = !DILocation(line: 1246, column: 59, scope: !1689)
!1689 = distinct !DILexicalBlock(scope: !1690, file: !6, line: 1245, column: 33)
!1690 = distinct !DILexicalBlock(scope: !1691, file: !6, line: 1245, column: 9)
!1691 = distinct !DILexicalBlock(scope: !1684, file: !6, line: 1244, column: 33)
!1692 = !DILocation(line: 1246, column: 58, scope: !1689)
!1693 = !DILocation(line: 1246, column: 43, scope: !1689, atomGroup: 5, atomRank: 2)
!1694 = !DILocation(line: 1246, column: 13, scope: !1689)
!1695 = !DILocation(line: 1246, column: 41, scope: !1689, atomGroup: 5, atomRank: 1)
!1696 = !DILocation(line: 1246, column: 43, scope: !1689, atomGroup: 187, atomRank: 2)
!1697 = !DILocation(line: 1246, column: 41, scope: !1689, atomGroup: 187, atomRank: 1)
!1698 = !DILocation(line: 1246, column: 43, scope: !1689, atomGroup: 191, atomRank: 2)
!1699 = !DILocation(line: 1246, column: 41, scope: !1689, atomGroup: 191, atomRank: 1)
!1700 = !DILocation(line: 1246, column: 43, scope: !1689, atomGroup: 195, atomRank: 2)
!1701 = !DILocation(line: 1246, column: 41, scope: !1689, atomGroup: 195, atomRank: 1)
!1702 = !DILocation(line: 1249, column: 1, scope: !1675, atomGroup: 8, atomRank: 1)
!1703 = distinct !DISubprogram(name: "EftBubble_Draw", scope: !6, file: !6, line: 718, type: !226, scopeLine: 718, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1704 = !DILocation(line: 719, column: 9, scope: !1705)
!1705 = distinct !DILexicalBlock(scope: !1703, file: !6, line: 719, column: 9)
!1706 = !DILocation(line: 719, column: 9, scope: !1705, atomGroup: 1, atomRank: 2)
!1707 = !DILocation(line: 719, column: 9, scope: !1705, atomGroup: 1, atomRank: 1)
!1708 = !DILocation(line: 720, column: 13, scope: !1709)
!1709 = distinct !DILexicalBlock(scope: !1710, file: !6, line: 720, column: 13)
!1710 = distinct !DILexicalBlock(scope: !1705, file: !6, line: 719, column: 30)
!1711 = !DILocation(line: 720, column: 13, scope: !1709, atomGroup: 2, atomRank: 2)
!1712 = !DILocation(line: 720, column: 13, scope: !1709, atomGroup: 2, atomRank: 1)
!1713 = !DILocation(line: 721, column: 28, scope: !1714)
!1714 = distinct !DILexicalBlock(scope: !1709, file: !6, line: 720, column: 33)
!1715 = !DILocation(line: 721, column: 40, scope: !1714)
!1716 = !DILocation(line: 721, column: 27, scope: !1714)
!1717 = !DILocation(line: 721, column: 49, scope: !1714)
!1718 = !DILocation(line: 721, column: 62, scope: !1714)
!1719 = !DILocation(line: 721, column: 48, scope: !1714)
!1720 = !DILocation(line: 721, column: 13, scope: !1714)
!1721 = !DILocation(line: 722, column: 71, scope: !1714)
!1722 = !DILocation(line: 722, column: 98, scope: !1714, atomGroup: 5, atomRank: 1)
!1723 = !DILocation(line: 722, column: 42, scope: !1714)
!1724 = !DILocation(line: 722, column: 69, scope: !1714, atomGroup: 4, atomRank: 1)
!1725 = !DILocation(line: 722, column: 13, scope: !1714)
!1726 = !DILocation(line: 722, column: 40, scope: !1714, atomGroup: 3, atomRank: 1)
!1727 = !DILocation(line: 723, column: 32, scope: !1714)
!1728 = !DILocation(line: 723, column: 44, scope: !1714)
!1729 = !DILocation(line: 723, column: 13, scope: !1714)
!1730 = !DILocation(line: 724, column: 9, scope: !1714)
!1731 = !DILocation(line: 726, column: 1, scope: !1703, atomGroup: 6, atomRank: 1)
!1732 = !DISubprogram(name: "EftStage_IsDrawOn", scope: !6, file: !6, line: 117, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1733 = !DISubprogram(name: "BtlStage_IsReady", scope: !6, file: !6, line: 142, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1734 = distinct !DISubprogram(name: "EftBubble_DrawList", scope: !6, file: !6, line: 1098, type: !1735, scopeLine: 1098, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1738, keyInstructions: true)
!1735 = !DISubroutineType(types: !1736)
!1736 = !{null, !1737}
!1737 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1298, size: 64)
!1738 = !{!1739, !1740, !1741}
!1739 = !DILocalVariable(name: "b", arg: 1, scope: !1734, file: !6, line: 1098, type: !1737)
!1740 = !DILocalVariable(name: "m", scope: !1734, file: !6, line: 1099, type: !134)
!1741 = !DILocalVariable(name: "pos", scope: !1734, file: !6, line: 1100, type: !113)
!1742 = distinct !DIAssignID()
!1743 = !DILocation(line: 0, scope: !1734)
!1744 = distinct !DIAssignID()
!1745 = !DILocation(line: 1099, column: 5, scope: !1734)
!1746 = !DILocation(line: 1100, column: 5, scope: !1734)
!1747 = !DILocation(line: 1102, column: 19, scope: !1734)
!1748 = !DILocation(line: 1102, column: 32, scope: !1734)
!1749 = !DILocation(line: 1102, column: 18, scope: !1734)
!1750 = !DILocation(line: 1102, column: 5, scope: !1734)
!1751 = !DILocation(line: 1103, column: 14, scope: !1752, atomGroup: 214, atomRank: 1)
!1752 = distinct !DILexicalBlock(scope: !1734, file: !6, line: 1103, column: 5)
!1753 = !DILocation(line: 1103, column: 5, scope: !1734, atomGroup: 215, atomRank: 1)
!1754 = !DILocation(line: 1104, column: 16, scope: !1755)
!1755 = distinct !DILexicalBlock(scope: !1756, file: !6, line: 1104, column: 13)
!1756 = distinct !DILexicalBlock(scope: !1752, file: !6, line: 1103, column: 33)
!1757 = !DILocation(line: 1104, column: 13, scope: !1755, atomGroup: 3, atomRank: 2)
!1758 = !DILocation(line: 1104, column: 13, scope: !1755, atomGroup: 3, atomRank: 1)
!1759 = !DILocation(line: 1105, column: 13, scope: !1760)
!1760 = distinct !DILexicalBlock(scope: !1755, file: !6, line: 1104, column: 24)
!1761 = !DILocation(line: 1106, column: 20, scope: !1762)
!1762 = distinct !DILexicalBlock(scope: !1760, file: !6, line: 1106, column: 17)
!1763 = !DILocation(line: 1106, column: 28, scope: !1762)
!1764 = !DILocation(line: 1106, column: 25, scope: !1762, atomGroup: 4, atomRank: 2)
!1765 = !DILocation(line: 1106, column: 52, scope: !1762, atomGroup: 4, atomRank: 1)
!1766 = !DILocation(line: 1106, column: 58, scope: !1762)
!1767 = !DILocation(line: 1106, column: 63, scope: !1762, atomGroup: 5, atomRank: 2)
!1768 = !DILocation(line: 1106, column: 52, scope: !1762, atomGroup: 5, atomRank: 1)
!1769 = !DILocation(line: 1107, column: 46, scope: !1770)
!1770 = distinct !DILexicalBlock(scope: !1762, file: !6, line: 1106, column: 70)
!1771 = !DILocation(line: 1107, column: 55, scope: !1770)
!1772 = !DILocation(line: 1107, column: 63, scope: !1770)
!1773 = !DILocation(line: 1107, column: 69, scope: !1770)
!1774 = !DILocation(line: 1107, column: 75, scope: !1770)
!1775 = !DILocation(line: 1107, column: 86, scope: !1770)
!1776 = !DILocation(line: 1107, column: 78, scope: !1770)
!1777 = !DILocation(line: 1108, column: 36, scope: !1770)
!1778 = !DILocation(line: 1108, column: 48, scope: !1770)
!1779 = !DILocation(line: 1108, column: 59, scope: !1770)
!1780 = !DILocation(line: 1108, column: 35, scope: !1770)
!1781 = !DILocation(line: 1108, column: 68, scope: !1770)
!1782 = !DILocation(line: 1107, column: 17, scope: !1770)
!1783 = !DILocation(line: 1109, column: 13, scope: !1770)
!1784 = !DILocation(line: 1103, column: 27, scope: !1752)
!1785 = !DILocation(line: 1103, column: 27, scope: !1752, atomGroup: 6, atomRank: 3)
!1786 = !DILocation(line: 1103, column: 24, scope: !1752, atomGroup: 6, atomRank: 2)
!1787 = !DILocation(line: 1103, column: 14, scope: !1752, atomGroup: 1, atomRank: 1)
!1788 = !DILocation(line: 1103, column: 5, scope: !1734, atomGroup: 2, atomRank: 1)
!1789 = distinct !{!1789, !1790, !1791}
!1790 = !DILocation(line: 1103, column: 5, scope: !1734)
!1791 = !DILocation(line: 1111, column: 5, scope: !1734)
!1792 = !DILocation(line: 1112, column: 1, scope: !1734)
!1793 = !DILocation(line: 1112, column: 1, scope: !1734, atomGroup: 8, atomRank: 1)
!1794 = distinct !DISubprogram(name: "EftBubble_EmitBody", scope: !6, file: !6, line: 737, type: !1795, scopeLine: 737, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1797, keyInstructions: true)
!1795 = !DISubroutineType(types: !1796)
!1796 = !{null, !13, !13, !13}
!1797 = !{!1798, !1799, !1800, !1801, !1810, !1811, !1812, !1813, !1814, !1815, !1816, !1817, !1818, !1819, !1820, !1821, !1822, !1823, !1824, !1825, !1833, !1834, !1835, !1837, !1838, !1839, !1840, !1841, !1842, !1843, !1844, !1845, !1846, !1847, !1848, !1849}
!1798 = !DILocalVariable(name: "objId", arg: 1, scope: !1794, file: !6, line: 737, type: !13)
!1799 = !DILocalVariable(name: "chance", arg: 2, scope: !1794, file: !6, line: 737, type: !13)
!1800 = !DILocalVariable(name: "view", arg: 3, scope: !1794, file: !6, line: 737, type: !13)
!1801 = !DILocalVariable(name: "bones", scope: !1794, file: !6, line: 739, type: !1802)
!1802 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1803, size: 1280, elements: !1808)
!1803 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBubbleBone", file: !6, line: 732, baseType: !1804)
!1804 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBubbleBone", file: !6, line: 729, size: 64, elements: !1805)
!1805 = !{!1806, !1807}
!1806 = !DIDerivedType(tag: DW_TAG_member, name: "from", scope: !1804, file: !6, line: 730, baseType: !13, size: 32)
!1807 = !DIDerivedType(tag: DW_TAG_member, name: "to", scope: !1804, file: !6, line: 731, baseType: !13, size: 32, offset: 32)
!1808 = !{!1809}
!1809 = !DISubrange(count: 20)
!1810 = !DILocalVariable(name: "a", scope: !1794, file: !6, line: 761, type: !113)
!1811 = !DILocalVariable(name: "dir", scope: !1794, file: !6, line: 762, type: !113)
!1812 = !DILocalVariable(name: "base", scope: !1794, file: !6, line: 763, type: !113)
!1813 = !DILocalVariable(name: "step", scope: !1794, file: !6, line: 764, type: !113)
!1814 = !DILocalVariable(name: "b", scope: !1794, file: !6, line: 765, type: !113)
!1815 = !DILocalVariable(name: "vel", scope: !1794, file: !6, line: 766, type: !113)
!1816 = !DILocalVariable(name: "spacing", scope: !1794, file: !6, line: 767, type: !43)
!1817 = !DILocalVariable(name: "len", scope: !1794, file: !6, line: 768, type: !43)
!1818 = !DILocalVariable(name: "size", scope: !1794, file: !6, line: 769, type: !43)
!1819 = !DILocalVariable(name: "amp", scope: !1794, file: !6, line: 770, type: !43)
!1820 = !DILocalVariable(name: "rise", scope: !1794, file: !6, line: 771, type: !43)
!1821 = !DILocalVariable(name: "life", scope: !1794, file: !6, line: 772, type: !43)
!1822 = !DILocalVariable(name: "i", scope: !1794, file: !6, line: 773, type: !13)
!1823 = !DILocalVariable(name: "j", scope: !1794, file: !6, line: 774, type: !13)
!1824 = !DILocalVariable(name: "n", scope: !1794, file: !6, line: 775, type: !13)
!1825 = !DILocalVariable(name: "__r2l20", scope: !1826, file: !6, line: 809, type: !44)
!1826 = distinct !DILexicalBlock(scope: !1827, file: !6, line: 809, column: 18)
!1827 = distinct !DILexicalBlock(scope: !1828, file: !6, line: 801, column: 44)
!1828 = distinct !DILexicalBlock(scope: !1829, file: !6, line: 801, column: 17)
!1829 = distinct !DILexicalBlock(scope: !1830, file: !6, line: 800, column: 33)
!1830 = distinct !DILexicalBlock(scope: !1831, file: !6, line: 800, column: 9)
!1831 = distinct !DILexicalBlock(scope: !1832, file: !6, line: 782, column: 30)
!1832 = distinct !DILexicalBlock(scope: !1794, file: !6, line: 782, column: 5)
!1833 = !DILocalVariable(name: "__r2l21", scope: !1826, file: !6, line: 809, type: !374)
!1834 = !DILocalVariable(name: "__r2l22", scope: !1826, file: !6, line: 809, type: !374)
!1835 = !DILocalVariable(name: "__r2l23", scope: !1836, file: !6, line: 813, type: !43)
!1836 = distinct !DILexicalBlock(scope: !1827, file: !6, line: 813, column: 18)
!1837 = !DILocalVariable(name: "__r2l24", scope: !1836, file: !6, line: 813, type: !44)
!1838 = !DILocalVariable(name: "__r2l25", scope: !1836, file: !6, line: 813, type: !13)
!1839 = !DILocalVariable(name: "__r2l26", scope: !1836, file: !6, line: 813, type: !13)
!1840 = !DILocalVariable(name: "__r2l27", scope: !1836, file: !6, line: 813, type: !43)
!1841 = !DILocalVariable(name: "__r2l28", scope: !1836, file: !6, line: 813, type: !44)
!1842 = !DILocalVariable(name: "__r2l29", scope: !1836, file: !6, line: 813, type: !44)
!1843 = !DILocalVariable(name: "__r2l30", scope: !1836, file: !6, line: 813, type: !43)
!1844 = !DILocalVariable(name: "__r2l31", scope: !1836, file: !6, line: 813, type: !44)
!1845 = !DILocalVariable(name: "__r2l32", scope: !1836, file: !6, line: 813, type: !44)
!1846 = !DILocalVariable(name: "__r2l33", scope: !1836, file: !6, line: 813, type: !43)
!1847 = !DILocalVariable(name: "__r2l34", scope: !1836, file: !6, line: 813, type: !44)
!1848 = !DILocalVariable(name: "__r2l35", scope: !1836, file: !6, line: 813, type: !113)
!1849 = !DILocalVariable(name: "__r2l36", scope: !1836, file: !6, line: 813, type: !113)
!1850 = distinct !DIAssignID()
!1851 = !DILocation(line: 0, scope: !1794)
!1852 = distinct !DIAssignID()
!1853 = distinct !DIAssignID()
!1854 = distinct !DIAssignID()
!1855 = distinct !DIAssignID()
!1856 = distinct !DIAssignID()
!1857 = distinct !DIAssignID()
!1858 = !DILocation(line: 0, scope: !1836)
!1859 = distinct !DIAssignID()
!1860 = !DILocation(line: 761, column: 5, scope: !1794)
!1861 = !DILocation(line: 762, column: 5, scope: !1794)
!1862 = !DILocation(line: 763, column: 5, scope: !1794)
!1863 = !DILocation(line: 764, column: 5, scope: !1794)
!1864 = !DILocation(line: 765, column: 5, scope: !1794)
!1865 = !DILocation(line: 766, column: 5, scope: !1794)
!1866 = !DILocation(line: 777, column: 5, scope: !1794)
!1867 = !DILocation(line: 778, column: 15, scope: !1794)
!1868 = !DILocation(line: 778, column: 43, scope: !1794, atomGroup: 2, atomRank: 2)
!1869 = !DILocation(line: 779, column: 17, scope: !1870, atomGroup: 3, atomRank: 2)
!1870 = distinct !DILexicalBlock(scope: !1794, file: !6, line: 779, column: 9)
!1871 = !DILocation(line: 779, column: 17, scope: !1870, atomGroup: 3, atomRank: 1)
!1872 = !DILocation(line: 782, column: 5, scope: !1794, atomGroup: 175, atomRank: 1)
!1873 = !DILocation(line: 783, column: 38, scope: !1831)
!1874 = !DILocation(line: 783, column: 47, scope: !1831)
!1875 = !DILocation(line: 783, column: 9, scope: !1831)
!1876 = !DILocation(line: 784, column: 9, scope: !1831)
!1877 = !DILocation(line: 785, column: 25, scope: !1878, atomGroup: 8, atomRank: 2)
!1878 = distinct !DILexicalBlock(scope: !1831, file: !6, line: 785, column: 13)
!1879 = !DILocation(line: 785, column: 25, scope: !1878, atomGroup: 8, atomRank: 1)
!1880 = !DILocation(line: 785, column: 22, scope: !1878)
!1881 = !DILocation(line: 786, column: 13, scope: !1882)
!1882 = distinct !DILexicalBlock(scope: !1878, file: !6, line: 785, column: 31)
!1883 = !DILocation(line: 787, column: 13, scope: !1882)
!1884 = !DILocation(line: 788, column: 19, scope: !1882, atomGroup: 9, atomRank: 2)
!1885 = !DILocation(line: 789, column: 25, scope: !1886, atomGroup: 10, atomRank: 2)
!1886 = distinct !DILexicalBlock(scope: !1882, file: !6, line: 789, column: 17)
!1887 = !DILocation(line: 789, column: 25, scope: !1886, atomGroup: 10, atomRank: 1)
!1888 = !DILocation(line: 790, column: 25, scope: !1889)
!1889 = distinct !DILexicalBlock(scope: !1886, file: !6, line: 789, column: 32)
!1890 = !DILocation(line: 790, column: 35, scope: !1889, atomGroup: 11, atomRank: 3)
!1891 = !DILocation(line: 790, column: 21, scope: !1889, atomGroup: 11, atomRank: 2)
!1892 = !DILocation(line: 791, column: 55, scope: !1889)
!1893 = !DILocation(line: 791, column: 53, scope: !1889)
!1894 = !DILocation(line: 791, column: 17, scope: !1889)
!1895 = !DILocation(line: 800, column: 23, scope: !1830, atomGroup: 172, atomRank: 1)
!1896 = !DILocation(line: 800, column: 9, scope: !1831, atomGroup: 173, atomRank: 1)
!1897 = !DILocation(line: 0, scope: !1878)
!1898 = !DILocation(line: 800, column: 9, scope: !1831)
!1899 = !DILocation(line: 801, column: 17, scope: !1828)
!1900 = !DILocation(line: 801, column: 29, scope: !1828)
!1901 = !DILocation(line: 801, column: 38, scope: !1828, atomGroup: 17, atomRank: 2)
!1902 = !DILocation(line: 801, column: 38, scope: !1828, atomGroup: 17, atomRank: 1)
!1903 = !DILocation(line: 802, column: 30, scope: !1827)
!1904 = !DILocation(line: 802, column: 25, scope: !1827)
!1905 = !DILocation(line: 802, column: 42, scope: !1827)
!1906 = !DILocation(line: 802, column: 57, scope: !1827)
!1907 = !DILocation(line: 802, column: 73, scope: !1827, atomGroup: 18, atomRank: 2)
!1908 = !DILocation(line: 803, column: 29, scope: !1827)
!1909 = !DILocation(line: 803, column: 24, scope: !1827)
!1910 = !DILocation(line: 803, column: 41, scope: !1827)
!1911 = !DILocation(line: 803, column: 56, scope: !1827)
!1912 = !DILocation(line: 803, column: 72, scope: !1827, atomGroup: 19, atomRank: 2)
!1913 = !DILocation(line: 804, column: 30, scope: !1827)
!1914 = !DILocation(line: 804, column: 25, scope: !1827)
!1915 = !DILocation(line: 804, column: 42, scope: !1827)
!1916 = !DILocation(line: 804, column: 57, scope: !1827)
!1917 = !DILocation(line: 804, column: 76, scope: !1827, atomGroup: 20, atomRank: 2)
!1918 = !DILocation(line: 805, column: 30, scope: !1827)
!1919 = !DILocation(line: 805, column: 25, scope: !1827)
!1920 = !DILocation(line: 805, column: 42, scope: !1827)
!1921 = !DILocation(line: 805, column: 57, scope: !1827)
!1922 = !DILocation(line: 805, column: 73, scope: !1827, atomGroup: 21, atomRank: 2)
!1923 = !DILocation(line: 806, column: 25, scope: !1827)
!1924 = !DILocation(line: 806, column: 53, scope: !1827)
!1925 = !DILocation(line: 806, column: 22, scope: !1827, atomGroup: 22, atomRank: 2)
!1926 = !DILocation(line: 807, column: 24, scope: !1827)
!1927 = !DILocation(line: 807, column: 52, scope: !1827)
!1928 = !DILocation(line: 807, column: 21, scope: !1827, atomGroup: 23, atomRank: 2)
!1929 = !DILocation(line: 808, column: 25, scope: !1827)
!1930 = !DILocation(line: 808, column: 53, scope: !1827)
!1931 = !DILocation(line: 808, column: 22, scope: !1827, atomGroup: 24, atomRank: 2)
!1932 = !DILocation(line: 809, column: 49, scope: !1826)
!1933 = !DILocation(line: 809, column: 44, scope: !1826)
!1934 = !DILocation(line: 809, column: 61, scope: !1826)
!1935 = !DILocation(line: 809, column: 76, scope: !1826)
!1936 = !DILocation(line: 809, column: 92, scope: !1826, atomGroup: 25, atomRank: 2)
!1937 = !DILocation(line: 0, scope: !1826)
!1938 = !DILocation(line: 809, column: 170, scope: !1826)
!1939 = !DILocation(line: 810, column: 28, scope: !1827)
!1940 = !DILocation(line: 810, column: 32, scope: !1827)
!1941 = !DILocation(line: 810, column: 41, scope: !1827)
!1942 = !DILocation(line: 810, column: 34, scope: !1827)
!1943 = !DILocation(line: 810, column: 30, scope: !1827, atomGroup: 28, atomRank: 2)
!1944 = !DILocation(line: 810, column: 21, scope: !1827, atomGroup: 28, atomRank: 1)
!1945 = distinct !DIAssignID()
!1946 = !DILocation(line: 811, column: 28, scope: !1827)
!1947 = !DILocation(line: 811, column: 41, scope: !1827)
!1948 = !DILocation(line: 811, column: 34, scope: !1827)
!1949 = !DILocation(line: 811, column: 30, scope: !1827, atomGroup: 29, atomRank: 2)
!1950 = !DILocation(line: 811, column: 21, scope: !1827, atomGroup: 29, atomRank: 1)
!1951 = distinct !DIAssignID()
!1952 = !DILocation(line: 812, column: 28, scope: !1827)
!1953 = !DILocation(line: 812, column: 41, scope: !1827)
!1954 = !DILocation(line: 812, column: 34, scope: !1827)
!1955 = !DILocation(line: 812, column: 30, scope: !1827, atomGroup: 30, atomRank: 2)
!1956 = !DILocation(line: 812, column: 21, scope: !1827, atomGroup: 30, atomRank: 1)
!1957 = distinct !DIAssignID()
!1958 = !DILocation(line: 813, column: 208, scope: !1836)
!1959 = !DILocation(line: 813, column: 203, scope: !1836)
!1960 = !DILocation(line: 813, column: 220, scope: !1836)
!1961 = !DILocation(line: 813, column: 235, scope: !1836, atomGroup: 36, atomRank: 2)
!1962 = !DILocation(line: 813, column: 351, scope: !1836)
!1963 = !DILocation(line: 813, column: 346, scope: !1836)
!1964 = !DILocation(line: 813, column: 363, scope: !1836)
!1965 = !DILocation(line: 813, column: 378, scope: !1836, atomGroup: 39, atomRank: 2)
!1966 = !DILocation(line: 813, column: 563, scope: !1836)
!1967 = !DILocation(line: 813, column: 530, scope: !1836, atomGroup: 43, atomRank: 1)
!1968 = distinct !DIAssignID()
!1969 = !DILocation(line: 813, column: 559, scope: !1836, atomGroup: 44, atomRank: 1)
!1970 = distinct !DIAssignID()
!1971 = !DILocation(line: 814, column: 13, scope: !1827)
!1972 = !DILocation(line: 800, column: 29, scope: !1830, atomGroup: 45, atomRank: 2)
!1973 = !DILocation(line: 800, column: 23, scope: !1830, atomGroup: 15, atomRank: 1)
!1974 = !DILocation(line: 800, column: 9, scope: !1831, atomGroup: 16, atomRank: 1)
!1975 = distinct !{!1975, !1898, !1976}
!1976 = !DILocation(line: 815, column: 9, scope: !1831)
!1977 = !DILocation(line: 782, column: 26, scope: !1832, atomGroup: 47, atomRank: 2)
!1978 = !DILocation(line: 782, column: 19, scope: !1832, atomGroup: 6, atomRank: 1)
!1979 = !DILocation(line: 782, column: 5, scope: !1794, atomGroup: 7, atomRank: 1)
!1980 = distinct !{!1980, !1981, !1982}
!1981 = !DILocation(line: 782, column: 5, scope: !1794)
!1982 = !DILocation(line: 816, column: 5, scope: !1794)
!1983 = !DILocation(line: 817, column: 1, scope: !1794)
!1984 = !DILocation(line: 817, column: 1, scope: !1794, atomGroup: 49, atomRank: 1)
!1985 = !DISubprogram(name: "BtlCharApi_GetDir", scope: !6, file: !6, line: 160, type: !1986, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1986 = !DISubroutineType(types: !1987)
!1987 = !{null, !13, !374}
!1988 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !6, file: !6, line: 158, type: !1161, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1989 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !6, file: !6, line: 162, type: !1990, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1990 = !DISubroutineType(types: !1991)
!1991 = !{null, !13, !13, !374}
!1992 = !DISubprogram(name: "Vec4_Copy", scope: !6, file: !6, line: 88, type: !1993, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1993 = !DISubroutineType(types: !1994)
!1994 = !{null, !374, !374}
!1995 = !DISubprogram(name: "Vec4_Sub", scope: !6, file: !6, line: 91, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1996 = !DISubprogram(name: "Vec3_Length", scope: !6, file: !6, line: 96, type: !1997, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1997 = !DISubroutineType(types: !1998)
!1998 = !{!43, !374}
!1999 = !DISubprogram(name: "Vec3_Scale", scope: !6, file: !6, line: 93, type: !2000, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2000 = !DISubroutineType(types: !2001)
!2001 = !{null, !374, !374, !43}
!2002 = !DISubprogram(name: "Port_Rand", scope: !6, file: !6, line: 81, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2003 = !DISubprogram(name: "Vec4_Scale", scope: !6, file: !6, line: 92, type: !2000, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2004 = distinct !DISubprogram(name: "EftBubble_Add", scope: !6, file: !6, line: 973, type: !2005, scopeLine: 974, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2008, keyInstructions: true)
!2005 = !DISubroutineType(types: !2006)
!2006 = !{null, !2007, !2007, !43, !43, !43, !43, !43, !43, !43, !43, !37, !37, !37, !13, !13, !37, !43, !43, !37}
!2007 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBVec", file: !107, line: 71, baseType: !113, align: 128)
!2008 = !{!2009, !2010, !2011, !2012, !2013, !2014, !2015, !2016, !2017, !2018, !2019, !2020, !2021, !2022, !2023, !2024, !2025, !2026, !2027, !2028}
!2009 = !DILocalVariable(name: "pos", arg: 1, scope: !2004, file: !6, line: 973, type: !2007)
!2010 = !DILocalVariable(name: "vel", arg: 2, scope: !2004, file: !6, line: 973, type: !2007)
!2011 = !DILocalVariable(name: "drag", arg: 3, scope: !2004, file: !6, line: 973, type: !43)
!2012 = !DILocalVariable(name: "size", arg: 4, scope: !2004, file: !6, line: 973, type: !43)
!2013 = !DILocalVariable(name: "alpha", arg: 5, scope: !2004, file: !6, line: 973, type: !43)
!2014 = !DILocalVariable(name: "rot", arg: 6, scope: !2004, file: !6, line: 973, type: !43)
!2015 = !DILocalVariable(name: "rise", arg: 7, scope: !2004, file: !6, line: 973, type: !43)
!2016 = !DILocalVariable(name: "riseGrow", arg: 8, scope: !2004, file: !6, line: 973, type: !43)
!2017 = !DILocalVariable(name: "phase", arg: 9, scope: !2004, file: !6, line: 973, type: !43)
!2018 = !DILocalVariable(name: "amp", arg: 10, scope: !2004, file: !6, line: 974, type: !43)
!2019 = !DILocalVariable(name: "r", arg: 11, scope: !2004, file: !6, line: 974, type: !37)
!2020 = !DILocalVariable(name: "g", arg: 12, scope: !2004, file: !6, line: 974, type: !37)
!2021 = !DILocalVariable(name: "b", arg: 13, scope: !2004, file: !6, line: 974, type: !37)
!2022 = !DILocalVariable(name: "objId", arg: 14, scope: !2004, file: !6, line: 974, type: !13)
!2023 = !DILocalVariable(name: "view", arg: 15, scope: !2004, file: !6, line: 974, type: !13)
!2024 = !DILocalVariable(name: "tex", arg: 16, scope: !2004, file: !6, line: 974, type: !37)
!2025 = !DILocalVariable(name: "phaseStep", arg: 17, scope: !2004, file: !6, line: 974, type: !43)
!2026 = !DILocalVariable(name: "life", arg: 18, scope: !2004, file: !6, line: 974, type: !43)
!2027 = !DILocalVariable(name: "layer", arg: 19, scope: !2004, file: !6, line: 974, type: !37)
!2028 = !DILocalVariable(name: "bub", scope: !2004, file: !6, line: 975, type: !1297)
!2029 = !DILocation(line: 0, scope: !2004)
!2030 = !DILocation(line: 960, column: 36, scope: !2031, inlinedAt: !2037)
!2031 = distinct !DISubprogram(name: "EftBubble_AllocSlot", scope: !6, file: !6, line: 959, type: !2032, scopeLine: 959, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2034, keyInstructions: true)
!2032 = !DISubroutineType(types: !2033)
!2033 = !{!1737}
!2034 = !{!2035, !2036}
!2035 = !DILocalVariable(name: "b", scope: !2031, file: !6, line: 960, type: !1297)
!2036 = !DILocalVariable(name: "i", scope: !2031, file: !6, line: 961, type: !13)
!2037 = distinct !DILocation(line: 975, column: 38, scope: !2004)
!2038 = !DILocation(line: 960, column: 48, scope: !2031, inlinedAt: !2037)
!2039 = !DILocation(line: 960, column: 48, scope: !2031, inlinedAt: !2037, atomGroup: 1, atomRank: 2)
!2040 = !DILocation(line: 0, scope: !2031, inlinedAt: !2037)
!2041 = !DILocation(line: 963, column: 5, scope: !2031, inlinedAt: !2037, atomGroup: 171, atomRank: 1)
!2042 = !DILocation(line: 964, column: 17, scope: !2043, inlinedAt: !2037)
!2043 = distinct !DILexicalBlock(scope: !2044, file: !6, line: 964, column: 13)
!2044 = distinct !DILexicalBlock(scope: !2045, file: !6, line: 963, column: 36)
!2045 = distinct !DILexicalBlock(scope: !2031, file: !6, line: 963, column: 5)
!2046 = !DILocation(line: 964, column: 14, scope: !2043, inlinedAt: !2037, atomGroup: 5, atomRank: 2)
!2047 = !DILocation(line: 964, column: 13, scope: !2043, inlinedAt: !2037, atomGroup: 5, atomRank: 1)
!2048 = !DILocation(line: 965, column: 20, scope: !2049, inlinedAt: !2037)
!2049 = distinct !DILexicalBlock(scope: !2043, file: !6, line: 964, column: 25)
!2050 = !DILocation(line: 965, column: 13, scope: !2049, inlinedAt: !2037)
!2051 = !DILocation(line: 966, column: 13, scope: !2049, inlinedAt: !2037, atomGroup: 6, atomRank: 1)
!2052 = !DILocation(line: 964, column: 14, scope: !2043, inlinedAt: !2037, atomGroup: 275, atomRank: 2)
!2053 = !DILocation(line: 964, column: 13, scope: !2043, inlinedAt: !2037, atomGroup: 275, atomRank: 1)
!2054 = !DILocation(line: 964, column: 14, scope: !2043, inlinedAt: !2037, atomGroup: 280, atomRank: 2)
!2055 = !DILocation(line: 964, column: 13, scope: !2043, inlinedAt: !2037, atomGroup: 280, atomRank: 1)
!2056 = !DILocation(line: 964, column: 14, scope: !2043, inlinedAt: !2037, atomGroup: 285, atomRank: 2)
!2057 = !DILocation(line: 964, column: 13, scope: !2043, inlinedAt: !2037, atomGroup: 285, atomRank: 1)
!2058 = !DILocation(line: 964, column: 14, scope: !2043, inlinedAt: !2037, atomGroup: 290, atomRank: 2)
!2059 = !DILocation(line: 964, column: 13, scope: !2043, inlinedAt: !2037, atomGroup: 290, atomRank: 1)
!2060 = !DILocation(line: 963, column: 27, scope: !2045, inlinedAt: !2037, atomGroup: 291, atomRank: 2)
!2061 = !DILocation(line: 963, column: 32, scope: !2045, inlinedAt: !2037, atomGroup: 292, atomRank: 2)
!2062 = !DILocation(line: 963, column: 19, scope: !2045, inlinedAt: !2037, atomGroup: 293, atomRank: 1)
!2063 = !DILocation(line: 963, column: 5, scope: !2031, inlinedAt: !2037, atomGroup: 294, atomRank: 1)
!2064 = distinct !{!2064, !2065, !2066}
!2065 = !DILocation(line: 963, column: 5, scope: !2031, inlinedAt: !2037)
!2066 = !DILocation(line: 968, column: 5, scope: !2031, inlinedAt: !2037)
!2067 = !DILocation(line: 975, column: 38, scope: !2004, atomGroup: 1, atomRank: 2)
!2068 = !DILocation(line: 977, column: 13, scope: !2069, atomGroup: 2, atomRank: 2)
!2069 = distinct !DILexicalBlock(scope: !2004, file: !6, line: 977, column: 9)
!2070 = !DILocation(line: 977, column: 13, scope: !2069, atomGroup: 2, atomRank: 1)
!2071 = !DILocation(line: 978, column: 13, scope: !2072)
!2072 = distinct !DILexicalBlock(scope: !2073, file: !6, line: 978, column: 13)
!2073 = distinct !DILexicalBlock(scope: !2069, file: !6, line: 977, column: 19)
!2074 = !DILocation(line: 978, column: 25, scope: !2072)
!2075 = !DILocation(line: 978, column: 30, scope: !2072, atomGroup: 3, atomRank: 2)
!2076 = !DILocation(line: 978, column: 30, scope: !2072, atomGroup: 3, atomRank: 1)
!2077 = !DILocation(line: 979, column: 30, scope: !2078, atomGroup: 4, atomRank: 1)
!2078 = distinct !DILexicalBlock(scope: !2072, file: !6, line: 978, column: 36)
!2079 = !DILocation(line: 982, column: 9, scope: !2078)
!2080 = !DILocation(line: 983, column: 37, scope: !2081)
!2081 = distinct !DILexicalBlock(scope: !2072, file: !6, line: 982, column: 16)
!2082 = !DILocation(line: 983, column: 37, scope: !2081, atomGroup: 7, atomRank: 2)
!2083 = !DILocation(line: 0, scope: !2072)
!2084 = !DILocation(line: 986, column: 13, scope: !2085)
!2085 = distinct !DILexicalBlock(scope: !2073, file: !6, line: 986, column: 13)
!2086 = !DILocation(line: 986, column: 25, scope: !2085)
!2087 = !DILocation(line: 986, column: 30, scope: !2085, atomGroup: 9, atomRank: 2)
!2088 = !DILocation(line: 986, column: 30, scope: !2085, atomGroup: 9, atomRank: 1)
!2089 = !DILocation(line: 987, column: 31, scope: !2090)
!2090 = distinct !DILexicalBlock(scope: !2085, file: !6, line: 986, column: 36)
!2091 = !DILocation(line: 987, column: 36, scope: !2090, atomGroup: 10, atomRank: 1)
!2092 = !DILocation(line: 989, column: 9, scope: !2073)
!2093 = !DILocation(line: 988, column: 9, scope: !2090)
!2094 = !DILocation(line: 989, column: 21, scope: !2073)
!2095 = !DILocation(line: 989, column: 26, scope: !2073, atomGroup: 11, atomRank: 1)
!2096 = !DILocation(line: 990, column: 9, scope: !2073)
!2097 = !DILocation(line: 991, column: 25, scope: !2073)
!2098 = !DILocation(line: 991, column: 19, scope: !2073)
!2099 = !DILocation(line: 991, column: 9, scope: !2073)
!2100 = !DILocation(line: 992, column: 18, scope: !2101, atomGroup: 12, atomRank: 2)
!2101 = distinct !DILexicalBlock(scope: !2073, file: !6, line: 992, column: 13)
!2102 = !DILocation(line: 992, column: 18, scope: !2101, atomGroup: 12, atomRank: 1)
!2103 = !DILocation(line: 0, scope: !2101)
!2104 = !DILocation(line: 997, column: 14, scope: !2073)
!2105 = !DILocation(line: 997, column: 18, scope: !2073, atomGroup: 15, atomRank: 1)
!2106 = !DILocation(line: 998, column: 14, scope: !2073)
!2107 = !DILocation(line: 998, column: 19, scope: !2073, atomGroup: 16, atomRank: 1)
!2108 = !DILocation(line: 999, column: 14, scope: !2073)
!2109 = !DILocation(line: 999, column: 20, scope: !2073, atomGroup: 17, atomRank: 1)
!2110 = !DILocation(line: 1000, column: 18, scope: !2111, atomGroup: 18, atomRank: 2)
!2111 = distinct !DILexicalBlock(scope: !2073, file: !6, line: 1000, column: 13)
!2112 = !DILocation(line: 1000, column: 18, scope: !2111, atomGroup: 18, atomRank: 1)
!2113 = !DILocation(line: 1003, column: 30, scope: !2114)
!2114 = distinct !DILexicalBlock(scope: !2111, file: !6, line: 1002, column: 16)
!2115 = !DILocation(line: 1003, column: 45, scope: !2114)
!2116 = !DILocation(line: 1003, column: 37, scope: !2114, atomGroup: 20, atomRank: 2)
!2117 = !DILocation(line: 0, scope: !2111)
!2118 = !DILocation(line: 1005, column: 14, scope: !2073)
!2119 = !DILocation(line: 1005, column: 19, scope: !2073, atomGroup: 21, atomRank: 1)
!2120 = !DILocation(line: 1006, column: 22, scope: !2121, atomGroup: 22, atomRank: 2)
!2121 = distinct !DILexicalBlock(scope: !2073, file: !6, line: 1006, column: 13)
!2122 = !DILocation(line: 1006, column: 22, scope: !2121, atomGroup: 22, atomRank: 1)
!2123 = !DILocation(line: 0, scope: !2121)
!2124 = !DILocation(line: 1011, column: 14, scope: !2073)
!2125 = !DILocation(line: 1011, column: 20, scope: !2073, atomGroup: 25, atomRank: 1)
!2126 = !DILocation(line: 1012, column: 14, scope: !2073)
!2127 = !DILocation(line: 1012, column: 18, scope: !2073, atomGroup: 26, atomRank: 1)
!2128 = !DILocation(line: 1013, column: 14, scope: !2073)
!2129 = !DILocation(line: 1013, column: 24, scope: !2073, atomGroup: 27, atomRank: 1)
!2130 = !DILocation(line: 1014, column: 14, scope: !2073)
!2131 = !DILocation(line: 1014, column: 16, scope: !2073, atomGroup: 28, atomRank: 1)
!2132 = !DILocation(line: 1015, column: 14, scope: !2073)
!2133 = !DILocation(line: 1015, column: 16, scope: !2073, atomGroup: 29, atomRank: 1)
!2134 = !DILocation(line: 1016, column: 14, scope: !2073)
!2135 = !DILocation(line: 1016, column: 16, scope: !2073, atomGroup: 30, atomRank: 1)
!2136 = !DILocation(line: 1017, column: 14, scope: !2073)
!2137 = !DILocation(line: 1017, column: 20, scope: !2073, atomGroup: 31, atomRank: 1)
!2138 = !DILocation(line: 1018, column: 14, scope: !2073)
!2139 = !DILocation(line: 1018, column: 19, scope: !2073, atomGroup: 32, atomRank: 1)
!2140 = !DILocation(line: 1019, column: 14, scope: !2073)
!2141 = !DILocation(line: 1019, column: 18, scope: !2073, atomGroup: 33, atomRank: 1)
!2142 = !DILocation(line: 1020, column: 14, scope: !2073)
!2143 = !DILocation(line: 1020, column: 20, scope: !2073, atomGroup: 34, atomRank: 1)
!2144 = !DILocation(line: 1021, column: 14, scope: !2073)
!2145 = !DILocation(line: 1021, column: 21, scope: !2073, atomGroup: 35, atomRank: 1)
!2146 = !DILocation(line: 1022, column: 9, scope: !2073)
!2147 = !DILocation(line: 1022, column: 21, scope: !2073)
!2148 = !DILocation(line: 1022, column: 26, scope: !2073)
!2149 = !DILocation(line: 1022, column: 26, scope: !2073, atomGroup: 36, atomRank: 2)
!2150 = !DILocation(line: 1022, column: 26, scope: !2073, atomGroup: 36, atomRank: 1)
!2151 = !DILocation(line: 1023, column: 5, scope: !2073)
!2152 = !DILocation(line: 1024, column: 1, scope: !2004, atomGroup: 37, atomRank: 1)
!2153 = distinct !DISubprogram(name: "EftBubble_EmitBurst", scope: !6, file: !6, line: 820, type: !1676, scopeLine: 820, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2154, keyInstructions: true)
!2154 = !{!2155, !2156, !2157, !2158, !2159, !2160, !2161, !2162, !2163, !2164, !2165, !2166, !2167, !2171, !2172, !2173, !2175, !2176, !2177, !2178, !2179, !2180, !2181, !2182, !2183, !2184, !2185, !2186, !2187}
!2155 = !DILocalVariable(name: "objId", arg: 1, scope: !2153, file: !6, line: 820, type: !13)
!2156 = !DILocalVariable(name: "count", arg: 2, scope: !2153, file: !6, line: 820, type: !13)
!2157 = !DILocalVariable(name: "pos", scope: !2153, file: !6, line: 821, type: !113)
!2158 = !DILocalVariable(name: "dir", scope: !2153, file: !6, line: 822, type: !113)
!2159 = !DILocalVariable(name: "p", scope: !2153, file: !6, line: 823, type: !113)
!2160 = !DILocalVariable(name: "size", scope: !2153, file: !6, line: 824, type: !43)
!2161 = !DILocalVariable(name: "rise", scope: !2153, file: !6, line: 825, type: !43)
!2162 = !DILocalVariable(name: "amp", scope: !2153, file: !6, line: 826, type: !43)
!2163 = !DILocalVariable(name: "dist", scope: !2153, file: !6, line: 827, type: !43)
!2164 = !DILocalVariable(name: "rot", scope: !2153, file: !6, line: 828, type: !43)
!2165 = !DILocalVariable(name: "phase", scope: !2153, file: !6, line: 829, type: !43)
!2166 = !DILocalVariable(name: "i", scope: !2153, file: !6, line: 830, type: !13)
!2167 = !DILocalVariable(name: "__r2l37", scope: !2168, file: !6, line: 847, type: !44)
!2168 = distinct !DILexicalBlock(scope: !2169, file: !6, line: 847, column: 10)
!2169 = distinct !DILexicalBlock(scope: !2170, file: !6, line: 834, column: 33)
!2170 = distinct !DILexicalBlock(scope: !2153, file: !6, line: 834, column: 5)
!2171 = !DILocalVariable(name: "__r2l38", scope: !2168, file: !6, line: 847, type: !374)
!2172 = !DILocalVariable(name: "__r2l39", scope: !2168, file: !6, line: 847, type: !374)
!2173 = !DILocalVariable(name: "__r2l40", scope: !2174, file: !6, line: 850, type: !44)
!2174 = distinct !DILexicalBlock(scope: !2169, file: !6, line: 850, column: 10)
!2175 = !DILocalVariable(name: "__r2l41", scope: !2174, file: !6, line: 850, type: !44)
!2176 = !DILocalVariable(name: "__r2l42", scope: !2174, file: !6, line: 850, type: !15)
!2177 = !DILocalVariable(name: "__r2l43", scope: !2174, file: !6, line: 850, type: !13)
!2178 = !DILocalVariable(name: "__r2l44", scope: !2174, file: !6, line: 850, type: !43)
!2179 = !DILocalVariable(name: "__r2l45", scope: !2174, file: !6, line: 850, type: !43)
!2180 = !DILocalVariable(name: "__r2l46", scope: !2174, file: !6, line: 850, type: !44)
!2181 = !DILocalVariable(name: "__r2l47", scope: !2174, file: !6, line: 850, type: !43)
!2182 = !DILocalVariable(name: "__r2l48", scope: !2174, file: !6, line: 850, type: !43)
!2183 = !DILocalVariable(name: "__r2l49", scope: !2174, file: !6, line: 850, type: !44)
!2184 = !DILocalVariable(name: "__r2l50", scope: !2174, file: !6, line: 850, type: !43)
!2185 = !DILocalVariable(name: "__r2l51", scope: !2174, file: !6, line: 850, type: !44)
!2186 = !DILocalVariable(name: "__r2l52", scope: !2174, file: !6, line: 850, type: !113)
!2187 = !DILocalVariable(name: "__r2l53", scope: !2174, file: !6, line: 850, type: !113)
!2188 = distinct !DIAssignID()
!2189 = !DILocation(line: 0, scope: !2153)
!2190 = distinct !DIAssignID()
!2191 = distinct !DIAssignID()
!2192 = distinct !DIAssignID()
!2193 = !DILocation(line: 0, scope: !2174)
!2194 = distinct !DIAssignID()
!2195 = !DILocation(line: 821, column: 5, scope: !2153)
!2196 = !DILocation(line: 822, column: 5, scope: !2153)
!2197 = !DILocation(line: 823, column: 5, scope: !2153)
!2198 = !DILocation(line: 832, column: 5, scope: !2153)
!2199 = !DILocation(line: 833, column: 5, scope: !2153)
!2200 = !DILocation(line: 834, column: 19, scope: !2170, atomGroup: 177, atomRank: 1)
!2201 = !DILocation(line: 834, column: 5, scope: !2153, atomGroup: 178, atomRank: 1)
!2202 = !DILocation(line: 835, column: 22, scope: !2169)
!2203 = !DILocation(line: 835, column: 17, scope: !2169)
!2204 = !DILocation(line: 835, column: 34, scope: !2169)
!2205 = !DILocation(line: 835, column: 49, scope: !2169)
!2206 = !DILocation(line: 835, column: 65, scope: !2169, atomGroup: 4, atomRank: 2)
!2207 = !DILocation(line: 836, column: 22, scope: !2169)
!2208 = !DILocation(line: 836, column: 17, scope: !2169)
!2209 = !DILocation(line: 836, column: 34, scope: !2169)
!2210 = !DILocation(line: 836, column: 49, scope: !2169)
!2211 = !DILocation(line: 836, column: 68, scope: !2169, atomGroup: 5, atomRank: 2)
!2212 = !DILocation(line: 837, column: 21, scope: !2169)
!2213 = !DILocation(line: 837, column: 16, scope: !2169)
!2214 = !DILocation(line: 837, column: 33, scope: !2169)
!2215 = !DILocation(line: 837, column: 48, scope: !2169)
!2216 = !DILocation(line: 837, column: 64, scope: !2169, atomGroup: 6, atomRank: 2)
!2217 = !DILocation(line: 838, column: 22, scope: !2169)
!2218 = !DILocation(line: 838, column: 17, scope: !2169)
!2219 = !DILocation(line: 838, column: 34, scope: !2169)
!2220 = !DILocation(line: 838, column: 49, scope: !2169, atomGroup: 7, atomRank: 2)
!2221 = !DILocation(line: 839, column: 17, scope: !2169)
!2222 = !DILocation(line: 839, column: 45, scope: !2169)
!2223 = !DILocation(line: 839, column: 14, scope: !2169, atomGroup: 8, atomRank: 2)
!2224 = !DILocation(line: 840, column: 17, scope: !2169)
!2225 = !DILocation(line: 840, column: 45, scope: !2169)
!2226 = !DILocation(line: 840, column: 14, scope: !2169, atomGroup: 9, atomRank: 2)
!2227 = !DILocation(line: 841, column: 16, scope: !2169)
!2228 = !DILocation(line: 841, column: 44, scope: !2169)
!2229 = !DILocation(line: 841, column: 13, scope: !2169, atomGroup: 10, atomRank: 2)
!2230 = !DILocation(line: 842, column: 17, scope: !2169)
!2231 = !DILocation(line: 842, column: 45, scope: !2169)
!2232 = !DILocation(line: 842, column: 14, scope: !2169, atomGroup: 11, atomRank: 2)
!2233 = !DILocation(line: 844, column: 9, scope: !2169)
!2234 = !DILocation(line: 845, column: 9, scope: !2169)
!2235 = !DILocation(line: 846, column: 9, scope: !2169)
!2236 = !DILocation(line: 847, column: 41, scope: !2168)
!2237 = !DILocation(line: 847, column: 36, scope: !2168)
!2238 = !DILocation(line: 847, column: 53, scope: !2168)
!2239 = !DILocation(line: 847, column: 68, scope: !2168)
!2240 = !DILocation(line: 847, column: 84, scope: !2168, atomGroup: 12, atomRank: 2)
!2241 = !DILocation(line: 0, scope: !2168)
!2242 = !DILocation(line: 847, column: 162, scope: !2168)
!2243 = !DILocation(line: 848, column: 21, scope: !2169)
!2244 = !DILocation(line: 848, column: 16, scope: !2169)
!2245 = !DILocation(line: 848, column: 33, scope: !2169)
!2246 = !DILocation(line: 848, column: 48, scope: !2169, atomGroup: 15, atomRank: 2)
!2247 = !DILocation(line: 849, column: 23, scope: !2169)
!2248 = !DILocation(line: 849, column: 18, scope: !2169)
!2249 = !DILocation(line: 849, column: 35, scope: !2169)
!2250 = !DILocation(line: 849, column: 50, scope: !2169, atomGroup: 16, atomRank: 2)
!2251 = !DILocation(line: 850, column: 117, scope: !2174)
!2252 = !DILocation(line: 850, column: 129, scope: !2174)
!2253 = !DILocation(line: 850, column: 116, scope: !2174)
!2254 = !DILocation(line: 850, column: 500, scope: !2174)
!2255 = !DILocation(line: 850, column: 467, scope: !2174, atomGroup: 29, atomRank: 1)
!2256 = distinct !DIAssignID()
!2257 = !DILocation(line: 850, column: 496, scope: !2174, atomGroup: 30, atomRank: 1)
!2258 = distinct !DIAssignID()
!2259 = !DILocation(line: 850, column: 116, scope: !2174, atomGroup: 19, atomRank: 2)
!2260 = !DILocation(line: 834, column: 29, scope: !2170, atomGroup: 31, atomRank: 2)
!2261 = !DILocation(line: 834, column: 19, scope: !2170, atomGroup: 2, atomRank: 1)
!2262 = !DILocation(line: 834, column: 5, scope: !2153, atomGroup: 3, atomRank: 1)
!2263 = distinct !{!2263, !2264, !2265}
!2264 = !DILocation(line: 834, column: 5, scope: !2153)
!2265 = !DILocation(line: 851, column: 5, scope: !2153)
!2266 = !DILocation(line: 852, column: 1, scope: !2153)
!2267 = !DILocation(line: 852, column: 1, scope: !2153, atomGroup: 33, atomRank: 1)
!2268 = !DISubprogram(name: "BtlCharApi_GetPos", scope: !6, file: !6, line: 159, type: !1986, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2269 = distinct !DISubprogram(name: "EftBubble_RandDir", scope: !6, file: !6, line: 1135, type: !2270, scopeLine: 1135, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2272, keyInstructions: true)
!2270 = !DISubroutineType(types: !2271)
!2271 = !{null, !2007}
!2272 = !{!2273, !2274, !2275, !2276, !2278, !2279}
!2273 = !DILocalVariable(name: "v", arg: 1, scope: !2269, file: !6, line: 1135, type: !2007)
!2274 = !DILocalVariable(name: "m", scope: !2269, file: !6, line: 1136, type: !134)
!2275 = !DILocalVariable(name: "a", scope: !2269, file: !6, line: 1137, type: !43)
!2276 = !DILocalVariable(name: "__r2l68", scope: !2277, file: !6, line: 1145, type: !43)
!2277 = distinct !DILexicalBlock(scope: !2269, file: !6, line: 1145, column: 6)
!2278 = !DILocalVariable(name: "__r2l69", scope: !2277, file: !6, line: 1145, type: !663)
!2279 = !DILocalVariable(name: "__r2l70", scope: !2277, file: !6, line: 1145, type: !663)
!2280 = distinct !DIAssignID()
!2281 = !DILocation(line: 0, scope: !2269)
!2282 = !DILocation(line: 1136, column: 5, scope: !2269)
!2283 = !DILocation(line: 1139, column: 15, scope: !2269)
!2284 = !DILocation(line: 1139, column: 10, scope: !2269)
!2285 = !DILocation(line: 1139, column: 27, scope: !2269)
!2286 = !DILocation(line: 1139, column: 42, scope: !2269, atomGroup: 1, atomRank: 2)
!2287 = !DILocation(line: 1140, column: 11, scope: !2269, atomGroup: 2, atomRank: 2)
!2288 = !DILocation(line: 1140, column: 9, scope: !2269, atomGroup: 2, atomRank: 1)
!2289 = !DILocation(line: 1141, column: 11, scope: !2269, atomGroup: 3, atomRank: 2)
!2290 = !DILocation(line: 1141, column: 7, scope: !2269)
!2291 = !DILocation(line: 1141, column: 9, scope: !2269, atomGroup: 3, atomRank: 1)
!2292 = !DILocation(line: 1142, column: 13, scope: !2269)
!2293 = !DILocation(line: 1142, column: 15, scope: !2269, atomGroup: 5, atomRank: 1)
!2294 = !DILocation(line: 1142, column: 7, scope: !2269)
!2295 = !DILocation(line: 1142, column: 9, scope: !2269, atomGroup: 4, atomRank: 1)
!2296 = !DILocation(line: 1143, column: 15, scope: !2269)
!2297 = !DILocation(line: 1143, column: 10, scope: !2269)
!2298 = !DILocation(line: 1143, column: 27, scope: !2269)
!2299 = !DILocation(line: 1143, column: 42, scope: !2269, atomGroup: 6, atomRank: 2)
!2300 = !DILocation(line: 1144, column: 5, scope: !2269)
!2301 = !DILocation(line: 1145, column: 31, scope: !2277, atomGroup: 7, atomRank: 2)
!2302 = !DILocation(line: 0, scope: !2277)
!2303 = !DILocation(line: 1145, column: 110, scope: !2277)
!2304 = !DILocation(line: 1146, column: 5, scope: !2269)
!2305 = !DILocation(line: 1147, column: 1, scope: !2269)
!2306 = !DILocation(line: 1147, column: 1, scope: !2269, atomGroup: 10, atomRank: 1)
!2307 = !DISubprogram(name: "Vec4_Add", scope: !6, file: !6, line: 89, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2308 = distinct !DISubprogram(name: "EftBubble_EmitCamera", scope: !6, file: !6, line: 855, type: !2309, scopeLine: 855, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2311, keyInstructions: true)
!2309 = !DISubroutineType(types: !2310)
!2310 = !{null, !13}
!2311 = !{!2312, !2313, !2314, !2315, !2316, !2318, !2319, !2320, !2321, !2322, !2324, !2325, !2326, !2327, !2328, !2329, !2330, !2331, !2332, !2333, !2334, !2335, !2336}
!2312 = !DILocalVariable(name: "view", arg: 1, scope: !2308, file: !6, line: 855, type: !13)
!2313 = !DILocalVariable(name: "pos", scope: !2308, file: !6, line: 856, type: !113)
!2314 = !DILocalVariable(name: "tmp", scope: !2308, file: !6, line: 857, type: !113)
!2315 = !DILocalVariable(name: "m", scope: !2308, file: !6, line: 858, type: !134)
!2316 = !DILocalVariable(name: "v", scope: !2308, file: !6, line: 859, type: !2317)
!2317 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !130, size: 32)
!2318 = !DILocalVariable(name: "x", scope: !2308, file: !6, line: 860, type: !43)
!2319 = !DILocalVariable(name: "y", scope: !2308, file: !6, line: 861, type: !43)
!2320 = !DILocalVariable(name: "size", scope: !2308, file: !6, line: 862, type: !43)
!2321 = !DILocalVariable(name: "tex", scope: !2308, file: !6, line: 863, type: !13)
!2322 = !DILocalVariable(name: "__r2l54", scope: !2323, file: !6, line: 882, type: !44)
!2323 = distinct !DILexicalBlock(scope: !2308, file: !6, line: 882, column: 6)
!2324 = !DILocalVariable(name: "__r2l55", scope: !2323, file: !6, line: 882, type: !44)
!2325 = !DILocalVariable(name: "__r2l56", scope: !2323, file: !6, line: 882, type: !13)
!2326 = !DILocalVariable(name: "__r2l57", scope: !2323, file: !6, line: 882, type: !13)
!2327 = !DILocalVariable(name: "__r2l58", scope: !2323, file: !6, line: 882, type: !44)
!2328 = !DILocalVariable(name: "__r2l59", scope: !2323, file: !6, line: 882, type: !44)
!2329 = !DILocalVariable(name: "__r2l60", scope: !2323, file: !6, line: 882, type: !44)
!2330 = !DILocalVariable(name: "__r2l61", scope: !2323, file: !6, line: 882, type: !44)
!2331 = !DILocalVariable(name: "__r2l62", scope: !2323, file: !6, line: 882, type: !44)
!2332 = !DILocalVariable(name: "__r2l63", scope: !2323, file: !6, line: 882, type: !44)
!2333 = !DILocalVariable(name: "__r2l64", scope: !2323, file: !6, line: 882, type: !43)
!2334 = !DILocalVariable(name: "__r2l65", scope: !2323, file: !6, line: 882, type: !44)
!2335 = !DILocalVariable(name: "__r2l66", scope: !2323, file: !6, line: 882, type: !113)
!2336 = !DILocalVariable(name: "__r2l67", scope: !2323, file: !6, line: 882, type: !113)
!2337 = distinct !DIAssignID()
!2338 = !DILocation(line: 0, scope: !2308)
!2339 = distinct !DIAssignID()
!2340 = distinct !DIAssignID()
!2341 = distinct !DIAssignID()
!2342 = !DILocation(line: 0, scope: !2323)
!2343 = distinct !DIAssignID()
!2344 = !DILocation(line: 856, column: 5, scope: !2308)
!2345 = !DILocation(line: 857, column: 5, scope: !2308)
!2346 = !DILocation(line: 858, column: 5, scope: !2308)
!2347 = !DILocation(line: 859, column: 36, scope: !2308)
!2348 = !DILocation(line: 859, column: 45, scope: !2308)
!2349 = !DILocation(line: 859, column: 36, scope: !2308, atomGroup: 1, atomRank: 2)
!2350 = !DILocation(line: 865, column: 27, scope: !2308)
!2351 = !DILocation(line: 865, column: 23, scope: !2308)
!2352 = !DILocation(line: 865, column: 5, scope: !2308)
!2353 = !DILocation(line: 866, column: 46, scope: !2308)
!2354 = !DILocation(line: 866, column: 5, scope: !2308)
!2355 = !DILocation(line: 867, column: 30, scope: !2308)
!2356 = !DILocation(line: 867, column: 26, scope: !2308)
!2357 = !DILocation(line: 867, column: 5, scope: !2308)
!2358 = !DILocation(line: 868, column: 9, scope: !2308)
!2359 = !DILocation(line: 868, column: 11, scope: !2308)
!2360 = !DILocation(line: 868, column: 11, scope: !2308, atomGroup: 2, atomRank: 2)
!2361 = !DILocation(line: 868, column: 11, scope: !2308, atomGroup: 2, atomRank: 1)
!2362 = distinct !DIAssignID()
!2363 = !DILocation(line: 869, column: 10, scope: !2308)
!2364 = !DILocation(line: 869, column: 22, scope: !2308)
!2365 = !DILocation(line: 869, column: 29, scope: !2308)
!2366 = !DILocation(line: 869, column: 9, scope: !2308)
!2367 = !DILocation(line: 869, column: 37, scope: !2308, atomGroup: 3, atomRank: 2)
!2368 = !DILocation(line: 870, column: 10, scope: !2308)
!2369 = !DILocation(line: 870, column: 22, scope: !2308)
!2370 = !DILocation(line: 870, column: 29, scope: !2308)
!2371 = !DILocation(line: 870, column: 9, scope: !2308)
!2372 = !DILocation(line: 870, column: 37, scope: !2308, atomGroup: 4, atomRank: 2)
!2373 = !DILocation(line: 871, column: 5, scope: !2308)
!2374 = !DILocation(line: 872, column: 5, scope: !2308)
!2375 = !DILocation(line: 873, column: 46, scope: !2308)
!2376 = !DILocation(line: 873, column: 5, scope: !2308)
!2377 = !DILocation(line: 874, column: 5, scope: !2308)
!2378 = !DILocation(line: 875, column: 9, scope: !2379)
!2379 = distinct !DILexicalBlock(scope: !2308, file: !6, line: 875, column: 9)
!2380 = !DILocation(line: 875, column: 21, scope: !2379)
!2381 = !DILocation(line: 875, column: 25, scope: !2379, atomGroup: 5, atomRank: 2)
!2382 = !DILocation(line: 0, scope: !2379)
!2383 = !DILocation(line: 882, column: 216, scope: !2323)
!2384 = !DILocation(line: 882, column: 211, scope: !2323)
!2385 = !DILocation(line: 882, column: 228, scope: !2323)
!2386 = !DILocation(line: 882, column: 243, scope: !2323, atomGroup: 15, atomRank: 2)
!2387 = !DILocation(line: 882, column: 540, scope: !2323)
!2388 = !DILocation(line: 882, column: 491, scope: !2323, atomGroup: 22, atomRank: 1)
!2389 = distinct !DIAssignID()
!2390 = !DILocation(line: 882, column: 534, scope: !2323, atomGroup: 23, atomRank: 1)
!2391 = distinct !DIAssignID()
!2392 = !DILocation(line: 883, column: 1, scope: !2308)
!2393 = !DILocation(line: 883, column: 1, scope: !2308, atomGroup: 24, atomRank: 1)
!2394 = !DISubprogram(name: "Battle_GetWork", scope: !6, file: !6, line: 140, type: !2395, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2395 = !DISubroutineType(types: !2396)
!2396 = !{!2397}
!2397 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2398, size: 64)
!2398 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBBattle", file: !6, line: 32, baseType: !2399)
!2399 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftBBattle", file: !6, line: 29, size: 53184, elements: !2400)
!2400 = !{!2401, !2405}
!2401 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2399, file: !6, line: 30, baseType: !2402, size: 53120)
!2402 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 53120, elements: !2403)
!2403 = !{!2404}
!2404 = !DISubrange(count: 6640)
!2405 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2399, file: !6, line: 31, baseType: !27, size: 64, offset: 53120)
!2406 = !DILocation(line: 0, scope: !1489)
!2407 = !DILocation(line: 906, column: 29, scope: !1489)
!2408 = !DILocation(line: 906, column: 5, scope: !1489)
!2409 = !DILocation(line: 907, column: 1, scope: !1489, atomGroup: 1, atomRank: 1)
!2410 = !DILocation(line: 0, scope: !1506)
!2411 = !DILocation(line: 911, column: 14, scope: !1511)
!2412 = !DILocation(line: 911, column: 20, scope: !1511, atomGroup: 1, atomRank: 2)
!2413 = !DILocation(line: 911, column: 20, scope: !1511, atomGroup: 1, atomRank: 1)
!2414 = !DILocation(line: 912, column: 34, scope: !1515)
!2415 = !DILocation(line: 912, column: 41, scope: !1515)
!2416 = !DILocation(line: 912, column: 9, scope: !1515)
!2417 = !DILocation(line: 913, column: 20, scope: !1515)
!2418 = !DILocation(line: 913, column: 20, scope: !1515, atomGroup: 2, atomRank: 2)
!2419 = !DILocation(line: 914, column: 5, scope: !1515)
!2420 = !DILocation(line: 916, column: 55, scope: !1522)
!2421 = !DILocation(line: 916, column: 63, scope: !1522)
!2422 = !DILocation(line: 916, column: 72, scope: !1522)
!2423 = !DILocation(line: 916, column: 72, scope: !1522, atomGroup: 4, atomRank: 1)
!2424 = !DILocation(line: 0, scope: !1511)
!2425 = !DILocation(line: 918, column: 1, scope: !1506, atomGroup: 5, atomRank: 1)
!2426 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !6, file: !6, line: 141, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2427 = !DISubprogram(name: "EftWater_GetSurfaceY", scope: !6, file: !6, line: 122, type: !2428, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2428 = !DISubroutineType(types: !2429)
!2429 = !{!13, !2430}
!2430 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!2431 = !DISubprogram(name: "BtlCharApi_IsInWater", scope: !6, file: !6, line: 163, type: !1108, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2432 = !DILocation(line: 960, column: 36, scope: !2031)
!2433 = !DILocation(line: 960, column: 48, scope: !2031)
!2434 = !DILocation(line: 960, column: 48, scope: !2031, atomGroup: 1, atomRank: 2)
!2435 = !DILocation(line: 0, scope: !2031)
!2436 = !DILocation(line: 963, column: 5, scope: !2031, atomGroup: 171, atomRank: 1)
!2437 = !DILocation(line: 964, column: 17, scope: !2043)
!2438 = !DILocation(line: 964, column: 14, scope: !2043, atomGroup: 5, atomRank: 2)
!2439 = !DILocation(line: 964, column: 13, scope: !2043, atomGroup: 5, atomRank: 1)
!2440 = !DILocation(line: 965, column: 20, scope: !2049)
!2441 = !DILocation(line: 965, column: 13, scope: !2049)
!2442 = !DILocation(line: 966, column: 13, scope: !2049, atomGroup: 6, atomRank: 1)
!2443 = !DILocation(line: 964, column: 14, scope: !2043, atomGroup: 295, atomRank: 2)
!2444 = !DILocation(line: 964, column: 13, scope: !2043, atomGroup: 295, atomRank: 1)
!2445 = !DILocation(line: 964, column: 14, scope: !2043, atomGroup: 300, atomRank: 2)
!2446 = !DILocation(line: 964, column: 13, scope: !2043, atomGroup: 300, atomRank: 1)
!2447 = !DILocation(line: 964, column: 14, scope: !2043, atomGroup: 305, atomRank: 2)
!2448 = !DILocation(line: 964, column: 13, scope: !2043, atomGroup: 305, atomRank: 1)
!2449 = !DILocation(line: 964, column: 14, scope: !2043, atomGroup: 310, atomRank: 2)
!2450 = !DILocation(line: 964, column: 13, scope: !2043, atomGroup: 310, atomRank: 1)
!2451 = !DILocation(line: 963, column: 27, scope: !2045, atomGroup: 311, atomRank: 2)
!2452 = !DILocation(line: 963, column: 32, scope: !2045, atomGroup: 312, atomRank: 2)
!2453 = !DILocation(line: 963, column: 19, scope: !2045, atomGroup: 313, atomRank: 1)
!2454 = !DILocation(line: 963, column: 5, scope: !2031, atomGroup: 314, atomRank: 1)
!2455 = distinct !{!2455, !2456, !2457}
!2456 = !DILocation(line: 963, column: 5, scope: !2031)
!2457 = !DILocation(line: 968, column: 5, scope: !2031)
!2458 = !DILocation(line: 970, column: 1, scope: !2031, atomGroup: 11, atomRank: 1)
!2459 = distinct !DISubprogram(name: "EftBubble_Step", scope: !6, file: !6, line: 1063, type: !2460, scopeLine: 1063, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2462, keyInstructions: true)
!2460 = !DISubroutineType(types: !2461)
!2461 = !{!13, !1737}
!2462 = !{!2463, !2464}
!2463 = !DILocalVariable(name: "b", arg: 1, scope: !2459, file: !6, line: 1063, type: !1737)
!2464 = !DILocalVariable(name: "water", scope: !2459, file: !6, line: 1064, type: !43)
!2465 = distinct !DIAssignID()
!2466 = !DILocation(line: 0, scope: !2459)
!2467 = !DILocation(line: 1064, column: 5, scope: !2459)
!2468 = !DILocation(line: 1066, column: 36, scope: !2459)
!2469 = !DILocation(line: 1066, column: 5, scope: !2459)
!2470 = !DILocation(line: 1067, column: 24, scope: !2459)
!2471 = !DILocation(line: 1067, column: 31, scope: !2459)
!2472 = !DILocation(line: 1067, column: 26, scope: !2459)
!2473 = !DILocation(line: 1067, column: 14, scope: !2459, atomGroup: 1, atomRank: 2)
!2474 = !DILocation(line: 1067, column: 14, scope: !2459, atomGroup: 1, atomRank: 1)
!2475 = !DILocation(line: 1068, column: 20, scope: !2459)
!2476 = !DILocation(line: 1068, column: 12, scope: !2459)
!2477 = !DILocation(line: 1068, column: 14, scope: !2459)
!2478 = !DILocation(line: 1068, column: 14, scope: !2459, atomGroup: 2, atomRank: 2)
!2479 = !DILocation(line: 1068, column: 14, scope: !2459, atomGroup: 2, atomRank: 1)
!2480 = !DILocation(line: 1069, column: 24, scope: !2459)
!2481 = !DILocation(line: 1069, column: 26, scope: !2459)
!2482 = !DILocation(line: 1069, column: 14, scope: !2459, atomGroup: 3, atomRank: 2)
!2483 = !DILocation(line: 1069, column: 14, scope: !2459, atomGroup: 3, atomRank: 1)
!2484 = !DILocation(line: 1070, column: 29, scope: !2459)
!2485 = !DILocation(line: 1070, column: 24, scope: !2459)
!2486 = !DILocation(line: 1070, column: 13, scope: !2459, atomGroup: 4, atomRank: 2)
!2487 = !DILocation(line: 1070, column: 13, scope: !2459, atomGroup: 4, atomRank: 1)
!2488 = !DILocation(line: 1071, column: 24, scope: !2459)
!2489 = !DILocation(line: 1071, column: 26, scope: !2459)
!2490 = !DILocation(line: 1071, column: 14, scope: !2459, atomGroup: 5, atomRank: 2)
!2491 = !DILocation(line: 1071, column: 14, scope: !2459, atomGroup: 5, atomRank: 1)
!2492 = !DILocation(line: 1072, column: 34, scope: !2459)
!2493 = !DILocation(line: 1072, column: 17, scope: !2459)
!2494 = !DILocation(line: 1072, column: 46, scope: !2459)
!2495 = !DILocation(line: 1072, column: 41, scope: !2459)
!2496 = !DILocation(line: 1072, column: 14, scope: !2459)
!2497 = !DILocation(line: 1072, column: 14, scope: !2459, atomGroup: 6, atomRank: 2)
!2498 = !DILocation(line: 1072, column: 14, scope: !2459, atomGroup: 6, atomRank: 1)
!2499 = !DILocation(line: 1073, column: 34, scope: !2459)
!2500 = !DILocation(line: 1073, column: 17, scope: !2459)
!2501 = !DILocation(line: 1073, column: 46, scope: !2459)
!2502 = !DILocation(line: 1073, column: 41, scope: !2459)
!2503 = !DILocation(line: 1073, column: 12, scope: !2459)
!2504 = !DILocation(line: 1073, column: 14, scope: !2459)
!2505 = !DILocation(line: 1073, column: 14, scope: !2459, atomGroup: 7, atomRank: 2)
!2506 = !DILocation(line: 1073, column: 14, scope: !2459, atomGroup: 7, atomRank: 1)
!2507 = !DILocation(line: 1074, column: 20, scope: !2459)
!2508 = !DILocation(line: 1074, column: 14, scope: !2459)
!2509 = !DILocation(line: 1074, column: 14, scope: !2459, atomGroup: 8, atomRank: 2)
!2510 = !DILocation(line: 1075, column: 18, scope: !2511, atomGroup: 9, atomRank: 2)
!2511 = distinct !DILexicalBlock(scope: !2459, file: !6, line: 1075, column: 9)
!2512 = !DILocation(line: 1075, column: 18, scope: !2511, atomGroup: 9, atomRank: 1)
!2513 = !DILocation(line: 1078, column: 20, scope: !2459)
!2514 = !DILocation(line: 1078, column: 8, scope: !2459)
!2515 = !DILocation(line: 1078, column: 14, scope: !2459)
!2516 = !DILocation(line: 1078, column: 14, scope: !2459, atomGroup: 11, atomRank: 2)
!2517 = !DILocation(line: 1078, column: 14, scope: !2459, atomGroup: 11, atomRank: 1)
!2518 = !DILocation(line: 1079, column: 18, scope: !2519, atomGroup: 12, atomRank: 2)
!2519 = distinct !DILexicalBlock(scope: !2459, file: !6, line: 1079, column: 9)
!2520 = !DILocation(line: 1079, column: 18, scope: !2519, atomGroup: 12, atomRank: 1)
!2521 = !DILocation(line: 1080, column: 18, scope: !2522, atomGroup: 13, atomRank: 1)
!2522 = distinct !DILexicalBlock(scope: !2519, file: !6, line: 1079, column: 29)
!2523 = !DILocation(line: 1081, column: 9, scope: !2522, atomGroup: 14, atomRank: 1)
!2524 = !DILocation(line: 1083, column: 10, scope: !2525)
!2525 = distinct !DILexicalBlock(scope: !2459, file: !6, line: 1083, column: 9)
!2526 = !DILocation(line: 1083, column: 10, scope: !2525, atomGroup: 15, atomRank: 2)
!2527 = !DILocation(line: 1083, column: 9, scope: !2525, atomGroup: 15, atomRank: 1)
!2528 = !DILocation(line: 1086, column: 46, scope: !2529)
!2529 = distinct !DILexicalBlock(scope: !2459, file: !6, line: 1086, column: 9)
!2530 = !DILocation(line: 1084, column: 15, scope: !2531, atomGroup: 16, atomRank: 1)
!2531 = distinct !DILexicalBlock(scope: !2525, file: !6, line: 1083, column: 40)
!2532 = distinct !DIAssignID()
!2533 = !DILocation(line: 1085, column: 5, scope: !2531)
!2534 = !DILocation(line: 1086, column: 16, scope: !2529)
!2535 = !DILocation(line: 1086, column: 23, scope: !2529)
!2536 = !DILocation(line: 1086, column: 28, scope: !2529)
!2537 = !DILocation(line: 1086, column: 18, scope: !2529)
!2538 = !DILocation(line: 1086, column: 44, scope: !2529, atomGroup: 17, atomRank: 2)
!2539 = !DILocation(line: 1086, column: 44, scope: !2529, atomGroup: 17, atomRank: 1)
!2540 = !DILocation(line: 1089, column: 12, scope: !2541)
!2541 = distinct !DILexicalBlock(scope: !2459, file: !6, line: 1089, column: 9)
!2542 = !DILocation(line: 1089, column: 17, scope: !2541, atomGroup: 19, atomRank: 2)
!2543 = !DILocation(line: 1089, column: 17, scope: !2541, atomGroup: 19, atomRank: 1)
!2544 = !DILocation(line: 1090, column: 13, scope: !2545)
!2545 = distinct !DILexicalBlock(scope: !2546, file: !6, line: 1090, column: 13)
!2546 = distinct !DILexicalBlock(scope: !2541, file: !6, line: 1089, column: 24)
!2547 = !DILocation(line: 1090, column: 44, scope: !2545)
!2548 = !DILocation(line: 1090, column: 46, scope: !2545, atomGroup: 20, atomRank: 2)
!2549 = !DILocation(line: 1090, column: 46, scope: !2545, atomGroup: 20, atomRank: 1)
!2550 = !DILocation(line: 1094, column: 5, scope: !2459, atomGroup: 22, atomRank: 1)
!2551 = !DILocation(line: 1095, column: 1, scope: !2459)
!2552 = !DILocation(line: 1095, column: 1, scope: !2459, atomGroup: 23, atomRank: 1)
!2553 = !DISubprogram(name: "Mathf_CosFast", scope: !6, file: !6, line: 85, type: !2554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2554 = !DISubroutineType(types: !2555)
!2555 = !{!43, !43}
!2556 = !DISubprogram(name: "Mathf_SinFast", scope: !6, file: !6, line: 84, type: !2554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2557 = !DISubprogram(name: "Mtx_Copy", scope: !6, file: !6, line: 100, type: !785, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2558 = !DISubprogram(name: "BtlScene_IsSecondView", scope: !6, file: !6, line: 151, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2559 = distinct !DISubprogram(name: "EftBubble_DrawOne", scope: !6, file: !6, line: 1151, type: !2560, scopeLine: 1151, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2564, keyInstructions: true)
!2560 = !DISubroutineType(types: !2561)
!2561 = !{null, !2007, !2562, !43, !43, !37, !37, !37, !37, !2563, !37}
!2562 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBMtx", file: !107, line: 72, baseType: !134, align: 128)
!2563 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !269, size: 64)
!2564 = !{!2565, !2566, !2567, !2568, !2569, !2570, !2571, !2572, !2573, !2574, !2575, !2576, !2577, !2579, !2580, !2581, !2582, !2583, !2584, !2585, !2586, !2590, !2591}
!2565 = !DILocalVariable(name: "pos", arg: 1, scope: !2559, file: !6, line: 1151, type: !2007)
!2566 = !DILocalVariable(name: "m", arg: 2, scope: !2559, file: !6, line: 1151, type: !2562)
!2567 = !DILocalVariable(name: "size", arg: 3, scope: !2559, file: !6, line: 1151, type: !43)
!2568 = !DILocalVariable(name: "rot", arg: 4, scope: !2559, file: !6, line: 1151, type: !43)
!2569 = !DILocalVariable(name: "r", arg: 5, scope: !2559, file: !6, line: 1151, type: !37)
!2570 = !DILocalVariable(name: "g", arg: 6, scope: !2559, file: !6, line: 1151, type: !37)
!2571 = !DILocalVariable(name: "b", arg: 7, scope: !2559, file: !6, line: 1151, type: !37)
!2572 = !DILocalVariable(name: "a", arg: 8, scope: !2559, file: !6, line: 1151, type: !37)
!2573 = !DILocalVariable(name: "tex", arg: 9, scope: !2559, file: !6, line: 1151, type: !2563)
!2574 = !DILocalVariable(name: "layer", arg: 10, scope: !2559, file: !6, line: 1151, type: !37)
!2575 = !DILocalVariable(name: "view", scope: !2559, file: !6, line: 1152, type: !134)
!2576 = !DILocalVariable(name: "corner", scope: !2559, file: !6, line: 1153, type: !709)
!2577 = !DILocalVariable(name: "scr", scope: !2559, file: !6, line: 1154, type: !2578)
!2578 = !DICompositeType(tag: DW_TAG_array_type, baseType: !394, size: 512, align: 128, elements: !710)
!2579 = !DILocalVariable(name: "rotM", scope: !2559, file: !6, line: 1155, type: !134)
!2580 = !DILocalVariable(name: "half", scope: !2559, file: !6, line: 1156, type: !43)
!2581 = !DILocalVariable(name: "i", scope: !2559, file: !6, line: 1157, type: !13)
!2582 = !DILocalVariable(name: "z", scope: !2559, file: !6, line: 1158, type: !13)
!2583 = !DILocalVariable(name: "l", scope: !2559, file: !6, line: 1159, type: !13)
!2584 = !DILocalVariable(name: "p", scope: !2559, file: !6, line: 1160, type: !16)
!2585 = !DILocalVariable(name: "e", scope: !2559, file: !6, line: 1161, type: !423)
!2586 = !DILocalVariable(name: "__r2l71", scope: !2587, file: !6, line: 1166, type: !43)
!2587 = distinct !DILexicalBlock(scope: !2588, file: !6, line: 1166, column: 10)
!2588 = distinct !DILexicalBlock(scope: !2589, file: !6, line: 1164, column: 24)
!2589 = distinct !DILexicalBlock(scope: !2559, file: !6, line: 1164, column: 9)
!2590 = !DILocalVariable(name: "__r2l72", scope: !2587, file: !6, line: 1166, type: !663)
!2591 = !DILocalVariable(name: "__r2l73", scope: !2587, file: !6, line: 1166, type: !663)
!2592 = distinct !DIAssignID()
!2593 = !DILocation(line: 0, scope: !2559)
!2594 = distinct !DIAssignID()
!2595 = distinct !DIAssignID()
!2596 = distinct !DIAssignID()
!2597 = !DILocation(line: 1152, column: 5, scope: !2559)
!2598 = !DILocation(line: 1153, column: 5, scope: !2559)
!2599 = !DILocation(line: 1154, column: 5, scope: !2559)
!2600 = !DILocation(line: 1155, column: 5, scope: !2559)
!2601 = !DILocation(line: 1163, column: 22, scope: !2559)
!2602 = !DILocation(line: 1163, column: 34, scope: !2559)
!2603 = !DILocation(line: 1163, column: 21, scope: !2559)
!2604 = !DILocation(line: 1163, column: 5, scope: !2559)
!2605 = !DILocation(line: 1164, column: 13, scope: !2589, atomGroup: 1, atomRank: 2)
!2606 = !DILocation(line: 1164, column: 13, scope: !2589, atomGroup: 1, atomRank: 1)
!2607 = !DILocation(line: 1165, column: 9, scope: !2588)
!2608 = !DILocation(line: 1166, column: 57, scope: !2587)
!2609 = !DILocation(line: 1166, column: 73, scope: !2587)
!2610 = !DILocation(line: 1166, column: 35, scope: !2587, atomGroup: 2, atomRank: 2)
!2611 = !DILocation(line: 0, scope: !2587)
!2612 = !DILocation(line: 1166, column: 154, scope: !2587)
!2613 = !DILocation(line: 1167, column: 9, scope: !2588)
!2614 = !DILocation(line: 1168, column: 5, scope: !2588)
!2615 = !DILocation(line: 1169, column: 17, scope: !2559, atomGroup: 5, atomRank: 2)
!2616 = !DILocation(line: 1170, column: 39, scope: !2559)
!2617 = !DILocation(line: 1170, column: 5, scope: !2559)
!2618 = !DILocation(line: 1171, column: 26, scope: !2559)
!2619 = !DILocation(line: 1171, column: 5, scope: !2559)
!2620 = !DILocation(line: 1172, column: 15, scope: !2559)
!2621 = !DILocation(line: 1172, column: 5, scope: !2559)
!2622 = !DILocation(line: 1173, column: 15, scope: !2559)
!2623 = !DILocation(line: 1173, column: 5, scope: !2559)
!2624 = !DILocation(line: 1174, column: 15, scope: !2559)
!2625 = !DILocation(line: 1174, column: 5, scope: !2559)
!2626 = !DILocation(line: 1176, column: 9, scope: !2627)
!2627 = distinct !DILexicalBlock(scope: !2628, file: !6, line: 1175, column: 29)
!2628 = distinct !DILexicalBlock(scope: !2559, file: !6, line: 1175, column: 5)
!2629 = !DILocation(line: 1177, column: 9, scope: !2627)
!2630 = !DILocation(line: 1178, column: 14, scope: !2631)
!2631 = distinct !DILexicalBlock(scope: !2627, file: !6, line: 1178, column: 13)
!2632 = !DILocalVariable(name: "v", arg: 1, scope: !2633, file: !6, line: 1115, type: !394)
!2633 = distinct !DISubprogram(name: "EftBubble_IsOnScreen", scope: !6, file: !6, line: 1115, type: !2634, scopeLine: 1115, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2636, keyInstructions: true)
!2634 = !DISubroutineType(types: !2635)
!2635 = !{!13, !394}
!2636 = !{!2632}
!2637 = !DILocation(line: 0, scope: !2633, inlinedAt: !2638)
!2638 = distinct !DILocation(line: 1178, column: 14, scope: !2631)
!2639 = !DILocation(line: 1116, column: 13, scope: !2640, inlinedAt: !2638, atomGroup: 1, atomRank: 2)
!2640 = distinct !DILexicalBlock(scope: !2633, file: !6, line: 1116, column: 9)
!2641 = !DILocation(line: 1116, column: 13, scope: !2640, inlinedAt: !2638, atomGroup: 1, atomRank: 1)
!2642 = !DILocation(line: 1177, column: 27, scope: !2627)
!2643 = !DILocation(line: 1116, column: 13, scope: !2640, inlinedAt: !2638, atomGroup: 202, atomRank: 2)
!2644 = !DILocation(line: 1116, column: 13, scope: !2640, inlinedAt: !2638, atomGroup: 202, atomRank: 1)
!2645 = !DILocation(line: 1116, column: 13, scope: !2640, inlinedAt: !2638, atomGroup: 206, atomRank: 2)
!2646 = !DILocation(line: 1116, column: 13, scope: !2640, inlinedAt: !2638, atomGroup: 206, atomRank: 1)
!2647 = !DILocation(line: 1116, column: 13, scope: !2640, inlinedAt: !2638, atomGroup: 210, atomRank: 2)
!2648 = !DILocation(line: 1116, column: 13, scope: !2640, inlinedAt: !2638, atomGroup: 210, atomRank: 1)
!2649 = !DILocation(line: 1182, column: 40, scope: !2559, atomGroup: 13, atomRank: 2)
!2650 = !DILocation(line: 1183, column: 40, scope: !2559, atomGroup: 14, atomRank: 2)
!2651 = !DILocation(line: 1183, column: 12, scope: !2559, atomGroup: 14, atomRank: 1)
!2652 = !DILocation(line: 1184, column: 11, scope: !2653, atomGroup: 15, atomRank: 2)
!2653 = distinct !DILexicalBlock(scope: !2559, file: !6, line: 1184, column: 9)
!2654 = !DILocation(line: 1184, column: 11, scope: !2653, atomGroup: 15, atomRank: 1)
!2655 = !DILocation(line: 1187, column: 9, scope: !2559, atomGroup: 17, atomRank: 2)
!2656 = !DILocation(line: 1188, column: 11, scope: !2657, atomGroup: 18, atomRank: 2)
!2657 = distinct !DILexicalBlock(scope: !2559, file: !6, line: 1188, column: 9)
!2658 = !DILocation(line: 1188, column: 11, scope: !2657, atomGroup: 18, atomRank: 1)
!2659 = !DILocation(line: 1191, column: 8, scope: !2559)
!2660 = !DILocation(line: 1191, column: 13, scope: !2559, atomGroup: 20, atomRank: 1)
!2661 = !DILocation(line: 1192, column: 15, scope: !2559, atomGroup: 21, atomRank: 1)
!2662 = !DILocation(line: 1193, column: 8, scope: !2559)
!2663 = !DILocation(line: 1193, column: 13, scope: !2559, atomGroup: 22, atomRank: 1)
!2664 = !DILocation(line: 1194, column: 8, scope: !2559)
!2665 = !DILocation(line: 1194, column: 13, scope: !2559, atomGroup: 23, atomRank: 1)
!2666 = !DILocation(line: 1195, column: 8, scope: !2559)
!2667 = !DILocation(line: 1195, column: 15, scope: !2559, atomGroup: 24, atomRank: 1)
!2668 = !DILocation(line: 1196, column: 8, scope: !2559)
!2669 = !DILocation(line: 1196, column: 13, scope: !2559, atomGroup: 25, atomRank: 1)
!2670 = !DILocation(line: 1197, column: 8, scope: !2559)
!2671 = !DILocation(line: 1197, column: 16, scope: !2559, atomGroup: 26, atomRank: 1)
!2672 = !DILocation(line: 1198, column: 14, scope: !2559)
!2673 = !DILocation(line: 1198, column: 16, scope: !2559, atomGroup: 27, atomRank: 1)
!2674 = !DILocation(line: 1199, column: 14, scope: !2559)
!2675 = !DILocation(line: 1199, column: 16, scope: !2559, atomGroup: 28, atomRank: 1)
!2676 = !DILocation(line: 1200, column: 14, scope: !2559)
!2677 = !DILocation(line: 1200, column: 16, scope: !2559, atomGroup: 29, atomRank: 1)
!2678 = !DILocation(line: 1201, column: 8, scope: !2559)
!2679 = !DILocation(line: 1201, column: 13, scope: !2559, atomGroup: 30, atomRank: 1)
!2680 = !DILocation(line: 1202, column: 14, scope: !2559)
!2681 = !DILocation(line: 1202, column: 16, scope: !2559, atomGroup: 31, atomRank: 1)
!2682 = !DILocation(line: 1203, column: 8, scope: !2559)
!2683 = !DILocation(line: 1203, column: 14, scope: !2559, atomGroup: 32, atomRank: 1)
!2684 = !DILocation(line: 1204, column: 12, scope: !2559)
!2685 = !DILocation(line: 1204, column: 14, scope: !2559, atomGroup: 33, atomRank: 1)
!2686 = !DILocation(line: 1205, column: 8, scope: !2559)
!2687 = !DILocation(line: 1205, column: 14, scope: !2559, atomGroup: 34, atomRank: 1)
!2688 = !DILocation(line: 1206, column: 12, scope: !2559)
!2689 = !DILocation(line: 1206, column: 14, scope: !2559, atomGroup: 35, atomRank: 1)
!2690 = !DILocation(line: 1207, column: 8, scope: !2559)
!2691 = !DILocation(line: 1207, column: 14, scope: !2559, atomGroup: 36, atomRank: 1)
!2692 = !DILocation(line: 1208, column: 12, scope: !2559)
!2693 = !DILocation(line: 1208, column: 14, scope: !2559, atomGroup: 37, atomRank: 1)
!2694 = !DILocation(line: 1209, column: 8, scope: !2559)
!2695 = !DILocation(line: 1209, column: 14, scope: !2559, atomGroup: 38, atomRank: 1)
!2696 = !DILocation(line: 1210, column: 12, scope: !2559)
!2697 = !DILocation(line: 1210, column: 14, scope: !2559, atomGroup: 39, atomRank: 1)
!2698 = !DILocation(line: 1211, column: 24, scope: !2559)
!2699 = !DILocation(line: 1211, column: 8, scope: !2559)
!2700 = !DILocation(line: 1211, column: 15, scope: !2559)
!2701 = !DILocation(line: 1211, column: 15, scope: !2559, atomGroup: 40, atomRank: 2)
!2702 = !DILocation(line: 1211, column: 15, scope: !2559, atomGroup: 40, atomRank: 1)
!2703 = !DILocation(line: 1212, column: 24, scope: !2559)
!2704 = !DILocation(line: 1212, column: 15, scope: !2559)
!2705 = !DILocation(line: 1212, column: 15, scope: !2559, atomGroup: 41, atomRank: 2)
!2706 = !DILocation(line: 1212, column: 15, scope: !2559, atomGroup: 41, atomRank: 1)
!2707 = !DILocation(line: 1213, column: 24, scope: !2559)
!2708 = !DILocation(line: 1213, column: 15, scope: !2559)
!2709 = !DILocation(line: 1213, column: 15, scope: !2559, atomGroup: 42, atomRank: 2)
!2710 = !DILocation(line: 1214, column: 15, scope: !2559, atomGroup: 43, atomRank: 2)
!2711 = !DILocation(line: 1214, column: 15, scope: !2559, atomGroup: 43, atomRank: 1)
!2712 = !DILocation(line: 1215, column: 24, scope: !2559)
!2713 = !DILocation(line: 1215, column: 8, scope: !2559)
!2714 = !DILocation(line: 1215, column: 15, scope: !2559)
!2715 = !DILocation(line: 1215, column: 15, scope: !2559, atomGroup: 44, atomRank: 2)
!2716 = !DILocation(line: 1215, column: 15, scope: !2559, atomGroup: 44, atomRank: 1)
!2717 = !DILocation(line: 1216, column: 24, scope: !2559)
!2718 = !DILocation(line: 1216, column: 15, scope: !2559)
!2719 = !DILocation(line: 1216, column: 15, scope: !2559, atomGroup: 45, atomRank: 2)
!2720 = !DILocation(line: 1216, column: 15, scope: !2559, atomGroup: 45, atomRank: 1)
!2721 = !DILocation(line: 1217, column: 24, scope: !2559)
!2722 = !DILocation(line: 1217, column: 15, scope: !2559)
!2723 = !DILocation(line: 1217, column: 15, scope: !2559, atomGroup: 46, atomRank: 2)
!2724 = !DILocation(line: 1218, column: 15, scope: !2559, atomGroup: 47, atomRank: 2)
!2725 = !DILocation(line: 1218, column: 15, scope: !2559, atomGroup: 47, atomRank: 1)
!2726 = !DILocation(line: 1219, column: 24, scope: !2559)
!2727 = !DILocation(line: 1219, column: 8, scope: !2559)
!2728 = !DILocation(line: 1219, column: 15, scope: !2559)
!2729 = !DILocation(line: 1219, column: 15, scope: !2559, atomGroup: 48, atomRank: 2)
!2730 = !DILocation(line: 1219, column: 15, scope: !2559, atomGroup: 48, atomRank: 1)
!2731 = !DILocation(line: 1220, column: 24, scope: !2559)
!2732 = !DILocation(line: 1220, column: 15, scope: !2559)
!2733 = !DILocation(line: 1220, column: 15, scope: !2559, atomGroup: 49, atomRank: 2)
!2734 = !DILocation(line: 1220, column: 15, scope: !2559, atomGroup: 49, atomRank: 1)
!2735 = !DILocation(line: 1221, column: 24, scope: !2559)
!2736 = !DILocation(line: 1221, column: 15, scope: !2559)
!2737 = !DILocation(line: 1221, column: 15, scope: !2559, atomGroup: 50, atomRank: 2)
!2738 = !DILocation(line: 1222, column: 15, scope: !2559, atomGroup: 51, atomRank: 2)
!2739 = !DILocation(line: 1222, column: 15, scope: !2559, atomGroup: 51, atomRank: 1)
!2740 = !DILocation(line: 1223, column: 24, scope: !2559)
!2741 = !DILocation(line: 1223, column: 8, scope: !2559)
!2742 = !DILocation(line: 1223, column: 15, scope: !2559)
!2743 = !DILocation(line: 1223, column: 15, scope: !2559, atomGroup: 52, atomRank: 2)
!2744 = !DILocation(line: 1223, column: 15, scope: !2559, atomGroup: 52, atomRank: 1)
!2745 = !DILocation(line: 1224, column: 24, scope: !2559)
!2746 = !DILocation(line: 1224, column: 15, scope: !2559)
!2747 = !DILocation(line: 1224, column: 15, scope: !2559, atomGroup: 53, atomRank: 2)
!2748 = !DILocation(line: 1224, column: 15, scope: !2559, atomGroup: 53, atomRank: 1)
!2749 = !DILocation(line: 1225, column: 24, scope: !2559)
!2750 = !DILocation(line: 1225, column: 15, scope: !2559)
!2751 = !DILocation(line: 1225, column: 15, scope: !2559, atomGroup: 54, atomRank: 2)
!2752 = !DILocation(line: 1226, column: 15, scope: !2559, atomGroup: 55, atomRank: 2)
!2753 = !DILocation(line: 1226, column: 15, scope: !2559, atomGroup: 55, atomRank: 1)
!2754 = !DILocation(line: 1227, column: 17, scope: !2559)
!2755 = !DILocation(line: 1227, column: 28, scope: !2559)
!2756 = !DILocation(line: 1227, column: 40, scope: !2559)
!2757 = !DILocation(line: 1227, column: 51, scope: !2559)
!2758 = !DILocation(line: 1227, column: 42, scope: !2559)
!2759 = !DILocation(line: 1227, column: 19, scope: !2559)
!2760 = !DILocation(line: 1227, column: 30, scope: !2559)
!2761 = !DILocation(line: 1227, column: 55, scope: !2559, atomGroup: 56, atomRank: 2)
!2762 = !DILocation(line: 1228, column: 20, scope: !2559, atomGroup: 57, atomRank: 2)
!2763 = !DILocation(line: 1228, column: 8, scope: !2559)
!2764 = !DILocation(line: 1228, column: 13, scope: !2559, atomGroup: 57, atomRank: 1)
!2765 = !DILocation(line: 1229, column: 11, scope: !2766, atomGroup: 58, atomRank: 2)
!2766 = distinct !DILexicalBlock(scope: !2559, file: !6, line: 1229, column: 9)
!2767 = !DILocation(line: 1229, column: 11, scope: !2766, atomGroup: 58, atomRank: 1)
!2768 = !DILocation(line: 1230, column: 14, scope: !2769)
!2769 = distinct !DILexicalBlock(scope: !2766, file: !6, line: 1229, column: 16)
!2770 = !DILocation(line: 1231, column: 5, scope: !2769)
!2771 = !DILocation(line: 1231, column: 18, scope: !2772, atomGroup: 60, atomRank: 2)
!2772 = distinct !DILexicalBlock(scope: !2766, file: !6, line: 1231, column: 16)
!2773 = !DILocation(line: 0, scope: !2772)
!2774 = !DILocation(line: 1231, column: 18, scope: !2772, atomGroup: 60, atomRank: 1)
!2775 = !DILocation(line: 1232, column: 14, scope: !2776)
!2776 = distinct !DILexicalBlock(scope: !2772, file: !6, line: 1231, column: 29)
!2777 = !DILocation(line: 1233, column: 5, scope: !2776)
!2778 = !DILocation(line: 1234, column: 14, scope: !2779)
!2779 = distinct !DILexicalBlock(scope: !2772, file: !6, line: 1233, column: 12)
!2780 = !DILocation(line: 0, scope: !2766)
!2781 = !DILocation(line: 1236, column: 8, scope: !2559)
!2782 = !DILocation(line: 1236, column: 14, scope: !2559)
!2783 = !DILocation(line: 1236, column: 19, scope: !2559, atomGroup: 63, atomRank: 1)
!2784 = !DILocation(line: 1237, column: 13, scope: !2559, atomGroup: 64, atomRank: 1)
!2785 = !DILocation(line: 1238, column: 1, scope: !2559)
!2786 = !DILocation(line: 1238, column: 1, scope: !2559, atomGroup: 65, atomRank: 1)
!2787 = !DILocation(line: 0, scope: !2633)
!2788 = !DILocation(line: 1116, column: 11, scope: !2640)
!2789 = !DILocation(line: 1116, column: 13, scope: !2640, atomGroup: 1, atomRank: 2)
!2790 = !DILocation(line: 1116, column: 13, scope: !2640, atomGroup: 1, atomRank: 1)
!2791 = !DILocation(line: 1119, column: 11, scope: !2792)
!2792 = distinct !DILexicalBlock(scope: !2633, file: !6, line: 1119, column: 9)
!2793 = !DILocation(line: 1119, column: 13, scope: !2792, atomGroup: 3, atomRank: 1)
!2794 = !DILocation(line: 1125, column: 11, scope: !2795)
!2795 = distinct !DILexicalBlock(scope: !2633, file: !6, line: 1125, column: 9)
!2796 = !DILocation(line: 1125, column: 13, scope: !2795, atomGroup: 7, atomRank: 2)
!2797 = !DILocation(line: 1125, column: 13, scope: !2795, atomGroup: 7, atomRank: 1)
!2798 = !DILocation(line: 1128, column: 13, scope: !2799, atomGroup: 9, atomRank: 2)
!2799 = distinct !DILexicalBlock(scope: !2633, file: !6, line: 1128, column: 9)
!2800 = !DILocation(line: 1132, column: 1, scope: !2633, atomGroup: 12, atomRank: 1)
!2801 = !DISubprogram(name: "EftMath_WrapAngle", scope: !6, file: !6, line: 114, type: !2554, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2802 = !DISubprogram(name: "Mtx_RotateY", scope: !6, file: !6, line: 103, type: !665, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2803 = !DISubprogram(name: "Mtx_ProjectPoint", scope: !6, file: !6, line: 112, type: !2804, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2804 = !DISubroutineType(types: !2805)
!2805 = !{null, !659, !663, !374}
!2806 = !DISubprogram(name: "EftVram_AddTex", scope: !6, file: !6, line: 137, type: !2807, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2807 = !DISubroutineType(types: !2808)
!2808 = !{!27, !2563, !13, !13}
!2809 = distinct !DISubprogram(name: "Port_GeroUsesRuinedLightning", scope: !6, file: !6, line: 1276, type: !2810, scopeLine: 1276, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2812, keyInstructions: true)
!2810 = !DISubroutineType(types: !2811)
!2811 = !{!15}
!2812 = !{!2813}
!2813 = !DILocalVariable(name: "stage", scope: !2809, file: !6, line: 1277, type: !15)
!2814 = !DILocation(line: 1277, column: 17, scope: !2809, atomGroup: 1, atomRank: 2)
!2815 = !DILocation(line: 0, scope: !2809)
!2816 = !DILocation(line: 1278, column: 24, scope: !2809, atomGroup: 3, atomRank: 1)
!2817 = !DILocation(line: 1278, column: 44, scope: !2809)
!2818 = !DILocation(line: 1278, column: 76, scope: !2809, atomGroup: 5, atomRank: 2)
!2819 = !DILocation(line: 1278, column: 82, scope: !2809, atomGroup: 5, atomRank: 1)
!2820 = !DILocation(line: 1279, column: 28, scope: !2809)
!2821 = !DILocation(line: 1279, column: 60, scope: !2809)
!2822 = !DILocation(line: 1278, column: 24, scope: !2809, atomGroup: 6, atomRank: 2)
!2823 = !DILocation(line: 1278, column: 5, scope: !2809, atomGroup: 6, atomRank: 1)
!2824 = !DISubprogram(name: "Battle_GetStage", scope: !6, file: !6, line: 1267, type: !2810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2825 = !DISubprogram(name: "PortStages_ImportedArena", scope: !6, file: !6, line: 1275, type: !2826, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2826 = !DISubroutineType(types: !2827)
!2827 = !{!15, !15}
!2828 = !DISubprogram(name: "Port_GroundStageMaterial", scope: !6, file: !6, line: 1274, type: !2826, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2829 = distinct !DISubprogram(name: "EftStageScroll_Init", scope: !6, file: !6, line: 1352, type: !226, scopeLine: 1352, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2830, keyInstructions: true)
!2830 = !{!2831, !2833}
!2831 = !DILocalVariable(name: "__r2l88", scope: !2832, file: !6, line: 1353, type: !28)
!2832 = distinct !DILexicalBlock(scope: !2829, file: !6, line: 1353, column: 24)
!2833 = !DILocalVariable(name: "__r2l89", scope: !2832, file: !6, line: 1353, type: !13)
!2834 = !DILocation(line: 0, scope: !2832)
!2835 = !DILocation(line: 1353, column: 97, scope: !2832, atomGroup: 3, atomRank: 2)
!2836 = !DILocation(line: 1353, column: 120, scope: !2832, atomGroup: 1, atomRank: 2)
!2837 = !DILocation(line: 1353, column: 23, scope: !2829, atomGroup: 1, atomRank: 2)
!2838 = !DILocation(line: 1353, column: 21, scope: !2829, atomGroup: 1, atomRank: 1)
!2839 = !DILocation(line: 1354, column: 5, scope: !2829)
!2840 = !DILocation(line: 1355, column: 5, scope: !2829)
!2841 = !DILocation(line: 1357, column: 9, scope: !2842)
!2842 = distinct !DILexicalBlock(scope: !2829, file: !6, line: 1357, column: 9)
!2843 = !DILocation(line: 1357, column: 9, scope: !2842, atomGroup: 4, atomRank: 2)
!2844 = !DILocation(line: 1357, column: 9, scope: !2842, atomGroup: 4, atomRank: 1)
!2845 = !DILocation(line: 1262, column: 25, scope: !2846, inlinedAt: !2875, atomGroup: 1, atomRank: 3)
!2846 = distinct !DISubprogram(name: "charge_storm_load", scope: !6, file: !6, line: 1261, type: !226, scopeLine: 1261, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2847, keyInstructions: true)
!2847 = !{!2848, !2862, !2864, !2868, !2869, !2874}
!2848 = !DILocalVariable(name: "f", scope: !2846, file: !6, line: 1262, type: !2849)
!2849 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2850, size: 32)
!2850 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !2851, line: 34, baseType: !2852)
!2851 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdio.h", directory: "")
!2852 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_iobuf", file: !2851, line: 24, size: 384, align: 64, elements: !2853)
!2853 = !{!2854, !2855, !2856, !2857, !2858, !2859, !2860, !2861}
!2854 = !DIDerivedType(tag: DW_TAG_member, name: "_ptr", scope: !2852, file: !2851, line: 25, baseType: !239, size: 64)
!2855 = !DIDerivedType(tag: DW_TAG_member, name: "_cnt", scope: !2852, file: !2851, line: 26, baseType: !15, size: 32, offset: 64)
!2856 = !DIDerivedType(tag: DW_TAG_member, name: "_base", scope: !2852, file: !2851, line: 27, baseType: !239, size: 64, offset: 128)
!2857 = !DIDerivedType(tag: DW_TAG_member, name: "_flag", scope: !2852, file: !2851, line: 28, baseType: !15, size: 32, offset: 192)
!2858 = !DIDerivedType(tag: DW_TAG_member, name: "_file", scope: !2852, file: !2851, line: 29, baseType: !15, size: 32, offset: 224)
!2859 = !DIDerivedType(tag: DW_TAG_member, name: "_charbuf", scope: !2852, file: !2851, line: 30, baseType: !15, size: 32, offset: 256)
!2860 = !DIDerivedType(tag: DW_TAG_member, name: "_bufsiz", scope: !2852, file: !2851, line: 31, baseType: !15, size: 32, offset: 288)
!2861 = !DIDerivedType(tag: DW_TAG_member, name: "_tmpfname", scope: !2852, file: !2851, line: 32, baseType: !239, size: 64, offset: 320)
!2862 = !DILocalVariable(name: "bytes", scope: !2846, file: !6, line: 1262, type: !2863)
!2863 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!2864 = !DILocalVariable(name: "__r2l74", scope: !2865, file: !6, line: 1264, type: !2863)
!2865 = distinct !DILexicalBlock(scope: !2866, file: !6, line: 1264, column: 37)
!2866 = distinct !DILexicalBlock(scope: !2867, file: !6, line: 1264, column: 18)
!2867 = distinct !DILexicalBlock(scope: !2846, file: !6, line: 1264, column: 5)
!2868 = !DILocalVariable(name: "__r2l75", scope: !2865, file: !6, line: 1264, type: !13)
!2869 = !DILocalVariable(name: "__r2l76", scope: !2870, file: !6, line: 1264, type: !163)
!2870 = distinct !DILexicalBlock(scope: !2871, file: !6, line: 1264, column: 344)
!2871 = distinct !DILexicalBlock(scope: !2872, file: !6, line: 1264, column: 342)
!2872 = distinct !DILexicalBlock(scope: !2873, file: !6, line: 1264, column: 325)
!2873 = distinct !DILexicalBlock(scope: !2866, file: !6, line: 1264, column: 155)
!2874 = !DILocalVariable(name: "__r2l77", scope: !2870, file: !6, line: 1264, type: !13)
!2875 = distinct !DILocation(line: 1357, column: 29, scope: !2842)
!2876 = !DILocation(line: 1262, column: 25, scope: !2846, inlinedAt: !2875, atomGroup: 1, atomRank: 2)
!2877 = !DILocation(line: 0, scope: !2846, inlinedAt: !2875)
!2878 = !DILocation(line: 1262, column: 86, scope: !2879, inlinedAt: !2875, atomGroup: 2, atomRank: 2)
!2879 = distinct !DILexicalBlock(scope: !2846, file: !6, line: 1262, column: 85)
!2880 = !DILocation(line: 1262, column: 85, scope: !2879, inlinedAt: !2875, atomGroup: 2, atomRank: 1)
!2881 = !DILocation(line: 1263, column: 2, scope: !2846, inlinedAt: !2875)
!2882 = !DILocation(line: 1263, column: 21, scope: !2846, inlinedAt: !2875, atomGroup: 4, atomRank: 2)
!2883 = !DILocation(line: 1263, column: 30, scope: !2846, inlinedAt: !2875)
!2884 = !DILocation(line: 1264, column: 10, scope: !2867, inlinedAt: !2875, atomGroup: 5, atomRank: 2)
!2885 = !DILocation(line: 1264, column: 10, scope: !2867, inlinedAt: !2875, atomGroup: 5, atomRank: 1)
!2886 = !DILocation(line: 0, scope: !2865, inlinedAt: !2875)
!2887 = !DILocation(line: 1264, column: 93, scope: !2865, inlinedAt: !2875, atomGroup: 8, atomRank: 2)
!2888 = !DILocation(line: 1264, column: 116, scope: !2865, inlinedAt: !2875, atomGroup: 6, atomRank: 2)
!2889 = !DILocation(line: 1264, column: 36, scope: !2866, inlinedAt: !2875, atomGroup: 6, atomRank: 2)
!2890 = !DILocation(line: 1264, column: 35, scope: !2866, inlinedAt: !2875, atomGroup: 6, atomRank: 1)
!2891 = !DILocation(line: 1264, column: 155, scope: !2873, inlinedAt: !2875, atomGroup: 9, atomRank: 2)
!2892 = !DILocation(line: 1264, column: 171, scope: !2873, inlinedAt: !2875, atomGroup: 9, atomRank: 1)
!2893 = !DILocation(line: 1264, column: 173, scope: !2873, inlinedAt: !2875)
!2894 = !DILocation(line: 1264, column: 206, scope: !2873, inlinedAt: !2875, atomGroup: 10, atomRank: 2)
!2895 = !DILocation(line: 1264, column: 325, scope: !2872, inlinedAt: !2875)
!2896 = !DILocation(line: 1264, column: 213, scope: !2873, inlinedAt: !2875, atomGroup: 10, atomRank: 1)
!2897 = !DILocation(line: 1264, column: 226, scope: !2873, inlinedAt: !2875)
!2898 = !DILocalVariable(name: "data", arg: 1, scope: !2899, file: !325, line: 7, type: !2902)
!2899 = distinct !DISubprogram(name: "SS_TexHash", scope: !325, file: !325, line: 7, type: !2900, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2904, keyInstructions: true)
!2900 = !DISubroutineType(types: !2901)
!2901 = !{!7, !2902, !7}
!2902 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2903, size: 64)
!2903 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!2904 = !{!2898, !2905, !2906, !2909, !2910, !2911, !2912, !2913}
!2905 = !DILocalVariable(name: "size", arg: 2, scope: !2899, file: !325, line: 7, type: !7)
!2906 = !DILocalVariable(name: "p", scope: !2899, file: !325, line: 7, type: !2907)
!2907 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2908, size: 64)
!2908 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !38)
!2909 = !DILocalVariable(name: "i", scope: !2899, file: !325, line: 7, type: !7)
!2910 = !DILocalVariable(name: "h", scope: !2899, file: !325, line: 7, type: !7)
!2911 = !DILocalVariable(name: "n", scope: !2899, file: !325, line: 7, type: !7)
!2912 = !DILocalVariable(name: "entry", scope: !2899, file: !325, line: 7, type: !7)
!2913 = !DILocalVariable(name: "v", scope: !2914, file: !325, line: 9, type: !7)
!2914 = distinct !DILexicalBlock(scope: !2915, file: !325, line: 9, column: 21)
!2915 = distinct !DILexicalBlock(scope: !2899, file: !325, line: 9, column: 2)
!2916 = !DILocation(line: 0, scope: !2899, inlinedAt: !2917)
!2917 = distinct !DILocation(line: 1264, column: 215, scope: !2873, inlinedAt: !2875)
!2918 = !DILocation(line: 8, column: 24, scope: !2899, inlinedAt: !2917, atomGroup: 5, atomRank: 2)
!2919 = !DILocation(line: 8, column: 50, scope: !2899, inlinedAt: !2917)
!2920 = !DILocation(line: 8, column: 50, scope: !2899, inlinedAt: !2917, atomGroup: 6, atomRank: 2)
!2921 = !DILocation(line: 8, column: 80, scope: !2922, inlinedAt: !2917, atomGroup: 7, atomRank: 1)
!2922 = distinct !DILexicalBlock(scope: !2899, file: !325, line: 8, column: 77)
!2923 = !DILocation(line: 8, column: 115, scope: !2899, inlinedAt: !2917, atomGroup: 11, atomRank: 2)
!2924 = !DILocation(line: 8, column: 141, scope: !2925, inlinedAt: !2917)
!2925 = distinct !DILexicalBlock(scope: !2899, file: !325, line: 8, column: 122)
!2926 = !DILocation(line: 8, column: 148, scope: !2925, inlinedAt: !2917)
!2927 = !DILocation(line: 8, column: 135, scope: !2925, inlinedAt: !2917, atomGroup: 13, atomRank: 2)
!2928 = !DILocation(line: 8, column: 132, scope: !2925, inlinedAt: !2917, atomGroup: 13, atomRank: 1)
!2929 = !DILocation(line: 9, column: 2, scope: !2899, inlinedAt: !2917, atomGroup: 217, atomRank: 1)
!2930 = !DILocation(line: 9, column: 33, scope: !2914, inlinedAt: !2917)
!2931 = !DILocation(line: 9, column: 33, scope: !2914, inlinedAt: !2917, atomGroup: 18, atomRank: 3)
!2932 = !DILocation(line: 0, scope: !2914, inlinedAt: !2917)
!2933 = !DILocation(line: 9, column: 47, scope: !2934, inlinedAt: !2917, atomGroup: 19, atomRank: 1)
!2934 = distinct !DILexicalBlock(scope: !2914, file: !325, line: 9, column: 41)
!2935 = !DILocation(line: 9, column: 58, scope: !2934, inlinedAt: !2917, atomGroup: 21, atomRank: 2)
!2936 = !DILocation(line: 9, column: 65, scope: !2934, inlinedAt: !2917, atomGroup: 21, atomRank: 1)
!2937 = !DILocation(line: 9, column: 91, scope: !2934, inlinedAt: !2917)
!2938 = !DILocation(line: 9, column: 95, scope: !2934, inlinedAt: !2917, atomGroup: 23, atomRank: 2)
!2939 = !DILocation(line: 9, column: 54, scope: !2934, inlinedAt: !2917, atomGroup: 23, atomRank: 1)
!2940 = !DILocation(line: 9, column: 101, scope: !2934, inlinedAt: !2917)
!2941 = !DILocation(line: 9, scope: !2914, inlinedAt: !2917, atomGroup: 18, atomRank: 1)
!2942 = !DILocation(line: 9, column: 109, scope: !2914, inlinedAt: !2917)
!2943 = !DILocation(line: 9, column: 112, scope: !2914, inlinedAt: !2917, atomGroup: 25, atomRank: 2)
!2944 = !DILocation(line: 9, column: 18, scope: !2915, inlinedAt: !2917, atomGroup: 26, atomRank: 2)
!2945 = !DILocation(line: 9, column: 11, scope: !2915, inlinedAt: !2917, atomGroup: 16, atomRank: 1)
!2946 = !DILocation(line: 9, column: 2, scope: !2899, inlinedAt: !2917, atomGroup: 17, atomRank: 1)
!2947 = distinct !{!2947, !2948, !2949}
!2948 = !DILocation(line: 9, column: 2, scope: !2899, inlinedAt: !2917)
!2949 = !DILocation(line: 9, column: 123, scope: !2899, inlinedAt: !2917)
!2950 = !DILocation(line: 1264, column: 249, scope: !2873, inlinedAt: !2875, atomGroup: 11, atomRank: 2)
!2951 = !DILocation(line: 1264, column: 213, scope: !2873, inlinedAt: !2875, atomGroup: 11, atomRank: 1)
!2952 = !DILocation(line: 1264, column: 264, scope: !2953, inlinedAt: !2875)
!2953 = distinct !DILexicalBlock(scope: !2873, file: !6, line: 1264, column: 263)
!2954 = !DILocation(line: 1264, column: 316, scope: !2953, inlinedAt: !2875)
!2955 = !DILocation(line: 1264, column: 325, scope: !2872, inlinedAt: !2875, atomGroup: 12, atomRank: 2)
!2956 = !DILocation(line: 1264, column: 325, scope: !2872, inlinedAt: !2875, atomGroup: 12, atomRank: 1)
!2957 = !DILocation(line: 0, scope: !2870, inlinedAt: !2875)
!2958 = !DILocation(line: 1264, column: 411, scope: !2870, inlinedAt: !2875, atomGroup: 14, atomRank: 2)
!2959 = !DILocation(line: 1264, column: 456, scope: !2870, inlinedAt: !2875)
!2960 = !DILocation(line: 1264, column: 434, scope: !2870, inlinedAt: !2875)
!2961 = !DILocation(line: 1264, column: 485, scope: !2871, inlinedAt: !2875, atomGroup: 15, atomRank: 1)
!2962 = !DILocation(line: 1264, column: 488, scope: !2871, inlinedAt: !2875)
!2963 = !DILocation(line: 1265, column: 2, scope: !2846, inlinedAt: !2875)
!2964 = !DILocation(line: 1266, column: 1, scope: !2846, inlinedAt: !2875)
!2965 = !DILocation(line: 1358, column: 5, scope: !2829)
!2966 = !DILocation(line: 1360, column: 1, scope: !2829, atomGroup: 5, atomRank: 1)
!2967 = distinct !DISubprogram(name: "EftStageScroll_Load", scope: !6, file: !6, line: 1538, type: !226, scopeLine: 1538, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2968, keyInstructions: true)
!2968 = !{!2969, !2970, !2971, !2972, !2973, !2974, !2975, !2976, !2978, !2979, !2980, !2981, !2983, !2984, !2985, !2986}
!2969 = !DILocalVariable(name: "dir", scope: !2967, file: !6, line: 1539, type: !113)
!2970 = !DILocalVariable(name: "v", scope: !2967, file: !6, line: 1540, type: !13)
!2971 = !DILocalVariable(name: "file", scope: !2967, file: !6, line: 1541, type: !163)
!2972 = !DILocalVariable(name: "p", scope: !2967, file: !6, line: 1542, type: !163)
!2973 = !DILocalVariable(name: "texPack", scope: !2967, file: !6, line: 1543, type: !163)
!2974 = !DILocalVariable(name: "deg", scope: !2967, file: !6, line: 1544, type: !43)
!2975 = !DILocalVariable(name: "angle", scope: !2967, file: !6, line: 1545, type: !43)
!2976 = !DILocalVariable(name: "t", scope: !2977, file: !6, line: 1550, type: !21)
!2977 = distinct !DILexicalBlock(scope: !2967, file: !6, line: 1550, column: 5)
!2978 = !DILocalVariable(name: "a", scope: !2977, file: !6, line: 1550, type: !21)
!2979 = !DILocalVariable(name: "b", scope: !2977, file: !6, line: 1550, type: !21)
!2980 = !DILocalVariable(name: "stage", scope: !2977, file: !6, line: 1552, type: !15)
!2981 = !DILocalVariable(name: "__r2l104", scope: !2982, file: !6, line: 1554, type: !21)
!2982 = distinct !DILexicalBlock(scope: !2977, file: !6, line: 1554, column: 13)
!2983 = !DILocalVariable(name: "__r2l105", scope: !2982, file: !6, line: 1554, type: !163)
!2984 = !DILocalVariable(name: "__r2l106", scope: !2982, file: !6, line: 1554, type: !21)
!2985 = !DILocalVariable(name: "__r2l107", scope: !2982, file: !6, line: 1554, type: !163)
!2986 = !DILocalVariable(name: "__r2l108", scope: !2982, file: !6, line: 1554, type: !15)
!2987 = !DILocation(line: 1541, column: 32, scope: !2967)
!2988 = !DILocation(line: 1541, column: 44, scope: !2967)
!2989 = !DILocation(line: 1541, column: 44, scope: !2967, atomGroup: 1, atomRank: 2)
!2990 = !DILocation(line: 0, scope: !2967)
!2991 = !DILocation(line: 1547, column: 17, scope: !2967)
!2992 = !DILocation(line: 1547, column: 60, scope: !2967)
!2993 = !DILocation(line: 1547, column: 14, scope: !2967, atomGroup: 2, atomRank: 2)
!2994 = !DILocation(line: 1548, column: 23, scope: !2967)
!2995 = !DILocation(line: 1548, column: 66, scope: !2967)
!2996 = !DILocation(line: 1548, column: 20, scope: !2967, atomGroup: 3, atomRank: 2)
!2997 = !DILocation(line: 0, scope: !2977)
!2998 = !DILocation(line: 1550, column: 86, scope: !2977)
!2999 = !DILocation(line: 1550, column: 86, scope: !2977, atomGroup: 6, atomRank: 2)
!3000 = !DILocation(line: 1552, column: 18, scope: !2977, atomGroup: 7, atomRank: 2)
!3001 = !DILocation(line: 1553, column: 32, scope: !2977, atomGroup: 9, atomRank: 2)
!3002 = !DILocation(line: 1553, column: 38, scope: !2977, atomGroup: 9, atomRank: 1)
!3003 = !DILocation(line: 1553, column: 41, scope: !2977)
!3004 = !DILocation(line: 1553, column: 41, scope: !2977, atomGroup: 10, atomRank: 2)
!3005 = !DILocation(line: 1553, column: 61, scope: !2977, atomGroup: 10, atomRank: 1)
!3006 = !DILocation(line: 1553, column: 65, scope: !2977, atomGroup: 11, atomRank: 2)
!3007 = !DILocation(line: 1553, column: 69, scope: !2977, atomGroup: 11, atomRank: 1)
!3008 = !DILocation(line: 1553, column: 73, scope: !2977, atomGroup: 12, atomRank: 2)
!3009 = !DILocation(line: 1553, column: 77, scope: !2977, atomGroup: 12, atomRank: 1)
!3010 = !DILocation(line: 1554, column: 40, scope: !2982, atomGroup: 14, atomRank: 2)
!3011 = !DILocation(line: 0, scope: !2982)
!3012 = !DILocation(line: 1554, column: 98, scope: !2982, atomGroup: 16, atomRank: 2)
!3013 = !DILocation(line: 1554, column: 161, scope: !2982)
!3014 = !DILocation(line: 1554, column: 192, scope: !2982, atomGroup: 19, atomRank: 2)
!3015 = !DILocation(line: 1554, column: 161, scope: !2982, atomGroup: 19, atomRank: 1)
!3016 = !DILocation(line: 1554, column: 204, scope: !2982)
!3017 = !DILocation(line: 1554, column: 235, scope: !2982, atomGroup: 20, atomRank: 2)
!3018 = !DILocation(line: 1554, column: 204, scope: !2982, atomGroup: 20, atomRank: 1)
!3019 = !DILocation(line: 1554, column: 246, scope: !2982)
!3020 = !DILocation(line: 1554, column: 277, scope: !2982, atomGroup: 21, atomRank: 2)
!3021 = !DILocation(line: 1554, column: 246, scope: !2982, atomGroup: 21, atomRank: 1)
!3022 = !DILocation(line: 1554, column: 161, scope: !2982, atomGroup: 18, atomRank: 2)
!3023 = !DILocation(line: 1554, column: 319, scope: !2982)
!3024 = !DILocation(line: 1554, column: 339, scope: !2982)
!3025 = !DILocation(line: 1554, column: 297, scope: !2982, atomGroup: 8, atomRank: 2)
!3026 = !DILocation(line: 1553, column: 24, scope: !2977)
!3027 = !DILocation(line: 1553, column: 24, scope: !2977, atomGroup: 8, atomRank: 2)
!3028 = !DILocation(line: 1553, column: 22, scope: !2977, atomGroup: 8, atomRank: 1)
!3029 = !DILocation(line: 1556, column: 5, scope: !2967)
!3030 = !DILocation(line: 1556, column: 22, scope: !2967)
!3031 = !DILocation(line: 1556, column: 30, scope: !2967, atomGroup: 22, atomRank: 1)
!3032 = !DILocation(line: 1557, column: 6, scope: !2967)
!3033 = !DILocation(line: 1557, column: 6, scope: !2967, atomGroup: 23, atomRank: 1)
!3034 = !DILocation(line: 1557, column: 64, scope: !2967, atomGroup: 24, atomRank: 2)
!3035 = !DILocation(line: 1558, column: 29, scope: !2967, atomGroup: 25, atomRank: 2)
!3036 = !DILocation(line: 1558, column: 5, scope: !2967)
!3037 = !DILocation(line: 1558, column: 22, scope: !2967)
!3038 = !DILocation(line: 1558, column: 27, scope: !2967, atomGroup: 25, atomRank: 1)
!3039 = !DILocation(line: 1559, column: 6, scope: !2967)
!3040 = !DILocation(line: 1559, column: 6, scope: !2967, atomGroup: 26, atomRank: 1)
!3041 = !DILocation(line: 1559, column: 64, scope: !2967, atomGroup: 27, atomRank: 2)
!3042 = !DILocation(line: 1560, column: 31, scope: !2967, atomGroup: 28, atomRank: 2)
!3043 = !DILocation(line: 1560, column: 5, scope: !2967)
!3044 = !DILocation(line: 1560, column: 22, scope: !2967)
!3045 = !DILocation(line: 1560, column: 29, scope: !2967, atomGroup: 28, atomRank: 1)
!3046 = !DILocation(line: 1561, column: 6, scope: !2967)
!3047 = !DILocation(line: 1561, column: 6, scope: !2967, atomGroup: 29, atomRank: 1)
!3048 = !DILocation(line: 1561, column: 64, scope: !2967, atomGroup: 30, atomRank: 2)
!3049 = !DILocation(line: 1562, column: 30, scope: !2967)
!3050 = !DILocation(line: 1562, column: 32, scope: !2967)
!3051 = !DILocation(line: 1562, column: 50, scope: !2967)
!3052 = !DILocation(line: 1562, column: 67, scope: !2967)
!3053 = !DILocation(line: 1562, column: 48, scope: !2967, atomGroup: 31, atomRank: 2)
!3054 = !DILocation(line: 1562, column: 22, scope: !2967)
!3055 = !DILocation(line: 1562, column: 28, scope: !2967, atomGroup: 31, atomRank: 1)
!3056 = !DILocation(line: 1563, column: 6, scope: !2967)
!3057 = !DILocation(line: 1563, column: 6, scope: !2967, atomGroup: 32, atomRank: 1)
!3058 = !DILocation(line: 1564, column: 30, scope: !2967, atomGroup: 34, atomRank: 2)
!3059 = !DILocation(line: 1564, column: 5, scope: !2967)
!3060 = !DILocation(line: 1564, column: 22, scope: !2967)
!3061 = !DILocation(line: 1564, column: 28, scope: !2967, atomGroup: 34, atomRank: 1)
!3062 = !DILocation(line: 1565, column: 9, scope: !3063)
!3063 = distinct !DILexicalBlock(scope: !2967, file: !6, line: 1565, column: 9)
!3064 = !DILocation(line: 1565, column: 26, scope: !3063)
!3065 = !DILocation(line: 1565, column: 32, scope: !3063, atomGroup: 35, atomRank: 2)
!3066 = !DILocation(line: 1565, column: 32, scope: !3063, atomGroup: 35, atomRank: 1)
!3067 = !DILocation(line: 1566, column: 21, scope: !3068)
!3068 = distinct !DILexicalBlock(scope: !3063, file: !6, line: 1565, column: 42)
!3069 = !DILocation(line: 1566, column: 16, scope: !3068)
!3070 = !DILocation(line: 1566, column: 33, scope: !3068)
!3071 = !DILocation(line: 1566, column: 48, scope: !3068, atomGroup: 36, atomRank: 2)
!3072 = !DILocation(line: 1567, column: 5, scope: !3068)
!3073 = !DILocation(line: 0, scope: !3063)
!3074 = !DILocation(line: 1563, column: 64, scope: !2967, atomGroup: 33, atomRank: 2)
!3075 = !DILocation(line: 1570, column: 35, scope: !2967)
!3076 = !DILocation(line: 1570, column: 51, scope: !2967)
!3077 = !DILocation(line: 1570, column: 13, scope: !2967, atomGroup: 38, atomRank: 2)
!3078 = !DILocation(line: 1571, column: 13, scope: !2967, atomGroup: 39, atomRank: 2)
!3079 = !DILocation(line: 1573, column: 13, scope: !2967, atomGroup: 41, atomRank: 2)
!3080 = !DILocation(line: 1575, column: 5, scope: !2967)
!3081 = !DILocation(line: 1575, column: 22, scope: !2967)
!3082 = !DILocation(line: 1575, column: 27, scope: !2967, atomGroup: 43, atomRank: 1)
!3083 = !DILocation(line: 1576, column: 5, scope: !2967)
!3084 = !DILocation(line: 1576, column: 22, scope: !2967)
!3085 = !DILocation(line: 1576, column: 27, scope: !2967, atomGroup: 44, atomRank: 1)
!3086 = !DILocation(line: 1577, column: 23, scope: !2967)
!3087 = !DILocation(line: 1577, column: 40, scope: !2967)
!3088 = !DILocation(line: 1577, column: 22, scope: !2967)
!3089 = !DILocation(line: 1577, column: 45, scope: !2967)
!3090 = !DILocation(line: 1577, column: 5, scope: !2967)
!3091 = !DILocation(line: 1578, column: 18, scope: !2967)
!3092 = !DILocation(line: 1578, column: 35, scope: !2967)
!3093 = !DILocation(line: 1578, column: 42, scope: !2967)
!3094 = !DILocation(line: 1578, column: 5, scope: !2967)
!3095 = !DILocation(line: 1579, column: 20, scope: !2967)
!3096 = !DILocation(line: 1579, column: 37, scope: !2967)
!3097 = !DILocation(line: 1579, column: 62, scope: !2967)
!3098 = !DILocation(line: 1579, column: 44, scope: !2967)
!3099 = !DILocation(line: 1579, column: 5, scope: !2967)
!3100 = !DILocation(line: 1580, column: 21, scope: !2967)
!3101 = !DILocation(line: 1580, column: 38, scope: !2967)
!3102 = !DILocation(line: 1580, column: 5, scope: !2967)
!3103 = !DILocation(line: 1581, column: 1, scope: !2967, atomGroup: 45, atomRank: 1)
!3104 = !DISubprogram(name: "Port_StoryActive", scope: !6, file: !6, line: 1273, type: !2810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3105 = distinct !DISubprogram(name: "charge_ruined_load", scope: !6, file: !6, line: 1302, type: !226, scopeLine: 1302, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3106, keyInstructions: true)
!3106 = !{!3107, !3111, !3112, !3113, !3116, !3118, !3119, !3120, !3121, !3123, !3124, !3125, !3126}
!3107 = !DILocalVariable(name: "path", scope: !3105, file: !6, line: 1303, type: !3108)
!3108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !220, size: 8192, elements: !3109)
!3109 = !{!3110}
!3110 = !DISubrange(count: 1024)
!3111 = !DILocalVariable(name: "file", scope: !3105, file: !6, line: 1304, type: !2849)
!3112 = !DILocalVariable(name: "written", scope: !3105, file: !6, line: 1305, type: !15)
!3113 = !DILocalVariable(name: "__r2l78", scope: !3114, file: !6, line: 1311, type: !1208)
!3114 = distinct !DILexicalBlock(scope: !3115, file: !6, line: 1311, column: 36)
!3115 = distinct !DILexicalBlock(scope: !3105, file: !6, line: 1310, column: 9)
!3116 = !DILocalVariable(name: "__r2l79", scope: !3117, file: !6, line: 1314, type: !213)
!3117 = distinct !DILexicalBlock(scope: !3105, file: !6, line: 1314, column: 16)
!3118 = !DILocalVariable(name: "__r2l80", scope: !3117, file: !6, line: 1314, type: !239)
!3119 = !DILocalVariable(name: "__r2l81", scope: !3117, file: !6, line: 1314, type: !28)
!3120 = !DILocalVariable(name: "__r2l82", scope: !3117, file: !6, line: 1314, type: !239)
!3121 = !DILocalVariable(name: "__r2l83", scope: !3122, file: !6, line: 1345, type: !15)
!3122 = distinct !DILexicalBlock(scope: !3105, file: !6, line: 1345, column: 6)
!3123 = !DILocalVariable(name: "__r2l84", scope: !3122, file: !6, line: 1345, type: !15)
!3124 = !DILocalVariable(name: "__r2l85", scope: !3122, file: !6, line: 1345, type: !15)
!3125 = !DILocalVariable(name: "__r2l86", scope: !3122, file: !6, line: 1345, type: !15)
!3126 = !DILocalVariable(name: "__r2l87", scope: !3122, file: !6, line: 1345, type: !239)
!3127 = distinct !DIAssignID()
!3128 = !DILocation(line: 0, scope: !3105)
!3129 = !DILocation(line: 1303, column: 5, scope: !3105)
!3130 = !DILocation(line: 1307, column: 24, scope: !3105, atomGroup: 1, atomRank: 1)
!3131 = !DILocation(line: 1308, column: 5, scope: !3105)
!3132 = !DILocation(line: 1309, column: 9, scope: !3133)
!3133 = distinct !DILexicalBlock(scope: !3105, file: !6, line: 1309, column: 9)
!3134 = !DILocation(line: 1309, column: 28, scope: !3133)
!3135 = !DILocation(line: 1309, column: 26, scope: !3133, atomGroup: 2, atomRank: 2)
!3136 = !DILocation(line: 1309, column: 26, scope: !3133, atomGroup: 2, atomRank: 1)
!3137 = !DILocation(line: 1309, column: 66, scope: !3138)
!3138 = distinct !DILexicalBlock(scope: !3133, file: !6, line: 1309, column: 64)
!3139 = !DILocation(line: 1309, column: 86, scope: !3138, atomGroup: 3, atomRank: 1)
!3140 = !DILocation(line: 1310, column: 11, scope: !3115)
!3141 = !DILocation(line: 1310, column: 11, scope: !3115, atomGroup: 4, atomRank: 2)
!3142 = !DILocation(line: 1310, column: 27, scope: !3115, atomGroup: 4, atomRank: 1)
!3143 = !DILocation(line: 1310, column: 30, scope: !3115)
!3144 = !DILocation(line: 1310, column: 47, scope: !3115, atomGroup: 5, atomRank: 2)
!3145 = !DILocation(line: 1310, column: 53, scope: !3115, atomGroup: 5, atomRank: 1)
!3146 = !DILocation(line: 1310, column: 56, scope: !3115)
!3147 = !DILocation(line: 1310, column: 56, scope: !3115, atomGroup: 6, atomRank: 2)
!3148 = !DILocation(line: 1310, column: 75, scope: !3115, atomGroup: 6, atomRank: 1)
!3149 = !DILocation(line: 1310, column: 78, scope: !3115)
!3150 = !DILocation(line: 1310, column: 96, scope: !3115, atomGroup: 7, atomRank: 2)
!3151 = !DILocation(line: 1310, column: 102, scope: !3115, atomGroup: 7, atomRank: 1)
!3152 = !DILocation(line: 1311, column: 10, scope: !3115)
!3153 = !DILocation(line: 1311, column: 27, scope: !3115, atomGroup: 8, atomRank: 2)
!3154 = !DILocation(line: 1311, column: 32, scope: !3115, atomGroup: 8, atomRank: 1)
!3155 = !DILocation(line: 1311, column: 61, scope: !3114, atomGroup: 9, atomRank: 2)
!3156 = !DILocation(line: 0, scope: !3114)
!3157 = !DILocation(line: 1311, column: 87, scope: !3114)
!3158 = !DILocation(line: 1311, column: 131, scope: !3115, atomGroup: 10, atomRank: 2)
!3159 = !DILocation(line: 1310, column: 102, scope: !3115, atomGroup: 10, atomRank: 1)
!3160 = !DILocation(line: 1314, column: 59, scope: !3117, atomGroup: 13, atomRank: 2)
!3161 = !DILocation(line: 0, scope: !3117)
!3162 = !DILocation(line: 1314, column: 195, scope: !3117, atomGroup: 12, atomRank: 2)
!3163 = !DILocation(line: 1315, column: 21, scope: !3164, atomGroup: 17, atomRank: 1)
!3164 = distinct !DILexicalBlock(scope: !3105, file: !6, line: 1315, column: 9)
!3165 = !DILocation(line: 1318, column: 12, scope: !3105, atomGroup: 20, atomRank: 3)
!3166 = !DILocation(line: 1318, column: 12, scope: !3105, atomGroup: 20, atomRank: 2)
!3167 = !DILocation(line: 1319, column: 10, scope: !3168, atomGroup: 21, atomRank: 2)
!3168 = distinct !DILexicalBlock(scope: !3105, file: !6, line: 1319, column: 9)
!3169 = !DILocation(line: 1319, column: 9, scope: !3168, atomGroup: 21, atomRank: 1)
!3170 = !DILocation(line: 1322, column: 9, scope: !3171)
!3171 = distinct !DILexicalBlock(scope: !3105, file: !6, line: 1322, column: 9)
!3172 = !DILocation(line: 1322, column: 9, scope: !3171, atomGroup: 23, atomRank: 2)
!3173 = !DILocation(line: 1322, column: 33, scope: !3171, atomGroup: 23, atomRank: 1)
!3174 = !DILocation(line: 1323, column: 9, scope: !3171)
!3175 = !DILocation(line: 1323, column: 64, scope: !3171, atomGroup: 24, atomRank: 2)
!3176 = !DILocation(line: 1323, column: 90, scope: !3171, atomGroup: 24, atomRank: 1)
!3177 = !DILocation(line: 1324, column: 9, scope: !3171)
!3178 = !DILocation(line: 1324, column: 66, scope: !3171, atomGroup: 25, atomRank: 2)
!3179 = !DILocation(line: 1324, column: 93, scope: !3171, atomGroup: 25, atomRank: 1)
!3180 = !DILocation(line: 1325, column: 9, scope: !3171)
!3181 = !DILocation(line: 1325, column: 9, scope: !3171, atomGroup: 26, atomRank: 2)
!3182 = !DILocation(line: 1325, column: 33, scope: !3171, atomGroup: 26, atomRank: 1)
!3183 = !DILocation(line: 1326, column: 9, scope: !3171)
!3184 = !DILocation(line: 1326, column: 66, scope: !3171, atomGroup: 27, atomRank: 2)
!3185 = !DILocation(line: 1325, column: 33, scope: !3171, atomGroup: 27, atomRank: 1)
!3186 = !DILocation(line: 1327, column: 9, scope: !3187)
!3187 = distinct !DILexicalBlock(scope: !3171, file: !6, line: 1326, column: 94)
!3188 = !DILocation(line: 1328, column: 9, scope: !3187, atomGroup: 28, atomRank: 1)
!3189 = !DILocation(line: 1330, column: 5, scope: !3105)
!3190 = !DILocation(line: 1331, column: 10, scope: !3191)
!3191 = distinct !DILexicalBlock(scope: !3105, file: !6, line: 1331, column: 9)
!3192 = !DILocation(line: 1331, column: 10, scope: !3191, atomGroup: 29, atomRank: 2)
!3193 = !DILocation(line: 1332, column: 64, scope: !3191, atomGroup: 29, atomRank: 1)
!3194 = !DILocalVariable(name: "h", scope: !3195, file: !325, line: 5, type: !7)
!3195 = distinct !DISubprogram(name: "SS_Hash", scope: !325, file: !325, line: 5, type: !2900, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3196, keyInstructions: true)
!3196 = !{!3197, !3198, !3199, !3194}
!3197 = !DILocalVariable(name: "data", arg: 1, scope: !3195, file: !325, line: 5, type: !2902)
!3198 = !DILocalVariable(name: "size", arg: 2, scope: !3195, file: !325, line: 5, type: !7)
!3199 = !DILocalVariable(name: "p", scope: !3195, file: !325, line: 5, type: !2907)
!3200 = !DILocation(line: 0, scope: !3195, inlinedAt: !3201)
!3201 = distinct !DILocation(line: 1333, column: 9, scope: !3191)
!3202 = !DILocation(line: 5, column: 126, scope: !3195, inlinedAt: !3201, atomGroup: 7, atomRank: 2)
!3203 = !DILocation(line: 5, column: 124, scope: !3195, inlinedAt: !3201)
!3204 = !DILocation(line: 5, column: 123, scope: !3195, inlinedAt: !3201)
!3205 = !DILocation(line: 5, column: 129, scope: !3195, inlinedAt: !3201, atomGroup: 6, atomRank: 2)
!3206 = !DILocation(line: 5, column: 126, scope: !3195, inlinedAt: !3201, atomGroup: 316, atomRank: 2)
!3207 = !DILocation(line: 5, column: 129, scope: !3195, inlinedAt: !3201, atomGroup: 317, atomRank: 2)
!3208 = !DILocation(line: 5, column: 126, scope: !3195, inlinedAt: !3201, atomGroup: 321, atomRank: 2)
!3209 = !DILocation(line: 5, column: 129, scope: !3195, inlinedAt: !3201, atomGroup: 322, atomRank: 2)
!3210 = !DILocation(line: 5, column: 116, scope: !3195, inlinedAt: !3201, atomGroup: 325, atomRank: 2)
!3211 = !DILocation(line: 5, column: 126, scope: !3195, inlinedAt: !3201, atomGroup: 326, atomRank: 2)
!3212 = !DILocation(line: 5, column: 129, scope: !3195, inlinedAt: !3201, atomGroup: 327, atomRank: 2)
!3213 = !DILocation(line: 5, column: 106, scope: !3195, inlinedAt: !3201, atomGroup: 328, atomRank: 1)
!3214 = !DILocation(line: 5, column: 106, scope: !3195, inlinedAt: !3201, atomGroup: 329, atomRank: 1)
!3215 = distinct !{!3215, !3216, !3217}
!3216 = !DILocation(line: 5, column: 106, scope: !3195, inlinedAt: !3201)
!3217 = !DILocation(line: 5, column: 130, scope: !3195, inlinedAt: !3201)
!3218 = !DILocation(line: 1333, column: 59, scope: !3191, atomGroup: 30, atomRank: 2)
!3219 = !DILocation(line: 1332, column: 64, scope: !3191, atomGroup: 30, atomRank: 1)
!3220 = !DILocation(line: 1336, column: 5, scope: !3105)
!3221 = !DILocation(line: 1337, column: 21, scope: !3105, atomGroup: 32, atomRank: 1)
!3222 = !DILocation(line: 1338, column: 22, scope: !3105, atomGroup: 33, atomRank: 1)
!3223 = !DILocation(line: 1339, column: 5, scope: !3105)
!3224 = !DILocation(line: 1340, column: 5, scope: !3105)
!3225 = !DILocation(line: 1341, column: 5, scope: !3105)
!3226 = !DILocation(line: 1342, column: 5, scope: !3105)
!3227 = !DILocation(line: 1343, column: 5, scope: !3105)
!3228 = !DILocation(line: 1344, column: 24, scope: !3105, atomGroup: 34, atomRank: 1)
!3229 = !DILocation(line: 0, scope: !3122)
!3230 = !DILocation(line: 1345, column: 159, scope: !3122, atomGroup: 38, atomRank: 2)
!3231 = !DILocation(line: 1345, column: 240, scope: !3122)
!3232 = !DILocation(line: 1346, column: 1, scope: !3105)
!3233 = !DILocation(line: 1346, column: 1, scope: !3105, atomGroup: 40, atomRank: 1)
!3234 = distinct !DISubprogram(name: "EftStageScroll_Term", scope: !6, file: !6, line: 1363, type: !226, scopeLine: 1363, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3235, keyInstructions: true)
!3235 = !{!3236, !3240, !3241, !3244}
!3236 = !DILocalVariable(name: "__r2l90", scope: !3237, file: !6, line: 1370, type: !163)
!3237 = distinct !DILexicalBlock(scope: !3238, file: !6, line: 1370, column: 45)
!3238 = distinct !DILexicalBlock(scope: !3239, file: !6, line: 1370, column: 43)
!3239 = distinct !DILexicalBlock(scope: !3234, file: !6, line: 1370, column: 26)
!3240 = !DILocalVariable(name: "__r2l91", scope: !3237, file: !6, line: 1370, type: !13)
!3241 = !DILocalVariable(name: "__r2l92", scope: !3242, file: !6, line: 1372, type: !3243)
!3242 = distinct !DILexicalBlock(scope: !3234, file: !6, line: 1372, column: 6)
!3243 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !338, size: 32)
!3244 = !DILocalVariable(name: "__r2l93", scope: !3242, file: !6, line: 1372, type: !13)
!3245 = !DILocation(line: 1365, column: 5, scope: !3234)
!3246 = !DILocation(line: 1368, column: 24, scope: !3234, atomGroup: 1, atomRank: 1)
!3247 = !DILocation(line: 1369, column: 5, scope: !3234)
!3248 = !DILocation(line: 1370, column: 20, scope: !3234, atomGroup: 2, atomRank: 1)
!3249 = !DILocation(line: 1370, column: 26, scope: !3239)
!3250 = !DILocation(line: 1370, column: 26, scope: !3239, atomGroup: 3, atomRank: 2)
!3251 = !DILocation(line: 1370, column: 26, scope: !3239, atomGroup: 3, atomRank: 1)
!3252 = !DILocation(line: 0, scope: !3237)
!3253 = !DILocation(line: 1370, column: 112, scope: !3237, atomGroup: 5, atomRank: 2)
!3254 = !DILocation(line: 1370, column: 157, scope: !3237)
!3255 = !DILocation(line: 1370, column: 135, scope: !3237)
!3256 = !DILocation(line: 1370, column: 186, scope: !3238, atomGroup: 6, atomRank: 1)
!3257 = !DILocation(line: 1370, column: 189, scope: !3238)
!3258 = !DILocation(line: 1370, column: 190, scope: !3234)
!3259 = !DILocation(line: 1372, column: 31, scope: !3242, atomGroup: 7, atomRank: 2)
!3260 = !DILocation(line: 0, scope: !3242)
!3261 = !DILocation(line: 1372, column: 72, scope: !3242, atomGroup: 8, atomRank: 2)
!3262 = !DILocation(line: 1372, column: 117, scope: !3242)
!3263 = !DILocation(line: 1372, column: 95, scope: !3242)
!3264 = !DILocation(line: 1373, column: 21, scope: !3234, atomGroup: 9, atomRank: 1)
!3265 = !DILocation(line: 1374, column: 1, scope: !3234, atomGroup: 10, atomRank: 1)
!3266 = !DISubprogram(name: "IslandBoltsStop", scope: !6, file: !6, line: 1268, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3267 = !DISubprogram(name: "IslandPrivate_Port_ChargeBoltsBind", scope: !6, file: !6, line: 1283, type: !1164, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3268 = !DILocation(line: 1379, column: 18, scope: !225)
!3269 = !DILocation(line: 1379, column: 18, scope: !225, atomGroup: 2, atomRank: 2)
!3270 = !DILocation(line: 1379, column: 18, scope: !225, atomGroup: 2, atomRank: 1)
!3271 = !DILocation(line: 1349, column: 35, scope: !3272, inlinedAt: !3273)
!3272 = distinct !DISubprogram(name: "charge_ruined_level", scope: !6, file: !6, line: 1348, type: !2810, scopeLine: 1348, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3273 = distinct !DILocation(line: 1379, column: 39, scope: !225)
!3274 = !DILocation(line: 1349, column: 35, scope: !3272, inlinedAt: !3273, atomGroup: 3, atomRank: 2)
!3275 = !DILocation(line: 1349, column: 12, scope: !3272, inlinedAt: !3273, atomGroup: 3, atomRank: 1)
!3276 = !DILocation(line: 1349, column: 56, scope: !3272, inlinedAt: !3273)
!3277 = !DILocation(line: 1349, column: 12, scope: !3272, inlinedAt: !3273)
!3278 = !DILocation(line: 1379, column: 18, scope: !225, atomGroup: 1, atomRank: 2)
!3279 = !DILocation(line: 0, scope: !225)
!3280 = !DILocation(line: 1380, column: 19, scope: !225)
!3281 = !DILocation(line: 1380, column: 19, scope: !225, atomGroup: 4, atomRank: 2)
!3282 = !DILocation(line: 1380, column: 44, scope: !225, atomGroup: 4, atomRank: 1)
!3283 = !DILocation(line: 1380, column: 48, scope: !225)
!3284 = !DILocation(line: 1380, column: 66, scope: !225)
!3285 = !DILocation(line: 1380, column: 72, scope: !225)
!3286 = !DILocation(line: 1380, column: 44, scope: !225)
!3287 = !DILocation(line: 1380, column: 44, scope: !225, atomGroup: 3, atomRank: 2)
!3288 = !DILocation(line: 1381, column: 17, scope: !234)
!3289 = !DILocation(line: 1381, column: 25, scope: !234)
!3290 = !DILocation(line: 1381, column: 22, scope: !234, atomGroup: 5, atomRank: 2)
!3291 = !DILocation(line: 1381, column: 22, scope: !234, atomGroup: 5, atomRank: 1)
!3292 = !DILocation(line: 1382, column: 27, scope: !233, atomGroup: 6, atomRank: 1)
!3293 = !DILocation(line: 1383, column: 35, scope: !232, atomGroup: 7, atomRank: 2)
!3294 = !DILocation(line: 0, scope: !232)
!3295 = !DILocation(line: 1383, column: 122, scope: !232, atomGroup: 9, atomRank: 2)
!3296 = !DILocation(line: 1383, column: 156, scope: !232, atomGroup: 10, atomRank: 2)
!3297 = !DILocation(line: 1383, column: 238, scope: !232)
!3298 = !DILocation(line: 1384, column: 5, scope: !233)
!3299 = !DILocation(line: 1385, column: 9, scope: !3300)
!3300 = distinct !DILexicalBlock(scope: !225, file: !6, line: 1385, column: 9)
!3301 = !DILocation(line: 1385, column: 28, scope: !3300)
!3302 = !DILocation(line: 1385, column: 26, scope: !3300, atomGroup: 12, atomRank: 2)
!3303 = !DILocation(line: 1385, column: 26, scope: !3300, atomGroup: 12, atomRank: 1)
!3304 = !DILocation(line: 1385, column: 69, scope: !3305, atomGroup: 13, atomRank: 1)
!3305 = distinct !DILexicalBlock(scope: !3306, file: !6, line: 1385, column: 69)
!3306 = distinct !DILexicalBlock(scope: !3300, file: !6, line: 1385, column: 64)
!3307 = !DILocation(line: 1385, column: 79, scope: !3305)
!3308 = !DILocation(line: 1386, column: 10, scope: !3300)
!3309 = !DILocation(line: 1387, column: 9, scope: !3310, atomGroup: 14, atomRank: 2)
!3310 = distinct !DILexicalBlock(scope: !225, file: !6, line: 1387, column: 9)
!3311 = !DILocation(line: 1387, column: 16, scope: !3310, atomGroup: 14, atomRank: 1)
!3312 = !DILocation(line: 1388, column: 39, scope: !3313)
!3313 = distinct !DILexicalBlock(scope: !3310, file: !6, line: 1387, column: 29)
!3314 = !DILocation(line: 1388, column: 65, scope: !3313)
!3315 = !DILocation(line: 1388, column: 82, scope: !3313)
!3316 = !DILocation(line: 1388, column: 118, scope: !3313)
!3317 = !DILocation(line: 1388, column: 116, scope: !3313)
!3318 = !DILocation(line: 1388, column: 62, scope: !3313)
!3319 = !DILocation(line: 1388, column: 45, scope: !3313)
!3320 = !DILocation(line: 1388, column: 25, scope: !3313)
!3321 = !DILocation(line: 1388, column: 25, scope: !3313, atomGroup: 16, atomRank: 2)
!3322 = !DILocation(line: 1388, column: 25, scope: !3313, atomGroup: 16, atomRank: 1)
!3323 = !DILocation(line: 1389, column: 43, scope: !3324)
!3324 = distinct !DILexicalBlock(scope: !3313, file: !6, line: 1389, column: 13)
!3325 = !DILocation(line: 1389, column: 29, scope: !3324, atomGroup: 17, atomRank: 2)
!3326 = !DILocation(line: 1389, column: 29, scope: !3324, atomGroup: 17, atomRank: 1)
!3327 = !DILocation(line: 1389, column: 65, scope: !3324, atomGroup: 18, atomRank: 2)
!3328 = !DILocation(line: 1389, column: 65, scope: !3324, atomGroup: 18, atomRank: 1)
!3329 = !DILocation(line: 1389, column: 49, scope: !3324)
!3330 = !DILocation(line: 1392, column: 9, scope: !3331)
!3331 = distinct !DILexicalBlock(scope: !225, file: !6, line: 1392, column: 9)
!3332 = !DILocation(line: 1392, column: 27, scope: !3331)
!3333 = !DILocation(line: 1392, column: 33, scope: !3331)
!3334 = !DILocation(line: 1392, column: 33, scope: !3331, atomGroup: 19, atomRank: 2)
!3335 = !DILocation(line: 1392, column: 33, scope: !3331, atomGroup: 19, atomRank: 1)
!3336 = !DILocation(line: 1395, column: 10, scope: !3337)
!3337 = distinct !DILexicalBlock(scope: !225, file: !6, line: 1395, column: 9)
!3338 = !DILocation(line: 1395, column: 10, scope: !3337, atomGroup: 21, atomRank: 2)
!3339 = !DILocation(line: 1395, column: 9, scope: !3337, atomGroup: 21, atomRank: 1)
!3340 = !DILocation(line: 1398, column: 10, scope: !3341)
!3341 = distinct !DILexicalBlock(scope: !225, file: !6, line: 1398, column: 9)
!3342 = !DILocation(line: 1398, column: 27, scope: !3341)
!3343 = !DILocation(line: 1398, column: 10, scope: !3341, atomGroup: 23, atomRank: 2)
!3344 = !DILocation(line: 1398, column: 9, scope: !3341, atomGroup: 23, atomRank: 1)
!3345 = !DILocation(line: 1402, column: 16, scope: !241)
!3346 = !DILocation(line: 1402, column: 16, scope: !241, atomGroup: 26, atomRank: 2)
!3347 = !DILocation(line: 1402, column: 32, scope: !241, atomGroup: 26, atomRank: 1)
!3348 = !DILocation(line: 1402, column: 36, scope: !241)
!3349 = !DILocation(line: 1402, column: 36, scope: !241, atomGroup: 27, atomRank: 2)
!3350 = !DILocation(line: 1402, column: 55, scope: !241, atomGroup: 27, atomRank: 1)
!3351 = !DILocation(line: 1402, column: 58, scope: !241)
!3352 = !DILocation(line: 1402, column: 76, scope: !241, atomGroup: 28, atomRank: 2)
!3353 = !DILocation(line: 1402, column: 82, scope: !241, atomGroup: 28, atomRank: 1)
!3354 = !DILocation(line: 1402, column: 85, scope: !241)
!3355 = !DILocation(line: 1402, column: 102, scope: !241, atomGroup: 29, atomRank: 2)
!3356 = !DILocation(line: 1402, column: 16, scope: !241, atomGroup: 29, atomRank: 1)
!3357 = !DILocation(line: 1403, column: 22, scope: !241)
!3358 = !DILocation(line: 1402, column: 16, scope: !241, atomGroup: 25, atomRank: 2)
!3359 = !DILocation(line: 0, scope: !241)
!3360 = !DILocation(line: 1403, column: 66, scope: !241)
!3361 = !DILocation(line: 1403, column: 83, scope: !241)
!3362 = !DILocation(line: 1403, column: 104, scope: !241)
!3363 = !DILocation(line: 1403, column: 118, scope: !241)
!3364 = !DILocation(line: 1403, column: 135, scope: !241)
!3365 = !DILocation(line: 1403, column: 116, scope: !241)
!3366 = !DILocation(line: 1403, column: 103, scope: !241)
!3367 = !DILocation(line: 1403, column: 88, scope: !241, atomGroup: 30, atomRank: 2)
!3368 = !DILocation(line: 1405, column: 54, scope: !244, atomGroup: 31, atomRank: 2)
!3369 = !DILocation(line: 0, scope: !244)
!3370 = !DILocation(line: 1405, column: 82, scope: !248)
!3371 = !DILocation(line: 1405, column: 80, scope: !248, atomGroup: 32, atomRank: 2)
!3372 = !DILocation(line: 1405, column: 91, scope: !248, atomGroup: 32, atomRank: 1)
!3373 = !DILocation(line: 1405, column: 99, scope: !248)
!3374 = !DILocation(line: 1405, column: 105, scope: !248)
!3375 = !DILocation(line: 1405, column: 102, scope: !248, atomGroup: 33, atomRank: 2)
!3376 = !DILocation(line: 1405, column: 91, scope: !248, atomGroup: 33, atomRank: 1)
!3377 = !DILocation(line: 1405, column: 214, scope: !246, atomGroup: 34, atomRank: 3)
!3378 = !DILocation(line: 1405, column: 203, scope: !246, atomGroup: 34, atomRank: 2)
!3379 = !DILocation(line: 0, scope: !246)
!3380 = !DILocation(line: 1405, column: 256, scope: !246, atomGroup: 35, atomRank: 2)
!3381 = !DILocation(line: 1405, column: 310, scope: !246, atomGroup: 36, atomRank: 2)
!3382 = !DILocation(line: 1405, column: 426, scope: !246)
!3383 = !DILocation(line: 1405, column: 505, scope: !247, atomGroup: 39, atomRank: 1)
!3384 = !DILocation(line: 1405, column: 521, scope: !247, atomGroup: 40, atomRank: 1)
!3385 = !DILocation(line: 1405, column: 528, scope: !247)
!3386 = !DILocation(line: 1406, column: 29, scope: !241)
!3387 = !DILocation(line: 1406, column: 46, scope: !241)
!3388 = !DILocation(line: 1406, column: 50, scope: !241)
!3389 = !DILocation(line: 1406, column: 23, scope: !241)
!3390 = !DILocation(line: 1406, column: 27, scope: !241)
!3391 = !DILocation(line: 1406, column: 27, scope: !241, atomGroup: 41, atomRank: 2)
!3392 = !DILocation(line: 1406, column: 27, scope: !241, atomGroup: 41, atomRank: 1)
!3393 = !DILocation(line: 1407, column: 29, scope: !241)
!3394 = !DILocation(line: 1407, column: 46, scope: !241)
!3395 = !DILocation(line: 1407, column: 50, scope: !241)
!3396 = !DILocation(line: 1407, column: 23, scope: !241)
!3397 = !DILocation(line: 1407, column: 27, scope: !241)
!3398 = !DILocation(line: 1407, column: 27, scope: !241, atomGroup: 42, atomRank: 2)
!3399 = !DILocation(line: 1407, column: 27, scope: !241, atomGroup: 42, atomRank: 1)
!3400 = !DILocation(line: 1412, column: 9, scope: !3401)
!3401 = distinct !DILexicalBlock(scope: !225, file: !6, line: 1412, column: 9)
!3402 = !DILocation(line: 1412, column: 26, scope: !3401)
!3403 = !DILocation(line: 1412, column: 50, scope: !3401)
!3404 = !DILocation(line: 1412, column: 31, scope: !3401, atomGroup: 43, atomRank: 2)
!3405 = !DILocation(line: 1412, column: 31, scope: !3401, atomGroup: 43, atomRank: 1)
!3406 = !DILocation(line: 1413, column: 55, scope: !3407, atomGroup: 44, atomRank: 2)
!3407 = distinct !DILexicalBlock(scope: !3401, file: !6, line: 1412, column: 56)
!3408 = !DILocation(line: 1414, column: 5, scope: !3407)
!3409 = !DILocation(line: 1414, column: 40, scope: !3410)
!3410 = distinct !DILexicalBlock(scope: !3401, file: !6, line: 1414, column: 16)
!3411 = !DILocation(line: 1414, column: 38, scope: !3410, atomGroup: 45, atomRank: 2)
!3412 = !DILocation(line: 1414, column: 38, scope: !3410, atomGroup: 45, atomRank: 1)
!3413 = !DILocation(line: 1415, column: 55, scope: !3414, atomGroup: 46, atomRank: 2)
!3414 = distinct !DILexicalBlock(scope: !3410, file: !6, line: 1414, column: 64)
!3415 = !DILocation(line: 1416, column: 5, scope: !3414)
!3416 = !DILocation(line: 0, scope: !3401)
!3417 = !DILocation(line: 1417, column: 9, scope: !3418)
!3418 = distinct !DILexicalBlock(scope: !225, file: !6, line: 1417, column: 9)
!3419 = !DILocation(line: 1417, column: 26, scope: !3418)
!3420 = !DILocation(line: 1417, column: 50, scope: !3418)
!3421 = !DILocation(line: 1417, column: 31, scope: !3418, atomGroup: 47, atomRank: 2)
!3422 = !DILocation(line: 1417, column: 31, scope: !3418, atomGroup: 47, atomRank: 1)
!3423 = !DILocation(line: 1418, column: 55, scope: !3424, atomGroup: 48, atomRank: 2)
!3424 = distinct !DILexicalBlock(scope: !3418, file: !6, line: 1417, column: 56)
!3425 = !DILocation(line: 1419, column: 5, scope: !3424)
!3426 = !DILocation(line: 1419, column: 40, scope: !3427)
!3427 = distinct !DILexicalBlock(scope: !3418, file: !6, line: 1419, column: 16)
!3428 = !DILocation(line: 1419, column: 38, scope: !3427, atomGroup: 49, atomRank: 2)
!3429 = !DILocation(line: 1419, column: 38, scope: !3427, atomGroup: 49, atomRank: 1)
!3430 = !DILocation(line: 1420, column: 55, scope: !3431, atomGroup: 50, atomRank: 2)
!3431 = distinct !DILexicalBlock(scope: !3427, file: !6, line: 1419, column: 64)
!3432 = !DILocation(line: 1421, column: 5, scope: !3431)
!3433 = !DILocation(line: 0, scope: !3418)
!3434 = !DILocation(line: 1422, column: 1, scope: !225, atomGroup: 51, atomRank: 1)
!3435 = !DISubprogram(name: "BtlScene_IsTimeStopped", scope: !6, file: !6, line: 152, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3436 = !DISubprogram(name: "Port_GroundChargeStormLevel", scope: !6, file: !6, line: 1260, type: !2810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3437 = !DISubprogram(name: "Port_GroundTrace", scope: !6, file: !6, line: 1297, type: !3438, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3438 = !DISubroutineType(types: !3439)
!3439 = !{null, !3440, !15, !15, !15, !15}
!3440 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3441, size: 64)
!3441 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !220)
!3442 = !DISubprogram(name: "PortStages_GrandTournamentIsland", scope: !6, file: !6, line: 1269, type: !2810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3443 = !DISubprogram(name: "IslandBoltsTick", scope: !6, file: !6, line: 1268, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3444 = !DISubprogram(name: "IslandPrivate_Port_ChargeBoltsUpdate", scope: !6, file: !6, line: 1284, type: !3445, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3445 = !DISubroutineType(types: !3446)
!3446 = !{null, !15, !15}
!3447 = !DISubprogram(name: "Port_GroundChargeSkyLevel", scope: !6, file: !6, line: 1267, type: !2810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3448 = distinct !DISubprogram(name: "EftStageScroll_Reset", scope: !6, file: !6, line: 1425, type: !226, scopeLine: 1425, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3449 = !DILocation(line: 1426, column: 5, scope: !3448)
!3450 = !DILocation(line: 1428, column: 5, scope: !3448)
!3451 = !DILocation(line: 1430, column: 1, scope: !3448, atomGroup: 1, atomRank: 1)
!3452 = distinct !DISubprogram(name: "EftStageScroll_DrawStub", scope: !6, file: !6, line: 1433, type: !226, scopeLine: 1433, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!3453 = !DILocation(line: 1434, column: 10, scope: !3454)
!3454 = distinct !DILexicalBlock(scope: !3452, file: !6, line: 1434, column: 9)
!3455 = !DILocation(line: 1434, column: 10, scope: !3454, atomGroup: 1, atomRank: 2)
!3456 = !DILocation(line: 1434, column: 9, scope: !3454, atomGroup: 1, atomRank: 1)
!3457 = !DILocation(line: 1438, column: 24, scope: !3458)
!3458 = distinct !DILexicalBlock(scope: !3452, file: !6, line: 1438, column: 9)
!3459 = !DILocation(line: 1438, column: 24, scope: !3458, atomGroup: 4, atomRank: 2)
!3460 = !DILocation(line: 1438, column: 44, scope: !3458, atomGroup: 4, atomRank: 1)
!3461 = !DILocation(line: 1439, column: 11, scope: !3458)
!3462 = !DILocation(line: 1439, column: 29, scope: !3458)
!3463 = !DILocation(line: 1439, column: 35, scope: !3458)
!3464 = !DILocation(line: 1439, column: 35, scope: !3458, atomGroup: 5, atomRank: 2)
!3465 = !DILocation(line: 1438, column: 44, scope: !3458, atomGroup: 5, atomRank: 1)
!3466 = !DILocation(line: 1440, column: 13, scope: !3467)
!3467 = distinct !DILexicalBlock(scope: !3468, file: !6, line: 1440, column: 13)
!3468 = distinct !DILexicalBlock(scope: !3458, file: !6, line: 1439, column: 61)
!3469 = !DILocation(line: 1440, column: 32, scope: !3467)
!3470 = !DILocation(line: 1440, column: 30, scope: !3467, atomGroup: 6, atomRank: 2)
!3471 = !DILocation(line: 1440, column: 30, scope: !3467, atomGroup: 6, atomRank: 1)
!3472 = !DILocation(line: 1440, column: 68, scope: !3467)
!3473 = !DILocation(line: 1349, column: 23, scope: !3272, inlinedAt: !3474)
!3474 = distinct !DILocation(line: 1441, column: 49, scope: !3467)
!3475 = !DILocation(line: 1349, column: 12, scope: !3272, inlinedAt: !3474, atomGroup: 2, atomRank: 2)
!3476 = !DILocation(line: 1349, column: 31, scope: !3272, inlinedAt: !3474, atomGroup: 2, atomRank: 1)
!3477 = !DILocation(line: 1349, column: 35, scope: !3272, inlinedAt: !3474)
!3478 = !DILocation(line: 1349, column: 35, scope: !3272, inlinedAt: !3474, atomGroup: 3, atomRank: 2)
!3479 = !DILocation(line: 1349, column: 12, scope: !3272, inlinedAt: !3474, atomGroup: 3, atomRank: 1)
!3480 = !DILocation(line: 1349, column: 56, scope: !3272, inlinedAt: !3474)
!3481 = !DILocation(line: 1349, column: 12, scope: !3272, inlinedAt: !3474)
!3482 = !DILocation(line: 1349, column: 12, scope: !3272, inlinedAt: !3474, atomGroup: 1, atomRank: 2)
!3483 = !DILocation(line: 1441, column: 14, scope: !3467)
!3484 = !DILocation(line: 1444, column: 1, scope: !3452, atomGroup: 7, atomRank: 1)
!3485 = !DISubprogram(name: "IslandBoltsRender", scope: !6, file: !6, line: 1268, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3486 = !DISubprogram(name: "IslandPrivate_Port_ChargeBoltsDraw", scope: !6, file: !6, line: 1285, type: !3487, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3487 = !DISubroutineType(types: !3488)
!3488 = !{null, !15}
!3489 = distinct !DISubprogram(name: "EftStageScroll_Draw", scope: !6, file: !6, line: 1447, type: !226, scopeLine: 1447, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3490, keyInstructions: true)
!3490 = !{!3491, !3492, !3494, !3496}
!3491 = !DILocalVariable(name: "m", scope: !3489, file: !6, line: 1448, type: !134)
!3492 = !DILocalVariable(name: "p", scope: !3489, file: !6, line: 1449, type: !3493)
!3493 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!3494 = !DILocalVariable(name: "level", scope: !3495, file: !6, line: 1490, type: !15)
!3495 = distinct !DILexicalBlock(scope: !3489, file: !6, line: 1489, column: 5)
!3496 = !DILocalVariable(name: "alpha", scope: !3497, file: !6, line: 1492, type: !15)
!3497 = distinct !DILexicalBlock(scope: !3498, file: !6, line: 1491, column: 20)
!3498 = distinct !DILexicalBlock(scope: !3495, file: !6, line: 1491, column: 13)
!3499 = distinct !DIAssignID()
!3500 = !DILocation(line: 0, scope: !3489)
!3501 = !DILocation(line: 1448, column: 5, scope: !3489)
!3502 = !DILocation(line: 1451, column: 9, scope: !3503)
!3503 = distinct !DILexicalBlock(scope: !3489, file: !6, line: 1451, column: 9)
!3504 = !DILocation(line: 1451, column: 25, scope: !3503, atomGroup: 1, atomRank: 2)
!3505 = !DILocation(line: 1451, column: 25, scope: !3503, atomGroup: 1, atomRank: 1)
!3506 = !DILocation(line: 1454, column: 10, scope: !3507)
!3507 = distinct !DILexicalBlock(scope: !3489, file: !6, line: 1454, column: 9)
!3508 = !DILocation(line: 1454, column: 10, scope: !3507, atomGroup: 3, atomRank: 2)
!3509 = !DILocation(line: 1454, column: 9, scope: !3507, atomGroup: 3, atomRank: 1)
!3510 = !DILocation(line: 1457, column: 5, scope: !3489)
!3511 = !DILocation(line: 1458, column: 10, scope: !3512)
!3512 = distinct !DILexicalBlock(scope: !3489, file: !6, line: 1458, column: 9)
!3513 = !DILocation(line: 1458, column: 27, scope: !3512)
!3514 = !DILocation(line: 1458, column: 10, scope: !3512, atomGroup: 5, atomRank: 2)
!3515 = !DILocation(line: 1458, column: 9, scope: !3512, atomGroup: 5, atomRank: 1)
!3516 = !DILocation(line: 1461, column: 10, scope: !3517)
!3517 = distinct !DILexicalBlock(scope: !3489, file: !6, line: 1461, column: 9)
!3518 = !DILocation(line: 1461, column: 10, scope: !3517, atomGroup: 7, atomRank: 2)
!3519 = !DILocation(line: 1461, column: 9, scope: !3517, atomGroup: 7, atomRank: 1)
!3520 = !DILocation(line: 1464, column: 5, scope: !3489)
!3521 = !DILocation(line: 1465, column: 9, scope: !3489, atomGroup: 9, atomRank: 3)
!3522 = !DILocation(line: 1465, column: 9, scope: !3489, atomGroup: 9, atomRank: 2)
!3523 = !DILocation(line: 1466, column: 10, scope: !3489, atomGroup: 10, atomRank: 1)
!3524 = !DILocation(line: 1467, column: 5, scope: !3489)
!3525 = !DILocation(line: 1467, column: 10, scope: !3489, atomGroup: 11, atomRank: 1)
!3526 = !DILocation(line: 1468, column: 7, scope: !3489, atomGroup: 12, atomRank: 2)
!3527 = !DILocation(line: 1469, column: 10, scope: !3489, atomGroup: 13, atomRank: 1)
!3528 = !DILocation(line: 1470, column: 5, scope: !3489)
!3529 = !DILocation(line: 1470, column: 10, scope: !3489, atomGroup: 14, atomRank: 1)
!3530 = !DILocation(line: 1471, column: 7, scope: !3489, atomGroup: 15, atomRank: 2)
!3531 = !DILocation(line: 1472, column: 10, scope: !3489, atomGroup: 16, atomRank: 1)
!3532 = !DILocation(line: 1473, column: 5, scope: !3489)
!3533 = !DILocation(line: 1473, column: 10, scope: !3489, atomGroup: 17, atomRank: 1)
!3534 = !DILocation(line: 1474, column: 7, scope: !3489, atomGroup: 18, atomRank: 2)
!3535 = !DILocation(line: 1475, column: 10, scope: !3489, atomGroup: 19, atomRank: 1)
!3536 = !DILocation(line: 1476, column: 5, scope: !3489)
!3537 = !DILocation(line: 1476, column: 10, scope: !3489, atomGroup: 20, atomRank: 1)
!3538 = !DILocation(line: 1477, column: 7, scope: !3489, atomGroup: 21, atomRank: 2)
!3539 = !DILocation(line: 1478, column: 19, scope: !3489)
!3540 = !DILocation(line: 1478, column: 5, scope: !3489)
!3541 = !DILocation(line: 1479, column: 5, scope: !3489)
!3542 = !DILocation(line: 1480, column: 5, scope: !3489)
!3543 = !DILocation(line: 1480, column: 15, scope: !3489, atomGroup: 22, atomRank: 1)
!3544 = distinct !DIAssignID()
!3545 = !DILocation(line: 1481, column: 5, scope: !3489)
!3546 = !DILocation(line: 1481, column: 15, scope: !3489, atomGroup: 23, atomRank: 1)
!3547 = distinct !DIAssignID()
!3548 = !DILocation(line: 1482, column: 5, scope: !3489)
!3549 = !DILocation(line: 1482, column: 15, scope: !3489, atomGroup: 24, atomRank: 1)
!3550 = distinct !DIAssignID()
!3551 = !DILocation(line: 1483, column: 23, scope: !3489)
!3552 = !DILocation(line: 1483, column: 40, scope: !3489)
!3553 = !DILocation(line: 1483, column: 5, scope: !3489)
!3554 = !DILocation(line: 1484, column: 24, scope: !3489)
!3555 = !DILocation(line: 1484, column: 41, scope: !3489)
!3556 = !DILocation(line: 1484, column: 65, scope: !3489)
!3557 = !DILocation(line: 1484, column: 5, scope: !3489)
!3558 = !DILocation(line: 1485, column: 22, scope: !3489)
!3559 = !DILocation(line: 1485, column: 39, scope: !3489)
!3560 = !DILocation(line: 1485, column: 63, scope: !3489)
!3561 = !DILocation(line: 1485, column: 86, scope: !3489)
!3562 = !DILocation(line: 1485, column: 5, scope: !3489)
!3563 = !DILocation(line: 1486, column: 20, scope: !3489)
!3564 = !DILocation(line: 1486, column: 37, scope: !3489)
!3565 = !DILocation(line: 1486, column: 5, scope: !3489)
!3566 = !DILocation(line: 1487, column: 21, scope: !3489)
!3567 = !DILocation(line: 1487, column: 38, scope: !3489)
!3568 = !DILocation(line: 1487, column: 5, scope: !3489)
!3569 = !DILocation(line: 1349, column: 23, scope: !3272, inlinedAt: !3570)
!3570 = distinct !DILocation(line: 1490, column: 21, scope: !3495)
!3571 = !DILocation(line: 1349, column: 12, scope: !3272, inlinedAt: !3570, atomGroup: 2, atomRank: 2)
!3572 = !DILocation(line: 1349, column: 31, scope: !3272, inlinedAt: !3570, atomGroup: 2, atomRank: 1)
!3573 = !DILocation(line: 1349, column: 35, scope: !3272, inlinedAt: !3570)
!3574 = !DILocation(line: 1349, column: 35, scope: !3272, inlinedAt: !3570, atomGroup: 3, atomRank: 2)
!3575 = !DILocation(line: 1349, column: 12, scope: !3272, inlinedAt: !3570, atomGroup: 3, atomRank: 1)
!3576 = !DILocation(line: 1349, column: 56, scope: !3272, inlinedAt: !3570)
!3577 = !DILocation(line: 0, scope: !3495)
!3578 = !DILocation(line: 1491, column: 13, scope: !3498, atomGroup: 26, atomRank: 2)
!3579 = !DILocation(line: 1491, column: 13, scope: !3498, atomGroup: 26, atomRank: 1)
!3580 = !DILocation(line: 1492, column: 31, scope: !3497)
!3581 = !DILocation(line: 1492, column: 37, scope: !3497, atomGroup: 27, atomRank: 2)
!3582 = !DILocation(line: 0, scope: !3497)
!3583 = !DILocation(line: 1493, column: 23, scope: !3584, atomGroup: 28, atomRank: 1)
!3584 = distinct !DILexicalBlock(scope: !3497, file: !6, line: 1493, column: 17)
!3585 = !DILocalVariable(name: "set", arg: 1, scope: !3586, file: !6, line: 1519, type: !1289)
!3586 = distinct !DISubprogram(name: "stage_scroll_upload", scope: !6, file: !6, line: 1519, type: !3587, scopeLine: 1519, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3589, keyInstructions: true)
!3587 = !DISubroutineType(types: !3588)
!3588 = !{null, !1289, !13, !13}
!3589 = !{!3585, !3590, !3591, !3592, !3593, !3594}
!3590 = !DILocalVariable(name: "tcc", arg: 2, scope: !3586, file: !6, line: 1519, type: !13)
!3591 = !DILocalVariable(name: "tfx", arg: 3, scope: !3586, file: !6, line: 1519, type: !13)
!3592 = !DILocalVariable(name: "tbp", scope: !3586, file: !6, line: 1524, type: !13)
!3593 = !DILocalVariable(name: "cbp", scope: !3586, file: !6, line: 1525, type: !13)
!3594 = !DILocalVariable(name: "i", scope: !3586, file: !6, line: 1526, type: !13)
!3595 = !DILocation(line: 0, scope: !3586, inlinedAt: !3596)
!3596 = distinct !DILocation(line: 1494, column: 13, scope: !3497)
!3597 = !DILocation(line: 1528, column: 26, scope: !3598, inlinedAt: !3596)
!3598 = distinct !DILexicalBlock(scope: !3586, file: !6, line: 1528, column: 5)
!3599 = !DILocation(line: 1528, column: 19, scope: !3598, inlinedAt: !3596, atomGroup: 225, atomRank: 1)
!3600 = !DILocation(line: 1528, column: 5, scope: !3586, inlinedAt: !3596, atomGroup: 226, atomRank: 1)
!3601 = !DILocation(line: 1529, column: 29, scope: !3602, inlinedAt: !3596)
!3602 = distinct !DILexicalBlock(scope: !3598, file: !6, line: 1528, column: 38)
!3603 = !DILocation(line: 1529, column: 41, scope: !3602, inlinedAt: !3596)
!3604 = !DILocation(line: 1529, column: 46, scope: !3602, inlinedAt: !3596)
!3605 = !DILocation(line: 1529, column: 109, scope: !3602, inlinedAt: !3596)
!3606 = !DILocation(line: 1530, column: 31, scope: !3602, inlinedAt: !3596)
!3607 = !DILocation(line: 1530, column: 40, scope: !3602, inlinedAt: !3596)
!3608 = !DILocation(line: 1529, column: 87, scope: !3602, inlinedAt: !3596)
!3609 = !DILocation(line: 1530, column: 28, scope: !3602, inlinedAt: !3596, atomGroup: 6, atomRank: 2)
!3610 = !DILocation(line: 1529, column: 26, scope: !3602, inlinedAt: !3596, atomGroup: 6, atomRank: 1)
!3611 = !DILocation(line: 1531, column: 32, scope: !3602, inlinedAt: !3596)
!3612 = !DILocation(line: 1531, column: 20, scope: !3602, inlinedAt: !3596)
!3613 = !DILocation(line: 1531, column: 9, scope: !3602, inlinedAt: !3596)
!3614 = !DILocation(line: 1532, column: 28, scope: !3602, inlinedAt: !3596)
!3615 = !DILocation(line: 1532, column: 33, scope: !3602, inlinedAt: !3596)
!3616 = !DILocation(line: 1532, column: 13, scope: !3602, inlinedAt: !3596, atomGroup: 7, atomRank: 2)
!3617 = !DILocation(line: 1533, column: 33, scope: !3602, inlinedAt: !3596)
!3618 = !DILocation(line: 1533, column: 13, scope: !3602, inlinedAt: !3596, atomGroup: 8, atomRank: 2)
!3619 = !DILocation(line: 1528, column: 34, scope: !3598, inlinedAt: !3596, atomGroup: 9, atomRank: 2)
!3620 = !DILocation(line: 1528, column: 19, scope: !3598, inlinedAt: !3596, atomGroup: 4, atomRank: 1)
!3621 = !DILocation(line: 1528, column: 5, scope: !3586, inlinedAt: !3596, atomGroup: 5, atomRank: 1)
!3622 = distinct !{!3622, !3623, !3624}
!3623 = !DILocation(line: 1528, column: 5, scope: !3586, inlinedAt: !3596)
!3624 = !DILocation(line: 1534, column: 5, scope: !3586, inlinedAt: !3596)
!3625 = !DILocation(line: 1495, column: 17, scope: !3626)
!3626 = distinct !DILexicalBlock(scope: !3497, file: !6, line: 1495, column: 17)
!3627 = !DILocation(line: 1495, column: 34, scope: !3626, atomGroup: 30, atomRank: 2)
!3628 = !DILocation(line: 1495, column: 34, scope: !3626, atomGroup: 30, atomRank: 1)
!3629 = !DILocation(line: 1495, column: 99, scope: !3626)
!3630 = !DILocation(line: 1495, column: 101, scope: !3626)
!3631 = !DILocation(line: 1495, column: 89, scope: !3626)
!3632 = !DILocation(line: 1495, column: 40, scope: !3626)
!3633 = !DILocation(line: 1496, column: 68, scope: !3626)
!3634 = !DILocation(line: 1496, column: 18, scope: !3626)
!3635 = !DILocation(line: 1497, column: 61, scope: !3497)
!3636 = !DILocation(line: 1497, column: 13, scope: !3497)
!3637 = !DILocation(line: 1498, column: 59, scope: !3497)
!3638 = !DILocation(line: 1498, column: 13, scope: !3497)
!3639 = !DILocation(line: 1499, column: 13, scope: !3497)
!3640 = !DILocation(line: 1500, column: 13, scope: !3497)
!3641 = !DILocation(line: 1501, column: 9, scope: !3497)
!3642 = !DILocation(line: 1504, column: 1, scope: !3489)
!3643 = !DILocation(line: 1504, column: 1, scope: !3489, atomGroup: 31, atomRank: 1)
!3644 = !DISubprogram(name: "EftGfx_UpdateClipPlanes", scope: !6, file: !6, line: 115, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3645 = distinct !DISubprogram(name: "EftStageScroll_PlaceTextures", scope: !6, file: !6, line: 1509, type: !1676, scopeLine: 1509, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3646, keyInstructions: true)
!3646 = !{!3647, !3648, !3649}
!3647 = !DILocalVariable(name: "tcc", arg: 1, scope: !3645, file: !6, line: 1509, type: !13)
!3648 = !DILocalVariable(name: "tfx", arg: 2, scope: !3645, file: !6, line: 1509, type: !13)
!3649 = !DILocalVariable(name: "set", scope: !3645, file: !6, line: 1510, type: !1210)
!3650 = !DILocation(line: 0, scope: !3645)
!3651 = !DILocation(line: 1510, column: 40, scope: !3645)
!3652 = !DILocation(line: 1510, column: 57, scope: !3645, atomGroup: 1, atomRank: 2)
!3653 = !DILocation(line: 1511, column: 9, scope: !3654)
!3654 = distinct !DILexicalBlock(scope: !3645, file: !6, line: 1511, column: 9)
!3655 = !DILocation(line: 1511, column: 9, scope: !3654, atomGroup: 2, atomRank: 2)
!3656 = !DILocation(line: 1511, column: 28, scope: !3654, atomGroup: 2, atomRank: 1)
!3657 = !DILocation(line: 1512, column: 9, scope: !3654)
!3658 = !DILocation(line: 1512, column: 39, scope: !3654, atomGroup: 5, atomRank: 2)
!3659 = !DILocation(line: 1511, column: 67, scope: !3654, atomGroup: 5, atomRank: 1)
!3660 = !DILocation(line: 1515, column: 20, scope: !3645)
!3661 = !DILocation(line: 1515, column: 37, scope: !3645)
!3662 = !DILocation(line: 1515, column: 44, scope: !3645)
!3663 = !DILocation(line: 1515, column: 5, scope: !3645)
!3664 = !DILocation(line: 0, scope: !3586, inlinedAt: !3665)
!3665 = distinct !DILocation(line: 1516, column: 5, scope: !3645)
!3666 = !DILocation(line: 1528, column: 26, scope: !3598, inlinedAt: !3665)
!3667 = !DILocation(line: 1528, column: 19, scope: !3598, inlinedAt: !3665, atomGroup: 225, atomRank: 1)
!3668 = !DILocation(line: 1528, column: 5, scope: !3586, inlinedAt: !3665, atomGroup: 226, atomRank: 1)
!3669 = !DILocation(line: 1529, column: 29, scope: !3602, inlinedAt: !3665)
!3670 = !DILocation(line: 1529, column: 41, scope: !3602, inlinedAt: !3665)
!3671 = !DILocation(line: 1529, column: 46, scope: !3602, inlinedAt: !3665)
!3672 = !DILocation(line: 1529, column: 109, scope: !3602, inlinedAt: !3665)
!3673 = !DILocation(line: 1530, column: 31, scope: !3602, inlinedAt: !3665)
!3674 = !DILocation(line: 1530, column: 40, scope: !3602, inlinedAt: !3665)
!3675 = !DILocation(line: 1529, column: 87, scope: !3602, inlinedAt: !3665)
!3676 = !DILocation(line: 1530, column: 28, scope: !3602, inlinedAt: !3665, atomGroup: 6, atomRank: 2)
!3677 = !DILocation(line: 1529, column: 26, scope: !3602, inlinedAt: !3665, atomGroup: 6, atomRank: 1)
!3678 = !DILocation(line: 1531, column: 32, scope: !3602, inlinedAt: !3665)
!3679 = !DILocation(line: 1531, column: 20, scope: !3602, inlinedAt: !3665)
!3680 = !DILocation(line: 1531, column: 9, scope: !3602, inlinedAt: !3665)
!3681 = !DILocation(line: 1532, column: 28, scope: !3602, inlinedAt: !3665)
!3682 = !DILocation(line: 1532, column: 33, scope: !3602, inlinedAt: !3665)
!3683 = !DILocation(line: 1532, column: 13, scope: !3602, inlinedAt: !3665, atomGroup: 7, atomRank: 2)
!3684 = !DILocation(line: 1533, column: 33, scope: !3602, inlinedAt: !3665)
!3685 = !DILocation(line: 1533, column: 13, scope: !3602, inlinedAt: !3665, atomGroup: 8, atomRank: 2)
!3686 = !DILocation(line: 1528, column: 34, scope: !3598, inlinedAt: !3665, atomGroup: 9, atomRank: 2)
!3687 = !DILocation(line: 1528, column: 19, scope: !3598, inlinedAt: !3665, atomGroup: 4, atomRank: 1)
!3688 = !DILocation(line: 1528, column: 5, scope: !3586, inlinedAt: !3665, atomGroup: 5, atomRank: 1)
!3689 = distinct !{!3689, !3690, !3691}
!3690 = !DILocation(line: 1528, column: 5, scope: !3586, inlinedAt: !3665)
!3691 = !DILocation(line: 1534, column: 5, scope: !3586, inlinedAt: !3665)
!3692 = !DILocation(line: 1517, column: 1, scope: !3645, atomGroup: 7, atomRank: 1)
!3693 = !DISubprogram(name: "Dma_BeginDirect", scope: !6, file: !6, line: 155, type: !3694, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3694 = !DISubroutineType(types: !3695)
!3695 = !{!3696}
!3696 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 64)
!3697 = !DISubprogram(name: "Dma_EndDirect", scope: !6, file: !6, line: 156, type: !3698, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3698 = !DISubroutineType(types: !3699)
!3699 = !{null, !3696}
!3700 = !DISubprogram(name: "EftMesh_SetRepeat", scope: !6, file: !6, line: 132, type: !3701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3701 = !DISubroutineType(types: !3702)
!3702 = !{null, !213, !13}
!3703 = !DISubprogram(name: "EftMesh_SetUvScale", scope: !6, file: !6, line: 134, type: !3704, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3704 = !DISubroutineType(types: !3705)
!3705 = !{null, !213, !43}
!3706 = !DISubprogram(name: "EftMesh_SetUvOfs", scope: !6, file: !6, line: 133, type: !3707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3707 = !DISubroutineType(types: !3708)
!3708 = !{null, !213, !43, !43}
!3709 = !DISubprogram(name: "EftMesh_SetMtx", scope: !6, file: !6, line: 130, type: !3710, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3710 = !DISubroutineType(types: !3711)
!3711 = !{null, !213, !663}
!3712 = !DISubprogram(name: "EftMesh_DrawNow", scope: !6, file: !6, line: 135, type: !3701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3713 = !DISubprogram(name: "EftMesh_SetColor", scope: !6, file: !6, line: 1282, type: !3714, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3714 = !DISubroutineType(types: !3715)
!3715 = !{null, !213, !37, !37, !37, !37}
!3716 = !DISubprogram(name: "EftMesh_SetTex", scope: !6, file: !6, line: 129, type: !3717, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3717 = !DISubroutineType(types: !3718)
!3718 = !{null, !213, !1289}
!3719 = distinct !DISubprogram(name: "SS_Verified", scope: !325, file: !325, line: 43, type: !3720, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3722, keyInstructions: true)
!3720 = !DISubroutineType(types: !3721)
!3721 = !{!15, !15, !2902, !7, !2902, !7}
!3722 = !{!3723, !3724, !3725, !3726, !3727, !3728, !3729}
!3723 = !DILocalVariable(name: "stage", arg: 1, scope: !3719, file: !325, line: 43, type: !15)
!3724 = !DILocalVariable(name: "tex", arg: 2, scope: !3719, file: !325, line: 43, type: !2902)
!3725 = !DILocalVariable(name: "tn", arg: 3, scope: !3719, file: !325, line: 43, type: !7)
!3726 = !DILocalVariable(name: "scroll", arg: 4, scope: !3719, file: !325, line: 43, type: !2902)
!3727 = !DILocalVariable(name: "sn", arg: 5, scope: !3719, file: !325, line: 43, type: !7)
!3728 = !DILocalVariable(name: "i", scope: !3719, file: !325, line: 43, type: !7)
!3729 = !DILocalVariable(name: "p", scope: !3730, file: !325, line: 45, type: !3732)
!3730 = distinct !DILexicalBlock(scope: !3731, file: !325, line: 45, column: 59)
!3731 = distinct !DILexicalBlock(scope: !3719, file: !325, line: 45, column: 2)
!3732 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !327, size: 64)
!3733 = !DILocation(line: 0, scope: !3719)
!3734 = !DILocation(line: 44, column: 6, scope: !3735, atomGroup: 1, atomRank: 2)
!3735 = distinct !DILexicalBlock(scope: !3719, file: !325, line: 44, column: 5)
!3736 = !DILocation(line: 44, column: 9, scope: !3735, atomGroup: 1, atomRank: 1)
!3737 = !DILocation(line: 45, column: 90, scope: !3730, atomGroup: 11, atomRank: 2)
!3738 = !DILocation(line: 0, scope: !3730)
!3739 = !DILocation(line: 45, column: 99, scope: !3740)
!3740 = distinct !DILexicalBlock(scope: !3730, file: !325, line: 45, column: 96)
!3741 = !DILocation(line: 45, column: 104, scope: !3740, atomGroup: 12, atomRank: 2)
!3742 = !DILocation(line: 45, column: 111, scope: !3740, atomGroup: 12, atomRank: 1)
!3743 = !DILocation(line: 45, column: 116, scope: !3740)
!3744 = !DILocation(line: 45, column: 128, scope: !3740, atomGroup: 13, atomRank: 2)
!3745 = !DILocation(line: 45, column: 132, scope: !3740, atomGroup: 13, atomRank: 1)
!3746 = !DILocation(line: 45, column: 137, scope: !3740)
!3747 = !DILocation(line: 45, column: 148, scope: !3740, atomGroup: 14, atomRank: 2)
!3748 = !DILocation(line: 45, column: 132, scope: !3740, atomGroup: 14, atomRank: 1)
!3749 = !DILocation(line: 8, column: 24, scope: !2899, inlinedAt: !3750, atomGroup: 5, atomRank: 2)
!3750 = distinct !DILocation(line: 45, column: 160, scope: !3740)
!3751 = !DILocation(line: 0, scope: !2899, inlinedAt: !3750)
!3752 = !DILocation(line: 8, column: 50, scope: !2899, inlinedAt: !3750)
!3753 = !DILocation(line: 8, column: 50, scope: !2899, inlinedAt: !3750, atomGroup: 6, atomRank: 2)
!3754 = !DILocation(line: 8, column: 80, scope: !2922, inlinedAt: !3750, atomGroup: 7, atomRank: 1)
!3755 = !DILocation(line: 8, column: 115, scope: !2899, inlinedAt: !3750, atomGroup: 11, atomRank: 2)
!3756 = !DILocation(line: 8, column: 127, scope: !2925, inlinedAt: !3750, atomGroup: 12, atomRank: 2)
!3757 = !DILocation(line: 8, column: 132, scope: !2925, inlinedAt: !3750, atomGroup: 12, atomRank: 1)
!3758 = !DILocation(line: 8, column: 141, scope: !2925, inlinedAt: !3750)
!3759 = !DILocation(line: 8, column: 148, scope: !2925, inlinedAt: !3750)
!3760 = !DILocation(line: 8, column: 135, scope: !2925, inlinedAt: !3750, atomGroup: 13, atomRank: 2)
!3761 = !DILocation(line: 8, column: 132, scope: !2925, inlinedAt: !3750, atomGroup: 13, atomRank: 1)
!3762 = !DILocation(line: 9, column: 2, scope: !2899, inlinedAt: !3750, atomGroup: 217, atomRank: 1)
!3763 = !DILocation(line: 9, column: 11, scope: !2915, inlinedAt: !3750, atomGroup: 16, atomRank: 1)
!3764 = !DILocation(line: 9, column: 33, scope: !2914, inlinedAt: !3750)
!3765 = !DILocation(line: 9, column: 33, scope: !2914, inlinedAt: !3750, atomGroup: 18, atomRank: 3)
!3766 = !DILocation(line: 0, scope: !2914, inlinedAt: !3750)
!3767 = !DILocation(line: 9, column: 47, scope: !2934, inlinedAt: !3750, atomGroup: 19, atomRank: 1)
!3768 = !DILocation(line: 9, column: 58, scope: !2934, inlinedAt: !3750, atomGroup: 21, atomRank: 2)
!3769 = !DILocation(line: 9, column: 65, scope: !2934, inlinedAt: !3750, atomGroup: 21, atomRank: 1)
!3770 = !DILocation(line: 9, column: 91, scope: !2934, inlinedAt: !3750)
!3771 = !DILocation(line: 9, column: 95, scope: !2934, inlinedAt: !3750, atomGroup: 23, atomRank: 2)
!3772 = !DILocation(line: 9, column: 54, scope: !2934, inlinedAt: !3750, atomGroup: 23, atomRank: 1)
!3773 = !DILocation(line: 9, column: 101, scope: !2934, inlinedAt: !3750)
!3774 = !DILocation(line: 9, scope: !2914, inlinedAt: !3750, atomGroup: 18, atomRank: 1)
!3775 = !DILocation(line: 9, column: 109, scope: !2914, inlinedAt: !3750)
!3776 = !DILocation(line: 9, column: 112, scope: !2914, inlinedAt: !3750, atomGroup: 25, atomRank: 2)
!3777 = !DILocation(line: 9, column: 18, scope: !2915, inlinedAt: !3750, atomGroup: 26, atomRank: 2)
!3778 = !DILocation(line: 9, column: 2, scope: !2899, inlinedAt: !3750, atomGroup: 17, atomRank: 1)
!3779 = distinct !{!3779, !3780, !3781}
!3780 = !DILocation(line: 9, column: 2, scope: !2899, inlinedAt: !3750)
!3781 = !DILocation(line: 9, column: 123, scope: !2899, inlinedAt: !3750)
!3782 = !DILocation(line: 45, column: 183, scope: !3740)
!3783 = !DILocation(line: 45, column: 178, scope: !3740, atomGroup: 16, atomRank: 2)
!3784 = !DILocation(line: 45, column: 194, scope: !3740, atomGroup: 16, atomRank: 1)
!3785 = !DILocation(line: 5, column: 106, scope: !3195, inlinedAt: !3786)
!3786 = distinct !DILocation(line: 45, column: 196, scope: !3740)
!3787 = !DILocation(line: 0, scope: !3195, inlinedAt: !3786)
!3788 = !DILocation(line: 5, column: 126, scope: !3195, inlinedAt: !3786, atomGroup: 7, atomRank: 2)
!3789 = !DILocation(line: 5, column: 124, scope: !3195, inlinedAt: !3786)
!3790 = !DILocation(line: 5, column: 123, scope: !3195, inlinedAt: !3786)
!3791 = !DILocation(line: 5, column: 129, scope: !3195, inlinedAt: !3786, atomGroup: 6, atomRank: 2)
!3792 = !DILocation(line: 5, column: 126, scope: !3195, inlinedAt: !3786, atomGroup: 343, atomRank: 2)
!3793 = !DILocation(line: 5, column: 129, scope: !3195, inlinedAt: !3786, atomGroup: 344, atomRank: 2)
!3794 = !DILocation(line: 5, column: 126, scope: !3195, inlinedAt: !3786, atomGroup: 348, atomRank: 2)
!3795 = !DILocation(line: 5, column: 129, scope: !3195, inlinedAt: !3786, atomGroup: 349, atomRank: 2)
!3796 = !DILocation(line: 5, column: 126, scope: !3195, inlinedAt: !3786, atomGroup: 353, atomRank: 2)
!3797 = !DILocation(line: 5, column: 129, scope: !3195, inlinedAt: !3786, atomGroup: 354, atomRank: 2)
!3798 = !DILocation(line: 5, column: 106, scope: !3195, inlinedAt: !3786, atomGroup: 356, atomRank: 1)
!3799 = distinct !{!3799, !3785, !3800}
!3800 = !DILocation(line: 5, column: 130, scope: !3195, inlinedAt: !3786)
!3801 = !DILocation(line: 5, column: 106, scope: !3195, inlinedAt: !3786, atomGroup: 5, atomRank: 1)
!3802 = !DILocation(line: 5, column: 126, scope: !3195, inlinedAt: !3786, atomGroup: 338, atomRank: 2)
!3803 = !DILocation(line: 5, column: 129, scope: !3195, inlinedAt: !3786, atomGroup: 339, atomRank: 2)
!3804 = !DILocation(line: 5, column: 106, scope: !3195, inlinedAt: !3786, atomGroup: 341, atomRank: 1)
!3805 = distinct !{!3805, !3806}
!3806 = !{!"llvm.loop.unroll.disable"}
!3807 = !DILocation(line: 45, column: 219, scope: !3740)
!3808 = !DILocation(line: 45, column: 214, scope: !3740)
!3809 = !DILocation(line: 45, column: 194, scope: !3740, atomGroup: 15, atomRank: 2)
!3810 = !DILocation(line: 45, column: 11, scope: !3731, atomGroup: 9, atomRank: 1)
!3811 = !DILocation(line: 45, column: 2, scope: !3719, atomGroup: 10, atomRank: 1)
!3812 = distinct !{!3812, !3813, !3814}
!3813 = !DILocation(line: 45, column: 2, scope: !3719)
!3814 = !DILocation(line: 45, column: 230, scope: !3719)
!3815 = !DILocation(line: 45, column: 90, scope: !3730, atomGroup: 330, atomRank: 2)
!3816 = !DILocation(line: 45, column: 104, scope: !3740, atomGroup: 331, atomRank: 2)
!3817 = !DILocation(line: 45, column: 111, scope: !3740, atomGroup: 331, atomRank: 1)
!3818 = !DILocation(line: 45, column: 128, scope: !3740, atomGroup: 332, atomRank: 2)
!3819 = !DILocation(line: 45, column: 132, scope: !3740, atomGroup: 332, atomRank: 1)
!3820 = !DILocation(line: 45, column: 148, scope: !3740, atomGroup: 333, atomRank: 2)
!3821 = !DILocation(line: 45, column: 132, scope: !3740, atomGroup: 333, atomRank: 1)
!3822 = !DILocation(line: 45, column: 56, scope: !3731, atomGroup: 334, atomRank: 2)
!3823 = !DILocation(line: 45, column: 2, scope: !3719, atomGroup: 336, atomRank: 1)
!3824 = !DILocation(line: 46, column: 1, scope: !3719, atomGroup: 20, atomRank: 1)
!3825 = !DISubprogram(name: "Port_cosf", scope: !6, file: !6, line: 83, type: !3826, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3826 = !DISubroutineType(types: !3827)
!3827 = !{!44, !43}
!3828 = !DISubprogram(name: "Port_sinf", scope: !6, file: !6, line: 82, type: !3826, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3829 = !DISubprogram(name: "EftMesh_Init", scope: !6, file: !6, line: 128, type: !3830, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3830 = !DISubroutineType(types: !3831)
!3831 = !{null, !213, !213}
!3832 = !DISubprogram(name: "EftMesh_SetClip", scope: !6, file: !6, line: 131, type: !3701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3833 = distinct !DISubprogram(name: "EftGeyser_Create", scope: !6, file: !6, line: 1584, type: !3834, scopeLine: 1584, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3854, keyInstructions: true)
!3834 = !DISubroutineType(types: !3835)
!3835 = !{!213, !3836}
!3836 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3837, size: 64)
!3837 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGeyserParam", file: !107, line: 166, baseType: !3838)
!3838 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGeyserParam", file: !107, line: 151, size: 896, align: 128, elements: !3839)
!3839 = !{!3840, !3841, !3842, !3843, !3844, !3845, !3846, !3847, !3848, !3849, !3850, !3851, !3852, !3853}
!3840 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !3838, file: !107, line: 152, baseType: !113, size: 128)
!3841 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !3838, file: !107, line: 153, baseType: !113, size: 128, offset: 128)
!3842 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !3838, file: !107, line: 154, baseType: !113, size: 128, offset: 256)
!3843 = !DIDerivedType(tag: DW_TAG_member, name: "curColor", scope: !3838, file: !107, line: 155, baseType: !113, size: 128, offset: 384)
!3844 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !3838, file: !107, line: 156, baseType: !43, size: 32, offset: 512)
!3845 = !DIDerivedType(tag: DW_TAG_member, name: "height", scope: !3838, file: !107, line: 157, baseType: !43, size: 32, offset: 544)
!3846 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !3838, file: !107, line: 158, baseType: !43, size: 32, offset: 576)
!3847 = !DIDerivedType(tag: DW_TAG_member, name: "unk4C", scope: !3838, file: !107, line: 159, baseType: !43, size: 32, offset: 608)
!3848 = !DIDerivedType(tag: DW_TAG_member, name: "sink", scope: !3838, file: !107, line: 160, baseType: !43, size: 32, offset: 640)
!3849 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !3838, file: !107, line: 161, baseType: !43, size: 32, offset: 672)
!3850 = !DIDerivedType(tag: DW_TAG_member, name: "hold", scope: !3838, file: !107, line: 162, baseType: !13, size: 32, offset: 704)
!3851 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !3838, file: !107, line: 163, baseType: !13, size: 32, offset: 736)
!3852 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !3838, file: !107, line: 164, baseType: !13, size: 32, offset: 768)
!3853 = !DIDerivedType(tag: DW_TAG_member, name: "unk64", scope: !3838, file: !107, line: 165, baseType: !360, size: 96, offset: 800)
!3854 = !{!3855}
!3855 = !DILocalVariable(name: "param", arg: 1, scope: !3833, file: !6, line: 1584, type: !3836)
!3856 = !DILocation(line: 0, scope: !3833)
!3857 = !DILocation(line: 1585, column: 9, scope: !3858)
!3858 = distinct !DILexicalBlock(scope: !3833, file: !6, line: 1585, column: 9)
!3859 = !DILocation(line: 1585, column: 23, scope: !3858, atomGroup: 1, atomRank: 2)
!3860 = !DILocation(line: 1585, column: 23, scope: !3858, atomGroup: 1, atomRank: 1)
!3861 = !DILocation(line: 1588, column: 47, scope: !3833)
!3862 = !DILocation(line: 1588, column: 32, scope: !3833)
!3863 = !DILocation(line: 1588, column: 12, scope: !3833, atomGroup: 3, atomRank: 2)
!3864 = !DILocation(line: 1588, column: 5, scope: !3833, atomGroup: 3, atomRank: 1)
!3865 = !DILocation(line: 1589, column: 1, scope: !3833, atomGroup: 4, atomRank: 1)
!3866 = !DISubprogram(name: "BtlTaskList_AddTail", scope: !6, file: !6, line: 154, type: !3867, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3867 = !DISubroutineType(types: !3868)
!3868 = !{!213, !213, !213, !213}
!3869 = distinct !DISubprogram(name: "EftGeyser_GetWork", scope: !6, file: !6, line: 1592, type: !3870, scopeLine: 1592, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3885, keyInstructions: true)
!3870 = !DISubroutineType(types: !3871)
!3871 = !{!3872, !1173}
!3872 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3873, size: 64)
!3873 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGeyser", file: !107, line: 178, baseType: !3874)
!3874 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGeyser", file: !107, line: 168, size: 2048, elements: !3875)
!3875 = !{!3876, !3877, !3878, !3879, !3880, !3881, !3882, !3883, !3884}
!3876 = !DIDerivedType(tag: DW_TAG_member, name: "init", scope: !3874, file: !107, line: 169, baseType: !3837, size: 896, align: 128)
!3877 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !3874, file: !107, line: 170, baseType: !3837, size: 896, align: 128, offset: 896)
!3878 = !DIDerivedType(tag: DW_TAG_member, name: "alphaStep", scope: !3874, file: !107, line: 171, baseType: !43, size: 32, offset: 1792)
!3879 = !DIDerivedType(tag: DW_TAG_member, name: "texV", scope: !3874, file: !107, line: 172, baseType: !43, size: 32, offset: 1824)
!3880 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !3874, file: !107, line: 173, baseType: !1210, size: 32, offset: 1856)
!3881 = !DIDerivedType(tag: DW_TAG_member, name: "emitterA", scope: !3874, file: !107, line: 174, baseType: !210, size: 32, offset: 1888)
!3882 = !DIDerivedType(tag: DW_TAG_member, name: "emitterB", scope: !3874, file: !107, line: 175, baseType: !210, size: 32, offset: 1920)
!3883 = !DIDerivedType(tag: DW_TAG_member, name: "delay", scope: !3874, file: !107, line: 176, baseType: !13, size: 32, offset: 1952)
!3884 = !DIDerivedType(tag: DW_TAG_member, name: "unkF8", scope: !3874, file: !107, line: 177, baseType: !342, size: 64, offset: 1984)
!3885 = !{!3886}
!3886 = !DILocalVariable(name: "task", arg: 1, scope: !3869, file: !6, line: 1592, type: !1173)
!3887 = !DILocation(line: 0, scope: !3869)
!3888 = !DILocation(line: 1593, column: 14, scope: !3889, atomGroup: 1, atomRank: 2)
!3889 = distinct !DILexicalBlock(scope: !3869, file: !6, line: 1593, column: 9)
!3890 = !DILocation(line: 1593, column: 14, scope: !3889, atomGroup: 1, atomRank: 1)
!3891 = !DILocation(line: 1596, column: 15, scope: !3892)
!3892 = distinct !DILexicalBlock(scope: !3869, file: !6, line: 1596, column: 9)
!3893 = !DILocation(line: 1596, column: 9, scope: !3892)
!3894 = !DILocation(line: 1596, column: 22, scope: !3892, atomGroup: 3, atomRank: 2)
!3895 = !DILocation(line: 1596, column: 22, scope: !3892, atomGroup: 3, atomRank: 1)
!3896 = !DILocation(line: 1599, column: 60, scope: !3897)
!3897 = distinct !DILexicalBlock(scope: !3869, file: !6, line: 1599, column: 9)
!3898 = !DILocation(line: 1599, column: 9, scope: !3897, atomGroup: 5, atomRank: 2)
!3899 = !DILocation(line: 1599, column: 9, scope: !3897, atomGroup: 5, atomRank: 1)
!3900 = !DILocation(line: 1602, column: 18, scope: !3869)
!3901 = !DILocation(line: 1602, column: 18, scope: !3869, atomGroup: 7, atomRank: 3)
!3902 = !DILocation(line: 1602, column: 12, scope: !3869, atomGroup: 7, atomRank: 2)
!3903 = !DILocation(line: 1602, column: 5, scope: !3869, atomGroup: 7, atomRank: 1)
!3904 = !DILocation(line: 1603, column: 1, scope: !3869, atomGroup: 8, atomRank: 1)
!3905 = distinct !DISubprogram(name: "EftGeyser_Update", scope: !6, file: !6, line: 1705, type: !1171, scopeLine: 1705, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3906, keyInstructions: true)
!3906 = !{!3907, !3908}
!3907 = !DILocalVariable(name: "task", arg: 1, scope: !3905, file: !6, line: 1705, type: !1173)
!3908 = !DILocalVariable(name: "w", scope: !3905, file: !6, line: 1706, type: !3909)
!3909 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3873, size: 32)
!3910 = !DILocation(line: 0, scope: !3905)
!3911 = !DILocation(line: 1706, column: 42, scope: !3905)
!3912 = !DILocation(line: 1706, column: 42, scope: !3905, atomGroup: 1, atomRank: 2)
!3913 = !DILocation(line: 1708, column: 9, scope: !3914)
!3914 = distinct !DILexicalBlock(scope: !3905, file: !6, line: 1708, column: 9)
!3915 = !DILocation(line: 1708, column: 9, scope: !3914, atomGroup: 2, atomRank: 2)
!3916 = !DILocation(line: 1708, column: 9, scope: !3914, atomGroup: 2, atomRank: 1)
!3917 = !DILocation(line: 1711, column: 19, scope: !3905)
!3918 = !DILocation(line: 1711, column: 19, scope: !3905, atomGroup: 4, atomRank: 3)
!3919 = !DILocation(line: 1711, column: 5, scope: !3905, atomGroup: 4, atomRank: 1)
!3920 = !DILocation(line: 1713, column: 18, scope: !3921)
!3921 = distinct !DILexicalBlock(scope: !3922, file: !6, line: 1713, column: 13)
!3922 = distinct !DILexicalBlock(scope: !3905, file: !6, line: 1711, column: 26)
!3923 = !DILocation(line: 1713, column: 13, scope: !3921)
!3924 = !DILocation(line: 1713, column: 13, scope: !3921, atomGroup: 5, atomRank: 2)
!3925 = !DILocation(line: 1713, column: 13, scope: !3921, atomGroup: 5, atomRank: 1)
!3926 = !DILocation(line: 1713, column: 24, scope: !3921, atomGroup: 6, atomRank: 2)
!3927 = !DILocation(line: 1713, column: 24, scope: !3921, atomGroup: 6, atomRank: 1)
!3928 = !DILocation(line: 1718, column: 33, scope: !3922)
!3929 = !DILocalVariable(name: "task", arg: 1, scope: !3930, file: !6, line: 1775, type: !1173)
!3930 = distinct !DISubprogram(name: "EftGeyser_Restart", scope: !6, file: !6, line: 1775, type: !3931, scopeLine: 1775, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3933, keyInstructions: true)
!3931 = !DISubroutineType(types: !3932)
!3932 = !{null, !1173, !3872}
!3933 = !{!3929, !3934}
!3934 = !DILocalVariable(name: "w", arg: 2, scope: !3930, file: !6, line: 1775, type: !3872)
!3935 = !DILocation(line: 0, scope: !3930, inlinedAt: !3936)
!3936 = distinct !DILocation(line: 1718, column: 9, scope: !3922)
!3937 = !DILocation(line: 1776, column: 8, scope: !3930, inlinedAt: !3936)
!3938 = !DILocation(line: 1776, column: 17, scope: !3930, inlinedAt: !3936, atomGroup: 1, atomRank: 1)
!3939 = !DILocation(line: 1777, column: 23, scope: !3930, inlinedAt: !3936)
!3940 = !DILocation(line: 1777, column: 41, scope: !3930, inlinedAt: !3936)
!3941 = !DILocation(line: 1777, column: 5, scope: !3930, inlinedAt: !3936)
!3942 = !DILocation(line: 1778, column: 21, scope: !3930, inlinedAt: !3936)
!3943 = !DILocation(line: 1778, column: 23, scope: !3930, inlinedAt: !3936, atomGroup: 2, atomRank: 1)
!3944 = !DILocation(line: 1779, column: 34, scope: !3930, inlinedAt: !3936)
!3945 = !DILocation(line: 1779, column: 45, scope: !3930, inlinedAt: !3936)
!3946 = !DILocation(line: 1779, column: 38, scope: !3930, inlinedAt: !3936)
!3947 = !DILocation(line: 1779, column: 36, scope: !3930, inlinedAt: !3936, atomGroup: 3, atomRank: 2)
!3948 = !DILocation(line: 1779, column: 8, scope: !3930, inlinedAt: !3936)
!3949 = !DILocation(line: 1779, column: 18, scope: !3930, inlinedAt: !3936, atomGroup: 3, atomRank: 1)
!3950 = !DILocation(line: 1780, column: 27, scope: !3930, inlinedAt: !3936)
!3951 = !DILocation(line: 1780, column: 24, scope: !3930, inlinedAt: !3936)
!3952 = !DILocation(line: 1780, column: 5, scope: !3930, inlinedAt: !3936)
!3953 = !DILocation(line: 1781, column: 24, scope: !3930, inlinedAt: !3936)
!3954 = !DILocation(line: 1781, column: 21, scope: !3930, inlinedAt: !3936)
!3955 = !DILocation(line: 1781, column: 5, scope: !3930, inlinedAt: !3936)
!3956 = !DILocation(line: 1782, column: 24, scope: !3930, inlinedAt: !3936)
!3957 = !DILocation(line: 1782, column: 21, scope: !3930, inlinedAt: !3936)
!3958 = !DILocation(line: 1782, column: 5, scope: !3930, inlinedAt: !3936)
!3959 = !DILocation(line: 1719, column: 20, scope: !3922)
!3960 = !DILocation(line: 1719, column: 20, scope: !3922, atomGroup: 9, atomRank: 2)
!3961 = !DILocation(line: 1719, column: 20, scope: !3922, atomGroup: 9, atomRank: 1)
!3962 = !DILocation(line: 1719, column: 9, scope: !3922)
!3963 = !DILocation(line: 1722, column: 36, scope: !3922)
!3964 = !DILocation(line: 1722, column: 36, scope: !3922, atomGroup: 10, atomRank: 2)
!3965 = !DILocation(line: 1722, column: 21, scope: !3922)
!3966 = !DILocation(line: 1722, column: 23, scope: !3922, atomGroup: 10, atomRank: 1)
!3967 = !DILocation(line: 1723, column: 20, scope: !3922)
!3968 = !DILocation(line: 1723, column: 20, scope: !3922, atomGroup: 11, atomRank: 2)
!3969 = !DILocation(line: 1724, column: 9, scope: !3922, atomGroup: 12, atomRank: 1)
!3970 = !DILocation(line: 1726, column: 33, scope: !3922)
!3971 = !DILocation(line: 1726, column: 25, scope: !3922)
!3972 = !DILocation(line: 1726, column: 27, scope: !3922)
!3973 = !DILocation(line: 1726, column: 27, scope: !3922, atomGroup: 13, atomRank: 2)
!3974 = !DILocation(line: 1726, column: 27, scope: !3922, atomGroup: 13, atomRank: 1)
!3975 = !DILocation(line: 1727, column: 47, scope: !3976)
!3976 = distinct !DILexicalBlock(scope: !3922, file: !6, line: 1727, column: 13)
!3977 = !DILocation(line: 1727, column: 31, scope: !3976, atomGroup: 14, atomRank: 2)
!3978 = !DILocation(line: 1727, column: 31, scope: !3976, atomGroup: 14, atomRank: 1)
!3979 = !DILocation(line: 1728, column: 31, scope: !3980, atomGroup: 15, atomRank: 1)
!3980 = distinct !DILexicalBlock(scope: !3976, file: !6, line: 1727, column: 50)
!3981 = !DILocation(line: 1729, column: 9, scope: !3980)
!3982 = !DILocation(line: 1730, column: 22, scope: !3983)
!3983 = distinct !DILexicalBlock(scope: !3922, file: !6, line: 1730, column: 13)
!3984 = !DILocation(line: 1730, column: 13, scope: !3983)
!3985 = !DILocation(line: 1730, column: 13, scope: !3983, atomGroup: 16, atomRank: 2)
!3986 = !DILocation(line: 1730, column: 13, scope: !3983, atomGroup: 16, atomRank: 1)
!3987 = !DILocation(line: 1730, column: 27, scope: !3983, atomGroup: 17, atomRank: 2)
!3988 = !DILocation(line: 1730, column: 27, scope: !3983, atomGroup: 17, atomRank: 1)
!3989 = !DILocation(line: 1731, column: 35, scope: !3990)
!3990 = distinct !DILexicalBlock(scope: !3983, file: !6, line: 1730, column: 33)
!3991 = !DILocation(line: 1731, column: 32, scope: !3990)
!3992 = !DILocation(line: 1731, column: 13, scope: !3990)
!3993 = !DILocation(line: 1732, column: 25, scope: !3990, atomGroup: 18, atomRank: 1)
!3994 = !DILocation(line: 1733, column: 24, scope: !3990)
!3995 = !DILocation(line: 1733, column: 24, scope: !3990, atomGroup: 19, atomRank: 2)
!3996 = !DILocation(line: 1734, column: 9, scope: !3990)
!3997 = !DILocation(line: 1737, column: 33, scope: !3922)
!3998 = !DILocation(line: 1737, column: 25, scope: !3922)
!3999 = !DILocation(line: 1737, column: 27, scope: !3922)
!4000 = !DILocation(line: 1737, column: 27, scope: !3922, atomGroup: 21, atomRank: 2)
!4001 = !DILocation(line: 1737, column: 27, scope: !3922, atomGroup: 21, atomRank: 1)
!4002 = !DILocation(line: 1738, column: 33, scope: !3922)
!4003 = !DILocation(line: 1738, column: 21, scope: !3922)
!4004 = !DILocation(line: 1738, column: 23, scope: !3922)
!4005 = !DILocation(line: 1738, column: 23, scope: !3922, atomGroup: 22, atomRank: 2)
!4006 = !DILocation(line: 1738, column: 23, scope: !3922, atomGroup: 22, atomRank: 1)
!4007 = !DILocation(line: 1739, column: 31, scope: !4008, atomGroup: 23, atomRank: 2)
!4008 = distinct !DILexicalBlock(scope: !3922, file: !6, line: 1739, column: 13)
!4009 = !DILocation(line: 1739, column: 31, scope: !4008, atomGroup: 23, atomRank: 1)
!4010 = !DILocation(line: 1740, column: 31, scope: !4011, atomGroup: 24, atomRank: 1)
!4011 = distinct !DILexicalBlock(scope: !4008, file: !6, line: 1739, column: 42)
!4012 = !DILocation(line: 1741, column: 24, scope: !4011)
!4013 = !DILocation(line: 1741, column: 24, scope: !4011, atomGroup: 25, atomRank: 2)
!4014 = !DILocation(line: 1742, column: 9, scope: !4011)
!4015 = !DILocation(line: 1745, column: 22, scope: !4016)
!4016 = distinct !DILexicalBlock(scope: !3922, file: !6, line: 1745, column: 13)
!4017 = !DILocation(line: 1745, column: 13, scope: !4016)
!4018 = !DILocation(line: 1745, column: 13, scope: !4016, atomGroup: 27, atomRank: 2)
!4019 = !DILocation(line: 1745, column: 13, scope: !4016, atomGroup: 27, atomRank: 1)
!4020 = !DILocation(line: 1745, column: 27, scope: !4016, atomGroup: 28, atomRank: 2)
!4021 = !DILocation(line: 1745, column: 27, scope: !4016, atomGroup: 28, atomRank: 1)
!4022 = !DILocation(line: 1746, column: 25, scope: !4023, atomGroup: 29, atomRank: 1)
!4023 = distinct !DILexicalBlock(scope: !4016, file: !6, line: 1745, column: 33)
!4024 = !DILocation(line: 1748, column: 9, scope: !4023)
!4025 = !DILocation(line: 0, scope: !3922)
!4026 = !DILocation(line: 1751, column: 23, scope: !3905)
!4027 = !DILocation(line: 1751, column: 8, scope: !3905)
!4028 = !DILocation(line: 1751, column: 13, scope: !3905)
!4029 = !DILocation(line: 1751, column: 13, scope: !3905, atomGroup: 32, atomRank: 2)
!4030 = !DILocation(line: 1752, column: 17, scope: !4031, atomGroup: 33, atomRank: 2)
!4031 = distinct !DILexicalBlock(scope: !3905, file: !6, line: 1752, column: 9)
!4032 = !DILocation(line: 1752, column: 17, scope: !4031, atomGroup: 33, atomRank: 1)
!4033 = !DILocation(line: 1755, column: 17, scope: !4034, atomGroup: 35, atomRank: 2)
!4034 = distinct !DILexicalBlock(scope: !3905, file: !6, line: 1755, column: 9)
!4035 = !DILocation(line: 1755, column: 17, scope: !4034, atomGroup: 35, atomRank: 1)
!4036 = !DILocation(line: 1758, column: 1, scope: !3905)
!4037 = !DILocation(line: 1758, column: 1, scope: !3905, atomGroup: 37, atomRank: 1)
!4038 = distinct !DISubprogram(name: "EftGeyser_Kill", scope: !6, file: !6, line: 1606, type: !1171, scopeLine: 1606, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4039, keyInstructions: true)
!4039 = !{!4040}
!4040 = !DILocalVariable(name: "task", arg: 1, scope: !4038, file: !6, line: 1606, type: !1173)
!4041 = !DILocation(line: 0, scope: !4038)
!4042 = !DILocation(line: 1607, column: 14, scope: !4043, atomGroup: 1, atomRank: 2)
!4043 = distinct !DILexicalBlock(scope: !4038, file: !6, line: 1607, column: 9)
!4044 = !DILocation(line: 1607, column: 14, scope: !4043, atomGroup: 1, atomRank: 1)
!4045 = !DILocation(line: 1610, column: 15, scope: !4046)
!4046 = distinct !DILexicalBlock(scope: !4038, file: !6, line: 1610, column: 9)
!4047 = !DILocation(line: 1610, column: 9, scope: !4046)
!4048 = !DILocation(line: 1610, column: 22, scope: !4046, atomGroup: 3, atomRank: 2)
!4049 = !DILocation(line: 1610, column: 22, scope: !4046, atomGroup: 3, atomRank: 1)
!4050 = !DILocation(line: 1613, column: 60, scope: !4051)
!4051 = distinct !DILexicalBlock(scope: !4038, file: !6, line: 1613, column: 9)
!4052 = !DILocation(line: 1613, column: 9, scope: !4051, atomGroup: 5, atomRank: 2)
!4053 = !DILocation(line: 1613, column: 9, scope: !4051, atomGroup: 5, atomRank: 1)
!4054 = !DILocation(line: 1616, column: 5, scope: !4038)
!4055 = !DILocation(line: 1617, column: 1, scope: !4038)
!4056 = !DILocation(line: 1617, column: 1, scope: !4038, atomGroup: 7, atomRank: 1)
!4057 = distinct !DISubprogram(name: "EftGeyser_MgrInit", scope: !6, file: !6, line: 1620, type: !1171, scopeLine: 1620, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4058, keyInstructions: true)
!4058 = !{!4059, !4060, !4061, !4062, !4063, !4085, !4086, !4087, !4089, !4090, !4092}
!4059 = !DILocalVariable(name: "task", arg: 1, scope: !4057, file: !6, line: 1620, type: !1173)
!4060 = !DILocalVariable(name: "param", scope: !4057, file: !6, line: 1621, type: !3837)
!4061 = !DILocalVariable(name: "stage", scope: !4057, file: !6, line: 1622, type: !169)
!4062 = !DILocalVariable(name: "count", scope: !4057, file: !6, line: 1623, type: !13)
!4063 = !DILocalVariable(name: "res", scope: !4057, file: !6, line: 1624, type: !4064)
!4064 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4065, size: 32)
!4065 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGeyserRec", file: !107, line: 191, baseType: !4066)
!4066 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGeyserRec", file: !107, line: 181, size: 384, elements: !4067)
!4067 = !{!4068, !4069, !4070, !4071, !4072, !4073, !4074, !4075, !4076, !4077, !4078, !4079, !4080, !4081}
!4068 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !4066, file: !107, line: 182, baseType: !43, size: 32)
!4069 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !4066, file: !107, line: 182, baseType: !43, size: 32, offset: 32)
!4070 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !4066, file: !107, line: 182, baseType: !43, size: 32, offset: 64)
!4071 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !4066, file: !107, line: 183, baseType: !43, size: 32, offset: 96)
!4072 = !DIDerivedType(tag: DW_TAG_member, name: "height", scope: !4066, file: !107, line: 184, baseType: !43, size: 32, offset: 128)
!4073 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !4066, file: !107, line: 185, baseType: !43, size: 32, offset: 160)
!4074 = !DIDerivedType(tag: DW_TAG_member, name: "hold", scope: !4066, file: !107, line: 186, baseType: !73, size: 16, offset: 192)
!4075 = !DIDerivedType(tag: DW_TAG_member, name: "fade", scope: !4066, file: !107, line: 187, baseType: !73, size: 16, offset: 208)
!4076 = !DIDerivedType(tag: DW_TAG_member, name: "wait", scope: !4066, file: !107, line: 188, baseType: !73, size: 16, offset: 224)
!4077 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !4066, file: !107, line: 189, baseType: !37, size: 8, offset: 240)
!4078 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !4066, file: !107, line: 189, baseType: !37, size: 8, offset: 248)
!4079 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !4066, file: !107, line: 189, baseType: !37, size: 8, offset: 256)
!4080 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !4066, file: !107, line: 189, baseType: !37, size: 8, offset: 264)
!4081 = !DIDerivedType(tag: DW_TAG_member, name: "unk22", scope: !4066, file: !107, line: 190, baseType: !4082, size: 112, offset: 272)
!4082 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 112, elements: !4083)
!4083 = !{!4084}
!4084 = !DISubrange(count: 14)
!4085 = !DILocalVariable(name: "rec", scope: !4057, file: !6, line: 1625, type: !4064)
!4086 = !DILocalVariable(name: "i", scope: !4057, file: !6, line: 1626, type: !13)
!4087 = !DILocalVariable(name: "__r2l109", scope: !4088, file: !6, line: 1628, type: !28)
!4088 = distinct !DILexicalBlock(scope: !4057, file: !6, line: 1628, column: 22)
!4089 = !DILocalVariable(name: "__r2l110", scope: !4088, file: !6, line: 1628, type: !13)
!4090 = !DILocalVariable(name: "__r2l111", scope: !4091, file: !6, line: 1631, type: !1208)
!4091 = distinct !DILexicalBlock(scope: !4057, file: !6, line: 1631, column: 6)
!4092 = !DILocalVariable(name: "__r2l112", scope: !4091, file: !6, line: 1631, type: !1210)
!4093 = distinct !DIAssignID()
!4094 = !DILocation(line: 0, scope: !4057)
!4095 = !DILocation(line: 1621, column: 5, scope: !4057)
!4096 = !DILocation(line: 1622, column: 34, scope: !4057, atomGroup: 1, atomRank: 3)
!4097 = !DILocation(line: 1623, column: 17, scope: !4057, atomGroup: 2, atomRank: 2)
!4098 = !DILocation(line: 0, scope: !4088)
!4099 = !DILocation(line: 1628, column: 95, scope: !4088, atomGroup: 5, atomRank: 2)
!4100 = !DILocation(line: 1628, column: 118, scope: !4088, atomGroup: 3, atomRank: 2)
!4101 = !DILocation(line: 1628, column: 21, scope: !4057, atomGroup: 3, atomRank: 2)
!4102 = !DILocation(line: 1628, column: 19, scope: !4057, atomGroup: 3, atomRank: 1)
!4103 = !DILocation(line: 1629, column: 5, scope: !4057)
!4104 = !DILocation(line: 1630, column: 63, scope: !4057)
!4105 = !DILocation(line: 1630, column: 27, scope: !4057, atomGroup: 6, atomRank: 3)
!4106 = !DILocation(line: 1630, column: 27, scope: !4057, atomGroup: 6, atomRank: 2)
!4107 = !DILocation(line: 1630, column: 5, scope: !4057)
!4108 = !DILocation(line: 1630, column: 25, scope: !4057, atomGroup: 6, atomRank: 1)
!4109 = !DILocation(line: 1631, column: 32, scope: !4091, atomGroup: 7, atomRank: 2)
!4110 = !DILocation(line: 0, scope: !4091)
!4111 = !DILocation(line: 1631, column: 94, scope: !4091)
!4112 = !DILocation(line: 1631, column: 109, scope: !4091, atomGroup: 8, atomRank: 2)
!4113 = !DILocation(line: 1631, column: 132, scope: !4091)
!4114 = !DILocation(line: 1631, column: 115, scope: !4091)
!4115 = !DILocation(line: 1632, column: 11, scope: !4057, atomGroup: 9, atomRank: 3)
!4116 = !DILocation(line: 1632, column: 11, scope: !4057, atomGroup: 9, atomRank: 2)
!4117 = !DILocation(line: 1633, column: 13, scope: !4118, atomGroup: 10, atomRank: 2)
!4118 = distinct !DILexicalBlock(scope: !4057, file: !6, line: 1633, column: 9)
!4119 = !DILocation(line: 1633, column: 13, scope: !4118, atomGroup: 10, atomRank: 1)
!4120 = !DILocation(line: 1634, column: 9, scope: !4121, atomGroup: 230, atomRank: 1)
!4121 = distinct !DILexicalBlock(scope: !4118, file: !6, line: 1633, column: 19)
!4122 = !DILocation(line: 1635, column: 20, scope: !4123, atomGroup: 14, atomRank: 2)
!4123 = distinct !DILexicalBlock(scope: !4124, file: !6, line: 1634, column: 37)
!4124 = distinct !DILexicalBlock(scope: !4121, file: !6, line: 1634, column: 9)
!4125 = !DILocation(line: 1636, column: 13, scope: !4123)
!4126 = !DILocation(line: 1637, column: 41, scope: !4123)
!4127 = !DILocation(line: 1637, column: 36, scope: !4123)
!4128 = !DILocation(line: 1637, column: 49, scope: !4123)
!4129 = !DILocation(line: 1637, column: 44, scope: !4123)
!4130 = !DILocation(line: 1637, column: 57, scope: !4123)
!4131 = !DILocation(line: 1637, column: 52, scope: !4123)
!4132 = !DILocation(line: 1637, column: 65, scope: !4123)
!4133 = !DILocation(line: 1637, column: 60, scope: !4123)
!4134 = !DILocation(line: 1637, column: 13, scope: !4123)
!4135 = !DILocation(line: 1638, column: 13, scope: !4123)
!4136 = !DILocation(line: 1639, column: 32, scope: !4123)
!4137 = !DILocation(line: 1639, column: 32, scope: !4123, atomGroup: 15, atomRank: 2)
!4138 = !DILocation(line: 1639, column: 25, scope: !4123, atomGroup: 15, atomRank: 1)
!4139 = distinct !DIAssignID()
!4140 = !DILocation(line: 1640, column: 33, scope: !4123)
!4141 = !DILocation(line: 1640, column: 33, scope: !4123, atomGroup: 16, atomRank: 2)
!4142 = !DILocation(line: 1640, column: 26, scope: !4123, atomGroup: 16, atomRank: 1)
!4143 = distinct !DIAssignID()
!4144 = !DILocation(line: 1641, column: 25, scope: !4123, atomGroup: 17, atomRank: 1)
!4145 = distinct !DIAssignID()
!4146 = !DILocation(line: 1642, column: 25, scope: !4123, atomGroup: 18, atomRank: 1)
!4147 = distinct !DIAssignID()
!4148 = !DILocation(line: 1643, column: 24, scope: !4123, atomGroup: 19, atomRank: 1)
!4149 = distinct !DIAssignID()
!4150 = !DILocation(line: 1644, column: 33, scope: !4123)
!4151 = !DILocation(line: 1644, column: 33, scope: !4123, atomGroup: 20, atomRank: 2)
!4152 = !DILocation(line: 1644, column: 26, scope: !4123, atomGroup: 20, atomRank: 1)
!4153 = distinct !DIAssignID()
!4154 = !DILocation(line: 1645, column: 31, scope: !4123)
!4155 = !DILocation(line: 1645, column: 31, scope: !4123, atomGroup: 21, atomRank: 3)
!4156 = !DILocation(line: 1645, column: 26, scope: !4123, atomGroup: 21, atomRank: 2)
!4157 = !DILocation(line: 1645, column: 24, scope: !4123, atomGroup: 21, atomRank: 1)
!4158 = distinct !DIAssignID()
!4159 = !DILocation(line: 1646, column: 31, scope: !4123)
!4160 = !DILocation(line: 1646, column: 31, scope: !4123, atomGroup: 22, atomRank: 3)
!4161 = !DILocation(line: 1646, column: 26, scope: !4123, atomGroup: 22, atomRank: 2)
!4162 = !DILocation(line: 1646, column: 24, scope: !4123, atomGroup: 22, atomRank: 1)
!4163 = distinct !DIAssignID()
!4164 = !DILocation(line: 1647, column: 31, scope: !4123)
!4165 = !DILocation(line: 1647, column: 31, scope: !4123, atomGroup: 23, atomRank: 3)
!4166 = !DILocation(line: 1647, column: 26, scope: !4123, atomGroup: 23, atomRank: 2)
!4167 = !DILocation(line: 1647, column: 24, scope: !4123, atomGroup: 23, atomRank: 1)
!4168 = distinct !DIAssignID()
!4169 = !DILocation(line: 1648, column: 32, scope: !4123, atomGroup: 24, atomRank: 2)
!4170 = !DILocation(line: 1648, column: 25, scope: !4123, atomGroup: 24, atomRank: 1)
!4171 = distinct !DIAssignID()
!4172 = !DILocation(line: 1649, column: 32, scope: !4123)
!4173 = !DILocation(line: 1649, column: 32, scope: !4123, atomGroup: 25, atomRank: 2)
!4174 = !DILocation(line: 1649, column: 25, scope: !4123, atomGroup: 25, atomRank: 1)
!4175 = distinct !DIAssignID()
!4176 = !DILocation(line: 1650, column: 32, scope: !4123)
!4177 = !DILocation(line: 1650, column: 32, scope: !4123, atomGroup: 26, atomRank: 2)
!4178 = !DILocation(line: 1650, column: 25, scope: !4123, atomGroup: 26, atomRank: 1)
!4179 = distinct !DIAssignID()
!4180 = !DILocation(line: 1651, column: 25, scope: !4123, atomGroup: 27, atomRank: 1)
!4181 = distinct !DIAssignID()
!4182 = !DILocation(line: 1652, column: 13, scope: !4123)
!4183 = !DILocation(line: 1653, column: 38, scope: !4123)
!4184 = !DILocation(line: 1653, column: 48, scope: !4123)
!4185 = !DILocation(line: 1653, column: 40, scope: !4123, atomGroup: 28, atomRank: 2)
!4186 = !DILocation(line: 1653, column: 26, scope: !4123, atomGroup: 28, atomRank: 1)
!4187 = distinct !DIAssignID()
!4188 = !DILocation(line: 0, scope: !3833, inlinedAt: !4189)
!4189 = distinct !DILocation(line: 1654, column: 13, scope: !4123)
!4190 = !DILocation(line: 1585, column: 9, scope: !3858, inlinedAt: !4189)
!4191 = !DILocation(line: 1585, column: 23, scope: !3858, inlinedAt: !4189, atomGroup: 1, atomRank: 2)
!4192 = !DILocation(line: 1585, column: 23, scope: !3858, inlinedAt: !4189, atomGroup: 1, atomRank: 1)
!4193 = !DILocation(line: 1588, column: 47, scope: !3833, inlinedAt: !4189)
!4194 = !DILocation(line: 1588, column: 32, scope: !3833, inlinedAt: !4189)
!4195 = !DILocation(line: 1588, column: 12, scope: !3833, inlinedAt: !4189, atomGroup: 3, atomRank: 2)
!4196 = !DILocation(line: 1588, column: 5, scope: !3833, inlinedAt: !4189, atomGroup: 3, atomRank: 1)
!4197 = !DILocation(line: 1634, column: 33, scope: !4124, atomGroup: 29, atomRank: 2)
!4198 = !DILocation(line: 1634, column: 23, scope: !4124, atomGroup: 12, atomRank: 1)
!4199 = !DILocation(line: 1634, column: 9, scope: !4121, atomGroup: 13, atomRank: 1)
!4200 = distinct !{!4200, !4201, !4202}
!4201 = !DILocation(line: 1634, column: 9, scope: !4121)
!4202 = !DILocation(line: 1655, column: 9, scope: !4121)
!4203 = !DILocation(line: 1657, column: 1, scope: !4057)
!4204 = !DILocation(line: 1657, column: 1, scope: !4057, atomGroup: 31, atomRank: 1)
!4205 = !DISubprogram(name: "BtlStage_GetFxResA", scope: !6, file: !6, line: 143, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4206 = !DISubprogram(name: "BtlTask_CreateChildList", scope: !6, file: !6, line: 153, type: !4207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4207 = !DISubroutineType(types: !4208)
!4208 = !{!213, !213, !13, !13}
!4209 = !DISubprogram(name: "BtlStage_GetFxResA2", scope: !6, file: !6, line: 144, type: !4210, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4210 = !DISubroutineType(types: !4211)
!4211 = !{!4212}
!4212 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4065, size: 64)
!4213 = distinct !DISubprogram(name: "EftGeyser_MgrTerm", scope: !6, file: !6, line: 1660, type: !226, scopeLine: 1660, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4214, keyInstructions: true)
!4214 = !{!4215, !4224}
!4215 = !DILocalVariable(name: "__r2l113", scope: !4216, file: !6, line: 1661, type: !4217)
!4216 = distinct !DILexicalBlock(scope: !4213, file: !6, line: 1661, column: 6)
!4217 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4218, size: 32)
!4218 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftGeyserMgr", file: !107, line: 197, baseType: !4219)
!4219 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "EftGeyserMgr", file: !107, line: 193, size: 4224, elements: !4220)
!4220 = !{!4221, !4222, !4223}
!4221 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !4219, file: !107, line: 194, baseType: !210, size: 32)
!4222 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !4219, file: !107, line: 195, baseType: !13, size: 32, offset: 32)
!4223 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !4219, file: !107, line: 196, baseType: !264, size: 4160, offset: 64)
!4224 = !DILocalVariable(name: "__r2l114", scope: !4216, file: !6, line: 1661, type: !13)
!4225 = !DILocation(line: 1661, column: 32, scope: !4216, atomGroup: 1, atomRank: 2)
!4226 = !DILocation(line: 0, scope: !4216)
!4227 = !DILocation(line: 1661, column: 72, scope: !4216, atomGroup: 2, atomRank: 2)
!4228 = !DILocation(line: 1661, column: 118, scope: !4216)
!4229 = !DILocation(line: 1661, column: 95, scope: !4216)
!4230 = !DILocation(line: 1662, column: 19, scope: !4213, atomGroup: 3, atomRank: 1)
!4231 = !DILocation(line: 1663, column: 1, scope: !4213, atomGroup: 4, atomRank: 1)
!4232 = distinct !DISubprogram(name: "EftGeyser_MgrUpdate", scope: !6, file: !6, line: 1666, type: !226, scopeLine: 1666, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4233 = !DILocation(line: 1667, column: 33, scope: !4234)
!4234 = distinct !DILexicalBlock(scope: !4232, file: !6, line: 1667, column: 9)
!4235 = !DILocation(line: 1667, column: 48, scope: !4234)
!4236 = !DILocation(line: 1667, column: 9, scope: !4234)
!4237 = !DILocation(line: 1667, column: 57, scope: !4234, atomGroup: 1, atomRank: 2)
!4238 = !DILocation(line: 1667, column: 57, scope: !4234, atomGroup: 1, atomRank: 1)
!4239 = !DILocation(line: 1668, column: 58, scope: !4240)
!4240 = distinct !DILexicalBlock(scope: !4234, file: !6, line: 1667, column: 63)
!4241 = !DILocation(line: 1668, column: 57, scope: !4240)
!4242 = !DILocation(line: 1668, column: 42, scope: !4240, atomGroup: 2, atomRank: 2)
!4243 = !DILocation(line: 1668, column: 9, scope: !4240)
!4244 = !DILocation(line: 1668, column: 40, scope: !4240, atomGroup: 2, atomRank: 1)
!4245 = !DILocation(line: 1669, column: 5, scope: !4240)
!4246 = !DILocation(line: 1670, column: 1, scope: !4232, atomGroup: 3, atomRank: 1)
!4247 = distinct !DISubprogram(name: "EftGeyser_Init", scope: !6, file: !6, line: 1673, type: !4248, scopeLine: 1673, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4250, keyInstructions: true)
!4248 = !DISubroutineType(types: !4249)
!4249 = !{null, !1173, !3836}
!4250 = !{!4251, !4252, !4253}
!4251 = !DILocalVariable(name: "task", arg: 1, scope: !4247, file: !6, line: 1673, type: !1173)
!4252 = !DILocalVariable(name: "param", arg: 2, scope: !4247, file: !6, line: 1673, type: !3836)
!4253 = !DILocalVariable(name: "w", scope: !4247, file: !6, line: 1674, type: !3909)
!4254 = !DILocation(line: 0, scope: !4247)
!4255 = !DILocation(line: 1674, column: 42, scope: !4247)
!4256 = !DILocation(line: 1674, column: 42, scope: !4247, atomGroup: 1, atomRank: 2)
!4257 = !DILocation(line: 1676, column: 12, scope: !4247)
!4258 = !DILocation(line: 1676, column: 5, scope: !4247)
!4259 = !DILocation(line: 1677, column: 15, scope: !4247, atomGroup: 2, atomRank: 1)
!4260 = !DILocation(line: 1678, column: 8, scope: !4247)
!4261 = !DILocation(line: 1678, column: 14, scope: !4247, atomGroup: 3, atomRank: 1)
!4262 = !DILocation(line: 1679, column: 15, scope: !4247)
!4263 = !DILocation(line: 1679, column: 30, scope: !4247, atomGroup: 4, atomRank: 2)
!4264 = !DILocation(line: 1679, column: 8, scope: !4247)
!4265 = !DILocation(line: 1679, column: 12, scope: !4247, atomGroup: 4, atomRank: 1)
!4266 = !DILocation(line: 1680, column: 16, scope: !4247)
!4267 = !DILocation(line: 1680, column: 28, scope: !4247, atomGroup: 5, atomRank: 2)
!4268 = !DILocation(line: 1680, column: 8, scope: !4247)
!4269 = !DILocation(line: 1680, column: 14, scope: !4247, atomGroup: 5, atomRank: 1)
!4270 = !DILocation(line: 0, scope: !3930, inlinedAt: !4271)
!4271 = distinct !DILocation(line: 1681, column: 5, scope: !4247)
!4272 = !DILocation(line: 1776, column: 8, scope: !3930, inlinedAt: !4271)
!4273 = !DILocation(line: 1776, column: 17, scope: !3930, inlinedAt: !4271, atomGroup: 1, atomRank: 1)
!4274 = !DILocation(line: 1777, column: 23, scope: !3930, inlinedAt: !4271)
!4275 = !DILocation(line: 1777, column: 41, scope: !3930, inlinedAt: !4271)
!4276 = !DILocation(line: 1777, column: 5, scope: !3930, inlinedAt: !4271)
!4277 = !DILocation(line: 1778, column: 21, scope: !3930, inlinedAt: !4271)
!4278 = !DILocation(line: 1778, column: 23, scope: !3930, inlinedAt: !4271, atomGroup: 2, atomRank: 1)
!4279 = !DILocation(line: 1779, column: 34, scope: !3930, inlinedAt: !4271)
!4280 = !DILocation(line: 1779, column: 45, scope: !3930, inlinedAt: !4271)
!4281 = !DILocation(line: 1779, column: 38, scope: !3930, inlinedAt: !4271)
!4282 = !DILocation(line: 1779, column: 36, scope: !3930, inlinedAt: !4271, atomGroup: 3, atomRank: 2)
!4283 = !DILocation(line: 1779, column: 8, scope: !3930, inlinedAt: !4271)
!4284 = !DILocation(line: 1779, column: 18, scope: !3930, inlinedAt: !4271, atomGroup: 3, atomRank: 1)
!4285 = !DILocation(line: 1780, column: 27, scope: !3930, inlinedAt: !4271)
!4286 = !DILocation(line: 1780, column: 24, scope: !3930, inlinedAt: !4271)
!4287 = !DILocation(line: 1780, column: 5, scope: !3930, inlinedAt: !4271)
!4288 = !DILocation(line: 1781, column: 24, scope: !3930, inlinedAt: !4271)
!4289 = !DILocation(line: 1781, column: 21, scope: !3930, inlinedAt: !4271)
!4290 = !DILocation(line: 1781, column: 5, scope: !3930, inlinedAt: !4271)
!4291 = !DILocation(line: 1782, column: 24, scope: !3930, inlinedAt: !4271)
!4292 = !DILocation(line: 1782, column: 21, scope: !3930, inlinedAt: !4271)
!4293 = !DILocation(line: 1782, column: 5, scope: !3930, inlinedAt: !4271)
!4294 = !DILocation(line: 1682, column: 5, scope: !4247)
!4295 = !DILocation(line: 1683, column: 5, scope: !4247)
!4296 = !DILocation(line: 1684, column: 1, scope: !4247, atomGroup: 6, atomRank: 1)
!4297 = !DILocation(line: 0, scope: !3930)
!4298 = !DILocation(line: 1776, column: 8, scope: !3930)
!4299 = !DILocation(line: 1776, column: 17, scope: !3930, atomGroup: 1, atomRank: 1)
!4300 = !DILocation(line: 1777, column: 23, scope: !3930)
!4301 = !DILocation(line: 1777, column: 41, scope: !3930)
!4302 = !DILocation(line: 1777, column: 5, scope: !3930)
!4303 = !DILocation(line: 1778, column: 21, scope: !3930)
!4304 = !DILocation(line: 1778, column: 23, scope: !3930, atomGroup: 2, atomRank: 1)
!4305 = !DILocation(line: 1779, column: 34, scope: !3930)
!4306 = !DILocation(line: 1779, column: 45, scope: !3930)
!4307 = !DILocation(line: 1779, column: 38, scope: !3930)
!4308 = !DILocation(line: 1779, column: 36, scope: !3930, atomGroup: 3, atomRank: 2)
!4309 = !DILocation(line: 1779, column: 8, scope: !3930)
!4310 = !DILocation(line: 1779, column: 18, scope: !3930, atomGroup: 3, atomRank: 1)
!4311 = !DILocation(line: 1780, column: 27, scope: !3930)
!4312 = !DILocation(line: 1780, column: 24, scope: !3930)
!4313 = !DILocation(line: 1780, column: 5, scope: !3930)
!4314 = !DILocation(line: 1781, column: 24, scope: !3930)
!4315 = !DILocation(line: 1781, column: 21, scope: !3930)
!4316 = !DILocation(line: 1781, column: 5, scope: !3930)
!4317 = !DILocation(line: 1782, column: 24, scope: !3930)
!4318 = !DILocation(line: 1782, column: 21, scope: !3930)
!4319 = !DILocation(line: 1782, column: 5, scope: !3930)
!4320 = !DILocation(line: 1783, column: 1, scope: !3930, atomGroup: 4, atomRank: 1)
!4321 = !DISubprogram(name: "EftGeyser_StartSmoke", scope: !6, file: !6, line: 125, type: !1171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4322 = !DISubprogram(name: "EftGeyser_StartSteam", scope: !6, file: !6, line: 126, type: !1171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4323 = distinct !DISubprogram(name: "EftGeyser_Term", scope: !6, file: !6, line: 1687, type: !1171, scopeLine: 1687, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4324, keyInstructions: true)
!4324 = !{!4325, !4326}
!4325 = !DILocalVariable(name: "task", arg: 1, scope: !4323, file: !6, line: 1687, type: !1173)
!4326 = !DILocalVariable(name: "w", scope: !4323, file: !6, line: 1688, type: !3909)
!4327 = !DILocation(line: 0, scope: !4323)
!4328 = !DILocation(line: 1688, column: 42, scope: !4323)
!4329 = !DILocation(line: 1688, column: 42, scope: !4323, atomGroup: 1, atomRank: 2)
!4330 = !DILocation(line: 1690, column: 12, scope: !4331)
!4331 = distinct !DILexicalBlock(scope: !4323, file: !6, line: 1690, column: 9)
!4332 = !DILocation(line: 1690, column: 21, scope: !4331, atomGroup: 2, atomRank: 2)
!4333 = !DILocation(line: 1690, column: 21, scope: !4331, atomGroup: 2, atomRank: 1)
!4334 = !DILocation(line: 1691, column: 23, scope: !4335)
!4335 = distinct !DILexicalBlock(scope: !4331, file: !6, line: 1690, column: 27)
!4336 = !DILocation(line: 1691, column: 9, scope: !4335)
!4337 = !DILocation(line: 1692, column: 21, scope: !4335, atomGroup: 3, atomRank: 1)
!4338 = !DILocation(line: 1693, column: 5, scope: !4335)
!4339 = !DILocation(line: 1694, column: 12, scope: !4340)
!4340 = distinct !DILexicalBlock(scope: !4323, file: !6, line: 1694, column: 9)
!4341 = !DILocation(line: 1694, column: 21, scope: !4340, atomGroup: 4, atomRank: 2)
!4342 = !DILocation(line: 1694, column: 21, scope: !4340, atomGroup: 4, atomRank: 1)
!4343 = !DILocation(line: 1695, column: 23, scope: !4344)
!4344 = distinct !DILexicalBlock(scope: !4340, file: !6, line: 1694, column: 27)
!4345 = !DILocation(line: 1695, column: 9, scope: !4344)
!4346 = !DILocation(line: 1696, column: 21, scope: !4344, atomGroup: 5, atomRank: 1)
!4347 = !DILocation(line: 1697, column: 5, scope: !4344)
!4348 = !DILocation(line: 1698, column: 1, scope: !4323, atomGroup: 6, atomRank: 1)
!4349 = !DISubprogram(name: "EftSteam_Stop", scope: !6, file: !6, line: 119, type: !1164, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4350 = !DISubprogram(name: "EftSmoke_Stop", scope: !6, file: !6, line: 123, type: !1164, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4351 = distinct !DISubprogram(name: "EftGeyser_ResetStub", scope: !6, file: !6, line: 1701, type: !226, scopeLine: 1701, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!4352 = !DILocation(line: 1702, column: 1, scope: !4351, atomGroup: 1, atomRank: 1)
!4353 = !DISubprogram(name: "EftSteam_SetPaused", scope: !6, file: !6, line: 120, type: !3701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4354 = distinct !DISubprogram(name: "EftGeyser_Draw", scope: !6, file: !6, line: 1761, type: !1171, scopeLine: 1761, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4355, keyInstructions: true)
!4355 = !{!4356}
!4356 = !DILocalVariable(name: "task", arg: 1, scope: !4354, file: !6, line: 1761, type: !1173)
!4357 = !DILocation(line: 0, scope: !4354)
!4358 = !DILocation(line: 1762, column: 9, scope: !4359)
!4359 = distinct !DILexicalBlock(scope: !4354, file: !6, line: 1762, column: 9)
!4360 = !DILocation(line: 1762, column: 20, scope: !4359)
!4361 = !DILocation(line: 1762, column: 26, scope: !4359)
!4362 = !DILocation(line: 1762, column: 26, scope: !4359, atomGroup: 1, atomRank: 2)
!4363 = !DILocation(line: 1762, column: 26, scope: !4359, atomGroup: 1, atomRank: 1)
!4364 = !DILocation(line: 1765, column: 10, scope: !4365)
!4365 = distinct !DILexicalBlock(scope: !4354, file: !6, line: 1765, column: 9)
!4366 = !DILocation(line: 1765, column: 10, scope: !4365, atomGroup: 3, atomRank: 2)
!4367 = !DILocation(line: 1765, column: 9, scope: !4365, atomGroup: 3, atomRank: 1)
!4368 = !DILocation(line: 1768, column: 5, scope: !4354)
!4369 = !DILocation(line: 1769, column: 21, scope: !4354)
!4370 = !DILocation(line: 1769, column: 34, scope: !4354)
!4371 = !DILocation(line: 1769, column: 20, scope: !4354)
!4372 = !DILocation(line: 1769, column: 5, scope: !4354)
!4373 = !DILocation(line: 1770, column: 5, scope: !4354)
!4374 = !DILocation(line: 1771, column: 5, scope: !4354)
!4375 = !DILocation(line: 1772, column: 1, scope: !4354)
!4376 = !DILocation(line: 1772, column: 1, scope: !4354, atomGroup: 5, atomRank: 1)
!4377 = !DISubprogram(name: "Vu0Cur_Push", scope: !6, file: !6, line: 104, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4378 = !DISubprogram(name: "Vu0Cur_LoadMtx", scope: !6, file: !6, line: 106, type: !661, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4379 = distinct !DISubprogram(name: "EftGeyser_DrawColumn", scope: !6, file: !6, line: 1791, type: !1171, scopeLine: 1791, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4380, keyInstructions: true)
!4380 = !{!4381, !4382, !4383, !4384, !4385, !4386, !4387, !4389, !4390, !4391, !4392, !4394, !4395, !4396, !4397, !4398, !4399, !4400, !4401, !4402, !4403, !4404, !4405, !4406, !4407, !4408}
!4381 = !DILocalVariable(name: "task", arg: 1, scope: !4379, file: !6, line: 1791, type: !1173)
!4382 = !DILocalVariable(name: "pt", scope: !4379, file: !6, line: 1792, type: !709)
!4383 = !DILocalVariable(name: "cam", scope: !4379, file: !6, line: 1793, type: !113)
!4384 = !DILocalVariable(name: "toCam", scope: !4379, file: !6, line: 1794, type: !113)
!4385 = !DILocalVariable(name: "col", scope: !4379, file: !6, line: 1795, type: !709)
!4386 = !DILocalVariable(name: "side", scope: !4379, file: !6, line: 1796, type: !113)
!4387 = !DILocalVariable(name: "prev", scope: !4379, file: !6, line: 1797, type: !4388)
!4388 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 256, elements: !80)
!4389 = !DILocalVariable(name: "scr", scope: !4379, file: !6, line: 1798, type: !2578)
!4390 = !DILocalVariable(name: "quad", scope: !4379, file: !6, line: 1799, type: !709)
!4391 = !DILocalVariable(name: "uv", scope: !4379, file: !6, line: 1800, type: !709)
!4392 = !DILocalVariable(name: "uvInit", scope: !4379, file: !6, line: 1801, type: !4393)
!4393 = !DICompositeType(tag: DW_TAG_array_type, baseType: !2007, size: 512, align: 128, elements: !710)
!4394 = !DILocalVariable(name: "first", scope: !4379, file: !6, line: 1807, type: !13)
!4395 = !DILocalVariable(name: "w", scope: !4379, file: !6, line: 1808, type: !3909)
!4396 = !DILocalVariable(name: "v", scope: !4379, file: !6, line: 1809, type: !43)
!4397 = !DILocalVariable(name: "dv", scope: !4379, file: !6, line: 1810, type: !43)
!4398 = !DILocalVariable(name: "vPrev", scope: !4379, file: !6, line: 1811, type: !43)
!4399 = !DILocalVariable(name: "width", scope: !4379, file: !6, line: 1812, type: !43)
!4400 = !DILocalVariable(name: "texV", scope: !4379, file: !6, line: 1813, type: !43)
!4401 = !DILocalVariable(name: "fade", scope: !4379, file: !6, line: 1814, type: !43)
!4402 = !DILocalVariable(name: "i", scope: !4379, file: !6, line: 1815, type: !13)
!4403 = !DILocalVariable(name: "z", scope: !4379, file: !6, line: 1816, type: !13)
!4404 = !DILocalVariable(name: "abe", scope: !4379, file: !6, line: 1817, type: !13)
!4405 = !DILocalVariable(name: "tex0", scope: !4379, file: !6, line: 1818, type: !27)
!4406 = !DILocalVariable(name: "q", scope: !4379, file: !6, line: 1819, type: !170)
!4407 = !DILocalVariable(name: "p", scope: !4379, file: !6, line: 1820, type: !185)
!4408 = !DILocalVariable(name: "e", scope: !4379, file: !6, line: 1821, type: !423)
!4409 = distinct !DIAssignID()
!4410 = !DILocation(line: 0, scope: !4379)
!4411 = distinct !DIAssignID()
!4412 = distinct !DIAssignID()
!4413 = distinct !DIAssignID()
!4414 = distinct !DIAssignID()
!4415 = distinct !DIAssignID()
!4416 = distinct !DIAssignID()
!4417 = distinct !DIAssignID()
!4418 = distinct !DIAssignID()
!4419 = distinct !DIAssignID()
!4420 = !DILocation(line: 1792, column: 5, scope: !4379)
!4421 = !DILocation(line: 1793, column: 5, scope: !4379)
!4422 = !DILocation(line: 1794, column: 5, scope: !4379)
!4423 = !DILocation(line: 1795, column: 5, scope: !4379)
!4424 = !DILocation(line: 1796, column: 5, scope: !4379)
!4425 = !DILocation(line: 1797, column: 5, scope: !4379)
!4426 = !DILocation(line: 1798, column: 5, scope: !4379)
!4427 = !DILocation(line: 1799, column: 5, scope: !4379)
!4428 = !DILocation(line: 1800, column: 5, scope: !4379)
!4429 = !DILocation(line: 1801, column: 5, scope: !4379)
!4430 = !DILocation(line: 1801, column: 13, scope: !4379, atomGroup: 1, atomRank: 1)
!4431 = distinct !DIAssignID()
!4432 = !DILocation(line: 1808, column: 42, scope: !4379)
!4433 = !DILocation(line: 1808, column: 42, scope: !4379, atomGroup: 3, atomRank: 2)
!4434 = !DILocation(line: 1812, column: 24, scope: !4379)
!4435 = !DILocation(line: 1812, column: 24, scope: !4379, atomGroup: 7, atomRank: 2)
!4436 = !DILocation(line: 1813, column: 19, scope: !4379)
!4437 = !DILocation(line: 1813, column: 19, scope: !4379, atomGroup: 8, atomRank: 2)
!4438 = !DILocation(line: 1823, column: 12, scope: !4379, atomGroup: 9, atomRank: 2)
!4439 = !DILocation(line: 1824, column: 22, scope: !4379)
!4440 = !DILocation(line: 1824, column: 35, scope: !4379)
!4441 = !DILocation(line: 1824, column: 21, scope: !4379)
!4442 = !DILocation(line: 1824, column: 5, scope: !4379)
!4443 = !DILocation(line: 1826, column: 9, scope: !4444)
!4444 = distinct !DILexicalBlock(scope: !4445, file: !6, line: 1825, column: 29)
!4445 = distinct !DILexicalBlock(scope: !4379, file: !6, line: 1825, column: 5)
!4446 = !DILocation(line: 1826, column: 20, scope: !4444)
!4447 = !DILocation(line: 1826, column: 28, scope: !4444)
!4448 = !DILocation(line: 1829, column: 31, scope: !4449, atomGroup: 18, atomRank: 2)
!4449 = distinct !DILexicalBlock(scope: !4450, file: !6, line: 1828, column: 29)
!4450 = distinct !DILexicalBlock(scope: !4379, file: !6, line: 1828, column: 5)
!4451 = !DILocation(line: 1829, column: 17, scope: !4449, atomGroup: 18, atomRank: 1)
!4452 = !DILocation(line: 1830, column: 31, scope: !4449)
!4453 = !DILocation(line: 1830, column: 42, scope: !4449)
!4454 = !DILocation(line: 1830, column: 49, scope: !4449)
!4455 = !DILocation(line: 1830, column: 65, scope: !4449)
!4456 = !DILocation(line: 1830, column: 33, scope: !4449, atomGroup: 19, atomRank: 2)
!4457 = !DILocation(line: 1830, column: 15, scope: !4449)
!4458 = !DILocation(line: 1830, column: 17, scope: !4449, atomGroup: 19, atomRank: 1)
!4459 = !DILocation(line: 1831, column: 31, scope: !4449, atomGroup: 20, atomRank: 2)
!4460 = !DILocation(line: 1831, column: 15, scope: !4449)
!4461 = !DILocation(line: 1831, column: 17, scope: !4449, atomGroup: 20, atomRank: 1)
!4462 = !DILocation(line: 1832, column: 15, scope: !4449)
!4463 = !DILocation(line: 1832, column: 17, scope: !4449, atomGroup: 21, atomRank: 1)
!4464 = !DILocation(line: 1829, column: 9, scope: !4449)
!4465 = !DILocation(line: 1829, column: 17, scope: !4449, atomGroup: 246, atomRank: 1)
!4466 = !DILocation(line: 1830, column: 33, scope: !4449, atomGroup: 247, atomRank: 2)
!4467 = !DILocation(line: 1830, column: 17, scope: !4449, atomGroup: 247, atomRank: 1)
!4468 = !DILocation(line: 1831, column: 17, scope: !4449, atomGroup: 248, atomRank: 1)
!4469 = !DILocation(line: 1832, column: 17, scope: !4449, atomGroup: 249, atomRank: 1)
!4470 = !DILocation(line: 1829, column: 17, scope: !4449, atomGroup: 253, atomRank: 1)
!4471 = !DILocation(line: 1830, column: 33, scope: !4449, atomGroup: 254, atomRank: 2)
!4472 = !DILocation(line: 1830, column: 17, scope: !4449, atomGroup: 254, atomRank: 1)
!4473 = !DILocation(line: 1831, column: 17, scope: !4449, atomGroup: 255, atomRank: 1)
!4474 = !DILocation(line: 1832, column: 17, scope: !4449, atomGroup: 256, atomRank: 1)
!4475 = !DILocation(line: 1829, column: 17, scope: !4449, atomGroup: 260, atomRank: 1)
!4476 = !DILocation(line: 1830, column: 33, scope: !4449, atomGroup: 261, atomRank: 2)
!4477 = !DILocation(line: 1830, column: 17, scope: !4449, atomGroup: 261, atomRank: 1)
!4478 = !DILocation(line: 1831, column: 17, scope: !4449, atomGroup: 262, atomRank: 1)
!4479 = !DILocation(line: 1832, column: 17, scope: !4449, atomGroup: 263, atomRank: 1)
!4480 = !DILocation(line: 1834, column: 33, scope: !4379)
!4481 = !DILocation(line: 1834, column: 25, scope: !4379)
!4482 = !DILocation(line: 1834, column: 5, scope: !4379)
!4483 = !DILocation(line: 1835, column: 17, scope: !4379)
!4484 = !DILocation(line: 1835, column: 5, scope: !4379)
!4485 = !DILocation(line: 1836, column: 17, scope: !4379)
!4486 = !DILocation(line: 1836, column: 5, scope: !4379)
!4487 = !DILocation(line: 1837, column: 17, scope: !4379)
!4488 = !DILocation(line: 1837, column: 5, scope: !4379)
!4489 = !DILocation(line: 1838, column: 5, scope: !4379, atomGroup: 236, atomRank: 1)
!4490 = !DILocation(line: 1839, column: 31, scope: !4491)
!4491 = distinct !DILexicalBlock(scope: !4492, file: !6, line: 1838, column: 29)
!4492 = distinct !DILexicalBlock(scope: !4379, file: !6, line: 1838, column: 5)
!4493 = !DILocation(line: 1839, column: 26, scope: !4491)
!4494 = !DILocation(line: 1839, column: 38, scope: !4491)
!4495 = !DILocation(line: 1839, column: 9, scope: !4491)
!4496 = !DILocation(line: 1840, column: 9, scope: !4491)
!4497 = !DILocation(line: 1841, column: 9, scope: !4491)
!4498 = !DILocation(line: 1842, column: 9, scope: !4491)
!4499 = !DILocation(line: 1843, column: 13, scope: !4500, atomGroup: 27, atomRank: 1)
!4500 = distinct !DILexicalBlock(scope: !4491, file: !6, line: 1843, column: 13)
!4501 = !DILocation(line: 1844, column: 13, scope: !4502)
!4502 = distinct !DILexicalBlock(scope: !4500, file: !6, line: 1843, column: 20)
!4503 = !DILocation(line: 1845, column: 13, scope: !4502)
!4504 = !DILocation(line: 1847, column: 9, scope: !4502)
!4505 = !DILocation(line: 1848, column: 13, scope: !4506)
!4506 = distinct !DILexicalBlock(scope: !4500, file: !6, line: 1847, column: 16)
!4507 = !DILocation(line: 1849, column: 13, scope: !4506)
!4508 = !DILocation(line: 1851, column: 9, scope: !4491)
!4509 = !DILocation(line: 1852, column: 9, scope: !4491)
!4510 = !DILocation(line: 1853, column: 9, scope: !4491)
!4511 = !DILocation(line: 1854, column: 9, scope: !4491)
!4512 = !DILocation(line: 1855, column: 55, scope: !4491, atomGroup: 32, atomRank: 1)
!4513 = distinct !DIAssignID()
!4514 = !DILocation(line: 1855, column: 43, scope: !4491, atomGroup: 31, atomRank: 1)
!4515 = distinct !DIAssignID()
!4516 = !DILocation(line: 1855, column: 31, scope: !4491, atomGroup: 30, atomRank: 1)
!4517 = distinct !DIAssignID()
!4518 = !DILocation(line: 1855, column: 19, scope: !4491, atomGroup: 29, atomRank: 1)
!4519 = distinct !DIAssignID()
!4520 = !DILocation(line: 1856, column: 13, scope: !4521)
!4521 = distinct !DILexicalBlock(scope: !4491, file: !6, line: 1856, column: 13)
!4522 = !DILocation(line: 1856, column: 13, scope: !4521, atomGroup: 33, atomRank: 2)
!4523 = !DILocation(line: 1856, column: 13, scope: !4521, atomGroup: 33, atomRank: 1)
!4524 = !DILocation(line: 1857, column: 29, scope: !4525, atomGroup: 34, atomRank: 2)
!4525 = distinct !DILexicalBlock(scope: !4521, file: !6, line: 1856, column: 49)
!4526 = !DILocation(line: 1857, column: 21, scope: !4525, atomGroup: 34, atomRank: 1)
!4527 = distinct !DIAssignID()
!4528 = !DILocation(line: 1858, column: 25, scope: !4525, atomGroup: 35, atomRank: 2)
!4529 = !DILocation(line: 1858, column: 21, scope: !4525, atomGroup: 35, atomRank: 1)
!4530 = distinct !DIAssignID()
!4531 = !DILocation(line: 1859, column: 21, scope: !4525, atomGroup: 36, atomRank: 1)
!4532 = distinct !DIAssignID()
!4533 = !DILocation(line: 1860, column: 25, scope: !4525)
!4534 = !DILocation(line: 1860, column: 36, scope: !4525)
!4535 = !DILocation(line: 1860, column: 48, scope: !4525)
!4536 = !DILocation(line: 1860, column: 59, scope: !4525)
!4537 = !DILocation(line: 1860, column: 50, scope: !4525)
!4538 = !DILocation(line: 1860, column: 27, scope: !4525)
!4539 = !DILocation(line: 1860, column: 38, scope: !4525)
!4540 = !DILocation(line: 1860, column: 63, scope: !4525, atomGroup: 37, atomRank: 2)
!4541 = !DILocation(line: 1861, column: 21, scope: !4525, atomGroup: 38, atomRank: 1)
!4542 = distinct !DIAssignID()
!4543 = !DILocation(line: 1862, column: 19, scope: !4544, atomGroup: 39, atomRank: 2)
!4544 = distinct !DILexicalBlock(scope: !4525, file: !6, line: 1862, column: 17)
!4545 = !DILocation(line: 1862, column: 19, scope: !4544, atomGroup: 39, atomRank: 1)
!4546 = !DILocation(line: 1863, column: 26, scope: !4547, atomGroup: 40, atomRank: 1)
!4547 = distinct !DILexicalBlock(scope: !4544, file: !6, line: 1862, column: 25)
!4548 = distinct !DIAssignID()
!4549 = !DILocation(line: 1864, column: 26, scope: !4547, atomGroup: 41, atomRank: 1)
!4550 = distinct !DIAssignID()
!4551 = !DILocation(line: 1865, column: 13, scope: !4547)
!4552 = !DILocation(line: 1867, column: 23, scope: !4525)
!4553 = !DILocation(line: 1867, column: 20, scope: !4525)
!4554 = !DILocation(line: 1867, column: 35, scope: !4525, atomGroup: 43, atomRank: 2)
!4555 = !DILocation(line: 1868, column: 26, scope: !4556)
!4556 = distinct !DILexicalBlock(scope: !4525, file: !6, line: 1868, column: 17)
!4557 = !DILocation(line: 1868, column: 28, scope: !4556, atomGroup: 44, atomRank: 2)
!4558 = !DILocation(line: 1868, column: 38, scope: !4556, atomGroup: 44, atomRank: 1)
!4559 = !DILocation(line: 1869, column: 23, scope: !4560, atomGroup: 47, atomRank: 2)
!4560 = distinct !DILexicalBlock(scope: !4561, file: !6, line: 1869, column: 21)
!4561 = distinct !DILexicalBlock(scope: !4556, file: !6, line: 1868, column: 84)
!4562 = !DILocation(line: 1869, column: 23, scope: !4560, atomGroup: 47, atomRank: 1)
!4563 = !DILocation(line: 1870, column: 26, scope: !4564)
!4564 = distinct !DILexicalBlock(scope: !4560, file: !6, line: 1869, column: 28)
!4565 = !DILocation(line: 1871, column: 17, scope: !4564)
!4566 = !DILocation(line: 1871, column: 30, scope: !4567, atomGroup: 49, atomRank: 2)
!4567 = distinct !DILexicalBlock(scope: !4560, file: !6, line: 1871, column: 28)
!4568 = !DILocation(line: 0, scope: !4567)
!4569 = !DILocation(line: 1871, column: 30, scope: !4567, atomGroup: 49, atomRank: 1)
!4570 = !DILocation(line: 1872, column: 26, scope: !4571)
!4571 = distinct !DILexicalBlock(scope: !4567, file: !6, line: 1871, column: 41)
!4572 = !DILocation(line: 1873, column: 17, scope: !4571)
!4573 = !DILocation(line: 1874, column: 26, scope: !4574)
!4574 = distinct !DILexicalBlock(scope: !4567, file: !6, line: 1873, column: 24)
!4575 = !DILocation(line: 0, scope: !4560)
!4576 = !DILocation(line: 1876, column: 53, scope: !4561, atomGroup: 52, atomRank: 2)
!4577 = !DILocation(line: 1877, column: 52, scope: !4561, atomGroup: 53, atomRank: 2)
!4578 = !DILocation(line: 1877, column: 24, scope: !4561, atomGroup: 53, atomRank: 1)
!4579 = !DILocation(line: 1878, column: 27, scope: !4561, atomGroup: 54, atomRank: 1)
!4580 = !DILocation(line: 1879, column: 20, scope: !4561)
!4581 = !DILocation(line: 1879, column: 25, scope: !4561, atomGroup: 55, atomRank: 1)
!4582 = !DILocation(line: 1880, column: 20, scope: !4561)
!4583 = !DILocation(line: 1880, column: 27, scope: !4561, atomGroup: 56, atomRank: 1)
!4584 = !DILocation(line: 1881, column: 20, scope: !4561)
!4585 = !DILocation(line: 1881, column: 25, scope: !4561, atomGroup: 57, atomRank: 1)
!4586 = !DILocation(line: 1882, column: 20, scope: !4561)
!4587 = !DILocation(line: 1882, column: 30, scope: !4561, atomGroup: 58, atomRank: 1)
!4588 = !DILocation(line: 1883, column: 20, scope: !4561)
!4589 = !DILocation(line: 1883, column: 30, scope: !4561, atomGroup: 59, atomRank: 1)
!4590 = !DILocation(line: 1884, column: 20, scope: !4561)
!4591 = !DILocation(line: 1884, column: 25, scope: !4561, atomGroup: 60, atomRank: 1)
!4592 = !DILocation(line: 1885, column: 20, scope: !4561)
!4593 = !DILocation(line: 1885, column: 25, scope: !4561, atomGroup: 61, atomRank: 1)
!4594 = !DILocation(line: 1886, column: 20, scope: !4561)
!4595 = !DILocation(line: 1886, column: 27, scope: !4561, atomGroup: 62, atomRank: 1)
!4596 = !DILocation(line: 1887, column: 20, scope: !4561)
!4597 = !DILocation(line: 1887, column: 27, scope: !4561, atomGroup: 63, atomRank: 1)
!4598 = !DILocation(line: 1888, column: 20, scope: !4561)
!4599 = !DILocation(line: 1888, column: 26, scope: !4561)
!4600 = !DILocation(line: 1888, column: 31, scope: !4561, atomGroup: 64, atomRank: 1)
!4601 = !DILocation(line: 1889, column: 25, scope: !4561, atomGroup: 65, atomRank: 1)
!4602 = !DILocation(line: 1890, column: 53, scope: !4561, atomGroup: 66, atomRank: 2)
!4603 = !DILocation(line: 1891, column: 52, scope: !4561, atomGroup: 67, atomRank: 2)
!4604 = !DILocation(line: 1891, column: 24, scope: !4561, atomGroup: 67, atomRank: 1)
!4605 = !DILocation(line: 1892, column: 20, scope: !4561)
!4606 = !DILocation(line: 1892, column: 25, scope: !4561, atomGroup: 68, atomRank: 1)
!4607 = !DILocation(line: 1893, column: 20, scope: !4561)
!4608 = !DILocation(line: 1893, column: 25, scope: !4561, atomGroup: 69, atomRank: 1)
!4609 = !DILocation(line: 1894, column: 27, scope: !4561, atomGroup: 70, atomRank: 1)
!4610 = !DILocation(line: 1895, column: 20, scope: !4561)
!4611 = !DILocation(line: 1895, column: 25, scope: !4561, atomGroup: 71, atomRank: 1)
!4612 = !DILocation(line: 1896, column: 20, scope: !4561)
!4613 = !DILocation(line: 1896, column: 27, scope: !4561, atomGroup: 72, atomRank: 1)
!4614 = !DILocation(line: 1897, column: 20, scope: !4561)
!4615 = !DILocation(line: 1897, column: 25, scope: !4561, atomGroup: 73, atomRank: 1)
!4616 = !DILocation(line: 1898, column: 20, scope: !4561)
!4617 = !DILocation(line: 1898, column: 25, scope: !4561, atomGroup: 74, atomRank: 1)
!4618 = !DILocation(line: 1899, column: 38, scope: !4561, atomGroup: 75, atomRank: 3)
!4619 = !DILocation(line: 1899, column: 31, scope: !4561, atomGroup: 75, atomRank: 2)
!4620 = !DILocation(line: 1899, column: 20, scope: !4561)
!4621 = !DILocation(line: 1899, column: 29, scope: !4561, atomGroup: 75, atomRank: 1)
!4622 = !DILocation(line: 1900, column: 38, scope: !4561, atomGroup: 76, atomRank: 3)
!4623 = !DILocation(line: 1900, column: 31, scope: !4561, atomGroup: 76, atomRank: 2)
!4624 = !DILocation(line: 1900, column: 27, scope: !4561)
!4625 = !DILocation(line: 1900, column: 29, scope: !4561, atomGroup: 76, atomRank: 1)
!4626 = !DILocation(line: 1901, column: 38, scope: !4561, atomGroup: 77, atomRank: 3)
!4627 = !DILocation(line: 1901, column: 31, scope: !4561, atomGroup: 77, atomRank: 2)
!4628 = !DILocation(line: 1901, column: 27, scope: !4561)
!4629 = !DILocation(line: 1901, column: 29, scope: !4561, atomGroup: 77, atomRank: 1)
!4630 = !DILocation(line: 1902, column: 38, scope: !4561, atomGroup: 78, atomRank: 3)
!4631 = !DILocation(line: 1902, column: 31, scope: !4561, atomGroup: 78, atomRank: 2)
!4632 = !DILocation(line: 1902, column: 27, scope: !4561)
!4633 = !DILocation(line: 1902, column: 29, scope: !4561, atomGroup: 78, atomRank: 1)
!4634 = !DILocation(line: 1903, column: 37, scope: !4561, atomGroup: 79, atomRank: 2)
!4635 = !DILocation(line: 1903, column: 27, scope: !4561)
!4636 = !DILocation(line: 1903, column: 29, scope: !4561, atomGroup: 79, atomRank: 1)
!4637 = !DILocation(line: 1904, column: 38, scope: !4561, atomGroup: 80, atomRank: 3)
!4638 = !DILocation(line: 1904, column: 31, scope: !4561, atomGroup: 80, atomRank: 2)
!4639 = !DILocation(line: 1904, column: 20, scope: !4561)
!4640 = !DILocation(line: 1904, column: 29, scope: !4561, atomGroup: 80, atomRank: 1)
!4641 = !DILocation(line: 1905, column: 38, scope: !4561, atomGroup: 81, atomRank: 3)
!4642 = !DILocation(line: 1905, column: 31, scope: !4561, atomGroup: 81, atomRank: 2)
!4643 = !DILocation(line: 1905, column: 27, scope: !4561)
!4644 = !DILocation(line: 1905, column: 29, scope: !4561, atomGroup: 81, atomRank: 1)
!4645 = !DILocation(line: 1906, column: 38, scope: !4561, atomGroup: 82, atomRank: 3)
!4646 = !DILocation(line: 1906, column: 31, scope: !4561, atomGroup: 82, atomRank: 2)
!4647 = !DILocation(line: 1906, column: 27, scope: !4561)
!4648 = !DILocation(line: 1906, column: 29, scope: !4561, atomGroup: 82, atomRank: 1)
!4649 = !DILocation(line: 1907, column: 38, scope: !4561, atomGroup: 83, atomRank: 3)
!4650 = !DILocation(line: 1907, column: 31, scope: !4561, atomGroup: 83, atomRank: 2)
!4651 = !DILocation(line: 1907, column: 27, scope: !4561)
!4652 = !DILocation(line: 1907, column: 29, scope: !4561, atomGroup: 83, atomRank: 1)
!4653 = !DILocation(line: 1908, column: 37, scope: !4561, atomGroup: 84, atomRank: 2)
!4654 = !DILocation(line: 1908, column: 27, scope: !4561)
!4655 = !DILocation(line: 1908, column: 29, scope: !4561, atomGroup: 84, atomRank: 1)
!4656 = !DILocation(line: 1909, column: 38, scope: !4561, atomGroup: 85, atomRank: 3)
!4657 = !DILocation(line: 1909, column: 31, scope: !4561, atomGroup: 85, atomRank: 2)
!4658 = !DILocation(line: 1909, column: 20, scope: !4561)
!4659 = !DILocation(line: 1909, column: 29, scope: !4561, atomGroup: 85, atomRank: 1)
!4660 = !DILocation(line: 1910, column: 38, scope: !4561, atomGroup: 86, atomRank: 3)
!4661 = !DILocation(line: 1910, column: 31, scope: !4561, atomGroup: 86, atomRank: 2)
!4662 = !DILocation(line: 1910, column: 27, scope: !4561)
!4663 = !DILocation(line: 1910, column: 29, scope: !4561, atomGroup: 86, atomRank: 1)
!4664 = !DILocation(line: 1911, column: 38, scope: !4561, atomGroup: 87, atomRank: 3)
!4665 = !DILocation(line: 1911, column: 31, scope: !4561, atomGroup: 87, atomRank: 2)
!4666 = !DILocation(line: 1911, column: 27, scope: !4561)
!4667 = !DILocation(line: 1911, column: 29, scope: !4561, atomGroup: 87, atomRank: 1)
!4668 = !DILocation(line: 1912, column: 38, scope: !4561, atomGroup: 88, atomRank: 3)
!4669 = !DILocation(line: 1912, column: 31, scope: !4561, atomGroup: 88, atomRank: 2)
!4670 = !DILocation(line: 1912, column: 27, scope: !4561)
!4671 = !DILocation(line: 1912, column: 29, scope: !4561, atomGroup: 88, atomRank: 1)
!4672 = !DILocation(line: 1913, column: 37, scope: !4561, atomGroup: 89, atomRank: 2)
!4673 = !DILocation(line: 1913, column: 27, scope: !4561)
!4674 = !DILocation(line: 1913, column: 29, scope: !4561, atomGroup: 89, atomRank: 1)
!4675 = !DILocation(line: 1914, column: 38, scope: !4561, atomGroup: 90, atomRank: 3)
!4676 = !DILocation(line: 1914, column: 31, scope: !4561, atomGroup: 90, atomRank: 2)
!4677 = !DILocation(line: 1914, column: 20, scope: !4561)
!4678 = !DILocation(line: 1914, column: 29, scope: !4561, atomGroup: 90, atomRank: 1)
!4679 = !DILocation(line: 1915, column: 38, scope: !4561, atomGroup: 91, atomRank: 3)
!4680 = !DILocation(line: 1915, column: 31, scope: !4561, atomGroup: 91, atomRank: 2)
!4681 = !DILocation(line: 1915, column: 27, scope: !4561)
!4682 = !DILocation(line: 1915, column: 29, scope: !4561, atomGroup: 91, atomRank: 1)
!4683 = !DILocation(line: 1916, column: 38, scope: !4561, atomGroup: 92, atomRank: 3)
!4684 = !DILocation(line: 1916, column: 31, scope: !4561, atomGroup: 92, atomRank: 2)
!4685 = !DILocation(line: 1916, column: 27, scope: !4561)
!4686 = !DILocation(line: 1916, column: 29, scope: !4561, atomGroup: 92, atomRank: 1)
!4687 = !DILocation(line: 1917, column: 38, scope: !4561, atomGroup: 93, atomRank: 3)
!4688 = !DILocation(line: 1917, column: 31, scope: !4561, atomGroup: 93, atomRank: 2)
!4689 = !DILocation(line: 1917, column: 27, scope: !4561)
!4690 = !DILocation(line: 1917, column: 29, scope: !4561, atomGroup: 93, atomRank: 1)
!4691 = !DILocation(line: 1918, column: 20, scope: !4561)
!4692 = !DILocation(line: 1918, column: 25, scope: !4561, atomGroup: 94, atomRank: 1)
!4693 = !DILocation(line: 1919, column: 37, scope: !4561, atomGroup: 95, atomRank: 2)
!4694 = !DILocation(line: 1919, column: 27, scope: !4561)
!4695 = !DILocation(line: 1919, column: 29, scope: !4561, atomGroup: 95, atomRank: 1)
!4696 = !DILocation(line: 1920, column: 34, scope: !4561, atomGroup: 96, atomRank: 2)
!4697 = !DILocation(line: 1920, column: 20, scope: !4561)
!4698 = !DILocation(line: 1920, column: 26, scope: !4561, atomGroup: 96, atomRank: 1)
!4699 = !DILocation(line: 1921, column: 34, scope: !4561, atomGroup: 97, atomRank: 2)
!4700 = !DILocation(line: 1921, column: 24, scope: !4561)
!4701 = !DILocation(line: 1921, column: 26, scope: !4561, atomGroup: 97, atomRank: 1)
!4702 = !DILocation(line: 1922, column: 34, scope: !4561, atomGroup: 98, atomRank: 2)
!4703 = !DILocation(line: 1922, column: 20, scope: !4561)
!4704 = !DILocation(line: 1922, column: 26, scope: !4561, atomGroup: 98, atomRank: 1)
!4705 = !DILocation(line: 1923, column: 34, scope: !4561, atomGroup: 99, atomRank: 2)
!4706 = !DILocation(line: 1923, column: 24, scope: !4561)
!4707 = !DILocation(line: 1923, column: 26, scope: !4561, atomGroup: 99, atomRank: 1)
!4708 = !DILocation(line: 1924, column: 34, scope: !4561, atomGroup: 100, atomRank: 2)
!4709 = !DILocation(line: 1924, column: 20, scope: !4561)
!4710 = !DILocation(line: 1924, column: 26, scope: !4561, atomGroup: 100, atomRank: 1)
!4711 = !DILocation(line: 1925, column: 34, scope: !4561, atomGroup: 101, atomRank: 2)
!4712 = !DILocation(line: 1925, column: 24, scope: !4561)
!4713 = !DILocation(line: 1925, column: 26, scope: !4561, atomGroup: 101, atomRank: 1)
!4714 = !DILocation(line: 1926, column: 34, scope: !4561, atomGroup: 102, atomRank: 2)
!4715 = !DILocation(line: 1926, column: 20, scope: !4561)
!4716 = !DILocation(line: 1926, column: 26, scope: !4561, atomGroup: 102, atomRank: 1)
!4717 = !DILocation(line: 1927, column: 34, scope: !4561, atomGroup: 103, atomRank: 2)
!4718 = !DILocation(line: 1927, column: 24, scope: !4561)
!4719 = !DILocation(line: 1927, column: 26, scope: !4561, atomGroup: 103, atomRank: 1)
!4720 = !DILocation(line: 1928, column: 36, scope: !4561)
!4721 = !DILocation(line: 1928, column: 20, scope: !4561)
!4722 = !DILocation(line: 1928, column: 27, scope: !4561)
!4723 = !DILocation(line: 1928, column: 27, scope: !4561, atomGroup: 104, atomRank: 2)
!4724 = !DILocation(line: 1928, column: 27, scope: !4561, atomGroup: 104, atomRank: 1)
!4725 = !DILocation(line: 1929, column: 36, scope: !4561)
!4726 = !DILocation(line: 1929, column: 27, scope: !4561)
!4727 = !DILocation(line: 1929, column: 27, scope: !4561, atomGroup: 105, atomRank: 2)
!4728 = !DILocation(line: 1929, column: 27, scope: !4561, atomGroup: 105, atomRank: 1)
!4729 = !DILocation(line: 1930, column: 36, scope: !4561)
!4730 = !DILocation(line: 1930, column: 27, scope: !4561)
!4731 = !DILocation(line: 1930, column: 27, scope: !4561, atomGroup: 106, atomRank: 2)
!4732 = !DILocation(line: 1931, column: 27, scope: !4561, atomGroup: 107, atomRank: 2)
!4733 = !DILocation(line: 1931, column: 27, scope: !4561, atomGroup: 107, atomRank: 1)
!4734 = !DILocation(line: 1932, column: 36, scope: !4561)
!4735 = !DILocation(line: 1932, column: 20, scope: !4561)
!4736 = !DILocation(line: 1932, column: 27, scope: !4561)
!4737 = !DILocation(line: 1932, column: 27, scope: !4561, atomGroup: 108, atomRank: 2)
!4738 = !DILocation(line: 1932, column: 27, scope: !4561, atomGroup: 108, atomRank: 1)
!4739 = !DILocation(line: 1933, column: 36, scope: !4561)
!4740 = !DILocation(line: 1933, column: 27, scope: !4561)
!4741 = !DILocation(line: 1933, column: 27, scope: !4561, atomGroup: 109, atomRank: 2)
!4742 = !DILocation(line: 1933, column: 27, scope: !4561, atomGroup: 109, atomRank: 1)
!4743 = !DILocation(line: 1934, column: 36, scope: !4561)
!4744 = !DILocation(line: 1934, column: 27, scope: !4561)
!4745 = !DILocation(line: 1934, column: 27, scope: !4561, atomGroup: 110, atomRank: 2)
!4746 = !DILocation(line: 1935, column: 27, scope: !4561, atomGroup: 111, atomRank: 2)
!4747 = !DILocation(line: 1935, column: 27, scope: !4561, atomGroup: 111, atomRank: 1)
!4748 = !DILocation(line: 1936, column: 36, scope: !4561)
!4749 = !DILocation(line: 1936, column: 20, scope: !4561)
!4750 = !DILocation(line: 1936, column: 27, scope: !4561)
!4751 = !DILocation(line: 1936, column: 27, scope: !4561, atomGroup: 112, atomRank: 2)
!4752 = !DILocation(line: 1936, column: 27, scope: !4561, atomGroup: 112, atomRank: 1)
!4753 = !DILocation(line: 1937, column: 36, scope: !4561)
!4754 = !DILocation(line: 1937, column: 27, scope: !4561)
!4755 = !DILocation(line: 1937, column: 27, scope: !4561, atomGroup: 113, atomRank: 2)
!4756 = !DILocation(line: 1937, column: 27, scope: !4561, atomGroup: 113, atomRank: 1)
!4757 = !DILocation(line: 1938, column: 36, scope: !4561)
!4758 = !DILocation(line: 1938, column: 27, scope: !4561)
!4759 = !DILocation(line: 1938, column: 27, scope: !4561, atomGroup: 114, atomRank: 2)
!4760 = !DILocation(line: 1939, column: 27, scope: !4561, atomGroup: 115, atomRank: 2)
!4761 = !DILocation(line: 1939, column: 27, scope: !4561, atomGroup: 115, atomRank: 1)
!4762 = !DILocation(line: 1940, column: 36, scope: !4561)
!4763 = !DILocation(line: 1940, column: 20, scope: !4561)
!4764 = !DILocation(line: 1940, column: 27, scope: !4561)
!4765 = !DILocation(line: 1940, column: 27, scope: !4561, atomGroup: 116, atomRank: 2)
!4766 = !DILocation(line: 1940, column: 27, scope: !4561, atomGroup: 116, atomRank: 1)
!4767 = !DILocation(line: 1941, column: 36, scope: !4561)
!4768 = !DILocation(line: 1941, column: 27, scope: !4561)
!4769 = !DILocation(line: 1941, column: 27, scope: !4561, atomGroup: 117, atomRank: 2)
!4770 = !DILocation(line: 1941, column: 27, scope: !4561, atomGroup: 117, atomRank: 1)
!4771 = !DILocation(line: 1942, column: 36, scope: !4561)
!4772 = !DILocation(line: 1942, column: 27, scope: !4561)
!4773 = !DILocation(line: 1942, column: 27, scope: !4561, atomGroup: 118, atomRank: 2)
!4774 = !DILocation(line: 1943, column: 27, scope: !4561, atomGroup: 119, atomRank: 2)
!4775 = !DILocation(line: 1943, column: 27, scope: !4561, atomGroup: 119, atomRank: 1)
!4776 = !DILocation(line: 1944, column: 23, scope: !4777, atomGroup: 120, atomRank: 1)
!4777 = distinct !DILexicalBlock(scope: !4561, file: !6, line: 1944, column: 21)
!4778 = !DILocation(line: 1945, column: 26, scope: !4779)
!4779 = distinct !DILexicalBlock(scope: !4777, file: !6, line: 1944, column: 28)
!4780 = !DILocation(line: 1946, column: 17, scope: !4779)
!4781 = !DILocation(line: 1946, column: 30, scope: !4782, atomGroup: 122, atomRank: 2)
!4782 = distinct !DILexicalBlock(scope: !4777, file: !6, line: 1946, column: 28)
!4783 = !DILocation(line: 0, scope: !4782)
!4784 = !DILocation(line: 1946, column: 30, scope: !4782, atomGroup: 122, atomRank: 1)
!4785 = !DILocation(line: 1947, column: 26, scope: !4786)
!4786 = distinct !DILexicalBlock(scope: !4782, file: !6, line: 1946, column: 41)
!4787 = !DILocation(line: 1948, column: 17, scope: !4786)
!4788 = !DILocation(line: 1949, column: 26, scope: !4789)
!4789 = distinct !DILexicalBlock(scope: !4782, file: !6, line: 1948, column: 24)
!4790 = !DILocation(line: 0, scope: !4777)
!4791 = !DILocation(line: 1951, column: 20, scope: !4561)
!4792 = !DILocation(line: 1951, column: 26, scope: !4561)
!4793 = !DILocation(line: 1951, column: 31, scope: !4561, atomGroup: 125, atomRank: 1)
!4794 = !DILocation(line: 1952, column: 25, scope: !4561, atomGroup: 126, atomRank: 1)
!4795 = !DILocation(line: 1953, column: 13, scope: !4561)
!4796 = !DILocation(line: 1954, column: 19, scope: !4525, atomGroup: 127, atomRank: 2)
!4797 = !DILocation(line: 1955, column: 15, scope: !4525, atomGroup: 128, atomRank: 2)
!4798 = !DILocation(line: 1956, column: 19, scope: !4799, atomGroup: 129, atomRank: 1)
!4799 = distinct !DILexicalBlock(scope: !4525, file: !6, line: 1956, column: 17)
!4800 = !DILocation(line: 1959, column: 9, scope: !4525)
!4801 = !DILocation(line: 1838, column: 19, scope: !4492, atomGroup: 25, atomRank: 1)
!4802 = !DILocation(line: 1838, column: 5, scope: !4379, atomGroup: 26, atomRank: 1)
!4803 = distinct !{!4803, !4804, !4805}
!4804 = !DILocation(line: 1838, column: 5, scope: !4379)
!4805 = !DILocation(line: 1960, column: 5, scope: !4379)
!4806 = !DILocation(line: 1961, column: 1, scope: !4379)
!4807 = !DILocation(line: 1961, column: 1, scope: !4379, atomGroup: 133, atomRank: 1)
!4808 = !DISubprogram(name: "Vu0Cur_Pop", scope: !6, file: !6, line: 105, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4809 = !DISubprogram(name: "EftSteam_SetPos", scope: !6, file: !6, line: 121, type: !4810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4810 = !DISubroutineType(types: !4811)
!4811 = !{null, !213, !3872}
!4812 = !DISubprogram(name: "EftSmoke_SetPos", scope: !6, file: !6, line: 124, type: !4810, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4813 = !DISubprogram(name: "EftStage_GetTintScale", scope: !6, file: !6, line: 118, type: !651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4814 = !DISubprogram(name: "Vec3_Cross", scope: !6, file: !6, line: 94, type: !671, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4815 = !DISubprogram(name: "Vec3_Normalize", scope: !6, file: !6, line: 95, type: !1993, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4816 = !DISubprogram(name: "Vec3_ScaleAdd", scope: !6, file: !6, line: 113, type: !4817, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4817 = !DISubroutineType(types: !4818)
!4818 = !{null, !374, !374, !374, !43}
!4819 = !DISubprogram(name: "Vu0Cur_ProjectPoints", scope: !6, file: !6, line: 108, type: !4820, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4820 = !DISubroutineType(types: !4821)
!4821 = !{!13, !659, !374, !13}
!4822 = distinct !DISubprogram(name: "Port_EftSolidTriangle", scope: !6, file: !6, line: 1972, type: !4823, scopeLine: 1972, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4825, keyInstructions: true)
!4823 = !DISubroutineType(types: !4824)
!4824 = !{null, !659, !659, !659, !374, !374, !374, !374, !374, !374, !13}
!4825 = !{!4826, !4827, !4828, !4829, !4830, !4831, !4832, !4833, !4834, !4835, !4836}
!4826 = !DILocalVariable(name: "a", arg: 1, scope: !4822, file: !6, line: 1972, type: !659)
!4827 = !DILocalVariable(name: "b", arg: 2, scope: !4822, file: !6, line: 1972, type: !659)
!4828 = !DILocalVariable(name: "c", arg: 3, scope: !4822, file: !6, line: 1972, type: !659)
!4829 = !DILocalVariable(name: "ca", arg: 4, scope: !4822, file: !6, line: 1972, type: !374)
!4830 = !DILocalVariable(name: "cb", arg: 5, scope: !4822, file: !6, line: 1972, type: !374)
!4831 = !DILocalVariable(name: "cc", arg: 6, scope: !4822, file: !6, line: 1972, type: !374)
!4832 = !DILocalVariable(name: "ua", arg: 7, scope: !4822, file: !6, line: 1972, type: !374)
!4833 = !DILocalVariable(name: "ub", arg: 8, scope: !4822, file: !6, line: 1972, type: !374)
!4834 = !DILocalVariable(name: "uc", arg: 9, scope: !4822, file: !6, line: 1972, type: !374)
!4835 = !DILocalVariable(name: "z", arg: 10, scope: !4822, file: !6, line: 1972, type: !13)
!4836 = !DILocalVariable(name: "p", scope: !4822, file: !6, line: 1973, type: !82)
!4837 = !DILocation(line: 0, scope: !4822)
!4838 = !DILocation(line: 1973, column: 60, scope: !4822, atomGroup: 1, atomRank: 2)
!4839 = !DILocation(line: 1973, column: 67, scope: !4822)
!4840 = !DILocation(line: 1974, column: 28, scope: !4841)
!4841 = distinct !DILexicalBlock(scope: !4822, file: !6, line: 1974, column: 5)
!4842 = !DILocation(line: 1974, column: 34, scope: !4841, atomGroup: 2, atomRank: 2)
!4843 = !DILocation(line: 1974, column: 34, scope: !4841, atomGroup: 2, atomRank: 1)
!4844 = !DILocation(line: 1974, column: 64, scope: !4841)
!4845 = !DILocation(line: 1974, column: 68, scope: !4841)
!4846 = !DILocation(line: 1974, column: 68, scope: !4841, atomGroup: 3, atomRank: 2)
!4847 = !DILocation(line: 1974, column: 68, scope: !4841, atomGroup: 3, atomRank: 1)
!4848 = !DILocation(line: 1974, column: 61, scope: !4841)
!4849 = !DILocation(line: 1975, column: 1, scope: !4822, atomGroup: 4, atomRank: 1)
!4850 = distinct !DISubprogram(name: "Port_EftGroundTriangle", scope: !6, file: !6, line: 1980, type: !4851, scopeLine: 1980, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4853, keyInstructions: true)
!4851 = !DISubroutineType(types: !4852)
!4852 = !{null, !659, !659, !659, !374, !374, !374, !374, !374, !374, !13, !27, !15}
!4853 = !{!4854, !4855, !4856, !4857, !4858, !4859, !4860, !4861, !4862, !4863, !4864, !4865}
!4854 = !DILocalVariable(name: "a", arg: 1, scope: !4850, file: !6, line: 1980, type: !659)
!4855 = !DILocalVariable(name: "b", arg: 2, scope: !4850, file: !6, line: 1980, type: !659)
!4856 = !DILocalVariable(name: "c", arg: 3, scope: !4850, file: !6, line: 1980, type: !659)
!4857 = !DILocalVariable(name: "ca", arg: 4, scope: !4850, file: !6, line: 1980, type: !374)
!4858 = !DILocalVariable(name: "cb", arg: 5, scope: !4850, file: !6, line: 1980, type: !374)
!4859 = !DILocalVariable(name: "cc", arg: 6, scope: !4850, file: !6, line: 1980, type: !374)
!4860 = !DILocalVariable(name: "ua", arg: 7, scope: !4850, file: !6, line: 1980, type: !374)
!4861 = !DILocalVariable(name: "ub", arg: 8, scope: !4850, file: !6, line: 1980, type: !374)
!4862 = !DILocalVariable(name: "uc", arg: 9, scope: !4850, file: !6, line: 1980, type: !374)
!4863 = !DILocalVariable(name: "z", arg: 10, scope: !4850, file: !6, line: 1980, type: !13)
!4864 = !DILocalVariable(name: "tex", arg: 11, scope: !4850, file: !6, line: 1980, type: !27)
!4865 = !DILocalVariable(name: "opaque", arg: 12, scope: !4850, file: !6, line: 1980, type: !15)
!4866 = !DILocation(line: 0, scope: !4850)
!4867 = !DILocation(line: 1982, column: 43, scope: !4850)
!4868 = !DILocation(line: 1982, column: 59, scope: !4850)
!4869 = !DILocation(line: 1982, column: 63, scope: !4850)
!4870 = !DILocation(line: 1982, column: 2, scope: !4850)
!4871 = !DILocation(line: 1983, column: 1, scope: !4850, atomGroup: 1, atomRank: 1)
!4872 = !DISubprogram(name: "EftMesh_QueueTri", scope: !6, file: !6, line: 1979, type: !4873, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4873 = !DISubroutineType(types: !4874)
!4874 = !{null, !213, !213, !213, !213, !213, !213, !213, !213, !213, !13, !13, !13, !13, !13, !27}
!4875 = !DISubprogram(name: "fopen", scope: !2851, file: !2851, line: 654, type: !4876, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4876 = !DISubroutineType(types: !4877)
!4877 = !{!4878, !4879, !4879}
!4878 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2850, size: 64)
!4879 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !3440)
!4880 = !DISubprogram(name: "fseek", scope: !2851, file: !2851, line: 663, type: !4881, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4881 = !DISubroutineType(types: !4882)
!4882 = !{!15, !4878, !2863, !15}
!4883 = !DISubprogram(name: "ftell", scope: !2851, file: !2851, line: 664, type: !4884, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4884 = !DISubroutineType(types: !4885)
!4885 = !{!2863, !4878}
!4886 = !DISubprogram(name: "rewind", scope: !2851, file: !2851, line: 736, type: !4887, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4887 = !DISubroutineType(types: !4888)
!4888 = !{null, !4878}
!4889 = !DISubprogram(name: "fread", scope: !2851, file: !2851, line: 659, type: !4890, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4890 = !DISubroutineType(types: !4891)
!4891 = !{!214, !4892, !214, !214, !4893}
!4892 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !213)
!4893 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !4878)
!4894 = !DISubprogram(name: "fclose", scope: !2851, file: !2851, line: 633, type: !4895, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4895 = !DISubroutineType(types: !4896)
!4896 = !{!15, !4878}
!4897 = !DISubprogram(name: "IslandBoltsStart", scope: !6, file: !6, line: 1268, type: !226, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4898 = !DISubprogram(name: "Port_FileRoot", scope: !6, file: !6, line: 1281, type: !4899, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4899 = !DISubroutineType(types: !4900)
!4900 = !{!3440}
!4901 = distinct !DISubprogram(name: "snprintf", scope: !2851, file: !2851, line: 894, type: !4902, scopeLine: 895, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !4905, keyInstructions: true)
!4902 = !DISubroutineType(types: !4903)
!4903 = !{!15, !4904, !214, !4879, null}
!4904 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !239)
!4905 = !{!4906, !4907, !4908, !4909, !4910}
!4906 = !DILocalVariable(name: "__stream", arg: 1, scope: !4901, file: !2851, line: 894, type: !4904)
!4907 = !DILocalVariable(name: "__n", arg: 2, scope: !4901, file: !2851, line: 894, type: !214)
!4908 = !DILocalVariable(name: "__format", arg: 3, scope: !4901, file: !2851, line: 894, type: !4879)
!4909 = !DILocalVariable(name: "__retval", scope: !4901, file: !2851, line: 896, type: !15)
!4910 = !DILocalVariable(name: "__local_argv", scope: !4901, file: !2851, line: 897, type: !4911)
!4911 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !6, baseType: !239)
!4912 = distinct !DIAssignID()
!4913 = !DILocation(line: 0, scope: !4901)
!4914 = !DILocation(line: 897, column: 3, scope: !4901)
!4915 = !DILocation(line: 897, column: 35, scope: !4901)
!4916 = !DILocation(line: 898, column: 55, scope: !4901)
!4917 = !DILocation(line: 898, column: 14, scope: !4901, atomGroup: 1, atomRank: 2)
!4918 = !DILocation(line: 899, column: 3, scope: !4901)
!4919 = !DILocation(line: 901, column: 1, scope: !4901)
!4920 = !DILocation(line: 900, column: 3, scope: !4901, atomGroup: 3, atomRank: 1)
!4921 = !DISubprogram(name: "__ms_vsnprintf", scope: !2851, file: !2851, line: 863, type: !4922, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4922 = !DISubroutineType(types: !4923)
!4923 = !{!15, !4904, !214, !4879, !4924}
!4924 = !DIDerivedType(tag: DW_TAG_typedef, name: "va_list", file: !4925, line: 31, baseType: !4926)
!4925 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/vadefs.h", directory: "")
!4926 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !4925, line: 24, baseType: !4911)
!4927 = !DISubprogram(name: "Tex_Upload", scope: !6, file: !6, line: 127, type: !4928, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4928 = !DISubroutineType(types: !4929)
!4929 = !{null, !4930, !13, !13}
!4930 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4931, size: 64)
!4931 = !DIDerivedType(tag: DW_TAG_typedef, name: "EftBTexImg", file: !107, line: 61, baseType: !275)
