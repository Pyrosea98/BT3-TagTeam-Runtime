; ModuleID = '/tmp/bt3/src/battle/hud_c_b.c'
source_filename = "/tmp/bt3/src/battle/hud_c_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.HudComboSlot = type { i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, %struct.Ramp, %struct.Ramp, %struct.Ramp, %struct.Ramp, %struct.Ramp, i16, [2 x i32], float, [160 x i16], i32 }
%struct.Ramp = type { i32, i32, float, float, float, float }

@gHudCombo = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@__const.HudCombo_SetHitDigits.Port_pow = private unnamed_addr constant [7 x i32] [i32 1, i32 10, i32 100, i32 1000, i32 10000, i32 100000, i32 1000000], align 16
@__const.HudCombo_SetHitDigits.uvs = private unnamed_addr constant [10 x [4 x i16]] [[4 x i16] [i16 1, i16 31, i16 0, i16 32], [4 x i16] [i16 33, i16 63, i16 0, i16 32], [4 x i16] [i16 65, i16 95, i16 0, i16 32], [4 x i16] [i16 97, i16 127, i16 0, i16 32], [4 x i16] [i16 1, i16 31, i16 32, i16 64], [4 x i16] [i16 33, i16 63, i16 32, i16 64], [4 x i16] [i16 65, i16 95, i16 32, i16 64], [4 x i16] [i16 97, i16 127, i16 32, i16 64], [4 x i16] [i16 1, i16 31, i16 64, i16 96], [4 x i16] [i16 33, i16 63, i16 64, i16 96]], align 16
@__const.HudCombo_SetDamageDigits.Port_pow = private unnamed_addr constant [10 x i32] [i32 1, i32 10, i32 100, i32 1000, i32 10000, i32 100000, i32 1000000, i32 10000000, i32 100000000, i32 1000000000], align 16
@__const.HudCombo_SetDamageDigits.uvs = private unnamed_addr constant [10 x [4 x i16]] [[4 x i16] [i16 0, i16 32, i16 0, i16 32], [4 x i16] [i16 32, i16 64, i16 0, i16 32], [4 x i16] [i16 64, i16 96, i16 0, i16 32], [4 x i16] [i16 96, i16 128, i16 0, i16 32], [4 x i16] [i16 0, i16 32, i16 32, i16 64], [4 x i16] [i16 32, i16 64, i16 32, i16 64], [4 x i16] [i16 64, i16 96, i16 32, i16 64], [4 x i16] [i16 96, i16 128, i16 32, i16 64], [4 x i16] [i16 0, i16 32, i16 64, i16 96], [4 x i16] [i16 32, i16 64, i16 64, i16 96]], align 16
@.str = private unnamed_addr constant [22 x i8] c"BT3_ESENCIA_INTERFACE\00", align 1, !dbg !21
@sEsenciaComboPart = internal unnamed_addr global i32 -1, align 4, !dbg !77
@sTechniqueName = internal global [2 x [160 x i16]] zeroinitializer, align 16, !dbg !28
@sComboPart = internal global [4 x %struct.HudComboSlot] zeroinitializer, align 16, !dbg !34

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_UpdateRoot(ptr noundef %0) #0 !dbg !206 {
    #dbg_value(ptr %0, !211, !DIExpression(), !212)
  %2 = tail call ptr @Battle_GetWork() #5, !dbg !213
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 6640, !dbg !215
  %4 = load i64, ptr %3, align 8, !dbg !215
  %5 = and i64 %4, 256, !dbg !216
  %6 = icmp eq i64 %5, 0, !dbg !217
  %7 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !218
  br i1 %6, label %8, label %17, !dbg !220

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !221
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !221
  %11 = icmp eq i32 %10, 0, !dbg !222
  br i1 %11, label %12, label %17, !dbg !223

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 344, !dbg !224
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !226
  %15 = tail call i32 @Ramp_Step(ptr noundef %14) #5, !dbg !227
  %16 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !218
  br label %17, !dbg !228

17:                                               ; preds = %12, %8, %1
  %18 = phi ptr addrspace(271) [ %16, %12 ], [ %7, %8 ], [ %7, %1 ], !dbg !218
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !229
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !229
  %21 = tail call i32 @Port_HudSwap() #5, !dbg !230
  %22 = icmp eq i32 %20, %21, !dbg !231
  %23 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !232
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 360, !dbg !232
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !232
  %26 = select i1 %22, float -2.560000e+02, float 2.560000e+02
  %27 = fmul float %25, %26, !dbg !232
  %28 = fptosi float %27 to i32, !dbg !232
  tail call void @HudNode_SetPos(ptr noundef %0, i32 noundef %28, i32 noundef 0) #5, !dbg !232
  ret void, !dbg !233
}

; Function Attrs: noimplicitfloat
declare !dbg !234 dso_local ptr @Battle_GetWork() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !386 dso_local i32 @Ramp_Step(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !390 dso_local i32 @Port_HudSwap() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !393 dso_local void @HudNode_SetPos(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_UpdateMessage(ptr noundef %0) #0 !dbg !396 {
  %2 = alloca [2 x float], align 4, !DIAssignID !406
    #dbg_assign(i1 poison, !399, !DIExpression(), !406, ptr %2, !DIExpression(), !407)
    #dbg_value(ptr %0, !398, !DIExpression(), !407)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !408
  %3 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !409
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !410
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !411
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !411
  %7 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %6, !dbg !409
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !412
    #dbg_value(i32 %8, !400, !DIExpression(), !407)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 104, !dbg !413
  %10 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %9, i32 %6, !dbg !414
    #dbg_value(ptr addrspace(271) %10, !401, !DIExpression(), !407)
    #dbg_value(ptr %2, !415, !DIExpression(), !422)
    #dbg_value(i32 8, !421, !DIExpression(), !422)
  %11 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 8) #5, !dbg !424
  %12 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !425
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !426
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !426
    #dbg_value(ptr addrspace(271) %14, !403, !DIExpression(), !407)
  %15 = icmp ult i32 %8, 5, !dbg !427
  br i1 %15, label %16, label %21, !dbg !427

16:                                               ; preds = %1
  %17 = add nuw nsw i32 %8, 3, !dbg !427
  %18 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !428
  %19 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !428
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !428
  call void @HudSprite_InitTex(ptr noundef %18, ptr noundef %20, i32 noundef %17, i32 noundef 0) #5, !dbg !428
  br label %21, !dbg !430

21:                                               ; preds = %1, %16
  %22 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !430
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 18, !dbg !431
  %24 = load i16, ptr addrspace(271) %23, align 2, !dbg !431
  %25 = sext i16 %24 to i32, !dbg !432
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !433
  %27 = load i16, ptr addrspace(271) %26, align 4, !dbg !433
  %28 = sext i16 %27 to i32, !dbg !434
  %29 = sub nsw i32 %25, %28, !dbg !435
  %30 = sitofp i32 %29 to float, !dbg !436
  %31 = fneg float %30, !dbg !437
    #dbg_value(float %31, !404, !DIExpression(), !407)
  call void @HudSprite_Show(ptr noundef %22, i32 noundef 1) #5, !dbg !438
  %32 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !439
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 16, !dbg !440
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 12, !dbg !441
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !441
  %36 = getelementptr inbounds i32, ptr addrspace(271) %33, i32 %35, !dbg !439
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !442
  switch i32 %37, label %109 [
    i32 0, label %38
    i32 1, label %47
    i32 2, label %69
    i32 3, label %87
  ], !dbg !443

38:                                               ; preds = %21
  %39 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !444
  call void @Ramp_Start(ptr noundef %39, float noundef 0x3FB9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !446
  %40 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !447
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 16, !dbg !448
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 12, !dbg !449
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !449
  %44 = getelementptr inbounds i32, ptr addrspace(271) %41, i32 %43, !dbg !447
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !450
  %46 = add nsw i32 %45, 1, !dbg !451
  store i32 %46, ptr addrspace(271) %44, align 4, !dbg !452
  br label %47, !dbg !447

47:                                               ; preds = %21, %38
  %48 = call ptr @Battle_GetWork() #5, !dbg !453
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 6640, !dbg !455
  %50 = load i64, ptr %49, align 8, !dbg !455
  %51 = and i64 %50, 256, !dbg !456
  %52 = icmp eq i64 %51, 0, !dbg !457
  br i1 %52, label %53, label %65, !dbg !458

53:                                               ; preds = %47
  %54 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !459
  %55 = call i32 @Ramp_Step(ptr noundef %54) #5, !dbg !461
    #dbg_value(i32 %55, !405, !DIExpression(), !407)
  %56 = icmp eq i32 %55, 0, !dbg !462
    #dbg_value(i32 poison, !405, !DIExpression(), !407)
  br i1 %56, label %65, label %57, !dbg !464

57:                                               ; preds = %53
  call void @Ramp_Start(ptr noundef %54, float noundef 0x3FF3333320000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !465
  %58 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !467
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 16, !dbg !468
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 12, !dbg !469
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !469
  %62 = getelementptr inbounds i32, ptr addrspace(271) %59, i32 %61, !dbg !467
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !470
  %64 = add nsw i32 %63, 1, !dbg !471
  store i32 %64, ptr addrspace(271) %62, align 4, !dbg !472
  store float 0.000000e+00, ptr %2, align 4, !dbg !473, !DIAssignID !474
    #dbg_assign(float 0.000000e+00, !399, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !474, ptr %2, !DIExpression(), !407)
  br label %110, !dbg !475

65:                                               ; preds = %47, %53
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !476
  %67 = load float, ptr addrspace(271) %66, align 4, !dbg !476
  %68 = fmul float %67, %31, !dbg !478
  store float %68, ptr %2, align 4, !dbg !479, !DIAssignID !480
    #dbg_assign(float %68, !399, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !480, ptr %2, !DIExpression(), !407)
  br label %110

69:                                               ; preds = %21
  %70 = call ptr @Battle_GetWork() #5, !dbg !481
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 6640, !dbg !483
  %72 = load i64, ptr %71, align 8, !dbg !483
  %73 = and i64 %72, 256, !dbg !484
  %74 = icmp eq i64 %73, 0, !dbg !485
  br i1 %74, label %75, label %110, !dbg !486

75:                                               ; preds = %69
  %76 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !487
  %77 = call i32 @Ramp_Step(ptr noundef %76) #5, !dbg !489
    #dbg_value(i32 %77, !405, !DIExpression(), !407)
  %78 = icmp eq i32 %77, 0, !dbg !490
    #dbg_value(i32 poison, !405, !DIExpression(), !407)
  br i1 %78, label %110, label %79, !dbg !492

79:                                               ; preds = %75
  call void @Ramp_Start(ptr noundef %76, float noundef 0x3FB9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !493
  %80 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !495
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 16, !dbg !496
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 12, !dbg !497
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !497
  %84 = getelementptr inbounds i32, ptr addrspace(271) %81, i32 %83, !dbg !495
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !498
  %86 = add nsw i32 %85, 1, !dbg !499
  store i32 %86, ptr addrspace(271) %84, align 4, !dbg !500
  br label %110, !dbg !501

87:                                               ; preds = %21
  %88 = call ptr @Battle_GetWork() #5, !dbg !502
  %89 = getelementptr inbounds nuw i8, ptr %88, i64 6640, !dbg !504
  %90 = load i64, ptr %89, align 8, !dbg !504
  %91 = and i64 %90, 256, !dbg !505
  %92 = icmp eq i64 %91, 0, !dbg !506
  br i1 %92, label %93, label %105, !dbg !507

93:                                               ; preds = %87
  %94 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !508
  %95 = call i32 @Ramp_Step(ptr noundef %94) #5, !dbg !510
    #dbg_value(i32 %95, !405, !DIExpression(), !407)
  %96 = icmp eq i32 %95, 0, !dbg !511
    #dbg_value(i32 poison, !405, !DIExpression(), !407)
  br i1 %96, label %105, label %97, !dbg !513

97:                                               ; preds = %93
  call void @HudSprite_Show(ptr noundef %22, i32 noundef 0) #5, !dbg !514
  %98 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !516
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !517
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 12, !dbg !518
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !518
  %102 = getelementptr inbounds i32, ptr addrspace(271) %99, i32 %101, !dbg !516
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !519
  %104 = add nsw i32 %103, 1, !dbg !520
  store i32 %104, ptr addrspace(271) %102, align 4, !dbg !521
  br label %110, !dbg !522

105:                                              ; preds = %87, %93
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !523
  %107 = load float, ptr addrspace(271) %106, align 4, !dbg !523
  %108 = fmul float %107, %31, !dbg !525
  store float %108, ptr %2, align 4, !dbg !526, !DIAssignID !527
    #dbg_assign(float %108, !399, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !527, ptr %2, !DIExpression(), !407)
  br label %110

109:                                              ; preds = %21
  call void @HudSprite_Show(ptr noundef %22, i32 noundef 0) #5, !dbg !528
  br label %135, !dbg !529

110:                                              ; preds = %69, %97, %105, %75, %79, %57, %65
  %111 = load float, ptr %2, align 4, !dbg !530
  %112 = fadd float %111, 5.000000e+00, !dbg !531
  store float %112, ptr %2, align 4, !dbg !532, !DIAssignID !533
    #dbg_assign(float %112, !399, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !533, ptr %2, !DIExpression(), !407)
  %113 = icmp eq i32 %8, 4, !dbg !534
  br i1 %113, label %114, label %118, !dbg !536

114:                                              ; preds = %110
  %115 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !537
  %116 = load float, ptr %115, align 4, !dbg !539
  %117 = fadd float %116, 3.100000e+02, !dbg !540
  store float %117, ptr %115, align 4, !dbg !541, !DIAssignID !542
    #dbg_assign(float %117, !399, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !542, ptr %115, !DIExpression(), !407)
  br label %118, !dbg !543

118:                                              ; preds = %114, %110
  %119 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !544
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 12, !dbg !546
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !546
  %122 = call i32 @Port_HudSwap() #5, !dbg !547
  %123 = icmp eq i32 %121, %122, !dbg !548
  %124 = load float, ptr %2, align 4, !dbg !549
  %125 = fptosi float %124 to i32, !dbg !549
  br i1 %123, label %126, label %130, !dbg !550

126:                                              ; preds = %118
  %127 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !551
  %128 = load float, ptr %127, align 4, !dbg !551
  %129 = fptosi float %128 to i32, !dbg !551
  call void @HudNode_SetOfs(ptr noundef %0, i32 noundef %125, i32 noundef %129) #5, !dbg !553
  br label %135, !dbg !554

130:                                              ; preds = %118
  %131 = sub nsw i32 372, %125, !dbg !555
  %132 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !557
  %133 = load float, ptr %132, align 4, !dbg !557
  %134 = fptosi float %133 to i32, !dbg !557
  call void @HudNode_SetOfs(ptr noundef %0, i32 noundef %131, i32 noundef %134) #5, !dbg !558
  br label %135

135:                                              ; preds = %126, %130, %109
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !559
  ret void, !dbg !560
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !561 dso_local void @HudSprite_InitTex(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !566 dso_local void @HudSprite_Show(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !569 dso_local void @Ramp_Start(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !572 dso_local void @HudNode_SetOfs(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_UpdateText(ptr noundef %0) #0 !dbg !573 {
  %2 = alloca [2 x float], align 4, !DIAssignID !582
    #dbg_assign(i1 poison, !576, !DIExpression(), !582, ptr %2, !DIExpression(), !583)
    #dbg_value(ptr %0, !575, !DIExpression(), !583)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !584
    #dbg_value(i32 128, !577, !DIExpression(), !583)
  %3 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !585
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 152, !dbg !586
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !587
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !587
  %7 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %4, i32 %6, !dbg !588
    #dbg_value(ptr addrspace(271) %7, !578, !DIExpression(), !583)
    #dbg_value(ptr %2, !415, !DIExpression(), !589)
    #dbg_value(i32 8, !421, !DIExpression(), !589)
  %8 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 8) #5, !dbg !591
  %9 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !592
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !593
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !593
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 28, !dbg !594
    #dbg_value(ptr addrspace(271) %12, !579, !DIExpression(), !583)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 46, !dbg !595
  %14 = load i16, ptr addrspace(271) %13, align 2, !dbg !595
  %15 = sext i16 %14 to i32, !dbg !596
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 44, !dbg !597
  %17 = load i16, ptr addrspace(271) %16, align 4, !dbg !597
  %18 = sext i16 %17 to i32, !dbg !598
  %19 = sub nsw i32 %15, %18, !dbg !599
  %20 = sitofp i32 %19 to float, !dbg !600
  %21 = fneg float %20, !dbg !601
    #dbg_value(float %21, !580, !DIExpression(), !583)
  %22 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !602
  call void @HudSprite_Show(ptr noundef %22, i32 noundef 1) #5, !dbg !603
  %23 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !604
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 40, !dbg !605
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 12, !dbg !606
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !606
  %27 = getelementptr inbounds i32, ptr addrspace(271) %24, i32 %26, !dbg !604
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !607
  switch i32 %28, label %104 [
    i32 0, label %29
    i32 1, label %38
    i32 2, label %62
    i32 3, label %80
  ], !dbg !608

29:                                               ; preds = %1
  %30 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !609
  call void @Ramp_Start(ptr noundef %30, float noundef 0x3FB9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !611
  %31 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !612
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 40, !dbg !613
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 12, !dbg !614
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !614
  %35 = getelementptr inbounds i32, ptr addrspace(271) %32, i32 %34, !dbg !612
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !615
  %37 = add nsw i32 %36, 1, !dbg !616
  store i32 %37, ptr addrspace(271) %35, align 4, !dbg !617
  br label %38, !dbg !612

38:                                               ; preds = %1, %29
  %39 = call ptr @Battle_GetWork() #5, !dbg !618
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 6640, !dbg !620
  %41 = load i64, ptr %40, align 8, !dbg !620
  %42 = and i64 %41, 256, !dbg !621
  %43 = icmp eq i64 %42, 0, !dbg !622
  br i1 %43, label %44, label %56, !dbg !623

44:                                               ; preds = %38
  %45 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !624
  %46 = call i32 @Ramp_Step(ptr noundef %45) #5, !dbg !626
    #dbg_value(i32 %46, !581, !DIExpression(), !583)
  %47 = icmp eq i32 %46, 0, !dbg !627
    #dbg_value(i32 poison, !581, !DIExpression(), !583)
  br i1 %47, label %56, label %48, !dbg !629

48:                                               ; preds = %44
  call void @Ramp_Start(ptr noundef %45, float noundef 0x3FF3333320000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !630
    #dbg_value(i32 128, !577, !DIExpression(), !583)
  %49 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !632
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 40, !dbg !633
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 12, !dbg !634
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !634
  %53 = getelementptr inbounds i32, ptr addrspace(271) %50, i32 %52, !dbg !632
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !635
  %55 = add nsw i32 %54, 1, !dbg !636
  store i32 %55, ptr addrspace(271) %53, align 4, !dbg !637
  store float 0.000000e+00, ptr %2, align 4, !dbg !638, !DIAssignID !639
    #dbg_assign(float 0.000000e+00, !576, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !639, ptr %2, !DIExpression(), !583)
  br label %105, !dbg !640

56:                                               ; preds = %38, %44
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !641
  %58 = load float, ptr addrspace(271) %57, align 4, !dbg !641
  %59 = fmul float %58, %21, !dbg !643
  store float %59, ptr %2, align 4, !dbg !644, !DIAssignID !645
    #dbg_assign(float %59, !576, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !645, ptr %2, !DIExpression(), !583)
  %60 = fmul float %58, 1.280000e+02, !dbg !646
  %61 = fptoui float %60 to i8, !dbg !647
    #dbg_value(i8 %61, !577, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !583)
  br label %105

62:                                               ; preds = %1
  %63 = call ptr @Battle_GetWork() #5, !dbg !648
  %64 = getelementptr inbounds nuw i8, ptr %63, i64 6640, !dbg !650
  %65 = load i64, ptr %64, align 8, !dbg !650
  %66 = and i64 %65, 256, !dbg !651
  %67 = icmp eq i64 %66, 0, !dbg !652
  br i1 %67, label %68, label %105, !dbg !653

68:                                               ; preds = %62
  %69 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !654
  %70 = call i32 @Ramp_Step(ptr noundef %69) #5, !dbg !656
    #dbg_value(i32 %70, !581, !DIExpression(), !583)
  %71 = icmp eq i32 %70, 0, !dbg !657
    #dbg_value(i32 poison, !581, !DIExpression(), !583)
  br i1 %71, label %105, label %72, !dbg !659

72:                                               ; preds = %68
  call void @Ramp_Start(ptr noundef %69, float noundef 0x3FB9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !660
  %73 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !662
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 40, !dbg !663
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 12, !dbg !664
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !664
  %77 = getelementptr inbounds i32, ptr addrspace(271) %74, i32 %76, !dbg !662
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !665
  %79 = add nsw i32 %78, 1, !dbg !666
  store i32 %79, ptr addrspace(271) %77, align 4, !dbg !667
  br label %105, !dbg !668

80:                                               ; preds = %1
  %81 = call ptr @Battle_GetWork() #5, !dbg !669
  %82 = getelementptr inbounds nuw i8, ptr %81, i64 6640, !dbg !671
  %83 = load i64, ptr %82, align 8, !dbg !671
  %84 = and i64 %83, 256, !dbg !672
  %85 = icmp eq i64 %84, 0, !dbg !673
  br i1 %85, label %86, label %98, !dbg !674

86:                                               ; preds = %80
  %87 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !675
  %88 = call i32 @Ramp_Step(ptr noundef %87) #5, !dbg !677
    #dbg_value(i32 %88, !581, !DIExpression(), !583)
  %89 = icmp eq i32 %88, 0, !dbg !678
    #dbg_value(i32 poison, !581, !DIExpression(), !583)
  br i1 %89, label %98, label %90, !dbg !680

90:                                               ; preds = %86
  call void @HudSprite_Show(ptr noundef %22, i32 noundef 0) #5, !dbg !681
    #dbg_value(i32 0, !577, !DIExpression(), !583)
  %91 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !683
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 40, !dbg !684
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 12, !dbg !685
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !685
  %95 = getelementptr inbounds i32, ptr addrspace(271) %92, i32 %94, !dbg !683
  %96 = load i32, ptr addrspace(271) %95, align 4, !dbg !686
  %97 = add nsw i32 %96, 1, !dbg !687
  store i32 %97, ptr addrspace(271) %95, align 4, !dbg !688
  br label %105, !dbg !689

98:                                               ; preds = %80, %86
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !690
  %100 = load float, ptr addrspace(271) %99, align 4, !dbg !690
  %101 = fmul float %100, %21, !dbg !692
  store float %101, ptr %2, align 4, !dbg !693, !DIAssignID !694
    #dbg_assign(float %101, !576, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !694, ptr %2, !DIExpression(), !583)
  %102 = fmul float %100, 1.280000e+02, !dbg !695
  %103 = fptoui float %102 to i8, !dbg !696
    #dbg_value(i8 %103, !577, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !583)
  br label %105

104:                                              ; preds = %1
  call void @HudSprite_Show(ptr noundef %22, i32 noundef 0) #5, !dbg !697
  br label %126, !dbg !698

105:                                              ; preds = %62, %90, %98, %68, %72, %48, %56
  %106 = phi i8 [ -128, %48 ], [ %61, %56 ], [ -128, %72 ], [ -128, %68 ], [ 0, %90 ], [ %103, %98 ], [ -128, %62 ]
  %107 = zext i8 %106 to i32, !dbg !583
    #dbg_value(i32 %107, !577, !DIExpression(), !583)
  call void @HudSprite_SetColor(ptr noundef %22, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %107) #5, !dbg !699
  %108 = load float, ptr %2, align 4, !dbg !700
  %109 = fadd float %108, 1.500000e+01, !dbg !701
  store float %109, ptr %2, align 4, !dbg !702, !DIAssignID !703
    #dbg_assign(float %109, !576, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !703, ptr %2, !DIExpression(), !583)
  %110 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !704
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 12, !dbg !706
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !706
  %113 = call i32 @Port_HudSwap() #5, !dbg !707
  %114 = icmp eq i32 %112, %113, !dbg !708
  %115 = load float, ptr %2, align 4, !dbg !709
  %116 = fptosi float %115 to i32, !dbg !709
  br i1 %114, label %117, label %121, !dbg !710

117:                                              ; preds = %105
  %118 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !711
  %119 = load float, ptr %118, align 4, !dbg !711
  %120 = fptosi float %119 to i32, !dbg !711
  call void @HudNode_SetOfs(ptr noundef %0, i32 noundef %116, i32 noundef %120) #5, !dbg !713
  br label %126, !dbg !714

121:                                              ; preds = %105
  %122 = sub nsw i32 512, %116, !dbg !715
  %123 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !717
  %124 = load float, ptr %123, align 4, !dbg !717
  %125 = fptosi float %124 to i32, !dbg !717
  call void @HudNode_SetOfs(ptr noundef %0, i32 noundef %122, i32 noundef %125) #5, !dbg !718
  br label %126

126:                                              ; preds = %117, %121, %104
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !719
  ret void, !dbg !720
}

; Function Attrs: noimplicitfloat
declare !dbg !721 dso_local void @HudSprite_SetColor(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_SetHitDigits(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !724 {
    #dbg_assign(i1 poison, !727, !DIExpression(), !744, ptr @__const.HudCombo_SetHitDigits.Port_pow, !DIExpression(), !745)
    #dbg_assign(i1 poison, !731, !DIExpression(), !746, ptr @__const.HudCombo_SetHitDigits.uvs, !DIExpression(), !745)
  %2 = alloca [2 x i32], align 4, !DIAssignID !747
    #dbg_assign(i1 poison, !735, !DIExpression(), !747, ptr %2, !DIExpression(), !745)
    #dbg_value(ptr %0, !726, !DIExpression(), !745)
    #dbg_assign(i1 poison, !727, !DIExpression(), !748, ptr @__const.HudCombo_SetHitDigits.Port_pow, !DIExpression(), !745)
    #dbg_assign(i1 poison, !731, !DIExpression(), !749, ptr @__const.HudCombo_SetHitDigits.uvs, !DIExpression(), !745)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !750
    #dbg_value(ptr %2, !415, !DIExpression(), !751)
    #dbg_value(i32 8, !421, !DIExpression(), !751)
  %3 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 8) #5, !dbg !753
  %4 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !754
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !755
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !756
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !756
  %8 = getelementptr inbounds i32, ptr addrspace(271) %5, i32 %7, !dbg !754
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !757
    #dbg_value(i32 %9, !736, !DIExpression(), !745)
  store i32 36, ptr %2, align 4, !dbg !758, !DIAssignID !759
    #dbg_assign(i32 36, !735, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !759, ptr %2, !DIExpression(), !745)
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !760
  store i32 0, ptr %10, align 4, !dbg !761, !DIAssignID !762
    #dbg_assign(i32 0, !735, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !762, ptr %10, !DIExpression(), !745)
    #dbg_value(i32 0, !737, !DIExpression(), !745)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 36
    #dbg_value(i32 0, !737, !DIExpression(), !745)
  br label %19, !dbg !763

12:                                               ; preds = %19
    #dbg_value(i32 5, !737, !DIExpression(), !745)
  %13 = load ptr addrspace(271), ptr %11, align 4, !dbg !764
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 24, !dbg !766
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !767
    #dbg_value(ptr addrspace(271) %15, !738, !DIExpression(), !745)
    #dbg_value(i32 4, !737, !DIExpression(), !745)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !768
  %17 = load i16, ptr addrspace(271) %16, align 4, !dbg !768
  %18 = icmp eq i16 %17, 1, !dbg !770
  br i1 %18, label %55, label %109, !dbg !771

19:                                               ; preds = %1, %19
  %20 = phi i64 [ 0, %1 ], [ %22, %19 ]
    #dbg_value(i64 %20, !737, !DIExpression(), !745)
  %21 = load ptr addrspace(271), ptr %11, align 4, !dbg !772
  %22 = add nuw nsw i64 %20, 1, !dbg !773
  %23 = trunc nuw nsw i64 %22 to i32, !dbg !774
  %24 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %21, i32 %23, !dbg !774
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !775
    #dbg_value(ptr addrspace(271) %25, !738, !DIExpression(), !745)
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !776
  %27 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !777
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !778
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !777
  call void @HudSprite_InitTex(ptr noundef %26, ptr noundef %29, i32 noundef 0, i32 noundef 0) #5, !dbg !779
  call void @HudSprite_SetRect(ptr noundef %26, i32 noundef 1, i32 noundef 30, i32 noundef -32, i32 noundef 0) #5, !dbg !780
  %30 = getelementptr inbounds nuw i32, ptr @__const.HudCombo_SetHitDigits.Port_pow, i64 %22, !dbg !781
  %31 = load i32, ptr %30, align 4, !dbg !781
  %32 = urem i32 %9, %31, !dbg !782
  %33 = getelementptr inbounds nuw i32, ptr @__const.HudCombo_SetHitDigits.Port_pow, i64 %20, !dbg !783
  %34 = load i32, ptr %33, align 4, !dbg !783
  %35 = udiv i32 %32, %34, !dbg !784
    #dbg_value(i32 %35, !739, !DIExpression(), !745)
  call void @HudSprite_Show(ptr noundef %26, i32 noundef 1) #5, !dbg !785
    #dbg_value(i32 -22, !740, !DIExpression(), !786)
  %36 = load i32, ptr %2, align 4, !dbg !787
  %37 = trunc i64 %20 to i32, !dbg !788
  %38 = mul i32 %37, -22, !dbg !788
  %39 = add nsw i32 %36, %38, !dbg !788
  %40 = load i32, ptr %10, align 4, !dbg !789
  call void @HudSprite_Move(ptr noundef %26, i32 noundef %39, i32 noundef %40) #5, !dbg !790
  %41 = zext i32 %35 to i64, !dbg !791
  %42 = getelementptr inbounds nuw [4 x i16], ptr @__const.HudCombo_SetHitDigits.uvs, i64 %41, !dbg !791
  %43 = load i16, ptr %42, align 8, !dbg !791
  %44 = zext i16 %43 to i32, !dbg !791
  %45 = getelementptr inbounds nuw i8, ptr %42, i64 2, !dbg !792
  %46 = load i16, ptr %45, align 2, !dbg !792
  %47 = zext i16 %46 to i32, !dbg !792
  %48 = getelementptr inbounds nuw i8, ptr %42, i64 4, !dbg !793
  %49 = load i16, ptr %48, align 4, !dbg !793
  %50 = zext i16 %49 to i32, !dbg !793
  %51 = getelementptr inbounds nuw i8, ptr %42, i64 6, !dbg !794
  %52 = load i16, ptr %51, align 2, !dbg !794
  %53 = zext i16 %52 to i32, !dbg !794
  call void @HudSprite_SetUv(ptr noundef %26, i32 noundef %44, i32 noundef %47, i32 noundef %50, i32 noundef %53) #5, !dbg !795
    #dbg_value(i64 %22, !737, !DIExpression(), !745)
  %54 = icmp eq i64 %22, 6, !dbg !796
  br i1 %54, label %12, label %19, !dbg !797, !llvm.loop !798

55:                                               ; preds = %12
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 20, !dbg !801
  %57 = load i16, ptr addrspace(271) %56, align 4, !dbg !801
  %58 = icmp eq i16 %57, 0, !dbg !802
  br i1 %58, label %59, label %109, !dbg !803

59:                                               ; preds = %55
  %60 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !804
  call void @HudSprite_Show(ptr noundef %60, i32 noundef 0) #5, !dbg !805
    #dbg_value(i32 4, !737, !DIExpression(), !745)
  %61 = load ptr addrspace(271), ptr %11, align 4, !dbg !764
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 20, !dbg !766
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !806
    #dbg_value(ptr addrspace(271) %63, !738, !DIExpression(), !745)
    #dbg_value(i32 3, !737, !DIExpression(), !745)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 16, !dbg !768
  %65 = load i16, ptr addrspace(271) %64, align 4, !dbg !768
  %66 = icmp eq i16 %65, 1, !dbg !807
  br i1 %66, label %67, label %109, !dbg !808

67:                                               ; preds = %59
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 20, !dbg !801
  %69 = load i16, ptr addrspace(271) %68, align 4, !dbg !801
  %70 = icmp eq i16 %69, 0, !dbg !809
  br i1 %70, label %71, label %109, !dbg !810

71:                                               ; preds = %67
  %72 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !804
  call void @HudSprite_Show(ptr noundef %72, i32 noundef 0) #5, !dbg !805
    #dbg_value(i32 3, !737, !DIExpression(), !745)
  %73 = load ptr addrspace(271), ptr %11, align 4, !dbg !764
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 16, !dbg !766
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !811
    #dbg_value(ptr addrspace(271) %75, !738, !DIExpression(), !745)
    #dbg_value(i32 2, !737, !DIExpression(), !745)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 16, !dbg !768
  %77 = load i16, ptr addrspace(271) %76, align 4, !dbg !768
  %78 = icmp eq i16 %77, 1, !dbg !812
  br i1 %78, label %79, label %109, !dbg !813

79:                                               ; preds = %71
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 20, !dbg !801
  %81 = load i16, ptr addrspace(271) %80, align 4, !dbg !801
  %82 = icmp eq i16 %81, 0, !dbg !814
  br i1 %82, label %83, label %109, !dbg !815

83:                                               ; preds = %79
  %84 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !804
  call void @HudSprite_Show(ptr noundef %84, i32 noundef 0) #5, !dbg !805
    #dbg_value(i32 2, !737, !DIExpression(), !745)
  %85 = load ptr addrspace(271), ptr %11, align 4, !dbg !764
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 12, !dbg !766
  %87 = load ptr addrspace(271), ptr addrspace(271) %86, align 4, !dbg !816
    #dbg_value(ptr addrspace(271) %87, !738, !DIExpression(), !745)
    #dbg_value(i32 1, !737, !DIExpression(), !745)
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 16, !dbg !768
  %89 = load i16, ptr addrspace(271) %88, align 4, !dbg !768
  %90 = icmp eq i16 %89, 1, !dbg !817
  br i1 %90, label %91, label %109, !dbg !818

91:                                               ; preds = %83
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 20, !dbg !801
  %93 = load i16, ptr addrspace(271) %92, align 4, !dbg !801
  %94 = icmp eq i16 %93, 0, !dbg !819
  br i1 %94, label %95, label %109, !dbg !820

95:                                               ; preds = %91
  %96 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !804
  call void @HudSprite_Show(ptr noundef %96, i32 noundef 0) #5, !dbg !805
    #dbg_value(i32 1, !737, !DIExpression(), !745)
  %97 = load ptr addrspace(271), ptr %11, align 4, !dbg !764
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 8, !dbg !766
  %99 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !821
    #dbg_value(ptr addrspace(271) %99, !738, !DIExpression(), !745)
    #dbg_value(i32 0, !737, !DIExpression(), !745)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 16, !dbg !768
  %101 = load i16, ptr addrspace(271) %100, align 4, !dbg !768
  %102 = icmp eq i16 %101, 1, !dbg !822
  br i1 %102, label %103, label %109, !dbg !823

103:                                              ; preds = %95
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 20, !dbg !801
  %105 = load i16, ptr addrspace(271) %104, align 4, !dbg !801
  %106 = icmp eq i16 %105, 0, !dbg !824
  br i1 %106, label %107, label %109, !dbg !825

107:                                              ; preds = %103
  %108 = addrspacecast ptr addrspace(271) %99 to ptr, !dbg !804
  call void @HudSprite_Show(ptr noundef %108, i32 noundef 0) #5, !dbg !805
  br label %109, !dbg !826

109:                                              ; preds = %107, %103, %95, %91, %83, %79, %71, %67, %59, %12, %55
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !827
  ret void, !dbg !828
}

; Function Attrs: noimplicitfloat
declare !dbg !829 dso_local void @HudSprite_SetRect(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !830 dso_local void @HudSprite_Move(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !833 dso_local void @HudSprite_SetUv(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_SetDamageDigits(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !834 {
  %2 = alloca [2 x i32], align 4, !DIAssignID !854
    #dbg_assign(i1 poison, !842, !DIExpression(), !854, ptr %2, !DIExpression(), !855)
    #dbg_value(ptr %0, !836, !DIExpression(), !855)
  %3 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !856
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 296, !dbg !857
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !858
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !858
  %7 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %4, i32 %6, !dbg !859
    #dbg_value(ptr addrspace(271) %7, !837, !DIExpression(), !855)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !860
    #dbg_value(ptr %2, !415, !DIExpression(), !861)
    #dbg_value(i32 8, !421, !DIExpression(), !861)
  %8 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 8) #5, !dbg !863
  %9 = call ptr @Battle_GetWork() #5, !dbg !864
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 6640, !dbg !866
  %11 = load i64, ptr %10, align 8, !dbg !866
  %12 = and i64 %11, 256, !dbg !867
  %13 = icmp eq i64 %12, 0, !dbg !868
  br i1 %13, label %14, label %17, !dbg !869

14:                                               ; preds = %1
  %15 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !870
  %16 = call i32 @Ramp_Step(ptr noundef %15) #5, !dbg !872
  br label %17, !dbg !873

17:                                               ; preds = %14, %1
  %18 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !874
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 56, !dbg !876
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 12, !dbg !877
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !877
  %22 = getelementptr inbounds i32, ptr addrspace(271) %19, i32 %21, !dbg !874
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !874
  %24 = icmp slt i32 %23, 2, !dbg !878
  br i1 %24, label %41, label %25, !dbg !879

25:                                               ; preds = %17
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !880
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !880
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !881
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !881
  %30 = fcmp oeq float %27, %29, !dbg !882
  br i1 %30, label %41, label %31, !dbg !883

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 64, !dbg !884
  %33 = getelementptr inbounds i32, ptr addrspace(271) %32, i32 %21, !dbg !886
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !887
    #dbg_value(i32 %34, !843, !DIExpression(), !855)
  %35 = uitofp i32 %34 to float, !dbg !888
  %36 = sub nsw i32 %23, %34, !dbg !889
  %37 = sitofp i32 %36 to float, !dbg !890
  %38 = fmul float %27, %37, !dbg !891
  %39 = fadd float %38, %35, !dbg !892
  %40 = fptoui float %39 to i32, !dbg !893
    #dbg_value(i32 %40, !843, !DIExpression(), !855)
  br label %41

41:                                               ; preds = %17, %25, %31
  %42 = phi i32 [ %40, %31 ], [ %23, %25 ], [ %23, %17 ], !dbg !894
    #dbg_value(i32 %42, !843, !DIExpression(), !855)
  %43 = call i32 @llvm.umin.i32(i32 %42, i32 2147483647), !dbg !895
    #dbg_value(i32 %43, !843, !DIExpression(), !855)
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !897
  %45 = load ptr addrspace(271), ptr %44, align 4, !dbg !897
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !898
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !898
  call void @HudSprite_SetRect(ptr noundef %47, i32 noundef 0, i32 noundef 128, i32 noundef 0, i32 noundef 32) #5, !dbg !899
  %48 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !900
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 56, !dbg !901
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 12, !dbg !902
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !902
  %52 = getelementptr inbounds i32, ptr addrspace(271) %49, i32 %51, !dbg !900
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !900
    #dbg_value(i32 %53, !903, !DIExpression(), !911)
    #dbg_value(i32 5, !908, !DIExpression(), !911)
    #dbg_value(i32 12, !909, !DIExpression(), !911)
    #dbg_value(i32 1, !910, !DIExpression(), !911)
  %54 = icmp ugt i32 %53, 9, !dbg !913
  br i1 %54, label %55, label %66, !dbg !914

55:                                               ; preds = %41, %55
  %56 = phi i32 [ %59, %55 ], [ 1, %41 ]
  %57 = phi i32 [ %58, %55 ], [ %53, %41 ]
    #dbg_value(i32 %56, !910, !DIExpression(), !911)
    #dbg_value(i32 %57, !903, !DIExpression(), !911)
  %58 = udiv i32 %57, 10, !dbg !915
    #dbg_value(i32 %58, !903, !DIExpression(), !911)
  %59 = add i32 %56, 1, !dbg !917
    #dbg_value(i32 %59, !910, !DIExpression(), !911)
  %60 = icmp ugt i32 %57, 99, !dbg !918
  br i1 %60, label %55, label %61, !dbg !919, !llvm.loop !920

61:                                               ; preds = %55
  %62 = icmp ugt i32 %56, 4, !dbg !923
  %63 = mul i32 %56, -12, !dbg !924
  %64 = add i32 %63, 48, !dbg !924
  %65 = select i1 %62, i32 %64, i32 0, !dbg !925
  br label %66, !dbg !925

66:                                               ; preds = %61, %41
  %67 = phi i32 [ 0, %41 ], [ %65, %61 ], !dbg !924
    #dbg_value(i32 %67, !847, !DIExpression(), !926)
  %68 = load ptr addrspace(271), ptr %44, align 4, !dbg !927
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !928
    #dbg_value(ptr addrspace(271) %69, !849, !DIExpression(), !926)
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !929
  call void @HudSprite_Move(ptr noundef %70, i32 noundef %67, i32 noundef 0) #5, !dbg !930
  store i32 96, ptr %2, align 4, !dbg !931, !DIAssignID !932
    #dbg_assign(i32 96, !842, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !932, ptr %2, !DIExpression(), !855)
  %71 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !933
  store i32 0, ptr %71, align 4, !dbg !934, !DIAssignID !935
    #dbg_assign(i32 0, !842, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !935, ptr %71, !DIExpression(), !855)
    #dbg_value(i32 0, !844, !DIExpression(), !855)
  %72 = add nsw i32 %43, -100
  %73 = icmp ult i32 %72, 99899
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20
  br label %76, !dbg !936

76:                                               ; preds = %66, %115
  %77 = phi i64 [ 0, %66 ], [ %79, %115 ]
    #dbg_value(i64 %77, !844, !DIExpression(), !855)
  %78 = load ptr addrspace(271), ptr %44, align 4, !dbg !937
  %79 = add nuw nsw i64 %77, 1, !dbg !938
  %80 = trunc nuw nsw i64 %79 to i32, !dbg !939
  %81 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %78, i32 %80, !dbg !939
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !940
    #dbg_value(ptr addrspace(271) %82, !845, !DIExpression(), !855)
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !941
  %84 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !942
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !943
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !942
  call void @HudSprite_InitTex(ptr noundef %83, ptr noundef %86, i32 noundef 1, i32 noundef 0) #5, !dbg !944
  call void @HudSprite_SetRect(ptr noundef %83, i32 noundef 1, i32 noundef 31, i32 noundef 1, i32 noundef 31) #5, !dbg !945
  %87 = getelementptr inbounds nuw i32, ptr @__const.HudCombo_SetDamageDigits.Port_pow, i64 %77, !dbg !946
  %88 = load i32, ptr %87, align 4, !dbg !946
  %89 = udiv i32 %43, %88, !dbg !947
  %90 = urem i32 %89, 10, !dbg !948
    #dbg_value(i32 %90, !846, !DIExpression(), !855)
  %91 = call ptr @Battle_GetWork() #5, !dbg !949
  %92 = getelementptr inbounds nuw i8, ptr %91, i64 6640, !dbg !951
  %93 = load i64, ptr %92, align 8, !dbg !951
  %94 = and i64 %93, 256, !dbg !952
  %95 = or i64 %77, %94, !dbg !953
  %96 = icmp eq i64 %95, 0, !dbg !953
  %97 = select i1 %96, i1 %73, i1 false, !dbg !953
  br i1 %97, label %98, label %115, !dbg !953

98:                                               ; preds = %76
  %99 = load float, ptr addrspace(271) %74, align 4, !dbg !954
  %100 = load float, ptr addrspace(271) %75, align 4, !dbg !955
  %101 = fcmp une float %99, %100, !dbg !956
  br i1 %101, label %102, label %115, !dbg !957

102:                                              ; preds = %98, %102
  %103 = call i32 @Rand_IntRange(i32 noundef 0, i32 noundef 9) #5, !dbg !958
    #dbg_value(i32 %103, !846, !DIExpression(), !855)
  %104 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !961
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 368, !dbg !962
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 12, !dbg !963
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !963
  %108 = getelementptr inbounds i16, ptr addrspace(271) %105, i32 %107, !dbg !961
  %109 = load i16, ptr addrspace(271) %108, align 2, !dbg !961
  %110 = zext i16 %109 to i32, !dbg !961
  %111 = icmp eq i32 %103, %110, !dbg !964
  br i1 %111, label %102, label %112, !dbg !965, !llvm.loop !966

112:                                              ; preds = %102
  %113 = getelementptr inbounds i16, ptr addrspace(271) %105, i32 %107
  %114 = trunc i32 %103 to i16, !dbg !969
  store i16 %114, ptr addrspace(271) %113, align 2, !dbg !970
  br label %115, !dbg !971

115:                                              ; preds = %112, %98, %76
  %116 = phi i32 [ %103, %112 ], [ %90, %98 ], [ %90, %76 ], !dbg !972
    #dbg_value(i32 %116, !846, !DIExpression(), !855)
  call void @HudSprite_Show(ptr noundef %83, i32 noundef 1) #5, !dbg !973
    #dbg_value(i32 -12, !850, !DIExpression(), !974)
  %117 = load i32, ptr %2, align 4, !dbg !975
  %118 = trunc i64 %77 to i32, !dbg !976
  %119 = mul i32 %118, -12, !dbg !976
  %120 = add nsw i32 %117, %119, !dbg !976
  %121 = load i32, ptr %71, align 4, !dbg !977
  call void @HudSprite_Move(ptr noundef %83, i32 noundef %120, i32 noundef %121) #5, !dbg !978
  %122 = zext i32 %116 to i64, !dbg !979
  %123 = getelementptr inbounds nuw [4 x i16], ptr @__const.HudCombo_SetDamageDigits.uvs, i64 %122, !dbg !979
  %124 = load i16, ptr %123, align 8, !dbg !979
  %125 = zext i16 %124 to i32, !dbg !979
  %126 = add nuw nsw i32 %125, 1, !dbg !980
  %127 = getelementptr inbounds nuw i8, ptr %123, i64 2, !dbg !981
  %128 = load i16, ptr %127, align 2, !dbg !981
  %129 = zext i16 %128 to i32, !dbg !981
  %130 = add nsw i32 %129, -1, !dbg !982
  %131 = getelementptr inbounds nuw i8, ptr %123, i64 4, !dbg !983
  %132 = load i16, ptr %131, align 4, !dbg !983
  %133 = zext i16 %132 to i32, !dbg !983
  %134 = add nuw nsw i32 %133, 1, !dbg !984
  %135 = getelementptr inbounds nuw i8, ptr %123, i64 6, !dbg !985
  %136 = load i16, ptr %135, align 2, !dbg !985
  %137 = zext i16 %136 to i32, !dbg !985
  %138 = add nsw i32 %137, -1, !dbg !986
  call void @HudSprite_SetUv(ptr noundef %83, i32 noundef %126, i32 noundef %130, i32 noundef %134, i32 noundef %138) #5, !dbg !987
    #dbg_value(i64 %79, !844, !DIExpression(), !855)
  %139 = icmp eq i64 %79, 10, !dbg !988
  br i1 %139, label %140, label %76, !dbg !989, !llvm.loop !990

140:                                              ; preds = %115
    #dbg_value(i32 9, !844, !DIExpression(), !855)
  %141 = load ptr addrspace(271), ptr %44, align 4, !dbg !993
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 40, !dbg !995
  %143 = load ptr addrspace(271), ptr addrspace(271) %142, align 4, !dbg !996
    #dbg_value(ptr addrspace(271) %143, !845, !DIExpression(), !855)
    #dbg_value(i32 8, !844, !DIExpression(), !855)
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 16, !dbg !997
  %145 = load i16, ptr addrspace(271) %144, align 4, !dbg !997
  %146 = icmp eq i16 %145, 1, !dbg !999
  br i1 %146, label %147, label %249, !dbg !1000

147:                                              ; preds = %140
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 20, !dbg !1001
  %149 = load i16, ptr addrspace(271) %148, align 4, !dbg !1001
  %150 = icmp eq i16 %149, 1, !dbg !1002
  br i1 %150, label %151, label %249, !dbg !1003

151:                                              ; preds = %147
  %152 = addrspacecast ptr addrspace(271) %143 to ptr, !dbg !1004
  call void @HudSprite_Show(ptr noundef %152, i32 noundef 0) #5, !dbg !1005
    #dbg_value(i32 8, !844, !DIExpression(), !855)
  %153 = load ptr addrspace(271), ptr %44, align 4, !dbg !993
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 36, !dbg !995
  %155 = load ptr addrspace(271), ptr addrspace(271) %154, align 4, !dbg !1006
    #dbg_value(ptr addrspace(271) %155, !845, !DIExpression(), !855)
    #dbg_value(i32 7, !844, !DIExpression(), !855)
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 16, !dbg !997
  %157 = load i16, ptr addrspace(271) %156, align 4, !dbg !997
  %158 = icmp eq i16 %157, 1, !dbg !1007
  br i1 %158, label %159, label %249, !dbg !1008

159:                                              ; preds = %151
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 20, !dbg !1001
  %161 = load i16, ptr addrspace(271) %160, align 4, !dbg !1001
  %162 = icmp eq i16 %161, 1, !dbg !1009
  br i1 %162, label %163, label %249, !dbg !1010

163:                                              ; preds = %159
  %164 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !1004
  call void @HudSprite_Show(ptr noundef %164, i32 noundef 0) #5, !dbg !1005
    #dbg_value(i32 7, !844, !DIExpression(), !855)
  %165 = load ptr addrspace(271), ptr %44, align 4, !dbg !993
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 32, !dbg !995
  %167 = load ptr addrspace(271), ptr addrspace(271) %166, align 4, !dbg !1011
    #dbg_value(ptr addrspace(271) %167, !845, !DIExpression(), !855)
    #dbg_value(i32 6, !844, !DIExpression(), !855)
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 16, !dbg !997
  %169 = load i16, ptr addrspace(271) %168, align 4, !dbg !997
  %170 = icmp eq i16 %169, 1, !dbg !1012
  br i1 %170, label %171, label %249, !dbg !1013

171:                                              ; preds = %163
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %167, i32 20, !dbg !1001
  %173 = load i16, ptr addrspace(271) %172, align 4, !dbg !1001
  %174 = icmp eq i16 %173, 1, !dbg !1014
  br i1 %174, label %175, label %249, !dbg !1015

175:                                              ; preds = %171
  %176 = addrspacecast ptr addrspace(271) %167 to ptr, !dbg !1004
  call void @HudSprite_Show(ptr noundef %176, i32 noundef 0) #5, !dbg !1005
    #dbg_value(i32 6, !844, !DIExpression(), !855)
  %177 = load ptr addrspace(271), ptr %44, align 4, !dbg !993
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 28, !dbg !995
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !1016
    #dbg_value(ptr addrspace(271) %179, !845, !DIExpression(), !855)
    #dbg_value(i32 5, !844, !DIExpression(), !855)
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 16, !dbg !997
  %181 = load i16, ptr addrspace(271) %180, align 4, !dbg !997
  %182 = icmp eq i16 %181, 1, !dbg !1017
  br i1 %182, label %183, label %249, !dbg !1018

183:                                              ; preds = %175
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 20, !dbg !1001
  %185 = load i16, ptr addrspace(271) %184, align 4, !dbg !1001
  %186 = icmp eq i16 %185, 1, !dbg !1019
  br i1 %186, label %187, label %249, !dbg !1020

187:                                              ; preds = %183
  %188 = addrspacecast ptr addrspace(271) %179 to ptr, !dbg !1004
  call void @HudSprite_Show(ptr noundef %188, i32 noundef 0) #5, !dbg !1005
    #dbg_value(i32 5, !844, !DIExpression(), !855)
  %189 = load ptr addrspace(271), ptr %44, align 4, !dbg !993
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %189, i32 24, !dbg !995
  %191 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !1021
    #dbg_value(ptr addrspace(271) %191, !845, !DIExpression(), !855)
    #dbg_value(i32 4, !844, !DIExpression(), !855)
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 16, !dbg !997
  %193 = load i16, ptr addrspace(271) %192, align 4, !dbg !997
  %194 = icmp eq i16 %193, 1, !dbg !1022
  br i1 %194, label %195, label %249, !dbg !1023

195:                                              ; preds = %187
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 20, !dbg !1001
  %197 = load i16, ptr addrspace(271) %196, align 4, !dbg !1001
  %198 = icmp eq i16 %197, 1, !dbg !1024
  br i1 %198, label %199, label %249, !dbg !1025

199:                                              ; preds = %195
  %200 = addrspacecast ptr addrspace(271) %191 to ptr, !dbg !1004
  call void @HudSprite_Show(ptr noundef %200, i32 noundef 0) #5, !dbg !1005
    #dbg_value(i32 4, !844, !DIExpression(), !855)
  %201 = load ptr addrspace(271), ptr %44, align 4, !dbg !993
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 20, !dbg !995
  %203 = load ptr addrspace(271), ptr addrspace(271) %202, align 4, !dbg !1026
    #dbg_value(ptr addrspace(271) %203, !845, !DIExpression(), !855)
    #dbg_value(i32 3, !844, !DIExpression(), !855)
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 16, !dbg !997
  %205 = load i16, ptr addrspace(271) %204, align 4, !dbg !997
  %206 = icmp eq i16 %205, 1, !dbg !1027
  br i1 %206, label %207, label %249, !dbg !1028

207:                                              ; preds = %199
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 20, !dbg !1001
  %209 = load i16, ptr addrspace(271) %208, align 4, !dbg !1001
  %210 = icmp eq i16 %209, 1, !dbg !1029
  br i1 %210, label %211, label %249, !dbg !1030

211:                                              ; preds = %207
  %212 = addrspacecast ptr addrspace(271) %203 to ptr, !dbg !1004
  call void @HudSprite_Show(ptr noundef %212, i32 noundef 0) #5, !dbg !1005
    #dbg_value(i32 3, !844, !DIExpression(), !855)
  %213 = load ptr addrspace(271), ptr %44, align 4, !dbg !993
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 16, !dbg !995
  %215 = load ptr addrspace(271), ptr addrspace(271) %214, align 4, !dbg !1031
    #dbg_value(ptr addrspace(271) %215, !845, !DIExpression(), !855)
    #dbg_value(i32 2, !844, !DIExpression(), !855)
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 16, !dbg !997
  %217 = load i16, ptr addrspace(271) %216, align 4, !dbg !997
  %218 = icmp eq i16 %217, 1, !dbg !1032
  br i1 %218, label %219, label %249, !dbg !1033

219:                                              ; preds = %211
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 20, !dbg !1001
  %221 = load i16, ptr addrspace(271) %220, align 4, !dbg !1001
  %222 = icmp eq i16 %221, 1, !dbg !1034
  br i1 %222, label %223, label %249, !dbg !1035

223:                                              ; preds = %219
  %224 = addrspacecast ptr addrspace(271) %215 to ptr, !dbg !1004
  call void @HudSprite_Show(ptr noundef %224, i32 noundef 0) #5, !dbg !1005
    #dbg_value(i32 2, !844, !DIExpression(), !855)
  %225 = load ptr addrspace(271), ptr %44, align 4, !dbg !993
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 12, !dbg !995
  %227 = load ptr addrspace(271), ptr addrspace(271) %226, align 4, !dbg !1036
    #dbg_value(ptr addrspace(271) %227, !845, !DIExpression(), !855)
    #dbg_value(i32 1, !844, !DIExpression(), !855)
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 16, !dbg !997
  %229 = load i16, ptr addrspace(271) %228, align 4, !dbg !997
  %230 = icmp eq i16 %229, 1, !dbg !1037
  br i1 %230, label %231, label %249, !dbg !1038

231:                                              ; preds = %223
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 20, !dbg !1001
  %233 = load i16, ptr addrspace(271) %232, align 4, !dbg !1001
  %234 = icmp eq i16 %233, 1, !dbg !1039
  br i1 %234, label %235, label %249, !dbg !1040

235:                                              ; preds = %231
  %236 = addrspacecast ptr addrspace(271) %227 to ptr, !dbg !1004
  call void @HudSprite_Show(ptr noundef %236, i32 noundef 0) #5, !dbg !1005
    #dbg_value(i32 1, !844, !DIExpression(), !855)
  %237 = load ptr addrspace(271), ptr %44, align 4, !dbg !993
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 8, !dbg !995
  %239 = load ptr addrspace(271), ptr addrspace(271) %238, align 4, !dbg !1041
    #dbg_value(ptr addrspace(271) %239, !845, !DIExpression(), !855)
    #dbg_value(i32 0, !844, !DIExpression(), !855)
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 16, !dbg !997
  %241 = load i16, ptr addrspace(271) %240, align 4, !dbg !997
  %242 = icmp eq i16 %241, 1, !dbg !1042
  br i1 %242, label %243, label %249, !dbg !1043

243:                                              ; preds = %235
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 20, !dbg !1001
  %245 = load i16, ptr addrspace(271) %244, align 4, !dbg !1001
  %246 = icmp eq i16 %245, 1, !dbg !1044
  br i1 %246, label %247, label %249, !dbg !1045

247:                                              ; preds = %243
  %248 = addrspacecast ptr addrspace(271) %239 to ptr, !dbg !1004
  call void @HudSprite_Show(ptr noundef %248, i32 noundef 0) #5, !dbg !1005
  br label %249, !dbg !1046

249:                                              ; preds = %247, %243, %235, %231, %223, %219, %211, %207, %199, %195, %187, %183, %175, %171, %163, %159, %151, %140, %147
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1047
  ret void, !dbg !1048
}

; Function Attrs: noimplicitfloat
declare !dbg !1049 dso_local i32 @Rand_IntRange(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_UpdateDamage(ptr noundef %0) #0 !dbg !1053 {
  %2 = alloca [2 x float], align 4, !DIAssignID !1067
    #dbg_assign(i1 poison, !1056, !DIExpression(), !1067, ptr %2, !DIExpression(), !1068)
    #dbg_value(ptr %0, !1055, !DIExpression(), !1068)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1069
  %3 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1070
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 200, !dbg !1071
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1072
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1072
  %7 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %4, i32 %6, !dbg !1073
    #dbg_value(ptr addrspace(271) %7, !1057, !DIExpression(), !1068)
    #dbg_value(ptr %2, !415, !DIExpression(), !1074)
    #dbg_value(i32 8, !421, !DIExpression(), !1074)
  %8 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 8) #5, !dbg !1076
  %9 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1077
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !1078
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1078
    #dbg_value(ptr addrspace(271) %11, !1058, !DIExpression(DW_OP_plus_uconst, 56, DW_OP_stack_value), !1068)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 74, !dbg !1079
  %13 = load i16, ptr addrspace(271) %12, align 2, !dbg !1079
  %14 = sext i16 %13 to i32, !dbg !1080
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 72, !dbg !1081
  %16 = load i16, ptr addrspace(271) %15, align 4, !dbg !1081
  %17 = sext i16 %16 to i32, !dbg !1082
  %18 = sub nsw i32 %14, %17, !dbg !1083
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 56, !dbg !1084
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1085
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1085
  %22 = getelementptr inbounds i32, ptr addrspace(271) %19, i32 %21, !dbg !1086
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1086
    #dbg_value(i32 %23, !903, !DIExpression(), !1087)
    #dbg_value(i32 5, !908, !DIExpression(), !1087)
    #dbg_value(i32 12, !909, !DIExpression(), !1087)
    #dbg_value(i32 1, !910, !DIExpression(), !1087)
  %24 = icmp ugt i32 %23, 9, !dbg !1089
  br i1 %24, label %25, label %36, !dbg !1090

25:                                               ; preds = %1, %25
  %26 = phi i32 [ %29, %25 ], [ 1, %1 ]
  %27 = phi i32 [ %28, %25 ], [ %23, %1 ]
    #dbg_value(i32 %26, !910, !DIExpression(), !1087)
    #dbg_value(i32 %27, !903, !DIExpression(), !1087)
  %28 = udiv i32 %27, 10, !dbg !1091
    #dbg_value(i32 %28, !903, !DIExpression(), !1087)
  %29 = add i32 %26, 1, !dbg !1092
    #dbg_value(i32 %29, !910, !DIExpression(), !1087)
  %30 = icmp ugt i32 %27, 99, !dbg !1093
  br i1 %30, label %25, label %31, !dbg !1094, !llvm.loop !1095

31:                                               ; preds = %25
  %32 = icmp ugt i32 %26, 4, !dbg !1098
  %33 = mul i32 %26, 12, !dbg !1099
  %34 = add i32 %33, -48, !dbg !1099
  %35 = select i1 %32, i32 %34, i32 0, !dbg !1100
  br label %36, !dbg !1100

36:                                               ; preds = %31, %1
  %37 = phi i32 [ 0, %1 ], [ %35, %31 ], !dbg !1099
  %38 = add nsw i32 %18, %37, !dbg !1101
  %39 = sitofp i32 %38 to float, !dbg !1102
  %40 = fneg float %39, !dbg !1103
    #dbg_value(float %40, !1059, !DIExpression(), !1068)
  call void @HudCombo_SetDamageDigits(ptr noundef %0) #7, !dbg !1104
  call void @HudNode_Show(ptr noundef %0, i32 noundef 1) #5, !dbg !1105
  %41 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1106
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 24, !dbg !1107
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 12, !dbg !1108
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1108
  %45 = getelementptr inbounds i32, ptr addrspace(271) %42, i32 %44, !dbg !1106
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !1109
  switch i32 %46, label %154 [
    i32 0, label %47
    i32 1, label %56
    i32 4, label %76
    i32 5, label %85
    i32 7, label %114
    i32 8, label %123
    i32 10, label %143
  ], !dbg !1110

47:                                               ; preds = %36
  call void @HudNode_Show(ptr noundef %0, i32 noundef 1) #5, !dbg !1111
  %48 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1113
  call void @Ramp_Start(ptr noundef %48, float noundef 0x3FB9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !1114
  %49 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1115
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 24, !dbg !1116
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 12, !dbg !1117
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1117
  %53 = getelementptr inbounds i32, ptr addrspace(271) %50, i32 %52, !dbg !1115
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !1118
  %55 = add nsw i32 %54, 1, !dbg !1119
  store i32 %55, ptr addrspace(271) %53, align 4, !dbg !1120
  br label %56, !dbg !1115

56:                                               ; preds = %36, %47
  %57 = call ptr @Battle_GetWork() #5, !dbg !1121
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 6640, !dbg !1123
  %59 = load i64, ptr %58, align 8, !dbg !1123
  %60 = and i64 %59, 256, !dbg !1124
  %61 = icmp eq i64 %60, 0, !dbg !1125
  br i1 %61, label %62, label %72, !dbg !1126

62:                                               ; preds = %56
  %63 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1127
  %64 = call i32 @Ramp_Step(ptr noundef %63) #5, !dbg !1129
    #dbg_value(i32 %64, !1060, !DIExpression(), !1068)
  %65 = icmp eq i32 %64, 0, !dbg !1130
    #dbg_value(i32 poison, !1060, !DIExpression(), !1068)
  br i1 %65, label %72, label %66, !dbg !1132

66:                                               ; preds = %62
  %67 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1133
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 24, !dbg !1135
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 12, !dbg !1136
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1136
  %71 = getelementptr inbounds i32, ptr addrspace(271) %68, i32 %70, !dbg !1133
  store i32 3, ptr addrspace(271) %71, align 4, !dbg !1137
  store float 0.000000e+00, ptr %2, align 4, !dbg !1138, !DIAssignID !1139
    #dbg_assign(float 0.000000e+00, !1056, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1139, ptr %2, !DIExpression(), !1068)
  br label %154, !dbg !1140

72:                                               ; preds = %56, %62
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1141
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !1141
  %75 = fmul float %74, %40, !dbg !1143
  store float %75, ptr %2, align 4, !dbg !1144, !DIAssignID !1145
    #dbg_assign(float %75, !1056, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1145, ptr %2, !DIExpression(), !1068)
  br label %154

76:                                               ; preds = %36
  %77 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1146
  call void @Ramp_Start(ptr noundef %77, float noundef 0x3FB9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !1147
  %78 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1148
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 24, !dbg !1149
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 12, !dbg !1150
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !1150
  %82 = getelementptr inbounds i32, ptr addrspace(271) %79, i32 %81, !dbg !1148
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !1151
  %84 = add nsw i32 %83, 1, !dbg !1152
  store i32 %84, ptr addrspace(271) %82, align 4, !dbg !1153
  br label %85, !dbg !1148

85:                                               ; preds = %36, %76
  %86 = call ptr @Battle_GetWork() #5, !dbg !1154
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 6640, !dbg !1156
  %88 = load i64, ptr %87, align 8, !dbg !1156
  %89 = and i64 %88, 256, !dbg !1157
  %90 = icmp eq i64 %89, 0, !dbg !1158
  br i1 %90, label %91, label %108, !dbg !1159

91:                                               ; preds = %85
  %92 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1160
  %93 = call i32 @Ramp_Step(ptr noundef %92) #5, !dbg !1162
    #dbg_value(i32 %93, !1060, !DIExpression(), !1068)
  %94 = icmp eq i32 %93, 0, !dbg !1163
    #dbg_value(i32 poison, !1060, !DIExpression(), !1068)
  br i1 %94, label %108, label %95, !dbg !1165

95:                                               ; preds = %91
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1166
  %97 = load float, ptr addrspace(271) %96, align 4, !dbg !1166
  %98 = fcmp oeq float %97, 1.000000e+00, !dbg !1169
  br i1 %98, label %99, label %100, !dbg !1170

99:                                               ; preds = %95
  call void @Ramp_Start(ptr noundef %92, float noundef 0x3FB9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !1171
  br label %108, !dbg !1173

100:                                              ; preds = %95
  %101 = fcmp oeq float %97, 0.000000e+00, !dbg !1174
  br i1 %101, label %102, label %108, !dbg !1176

102:                                              ; preds = %100
  %103 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1177
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 24, !dbg !1179
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 12, !dbg !1180
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !1180
  %107 = getelementptr inbounds i32, ptr addrspace(271) %104, i32 %106, !dbg !1177
  store i32 3, ptr addrspace(271) %107, align 4, !dbg !1181
  br label %108, !dbg !1182

108:                                              ; preds = %85, %99, %102, %100, %91
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1183
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !1183
  %111 = fmul float %110, 1.000000e+01, !dbg !1184
  %112 = load float, ptr %2, align 4, !dbg !1185
  %113 = fsub float %112, %111, !dbg !1186
  store float %113, ptr %2, align 4, !dbg !1187, !DIAssignID !1188
    #dbg_assign(float %113, !1056, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1188, ptr %2, !DIExpression(), !1068)
  br label %154, !dbg !1189

114:                                              ; preds = %36
  %115 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1190
  call void @Ramp_Start(ptr noundef %115, float noundef 0x3FB9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !1191
  %116 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1192
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 24, !dbg !1193
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 12, !dbg !1194
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !1194
  %120 = getelementptr inbounds i32, ptr addrspace(271) %117, i32 %119, !dbg !1192
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !1195
  %122 = add nsw i32 %121, 1, !dbg !1196
  store i32 %122, ptr addrspace(271) %120, align 4, !dbg !1197
  br label %123, !dbg !1192

123:                                              ; preds = %36, %114
  %124 = call ptr @Battle_GetWork() #5, !dbg !1198
  %125 = getelementptr inbounds nuw i8, ptr %124, i64 6640, !dbg !1200
  %126 = load i64, ptr %125, align 8, !dbg !1200
  %127 = and i64 %126, 256, !dbg !1201
  %128 = icmp eq i64 %127, 0, !dbg !1202
  br i1 %128, label %129, label %139, !dbg !1203

129:                                              ; preds = %123
  %130 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1204
  %131 = call i32 @Ramp_Step(ptr noundef %130) #5, !dbg !1206
    #dbg_value(i32 %131, !1060, !DIExpression(), !1068)
  %132 = icmp eq i32 %131, 0, !dbg !1207
    #dbg_value(i32 poison, !1060, !DIExpression(), !1068)
  br i1 %132, label %139, label %133, !dbg !1209

133:                                              ; preds = %129
  call void @HudNode_Show(ptr noundef %0, i32 noundef 0) #5, !dbg !1210
  %134 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1212
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 24, !dbg !1213
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 12, !dbg !1214
  %137 = load i32, ptr addrspace(271) %136, align 4, !dbg !1214
  %138 = getelementptr inbounds i32, ptr addrspace(271) %135, i32 %137, !dbg !1212
  store i32 10, ptr addrspace(271) %138, align 4, !dbg !1215
  br label %154, !dbg !1216

139:                                              ; preds = %123, %129
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1217
  %141 = load float, ptr addrspace(271) %140, align 4, !dbg !1217
  %142 = fmul float %141, %40, !dbg !1219
  store float %142, ptr %2, align 4, !dbg !1220, !DIAssignID !1221
    #dbg_assign(float %142, !1056, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1221, ptr %2, !DIExpression(), !1068)
  br label %154

143:                                              ; preds = %36
  call void @HudNode_Show(ptr noundef %0, i32 noundef 0) #5, !dbg !1222
  %144 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1223
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 64, !dbg !1224
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 12, !dbg !1225
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !1225
  %148 = getelementptr inbounds i32, ptr addrspace(271) %145, i32 %147, !dbg !1223
  store i32 0, ptr addrspace(271) %148, align 4, !dbg !1226
  %149 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1227
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 56, !dbg !1228
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 12, !dbg !1229
  %152 = load i32, ptr addrspace(271) %151, align 4, !dbg !1229
  %153 = getelementptr inbounds i32, ptr addrspace(271) %150, i32 %152, !dbg !1227
  store i32 0, ptr addrspace(271) %153, align 4, !dbg !1230
  br label %197, !dbg !1231

154:                                              ; preds = %133, %139, %66, %72, %36, %108
  %155 = load float, ptr %2, align 4, !dbg !1232
  %156 = fadd float %155, 5.000000e+00, !dbg !1233
  store float %156, ptr %2, align 4, !dbg !1234, !DIAssignID !1235
    #dbg_assign(float %156, !1056, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1235, ptr %2, !DIExpression(), !1068)
  %157 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1236
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 12, !dbg !1237
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !1237
  %160 = call i32 @Port_HudSwap() #5, !dbg !1238
  %161 = icmp eq i32 %159, %160, !dbg !1239
  br i1 %161, label %162, label %190, !dbg !1240

162:                                              ; preds = %154
  %163 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1241
  %164 = load float, ptr %163, align 4, !dbg !1242
    #dbg_value(float %164, !1061, !DIExpression(), !1243)
  %165 = load float, ptr %2, align 4, !dbg !1244
  %166 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1245
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 56, !dbg !1246
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 12, !dbg !1247
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !1247
  %170 = getelementptr inbounds i32, ptr addrspace(271) %167, i32 %169, !dbg !1245
  %171 = load i32, ptr addrspace(271) %170, align 4, !dbg !1245
    #dbg_value(i32 %171, !903, !DIExpression(), !1248)
    #dbg_value(i32 5, !908, !DIExpression(), !1248)
    #dbg_value(i32 12, !909, !DIExpression(), !1248)
    #dbg_value(i32 1, !910, !DIExpression(), !1248)
  %172 = icmp ugt i32 %171, 9, !dbg !1250
  br i1 %172, label %173, label %185, !dbg !1251

173:                                              ; preds = %162, %173
  %174 = phi i32 [ %177, %173 ], [ 1, %162 ]
  %175 = phi i32 [ %176, %173 ], [ %171, %162 ]
    #dbg_value(i32 %174, !910, !DIExpression(), !1248)
    #dbg_value(i32 %175, !903, !DIExpression(), !1248)
  %176 = udiv i32 %175, 10, !dbg !1252
    #dbg_value(i32 %176, !903, !DIExpression(), !1248)
  %177 = add i32 %174, 1, !dbg !1253
    #dbg_value(i32 %177, !910, !DIExpression(), !1248)
  %178 = icmp ugt i32 %175, 99, !dbg !1254
  br i1 %178, label %173, label %179, !dbg !1255, !llvm.loop !1256

179:                                              ; preds = %173
  %180 = icmp ugt i32 %174, 4, !dbg !1259
  %181 = mul i32 %174, 12, !dbg !1260
  %182 = add i32 %181, -48, !dbg !1260
  %183 = select i1 %180, i32 %182, i32 0, !dbg !1261
  %184 = uitofp nneg i32 %183 to float, !dbg !1262
  br label %185, !dbg !1261

185:                                              ; preds = %179, %162
  %186 = phi float [ 0.000000e+00, %162 ], [ %184, %179 ], !dbg !1260
  %187 = fadd float %165, %186, !dbg !1263
    #dbg_value(float %187, !1065, !DIExpression(), !1243)
    #dbg_value(ptr %0, !1066, !DIExpression(), !1243)
  %188 = fptosi float %187 to i32, !dbg !1264
  %189 = fptosi float %164 to i32, !dbg !1265
  call void @HudNode_SetOfs(ptr noundef %0, i32 noundef %188, i32 noundef %189) #5, !dbg !1266
  br label %197, !dbg !1267

190:                                              ; preds = %154
  %191 = load float, ptr %2, align 4, !dbg !1268
  %192 = fptosi float %191 to i32, !dbg !1270
  %193 = sub nsw i32 372, %192, !dbg !1271
  %194 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1272
  %195 = load float, ptr %194, align 4, !dbg !1272
  %196 = fptosi float %195 to i32, !dbg !1272
  call void @HudNode_SetOfs(ptr noundef %0, i32 noundef %193, i32 noundef %196) #5, !dbg !1273
  br label %197

197:                                              ; preds = %185, %190, %143
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1274
  ret void, !dbg !1275
}

; Function Attrs: noimplicitfloat
declare !dbg !1276 dso_local void @HudNode_Show(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_UpdateHits(ptr noundef %0) #0 !dbg !1279 {
  %2 = alloca [2 x float], align 4, !DIAssignID !1295
    #dbg_assign(i1 poison, !1282, !DIExpression(), !1295, ptr %2, !DIExpression(), !1296)
    #dbg_value(ptr %0, !1281, !DIExpression(), !1296)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1297
    #dbg_value(float 1.000000e+00, !1283, !DIExpression(), !1296)
  %3 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1298
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 248, !dbg !1299
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 12, !dbg !1300
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1300
  %7 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %4, i32 %6, !dbg !1301
    #dbg_value(ptr addrspace(271) %7, !1284, !DIExpression(), !1296)
    #dbg_value(ptr %2, !415, !DIExpression(), !1302)
    #dbg_value(i32 8, !421, !DIExpression(), !1302)
  %8 = call ptr @memset(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 8) #5, !dbg !1304
  %9 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1305
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !1306
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !1306
    #dbg_value(ptr addrspace(271) %11, !1285, !DIExpression(DW_OP_plus_uconst, 224, DW_OP_stack_value), !1296)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 242, !dbg !1307
  %13 = load i16, ptr addrspace(271) %12, align 2, !dbg !1307
  %14 = sext i16 %13 to i32, !dbg !1308
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 240, !dbg !1309
  %16 = load i16, ptr addrspace(271) %15, align 4, !dbg !1309
  %17 = sext i16 %16 to i32, !dbg !1310
  %18 = sub nsw i32 %14, %17, !dbg !1311
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 72, !dbg !1312
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 12, !dbg !1313
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1313
  %22 = getelementptr inbounds i32, ptr addrspace(271) %19, i32 %21, !dbg !1314
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !1314
    #dbg_value(i32 %23, !903, !DIExpression(), !1315)
    #dbg_value(i32 3, !908, !DIExpression(), !1315)
    #dbg_value(i32 22, !909, !DIExpression(), !1315)
    #dbg_value(i32 1, !910, !DIExpression(), !1315)
  %24 = icmp ugt i32 %23, 9, !dbg !1317
  br i1 %24, label %25, label %36, !dbg !1318

25:                                               ; preds = %1, %25
  %26 = phi i32 [ %29, %25 ], [ 1, %1 ]
  %27 = phi i32 [ %28, %25 ], [ %23, %1 ]
    #dbg_value(i32 %26, !910, !DIExpression(), !1315)
    #dbg_value(i32 %27, !903, !DIExpression(), !1315)
  %28 = udiv i32 %27, 10, !dbg !1319
    #dbg_value(i32 %28, !903, !DIExpression(), !1315)
  %29 = add i32 %26, 1, !dbg !1320
    #dbg_value(i32 %29, !910, !DIExpression(), !1315)
  %30 = icmp ugt i32 %27, 99, !dbg !1321
  br i1 %30, label %25, label %31, !dbg !1322, !llvm.loop !1323

31:                                               ; preds = %25
  %32 = icmp ugt i32 %26, 2, !dbg !1326
  %33 = mul i32 %26, 22, !dbg !1327
  %34 = add i32 %33, -44, !dbg !1327
  %35 = select i1 %32, i32 %34, i32 0, !dbg !1328
  br label %36, !dbg !1328

36:                                               ; preds = %31, %1
  %37 = phi i32 [ 0, %1 ], [ %35, %31 ], !dbg !1327
  %38 = add nsw i32 %18, %37, !dbg !1329
  %39 = sitofp i32 %38 to float, !dbg !1330
  %40 = fneg float %39, !dbg !1331
    #dbg_value(float %40, !1286, !DIExpression(), !1296)
  call void @HudCombo_SetHitDigits(ptr noundef %0) #7, !dbg !1332
  call void @HudNode_Show(ptr noundef %0, i32 noundef 1) #5, !dbg !1333
  %41 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1334
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 32, !dbg !1335
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 12, !dbg !1336
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1336
  %45 = getelementptr inbounds i32, ptr addrspace(271) %42, i32 %44, !dbg !1334
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !1337
  switch i32 %46, label %143 [
    i32 0, label %47
    i32 1, label %56
    i32 4, label %76
    i32 5, label %85
    i32 7, label %113
    i32 8, label %122
    i32 10, label %142
  ], !dbg !1338

47:                                               ; preds = %36
  call void @HudNode_Show(ptr noundef %0, i32 noundef 1) #5, !dbg !1339
  %48 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1341
  call void @Ramp_Start(ptr noundef %48, float noundef 0x3FB9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !1342
  %49 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1343
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 32, !dbg !1344
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 12, !dbg !1345
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1345
  %53 = getelementptr inbounds i32, ptr addrspace(271) %50, i32 %52, !dbg !1343
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !1346
  %55 = add nsw i32 %54, 1, !dbg !1347
  store i32 %55, ptr addrspace(271) %53, align 4, !dbg !1348
  br label %56, !dbg !1343

56:                                               ; preds = %36, %47
  %57 = call ptr @Battle_GetWork() #5, !dbg !1349
  %58 = getelementptr inbounds nuw i8, ptr %57, i64 6640, !dbg !1351
  %59 = load i64, ptr %58, align 8, !dbg !1351
  %60 = and i64 %59, 256, !dbg !1352
  %61 = icmp eq i64 %60, 0, !dbg !1353
  br i1 %61, label %62, label %72, !dbg !1354

62:                                               ; preds = %56
  %63 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1355
  %64 = call i32 @Ramp_Step(ptr noundef %63) #5, !dbg !1357
    #dbg_value(i32 %64, !1288, !DIExpression(), !1296)
  %65 = icmp eq i32 %64, 0, !dbg !1358
    #dbg_value(i32 poison, !1288, !DIExpression(), !1296)
  br i1 %65, label %72, label %66, !dbg !1360

66:                                               ; preds = %62
  call void @Ramp_Start(ptr noundef %63, float noundef 0x3FF3333320000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !1361
  %67 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1363
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 32, !dbg !1364
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 12, !dbg !1365
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1365
  %71 = getelementptr inbounds i32, ptr addrspace(271) %68, i32 %70, !dbg !1363
  store i32 3, ptr addrspace(271) %71, align 4, !dbg !1366
  store float 0.000000e+00, ptr %2, align 4, !dbg !1367, !DIAssignID !1368
    #dbg_assign(float 0.000000e+00, !1282, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1368, ptr %2, !DIExpression(), !1296)
  br label %143, !dbg !1369

72:                                               ; preds = %56, %62
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1370
  %74 = load float, ptr addrspace(271) %73, align 4, !dbg !1370
  %75 = fmul float %74, %40, !dbg !1372
  store float %75, ptr %2, align 4, !dbg !1373, !DIAssignID !1374
    #dbg_assign(float %75, !1282, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1374, ptr %2, !DIExpression(), !1296)
  br label %143

76:                                               ; preds = %36
  %77 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1375
  call void @Ramp_Start(ptr noundef %77, float noundef 0x3FB9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !1376
  %78 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1377
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 32, !dbg !1378
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 12, !dbg !1379
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !1379
  %82 = getelementptr inbounds i32, ptr addrspace(271) %79, i32 %81, !dbg !1377
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !1380
  %84 = add nsw i32 %83, 1, !dbg !1381
  store i32 %84, ptr addrspace(271) %82, align 4, !dbg !1382
  br label %85, !dbg !1377

85:                                               ; preds = %36, %76
  %86 = call ptr @Battle_GetWork() #5, !dbg !1383
  %87 = getelementptr inbounds nuw i8, ptr %86, i64 6640, !dbg !1385
  %88 = load i64, ptr %87, align 8, !dbg !1385
  %89 = and i64 %88, 256, !dbg !1386
  %90 = icmp eq i64 %89, 0, !dbg !1387
  br i1 %90, label %91, label %108, !dbg !1388

91:                                               ; preds = %85
  %92 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1389
  %93 = call i32 @Ramp_Step(ptr noundef %92) #5, !dbg !1391
    #dbg_value(i32 %93, !1288, !DIExpression(), !1296)
  %94 = icmp eq i32 %93, 0, !dbg !1392
    #dbg_value(i32 poison, !1288, !DIExpression(), !1296)
  br i1 %94, label %108, label %95, !dbg !1394

95:                                               ; preds = %91
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1395
  %97 = load float, ptr addrspace(271) %96, align 4, !dbg !1395
  %98 = fcmp oeq float %97, 1.000000e+00, !dbg !1398
  br i1 %98, label %99, label %100, !dbg !1399

99:                                               ; preds = %95
  call void @Ramp_Start(ptr noundef %92, float noundef 0x3FB9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !1400
  br label %108, !dbg !1402

100:                                              ; preds = %95
  %101 = fcmp oeq float %97, 0.000000e+00, !dbg !1403
  br i1 %101, label %102, label %108, !dbg !1405

102:                                              ; preds = %100
  %103 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1406
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 32, !dbg !1408
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 12, !dbg !1409
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !1409
  %107 = getelementptr inbounds i32, ptr addrspace(271) %104, i32 %106, !dbg !1406
  store i32 3, ptr addrspace(271) %107, align 4, !dbg !1410
  br label %108, !dbg !1411

108:                                              ; preds = %85, %99, %102, %100, %91
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1412
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !1412
  %111 = fmul float %110, 5.000000e-01, !dbg !1413
  %112 = fadd float %111, 1.000000e+00, !dbg !1414
    #dbg_value(float %112, !1283, !DIExpression(), !1296)
  br label %143, !dbg !1415

113:                                              ; preds = %36
  %114 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1416
  call void @Ramp_Start(ptr noundef %114, float noundef 0x3FB9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !1417
  %115 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1418
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 32, !dbg !1419
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 12, !dbg !1420
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !1420
  %119 = getelementptr inbounds i32, ptr addrspace(271) %116, i32 %118, !dbg !1418
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !1421
  %121 = add nsw i32 %120, 1, !dbg !1422
  store i32 %121, ptr addrspace(271) %119, align 4, !dbg !1423
  br label %122, !dbg !1418

122:                                              ; preds = %36, %113
  %123 = call ptr @Battle_GetWork() #5, !dbg !1424
  %124 = getelementptr inbounds nuw i8, ptr %123, i64 6640, !dbg !1426
  %125 = load i64, ptr %124, align 8, !dbg !1426
  %126 = and i64 %125, 256, !dbg !1427
  %127 = icmp eq i64 %126, 0, !dbg !1428
  br i1 %127, label %128, label %138, !dbg !1429

128:                                              ; preds = %122
  %129 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1430
  %130 = call i32 @Ramp_Step(ptr noundef %129) #5, !dbg !1432
    #dbg_value(i32 %130, !1288, !DIExpression(), !1296)
  %131 = icmp eq i32 %130, 0, !dbg !1433
    #dbg_value(i32 poison, !1288, !DIExpression(), !1296)
  br i1 %131, label %138, label %132, !dbg !1435

132:                                              ; preds = %128
  call void @HudNode_Show(ptr noundef %0, i32 noundef 0) #5, !dbg !1436
  %133 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1438
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 32, !dbg !1439
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 12, !dbg !1440
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !1440
  %137 = getelementptr inbounds i32, ptr addrspace(271) %134, i32 %136, !dbg !1438
  store i32 10, ptr addrspace(271) %137, align 4, !dbg !1441
  br label %143, !dbg !1442

138:                                              ; preds = %122, %128
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !1443
  %140 = load float, ptr addrspace(271) %139, align 4, !dbg !1443
  %141 = fmul float %140, %40, !dbg !1445
  store float %141, ptr %2, align 4, !dbg !1446, !DIAssignID !1447
    #dbg_assign(float %141, !1282, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1447, ptr %2, !DIExpression(), !1296)
  br label %143

142:                                              ; preds = %36
  call void @HudNode_Show(ptr noundef %0, i32 noundef 0) #5, !dbg !1448
  br label %214, !dbg !1449

143:                                              ; preds = %132, %138, %66, %72, %36, %108
  %144 = phi float [ 1.000000e+00, %36 ], [ 1.000000e+00, %66 ], [ 1.000000e+00, %72 ], [ %112, %108 ], [ 1.000000e+00, %132 ], [ 1.000000e+00, %138 ], !dbg !1296
    #dbg_value(float %144, !1283, !DIExpression(), !1296)
  %145 = load float, ptr %2, align 4, !dbg !1450
  %146 = fadd float %145, 5.000000e+00, !dbg !1451
  store float %146, ptr %2, align 4, !dbg !1452, !DIAssignID !1453
    #dbg_assign(float %146, !1282, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1453, ptr %2, !DIExpression(), !1296)
  %147 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1454
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 12, !dbg !1455
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !1455
  %150 = call i32 @Port_HudSwap() #5, !dbg !1456
  %151 = icmp eq i32 %149, %150, !dbg !1457
  br i1 %151, label %152, label %179, !dbg !1458

152:                                              ; preds = %143
  %153 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1459
  %154 = load float, ptr %153, align 4, !dbg !1460
    #dbg_value(float %154, !1289, !DIExpression(), !1461)
  %155 = load float, ptr %2, align 4, !dbg !1462
  %156 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1463
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 72, !dbg !1464
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 12, !dbg !1465
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !1465
  %160 = getelementptr inbounds i32, ptr addrspace(271) %157, i32 %159, !dbg !1463
  %161 = load i32, ptr addrspace(271) %160, align 4, !dbg !1463
    #dbg_value(i32 %161, !903, !DIExpression(), !1466)
    #dbg_value(i32 3, !908, !DIExpression(), !1466)
    #dbg_value(i32 22, !909, !DIExpression(), !1466)
    #dbg_value(i32 1, !910, !DIExpression(), !1466)
  %162 = icmp ugt i32 %161, 9, !dbg !1468
  br i1 %162, label %163, label %175, !dbg !1469

163:                                              ; preds = %152, %163
  %164 = phi i32 [ %167, %163 ], [ 1, %152 ]
  %165 = phi i32 [ %166, %163 ], [ %161, %152 ]
    #dbg_value(i32 %164, !910, !DIExpression(), !1466)
    #dbg_value(i32 %165, !903, !DIExpression(), !1466)
  %166 = udiv i32 %165, 10, !dbg !1470
    #dbg_value(i32 %166, !903, !DIExpression(), !1466)
  %167 = add i32 %164, 1, !dbg !1471
    #dbg_value(i32 %167, !910, !DIExpression(), !1466)
  %168 = icmp ugt i32 %165, 99, !dbg !1472
  br i1 %168, label %163, label %169, !dbg !1473, !llvm.loop !1474

169:                                              ; preds = %163
  %170 = icmp ugt i32 %164, 2, !dbg !1477
  %171 = mul i32 %164, 22, !dbg !1478
  %172 = add i32 %171, -44, !dbg !1478
  %173 = select i1 %170, i32 %172, i32 0, !dbg !1479
  %174 = uitofp nneg i32 %173 to float, !dbg !1480
  br label %175, !dbg !1479

175:                                              ; preds = %169, %152
  %176 = phi float [ 0.000000e+00, %152 ], [ %174, %169 ], !dbg !1478
  %177 = fadd float %155, %176, !dbg !1481
    #dbg_value(float %177, !1293, !DIExpression(), !1461)
    #dbg_value(ptr %0, !1294, !DIExpression(), !1461)
  %178 = fptosi float %177 to i32, !dbg !1482
  br label %185, !dbg !1483

179:                                              ; preds = %143
  %180 = load float, ptr %2, align 4, !dbg !1484
  %181 = fptosi float %180 to i32, !dbg !1486
  %182 = sub nsw i32 372, %181, !dbg !1487
  %183 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !1488
  %184 = load float, ptr %183, align 4, !dbg !1488
  br label %185

185:                                              ; preds = %179, %175
  %186 = phi float [ %184, %179 ], [ %154, %175 ]
  %187 = phi i32 [ %182, %179 ], [ %178, %175 ]
  %188 = fptosi float %186 to i32, !dbg !1489
  call void @HudNode_SetOfs(ptr noundef %0, i32 noundef %187, i32 noundef %188) #5, !dbg !1489
    #dbg_value(i32 0, !1287, !DIExpression(), !1296)
  %189 = getelementptr inbounds nuw i8, ptr %0, i64 36
    #dbg_value(i32 0, !1287, !DIExpression(), !1296)
    #dbg_value(i32 0, !1287, !DIExpression(), !1296)
  %190 = load ptr addrspace(271), ptr %189, align 4, !dbg !1490
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 4, !dbg !1493
  %192 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !1493
  %193 = addrspacecast ptr addrspace(271) %192 to ptr, !dbg !1493
  call void @HudSprite_Scale(ptr noundef %193, float noundef 1.000000e+00, float noundef %144) #5, !dbg !1494
    #dbg_value(i32 1, !1287, !DIExpression(), !1296)
  %194 = load ptr addrspace(271), ptr %189, align 4, !dbg !1490
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 8, !dbg !1493
  %196 = load ptr addrspace(271), ptr addrspace(271) %195, align 4, !dbg !1493
  %197 = addrspacecast ptr addrspace(271) %196 to ptr, !dbg !1493
  call void @HudSprite_Scale(ptr noundef %197, float noundef 1.000000e+00, float noundef %144) #5, !dbg !1494
    #dbg_value(i32 2, !1287, !DIExpression(), !1296)
  %198 = load ptr addrspace(271), ptr %189, align 4, !dbg !1490
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 12, !dbg !1493
  %200 = load ptr addrspace(271), ptr addrspace(271) %199, align 4, !dbg !1493
  %201 = addrspacecast ptr addrspace(271) %200 to ptr, !dbg !1493
  call void @HudSprite_Scale(ptr noundef %201, float noundef 1.000000e+00, float noundef %144) #5, !dbg !1494
    #dbg_value(i32 3, !1287, !DIExpression(), !1296)
  %202 = load ptr addrspace(271), ptr %189, align 4, !dbg !1490
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 16, !dbg !1493
  %204 = load ptr addrspace(271), ptr addrspace(271) %203, align 4, !dbg !1493
  %205 = addrspacecast ptr addrspace(271) %204 to ptr, !dbg !1493
  call void @HudSprite_Scale(ptr noundef %205, float noundef 1.000000e+00, float noundef %144) #5, !dbg !1494
    #dbg_value(i32 4, !1287, !DIExpression(), !1296)
  %206 = load ptr addrspace(271), ptr %189, align 4, !dbg !1490
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 20, !dbg !1493
  %208 = load ptr addrspace(271), ptr addrspace(271) %207, align 4, !dbg !1493
  %209 = addrspacecast ptr addrspace(271) %208 to ptr, !dbg !1493
  call void @HudSprite_Scale(ptr noundef %209, float noundef 1.000000e+00, float noundef %144) #5, !dbg !1494
    #dbg_value(i32 5, !1287, !DIExpression(), !1296)
  %210 = load ptr addrspace(271), ptr %189, align 4, !dbg !1490
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 24, !dbg !1493
  %212 = load ptr addrspace(271), ptr addrspace(271) %211, align 4, !dbg !1493
  %213 = addrspacecast ptr addrspace(271) %212 to ptr, !dbg !1493
  call void @HudSprite_Scale(ptr noundef %213, float noundef 1.000000e+00, float noundef %144) #5, !dbg !1494
    #dbg_value(i32 6, !1287, !DIExpression(), !1296)
  br label %214, !dbg !1495

214:                                              ; preds = %185, %142
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1495
  ret void, !dbg !1496
}

; Function Attrs: noimplicitfloat
declare !dbg !1497 dso_local void @HudSprite_Scale(ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_DrawSprites(ptr noundef readonly captures(address) %0) #0 !dbg !1500 {
    #dbg_value(ptr %0, !1502, !DIExpression(), !1526)
  %2 = tail call ptr @getenv(ptr noundef nonnull @.str) #5, !dbg !1527
  %3 = icmp eq ptr %2, null, !dbg !1528
  br i1 %3, label %96, label %4, !dbg !1529

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1530
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1531
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1531
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 280, !dbg !1530
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1532
  %10 = icmp ne ptr %0, %9, !dbg !1533
    #dbg_value(i1 %10, !1504, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1534)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !1535
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1536
    #dbg_value(i32 %12, !1508, !DIExpression(), !1534)
  %13 = load i32, ptr @sEsenciaComboPart, align 4, !dbg !1537
  %14 = icmp sgt i32 %13, -1, !dbg !1538
  br i1 %14, label %15, label %17, !dbg !1539

15:                                               ; preds = %4
  %16 = add nuw nsw i32 %13, 2, !dbg !1540
  br label %24, !dbg !1537

17:                                               ; preds = %4
  %18 = tail call i32 @Port_HudSwap() #5, !dbg !1541
  %19 = icmp ne i32 %12, %18, !dbg !1542
  %20 = zext i1 %19 to i32, !dbg !1543
  %21 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1544
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1545
  br label %24, !dbg !1537

24:                                               ; preds = %17, %15
  %25 = phi ptr addrspace(271) [ %7, %15 ], [ %23, %17 ], !dbg !1545
  %26 = phi ptr addrspace(271) [ %5, %15 ], [ %21, %17 ], !dbg !1544
  %27 = phi i32 [ %16, %15 ], [ %20, %17 ], !dbg !1546
    #dbg_value(i32 %27, !1509, !DIExpression(), !1534)
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 112, !dbg !1544
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1547
  %30 = icmp eq ptr %0, %29, !dbg !1548
  br i1 %30, label %31, label %54, !dbg !1549

31:                                               ; preds = %24
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 48, !dbg !1550
  %33 = getelementptr inbounds i32, ptr addrspace(271) %32, i32 %12, !dbg !1551
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1551
  switch i32 %34, label %54 [
    i32 3, label %35
    i32 0, label %35
    i32 4, label %35
  ], !dbg !1552

35:                                               ; preds = %31, %31, %31
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !1553
  %37 = getelementptr inbounds i32, ptr addrspace(271) %36, i32 %12, !dbg !1554
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1555
    #dbg_value(i32 %38, !1510, !DIExpression(), !1556)
    #dbg_value(float poison, !1513, !DIExpression(), !1556)
    #dbg_value(i32 poison, !1515, !DIExpression(), !1556)
  %39 = icmp ult i32 %38, 4, !dbg !1557
  br i1 %39, label %40, label %114, !dbg !1557

40:                                               ; preds = %35
  %41 = and i32 %38, 1, !dbg !1559
  %42 = icmp eq i32 %41, 0, !dbg !1559
  %43 = getelementptr %struct.Ramp, ptr addrspace(271) %26, i32 %12, !dbg !1560
  %44 = getelementptr i8, ptr addrspace(271) %43, i32 120, !dbg !1561
  %45 = load float, ptr addrspace(271) %44, align 4, !dbg !1562
    #dbg_value(float %45, !1513, !DIExpression(), !1556)
  %46 = fsub float 1.000000e+00, %45, !dbg !1559
  %47 = fmul float %46, 2.550000e+02, !dbg !1559
  %48 = fptosi float %47 to i32, !dbg !1559
  %49 = select i1 %42, i32 255, i32 %48, !dbg !1559
    #dbg_value(i32 %49, !1515, !DIExpression(), !1556)
  %50 = icmp eq i32 %34, 4, !dbg !1563
  %51 = icmp eq i32 %34, 0, !dbg !1564
  %52 = select i1 %51, i32 2, i32 1, !dbg !1564
  %53 = select i1 %50, i32 3, i32 %52, !dbg !1564
  tail call void @Port_EsenciaCombo(i32 noundef %27, i32 noundef 2, i32 noundef %53, i32 noundef %49, i32 noundef 0) #5, !dbg !1565
  br label %114, !dbg !1565

54:                                               ; preds = %31, %24
  br i1 %10, label %55, label %59, !dbg !1566

55:                                               ; preds = %54
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 224, !dbg !1567
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !1568
  %58 = icmp eq ptr %0, %57, !dbg !1569
  br i1 %58, label %59, label %96, !dbg !1570

59:                                               ; preds = %55, %54
  %60 = phi i32 [ 72, %54 ], [ 56, %55 ]
  %61 = phi i32 [ 264, %54 ], [ 216, %55 ]
  %62 = phi i32 [ 32, %54 ], [ 24, %55 ]
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 %62, !dbg !1571
  %64 = getelementptr inbounds i32, ptr addrspace(271) %63, i32 %12, !dbg !1572
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1572
    #dbg_value(i32 %65, !1516, !DIExpression(), !1573)
  %66 = getelementptr %struct.Ramp, ptr addrspace(271) %26, i32 %12, !dbg !1574
  %67 = getelementptr i8, ptr addrspace(271) %66, i32 %61, !dbg !1574
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !1575
    #dbg_value(float %68, !1519, !DIExpression(), !1573)
  %69 = icmp eq i32 %65, 1, !dbg !1576
  %70 = icmp eq i32 %65, 8
  %71 = or i1 %69, %70, !dbg !1577
  %72 = fsub float 1.000000e+00, %68, !dbg !1577
  %73 = fmul float %72, 2.550000e+02, !dbg !1577
  %74 = fptosi float %73 to i32, !dbg !1577
    #dbg_value(i32 poison, !1520, !DIExpression(), !1573)
  %75 = icmp eq i32 %65, 5, !dbg !1578
  %76 = fmul float %68, 2.550000e+02, !dbg !1579
  %77 = fptosi float %76 to i32, !dbg !1579
  %78 = select i1 %75, i32 %77, i32 0, !dbg !1579
    #dbg_value(i32 %78, !1521, !DIExpression(), !1573)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 %60, !dbg !1580
  %80 = getelementptr inbounds i32, ptr addrspace(271) %79, i32 %12, !dbg !1581
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !1581
    #dbg_value(i32 %81, !1522, !DIExpression(), !1573)
  %82 = icmp sgt i32 %81, 0, !dbg !1582
  %83 = icmp ne i32 %65, 10
  %84 = select i1 %82, i1 %83, i1 false, !dbg !1583
  br i1 %84, label %85, label %114, !dbg !1583

85:                                               ; preds = %59
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 360, !dbg !1584
  %87 = load float, ptr addrspace(271) %86, align 4, !dbg !1584
  %88 = fcmp olt float %87, 0x3FEF0A3D60000000, !dbg !1585
  br i1 %88, label %89, label %114, !dbg !1586

89:                                               ; preds = %85
  %90 = sitofp i32 %74 to float, !dbg !1587
  %91 = select i1 %71, float %90, float 2.550000e+02, !dbg !1577
  %92 = fsub float 1.000000e+00, %87, !dbg !1588
  %93 = fmul float %91, %92, !dbg !1589
  %94 = fptosi float %93 to i32, !dbg !1590
    #dbg_value(i32 %94, !1523, !DIExpression(), !1591)
  %95 = zext i1 %10 to i32, !dbg !1592
  tail call void @Port_EsenciaCombo(i32 noundef %27, i32 noundef %95, i32 noundef %81, i32 noundef %94, i32 noundef %78) #5, !dbg !1593
  br label %114, !dbg !1594

96:                                               ; preds = %55, %1
    #dbg_value(i32 0, !1503, !DIExpression(), !1526)
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %98 = load i32, ptr %97, align 4, !dbg !1595
  %99 = icmp eq i32 %98, 0, !dbg !1597
  br i1 %99, label %114, label %100, !dbg !1598

100:                                              ; preds = %96
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 36
  br label %102, !dbg !1598

102:                                              ; preds = %100, %102
  %103 = phi i32 [ 0, %100 ], [ %111, %102 ]
    #dbg_value(i32 %103, !1503, !DIExpression(), !1526)
  %104 = load ptr addrspace(271), ptr %101, align 4, !dbg !1599
  %105 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %104, i32 %103, !dbg !1601
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !1601
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !1601
  %108 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1602
  %109 = load ptr addrspace(271), ptr addrspace(271) %108, align 4, !dbg !1603
  %110 = addrspacecast ptr addrspace(271) %109 to ptr, !dbg !1602
  tail call void @HudSprite_Draw(ptr noundef %107, ptr noundef %110, i32 noundef 0) #5, !dbg !1604
  %111 = add nuw i32 %103, 1, !dbg !1605
    #dbg_value(i32 %111, !1503, !DIExpression(), !1526)
  %112 = load i32, ptr %97, align 4, !dbg !1595
  %113 = icmp ult i32 %111, %112, !dbg !1606
  br i1 %113, label %102, label %114, !dbg !1607, !llvm.loop !1608

114:                                              ; preds = %102, %96, %59, %35, %40, %89, %85
  ret void, !dbg !1611
}

; Function Attrs: noimplicitfloat
declare !dbg !1612 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1618 dso_local void @Port_EsenciaCombo(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1621 dso_local void @HudSprite_Draw(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_StoreTextPos(ptr noundef readonly captures(none) %0) #0 !dbg !1624 {
  %2 = alloca [4 x [4 x float]], align 16, !DIAssignID !1632
    #dbg_assign(i1 poison, !1627, !DIExpression(), !1632, ptr %2, !DIExpression(), !1633)
    #dbg_value(ptr %0, !1626, !DIExpression(), !1633)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1634
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !1635
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !1635
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !1636
    #dbg_value(ptr addrspace(271) %5, !1630, !DIExpression(), !1633)
    #dbg_value(float poison, !1631, !DIExpression(), !1633)
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1637
  %7 = and i32 %6, 1, !dbg !1639
  %8 = icmp eq i32 %7, 0, !dbg !1640
  br i1 %8, label %15, label %9, !dbg !1641

9:                                                ; preds = %1
  %10 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1642
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 372, !dbg !1644
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !1645
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1645
  %14 = getelementptr inbounds [2 x i32], ptr addrspace(271) %11, i32 %13, !dbg !1642
  store i32 -1, ptr addrspace(271) %14, align 4, !dbg !1646
  br label %37, !dbg !1647

15:                                               ; preds = %1
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 27, !dbg !1648
  %17 = load i8, ptr addrspace(271) %16, align 1, !dbg !1648
  %18 = uitofp i8 %17 to float, !dbg !1649
  %19 = fmul float %18, 7.812500e-03, !dbg !1650
    #dbg_value(float %19, !1631, !DIExpression(), !1633)
  %20 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1651
  call void @Vu0Cur_StoreMtx(ptr addrspace(271) noundef %20) #5, !dbg !1653
  %21 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1654
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 388, !dbg !1655
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !1656
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !1656
  %25 = getelementptr inbounds float, ptr addrspace(271) %22, i32 %24, !dbg !1654
  store float %19, ptr addrspace(271) %25, align 4, !dbg !1657
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !1658
  %27 = load float, ptr %26, align 16, !dbg !1659
  %28 = fptosi float %27 to i32, !dbg !1660
  %29 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1661
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 372, !dbg !1662
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 12, !dbg !1663
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !1663
  %33 = getelementptr inbounds [2 x i32], ptr addrspace(271) %30, i32 %32, !dbg !1661
  store i32 %28, ptr addrspace(271) %33, align 4, !dbg !1664
  %34 = getelementptr inbounds nuw i8, ptr %2, i64 52, !dbg !1665
  %35 = load float, ptr %34, align 4, !dbg !1666
  %36 = fptosi float %35 to i32, !dbg !1667
  br label %37

37:                                               ; preds = %15, %9
  %38 = phi i32 [ %36, %15 ], [ -1, %9 ]
  %39 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1668
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 12, !dbg !1668
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !1668
  %42 = getelementptr [2 x i32], ptr addrspace(271) %39, i32 %41, !dbg !1668
  %43 = getelementptr i8, ptr addrspace(271) %42, i32 376, !dbg !1668
  store i32 %38, ptr addrspace(271) %43, align 4, !dbg !1668
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1669
  ret void, !dbg !1670
}

; Function Attrs: noimplicitfloat
declare !dbg !1671 dso_local void @Vu0Cur_StoreMtx(ptr addrspace(271) noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_SelectSide(i32 noundef %0) local_unnamed_addr #0 !dbg !1676 {
    #dbg_value(i32 %0, !1680, !DIExpression(), !1681)
  %2 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1682
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !1683
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !1684
  %4 = tail call i32 @Port_HudSwap() #5, !dbg !1685
  %5 = icmp eq i32 %0, %4, !dbg !1686
  %6 = select i1 %5, i32 16, i32 17, !dbg !1686
  tail call void @Port_GsMarker(i32 noundef %6) #5, !dbg !1687
  ret void, !dbg !1688
}

; Function Attrs: noimplicitfloat
declare !dbg !1689 dso_local void @Port_GsMarker(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudCombo_SetMessage(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !1690 {
    #dbg_value(i32 %0, !1694, !DIExpression(), !1696)
    #dbg_value(i32 %1, !1695, !DIExpression(), !1696)
  %3 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1697
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !1698
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !1697
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1699
  %6 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1700
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 48, !dbg !1701
  %8 = getelementptr inbounds i32, ptr addrspace(271) %7, i32 %0, !dbg !1700
  store i32 %1, ptr addrspace(271) %8, align 4, !dbg !1702
  ret void, !dbg !1703
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudCombo_SetText(i32 noundef %0, i32 noundef %1) local_unnamed_addr #3 !dbg !1704 {
    #dbg_value(i32 %0, !1706, !DIExpression(), !1708)
    #dbg_value(i32 %1, !1707, !DIExpression(), !1708)
  %3 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1709
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 40, !dbg !1710
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !1709
  store i32 0, ptr addrspace(271) %5, align 4, !dbg !1711
  %6 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1712
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 96, !dbg !1713
  %8 = getelementptr inbounds i32, ptr addrspace(271) %7, i32 %0, !dbg !1712
  store i32 %1, ptr addrspace(271) %8, align 4, !dbg !1714
  ret void, !dbg !1715
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_HudComboSetTechnique(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1716 {
  %4 = alloca ptr addrspace(271), align 4, !DIAssignID !1734
    #dbg_value(i32 %0, !1720, !DIExpression(), !1735)
    #dbg_value(i32 %1, !1721, !DIExpression(), !1735)
    #dbg_value(i32 %2, !1722, !DIExpression(), !1735)
  %5 = tail call ptr @BtlCtrl_GetObj(i32 noundef %1) #5, !dbg !1736
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1737
    #dbg_value(ptr addrspace(271) %6, !1723, !DIExpression(), !1735)
  %7 = sext i32 %0 to i64, !dbg !1738
  %8 = getelementptr inbounds [160 x i16], ptr @sTechniqueName, i64 %7, !dbg !1738
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1739
    #dbg_value(ptr addrspace(271) %9, !1733, !DIExpression(), !1735)
  %10 = icmp eq ptr addrspace(271) %6, null, !dbg !1740
  br i1 %10, label %11, label %12, !dbg !1741

11:                                               ; preds = %3
    #dbg_value(ptr %8, !1742, !DIExpression(), !1755)
    #dbg_value(i32 160, !1750, !DIExpression(), !1755)
    #dbg_value(ptr poison, !1751, !DIExpression(), !1755)
    #dbg_value(i32 %2, !1752, !DIExpression(), !1755)
    #dbg_assign(i1 poison, !1757, !DIExpression(), !1734, ptr %4, !DIExpression(), !1766)
    #dbg_value(ptr poison, !1762, !DIExpression(), !1766)
    #dbg_value(i32 %2, !1763, !DIExpression(), !1766)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1768
    #dbg_value(i32 1, !1764, !DIExpression(), !1766)
    #dbg_value(ptr addrspace(271) null, !1765, !DIExpression(), !1766)
    #dbg_assign(ptr addrspace(271) null, !1757, !DIExpression(), !1769, ptr %4, !DIExpression(), !1766)
  br label %47, !dbg !1770

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 188, !dbg !1772
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !1772
    #dbg_value(ptr %8, !1742, !DIExpression(), !1755)
    #dbg_value(i32 160, !1750, !DIExpression(), !1755)
    #dbg_value(ptr poison, !1751, !DIExpression(), !1755)
    #dbg_value(i32 %2, !1752, !DIExpression(), !1755)
    #dbg_assign(i1 poison, !1757, !DIExpression(), !1734, ptr %4, !DIExpression(), !1766)
    #dbg_value(ptr poison, !1762, !DIExpression(), !1766)
    #dbg_value(i32 %2, !1763, !DIExpression(), !1766)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !1768
    #dbg_value(i32 1, !1764, !DIExpression(), !1766)
    #dbg_value(ptr addrspace(271) null, !1765, !DIExpression(), !1766)
    #dbg_assign(ptr addrspace(271) %14, !1757, !DIExpression(), !1769, ptr %4, !DIExpression(), !1766)
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !1773
  %16 = icmp slt i32 %2, 0
  %17 = or i1 %16, %15, !dbg !1774
  br i1 %17, label %47, label %18, !dbg !1774

18:                                               ; preds = %12
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 2, !dbg !1775
    #dbg_assign(ptr addrspace(271) %19, !1757, !DIExpression(), !1776, ptr %4, !DIExpression(), !1766)
  store ptr addrspace(271) %19, ptr %4, align 4, !dbg !1766, !DIAssignID !1776
  br label %20, !dbg !1777

20:                                               ; preds = %37, %18
  %21 = phi ptr addrspace(271) [ null, %18 ], [ %40, %37 ]
  %22 = phi i32 [ %2, %18 ], [ %38, %37 ]
  %23 = phi ptr addrspace(271) [ %19, %18 ], [ %43, %37 ]
    #dbg_value(ptr addrspace(271) %21, !1765, !DIExpression(), !1766)
    #dbg_value(i32 %22, !1763, !DIExpression(), !1766)
  %24 = load i16, ptr addrspace(271) %23, align 2, !dbg !1778
  %25 = icmp eq i16 %24, 0, !dbg !1779
  br i1 %25, label %44, label %26, !dbg !1780

26:                                               ; preds = %20
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !1781
  store ptr addrspace(271) %27, ptr %4, align 4, !dbg !1783, !DIAssignID !1784
    #dbg_assign(ptr addrspace(271) %27, !1757, !DIExpression(), !1784, ptr %4, !DIExpression(), !1766)
  %28 = call i32 @BtlText_CheckUnlock(ptr noundef nonnull %4) #5, !dbg !1785
  %29 = load ptr addrspace(271), ptr %4, align 4, !dbg !1786
  %30 = load i16, ptr addrspace(271) %29, align 2, !dbg !1787
  switch i16 %30, label %37 [
    i16 42, label %31
    i16 64, label %36
  ], !dbg !1788

31:                                               ; preds = %26
  %32 = icmp slt i32 %22, 1, !dbg !1789
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8
  %34 = select i1 %32, ptr addrspace(271) %33, ptr addrspace(271) %21, !dbg !1792
    #dbg_value(ptr addrspace(271) %34, !1765, !DIExpression(), !1766)
    #dbg_value(i1 %32, !1764, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1766)
  %35 = add nsw i32 %22, -1, !dbg !1793
    #dbg_value(i32 %35, !1763, !DIExpression(), !1766)
  br label %37, !dbg !1794

36:                                               ; preds = %26
    #dbg_value(i32 0, !1764, !DIExpression(), !1766)
  br label %37, !dbg !1795

37:                                               ; preds = %36, %31, %26
  %38 = phi i32 [ %22, %26 ], [ %35, %31 ], [ %22, %36 ]
  %39 = phi i1 [ false, %26 ], [ %32, %31 ], [ true, %36 ], !dbg !1766
  %40 = phi ptr addrspace(271) [ %21, %26 ], [ %34, %31 ], [ %21, %36 ], !dbg !1766
    #dbg_value(ptr addrspace(271) %40, !1765, !DIExpression(), !1766)
    #dbg_value(i32 poison, !1764, !DIExpression(), !1766)
    #dbg_value(i32 %38, !1763, !DIExpression(), !1766)
  %41 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !1796
  %42 = call ptr @BtlText_NextLine(ptr noundef %41) #5, !dbg !1797
  %43 = addrspacecast ptr %42 to ptr addrspace(271), !dbg !1798
    #dbg_assign(ptr addrspace(271) %43, !1757, !DIExpression(), !1776, ptr %4, !DIExpression(), !1766)
  store ptr addrspace(271) %43, ptr %4, align 4, !dbg !1766, !DIAssignID !1776
  br i1 %39, label %44, label %20, !dbg !1799, !llvm.loop !1800

44:                                               ; preds = %37, %20
  %45 = phi ptr addrspace(271) [ %40, %37 ], [ %21, %20 ], !dbg !1803
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !1804
  br label %47, !dbg !1805

47:                                               ; preds = %11, %44, %12
  %48 = phi ptr [ %46, %44 ], [ null, %12 ], [ null, %11 ], !dbg !1766
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !1806
  %49 = addrspacecast ptr %48 to ptr addrspace(271), !dbg !1807
    #dbg_value(ptr addrspace(271) %49, !1753, !DIExpression(), !1755)
    #dbg_value(i32 0, !1754, !DIExpression(), !1755)
  %50 = icmp eq ptr addrspace(271) %49, null, !dbg !1808
  br i1 %50, label %75, label %51, !dbg !1810

51:                                               ; preds = %47, %68
  %52 = phi i64 [ %70, %68 ], [ 0, %47 ]
    #dbg_value(i64 %52, !1754, !DIExpression(), !1755)
  %53 = trunc nuw nsw i64 %52 to i32, !dbg !1811
  %54 = getelementptr inbounds nuw i16, ptr addrspace(271) %49, i32 %53, !dbg !1811
  %55 = load i16, ptr addrspace(271) %54, align 2, !dbg !1811
  switch i16 %55, label %56 [
    i16 0, label %72
    i16 10, label %72
    i16 13, label %72
  ], !dbg !1813

56:                                               ; preds = %51
  %57 = getelementptr inbounds nuw i16, ptr %8, i64 %52, !dbg !1814
  store i16 %55, ptr %57, align 2, !dbg !1816
    #dbg_value(i64 poison, !1754, !DIExpression(), !1755)
  %58 = add nuw nsw i64 %52, 1, !dbg !1817
    #dbg_value(i64 %58, !1754, !DIExpression(), !1755)
  %59 = trunc nuw nsw i64 %58 to i32, !dbg !1811
  %60 = getelementptr inbounds nuw i16, ptr addrspace(271) %49, i32 %59, !dbg !1811
  %61 = load i16, ptr addrspace(271) %60, align 2, !dbg !1811
  switch i16 %61, label %62 [
    i16 0, label %72
    i16 10, label %72
    i16 13, label %72
  ], !dbg !1818

62:                                               ; preds = %56
  %63 = getelementptr inbounds nuw i16, ptr %8, i64 %58, !dbg !1814
  store i16 %61, ptr %63, align 2, !dbg !1819
    #dbg_value(i64 poison, !1754, !DIExpression(), !1755)
  %64 = add nuw nsw i64 %52, 2, !dbg !1820
    #dbg_value(i64 %64, !1754, !DIExpression(), !1755)
  %65 = trunc nuw nsw i64 %64 to i32, !dbg !1811
  %66 = getelementptr inbounds nuw i16, ptr addrspace(271) %49, i32 %65, !dbg !1811
  %67 = load i16, ptr addrspace(271) %66, align 2, !dbg !1811
  switch i16 %67, label %68 [
    i16 0, label %72
    i16 10, label %72
    i16 13, label %72
  ], !dbg !1821

68:                                               ; preds = %62
  %69 = getelementptr inbounds nuw i16, ptr %8, i64 %64, !dbg !1814
  store i16 %67, ptr %69, align 2, !dbg !1822
    #dbg_value(i64 poison, !1754, !DIExpression(), !1755)
  %70 = add nuw nsw i64 %52, 3, !dbg !1823
  %71 = icmp eq i64 %70, 159, !dbg !1824
  br i1 %71, label %72, label %51, !dbg !1823, !llvm.loop !1825

72:                                               ; preds = %68, %62, %62, %62, %56, %56, %56, %51, %51, %51
  %73 = phi i64 [ %52, %51 ], [ %52, %51 ], [ 159, %68 ], [ %52, %51 ], [ %58, %56 ], [ %58, %56 ], [ %58, %56 ], [ %64, %62 ], [ %64, %62 ], [ %64, %62 ]
  %74 = and i64 %73, 4294967295, !dbg !1828
  br label %75, !dbg !1828

75:                                               ; preds = %47, %72
  %76 = phi i64 [ 0, %47 ], [ %74, %72 ], !dbg !1829
    #dbg_value(i64 %76, !1754, !DIExpression(), !1755)
  %77 = getelementptr inbounds nuw i16, ptr %8, i64 %76, !dbg !1828
  store i16 0, ptr %77, align 2, !dbg !1830
  %78 = load i16, ptr addrspace(271) %9, align 2, !dbg !1831
  %79 = icmp eq i16 %78, 0, !dbg !1833
  %80 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1834
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 40, !dbg !1834
  %82 = getelementptr inbounds i32, ptr addrspace(271) %81, i32 %0, !dbg !1834
  br i1 %79, label %87, label %83, !dbg !1835

83:                                               ; preds = %75
    #dbg_value(i32 %0, !1706, !DIExpression(), !1836)
    #dbg_value(i32 %2, !1707, !DIExpression(), !1836)
  store i32 0, ptr addrspace(271) %82, align 4, !dbg !1839
  %84 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1840
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 96, !dbg !1841
  %86 = getelementptr inbounds i32, ptr addrspace(271) %85, i32 %0, !dbg !1840
  store i32 %2, ptr addrspace(271) %86, align 4, !dbg !1842
  br label %88, !dbg !1843

87:                                               ; preds = %75
  store i32 4, ptr addrspace(271) %82, align 4, !dbg !1844
  br label %88

88:                                               ; preds = %87, %83
  ret void, !dbg !1846
}

; Function Attrs: noimplicitfloat
declare !dbg !1847 dso_local ptr @BtlCtrl_GetObj(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlText_CopyName(ptr noundef writeonly captures(none) %0, i32 noundef %1, ptr noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !1743 {
  %5 = alloca ptr addrspace(271), align 4, !DIAssignID !1851
    #dbg_value(ptr %0, !1742, !DIExpression(), !1852)
    #dbg_value(i32 %1, !1750, !DIExpression(), !1852)
    #dbg_value(ptr %2, !1751, !DIExpression(), !1852)
    #dbg_value(i32 %3, !1752, !DIExpression(), !1852)
    #dbg_assign(i1 poison, !1757, !DIExpression(), !1851, ptr %5, !DIExpression(), !1853)
    #dbg_value(ptr %2, !1762, !DIExpression(), !1853)
    #dbg_value(i32 %3, !1763, !DIExpression(), !1853)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !1855
    #dbg_value(i32 1, !1764, !DIExpression(), !1853)
    #dbg_value(ptr addrspace(271) null, !1765, !DIExpression(), !1853)
  %6 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1856
    #dbg_assign(ptr addrspace(271) %6, !1757, !DIExpression(), !1857, ptr %5, !DIExpression(), !1853)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1858
  %8 = icmp slt i32 %3, 0
  %9 = or i1 %7, %8, !dbg !1859
  br i1 %9, label %39, label %10, !dbg !1859

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 2, !dbg !1860
    #dbg_assign(ptr addrspace(271) %11, !1757, !DIExpression(), !1861, ptr %5, !DIExpression(), !1853)
  store ptr addrspace(271) %11, ptr %5, align 4, !dbg !1853, !DIAssignID !1861
  br label %12, !dbg !1862

12:                                               ; preds = %29, %10
  %13 = phi ptr addrspace(271) [ null, %10 ], [ %32, %29 ]
  %14 = phi i32 [ %3, %10 ], [ %30, %29 ]
  %15 = phi ptr addrspace(271) [ %11, %10 ], [ %35, %29 ]
    #dbg_value(ptr addrspace(271) %13, !1765, !DIExpression(), !1853)
    #dbg_value(i32 %14, !1763, !DIExpression(), !1853)
  %16 = load i16, ptr addrspace(271) %15, align 2, !dbg !1863
  %17 = icmp eq i16 %16, 0, !dbg !1864
  br i1 %17, label %36, label %18, !dbg !1865

18:                                               ; preds = %12
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 4, !dbg !1866
  store ptr addrspace(271) %19, ptr %5, align 4, !dbg !1867, !DIAssignID !1868
    #dbg_assign(ptr addrspace(271) %19, !1757, !DIExpression(), !1868, ptr %5, !DIExpression(), !1853)
  %20 = call i32 @BtlText_CheckUnlock(ptr noundef nonnull %5) #5, !dbg !1869
  %21 = load ptr addrspace(271), ptr %5, align 4, !dbg !1870
  %22 = load i16, ptr addrspace(271) %21, align 2, !dbg !1871
  switch i16 %22, label %29 [
    i16 42, label %23
    i16 64, label %28
  ], !dbg !1872

23:                                               ; preds = %18
  %24 = icmp slt i32 %14, 1, !dbg !1873
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8
  %26 = select i1 %24, ptr addrspace(271) %25, ptr addrspace(271) %13, !dbg !1874
    #dbg_value(ptr addrspace(271) %26, !1765, !DIExpression(), !1853)
    #dbg_value(i1 %24, !1764, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1853)
  %27 = add nsw i32 %14, -1, !dbg !1875
    #dbg_value(i32 %27, !1763, !DIExpression(), !1853)
  br label %29, !dbg !1876

28:                                               ; preds = %18
    #dbg_value(i32 0, !1764, !DIExpression(), !1853)
  br label %29, !dbg !1877

29:                                               ; preds = %28, %23, %18
  %30 = phi i32 [ %14, %18 ], [ %27, %23 ], [ %14, %28 ]
  %31 = phi i1 [ false, %18 ], [ %24, %23 ], [ true, %28 ], !dbg !1853
  %32 = phi ptr addrspace(271) [ %13, %18 ], [ %26, %23 ], [ %13, %28 ], !dbg !1853
    #dbg_value(ptr addrspace(271) %32, !1765, !DIExpression(), !1853)
    #dbg_value(i32 poison, !1764, !DIExpression(), !1853)
    #dbg_value(i32 %30, !1763, !DIExpression(), !1853)
  %33 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1878
  %34 = call ptr @BtlText_NextLine(ptr noundef %33) #5, !dbg !1879
  %35 = addrspacecast ptr %34 to ptr addrspace(271), !dbg !1880
    #dbg_assign(ptr addrspace(271) %35, !1757, !DIExpression(), !1861, ptr %5, !DIExpression(), !1853)
  store ptr addrspace(271) %35, ptr %5, align 4, !dbg !1853, !DIAssignID !1861
  br i1 %31, label %36, label %12, !dbg !1881, !llvm.loop !1882

36:                                               ; preds = %29, %12
  %37 = phi ptr addrspace(271) [ %32, %29 ], [ %13, %12 ], !dbg !1885
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !1886
  br label %39, !dbg !1887

39:                                               ; preds = %4, %36
  %40 = phi ptr [ %38, %36 ], [ null, %4 ], !dbg !1853
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !1888
  %41 = addrspacecast ptr %40 to ptr addrspace(271), !dbg !1889
    #dbg_value(ptr addrspace(271) %41, !1753, !DIExpression(), !1852)
    #dbg_value(i32 0, !1754, !DIExpression(), !1852)
  %42 = icmp ne ptr addrspace(271) %41, null, !dbg !1890
    #dbg_value(i32 0, !1754, !DIExpression(), !1852)
  %43 = icmp sgt i32 %1, 1
  %44 = and i1 %42, %43, !dbg !1891
  br i1 %44, label %45, label %60, !dbg !1891

45:                                               ; preds = %39
  %46 = add nsw i32 %1, -1, !dbg !1892
  %47 = zext nneg i32 %46 to i64, !dbg !1893
  br label %48, !dbg !1892

48:                                               ; preds = %45, %53
  %49 = phi i64 [ 0, %45 ], [ %55, %53 ]
    #dbg_value(i64 %49, !1754, !DIExpression(), !1852)
  %50 = trunc nuw nsw i64 %49 to i32, !dbg !1894
  %51 = getelementptr inbounds nuw i16, ptr addrspace(271) %41, i32 %50, !dbg !1894
  %52 = load i16, ptr addrspace(271) %51, align 2, !dbg !1894
  switch i16 %52, label %53 [
    i16 0, label %57
    i16 10, label %57
    i16 13, label %57
  ], !dbg !1895

53:                                               ; preds = %48
  %54 = getelementptr inbounds nuw i16, ptr %0, i64 %49, !dbg !1896
  store i16 %52, ptr %54, align 2, !dbg !1897
    #dbg_value(i64 poison, !1754, !DIExpression(), !1852)
  %55 = add nuw nsw i64 %49, 1, !dbg !1898
  %56 = icmp eq i64 %55, %47, !dbg !1893
  br i1 %56, label %57, label %48, !dbg !1898, !llvm.loop !1899

57:                                               ; preds = %48, %48, %48, %53
  %58 = phi i32 [ %50, %48 ], [ %50, %48 ], [ %46, %53 ], [ %50, %48 ]
  %59 = zext nneg i32 %58 to i64, !dbg !1901
  br label %60, !dbg !1901

60:                                               ; preds = %57, %39
  %61 = phi i64 [ 0, %39 ], [ %59, %57 ], !dbg !1902
    #dbg_value(i64 %61, !1754, !DIExpression(), !1852)
  %62 = getelementptr inbounds nuw i16, ptr %0, i64 %61, !dbg !1901
  store i16 0, ptr %62, align 2, !dbg !1903
  ret void, !dbg !1904
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_SetDamage(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1905 {
    #dbg_value(i32 %0, !1907, !DIExpression(), !1920)
    #dbg_value(i32 %1, !1908, !DIExpression(), !1920)
    #dbg_value(i32 %2, !1909, !DIExpression(), !1920)
    #dbg_value(i32 %1, !1908, !DIExpression(), !1920)
  %4 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1921
    #dbg_value(ptr addrspace(271) %4, !1910, !DIExpression(), !1920)
  %5 = icmp slt i32 %1, 0, !dbg !1922
  br i1 %5, label %6, label %13, !dbg !1923

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !1924
  %8 = getelementptr inbounds i32, ptr addrspace(271) %7, i32 %0, !dbg !1927
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1927
  %10 = add nsw i32 %9, -7, !dbg !1928
  %11 = icmp ult i32 %10, 4, !dbg !1929
  br i1 %11, label %92, label %12, !dbg !1930

12:                                               ; preds = %6
  store i32 7, ptr addrspace(271) %8, align 4, !dbg !1931
  br label %86, !dbg !1932

13:                                               ; preds = %3
    #dbg_value(float 0x3FE3333320000000, !1911, !DIExpression(), !1920)
  %14 = icmp eq i32 %2, 0, !dbg !1933
  br i1 %14, label %26, label %15, !dbg !1934

15:                                               ; preds = %13
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !1935
  %17 = getelementptr inbounds i32, ptr addrspace(271) %16, i32 %0, !dbg !1936
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1936
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !1937
  %20 = getelementptr inbounds i32, ptr addrspace(271) %19, i32 %0, !dbg !1938
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !1938
  %22 = icmp sgt i32 %18, %21, !dbg !1939
  br i1 %22, label %26, label %23, !dbg !1940

23:                                               ; preds = %15
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !1941
  %25 = getelementptr inbounds i32, ptr addrspace(271) %24, i32 %0, !dbg !1943
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !1944
  br label %56, !dbg !1945

26:                                               ; preds = %15, %13
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 296, !dbg !1946
  %28 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %27, i32 %0, !dbg !1947
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 16, !dbg !1948
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !1948
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 20, !dbg !1949
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !1949
  %33 = fcmp une float %30, %32, !dbg !1950
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 56, !dbg !1951
  %35 = getelementptr inbounds i32, ptr addrspace(271) %34, i32 %0, !dbg !1951
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1951
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !1951
  %38 = getelementptr inbounds i32, ptr addrspace(271) %37, i32 %0, !dbg !1951
  br i1 %33, label %39, label %55, !dbg !1952

39:                                               ; preds = %26
  %40 = load i32, ptr addrspace(271) %38, align 4, !dbg !1953
  %41 = sub nsw i32 %36, %40, !dbg !1954
  %42 = sitofp i32 %41 to float, !dbg !1955
  %43 = fmul float %30, %42, !dbg !1956
    #dbg_value(double poison, !1957, !DIExpression(), !1963)
  %44 = fcmp uno float %43, 0.000000e+00, !dbg !1965
  br i1 %44, label %53, label %45, !dbg !1967

45:                                               ; preds = %39
  %46 = fpext float %43 to double, !dbg !1968
    #dbg_value(double %46, !1957, !DIExpression(), !1963)
  %47 = fcmp ult double %46, 0x41DFFFFFFFC00000, !dbg !1969
  %48 = fcmp ole double %46, 0xC1E0000000000000, !dbg !1970
  %49 = select i1 %48, double 0xC1E0000000000000, double %46, !dbg !1970
  %50 = fptosi double %49 to i32, !dbg !1970
  %51 = select i1 %47, i32 %50, i32 2147483647, !dbg !1970
  %52 = tail call i32 @llvm.sadd.sat.i32(i32 %40, i32 %51), !dbg !1971
  br label %53, !dbg !1985

53:                                               ; preds = %39, %45
  %54 = phi i32 [ %52, %45 ], [ %40, %39 ], !dbg !1986
    #dbg_value(i32 %54, !1912, !DIExpression(), !1987)
    #dbg_value(i32 %40, !1919, !DIExpression(), !1987)
    #dbg_value(i32 %40, !1982, !DIExpression(), !1988)
    #dbg_value(i32 %54, !1983, !DIExpression(), !1988)
    #dbg_value(!DIArgList(i32 %40, i32 %54), !1976, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !1989)
  store i32 %54, ptr addrspace(271) %38, align 4, !dbg !1990
  br label %56, !dbg !1991

55:                                               ; preds = %26
  store i32 %36, ptr addrspace(271) %38, align 4, !dbg !1992
  br label %56

56:                                               ; preds = %53, %55, %23
  %57 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1994
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 56, !dbg !1995
  %59 = getelementptr inbounds i32, ptr addrspace(271) %58, i32 %0, !dbg !1994
  store i32 %1, ptr addrspace(271) %59, align 4, !dbg !1996
  %60 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !1997
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 56, !dbg !1999
  %62 = getelementptr inbounds i32, ptr addrspace(271) %61, i32 %0, !dbg !1997
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1997
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 64, !dbg !2000
  %65 = getelementptr inbounds i32, ptr addrspace(271) %64, i32 %0, !dbg !2001
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !2001
  %67 = sub nsw i32 %63, %66, !dbg !2002
  %68 = icmp sgt i32 %67, 6000, !dbg !2003
  br i1 %68, label %69, label %72, !dbg !2004

69:                                               ; preds = %56
  %70 = uitofp nneg i32 %67 to float, !dbg !2005
  %71 = fdiv float %70, 9.500000e+03, !dbg !2007
    #dbg_value(float %71, !1911, !DIExpression(), !1920)
  br label %72, !dbg !2008

72:                                               ; preds = %69, %56
  %73 = phi float [ %71, %69 ], [ 0x3FE3333320000000, %56 ], !dbg !2009
    #dbg_value(float %73, !1911, !DIExpression(), !1920)
  %74 = fcmp ogt float %73, 1.500000e+00, !dbg !2010
  %75 = select i1 %74, float 1.500000e+00, float %73, !dbg !2012
    #dbg_value(float %75, !1911, !DIExpression(), !1920)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 296, !dbg !2013
  %77 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %76, i32 %0, !dbg !2014
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !2015
  tail call void @Ramp_Start(ptr noundef %78, float noundef %75, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !2016
  %79 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2017
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 24, !dbg !2019
  %81 = getelementptr inbounds i32, ptr addrspace(271) %80, i32 %0, !dbg !2017
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !2017
  %83 = icmp ult i32 %82, 6, !dbg !2020
  br i1 %83, label %84, label %85, !dbg !2021

84:                                               ; preds = %72
  store i32 4, ptr addrspace(271) %81, align 4, !dbg !2022
  br label %86, !dbg !2024

85:                                               ; preds = %72
  store i32 0, ptr addrspace(271) %81, align 4, !dbg !2025
  br label %86

86:                                               ; preds = %84, %85, %12
  %87 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2027
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 4, !dbg !2028
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !2028
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 56, !dbg !2027
  %91 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !2029
  tail call void @HudSprite_Show(ptr noundef %91, i32 noundef 1) #5, !dbg !2030
  br label %92, !dbg !2031

92:                                               ; preds = %6, %86
  ret void, !dbg !2032
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_SetHits(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2033 {
    #dbg_value(i32 %0, !2037, !DIExpression(), !2039)
    #dbg_value(i32 %1, !2038, !DIExpression(), !2039)
  %3 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2040
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !2041
  %5 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %0, !dbg !2040
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !2042
  %6 = tail call i32 @llvm.umin.i32(i32 %1, i32 999999), !dbg !2043
    #dbg_value(i32 %6, !2038, !DIExpression(), !2039)
  %7 = icmp ult i32 %1, 2, !dbg !2045
  %8 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2047
  br i1 %7, label %9, label %16, !dbg !2048

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !2049
  %11 = getelementptr inbounds i32, ptr addrspace(271) %10, i32 %0, !dbg !2052
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !2052
  %13 = add nsw i32 %12, -7, !dbg !2053
  %14 = icmp ult i32 %13, 4, !dbg !2054
  br i1 %14, label %44, label %15, !dbg !2055

15:                                               ; preds = %9
  store i32 7, ptr addrspace(271) %11, align 4, !dbg !2056
  br label %38, !dbg !2057

16:                                               ; preds = %2
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 72, !dbg !2058
  %18 = getelementptr inbounds i32, ptr addrspace(271) %17, i32 %0, !dbg !2061
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2061
  %20 = icmp ult i32 %6, %19, !dbg !2062
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !2063
  %22 = getelementptr inbounds i32, ptr addrspace(271) %21, i32 %0, !dbg !2063
  br i1 %20, label %27, label %23, !dbg !2064

23:                                               ; preds = %16
  %24 = load i32, ptr addrspace(271) %22, align 4, !dbg !2065
  %25 = icmp ult i32 %24, 6, !dbg !2067
  %26 = select i1 %25, i32 4, i32 0
  br label %27

27:                                               ; preds = %23, %16
  %28 = phi i32 [ %26, %23 ], [ 0, %16 ]
  store i32 %28, ptr addrspace(271) %22, align 4, !dbg !2063
  %29 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2068
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 72, !dbg !2069
  %31 = getelementptr inbounds i32, ptr addrspace(271) %30, i32 %0, !dbg !2068
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !2070
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 88, !dbg !2071
  %34 = getelementptr inbounds i32, ptr addrspace(271) %33, i32 %0, !dbg !2072
  store i32 %32, ptr addrspace(271) %34, align 4, !dbg !2073
  %35 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2074
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 72, !dbg !2075
  %37 = getelementptr inbounds i32, ptr addrspace(271) %36, i32 %0, !dbg !2074
  store i32 %6, ptr addrspace(271) %37, align 4, !dbg !2076
  br label %38

38:                                               ; preds = %27, %15
  %39 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2077
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 4, !dbg !2078
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !2078
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 224, !dbg !2077
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !2079
  tail call void @HudSprite_Show(ptr noundef %43, i32 noundef 1) #5, !dbg !2080
  br label %44, !dbg !2081

44:                                               ; preds = %9, %38
  ret void, !dbg !2082
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_SlideOut(float noundef %0) local_unnamed_addr #0 !dbg !2083 {
    #dbg_value(float %0, !2087, !DIExpression(), !2088)
  %2 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2089
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 344, !dbg !2090
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2091
  tail call void @Ramp_Start(ptr noundef %4, float noundef %0, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !2092
  ret void, !dbg !2093
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_SlideIn(float noundef %0) local_unnamed_addr #0 !dbg !2094 {
    #dbg_value(float %0, !2096, !DIExpression(), !2097)
  %2 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2098
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 344, !dbg !2099
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2100
  tail call void @Ramp_Start(ptr noundef %4, float noundef %0, float noundef 1.000000e+00, float noundef 0.000000e+00) #5, !dbg !2101
  ret void, !dbg !2102
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_DrawText() local_unnamed_addr #0 !dbg !2103 {
    #dbg_value(i32 0, !2107, !DIExpression(), !2123)
    #dbg_value(i64 0, !2107, !DIExpression(), !2123)
  %1 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2124
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 372, !dbg !2125
    #dbg_value(ptr addrspace(271) %2, !2108, !DIExpression(), !2126)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 388, !dbg !2127
  %4 = load float, ptr addrspace(271) %3, align 4, !dbg !2128
    #dbg_value(float %4, !2112, !DIExpression(), !2126)
  %5 = load i32, ptr addrspace(271) %2, align 4, !dbg !2129
  %6 = icmp sgt i32 %5, -1, !dbg !2130
  br i1 %6, label %7, label %21, !dbg !2131

7:                                                ; preds = %0
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 376, !dbg !2132
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2132
  %10 = icmp sgt i32 %9, -1, !dbg !2133
  br i1 %10, label %11, label %21, !dbg !2134

11:                                               ; preds = %7
  %12 = tail call i32 @Port_HudSwap() #5, !dbg !2135
  %13 = icmp eq i32 %12, 0, !dbg !2136
  %14 = select i1 %13, i32 16, i32 17, !dbg !2136
  tail call void @Port_GsMarker(i32 noundef %14) #5, !dbg !2137
  %15 = load i16, ptr @sTechniqueName, align 16, !dbg !2138
  %16 = icmp eq i16 %15, 0, !dbg !2139
  br i1 %16, label %21, label %17, !dbg !2140

17:                                               ; preds = %11
    #dbg_value(float %4, !2113, !DIExpression(), !2141)
  %18 = tail call i32 @Port_HudSwap() #5, !dbg !2142
    #dbg_value(i32 %18, !2119, !DIExpression(), !2141)
    #dbg_value(ptr @sTechniqueName, !2120, !DIExpression(), !2141)
  %19 = load i32, ptr addrspace(271) %8, align 4, !dbg !2143
    #dbg_value(i32 %19, !2121, !DIExpression(), !2141)
  %20 = load i32, ptr addrspace(271) %2, align 4, !dbg !2144
    #dbg_value(i32 %20, !2122, !DIExpression(), !2141)
  tail call void @BtlText_DrawName(i32 noundef %20, i32 noundef %19, ptr noundef nonnull @sTechniqueName, i32 noundef %18, float noundef %4) #7, !dbg !2145
  br label %21, !dbg !2146

21:                                               ; preds = %11, %17, %7, %0
    #dbg_value(i64 1, !2107, !DIExpression(), !2123)
  %22 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2124
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 380, !dbg !2124
    #dbg_value(ptr addrspace(271) %23, !2108, !DIExpression(), !2126)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 392, !dbg !2147
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !2148
    #dbg_value(float %25, !2112, !DIExpression(), !2126)
  %26 = load i32, ptr addrspace(271) %23, align 4, !dbg !2129
  %27 = icmp sgt i32 %26, -1, !dbg !2149
  br i1 %27, label %28, label %43, !dbg !2150

28:                                               ; preds = %21
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 384, !dbg !2132
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !2132
  %31 = icmp sgt i32 %30, -1, !dbg !2151
  br i1 %31, label %32, label %43, !dbg !2152

32:                                               ; preds = %28
  %33 = tail call i32 @Port_HudSwap() #5, !dbg !2135
  %34 = icmp eq i32 %33, 1, !dbg !2136
  %35 = select i1 %34, i32 16, i32 17, !dbg !2136
  tail call void @Port_GsMarker(i32 noundef %35) #5, !dbg !2137
  %36 = load i16, ptr getelementptr inbounds nuw (i8, ptr @sTechniqueName, i64 320), align 16, !dbg !2138
  %37 = icmp eq i16 %36, 0, !dbg !2153
  br i1 %37, label %43, label %38, !dbg !2154

38:                                               ; preds = %32
    #dbg_value(float %25, !2113, !DIExpression(), !2141)
  %39 = tail call i32 @Port_HudSwap() #5, !dbg !2142
  %40 = xor i32 %39, 1, !dbg !2155
    #dbg_value(i32 %40, !2119, !DIExpression(), !2141)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @sTechniqueName, i64 320), !2120, !DIExpression(), !2141)
  %41 = load i32, ptr addrspace(271) %29, align 4, !dbg !2156
    #dbg_value(i32 %41, !2121, !DIExpression(), !2141)
  %42 = load i32, ptr addrspace(271) %23, align 4, !dbg !2157
    #dbg_value(i32 %42, !2122, !DIExpression(), !2141)
  tail call void @BtlText_DrawName(i32 noundef %42, i32 noundef %41, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sTechniqueName, i64 320), i32 noundef %40, float noundef %25) #7, !dbg !2145
  br label %43, !dbg !2146

43:                                               ; preds = %38, %32, %28, %21
    #dbg_value(i64 2, !2107, !DIExpression(), !2123)
  ret void, !dbg !2158
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlText_DrawName(i32 noundef %0, i32 noundef %1, ptr noundef %2, i32 noundef %3, float noundef %4) local_unnamed_addr #0 !dbg !2159 {
  %6 = alloca [128 x i8], align 16, !DIAssignID !2175
    #dbg_assign(i1 poison, !2171, !DIExpression(), !2175, ptr %6, !DIExpression(), !2176)
    #dbg_value(i32 %0, !2163, !DIExpression(), !2177)
    #dbg_value(i32 %1, !2164, !DIExpression(), !2177)
    #dbg_value(ptr %2, !2165, !DIExpression(), !2177)
    #dbg_value(i32 %3, !2166, !DIExpression(), !2177)
    #dbg_value(float %4, !2167, !DIExpression(), !2177)
  %7 = icmp eq ptr %2, null, !dbg !2178
  br i1 %7, label %37, label %8, !dbg !2179

8:                                                ; preds = %5
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !2180
  %9 = tail call i32 @Battle_IsSplitScreen() #5, !dbg !2181
  %10 = icmp eq i32 %9, 0, !dbg !2183
  %11 = icmp ult i32 %3, 2
  %12 = and i1 %11, %10, !dbg !2184
  br i1 %12, label %13, label %24, !dbg !2184

13:                                               ; preds = %8
  %14 = tail call ptr @getenv(ptr noundef nonnull @.str) #5, !dbg !2185
  %15 = icmp eq ptr %14, null, !dbg !2186
  br i1 %15, label %24, label %16, !dbg !2187

16:                                               ; preds = %13
  %17 = call i32 @PortA11y_Utf8(ptr noundef nonnull %6, i32 noundef 128, ptr noundef nonnull %2) #5, !dbg !2188
  %18 = icmp sgt i32 %17, 0, !dbg !2189
  br i1 %18, label %19, label %24, !dbg !2190

19:                                               ; preds = %16
  %20 = fmul float %4, 2.550000e+02, !dbg !2191
  %21 = fptosi float %20 to i32, !dbg !2192
  %22 = call i32 @Port_EsenciaTechniqueName(i32 noundef %3, i32 noundef %1, ptr noundef nonnull %6, i32 noundef %21) #5, !dbg !2193
  %23 = icmp eq i32 %22, 0, !dbg !2194
  br i1 %23, label %24, label %36, !dbg !2195

24:                                               ; preds = %19, %16, %13, %8
  %25 = call i32 @Font_GetCmdCount() #5, !dbg !2196
    #dbg_value(i32 %25, !2168, !DIExpression(), !2176)
  call void @Font_PushStyle() #5, !dbg !2197
  call void @Font_SetFlags(i32 noundef 1) #5, !dbg !2198
  call void @Font_SetScale(float noundef 0x3FECCCCCC0000000) #5, !dbg !2199
  call void @Font_SetScaleXY(float noundef 0x3FEE666660000000, float noundef 1.000000e+00) #5, !dbg !2200
  %26 = fmul float %4, 1.280000e+02, !dbg !2201
  %27 = fptoui float %26 to i32, !dbg !2202
  %28 = and i32 %27, 255, !dbg !2203
  call void @Font_SetColorRGBA(i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef %28) #5, !dbg !2204
  call void @Font_SetShadowMode(i32 noundef 2) #5, !dbg !2205
  %29 = fmul float %4, 6.400000e+01, !dbg !2206
  %30 = fptoui float %29 to i32, !dbg !2207
  %31 = and i32 %30, 255, !dbg !2208
  call void @Font_SetShadowColorRGBA(i32 noundef 32, i32 noundef 32, i32 noundef 255, i32 noundef %31) #5, !dbg !2209
  %32 = icmp eq i32 %3, 1, !dbg !2210
  %33 = select i1 %32, i32 2, i32 1, !dbg !2210
  %34 = icmp eq i32 %3, 0, !dbg !2210
  %35 = select i1 %34, i32 0, i32 %33, !dbg !2210
  call void @Font_SetAlign(i32 noundef %35) #5, !dbg !2211
  call void @Font_PrintAt(i32 noundef %0, i32 noundef %1, ptr noundef nonnull %2) #5, !dbg !2213
  call void @Font_PopStyle() #5, !dbg !2214
  call void @Font_Flush(i32 noundef %25) #5, !dbg !2215
  br label %36, !dbg !2216

36:                                               ; preds = %19, %24
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !2216
  br label %37

37:                                               ; preds = %36, %5
  ret void, !dbg !2217
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_ResetParts() local_unnamed_addr #0 !dbg !2218 {
    #dbg_value(i32 0, !2220, !DIExpression(), !2221)
    #dbg_value(i64 0, !2220, !DIExpression(), !2221)
    #dbg_value(ptr @sComboPart, !2222, !DIExpression(), !2228)
  %1 = tail call ptr @memset(ptr noundef nonnull @sComboPart, i32 noundef 0, i32 noundef 504) #5, !dbg !2232
  store i32 4, ptr @sComboPart, align 16, !dbg !2233
  store i32 4, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 12), align 4, !dbg !2234
  store i32 10, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 4), align 4, !dbg !2235
  store i32 10, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 8), align 8, !dbg !2236
  store i32 -1, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 172), align 4, !dbg !2237
  store i32 -1, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 168), align 8, !dbg !2238
    #dbg_value(i64 1, !2220, !DIExpression(), !2221)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 504), !2222, !DIExpression(), !2228)
  %2 = tail call ptr @memset(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sComboPart, i64 504), i32 noundef 0, i32 noundef 504) #5, !dbg !2232
  store i32 4, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 504), align 8, !dbg !2239
  store i32 4, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 516), align 4, !dbg !2240
  store i32 10, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 508), align 4, !dbg !2241
  store i32 10, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 512), align 16, !dbg !2242
  store i32 -1, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 676), align 4, !dbg !2243
  store i32 -1, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 672), align 16, !dbg !2244
    #dbg_value(i64 2, !2220, !DIExpression(), !2221)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1008), !2222, !DIExpression(), !2228)
  %3 = tail call ptr @memset(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1008), i32 noundef 0, i32 noundef 504) #5, !dbg !2232
  store i32 4, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1008), align 16, !dbg !2245
  store i32 4, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1020), align 4, !dbg !2246
  store i32 10, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1012), align 4, !dbg !2247
  store i32 10, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1016), align 8, !dbg !2248
  store i32 -1, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1180), align 4, !dbg !2249
  store i32 -1, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1176), align 8, !dbg !2250
    #dbg_value(i64 3, !2220, !DIExpression(), !2221)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1512), !2222, !DIExpression(), !2228)
  %4 = tail call ptr @memset(ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1512), i32 noundef 0, i32 noundef 504) #5, !dbg !2232
  store i32 4, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1512), align 8, !dbg !2251
  store i32 4, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1524), align 4, !dbg !2252
  store i32 10, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1516), align 4, !dbg !2253
  store i32 10, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1520), align 16, !dbg !2254
  store i32 -1, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1684), align 4, !dbg !2255
  store i32 -1, ptr getelementptr inbounds nuw (i8, ptr @sComboPart, i64 1680), align 16, !dbg !2256
    #dbg_value(i64 4, !2220, !DIExpression(), !2221)
  ret void, !dbg !2257
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_DrawParts(ptr noundef %0) local_unnamed_addr #0 !dbg !2258 {
  %2 = alloca [4 x [4 x float]], align 16, !DIAssignID !2275
    #dbg_assign(i1 poison, !2266, !DIExpression(), !2275, ptr %2, !DIExpression(), !2276)
    #dbg_value(ptr %0, !2260, !DIExpression(), !2276)
  %3 = tail call i32 @Port_HudSwap() #5, !dbg !2277
  %4 = icmp ne i32 %3, 0, !dbg !2278
  %5 = zext i1 %4 to i32, !dbg !2279
    #dbg_value(i32 %5, !2261, !DIExpression(), !2276)
  %6 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2280
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !2281
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2282
    #dbg_value(i32 %8, !2262, !DIExpression(), !2276)
  %9 = tail call i32 @Port_HudPartCount() #5, !dbg !2283
    #dbg_value(i32 %9, !2263, !DIExpression(), !2276)
  %10 = tail call i32 @Port_QuadMode() #5, !dbg !2284
    #dbg_value(i32 %10, !2264, !DIExpression(), !2276)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !2285
    #dbg_value(i32 0, !2265, !DIExpression(), !2276)
  %11 = icmp sgt i32 %9, 0, !dbg !2286
  br i1 %11, label %12, label %74, !dbg !2287

12:                                               ; preds = %1
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 48
  %15 = icmp ne i32 %10, 0
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 52
  %17 = zext i1 %4 to i64
  %18 = getelementptr inbounds nuw [160 x i16], ptr @sTechniqueName, i64 %17
  %19 = zext nneg i32 %9 to i64, !dbg !2288
  br label %20, !dbg !2287

20:                                               ; preds = %12, %71
  %21 = phi i64 [ 0, %12 ], [ %72, %71 ]
    #dbg_value(i64 %21, !2265, !DIExpression(), !2276)
  %22 = getelementptr inbounds nuw %struct.HudComboSlot, ptr @sComboPart, i64 %21, !dbg !2289
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !2290
    #dbg_value(ptr addrspace(271) %23, !2268, !DIExpression(), !2291)
  %24 = trunc nuw nsw i64 %21 to i32, !dbg !2292
  %25 = call i32 @Port_HudPartFighter(i32 noundef %24) #5, !dbg !2292
    #dbg_value(i32 %25, !2272, !DIExpression(), !2291)
  %26 = and i32 %24, 1, !dbg !2293
    #dbg_value(i32 %26, !2273, !DIExpression(), !2291)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 500, !dbg !2294
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !2294
  %29 = add nsw i32 %25, 1, !dbg !2296
  %30 = icmp eq i32 %28, %29, !dbg !2297
  br i1 %30, label %38, label %31, !dbg !2298

31:                                               ; preds = %20
    #dbg_value(ptr %22, !2222, !DIExpression(), !2299)
  %32 = call ptr @memset(ptr noundef nonnull %22, i32 noundef 0, i32 noundef 504) #5, !dbg !2302
  store i32 4, ptr %22, align 8, !dbg !2303
  %33 = getelementptr inbounds nuw i8, ptr %22, i64 12, !dbg !2304
  store i32 4, ptr %33, align 4, !dbg !2305
  %34 = getelementptr inbounds nuw i8, ptr %22, i64 4, !dbg !2306
  store i32 10, ptr %34, align 4, !dbg !2307
  %35 = getelementptr inbounds nuw i8, ptr %22, i64 8, !dbg !2308
  store i32 10, ptr %35, align 8, !dbg !2309
  %36 = getelementptr inbounds nuw i8, ptr %22, i64 168, !dbg !2310
  %37 = getelementptr inbounds nuw i8, ptr %22, i64 172, !dbg !2311
  store i32 -1, ptr %37, align 4, !dbg !2312
  store i32 -1, ptr %36, align 8, !dbg !2313
  store i32 %29, ptr addrspace(271) %27, align 4, !dbg !2314
  br label %38, !dbg !2315

38:                                               ; preds = %31, %20
  call fastcc void @HudCombo_SlotSwap(ptr noundef nonnull %22, i32 noundef %5) #7, !dbg !2316
  call void @Port_HudComboFeed(i32 noundef %5, i32 noundef %25) #5, !dbg !2317
  call void @Vu0Cur_Push() #5, !dbg !2318
  call void @Mtx_StoreIdentity(ptr noundef nonnull %2) #5, !dbg !2319
  store float 5.000000e-01, ptr %2, align 16, !dbg !2320, !DIAssignID !2321
    #dbg_assign(float 5.000000e-01, !2266, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2321, ptr %2, !DIExpression(), !2276)
  store float 5.000000e-01, ptr %13, align 4, !dbg !2322, !DIAssignID !2323
    #dbg_assign(float 5.000000e-01, !2266, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2323, ptr %13, !DIExpression(), !2276)
  %39 = icmp eq i32 %26, 0, !dbg !2324
  %40 = select i1 %39, float 0.000000e+00, float 2.640000e+02, !dbg !2325
  store float %40, ptr %14, align 16, !dbg !2326, !DIAssignID !2327
    #dbg_assign(float %40, !2266, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2327, ptr %14, !DIExpression(), !2276)
  %41 = icmp samesign ugt i64 %21, 1, !dbg !2328
  %42 = select i1 %15, i1 %41, i1 false, !dbg !2328
  %43 = select i1 %42, float 2.460000e+02, float 2.000000e+01, !dbg !2329
  store float %43, ptr %16, align 4, !dbg !2330, !DIAssignID !2331
    #dbg_assign(float %43, !2266, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2331, ptr %16, !DIExpression(), !2276)
  call void @Vu0Cur_MulMtx(ptr noundef nonnull %2) #5, !dbg !2332
    #dbg_value(i32 %5, !1680, !DIExpression(), !2333)
  %44 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2335
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 12, !dbg !2336
  store i32 %5, ptr addrspace(271) %45, align 4, !dbg !2337
  %46 = call i32 @Port_HudSwap() #5, !dbg !2338
  %47 = icmp eq i32 %46, %5, !dbg !2339
  %48 = select i1 %47, i32 16, i32 17, !dbg !2339
  call void @Port_GsMarker(i32 noundef %48) #5, !dbg !2340
  br i1 %39, label %50, label %49, !dbg !2341

49:                                               ; preds = %38
  call void @Port_GsMarker(i32 noundef 18) #5, !dbg !2343
  call void @Port_GsMarkerForce(i32 noundef 18) #5, !dbg !2345
  br label %50, !dbg !2346

50:                                               ; preds = %49, %38
  call void @HudNode_Update(ptr noundef %0) #5, !dbg !2347
  store i32 %24, ptr @sEsenciaComboPart, align 4, !dbg !2348
  call void @HudNode_Draw(ptr noundef %0, i32 noundef 0) #5, !dbg !2349
  store i32 -1, ptr @sEsenciaComboPart, align 4, !dbg !2350
  call void @Vu0Cur_Pop() #5, !dbg !2351
  %51 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2352
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 372, !dbg !2353
  %53 = getelementptr inbounds nuw [2 x i32], ptr addrspace(271) %52, i32 %5, !dbg !2352
    #dbg_value(ptr addrspace(271) %53, !2274, !DIExpression(), !2291)
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !2354
  %55 = icmp sgt i32 %54, -1, !dbg !2356
  br i1 %55, label %56, label %71, !dbg !2357

56:                                               ; preds = %50
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 4, !dbg !2358
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !2358
  %59 = icmp sgt i32 %58, -1, !dbg !2359
  br i1 %59, label %60, label %71, !dbg !2360

60:                                               ; preds = %56
  %61 = select i1 %39, i32 16, i32 18, !dbg !2361
  call void @Port_GsMarker(i32 noundef %61) #5, !dbg !2363
  %62 = load i16, ptr %18, align 16, !dbg !2364
  %63 = icmp eq i16 %62, 0, !dbg !2366
  br i1 %63, label %71, label %64, !dbg !2367

64:                                               ; preds = %60
  %65 = load i32, ptr addrspace(271) %53, align 4, !dbg !2368
  %66 = load i32, ptr addrspace(271) %57, align 4, !dbg !2370
  %67 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2371
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 388, !dbg !2372
  %69 = getelementptr inbounds nuw float, ptr addrspace(271) %68, i32 %5, !dbg !2371
  %70 = load float, ptr addrspace(271) %69, align 4, !dbg !2371
  call void @BtlText_DrawName(i32 noundef %65, i32 noundef %66, ptr noundef nonnull %18, i32 noundef 0, float noundef %70) #7, !dbg !2373
  br label %71, !dbg !2374

71:                                               ; preds = %60, %64, %56, %50
  call void @Port_GsMarkerForce(i32 noundef 0) #5, !dbg !2375
  call fastcc void @HudCombo_SlotSwap(ptr noundef nonnull %22, i32 noundef %5) #7, !dbg !2376
  %72 = add nuw nsw i64 %21, 1, !dbg !2377
    #dbg_value(i64 %72, !2265, !DIExpression(), !2276)
  %73 = icmp eq i64 %72, %19, !dbg !2288
  br i1 %73, label %74, label %20, !dbg !2378, !llvm.loop !2379

74:                                               ; preds = %71, %1
  %75 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2382
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 12, !dbg !2383
  store i32 %8, ptr addrspace(271) %76, align 4, !dbg !2384
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !2385
  ret void, !dbg !2386
}

; Function Attrs: noimplicitfloat
declare !dbg !2387 dso_local i32 @Port_HudPartCount() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2390 dso_local i32 @Port_QuadMode() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2391 dso_local i32 @Port_HudPartFighter(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @HudCombo_SlotSwap(ptr noundef %0, i32 noundef range(i32 0, 2) %1) unnamed_addr #0 !dbg !2394 {
  %3 = alloca [64 x i8], align 16, !DIAssignID !2401
  %4 = alloca [64 x i8], align 16, !DIAssignID !2402
  %5 = alloca [64 x i8], align 16, !DIAssignID !2403
  %6 = alloca [64 x i8], align 16, !DIAssignID !2404
  %7 = alloca [64 x i8], align 16, !DIAssignID !2405
  %8 = alloca [64 x i8], align 16, !DIAssignID !2406
  %9 = alloca [64 x i8], align 16, !DIAssignID !2407
  %10 = alloca [64 x i8], align 16, !DIAssignID !2408
  %11 = alloca [64 x i8], align 16, !DIAssignID !2409
  %12 = alloca [64 x i8], align 16, !DIAssignID !2410
  %13 = alloca [64 x i8], align 16, !DIAssignID !2411
  %14 = alloca [64 x i8], align 16, !DIAssignID !2412
  %15 = alloca [64 x i8], align 16, !DIAssignID !2413
  %16 = alloca [64 x i8], align 16, !DIAssignID !2414
  %17 = alloca [64 x i8], align 16, !DIAssignID !2415
  %18 = alloca [64 x i8], align 16, !DIAssignID !2416
  %19 = alloca [64 x i8], align 16, !DIAssignID !2417
  %20 = alloca [64 x i8], align 16, !DIAssignID !2418
  %21 = alloca [64 x i8], align 16, !DIAssignID !2419
  %22 = alloca [64 x i8], align 16, !DIAssignID !2420
    #dbg_value(ptr %0, !2398, !DIExpression(), !2421)
    #dbg_value(i32 %1, !2399, !DIExpression(), !2421)
  %23 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2422
    #dbg_value(ptr addrspace(271) %23, !2400, !DIExpression(), !2421)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !2423
  %25 = zext nneg i32 %1 to i64, !dbg !2424
  %26 = getelementptr inbounds nuw i32, ptr addrspace(271) %24, i32 %1, !dbg !2424
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2420, ptr %22, !DIExpression(), !2440)
    #dbg_value(ptr %0, !2430, !DIExpression(), !2440)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2440)
    #dbg_value(i32 4, !2432, !DIExpression(), !2440)
  call void @llvm.lifetime.start.p0(ptr nonnull %22) #6, !dbg !2442
    #dbg_value(i32 0, !2433, !DIExpression(), !2440)
  %27 = addrspacecast ptr %0 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2440)
    #dbg_value(i32 0, !2433, !DIExpression(), !2440)
    #dbg_value(i32 4, !2434, !DIExpression(), !2443)
  %28 = call i32 @memcpy(ptr noundef nonnull %22, ptr addrspace(271) noundef %27, i32 noundef 4) #5, !dbg !2444
  %29 = call i32 @memcpy(ptr addrspace(271) noundef %27, ptr addrspace(271) noundef nonnull %26, i32 noundef 4) #5, !dbg !2445
  %30 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %26, ptr noundef nonnull %22, i32 noundef 4) #5, !dbg !2446
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2440)
  call void @llvm.lifetime.end.p0(ptr nonnull %22) #6, !dbg !2447
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2448
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 24, !dbg !2449
  %33 = getelementptr inbounds nuw i32, ptr addrspace(271) %32, i32 %1, !dbg !2450
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2419, ptr %21, !DIExpression(), !2451)
    #dbg_value(ptr %31, !2430, !DIExpression(), !2451)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2451)
    #dbg_value(i32 4, !2432, !DIExpression(), !2451)
  call void @llvm.lifetime.start.p0(ptr nonnull %21) #6, !dbg !2453
    #dbg_value(i32 0, !2433, !DIExpression(), !2451)
  %34 = addrspacecast ptr %31 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2451)
    #dbg_value(i32 0, !2433, !DIExpression(), !2451)
    #dbg_value(i32 4, !2434, !DIExpression(), !2454)
  %35 = call i32 @memcpy(ptr noundef nonnull %21, ptr addrspace(271) noundef %34, i32 noundef 4) #5, !dbg !2455
  %36 = call i32 @memcpy(ptr addrspace(271) noundef %34, ptr addrspace(271) noundef nonnull %33, i32 noundef 4) #5, !dbg !2456
  %37 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %33, ptr noundef nonnull %21, i32 noundef 4) #5, !dbg !2457
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2451)
  call void @llvm.lifetime.end.p0(ptr nonnull %21) #6, !dbg !2458
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2459
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 32, !dbg !2460
  %40 = getelementptr inbounds nuw i32, ptr addrspace(271) %39, i32 %1, !dbg !2461
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2418, ptr %20, !DIExpression(), !2462)
    #dbg_value(ptr %38, !2430, !DIExpression(), !2462)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2462)
    #dbg_value(i32 4, !2432, !DIExpression(), !2462)
  call void @llvm.lifetime.start.p0(ptr nonnull %20) #6, !dbg !2464
    #dbg_value(i32 0, !2433, !DIExpression(), !2462)
  %41 = addrspacecast ptr %38 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2462)
    #dbg_value(i32 0, !2433, !DIExpression(), !2462)
    #dbg_value(i32 4, !2434, !DIExpression(), !2465)
  %42 = call i32 @memcpy(ptr noundef nonnull %20, ptr addrspace(271) noundef %41, i32 noundef 4) #5, !dbg !2466
  %43 = call i32 @memcpy(ptr addrspace(271) noundef %41, ptr addrspace(271) noundef nonnull %40, i32 noundef 4) #5, !dbg !2467
  %44 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %40, ptr noundef nonnull %20, i32 noundef 4) #5, !dbg !2468
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2462)
  call void @llvm.lifetime.end.p0(ptr nonnull %20) #6, !dbg !2469
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2470
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 40, !dbg !2471
  %47 = getelementptr inbounds nuw i32, ptr addrspace(271) %46, i32 %1, !dbg !2472
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2417, ptr %19, !DIExpression(), !2473)
    #dbg_value(ptr %45, !2430, !DIExpression(), !2473)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2473)
    #dbg_value(i32 4, !2432, !DIExpression(), !2473)
  call void @llvm.lifetime.start.p0(ptr nonnull %19) #6, !dbg !2475
    #dbg_value(i32 0, !2433, !DIExpression(), !2473)
  %48 = addrspacecast ptr %45 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2473)
    #dbg_value(i32 0, !2433, !DIExpression(), !2473)
    #dbg_value(i32 4, !2434, !DIExpression(), !2476)
  %49 = call i32 @memcpy(ptr noundef nonnull %19, ptr addrspace(271) noundef %48, i32 noundef 4) #5, !dbg !2477
  %50 = call i32 @memcpy(ptr addrspace(271) noundef %48, ptr addrspace(271) noundef nonnull %47, i32 noundef 4) #5, !dbg !2478
  %51 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %47, ptr noundef nonnull %19, i32 noundef 4) #5, !dbg !2479
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2473)
  call void @llvm.lifetime.end.p0(ptr nonnull %19) #6, !dbg !2480
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2481
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 48, !dbg !2482
  %54 = getelementptr inbounds nuw i32, ptr addrspace(271) %53, i32 %1, !dbg !2483
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2416, ptr %18, !DIExpression(), !2484)
    #dbg_value(ptr %52, !2430, !DIExpression(), !2484)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2484)
    #dbg_value(i32 4, !2432, !DIExpression(), !2484)
  call void @llvm.lifetime.start.p0(ptr nonnull %18) #6, !dbg !2486
    #dbg_value(i32 0, !2433, !DIExpression(), !2484)
  %55 = addrspacecast ptr %52 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2484)
    #dbg_value(i32 0, !2433, !DIExpression(), !2484)
    #dbg_value(i32 4, !2434, !DIExpression(), !2487)
  %56 = call i32 @memcpy(ptr noundef nonnull %18, ptr addrspace(271) noundef %55, i32 noundef 4) #5, !dbg !2488
  %57 = call i32 @memcpy(ptr addrspace(271) noundef %55, ptr addrspace(271) noundef nonnull %54, i32 noundef 4) #5, !dbg !2489
  %58 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %54, ptr noundef nonnull %18, i32 noundef 4) #5, !dbg !2490
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2484)
  call void @llvm.lifetime.end.p0(ptr nonnull %18) #6, !dbg !2491
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2492
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 56, !dbg !2493
  %61 = getelementptr inbounds nuw i32, ptr addrspace(271) %60, i32 %1, !dbg !2494
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2415, ptr %17, !DIExpression(), !2495)
    #dbg_value(ptr %59, !2430, !DIExpression(), !2495)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2495)
    #dbg_value(i32 4, !2432, !DIExpression(), !2495)
  call void @llvm.lifetime.start.p0(ptr nonnull %17) #6, !dbg !2497
    #dbg_value(i32 0, !2433, !DIExpression(), !2495)
  %62 = addrspacecast ptr %59 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2495)
    #dbg_value(i32 0, !2433, !DIExpression(), !2495)
    #dbg_value(i32 4, !2434, !DIExpression(), !2498)
  %63 = call i32 @memcpy(ptr noundef nonnull %17, ptr addrspace(271) noundef %62, i32 noundef 4) #5, !dbg !2499
  %64 = call i32 @memcpy(ptr addrspace(271) noundef %62, ptr addrspace(271) noundef nonnull %61, i32 noundef 4) #5, !dbg !2500
  %65 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %61, ptr noundef nonnull %17, i32 noundef 4) #5, !dbg !2501
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2495)
  call void @llvm.lifetime.end.p0(ptr nonnull %17) #6, !dbg !2502
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !2503
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 64, !dbg !2504
  %68 = getelementptr inbounds nuw i32, ptr addrspace(271) %67, i32 %1, !dbg !2505
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2414, ptr %16, !DIExpression(), !2506)
    #dbg_value(ptr %66, !2430, !DIExpression(), !2506)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2506)
    #dbg_value(i32 4, !2432, !DIExpression(), !2506)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #6, !dbg !2508
    #dbg_value(i32 0, !2433, !DIExpression(), !2506)
  %69 = addrspacecast ptr %66 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2506)
    #dbg_value(i32 0, !2433, !DIExpression(), !2506)
    #dbg_value(i32 4, !2434, !DIExpression(), !2509)
  %70 = call i32 @memcpy(ptr noundef nonnull %16, ptr addrspace(271) noundef %69, i32 noundef 4) #5, !dbg !2510
  %71 = call i32 @memcpy(ptr addrspace(271) noundef %69, ptr addrspace(271) noundef nonnull %68, i32 noundef 4) #5, !dbg !2511
  %72 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %68, ptr noundef nonnull %16, i32 noundef 4) #5, !dbg !2512
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2506)
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #6, !dbg !2513
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !2514
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 72, !dbg !2515
  %75 = getelementptr inbounds nuw i32, ptr addrspace(271) %74, i32 %1, !dbg !2516
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2413, ptr %15, !DIExpression(), !2517)
    #dbg_value(ptr %73, !2430, !DIExpression(), !2517)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2517)
    #dbg_value(i32 4, !2432, !DIExpression(), !2517)
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #6, !dbg !2519
    #dbg_value(i32 0, !2433, !DIExpression(), !2517)
  %76 = addrspacecast ptr %73 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2517)
    #dbg_value(i32 0, !2433, !DIExpression(), !2517)
    #dbg_value(i32 4, !2434, !DIExpression(), !2520)
  %77 = call i32 @memcpy(ptr noundef nonnull %15, ptr addrspace(271) noundef %76, i32 noundef 4) #5, !dbg !2521
  %78 = call i32 @memcpy(ptr addrspace(271) noundef %76, ptr addrspace(271) noundef nonnull %75, i32 noundef 4) #5, !dbg !2522
  %79 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %75, ptr noundef nonnull %15, i32 noundef 4) #5, !dbg !2523
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2517)
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #6, !dbg !2524
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !2525
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 80, !dbg !2526
  %82 = getelementptr inbounds nuw i32, ptr addrspace(271) %81, i32 %1, !dbg !2527
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2412, ptr %14, !DIExpression(), !2528)
    #dbg_value(ptr %80, !2430, !DIExpression(), !2528)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2528)
    #dbg_value(i32 4, !2432, !DIExpression(), !2528)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #6, !dbg !2530
    #dbg_value(i32 0, !2433, !DIExpression(), !2528)
  %83 = addrspacecast ptr %80 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2528)
    #dbg_value(i32 0, !2433, !DIExpression(), !2528)
    #dbg_value(i32 4, !2434, !DIExpression(), !2531)
  %84 = call i32 @memcpy(ptr noundef nonnull %14, ptr addrspace(271) noundef %83, i32 noundef 4) #5, !dbg !2532
  %85 = call i32 @memcpy(ptr addrspace(271) noundef %83, ptr addrspace(271) noundef nonnull %82, i32 noundef 4) #5, !dbg !2533
  %86 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %82, ptr noundef nonnull %14, i32 noundef 4) #5, !dbg !2534
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2528)
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #6, !dbg !2535
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !2536
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 88, !dbg !2537
  %89 = getelementptr inbounds nuw i32, ptr addrspace(271) %88, i32 %1, !dbg !2538
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2411, ptr %13, !DIExpression(), !2539)
    #dbg_value(ptr %87, !2430, !DIExpression(), !2539)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2539)
    #dbg_value(i32 4, !2432, !DIExpression(), !2539)
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #6, !dbg !2541
    #dbg_value(i32 0, !2433, !DIExpression(), !2539)
  %90 = addrspacecast ptr %87 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2539)
    #dbg_value(i32 0, !2433, !DIExpression(), !2539)
    #dbg_value(i32 4, !2434, !DIExpression(), !2542)
  %91 = call i32 @memcpy(ptr noundef nonnull %13, ptr addrspace(271) noundef %90, i32 noundef 4) #5, !dbg !2543
  %92 = call i32 @memcpy(ptr addrspace(271) noundef %90, ptr addrspace(271) noundef nonnull %89, i32 noundef 4) #5, !dbg !2544
  %93 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %89, ptr noundef nonnull %13, i32 noundef 4) #5, !dbg !2545
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2539)
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #6, !dbg !2546
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2547
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 96, !dbg !2548
  %96 = getelementptr inbounds nuw i32, ptr addrspace(271) %95, i32 %1, !dbg !2549
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2410, ptr %12, !DIExpression(), !2550)
    #dbg_value(ptr %94, !2430, !DIExpression(), !2550)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2550)
    #dbg_value(i32 4, !2432, !DIExpression(), !2550)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #6, !dbg !2552
    #dbg_value(i32 0, !2433, !DIExpression(), !2550)
  %97 = addrspacecast ptr %94 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2550)
    #dbg_value(i32 0, !2433, !DIExpression(), !2550)
    #dbg_value(i32 4, !2434, !DIExpression(), !2553)
  %98 = call i32 @memcpy(ptr noundef nonnull %12, ptr addrspace(271) noundef %97, i32 noundef 4) #5, !dbg !2554
  %99 = call i32 @memcpy(ptr addrspace(271) noundef %97, ptr addrspace(271) noundef nonnull %96, i32 noundef 4) #5, !dbg !2555
  %100 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %96, ptr noundef nonnull %12, i32 noundef 4) #5, !dbg !2556
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2550)
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #6, !dbg !2557
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 44, !dbg !2558
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 104, !dbg !2559
  %103 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %102, i32 %1, !dbg !2560
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2409, ptr %11, !DIExpression(), !2561)
    #dbg_value(ptr %101, !2430, !DIExpression(), !2561)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2561)
    #dbg_value(i32 24, !2432, !DIExpression(), !2561)
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #6, !dbg !2563
    #dbg_value(i32 0, !2433, !DIExpression(), !2561)
  %104 = addrspacecast ptr %101 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2561)
    #dbg_value(i32 0, !2433, !DIExpression(), !2561)
    #dbg_value(i32 24, !2434, !DIExpression(), !2564)
  %105 = call i32 @memcpy(ptr noundef nonnull %11, ptr addrspace(271) noundef %104, i32 noundef 24) #5, !dbg !2565
  %106 = call i32 @memcpy(ptr addrspace(271) noundef %104, ptr addrspace(271) noundef nonnull %103, i32 noundef 24) #5, !dbg !2566
  %107 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %103, ptr noundef nonnull %11, i32 noundef 24) #5, !dbg !2567
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2561)
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #6, !dbg !2568
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !2569
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 152, !dbg !2570
  %110 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %109, i32 %1, !dbg !2571
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2408, ptr %10, !DIExpression(), !2572)
    #dbg_value(ptr %108, !2430, !DIExpression(), !2572)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2572)
    #dbg_value(i32 24, !2432, !DIExpression(), !2572)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #6, !dbg !2574
    #dbg_value(i32 0, !2433, !DIExpression(), !2572)
  %111 = addrspacecast ptr %108 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2572)
    #dbg_value(i32 0, !2433, !DIExpression(), !2572)
    #dbg_value(i32 24, !2434, !DIExpression(), !2575)
  %112 = call i32 @memcpy(ptr noundef nonnull %10, ptr addrspace(271) noundef %111, i32 noundef 24) #5, !dbg !2576
  %113 = call i32 @memcpy(ptr addrspace(271) noundef %111, ptr addrspace(271) noundef nonnull %110, i32 noundef 24) #5, !dbg !2577
  %114 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %110, ptr noundef nonnull %10, i32 noundef 24) #5, !dbg !2578
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2572)
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #6, !dbg !2579
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 92, !dbg !2580
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 200, !dbg !2581
  %117 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %116, i32 %1, !dbg !2582
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2407, ptr %9, !DIExpression(), !2583)
    #dbg_value(ptr %115, !2430, !DIExpression(), !2583)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2583)
    #dbg_value(i32 24, !2432, !DIExpression(), !2583)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #6, !dbg !2585
    #dbg_value(i32 0, !2433, !DIExpression(), !2583)
  %118 = addrspacecast ptr %115 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2583)
    #dbg_value(i32 0, !2433, !DIExpression(), !2583)
    #dbg_value(i32 24, !2434, !DIExpression(), !2586)
  %119 = call i32 @memcpy(ptr noundef nonnull %9, ptr addrspace(271) noundef %118, i32 noundef 24) #5, !dbg !2587
  %120 = call i32 @memcpy(ptr addrspace(271) noundef %118, ptr addrspace(271) noundef nonnull %117, i32 noundef 24) #5, !dbg !2588
  %121 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %117, ptr noundef nonnull %9, i32 noundef 24) #5, !dbg !2589
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2583)
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #6, !dbg !2590
  %122 = getelementptr inbounds nuw i8, ptr %0, i64 116, !dbg !2591
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 248, !dbg !2592
  %124 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %123, i32 %1, !dbg !2593
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2406, ptr %8, !DIExpression(), !2594)
    #dbg_value(ptr %122, !2430, !DIExpression(), !2594)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2594)
    #dbg_value(i32 24, !2432, !DIExpression(), !2594)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #6, !dbg !2596
    #dbg_value(i32 0, !2433, !DIExpression(), !2594)
  %125 = addrspacecast ptr %122 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2594)
    #dbg_value(i32 0, !2433, !DIExpression(), !2594)
    #dbg_value(i32 24, !2434, !DIExpression(), !2597)
  %126 = call i32 @memcpy(ptr noundef nonnull %8, ptr addrspace(271) noundef %125, i32 noundef 24) #5, !dbg !2598
  %127 = call i32 @memcpy(ptr addrspace(271) noundef %125, ptr addrspace(271) noundef nonnull %124, i32 noundef 24) #5, !dbg !2599
  %128 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %124, ptr noundef nonnull %8, i32 noundef 24) #5, !dbg !2600
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2594)
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #6, !dbg !2601
  %129 = getelementptr inbounds nuw i8, ptr %0, i64 140, !dbg !2602
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 296, !dbg !2603
  %131 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %130, i32 %1, !dbg !2604
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2405, ptr %7, !DIExpression(), !2605)
    #dbg_value(ptr %129, !2430, !DIExpression(), !2605)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2605)
    #dbg_value(i32 24, !2432, !DIExpression(), !2605)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #6, !dbg !2607
    #dbg_value(i32 0, !2433, !DIExpression(), !2605)
  %132 = addrspacecast ptr %129 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2605)
    #dbg_value(i32 0, !2433, !DIExpression(), !2605)
    #dbg_value(i32 24, !2434, !DIExpression(), !2608)
  %133 = call i32 @memcpy(ptr noundef nonnull %7, ptr addrspace(271) noundef %132, i32 noundef 24) #5, !dbg !2609
  %134 = call i32 @memcpy(ptr addrspace(271) noundef %132, ptr addrspace(271) noundef nonnull %131, i32 noundef 24) #5, !dbg !2610
  %135 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %131, ptr noundef nonnull %7, i32 noundef 24) #5, !dbg !2611
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2605)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #6, !dbg !2612
  %136 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !2613
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 368, !dbg !2614
  %138 = getelementptr inbounds nuw i16, ptr addrspace(271) %137, i32 %1, !dbg !2615
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2404, ptr %6, !DIExpression(), !2616)
    #dbg_value(ptr %136, !2430, !DIExpression(), !2616)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2616)
    #dbg_value(i32 2, !2432, !DIExpression(), !2616)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #6, !dbg !2618
    #dbg_value(i32 0, !2433, !DIExpression(), !2616)
  %139 = addrspacecast ptr %136 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2616)
    #dbg_value(i32 0, !2433, !DIExpression(), !2616)
    #dbg_value(i32 2, !2434, !DIExpression(), !2619)
  %140 = call i32 @memcpy(ptr noundef nonnull %6, ptr addrspace(271) noundef %139, i32 noundef 2) #5, !dbg !2620
  %141 = call i32 @memcpy(ptr addrspace(271) noundef %139, ptr addrspace(271) noundef nonnull %138, i32 noundef 2) #5, !dbg !2621
  %142 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %138, ptr noundef nonnull %6, i32 noundef 2) #5, !dbg !2622
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2616)
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #6, !dbg !2623
  %143 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !2624
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 372, !dbg !2625
  %145 = getelementptr inbounds nuw [2 x i32], ptr addrspace(271) %144, i32 %1, !dbg !2626
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2403, ptr %5, !DIExpression(), !2627)
    #dbg_value(ptr %143, !2430, !DIExpression(), !2627)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2627)
    #dbg_value(i32 8, !2432, !DIExpression(), !2627)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #6, !dbg !2629
    #dbg_value(i32 0, !2433, !DIExpression(), !2627)
  %146 = addrspacecast ptr %143 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2627)
    #dbg_value(i32 0, !2433, !DIExpression(), !2627)
    #dbg_value(i32 8, !2434, !DIExpression(), !2630)
  %147 = call i32 @memcpy(ptr noundef nonnull %5, ptr addrspace(271) noundef %146, i32 noundef 8) #5, !dbg !2631
  %148 = call i32 @memcpy(ptr addrspace(271) noundef %146, ptr addrspace(271) noundef nonnull %145, i32 noundef 8) #5, !dbg !2632
  %149 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %145, ptr noundef nonnull %5, i32 noundef 8) #5, !dbg !2633
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2627)
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #6, !dbg !2634
  %150 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !2635
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 388, !dbg !2636
  %152 = getelementptr inbounds nuw float, ptr addrspace(271) %151, i32 %1, !dbg !2637
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2402, ptr %4, !DIExpression(), !2638)
    #dbg_value(ptr %150, !2430, !DIExpression(), !2638)
    #dbg_value(ptr poison, !2431, !DIExpression(), !2638)
    #dbg_value(i32 4, !2432, !DIExpression(), !2638)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #6, !dbg !2640
    #dbg_value(i32 0, !2433, !DIExpression(), !2638)
  %153 = addrspacecast ptr %150 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2638)
    #dbg_value(i32 0, !2433, !DIExpression(), !2638)
    #dbg_value(i32 4, !2434, !DIExpression(), !2641)
  %154 = call i32 @memcpy(ptr noundef nonnull %4, ptr addrspace(271) noundef %153, i32 noundef 4) #5, !dbg !2642
  %155 = call i32 @memcpy(ptr addrspace(271) noundef %153, ptr addrspace(271) noundef nonnull %152, i32 noundef 4) #5, !dbg !2643
  %156 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %152, ptr noundef nonnull %4, i32 noundef 4) #5, !dbg !2644
    #dbg_value(i32 0, !2433, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !2638)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #6, !dbg !2645
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !2646
  %158 = getelementptr inbounds nuw [160 x i16], ptr @sTechniqueName, i64 %25, !dbg !2647
    #dbg_assign(i1 poison, !2425, !DIExpression(), !2401, ptr %3, !DIExpression(), !2648)
    #dbg_value(ptr %157, !2430, !DIExpression(), !2648)
    #dbg_value(ptr %158, !2431, !DIExpression(), !2648)
    #dbg_value(i32 320, !2432, !DIExpression(), !2648)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !2650
    #dbg_value(i32 0, !2433, !DIExpression(), !2648)
  %159 = addrspacecast ptr %157 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2648)
  %160 = addrspacecast ptr %158 to ptr addrspace(271)
    #dbg_value(i32 0, !2433, !DIExpression(), !2648)
    #dbg_value(i32 64, !2434, !DIExpression(), !2651)
  %161 = call i32 @memcpy(ptr noundef nonnull %3, ptr addrspace(271) noundef %159, i32 noundef 64) #5, !dbg !2652
  %162 = call i32 @memcpy(ptr addrspace(271) noundef %159, ptr addrspace(271) noundef %160, i32 noundef 64) #5, !dbg !2653
  %163 = call i32 @memcpy(ptr addrspace(271) noundef %160, ptr noundef nonnull %3, i32 noundef 64) #5, !dbg !2654
    #dbg_value(i32 64, !2433, !DIExpression(), !2648)
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 64, !dbg !2655
  %165 = call i32 @memcpy(ptr noundef nonnull %3, ptr addrspace(271) noundef nonnull %164, i32 noundef 64) #5, !dbg !2652
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 64, !dbg !2656
  %167 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %164, ptr addrspace(271) noundef nonnull %166, i32 noundef 64) #5, !dbg !2653
  %168 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %166, ptr noundef nonnull %3, i32 noundef 64) #5, !dbg !2654
    #dbg_value(i32 128, !2433, !DIExpression(), !2648)
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 128, !dbg !2655
  %170 = call i32 @memcpy(ptr noundef nonnull %3, ptr addrspace(271) noundef nonnull %169, i32 noundef 64) #5, !dbg !2652
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 128, !dbg !2656
  %172 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %169, ptr addrspace(271) noundef nonnull %171, i32 noundef 64) #5, !dbg !2653
  %173 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %171, ptr noundef nonnull %3, i32 noundef 64) #5, !dbg !2654
    #dbg_value(i32 192, !2433, !DIExpression(), !2648)
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 192, !dbg !2655
  %175 = call i32 @memcpy(ptr noundef nonnull %3, ptr addrspace(271) noundef nonnull %174, i32 noundef 64) #5, !dbg !2652
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 192, !dbg !2656
  %177 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %174, ptr addrspace(271) noundef nonnull %176, i32 noundef 64) #5, !dbg !2653
  %178 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %176, ptr noundef nonnull %3, i32 noundef 64) #5, !dbg !2654
    #dbg_value(i32 256, !2433, !DIExpression(), !2648)
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 256, !dbg !2655
  %180 = call i32 @memcpy(ptr noundef nonnull %3, ptr addrspace(271) noundef nonnull %179, i32 noundef 64) #5, !dbg !2652
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 256, !dbg !2656
  %182 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %179, ptr addrspace(271) noundef nonnull %181, i32 noundef 64) #5, !dbg !2653
  %183 = call i32 @memcpy(ptr addrspace(271) noundef nonnull %181, ptr noundef nonnull %3, i32 noundef 64) #5, !dbg !2654
    #dbg_value(i32 320, !2433, !DIExpression(), !2648)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !2657
  ret void, !dbg !2658
}

; Function Attrs: noimplicitfloat
declare !dbg !2659 dso_local void @Port_HudComboFeed(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2660 dso_local void @Vu0Cur_Push() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2661 dso_local void @Mtx_StoreIdentity(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2665 dso_local void @Vu0Cur_MulMtx(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2666 dso_local void @Port_GsMarkerForce(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2669 dso_local void @HudNode_Update(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2670 dso_local void @HudNode_Draw(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !2671 dso_local void @Vu0Cur_Pop() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_Init(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2672 {
    #dbg_value(ptr %0, !2677, !DIExpression(), !2682)
    #dbg_value(ptr %1, !2678, !DIExpression(), !2682)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 396, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !2683
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2684
  store ptr addrspace(271) %4, ptr @gHudCombo, align 4, !dbg !2685
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 396) #5, !dbg !2686
  %6 = tail call ptr @Heap_Alloc(i32 noundef 560, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !2687
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2688
  %8 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2689
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !2690
  store ptr addrspace(271) %7, ptr addrspace(271) %9, align 4, !dbg !2691
  %10 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2692
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !2693
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2693
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2692
  %14 = tail call ptr @memset(ptr noundef %13, i32 noundef 0, i32 noundef 560) #5, !dbg !2694
  %15 = tail call ptr @Heap_Alloc(i32 noundef 336, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !2695
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !2696
  %17 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2697
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !2698
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !2699
  %19 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2700
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !2701
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2701
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2700
  %23 = tail call ptr @memset(ptr noundef %22, i32 noundef 0, i32 noundef 336) #5, !dbg !2702
    #dbg_value(i32 0, !2679, !DIExpression(), !2682)
    #dbg_value(i32 0, !2679, !DIExpression(), !2682)
  %24 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2703
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 48, !dbg !2706
  store i32 -1, ptr addrspace(271) %25, align 4, !dbg !2707
  %26 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2708
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !2709
  store i32 -1, ptr addrspace(271) %27, align 4, !dbg !2710
  %28 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2711
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 40, !dbg !2712
  store i32 -1, ptr addrspace(271) %29, align 4, !dbg !2713
  %30 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2714
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 24, !dbg !2715
  store i32 10, ptr addrspace(271) %31, align 4, !dbg !2716
  %32 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2717
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 32, !dbg !2718
  store i32 10, ptr addrspace(271) %33, align 4, !dbg !2719
    #dbg_value(i32 1, !2679, !DIExpression(), !2682)
  %34 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2703
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 52, !dbg !2703
  store i32 -1, ptr addrspace(271) %35, align 4, !dbg !2720
  %36 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2708
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 20, !dbg !2708
  store i32 -1, ptr addrspace(271) %37, align 4, !dbg !2721
  %38 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2711
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 44, !dbg !2711
  store i32 -1, ptr addrspace(271) %39, align 4, !dbg !2722
  %40 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2714
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 28, !dbg !2714
  store i32 10, ptr addrspace(271) %41, align 4, !dbg !2723
  %42 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2717
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 36, !dbg !2717
  store i32 10, ptr addrspace(271) %43, align 4, !dbg !2724
    #dbg_value(i32 2, !2679, !DIExpression(), !2682)
  %44 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2725
  %45 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2726
  store ptr addrspace(271) %44, ptr addrspace(271) %45, align 4, !dbg !2727
  %46 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2728
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 4, !dbg !2729
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !2729
    #dbg_value(ptr addrspace(271) %48, !2680, !DIExpression(), !2682)
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !2730
  tail call void @HudSprite_InitTex(ptr noundef %49, ptr noundef %1, i32 noundef 2, i32 noundef 0) #5, !dbg !2731
  tail call void @HudSprite_Show(ptr noundef %49, i32 noundef 0) #5, !dbg !2732
  %50 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2733
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 4, !dbg !2734
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !2734
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 28, !dbg !2735
    #dbg_value(ptr addrspace(271) %53, !2680, !DIExpression(), !2682)
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !2736
  tail call void @HudSprite_InitPlain(ptr noundef %54, i8 noundef -128, i8 noundef -128, i8 noundef -128, i8 noundef -128) #5, !dbg !2737
  tail call void @HudSprite_SetRect(ptr noundef %54, i32 noundef 0, i32 noundef 128, i32 noundef 0, i32 noundef 32) #5, !dbg !2738
  tail call void @HudSprite_Show(ptr noundef %54, i32 noundef 0) #5, !dbg !2739
  %55 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2740
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 4, !dbg !2741
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !2741
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 56, !dbg !2742
    #dbg_value(ptr addrspace(271) %58, !2680, !DIExpression(), !2682)
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !2743
  tail call void @HudSprite_InitTex(ptr noundef %59, ptr noundef %1, i32 noundef 2, i32 noundef 0) #5, !dbg !2744
  tail call void @HudSprite_SetRect(ptr noundef %59, i32 noundef 0, i32 noundef 128, i32 noundef 0, i32 noundef 32) #5, !dbg !2745
  tail call void @HudSprite_SetUv(ptr noundef %59, i32 noundef 0, i32 noundef 128, i32 noundef 32, i32 noundef 64) #5, !dbg !2746
  tail call void @HudSprite_Show(ptr noundef %59, i32 noundef 0) #5, !dbg !2747
  %60 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2748
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 4, !dbg !2749
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !2749
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 84, !dbg !2750
    #dbg_value(ptr addrspace(271) %63, !2680, !DIExpression(), !2682)
  %64 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !2751
  tail call void @HudSprite_InitTex(ptr noundef %64, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2752
  tail call void @HudSprite_Show(ptr noundef %64, i32 noundef 0) #5, !dbg !2753
  %65 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2754
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 4, !dbg !2755
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !2755
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 112, !dbg !2756
    #dbg_value(ptr addrspace(271) %68, !2680, !DIExpression(), !2682)
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !2757
  tail call void @HudSprite_InitTex(ptr noundef %69, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2758
  tail call void @HudSprite_Show(ptr noundef %69, i32 noundef 0) #5, !dbg !2759
  %70 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2760
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 4, !dbg !2761
  %72 = load ptr addrspace(271), ptr addrspace(271) %71, align 4, !dbg !2761
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 140, !dbg !2762
    #dbg_value(ptr addrspace(271) %73, !2680, !DIExpression(), !2682)
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !2763
  tail call void @HudSprite_InitTex(ptr noundef %74, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2764
  tail call void @HudSprite_Show(ptr noundef %74, i32 noundef 0) #5, !dbg !2765
  %75 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2766
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 4, !dbg !2767
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !2767
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 168, !dbg !2768
    #dbg_value(ptr addrspace(271) %78, !2680, !DIExpression(), !2682)
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !2769
  tail call void @HudSprite_InitTex(ptr noundef %79, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2770
  tail call void @HudSprite_Show(ptr noundef %79, i32 noundef 0) #5, !dbg !2771
  %80 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2772
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 4, !dbg !2773
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !2773
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 196, !dbg !2774
    #dbg_value(ptr addrspace(271) %83, !2680, !DIExpression(), !2682)
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !2775
  tail call void @HudSprite_InitTex(ptr noundef %84, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2776
  tail call void @HudSprite_Show(ptr noundef %84, i32 noundef 0) #5, !dbg !2777
  %85 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2778
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 4, !dbg !2779
  %87 = load ptr addrspace(271), ptr addrspace(271) %86, align 4, !dbg !2779
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 224, !dbg !2780
    #dbg_value(ptr addrspace(271) %88, !2680, !DIExpression(), !2682)
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !2781
  tail call void @HudSprite_InitTex(ptr noundef %89, ptr noundef %1, i32 noundef 2, i32 noundef 0) #5, !dbg !2782
  tail call void @HudSprite_SetRect(ptr noundef %89, i32 noundef 0, i32 noundef 128, i32 noundef -30, i32 noundef 2) #5, !dbg !2783
  tail call void @HudSprite_SetUv(ptr noundef %89, i32 noundef 0, i32 noundef 128, i32 noundef 2, i32 noundef 32) #5, !dbg !2784
  tail call void @HudSprite_Show(ptr noundef %89, i32 noundef 0) #5, !dbg !2785
  %90 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2786
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 4, !dbg !2787
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 4, !dbg !2787
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 252, !dbg !2788
    #dbg_value(ptr addrspace(271) %93, !2680, !DIExpression(), !2682)
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !2789
  tail call void @HudSprite_InitTex(ptr noundef %94, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2790
  tail call void @HudSprite_Show(ptr noundef %94, i32 noundef 0) #5, !dbg !2791
  %95 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2792
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 4, !dbg !2793
  %97 = load ptr addrspace(271), ptr addrspace(271) %96, align 4, !dbg !2793
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 280, !dbg !2794
    #dbg_value(ptr addrspace(271) %98, !2680, !DIExpression(), !2682)
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !2795
  tail call void @HudSprite_InitTex(ptr noundef %99, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2796
  tail call void @HudSprite_Show(ptr noundef %99, i32 noundef 0) #5, !dbg !2797
  %100 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2798
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 4, !dbg !2799
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !2799
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 308, !dbg !2800
    #dbg_value(ptr addrspace(271) %103, !2680, !DIExpression(), !2682)
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !2801
  tail call void @HudSprite_InitTex(ptr noundef %104, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2802
  tail call void @HudSprite_Show(ptr noundef %104, i32 noundef 0) #5, !dbg !2803
    #dbg_value(i32 12, !2679, !DIExpression(), !2682)
    #dbg_value(i32 12, !2679, !DIExpression(), !2682)
  %105 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2804
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 4, !dbg !2807
  %107 = load ptr addrspace(271), ptr addrspace(271) %106, align 4, !dbg !2807
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 336, !dbg !2808
    #dbg_value(ptr addrspace(271) %108, !2680, !DIExpression(), !2682)
  %109 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !2809
  tail call void @HudSprite_InitTex(ptr noundef %109, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2810
  tail call void @HudSprite_Show(ptr noundef %109, i32 noundef 0) #5, !dbg !2811
    #dbg_value(i32 13, !2679, !DIExpression(), !2682)
  %110 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2804
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 4, !dbg !2807
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !2807
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 364, !dbg !2812
    #dbg_value(ptr addrspace(271) %113, !2680, !DIExpression(), !2682)
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !2809
  tail call void @HudSprite_InitTex(ptr noundef %114, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2810
  tail call void @HudSprite_Show(ptr noundef %114, i32 noundef 0) #5, !dbg !2811
    #dbg_value(i32 14, !2679, !DIExpression(), !2682)
  %115 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2804
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 4, !dbg !2807
  %117 = load ptr addrspace(271), ptr addrspace(271) %116, align 4, !dbg !2807
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 392, !dbg !2813
    #dbg_value(ptr addrspace(271) %118, !2680, !DIExpression(), !2682)
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !2809
  tail call void @HudSprite_InitTex(ptr noundef %119, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2810
  tail call void @HudSprite_Show(ptr noundef %119, i32 noundef 0) #5, !dbg !2811
    #dbg_value(i32 15, !2679, !DIExpression(), !2682)
  %120 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2804
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 4, !dbg !2807
  %122 = load ptr addrspace(271), ptr addrspace(271) %121, align 4, !dbg !2807
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 420, !dbg !2814
    #dbg_value(ptr addrspace(271) %123, !2680, !DIExpression(), !2682)
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !2809
  tail call void @HudSprite_InitTex(ptr noundef %124, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2810
  tail call void @HudSprite_Show(ptr noundef %124, i32 noundef 0) #5, !dbg !2811
    #dbg_value(i32 16, !2679, !DIExpression(), !2682)
  %125 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2804
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 4, !dbg !2807
  %127 = load ptr addrspace(271), ptr addrspace(271) %126, align 4, !dbg !2807
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 448, !dbg !2815
    #dbg_value(ptr addrspace(271) %128, !2680, !DIExpression(), !2682)
  %129 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !2809
  tail call void @HudSprite_InitTex(ptr noundef %129, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2810
  tail call void @HudSprite_Show(ptr noundef %129, i32 noundef 0) #5, !dbg !2811
    #dbg_value(i32 17, !2679, !DIExpression(), !2682)
  %130 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2804
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 4, !dbg !2807
  %132 = load ptr addrspace(271), ptr addrspace(271) %131, align 4, !dbg !2807
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 476, !dbg !2816
    #dbg_value(ptr addrspace(271) %133, !2680, !DIExpression(), !2682)
  %134 = addrspacecast ptr addrspace(271) %133 to ptr, !dbg !2809
  tail call void @HudSprite_InitTex(ptr noundef %134, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2810
  tail call void @HudSprite_Show(ptr noundef %134, i32 noundef 0) #5, !dbg !2811
    #dbg_value(i32 18, !2679, !DIExpression(), !2682)
  %135 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2804
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 4, !dbg !2807
  %137 = load ptr addrspace(271), ptr addrspace(271) %136, align 4, !dbg !2807
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 504, !dbg !2817
    #dbg_value(ptr addrspace(271) %138, !2680, !DIExpression(), !2682)
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !2809
  tail call void @HudSprite_InitTex(ptr noundef %139, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2810
  tail call void @HudSprite_Show(ptr noundef %139, i32 noundef 0) #5, !dbg !2811
    #dbg_value(i32 19, !2679, !DIExpression(), !2682)
  %140 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2804
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 4, !dbg !2807
  %142 = load ptr addrspace(271), ptr addrspace(271) %141, align 4, !dbg !2807
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 532, !dbg !2818
    #dbg_value(ptr addrspace(271) %143, !2680, !DIExpression(), !2682)
  %144 = addrspacecast ptr addrspace(271) %143 to ptr, !dbg !2809
  tail call void @HudSprite_InitTex(ptr noundef %144, ptr noundef %1, i32 noundef 0, i32 noundef 0) #5, !dbg !2810
  tail call void @HudSprite_Show(ptr noundef %144, i32 noundef 0) #5, !dbg !2811
    #dbg_value(i32 20, !2679, !DIExpression(), !2682)
  %145 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2819
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 8, !dbg !2820
  %147 = load ptr addrspace(271), ptr addrspace(271) %146, align 4, !dbg !2820
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 112, !dbg !2821
    #dbg_value(ptr addrspace(271) %148, !2681, !DIExpression(), !2682)
  %149 = addrspacecast ptr addrspace(271) %148 to ptr, !dbg !2822
  tail call void @HudNode_SetPos(ptr noundef %149, i32 noundef 0, i32 noundef 16) #5, !dbg !2823
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 144, !dbg !2824
  store i32 1, ptr addrspace(271) %150, align 4, !dbg !2825
  %151 = tail call ptr @Heap_Alloc(i32 noundef 4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !2826
  %152 = addrspacecast ptr %151 to ptr addrspace(271), !dbg !2827
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 148, !dbg !2828
  store ptr addrspace(271) %152, ptr addrspace(271) %153, align 4, !dbg !2829
  %154 = load i32, ptr addrspace(271) %150, align 4, !dbg !2830
  %155 = shl i32 %154, 2, !dbg !2831
  %156 = tail call ptr @memset(ptr noundef %151, i32 noundef 0, i32 noundef %155) #5, !dbg !2832
  %157 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2833
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 4, !dbg !2834
  %159 = load ptr addrspace(271), ptr addrspace(271) %158, align 4, !dbg !2834
  %160 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !2835
  store ptr addrspace(271) %159, ptr addrspace(271) %160, align 4, !dbg !2836
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 160, !dbg !2837
  store ptr addrspace(271) addrspacecast (ptr @HudCombo_UpdateMessage to ptr addrspace(271)), ptr addrspace(271) %161, align 4, !dbg !2838
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 164, !dbg !2839
  store ptr addrspace(271) addrspacecast (ptr @HudCombo_DrawSprites to ptr addrspace(271)), ptr addrspace(271) %162, align 4, !dbg !2840
  %163 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2841
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 8, !dbg !2842
  %165 = load ptr addrspace(271), ptr addrspace(271) %164, align 4, !dbg !2842
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 168, !dbg !2843
    #dbg_value(ptr addrspace(271) %166, !2681, !DIExpression(), !2682)
  %167 = addrspacecast ptr addrspace(271) %166 to ptr, !dbg !2844
  tail call void @HudNode_SetPos(ptr noundef %167, i32 noundef 0, i32 noundef 4) #5, !dbg !2845
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 200, !dbg !2846
  store i32 1, ptr addrspace(271) %168, align 4, !dbg !2847
  %169 = tail call ptr @Heap_Alloc(i32 noundef 4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !2848
  %170 = addrspacecast ptr %169 to ptr addrspace(271), !dbg !2849
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 204, !dbg !2850
  store ptr addrspace(271) %170, ptr addrspace(271) %171, align 4, !dbg !2851
  %172 = load i32, ptr addrspace(271) %168, align 4, !dbg !2852
  %173 = shl i32 %172, 2, !dbg !2853
  %174 = tail call ptr @memset(ptr noundef %169, i32 noundef 0, i32 noundef %173) #5, !dbg !2854
  %175 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2855
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 4, !dbg !2856
  %177 = load ptr addrspace(271), ptr addrspace(271) %176, align 4, !dbg !2856
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 28, !dbg !2857
  %179 = load ptr addrspace(271), ptr addrspace(271) %171, align 4, !dbg !2858
  store ptr addrspace(271) %178, ptr addrspace(271) %179, align 4, !dbg !2859
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 216, !dbg !2860
  store ptr addrspace(271) addrspacecast (ptr @HudCombo_UpdateText to ptr addrspace(271)), ptr addrspace(271) %180, align 4, !dbg !2861
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 220, !dbg !2862
  store ptr addrspace(271) addrspacecast (ptr @HudCombo_StoreTextPos to ptr addrspace(271)), ptr addrspace(271) %181, align 4, !dbg !2863
  %182 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2864
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 8, !dbg !2865
  %184 = load ptr addrspace(271), ptr addrspace(271) %183, align 4, !dbg !2865
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 224, !dbg !2866
    #dbg_value(ptr addrspace(271) %185, !2681, !DIExpression(), !2682)
  %186 = addrspacecast ptr addrspace(271) %185 to ptr, !dbg !2867
  tail call void @HudNode_SetPos(ptr noundef %186, i32 noundef 0, i32 noundef 80) #5, !dbg !2868
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 256, !dbg !2869
  store i32 11, ptr addrspace(271) %187, align 4, !dbg !2870
  %188 = tail call ptr @Heap_Alloc(i32 noundef 44, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !2871
  %189 = addrspacecast ptr %188 to ptr addrspace(271), !dbg !2872
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 260, !dbg !2873
  store ptr addrspace(271) %189, ptr addrspace(271) %190, align 4, !dbg !2874
  %191 = load i32, ptr addrspace(271) %187, align 4, !dbg !2875
  %192 = shl i32 %191, 2, !dbg !2876
  %193 = tail call ptr @memset(ptr noundef %188, i32 noundef 0, i32 noundef %192) #5, !dbg !2877
  %194 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2878
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 4, !dbg !2879
  %196 = load ptr addrspace(271), ptr addrspace(271) %195, align 4, !dbg !2879
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 56, !dbg !2880
  %198 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !2881
  store ptr addrspace(271) %197, ptr addrspace(271) %198, align 4, !dbg !2882
  %199 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2883
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 4, !dbg !2884
  %201 = load ptr addrspace(271), ptr addrspace(271) %200, align 4, !dbg !2884
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 84, !dbg !2885
  %203 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !2886
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 4, !dbg !2887
  store ptr addrspace(271) %202, ptr addrspace(271) %204, align 4, !dbg !2888
  %205 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2889
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 4, !dbg !2890
  %207 = load ptr addrspace(271), ptr addrspace(271) %206, align 4, !dbg !2890
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 112, !dbg !2891
  %209 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !2892
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 8, !dbg !2893
  store ptr addrspace(271) %208, ptr addrspace(271) %210, align 4, !dbg !2894
  %211 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2895
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 4, !dbg !2896
  %213 = load ptr addrspace(271), ptr addrspace(271) %212, align 4, !dbg !2896
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 140, !dbg !2897
  %215 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !2898
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 12, !dbg !2899
  store ptr addrspace(271) %214, ptr addrspace(271) %216, align 4, !dbg !2900
  %217 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2901
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 4, !dbg !2902
  %219 = load ptr addrspace(271), ptr addrspace(271) %218, align 4, !dbg !2902
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 168, !dbg !2903
  %221 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !2904
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %221, i32 16, !dbg !2905
  store ptr addrspace(271) %220, ptr addrspace(271) %222, align 4, !dbg !2906
  %223 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2907
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 4, !dbg !2908
  %225 = load ptr addrspace(271), ptr addrspace(271) %224, align 4, !dbg !2908
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 196, !dbg !2909
  %227 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !2910
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 20, !dbg !2911
  store ptr addrspace(271) %226, ptr addrspace(271) %228, align 4, !dbg !2912
    #dbg_value(i32 5, !2679, !DIExpression(), !2682)
    #dbg_value(i32 5, !2679, !DIExpression(), !2682)
  %229 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2913
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 4, !dbg !2915
  %231 = load ptr addrspace(271), ptr addrspace(271) %230, align 4, !dbg !2915
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 336, !dbg !2916
  %233 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !2917
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %233, i32 24, !dbg !2918
  store ptr addrspace(271) %232, ptr addrspace(271) %234, align 4, !dbg !2919
    #dbg_value(i32 6, !2679, !DIExpression(), !2682)
  %235 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2913
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 4, !dbg !2915
  %237 = load ptr addrspace(271), ptr addrspace(271) %236, align 4, !dbg !2915
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 364, !dbg !2920
  %239 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !2917
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 28, !dbg !2918
  store ptr addrspace(271) %238, ptr addrspace(271) %240, align 4, !dbg !2921
    #dbg_value(i32 7, !2679, !DIExpression(), !2682)
  %241 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2913
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %241, i32 4, !dbg !2915
  %243 = load ptr addrspace(271), ptr addrspace(271) %242, align 4, !dbg !2915
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %243, i32 392, !dbg !2922
  %245 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !2917
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %245, i32 32, !dbg !2918
  store ptr addrspace(271) %244, ptr addrspace(271) %246, align 4, !dbg !2923
    #dbg_value(i32 8, !2679, !DIExpression(), !2682)
  %247 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2913
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 4, !dbg !2915
  %249 = load ptr addrspace(271), ptr addrspace(271) %248, align 4, !dbg !2915
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 420, !dbg !2924
  %251 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !2917
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 36, !dbg !2918
  store ptr addrspace(271) %250, ptr addrspace(271) %252, align 4, !dbg !2925
    #dbg_value(i32 9, !2679, !DIExpression(), !2682)
  %253 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2913
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %253, i32 4, !dbg !2915
  %255 = load ptr addrspace(271), ptr addrspace(271) %254, align 4, !dbg !2915
  %256 = getelementptr inbounds nuw i8, ptr addrspace(271) %255, i32 448, !dbg !2926
  %257 = load ptr addrspace(271), ptr addrspace(271) %190, align 4, !dbg !2917
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 40, !dbg !2918
  store ptr addrspace(271) %256, ptr addrspace(271) %258, align 4, !dbg !2927
    #dbg_value(i32 10, !2679, !DIExpression(), !2682)
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 272, !dbg !2928
  store ptr addrspace(271) addrspacecast (ptr @HudCombo_UpdateDamage to ptr addrspace(271)), ptr addrspace(271) %259, align 4, !dbg !2929
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 276, !dbg !2930
  store ptr addrspace(271) addrspacecast (ptr @HudCombo_DrawSprites to ptr addrspace(271)), ptr addrspace(271) %260, align 4, !dbg !2931
  tail call void @HudNode_Show(ptr noundef %186, i32 noundef 0) #5, !dbg !2932
  %261 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2933
  %262 = getelementptr inbounds nuw i8, ptr addrspace(271) %261, i32 8, !dbg !2934
  %263 = load ptr addrspace(271), ptr addrspace(271) %262, align 4, !dbg !2934
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 280, !dbg !2935
    #dbg_value(ptr addrspace(271) %264, !2681, !DIExpression(), !2682)
  %265 = addrspacecast ptr addrspace(271) %264 to ptr, !dbg !2936
  tail call void @HudNode_SetPos(ptr noundef %265, i32 noundef 0, i32 noundef 80) #5, !dbg !2937
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 312, !dbg !2938
  store i32 7, ptr addrspace(271) %266, align 4, !dbg !2939
  %267 = tail call ptr @Heap_Alloc(i32 noundef 28, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !2940
  %268 = addrspacecast ptr %267 to ptr addrspace(271), !dbg !2941
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 316, !dbg !2942
  store ptr addrspace(271) %268, ptr addrspace(271) %269, align 4, !dbg !2943
  %270 = load i32, ptr addrspace(271) %266, align 4, !dbg !2944
  %271 = shl i32 %270, 2, !dbg !2945
  %272 = tail call ptr @memset(ptr noundef %267, i32 noundef 0, i32 noundef %271) #5, !dbg !2946
  %273 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2947
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %273, i32 4, !dbg !2948
  %275 = load ptr addrspace(271), ptr addrspace(271) %274, align 4, !dbg !2948
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %275, i32 224, !dbg !2949
  %277 = load ptr addrspace(271), ptr addrspace(271) %269, align 4, !dbg !2950
  store ptr addrspace(271) %276, ptr addrspace(271) %277, align 4, !dbg !2951
  %278 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2952
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %278, i32 4, !dbg !2953
  %280 = load ptr addrspace(271), ptr addrspace(271) %279, align 4, !dbg !2953
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 252, !dbg !2954
  %282 = load ptr addrspace(271), ptr addrspace(271) %269, align 4, !dbg !2955
  %283 = getelementptr inbounds nuw i8, ptr addrspace(271) %282, i32 4, !dbg !2956
  store ptr addrspace(271) %281, ptr addrspace(271) %283, align 4, !dbg !2957
  %284 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2958
  %285 = getelementptr inbounds nuw i8, ptr addrspace(271) %284, i32 4, !dbg !2959
  %286 = load ptr addrspace(271), ptr addrspace(271) %285, align 4, !dbg !2959
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 280, !dbg !2960
  %288 = load ptr addrspace(271), ptr addrspace(271) %269, align 4, !dbg !2961
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 8, !dbg !2962
  store ptr addrspace(271) %287, ptr addrspace(271) %289, align 4, !dbg !2963
  %290 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2964
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 4, !dbg !2965
  %292 = load ptr addrspace(271), ptr addrspace(271) %291, align 4, !dbg !2965
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 308, !dbg !2966
  %294 = load ptr addrspace(271), ptr addrspace(271) %269, align 4, !dbg !2967
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %294, i32 12, !dbg !2968
  store ptr addrspace(271) %293, ptr addrspace(271) %295, align 4, !dbg !2969
    #dbg_value(i32 3, !2679, !DIExpression(), !2682)
    #dbg_value(i32 3, !2679, !DIExpression(), !2682)
  %296 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2970
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 4, !dbg !2972
  %298 = load ptr addrspace(271), ptr addrspace(271) %297, align 4, !dbg !2972
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %298, i32 476, !dbg !2973
  %300 = load ptr addrspace(271), ptr addrspace(271) %269, align 4, !dbg !2974
  %301 = getelementptr inbounds nuw i8, ptr addrspace(271) %300, i32 16, !dbg !2975
  store ptr addrspace(271) %299, ptr addrspace(271) %301, align 4, !dbg !2976
    #dbg_value(i32 4, !2679, !DIExpression(), !2682)
  %302 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2970
  %303 = getelementptr inbounds nuw i8, ptr addrspace(271) %302, i32 4, !dbg !2972
  %304 = load ptr addrspace(271), ptr addrspace(271) %303, align 4, !dbg !2972
  %305 = getelementptr inbounds nuw i8, ptr addrspace(271) %304, i32 504, !dbg !2977
  %306 = load ptr addrspace(271), ptr addrspace(271) %269, align 4, !dbg !2974
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 20, !dbg !2975
  store ptr addrspace(271) %305, ptr addrspace(271) %307, align 4, !dbg !2978
    #dbg_value(i32 5, !2679, !DIExpression(), !2682)
  %308 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2970
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %308, i32 4, !dbg !2972
  %310 = load ptr addrspace(271), ptr addrspace(271) %309, align 4, !dbg !2972
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 532, !dbg !2979
  %312 = load ptr addrspace(271), ptr addrspace(271) %269, align 4, !dbg !2974
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %312, i32 24, !dbg !2975
  store ptr addrspace(271) %311, ptr addrspace(271) %313, align 4, !dbg !2980
    #dbg_value(i32 6, !2679, !DIExpression(), !2682)
  %314 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 328, !dbg !2981
  store ptr addrspace(271) addrspacecast (ptr @HudCombo_UpdateHits to ptr addrspace(271)), ptr addrspace(271) %314, align 4, !dbg !2982
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %263, i32 332, !dbg !2983
  store ptr addrspace(271) addrspacecast (ptr @HudCombo_DrawSprites to ptr addrspace(271)), ptr addrspace(271) %315, align 4, !dbg !2984
  tail call void @HudNode_Show(ptr noundef %265, i32 noundef 0) #5, !dbg !2985
  %316 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !2986
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 8, !dbg !2987
  %318 = load ptr addrspace(271), ptr addrspace(271) %317, align 4, !dbg !2987
  %319 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 56, !dbg !2988
    #dbg_value(ptr addrspace(271) %319, !2681, !DIExpression(), !2682)
  %320 = addrspacecast ptr addrspace(271) %319 to ptr, !dbg !2989
  tail call void @HudNode_SetPos(ptr noundef %320, i32 noundef 0, i32 noundef 85) #5, !dbg !2990
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 88, !dbg !2991
  store i32 0, ptr addrspace(271) %321, align 4, !dbg !2992
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 96, !dbg !2993
  store i32 4, ptr addrspace(271) %322, align 4, !dbg !2994
  %323 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 104, !dbg !2995
  store ptr addrspace(271) null, ptr addrspace(271) %323, align 4, !dbg !2996
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 108, !dbg !2997
  store ptr addrspace(271) null, ptr addrspace(271) %324, align 4, !dbg !2998
  %325 = tail call ptr @Heap_Alloc(i32 noundef 16, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !2999
  %326 = addrspacecast ptr %325 to ptr addrspace(271), !dbg !3000
  %327 = getelementptr inbounds nuw i8, ptr addrspace(271) %318, i32 100, !dbg !3001
  store ptr addrspace(271) %326, ptr addrspace(271) %327, align 4, !dbg !3002
  %328 = load i32, ptr addrspace(271) %322, align 4, !dbg !3003
  %329 = shl i32 %328, 2, !dbg !3004
  %330 = tail call ptr @memset(ptr noundef %325, i32 noundef 0, i32 noundef %329) #5, !dbg !3005
  %331 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3006
  %332 = getelementptr inbounds nuw i8, ptr addrspace(271) %331, i32 8, !dbg !3007
  %333 = load ptr addrspace(271), ptr addrspace(271) %332, align 4, !dbg !3007
  %334 = getelementptr inbounds nuw i8, ptr addrspace(271) %333, i32 112, !dbg !3008
  %335 = load ptr addrspace(271), ptr addrspace(271) %327, align 4, !dbg !3009
  store ptr addrspace(271) %334, ptr addrspace(271) %335, align 4, !dbg !3010
  %336 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3011
  %337 = getelementptr inbounds nuw i8, ptr addrspace(271) %336, i32 8, !dbg !3012
  %338 = load ptr addrspace(271), ptr addrspace(271) %337, align 4, !dbg !3012
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %338, i32 168, !dbg !3013
  %340 = load ptr addrspace(271), ptr addrspace(271) %327, align 4, !dbg !3014
  %341 = getelementptr inbounds nuw i8, ptr addrspace(271) %340, i32 4, !dbg !3015
  store ptr addrspace(271) %339, ptr addrspace(271) %341, align 4, !dbg !3016
  %342 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3017
  %343 = getelementptr inbounds nuw i8, ptr addrspace(271) %342, i32 8, !dbg !3018
  %344 = load ptr addrspace(271), ptr addrspace(271) %343, align 4, !dbg !3018
  %345 = getelementptr inbounds nuw i8, ptr addrspace(271) %344, i32 224, !dbg !3019
  %346 = load ptr addrspace(271), ptr addrspace(271) %327, align 4, !dbg !3020
  %347 = getelementptr inbounds nuw i8, ptr addrspace(271) %346, i32 8, !dbg !3021
  store ptr addrspace(271) %345, ptr addrspace(271) %347, align 4, !dbg !3022
  %348 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3023
  %349 = getelementptr inbounds nuw i8, ptr addrspace(271) %348, i32 8, !dbg !3024
  %350 = load ptr addrspace(271), ptr addrspace(271) %349, align 4, !dbg !3024
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %350, i32 280, !dbg !3025
  %352 = load ptr addrspace(271), ptr addrspace(271) %327, align 4, !dbg !3026
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %352, i32 12, !dbg !3027
  store ptr addrspace(271) %351, ptr addrspace(271) %353, align 4, !dbg !3028
  %354 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3029
  %355 = getelementptr inbounds nuw i8, ptr addrspace(271) %354, i32 8, !dbg !3030
  %356 = load ptr addrspace(271), ptr addrspace(271) %355, align 4, !dbg !3030
    #dbg_value(ptr addrspace(271) %356, !2681, !DIExpression(), !2682)
  %357 = addrspacecast ptr addrspace(271) %356 to ptr, !dbg !3031
  tail call void @HudNode_SetPos(ptr noundef %357, i32 noundef 0, i32 noundef 0) #5, !dbg !3032
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %356, i32 32, !dbg !3033
  store i32 0, ptr addrspace(271) %358, align 4, !dbg !3034
  %359 = getelementptr inbounds nuw i8, ptr addrspace(271) %356, i32 40, !dbg !3035
  store i32 1, ptr addrspace(271) %359, align 4, !dbg !3036
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %356, i32 48, !dbg !3037
  store ptr addrspace(271) addrspacecast (ptr @HudCombo_UpdateRoot to ptr addrspace(271)), ptr addrspace(271) %360, align 4, !dbg !3038
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %356, i32 52, !dbg !3039
  store ptr addrspace(271) null, ptr addrspace(271) %361, align 4, !dbg !3040
  %362 = tail call ptr @Heap_Alloc(i32 noundef 4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !3041
  %363 = addrspacecast ptr %362 to ptr addrspace(271), !dbg !3042
  %364 = getelementptr inbounds nuw i8, ptr addrspace(271) %356, i32 44, !dbg !3043
  store ptr addrspace(271) %363, ptr addrspace(271) %364, align 4, !dbg !3044
  %365 = load i32, ptr addrspace(271) %359, align 4, !dbg !3045
  %366 = shl i32 %365, 2, !dbg !3046
  %367 = tail call ptr @memset(ptr noundef %362, i32 noundef 0, i32 noundef %366) #5, !dbg !3047
  %368 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3048
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 8, !dbg !3049
  %370 = load ptr addrspace(271), ptr addrspace(271) %369, align 4, !dbg !3049
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %370, i32 56, !dbg !3050
  %372 = load ptr addrspace(271), ptr addrspace(271) %364, align 4, !dbg !3051
  store ptr addrspace(271) %371, ptr addrspace(271) %372, align 4, !dbg !3052
  %373 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3053
  %374 = getelementptr inbounds nuw i8, ptr addrspace(271) %373, i32 8, !dbg !3054
  %375 = load ptr addrspace(271), ptr addrspace(271) %374, align 4, !dbg !3055
  store ptr addrspace(271) %375, ptr %0, align 4, !dbg !3056
  ret void, !dbg !3057
}

; Function Attrs: noimplicitfloat
declare !dbg !3058 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3062 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3065 dso_local void @HudSprite_InitPlain(ptr noundef, i8 noundef, i8 noundef, i8 noundef, i8 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_Term() local_unnamed_addr #0 !dbg !3068 {
  %1 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3071
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3073
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !3073
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3074
  br i1 %4, label %8, label %5, !dbg !3075

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3076
  tail call void @Heap_Free(ptr noundef %6) #5, !dbg !3078
  %7 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3079
  br label %8, !dbg !3083

8:                                                ; preds = %5, %0
  %9 = phi ptr addrspace(271) [ %7, %5 ], [ %1, %0 ], !dbg !3079
    #dbg_value(i32 0, !3070, !DIExpression(), !3084)
    #dbg_value(i32 0, !3070, !DIExpression(), !3084)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !3085
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !3085
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36, !dbg !3086
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !3086
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !3087
  br i1 %14, label %20, label %15, !dbg !3088

15:                                               ; preds = %8
  %16 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3089
  tail call void @Heap_Free(ptr noundef %16) #5, !dbg !3091
  %17 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3092
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !3094
  br label %20, !dbg !3095

20:                                               ; preds = %15, %8
  %21 = phi ptr addrspace(271) [ %19, %15 ], [ %11, %8 ], !dbg !3094
  %22 = phi ptr addrspace(271) [ %17, %15 ], [ %9, %8 ], !dbg !3092
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 44, !dbg !3096
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !3096
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !3097
  br i1 %25, label %31, label %26, !dbg !3098

26:                                               ; preds = %20
  %27 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !3099
  tail call void @Heap_Free(ptr noundef %27) #5, !dbg !3101
  %28 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3079
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !3085
  br label %31, !dbg !3102

31:                                               ; preds = %20, %26
  %32 = phi ptr addrspace(271) [ %21, %20 ], [ %30, %26 ], !dbg !3085
  %33 = phi ptr addrspace(271) [ %22, %20 ], [ %28, %26 ], !dbg !3079
    #dbg_value(i32 1, !3070, !DIExpression(), !3084)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 92, !dbg !3086
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !3086
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !3103
  br i1 %36, label %42, label %37, !dbg !3104

37:                                               ; preds = %31
  %38 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !3089
  tail call void @Heap_Free(ptr noundef %38) #5, !dbg !3091
  %39 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3092
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 8
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !3094
  br label %42, !dbg !3095

42:                                               ; preds = %37, %31
  %43 = phi ptr addrspace(271) [ %41, %37 ], [ %32, %31 ], !dbg !3094
  %44 = phi ptr addrspace(271) [ %39, %37 ], [ %33, %31 ], !dbg !3092
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 100, !dbg !3096
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !3096
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !3105
  br i1 %47, label %53, label %48, !dbg !3106

48:                                               ; preds = %42
  %49 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !3099
  tail call void @Heap_Free(ptr noundef %49) #5, !dbg !3101
  %50 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3079
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 8
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !3085
  br label %53, !dbg !3102

53:                                               ; preds = %48, %42
  %54 = phi ptr addrspace(271) [ %52, %48 ], [ %43, %42 ], !dbg !3085
  %55 = phi ptr addrspace(271) [ %50, %48 ], [ %44, %42 ], !dbg !3079
    #dbg_value(i32 2, !3070, !DIExpression(), !3084)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 148, !dbg !3086
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !3086
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !3107
  br i1 %58, label %64, label %59, !dbg !3108

59:                                               ; preds = %53
  %60 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !3089
  tail call void @Heap_Free(ptr noundef %60) #5, !dbg !3091
  %61 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3092
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 8
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !3094
  br label %64, !dbg !3095

64:                                               ; preds = %59, %53
  %65 = phi ptr addrspace(271) [ %63, %59 ], [ %54, %53 ], !dbg !3094
  %66 = phi ptr addrspace(271) [ %61, %59 ], [ %55, %53 ], !dbg !3092
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 156, !dbg !3096
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 4, !dbg !3096
  %69 = icmp eq ptr addrspace(271) %68, null, !dbg !3109
  br i1 %69, label %75, label %70, !dbg !3110

70:                                               ; preds = %64
  %71 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !3099
  tail call void @Heap_Free(ptr noundef %71) #5, !dbg !3101
  %72 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3079
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 8
  %74 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !3085
  br label %75, !dbg !3102

75:                                               ; preds = %70, %64
  %76 = phi ptr addrspace(271) [ %74, %70 ], [ %65, %64 ], !dbg !3085
  %77 = phi ptr addrspace(271) [ %72, %70 ], [ %66, %64 ], !dbg !3079
    #dbg_value(i32 3, !3070, !DIExpression(), !3084)
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %76, i32 204, !dbg !3086
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !3086
  %80 = icmp eq ptr addrspace(271) %79, null, !dbg !3111
  br i1 %80, label %86, label %81, !dbg !3112

81:                                               ; preds = %75
  %82 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !3089
  tail call void @Heap_Free(ptr noundef %82) #5, !dbg !3091
  %83 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3092
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 8
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !3094
  br label %86, !dbg !3095

86:                                               ; preds = %81, %75
  %87 = phi ptr addrspace(271) [ %85, %81 ], [ %76, %75 ], !dbg !3094
  %88 = phi ptr addrspace(271) [ %83, %81 ], [ %77, %75 ], !dbg !3092
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 212, !dbg !3096
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !3096
  %91 = icmp eq ptr addrspace(271) %90, null, !dbg !3113
  br i1 %91, label %97, label %92, !dbg !3114

92:                                               ; preds = %86
  %93 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !3099
  tail call void @Heap_Free(ptr noundef %93) #5, !dbg !3101
  %94 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3079
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 8
  %96 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !3085
  br label %97, !dbg !3102

97:                                               ; preds = %92, %86
  %98 = phi ptr addrspace(271) [ %96, %92 ], [ %87, %86 ], !dbg !3085
  %99 = phi ptr addrspace(271) [ %94, %92 ], [ %88, %86 ], !dbg !3079
    #dbg_value(i32 4, !3070, !DIExpression(), !3084)
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 260, !dbg !3086
  %101 = load ptr addrspace(271), ptr addrspace(271) %100, align 4, !dbg !3086
  %102 = icmp eq ptr addrspace(271) %101, null, !dbg !3115
  br i1 %102, label %108, label %103, !dbg !3116

103:                                              ; preds = %97
  %104 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !3089
  tail call void @Heap_Free(ptr noundef %104) #5, !dbg !3091
  %105 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3092
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 8
  %107 = load ptr addrspace(271), ptr addrspace(271) %106, align 4, !dbg !3094
  br label %108, !dbg !3095

108:                                              ; preds = %103, %97
  %109 = phi ptr addrspace(271) [ %107, %103 ], [ %98, %97 ], !dbg !3094
  %110 = phi ptr addrspace(271) [ %105, %103 ], [ %99, %97 ], !dbg !3092
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 268, !dbg !3096
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !3096
  %113 = icmp eq ptr addrspace(271) %112, null, !dbg !3117
  br i1 %113, label %119, label %114, !dbg !3118

114:                                              ; preds = %108
  %115 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !3099
  tail call void @Heap_Free(ptr noundef %115) #5, !dbg !3101
  %116 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3079
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 8
  %118 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !3085
  br label %119, !dbg !3102

119:                                              ; preds = %114, %108
  %120 = phi ptr addrspace(271) [ %118, %114 ], [ %109, %108 ], !dbg !3085
  %121 = phi ptr addrspace(271) [ %116, %114 ], [ %110, %108 ], !dbg !3079
    #dbg_value(i32 5, !3070, !DIExpression(), !3084)
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 316, !dbg !3086
  %123 = load ptr addrspace(271), ptr addrspace(271) %122, align 4, !dbg !3086
  %124 = icmp eq ptr addrspace(271) %123, null, !dbg !3119
  br i1 %124, label %130, label %125, !dbg !3120

125:                                              ; preds = %119
  %126 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !3089
  tail call void @Heap_Free(ptr noundef %126) #5, !dbg !3091
  %127 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3092
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 8
  %129 = load ptr addrspace(271), ptr addrspace(271) %128, align 4, !dbg !3094
  br label %130, !dbg !3095

130:                                              ; preds = %125, %119
  %131 = phi ptr addrspace(271) [ %129, %125 ], [ %120, %119 ], !dbg !3094
  %132 = phi ptr addrspace(271) [ %127, %125 ], [ %121, %119 ], !dbg !3092
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 324, !dbg !3096
  %134 = load ptr addrspace(271), ptr addrspace(271) %133, align 4, !dbg !3096
  %135 = icmp eq ptr addrspace(271) %134, null, !dbg !3121
  br i1 %135, label %141, label %136, !dbg !3122

136:                                              ; preds = %130
  %137 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !3099
  tail call void @Heap_Free(ptr noundef %137) #5, !dbg !3101
  %138 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3123
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 8
  %140 = load ptr addrspace(271), ptr addrspace(271) %139, align 4, !dbg !3125
  br label %141, !dbg !3102

141:                                              ; preds = %136, %130
  %142 = phi ptr addrspace(271) [ %140, %136 ], [ %131, %130 ], !dbg !3125
  %143 = phi ptr addrspace(271) [ %138, %136 ], [ %132, %130 ], !dbg !3123
    #dbg_value(i32 6, !3070, !DIExpression(), !3084)
  %144 = icmp eq ptr addrspace(271) %142, null, !dbg !3126
  br i1 %144, label %148, label %145, !dbg !3127

145:                                              ; preds = %141
  %146 = addrspacecast ptr addrspace(271) %142 to ptr, !dbg !3128
  tail call void @Heap_Free(ptr noundef %146) #5, !dbg !3130
  %147 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3131
  br label %148, !dbg !3133

148:                                              ; preds = %145, %141
  %149 = phi ptr addrspace(271) [ %147, %145 ], [ %143, %141 ], !dbg !3131
  %150 = icmp eq ptr addrspace(271) %149, null, !dbg !3134
  br i1 %150, label %153, label %151, !dbg !3135

151:                                              ; preds = %148
  %152 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !3136
  tail call void @Heap_Free(ptr noundef %152) #5, !dbg !3138
  br label %153, !dbg !3139

153:                                              ; preds = %151, %148
  ret void, !dbg !3140
}

; Function Attrs: noimplicitfloat
declare !dbg !3141 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudCombo_Reset() local_unnamed_addr #0 !dbg !3144 {
  %1 = tail call ptr @memset(ptr noundef nonnull @sTechniqueName, i32 noundef 0, i32 noundef 640) #5, !dbg !3147
    #dbg_value(i32 0, !3146, !DIExpression(), !3148)
    #dbg_value(i32 0, !3146, !DIExpression(), !3148)
  %2 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3149
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !3152
  store i32 -1, ptr addrspace(271) %3, align 4, !dbg !3153
  %4 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3154
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !3155
  store i32 10, ptr addrspace(271) %5, align 4, !dbg !3156
  %6 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3157
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !3158
  store i32 10, ptr addrspace(271) %7, align 4, !dbg !3159
  %8 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3160
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 40, !dbg !3161
  store i32 -1, ptr addrspace(271) %9, align 4, !dbg !3162
  %10 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3163
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 48, !dbg !3164
  store i32 -1, ptr addrspace(271) %11, align 4, !dbg !3165
  %12 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3166
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 56, !dbg !3167
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !3168
  %14 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3169
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !3170
  store i32 0, ptr addrspace(271) %15, align 4, !dbg !3171
  %16 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3172
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 72, !dbg !3173
  store i32 0, ptr addrspace(271) %17, align 4, !dbg !3174
  %18 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3175
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 80, !dbg !3176
  store i32 0, ptr addrspace(271) %19, align 4, !dbg !3177
  %20 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3178
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 88, !dbg !3179
  store i32 0, ptr addrspace(271) %21, align 4, !dbg !3180
  %22 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3181
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 96, !dbg !3182
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !3183
  %24 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3184
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 104, !dbg !3185
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !3186
  %27 = tail call ptr @memset(ptr noundef %26, i32 noundef 0, i32 noundef 24) #5, !dbg !3187
  %28 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3188
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 152, !dbg !3189
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !3190
  %31 = tail call ptr @memset(ptr noundef %30, i32 noundef 0, i32 noundef 24) #5, !dbg !3191
  %32 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3192
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 200, !dbg !3193
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !3194
  %35 = tail call ptr @memset(ptr noundef %34, i32 noundef 0, i32 noundef 24) #5, !dbg !3195
  %36 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3196
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 248, !dbg !3197
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !3198
  %39 = tail call ptr @memset(ptr noundef %38, i32 noundef 0, i32 noundef 24) #5, !dbg !3199
  %40 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3200
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 296, !dbg !3201
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !3202
  %43 = tail call ptr @memset(ptr noundef %42, i32 noundef 0, i32 noundef 24) #5, !dbg !3203
    #dbg_value(i32 1, !3146, !DIExpression(), !3148)
  %44 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3149
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 20, !dbg !3149
  store i32 -1, ptr addrspace(271) %45, align 4, !dbg !3204
  %46 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3154
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 28, !dbg !3154
  store i32 10, ptr addrspace(271) %47, align 4, !dbg !3205
  %48 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3157
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 36, !dbg !3157
  store i32 10, ptr addrspace(271) %49, align 4, !dbg !3206
  %50 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3160
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 44, !dbg !3160
  store i32 -1, ptr addrspace(271) %51, align 4, !dbg !3207
  %52 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3163
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 52, !dbg !3163
  store i32 -1, ptr addrspace(271) %53, align 4, !dbg !3208
  %54 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3166
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 60, !dbg !3166
  store i32 0, ptr addrspace(271) %55, align 4, !dbg !3209
  %56 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3169
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 68, !dbg !3169
  store i32 0, ptr addrspace(271) %57, align 4, !dbg !3210
  %58 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3172
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 76, !dbg !3172
  store i32 0, ptr addrspace(271) %59, align 4, !dbg !3211
  %60 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3175
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 84, !dbg !3175
  store i32 0, ptr addrspace(271) %61, align 4, !dbg !3212
  %62 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3178
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 92, !dbg !3178
  store i32 0, ptr addrspace(271) %63, align 4, !dbg !3213
  %64 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3181
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 100, !dbg !3181
  store i32 0, ptr addrspace(271) %65, align 4, !dbg !3214
  %66 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3184
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 128, !dbg !3184
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !3186
  %69 = tail call ptr @memset(ptr noundef %68, i32 noundef 0, i32 noundef 24) #5, !dbg !3187
  %70 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3188
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 176, !dbg !3188
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !3190
  %73 = tail call ptr @memset(ptr noundef %72, i32 noundef 0, i32 noundef 24) #5, !dbg !3191
  %74 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3192
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 224, !dbg !3192
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !3194
  %77 = tail call ptr @memset(ptr noundef %76, i32 noundef 0, i32 noundef 24) #5, !dbg !3195
  %78 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3196
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 272, !dbg !3196
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !3198
  %81 = tail call ptr @memset(ptr noundef %80, i32 noundef 0, i32 noundef 24) #5, !dbg !3199
  %82 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3200
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 320, !dbg !3200
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !3202
  %85 = tail call ptr @memset(ptr noundef %84, i32 noundef 0, i32 noundef 24) #5, !dbg !3203
    #dbg_value(i32 2, !3146, !DIExpression(), !3148)
  %86 = load ptr addrspace(271), ptr @gHudCombo, align 4, !dbg !3215
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 344, !dbg !3216
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !3217
  %89 = tail call ptr @memset(ptr noundef %88, i32 noundef 0, i32 noundef 24) #5, !dbg !3218
  ret void, !dbg !3219
}

; Function Attrs: noimplicitfloat
declare !dbg !3220 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3221 dso_local i32 @PortA11y_Utf8(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3224 dso_local i32 @Port_EsenciaTechniqueName(i32 noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3227 dso_local i32 @Font_GetCmdCount() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3228 dso_local void @Font_PushStyle() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3229 dso_local void @Font_SetFlags(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3230 dso_local void @Font_SetScale(float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3231 dso_local void @Font_SetScaleXY(float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3234 dso_local void @Font_SetColorRGBA(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3237 dso_local void @Font_SetShadowMode(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3238 dso_local void @Font_SetShadowColorRGBA(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3239 dso_local void @Font_SetAlign(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3240 dso_local void @Font_PrintAt(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3243 dso_local void @Font_PopStyle() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3244 dso_local void @Font_Flush(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3245 dso_local i32 @memcpy(...) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3246 dso_local i32 @BtlText_CheckUnlock(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !3250 dso_local ptr @BtlText_NextLine(ptr noundef) local_unnamed_addr #1

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.sadd.sat.i32(i32, i32) #4

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!198, !199, !200, !201, !202, !203, !204}
!llvm.ident = !{!205}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gHudCombo", scope: !2, file: !23, line: 110, type: !79, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !20, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/battle/hud_c_b.c", directory: "/tmp/bt3")
!4 = !{!5, !8, !10, !12, !14, !15, !9, !18, !19}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!7 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !9)
!9 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !11)
!11 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !13)
!13 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!14 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !6, line: 16, baseType: !17)
!17 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!18 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 32)
!20 = !{!0, !21, !28, !34, !77}
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(scope: null, file: !23, line: 623, type: !24, isLocal: true, isDefinition: true)
!23 = !DIFile(filename: "src/battle/hud_c_b.c", directory: "/tmp/bt3")
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 176, elements: !26)
!25 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!26 = !{!27}
!27 = !DISubrange(count: 22)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(name: "sTechniqueName", scope: !2, file: !23, line: 119, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 5120, elements: !31)
!31 = !{!32, !33}
!32 = !DISubrange(count: 2)
!33 = !DISubrange(count: 160)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "sComboPart", scope: !2, file: !23, line: 843, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 16128, elements: !75)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudComboSlot", file: !23, line: 842, baseType: !38)
!38 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudComboSlot", file: !23, line: 832, size: 4032, elements: !39)
!39 = !{!40, !41, !42, !43, !44, !45, !46, !47, !48, !49, !50, !51, !62, !63, !64, !65, !66, !67, !70, !71, !74}
!40 = !DIDerivedType(tag: DW_TAG_member, name: "msgState", scope: !38, file: !23, line: 833, baseType: !8, size: 32)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "dmgState", scope: !38, file: !23, line: 833, baseType: !8, size: 32, offset: 32)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "hitState", scope: !38, file: !23, line: 833, baseType: !8, size: 32, offset: 64)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "textState", scope: !38, file: !23, line: 833, baseType: !8, size: 32, offset: 96)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "msg", scope: !38, file: !23, line: 833, baseType: !8, size: 32, offset: 128)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "damage", scope: !38, file: !23, line: 833, baseType: !8, size: 32, offset: 160)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "damageFrom", scope: !38, file: !23, line: 833, baseType: !8, size: 32, offset: 192)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "hits", scope: !38, file: !23, line: 834, baseType: !12, size: 32, offset: 224)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "hitsRaw", scope: !38, file: !23, line: 835, baseType: !8, size: 32, offset: 256)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "hitsPrev", scope: !38, file: !23, line: 835, baseType: !8, size: 32, offset: 288)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !38, file: !23, line: 835, baseType: !8, size: 32, offset: 320)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "msgRamp", scope: !38, file: !23, line: 836, baseType: !52, size: 192, offset: 352)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "Ramp", file: !53, line: 37, baseType: !54)
!53 = !DIFile(filename: "include/sys/ramp.h", directory: "/tmp/bt3")
!54 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ramp", file: !53, line: 30, size: 192, elements: !55)
!55 = !{!56, !57, !58, !59, !60, !61}
!56 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !54, file: !53, line: 31, baseType: !8, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !54, file: !53, line: 32, baseType: !8, size: 32, offset: 32)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !54, file: !53, line: 33, baseType: !5, size: 32, offset: 64)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !54, file: !53, line: 34, baseType: !5, size: 32, offset: 96)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !54, file: !53, line: 35, baseType: !5, size: 32, offset: 128)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !54, file: !53, line: 36, baseType: !5, size: 32, offset: 160)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "textRamp", scope: !38, file: !23, line: 836, baseType: !52, size: 192, offset: 544)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "dmgRamp", scope: !38, file: !23, line: 836, baseType: !52, size: 192, offset: 736)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "hitRamp", scope: !38, file: !23, line: 836, baseType: !52, size: 192, offset: 928)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "countRamp", scope: !38, file: !23, line: 836, baseType: !52, size: 192, offset: 1120)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "lastDigit", scope: !38, file: !23, line: 837, baseType: !16, size: 16, offset: 1312)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "textPos", scope: !38, file: !23, line: 838, baseType: !68, size: 64, offset: 1344)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 64, elements: !69)
!69 = !{!32}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "textAlpha", scope: !38, file: !23, line: 839, baseType: !5, size: 32, offset: 1408)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "techniqueName", scope: !38, file: !23, line: 840, baseType: !72, size: 2560, offset: 1440)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 2560, elements: !73)
!73 = !{!33}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "who", scope: !38, file: !23, line: 841, baseType: !8, size: 32, offset: 4000)
!75 = !{!76}
!76 = !DISubrange(count: 4)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(name: "sEsenciaComboPart", scope: !2, file: !23, line: 615, type: !8, isLocal: true, isDefinition: true)
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 32)
!80 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudCombo", file: !23, line: 101, baseType: !81)
!81 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudCombo", file: !23, line: 76, size: 3168, elements: !82)
!82 = !{!83, !118, !148, !171, !172, !173, !174, !175, !176, !177, !178, !179, !181, !182, !183, !184, !186, !187, !188, !189, !190, !191, !193, !196}
!83 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !81, file: !23, line: 77, baseType: !84, size: 32)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 32)
!85 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudCRes", file: !86, line: 65, baseType: !87)
!86 = !DIFile(filename: "include/battle/hud_c.h", directory: "/tmp/bt3")
!87 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudCRes", file: !86, line: 61, size: 160, elements: !88)
!88 = !{!89, !90, !94}
!89 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !87, file: !86, line: 62, baseType: !8, size: 32)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !87, file: !86, line: 63, baseType: !91, size: 96, offset: 32)
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 96, elements: !92)
!92 = !{!93}
!93 = !DISubrange(count: 3)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !87, file: !86, line: 64, baseType: !95, size: 32, offset: 128)
!95 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 32)
!96 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudCTex", file: !86, line: 58, baseType: !97)
!97 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudCTex", file: !86, line: 44, size: 512, elements: !98)
!98 = !{!99, !103, !104, !105, !106, !107, !108, !109, !110, !111, !112, !115, !117}
!99 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !97, file: !86, line: 45, baseType: !100, size: 64)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 64, elements: !101)
!101 = !{!102}
!102 = !DISubrange(count: 8)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "imageSize", scope: !97, file: !86, line: 46, baseType: !8, size: 32, offset: 64)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "clutSize", scope: !97, file: !86, line: 47, baseType: !8, size: 32, offset: 96)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !97, file: !86, line: 48, baseType: !100, size: 64, offset: 128)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "imageWidth", scope: !97, file: !86, line: 49, baseType: !8, size: 32, offset: 192)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "clutWidth", scope: !97, file: !86, line: 50, baseType: !8, size: 32, offset: 224)
!108 = !DIDerivedType(tag: DW_TAG_member, name: "imageBlock", scope: !97, file: !86, line: 51, baseType: !8, size: 32, offset: 256)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "clutBlock", scope: !97, file: !86, line: 52, baseType: !8, size: 32, offset: 288)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !97, file: !86, line: 53, baseType: !8, size: 32, offset: 320)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !97, file: !86, line: 54, baseType: !8, size: 32, offset: 352)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !97, file: !86, line: 55, baseType: !113, size: 64, offset: 384)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !114)
!114 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "image", scope: !97, file: !86, line: 56, baseType: !116, size: 32, offset: 448)
!116 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !97, file: !86, line: 57, baseType: !116, size: 32, offset: 480)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "sprites", scope: !81, file: !23, line: 78, baseType: !119, size: 32, offset: 32)
!119 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !120, size: 32)
!120 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudCSprite", file: !86, line: 38, baseType: !121)
!121 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudCSprite", file: !86, line: 16, size: 224, elements: !122)
!122 = !{!123, !132, !135, !136, !137, !138, !139, !140, !141, !142, !143, !144, !145, !146, !147}
!123 = !DIDerivedType(tag: DW_TAG_member, scope: !121, file: !86, line: 17, baseType: !124, size: 32)
!124 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !121, file: !86, line: 17, size: 32, elements: !125)
!125 = !{!126, !127}
!126 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !124, file: !86, line: 18, baseType: !12, size: 32)
!127 = !DIDerivedType(tag: DW_TAG_member, scope: !124, file: !86, line: 19, baseType: !128, size: 32)
!128 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !124, file: !86, line: 19, size: 32, elements: !129)
!129 = !{!130, !131}
!130 = !DIDerivedType(tag: DW_TAG_member, name: "hidden", scope: !128, file: !86, line: 20, baseType: !12, size: 1, flags: DIFlagBitField, extraData: i64 0)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "mirror", scope: !128, file: !86, line: 21, baseType: !12, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !121, file: !86, line: 24, baseType: !133, size: 16, offset: 32)
!133 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !134)
!134 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "texSub", scope: !121, file: !86, line: 25, baseType: !16, size: 16, offset: 48)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !121, file: !86, line: 26, baseType: !133, size: 16, offset: 64)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !121, file: !86, line: 27, baseType: !133, size: 16, offset: 80)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !121, file: !86, line: 28, baseType: !133, size: 16, offset: 96)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !121, file: !86, line: 29, baseType: !133, size: 16, offset: 112)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "u0", scope: !121, file: !86, line: 30, baseType: !133, size: 16, offset: 128)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "u1", scope: !121, file: !86, line: 31, baseType: !133, size: 16, offset: 144)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !121, file: !86, line: 32, baseType: !133, size: 16, offset: 160)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !121, file: !86, line: 33, baseType: !133, size: 16, offset: 176)
!144 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !121, file: !86, line: 34, baseType: !10, size: 8, offset: 192)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !121, file: !86, line: 35, baseType: !10, size: 8, offset: 200)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !121, file: !86, line: 36, baseType: !10, size: 8, offset: 208)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !121, file: !86, line: 37, baseType: !10, size: 8, offset: 216)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "nodes", scope: !81, file: !23, line: 79, baseType: !149, size: 32, offset: 64)
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 32)
!150 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudCNode", file: !86, line: 68, baseType: !151)
!151 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudCNode", file: !86, line: 69, size: 448, elements: !152)
!152 = !{!153, !154, !155, !156, !157, !158, !159, !160, !161, !163, !164, !166, !170}
!153 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !151, file: !86, line: 70, baseType: !12, size: 32)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !151, file: !86, line: 71, baseType: !5, size: 32, offset: 32)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !151, file: !86, line: 72, baseType: !68, size: 64, offset: 64)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !151, file: !86, line: 73, baseType: !8, size: 32, offset: 128)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !151, file: !86, line: 74, baseType: !8, size: 32, offset: 160)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "ofsX", scope: !151, file: !86, line: 75, baseType: !8, size: 32, offset: 192)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "ofsY", scope: !151, file: !86, line: 76, baseType: !8, size: 32, offset: 224)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "spriteCount", scope: !151, file: !86, line: 77, baseType: !12, size: 32, offset: 256)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "sprites", scope: !151, file: !86, line: 78, baseType: !162, size: 32, offset: 288)
!162 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !119, size: 32)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "childCount", scope: !151, file: !86, line: 79, baseType: !12, size: 32, offset: 320)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "children", scope: !151, file: !86, line: 80, baseType: !165, size: 32, offset: 352)
!165 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !149, size: 32)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !151, file: !86, line: 81, baseType: !167, size: 32, offset: 384)
!167 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !168, size: 32)
!168 = !DISubroutineType(types: !169)
!169 = !{null, null}
!170 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !151, file: !86, line: 82, baseType: !167, size: 32, offset: 416)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !81, file: !23, line: 80, baseType: !8, size: 32, offset: 96)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "msgState", scope: !81, file: !23, line: 81, baseType: !68, size: 64, offset: 128)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "dmgState", scope: !81, file: !23, line: 82, baseType: !68, size: 64, offset: 192)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "hitState", scope: !81, file: !23, line: 83, baseType: !68, size: 64, offset: 256)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "textState", scope: !81, file: !23, line: 84, baseType: !68, size: 64, offset: 320)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "msg", scope: !81, file: !23, line: 85, baseType: !68, size: 64, offset: 384)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "damage", scope: !81, file: !23, line: 86, baseType: !68, size: 64, offset: 448)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "damageFrom", scope: !81, file: !23, line: 87, baseType: !68, size: 64, offset: 512)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "hits", scope: !81, file: !23, line: 88, baseType: !180, size: 64, offset: 576)
!180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 64, elements: !69)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "hitsRaw", scope: !81, file: !23, line: 89, baseType: !68, size: 64, offset: 640)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "hitsPrev", scope: !81, file: !23, line: 90, baseType: !68, size: 64, offset: 704)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !81, file: !23, line: 91, baseType: !68, size: 64, offset: 768)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "msgRamp", scope: !81, file: !23, line: 92, baseType: !185, size: 384, offset: 832)
!185 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 384, elements: !69)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "textRamp", scope: !81, file: !23, line: 93, baseType: !185, size: 384, offset: 1216)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "dmgRamp", scope: !81, file: !23, line: 94, baseType: !185, size: 384, offset: 1600)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "hitRamp", scope: !81, file: !23, line: 95, baseType: !185, size: 384, offset: 1984)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "countRamp", scope: !81, file: !23, line: 96, baseType: !185, size: 384, offset: 2368)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "hide", scope: !81, file: !23, line: 97, baseType: !52, size: 192, offset: 2752)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "lastDigit", scope: !81, file: !23, line: 98, baseType: !192, size: 32, offset: 2944)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 32, elements: !69)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "textPos", scope: !81, file: !23, line: 99, baseType: !194, size: 128, offset: 2976)
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 128, elements: !195)
!195 = !{!32, !32}
!196 = !DIDerivedType(tag: DW_TAG_member, name: "textAlpha", scope: !81, file: !23, line: 100, baseType: !197, size: 64, offset: 3104)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 64, elements: !69)
!198 = !{i32 7, !"Dwarf Version", i32 4}
!199 = !{i32 2, !"Debug Info Version", i32 3}
!200 = !{i32 1, !"wchar_size", i32 2}
!201 = !{i32 8, !"PIC Level", i32 2}
!202 = !{i32 7, !"uwtable", i32 2}
!203 = !{i32 1, !"MaxTLSAlign", i32 65536}
!204 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!205 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!206 = distinct !DISubprogram(name: "HudCombo_UpdateRoot", scope: !23, file: !23, line: 144, type: !207, scopeLine: 144, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !210, keyInstructions: true)
!207 = !DISubroutineType(types: !208)
!208 = !{null, !209}
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !150, size: 64)
!210 = !{!211}
!211 = !DILocalVariable(name: "node", arg: 1, scope: !206, file: !23, line: 144, type: !209)
!212 = !DILocation(line: 0, scope: !206)
!213 = !DILocation(line: 145, column: 11, scope: !214)
!214 = distinct !DILexicalBlock(scope: !206, file: !23, line: 145, column: 9)
!215 = !DILocation(line: 145, column: 29, scope: !214)
!216 = !DILocation(line: 145, column: 35, scope: !214)
!217 = !DILocation(line: 145, column: 35, scope: !214, atomGroup: 1, atomRank: 2)
!218 = !DILocation(line: 148, column: 11, scope: !219)
!219 = distinct !DILexicalBlock(scope: !206, file: !23, line: 148, column: 9)
!220 = !DILocation(line: 145, column: 44, scope: !214, atomGroup: 1, atomRank: 1)
!221 = !DILocation(line: 145, column: 58, scope: !214)
!222 = !DILocation(line: 145, column: 63, scope: !214, atomGroup: 2, atomRank: 2)
!223 = !DILocation(line: 145, column: 44, scope: !214, atomGroup: 2, atomRank: 1)
!224 = !DILocation(line: 146, column: 31, scope: !225)
!225 = distinct !DILexicalBlock(scope: !214, file: !23, line: 145, column: 69)
!226 = !DILocation(line: 146, column: 19, scope: !225)
!227 = !DILocation(line: 146, column: 9, scope: !225)
!228 = !DILocation(line: 147, column: 5, scope: !225)
!229 = !DILocation(line: 148, column: 22, scope: !219)
!230 = !DILocation(line: 148, column: 30, scope: !219)
!231 = !DILocation(line: 148, column: 46, scope: !219, atomGroup: 3, atomRank: 2)
!232 = !DILocation(line: 0, scope: !219)
!233 = !DILocation(line: 153, column: 1, scope: !206, atomGroup: 4, atomRank: 1)
!234 = !DISubprogram(name: "Battle_GetWork", scope: !235, file: !235, line: 263, type: !236, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!235 = !DIFile(filename: "include/battle/battle.h", directory: "/tmp/bt3")
!236 = !DISubroutineType(types: !237)
!237 = !{!238}
!238 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !239, size: 64)
!239 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !235, line: 260, baseType: !240)
!240 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !235, line: 252, size: 53248, elements: !241)
!241 = !{!242, !331, !341, !366, !383, !384, !385}
!242 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !240, file: !235, line: 253, baseType: !243, size: 11584)
!243 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !235, line: 210, baseType: !244)
!244 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !235, line: 201, size: 11584, elements: !245)
!245 = !{!246, !248, !249, !262, !274, !275, !329, !330}
!246 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !244, file: !235, line: 202, baseType: !247, size: 32)
!247 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 32, elements: !75)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !244, file: !235, line: 203, baseType: !8, size: 32, offset: 32)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !244, file: !235, line: 204, baseType: !250, size: 288, offset: 64)
!250 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !235, line: 189, baseType: !251)
!251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !235, line: 179, size: 288, elements: !252)
!252 = !{!253, !254, !255, !256, !257, !258, !259, !260, !261}
!253 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !251, file: !235, line: 180, baseType: !8, size: 32)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !251, file: !235, line: 181, baseType: !8, size: 32, offset: 32)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !251, file: !235, line: 182, baseType: !8, size: 32, offset: 64)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !251, file: !235, line: 183, baseType: !8, size: 32, offset: 96)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !251, file: !235, line: 184, baseType: !8, size: 32, offset: 128)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !251, file: !235, line: 185, baseType: !8, size: 32, offset: 160)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !251, file: !235, line: 186, baseType: !8, size: 32, offset: 192)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !251, file: !235, line: 187, baseType: !8, size: 32, offset: 224)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !251, file: !235, line: 188, baseType: !8, size: 32, offset: 256)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !244, file: !235, line: 205, baseType: !263, size: 1152, offset: 352)
!263 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !235, line: 198, baseType: !264)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !235, line: 192, size: 1152, elements: !265)
!265 = !{!266, !267, !268, !269, !270}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !264, file: !235, line: 193, baseType: !8, size: 32)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !264, file: !235, line: 194, baseType: !68, size: 64, offset: 32)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !264, file: !235, line: 195, baseType: !68, size: 64, offset: 96)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !264, file: !235, line: 196, baseType: !8, size: 32, offset: 160)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !264, file: !235, line: 197, baseType: !271, size: 960, offset: 192)
!271 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 960, elements: !272)
!272 = !{!273}
!273 = !DISubrange(count: 120)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !244, file: !235, line: 206, baseType: !8, size: 32, offset: 1504)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !244, file: !235, line: 207, baseType: !276, size: 9984, offset: 1536)
!276 = !DICompositeType(tag: DW_TAG_array_type, baseType: !277, size: 9984, elements: !69)
!277 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !235, line: 176, baseType: !278)
!278 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !235, line: 162, size: 4992, elements: !279)
!279 = !{!280, !281, !307, !308, !309, !310, !311, !312, !313, !319, !326, !327, !328}
!280 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !278, file: !235, line: 163, baseType: !8, size: 32)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !278, file: !235, line: 164, baseType: !282, size: 4000, offset: 32)
!282 = !DICompositeType(tag: DW_TAG_array_type, baseType: !283, size: 4000, elements: !305)
!283 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !235, line: 147, baseType: !284)
!284 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !235, line: 132, size: 800, elements: !285)
!285 = !{!286, !287, !288, !289, !290, !291, !297, !299, !300, !302, !303}
!286 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !284, file: !235, line: 133, baseType: !8, size: 32)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !284, file: !235, line: 134, baseType: !8, size: 32, offset: 32)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !284, file: !235, line: 135, baseType: !8, size: 32, offset: 64)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !284, file: !235, line: 136, baseType: !8, size: 32, offset: 96)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !284, file: !235, line: 137, baseType: !5, size: 32, offset: 128)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !284, file: !235, line: 138, baseType: !292, size: 128, offset: 160)
!292 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !235, line: 129, baseType: !293)
!293 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !235, line: 127, size: 128, elements: !294)
!294 = !{!295}
!295 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !293, file: !235, line: 128, baseType: !296, size: 128)
!296 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 128, elements: !101)
!297 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !284, file: !235, line: 139, baseType: !298, size: 256, offset: 288)
!298 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 256, elements: !101)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !284, file: !235, line: 141, baseType: !8, size: 32, offset: 544)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !284, file: !235, line: 143, baseType: !301, size: 128, offset: 576)
!301 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 128, elements: !75)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !284, file: !235, line: 144, baseType: !116, size: 32, offset: 704)
!303 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !284, file: !235, line: 146, baseType: !304, size: 64, offset: 736)
!304 = !DICompositeType(tag: DW_TAG_array_type, baseType: !116, size: 64, elements: !69)
!305 = !{!306}
!306 = !DISubrange(count: 5)
!307 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !278, file: !235, line: 165, baseType: !8, size: 32, offset: 4032)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !278, file: !235, line: 166, baseType: !8, size: 32, offset: 4064)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !278, file: !235, line: 167, baseType: !8, size: 32, offset: 4096)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !278, file: !235, line: 168, baseType: !8, size: 32, offset: 4128)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !278, file: !235, line: 169, baseType: !8, size: 32, offset: 4160)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !278, file: !235, line: 170, baseType: !8, size: 32, offset: 4192)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !278, file: !235, line: 171, baseType: !314, size: 512, offset: 4224)
!314 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !235, line: 159, baseType: !315)
!315 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !235, line: 157, size: 512, elements: !316)
!316 = !{!317}
!317 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !315, file: !235, line: 158, baseType: !318, size: 512)
!318 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 512, elements: !101)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !278, file: !235, line: 172, baseType: !320, size: 96, offset: 4736)
!320 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !235, line: 154, baseType: !321)
!321 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !235, line: 150, size: 96, elements: !322)
!322 = !{!323, !324, !325}
!323 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !321, file: !235, line: 151, baseType: !8, size: 32)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !321, file: !235, line: 152, baseType: !8, size: 32, offset: 32)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !321, file: !235, line: 153, baseType: !8, size: 32, offset: 64)
!326 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !278, file: !235, line: 173, baseType: !320, size: 96, offset: 4832)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !278, file: !235, line: 174, baseType: !8, size: 32, offset: 4928)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !278, file: !235, line: 175, baseType: !8, size: 32, offset: 4960)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !244, file: !235, line: 208, baseType: !8, size: 32, offset: 11520)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !244, file: !235, line: 209, baseType: !8, size: 32, offset: 11552)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !240, file: !235, line: 254, baseType: !332, size: 40064, offset: 11584)
!332 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !235, line: 217, baseType: !333)
!333 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !235, line: 213, size: 40064, elements: !334)
!334 = !{!335, !336, !337}
!335 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !333, file: !235, line: 214, baseType: !8, size: 32)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !333, file: !235, line: 215, baseType: !8, size: 32, offset: 32)
!337 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !333, file: !235, line: 216, baseType: !338, size: 40000, offset: 64)
!338 = !DICompositeType(tag: DW_TAG_array_type, baseType: !283, size: 40000, elements: !339)
!339 = !{!340}
!340 = !DISubrange(count: 50)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !240, file: !235, line: 255, baseType: !342, size: 576, offset: 51648)
!342 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !235, line: 233, baseType: !343)
!343 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !235, line: 221, size: 576, elements: !344)
!344 = !{!345, !346, !347, !348, !349, !350, !351, !352, !353, !354, !365}
!345 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !343, file: !235, line: 222, baseType: !8, size: 32)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !343, file: !235, line: 223, baseType: !8, size: 32, offset: 32)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !343, file: !235, line: 224, baseType: !8, size: 32, offset: 64)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !343, file: !235, line: 225, baseType: !8, size: 32, offset: 96)
!349 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !343, file: !235, line: 226, baseType: !113, size: 64, offset: 128)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !343, file: !235, line: 227, baseType: !8, size: 32, offset: 192)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !343, file: !235, line: 228, baseType: !68, size: 64, offset: 224)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !343, file: !235, line: 229, baseType: !68, size: 64, offset: 288)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !343, file: !235, line: 230, baseType: !197, size: 64, offset: 352)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !343, file: !235, line: 231, baseType: !355, size: 128, offset: 416)
!355 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !235, line: 124, baseType: !356)
!356 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !235, line: 116, size: 128, elements: !357)
!357 = !{!358, !359, !360, !361, !362, !363, !364}
!358 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !356, file: !235, line: 117, baseType: !12, size: 32)
!359 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !356, file: !235, line: 118, baseType: !133, size: 16, offset: 32)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !356, file: !235, line: 119, baseType: !133, size: 16, offset: 48)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !356, file: !235, line: 120, baseType: !133, size: 16, offset: 64)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !356, file: !235, line: 121, baseType: !133, size: 16, offset: 80)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !356, file: !235, line: 122, baseType: !133, size: 16, offset: 96)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !356, file: !235, line: 123, baseType: !133, size: 16, offset: 112)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !343, file: !235, line: 232, baseType: !8, size: 32, offset: 544)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !240, file: !235, line: 256, baseType: !367, size: 896, offset: 52224)
!367 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !235, line: 249, baseType: !368)
!368 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !235, line: 243, size: 896, elements: !369)
!369 = !{!370, !371, !372, !381, !382}
!370 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !368, file: !235, line: 244, baseType: !8, size: 32)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !368, file: !235, line: 245, baseType: !8, size: 32, offset: 32)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !368, file: !235, line: 246, baseType: !373, size: 768, offset: 64)
!373 = !DICompositeType(tag: DW_TAG_array_type, baseType: !374, size: 768, elements: !69)
!374 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !235, line: 240, baseType: !375)
!375 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !235, line: 236, size: 384, elements: !376)
!376 = !{!377, !379, !380}
!377 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !375, file: !235, line: 237, baseType: !378, size: 128)
!378 = !DICompositeType(tag: DW_TAG_array_type, baseType: !113, size: 128, elements: !69)
!379 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !375, file: !235, line: 238, baseType: !378, size: 128, offset: 128)
!380 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !375, file: !235, line: 239, baseType: !378, size: 128, offset: 256)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !368, file: !235, line: 247, baseType: !8, size: 32, offset: 832)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !368, file: !235, line: 248, baseType: !8, size: 32, offset: 864)
!383 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !240, file: !235, line: 257, baseType: !113, size: 64, offset: 53120)
!384 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !240, file: !235, line: 258, baseType: !8, size: 32, offset: 53184)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !240, file: !235, line: 259, baseType: !8, size: 32, offset: 53216)
!386 = !DISubprogram(name: "Ramp_Step", scope: !53, file: !53, line: 41, type: !387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!387 = !DISubroutineType(types: !388)
!388 = !{!8, !389}
!389 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!390 = !DISubprogram(name: "Port_HudSwap", scope: !23, file: !23, line: 12, type: !391, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!391 = !DISubroutineType(types: !392)
!392 = !{!9}
!393 = !DISubprogram(name: "HudNode_SetPos", scope: !23, file: !23, line: 126, type: !394, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!394 = !DISubroutineType(types: !395)
!395 = !{null, !209, !8, !8}
!396 = distinct !DISubprogram(name: "HudCombo_UpdateMessage", scope: !23, file: !23, line: 157, type: !207, scopeLine: 157, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !397, keyInstructions: true)
!397 = !{!398, !399, !400, !401, !403, !404, !405}
!398 = !DILocalVariable(name: "node", arg: 1, scope: !396, file: !23, line: 157, type: !209)
!399 = !DILocalVariable(name: "pos", scope: !396, file: !23, line: 158, type: !197)
!400 = !DILocalVariable(name: "msg", scope: !396, file: !23, line: 159, type: !8)
!401 = !DILocalVariable(name: "ramp", scope: !396, file: !23, line: 160, type: !402)
!402 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 32)
!403 = !DILocalVariable(name: "spr", scope: !396, file: !23, line: 161, type: !119)
!404 = !DILocalVariable(name: "width", scope: !396, file: !23, line: 162, type: !5)
!405 = !DILocalVariable(name: "done", scope: !396, file: !23, line: 163, type: !8)
!406 = distinct !DIAssignID()
!407 = !DILocation(line: 0, scope: !396)
!408 = !DILocation(line: 158, column: 5, scope: !396)
!409 = !DILocation(line: 159, column: 15, scope: !396)
!410 = !DILocation(line: 159, column: 26, scope: !396)
!411 = !DILocation(line: 159, column: 41, scope: !396)
!412 = !DILocation(line: 159, column: 15, scope: !396, atomGroup: 1, atomRank: 2)
!413 = !DILocation(line: 160, column: 46, scope: !396)
!414 = !DILocation(line: 160, column: 35, scope: !396, atomGroup: 2, atomRank: 2)
!415 = !DILocalVariable(name: "p", arg: 1, scope: !416, file: !23, line: 131, type: !419)
!416 = distinct !DISubprogram(name: "HudCombo_Zero", scope: !23, file: !23, line: 131, type: !417, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !420, keyInstructions: true)
!417 = !DISubroutineType(types: !418)
!418 = !{null, !419, !12}
!419 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!420 = !{!415, !421}
!421 = !DILocalVariable(name: "size", arg: 2, scope: !416, file: !23, line: 131, type: !12)
!422 = !DILocation(line: 0, scope: !416, inlinedAt: !423)
!423 = distinct !DILocation(line: 165, column: 5, scope: !396)
!424 = !DILocation(line: 132, column: 5, scope: !416, inlinedAt: !423)
!425 = !DILocation(line: 166, column: 12, scope: !396)
!426 = !DILocation(line: 166, column: 23, scope: !396)
!427 = !DILocation(line: 167, column: 5, scope: !396, atomGroup: 4, atomRank: 1)
!428 = !DILocation(line: 0, scope: !429)
!429 = distinct !DILexicalBlock(scope: !396, file: !23, line: 167, column: 18)
!430 = !DILocation(line: 185, column: 20, scope: !396)
!431 = !DILocation(line: 184, column: 25, scope: !396)
!432 = !DILocation(line: 184, column: 20, scope: !396)
!433 = !DILocation(line: 184, column: 35, scope: !396)
!434 = !DILocation(line: 184, column: 30, scope: !396)
!435 = !DILocation(line: 184, column: 28, scope: !396)
!436 = !DILocation(line: 184, column: 14, scope: !396)
!437 = !DILocation(line: 184, column: 13, scope: !396, atomGroup: 10, atomRank: 2)
!438 = !DILocation(line: 185, column: 5, scope: !396)
!439 = !DILocation(line: 186, column: 13, scope: !396)
!440 = !DILocation(line: 186, column: 24, scope: !396)
!441 = !DILocation(line: 186, column: 44, scope: !396)
!442 = !DILocation(line: 186, column: 13, scope: !396, atomGroup: 11, atomRank: 2)
!443 = !DILocation(line: 186, column: 5, scope: !396, atomGroup: 11, atomRank: 1)
!444 = !DILocation(line: 188, column: 20, scope: !445)
!445 = distinct !DILexicalBlock(scope: !396, file: !23, line: 186, column: 51)
!446 = !DILocation(line: 188, column: 9, scope: !445)
!447 = !DILocation(line: 189, column: 9, scope: !445)
!448 = !DILocation(line: 189, column: 20, scope: !445)
!449 = !DILocation(line: 189, column: 40, scope: !445)
!450 = !DILocation(line: 189, column: 45, scope: !445)
!451 = !DILocation(line: 189, column: 45, scope: !445, atomGroup: 12, atomRank: 2)
!452 = !DILocation(line: 189, column: 45, scope: !445, atomGroup: 12, atomRank: 1)
!453 = !DILocation(line: 192, column: 15, scope: !454)
!454 = distinct !DILexicalBlock(scope: !445, file: !23, line: 192, column: 13)
!455 = !DILocation(line: 192, column: 33, scope: !454)
!456 = !DILocation(line: 192, column: 39, scope: !454)
!457 = !DILocation(line: 192, column: 39, scope: !454, atomGroup: 13, atomRank: 2)
!458 = !DILocation(line: 192, column: 13, scope: !454, atomGroup: 13, atomRank: 1)
!459 = !DILocation(line: 193, column: 30, scope: !460)
!460 = distinct !DILexicalBlock(scope: !454, file: !23, line: 192, column: 49)
!461 = !DILocation(line: 193, column: 20, scope: !460, atomGroup: 14, atomRank: 2)
!462 = !DILocation(line: 197, column: 13, scope: !463, atomGroup: 16, atomRank: 2)
!463 = distinct !DILexicalBlock(scope: !445, file: !23, line: 197, column: 13)
!464 = !DILocation(line: 197, column: 13, scope: !463, atomGroup: 16, atomRank: 1)
!465 = !DILocation(line: 198, column: 13, scope: !466)
!466 = distinct !DILexicalBlock(scope: !463, file: !23, line: 197, column: 19)
!467 = !DILocation(line: 199, column: 13, scope: !466)
!468 = !DILocation(line: 199, column: 24, scope: !466)
!469 = !DILocation(line: 199, column: 44, scope: !466)
!470 = !DILocation(line: 199, column: 49, scope: !466)
!471 = !DILocation(line: 199, column: 49, scope: !466, atomGroup: 17, atomRank: 2)
!472 = !DILocation(line: 199, column: 49, scope: !466, atomGroup: 17, atomRank: 1)
!473 = !DILocation(line: 200, column: 20, scope: !466, atomGroup: 18, atomRank: 1)
!474 = distinct !DIAssignID()
!475 = !DILocation(line: 201, column: 9, scope: !466)
!476 = !DILocation(line: 202, column: 36, scope: !477)
!477 = distinct !DILexicalBlock(scope: !463, file: !23, line: 201, column: 16)
!478 = !DILocation(line: 202, column: 28, scope: !477, atomGroup: 19, atomRank: 2)
!479 = !DILocation(line: 202, column: 20, scope: !477, atomGroup: 19, atomRank: 1)
!480 = distinct !DIAssignID()
!481 = !DILocation(line: 206, column: 15, scope: !482)
!482 = distinct !DILexicalBlock(scope: !445, file: !23, line: 206, column: 13)
!483 = !DILocation(line: 206, column: 33, scope: !482)
!484 = !DILocation(line: 206, column: 39, scope: !482)
!485 = !DILocation(line: 206, column: 39, scope: !482, atomGroup: 21, atomRank: 2)
!486 = !DILocation(line: 206, column: 13, scope: !482, atomGroup: 21, atomRank: 1)
!487 = !DILocation(line: 207, column: 30, scope: !488)
!488 = distinct !DILexicalBlock(scope: !482, file: !23, line: 206, column: 49)
!489 = !DILocation(line: 207, column: 20, scope: !488, atomGroup: 22, atomRank: 2)
!490 = !DILocation(line: 211, column: 13, scope: !491, atomGroup: 24, atomRank: 2)
!491 = distinct !DILexicalBlock(scope: !445, file: !23, line: 211, column: 13)
!492 = !DILocation(line: 211, column: 13, scope: !491, atomGroup: 24, atomRank: 1)
!493 = !DILocation(line: 212, column: 13, scope: !494)
!494 = distinct !DILexicalBlock(scope: !491, file: !23, line: 211, column: 19)
!495 = !DILocation(line: 213, column: 13, scope: !494)
!496 = !DILocation(line: 213, column: 24, scope: !494)
!497 = !DILocation(line: 213, column: 44, scope: !494)
!498 = !DILocation(line: 213, column: 49, scope: !494)
!499 = !DILocation(line: 213, column: 49, scope: !494, atomGroup: 25, atomRank: 2)
!500 = !DILocation(line: 213, column: 49, scope: !494, atomGroup: 25, atomRank: 1)
!501 = !DILocation(line: 214, column: 9, scope: !494)
!502 = !DILocation(line: 217, column: 15, scope: !503)
!503 = distinct !DILexicalBlock(scope: !445, file: !23, line: 217, column: 13)
!504 = !DILocation(line: 217, column: 33, scope: !503)
!505 = !DILocation(line: 217, column: 39, scope: !503)
!506 = !DILocation(line: 217, column: 39, scope: !503, atomGroup: 27, atomRank: 2)
!507 = !DILocation(line: 217, column: 13, scope: !503, atomGroup: 27, atomRank: 1)
!508 = !DILocation(line: 218, column: 30, scope: !509)
!509 = distinct !DILexicalBlock(scope: !503, file: !23, line: 217, column: 49)
!510 = !DILocation(line: 218, column: 20, scope: !509, atomGroup: 28, atomRank: 2)
!511 = !DILocation(line: 222, column: 13, scope: !512, atomGroup: 30, atomRank: 2)
!512 = distinct !DILexicalBlock(scope: !445, file: !23, line: 222, column: 13)
!513 = !DILocation(line: 222, column: 13, scope: !512, atomGroup: 30, atomRank: 1)
!514 = !DILocation(line: 223, column: 13, scope: !515)
!515 = distinct !DILexicalBlock(scope: !512, file: !23, line: 222, column: 19)
!516 = !DILocation(line: 224, column: 13, scope: !515)
!517 = !DILocation(line: 224, column: 24, scope: !515)
!518 = !DILocation(line: 224, column: 44, scope: !515)
!519 = !DILocation(line: 224, column: 49, scope: !515)
!520 = !DILocation(line: 224, column: 49, scope: !515, atomGroup: 31, atomRank: 2)
!521 = !DILocation(line: 224, column: 49, scope: !515, atomGroup: 31, atomRank: 1)
!522 = !DILocation(line: 225, column: 9, scope: !515)
!523 = !DILocation(line: 226, column: 36, scope: !524)
!524 = distinct !DILexicalBlock(scope: !512, file: !23, line: 225, column: 16)
!525 = !DILocation(line: 226, column: 28, scope: !524, atomGroup: 32, atomRank: 2)
!526 = !DILocation(line: 226, column: 20, scope: !524, atomGroup: 32, atomRank: 1)
!527 = distinct !DIAssignID()
!528 = !DILocation(line: 231, column: 9, scope: !445)
!529 = !DILocation(line: 232, column: 9, scope: !445, atomGroup: 34, atomRank: 1)
!530 = !DILocation(line: 234, column: 12, scope: !396)
!531 = !DILocation(line: 234, column: 12, scope: !396, atomGroup: 35, atomRank: 2)
!532 = !DILocation(line: 234, column: 12, scope: !396, atomGroup: 35, atomRank: 1)
!533 = distinct !DIAssignID()
!534 = !DILocation(line: 235, column: 13, scope: !535, atomGroup: 36, atomRank: 2)
!535 = distinct !DILexicalBlock(scope: !396, file: !23, line: 235, column: 9)
!536 = !DILocation(line: 235, column: 13, scope: !535, atomGroup: 36, atomRank: 1)
!537 = !DILocation(line: 236, column: 9, scope: !538)
!538 = distinct !DILexicalBlock(scope: !535, file: !23, line: 235, column: 19)
!539 = !DILocation(line: 236, column: 16, scope: !538)
!540 = !DILocation(line: 236, column: 16, scope: !538, atomGroup: 37, atomRank: 2)
!541 = !DILocation(line: 236, column: 16, scope: !538, atomGroup: 37, atomRank: 1)
!542 = distinct !DIAssignID()
!543 = !DILocation(line: 237, column: 5, scope: !538)
!544 = !DILocation(line: 238, column: 11, scope: !545)
!545 = distinct !DILexicalBlock(scope: !396, file: !23, line: 238, column: 9)
!546 = !DILocation(line: 238, column: 22, scope: !545)
!547 = !DILocation(line: 238, column: 30, scope: !545)
!548 = !DILocation(line: 238, column: 46, scope: !545, atomGroup: 38, atomRank: 2)
!549 = !DILocation(line: 0, scope: !545)
!550 = !DILocation(line: 238, column: 46, scope: !545, atomGroup: 38, atomRank: 1)
!551 = !DILocation(line: 239, column: 38, scope: !552)
!552 = distinct !DILexicalBlock(scope: !545, file: !23, line: 238, column: 52)
!553 = !DILocation(line: 239, column: 9, scope: !552)
!554 = !DILocation(line: 240, column: 5, scope: !552)
!555 = !DILocation(line: 241, column: 34, scope: !556)
!556 = distinct !DILexicalBlock(scope: !545, file: !23, line: 240, column: 12)
!557 = !DILocation(line: 241, column: 49, scope: !556)
!558 = !DILocation(line: 241, column: 9, scope: !556)
!559 = !DILocation(line: 243, column: 1, scope: !396)
!560 = !DILocation(line: 243, column: 1, scope: !396, atomGroup: 39, atomRank: 1)
!561 = !DISubprogram(name: "HudSprite_InitTex", scope: !86, file: !86, line: 122, type: !562, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!562 = !DISubroutineType(types: !563)
!563 = !{null, !564, !565, !8, !8}
!564 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !120, size: 64)
!565 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 64)
!566 = !DISubprogram(name: "HudSprite_Show", scope: !86, file: !86, line: 109, type: !567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!567 = !DISubroutineType(types: !568)
!568 = !{null, !564, !8}
!569 = !DISubprogram(name: "Ramp_Start", scope: !53, file: !53, line: 40, type: !570, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!570 = !DISubroutineType(types: !571)
!571 = !{null, !389, !5, !5, !5}
!572 = !DISubprogram(name: "HudNode_SetOfs", scope: !23, file: !23, line: 127, type: !394, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!573 = distinct !DISubprogram(name: "HudCombo_UpdateText", scope: !23, file: !23, line: 246, type: !207, scopeLine: 246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !574, keyInstructions: true)
!574 = !{!575, !576, !577, !578, !579, !580, !581}
!575 = !DILocalVariable(name: "node", arg: 1, scope: !573, file: !23, line: 246, type: !209)
!576 = !DILocalVariable(name: "pos", scope: !573, file: !23, line: 247, type: !197)
!577 = !DILocalVariable(name: "alpha", scope: !573, file: !23, line: 248, type: !8)
!578 = !DILocalVariable(name: "ramp", scope: !573, file: !23, line: 249, type: !402)
!579 = !DILocalVariable(name: "spr", scope: !573, file: !23, line: 250, type: !119)
!580 = !DILocalVariable(name: "width", scope: !573, file: !23, line: 251, type: !5)
!581 = !DILocalVariable(name: "done", scope: !573, file: !23, line: 252, type: !8)
!582 = distinct !DIAssignID()
!583 = !DILocation(line: 0, scope: !573)
!584 = !DILocation(line: 247, column: 5, scope: !573)
!585 = !DILocation(line: 249, column: 35, scope: !573)
!586 = !DILocation(line: 249, column: 46, scope: !573)
!587 = !DILocation(line: 249, column: 66, scope: !573)
!588 = !DILocation(line: 249, column: 35, scope: !573, atomGroup: 2, atomRank: 2)
!589 = !DILocation(line: 0, scope: !416, inlinedAt: !590)
!590 = distinct !DILocation(line: 254, column: 5, scope: !573)
!591 = !DILocation(line: 132, column: 5, scope: !416, inlinedAt: !590)
!592 = !DILocation(line: 255, column: 12, scope: !573)
!593 = !DILocation(line: 255, column: 23, scope: !573)
!594 = !DILocation(line: 255, column: 12, scope: !573, atomGroup: 3, atomRank: 2)
!595 = !DILocation(line: 256, column: 25, scope: !573)
!596 = !DILocation(line: 256, column: 20, scope: !573)
!597 = !DILocation(line: 256, column: 35, scope: !573)
!598 = !DILocation(line: 256, column: 30, scope: !573)
!599 = !DILocation(line: 256, column: 28, scope: !573)
!600 = !DILocation(line: 256, column: 14, scope: !573)
!601 = !DILocation(line: 256, column: 13, scope: !573, atomGroup: 4, atomRank: 2)
!602 = !DILocation(line: 257, column: 20, scope: !573)
!603 = !DILocation(line: 257, column: 5, scope: !573)
!604 = !DILocation(line: 258, column: 13, scope: !573)
!605 = !DILocation(line: 258, column: 24, scope: !573)
!606 = !DILocation(line: 258, column: 45, scope: !573)
!607 = !DILocation(line: 258, column: 13, scope: !573, atomGroup: 5, atomRank: 2)
!608 = !DILocation(line: 258, column: 5, scope: !573, atomGroup: 5, atomRank: 1)
!609 = !DILocation(line: 260, column: 20, scope: !610)
!610 = distinct !DILexicalBlock(scope: !573, file: !23, line: 258, column: 52)
!611 = !DILocation(line: 260, column: 9, scope: !610)
!612 = !DILocation(line: 261, column: 9, scope: !610)
!613 = !DILocation(line: 261, column: 20, scope: !610)
!614 = !DILocation(line: 261, column: 41, scope: !610)
!615 = !DILocation(line: 261, column: 46, scope: !610)
!616 = !DILocation(line: 261, column: 46, scope: !610, atomGroup: 6, atomRank: 2)
!617 = !DILocation(line: 261, column: 46, scope: !610, atomGroup: 6, atomRank: 1)
!618 = !DILocation(line: 264, column: 15, scope: !619)
!619 = distinct !DILexicalBlock(scope: !610, file: !23, line: 264, column: 13)
!620 = !DILocation(line: 264, column: 33, scope: !619)
!621 = !DILocation(line: 264, column: 39, scope: !619)
!622 = !DILocation(line: 264, column: 39, scope: !619, atomGroup: 7, atomRank: 2)
!623 = !DILocation(line: 264, column: 13, scope: !619, atomGroup: 7, atomRank: 1)
!624 = !DILocation(line: 265, column: 30, scope: !625)
!625 = distinct !DILexicalBlock(scope: !619, file: !23, line: 264, column: 49)
!626 = !DILocation(line: 265, column: 20, scope: !625, atomGroup: 8, atomRank: 2)
!627 = !DILocation(line: 269, column: 13, scope: !628, atomGroup: 10, atomRank: 2)
!628 = distinct !DILexicalBlock(scope: !610, file: !23, line: 269, column: 13)
!629 = !DILocation(line: 269, column: 13, scope: !628, atomGroup: 10, atomRank: 1)
!630 = !DILocation(line: 270, column: 13, scope: !631)
!631 = distinct !DILexicalBlock(scope: !628, file: !23, line: 269, column: 19)
!632 = !DILocation(line: 272, column: 13, scope: !631)
!633 = !DILocation(line: 272, column: 24, scope: !631)
!634 = !DILocation(line: 272, column: 45, scope: !631)
!635 = !DILocation(line: 272, column: 50, scope: !631)
!636 = !DILocation(line: 272, column: 50, scope: !631, atomGroup: 12, atomRank: 2)
!637 = !DILocation(line: 272, column: 50, scope: !631, atomGroup: 12, atomRank: 1)
!638 = !DILocation(line: 273, column: 20, scope: !631, atomGroup: 13, atomRank: 1)
!639 = distinct !DIAssignID()
!640 = !DILocation(line: 274, column: 9, scope: !631)
!641 = !DILocation(line: 275, column: 36, scope: !642)
!642 = distinct !DILexicalBlock(scope: !628, file: !23, line: 274, column: 16)
!643 = !DILocation(line: 275, column: 28, scope: !642, atomGroup: 14, atomRank: 2)
!644 = !DILocation(line: 275, column: 20, scope: !642, atomGroup: 14, atomRank: 1)
!645 = distinct !DIAssignID()
!646 = !DILocation(line: 276, column: 38, scope: !642, atomGroup: 15, atomRank: 4)
!647 = !DILocation(line: 276, column: 21, scope: !642, atomGroup: 15, atomRank: 3)
!648 = !DILocation(line: 280, column: 15, scope: !649)
!649 = distinct !DILexicalBlock(scope: !610, file: !23, line: 280, column: 13)
!650 = !DILocation(line: 280, column: 33, scope: !649)
!651 = !DILocation(line: 280, column: 39, scope: !649)
!652 = !DILocation(line: 280, column: 39, scope: !649, atomGroup: 17, atomRank: 2)
!653 = !DILocation(line: 280, column: 13, scope: !649, atomGroup: 17, atomRank: 1)
!654 = !DILocation(line: 281, column: 30, scope: !655)
!655 = distinct !DILexicalBlock(scope: !649, file: !23, line: 280, column: 49)
!656 = !DILocation(line: 281, column: 20, scope: !655, atomGroup: 18, atomRank: 2)
!657 = !DILocation(line: 285, column: 13, scope: !658, atomGroup: 20, atomRank: 2)
!658 = distinct !DILexicalBlock(scope: !610, file: !23, line: 285, column: 13)
!659 = !DILocation(line: 285, column: 13, scope: !658, atomGroup: 20, atomRank: 1)
!660 = !DILocation(line: 286, column: 13, scope: !661)
!661 = distinct !DILexicalBlock(scope: !658, file: !23, line: 285, column: 19)
!662 = !DILocation(line: 287, column: 13, scope: !661)
!663 = !DILocation(line: 287, column: 24, scope: !661)
!664 = !DILocation(line: 287, column: 45, scope: !661)
!665 = !DILocation(line: 287, column: 50, scope: !661)
!666 = !DILocation(line: 287, column: 50, scope: !661, atomGroup: 21, atomRank: 2)
!667 = !DILocation(line: 287, column: 50, scope: !661, atomGroup: 21, atomRank: 1)
!668 = !DILocation(line: 288, column: 9, scope: !661)
!669 = !DILocation(line: 291, column: 15, scope: !670)
!670 = distinct !DILexicalBlock(scope: !610, file: !23, line: 291, column: 13)
!671 = !DILocation(line: 291, column: 33, scope: !670)
!672 = !DILocation(line: 291, column: 39, scope: !670)
!673 = !DILocation(line: 291, column: 39, scope: !670, atomGroup: 23, atomRank: 2)
!674 = !DILocation(line: 291, column: 13, scope: !670, atomGroup: 23, atomRank: 1)
!675 = !DILocation(line: 292, column: 30, scope: !676)
!676 = distinct !DILexicalBlock(scope: !670, file: !23, line: 291, column: 49)
!677 = !DILocation(line: 292, column: 20, scope: !676, atomGroup: 24, atomRank: 2)
!678 = !DILocation(line: 296, column: 13, scope: !679, atomGroup: 26, atomRank: 2)
!679 = distinct !DILexicalBlock(scope: !610, file: !23, line: 296, column: 13)
!680 = !DILocation(line: 296, column: 13, scope: !679, atomGroup: 26, atomRank: 1)
!681 = !DILocation(line: 297, column: 13, scope: !682)
!682 = distinct !DILexicalBlock(scope: !679, file: !23, line: 296, column: 19)
!683 = !DILocation(line: 299, column: 13, scope: !682)
!684 = !DILocation(line: 299, column: 24, scope: !682)
!685 = !DILocation(line: 299, column: 45, scope: !682)
!686 = !DILocation(line: 299, column: 50, scope: !682)
!687 = !DILocation(line: 299, column: 50, scope: !682, atomGroup: 28, atomRank: 2)
!688 = !DILocation(line: 299, column: 50, scope: !682, atomGroup: 28, atomRank: 1)
!689 = !DILocation(line: 300, column: 9, scope: !682)
!690 = !DILocation(line: 301, column: 36, scope: !691)
!691 = distinct !DILexicalBlock(scope: !679, file: !23, line: 300, column: 16)
!692 = !DILocation(line: 301, column: 28, scope: !691, atomGroup: 29, atomRank: 2)
!693 = !DILocation(line: 301, column: 20, scope: !691, atomGroup: 29, atomRank: 1)
!694 = distinct !DIAssignID()
!695 = !DILocation(line: 302, column: 38, scope: !691, atomGroup: 30, atomRank: 4)
!696 = !DILocation(line: 302, column: 21, scope: !691, atomGroup: 30, atomRank: 3)
!697 = !DILocation(line: 307, column: 9, scope: !610)
!698 = !DILocation(line: 308, column: 9, scope: !610, atomGroup: 32, atomRank: 1)
!699 = !DILocation(line: 310, column: 5, scope: !573)
!700 = !DILocation(line: 311, column: 12, scope: !573)
!701 = !DILocation(line: 311, column: 12, scope: !573, atomGroup: 33, atomRank: 2)
!702 = !DILocation(line: 311, column: 12, scope: !573, atomGroup: 33, atomRank: 1)
!703 = distinct !DIAssignID()
!704 = !DILocation(line: 312, column: 11, scope: !705)
!705 = distinct !DILexicalBlock(scope: !573, file: !23, line: 312, column: 9)
!706 = !DILocation(line: 312, column: 22, scope: !705)
!707 = !DILocation(line: 312, column: 30, scope: !705)
!708 = !DILocation(line: 312, column: 46, scope: !705, atomGroup: 34, atomRank: 2)
!709 = !DILocation(line: 0, scope: !705)
!710 = !DILocation(line: 312, column: 46, scope: !705, atomGroup: 34, atomRank: 1)
!711 = !DILocation(line: 313, column: 38, scope: !712)
!712 = distinct !DILexicalBlock(scope: !705, file: !23, line: 312, column: 52)
!713 = !DILocation(line: 313, column: 9, scope: !712)
!714 = !DILocation(line: 314, column: 5, scope: !712)
!715 = !DILocation(line: 315, column: 34, scope: !716)
!716 = distinct !DILexicalBlock(scope: !705, file: !23, line: 314, column: 12)
!717 = !DILocation(line: 315, column: 49, scope: !716)
!718 = !DILocation(line: 315, column: 9, scope: !716)
!719 = !DILocation(line: 317, column: 1, scope: !573)
!720 = !DILocation(line: 317, column: 1, scope: !573, atomGroup: 35, atomRank: 1)
!721 = !DISubprogram(name: "HudSprite_SetColor", scope: !86, file: !86, line: 114, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!722 = !DISubroutineType(types: !723)
!723 = !{null, !564, !8, !8, !8, !8}
!724 = distinct !DISubprogram(name: "HudCombo_SetHitDigits", scope: !23, file: !23, line: 326, type: !207, scopeLine: 326, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !725, keyInstructions: true)
!725 = !{!726, !727, !731, !735, !736, !737, !738, !739, !740}
!726 = !DILocalVariable(name: "node", arg: 1, scope: !724, file: !23, line: 326, type: !209)
!727 = !DILocalVariable(name: "Port_pow", scope: !724, file: !23, line: 327, type: !728)
!728 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 224, elements: !729)
!729 = !{!730}
!730 = !DISubrange(count: 7)
!731 = !DILocalVariable(name: "uvs", scope: !724, file: !23, line: 328, type: !732)
!732 = !DICompositeType(tag: DW_TAG_array_type, baseType: !16, size: 640, elements: !733)
!733 = !{!734, !76}
!734 = !DISubrange(count: 10)
!735 = !DILocalVariable(name: "ofs", scope: !724, file: !23, line: 333, type: !68)
!736 = !DILocalVariable(name: "hits", scope: !724, file: !23, line: 334, type: !12)
!737 = !DILocalVariable(name: "i", scope: !724, file: !23, line: 335, type: !8)
!738 = !DILocalVariable(name: "spr", scope: !724, file: !23, line: 336, type: !119)
!739 = !DILocalVariable(name: "digit", scope: !724, file: !23, line: 337, type: !12)
!740 = !DILocalVariable(name: "step", scope: !741, file: !23, line: 350, type: !8)
!741 = distinct !DILexicalBlock(scope: !742, file: !23, line: 349, column: 9)
!742 = distinct !DILexicalBlock(scope: !743, file: !23, line: 343, column: 34)
!743 = distinct !DILexicalBlock(scope: !724, file: !23, line: 343, column: 5)
!744 = distinct !DIAssignID()
!745 = !DILocation(line: 0, scope: !724)
!746 = distinct !DIAssignID()
!747 = distinct !DIAssignID()
!748 = distinct !DIAssignID()
!749 = distinct !DIAssignID()
!750 = !DILocation(line: 333, column: 5, scope: !724)
!751 = !DILocation(line: 0, scope: !416, inlinedAt: !752)
!752 = distinct !DILocation(line: 339, column: 5, scope: !724)
!753 = !DILocation(line: 132, column: 5, scope: !416, inlinedAt: !752)
!754 = !DILocation(line: 340, column: 12, scope: !724)
!755 = !DILocation(line: 340, column: 23, scope: !724)
!756 = !DILocation(line: 340, column: 39, scope: !724)
!757 = !DILocation(line: 340, column: 12, scope: !724, atomGroup: 3, atomRank: 2)
!758 = !DILocation(line: 341, column: 12, scope: !724, atomGroup: 4, atomRank: 1)
!759 = distinct !DIAssignID()
!760 = !DILocation(line: 342, column: 5, scope: !724)
!761 = !DILocation(line: 342, column: 12, scope: !724, atomGroup: 5, atomRank: 1)
!762 = distinct !DIAssignID()
!763 = !DILocation(line: 343, column: 5, scope: !724, atomGroup: 97, atomRank: 1)
!764 = !DILocation(line: 358, column: 21, scope: !765)
!765 = distinct !DILexicalBlock(scope: !724, file: !23, line: 357, column: 8)
!766 = !DILocation(line: 358, column: 15, scope: !765)
!767 = !DILocation(line: 358, column: 15, scope: !765, atomGroup: 15, atomRank: 2)
!768 = !DILocation(line: 360, column: 18, scope: !769)
!769 = distinct !DILexicalBlock(scope: !765, file: !23, line: 360, column: 13)
!770 = !DILocation(line: 360, column: 21, scope: !769, atomGroup: 17, atomRank: 2)
!771 = !DILocation(line: 360, column: 34, scope: !769, atomGroup: 17, atomRank: 1)
!772 = !DILocation(line: 344, column: 21, scope: !742)
!773 = !DILocation(line: 344, column: 31, scope: !742)
!774 = !DILocation(line: 344, column: 15, scope: !742)
!775 = !DILocation(line: 344, column: 15, scope: !742, atomGroup: 9, atomRank: 2)
!776 = !DILocation(line: 345, column: 27, scope: !742)
!777 = !DILocation(line: 345, column: 32, scope: !742)
!778 = !DILocation(line: 345, column: 43, scope: !742)
!779 = !DILocation(line: 345, column: 9, scope: !742)
!780 = !DILocation(line: 346, column: 9, scope: !742)
!781 = !DILocation(line: 347, column: 24, scope: !742)
!782 = !DILocation(line: 347, column: 22, scope: !742)
!783 = !DILocation(line: 347, column: 42, scope: !742)
!784 = !DILocation(line: 347, column: 40, scope: !742, atomGroup: 10, atomRank: 2)
!785 = !DILocation(line: 348, column: 9, scope: !742)
!786 = !DILocation(line: 0, scope: !741)
!787 = !DILocation(line: 352, column: 44, scope: !741)
!788 = !DILocation(line: 352, column: 42, scope: !741)
!789 = !DILocation(line: 352, column: 52, scope: !741)
!790 = !DILocation(line: 352, column: 13, scope: !741)
!791 = !DILocation(line: 354, column: 30, scope: !742)
!792 = !DILocation(line: 354, column: 45, scope: !742)
!793 = !DILocation(line: 354, column: 60, scope: !742)
!794 = !DILocation(line: 354, column: 75, scope: !742)
!795 = !DILocation(line: 354, column: 9, scope: !742)
!796 = !DILocation(line: 343, column: 24, scope: !743, atomGroup: 7, atomRank: 1)
!797 = !DILocation(line: 343, column: 5, scope: !724, atomGroup: 8, atomRank: 1)
!798 = distinct !{!798, !799, !800}
!799 = !DILocation(line: 343, column: 5, scope: !724)
!800 = !DILocation(line: 355, column: 5, scope: !724)
!801 = !DILocation(line: 360, column: 42, scope: !769)
!802 = !DILocation(line: 360, column: 45, scope: !769, atomGroup: 18, atomRank: 2)
!803 = !DILocation(line: 360, column: 34, scope: !769, atomGroup: 18, atomRank: 1)
!804 = !DILocation(line: 363, column: 24, scope: !765)
!805 = !DILocation(line: 363, column: 9, scope: !765)
!806 = !DILocation(line: 358, column: 15, scope: !765, atomGroup: 98, atomRank: 2)
!807 = !DILocation(line: 360, column: 21, scope: !769, atomGroup: 100, atomRank: 2)
!808 = !DILocation(line: 360, column: 34, scope: !769, atomGroup: 100, atomRank: 1)
!809 = !DILocation(line: 360, column: 45, scope: !769, atomGroup: 101, atomRank: 2)
!810 = !DILocation(line: 360, column: 34, scope: !769, atomGroup: 101, atomRank: 1)
!811 = !DILocation(line: 358, column: 15, scope: !765, atomGroup: 104, atomRank: 2)
!812 = !DILocation(line: 360, column: 21, scope: !769, atomGroup: 106, atomRank: 2)
!813 = !DILocation(line: 360, column: 34, scope: !769, atomGroup: 106, atomRank: 1)
!814 = !DILocation(line: 360, column: 45, scope: !769, atomGroup: 107, atomRank: 2)
!815 = !DILocation(line: 360, column: 34, scope: !769, atomGroup: 107, atomRank: 1)
!816 = !DILocation(line: 358, column: 15, scope: !765, atomGroup: 110, atomRank: 2)
!817 = !DILocation(line: 360, column: 21, scope: !769, atomGroup: 112, atomRank: 2)
!818 = !DILocation(line: 360, column: 34, scope: !769, atomGroup: 112, atomRank: 1)
!819 = !DILocation(line: 360, column: 45, scope: !769, atomGroup: 113, atomRank: 2)
!820 = !DILocation(line: 360, column: 34, scope: !769, atomGroup: 113, atomRank: 1)
!821 = !DILocation(line: 358, column: 15, scope: !765, atomGroup: 116, atomRank: 2)
!822 = !DILocation(line: 360, column: 21, scope: !769, atomGroup: 118, atomRank: 2)
!823 = !DILocation(line: 360, column: 34, scope: !769, atomGroup: 118, atomRank: 1)
!824 = !DILocation(line: 360, column: 45, scope: !769, atomGroup: 119, atomRank: 2)
!825 = !DILocation(line: 360, column: 34, scope: !769, atomGroup: 119, atomRank: 1)
!826 = !DILocation(line: 364, column: 5, scope: !765, atomGroup: 121, atomRank: 1)
!827 = !DILocation(line: 365, column: 1, scope: !724)
!828 = !DILocation(line: 365, column: 1, scope: !724, atomGroup: 22, atomRank: 1)
!829 = !DISubprogram(name: "HudSprite_SetRect", scope: !86, file: !86, line: 111, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!830 = !DISubprogram(name: "HudSprite_Move", scope: !86, file: !86, line: 116, type: !831, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!831 = !DISubroutineType(types: !832)
!832 = !{null, !564, !8, !8}
!833 = !DISubprogram(name: "HudSprite_SetUv", scope: !86, file: !86, line: 112, type: !722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!834 = distinct !DISubprogram(name: "HudCombo_SetDamageDigits", scope: !23, file: !23, line: 371, type: !207, scopeLine: 371, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !835, keyInstructions: true)
!835 = !{!836, !837, !838, !841, !842, !843, !844, !845, !846, !847, !849, !850}
!836 = !DILocalVariable(name: "node", arg: 1, scope: !834, file: !23, line: 371, type: !209)
!837 = !DILocalVariable(name: "ramp", scope: !834, file: !23, line: 372, type: !402)
!838 = !DILocalVariable(name: "Port_pow", scope: !834, file: !23, line: 373, type: !839)
!839 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 320, elements: !840)
!840 = !{!734}
!841 = !DILocalVariable(name: "uvs", scope: !834, file: !23, line: 374, type: !732)
!842 = !DILocalVariable(name: "ofs", scope: !834, file: !23, line: 379, type: !68)
!843 = !DILocalVariable(name: "value", scope: !834, file: !23, line: 380, type: !12)
!844 = !DILocalVariable(name: "i", scope: !834, file: !23, line: 381, type: !8)
!845 = !DILocalVariable(name: "spr", scope: !834, file: !23, line: 382, type: !119)
!846 = !DILocalVariable(name: "digit", scope: !834, file: !23, line: 383, type: !12)
!847 = !DILocalVariable(name: "__r2l1", scope: !848, file: !23, line: 400, type: !8)
!848 = distinct !DILexicalBlock(scope: !834, file: !23, line: 400, column: 6)
!849 = !DILocalVariable(name: "__r2l2", scope: !848, file: !23, line: 400, type: !119)
!850 = !DILocalVariable(name: "step", scope: !851, file: !23, line: 416, type: !8)
!851 = distinct !DILexicalBlock(scope: !852, file: !23, line: 415, column: 9)
!852 = distinct !DILexicalBlock(scope: !853, file: !23, line: 403, column: 35)
!853 = distinct !DILexicalBlock(scope: !834, file: !23, line: 403, column: 5)
!854 = distinct !DIAssignID()
!855 = !DILocation(line: 0, scope: !834)
!856 = !DILocation(line: 372, column: 35, scope: !834)
!857 = !DILocation(line: 372, column: 46, scope: !834)
!858 = !DILocation(line: 372, column: 67, scope: !834)
!859 = !DILocation(line: 372, column: 35, scope: !834, atomGroup: 1, atomRank: 2)
!860 = !DILocation(line: 379, column: 5, scope: !834)
!861 = !DILocation(line: 0, scope: !416, inlinedAt: !862)
!862 = distinct !DILocation(line: 385, column: 5, scope: !834)
!863 = !DILocation(line: 132, column: 5, scope: !416, inlinedAt: !862)
!864 = !DILocation(line: 386, column: 11, scope: !865)
!865 = distinct !DILexicalBlock(scope: !834, file: !23, line: 386, column: 9)
!866 = !DILocation(line: 386, column: 29, scope: !865)
!867 = !DILocation(line: 386, column: 35, scope: !865)
!868 = !DILocation(line: 386, column: 35, scope: !865, atomGroup: 4, atomRank: 2)
!869 = !DILocation(line: 386, column: 9, scope: !865, atomGroup: 4, atomRank: 1)
!870 = !DILocation(line: 387, column: 19, scope: !871)
!871 = distinct !DILexicalBlock(scope: !865, file: !23, line: 386, column: 45)
!872 = !DILocation(line: 387, column: 9, scope: !871)
!873 = !DILocation(line: 388, column: 5, scope: !871)
!874 = !DILocation(line: 389, column: 9, scope: !875)
!875 = distinct !DILexicalBlock(scope: !834, file: !23, line: 389, column: 9)
!876 = !DILocation(line: 389, column: 20, scope: !875)
!877 = !DILocation(line: 389, column: 38, scope: !875)
!878 = !DILocation(line: 389, column: 44, scope: !875, atomGroup: 5, atomRank: 2)
!879 = !DILocation(line: 389, column: 48, scope: !875, atomGroup: 5, atomRank: 1)
!880 = !DILocation(line: 389, column: 57, scope: !875)
!881 = !DILocation(line: 389, column: 72, scope: !875)
!882 = !DILocation(line: 389, column: 63, scope: !875, atomGroup: 6, atomRank: 2)
!883 = !DILocation(line: 389, column: 48, scope: !875, atomGroup: 6, atomRank: 1)
!884 = !DILocation(line: 392, column: 28, scope: !885)
!885 = distinct !DILexicalBlock(scope: !875, file: !23, line: 391, column: 12)
!886 = !DILocation(line: 392, column: 17, scope: !885)
!887 = !DILocation(line: 392, column: 17, scope: !885, atomGroup: 8, atomRank: 2)
!888 = !DILocation(line: 393, column: 17, scope: !885)
!889 = !DILocation(line: 394, column: 58, scope: !885)
!890 = !DILocation(line: 394, column: 17, scope: !885)
!891 = !DILocation(line: 394, column: 100, scope: !885)
!892 = !DILocation(line: 393, column: 28, scope: !885, atomGroup: 9, atomRank: 3)
!893 = !DILocation(line: 393, column: 17, scope: !885, atomGroup: 9, atomRank: 2)
!894 = !DILocation(line: 0, scope: !875)
!895 = !DILocation(line: 396, column: 15, scope: !896, atomGroup: 10, atomRank: 1)
!896 = distinct !DILexicalBlock(scope: !834, file: !23, line: 396, column: 9)
!897 = !DILocation(line: 399, column: 29, scope: !834)
!898 = !DILocation(line: 399, column: 23, scope: !834)
!899 = !DILocation(line: 399, column: 5, scope: !834)
!900 = !DILocation(line: 400, column: 51, scope: !848)
!901 = !DILocation(line: 400, column: 62, scope: !848)
!902 = !DILocation(line: 400, column: 80, scope: !848)
!903 = !DILocalVariable(name: "value", arg: 1, scope: !904, file: !23, line: 321, type: !12)
!904 = distinct !DISubprogram(name: "HudCombo_ExtraWidth", scope: !23, file: !23, line: 321, type: !905, scopeLine: 321, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !907, keyInstructions: true)
!905 = !DISubroutineType(types: !906)
!906 = !{!8, !12, !8, !8}
!907 = !{!903, !908, !909, !910}
!908 = !DILocalVariable(name: "original", arg: 2, scope: !904, file: !23, line: 321, type: !8)
!909 = !DILocalVariable(name: "step", arg: 3, scope: !904, file: !23, line: 321, type: !8)
!910 = !DILocalVariable(name: "digits", scope: !904, file: !23, line: 322, type: !8)
!911 = !DILocation(line: 0, scope: !904, inlinedAt: !912)
!912 = distinct !DILocation(line: 400, column: 31, scope: !848)
!913 = !DILocation(line: 322, column: 26, scope: !904, inlinedAt: !912, atomGroup: 122, atomRank: 1)
!914 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !912, atomGroup: 123, atomRank: 1)
!915 = !DILocation(line: 322, column: 37, scope: !916, inlinedAt: !912, atomGroup: 4, atomRank: 2)
!916 = distinct !DILexicalBlock(scope: !904, file: !23, line: 322, column: 31)
!917 = !DILocation(line: 322, column: 48, scope: !916, inlinedAt: !912, atomGroup: 5, atomRank: 2)
!918 = !DILocation(line: 322, column: 26, scope: !904, inlinedAt: !912, atomGroup: 2, atomRank: 1)
!919 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !912, atomGroup: 3, atomRank: 1)
!920 = distinct !{!920, !921, !922}
!921 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !912)
!922 = !DILocation(line: 322, column: 51, scope: !904, inlinedAt: !912)
!923 = !DILocation(line: 322, column: 65, scope: !904, inlinedAt: !912, atomGroup: 7, atomRank: 2)
!924 = !DILocation(line: 322, column: 59, scope: !904, inlinedAt: !912, atomGroup: 7, atomRank: 1)
!925 = !DILocation(line: 322, column: 59, scope: !904, inlinedAt: !912)
!926 = !DILocation(line: 0, scope: !848)
!927 = !DILocation(line: 400, column: 122, scope: !848)
!928 = !DILocation(line: 400, column: 116, scope: !848, atomGroup: 13, atomRank: 2)
!929 = !DILocation(line: 400, column: 150, scope: !848)
!930 = !DILocation(line: 400, column: 135, scope: !848)
!931 = !DILocation(line: 401, column: 12, scope: !834, atomGroup: 14, atomRank: 1)
!932 = distinct !DIAssignID()
!933 = !DILocation(line: 402, column: 5, scope: !834)
!934 = !DILocation(line: 402, column: 12, scope: !834, atomGroup: 15, atomRank: 1)
!935 = distinct !DIAssignID()
!936 = !DILocation(line: 403, column: 5, scope: !834, atomGroup: 127, atomRank: 1)
!937 = !DILocation(line: 404, column: 21, scope: !852)
!938 = !DILocation(line: 404, column: 31, scope: !852)
!939 = !DILocation(line: 404, column: 15, scope: !852)
!940 = !DILocation(line: 404, column: 15, scope: !852, atomGroup: 19, atomRank: 2)
!941 = !DILocation(line: 405, column: 27, scope: !852)
!942 = !DILocation(line: 405, column: 32, scope: !852)
!943 = !DILocation(line: 405, column: 43, scope: !852)
!944 = !DILocation(line: 405, column: 9, scope: !852)
!945 = !DILocation(line: 406, column: 9, scope: !852)
!946 = !DILocation(line: 407, column: 25, scope: !852)
!947 = !DILocation(line: 407, column: 23, scope: !852)
!948 = !DILocation(line: 407, column: 37, scope: !852, atomGroup: 20, atomRank: 2)
!949 = !DILocation(line: 408, column: 15, scope: !950)
!950 = distinct !DILexicalBlock(scope: !852, file: !23, line: 408, column: 13)
!951 = !DILocation(line: 408, column: 33, scope: !950)
!952 = !DILocation(line: 408, column: 39, scope: !950)
!953 = !DILocation(line: 408, column: 48, scope: !950, atomGroup: 21, atomRank: 1)
!954 = !DILocation(line: 408, column: 91, scope: !950)
!955 = !DILocation(line: 408, column: 106, scope: !950)
!956 = !DILocation(line: 408, column: 97, scope: !950, atomGroup: 24, atomRank: 2)
!957 = !DILocation(line: 408, column: 82, scope: !950, atomGroup: 24, atomRank: 1)
!958 = !DILocation(line: 410, column: 25, scope: !959, atomGroup: 25, atomRank: 2)
!959 = distinct !DILexicalBlock(scope: !960, file: !23, line: 409, column: 16)
!960 = distinct !DILexicalBlock(scope: !950, file: !23, line: 408, column: 114)
!961 = !DILocation(line: 411, column: 31, scope: !960)
!962 = !DILocation(line: 411, column: 42, scope: !960)
!963 = !DILocation(line: 411, column: 63, scope: !960)
!964 = !DILocation(line: 411, column: 28, scope: !960, atomGroup: 26, atomRank: 1)
!965 = !DILocation(line: 411, column: 13, scope: !959, atomGroup: 27, atomRank: 1)
!966 = distinct !{!966, !967, !968}
!967 = !DILocation(line: 409, column: 13, scope: !960)
!968 = !DILocation(line: 411, column: 68, scope: !960)
!969 = !DILocation(line: 412, column: 53, scope: !960, atomGroup: 28, atomRank: 2)
!970 = !DILocation(line: 412, column: 51, scope: !960, atomGroup: 28, atomRank: 1)
!971 = !DILocation(line: 413, column: 9, scope: !960)
!972 = !DILocation(line: 0, scope: !852)
!973 = !DILocation(line: 414, column: 9, scope: !852)
!974 = !DILocation(line: 0, scope: !851)
!975 = !DILocation(line: 418, column: 44, scope: !851)
!976 = !DILocation(line: 418, column: 42, scope: !851)
!977 = !DILocation(line: 418, column: 52, scope: !851)
!978 = !DILocation(line: 418, column: 13, scope: !851)
!979 = !DILocation(line: 420, column: 30, scope: !852)
!980 = !DILocation(line: 420, column: 44, scope: !852)
!981 = !DILocation(line: 420, column: 49, scope: !852)
!982 = !DILocation(line: 420, column: 63, scope: !852)
!983 = !DILocation(line: 420, column: 68, scope: !852)
!984 = !DILocation(line: 420, column: 82, scope: !852)
!985 = !DILocation(line: 420, column: 87, scope: !852)
!986 = !DILocation(line: 420, column: 101, scope: !852)
!987 = !DILocation(line: 420, column: 9, scope: !852)
!988 = !DILocation(line: 403, column: 24, scope: !853, atomGroup: 17, atomRank: 1)
!989 = !DILocation(line: 403, column: 5, scope: !834, atomGroup: 18, atomRank: 1)
!990 = distinct !{!990, !991, !992}
!991 = !DILocation(line: 403, column: 5, scope: !834)
!992 = !DILocation(line: 421, column: 5, scope: !834)
!993 = !DILocation(line: 424, column: 21, scope: !994)
!994 = distinct !DILexicalBlock(scope: !834, file: !23, line: 423, column: 8)
!995 = !DILocation(line: 424, column: 15, scope: !994)
!996 = !DILocation(line: 424, column: 15, scope: !994, atomGroup: 33, atomRank: 2)
!997 = !DILocation(line: 426, column: 18, scope: !998)
!998 = distinct !DILexicalBlock(scope: !994, file: !23, line: 426, column: 13)
!999 = !DILocation(line: 426, column: 21, scope: !998, atomGroup: 35, atomRank: 2)
!1000 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 35, atomRank: 1)
!1001 = !DILocation(line: 426, column: 34, scope: !998)
!1002 = !DILocation(line: 426, column: 37, scope: !998, atomGroup: 36, atomRank: 2)
!1003 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 36, atomRank: 1)
!1004 = !DILocation(line: 429, column: 24, scope: !994)
!1005 = !DILocation(line: 429, column: 9, scope: !994)
!1006 = !DILocation(line: 424, column: 15, scope: !994, atomGroup: 128, atomRank: 2)
!1007 = !DILocation(line: 426, column: 21, scope: !998, atomGroup: 130, atomRank: 2)
!1008 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 130, atomRank: 1)
!1009 = !DILocation(line: 426, column: 37, scope: !998, atomGroup: 131, atomRank: 2)
!1010 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 131, atomRank: 1)
!1011 = !DILocation(line: 424, column: 15, scope: !994, atomGroup: 134, atomRank: 2)
!1012 = !DILocation(line: 426, column: 21, scope: !998, atomGroup: 136, atomRank: 2)
!1013 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 136, atomRank: 1)
!1014 = !DILocation(line: 426, column: 37, scope: !998, atomGroup: 137, atomRank: 2)
!1015 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 137, atomRank: 1)
!1016 = !DILocation(line: 424, column: 15, scope: !994, atomGroup: 140, atomRank: 2)
!1017 = !DILocation(line: 426, column: 21, scope: !998, atomGroup: 142, atomRank: 2)
!1018 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 142, atomRank: 1)
!1019 = !DILocation(line: 426, column: 37, scope: !998, atomGroup: 143, atomRank: 2)
!1020 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 143, atomRank: 1)
!1021 = !DILocation(line: 424, column: 15, scope: !994, atomGroup: 146, atomRank: 2)
!1022 = !DILocation(line: 426, column: 21, scope: !998, atomGroup: 148, atomRank: 2)
!1023 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 148, atomRank: 1)
!1024 = !DILocation(line: 426, column: 37, scope: !998, atomGroup: 149, atomRank: 2)
!1025 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 149, atomRank: 1)
!1026 = !DILocation(line: 424, column: 15, scope: !994, atomGroup: 152, atomRank: 2)
!1027 = !DILocation(line: 426, column: 21, scope: !998, atomGroup: 154, atomRank: 2)
!1028 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 154, atomRank: 1)
!1029 = !DILocation(line: 426, column: 37, scope: !998, atomGroup: 155, atomRank: 2)
!1030 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 155, atomRank: 1)
!1031 = !DILocation(line: 424, column: 15, scope: !994, atomGroup: 158, atomRank: 2)
!1032 = !DILocation(line: 426, column: 21, scope: !998, atomGroup: 160, atomRank: 2)
!1033 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 160, atomRank: 1)
!1034 = !DILocation(line: 426, column: 37, scope: !998, atomGroup: 161, atomRank: 2)
!1035 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 161, atomRank: 1)
!1036 = !DILocation(line: 424, column: 15, scope: !994, atomGroup: 164, atomRank: 2)
!1037 = !DILocation(line: 426, column: 21, scope: !998, atomGroup: 166, atomRank: 2)
!1038 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 166, atomRank: 1)
!1039 = !DILocation(line: 426, column: 37, scope: !998, atomGroup: 167, atomRank: 2)
!1040 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 167, atomRank: 1)
!1041 = !DILocation(line: 424, column: 15, scope: !994, atomGroup: 170, atomRank: 2)
!1042 = !DILocation(line: 426, column: 21, scope: !998, atomGroup: 172, atomRank: 2)
!1043 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 172, atomRank: 1)
!1044 = !DILocation(line: 426, column: 37, scope: !998, atomGroup: 173, atomRank: 2)
!1045 = !DILocation(line: 426, column: 26, scope: !998, atomGroup: 173, atomRank: 1)
!1046 = !DILocation(line: 430, column: 5, scope: !994, atomGroup: 175, atomRank: 1)
!1047 = !DILocation(line: 431, column: 1, scope: !834)
!1048 = !DILocation(line: 431, column: 1, scope: !834, atomGroup: 40, atomRank: 1)
!1049 = !DISubprogram(name: "Rand_IntRange", scope: !1050, file: !1050, line: 12, type: !1051, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1050 = !DIFile(filename: "include/sys/randf.h", directory: "/tmp/bt3")
!1051 = !DISubroutineType(types: !1052)
!1052 = !{!8, !8, !8}
!1053 = distinct !DISubprogram(name: "HudCombo_UpdateDamage", scope: !23, file: !23, line: 435, type: !207, scopeLine: 435, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1054, keyInstructions: true)
!1054 = !{!1055, !1056, !1057, !1058, !1059, !1060, !1061, !1065, !1066}
!1055 = !DILocalVariable(name: "node", arg: 1, scope: !1053, file: !23, line: 435, type: !209)
!1056 = !DILocalVariable(name: "pos", scope: !1053, file: !23, line: 436, type: !197)
!1057 = !DILocalVariable(name: "ramp", scope: !1053, file: !23, line: 437, type: !402)
!1058 = !DILocalVariable(name: "spr", scope: !1053, file: !23, line: 438, type: !119)
!1059 = !DILocalVariable(name: "width", scope: !1053, file: !23, line: 439, type: !5)
!1060 = !DILocalVariable(name: "done", scope: !1053, file: !23, line: 440, type: !8)
!1061 = !DILocalVariable(name: "__r2l3", scope: !1062, file: !23, line: 515, type: !5)
!1062 = distinct !DILexicalBlock(scope: !1063, file: !23, line: 515, column: 10)
!1063 = distinct !DILexicalBlock(scope: !1064, file: !23, line: 514, column: 52)
!1064 = distinct !DILexicalBlock(scope: !1053, file: !23, line: 514, column: 9)
!1065 = !DILocalVariable(name: "__r2l4", scope: !1062, file: !23, line: 515, type: !5)
!1066 = !DILocalVariable(name: "__r2l5", scope: !1062, file: !23, line: 515, type: !209)
!1067 = distinct !DIAssignID()
!1068 = !DILocation(line: 0, scope: !1053)
!1069 = !DILocation(line: 436, column: 5, scope: !1053)
!1070 = !DILocation(line: 437, column: 35, scope: !1053)
!1071 = !DILocation(line: 437, column: 46, scope: !1053)
!1072 = !DILocation(line: 437, column: 65, scope: !1053)
!1073 = !DILocation(line: 437, column: 35, scope: !1053, atomGroup: 1, atomRank: 2)
!1074 = !DILocation(line: 0, scope: !416, inlinedAt: !1075)
!1075 = distinct !DILocation(line: 442, column: 5, scope: !1053)
!1076 = !DILocation(line: 132, column: 5, scope: !416, inlinedAt: !1075)
!1077 = !DILocation(line: 443, column: 12, scope: !1053)
!1078 = !DILocation(line: 443, column: 23, scope: !1053)
!1079 = !DILocation(line: 444, column: 25, scope: !1053)
!1080 = !DILocation(line: 444, column: 20, scope: !1053)
!1081 = !DILocation(line: 444, column: 35, scope: !1053)
!1082 = !DILocation(line: 444, column: 30, scope: !1053)
!1083 = !DILocation(line: 444, column: 28, scope: !1053)
!1084 = !DILocation(line: 444, column: 71, scope: !1053)
!1085 = !DILocation(line: 444, column: 89, scope: !1053)
!1086 = !DILocation(line: 444, column: 60, scope: !1053)
!1087 = !DILocation(line: 0, scope: !904, inlinedAt: !1088)
!1088 = distinct !DILocation(line: 444, column: 40, scope: !1053)
!1089 = !DILocation(line: 322, column: 26, scope: !904, inlinedAt: !1088, atomGroup: 122, atomRank: 1)
!1090 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !1088, atomGroup: 123, atomRank: 1)
!1091 = !DILocation(line: 322, column: 37, scope: !916, inlinedAt: !1088, atomGroup: 4, atomRank: 2)
!1092 = !DILocation(line: 322, column: 48, scope: !916, inlinedAt: !1088, atomGroup: 5, atomRank: 2)
!1093 = !DILocation(line: 322, column: 26, scope: !904, inlinedAt: !1088, atomGroup: 2, atomRank: 1)
!1094 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !1088, atomGroup: 3, atomRank: 1)
!1095 = distinct !{!1095, !1096, !1097}
!1096 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !1088)
!1097 = !DILocation(line: 322, column: 51, scope: !904, inlinedAt: !1088)
!1098 = !DILocation(line: 322, column: 65, scope: !904, inlinedAt: !1088, atomGroup: 7, atomRank: 2)
!1099 = !DILocation(line: 322, column: 59, scope: !904, inlinedAt: !1088, atomGroup: 7, atomRank: 1)
!1100 = !DILocation(line: 322, column: 59, scope: !904, inlinedAt: !1088)
!1101 = !DILocation(line: 444, column: 38, scope: !1053)
!1102 = !DILocation(line: 444, column: 14, scope: !1053)
!1103 = !DILocation(line: 444, column: 13, scope: !1053, atomGroup: 3, atomRank: 2)
!1104 = !DILocation(line: 445, column: 5, scope: !1053)
!1105 = !DILocation(line: 446, column: 5, scope: !1053)
!1106 = !DILocation(line: 447, column: 13, scope: !1053)
!1107 = !DILocation(line: 447, column: 24, scope: !1053)
!1108 = !DILocation(line: 447, column: 44, scope: !1053)
!1109 = !DILocation(line: 447, column: 13, scope: !1053, atomGroup: 4, atomRank: 2)
!1110 = !DILocation(line: 447, column: 5, scope: !1053, atomGroup: 4, atomRank: 1)
!1111 = !DILocation(line: 449, column: 9, scope: !1112)
!1112 = distinct !DILexicalBlock(scope: !1053, file: !23, line: 447, column: 51)
!1113 = !DILocation(line: 450, column: 20, scope: !1112)
!1114 = !DILocation(line: 450, column: 9, scope: !1112)
!1115 = !DILocation(line: 451, column: 9, scope: !1112)
!1116 = !DILocation(line: 451, column: 20, scope: !1112)
!1117 = !DILocation(line: 451, column: 40, scope: !1112)
!1118 = !DILocation(line: 451, column: 45, scope: !1112)
!1119 = !DILocation(line: 451, column: 45, scope: !1112, atomGroup: 5, atomRank: 2)
!1120 = !DILocation(line: 451, column: 45, scope: !1112, atomGroup: 5, atomRank: 1)
!1121 = !DILocation(line: 454, column: 15, scope: !1122)
!1122 = distinct !DILexicalBlock(scope: !1112, file: !23, line: 454, column: 13)
!1123 = !DILocation(line: 454, column: 33, scope: !1122)
!1124 = !DILocation(line: 454, column: 39, scope: !1122)
!1125 = !DILocation(line: 454, column: 39, scope: !1122, atomGroup: 6, atomRank: 2)
!1126 = !DILocation(line: 454, column: 13, scope: !1122, atomGroup: 6, atomRank: 1)
!1127 = !DILocation(line: 455, column: 30, scope: !1128)
!1128 = distinct !DILexicalBlock(scope: !1122, file: !23, line: 454, column: 49)
!1129 = !DILocation(line: 455, column: 20, scope: !1128, atomGroup: 7, atomRank: 2)
!1130 = !DILocation(line: 459, column: 13, scope: !1131, atomGroup: 9, atomRank: 2)
!1131 = distinct !DILexicalBlock(scope: !1112, file: !23, line: 459, column: 13)
!1132 = !DILocation(line: 459, column: 13, scope: !1131, atomGroup: 9, atomRank: 1)
!1133 = !DILocation(line: 460, column: 13, scope: !1134)
!1134 = distinct !DILexicalBlock(scope: !1131, file: !23, line: 459, column: 19)
!1135 = !DILocation(line: 460, column: 24, scope: !1134)
!1136 = !DILocation(line: 460, column: 44, scope: !1134)
!1137 = !DILocation(line: 460, column: 50, scope: !1134, atomGroup: 10, atomRank: 1)
!1138 = !DILocation(line: 461, column: 20, scope: !1134, atomGroup: 11, atomRank: 1)
!1139 = distinct !DIAssignID()
!1140 = !DILocation(line: 462, column: 9, scope: !1134)
!1141 = !DILocation(line: 463, column: 36, scope: !1142)
!1142 = distinct !DILexicalBlock(scope: !1131, file: !23, line: 462, column: 16)
!1143 = !DILocation(line: 463, column: 28, scope: !1142, atomGroup: 12, atomRank: 2)
!1144 = !DILocation(line: 463, column: 20, scope: !1142, atomGroup: 12, atomRank: 1)
!1145 = distinct !DIAssignID()
!1146 = !DILocation(line: 467, column: 20, scope: !1112)
!1147 = !DILocation(line: 467, column: 9, scope: !1112)
!1148 = !DILocation(line: 468, column: 9, scope: !1112)
!1149 = !DILocation(line: 468, column: 20, scope: !1112)
!1150 = !DILocation(line: 468, column: 40, scope: !1112)
!1151 = !DILocation(line: 468, column: 45, scope: !1112)
!1152 = !DILocation(line: 468, column: 45, scope: !1112, atomGroup: 14, atomRank: 2)
!1153 = !DILocation(line: 468, column: 45, scope: !1112, atomGroup: 14, atomRank: 1)
!1154 = !DILocation(line: 471, column: 15, scope: !1155)
!1155 = distinct !DILexicalBlock(scope: !1112, file: !23, line: 471, column: 13)
!1156 = !DILocation(line: 471, column: 33, scope: !1155)
!1157 = !DILocation(line: 471, column: 39, scope: !1155)
!1158 = !DILocation(line: 471, column: 39, scope: !1155, atomGroup: 15, atomRank: 2)
!1159 = !DILocation(line: 471, column: 13, scope: !1155, atomGroup: 15, atomRank: 1)
!1160 = !DILocation(line: 472, column: 30, scope: !1161)
!1161 = distinct !DILexicalBlock(scope: !1155, file: !23, line: 471, column: 49)
!1162 = !DILocation(line: 472, column: 20, scope: !1161, atomGroup: 16, atomRank: 2)
!1163 = !DILocation(line: 476, column: 13, scope: !1164, atomGroup: 18, atomRank: 2)
!1164 = distinct !DILexicalBlock(scope: !1112, file: !23, line: 476, column: 13)
!1165 = !DILocation(line: 476, column: 13, scope: !1164, atomGroup: 18, atomRank: 1)
!1166 = !DILocation(line: 477, column: 23, scope: !1167)
!1167 = distinct !DILexicalBlock(scope: !1168, file: !23, line: 477, column: 17)
!1168 = distinct !DILexicalBlock(scope: !1164, file: !23, line: 476, column: 19)
!1169 = !DILocation(line: 477, column: 29, scope: !1167, atomGroup: 19, atomRank: 2)
!1170 = !DILocation(line: 477, column: 29, scope: !1167, atomGroup: 19, atomRank: 1)
!1171 = !DILocation(line: 478, column: 17, scope: !1172)
!1172 = distinct !DILexicalBlock(scope: !1167, file: !23, line: 477, column: 47)
!1173 = !DILocation(line: 479, column: 13, scope: !1172)
!1174 = !DILocation(line: 479, column: 36, scope: !1175, atomGroup: 20, atomRank: 2)
!1175 = distinct !DILexicalBlock(scope: !1167, file: !23, line: 479, column: 24)
!1176 = !DILocation(line: 479, column: 36, scope: !1175, atomGroup: 20, atomRank: 1)
!1177 = !DILocation(line: 480, column: 17, scope: !1178)
!1178 = distinct !DILexicalBlock(scope: !1175, file: !23, line: 479, column: 47)
!1179 = !DILocation(line: 480, column: 28, scope: !1178)
!1180 = !DILocation(line: 480, column: 48, scope: !1178)
!1181 = !DILocation(line: 480, column: 54, scope: !1178, atomGroup: 21, atomRank: 1)
!1182 = !DILocation(line: 481, column: 13, scope: !1178)
!1183 = !DILocation(line: 483, column: 25, scope: !1112)
!1184 = !DILocation(line: 483, column: 31, scope: !1112)
!1185 = !DILocation(line: 483, column: 16, scope: !1112)
!1186 = !DILocation(line: 483, column: 16, scope: !1112, atomGroup: 22, atomRank: 2)
!1187 = !DILocation(line: 483, column: 16, scope: !1112, atomGroup: 22, atomRank: 1)
!1188 = distinct !DIAssignID()
!1189 = !DILocation(line: 484, column: 9, scope: !1112, atomGroup: 23, atomRank: 1)
!1190 = !DILocation(line: 486, column: 20, scope: !1112)
!1191 = !DILocation(line: 486, column: 9, scope: !1112)
!1192 = !DILocation(line: 487, column: 9, scope: !1112)
!1193 = !DILocation(line: 487, column: 20, scope: !1112)
!1194 = !DILocation(line: 487, column: 40, scope: !1112)
!1195 = !DILocation(line: 487, column: 45, scope: !1112)
!1196 = !DILocation(line: 487, column: 45, scope: !1112, atomGroup: 24, atomRank: 2)
!1197 = !DILocation(line: 487, column: 45, scope: !1112, atomGroup: 24, atomRank: 1)
!1198 = !DILocation(line: 490, column: 15, scope: !1199)
!1199 = distinct !DILexicalBlock(scope: !1112, file: !23, line: 490, column: 13)
!1200 = !DILocation(line: 490, column: 33, scope: !1199)
!1201 = !DILocation(line: 490, column: 39, scope: !1199)
!1202 = !DILocation(line: 490, column: 39, scope: !1199, atomGroup: 25, atomRank: 2)
!1203 = !DILocation(line: 490, column: 13, scope: !1199, atomGroup: 25, atomRank: 1)
!1204 = !DILocation(line: 491, column: 30, scope: !1205)
!1205 = distinct !DILexicalBlock(scope: !1199, file: !23, line: 490, column: 49)
!1206 = !DILocation(line: 491, column: 20, scope: !1205, atomGroup: 26, atomRank: 2)
!1207 = !DILocation(line: 495, column: 13, scope: !1208, atomGroup: 28, atomRank: 2)
!1208 = distinct !DILexicalBlock(scope: !1112, file: !23, line: 495, column: 13)
!1209 = !DILocation(line: 495, column: 13, scope: !1208, atomGroup: 28, atomRank: 1)
!1210 = !DILocation(line: 496, column: 13, scope: !1211)
!1211 = distinct !DILexicalBlock(scope: !1208, file: !23, line: 495, column: 19)
!1212 = !DILocation(line: 497, column: 13, scope: !1211)
!1213 = !DILocation(line: 497, column: 24, scope: !1211)
!1214 = !DILocation(line: 497, column: 44, scope: !1211)
!1215 = !DILocation(line: 497, column: 50, scope: !1211, atomGroup: 29, atomRank: 1)
!1216 = !DILocation(line: 498, column: 9, scope: !1211)
!1217 = !DILocation(line: 499, column: 36, scope: !1218)
!1218 = distinct !DILexicalBlock(scope: !1208, file: !23, line: 498, column: 16)
!1219 = !DILocation(line: 499, column: 28, scope: !1218, atomGroup: 30, atomRank: 2)
!1220 = !DILocation(line: 499, column: 20, scope: !1218, atomGroup: 30, atomRank: 1)
!1221 = distinct !DIAssignID()
!1222 = !DILocation(line: 503, column: 9, scope: !1112)
!1223 = !DILocation(line: 504, column: 9, scope: !1112)
!1224 = !DILocation(line: 504, column: 20, scope: !1112)
!1225 = !DILocation(line: 504, column: 42, scope: !1112)
!1226 = !DILocation(line: 504, column: 48, scope: !1112, atomGroup: 32, atomRank: 1)
!1227 = !DILocation(line: 505, column: 9, scope: !1112)
!1228 = !DILocation(line: 505, column: 20, scope: !1112)
!1229 = !DILocation(line: 505, column: 38, scope: !1112)
!1230 = !DILocation(line: 505, column: 44, scope: !1112, atomGroup: 33, atomRank: 1)
!1231 = !DILocation(line: 506, column: 9, scope: !1112, atomGroup: 34, atomRank: 1)
!1232 = !DILocation(line: 513, column: 12, scope: !1053)
!1233 = !DILocation(line: 513, column: 12, scope: !1053, atomGroup: 36, atomRank: 2)
!1234 = !DILocation(line: 513, column: 12, scope: !1053, atomGroup: 36, atomRank: 1)
!1235 = distinct !DIAssignID()
!1236 = !DILocation(line: 514, column: 11, scope: !1064)
!1237 = !DILocation(line: 514, column: 22, scope: !1064)
!1238 = !DILocation(line: 514, column: 30, scope: !1064)
!1239 = !DILocation(line: 514, column: 46, scope: !1064, atomGroup: 37, atomRank: 2)
!1240 = !DILocation(line: 514, column: 46, scope: !1064, atomGroup: 37, atomRank: 1)
!1241 = !DILocation(line: 515, column: 34, scope: !1062)
!1242 = !DILocation(line: 515, column: 34, scope: !1062, atomGroup: 38, atomRank: 2)
!1243 = !DILocation(line: 0, scope: !1062)
!1244 = !DILocation(line: 515, column: 65, scope: !1062)
!1245 = !DILocation(line: 515, column: 92, scope: !1062)
!1246 = !DILocation(line: 515, column: 103, scope: !1062)
!1247 = !DILocation(line: 515, column: 121, scope: !1062)
!1248 = !DILocation(line: 0, scope: !904, inlinedAt: !1249)
!1249 = distinct !DILocation(line: 515, column: 72, scope: !1062)
!1250 = !DILocation(line: 322, column: 26, scope: !904, inlinedAt: !1249, atomGroup: 122, atomRank: 1)
!1251 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !1249, atomGroup: 123, atomRank: 1)
!1252 = !DILocation(line: 322, column: 37, scope: !916, inlinedAt: !1249, atomGroup: 4, atomRank: 2)
!1253 = !DILocation(line: 322, column: 48, scope: !916, inlinedAt: !1249, atomGroup: 5, atomRank: 2)
!1254 = !DILocation(line: 322, column: 26, scope: !904, inlinedAt: !1249, atomGroup: 2, atomRank: 1)
!1255 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !1249, atomGroup: 3, atomRank: 1)
!1256 = distinct !{!1256, !1257, !1258}
!1257 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !1249)
!1258 = !DILocation(line: 322, column: 51, scope: !904, inlinedAt: !1249)
!1259 = !DILocation(line: 322, column: 65, scope: !904, inlinedAt: !1249, atomGroup: 7, atomRank: 2)
!1260 = !DILocation(line: 322, column: 59, scope: !904, inlinedAt: !1249, atomGroup: 7, atomRank: 1)
!1261 = !DILocation(line: 322, column: 59, scope: !904, inlinedAt: !1249)
!1262 = !DILocation(line: 515, column: 72, scope: !1062)
!1263 = !DILocation(line: 515, column: 71, scope: !1062, atomGroup: 39, atomRank: 2)
!1264 = !DILocation(line: 515, column: 187, scope: !1062)
!1265 = !DILocation(line: 515, column: 195, scope: !1062)
!1266 = !DILocation(line: 515, column: 164, scope: !1062)
!1267 = !DILocation(line: 516, column: 5, scope: !1063)
!1268 = !DILocation(line: 517, column: 41, scope: !1269)
!1269 = distinct !DILexicalBlock(scope: !1064, file: !23, line: 516, column: 12)
!1270 = !DILocation(line: 517, column: 36, scope: !1269)
!1271 = !DILocation(line: 517, column: 34, scope: !1269)
!1272 = !DILocation(line: 517, column: 49, scope: !1269)
!1273 = !DILocation(line: 517, column: 9, scope: !1269)
!1274 = !DILocation(line: 519, column: 1, scope: !1053)
!1275 = !DILocation(line: 519, column: 1, scope: !1053, atomGroup: 41, atomRank: 1)
!1276 = !DISubprogram(name: "HudNode_Show", scope: !23, file: !23, line: 125, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1277 = !DISubroutineType(types: !1278)
!1278 = !{null, !209, !8}
!1279 = distinct !DISubprogram(name: "HudCombo_UpdateHits", scope: !23, file: !23, line: 523, type: !207, scopeLine: 523, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1280, keyInstructions: true)
!1280 = !{!1281, !1282, !1283, !1284, !1285, !1286, !1287, !1288, !1289, !1293, !1294}
!1281 = !DILocalVariable(name: "node", arg: 1, scope: !1279, file: !23, line: 523, type: !209)
!1282 = !DILocalVariable(name: "pos", scope: !1279, file: !23, line: 524, type: !197)
!1283 = !DILocalVariable(name: "scale", scope: !1279, file: !23, line: 525, type: !5)
!1284 = !DILocalVariable(name: "ramp", scope: !1279, file: !23, line: 526, type: !402)
!1285 = !DILocalVariable(name: "spr", scope: !1279, file: !23, line: 527, type: !119)
!1286 = !DILocalVariable(name: "width", scope: !1279, file: !23, line: 528, type: !5)
!1287 = !DILocalVariable(name: "i", scope: !1279, file: !23, line: 529, type: !8)
!1288 = !DILocalVariable(name: "done", scope: !1279, file: !23, line: 530, type: !8)
!1289 = !DILocalVariable(name: "__r2l6", scope: !1290, file: !23, line: 604, type: !5)
!1290 = distinct !DILexicalBlock(scope: !1291, file: !23, line: 604, column: 10)
!1291 = distinct !DILexicalBlock(scope: !1292, file: !23, line: 603, column: 52)
!1292 = distinct !DILexicalBlock(scope: !1279, file: !23, line: 603, column: 9)
!1293 = !DILocalVariable(name: "__r2l7", scope: !1290, file: !23, line: 604, type: !5)
!1294 = !DILocalVariable(name: "__r2l8", scope: !1290, file: !23, line: 604, type: !209)
!1295 = distinct !DIAssignID()
!1296 = !DILocation(line: 0, scope: !1279)
!1297 = !DILocation(line: 524, column: 5, scope: !1279)
!1298 = !DILocation(line: 526, column: 35, scope: !1279)
!1299 = !DILocation(line: 526, column: 46, scope: !1279)
!1300 = !DILocation(line: 526, column: 65, scope: !1279)
!1301 = !DILocation(line: 526, column: 35, scope: !1279, atomGroup: 2, atomRank: 2)
!1302 = !DILocation(line: 0, scope: !416, inlinedAt: !1303)
!1303 = distinct !DILocation(line: 532, column: 5, scope: !1279)
!1304 = !DILocation(line: 132, column: 5, scope: !416, inlinedAt: !1303)
!1305 = !DILocation(line: 533, column: 12, scope: !1279)
!1306 = !DILocation(line: 533, column: 23, scope: !1279)
!1307 = !DILocation(line: 534, column: 25, scope: !1279)
!1308 = !DILocation(line: 534, column: 20, scope: !1279)
!1309 = !DILocation(line: 534, column: 35, scope: !1279)
!1310 = !DILocation(line: 534, column: 30, scope: !1279)
!1311 = !DILocation(line: 534, column: 28, scope: !1279)
!1312 = !DILocation(line: 534, column: 71, scope: !1279)
!1313 = !DILocation(line: 534, column: 87, scope: !1279)
!1314 = !DILocation(line: 534, column: 60, scope: !1279)
!1315 = !DILocation(line: 0, scope: !904, inlinedAt: !1316)
!1316 = distinct !DILocation(line: 534, column: 40, scope: !1279)
!1317 = !DILocation(line: 322, column: 26, scope: !904, inlinedAt: !1316, atomGroup: 122, atomRank: 1)
!1318 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !1316, atomGroup: 123, atomRank: 1)
!1319 = !DILocation(line: 322, column: 37, scope: !916, inlinedAt: !1316, atomGroup: 4, atomRank: 2)
!1320 = !DILocation(line: 322, column: 48, scope: !916, inlinedAt: !1316, atomGroup: 5, atomRank: 2)
!1321 = !DILocation(line: 322, column: 26, scope: !904, inlinedAt: !1316, atomGroup: 2, atomRank: 1)
!1322 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !1316, atomGroup: 3, atomRank: 1)
!1323 = distinct !{!1323, !1324, !1325}
!1324 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !1316)
!1325 = !DILocation(line: 322, column: 51, scope: !904, inlinedAt: !1316)
!1326 = !DILocation(line: 322, column: 65, scope: !904, inlinedAt: !1316, atomGroup: 7, atomRank: 2)
!1327 = !DILocation(line: 322, column: 59, scope: !904, inlinedAt: !1316, atomGroup: 7, atomRank: 1)
!1328 = !DILocation(line: 322, column: 59, scope: !904, inlinedAt: !1316)
!1329 = !DILocation(line: 534, column: 38, scope: !1279)
!1330 = !DILocation(line: 534, column: 14, scope: !1279)
!1331 = !DILocation(line: 534, column: 13, scope: !1279, atomGroup: 4, atomRank: 2)
!1332 = !DILocation(line: 535, column: 5, scope: !1279)
!1333 = !DILocation(line: 536, column: 5, scope: !1279)
!1334 = !DILocation(line: 537, column: 13, scope: !1279)
!1335 = !DILocation(line: 537, column: 24, scope: !1279)
!1336 = !DILocation(line: 537, column: 44, scope: !1279)
!1337 = !DILocation(line: 537, column: 13, scope: !1279, atomGroup: 5, atomRank: 2)
!1338 = !DILocation(line: 537, column: 5, scope: !1279, atomGroup: 5, atomRank: 1)
!1339 = !DILocation(line: 539, column: 9, scope: !1340)
!1340 = distinct !DILexicalBlock(scope: !1279, file: !23, line: 537, column: 51)
!1341 = !DILocation(line: 540, column: 20, scope: !1340)
!1342 = !DILocation(line: 540, column: 9, scope: !1340)
!1343 = !DILocation(line: 541, column: 9, scope: !1340)
!1344 = !DILocation(line: 541, column: 20, scope: !1340)
!1345 = !DILocation(line: 541, column: 40, scope: !1340)
!1346 = !DILocation(line: 541, column: 45, scope: !1340)
!1347 = !DILocation(line: 541, column: 45, scope: !1340, atomGroup: 6, atomRank: 2)
!1348 = !DILocation(line: 541, column: 45, scope: !1340, atomGroup: 6, atomRank: 1)
!1349 = !DILocation(line: 544, column: 15, scope: !1350)
!1350 = distinct !DILexicalBlock(scope: !1340, file: !23, line: 544, column: 13)
!1351 = !DILocation(line: 544, column: 33, scope: !1350)
!1352 = !DILocation(line: 544, column: 39, scope: !1350)
!1353 = !DILocation(line: 544, column: 39, scope: !1350, atomGroup: 7, atomRank: 2)
!1354 = !DILocation(line: 544, column: 13, scope: !1350, atomGroup: 7, atomRank: 1)
!1355 = !DILocation(line: 545, column: 30, scope: !1356)
!1356 = distinct !DILexicalBlock(scope: !1350, file: !23, line: 544, column: 49)
!1357 = !DILocation(line: 545, column: 20, scope: !1356, atomGroup: 8, atomRank: 2)
!1358 = !DILocation(line: 549, column: 13, scope: !1359, atomGroup: 10, atomRank: 2)
!1359 = distinct !DILexicalBlock(scope: !1340, file: !23, line: 549, column: 13)
!1360 = !DILocation(line: 549, column: 13, scope: !1359, atomGroup: 10, atomRank: 1)
!1361 = !DILocation(line: 550, column: 13, scope: !1362)
!1362 = distinct !DILexicalBlock(scope: !1359, file: !23, line: 549, column: 19)
!1363 = !DILocation(line: 551, column: 13, scope: !1362)
!1364 = !DILocation(line: 551, column: 24, scope: !1362)
!1365 = !DILocation(line: 551, column: 44, scope: !1362)
!1366 = !DILocation(line: 551, column: 50, scope: !1362, atomGroup: 11, atomRank: 1)
!1367 = !DILocation(line: 552, column: 20, scope: !1362, atomGroup: 12, atomRank: 1)
!1368 = distinct !DIAssignID()
!1369 = !DILocation(line: 553, column: 9, scope: !1362)
!1370 = !DILocation(line: 554, column: 36, scope: !1371)
!1371 = distinct !DILexicalBlock(scope: !1359, file: !23, line: 553, column: 16)
!1372 = !DILocation(line: 554, column: 28, scope: !1371, atomGroup: 13, atomRank: 2)
!1373 = !DILocation(line: 554, column: 20, scope: !1371, atomGroup: 13, atomRank: 1)
!1374 = distinct !DIAssignID()
!1375 = !DILocation(line: 558, column: 20, scope: !1340)
!1376 = !DILocation(line: 558, column: 9, scope: !1340)
!1377 = !DILocation(line: 559, column: 9, scope: !1340)
!1378 = !DILocation(line: 559, column: 20, scope: !1340)
!1379 = !DILocation(line: 559, column: 40, scope: !1340)
!1380 = !DILocation(line: 559, column: 45, scope: !1340)
!1381 = !DILocation(line: 559, column: 45, scope: !1340, atomGroup: 15, atomRank: 2)
!1382 = !DILocation(line: 559, column: 45, scope: !1340, atomGroup: 15, atomRank: 1)
!1383 = !DILocation(line: 562, column: 15, scope: !1384)
!1384 = distinct !DILexicalBlock(scope: !1340, file: !23, line: 562, column: 13)
!1385 = !DILocation(line: 562, column: 33, scope: !1384)
!1386 = !DILocation(line: 562, column: 39, scope: !1384)
!1387 = !DILocation(line: 562, column: 39, scope: !1384, atomGroup: 16, atomRank: 2)
!1388 = !DILocation(line: 562, column: 13, scope: !1384, atomGroup: 16, atomRank: 1)
!1389 = !DILocation(line: 563, column: 30, scope: !1390)
!1390 = distinct !DILexicalBlock(scope: !1384, file: !23, line: 562, column: 49)
!1391 = !DILocation(line: 563, column: 20, scope: !1390, atomGroup: 17, atomRank: 2)
!1392 = !DILocation(line: 567, column: 13, scope: !1393, atomGroup: 19, atomRank: 2)
!1393 = distinct !DILexicalBlock(scope: !1340, file: !23, line: 567, column: 13)
!1394 = !DILocation(line: 567, column: 13, scope: !1393, atomGroup: 19, atomRank: 1)
!1395 = !DILocation(line: 568, column: 23, scope: !1396)
!1396 = distinct !DILexicalBlock(scope: !1397, file: !23, line: 568, column: 17)
!1397 = distinct !DILexicalBlock(scope: !1393, file: !23, line: 567, column: 19)
!1398 = !DILocation(line: 568, column: 29, scope: !1396, atomGroup: 20, atomRank: 2)
!1399 = !DILocation(line: 568, column: 29, scope: !1396, atomGroup: 20, atomRank: 1)
!1400 = !DILocation(line: 569, column: 17, scope: !1401)
!1401 = distinct !DILexicalBlock(scope: !1396, file: !23, line: 568, column: 47)
!1402 = !DILocation(line: 570, column: 13, scope: !1401)
!1403 = !DILocation(line: 570, column: 36, scope: !1404, atomGroup: 21, atomRank: 2)
!1404 = distinct !DILexicalBlock(scope: !1396, file: !23, line: 570, column: 24)
!1405 = !DILocation(line: 570, column: 36, scope: !1404, atomGroup: 21, atomRank: 1)
!1406 = !DILocation(line: 571, column: 17, scope: !1407)
!1407 = distinct !DILexicalBlock(scope: !1404, file: !23, line: 570, column: 47)
!1408 = !DILocation(line: 571, column: 28, scope: !1407)
!1409 = !DILocation(line: 571, column: 48, scope: !1407)
!1410 = !DILocation(line: 571, column: 54, scope: !1407, atomGroup: 22, atomRank: 1)
!1411 = !DILocation(line: 572, column: 13, scope: !1407)
!1412 = !DILocation(line: 574, column: 23, scope: !1340)
!1413 = !DILocation(line: 574, column: 29, scope: !1340)
!1414 = !DILocation(line: 574, column: 45, scope: !1340, atomGroup: 23, atomRank: 2)
!1415 = !DILocation(line: 575, column: 9, scope: !1340, atomGroup: 24, atomRank: 1)
!1416 = !DILocation(line: 577, column: 20, scope: !1340)
!1417 = !DILocation(line: 577, column: 9, scope: !1340)
!1418 = !DILocation(line: 578, column: 9, scope: !1340)
!1419 = !DILocation(line: 578, column: 20, scope: !1340)
!1420 = !DILocation(line: 578, column: 40, scope: !1340)
!1421 = !DILocation(line: 578, column: 45, scope: !1340)
!1422 = !DILocation(line: 578, column: 45, scope: !1340, atomGroup: 25, atomRank: 2)
!1423 = !DILocation(line: 578, column: 45, scope: !1340, atomGroup: 25, atomRank: 1)
!1424 = !DILocation(line: 581, column: 15, scope: !1425)
!1425 = distinct !DILexicalBlock(scope: !1340, file: !23, line: 581, column: 13)
!1426 = !DILocation(line: 581, column: 33, scope: !1425)
!1427 = !DILocation(line: 581, column: 39, scope: !1425)
!1428 = !DILocation(line: 581, column: 39, scope: !1425, atomGroup: 26, atomRank: 2)
!1429 = !DILocation(line: 581, column: 13, scope: !1425, atomGroup: 26, atomRank: 1)
!1430 = !DILocation(line: 582, column: 30, scope: !1431)
!1431 = distinct !DILexicalBlock(scope: !1425, file: !23, line: 581, column: 49)
!1432 = !DILocation(line: 582, column: 20, scope: !1431, atomGroup: 27, atomRank: 2)
!1433 = !DILocation(line: 586, column: 13, scope: !1434, atomGroup: 29, atomRank: 2)
!1434 = distinct !DILexicalBlock(scope: !1340, file: !23, line: 586, column: 13)
!1435 = !DILocation(line: 586, column: 13, scope: !1434, atomGroup: 29, atomRank: 1)
!1436 = !DILocation(line: 587, column: 13, scope: !1437)
!1437 = distinct !DILexicalBlock(scope: !1434, file: !23, line: 586, column: 19)
!1438 = !DILocation(line: 588, column: 13, scope: !1437)
!1439 = !DILocation(line: 588, column: 24, scope: !1437)
!1440 = !DILocation(line: 588, column: 44, scope: !1437)
!1441 = !DILocation(line: 588, column: 50, scope: !1437, atomGroup: 30, atomRank: 1)
!1442 = !DILocation(line: 589, column: 9, scope: !1437)
!1443 = !DILocation(line: 590, column: 36, scope: !1444)
!1444 = distinct !DILexicalBlock(scope: !1434, file: !23, line: 589, column: 16)
!1445 = !DILocation(line: 590, column: 28, scope: !1444, atomGroup: 31, atomRank: 2)
!1446 = !DILocation(line: 590, column: 20, scope: !1444, atomGroup: 31, atomRank: 1)
!1447 = distinct !DIAssignID()
!1448 = !DILocation(line: 594, column: 9, scope: !1340)
!1449 = !DILocation(line: 595, column: 9, scope: !1340, atomGroup: 33, atomRank: 1)
!1450 = !DILocation(line: 602, column: 12, scope: !1279)
!1451 = !DILocation(line: 602, column: 12, scope: !1279, atomGroup: 35, atomRank: 2)
!1452 = !DILocation(line: 602, column: 12, scope: !1279, atomGroup: 35, atomRank: 1)
!1453 = distinct !DIAssignID()
!1454 = !DILocation(line: 603, column: 11, scope: !1292)
!1455 = !DILocation(line: 603, column: 22, scope: !1292)
!1456 = !DILocation(line: 603, column: 30, scope: !1292)
!1457 = !DILocation(line: 603, column: 46, scope: !1292, atomGroup: 36, atomRank: 2)
!1458 = !DILocation(line: 603, column: 46, scope: !1292, atomGroup: 36, atomRank: 1)
!1459 = !DILocation(line: 604, column: 34, scope: !1290)
!1460 = !DILocation(line: 604, column: 34, scope: !1290, atomGroup: 37, atomRank: 2)
!1461 = !DILocation(line: 0, scope: !1290)
!1462 = !DILocation(line: 604, column: 65, scope: !1290)
!1463 = !DILocation(line: 604, column: 92, scope: !1290)
!1464 = !DILocation(line: 604, column: 103, scope: !1290)
!1465 = !DILocation(line: 604, column: 119, scope: !1290)
!1466 = !DILocation(line: 0, scope: !904, inlinedAt: !1467)
!1467 = distinct !DILocation(line: 604, column: 72, scope: !1290)
!1468 = !DILocation(line: 322, column: 26, scope: !904, inlinedAt: !1467, atomGroup: 122, atomRank: 1)
!1469 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !1467, atomGroup: 123, atomRank: 1)
!1470 = !DILocation(line: 322, column: 37, scope: !916, inlinedAt: !1467, atomGroup: 4, atomRank: 2)
!1471 = !DILocation(line: 322, column: 48, scope: !916, inlinedAt: !1467, atomGroup: 5, atomRank: 2)
!1472 = !DILocation(line: 322, column: 26, scope: !904, inlinedAt: !1467, atomGroup: 2, atomRank: 1)
!1473 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !1467, atomGroup: 3, atomRank: 1)
!1474 = distinct !{!1474, !1475, !1476}
!1475 = !DILocation(line: 322, column: 15, scope: !904, inlinedAt: !1467)
!1476 = !DILocation(line: 322, column: 51, scope: !904, inlinedAt: !1467)
!1477 = !DILocation(line: 322, column: 65, scope: !904, inlinedAt: !1467, atomGroup: 7, atomRank: 2)
!1478 = !DILocation(line: 322, column: 59, scope: !904, inlinedAt: !1467, atomGroup: 7, atomRank: 1)
!1479 = !DILocation(line: 322, column: 59, scope: !904, inlinedAt: !1467)
!1480 = !DILocation(line: 604, column: 72, scope: !1290)
!1481 = !DILocation(line: 604, column: 71, scope: !1290, atomGroup: 38, atomRank: 2)
!1482 = !DILocation(line: 604, column: 185, scope: !1290)
!1483 = !DILocation(line: 605, column: 5, scope: !1291)
!1484 = !DILocation(line: 606, column: 41, scope: !1485)
!1485 = distinct !DILexicalBlock(scope: !1292, file: !23, line: 605, column: 12)
!1486 = !DILocation(line: 606, column: 36, scope: !1485)
!1487 = !DILocation(line: 606, column: 34, scope: !1485)
!1488 = !DILocation(line: 606, column: 49, scope: !1485)
!1489 = !DILocation(line: 0, scope: !1292)
!1490 = !DILocation(line: 609, column: 31, scope: !1491)
!1491 = distinct !DILexicalBlock(scope: !1492, file: !23, line: 608, column: 29)
!1492 = distinct !DILexicalBlock(scope: !1279, file: !23, line: 608, column: 5)
!1493 = !DILocation(line: 609, column: 25, scope: !1491)
!1494 = !DILocation(line: 609, column: 9, scope: !1491)
!1495 = !DILocation(line: 611, column: 1, scope: !1279)
!1496 = !DILocation(line: 611, column: 1, scope: !1279, atomGroup: 45, atomRank: 1)
!1497 = !DISubprogram(name: "HudSprite_Scale", scope: !86, file: !86, line: 120, type: !1498, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1498 = !DISubroutineType(types: !1499)
!1499 = !{null, !564, !5, !5}
!1500 = distinct !DISubprogram(name: "HudCombo_DrawSprites", scope: !23, file: !23, line: 619, type: !207, scopeLine: 619, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1501, keyInstructions: true)
!1501 = !{!1502, !1503, !1504, !1508, !1509, !1510, !1513, !1515, !1516, !1519, !1520, !1521, !1522, !1523}
!1502 = !DILocalVariable(name: "node", arg: 1, scope: !1500, file: !23, line: 619, type: !209)
!1503 = !DILocalVariable(name: "i", scope: !1500, file: !23, line: 620, type: !12)
!1504 = !DILocalVariable(name: "hits", scope: !1505, file: !23, line: 624, type: !1507)
!1505 = distinct !DILexicalBlock(scope: !1506, file: !23, line: 623, column: 42)
!1506 = distinct !DILexicalBlock(scope: !1500, file: !23, line: 623, column: 9)
!1507 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !8)
!1508 = !DILocalVariable(name: "side", scope: !1505, file: !23, line: 625, type: !1507)
!1509 = !DILocalVariable(name: "slot", scope: !1505, file: !23, line: 626, type: !1507)
!1510 = !DILocalVariable(name: "state", scope: !1511, file: !23, line: 629, type: !1507)
!1511 = distinct !DILexicalBlock(scope: !1512, file: !23, line: 628, column: 100)
!1512 = distinct !DILexicalBlock(scope: !1505, file: !23, line: 627, column: 13)
!1513 = !DILocalVariable(name: "ramp", scope: !1511, file: !23, line: 630, type: !1514)
!1514 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5)
!1515 = !DILocalVariable(name: "alpha", scope: !1511, file: !23, line: 631, type: !1507)
!1516 = !DILocalVariable(name: "state", scope: !1517, file: !23, line: 636, type: !1507)
!1517 = distinct !DILexicalBlock(scope: !1518, file: !23, line: 635, column: 51)
!1518 = distinct !DILexicalBlock(scope: !1505, file: !23, line: 635, column: 13)
!1519 = !DILocalVariable(name: "ramp", scope: !1517, file: !23, line: 637, type: !1514)
!1520 = !DILocalVariable(name: "alpha", scope: !1517, file: !23, line: 638, type: !1507)
!1521 = !DILocalVariable(name: "pop", scope: !1517, file: !23, line: 639, type: !1507)
!1522 = !DILocalVariable(name: "value", scope: !1517, file: !23, line: 640, type: !1507)
!1523 = !DILocalVariable(name: "shownAlpha", scope: !1524, file: !23, line: 642, type: !1507)
!1524 = distinct !DILexicalBlock(scope: !1525, file: !23, line: 641, column: 84)
!1525 = distinct !DILexicalBlock(scope: !1517, file: !23, line: 641, column: 17)
!1526 = !DILocation(line: 0, scope: !1500)
!1527 = !DILocation(line: 623, column: 9, scope: !1506)
!1528 = !DILocation(line: 623, column: 9, scope: !1506, atomGroup: 1, atomRank: 2)
!1529 = !DILocation(line: 623, column: 9, scope: !1506, atomGroup: 1, atomRank: 1)
!1530 = !DILocation(line: 624, column: 35, scope: !1505)
!1531 = !DILocation(line: 624, column: 46, scope: !1505)
!1532 = !DILocation(line: 624, column: 34, scope: !1505)
!1533 = !DILocation(line: 624, column: 31, scope: !1505, atomGroup: 2, atomRank: 3)
!1534 = !DILocation(line: 0, scope: !1505)
!1535 = !DILocation(line: 625, column: 37, scope: !1505)
!1536 = !DILocation(line: 625, column: 37, scope: !1505, atomGroup: 3, atomRank: 2)
!1537 = !DILocation(line: 626, column: 26, scope: !1505)
!1538 = !DILocation(line: 626, column: 44, scope: !1505, atomGroup: 5, atomRank: 2)
!1539 = !DILocation(line: 626, column: 26, scope: !1505, atomGroup: 5, atomRank: 1)
!1540 = !DILocation(line: 626, column: 52, scope: !1505)
!1541 = !DILocation(line: 626, column: 85, scope: !1505)
!1542 = !DILocation(line: 626, column: 74, scope: !1505)
!1543 = !DILocation(line: 626, column: 73, scope: !1505)
!1544 = !DILocation(line: 627, column: 22, scope: !1512)
!1545 = !DILocation(line: 627, column: 33, scope: !1512)
!1546 = !DILocation(line: 626, column: 26, scope: !1505, atomGroup: 4, atomRank: 2)
!1547 = !DILocation(line: 627, column: 21, scope: !1512)
!1548 = !DILocation(line: 627, column: 18, scope: !1512, atomGroup: 6, atomRank: 2)
!1549 = !DILocation(line: 627, column: 42, scope: !1512, atomGroup: 6, atomRank: 1)
!1550 = !DILocation(line: 628, column: 25, scope: !1512)
!1551 = !DILocation(line: 628, column: 14, scope: !1512)
!1552 = !DILocation(line: 628, column: 40, scope: !1512, atomGroup: 7, atomRank: 1)
!1553 = !DILocation(line: 629, column: 42, scope: !1511)
!1554 = !DILocation(line: 629, column: 31, scope: !1511)
!1555 = !DILocation(line: 629, column: 31, scope: !1511, atomGroup: 10, atomRank: 2)
!1556 = !DILocation(line: 0, scope: !1511)
!1557 = !DILocation(line: 632, column: 26, scope: !1558, atomGroup: 15, atomRank: 1)
!1558 = distinct !DILexicalBlock(scope: !1511, file: !23, line: 632, column: 17)
!1559 = !DILocation(line: 631, column: 41, scope: !1511, atomGroup: 13, atomRank: 1)
!1560 = !DILocation(line: 630, column: 30, scope: !1511)
!1561 = !DILocation(line: 630, column: 55, scope: !1511)
!1562 = !DILocation(line: 630, column: 55, scope: !1511, atomGroup: 11, atomRank: 2)
!1563 = !DILocation(line: 632, column: 84, scope: !1558, atomGroup: 17, atomRank: 2)
!1564 = !DILocation(line: 632, column: 63, scope: !1558, atomGroup: 17, atomRank: 1)
!1565 = !DILocation(line: 632, column: 38, scope: !1558)
!1566 = !DILocation(line: 635, column: 18, scope: !1518, atomGroup: 19, atomRank: 1)
!1567 = !DILocation(line: 635, column: 30, scope: !1518)
!1568 = !DILocation(line: 635, column: 29, scope: !1518)
!1569 = !DILocation(line: 635, column: 26, scope: !1518, atomGroup: 20, atomRank: 2)
!1570 = !DILocation(line: 635, column: 18, scope: !1518, atomGroup: 20, atomRank: 1)
!1571 = !DILocation(line: 636, column: 49, scope: !1517)
!1572 = !DILocation(line: 636, scope: !1517)
!1573 = !DILocation(line: 0, scope: !1517)
!1574 = !DILocation(line: 637, column: 30, scope: !1517, atomGroup: 24, atomRank: 1)
!1575 = !DILocation(line: 637, scope: !1517)
!1576 = !DILocation(line: 638, column: 38, scope: !1517, atomGroup: 26, atomRank: 2)
!1577 = !DILocation(line: 638, column: 43, scope: !1517, atomGroup: 26, atomRank: 1)
!1578 = !DILocation(line: 639, column: 35, scope: !1517, atomGroup: 29, atomRank: 2)
!1579 = !DILocation(line: 639, column: 29, scope: !1517, atomGroup: 29, atomRank: 1)
!1580 = !DILocation(line: 640, column: 31, scope: !1517, atomGroup: 31, atomRank: 1)
!1581 = !DILocation(line: 640, scope: !1517)
!1582 = !DILocation(line: 641, column: 23, scope: !1525, atomGroup: 32, atomRank: 2)
!1583 = !DILocation(line: 641, column: 27, scope: !1525, atomGroup: 32, atomRank: 1)
!1584 = !DILocation(line: 641, column: 61, scope: !1525)
!1585 = !DILocation(line: 641, column: 67, scope: !1525, atomGroup: 34, atomRank: 2)
!1586 = !DILocation(line: 641, column: 42, scope: !1525, atomGroup: 34, atomRank: 1)
!1587 = !DILocation(line: 642, column: 46, scope: !1524)
!1588 = !DILocation(line: 642, column: 68, scope: !1524)
!1589 = !DILocation(line: 642, column: 52, scope: !1524, atomGroup: 35, atomRank: 3)
!1590 = !DILocation(line: 642, column: 40, scope: !1524, atomGroup: 35, atomRank: 2)
!1591 = !DILocation(line: 0, scope: !1524)
!1592 = !DILocation(line: 643, column: 40, scope: !1524)
!1593 = !DILocation(line: 643, column: 17, scope: !1524)
!1594 = !DILocation(line: 645, column: 13, scope: !1524)
!1595 = !DILocation(line: 650, column: 27, scope: !1596)
!1596 = distinct !DILexicalBlock(scope: !1500, file: !23, line: 650, column: 5)
!1597 = !DILocation(line: 650, column: 19, scope: !1596, atomGroup: 196, atomRank: 1)
!1598 = !DILocation(line: 650, column: 5, scope: !1500, atomGroup: 197, atomRank: 1)
!1599 = !DILocation(line: 651, column: 30, scope: !1600)
!1600 = distinct !DILexicalBlock(scope: !1596, file: !23, line: 650, column: 45)
!1601 = !DILocation(line: 651, column: 24, scope: !1600)
!1602 = !DILocation(line: 651, column: 42, scope: !1600)
!1603 = !DILocation(line: 651, column: 53, scope: !1600)
!1604 = !DILocation(line: 651, column: 9, scope: !1600)
!1605 = !DILocation(line: 650, column: 41, scope: !1596, atomGroup: 40, atomRank: 2)
!1606 = !DILocation(line: 650, column: 19, scope: !1596, atomGroup: 38, atomRank: 1)
!1607 = !DILocation(line: 650, column: 5, scope: !1500, atomGroup: 39, atomRank: 1)
!1608 = distinct !{!1608, !1609, !1610}
!1609 = !DILocation(line: 650, column: 5, scope: !1500)
!1610 = !DILocation(line: 652, column: 5, scope: !1500)
!1611 = !DILocation(line: 653, column: 1, scope: !1500, atomGroup: 42, atomRank: 1)
!1612 = !DISubprogram(name: "getenv", scope: !23, file: !23, line: 616, type: !1613, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1613 = !DISubroutineType(types: !1614)
!1614 = !{!1615, !1616}
!1615 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 64)
!1616 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1617, size: 64)
!1617 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !25)
!1618 = !DISubprogram(name: "Port_EsenciaCombo", scope: !23, file: !23, line: 617, type: !1619, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1619 = !DISubroutineType(types: !1620)
!1620 = !{null, !8, !8, !8, !8, !8}
!1621 = !DISubprogram(name: "HudSprite_Draw", scope: !23, file: !23, line: 124, type: !1622, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1622 = !DISubroutineType(types: !1623)
!1623 = !{null, !564, !565, !8}
!1624 = distinct !DISubprogram(name: "HudCombo_StoreTextPos", scope: !23, file: !23, line: 657, type: !207, scopeLine: 657, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1625, keyInstructions: true)
!1625 = !{!1626, !1627, !1630, !1631}
!1626 = !DILocalVariable(name: "node", arg: 1, scope: !1624, file: !23, line: 657, type: !209)
!1627 = !DILocalVariable(name: "m", scope: !1624, file: !23, line: 658, type: !1628)
!1628 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 512, elements: !1629)
!1629 = !{!76, !76}
!1630 = !DILocalVariable(name: "spr", scope: !1624, file: !23, line: 659, type: !119)
!1631 = !DILocalVariable(name: "alpha", scope: !1624, file: !23, line: 660, type: !5)
!1632 = distinct !DIAssignID()
!1633 = !DILocation(line: 0, scope: !1624)
!1634 = !DILocation(line: 658, column: 5, scope: !1624)
!1635 = !DILocation(line: 659, column: 45, scope: !1624)
!1636 = !DILocation(line: 659, column: 39, scope: !1624, atomGroup: 1, atomRank: 2)
!1637 = !DILocation(line: 662, column: 14, scope: !1638)
!1638 = distinct !DILexicalBlock(scope: !1624, file: !23, line: 662, column: 9)
!1639 = !DILocation(line: 662, column: 20, scope: !1638)
!1640 = !DILocation(line: 662, column: 20, scope: !1638, atomGroup: 3, atomRank: 2)
!1641 = !DILocation(line: 662, column: 20, scope: !1638, atomGroup: 3, atomRank: 1)
!1642 = !DILocation(line: 663, column: 9, scope: !1643)
!1643 = distinct !DILexicalBlock(scope: !1638, file: !23, line: 662, column: 25)
!1644 = !DILocation(line: 663, column: 20, scope: !1643)
!1645 = !DILocation(line: 663, column: 39, scope: !1643)
!1646 = !DILocation(line: 663, column: 48, scope: !1643, atomGroup: 4, atomRank: 1)
!1647 = !DILocation(line: 665, column: 5, scope: !1643)
!1648 = !DILocation(line: 660, column: 22, scope: !1624)
!1649 = !DILocation(line: 660, column: 17, scope: !1624)
!1650 = !DILocation(line: 660, column: 24, scope: !1624, atomGroup: 2, atomRank: 2)
!1651 = !DILocation(line: 666, column: 25, scope: !1652)
!1652 = distinct !DILexicalBlock(scope: !1638, file: !23, line: 665, column: 12)
!1653 = !DILocation(line: 666, column: 9, scope: !1652)
!1654 = !DILocation(line: 667, column: 9, scope: !1652)
!1655 = !DILocation(line: 667, column: 20, scope: !1652)
!1656 = !DILocation(line: 667, column: 41, scope: !1652)
!1657 = !DILocation(line: 667, column: 47, scope: !1652, atomGroup: 6, atomRank: 1)
!1658 = !DILocation(line: 668, column: 50, scope: !1652)
!1659 = !DILocation(line: 668, column: 50, scope: !1652, atomGroup: 7, atomRank: 3)
!1660 = !DILocation(line: 668, column: 50, scope: !1652, atomGroup: 7, atomRank: 2)
!1661 = !DILocation(line: 668, column: 9, scope: !1652)
!1662 = !DILocation(line: 668, column: 20, scope: !1652)
!1663 = !DILocation(line: 668, column: 39, scope: !1652)
!1664 = !DILocation(line: 668, column: 48, scope: !1652, atomGroup: 7, atomRank: 1)
!1665 = !DILocation(line: 669, column: 50, scope: !1652)
!1666 = !DILocation(line: 669, column: 50, scope: !1652, atomGroup: 8, atomRank: 3)
!1667 = !DILocation(line: 669, column: 50, scope: !1652, atomGroup: 8, atomRank: 2)
!1668 = !DILocation(line: 0, scope: !1638)
!1669 = !DILocation(line: 671, column: 1, scope: !1624)
!1670 = !DILocation(line: 671, column: 1, scope: !1624, atomGroup: 9, atomRank: 1)
!1671 = !DISubprogram(name: "Vu0Cur_StoreMtx", scope: !23, file: !23, line: 113, type: !1672, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1672 = !DISubroutineType(types: !1673)
!1673 = !{null, !1674}
!1674 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1675, size: 32)
!1675 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 128, elements: !75)
!1676 = distinct !DISubprogram(name: "HudCombo_SelectSide", scope: !23, file: !23, line: 683, type: !1677, scopeLine: 683, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1679, keyInstructions: true)
!1677 = !DISubroutineType(types: !1678)
!1678 = !{null, !8}
!1679 = !{!1680}
!1680 = !DILocalVariable(name: "side", arg: 1, scope: !1676, file: !23, line: 683, type: !8)
!1681 = !DILocation(line: 0, scope: !1676)
!1682 = !DILocation(line: 684, column: 5, scope: !1676)
!1683 = !DILocation(line: 684, column: 16, scope: !1676)
!1684 = !DILocation(line: 684, column: 21, scope: !1676, atomGroup: 1, atomRank: 1)
!1685 = !DILocation(line: 686, column: 29, scope: !1676)
!1686 = !DILocation(line: 686, column: 19, scope: !1676)
!1687 = !DILocation(line: 686, column: 5, scope: !1676)
!1688 = !DILocation(line: 688, column: 1, scope: !1676, atomGroup: 2, atomRank: 1)
!1689 = !DISubprogram(name: "Port_GsMarker", scope: !23, file: !23, line: 680, type: !1677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1690 = distinct !DISubprogram(name: "HudCombo_SetMessage", scope: !23, file: !23, line: 691, type: !1691, scopeLine: 691, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1693, keyInstructions: true)
!1691 = !DISubroutineType(types: !1692)
!1692 = !{null, !8, !8}
!1693 = !{!1694, !1695}
!1694 = !DILocalVariable(name: "side", arg: 1, scope: !1690, file: !23, line: 691, type: !8)
!1695 = !DILocalVariable(name: "message", arg: 2, scope: !1690, file: !23, line: 691, type: !8)
!1696 = !DILocation(line: 0, scope: !1690)
!1697 = !DILocation(line: 692, column: 5, scope: !1690)
!1698 = !DILocation(line: 692, column: 16, scope: !1690)
!1699 = !DILocation(line: 692, column: 31, scope: !1690, atomGroup: 1, atomRank: 1)
!1700 = !DILocation(line: 693, column: 5, scope: !1690)
!1701 = !DILocation(line: 693, column: 16, scope: !1690)
!1702 = !DILocation(line: 693, column: 26, scope: !1690, atomGroup: 2, atomRank: 1)
!1703 = !DILocation(line: 694, column: 1, scope: !1690, atomGroup: 3, atomRank: 1)
!1704 = distinct !DISubprogram(name: "HudCombo_SetText", scope: !23, file: !23, line: 697, type: !1691, scopeLine: 697, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1705, keyInstructions: true)
!1705 = !{!1706, !1707}
!1706 = !DILocalVariable(name: "side", arg: 1, scope: !1704, file: !23, line: 697, type: !8)
!1707 = !DILocalVariable(name: "text", arg: 2, scope: !1704, file: !23, line: 697, type: !8)
!1708 = !DILocation(line: 0, scope: !1704)
!1709 = !DILocation(line: 698, column: 5, scope: !1704)
!1710 = !DILocation(line: 698, column: 16, scope: !1704)
!1711 = !DILocation(line: 698, column: 32, scope: !1704, atomGroup: 1, atomRank: 1)
!1712 = !DILocation(line: 699, column: 5, scope: !1704)
!1713 = !DILocation(line: 699, column: 16, scope: !1704)
!1714 = !DILocation(line: 699, column: 27, scope: !1704, atomGroup: 2, atomRank: 1)
!1715 = !DILocation(line: 700, column: 1, scope: !1704, atomGroup: 3, atomRank: 1)
!1716 = distinct !DISubprogram(name: "Port_HudComboSetTechnique", scope: !23, file: !23, line: 705, type: !1717, scopeLine: 705, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1719, keyInstructions: true)
!1717 = !DISubroutineType(types: !1718)
!1718 = !{null, !8, !8, !8}
!1719 = !{!1720, !1721, !1722, !1723, !1733}
!1720 = !DILocalVariable(name: "side", arg: 1, scope: !1716, file: !23, line: 705, type: !8)
!1721 = !DILocalVariable(name: "actor", arg: 2, scope: !1716, file: !23, line: 705, type: !8)
!1722 = !DILocalVariable(name: "entry", arg: 3, scope: !1716, file: !23, line: 705, type: !8)
!1723 = !DILocalVariable(name: "obj", scope: !1716, file: !23, line: 706, type: !1724)
!1724 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1725, size: 32)
!1725 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudCObj", file: !23, line: 107, baseType: !1726)
!1726 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudCObj", file: !23, line: 104, size: 1536, elements: !1727)
!1727 = !{!1728, !1732}
!1728 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !1726, file: !23, line: 105, baseType: !1729, size: 1504)
!1729 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 1504, elements: !1730)
!1730 = !{!1731}
!1731 = !DISubrange(count: 188)
!1732 = !DIDerivedType(tag: DW_TAG_member, name: "skillScript", scope: !1726, file: !23, line: 106, baseType: !116, size: 32, offset: 1504)
!1733 = !DILocalVariable(name: "out", scope: !1716, file: !23, line: 707, type: !15)
!1734 = distinct !DIAssignID()
!1735 = !DILocation(line: 0, scope: !1716)
!1736 = !DILocation(line: 706, column: 36, scope: !1716, atomGroup: 1, atomRank: 3)
!1737 = !DILocation(line: 706, column: 36, scope: !1716, atomGroup: 1, atomRank: 2)
!1738 = !DILocation(line: 707, column: 32, scope: !1716)
!1739 = !DILocation(line: 707, column: 32, scope: !1716, atomGroup: 2, atomRank: 2)
!1740 = !DILocation(line: 709, column: 32, scope: !1716, atomGroup: 3, atomRank: 2)
!1741 = !DILocation(line: 709, column: 32, scope: !1716, atomGroup: 3, atomRank: 1)
!1742 = !DILocalVariable(name: "out", arg: 1, scope: !1743, file: !23, line: 1234, type: !1746)
!1743 = distinct !DISubprogram(name: "BtlText_CopyName", scope: !23, file: !23, line: 1234, type: !1744, scopeLine: 1234, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1749, keyInstructions: true)
!1744 = !DISubroutineType(types: !1745)
!1745 = !{null, !1746, !8, !1747, !8}
!1746 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!1747 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1748, size: 64)
!1748 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !16)
!1749 = !{!1742, !1750, !1751, !1752, !1753, !1754}
!1750 = !DILocalVariable(name: "capacity", arg: 2, scope: !1743, file: !23, line: 1234, type: !8)
!1751 = !DILocalVariable(name: "script", arg: 3, scope: !1743, file: !23, line: 1234, type: !1747)
!1752 = !DILocalVariable(name: "entry", arg: 4, scope: !1743, file: !23, line: 1234, type: !8)
!1753 = !DILocalVariable(name: "name", scope: !1743, file: !23, line: 1235, type: !15)
!1754 = !DILocalVariable(name: "n", scope: !1743, file: !23, line: 1236, type: !8)
!1755 = !DILocation(line: 0, scope: !1743, inlinedAt: !1756)
!1756 = distinct !DILocation(line: 709, column: 5, scope: !1716)
!1757 = !DILocalVariable(name: "p", scope: !1758, file: !23, line: 1167, type: !15)
!1758 = distinct !DISubprogram(name: "BtlText_FindInScript", scope: !23, file: !23, line: 1166, type: !1759, scopeLine: 1166, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1761, keyInstructions: true)
!1759 = !DISubroutineType(types: !1760)
!1760 = !{!1746, !1746, !8}
!1761 = !{!1762, !1763, !1757, !1764, !1765}
!1762 = !DILocalVariable(name: "script", arg: 1, scope: !1758, file: !23, line: 1166, type: !1746)
!1763 = !DILocalVariable(name: "n", arg: 2, scope: !1758, file: !23, line: 1166, type: !8)
!1764 = !DILocalVariable(name: "go", scope: !1758, file: !23, line: 1168, type: !8)
!1765 = !DILocalVariable(name: "ret", scope: !1758, file: !23, line: 1169, type: !15)
!1766 = !DILocation(line: 0, scope: !1758, inlinedAt: !1767)
!1767 = distinct !DILocation(line: 1235, column: 33, scope: !1743, inlinedAt: !1756)
!1768 = !DILocation(line: 1167, column: 5, scope: !1758, inlinedAt: !1767)
!1769 = distinct !DIAssignID()
!1770 = !DILocation(line: 1173, column: 16, scope: !1771, inlinedAt: !1767, atomGroup: 200, atomRank: 1)
!1771 = distinct !DILexicalBlock(scope: !1758, file: !23, line: 1173, column: 9)
!1772 = !DILocation(line: 709, column: 43, scope: !1716)
!1773 = !DILocation(line: 1173, column: 11, scope: !1771, inlinedAt: !1767, atomGroup: 4, atomRank: 2)
!1774 = !DILocation(line: 1173, column: 16, scope: !1771, inlinedAt: !1767, atomGroup: 4, atomRank: 1)
!1775 = !DILocation(line: 1176, column: 7, scope: !1758, inlinedAt: !1767, atomGroup: 7, atomRank: 2)
!1776 = distinct !DIAssignID()
!1777 = !DILocation(line: 1177, column: 15, scope: !1758, inlinedAt: !1767, atomGroup: 198, atomRank: 1)
!1778 = !DILocation(line: 1177, column: 18, scope: !1758, inlinedAt: !1767)
!1779 = !DILocation(line: 1177, column: 21, scope: !1758, inlinedAt: !1767)
!1780 = !DILocation(line: 1177, column: 5, scope: !1758, inlinedAt: !1767, atomGroup: 9, atomRank: 1)
!1781 = !DILocation(line: 1178, column: 11, scope: !1782, inlinedAt: !1767, atomGroup: 10, atomRank: 2)
!1782 = distinct !DILexicalBlock(scope: !1758, file: !23, line: 1177, column: 27)
!1783 = !DILocation(line: 1178, column: 11, scope: !1782, inlinedAt: !1767, atomGroup: 10, atomRank: 1)
!1784 = distinct !DIAssignID()
!1785 = !DILocation(line: 1179, column: 9, scope: !1782, inlinedAt: !1767)
!1786 = !DILocation(line: 1180, column: 18, scope: !1782, inlinedAt: !1767)
!1787 = !DILocation(line: 1180, column: 17, scope: !1782, inlinedAt: !1767, atomGroup: 11, atomRank: 3)
!1788 = !DILocation(line: 1180, column: 9, scope: !1782, inlinedAt: !1767, atomGroup: 11, atomRank: 1)
!1789 = !DILocation(line: 1182, column: 19, scope: !1790, inlinedAt: !1767, atomGroup: 12, atomRank: 2)
!1790 = distinct !DILexicalBlock(scope: !1791, file: !23, line: 1182, column: 17)
!1791 = distinct !DILexicalBlock(scope: !1782, file: !23, line: 1180, column: 21)
!1792 = !DILocation(line: 1182, column: 19, scope: !1790, inlinedAt: !1767, atomGroup: 12, atomRank: 1)
!1793 = !DILocation(line: 1186, column: 14, scope: !1791, inlinedAt: !1767, atomGroup: 15, atomRank: 2)
!1794 = !DILocation(line: 1187, column: 13, scope: !1791, inlinedAt: !1767, atomGroup: 16, atomRank: 1)
!1795 = !DILocation(line: 1190, column: 13, scope: !1791, inlinedAt: !1767, atomGroup: 18, atomRank: 1)
!1796 = !DILocation(line: 1192, column: 30, scope: !1782, inlinedAt: !1767)
!1797 = !DILocation(line: 1192, column: 13, scope: !1782, inlinedAt: !1767, atomGroup: 19, atomRank: 3)
!1798 = !DILocation(line: 1192, column: 13, scope: !1782, inlinedAt: !1767, atomGroup: 19, atomRank: 2)
!1799 = !DILocation(line: 1177, column: 15, scope: !1758, inlinedAt: !1767, atomGroup: 8, atomRank: 1)
!1800 = distinct !{!1800, !1801, !1802}
!1801 = !DILocation(line: 1177, column: 5, scope: !1758, inlinedAt: !1767)
!1802 = !DILocation(line: 1193, column: 5, scope: !1758, inlinedAt: !1767)
!1803 = !DILocation(line: 1169, column: 26, scope: !1758, inlinedAt: !1767, atomGroup: 2, atomRank: 1)
!1804 = !DILocation(line: 1194, column: 12, scope: !1758, inlinedAt: !1767, atomGroup: 20, atomRank: 2)
!1805 = !DILocation(line: 1194, column: 5, scope: !1758, inlinedAt: !1767, atomGroup: 20, atomRank: 1)
!1806 = !DILocation(line: 1195, column: 1, scope: !1758, inlinedAt: !1767)
!1807 = !DILocation(line: 1235, column: 33, scope: !1743, inlinedAt: !1756, atomGroup: 1, atomRank: 2)
!1808 = !DILocation(line: 1238, column: 14, scope: !1809, inlinedAt: !1756, atomGroup: 3, atomRank: 2)
!1809 = distinct !DILexicalBlock(scope: !1743, file: !23, line: 1238, column: 9)
!1810 = !DILocation(line: 1238, column: 14, scope: !1809, inlinedAt: !1756, atomGroup: 3, atomRank: 1)
!1811 = !DILocation(line: 1239, column: 36, scope: !1812, inlinedAt: !1756)
!1812 = distinct !DILexicalBlock(scope: !1809, file: !23, line: 1238, column: 20)
!1813 = !DILocation(line: 1239, column: 44, scope: !1812, inlinedAt: !1756, atomGroup: 5, atomRank: 1)
!1814 = !DILocation(line: 1240, column: 13, scope: !1815, inlinedAt: !1756)
!1815 = distinct !DILexicalBlock(scope: !1812, file: !23, line: 1239, column: 83)
!1816 = !DILocation(line: 1240, column: 20, scope: !1815, inlinedAt: !1756, atomGroup: 8, atomRank: 1)
!1817 = !DILocation(line: 1239, column: 33, scope: !1812, inlinedAt: !1756, atomGroup: 4, atomRank: 1)
!1818 = !DILocation(line: 1239, column: 44, scope: !1812, inlinedAt: !1756, atomGroup: 363, atomRank: 1)
!1819 = !DILocation(line: 1240, column: 20, scope: !1815, inlinedAt: !1756, atomGroup: 364, atomRank: 1)
!1820 = !DILocation(line: 1239, column: 33, scope: !1812, inlinedAt: !1756, atomGroup: 365, atomRank: 1)
!1821 = !DILocation(line: 1239, column: 44, scope: !1812, inlinedAt: !1756, atomGroup: 366, atomRank: 1)
!1822 = !DILocation(line: 1240, column: 20, scope: !1815, inlinedAt: !1756, atomGroup: 367, atomRank: 1)
!1823 = !DILocation(line: 1239, column: 33, scope: !1812, inlinedAt: !1756, atomGroup: 368, atomRank: 1)
!1824 = !DILocation(line: 1239, column: 22, scope: !1812, inlinedAt: !1756, atomGroup: 368, atomRank: 2)
!1825 = distinct !{!1825, !1826, !1827}
!1826 = !DILocation(line: 1239, column: 9, scope: !1812, inlinedAt: !1756)
!1827 = !DILocation(line: 1242, column: 9, scope: !1812, inlinedAt: !1756)
!1828 = !DILocation(line: 1244, column: 5, scope: !1743, inlinedAt: !1756)
!1829 = !DILocation(line: 1236, column: 9, scope: !1743, inlinedAt: !1756, atomGroup: 2, atomRank: 1)
!1830 = !DILocation(line: 1244, column: 12, scope: !1743, inlinedAt: !1756, atomGroup: 10, atomRank: 1)
!1831 = !DILocation(line: 710, column: 9, scope: !1832)
!1832 = distinct !DILexicalBlock(scope: !1716, file: !23, line: 710, column: 9)
!1833 = !DILocation(line: 710, column: 9, scope: !1832, atomGroup: 4, atomRank: 2)
!1834 = !DILocation(line: 0, scope: !1832)
!1835 = !DILocation(line: 710, column: 9, scope: !1832, atomGroup: 4, atomRank: 1)
!1836 = !DILocation(line: 0, scope: !1704, inlinedAt: !1837)
!1837 = distinct !DILocation(line: 711, column: 9, scope: !1838)
!1838 = distinct !DILexicalBlock(scope: !1832, file: !23, line: 710, column: 17)
!1839 = !DILocation(line: 698, column: 32, scope: !1704, inlinedAt: !1837, atomGroup: 1, atomRank: 1)
!1840 = !DILocation(line: 699, column: 5, scope: !1704, inlinedAt: !1837)
!1841 = !DILocation(line: 699, column: 16, scope: !1704, inlinedAt: !1837)
!1842 = !DILocation(line: 699, column: 27, scope: !1704, inlinedAt: !1837, atomGroup: 2, atomRank: 1)
!1843 = !DILocation(line: 712, column: 5, scope: !1838)
!1844 = !DILocation(line: 713, column: 36, scope: !1845, atomGroup: 5, atomRank: 1)
!1845 = distinct !DILexicalBlock(scope: !1832, file: !23, line: 712, column: 12)
!1846 = !DILocation(line: 715, column: 1, scope: !1716, atomGroup: 6, atomRank: 1)
!1847 = !DISubprogram(name: "BtlCtrl_GetObj", scope: !23, file: !23, line: 114, type: !1848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1848 = !DISubroutineType(types: !1849)
!1849 = !{!1850, !8}
!1850 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1725, size: 64)
!1851 = distinct !DIAssignID()
!1852 = !DILocation(line: 0, scope: !1743)
!1853 = !DILocation(line: 0, scope: !1758, inlinedAt: !1854)
!1854 = distinct !DILocation(line: 1235, column: 33, scope: !1743)
!1855 = !DILocation(line: 1167, column: 5, scope: !1758, inlinedAt: !1854)
!1856 = !DILocation(line: 1172, column: 9, scope: !1758, inlinedAt: !1854, atomGroup: 3, atomRank: 2)
!1857 = distinct !DIAssignID()
!1858 = !DILocation(line: 1173, column: 11, scope: !1771, inlinedAt: !1854, atomGroup: 4, atomRank: 2)
!1859 = !DILocation(line: 1173, column: 16, scope: !1771, inlinedAt: !1854, atomGroup: 4, atomRank: 1)
!1860 = !DILocation(line: 1176, column: 7, scope: !1758, inlinedAt: !1854, atomGroup: 7, atomRank: 2)
!1861 = distinct !DIAssignID()
!1862 = !DILocation(line: 1177, column: 15, scope: !1758, inlinedAt: !1854, atomGroup: 198, atomRank: 1)
!1863 = !DILocation(line: 1177, column: 18, scope: !1758, inlinedAt: !1854)
!1864 = !DILocation(line: 1177, column: 21, scope: !1758, inlinedAt: !1854)
!1865 = !DILocation(line: 1177, column: 5, scope: !1758, inlinedAt: !1854, atomGroup: 9, atomRank: 1)
!1866 = !DILocation(line: 1178, column: 11, scope: !1782, inlinedAt: !1854, atomGroup: 10, atomRank: 2)
!1867 = !DILocation(line: 1178, column: 11, scope: !1782, inlinedAt: !1854, atomGroup: 10, atomRank: 1)
!1868 = distinct !DIAssignID()
!1869 = !DILocation(line: 1179, column: 9, scope: !1782, inlinedAt: !1854)
!1870 = !DILocation(line: 1180, column: 18, scope: !1782, inlinedAt: !1854)
!1871 = !DILocation(line: 1180, column: 17, scope: !1782, inlinedAt: !1854, atomGroup: 11, atomRank: 3)
!1872 = !DILocation(line: 1180, column: 9, scope: !1782, inlinedAt: !1854, atomGroup: 11, atomRank: 1)
!1873 = !DILocation(line: 1182, column: 19, scope: !1790, inlinedAt: !1854, atomGroup: 12, atomRank: 2)
!1874 = !DILocation(line: 1182, column: 19, scope: !1790, inlinedAt: !1854, atomGroup: 12, atomRank: 1)
!1875 = !DILocation(line: 1186, column: 14, scope: !1791, inlinedAt: !1854, atomGroup: 15, atomRank: 2)
!1876 = !DILocation(line: 1187, column: 13, scope: !1791, inlinedAt: !1854, atomGroup: 16, atomRank: 1)
!1877 = !DILocation(line: 1190, column: 13, scope: !1791, inlinedAt: !1854, atomGroup: 18, atomRank: 1)
!1878 = !DILocation(line: 1192, column: 30, scope: !1782, inlinedAt: !1854)
!1879 = !DILocation(line: 1192, column: 13, scope: !1782, inlinedAt: !1854, atomGroup: 19, atomRank: 3)
!1880 = !DILocation(line: 1192, column: 13, scope: !1782, inlinedAt: !1854, atomGroup: 19, atomRank: 2)
!1881 = !DILocation(line: 1177, column: 15, scope: !1758, inlinedAt: !1854, atomGroup: 8, atomRank: 1)
!1882 = distinct !{!1882, !1883, !1884}
!1883 = !DILocation(line: 1177, column: 5, scope: !1758, inlinedAt: !1854)
!1884 = !DILocation(line: 1193, column: 5, scope: !1758, inlinedAt: !1854)
!1885 = !DILocation(line: 1169, column: 26, scope: !1758, inlinedAt: !1854, atomGroup: 2, atomRank: 1)
!1886 = !DILocation(line: 1194, column: 12, scope: !1758, inlinedAt: !1854, atomGroup: 20, atomRank: 2)
!1887 = !DILocation(line: 1194, column: 5, scope: !1758, inlinedAt: !1854, atomGroup: 20, atomRank: 1)
!1888 = !DILocation(line: 1195, column: 1, scope: !1758, inlinedAt: !1854)
!1889 = !DILocation(line: 1235, column: 33, scope: !1743, atomGroup: 1, atomRank: 2)
!1890 = !DILocation(line: 1238, column: 14, scope: !1809, atomGroup: 3, atomRank: 2)
!1891 = !DILocation(line: 1238, column: 14, scope: !1809, atomGroup: 3, atomRank: 1)
!1892 = !DILocation(line: 1239, column: 9, scope: !1812)
!1893 = !DILocation(line: 1239, column: 22, scope: !1812, atomGroup: 4, atomRank: 2)
!1894 = !DILocation(line: 1239, column: 36, scope: !1812)
!1895 = !DILocation(line: 1239, column: 44, scope: !1812, atomGroup: 5, atomRank: 1)
!1896 = !DILocation(line: 1240, column: 13, scope: !1815)
!1897 = !DILocation(line: 1240, column: 20, scope: !1815, atomGroup: 8, atomRank: 1)
!1898 = !DILocation(line: 1239, column: 33, scope: !1812, atomGroup: 4, atomRank: 1)
!1899 = distinct !{!1899, !1892, !1900}
!1900 = !DILocation(line: 1242, column: 9, scope: !1812)
!1901 = !DILocation(line: 1244, column: 5, scope: !1743)
!1902 = !DILocation(line: 1236, column: 9, scope: !1743, atomGroup: 2, atomRank: 1)
!1903 = !DILocation(line: 1244, column: 12, scope: !1743, atomGroup: 10, atomRank: 1)
!1904 = !DILocation(line: 1245, column: 1, scope: !1743, atomGroup: 11, atomRank: 1)
!1905 = distinct !DISubprogram(name: "HudCombo_SetDamage", scope: !23, file: !23, line: 721, type: !1717, scopeLine: 721, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1906, keyInstructions: true)
!1906 = !{!1907, !1908, !1909, !1910, !1911, !1912, !1919}
!1907 = !DILocalVariable(name: "side", arg: 1, scope: !1905, file: !23, line: 721, type: !8)
!1908 = !DILocalVariable(name: "damage", arg: 2, scope: !1905, file: !23, line: 721, type: !8)
!1909 = !DILocalVariable(name: "isNew", arg: 3, scope: !1905, file: !23, line: 721, type: !8)
!1910 = !DILocalVariable(name: "w", scope: !1905, file: !23, line: 722, type: !79)
!1911 = !DILocalVariable(name: "seconds", scope: !1905, file: !23, line: 723, type: !5)
!1912 = !DILocalVariable(name: "__r2l9", scope: !1913, file: !23, line: 739, type: !9)
!1913 = distinct !DILexicalBlock(scope: !1914, file: !23, line: 739, column: 44)
!1914 = distinct !DILexicalBlock(scope: !1915, file: !23, line: 738, column: 91)
!1915 = distinct !DILexicalBlock(scope: !1916, file: !23, line: 738, column: 20)
!1916 = distinct !DILexicalBlock(scope: !1917, file: !23, line: 736, column: 13)
!1917 = distinct !DILexicalBlock(scope: !1918, file: !23, line: 734, column: 12)
!1918 = distinct !DILexicalBlock(scope: !1905, file: !23, line: 729, column: 9)
!1919 = !DILocalVariable(name: "__r2l10", scope: !1913, file: !23, line: 740, type: !8)
!1920 = !DILocation(line: 0, scope: !1905)
!1921 = !DILocation(line: 728, column: 9, scope: !1905, atomGroup: 3, atomRank: 2)
!1922 = !DILocation(line: 729, column: 16, scope: !1918, atomGroup: 4, atomRank: 2)
!1923 = !DILocation(line: 729, column: 16, scope: !1918, atomGroup: 4, atomRank: 1)
!1924 = !DILocation(line: 730, column: 22, scope: !1925)
!1925 = distinct !DILexicalBlock(scope: !1926, file: !23, line: 730, column: 13)
!1926 = distinct !DILexicalBlock(scope: !1918, file: !23, line: 729, column: 21)
!1927 = !DILocation(line: 730, column: 19, scope: !1925)
!1928 = !DILocation(line: 730, column: 37, scope: !1925)
!1929 = !DILocation(line: 730, column: 42, scope: !1925, atomGroup: 5, atomRank: 2)
!1930 = !DILocation(line: 730, column: 42, scope: !1925, atomGroup: 5, atomRank: 1)
!1931 = !DILocation(line: 733, column: 27, scope: !1926, atomGroup: 7, atomRank: 1)
!1932 = !DILocation(line: 734, column: 5, scope: !1926)
!1933 = !DILocation(line: 736, column: 13, scope: !1916, atomGroup: 9, atomRank: 2)
!1934 = !DILocation(line: 736, column: 19, scope: !1916, atomGroup: 9, atomRank: 1)
!1935 = !DILocation(line: 736, column: 33, scope: !1916)
!1936 = !DILocation(line: 736, column: 22, scope: !1916)
!1937 = !DILocation(line: 736, column: 61, scope: !1916)
!1938 = !DILocation(line: 736, column: 50, scope: !1916)
!1939 = !DILocation(line: 736, column: 47, scope: !1916, atomGroup: 10, atomRank: 2)
!1940 = !DILocation(line: 736, column: 19, scope: !1916, atomGroup: 10, atomRank: 1)
!1941 = !DILocation(line: 737, column: 24, scope: !1942)
!1942 = distinct !DILexicalBlock(scope: !1916, file: !23, line: 736, column: 77)
!1943 = !DILocation(line: 737, column: 13, scope: !1942)
!1944 = !DILocation(line: 737, column: 41, scope: !1942, atomGroup: 11, atomRank: 1)
!1945 = !DILocation(line: 738, column: 9, scope: !1942)
!1946 = !DILocation(line: 738, column: 31, scope: !1915)
!1947 = !DILocation(line: 738, column: 20, scope: !1915)
!1948 = !DILocation(line: 738, column: 47, scope: !1915)
!1949 = !DILocation(line: 738, column: 83, scope: !1915)
!1950 = !DILocation(line: 738, column: 53, scope: !1915, atomGroup: 12, atomRank: 2)
!1951 = !DILocation(line: 0, scope: !1915)
!1952 = !DILocation(line: 738, column: 53, scope: !1915, atomGroup: 12, atomRank: 1)
!1953 = !DILocation(line: 740, column: 82, scope: !1913)
!1954 = !DILocation(line: 740, column: 80, scope: !1913)
!1955 = !DILocation(line: 740, column: 50, scope: !1913)
!1956 = !DILocation(line: 739, column: 124, scope: !1913)
!1957 = !DILocalVariable(name: "v", arg: 1, scope: !1958, file: !1959, line: 8, type: !14)
!1958 = distinct !DISubprogram(name: "MD_FromDouble", scope: !1959, file: !1959, line: 8, type: !1960, scopeLine: 8, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1962, keyInstructions: true)
!1959 = !DIFile(filename: "port/include/mod_damage_safe.h", directory: "/tmp/bt3")
!1960 = !DISubroutineType(types: !1961)
!1961 = !{!9, !14}
!1962 = !{!1957}
!1963 = !DILocation(line: 0, scope: !1958, inlinedAt: !1964)
!1964 = distinct !DILocation(line: 739, column: 68, scope: !1913)
!1965 = !DILocation(line: 8, column: 40, scope: !1966, inlinedAt: !1964, atomGroup: 1, atomRank: 2)
!1966 = distinct !DILexicalBlock(scope: !1958, file: !1959, line: 8, column: 39)
!1967 = !DILocation(line: 8, column: 40, scope: !1966, inlinedAt: !1964, atomGroup: 1, atomRank: 1)
!1968 = !DILocation(line: 739, column: 82, scope: !1913)
!1969 = !DILocation(line: 8, column: 61, scope: !1958, inlinedAt: !1964, atomGroup: 4, atomRank: 2)
!1970 = !DILocation(line: 8, column: 60, scope: !1958, inlinedAt: !1964, atomGroup: 4, atomRank: 1)
!1971 = !DILocation(line: 5, column: 41, scope: !1972, inlinedAt: !1977, atomGroup: 2, atomRank: 1)
!1972 = distinct !DISubprogram(name: "MD_Clamp", scope: !1959, file: !1959, line: 5, type: !1973, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1975, keyInstructions: true)
!1973 = !DISubroutineType(types: !1974)
!1974 = !{!9, !18}
!1975 = !{!1976}
!1976 = !DILocalVariable(name: "v", arg: 1, scope: !1972, file: !1959, line: 5, type: !18)
!1977 = distinct !DILocation(line: 6, column: 39, scope: !1978, inlinedAt: !1984)
!1978 = distinct !DISubprogram(name: "MD_Add", scope: !1959, file: !1959, line: 6, type: !1979, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1981, keyInstructions: true)
!1979 = !DISubroutineType(types: !1980)
!1980 = !{!9, !9, !9}
!1981 = !{!1982, !1983}
!1982 = !DILocalVariable(name: "a", arg: 1, scope: !1978, file: !1959, line: 6, type: !9)
!1983 = !DILocalVariable(name: "b", arg: 2, scope: !1978, file: !1959, line: 6, type: !9)
!1984 = distinct !DILocation(line: 740, column: 168, scope: !1913)
!1985 = !DILocation(line: 8, column: 53, scope: !1958, inlinedAt: !1964, atomGroup: 3, atomRank: 1)
!1986 = !DILocation(line: 8, scope: !1958, inlinedAt: !1964, atomGroup: 2, atomRank: 1)
!1987 = !DILocation(line: 0, scope: !1913)
!1988 = !DILocation(line: 0, scope: !1978, inlinedAt: !1984)
!1989 = !DILocation(line: 0, scope: !1972, inlinedAt: !1977)
!1990 = !DILocation(line: 739, column: 41, scope: !1914, atomGroup: 13, atomRank: 1)
!1991 = !DILocation(line: 741, column: 9, scope: !1914)
!1992 = !DILocation(line: 742, column: 41, scope: !1993, atomGroup: 16, atomRank: 1)
!1993 = distinct !DILexicalBlock(scope: !1915, file: !23, line: 741, column: 16)
!1994 = !DILocation(line: 744, column: 9, scope: !1917)
!1995 = !DILocation(line: 744, column: 20, scope: !1917)
!1996 = !DILocation(line: 744, column: 33, scope: !1917, atomGroup: 17, atomRank: 1)
!1997 = !DILocation(line: 745, column: 13, scope: !1998)
!1998 = distinct !DILexicalBlock(scope: !1917, file: !23, line: 745, column: 13)
!1999 = !DILocation(line: 745, column: 24, scope: !1998)
!2000 = !DILocation(line: 745, column: 50, scope: !1998)
!2001 = !DILocation(line: 745, column: 39, scope: !1998)
!2002 = !DILocation(line: 745, column: 37, scope: !1998)
!2003 = !DILocation(line: 745, column: 67, scope: !1998, atomGroup: 18, atomRank: 2)
!2004 = !DILocation(line: 745, column: 67, scope: !1998, atomGroup: 18, atomRank: 1)
!2005 = !DILocation(line: 746, column: 23, scope: !2006)
!2006 = distinct !DILexicalBlock(scope: !1998, file: !23, line: 745, column: 75)
!2007 = !DILocation(line: 746, column: 84, scope: !2006, atomGroup: 19, atomRank: 2)
!2008 = !DILocation(line: 747, column: 9, scope: !2006)
!2009 = !DILocation(line: 0, scope: !1917)
!2010 = !DILocation(line: 748, column: 21, scope: !2011, atomGroup: 20, atomRank: 2)
!2011 = distinct !DILexicalBlock(scope: !1917, file: !23, line: 748, column: 13)
!2012 = !DILocation(line: 748, column: 21, scope: !2011, atomGroup: 20, atomRank: 1)
!2013 = !DILocation(line: 751, column: 32, scope: !1917)
!2014 = !DILocation(line: 751, column: 21, scope: !1917)
!2015 = !DILocation(line: 751, column: 20, scope: !1917)
!2016 = !DILocation(line: 751, column: 9, scope: !1917)
!2017 = !DILocation(line: 752, column: 18, scope: !2018)
!2018 = distinct !DILexicalBlock(scope: !1917, file: !23, line: 752, column: 13)
!2019 = !DILocation(line: 752, column: 29, scope: !2018)
!2020 = !DILocation(line: 752, column: 44, scope: !2018, atomGroup: 22, atomRank: 2)
!2021 = !DILocation(line: 752, column: 44, scope: !2018, atomGroup: 22, atomRank: 1)
!2022 = !DILocation(line: 753, column: 39, scope: !2023, atomGroup: 23, atomRank: 1)
!2023 = distinct !DILexicalBlock(scope: !2018, file: !23, line: 752, column: 49)
!2024 = !DILocation(line: 754, column: 9, scope: !2023)
!2025 = !DILocation(line: 755, column: 39, scope: !2026, atomGroup: 24, atomRank: 1)
!2026 = distinct !DILexicalBlock(scope: !2018, file: !23, line: 754, column: 16)
!2027 = !DILocation(line: 758, column: 21, scope: !1905)
!2028 = !DILocation(line: 758, column: 32, scope: !1905)
!2029 = !DILocation(line: 758, column: 20, scope: !1905)
!2030 = !DILocation(line: 758, column: 5, scope: !1905)
!2031 = !DILocation(line: 759, column: 1, scope: !1905)
!2032 = !DILocation(line: 759, column: 1, scope: !1905, atomGroup: 25, atomRank: 1)
!2033 = distinct !DISubprogram(name: "HudCombo_SetHits", scope: !23, file: !23, line: 763, type: !2034, scopeLine: 763, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2036, keyInstructions: true)
!2034 = !DISubroutineType(types: !2035)
!2035 = !{null, !8, !12}
!2036 = !{!2037, !2038}
!2037 = !DILocalVariable(name: "side", arg: 1, scope: !2033, file: !23, line: 763, type: !8)
!2038 = !DILocalVariable(name: "hits", arg: 2, scope: !2033, file: !23, line: 763, type: !12)
!2039 = !DILocation(line: 0, scope: !2033)
!2040 = !DILocation(line: 764, column: 5, scope: !2033)
!2041 = !DILocation(line: 764, column: 16, scope: !2033)
!2042 = !DILocation(line: 764, column: 30, scope: !2033, atomGroup: 1, atomRank: 1)
!2043 = !DILocation(line: 765, column: 14, scope: !2044, atomGroup: 2, atomRank: 1)
!2044 = distinct !DILexicalBlock(scope: !2033, file: !23, line: 765, column: 9)
!2045 = !DILocation(line: 768, column: 14, scope: !2046, atomGroup: 4, atomRank: 2)
!2046 = distinct !DILexicalBlock(scope: !2033, file: !23, line: 768, column: 9)
!2047 = !DILocation(line: 0, scope: !2046)
!2048 = !DILocation(line: 768, column: 14, scope: !2046, atomGroup: 4, atomRank: 1)
!2049 = !DILocation(line: 769, column: 30, scope: !2050)
!2050 = distinct !DILexicalBlock(scope: !2051, file: !23, line: 769, column: 13)
!2051 = distinct !DILexicalBlock(scope: !2046, file: !23, line: 768, column: 19)
!2052 = !DILocation(line: 769, column: 19, scope: !2050)
!2053 = !DILocation(line: 769, column: 45, scope: !2050)
!2054 = !DILocation(line: 769, column: 50, scope: !2050, atomGroup: 5, atomRank: 2)
!2055 = !DILocation(line: 769, column: 50, scope: !2050, atomGroup: 5, atomRank: 1)
!2056 = !DILocation(line: 772, column: 35, scope: !2051, atomGroup: 7, atomRank: 1)
!2057 = !DILocation(line: 773, column: 5, scope: !2051)
!2058 = !DILocation(line: 774, column: 31, scope: !2059)
!2059 = distinct !DILexicalBlock(scope: !2060, file: !23, line: 774, column: 13)
!2060 = distinct !DILexicalBlock(scope: !2046, file: !23, line: 773, column: 12)
!2061 = !DILocation(line: 774, column: 20, scope: !2059)
!2062 = !DILocation(line: 774, column: 18, scope: !2059, atomGroup: 8, atomRank: 2)
!2063 = !DILocation(line: 0, scope: !2059)
!2064 = !DILocation(line: 774, column: 18, scope: !2059, atomGroup: 8, atomRank: 1)
!2065 = !DILocation(line: 776, column: 25, scope: !2066)
!2066 = distinct !DILexicalBlock(scope: !2059, file: !23, line: 776, column: 20)
!2067 = !DILocation(line: 776, column: 51, scope: !2066, atomGroup: 10, atomRank: 2)
!2068 = !DILocation(line: 781, column: 37, scope: !2060)
!2069 = !DILocation(line: 781, column: 48, scope: !2060)
!2070 = !DILocation(line: 781, column: 37, scope: !2060, atomGroup: 13, atomRank: 2)
!2071 = !DILocation(line: 781, column: 20, scope: !2060)
!2072 = !DILocation(line: 781, column: 9, scope: !2060)
!2073 = !DILocation(line: 781, column: 35, scope: !2060, atomGroup: 13, atomRank: 1)
!2074 = !DILocation(line: 782, column: 9, scope: !2060)
!2075 = !DILocation(line: 782, column: 20, scope: !2060)
!2076 = !DILocation(line: 782, column: 31, scope: !2060, atomGroup: 14, atomRank: 1)
!2077 = !DILocation(line: 784, column: 21, scope: !2033)
!2078 = !DILocation(line: 784, column: 32, scope: !2033)
!2079 = !DILocation(line: 784, column: 20, scope: !2033)
!2080 = !DILocation(line: 784, column: 5, scope: !2033)
!2081 = !DILocation(line: 785, column: 1, scope: !2033)
!2082 = !DILocation(line: 785, column: 1, scope: !2033, atomGroup: 15, atomRank: 1)
!2083 = distinct !DISubprogram(name: "HudCombo_SlideOut", scope: !23, file: !23, line: 788, type: !2084, scopeLine: 788, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2086, keyInstructions: true)
!2084 = !DISubroutineType(types: !2085)
!2085 = !{null, !5}
!2086 = !{!2087}
!2087 = !DILocalVariable(name: "seconds", arg: 1, scope: !2083, file: !23, line: 788, type: !5)
!2088 = !DILocation(line: 0, scope: !2083)
!2089 = !DILocation(line: 789, column: 17, scope: !2083)
!2090 = !DILocation(line: 789, column: 28, scope: !2083)
!2091 = !DILocation(line: 789, column: 16, scope: !2083)
!2092 = !DILocation(line: 789, column: 5, scope: !2083)
!2093 = !DILocation(line: 790, column: 1, scope: !2083, atomGroup: 1, atomRank: 1)
!2094 = distinct !DISubprogram(name: "HudCombo_SlideIn", scope: !23, file: !23, line: 793, type: !2084, scopeLine: 793, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2095, keyInstructions: true)
!2095 = !{!2096}
!2096 = !DILocalVariable(name: "seconds", arg: 1, scope: !2094, file: !23, line: 793, type: !5)
!2097 = !DILocation(line: 0, scope: !2094)
!2098 = !DILocation(line: 794, column: 17, scope: !2094)
!2099 = !DILocation(line: 794, column: 28, scope: !2094)
!2100 = !DILocation(line: 794, column: 16, scope: !2094)
!2101 = !DILocation(line: 794, column: 5, scope: !2094)
!2102 = !DILocation(line: 795, column: 1, scope: !2094, atomGroup: 1, atomRank: 1)
!2103 = distinct !DISubprogram(name: "HudCombo_DrawText", scope: !23, file: !23, line: 799, type: !2104, scopeLine: 799, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2106, keyInstructions: true)
!2104 = !DISubroutineType(types: !2105)
!2105 = !{null}
!2106 = !{!2107, !2108, !2112, !2113, !2119, !2120, !2121, !2122}
!2107 = !DILocalVariable(name: "side", scope: !2103, file: !23, line: 800, type: !8)
!2108 = !DILocalVariable(name: "pos", scope: !2109, file: !23, line: 803, type: !2111)
!2109 = distinct !DILexicalBlock(scope: !2110, file: !23, line: 802, column: 38)
!2110 = distinct !DILexicalBlock(scope: !2103, file: !23, line: 802, column: 5)
!2111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !8, size: 32)
!2112 = !DILocalVariable(name: "alpha", scope: !2109, file: !23, line: 804, type: !5)
!2113 = !DILocalVariable(name: "__r2l11", scope: !2114, file: !23, line: 815, type: !5)
!2114 = distinct !DILexicalBlock(scope: !2115, file: !23, line: 815, column: 18)
!2115 = distinct !DILexicalBlock(scope: !2116, file: !23, line: 814, column: 42)
!2116 = distinct !DILexicalBlock(scope: !2117, file: !23, line: 814, column: 17)
!2117 = distinct !DILexicalBlock(scope: !2118, file: !23, line: 806, column: 41)
!2118 = distinct !DILexicalBlock(scope: !2109, file: !23, line: 806, column: 13)
!2119 = !DILocalVariable(name: "__r2l12", scope: !2114, file: !23, line: 815, type: !9)
!2120 = !DILocalVariable(name: "__r2l13", scope: !2114, file: !23, line: 815, type: !1746)
!2121 = !DILocalVariable(name: "__r2l14", scope: !2114, file: !23, line: 815, type: !8)
!2122 = !DILocalVariable(name: "__r2l15", scope: !2114, file: !23, line: 815, type: !8)
!2123 = !DILocation(line: 0, scope: !2103)
!2124 = !DILocation(line: 803, column: 36, scope: !2109)
!2125 = !DILocation(line: 803, column: 47, scope: !2109)
!2126 = !DILocation(line: 0, scope: !2109)
!2127 = !DILocation(line: 804, column: 32, scope: !2109)
!2128 = !DILocation(line: 804, column: 21, scope: !2109, atomGroup: 5, atomRank: 2)
!2129 = !DILocation(line: 806, column: 13, scope: !2118)
!2130 = !DILocation(line: 806, column: 20, scope: !2118, atomGroup: 6, atomRank: 2)
!2131 = !DILocation(line: 806, column: 25, scope: !2118, atomGroup: 6, atomRank: 1)
!2132 = !DILocation(line: 806, column: 28, scope: !2118)
!2133 = !DILocation(line: 806, column: 35, scope: !2118, atomGroup: 7, atomRank: 2)
!2134 = !DILocation(line: 806, column: 25, scope: !2118, atomGroup: 7, atomRank: 1)
!2135 = !DILocation(line: 811, column: 37, scope: !2117)
!2136 = !DILocation(line: 811, column: 27, scope: !2117)
!2137 = !DILocation(line: 811, column: 13, scope: !2117)
!2138 = !DILocation(line: 814, column: 17, scope: !2116)
!2139 = !DILocation(line: 814, column: 17, scope: !2116, atomGroup: 8, atomRank: 2)
!2140 = !DILocation(line: 814, column: 17, scope: !2116, atomGroup: 8, atomRank: 1)
!2141 = !DILocation(line: 0, scope: !2114)
!2142 = !DILocation(line: 815, column: 84, scope: !2114)
!2143 = !DILocation(line: 815, column: 171, scope: !2114, atomGroup: 12, atomRank: 2)
!2144 = !DILocation(line: 815, column: 203, scope: !2114, atomGroup: 13, atomRank: 2)
!2145 = !DILocation(line: 815, column: 212, scope: !2114)
!2146 = !DILocation(line: 816, column: 13, scope: !2115)
!2147 = !DILocation(line: 804, column: 21, scope: !2109)
!2148 = !DILocation(line: 804, column: 21, scope: !2109, atomGroup: 203, atomRank: 2)
!2149 = !DILocation(line: 806, column: 20, scope: !2118, atomGroup: 204, atomRank: 2)
!2150 = !DILocation(line: 806, column: 25, scope: !2118, atomGroup: 204, atomRank: 1)
!2151 = !DILocation(line: 806, column: 35, scope: !2118, atomGroup: 205, atomRank: 2)
!2152 = !DILocation(line: 806, column: 25, scope: !2118, atomGroup: 205, atomRank: 1)
!2153 = !DILocation(line: 814, column: 17, scope: !2116, atomGroup: 206, atomRank: 2)
!2154 = !DILocation(line: 814, column: 17, scope: !2116, atomGroup: 206, atomRank: 1)
!2155 = !DILocation(line: 815, column: 82, scope: !2114, atomGroup: 207, atomRank: 2)
!2156 = !DILocation(line: 815, column: 171, scope: !2114, atomGroup: 208, atomRank: 2)
!2157 = !DILocation(line: 815, column: 203, scope: !2114, atomGroup: 209, atomRank: 2)
!2158 = !DILocation(line: 823, column: 1, scope: !2103, atomGroup: 16, atomRank: 1)
!2159 = distinct !DISubprogram(name: "BtlText_DrawName", scope: !23, file: !23, line: 1197, type: !2160, scopeLine: 1197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2162, keyInstructions: true)
!2160 = !DISubroutineType(types: !2161)
!2161 = !{null, !8, !8, !1746, !8, !5}
!2162 = !{!2163, !2164, !2165, !2166, !2167, !2168, !2171}
!2163 = !DILocalVariable(name: "x", arg: 1, scope: !2159, file: !23, line: 1197, type: !8)
!2164 = !DILocalVariable(name: "y", arg: 2, scope: !2159, file: !23, line: 1197, type: !8)
!2165 = !DILocalVariable(name: "str", arg: 3, scope: !2159, file: !23, line: 1197, type: !1746)
!2166 = !DILocalVariable(name: "align", arg: 4, scope: !2159, file: !23, line: 1197, type: !8)
!2167 = !DILocalVariable(name: "alpha", arg: 5, scope: !2159, file: !23, line: 1197, type: !5)
!2168 = !DILocalVariable(name: "font", scope: !2169, file: !23, line: 1199, type: !8)
!2169 = distinct !DILexicalBlock(scope: !2170, file: !23, line: 1198, column: 19)
!2170 = distinct !DILexicalBlock(scope: !2159, file: !23, line: 1198, column: 9)
!2171 = !DILocalVariable(name: "label", scope: !2169, file: !23, line: 1203, type: !2172)
!2172 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 1024, elements: !2173)
!2173 = !{!2174}
!2174 = !DISubrange(count: 128)
!2175 = distinct !DIAssignID()
!2176 = !DILocation(line: 0, scope: !2169)
!2177 = !DILocation(line: 0, scope: !2159)
!2178 = !DILocation(line: 1198, column: 13, scope: !2170, atomGroup: 1, atomRank: 2)
!2179 = !DILocation(line: 1198, column: 13, scope: !2170, atomGroup: 1, atomRank: 1)
!2180 = !DILocation(line: 1203, column: 9, scope: !2169)
!2181 = !DILocation(line: 1204, column: 14, scope: !2182)
!2182 = distinct !DILexicalBlock(scope: !2169, file: !23, line: 1204, column: 13)
!2183 = !DILocation(line: 1204, column: 14, scope: !2182, atomGroup: 2, atomRank: 2)
!2184 = !DILocation(line: 1204, column: 37, scope: !2182, atomGroup: 2, atomRank: 1)
!2185 = !DILocation(line: 1204, column: 58, scope: !2182)
!2186 = !DILocation(line: 1204, column: 58, scope: !2182, atomGroup: 4, atomRank: 2)
!2187 = !DILocation(line: 1204, column: 90, scope: !2182, atomGroup: 4, atomRank: 1)
!2188 = !DILocation(line: 1205, column: 13, scope: !2182)
!2189 = !DILocation(line: 1205, column: 53, scope: !2182, atomGroup: 5, atomRank: 2)
!2190 = !DILocation(line: 1205, column: 57, scope: !2182, atomGroup: 5, atomRank: 1)
!2191 = !DILocation(line: 1206, column: 67, scope: !2182)
!2192 = !DILocation(line: 1206, column: 56, scope: !2182)
!2193 = !DILocation(line: 1206, column: 13, scope: !2182)
!2194 = !DILocation(line: 1206, column: 13, scope: !2182, atomGroup: 6, atomRank: 2)
!2195 = !DILocation(line: 1205, column: 57, scope: !2182, atomGroup: 6, atomRank: 1)
!2196 = !DILocation(line: 1208, column: 16, scope: !2169, atomGroup: 8, atomRank: 2)
!2197 = !DILocation(line: 1210, column: 9, scope: !2169)
!2198 = !DILocation(line: 1211, column: 9, scope: !2169)
!2199 = !DILocation(line: 1212, column: 9, scope: !2169)
!2200 = !DILocation(line: 1213, column: 9, scope: !2169)
!2201 = !DILocation(line: 1214, column: 61, scope: !2169)
!2202 = !DILocation(line: 1214, column: 49, scope: !2169)
!2203 = !DILocation(line: 1214, column: 45, scope: !2169)
!2204 = !DILocation(line: 1214, column: 9, scope: !2169)
!2205 = !DILocation(line: 1215, column: 9, scope: !2169)
!2206 = !DILocation(line: 1216, column: 67, scope: !2169)
!2207 = !DILocation(line: 1216, column: 55, scope: !2169)
!2208 = !DILocation(line: 1216, column: 51, scope: !2169)
!2209 = !DILocation(line: 1216, column: 9, scope: !2169)
!2210 = !DILocation(line: 1217, column: 9, scope: !2169, atomGroup: 9, atomRank: 1)
!2211 = !DILocation(line: 0, scope: !2212)
!2212 = distinct !DILexicalBlock(scope: !2169, file: !23, line: 1217, column: 24)
!2213 = !DILocation(line: 1228, column: 9, scope: !2169)
!2214 = !DILocation(line: 1229, column: 9, scope: !2169)
!2215 = !DILocation(line: 1230, column: 9, scope: !2169)
!2216 = !DILocation(line: 1231, column: 5, scope: !2170)
!2217 = !DILocation(line: 1232, column: 1, scope: !2159, atomGroup: 13, atomRank: 1)
!2218 = distinct !DISubprogram(name: "HudCombo_ResetParts", scope: !23, file: !23, line: 875, type: !2104, scopeLine: 875, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2219, keyInstructions: true)
!2219 = !{!2220}
!2220 = !DILocalVariable(name: "r", scope: !2218, file: !23, line: 876, type: !8)
!2221 = !DILocation(line: 0, scope: !2218)
!2222 = !DILocalVariable(name: "m", arg: 1, scope: !2223, file: !23, line: 866, type: !2226)
!2223 = distinct !DISubprogram(name: "HudCombo_SlotOff", scope: !23, file: !23, line: 866, type: !2224, scopeLine: 866, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2227, keyInstructions: true)
!2224 = !DISubroutineType(types: !2225)
!2225 = !{null, !2226}
!2226 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!2227 = !{!2222}
!2228 = !DILocation(line: 0, scope: !2223, inlinedAt: !2229)
!2229 = distinct !DILocation(line: 878, column: 9, scope: !2230)
!2230 = distinct !DILexicalBlock(scope: !2231, file: !23, line: 877, column: 29)
!2231 = distinct !DILexicalBlock(scope: !2218, file: !23, line: 877, column: 5)
!2232 = !DILocation(line: 867, column: 5, scope: !2223, inlinedAt: !2229)
!2233 = !DILocation(line: 868, column: 17, scope: !2223, inlinedAt: !2229, atomGroup: 1, atomRank: 1)
!2234 = !DILocation(line: 869, column: 18, scope: !2223, inlinedAt: !2229, atomGroup: 2, atomRank: 1)
!2235 = !DILocation(line: 870, column: 17, scope: !2223, inlinedAt: !2229, atomGroup: 3, atomRank: 1)
!2236 = !DILocation(line: 871, column: 17, scope: !2223, inlinedAt: !2229, atomGroup: 4, atomRank: 1)
!2237 = !DILocation(line: 872, column: 35, scope: !2223, inlinedAt: !2229, atomGroup: 6, atomRank: 1)
!2238 = !DILocation(line: 872, column: 19, scope: !2223, inlinedAt: !2229, atomGroup: 5, atomRank: 1)
!2239 = !DILocation(line: 868, column: 17, scope: !2223, inlinedAt: !2229, atomGroup: 215, atomRank: 1)
!2240 = !DILocation(line: 869, column: 18, scope: !2223, inlinedAt: !2229, atomGroup: 216, atomRank: 1)
!2241 = !DILocation(line: 870, column: 17, scope: !2223, inlinedAt: !2229, atomGroup: 217, atomRank: 1)
!2242 = !DILocation(line: 871, column: 17, scope: !2223, inlinedAt: !2229, atomGroup: 218, atomRank: 1)
!2243 = !DILocation(line: 872, column: 35, scope: !2223, inlinedAt: !2229, atomGroup: 219, atomRank: 1)
!2244 = !DILocation(line: 872, column: 19, scope: !2223, inlinedAt: !2229, atomGroup: 220, atomRank: 1)
!2245 = !DILocation(line: 868, column: 17, scope: !2223, inlinedAt: !2229, atomGroup: 224, atomRank: 1)
!2246 = !DILocation(line: 869, column: 18, scope: !2223, inlinedAt: !2229, atomGroup: 225, atomRank: 1)
!2247 = !DILocation(line: 870, column: 17, scope: !2223, inlinedAt: !2229, atomGroup: 226, atomRank: 1)
!2248 = !DILocation(line: 871, column: 17, scope: !2223, inlinedAt: !2229, atomGroup: 227, atomRank: 1)
!2249 = !DILocation(line: 872, column: 35, scope: !2223, inlinedAt: !2229, atomGroup: 228, atomRank: 1)
!2250 = !DILocation(line: 872, column: 19, scope: !2223, inlinedAt: !2229, atomGroup: 229, atomRank: 1)
!2251 = !DILocation(line: 868, column: 17, scope: !2223, inlinedAt: !2229, atomGroup: 233, atomRank: 1)
!2252 = !DILocation(line: 869, column: 18, scope: !2223, inlinedAt: !2229, atomGroup: 234, atomRank: 1)
!2253 = !DILocation(line: 870, column: 17, scope: !2223, inlinedAt: !2229, atomGroup: 235, atomRank: 1)
!2254 = !DILocation(line: 871, column: 17, scope: !2223, inlinedAt: !2229, atomGroup: 236, atomRank: 1)
!2255 = !DILocation(line: 872, column: 35, scope: !2223, inlinedAt: !2229, atomGroup: 237, atomRank: 1)
!2256 = !DILocation(line: 872, column: 19, scope: !2223, inlinedAt: !2229, atomGroup: 238, atomRank: 1)
!2257 = !DILocation(line: 880, column: 1, scope: !2218, atomGroup: 6, atomRank: 1)
!2258 = distinct !DISubprogram(name: "HudCombo_DrawParts", scope: !23, file: !23, line: 883, type: !207, scopeLine: 883, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2259, keyInstructions: true)
!2259 = !{!2260, !2261, !2262, !2263, !2264, !2265, !2266, !2268, !2272, !2273, !2274}
!2260 = !DILocalVariable(name: "root", arg: 1, scope: !2258, file: !23, line: 883, type: !209)
!2261 = !DILocalVariable(name: "k", scope: !2258, file: !23, line: 896, type: !8)
!2262 = !DILocalVariable(name: "was", scope: !2258, file: !23, line: 897, type: !8)
!2263 = !DILocalVariable(name: "n", scope: !2258, file: !23, line: 897, type: !8)
!2264 = !DILocalVariable(name: "quad", scope: !2258, file: !23, line: 897, type: !8)
!2265 = !DILocalVariable(name: "r", scope: !2258, file: !23, line: 897, type: !8)
!2266 = !DILocalVariable(name: "mtx", scope: !2258, file: !23, line: 898, type: !2267)
!2267 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudCMtx", scope: !2258, file: !23, line: 884, baseType: !1628)
!2268 = !DILocalVariable(name: "m", scope: !2269, file: !23, line: 901, type: !2271)
!2269 = distinct !DILexicalBlock(scope: !2270, file: !23, line: 900, column: 29)
!2270 = distinct !DILexicalBlock(scope: !2258, file: !23, line: 900, column: 5)
!2271 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 32)
!2272 = !DILocalVariable(name: "who", scope: !2269, file: !23, line: 902, type: !8)
!2273 = !DILocalVariable(name: "right", scope: !2269, file: !23, line: 902, type: !8)
!2274 = !DILocalVariable(name: "pos", scope: !2269, file: !23, line: 903, type: !2111)
!2275 = distinct !DIAssignID()
!2276 = !DILocation(line: 0, scope: !2258)
!2277 = !DILocation(line: 896, column: 20, scope: !2258)
!2278 = !DILocation(line: 896, column: 36, scope: !2258)
!2279 = !DILocation(line: 896, column: 13, scope: !2258, atomGroup: 1, atomRank: 2)
!2280 = !DILocation(line: 897, column: 15, scope: !2258)
!2281 = !DILocation(line: 897, column: 26, scope: !2258)
!2282 = !DILocation(line: 897, column: 26, scope: !2258, atomGroup: 2, atomRank: 2)
!2283 = !DILocation(line: 897, column: 36, scope: !2258, atomGroup: 3, atomRank: 2)
!2284 = !DILocation(line: 897, column: 64, scope: !2258, atomGroup: 4, atomRank: 2)
!2285 = !DILocation(line: 898, column: 5, scope: !2258)
!2286 = !DILocation(line: 900, column: 19, scope: !2270, atomGroup: 256, atomRank: 1)
!2287 = !DILocation(line: 900, column: 5, scope: !2258, atomGroup: 257, atomRank: 1)
!2288 = !DILocation(line: 900, column: 19, scope: !2270, atomGroup: 6, atomRank: 1)
!2289 = !DILocation(line: 901, column: 44, scope: !2269, atomGroup: 8, atomRank: 3)
!2290 = !DILocation(line: 901, column: 43, scope: !2269, atomGroup: 8, atomRank: 2)
!2291 = !DILocation(line: 0, scope: !2269)
!2292 = !DILocation(line: 902, column: 19, scope: !2269, atomGroup: 9, atomRank: 2)
!2293 = !DILocation(line: 902, column: 53, scope: !2269, atomGroup: 10, atomRank: 2)
!2294 = !DILocation(line: 905, column: 16, scope: !2295)
!2295 = distinct !DILexicalBlock(scope: !2269, file: !23, line: 905, column: 13)
!2296 = !DILocation(line: 905, column: 27, scope: !2295)
!2297 = !DILocation(line: 905, column: 20, scope: !2295, atomGroup: 11, atomRank: 2)
!2298 = !DILocation(line: 905, column: 20, scope: !2295, atomGroup: 11, atomRank: 1)
!2299 = !DILocation(line: 0, scope: !2223, inlinedAt: !2300)
!2300 = distinct !DILocation(line: 906, column: 13, scope: !2301)
!2301 = distinct !DILexicalBlock(scope: !2295, file: !23, line: 905, column: 32)
!2302 = !DILocation(line: 867, column: 5, scope: !2223, inlinedAt: !2300)
!2303 = !DILocation(line: 868, column: 17, scope: !2223, inlinedAt: !2300, atomGroup: 1, atomRank: 1)
!2304 = !DILocation(line: 869, column: 8, scope: !2223, inlinedAt: !2300)
!2305 = !DILocation(line: 869, column: 18, scope: !2223, inlinedAt: !2300, atomGroup: 2, atomRank: 1)
!2306 = !DILocation(line: 870, column: 8, scope: !2223, inlinedAt: !2300)
!2307 = !DILocation(line: 870, column: 17, scope: !2223, inlinedAt: !2300, atomGroup: 3, atomRank: 1)
!2308 = !DILocation(line: 871, column: 8, scope: !2223, inlinedAt: !2300)
!2309 = !DILocation(line: 871, column: 17, scope: !2223, inlinedAt: !2300, atomGroup: 4, atomRank: 1)
!2310 = !DILocation(line: 872, column: 24, scope: !2223, inlinedAt: !2300)
!2311 = !DILocation(line: 872, column: 21, scope: !2223, inlinedAt: !2300)
!2312 = !DILocation(line: 872, column: 35, scope: !2223, inlinedAt: !2300, atomGroup: 6, atomRank: 1)
!2313 = !DILocation(line: 872, column: 19, scope: !2223, inlinedAt: !2300, atomGroup: 5, atomRank: 1)
!2314 = !DILocation(line: 907, column: 20, scope: !2301, atomGroup: 12, atomRank: 1)
!2315 = !DILocation(line: 908, column: 9, scope: !2301)
!2316 = !DILocation(line: 909, column: 9, scope: !2269)
!2317 = !DILocation(line: 910, column: 9, scope: !2269)
!2318 = !DILocation(line: 911, column: 9, scope: !2269)
!2319 = !DILocation(line: 912, column: 9, scope: !2269)
!2320 = !DILocation(line: 913, column: 19, scope: !2269, atomGroup: 13, atomRank: 1)
!2321 = distinct !DIAssignID()
!2322 = !DILocation(line: 914, column: 19, scope: !2269, atomGroup: 14, atomRank: 1)
!2323 = distinct !DIAssignID()
!2324 = !DILocation(line: 915, column: 21, scope: !2269)
!2325 = !DILocation(line: 915, column: 21, scope: !2269, atomGroup: 15, atomRank: 2)
!2326 = !DILocation(line: 915, column: 19, scope: !2269, atomGroup: 15, atomRank: 1)
!2327 = distinct !DIAssignID()
!2328 = !DILocation(line: 916, column: 26, scope: !2269, atomGroup: 17, atomRank: 1)
!2329 = !DILocation(line: 916, column: 21, scope: !2269, atomGroup: 16, atomRank: 2)
!2330 = !DILocation(line: 916, column: 19, scope: !2269, atomGroup: 16, atomRank: 1)
!2331 = distinct !DIAssignID()
!2332 = !DILocation(line: 917, column: 9, scope: !2269)
!2333 = !DILocation(line: 0, scope: !1676, inlinedAt: !2334)
!2334 = distinct !DILocation(line: 918, column: 9, scope: !2269)
!2335 = !DILocation(line: 684, column: 5, scope: !1676, inlinedAt: !2334)
!2336 = !DILocation(line: 684, column: 16, scope: !1676, inlinedAt: !2334)
!2337 = !DILocation(line: 684, column: 21, scope: !1676, inlinedAt: !2334, atomGroup: 1, atomRank: 1)
!2338 = !DILocation(line: 686, column: 29, scope: !1676, inlinedAt: !2334)
!2339 = !DILocation(line: 686, column: 19, scope: !1676, inlinedAt: !2334)
!2340 = !DILocation(line: 686, column: 5, scope: !1676, inlinedAt: !2334)
!2341 = !DILocation(line: 919, column: 13, scope: !2342, atomGroup: 18, atomRank: 1)
!2342 = distinct !DILexicalBlock(scope: !2269, file: !23, line: 919, column: 13)
!2343 = !DILocation(line: 920, column: 13, scope: !2344)
!2344 = distinct !DILexicalBlock(scope: !2342, file: !23, line: 919, column: 20)
!2345 = !DILocation(line: 921, column: 13, scope: !2344)
!2346 = !DILocation(line: 922, column: 9, scope: !2344)
!2347 = !DILocation(line: 923, column: 9, scope: !2269)
!2348 = !DILocation(line: 924, column: 27, scope: !2269, atomGroup: 19, atomRank: 1)
!2349 = !DILocation(line: 925, column: 9, scope: !2269)
!2350 = !DILocation(line: 926, column: 27, scope: !2269, atomGroup: 20, atomRank: 1)
!2351 = !DILocation(line: 927, column: 9, scope: !2269)
!2352 = !DILocation(line: 928, column: 15, scope: !2269)
!2353 = !DILocation(line: 928, column: 26, scope: !2269)
!2354 = !DILocation(line: 929, column: 13, scope: !2355)
!2355 = distinct !DILexicalBlock(scope: !2269, file: !23, line: 929, column: 13)
!2356 = !DILocation(line: 929, column: 20, scope: !2355, atomGroup: 22, atomRank: 2)
!2357 = !DILocation(line: 929, column: 25, scope: !2355, atomGroup: 22, atomRank: 1)
!2358 = !DILocation(line: 929, column: 28, scope: !2355)
!2359 = !DILocation(line: 929, column: 35, scope: !2355, atomGroup: 23, atomRank: 2)
!2360 = !DILocation(line: 929, column: 25, scope: !2355, atomGroup: 23, atomRank: 1)
!2361 = !DILocation(line: 930, column: 27, scope: !2362)
!2362 = distinct !DILexicalBlock(scope: !2355, file: !23, line: 929, column: 41)
!2363 = !DILocation(line: 930, column: 13, scope: !2362)
!2364 = !DILocation(line: 931, column: 17, scope: !2365)
!2365 = distinct !DILexicalBlock(scope: !2362, file: !23, line: 931, column: 17)
!2366 = !DILocation(line: 931, column: 17, scope: !2365, atomGroup: 24, atomRank: 2)
!2367 = !DILocation(line: 931, column: 17, scope: !2365, atomGroup: 24, atomRank: 1)
!2368 = !DILocation(line: 932, column: 34, scope: !2369)
!2369 = distinct !DILexicalBlock(scope: !2365, file: !23, line: 931, column: 39)
!2370 = !DILocation(line: 932, column: 42, scope: !2369)
!2371 = !DILocation(line: 932, column: 72, scope: !2369)
!2372 = !DILocation(line: 932, column: 83, scope: !2369)
!2373 = !DILocation(line: 932, column: 17, scope: !2369)
!2374 = !DILocation(line: 933, column: 13, scope: !2369)
!2375 = !DILocation(line: 935, column: 9, scope: !2269)
!2376 = !DILocation(line: 936, column: 9, scope: !2269)
!2377 = !DILocation(line: 900, column: 25, scope: !2270, atomGroup: 25, atomRank: 2)
!2378 = !DILocation(line: 900, column: 5, scope: !2258, atomGroup: 7, atomRank: 1)
!2379 = distinct !{!2379, !2380, !2381}
!2380 = !DILocation(line: 900, column: 5, scope: !2258)
!2381 = !DILocation(line: 937, column: 5, scope: !2258)
!2382 = !DILocation(line: 938, column: 5, scope: !2258)
!2383 = !DILocation(line: 938, column: 16, scope: !2258)
!2384 = !DILocation(line: 938, column: 21, scope: !2258, atomGroup: 27, atomRank: 1)
!2385 = !DILocation(line: 939, column: 1, scope: !2258)
!2386 = !DILocation(line: 939, column: 1, scope: !2258, atomGroup: 28, atomRank: 1)
!2387 = !DISubprogram(name: "Port_HudPartCount", scope: !23, file: !23, line: 892, type: !2388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2388 = !DISubroutineType(types: !2389)
!2389 = !{!8}
!2390 = !DISubprogram(name: "Port_QuadMode", scope: !23, file: !23, line: 894, type: !2388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2391 = !DISubprogram(name: "Port_HudPartFighter", scope: !23, file: !23, line: 893, type: !2392, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2392 = !DISubroutineType(types: !2393)
!2393 = !{!8, !8}
!2394 = distinct !DISubprogram(name: "HudCombo_SlotSwap", scope: !23, file: !23, line: 855, type: !2395, scopeLine: 855, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2397, keyInstructions: true)
!2395 = !DISubroutineType(types: !2396)
!2396 = !{null, !2226, !8}
!2397 = !{!2398, !2399, !2400}
!2398 = !DILocalVariable(name: "m", arg: 1, scope: !2394, file: !23, line: 855, type: !2226)
!2399 = !DILocalVariable(name: "k", arg: 2, scope: !2394, file: !23, line: 855, type: !8)
!2400 = !DILocalVariable(name: "w", scope: !2394, file: !23, line: 856, type: !79)
!2401 = distinct !DIAssignID()
!2402 = distinct !DIAssignID()
!2403 = distinct !DIAssignID()
!2404 = distinct !DIAssignID()
!2405 = distinct !DIAssignID()
!2406 = distinct !DIAssignID()
!2407 = distinct !DIAssignID()
!2408 = distinct !DIAssignID()
!2409 = distinct !DIAssignID()
!2410 = distinct !DIAssignID()
!2411 = distinct !DIAssignID()
!2412 = distinct !DIAssignID()
!2413 = distinct !DIAssignID()
!2414 = distinct !DIAssignID()
!2415 = distinct !DIAssignID()
!2416 = distinct !DIAssignID()
!2417 = distinct !DIAssignID()
!2418 = distinct !DIAssignID()
!2419 = distinct !DIAssignID()
!2420 = distinct !DIAssignID()
!2421 = !DILocation(line: 0, scope: !2394)
!2422 = !DILocation(line: 856, column: 35, scope: !2394, atomGroup: 1, atomRank: 2)
!2423 = !DILocation(line: 858, column: 42, scope: !2394)
!2424 = !DILocation(line: 858, column: 39, scope: !2394)
!2425 = !DILocalVariable(name: "t", scope: !2426, file: !23, line: 846, type: !2437)
!2426 = distinct !DISubprogram(name: "HudCombo_SwapBytes", scope: !23, file: !23, line: 845, type: !2427, scopeLine: 845, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2429, keyInstructions: true)
!2427 = !DISubroutineType(types: !2428)
!2428 = !{null, !419, !419, !12}
!2429 = !{!2430, !2431, !2432, !2425, !2433, !2434}
!2430 = !DILocalVariable(name: "a", arg: 1, scope: !2426, file: !23, line: 845, type: !419)
!2431 = !DILocalVariable(name: "b", arg: 2, scope: !2426, file: !23, line: 845, type: !419)
!2432 = !DILocalVariable(name: "size", arg: 3, scope: !2426, file: !23, line: 845, type: !12)
!2433 = !DILocalVariable(name: "n", scope: !2426, file: !23, line: 847, type: !12)
!2434 = !DILocalVariable(name: "c", scope: !2435, file: !23, line: 849, type: !12)
!2435 = distinct !DILexicalBlock(scope: !2436, file: !23, line: 848, column: 43)
!2436 = distinct !DILexicalBlock(scope: !2426, file: !23, line: 848, column: 5)
!2437 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 512, elements: !2438)
!2438 = !{!2439}
!2439 = !DISubrange(count: 64)
!2440 = !DILocation(line: 0, scope: !2426, inlinedAt: !2441)
!2441 = distinct !DILocation(line: 858, column: 5, scope: !2394)
!2442 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2441)
!2443 = !DILocation(line: 0, scope: !2435, inlinedAt: !2441)
!2444 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2441)
!2445 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2441)
!2446 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2441)
!2447 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2441)
!2448 = !DILocation(line: 858, column: 100, scope: !2394)
!2449 = !DILocation(line: 858, column: 114, scope: !2394)
!2450 = !DILocation(line: 858, column: 111, scope: !2394)
!2451 = !DILocation(line: 0, scope: !2426, inlinedAt: !2452)
!2452 = distinct !DILocation(line: 858, column: 77, scope: !2394)
!2453 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2452)
!2454 = !DILocation(line: 0, scope: !2435, inlinedAt: !2452)
!2455 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2452)
!2456 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2452)
!2457 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2452)
!2458 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2452)
!2459 = !DILocation(line: 858, column: 172, scope: !2394)
!2460 = !DILocation(line: 858, column: 186, scope: !2394)
!2461 = !DILocation(line: 858, column: 183, scope: !2394)
!2462 = !DILocation(line: 0, scope: !2426, inlinedAt: !2463)
!2463 = distinct !DILocation(line: 858, column: 149, scope: !2394)
!2464 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2463)
!2465 = !DILocation(line: 0, scope: !2435, inlinedAt: !2463)
!2466 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2463)
!2467 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2463)
!2468 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2463)
!2469 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2463)
!2470 = !DILocation(line: 858, column: 244, scope: !2394)
!2471 = !DILocation(line: 858, column: 259, scope: !2394)
!2472 = !DILocation(line: 858, column: 256, scope: !2394)
!2473 = !DILocation(line: 0, scope: !2426, inlinedAt: !2474)
!2474 = distinct !DILocation(line: 858, column: 221, scope: !2394)
!2475 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2474)
!2476 = !DILocation(line: 0, scope: !2435, inlinedAt: !2474)
!2477 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2474)
!2478 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2474)
!2479 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2474)
!2480 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2474)
!2481 = !DILocation(line: 858, column: 319, scope: !2394)
!2482 = !DILocation(line: 858, column: 328, scope: !2394)
!2483 = !DILocation(line: 858, column: 325, scope: !2394)
!2484 = !DILocation(line: 0, scope: !2426, inlinedAt: !2485)
!2485 = distinct !DILocation(line: 858, column: 296, scope: !2394)
!2486 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2485)
!2487 = !DILocation(line: 0, scope: !2435, inlinedAt: !2485)
!2488 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2485)
!2489 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2485)
!2490 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2485)
!2491 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2485)
!2492 = !DILocation(line: 858, column: 376, scope: !2394)
!2493 = !DILocation(line: 858, column: 388, scope: !2394)
!2494 = !DILocation(line: 858, column: 385, scope: !2394)
!2495 = !DILocation(line: 0, scope: !2426, inlinedAt: !2496)
!2496 = distinct !DILocation(line: 858, column: 353, scope: !2394)
!2497 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2496)
!2498 = !DILocation(line: 0, scope: !2435, inlinedAt: !2496)
!2499 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2496)
!2500 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2496)
!2501 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2496)
!2502 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2496)
!2503 = !DILocation(line: 858, column: 442, scope: !2394)
!2504 = !DILocation(line: 858, column: 458, scope: !2394)
!2505 = !DILocation(line: 858, column: 455, scope: !2394)
!2506 = !DILocation(line: 0, scope: !2426, inlinedAt: !2507)
!2507 = distinct !DILocation(line: 858, column: 419, scope: !2394)
!2508 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2507)
!2509 = !DILocation(line: 0, scope: !2435, inlinedAt: !2507)
!2510 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2507)
!2511 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2507)
!2512 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2507)
!2513 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2507)
!2514 = !DILocation(line: 858, column: 520, scope: !2394)
!2515 = !DILocation(line: 858, column: 530, scope: !2394)
!2516 = !DILocation(line: 858, column: 527, scope: !2394)
!2517 = !DILocation(line: 0, scope: !2426, inlinedAt: !2518)
!2518 = distinct !DILocation(line: 858, column: 497, scope: !2394)
!2519 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2518)
!2520 = !DILocation(line: 0, scope: !2435, inlinedAt: !2518)
!2521 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2518)
!2522 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2518)
!2523 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2518)
!2524 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2518)
!2525 = !DILocation(line: 859, column: 28, scope: !2394)
!2526 = !DILocation(line: 859, column: 41, scope: !2394)
!2527 = !DILocation(line: 859, column: 38, scope: !2394)
!2528 = !DILocation(line: 0, scope: !2426, inlinedAt: !2529)
!2529 = distinct !DILocation(line: 859, column: 5, scope: !2394)
!2530 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2529)
!2531 = !DILocation(line: 0, scope: !2435, inlinedAt: !2529)
!2532 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2529)
!2533 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2529)
!2534 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2529)
!2535 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2529)
!2536 = !DILocation(line: 859, column: 97, scope: !2394)
!2537 = !DILocation(line: 859, column: 111, scope: !2394)
!2538 = !DILocation(line: 859, column: 108, scope: !2394)
!2539 = !DILocation(line: 0, scope: !2426, inlinedAt: !2540)
!2540 = distinct !DILocation(line: 859, column: 74, scope: !2394)
!2541 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2540)
!2542 = !DILocation(line: 0, scope: !2435, inlinedAt: !2540)
!2543 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2540)
!2544 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2540)
!2545 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2540)
!2546 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2540)
!2547 = !DILocation(line: 859, column: 169, scope: !2394)
!2548 = !DILocation(line: 859, column: 179, scope: !2394)
!2549 = !DILocation(line: 859, column: 176, scope: !2394)
!2550 = !DILocation(line: 0, scope: !2426, inlinedAt: !2551)
!2551 = distinct !DILocation(line: 859, column: 146, scope: !2394)
!2552 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2551)
!2553 = !DILocation(line: 0, scope: !2435, inlinedAt: !2551)
!2554 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2551)
!2555 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2551)
!2556 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2551)
!2557 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2551)
!2558 = !DILocation(line: 859, column: 229, scope: !2394)
!2559 = !DILocation(line: 859, column: 242, scope: !2394)
!2560 = !DILocation(line: 859, column: 239, scope: !2394)
!2561 = !DILocation(line: 0, scope: !2426, inlinedAt: !2562)
!2562 = distinct !DILocation(line: 859, column: 206, scope: !2394)
!2563 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2562)
!2564 = !DILocation(line: 0, scope: !2435, inlinedAt: !2562)
!2565 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2562)
!2566 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2562)
!2567 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2562)
!2568 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2562)
!2569 = !DILocation(line: 859, column: 298, scope: !2394)
!2570 = !DILocation(line: 859, column: 312, scope: !2394)
!2571 = !DILocation(line: 859, column: 309, scope: !2394)
!2572 = !DILocation(line: 0, scope: !2426, inlinedAt: !2573)
!2573 = distinct !DILocation(line: 859, column: 275, scope: !2394)
!2574 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2573)
!2575 = !DILocation(line: 0, scope: !2435, inlinedAt: !2573)
!2576 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2573)
!2577 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2573)
!2578 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2573)
!2579 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2573)
!2580 = !DILocation(line: 859, column: 370, scope: !2394)
!2581 = !DILocation(line: 859, column: 383, scope: !2394)
!2582 = !DILocation(line: 859, column: 380, scope: !2394)
!2583 = !DILocation(line: 0, scope: !2426, inlinedAt: !2584)
!2584 = distinct !DILocation(line: 859, column: 347, scope: !2394)
!2585 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2584)
!2586 = !DILocation(line: 0, scope: !2435, inlinedAt: !2584)
!2587 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2584)
!2588 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2584)
!2589 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2584)
!2590 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2584)
!2591 = !DILocation(line: 859, column: 439, scope: !2394)
!2592 = !DILocation(line: 859, column: 452, scope: !2394)
!2593 = !DILocation(line: 859, column: 449, scope: !2394)
!2594 = !DILocation(line: 0, scope: !2426, inlinedAt: !2595)
!2595 = distinct !DILocation(line: 859, column: 416, scope: !2394)
!2596 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2595)
!2597 = !DILocation(line: 0, scope: !2435, inlinedAt: !2595)
!2598 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2595)
!2599 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2595)
!2600 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2595)
!2601 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2595)
!2602 = !DILocation(line: 859, column: 508, scope: !2394)
!2603 = !DILocation(line: 859, column: 523, scope: !2394)
!2604 = !DILocation(line: 859, column: 520, scope: !2394)
!2605 = !DILocation(line: 0, scope: !2426, inlinedAt: !2606)
!2606 = distinct !DILocation(line: 859, column: 485, scope: !2394)
!2607 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2606)
!2608 = !DILocation(line: 0, scope: !2435, inlinedAt: !2606)
!2609 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2606)
!2610 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2606)
!2611 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2606)
!2612 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2606)
!2613 = !DILocation(line: 860, column: 28, scope: !2394)
!2614 = !DILocation(line: 860, column: 43, scope: !2394)
!2615 = !DILocation(line: 860, column: 40, scope: !2394)
!2616 = !DILocation(line: 0, scope: !2426, inlinedAt: !2617)
!2617 = distinct !DILocation(line: 860, column: 5, scope: !2394)
!2618 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2617)
!2619 = !DILocation(line: 0, scope: !2435, inlinedAt: !2617)
!2620 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2617)
!2621 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2617)
!2622 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2617)
!2623 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2617)
!2624 = !DILocation(line: 860, column: 103, scope: !2394)
!2625 = !DILocation(line: 860, column: 116, scope: !2394)
!2626 = !DILocation(line: 860, column: 113, scope: !2394)
!2627 = !DILocation(line: 0, scope: !2426, inlinedAt: !2628)
!2628 = distinct !DILocation(line: 860, column: 80, scope: !2394)
!2629 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2628)
!2630 = !DILocation(line: 0, scope: !2435, inlinedAt: !2628)
!2631 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2628)
!2632 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2628)
!2633 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2628)
!2634 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2628)
!2635 = !DILocation(line: 860, column: 172, scope: !2394)
!2636 = !DILocation(line: 860, column: 187, scope: !2394)
!2637 = !DILocation(line: 860, column: 184, scope: !2394)
!2638 = !DILocation(line: 0, scope: !2426, inlinedAt: !2639)
!2639 = distinct !DILocation(line: 860, column: 149, scope: !2394)
!2640 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2639)
!2641 = !DILocation(line: 0, scope: !2435, inlinedAt: !2639)
!2642 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2639)
!2643 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2639)
!2644 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2639)
!2645 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2639)
!2646 = !DILocation(line: 861, column: 27, scope: !2394)
!2647 = !DILocation(line: 861, column: 42, scope: !2394)
!2648 = !DILocation(line: 0, scope: !2426, inlinedAt: !2649)
!2649 = distinct !DILocation(line: 861, column: 5, scope: !2394)
!2650 = !DILocation(line: 846, column: 5, scope: !2426, inlinedAt: !2649)
!2651 = !DILocation(line: 0, scope: !2435, inlinedAt: !2649)
!2652 = !DILocation(line: 850, column: 9, scope: !2435, inlinedAt: !2649)
!2653 = !DILocation(line: 851, column: 9, scope: !2435, inlinedAt: !2649)
!2654 = !DILocation(line: 852, column: 9, scope: !2435, inlinedAt: !2649)
!2655 = !DILocation(line: 850, column: 43, scope: !2435, inlinedAt: !2649)
!2656 = !DILocation(line: 851, column: 69, scope: !2435, inlinedAt: !2649)
!2657 = !DILocation(line: 854, column: 1, scope: !2426, inlinedAt: !2649)
!2658 = !DILocation(line: 863, column: 1, scope: !2394, atomGroup: 2, atomRank: 1)
!2659 = !DISubprogram(name: "Port_HudComboFeed", scope: !23, file: !23, line: 895, type: !1691, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2660 = !DISubprogram(name: "Vu0Cur_Push", scope: !23, file: !23, line: 886, type: !2104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2661 = !DISubprogram(name: "Mtx_StoreIdentity", scope: !23, file: !23, line: 885, type: !2662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2662 = !DISubroutineType(types: !2663)
!2663 = !{null, !2664}
!2664 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1675, size: 64)
!2665 = !DISubprogram(name: "Vu0Cur_MulMtx", scope: !23, file: !23, line: 888, type: !2662, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2666 = !DISubprogram(name: "Port_GsMarkerForce", scope: !23, file: !23, line: 891, type: !2667, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2667 = !DISubroutineType(types: !2668)
!2668 = !{null, !9}
!2669 = !DISubprogram(name: "HudNode_Update", scope: !23, file: !23, line: 889, type: !207, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2670 = !DISubprogram(name: "HudNode_Draw", scope: !23, file: !23, line: 890, type: !1277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2671 = !DISubprogram(name: "Vu0Cur_Pop", scope: !23, file: !23, line: 887, type: !2104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2672 = distinct !DISubprogram(name: "HudCombo_Init", scope: !23, file: !23, line: 943, type: !2673, scopeLine: 943, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2676, keyInstructions: true)
!2673 = !DISubroutineType(types: !2674)
!2674 = !{null, !2675, !565}
!2675 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !149, size: 64)
!2676 = !{!2677, !2678, !2679, !2680, !2681}
!2677 = !DILocalVariable(name: "out", arg: 1, scope: !2672, file: !23, line: 943, type: !2675)
!2678 = !DILocalVariable(name: "res", arg: 2, scope: !2672, file: !23, line: 943, type: !565)
!2679 = !DILocalVariable(name: "i", scope: !2672, file: !23, line: 944, type: !8)
!2680 = !DILocalVariable(name: "spr", scope: !2672, file: !23, line: 945, type: !119)
!2681 = !DILocalVariable(name: "node", scope: !2672, file: !23, line: 946, type: !149)
!2682 = !DILocation(line: 0, scope: !2672)
!2683 = !DILocation(line: 948, column: 17, scope: !2672, atomGroup: 1, atomRank: 3)
!2684 = !DILocation(line: 948, column: 17, scope: !2672, atomGroup: 1, atomRank: 2)
!2685 = !DILocation(line: 948, column: 15, scope: !2672, atomGroup: 1, atomRank: 1)
!2686 = !DILocation(line: 949, column: 5, scope: !2672)
!2687 = !DILocation(line: 950, column: 26, scope: !2672, atomGroup: 2, atomRank: 3)
!2688 = !DILocation(line: 950, column: 26, scope: !2672, atomGroup: 2, atomRank: 2)
!2689 = !DILocation(line: 950, column: 5, scope: !2672)
!2690 = !DILocation(line: 950, column: 16, scope: !2672)
!2691 = !DILocation(line: 950, column: 24, scope: !2672, atomGroup: 2, atomRank: 1)
!2692 = !DILocation(line: 951, column: 12, scope: !2672)
!2693 = !DILocation(line: 951, column: 23, scope: !2672)
!2694 = !DILocation(line: 951, column: 5, scope: !2672)
!2695 = !DILocation(line: 952, column: 24, scope: !2672, atomGroup: 3, atomRank: 3)
!2696 = !DILocation(line: 952, column: 24, scope: !2672, atomGroup: 3, atomRank: 2)
!2697 = !DILocation(line: 952, column: 5, scope: !2672)
!2698 = !DILocation(line: 952, column: 16, scope: !2672)
!2699 = !DILocation(line: 952, column: 22, scope: !2672, atomGroup: 3, atomRank: 1)
!2700 = !DILocation(line: 953, column: 12, scope: !2672)
!2701 = !DILocation(line: 953, column: 23, scope: !2672)
!2702 = !DILocation(line: 953, column: 5, scope: !2672)
!2703 = !DILocation(line: 955, column: 9, scope: !2704)
!2704 = distinct !DILexicalBlock(scope: !2705, file: !23, line: 954, column: 29)
!2705 = distinct !DILexicalBlock(scope: !2672, file: !23, line: 954, column: 5)
!2706 = !DILocation(line: 955, column: 20, scope: !2704)
!2707 = !DILocation(line: 955, column: 27, scope: !2704, atomGroup: 7, atomRank: 1)
!2708 = !DILocation(line: 956, column: 9, scope: !2704)
!2709 = !DILocation(line: 956, column: 20, scope: !2704)
!2710 = !DILocation(line: 956, column: 32, scope: !2704, atomGroup: 8, atomRank: 1)
!2711 = !DILocation(line: 957, column: 9, scope: !2704)
!2712 = !DILocation(line: 957, column: 20, scope: !2704)
!2713 = !DILocation(line: 957, column: 33, scope: !2704, atomGroup: 9, atomRank: 1)
!2714 = !DILocation(line: 958, column: 9, scope: !2704)
!2715 = !DILocation(line: 958, column: 20, scope: !2704)
!2716 = !DILocation(line: 958, column: 32, scope: !2704, atomGroup: 10, atomRank: 1)
!2717 = !DILocation(line: 959, column: 9, scope: !2704)
!2718 = !DILocation(line: 959, column: 20, scope: !2704)
!2719 = !DILocation(line: 959, column: 32, scope: !2704, atomGroup: 11, atomRank: 1)
!2720 = !DILocation(line: 955, column: 27, scope: !2704, atomGroup: 266, atomRank: 1)
!2721 = !DILocation(line: 956, column: 32, scope: !2704, atomGroup: 267, atomRank: 1)
!2722 = !DILocation(line: 957, column: 33, scope: !2704, atomGroup: 268, atomRank: 1)
!2723 = !DILocation(line: 958, column: 32, scope: !2704, atomGroup: 269, atomRank: 1)
!2724 = !DILocation(line: 959, column: 32, scope: !2704, atomGroup: 270, atomRank: 1)
!2725 = !DILocation(line: 961, column: 22, scope: !2672, atomGroup: 14, atomRank: 2)
!2726 = !DILocation(line: 961, column: 5, scope: !2672)
!2727 = !DILocation(line: 961, column: 20, scope: !2672, atomGroup: 14, atomRank: 1)
!2728 = !DILocation(line: 963, column: 12, scope: !2672)
!2729 = !DILocation(line: 963, column: 23, scope: !2672)
!2730 = !DILocation(line: 964, column: 23, scope: !2672)
!2731 = !DILocation(line: 964, column: 5, scope: !2672)
!2732 = !DILocation(line: 965, column: 5, scope: !2672)
!2733 = !DILocation(line: 967, column: 12, scope: !2672)
!2734 = !DILocation(line: 967, column: 23, scope: !2672)
!2735 = !DILocation(line: 967, column: 12, scope: !2672, atomGroup: 16, atomRank: 2)
!2736 = !DILocation(line: 968, column: 25, scope: !2672)
!2737 = !DILocation(line: 968, column: 5, scope: !2672)
!2738 = !DILocation(line: 969, column: 5, scope: !2672)
!2739 = !DILocation(line: 970, column: 5, scope: !2672)
!2740 = !DILocation(line: 972, column: 12, scope: !2672)
!2741 = !DILocation(line: 972, column: 23, scope: !2672)
!2742 = !DILocation(line: 972, column: 12, scope: !2672, atomGroup: 17, atomRank: 2)
!2743 = !DILocation(line: 973, column: 23, scope: !2672)
!2744 = !DILocation(line: 973, column: 5, scope: !2672)
!2745 = !DILocation(line: 974, column: 5, scope: !2672)
!2746 = !DILocation(line: 975, column: 5, scope: !2672)
!2747 = !DILocation(line: 976, column: 5, scope: !2672)
!2748 = !DILocation(line: 978, column: 12, scope: !2672)
!2749 = !DILocation(line: 978, column: 23, scope: !2672)
!2750 = !DILocation(line: 978, column: 12, scope: !2672, atomGroup: 18, atomRank: 2)
!2751 = !DILocation(line: 979, column: 23, scope: !2672)
!2752 = !DILocation(line: 979, column: 5, scope: !2672)
!2753 = !DILocation(line: 980, column: 5, scope: !2672)
!2754 = !DILocation(line: 982, column: 12, scope: !2672)
!2755 = !DILocation(line: 982, column: 23, scope: !2672)
!2756 = !DILocation(line: 982, column: 12, scope: !2672, atomGroup: 19, atomRank: 2)
!2757 = !DILocation(line: 983, column: 23, scope: !2672)
!2758 = !DILocation(line: 983, column: 5, scope: !2672)
!2759 = !DILocation(line: 984, column: 5, scope: !2672)
!2760 = !DILocation(line: 986, column: 12, scope: !2672)
!2761 = !DILocation(line: 986, column: 23, scope: !2672)
!2762 = !DILocation(line: 986, column: 12, scope: !2672, atomGroup: 20, atomRank: 2)
!2763 = !DILocation(line: 987, column: 23, scope: !2672)
!2764 = !DILocation(line: 987, column: 5, scope: !2672)
!2765 = !DILocation(line: 988, column: 5, scope: !2672)
!2766 = !DILocation(line: 990, column: 12, scope: !2672)
!2767 = !DILocation(line: 990, column: 23, scope: !2672)
!2768 = !DILocation(line: 990, column: 12, scope: !2672, atomGroup: 21, atomRank: 2)
!2769 = !DILocation(line: 991, column: 23, scope: !2672)
!2770 = !DILocation(line: 991, column: 5, scope: !2672)
!2771 = !DILocation(line: 992, column: 5, scope: !2672)
!2772 = !DILocation(line: 994, column: 12, scope: !2672)
!2773 = !DILocation(line: 994, column: 23, scope: !2672)
!2774 = !DILocation(line: 994, column: 12, scope: !2672, atomGroup: 22, atomRank: 2)
!2775 = !DILocation(line: 995, column: 23, scope: !2672)
!2776 = !DILocation(line: 995, column: 5, scope: !2672)
!2777 = !DILocation(line: 996, column: 5, scope: !2672)
!2778 = !DILocation(line: 998, column: 12, scope: !2672)
!2779 = !DILocation(line: 998, column: 23, scope: !2672)
!2780 = !DILocation(line: 998, column: 12, scope: !2672, atomGroup: 23, atomRank: 2)
!2781 = !DILocation(line: 999, column: 23, scope: !2672)
!2782 = !DILocation(line: 999, column: 5, scope: !2672)
!2783 = !DILocation(line: 1000, column: 5, scope: !2672)
!2784 = !DILocation(line: 1001, column: 5, scope: !2672)
!2785 = !DILocation(line: 1002, column: 5, scope: !2672)
!2786 = !DILocation(line: 1004, column: 12, scope: !2672)
!2787 = !DILocation(line: 1004, column: 23, scope: !2672)
!2788 = !DILocation(line: 1004, column: 12, scope: !2672, atomGroup: 24, atomRank: 2)
!2789 = !DILocation(line: 1005, column: 23, scope: !2672)
!2790 = !DILocation(line: 1005, column: 5, scope: !2672)
!2791 = !DILocation(line: 1006, column: 5, scope: !2672)
!2792 = !DILocation(line: 1008, column: 12, scope: !2672)
!2793 = !DILocation(line: 1008, column: 23, scope: !2672)
!2794 = !DILocation(line: 1008, column: 12, scope: !2672, atomGroup: 25, atomRank: 2)
!2795 = !DILocation(line: 1009, column: 23, scope: !2672)
!2796 = !DILocation(line: 1009, column: 5, scope: !2672)
!2797 = !DILocation(line: 1010, column: 5, scope: !2672)
!2798 = !DILocation(line: 1012, column: 12, scope: !2672)
!2799 = !DILocation(line: 1012, column: 23, scope: !2672)
!2800 = !DILocation(line: 1012, column: 12, scope: !2672, atomGroup: 26, atomRank: 2)
!2801 = !DILocation(line: 1013, column: 23, scope: !2672)
!2802 = !DILocation(line: 1013, column: 5, scope: !2672)
!2803 = !DILocation(line: 1014, column: 5, scope: !2672)
!2804 = !DILocation(line: 1018, column: 14, scope: !2805)
!2805 = distinct !DILexicalBlock(scope: !2806, file: !23, line: 1017, column: 23)
!2806 = distinct !DILexicalBlock(scope: !2672, file: !23, line: 1017, column: 5)
!2807 = !DILocation(line: 1018, column: 25, scope: !2805)
!2808 = !DILocation(line: 1018, column: 14, scope: !2805, atomGroup: 30, atomRank: 2)
!2809 = !DILocation(line: 1018, column: 54, scope: !2805)
!2810 = !DILocation(line: 1018, column: 36, scope: !2805)
!2811 = !DILocation(line: 1018, column: 67, scope: !2805)
!2812 = !DILocation(line: 1018, column: 14, scope: !2805, atomGroup: 274, atomRank: 2)
!2813 = !DILocation(line: 1018, column: 14, scope: !2805, atomGroup: 278, atomRank: 2)
!2814 = !DILocation(line: 1018, column: 14, scope: !2805, atomGroup: 282, atomRank: 2)
!2815 = !DILocation(line: 1018, column: 14, scope: !2805, atomGroup: 286, atomRank: 2)
!2816 = !DILocation(line: 1018, column: 14, scope: !2805, atomGroup: 290, atomRank: 2)
!2817 = !DILocation(line: 1018, column: 14, scope: !2805, atomGroup: 294, atomRank: 2)
!2818 = !DILocation(line: 1018, column: 14, scope: !2805, atomGroup: 298, atomRank: 2)
!2819 = !DILocation(line: 1022, column: 13, scope: !2672)
!2820 = !DILocation(line: 1022, column: 24, scope: !2672)
!2821 = !DILocation(line: 1022, column: 13, scope: !2672, atomGroup: 33, atomRank: 2)
!2822 = !DILocation(line: 1023, column: 20, scope: !2672)
!2823 = !DILocation(line: 1023, column: 5, scope: !2672)
!2824 = !DILocation(line: 1024, column: 11, scope: !2672)
!2825 = !DILocation(line: 1024, column: 23, scope: !2672, atomGroup: 34, atomRank: 1)
!2826 = !DILocation(line: 1025, column: 21, scope: !2672, atomGroup: 35, atomRank: 3)
!2827 = !DILocation(line: 1025, column: 21, scope: !2672, atomGroup: 35, atomRank: 2)
!2828 = !DILocation(line: 1025, column: 11, scope: !2672)
!2829 = !DILocation(line: 1025, column: 19, scope: !2672, atomGroup: 35, atomRank: 1)
!2830 = !DILocation(line: 1026, column: 36, scope: !2672)
!2831 = !DILocation(line: 1026, column: 48, scope: !2672)
!2832 = !DILocation(line: 1026, column: 5, scope: !2672)
!2833 = !DILocation(line: 1027, column: 25, scope: !2672)
!2834 = !DILocation(line: 1027, column: 36, scope: !2672)
!2835 = !DILocation(line: 1027, column: 11, scope: !2672)
!2836 = !DILocation(line: 1027, column: 22, scope: !2672, atomGroup: 36, atomRank: 1)
!2837 = !DILocation(line: 1028, column: 11, scope: !2672)
!2838 = !DILocation(line: 1028, column: 18, scope: !2672, atomGroup: 37, atomRank: 1)
!2839 = !DILocation(line: 1029, column: 11, scope: !2672)
!2840 = !DILocation(line: 1029, column: 16, scope: !2672, atomGroup: 38, atomRank: 1)
!2841 = !DILocation(line: 1031, column: 13, scope: !2672)
!2842 = !DILocation(line: 1031, column: 24, scope: !2672)
!2843 = !DILocation(line: 1031, column: 13, scope: !2672, atomGroup: 39, atomRank: 2)
!2844 = !DILocation(line: 1032, column: 20, scope: !2672)
!2845 = !DILocation(line: 1032, column: 5, scope: !2672)
!2846 = !DILocation(line: 1033, column: 11, scope: !2672)
!2847 = !DILocation(line: 1033, column: 23, scope: !2672, atomGroup: 40, atomRank: 1)
!2848 = !DILocation(line: 1034, column: 21, scope: !2672, atomGroup: 41, atomRank: 3)
!2849 = !DILocation(line: 1034, column: 21, scope: !2672, atomGroup: 41, atomRank: 2)
!2850 = !DILocation(line: 1034, column: 11, scope: !2672)
!2851 = !DILocation(line: 1034, column: 19, scope: !2672, atomGroup: 41, atomRank: 1)
!2852 = !DILocation(line: 1035, column: 36, scope: !2672)
!2853 = !DILocation(line: 1035, column: 48, scope: !2672)
!2854 = !DILocation(line: 1035, column: 5, scope: !2672)
!2855 = !DILocation(line: 1036, column: 25, scope: !2672)
!2856 = !DILocation(line: 1036, column: 36, scope: !2672)
!2857 = !DILocation(line: 1036, column: 25, scope: !2672, atomGroup: 42, atomRank: 2)
!2858 = !DILocation(line: 1036, column: 11, scope: !2672)
!2859 = !DILocation(line: 1036, column: 22, scope: !2672, atomGroup: 42, atomRank: 1)
!2860 = !DILocation(line: 1037, column: 11, scope: !2672)
!2861 = !DILocation(line: 1037, column: 18, scope: !2672, atomGroup: 43, atomRank: 1)
!2862 = !DILocation(line: 1038, column: 11, scope: !2672)
!2863 = !DILocation(line: 1038, column: 16, scope: !2672, atomGroup: 44, atomRank: 1)
!2864 = !DILocation(line: 1040, column: 13, scope: !2672)
!2865 = !DILocation(line: 1040, column: 24, scope: !2672)
!2866 = !DILocation(line: 1040, column: 13, scope: !2672, atomGroup: 45, atomRank: 2)
!2867 = !DILocation(line: 1041, column: 20, scope: !2672)
!2868 = !DILocation(line: 1041, column: 5, scope: !2672)
!2869 = !DILocation(line: 1042, column: 11, scope: !2672)
!2870 = !DILocation(line: 1042, column: 23, scope: !2672, atomGroup: 46, atomRank: 1)
!2871 = !DILocation(line: 1043, column: 21, scope: !2672, atomGroup: 47, atomRank: 3)
!2872 = !DILocation(line: 1043, column: 21, scope: !2672, atomGroup: 47, atomRank: 2)
!2873 = !DILocation(line: 1043, column: 11, scope: !2672)
!2874 = !DILocation(line: 1043, column: 19, scope: !2672, atomGroup: 47, atomRank: 1)
!2875 = !DILocation(line: 1044, column: 36, scope: !2672)
!2876 = !DILocation(line: 1044, column: 48, scope: !2672)
!2877 = !DILocation(line: 1044, column: 5, scope: !2672)
!2878 = !DILocation(line: 1045, column: 25, scope: !2672)
!2879 = !DILocation(line: 1045, column: 36, scope: !2672)
!2880 = !DILocation(line: 1045, column: 25, scope: !2672, atomGroup: 48, atomRank: 2)
!2881 = !DILocation(line: 1045, column: 11, scope: !2672)
!2882 = !DILocation(line: 1045, column: 22, scope: !2672, atomGroup: 48, atomRank: 1)
!2883 = !DILocation(line: 1046, column: 25, scope: !2672)
!2884 = !DILocation(line: 1046, column: 36, scope: !2672)
!2885 = !DILocation(line: 1046, column: 25, scope: !2672, atomGroup: 49, atomRank: 2)
!2886 = !DILocation(line: 1046, column: 11, scope: !2672)
!2887 = !DILocation(line: 1046, column: 5, scope: !2672)
!2888 = !DILocation(line: 1046, column: 22, scope: !2672, atomGroup: 49, atomRank: 1)
!2889 = !DILocation(line: 1047, column: 25, scope: !2672)
!2890 = !DILocation(line: 1047, column: 36, scope: !2672)
!2891 = !DILocation(line: 1047, column: 25, scope: !2672, atomGroup: 50, atomRank: 2)
!2892 = !DILocation(line: 1047, column: 11, scope: !2672)
!2893 = !DILocation(line: 1047, column: 5, scope: !2672)
!2894 = !DILocation(line: 1047, column: 22, scope: !2672, atomGroup: 50, atomRank: 1)
!2895 = !DILocation(line: 1048, column: 25, scope: !2672)
!2896 = !DILocation(line: 1048, column: 36, scope: !2672)
!2897 = !DILocation(line: 1048, column: 25, scope: !2672, atomGroup: 51, atomRank: 2)
!2898 = !DILocation(line: 1048, column: 11, scope: !2672)
!2899 = !DILocation(line: 1048, column: 5, scope: !2672)
!2900 = !DILocation(line: 1048, column: 22, scope: !2672, atomGroup: 51, atomRank: 1)
!2901 = !DILocation(line: 1049, column: 25, scope: !2672)
!2902 = !DILocation(line: 1049, column: 36, scope: !2672)
!2903 = !DILocation(line: 1049, column: 25, scope: !2672, atomGroup: 52, atomRank: 2)
!2904 = !DILocation(line: 1049, column: 11, scope: !2672)
!2905 = !DILocation(line: 1049, column: 5, scope: !2672)
!2906 = !DILocation(line: 1049, column: 22, scope: !2672, atomGroup: 52, atomRank: 1)
!2907 = !DILocation(line: 1050, column: 25, scope: !2672)
!2908 = !DILocation(line: 1050, column: 36, scope: !2672)
!2909 = !DILocation(line: 1050, column: 25, scope: !2672, atomGroup: 53, atomRank: 2)
!2910 = !DILocation(line: 1050, column: 11, scope: !2672)
!2911 = !DILocation(line: 1050, column: 5, scope: !2672)
!2912 = !DILocation(line: 1050, column: 22, scope: !2672, atomGroup: 53, atomRank: 1)
!2913 = !DILocation(line: 1052, column: 42, scope: !2914)
!2914 = distinct !DILexicalBlock(scope: !2672, file: !23, line: 1052, column: 5)
!2915 = !DILocation(line: 1052, column: 53, scope: !2914)
!2916 = !DILocation(line: 1052, column: 42, scope: !2914, atomGroup: 57, atomRank: 2)
!2917 = !DILocation(line: 1052, column: 28, scope: !2914)
!2918 = !DILocation(line: 1052, column: 22, scope: !2914)
!2919 = !DILocation(line: 1052, column: 40, scope: !2914, atomGroup: 57, atomRank: 1)
!2920 = !DILocation(line: 1052, column: 42, scope: !2914, atomGroup: 302, atomRank: 2)
!2921 = !DILocation(line: 1052, column: 40, scope: !2914, atomGroup: 302, atomRank: 1)
!2922 = !DILocation(line: 1052, column: 42, scope: !2914, atomGroup: 305, atomRank: 2)
!2923 = !DILocation(line: 1052, column: 40, scope: !2914, atomGroup: 305, atomRank: 1)
!2924 = !DILocation(line: 1052, column: 42, scope: !2914, atomGroup: 308, atomRank: 2)
!2925 = !DILocation(line: 1052, column: 40, scope: !2914, atomGroup: 308, atomRank: 1)
!2926 = !DILocation(line: 1052, column: 42, scope: !2914, atomGroup: 311, atomRank: 2)
!2927 = !DILocation(line: 1052, column: 40, scope: !2914, atomGroup: 311, atomRank: 1)
!2928 = !DILocation(line: 1054, column: 11, scope: !2672)
!2929 = !DILocation(line: 1054, column: 18, scope: !2672, atomGroup: 60, atomRank: 1)
!2930 = !DILocation(line: 1055, column: 11, scope: !2672)
!2931 = !DILocation(line: 1055, column: 16, scope: !2672, atomGroup: 61, atomRank: 1)
!2932 = !DILocation(line: 1056, column: 5, scope: !2672)
!2933 = !DILocation(line: 1058, column: 13, scope: !2672)
!2934 = !DILocation(line: 1058, column: 24, scope: !2672)
!2935 = !DILocation(line: 1058, column: 13, scope: !2672, atomGroup: 62, atomRank: 2)
!2936 = !DILocation(line: 1059, column: 20, scope: !2672)
!2937 = !DILocation(line: 1059, column: 5, scope: !2672)
!2938 = !DILocation(line: 1060, column: 11, scope: !2672)
!2939 = !DILocation(line: 1060, column: 23, scope: !2672, atomGroup: 63, atomRank: 1)
!2940 = !DILocation(line: 1061, column: 21, scope: !2672, atomGroup: 64, atomRank: 3)
!2941 = !DILocation(line: 1061, column: 21, scope: !2672, atomGroup: 64, atomRank: 2)
!2942 = !DILocation(line: 1061, column: 11, scope: !2672)
!2943 = !DILocation(line: 1061, column: 19, scope: !2672, atomGroup: 64, atomRank: 1)
!2944 = !DILocation(line: 1062, column: 36, scope: !2672)
!2945 = !DILocation(line: 1062, column: 48, scope: !2672)
!2946 = !DILocation(line: 1062, column: 5, scope: !2672)
!2947 = !DILocation(line: 1063, column: 25, scope: !2672)
!2948 = !DILocation(line: 1063, column: 36, scope: !2672)
!2949 = !DILocation(line: 1063, column: 25, scope: !2672, atomGroup: 65, atomRank: 2)
!2950 = !DILocation(line: 1063, column: 11, scope: !2672)
!2951 = !DILocation(line: 1063, column: 22, scope: !2672, atomGroup: 65, atomRank: 1)
!2952 = !DILocation(line: 1064, column: 25, scope: !2672)
!2953 = !DILocation(line: 1064, column: 36, scope: !2672)
!2954 = !DILocation(line: 1064, column: 25, scope: !2672, atomGroup: 66, atomRank: 2)
!2955 = !DILocation(line: 1064, column: 11, scope: !2672)
!2956 = !DILocation(line: 1064, column: 5, scope: !2672)
!2957 = !DILocation(line: 1064, column: 22, scope: !2672, atomGroup: 66, atomRank: 1)
!2958 = !DILocation(line: 1065, column: 25, scope: !2672)
!2959 = !DILocation(line: 1065, column: 36, scope: !2672)
!2960 = !DILocation(line: 1065, column: 25, scope: !2672, atomGroup: 67, atomRank: 2)
!2961 = !DILocation(line: 1065, column: 11, scope: !2672)
!2962 = !DILocation(line: 1065, column: 5, scope: !2672)
!2963 = !DILocation(line: 1065, column: 22, scope: !2672, atomGroup: 67, atomRank: 1)
!2964 = !DILocation(line: 1066, column: 25, scope: !2672)
!2965 = !DILocation(line: 1066, column: 36, scope: !2672)
!2966 = !DILocation(line: 1066, column: 25, scope: !2672, atomGroup: 68, atomRank: 2)
!2967 = !DILocation(line: 1066, column: 11, scope: !2672)
!2968 = !DILocation(line: 1066, column: 5, scope: !2672)
!2969 = !DILocation(line: 1066, column: 22, scope: !2672, atomGroup: 68, atomRank: 1)
!2970 = !DILocation(line: 1068, column: 41, scope: !2971)
!2971 = distinct !DILexicalBlock(scope: !2672, file: !23, line: 1068, column: 5)
!2972 = !DILocation(line: 1068, column: 52, scope: !2971)
!2973 = !DILocation(line: 1068, column: 41, scope: !2971, atomGroup: 72, atomRank: 2)
!2974 = !DILocation(line: 1068, column: 27, scope: !2971)
!2975 = !DILocation(line: 1068, column: 21, scope: !2971)
!2976 = !DILocation(line: 1068, column: 39, scope: !2971, atomGroup: 72, atomRank: 1)
!2977 = !DILocation(line: 1068, column: 41, scope: !2971, atomGroup: 314, atomRank: 2)
!2978 = !DILocation(line: 1068, column: 39, scope: !2971, atomGroup: 314, atomRank: 1)
!2979 = !DILocation(line: 1068, column: 41, scope: !2971, atomGroup: 317, atomRank: 2)
!2980 = !DILocation(line: 1068, column: 39, scope: !2971, atomGroup: 317, atomRank: 1)
!2981 = !DILocation(line: 1070, column: 11, scope: !2672)
!2982 = !DILocation(line: 1070, column: 18, scope: !2672, atomGroup: 75, atomRank: 1)
!2983 = !DILocation(line: 1071, column: 11, scope: !2672)
!2984 = !DILocation(line: 1071, column: 16, scope: !2672, atomGroup: 76, atomRank: 1)
!2985 = !DILocation(line: 1072, column: 5, scope: !2672)
!2986 = !DILocation(line: 1074, column: 13, scope: !2672)
!2987 = !DILocation(line: 1074, column: 24, scope: !2672)
!2988 = !DILocation(line: 1074, column: 13, scope: !2672, atomGroup: 77, atomRank: 2)
!2989 = !DILocation(line: 1075, column: 20, scope: !2672)
!2990 = !DILocation(line: 1075, column: 5, scope: !2672)
!2991 = !DILocation(line: 1076, column: 11, scope: !2672)
!2992 = !DILocation(line: 1076, column: 23, scope: !2672, atomGroup: 78, atomRank: 1)
!2993 = !DILocation(line: 1077, column: 11, scope: !2672)
!2994 = !DILocation(line: 1077, column: 22, scope: !2672, atomGroup: 79, atomRank: 1)
!2995 = !DILocation(line: 1078, column: 11, scope: !2672)
!2996 = !DILocation(line: 1078, column: 18, scope: !2672, atomGroup: 80, atomRank: 1)
!2997 = !DILocation(line: 1079, column: 11, scope: !2672)
!2998 = !DILocation(line: 1079, column: 16, scope: !2672, atomGroup: 81, atomRank: 1)
!2999 = !DILocation(line: 1080, column: 22, scope: !2672, atomGroup: 82, atomRank: 3)
!3000 = !DILocation(line: 1080, column: 22, scope: !2672, atomGroup: 82, atomRank: 2)
!3001 = !DILocation(line: 1080, column: 11, scope: !2672)
!3002 = !DILocation(line: 1080, column: 20, scope: !2672, atomGroup: 82, atomRank: 1)
!3003 = !DILocation(line: 1081, column: 37, scope: !2672)
!3004 = !DILocation(line: 1081, column: 48, scope: !2672)
!3005 = !DILocation(line: 1081, column: 5, scope: !2672)
!3006 = !DILocation(line: 1082, column: 26, scope: !2672)
!3007 = !DILocation(line: 1082, column: 37, scope: !2672)
!3008 = !DILocation(line: 1082, column: 26, scope: !2672, atomGroup: 83, atomRank: 2)
!3009 = !DILocation(line: 1082, column: 11, scope: !2672)
!3010 = !DILocation(line: 1082, column: 23, scope: !2672, atomGroup: 83, atomRank: 1)
!3011 = !DILocation(line: 1083, column: 26, scope: !2672)
!3012 = !DILocation(line: 1083, column: 37, scope: !2672)
!3013 = !DILocation(line: 1083, column: 26, scope: !2672, atomGroup: 84, atomRank: 2)
!3014 = !DILocation(line: 1083, column: 11, scope: !2672)
!3015 = !DILocation(line: 1083, column: 5, scope: !2672)
!3016 = !DILocation(line: 1083, column: 23, scope: !2672, atomGroup: 84, atomRank: 1)
!3017 = !DILocation(line: 1084, column: 26, scope: !2672)
!3018 = !DILocation(line: 1084, column: 37, scope: !2672)
!3019 = !DILocation(line: 1084, column: 26, scope: !2672, atomGroup: 85, atomRank: 2)
!3020 = !DILocation(line: 1084, column: 11, scope: !2672)
!3021 = !DILocation(line: 1084, column: 5, scope: !2672)
!3022 = !DILocation(line: 1084, column: 23, scope: !2672, atomGroup: 85, atomRank: 1)
!3023 = !DILocation(line: 1085, column: 26, scope: !2672)
!3024 = !DILocation(line: 1085, column: 37, scope: !2672)
!3025 = !DILocation(line: 1085, column: 26, scope: !2672, atomGroup: 86, atomRank: 2)
!3026 = !DILocation(line: 1085, column: 11, scope: !2672)
!3027 = !DILocation(line: 1085, column: 5, scope: !2672)
!3028 = !DILocation(line: 1085, column: 23, scope: !2672, atomGroup: 86, atomRank: 1)
!3029 = !DILocation(line: 1087, column: 13, scope: !2672)
!3030 = !DILocation(line: 1087, column: 24, scope: !2672)
!3031 = !DILocation(line: 1088, column: 20, scope: !2672)
!3032 = !DILocation(line: 1088, column: 5, scope: !2672)
!3033 = !DILocation(line: 1089, column: 11, scope: !2672)
!3034 = !DILocation(line: 1089, column: 23, scope: !2672, atomGroup: 88, atomRank: 1)
!3035 = !DILocation(line: 1090, column: 11, scope: !2672)
!3036 = !DILocation(line: 1090, column: 22, scope: !2672, atomGroup: 89, atomRank: 1)
!3037 = !DILocation(line: 1091, column: 11, scope: !2672)
!3038 = !DILocation(line: 1091, column: 18, scope: !2672, atomGroup: 90, atomRank: 1)
!3039 = !DILocation(line: 1092, column: 11, scope: !2672)
!3040 = !DILocation(line: 1092, column: 16, scope: !2672, atomGroup: 91, atomRank: 1)
!3041 = !DILocation(line: 1093, column: 22, scope: !2672, atomGroup: 92, atomRank: 3)
!3042 = !DILocation(line: 1093, column: 22, scope: !2672, atomGroup: 92, atomRank: 2)
!3043 = !DILocation(line: 1093, column: 11, scope: !2672)
!3044 = !DILocation(line: 1093, column: 20, scope: !2672, atomGroup: 92, atomRank: 1)
!3045 = !DILocation(line: 1094, column: 37, scope: !2672)
!3046 = !DILocation(line: 1094, column: 48, scope: !2672)
!3047 = !DILocation(line: 1094, column: 5, scope: !2672)
!3048 = !DILocation(line: 1095, column: 26, scope: !2672)
!3049 = !DILocation(line: 1095, column: 37, scope: !2672)
!3050 = !DILocation(line: 1095, column: 26, scope: !2672, atomGroup: 93, atomRank: 2)
!3051 = !DILocation(line: 1095, column: 11, scope: !2672)
!3052 = !DILocation(line: 1095, column: 23, scope: !2672, atomGroup: 93, atomRank: 1)
!3053 = !DILocation(line: 1097, column: 12, scope: !2672)
!3054 = !DILocation(line: 1097, column: 23, scope: !2672)
!3055 = !DILocation(line: 1097, column: 23, scope: !2672, atomGroup: 94, atomRank: 2)
!3056 = !DILocation(line: 1097, column: 10, scope: !2672, atomGroup: 94, atomRank: 1)
!3057 = !DILocation(line: 1098, column: 1, scope: !2672, atomGroup: 95, atomRank: 1)
!3058 = !DISubprogram(name: "Heap_Alloc", scope: !3059, file: !3059, line: 23, type: !3060, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3059 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3")
!3060 = !DISubroutineType(types: !3061)
!3061 = !{!419, !8, !12, !8, !8}
!3062 = !DISubprogram(name: "memset", scope: !23, file: !23, line: 112, type: !3063, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3063 = !DISubroutineType(types: !3064)
!3064 = !{!419, !419, !8, !12}
!3065 = !DISubprogram(name: "HudSprite_InitPlain", scope: !86, file: !86, line: 115, type: !3066, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3066 = !DISubroutineType(types: !3067)
!3067 = !{null, !564, !10, !10, !10, !10}
!3068 = distinct !DISubprogram(name: "HudCombo_Term", scope: !23, file: !23, line: 1101, type: !2104, scopeLine: 1101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3069, keyInstructions: true)
!3069 = !{!3070}
!3070 = !DILocalVariable(name: "i", scope: !3068, file: !23, line: 1102, type: !8)
!3071 = !DILocation(line: 1104, column: 9, scope: !3072)
!3072 = distinct !DILexicalBlock(scope: !3068, file: !23, line: 1104, column: 9)
!3073 = !DILocation(line: 1104, column: 20, scope: !3072)
!3074 = !DILocation(line: 1104, column: 28, scope: !3072, atomGroup: 1, atomRank: 2)
!3075 = !DILocation(line: 1104, column: 28, scope: !3072, atomGroup: 1, atomRank: 1)
!3076 = !DILocation(line: 1105, column: 19, scope: !3077)
!3077 = distinct !DILexicalBlock(scope: !3072, file: !23, line: 1104, column: 34)
!3078 = !DILocation(line: 1105, column: 9, scope: !3077)
!3079 = !DILocation(line: 1108, column: 13, scope: !3080)
!3080 = distinct !DILexicalBlock(scope: !3081, file: !23, line: 1108, column: 13)
!3081 = distinct !DILexicalBlock(scope: !3082, file: !23, line: 1107, column: 29)
!3082 = distinct !DILexicalBlock(scope: !3068, file: !23, line: 1107, column: 5)
!3083 = !DILocation(line: 1106, column: 5, scope: !3077)
!3084 = !DILocation(line: 0, scope: !3068)
!3085 = !DILocation(line: 1108, column: 24, scope: !3080)
!3086 = !DILocation(line: 1108, column: 33, scope: !3080)
!3087 = !DILocation(line: 1108, column: 41, scope: !3080, atomGroup: 5, atomRank: 2)
!3088 = !DILocation(line: 1108, column: 41, scope: !3080, atomGroup: 5, atomRank: 1)
!3089 = !DILocation(line: 1109, column: 23, scope: !3090)
!3090 = distinct !DILexicalBlock(scope: !3080, file: !23, line: 1108, column: 47)
!3091 = !DILocation(line: 1109, column: 13, scope: !3090)
!3092 = !DILocation(line: 1111, column: 13, scope: !3093)
!3093 = distinct !DILexicalBlock(scope: !3081, file: !23, line: 1111, column: 13)
!3094 = !DILocation(line: 1111, column: 24, scope: !3093)
!3095 = !DILocation(line: 1110, column: 9, scope: !3090)
!3096 = !DILocation(line: 1111, column: 33, scope: !3093)
!3097 = !DILocation(line: 1111, column: 42, scope: !3093, atomGroup: 6, atomRank: 2)
!3098 = !DILocation(line: 1111, column: 42, scope: !3093, atomGroup: 6, atomRank: 1)
!3099 = !DILocation(line: 1112, column: 23, scope: !3100)
!3100 = distinct !DILexicalBlock(scope: !3093, file: !23, line: 1111, column: 48)
!3101 = !DILocation(line: 1112, column: 13, scope: !3100)
!3102 = !DILocation(line: 1113, column: 9, scope: !3100)
!3103 = !DILocation(line: 1108, column: 41, scope: !3080, atomGroup: 322, atomRank: 2)
!3104 = !DILocation(line: 1108, column: 41, scope: !3080, atomGroup: 322, atomRank: 1)
!3105 = !DILocation(line: 1111, column: 42, scope: !3093, atomGroup: 323, atomRank: 2)
!3106 = !DILocation(line: 1111, column: 42, scope: !3093, atomGroup: 323, atomRank: 1)
!3107 = !DILocation(line: 1108, column: 41, scope: !3080, atomGroup: 327, atomRank: 2)
!3108 = !DILocation(line: 1108, column: 41, scope: !3080, atomGroup: 327, atomRank: 1)
!3109 = !DILocation(line: 1111, column: 42, scope: !3093, atomGroup: 328, atomRank: 2)
!3110 = !DILocation(line: 1111, column: 42, scope: !3093, atomGroup: 328, atomRank: 1)
!3111 = !DILocation(line: 1108, column: 41, scope: !3080, atomGroup: 332, atomRank: 2)
!3112 = !DILocation(line: 1108, column: 41, scope: !3080, atomGroup: 332, atomRank: 1)
!3113 = !DILocation(line: 1111, column: 42, scope: !3093, atomGroup: 333, atomRank: 2)
!3114 = !DILocation(line: 1111, column: 42, scope: !3093, atomGroup: 333, atomRank: 1)
!3115 = !DILocation(line: 1108, column: 41, scope: !3080, atomGroup: 337, atomRank: 2)
!3116 = !DILocation(line: 1108, column: 41, scope: !3080, atomGroup: 337, atomRank: 1)
!3117 = !DILocation(line: 1111, column: 42, scope: !3093, atomGroup: 338, atomRank: 2)
!3118 = !DILocation(line: 1111, column: 42, scope: !3093, atomGroup: 338, atomRank: 1)
!3119 = !DILocation(line: 1108, column: 41, scope: !3080, atomGroup: 342, atomRank: 2)
!3120 = !DILocation(line: 1108, column: 41, scope: !3080, atomGroup: 342, atomRank: 1)
!3121 = !DILocation(line: 1111, column: 42, scope: !3093, atomGroup: 343, atomRank: 2)
!3122 = !DILocation(line: 1111, column: 42, scope: !3093, atomGroup: 343, atomRank: 1)
!3123 = !DILocation(line: 1115, column: 9, scope: !3124)
!3124 = distinct !DILexicalBlock(scope: !3068, file: !23, line: 1115, column: 9)
!3125 = !DILocation(line: 1115, column: 20, scope: !3124)
!3126 = !DILocation(line: 1115, column: 26, scope: !3124, atomGroup: 9, atomRank: 2)
!3127 = !DILocation(line: 1115, column: 26, scope: !3124, atomGroup: 9, atomRank: 1)
!3128 = !DILocation(line: 1116, column: 19, scope: !3129)
!3129 = distinct !DILexicalBlock(scope: !3124, file: !23, line: 1115, column: 32)
!3130 = !DILocation(line: 1116, column: 9, scope: !3129)
!3131 = !DILocation(line: 1118, column: 9, scope: !3132)
!3132 = distinct !DILexicalBlock(scope: !3068, file: !23, line: 1118, column: 9)
!3133 = !DILocation(line: 1117, column: 5, scope: !3129)
!3134 = !DILocation(line: 1118, column: 19, scope: !3132, atomGroup: 10, atomRank: 2)
!3135 = !DILocation(line: 1118, column: 19, scope: !3132, atomGroup: 10, atomRank: 1)
!3136 = !DILocation(line: 1119, column: 19, scope: !3137)
!3137 = distinct !DILexicalBlock(scope: !3132, file: !23, line: 1118, column: 25)
!3138 = !DILocation(line: 1119, column: 9, scope: !3137)
!3139 = !DILocation(line: 1120, column: 5, scope: !3137)
!3140 = !DILocation(line: 1121, column: 1, scope: !3068, atomGroup: 11, atomRank: 1)
!3141 = !DISubprogram(name: "Heap_Free", scope: !3059, file: !3059, line: 24, type: !3142, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3142 = !DISubroutineType(types: !3143)
!3143 = !{null, !419}
!3144 = distinct !DISubprogram(name: "HudCombo_Reset", scope: !23, file: !23, line: 1124, type: !2104, scopeLine: 1124, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3145, keyInstructions: true)
!3145 = !{!3146}
!3146 = !DILocalVariable(name: "i", scope: !3144, file: !23, line: 1125, type: !8)
!3147 = !DILocation(line: 1127, column: 5, scope: !3144)
!3148 = !DILocation(line: 0, scope: !3144)
!3149 = !DILocation(line: 1131, column: 9, scope: !3150)
!3150 = distinct !DILexicalBlock(scope: !3151, file: !23, line: 1130, column: 29)
!3151 = distinct !DILexicalBlock(scope: !3144, file: !23, line: 1130, column: 5)
!3152 = !DILocation(line: 1131, column: 20, scope: !3150)
!3153 = !DILocation(line: 1131, column: 32, scope: !3150, atomGroup: 4, atomRank: 1)
!3154 = !DILocation(line: 1132, column: 9, scope: !3150)
!3155 = !DILocation(line: 1132, column: 20, scope: !3150)
!3156 = !DILocation(line: 1132, column: 32, scope: !3150, atomGroup: 5, atomRank: 1)
!3157 = !DILocation(line: 1133, column: 9, scope: !3150)
!3158 = !DILocation(line: 1133, column: 20, scope: !3150)
!3159 = !DILocation(line: 1133, column: 32, scope: !3150, atomGroup: 6, atomRank: 1)
!3160 = !DILocation(line: 1134, column: 9, scope: !3150)
!3161 = !DILocation(line: 1134, column: 20, scope: !3150)
!3162 = !DILocation(line: 1134, column: 33, scope: !3150, atomGroup: 7, atomRank: 1)
!3163 = !DILocation(line: 1135, column: 9, scope: !3150)
!3164 = !DILocation(line: 1135, column: 20, scope: !3150)
!3165 = !DILocation(line: 1135, column: 27, scope: !3150, atomGroup: 8, atomRank: 1)
!3166 = !DILocation(line: 1136, column: 9, scope: !3150)
!3167 = !DILocation(line: 1136, column: 20, scope: !3150)
!3168 = !DILocation(line: 1136, column: 30, scope: !3150, atomGroup: 9, atomRank: 1)
!3169 = !DILocation(line: 1137, column: 9, scope: !3150)
!3170 = !DILocation(line: 1137, column: 20, scope: !3150)
!3171 = !DILocation(line: 1137, column: 34, scope: !3150, atomGroup: 10, atomRank: 1)
!3172 = !DILocation(line: 1138, column: 9, scope: !3150)
!3173 = !DILocation(line: 1138, column: 20, scope: !3150)
!3174 = !DILocation(line: 1138, column: 28, scope: !3150, atomGroup: 11, atomRank: 1)
!3175 = !DILocation(line: 1139, column: 9, scope: !3150)
!3176 = !DILocation(line: 1139, column: 20, scope: !3150)
!3177 = !DILocation(line: 1139, column: 31, scope: !3150, atomGroup: 12, atomRank: 1)
!3178 = !DILocation(line: 1140, column: 9, scope: !3150)
!3179 = !DILocation(line: 1140, column: 20, scope: !3150)
!3180 = !DILocation(line: 1140, column: 32, scope: !3150, atomGroup: 13, atomRank: 1)
!3181 = !DILocation(line: 1141, column: 9, scope: !3150)
!3182 = !DILocation(line: 1141, column: 20, scope: !3150)
!3183 = !DILocation(line: 1141, column: 28, scope: !3150, atomGroup: 14, atomRank: 1)
!3184 = !DILocation(line: 1142, column: 17, scope: !3150)
!3185 = !DILocation(line: 1142, column: 28, scope: !3150)
!3186 = !DILocation(line: 1142, column: 16, scope: !3150)
!3187 = !DILocation(line: 1142, column: 9, scope: !3150)
!3188 = !DILocation(line: 1143, column: 17, scope: !3150)
!3189 = !DILocation(line: 1143, column: 28, scope: !3150)
!3190 = !DILocation(line: 1143, column: 16, scope: !3150)
!3191 = !DILocation(line: 1143, column: 9, scope: !3150)
!3192 = !DILocation(line: 1144, column: 17, scope: !3150)
!3193 = !DILocation(line: 1144, column: 28, scope: !3150)
!3194 = !DILocation(line: 1144, column: 16, scope: !3150)
!3195 = !DILocation(line: 1144, column: 9, scope: !3150)
!3196 = !DILocation(line: 1145, column: 17, scope: !3150)
!3197 = !DILocation(line: 1145, column: 28, scope: !3150)
!3198 = !DILocation(line: 1145, column: 16, scope: !3150)
!3199 = !DILocation(line: 1145, column: 9, scope: !3150)
!3200 = !DILocation(line: 1146, column: 17, scope: !3150)
!3201 = !DILocation(line: 1146, column: 28, scope: !3150)
!3202 = !DILocation(line: 1146, column: 16, scope: !3150)
!3203 = !DILocation(line: 1146, column: 9, scope: !3150)
!3204 = !DILocation(line: 1131, column: 32, scope: !3150, atomGroup: 349, atomRank: 1)
!3205 = !DILocation(line: 1132, column: 32, scope: !3150, atomGroup: 350, atomRank: 1)
!3206 = !DILocation(line: 1133, column: 32, scope: !3150, atomGroup: 351, atomRank: 1)
!3207 = !DILocation(line: 1134, column: 33, scope: !3150, atomGroup: 352, atomRank: 1)
!3208 = !DILocation(line: 1135, column: 27, scope: !3150, atomGroup: 353, atomRank: 1)
!3209 = !DILocation(line: 1136, column: 30, scope: !3150, atomGroup: 354, atomRank: 1)
!3210 = !DILocation(line: 1137, column: 34, scope: !3150, atomGroup: 355, atomRank: 1)
!3211 = !DILocation(line: 1138, column: 28, scope: !3150, atomGroup: 356, atomRank: 1)
!3212 = !DILocation(line: 1139, column: 31, scope: !3150, atomGroup: 357, atomRank: 1)
!3213 = !DILocation(line: 1140, column: 32, scope: !3150, atomGroup: 358, atomRank: 1)
!3214 = !DILocation(line: 1141, column: 28, scope: !3150, atomGroup: 359, atomRank: 1)
!3215 = !DILocation(line: 1148, column: 13, scope: !3144)
!3216 = !DILocation(line: 1148, column: 24, scope: !3144)
!3217 = !DILocation(line: 1148, column: 12, scope: !3144)
!3218 = !DILocation(line: 1148, column: 5, scope: !3144)
!3219 = !DILocation(line: 1149, column: 1, scope: !3144, atomGroup: 17, atomRank: 1)
!3220 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !23, file: !23, line: 1200, type: !2388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3221 = !DISubprogram(name: "PortA11y_Utf8", scope: !23, file: !23, line: 1201, type: !3222, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3222 = !DISubroutineType(types: !3223)
!3223 = !{!8, !1615, !8, !1747}
!3224 = !DISubprogram(name: "Port_EsenciaTechniqueName", scope: !23, file: !23, line: 1202, type: !3225, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3225 = !DISubroutineType(types: !3226)
!3226 = !{!9, !9, !9, !1616, !9}
!3227 = !DISubprogram(name: "Font_GetCmdCount", scope: !23, file: !23, line: 1152, type: !2388, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3228 = !DISubprogram(name: "Font_PushStyle", scope: !23, file: !23, line: 1155, type: !2104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3229 = !DISubprogram(name: "Font_SetFlags", scope: !23, file: !23, line: 1160, type: !1677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3230 = !DISubprogram(name: "Font_SetScale", scope: !23, file: !23, line: 1157, type: !2084, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3231 = !DISubprogram(name: "Font_SetScaleXY", scope: !23, file: !23, line: 1158, type: !3232, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3232 = !DISubroutineType(types: !3233)
!3233 = !{null, !5, !5}
!3234 = !DISubprogram(name: "Font_SetColorRGBA", scope: !23, file: !23, line: 1162, type: !3235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3235 = !DISubroutineType(types: !3236)
!3236 = !{null, !8, !8, !8, !8}
!3237 = !DISubprogram(name: "Font_SetShadowMode", scope: !23, file: !23, line: 1161, type: !1677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3238 = !DISubprogram(name: "Font_SetShadowColorRGBA", scope: !23, file: !23, line: 1163, type: !3235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3239 = !DISubprogram(name: "Font_SetAlign", scope: !23, file: !23, line: 1159, type: !1677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3240 = !DISubprogram(name: "Font_PrintAt", scope: !23, file: !23, line: 1154, type: !3241, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3241 = !DISubroutineType(types: !3242)
!3242 = !{null, !8, !8, !1746}
!3243 = !DISubprogram(name: "Font_PopStyle", scope: !23, file: !23, line: 1156, type: !2104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3244 = !DISubprogram(name: "Font_Flush", scope: !23, file: !23, line: 1153, type: !1677, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3245 = !DISubprogram(name: "memcpy", scope: !23, file: !23, line: 850, type: !391, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!3246 = !DISubprogram(name: "BtlText_CheckUnlock", scope: !23, file: !23, line: 1164, type: !3247, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3247 = !DISubroutineType(types: !3248)
!3248 = !{!8, !3249}
!3249 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!3250 = !DISubprogram(name: "BtlText_NextLine", scope: !23, file: !23, line: 1165, type: !3251, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3251 = !DISubroutineType(types: !3252)
!3252 = !{!1746, !1746}
