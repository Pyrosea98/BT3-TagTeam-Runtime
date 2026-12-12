; ModuleID = '/tmp/bt3/src/battle/hud_e_c.c'
source_filename = "/tmp/bt3/src/battle/hud_e_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gHudTimer = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [22 x i8] c"BT3_ESENCIA_INTERFACE\00", align 1, !dbg !11

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTimer_UpdateRoot(ptr noundef %0) #0 !dbg !127 {
    #dbg_value(ptr %0, !132, !DIExpression(), !133)
  %2 = tail call ptr @Battle_GetWork() #4, !dbg !134
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 6640, !dbg !136
  %4 = load i64, ptr %3, align 8, !dbg !136
  %5 = and i64 %4, 256, !dbg !137
  %6 = icmp eq i64 %5, 0, !dbg !138
  br i1 %6, label %7, label %12, !dbg !139

7:                                                ; preds = %1
  %8 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !140
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 44, !dbg !142
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !143
  %11 = tail call i32 @Ramp_Step(ptr noundef %10) #4, !dbg !144
  br label %12, !dbg !145

12:                                               ; preds = %7, %1
  %13 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !146
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 60, !dbg !147
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !147
  %16 = fmul float %15, -2.240000e+02, !dbg !148
  %17 = fptosi float %16 to i32, !dbg !149
  tail call void @HudNode_SetPos(ptr noundef %0, i32 noundef 0, i32 noundef %17) #4, !dbg !150
  ret void, !dbg !151
}

; Function Attrs: noimplicitfloat
declare !dbg !152 dso_local ptr @Battle_GetWork() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !315 dso_local i32 @Ramp_Step(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !319 dso_local void @HudNode_SetPos(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTimer_UpdateDigits() #0 !dbg !322 {
    #dbg_value(i32 0, !326, !DIExpression(), !351)
  %1 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !352
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !353
    #dbg_value(ptr addrspace(271) %2, !327, !DIExpression(), !351)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !354
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !355
    #dbg_value(i32 %4, !329, !DIExpression(), !351)
  %5 = tail call i32 @llvm.smin.i32(i32 %4, i32 999), !dbg !356
    #dbg_value(i32 %5, !329, !DIExpression(), !351)
  %6 = icmp slt i32 %4, 0, !dbg !358
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !359
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !359
  br i1 %6, label %9, label %22, !dbg !360

9:                                                ; preds = %0
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 28, !dbg !361
    #dbg_value(ptr addrspace(271) %10, !330, !DIExpression(), !351)
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !363
  tail call void @HudSprite_Show(ptr noundef %11, i32 noundef 1) #4, !dbg !364
  tail call void @HudSprite_SetRect(ptr noundef %11, i32 noundef 0, i32 noundef 32, i32 noundef -32, i32 noundef 0) #4, !dbg !365
  tail call void @HudSprite_SetUv(ptr noundef %11, i32 noundef 96, i32 noundef 128, i32 noundef 64, i32 noundef 96) #4, !dbg !366
  tail call void @HudSprite_Move(ptr noundef %11, i32 noundef 1, i32 noundef 0) #4, !dbg !367
  %12 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !368
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !369
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !369
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 56, !dbg !370
    #dbg_value(ptr addrspace(271) %15, !330, !DIExpression(), !351)
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !371
  tail call void @HudSprite_Show(ptr noundef %16, i32 noundef 1) #4, !dbg !372
  tail call void @HudSprite_SetRect(ptr noundef %16, i32 noundef -32, i32 noundef 0, i32 noundef -32, i32 noundef 0) #4, !dbg !373
  tail call void @HudSprite_SetUv(ptr noundef %16, i32 noundef 64, i32 noundef 96, i32 noundef 64, i32 noundef 96) #4, !dbg !374
  tail call void @HudSprite_Move(ptr noundef %16, i32 noundef 1, i32 noundef 0) #4, !dbg !375
  %17 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !376
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !377
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !377
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 84, !dbg !376
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !378
  tail call void @HudSprite_Show(ptr noundef %21, i32 noundef 0) #4, !dbg !379
  br label %98, !dbg !380

22:                                               ; preds = %0
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 84, !dbg !381
    #dbg_value(ptr addrspace(271) %23, !330, !DIExpression(), !351)
    #dbg_value(i32 100, !333, !DIExpression(), !382)
    #dbg_value(i32 poison, !331, !DIExpression(), !351)
  %24 = icmp samesign ult i32 %4, 100, !dbg !383
  br i1 %24, label %39, label %25, !dbg !385

25:                                               ; preds = %22
  %26 = udiv i32 %5, 100, !dbg !386
    #dbg_value(i32 %26, !331, !DIExpression(), !351)
  %27 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !387
  tail call void @HudSprite_Show(ptr noundef %27, i32 noundef 1) #4, !dbg !389
  tail call void @HudSprite_SetRect(ptr noundef %27, i32 noundef 0, i32 noundef 32, i32 noundef -32, i32 noundef 0) #4, !dbg !390
  %28 = shl nuw nsw i32 %26, 5, !dbg !391
  %29 = and i32 %28, 96, !dbg !391
  %30 = add nuw nsw i32 %29, 32, !dbg !392
  %31 = udiv i32 %5, 400, !dbg !393
  %32 = shl nuw nsw i32 %31, 5, !dbg !394
  %33 = add nuw nsw i32 %32, 32, !dbg !395
  tail call void @HudSprite_SetUv(ptr noundef %27, i32 noundef %29, i32 noundef %30, i32 noundef %32, i32 noundef %33) #4, !dbg !396
    #dbg_value(i32 11, !326, !DIExpression(), !351)
  %34 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !397
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 4, !dbg !398
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !398
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 56, !dbg !399
    #dbg_value(ptr addrspace(271) %37, !330, !DIExpression(), !351)
    #dbg_value(i32 100, !337, !DIExpression(), !400)
    #dbg_value(i32 10, !339, !DIExpression(), !400)
  %38 = urem i32 %5, 100, !dbg !401
    #dbg_value(i32 poison, !331, !DIExpression(), !351)
  br label %49, !dbg !402

39:                                               ; preds = %22
  %40 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !404
  tail call void @HudSprite_Show(ptr noundef %40, i32 noundef 0) #4, !dbg !406
    #dbg_value(i32 0, !326, !DIExpression(), !351)
  %41 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !397
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 4, !dbg !398
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !398
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 56, !dbg !407
    #dbg_value(ptr addrspace(271) %44, !330, !DIExpression(), !351)
    #dbg_value(i32 100, !337, !DIExpression(), !400)
    #dbg_value(i32 10, !339, !DIExpression(), !400)
  %45 = urem i32 %5, 100, !dbg !401
    #dbg_value(i32 poison, !331, !DIExpression(), !351)
  %46 = icmp samesign ult i32 %45, 10
  br i1 %46, label %47, label %49, !dbg !408

47:                                               ; preds = %39
  %48 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !409
  tail call void @HudSprite_Show(ptr noundef %48, i32 noundef 0) #4, !dbg !411
  br label %66, !dbg !412

49:                                               ; preds = %25, %39
  %50 = phi i32 [ %38, %25 ], [ %45, %39 ]
  %51 = phi ptr addrspace(271) [ %37, %25 ], [ %44, %39 ]
  %52 = phi i32 [ 11, %25 ], [ 0, %39 ]
  %53 = trunc nuw nsw i32 %50 to i8, !dbg !413
  %54 = udiv i8 %53, 10, !dbg !413
  %55 = zext nneg i8 %54 to i32, !dbg !413
    #dbg_value(i32 %55, !331, !DIExpression(), !351)
  %56 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !414
  tail call void @HudSprite_Show(ptr noundef %56, i32 noundef 1) #4, !dbg !416
  %57 = or disjoint i32 %52, 32, !dbg !417
  tail call void @HudSprite_SetRect(ptr noundef %56, i32 noundef %52, i32 noundef %57, i32 noundef -32, i32 noundef 0) #4, !dbg !418
  %58 = shl nuw nsw i32 %55, 5, !dbg !419
  %59 = and i32 %58, 96, !dbg !419
  %60 = add nuw nsw i32 %59, 32, !dbg !420
  %61 = udiv i8 %53, 40, !dbg !421
  %62 = shl nuw nsw i8 %61, 5, !dbg !422
  %63 = zext nneg i8 %62 to i32, !dbg !422
  %64 = add nuw nsw i32 %63, 32, !dbg !423
  tail call void @HudSprite_SetUv(ptr noundef %56, i32 noundef %59, i32 noundef %60, i32 noundef %63, i32 noundef %64) #4, !dbg !424
  %65 = add nuw nsw i32 %52, 11, !dbg !425
    #dbg_value(i32 %65, !326, !DIExpression(), !351)
  br label %66

66:                                               ; preds = %49, %47
  %67 = phi i32 [ 0, %47 ], [ %65, %49 ], !dbg !351
    #dbg_value(i32 %67, !326, !DIExpression(), !351)
  %68 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !426
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 4, !dbg !427
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !427
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 28, !dbg !428
    #dbg_value(ptr addrspace(271) %71, !330, !DIExpression(), !351)
    #dbg_value(i32 10, !340, !DIExpression(), !429)
  %72 = urem i32 %5, 10, !dbg !430
    #dbg_value(i32 %72, !331, !DIExpression(), !351)
  %73 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !431
  tail call void @HudSprite_Show(ptr noundef %73, i32 noundef 1) #4, !dbg !432
  %74 = add nuw nsw i32 %67, 32, !dbg !433
  tail call void @HudSprite_SetRect(ptr noundef %73, i32 noundef %67, i32 noundef %74, i32 noundef -32, i32 noundef 0) #4, !dbg !434
  %75 = shl nuw nsw i32 %72, 5, !dbg !435
  %76 = and i32 %75, 96, !dbg !435
  %77 = add nuw nsw i32 %76, 32, !dbg !436
  %78 = shl nuw nsw i32 %72, 3, !dbg !437
  %79 = and i32 %78, 96, !dbg !437
  %80 = add nuw nsw i32 %79, 32, !dbg !438
  tail call void @HudSprite_SetUv(ptr noundef %73, i32 noundef %76, i32 noundef %77, i32 noundef %79, i32 noundef %80) #4, !dbg !439
  %81 = lshr i32 %74, 1, !dbg !440
  %82 = sub nsw i32 0, %81, !dbg !440
    #dbg_value(i32 %82, !332, !DIExpression(), !351)
    #dbg_value(i32 %82, !342, !DIExpression(), !441)
  %83 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !442
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 4, !dbg !443
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !443
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 28, !dbg !444
    #dbg_value(ptr addrspace(271) %86, !344, !DIExpression(), !441)
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !445
  tail call void @HudSprite_Move(ptr noundef %87, i32 noundef %82, i32 noundef 0) #4, !dbg !446
  %88 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !447
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 4, !dbg !448
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !448
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 56, !dbg !447
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !449
  tail call void @HudSprite_Move(ptr noundef %92, i32 noundef %82, i32 noundef 0) #4, !dbg !450
  %93 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !451
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 4, !dbg !452
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !452
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 84, !dbg !451
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !453
  tail call void @HudSprite_Move(ptr noundef %97, i32 noundef %82, i32 noundef 0) #4, !dbg !454
  br label %98

98:                                               ; preds = %66, %9
  %99 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !455
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 68, !dbg !456
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !456
  %102 = icmp eq i32 %101, 0, !dbg !457
  br i1 %102, label %167, label %103, !dbg !458

103:                                              ; preds = %98
  %104 = icmp ult i32 %5, 4, !dbg !459
  br i1 %104, label %105, label %139, !dbg !460

105:                                              ; preds = %103
    #dbg_value(i32 0, !345, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !461)
    #dbg_value(i32 16, !345, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !461)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 16, !dbg !462
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !462
  %108 = icmp eq i32 %5, %107, !dbg !464
  br i1 %108, label %112, label %109, !dbg !465

109:                                              ; preds = %105
  %110 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !466
  tail call void @Ramp_Start(ptr noundef %110, float noundef 5.000000e-01, float noundef 1.000000e+00, float noundef 0.000000e+00) #4, !dbg !468
  %111 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !469
  br label %112, !dbg !470

112:                                              ; preds = %109, %105
  %113 = phi ptr addrspace(271) [ %111, %109 ], [ %99, %105 ], !dbg !469
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 36, !dbg !471
  %115 = load float, ptr addrspace(271) %114, align 4, !dbg !471
  %116 = fadd float %115, 1.000000e+00, !dbg !472
    #dbg_value(float %116, !350, !DIExpression(), !461)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 4, !dbg !473
  %118 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !473
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 28, !dbg !474
    #dbg_value(ptr addrspace(271) %119, !330, !DIExpression(), !351)
  %120 = addrspacecast ptr addrspace(271) %119 to ptr, !dbg !475
  tail call void @HudSprite_SetTex(ptr noundef %120, i32 noundef 0, i32 noundef 2) #4, !dbg !476
  tail call void @HudSprite_Move(ptr noundef %120, i32 noundef 0, i32 noundef 16) #4, !dbg !477
  tail call void @HudSprite_Scale(ptr noundef %120, float noundef %116, float noundef %116) #4, !dbg !478
  tail call void @HudSprite_Move(ptr noundef %120, i32 noundef 0, i32 noundef -16) #4, !dbg !479
  %121 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !480
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 4, !dbg !481
  %123 = load ptr addrspace(271), ptr addrspace(271) %122, align 4, !dbg !481
  %124 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 56, !dbg !482
    #dbg_value(ptr addrspace(271) %124, !330, !DIExpression(), !351)
  %125 = addrspacecast ptr addrspace(271) %124 to ptr, !dbg !483
  tail call void @HudSprite_SetTex(ptr noundef %125, i32 noundef 0, i32 noundef 2) #4, !dbg !484
  tail call void @HudSprite_Move(ptr noundef %125, i32 noundef 0, i32 noundef 16) #4, !dbg !485
  tail call void @HudSprite_Scale(ptr noundef %125, float noundef %116, float noundef %116) #4, !dbg !486
  tail call void @HudSprite_Move(ptr noundef %125, i32 noundef 0, i32 noundef -16) #4, !dbg !487
  %126 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !488
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 4, !dbg !489
  %128 = load ptr addrspace(271), ptr addrspace(271) %127, align 4, !dbg !489
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 84, !dbg !490
    #dbg_value(ptr addrspace(271) %129, !330, !DIExpression(), !351)
  %130 = addrspacecast ptr addrspace(271) %129 to ptr, !dbg !491
  tail call void @HudSprite_SetTex(ptr noundef %130, i32 noundef 0, i32 noundef 2) #4, !dbg !492
  tail call void @HudSprite_Move(ptr noundef %130, i32 noundef 0, i32 noundef 16) #4, !dbg !493
  tail call void @HudSprite_Scale(ptr noundef %130, float noundef %116, float noundef %116) #4, !dbg !494
  tail call void @HudSprite_Move(ptr noundef %130, i32 noundef 0, i32 noundef -16) #4, !dbg !495
  %131 = tail call ptr @Battle_GetWork() #4, !dbg !496
  %132 = getelementptr inbounds nuw i8, ptr %131, i64 6640, !dbg !498
  %133 = load i64, ptr %132, align 8, !dbg !498
  %134 = and i64 %133, 256, !dbg !499
  %135 = icmp eq i64 %134, 0, !dbg !500
  br i1 %135, label %136, label %182, !dbg !501

136:                                              ; preds = %112
  %137 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !502
  %138 = tail call i32 @Ramp_Step(ptr noundef %137) #4, !dbg !504
  br label %182, !dbg !505

139:                                              ; preds = %103
  %140 = icmp ult i32 %5, 10, !dbg !506
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 4, !dbg !508
  %142 = load ptr addrspace(271), ptr addrspace(271) %141, align 4, !dbg !508
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 28, !dbg !508
  %144 = addrspacecast ptr addrspace(271) %143 to ptr, !dbg !508
  br i1 %140, label %145, label %156, !dbg !509

145:                                              ; preds = %139
  tail call void @HudSprite_SetTex(ptr noundef %144, i32 noundef 0, i32 noundef 1) #4, !dbg !510
  %146 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !512
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 4, !dbg !513
  %148 = load ptr addrspace(271), ptr addrspace(271) %147, align 4, !dbg !513
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 56, !dbg !512
  %150 = addrspacecast ptr addrspace(271) %149 to ptr, !dbg !514
  tail call void @HudSprite_SetTex(ptr noundef %150, i32 noundef 0, i32 noundef 1) #4, !dbg !515
  %151 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !516
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 4, !dbg !517
  %153 = load ptr addrspace(271), ptr addrspace(271) %152, align 4, !dbg !517
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %153, i32 84, !dbg !516
  %155 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !518
  tail call void @HudSprite_SetTex(ptr noundef %155, i32 noundef 0, i32 noundef 1) #4, !dbg !519
  br label %182, !dbg !520

156:                                              ; preds = %139
  tail call void @HudSprite_SetTex(ptr noundef %144, i32 noundef 0, i32 noundef 0) #4, !dbg !521
  %157 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !523
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 4, !dbg !524
  %159 = load ptr addrspace(271), ptr addrspace(271) %158, align 4, !dbg !524
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 56, !dbg !523
  %161 = addrspacecast ptr addrspace(271) %160 to ptr, !dbg !525
  tail call void @HudSprite_SetTex(ptr noundef %161, i32 noundef 0, i32 noundef 0) #4, !dbg !526
  %162 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !527
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 4, !dbg !528
  %164 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !528
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 84, !dbg !527
  %166 = addrspacecast ptr addrspace(271) %165 to ptr, !dbg !529
  tail call void @HudSprite_SetTex(ptr noundef %166, i32 noundef 0, i32 noundef 0) #4, !dbg !530
  br label %182

167:                                              ; preds = %98
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 4, !dbg !531
  %169 = load ptr addrspace(271), ptr addrspace(271) %168, align 4, !dbg !531
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %169, i32 28, !dbg !533
  %171 = addrspacecast ptr addrspace(271) %170 to ptr, !dbg !534
  tail call void @HudSprite_SetTex(ptr noundef %171, i32 noundef 0, i32 noundef 0) #4, !dbg !535
  %172 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !536
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 4, !dbg !537
  %174 = load ptr addrspace(271), ptr addrspace(271) %173, align 4, !dbg !537
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 56, !dbg !536
  %176 = addrspacecast ptr addrspace(271) %175 to ptr, !dbg !538
  tail call void @HudSprite_SetTex(ptr noundef %176, i32 noundef 0, i32 noundef 0) #4, !dbg !539
  %177 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !540
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 4, !dbg !541
  %179 = load ptr addrspace(271), ptr addrspace(271) %178, align 4, !dbg !541
  %180 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 84, !dbg !540
  %181 = addrspacecast ptr addrspace(271) %180 to ptr, !dbg !542
  tail call void @HudSprite_SetTex(ptr noundef %181, i32 noundef 0, i32 noundef 0) #4, !dbg !543
  br label %182

182:                                              ; preds = %112, %136, %156, %145, %167
  %183 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !544
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 4, !dbg !545
  %185 = load ptr addrspace(271), ptr addrspace(271) %184, align 4, !dbg !545
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 28, !dbg !544
  %187 = addrspacecast ptr addrspace(271) %186 to ptr, !dbg !546
  tail call void @HudSprite_Move(ptr noundef %187, i32 noundef -2, i32 noundef 4) #4, !dbg !547
  %188 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !548
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 4, !dbg !549
  %190 = load ptr addrspace(271), ptr addrspace(271) %189, align 4, !dbg !549
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 56, !dbg !548
  %192 = addrspacecast ptr addrspace(271) %191 to ptr, !dbg !550
  tail call void @HudSprite_Move(ptr noundef %192, i32 noundef -2, i32 noundef 4) #4, !dbg !551
  %193 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !552
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 4, !dbg !553
  %195 = load ptr addrspace(271), ptr addrspace(271) %194, align 4, !dbg !553
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 84, !dbg !552
  %197 = addrspacecast ptr addrspace(271) %196 to ptr, !dbg !554
  tail call void @HudSprite_Move(ptr noundef %197, i32 noundef -2, i32 noundef 4) #4, !dbg !555
  %198 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !556
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 4, !dbg !557
  %200 = load ptr addrspace(271), ptr addrspace(271) %199, align 4, !dbg !557
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 140, !dbg !556
  %202 = addrspacecast ptr addrspace(271) %201 to ptr, !dbg !558
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 72, !dbg !559
  %204 = load i32, ptr addrspace(271) %203, align 4, !dbg !559
  tail call void @HudSprite_Show(ptr noundef %202, i32 noundef %204) #4, !dbg !560
  ret void, !dbg !561
}

; Function Attrs: noimplicitfloat
declare !dbg !562 dso_local void @HudSprite_Show(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !566 dso_local void @HudSprite_SetRect(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !569 dso_local void @HudSprite_SetUv(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !570 dso_local void @HudSprite_Move(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !573 dso_local void @Ramp_Start(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !576 dso_local void @HudSprite_SetTex(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !577 dso_local void @HudSprite_Scale(ptr noundef, float noundef, float noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTimer_Draw(ptr noundef readonly captures(none) %0) #0 !dbg !580 {
    #dbg_value(ptr %0, !582, !DIExpression(), !588)
  %2 = tail call ptr @getenv(ptr noundef nonnull @.str) #4, !dbg !589
  %3 = icmp eq ptr %2, null, !dbg !590
  br i1 %3, label %4, label %10, !dbg !591

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 32
    #dbg_value(i32 0, !583, !DIExpression(), !588)
  %6 = load i32, ptr %5, align 4, !dbg !592
  %7 = icmp eq i32 %6, 0, !dbg !594
  br i1 %7, label %59, label %8, !dbg !595

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 36
  br label %47, !dbg !595

10:                                               ; preds = %1
  %11 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !596
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !597
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !598
    #dbg_value(i32 %13, !584, !DIExpression(), !599)
  %14 = icmp ult i32 %13, 4, !dbg !600
  br i1 %14, label %15, label %20, !dbg !600

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36, !dbg !601
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !601
  %18 = fmul float %17, 2.550000e+02, !dbg !602
  %19 = fptosi float %18 to i32, !dbg !603
  br label %20, !dbg !604

20:                                               ; preds = %10, %15
  %21 = phi i32 [ %19, %15 ], [ 0, %10 ], !dbg !605
    #dbg_value(i32 %21, !587, !DIExpression(), !599)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !606
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !606
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 20, !dbg !607
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !607
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 68, !dbg !608
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !608
  %28 = icmp eq i32 %27, 0, !dbg !609
  %29 = zext i1 %28 to i32, !dbg !609
  tail call void @Port_EsenciaClock(i32 noundef %13, i32 noundef %25, i32 noundef %21, i32 noundef %29) #4, !dbg !610
    #dbg_value(i32 5, !583, !DIExpression(), !588)
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 32
  %31 = load i32, ptr %30, align 4, !dbg !611
  %32 = icmp ugt i32 %31, 5, !dbg !613
  br i1 %32, label %33, label %59, !dbg !614

33:                                               ; preds = %20
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 36
  br label %35, !dbg !614

35:                                               ; preds = %33, %35
  %36 = phi i32 [ 5, %33 ], [ %44, %35 ]
    #dbg_value(i32 %36, !583, !DIExpression(), !588)
  %37 = load ptr addrspace(271), ptr %34, align 4, !dbg !615
  %38 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %37, i32 %36, !dbg !617
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !617
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !617
  %41 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !618
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !619
  %43 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !618
  tail call void @HudSprite_Draw(ptr noundef %40, ptr noundef %43, i32 noundef 0) #4, !dbg !620
  %44 = add nuw i32 %36, 1, !dbg !621
    #dbg_value(i32 %44, !583, !DIExpression(), !588)
  %45 = load i32, ptr %30, align 4, !dbg !611
  %46 = icmp ult i32 %44, %45, !dbg !622
  br i1 %46, label %35, label %59, !dbg !623, !llvm.loop !624

47:                                               ; preds = %8, %47
  %48 = phi i32 [ 0, %8 ], [ %56, %47 ]
    #dbg_value(i32 %48, !583, !DIExpression(), !588)
  %49 = load ptr addrspace(271), ptr %9, align 4, !dbg !627
  %50 = getelementptr inbounds nuw ptr addrspace(271), ptr addrspace(271) %49, i32 %48, !dbg !629
  %51 = load ptr addrspace(271), ptr addrspace(271) %50, align 4, !dbg !629
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !629
  %53 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !630
  %54 = load ptr addrspace(271), ptr addrspace(271) %53, align 4, !dbg !631
  %55 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !630
  tail call void @HudSprite_Draw(ptr noundef %52, ptr noundef %55, i32 noundef 0) #4, !dbg !632
  %56 = add nuw i32 %48, 1, !dbg !633
    #dbg_value(i32 %56, !583, !DIExpression(), !588)
  %57 = load i32, ptr %5, align 4, !dbg !592
  %58 = icmp ult i32 %56, %57, !dbg !634
  br i1 %58, label %47, label %59, !dbg !635, !llvm.loop !636

59:                                               ; preds = %35, %47, %20, %4
  ret void, !dbg !639
}

; Function Attrs: noimplicitfloat
declare !dbg !640 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !647 dso_local void @Port_EsenciaClock(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !650 dso_local void @HudSprite_Draw(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTimer_SlideOut(float noundef %0) local_unnamed_addr #0 !dbg !654 {
    #dbg_value(float %0, !658, !DIExpression(), !659)
  %2 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !660
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 44, !dbg !661
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !662
  tail call void @Ramp_Start(ptr noundef %4, float noundef %0, float noundef 0.000000e+00, float noundef 1.000000e+00) #4, !dbg !663
  ret void, !dbg !664
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTimer_SlideIn(float noundef %0) local_unnamed_addr #0 !dbg !665 {
    #dbg_value(float %0, !667, !DIExpression(), !668)
  %2 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !669
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 44, !dbg !670
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !671
  tail call void @Ramp_Start(ptr noundef %4, float noundef %0, float noundef 1.000000e+00, float noundef 0.000000e+00) #4, !dbg !672
  ret void, !dbg !673
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTimer_Init(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !674 {
    #dbg_value(ptr %0, !679, !DIExpression(), !683)
    #dbg_value(ptr %1, !680, !DIExpression(), !683)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 76, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !684
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !685
  store ptr addrspace(271) %4, ptr @gHudTimer, align 4, !dbg !686
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 76) #4, !dbg !687
  %6 = tail call ptr @Heap_Alloc(i32 noundef 168, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !688
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !689
  %8 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !690
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !691
  store ptr addrspace(271) %7, ptr addrspace(271) %9, align 4, !dbg !692
  %10 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !693
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !694
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !694
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !693
  %14 = tail call ptr @memset(ptr noundef %13, i32 noundef 0, i32 noundef 168) #4, !dbg !695
  %15 = tail call ptr @Heap_Alloc(i32 noundef 112, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !696
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !697
  %17 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !698
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !699
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !700
  %19 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !701
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !702
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !702
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !701
  %23 = tail call ptr @memset(ptr noundef %22, i32 noundef 0, i32 noundef 112) #4, !dbg !703
  %24 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !704
  %25 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !705
  store ptr addrspace(271) %24, ptr addrspace(271) %25, align 4, !dbg !706
  %26 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !707
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 4, !dbg !708
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !708
    #dbg_value(ptr addrspace(271) %28, !681, !DIExpression(), !683)
  %29 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !709
  tail call void @HudSprite_InitTex(ptr noundef %29, ptr noundef %1, i32 noundef 3, i32 noundef 0) #4, !dbg !710
  tail call void @HudSprite_SetRect(ptr noundef %29, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 30) #4, !dbg !711
  tail call void @HudSprite_SetUv(ptr noundef %29, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 30) #4, !dbg !712
  tail call void @HudSprite_Center(ptr noundef %29) #4, !dbg !713
  tail call void @HudSprite_Move(ptr noundef %29, i32 noundef 0, i32 noundef -7) #4, !dbg !714
  %30 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !715
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 4, !dbg !716
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !716
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 28, !dbg !717
    #dbg_value(ptr addrspace(271) %33, !681, !DIExpression(), !683)
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !718
  tail call void @HudSprite_InitTex(ptr noundef %34, ptr noundef %1, i32 noundef 0, i32 noundef 0) #4, !dbg !719
  tail call void @HudSprite_SetRect(ptr noundef %34, i32 noundef -10, i32 noundef 22, i32 noundef -16, i32 noundef 16) #4, !dbg !720
  tail call void @HudSprite_SetUv(ptr noundef %34, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #4, !dbg !721
  %35 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !722
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !723
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !723
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 140, !dbg !724
    #dbg_value(ptr addrspace(271) %38, !681, !DIExpression(), !683)
  %39 = addrspacecast ptr addrspace(271) %38 to ptr, !dbg !725
  tail call void @HudSprite_InitTex(ptr noundef %39, ptr noundef %1, i32 noundef 5, i32 noundef 0) #4, !dbg !726
  tail call void @HudSprite_Center(ptr noundef %39) #4, !dbg !727
  tail call void @HudSprite_Move(ptr noundef %39, i32 noundef 0, i32 noundef 16) #4, !dbg !728
  %40 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !729
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 4, !dbg !730
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !730
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 56, !dbg !731
    #dbg_value(ptr addrspace(271) %43, !681, !DIExpression(), !683)
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !732
  tail call void @HudSprite_InitTex(ptr noundef %44, ptr noundef %1, i32 noundef 0, i32 noundef 0) #4, !dbg !733
  tail call void @HudSprite_SetRect(ptr noundef %44, i32 noundef -22, i32 noundef 10, i32 noundef -16, i32 noundef 16) #4, !dbg !734
  tail call void @HudSprite_SetUv(ptr noundef %44, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #4, !dbg !735
  %45 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !736
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 4, !dbg !737
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !737
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 84, !dbg !738
    #dbg_value(ptr addrspace(271) %48, !681, !DIExpression(), !683)
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !739
  tail call void @HudSprite_InitTex(ptr noundef %49, ptr noundef %1, i32 noundef 0, i32 noundef 0) #4, !dbg !740
  tail call void @HudSprite_SetRect(ptr noundef %49, i32 noundef -22, i32 noundef 10, i32 noundef -16, i32 noundef 16) #4, !dbg !741
  tail call void @HudSprite_SetUv(ptr noundef %49, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #4, !dbg !742
  %50 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !743
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 4, !dbg !744
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !744
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 112, !dbg !745
    #dbg_value(ptr addrspace(271) %53, !681, !DIExpression(), !683)
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !746
  tail call void @HudSprite_InitTex(ptr noundef %54, ptr noundef %1, i32 noundef 4, i32 noundef 0) #4, !dbg !747
  tail call void @HudSprite_Center(ptr noundef %54) #4, !dbg !748
  tail call void @HudSprite_Show(ptr noundef %54, i32 noundef 0) #4, !dbg !749
  tail call void @HudSprite_Move(ptr noundef %54, i32 noundef 0, i32 noundef 26) #4, !dbg !750
  %55 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !751
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 8, !dbg !752
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !752
    #dbg_value(ptr addrspace(271) %57, !682, !DIExpression(DW_OP_plus_uconst, 56, DW_OP_stack_value), !683)
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 72, !dbg !753
  store i32 256, ptr addrspace(271) %58, align 4, !dbg !754
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 76, !dbg !755
  store i32 37, ptr addrspace(271) %59, align 4, !dbg !756
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 88, !dbg !757
  store i32 6, ptr addrspace(271) %60, align 4, !dbg !758
  %61 = tail call ptr @Heap_Alloc(i32 noundef 24, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !759
  %62 = addrspacecast ptr %61 to ptr addrspace(271), !dbg !760
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 92, !dbg !761
  store ptr addrspace(271) %62, ptr addrspace(271) %63, align 4, !dbg !762
  %64 = load i32, ptr addrspace(271) %60, align 4, !dbg !763
  %65 = shl i32 %64, 2, !dbg !764
  %66 = tail call ptr @memset(ptr noundef %61, i32 noundef 0, i32 noundef %65) #4, !dbg !765
  %67 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !766
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 4, !dbg !767
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !767
  %70 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !768
  store ptr addrspace(271) %69, ptr addrspace(271) %70, align 4, !dbg !769
  %71 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !770
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 4, !dbg !771
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !771
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 28, !dbg !772
  %75 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !773
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 4, !dbg !774
  store ptr addrspace(271) %74, ptr addrspace(271) %76, align 4, !dbg !775
  %77 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !776
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 4, !dbg !777
  %79 = load ptr addrspace(271), ptr addrspace(271) %78, align 4, !dbg !777
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 56, !dbg !778
  %81 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !779
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 8, !dbg !780
  store ptr addrspace(271) %80, ptr addrspace(271) %82, align 4, !dbg !781
  %83 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !782
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 4, !dbg !783
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !783
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 84, !dbg !784
  %87 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !785
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 12, !dbg !786
  store ptr addrspace(271) %86, ptr addrspace(271) %88, align 4, !dbg !787
  %89 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !788
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 4, !dbg !789
  %91 = load ptr addrspace(271), ptr addrspace(271) %90, align 4, !dbg !789
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 112, !dbg !790
  %93 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !791
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 16, !dbg !792
  store ptr addrspace(271) %92, ptr addrspace(271) %94, align 4, !dbg !793
  %95 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !794
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 4, !dbg !795
  %97 = load ptr addrspace(271), ptr addrspace(271) %96, align 4, !dbg !795
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 140, !dbg !796
  %99 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !797
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 20, !dbg !798
  store ptr addrspace(271) %98, ptr addrspace(271) %100, align 4, !dbg !799
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 104, !dbg !800
  store ptr addrspace(271) addrspacecast (ptr @HudTimer_UpdateDigits to ptr addrspace(271)), ptr addrspace(271) %101, align 4, !dbg !801
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 108, !dbg !802
  store ptr addrspace(271) addrspacecast (ptr @HudTimer_Draw to ptr addrspace(271)), ptr addrspace(271) %102, align 4, !dbg !803
  %103 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !804
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 8, !dbg !805
  %105 = load ptr addrspace(271), ptr addrspace(271) %104, align 4, !dbg !805
    #dbg_value(ptr addrspace(271) %105, !682, !DIExpression(), !683)
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 16, !dbg !806
  store i32 0, ptr addrspace(271) %106, align 4, !dbg !807
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 20, !dbg !808
  store i32 0, ptr addrspace(271) %107, align 4, !dbg !809
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 40, !dbg !810
  store i32 1, ptr addrspace(271) %108, align 4, !dbg !811
  %109 = tail call ptr @Heap_Alloc(i32 noundef 4, i32 noundef 32, i32 noundef 0, i32 noundef 2) #4, !dbg !812
  %110 = addrspacecast ptr %109 to ptr addrspace(271), !dbg !813
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 44, !dbg !814
  store ptr addrspace(271) %110, ptr addrspace(271) %111, align 4, !dbg !815
  %112 = load i32, ptr addrspace(271) %108, align 4, !dbg !816
  %113 = shl i32 %112, 2, !dbg !817
  %114 = tail call ptr @memset(ptr noundef %109, i32 noundef 0, i32 noundef %113) #4, !dbg !818
  %115 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !819
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 8, !dbg !820
  %117 = load ptr addrspace(271), ptr addrspace(271) %116, align 4, !dbg !820
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 56, !dbg !821
  %119 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !822
  store ptr addrspace(271) %118, ptr addrspace(271) %119, align 4, !dbg !823
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 48, !dbg !824
  store ptr addrspace(271) addrspacecast (ptr @HudTimer_UpdateRoot to ptr addrspace(271)), ptr addrspace(271) %120, align 4, !dbg !825
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 52, !dbg !826
  store ptr addrspace(271) null, ptr addrspace(271) %121, align 4, !dbg !827
  %122 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !828
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 8, !dbg !829
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !829
  store ptr addrspace(271) %124, ptr %0, align 4, !dbg !830
  ret void, !dbg !831
}

; Function Attrs: noimplicitfloat
declare !dbg !832 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !837 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !840 dso_local void @HudSprite_InitTex(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !843 dso_local void @HudSprite_Center(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTimer_Term() local_unnamed_addr #0 !dbg !846 {
  %1 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !849
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !851
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !851
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !852
  br i1 %4, label %8, label %5, !dbg !853

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !854
  tail call void @Heap_Free(ptr noundef %6) #4, !dbg !856
  %7 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !857
  br label %8, !dbg !861

8:                                                ; preds = %5, %0
  %9 = phi ptr addrspace(271) [ %7, %5 ], [ %1, %0 ], !dbg !857
    #dbg_value(i32 0, !848, !DIExpression(), !862)
    #dbg_value(i32 0, !848, !DIExpression(), !862)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !863
  %11 = load ptr addrspace(271), ptr addrspace(271) %10, align 4, !dbg !863
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36, !dbg !864
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !864
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !865
  br i1 %14, label %20, label %15, !dbg !866

15:                                               ; preds = %8
  %16 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !867
  tail call void @Heap_Free(ptr noundef %16) #4, !dbg !869
  %17 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !870
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8
  %19 = load ptr addrspace(271), ptr addrspace(271) %18, align 4, !dbg !872
  br label %20, !dbg !873

20:                                               ; preds = %15, %8
  %21 = phi ptr addrspace(271) [ %19, %15 ], [ %11, %8 ], !dbg !872
  %22 = phi ptr addrspace(271) [ %17, %15 ], [ %9, %8 ], !dbg !870
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 44, !dbg !874
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !874
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !875
  br i1 %25, label %31, label %26, !dbg !876

26:                                               ; preds = %20
  %27 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !877
  tail call void @Heap_Free(ptr noundef %27) #4, !dbg !879
  %28 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !857
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 8
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !863
  br label %31, !dbg !880

31:                                               ; preds = %20, %26
  %32 = phi ptr addrspace(271) [ %21, %20 ], [ %30, %26 ], !dbg !863
  %33 = phi ptr addrspace(271) [ %22, %20 ], [ %28, %26 ], !dbg !857
    #dbg_value(i32 1, !848, !DIExpression(), !862)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 92, !dbg !864
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !864
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !881
  br i1 %36, label %42, label %37, !dbg !882

37:                                               ; preds = %31
  %38 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !867
  tail call void @Heap_Free(ptr noundef %38) #4, !dbg !869
  %39 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !870
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 8
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !872
  br label %42, !dbg !873

42:                                               ; preds = %37, %31
  %43 = phi ptr addrspace(271) [ %41, %37 ], [ %32, %31 ], !dbg !872
  %44 = phi ptr addrspace(271) [ %39, %37 ], [ %33, %31 ], !dbg !870
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 100, !dbg !874
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !874
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !883
  br i1 %47, label %53, label %48, !dbg !884

48:                                               ; preds = %42
  %49 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !877
  tail call void @Heap_Free(ptr noundef %49) #4, !dbg !879
  %50 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !885
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 8
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !887
  br label %53, !dbg !880

53:                                               ; preds = %48, %42
  %54 = phi ptr addrspace(271) [ %52, %48 ], [ %43, %42 ], !dbg !887
  %55 = phi ptr addrspace(271) [ %50, %48 ], [ %44, %42 ], !dbg !885
    #dbg_value(i32 2, !848, !DIExpression(), !862)
  %56 = icmp eq ptr addrspace(271) %54, null, !dbg !888
  br i1 %56, label %60, label %57, !dbg !889

57:                                               ; preds = %53
  %58 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !890
  tail call void @Heap_Free(ptr noundef %58) #4, !dbg !892
  %59 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !893
  br label %60, !dbg !895

60:                                               ; preds = %57, %53
  %61 = phi ptr addrspace(271) [ %59, %57 ], [ %55, %53 ], !dbg !893
  %62 = icmp eq ptr addrspace(271) %61, null, !dbg !896
  br i1 %62, label %65, label %63, !dbg !897

63:                                               ; preds = %60
  %64 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !898
  tail call void @Heap_Free(ptr noundef %64) #4, !dbg !900
  br label %65, !dbg !901

65:                                               ; preds = %63, %60
  ret void, !dbg !902
}

; Function Attrs: noimplicitfloat
declare !dbg !903 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTimer_SetTime(i32 noundef %0) local_unnamed_addr #0 !dbg !906 {
    #dbg_value(i32 %0, !910, !DIExpression(), !912)
  %2 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !913
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !914
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !915
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !916
  store i32 %4, ptr addrspace(271) %5, align 4, !dbg !917
  %6 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !918
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !919
  store i32 %0, ptr addrspace(271) %7, align 4, !dbg !920
  %8 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !921
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 68, !dbg !922
  store i32 1, ptr addrspace(271) %9, align 4, !dbg !923
  %10 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !924
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !925
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !925
    #dbg_value(ptr addrspace(271) %12, !911, !DIExpression(), !912)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !926
  tail call void @HudSprite_SetRect(ptr noundef %13, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 30) #4, !dbg !927
  tail call void @HudSprite_SetUv(ptr noundef %13, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 30) #4, !dbg !928
  tail call void @HudSprite_Center(ptr noundef %13) #4, !dbg !929
  tail call void @HudSprite_Move(ptr noundef %13, i32 noundef 0, i32 noundef -7) #4, !dbg !930
  %14 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !931
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 4, !dbg !932
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !932
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 112, !dbg !931
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !933
  tail call void @HudSprite_Show(ptr noundef %18, i32 noundef 0) #4, !dbg !934
  ret void, !dbg !935
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTimer_SetCount(i32 noundef %0) local_unnamed_addr #0 !dbg !936 {
    #dbg_value(i32 %0, !938, !DIExpression(), !940)
  %2 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !941
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 16, !dbg !942
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !943
  %4 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !944
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !945
  store i32 %0, ptr addrspace(271) %5, align 4, !dbg !946
  %6 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !947
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 68, !dbg !948
  store i32 0, ptr addrspace(271) %7, align 4, !dbg !949
  %8 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !950
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !951
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !951
    #dbg_value(ptr addrspace(271) %10, !939, !DIExpression(), !940)
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !952
  tail call void @HudSprite_SetRect(ptr noundef %11, i32 noundef 0, i32 noundef 64, i32 noundef 0, i32 noundef 32) #4, !dbg !953
  tail call void @HudSprite_SetUv(ptr noundef %11, i32 noundef 0, i32 noundef 64, i32 noundef 32, i32 noundef 64) #4, !dbg !954
  tail call void @HudSprite_Center(ptr noundef %11) #4, !dbg !955
  tail call void @HudSprite_Move(ptr noundef %11, i32 noundef 0, i32 noundef -6) #4, !dbg !956
  %12 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !957
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 4, !dbg !958
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !958
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 112, !dbg !957
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !959
  tail call void @HudSprite_Show(ptr noundef %16, i32 noundef 1) #4, !dbg !960
  ret void, !dbg !961
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudTimer_ShowMark() local_unnamed_addr #2 !dbg !962 {
  %1 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !963
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 72, !dbg !964
  store i32 1, ptr addrspace(271) %2, align 4, !dbg !965
  ret void, !dbg !966
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudTimer_ShowMark2() local_unnamed_addr #2 !dbg !967 {
  %1 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !968
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 72, !dbg !969
  store i32 1, ptr addrspace(271) %2, align 4, !dbg !970
  ret void, !dbg !971
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudTimer_Reset() local_unnamed_addr #0 !dbg !972 {
  %1 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !973
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !974
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !975
  %3 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !976
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !977
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !978
  %5 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !979
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !980
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !981
  %7 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !982
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !983
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !984
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 24) #4, !dbg !985
  %11 = load ptr addrspace(271), ptr @gHudTimer, align 4, !dbg !986
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 44, !dbg !987
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !988
  %14 = tail call ptr @memset(ptr noundef %13, i32 noundef 0, i32 noundef 24) #4, !dbg !989
  ret void, !dbg !990
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #3

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!119, !120, !121, !122, !123, !124, !125}
!llvm.ident = !{!126}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gHudTimer", scope: !2, file: !13, line: 30, type: !18, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !10, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/battle/hud_e_c.c", directory: "/tmp/bt3")
!4 = !{!5, !8}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !9)
!9 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!10 = !{!0, !11}
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(scope: null, file: !13, line: 165, type: !14, isLocal: true, isDefinition: true)
!13 = !DIFile(filename: "src/battle/hud_e_c.c", directory: "/tmp/bt3")
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 176, elements: !16)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !{!17}
!17 = !DISubrange(count: 22)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudTimer", file: !20, line: 173, baseType: !21)
!20 = !DIFile(filename: "include/battle/hud_e.h", directory: "/tmp/bt3")
!21 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudTimer", file: !20, line: 162, size: 608, elements: !22)
!22 = !{!23, !49, !68, !103, !104, !105, !116, !117, !118}
!23 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !21, file: !20, line: 163, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudERes", file: !20, line: 64, baseType: !26)
!26 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudERes", file: !20, line: 60, size: 160, elements: !27)
!27 = !{!28, !29, !33}
!28 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !26, file: !20, line: 61, baseType: !8, size: 32)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !26, file: !20, line: 62, baseType: !30, size: 96, offset: 32)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 96, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 3)
!33 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !26, file: !20, line: 63, baseType: !34, size: 32, offset: 128)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudETex", file: !20, line: 57, baseType: !36)
!36 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudETex", file: !20, line: 53, size: 512, elements: !37)
!37 = !{!38, !44, !45}
!38 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !36, file: !20, line: 54, baseType: !39, size: 320)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 320, elements: !42)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !41)
!41 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!42 = !{!43}
!43 = !DISubrange(count: 40)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !36, file: !20, line: 55, baseType: !8, size: 32, offset: 320)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !36, file: !20, line: 56, baseType: !46, size: 160, offset: 352)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 160, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 20)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "spr", scope: !21, file: !20, line: 164, baseType: !50, size: 32, offset: 32)
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudESprite", file: !20, line: 26, baseType: !52)
!52 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudESprite", file: !20, line: 19, size: 224, elements: !53)
!53 = !{!54, !55, !58, !59, !63, !64, !65, !66, !67}
!54 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !52, file: !20, line: 20, baseType: !5, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !52, file: !20, line: 21, baseType: !56, size: 16, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !57)
!57 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "texSub", scope: !52, file: !20, line: 22, baseType: !56, size: 16, offset: 48)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !52, file: !20, line: 23, baseType: !60, size: 64, offset: 64)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !56, size: 64, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 4)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !52, file: !20, line: 24, baseType: !60, size: 64, offset: 128)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !52, file: !20, line: 25, baseType: !40, size: 8, offset: 192)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !52, file: !20, line: 25, baseType: !40, size: 8, offset: 200)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !52, file: !20, line: 25, baseType: !40, size: 8, offset: 208)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !52, file: !20, line: 25, baseType: !40, size: 8, offset: 216)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !21, file: !20, line: 166, baseType: !69, size: 32, offset: 64)
!69 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 32)
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudENode", file: !20, line: 50, baseType: !71)
!71 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudENode", file: !20, line: 29, size: 448, elements: !72)
!72 = !{!73, !82, !85, !86, !87, !88, !89, !90, !91, !92, !94, !95, !98, !102}
!73 = !DIDerivedType(tag: DW_TAG_member, scope: !71, file: !20, line: 30, baseType: !74, size: 32)
!74 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !71, file: !20, line: 30, size: 32, elements: !75)
!75 = !{!76, !77}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !74, file: !20, line: 31, baseType: !5, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_member, scope: !74, file: !20, line: 32, baseType: !78, size: 32)
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !74, file: !20, line: 32, size: 32, elements: !79)
!79 = !{!80, !81}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "hidden", scope: !78, file: !20, line: 33, baseType: !5, size: 1, flags: DIFlagBitField, extraData: i64 0)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "mirror", scope: !78, file: !20, line: 34, baseType: !5, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !71, file: !20, line: 37, baseType: !83, size: 32, offset: 32)
!83 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !84)
!84 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !71, file: !20, line: 38, baseType: !83, size: 32, offset: 64)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !71, file: !20, line: 39, baseType: !83, size: 32, offset: 96)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !71, file: !20, line: 40, baseType: !8, size: 32, offset: 128)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !71, file: !20, line: 41, baseType: !8, size: 32, offset: 160)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "ofsX", scope: !71, file: !20, line: 42, baseType: !8, size: 32, offset: 192)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "ofsY", scope: !71, file: !20, line: 43, baseType: !8, size: 32, offset: 224)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "sprCount", scope: !71, file: !20, line: 44, baseType: !5, size: 32, offset: 256)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "sprList", scope: !71, file: !20, line: 45, baseType: !93, size: 32, offset: 288)
!93 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !50, size: 32)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "childCount", scope: !71, file: !20, line: 46, baseType: !5, size: 32, offset: 320)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "childList", scope: !71, file: !20, line: 47, baseType: !96, size: 32, offset: 352)
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !97, size: 32)
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 32)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !71, file: !20, line: 48, baseType: !99, size: 32, offset: 384)
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !100, size: 32)
!100 = !DISubroutineType(types: !101)
!101 = !{null, null}
!102 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !71, file: !20, line: 49, baseType: !99, size: 32, offset: 416)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !21, file: !20, line: 167, baseType: !8, size: 32, offset: 96)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !21, file: !20, line: 168, baseType: !8, size: 32, offset: 128)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "pulse", scope: !21, file: !20, line: 169, baseType: !106, size: 192, offset: 160)
!106 = !DIDerivedType(tag: DW_TAG_typedef, name: "Ramp", file: !107, line: 37, baseType: !108)
!107 = !DIFile(filename: "include/sys/ramp.h", directory: "/tmp/bt3")
!108 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ramp", file: !107, line: 30, size: 192, elements: !109)
!109 = !{!110, !111, !112, !113, !114, !115}
!110 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !108, file: !107, line: 31, baseType: !8, size: 32)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !108, file: !107, line: 32, baseType: !8, size: 32, offset: 32)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !108, file: !107, line: 33, baseType: !83, size: 32, offset: 64)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !108, file: !107, line: 34, baseType: !83, size: 32, offset: 96)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !108, file: !107, line: 35, baseType: !83, size: 32, offset: 128)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !108, file: !107, line: 36, baseType: !83, size: 32, offset: 160)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "slide", scope: !21, file: !20, line: 170, baseType: !106, size: 192, offset: 352)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "isClock", scope: !21, file: !20, line: 171, baseType: !8, size: 32, offset: 544)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !21, file: !20, line: 172, baseType: !8, size: 32, offset: 576)
!119 = !{i32 7, !"Dwarf Version", i32 4}
!120 = !{i32 2, !"Debug Info Version", i32 3}
!121 = !{i32 1, !"wchar_size", i32 2}
!122 = !{i32 8, !"PIC Level", i32 2}
!123 = !{i32 7, !"uwtable", i32 2}
!124 = !{i32 1, !"MaxTLSAlign", i32 65536}
!125 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!126 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!127 = distinct !DISubprogram(name: "HudTimer_UpdateRoot", scope: !13, file: !13, line: 33, type: !128, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !131, keyInstructions: true)
!128 = !DISubroutineType(types: !129)
!129 = !{null, !130}
!130 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 64)
!131 = !{!132}
!132 = !DILocalVariable(name: "node", arg: 1, scope: !127, file: !13, line: 33, type: !130)
!133 = !DILocation(line: 0, scope: !127)
!134 = !DILocation(line: 34, column: 11, scope: !135)
!135 = distinct !DILexicalBlock(scope: !127, file: !13, line: 34, column: 9)
!136 = !DILocation(line: 34, column: 29, scope: !135)
!137 = !DILocation(line: 34, column: 35, scope: !135)
!138 = !DILocation(line: 34, column: 35, scope: !135, atomGroup: 1, atomRank: 2)
!139 = !DILocation(line: 34, column: 9, scope: !135, atomGroup: 1, atomRank: 1)
!140 = !DILocation(line: 35, column: 20, scope: !141)
!141 = distinct !DILexicalBlock(scope: !135, file: !13, line: 34, column: 45)
!142 = !DILocation(line: 35, column: 31, scope: !141)
!143 = !DILocation(line: 35, column: 19, scope: !141)
!144 = !DILocation(line: 35, column: 9, scope: !141)
!145 = !DILocation(line: 36, column: 5, scope: !141)
!146 = !DILocation(line: 37, column: 26, scope: !127)
!147 = !DILocation(line: 37, column: 43, scope: !127)
!148 = !DILocation(line: 37, column: 82, scope: !127)
!149 = !DILocation(line: 37, column: 59, scope: !127)
!150 = !DILocation(line: 37, column: 5, scope: !127)
!151 = !DILocation(line: 38, column: 1, scope: !127, atomGroup: 2, atomRank: 1)
!152 = !DISubprogram(name: "Battle_GetWork", scope: !153, file: !153, line: 263, type: !154, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!153 = !DIFile(filename: "include/battle/battle.h", directory: "/tmp/bt3")
!154 = !DISubroutineType(types: !155)
!155 = !{!156}
!156 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !157, size: 64)
!157 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !153, line: 260, baseType: !158)
!158 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !153, line: 252, size: 53248, elements: !159)
!159 = !{!160, !259, !269, !295, !312, !313, !314}
!160 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !158, file: !153, line: 253, baseType: !161, size: 11584)
!161 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !153, line: 210, baseType: !162)
!162 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !153, line: 201, size: 11584, elements: !163)
!163 = !{!164, !166, !167, !180, !195, !196, !257, !258}
!164 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !162, file: !153, line: 202, baseType: !165, size: 32)
!165 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 32, elements: !61)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !162, file: !153, line: 203, baseType: !8, size: 32, offset: 32)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !162, file: !153, line: 204, baseType: !168, size: 288, offset: 64)
!168 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !153, line: 189, baseType: !169)
!169 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !153, line: 179, size: 288, elements: !170)
!170 = !{!171, !172, !173, !174, !175, !176, !177, !178, !179}
!171 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !169, file: !153, line: 180, baseType: !8, size: 32)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !169, file: !153, line: 181, baseType: !8, size: 32, offset: 32)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !169, file: !153, line: 182, baseType: !8, size: 32, offset: 64)
!174 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !169, file: !153, line: 183, baseType: !8, size: 32, offset: 96)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !169, file: !153, line: 184, baseType: !8, size: 32, offset: 128)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !169, file: !153, line: 185, baseType: !8, size: 32, offset: 160)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !169, file: !153, line: 186, baseType: !8, size: 32, offset: 192)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !169, file: !153, line: 187, baseType: !8, size: 32, offset: 224)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !169, file: !153, line: 188, baseType: !8, size: 32, offset: 256)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !162, file: !153, line: 205, baseType: !181, size: 1152, offset: 352)
!181 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !153, line: 198, baseType: !182)
!182 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !153, line: 192, size: 1152, elements: !183)
!183 = !{!184, !185, !189, !190, !191}
!184 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !182, file: !153, line: 193, baseType: !8, size: 32)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !182, file: !153, line: 194, baseType: !186, size: 64, offset: 32)
!186 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 64, elements: !187)
!187 = !{!188}
!188 = !DISubrange(count: 2)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !182, file: !153, line: 195, baseType: !186, size: 64, offset: 96)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !182, file: !153, line: 196, baseType: !8, size: 32, offset: 160)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !182, file: !153, line: 197, baseType: !192, size: 960, offset: 192)
!192 = !DICompositeType(tag: DW_TAG_array_type, baseType: !40, size: 960, elements: !193)
!193 = !{!194}
!194 = !DISubrange(count: 120)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !162, file: !153, line: 206, baseType: !8, size: 32, offset: 1504)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !162, file: !153, line: 207, baseType: !197, size: 9984, offset: 1536)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !198, size: 9984, elements: !187)
!198 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !153, line: 176, baseType: !199)
!199 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !153, line: 162, size: 4992, elements: !200)
!200 = !{!201, !202, !233, !234, !235, !236, !237, !238, !239, !247, !254, !255, !256}
!201 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !199, file: !153, line: 163, baseType: !8, size: 32)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !199, file: !153, line: 164, baseType: !203, size: 4000, offset: 32)
!203 = !DICompositeType(tag: DW_TAG_array_type, baseType: !204, size: 4000, elements: !231)
!204 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !153, line: 147, baseType: !205)
!205 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !153, line: 132, size: 800, elements: !206)
!206 = !{!207, !208, !209, !210, !211, !212, !222, !224, !225, !227, !229}
!207 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !205, file: !153, line: 133, baseType: !8, size: 32)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !205, file: !153, line: 134, baseType: !8, size: 32, offset: 32)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !205, file: !153, line: 135, baseType: !8, size: 32, offset: 64)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !205, file: !153, line: 136, baseType: !8, size: 32, offset: 96)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !205, file: !153, line: 137, baseType: !83, size: 32, offset: 128)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !205, file: !153, line: 138, baseType: !213, size: 128, offset: 160)
!213 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !153, line: 129, baseType: !214)
!214 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !153, line: 127, size: 128, elements: !215)
!215 = !{!216}
!216 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !214, file: !153, line: 128, baseType: !217, size: 128)
!217 = !DICompositeType(tag: DW_TAG_array_type, baseType: !218, size: 128, elements: !220)
!218 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !6, line: 16, baseType: !219)
!219 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!220 = !{!221}
!221 = !DISubrange(count: 8)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !205, file: !153, line: 139, baseType: !223, size: 256, offset: 288)
!223 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 256, elements: !220)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !205, file: !153, line: 141, baseType: !8, size: 32, offset: 544)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !205, file: !153, line: 143, baseType: !226, size: 128, offset: 576)
!226 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 128, elements: !61)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !205, file: !153, line: 144, baseType: !228, size: 32, offset: 704)
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !205, file: !153, line: 146, baseType: !230, size: 64, offset: 736)
!230 = !DICompositeType(tag: DW_TAG_array_type, baseType: !228, size: 64, elements: !187)
!231 = !{!232}
!232 = !DISubrange(count: 5)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !199, file: !153, line: 165, baseType: !8, size: 32, offset: 4032)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !199, file: !153, line: 166, baseType: !8, size: 32, offset: 4064)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !199, file: !153, line: 167, baseType: !8, size: 32, offset: 4096)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !199, file: !153, line: 168, baseType: !8, size: 32, offset: 4128)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !199, file: !153, line: 169, baseType: !8, size: 32, offset: 4160)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !199, file: !153, line: 170, baseType: !8, size: 32, offset: 4192)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !199, file: !153, line: 171, baseType: !240, size: 512, offset: 4224)
!240 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !153, line: 159, baseType: !241)
!241 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !153, line: 157, size: 512, elements: !242)
!242 = !{!243}
!243 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !241, file: !153, line: 158, baseType: !244, size: 512)
!244 = !DICompositeType(tag: DW_TAG_array_type, baseType: !245, size: 512, elements: !220)
!245 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !246)
!246 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !199, file: !153, line: 172, baseType: !248, size: 96, offset: 4736)
!248 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !153, line: 154, baseType: !249)
!249 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !153, line: 150, size: 96, elements: !250)
!250 = !{!251, !252, !253}
!251 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !249, file: !153, line: 151, baseType: !8, size: 32)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !249, file: !153, line: 152, baseType: !8, size: 32, offset: 32)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !249, file: !153, line: 153, baseType: !8, size: 32, offset: 64)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !199, file: !153, line: 173, baseType: !248, size: 96, offset: 4832)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !199, file: !153, line: 174, baseType: !8, size: 32, offset: 4928)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !199, file: !153, line: 175, baseType: !8, size: 32, offset: 4960)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !162, file: !153, line: 208, baseType: !8, size: 32, offset: 11520)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !162, file: !153, line: 209, baseType: !8, size: 32, offset: 11552)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !158, file: !153, line: 254, baseType: !260, size: 40064, offset: 11584)
!260 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !153, line: 217, baseType: !261)
!261 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !153, line: 213, size: 40064, elements: !262)
!262 = !{!263, !264, !265}
!263 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !261, file: !153, line: 214, baseType: !8, size: 32)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !261, file: !153, line: 215, baseType: !8, size: 32, offset: 32)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !261, file: !153, line: 216, baseType: !266, size: 40000, offset: 64)
!266 = !DICompositeType(tag: DW_TAG_array_type, baseType: !204, size: 40000, elements: !267)
!267 = !{!268}
!268 = !DISubrange(count: 50)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !158, file: !153, line: 255, baseType: !270, size: 576, offset: 51648)
!270 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !153, line: 233, baseType: !271)
!271 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !153, line: 221, size: 576, elements: !272)
!272 = !{!273, !274, !275, !276, !277, !278, !279, !280, !281, !283, !294}
!273 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !271, file: !153, line: 222, baseType: !8, size: 32)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !271, file: !153, line: 223, baseType: !8, size: 32, offset: 32)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !271, file: !153, line: 224, baseType: !8, size: 32, offset: 64)
!276 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !271, file: !153, line: 225, baseType: !8, size: 32, offset: 96)
!277 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !271, file: !153, line: 226, baseType: !245, size: 64, offset: 128)
!278 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !271, file: !153, line: 227, baseType: !8, size: 32, offset: 192)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !271, file: !153, line: 228, baseType: !186, size: 64, offset: 224)
!280 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !271, file: !153, line: 229, baseType: !186, size: 64, offset: 288)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !271, file: !153, line: 230, baseType: !282, size: 64, offset: 352)
!282 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 64, elements: !187)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !271, file: !153, line: 231, baseType: !284, size: 128, offset: 416)
!284 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !153, line: 124, baseType: !285)
!285 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !153, line: 116, size: 128, elements: !286)
!286 = !{!287, !288, !289, !290, !291, !292, !293}
!287 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !285, file: !153, line: 117, baseType: !5, size: 32)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !285, file: !153, line: 118, baseType: !56, size: 16, offset: 32)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !285, file: !153, line: 119, baseType: !56, size: 16, offset: 48)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !285, file: !153, line: 120, baseType: !56, size: 16, offset: 64)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !285, file: !153, line: 121, baseType: !56, size: 16, offset: 80)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !285, file: !153, line: 122, baseType: !56, size: 16, offset: 96)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !285, file: !153, line: 123, baseType: !56, size: 16, offset: 112)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !271, file: !153, line: 232, baseType: !8, size: 32, offset: 544)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !158, file: !153, line: 256, baseType: !296, size: 896, offset: 52224)
!296 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !153, line: 249, baseType: !297)
!297 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !153, line: 243, size: 896, elements: !298)
!298 = !{!299, !300, !301, !310, !311}
!299 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !297, file: !153, line: 244, baseType: !8, size: 32)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !297, file: !153, line: 245, baseType: !8, size: 32, offset: 32)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !297, file: !153, line: 246, baseType: !302, size: 768, offset: 64)
!302 = !DICompositeType(tag: DW_TAG_array_type, baseType: !303, size: 768, elements: !187)
!303 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !153, line: 240, baseType: !304)
!304 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !153, line: 236, size: 384, elements: !305)
!305 = !{!306, !308, !309}
!306 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !304, file: !153, line: 237, baseType: !307, size: 128)
!307 = !DICompositeType(tag: DW_TAG_array_type, baseType: !245, size: 128, elements: !187)
!308 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !304, file: !153, line: 238, baseType: !307, size: 128, offset: 128)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !304, file: !153, line: 239, baseType: !307, size: 128, offset: 256)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !297, file: !153, line: 247, baseType: !8, size: 32, offset: 832)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !297, file: !153, line: 248, baseType: !8, size: 32, offset: 864)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !158, file: !153, line: 257, baseType: !245, size: 64, offset: 53120)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !158, file: !153, line: 258, baseType: !8, size: 32, offset: 53184)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !158, file: !153, line: 259, baseType: !8, size: 32, offset: 53216)
!315 = !DISubprogram(name: "Ramp_Step", scope: !107, file: !107, line: 41, type: !316, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!316 = !DISubroutineType(types: !317)
!317 = !{!8, !318}
!318 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 64)
!319 = !DISubprogram(name: "HudNode_SetPos", scope: !13, file: !13, line: 27, type: !320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!320 = !DISubroutineType(types: !321)
!321 = !{null, !130, !8, !8}
!322 = distinct !DISubprogram(name: "HudTimer_UpdateDigits", scope: !13, file: !13, line: 47, type: !323, scopeLine: 47, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !325, keyInstructions: true)
!323 = !DISubroutineType(types: !324)
!324 = !{null}
!325 = !{!326, !327, !329, !330, !331, !332, !333, !337, !339, !340, !342, !344, !345, !350}
!326 = !DILocalVariable(name: "x", scope: !322, file: !13, line: 48, type: !8)
!327 = !DILocalVariable(name: "pulse", scope: !322, file: !13, line: 49, type: !328)
!328 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 32)
!329 = !DILocalVariable(name: "value", scope: !322, file: !13, line: 50, type: !8)
!330 = !DILocalVariable(name: "spr", scope: !322, file: !13, line: 51, type: !50)
!331 = !DILocalVariable(name: "d", scope: !322, file: !13, line: 52, type: !8)
!332 = !DILocalVariable(name: "w", scope: !322, file: !13, line: 53, type: !8)
!333 = !DILocalVariable(name: "hundred", scope: !334, file: !13, line: 73, type: !8)
!334 = distinct !DILexicalBlock(scope: !335, file: !13, line: 72, column: 9)
!335 = distinct !DILexicalBlock(scope: !336, file: !13, line: 70, column: 12)
!336 = distinct !DILexicalBlock(scope: !322, file: !13, line: 58, column: 9)
!337 = !DILocalVariable(name: "hundred", scope: !338, file: !13, line: 87, type: !8)
!338 = distinct !DILexicalBlock(scope: !335, file: !13, line: 86, column: 9)
!339 = !DILocalVariable(name: "ten", scope: !338, file: !13, line: 88, type: !8)
!340 = !DILocalVariable(name: "ten", scope: !341, file: !13, line: 102, type: !8)
!341 = distinct !DILexicalBlock(scope: !335, file: !13, line: 101, column: 9)
!342 = !DILocalVariable(name: "__r2l1", scope: !343, file: !13, line: 109, type: !8)
!343 = distinct !DILexicalBlock(scope: !335, file: !13, line: 109, column: 10)
!344 = !DILocalVariable(name: "__r2l2", scope: !343, file: !13, line: 109, type: !50)
!345 = !DILocalVariable(name: "ofs", scope: !346, file: !13, line: 115, type: !186)
!346 = distinct !DILexicalBlock(scope: !347, file: !13, line: 114, column: 29)
!347 = distinct !DILexicalBlock(scope: !348, file: !13, line: 114, column: 13)
!348 = distinct !DILexicalBlock(scope: !349, file: !13, line: 113, column: 29)
!349 = distinct !DILexicalBlock(scope: !322, file: !13, line: 113, column: 9)
!350 = !DILocalVariable(name: "scale", scope: !346, file: !13, line: 116, type: !83)
!351 = !DILocation(line: 0, scope: !322)
!352 = !DILocation(line: 49, column: 36, scope: !322)
!353 = !DILocation(line: 49, column: 47, scope: !322, atomGroup: 2, atomRank: 2)
!354 = !DILocation(line: 50, column: 28, scope: !322)
!355 = !DILocation(line: 50, column: 28, scope: !322, atomGroup: 3, atomRank: 2)
!356 = !DILocation(line: 55, column: 15, scope: !357, atomGroup: 4, atomRank: 1)
!357 = distinct !DILexicalBlock(scope: !322, file: !13, line: 55, column: 9)
!358 = !DILocation(line: 58, column: 15, scope: !336, atomGroup: 6, atomRank: 2)
!359 = !DILocation(line: 0, scope: !336)
!360 = !DILocation(line: 58, column: 15, scope: !336, atomGroup: 6, atomRank: 1)
!361 = !DILocation(line: 59, column: 16, scope: !362, atomGroup: 7, atomRank: 2)
!362 = distinct !DILexicalBlock(scope: !336, file: !13, line: 58, column: 20)
!363 = !DILocation(line: 60, column: 24, scope: !362)
!364 = !DILocation(line: 60, column: 9, scope: !362)
!365 = !DILocation(line: 61, column: 9, scope: !362)
!366 = !DILocation(line: 62, column: 9, scope: !362)
!367 = !DILocation(line: 63, column: 9, scope: !362)
!368 = !DILocation(line: 64, column: 16, scope: !362)
!369 = !DILocation(line: 64, column: 27, scope: !362)
!370 = !DILocation(line: 64, column: 16, scope: !362, atomGroup: 8, atomRank: 2)
!371 = !DILocation(line: 65, column: 24, scope: !362)
!372 = !DILocation(line: 65, column: 9, scope: !362)
!373 = !DILocation(line: 66, column: 9, scope: !362)
!374 = !DILocation(line: 67, column: 9, scope: !362)
!375 = !DILocation(line: 68, column: 9, scope: !362)
!376 = !DILocation(line: 69, column: 25, scope: !362)
!377 = !DILocation(line: 69, column: 36, scope: !362)
!378 = !DILocation(line: 69, column: 24, scope: !362)
!379 = !DILocation(line: 69, column: 9, scope: !362)
!380 = !DILocation(line: 70, column: 5, scope: !362)
!381 = !DILocation(line: 71, column: 16, scope: !335, atomGroup: 9, atomRank: 2)
!382 = !DILocation(line: 0, scope: !334)
!383 = !DILocation(line: 77, column: 15, scope: !384, atomGroup: 12, atomRank: 2)
!384 = distinct !DILexicalBlock(scope: !335, file: !13, line: 77, column: 13)
!385 = !DILocation(line: 77, column: 15, scope: !384, atomGroup: 12, atomRank: 1)
!386 = !DILocation(line: 75, column: 23, scope: !334, atomGroup: 11, atomRank: 2)
!387 = !DILocation(line: 80, column: 28, scope: !388)
!388 = distinct !DILexicalBlock(scope: !384, file: !13, line: 79, column: 16)
!389 = !DILocation(line: 80, column: 13, scope: !388)
!390 = !DILocation(line: 81, column: 13, scope: !388)
!391 = !DILocation(line: 82, column: 44, scope: !388)
!392 = !DILocation(line: 82, column: 65, scope: !388)
!393 = !DILocation(line: 82, column: 76, scope: !388)
!394 = !DILocation(line: 82, column: 81, scope: !388)
!395 = !DILocation(line: 82, column: 102, scope: !388)
!396 = !DILocation(line: 82, column: 13, scope: !388)
!397 = !DILocation(line: 85, column: 16, scope: !335)
!398 = !DILocation(line: 85, column: 27, scope: !335)
!399 = !DILocation(line: 85, column: 16, scope: !335, atomGroup: 38, atomRank: 2)
!400 = !DILocation(line: 0, scope: !338)
!401 = !DILocation(line: 90, column: 23, scope: !338)
!402 = !DILocation(line: 92, column: 20, scope: !403, atomGroup: 39, atomRank: 1)
!403 = distinct !DILexicalBlock(scope: !335, file: !13, line: 92, column: 13)
!404 = !DILocation(line: 78, column: 28, scope: !405)
!405 = distinct !DILexicalBlock(scope: !384, file: !13, line: 77, column: 21)
!406 = !DILocation(line: 78, column: 13, scope: !405)
!407 = !DILocation(line: 85, column: 16, scope: !335, atomGroup: 14, atomRank: 2)
!408 = !DILocation(line: 92, column: 20, scope: !403, atomGroup: 18, atomRank: 1)
!409 = !DILocation(line: 93, column: 28, scope: !410)
!410 = distinct !DILexicalBlock(scope: !403, file: !13, line: 92, column: 31)
!411 = !DILocation(line: 93, column: 13, scope: !410)
!412 = !DILocation(line: 94, column: 9, scope: !410)
!413 = !DILocation(line: 90, column: 33, scope: !338, atomGroup: 17, atomRank: 2)
!414 = !DILocation(line: 95, column: 28, scope: !415)
!415 = distinct !DILexicalBlock(scope: !403, file: !13, line: 94, column: 16)
!416 = !DILocation(line: 95, column: 13, scope: !415)
!417 = !DILocation(line: 96, column: 41, scope: !415)
!418 = !DILocation(line: 96, column: 13, scope: !415)
!419 = !DILocation(line: 97, column: 44, scope: !415)
!420 = !DILocation(line: 97, column: 65, scope: !415)
!421 = !DILocation(line: 97, column: 76, scope: !415)
!422 = !DILocation(line: 97, column: 81, scope: !415)
!423 = !DILocation(line: 97, column: 102, scope: !415)
!424 = !DILocation(line: 97, column: 13, scope: !415)
!425 = !DILocation(line: 98, column: 15, scope: !415, atomGroup: 20, atomRank: 2)
!426 = !DILocation(line: 100, column: 16, scope: !335)
!427 = !DILocation(line: 100, column: 27, scope: !335)
!428 = !DILocation(line: 100, column: 16, scope: !335, atomGroup: 21, atomRank: 2)
!429 = !DILocation(line: 0, scope: !341)
!430 = !DILocation(line: 104, column: 23, scope: !341, atomGroup: 23, atomRank: 2)
!431 = !DILocation(line: 106, column: 24, scope: !335)
!432 = !DILocation(line: 106, column: 9, scope: !335)
!433 = !DILocation(line: 107, column: 37, scope: !335)
!434 = !DILocation(line: 107, column: 9, scope: !335)
!435 = !DILocation(line: 108, column: 40, scope: !335)
!436 = !DILocation(line: 108, column: 61, scope: !335)
!437 = !DILocation(line: 108, column: 77, scope: !335)
!438 = !DILocation(line: 108, column: 98, scope: !335)
!439 = !DILocation(line: 108, column: 9, scope: !335)
!440 = !DILocation(line: 109, column: 48, scope: !343, atomGroup: 24, atomRank: 2)
!441 = !DILocation(line: 0, scope: !343)
!442 = !DILocation(line: 109, column: 77, scope: !343)
!443 = !DILocation(line: 109, column: 88, scope: !343)
!444 = !DILocation(line: 109, column: 77, scope: !343, atomGroup: 26, atomRank: 2)
!445 = !DILocation(line: 109, column: 112, scope: !343)
!446 = !DILocation(line: 109, column: 97, scope: !343)
!447 = !DILocation(line: 110, column: 25, scope: !335)
!448 = !DILocation(line: 110, column: 36, scope: !335)
!449 = !DILocation(line: 110, column: 24, scope: !335)
!450 = !DILocation(line: 110, column: 9, scope: !335)
!451 = !DILocation(line: 111, column: 25, scope: !335)
!452 = !DILocation(line: 111, column: 36, scope: !335)
!453 = !DILocation(line: 111, column: 24, scope: !335)
!454 = !DILocation(line: 111, column: 9, scope: !335)
!455 = !DILocation(line: 113, column: 9, scope: !349)
!456 = !DILocation(line: 113, column: 20, scope: !349)
!457 = !DILocation(line: 113, column: 9, scope: !349, atomGroup: 27, atomRank: 2)
!458 = !DILocation(line: 113, column: 9, scope: !349, atomGroup: 27, atomRank: 1)
!459 = !DILocation(line: 114, column: 24, scope: !347, atomGroup: 28, atomRank: 2)
!460 = !DILocation(line: 114, column: 24, scope: !347, atomGroup: 28, atomRank: 1)
!461 = !DILocation(line: 0, scope: !346)
!462 = !DILocation(line: 118, column: 37, scope: !463)
!463 = distinct !DILexicalBlock(scope: !346, file: !13, line: 118, column: 17)
!464 = !DILocation(line: 118, column: 23, scope: !463, atomGroup: 30, atomRank: 2)
!465 = !DILocation(line: 118, column: 23, scope: !463, atomGroup: 30, atomRank: 1)
!466 = !DILocation(line: 119, column: 28, scope: !467)
!467 = distinct !DILexicalBlock(scope: !463, file: !13, line: 118, column: 43)
!468 = !DILocation(line: 119, column: 17, scope: !467)
!469 = !DILocation(line: 122, column: 20, scope: !346)
!470 = !DILocation(line: 120, column: 13, scope: !467)
!471 = !DILocation(line: 121, column: 28, scope: !346)
!472 = !DILocation(line: 121, column: 34, scope: !346, atomGroup: 31, atomRank: 2)
!473 = !DILocation(line: 122, column: 31, scope: !346)
!474 = !DILocation(line: 122, column: 20, scope: !346, atomGroup: 32, atomRank: 2)
!475 = !DILocation(line: 123, column: 30, scope: !346)
!476 = !DILocation(line: 123, column: 13, scope: !346)
!477 = !DILocation(line: 124, column: 13, scope: !346)
!478 = !DILocation(line: 125, column: 13, scope: !346)
!479 = !DILocation(line: 126, column: 13, scope: !346)
!480 = !DILocation(line: 127, column: 20, scope: !346)
!481 = !DILocation(line: 127, column: 31, scope: !346)
!482 = !DILocation(line: 127, column: 20, scope: !346, atomGroup: 33, atomRank: 2)
!483 = !DILocation(line: 128, column: 30, scope: !346)
!484 = !DILocation(line: 128, column: 13, scope: !346)
!485 = !DILocation(line: 129, column: 13, scope: !346)
!486 = !DILocation(line: 130, column: 13, scope: !346)
!487 = !DILocation(line: 131, column: 13, scope: !346)
!488 = !DILocation(line: 132, column: 20, scope: !346)
!489 = !DILocation(line: 132, column: 31, scope: !346)
!490 = !DILocation(line: 132, column: 20, scope: !346, atomGroup: 34, atomRank: 2)
!491 = !DILocation(line: 133, column: 30, scope: !346)
!492 = !DILocation(line: 133, column: 13, scope: !346)
!493 = !DILocation(line: 134, column: 13, scope: !346)
!494 = !DILocation(line: 135, column: 13, scope: !346)
!495 = !DILocation(line: 136, column: 13, scope: !346)
!496 = !DILocation(line: 137, column: 19, scope: !497)
!497 = distinct !DILexicalBlock(scope: !346, file: !13, line: 137, column: 17)
!498 = !DILocation(line: 137, column: 37, scope: !497)
!499 = !DILocation(line: 137, column: 43, scope: !497)
!500 = !DILocation(line: 137, column: 43, scope: !497, atomGroup: 35, atomRank: 2)
!501 = !DILocation(line: 137, column: 17, scope: !497, atomGroup: 35, atomRank: 1)
!502 = !DILocation(line: 138, column: 27, scope: !503)
!503 = distinct !DILexicalBlock(scope: !497, file: !13, line: 137, column: 53)
!504 = !DILocation(line: 138, column: 17, scope: !503)
!505 = !DILocation(line: 139, column: 13, scope: !503)
!506 = !DILocation(line: 140, column: 31, scope: !507, atomGroup: 36, atomRank: 2)
!507 = distinct !DILexicalBlock(scope: !347, file: !13, line: 140, column: 20)
!508 = !DILocation(line: 0, scope: !507)
!509 = !DILocation(line: 140, column: 31, scope: !507, atomGroup: 36, atomRank: 1)
!510 = !DILocation(line: 141, column: 13, scope: !511)
!511 = distinct !DILexicalBlock(scope: !507, file: !13, line: 140, column: 37)
!512 = !DILocation(line: 142, column: 31, scope: !511)
!513 = !DILocation(line: 142, column: 42, scope: !511)
!514 = !DILocation(line: 142, column: 30, scope: !511)
!515 = !DILocation(line: 142, column: 13, scope: !511)
!516 = !DILocation(line: 143, column: 31, scope: !511)
!517 = !DILocation(line: 143, column: 42, scope: !511)
!518 = !DILocation(line: 143, column: 30, scope: !511)
!519 = !DILocation(line: 143, column: 13, scope: !511)
!520 = !DILocation(line: 144, column: 9, scope: !511)
!521 = !DILocation(line: 145, column: 13, scope: !522)
!522 = distinct !DILexicalBlock(scope: !507, file: !13, line: 144, column: 16)
!523 = !DILocation(line: 146, column: 31, scope: !522)
!524 = !DILocation(line: 146, column: 42, scope: !522)
!525 = !DILocation(line: 146, column: 30, scope: !522)
!526 = !DILocation(line: 146, column: 13, scope: !522)
!527 = !DILocation(line: 147, column: 31, scope: !522)
!528 = !DILocation(line: 147, column: 42, scope: !522)
!529 = !DILocation(line: 147, column: 30, scope: !522)
!530 = !DILocation(line: 147, column: 13, scope: !522)
!531 = !DILocation(line: 150, column: 38, scope: !532)
!532 = distinct !DILexicalBlock(scope: !349, file: !13, line: 149, column: 12)
!533 = !DILocation(line: 150, column: 27, scope: !532)
!534 = !DILocation(line: 150, column: 26, scope: !532)
!535 = !DILocation(line: 150, column: 9, scope: !532)
!536 = !DILocation(line: 151, column: 27, scope: !532)
!537 = !DILocation(line: 151, column: 38, scope: !532)
!538 = !DILocation(line: 151, column: 26, scope: !532)
!539 = !DILocation(line: 151, column: 9, scope: !532)
!540 = !DILocation(line: 152, column: 27, scope: !532)
!541 = !DILocation(line: 152, column: 38, scope: !532)
!542 = !DILocation(line: 152, column: 26, scope: !532)
!543 = !DILocation(line: 152, column: 9, scope: !532)
!544 = !DILocation(line: 154, column: 21, scope: !322)
!545 = !DILocation(line: 154, column: 32, scope: !322)
!546 = !DILocation(line: 154, column: 20, scope: !322)
!547 = !DILocation(line: 154, column: 5, scope: !322)
!548 = !DILocation(line: 155, column: 21, scope: !322)
!549 = !DILocation(line: 155, column: 32, scope: !322)
!550 = !DILocation(line: 155, column: 20, scope: !322)
!551 = !DILocation(line: 155, column: 5, scope: !322)
!552 = !DILocation(line: 156, column: 21, scope: !322)
!553 = !DILocation(line: 156, column: 32, scope: !322)
!554 = !DILocation(line: 156, column: 20, scope: !322)
!555 = !DILocation(line: 156, column: 5, scope: !322)
!556 = !DILocation(line: 157, column: 21, scope: !322)
!557 = !DILocation(line: 157, column: 32, scope: !322)
!558 = !DILocation(line: 157, column: 20, scope: !322)
!559 = !DILocation(line: 157, column: 51, scope: !322)
!560 = !DILocation(line: 157, column: 5, scope: !322)
!561 = !DILocation(line: 158, column: 1, scope: !322, atomGroup: 37, atomRank: 1)
!562 = !DISubprogram(name: "HudSprite_Show", scope: !13, file: !13, line: 18, type: !563, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!563 = !DISubroutineType(types: !564)
!564 = !{null, !565, !8}
!565 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 64)
!566 = !DISubprogram(name: "HudSprite_SetRect", scope: !13, file: !13, line: 19, type: !567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!567 = !DISubroutineType(types: !568)
!568 = !{null, !565, !8, !8, !8, !8}
!569 = !DISubprogram(name: "HudSprite_SetUv", scope: !13, file: !13, line: 20, type: !567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!570 = !DISubprogram(name: "HudSprite_Move", scope: !13, file: !13, line: 22, type: !571, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!571 = !DISubroutineType(types: !572)
!572 = !{null, !565, !8, !8}
!573 = !DISubprogram(name: "Ramp_Start", scope: !107, file: !107, line: 40, type: !574, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!574 = !DISubroutineType(types: !575)
!575 = !{null, !318, !83, !83, !83}
!576 = !DISubprogram(name: "HudSprite_SetTex", scope: !13, file: !13, line: 21, type: !571, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!577 = !DISubprogram(name: "HudSprite_Scale", scope: !13, file: !13, line: 23, type: !578, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!578 = !DISubroutineType(types: !579)
!579 = !{null, !565, !83, !83}
!580 = distinct !DISubprogram(name: "HudTimer_Draw", scope: !13, file: !13, line: 161, type: !128, scopeLine: 161, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !581, keyInstructions: true)
!581 = !{!582, !583, !584, !587}
!582 = !DILocalVariable(name: "node", arg: 1, scope: !580, file: !13, line: 161, type: !130)
!583 = !DILocalVariable(name: "i", scope: !580, file: !13, line: 162, type: !5)
!584 = !DILocalVariable(name: "seconds", scope: !585, file: !13, line: 167, type: !8)
!585 = distinct !DILexicalBlock(scope: !586, file: !13, line: 165, column: 42)
!586 = distinct !DILexicalBlock(scope: !580, file: !13, line: 165, column: 9)
!587 = !DILocalVariable(name: "pulse", scope: !585, file: !13, line: 168, type: !8)
!588 = !DILocation(line: 0, scope: !580)
!589 = !DILocation(line: 165, column: 9, scope: !586)
!590 = !DILocation(line: 165, column: 9, scope: !586, atomGroup: 1, atomRank: 2)
!591 = !DILocation(line: 165, column: 9, scope: !586, atomGroup: 1, atomRank: 1)
!592 = !DILocation(line: 176, column: 27, scope: !593)
!593 = distinct !DILexicalBlock(scope: !580, file: !13, line: 176, column: 5)
!594 = !DILocation(line: 176, column: 19, scope: !593, atomGroup: 42, atomRank: 1)
!595 = !DILocation(line: 176, column: 5, scope: !580, atomGroup: 43, atomRank: 1)
!596 = !DILocation(line: 167, column: 23, scope: !585)
!597 = !DILocation(line: 167, column: 34, scope: !585)
!598 = !DILocation(line: 167, column: 34, scope: !585, atomGroup: 2, atomRank: 2)
!599 = !DILocation(line: 0, scope: !585)
!600 = !DILocation(line: 168, column: 34, scope: !585, atomGroup: 4, atomRank: 1)
!601 = !DILocation(line: 168, column: 74, scope: !585)
!602 = !DILocation(line: 168, column: 80, scope: !585)
!603 = !DILocation(line: 168, column: 51, scope: !585)
!604 = !DILocation(line: 168, column: 21, scope: !585)
!605 = !DILocation(line: 168, column: 21, scope: !585, atomGroup: 3, atomRank: 2)
!606 = !DILocation(line: 169, column: 47, scope: !585)
!607 = !DILocation(line: 169, column: 55, scope: !585)
!608 = !DILocation(line: 169, column: 77, scope: !585)
!609 = !DILocation(line: 169, column: 65, scope: !585)
!610 = !DILocation(line: 169, column: 9, scope: !585)
!611 = !DILocation(line: 170, column: 31, scope: !612)
!612 = distinct !DILexicalBlock(scope: !585, file: !13, line: 170, column: 9)
!613 = !DILocation(line: 170, column: 23, scope: !612, atomGroup: 40, atomRank: 1)
!614 = !DILocation(line: 170, column: 9, scope: !585, atomGroup: 41, atomRank: 1)
!615 = !DILocation(line: 171, column: 34, scope: !616)
!616 = distinct !DILexicalBlock(scope: !612, file: !13, line: 170, column: 46)
!617 = !DILocation(line: 171, column: 28, scope: !616)
!618 = !DILocation(line: 171, column: 46, scope: !616)
!619 = !DILocation(line: 171, column: 57, scope: !616)
!620 = !DILocation(line: 171, column: 13, scope: !616)
!621 = !DILocation(line: 170, column: 42, scope: !612, atomGroup: 9, atomRank: 2)
!622 = !DILocation(line: 170, column: 23, scope: !612, atomGroup: 7, atomRank: 1)
!623 = !DILocation(line: 170, column: 9, scope: !585, atomGroup: 8, atomRank: 1)
!624 = distinct !{!624, !625, !626}
!625 = !DILocation(line: 170, column: 9, scope: !585)
!626 = !DILocation(line: 172, column: 9, scope: !585)
!627 = !DILocation(line: 177, column: 30, scope: !628)
!628 = distinct !DILexicalBlock(scope: !593, file: !13, line: 176, column: 42)
!629 = !DILocation(line: 177, column: 24, scope: !628)
!630 = !DILocation(line: 177, column: 42, scope: !628)
!631 = !DILocation(line: 177, column: 53, scope: !628)
!632 = !DILocation(line: 177, column: 9, scope: !628)
!633 = !DILocation(line: 176, column: 38, scope: !593, atomGroup: 15, atomRank: 2)
!634 = !DILocation(line: 176, column: 19, scope: !593, atomGroup: 13, atomRank: 1)
!635 = !DILocation(line: 176, column: 5, scope: !580, atomGroup: 14, atomRank: 1)
!636 = distinct !{!636, !637, !638}
!637 = !DILocation(line: 176, column: 5, scope: !580)
!638 = !DILocation(line: 178, column: 5, scope: !580)
!639 = !DILocation(line: 179, column: 1, scope: !580, atomGroup: 17, atomRank: 1)
!640 = !DISubprogram(name: "getenv", scope: !641, file: !641, line: 441, type: !642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!641 = !DIFile(filename: "/usr/x86_64-w64-mingw32/include/stdlib.h", directory: "")
!642 = !DISubroutineType(types: !643)
!643 = !{!644, !645}
!644 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!645 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !646, size: 64)
!646 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!647 = !DISubprogram(name: "Port_EsenciaClock", scope: !13, file: !13, line: 166, type: !648, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!648 = !DISubroutineType(types: !649)
!649 = !{null, !8, !8, !8, !8}
!650 = !DISubprogram(name: "HudSprite_Draw", scope: !13, file: !13, line: 26, type: !651, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!651 = !DISubroutineType(types: !652)
!652 = !{null, !565, !653, !8}
!653 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !25, size: 64)
!654 = distinct !DISubprogram(name: "HudTimer_SlideOut", scope: !13, file: !13, line: 182, type: !655, scopeLine: 182, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !657, keyInstructions: true)
!655 = !DISubroutineType(types: !656)
!656 = !{null, !83}
!657 = !{!658}
!658 = !DILocalVariable(name: "seconds", arg: 1, scope: !654, file: !13, line: 182, type: !83)
!659 = !DILocation(line: 0, scope: !654)
!660 = !DILocation(line: 183, column: 17, scope: !654)
!661 = !DILocation(line: 183, column: 28, scope: !654)
!662 = !DILocation(line: 183, column: 16, scope: !654)
!663 = !DILocation(line: 183, column: 5, scope: !654)
!664 = !DILocation(line: 184, column: 1, scope: !654, atomGroup: 1, atomRank: 1)
!665 = distinct !DISubprogram(name: "HudTimer_SlideIn", scope: !13, file: !13, line: 187, type: !655, scopeLine: 187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !666, keyInstructions: true)
!666 = !{!667}
!667 = !DILocalVariable(name: "seconds", arg: 1, scope: !665, file: !13, line: 187, type: !83)
!668 = !DILocation(line: 0, scope: !665)
!669 = !DILocation(line: 188, column: 17, scope: !665)
!670 = !DILocation(line: 188, column: 28, scope: !665)
!671 = !DILocation(line: 188, column: 16, scope: !665)
!672 = !DILocation(line: 188, column: 5, scope: !665)
!673 = !DILocation(line: 189, column: 1, scope: !665, atomGroup: 1, atomRank: 1)
!674 = distinct !DISubprogram(name: "HudTimer_Init", scope: !13, file: !13, line: 192, type: !675, scopeLine: 192, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !678, keyInstructions: true)
!675 = !DISubroutineType(types: !676)
!676 = !{null, !677, !653}
!677 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !69, size: 64)
!678 = !{!679, !680, !681, !682}
!679 = !DILocalVariable(name: "out", arg: 1, scope: !674, file: !13, line: 192, type: !677)
!680 = !DILocalVariable(name: "res", arg: 2, scope: !674, file: !13, line: 192, type: !653)
!681 = !DILocalVariable(name: "spr", scope: !674, file: !13, line: 193, type: !50)
!682 = !DILocalVariable(name: "node", scope: !674, file: !13, line: 194, type: !69)
!683 = !DILocation(line: 0, scope: !674)
!684 = !DILocation(line: 196, column: 17, scope: !674, atomGroup: 1, atomRank: 3)
!685 = !DILocation(line: 196, column: 17, scope: !674, atomGroup: 1, atomRank: 2)
!686 = !DILocation(line: 196, column: 15, scope: !674, atomGroup: 1, atomRank: 1)
!687 = !DILocation(line: 197, column: 5, scope: !674)
!688 = !DILocation(line: 198, column: 22, scope: !674, atomGroup: 2, atomRank: 3)
!689 = !DILocation(line: 198, column: 22, scope: !674, atomGroup: 2, atomRank: 2)
!690 = !DILocation(line: 198, column: 5, scope: !674)
!691 = !DILocation(line: 198, column: 16, scope: !674)
!692 = !DILocation(line: 198, column: 20, scope: !674, atomGroup: 2, atomRank: 1)
!693 = !DILocation(line: 199, column: 12, scope: !674)
!694 = !DILocation(line: 199, column: 23, scope: !674)
!695 = !DILocation(line: 199, column: 5, scope: !674)
!696 = !DILocation(line: 200, column: 23, scope: !674, atomGroup: 3, atomRank: 3)
!697 = !DILocation(line: 200, column: 23, scope: !674, atomGroup: 3, atomRank: 2)
!698 = !DILocation(line: 200, column: 5, scope: !674)
!699 = !DILocation(line: 200, column: 16, scope: !674)
!700 = !DILocation(line: 200, column: 21, scope: !674, atomGroup: 3, atomRank: 1)
!701 = !DILocation(line: 201, column: 12, scope: !674)
!702 = !DILocation(line: 201, column: 23, scope: !674)
!703 = !DILocation(line: 201, column: 5, scope: !674)
!704 = !DILocation(line: 202, column: 22, scope: !674, atomGroup: 4, atomRank: 2)
!705 = !DILocation(line: 202, column: 5, scope: !674)
!706 = !DILocation(line: 202, column: 20, scope: !674, atomGroup: 4, atomRank: 1)
!707 = !DILocation(line: 204, column: 12, scope: !674)
!708 = !DILocation(line: 204, column: 23, scope: !674)
!709 = !DILocation(line: 205, column: 23, scope: !674)
!710 = !DILocation(line: 205, column: 5, scope: !674)
!711 = !DILocation(line: 206, column: 5, scope: !674)
!712 = !DILocation(line: 207, column: 5, scope: !674)
!713 = !DILocation(line: 208, column: 5, scope: !674)
!714 = !DILocation(line: 209, column: 5, scope: !674)
!715 = !DILocation(line: 211, column: 12, scope: !674)
!716 = !DILocation(line: 211, column: 23, scope: !674)
!717 = !DILocation(line: 211, column: 12, scope: !674, atomGroup: 6, atomRank: 2)
!718 = !DILocation(line: 212, column: 23, scope: !674)
!719 = !DILocation(line: 212, column: 5, scope: !674)
!720 = !DILocation(line: 213, column: 5, scope: !674)
!721 = !DILocation(line: 214, column: 5, scope: !674)
!722 = !DILocation(line: 216, column: 12, scope: !674)
!723 = !DILocation(line: 216, column: 23, scope: !674)
!724 = !DILocation(line: 216, column: 12, scope: !674, atomGroup: 7, atomRank: 2)
!725 = !DILocation(line: 217, column: 23, scope: !674)
!726 = !DILocation(line: 217, column: 5, scope: !674)
!727 = !DILocation(line: 218, column: 5, scope: !674)
!728 = !DILocation(line: 219, column: 5, scope: !674)
!729 = !DILocation(line: 221, column: 12, scope: !674)
!730 = !DILocation(line: 221, column: 23, scope: !674)
!731 = !DILocation(line: 221, column: 12, scope: !674, atomGroup: 8, atomRank: 2)
!732 = !DILocation(line: 222, column: 23, scope: !674)
!733 = !DILocation(line: 222, column: 5, scope: !674)
!734 = !DILocation(line: 223, column: 5, scope: !674)
!735 = !DILocation(line: 224, column: 5, scope: !674)
!736 = !DILocation(line: 226, column: 12, scope: !674)
!737 = !DILocation(line: 226, column: 23, scope: !674)
!738 = !DILocation(line: 226, column: 12, scope: !674, atomGroup: 9, atomRank: 2)
!739 = !DILocation(line: 227, column: 23, scope: !674)
!740 = !DILocation(line: 227, column: 5, scope: !674)
!741 = !DILocation(line: 228, column: 5, scope: !674)
!742 = !DILocation(line: 229, column: 5, scope: !674)
!743 = !DILocation(line: 231, column: 12, scope: !674)
!744 = !DILocation(line: 231, column: 23, scope: !674)
!745 = !DILocation(line: 231, column: 12, scope: !674, atomGroup: 10, atomRank: 2)
!746 = !DILocation(line: 232, column: 23, scope: !674)
!747 = !DILocation(line: 232, column: 5, scope: !674)
!748 = !DILocation(line: 233, column: 5, scope: !674)
!749 = !DILocation(line: 234, column: 5, scope: !674)
!750 = !DILocation(line: 235, column: 5, scope: !674)
!751 = !DILocation(line: 237, column: 13, scope: !674)
!752 = !DILocation(line: 237, column: 24, scope: !674)
!753 = !DILocation(line: 238, column: 11, scope: !674)
!754 = !DILocation(line: 238, column: 13, scope: !674, atomGroup: 12, atomRank: 1)
!755 = !DILocation(line: 239, column: 11, scope: !674)
!756 = !DILocation(line: 239, column: 13, scope: !674, atomGroup: 13, atomRank: 1)
!757 = !DILocation(line: 240, column: 11, scope: !674)
!758 = !DILocation(line: 240, column: 20, scope: !674, atomGroup: 14, atomRank: 1)
!759 = !DILocation(line: 241, column: 21, scope: !674, atomGroup: 15, atomRank: 3)
!760 = !DILocation(line: 241, column: 21, scope: !674, atomGroup: 15, atomRank: 2)
!761 = !DILocation(line: 241, column: 11, scope: !674)
!762 = !DILocation(line: 241, column: 19, scope: !674, atomGroup: 15, atomRank: 1)
!763 = !DILocation(line: 242, column: 36, scope: !674)
!764 = !DILocation(line: 242, column: 45, scope: !674)
!765 = !DILocation(line: 242, column: 5, scope: !674)
!766 = !DILocation(line: 243, column: 25, scope: !674)
!767 = !DILocation(line: 243, column: 36, scope: !674)
!768 = !DILocation(line: 243, column: 11, scope: !674)
!769 = !DILocation(line: 243, column: 22, scope: !674, atomGroup: 16, atomRank: 1)
!770 = !DILocation(line: 244, column: 25, scope: !674)
!771 = !DILocation(line: 244, column: 36, scope: !674)
!772 = !DILocation(line: 244, column: 25, scope: !674, atomGroup: 17, atomRank: 2)
!773 = !DILocation(line: 244, column: 11, scope: !674)
!774 = !DILocation(line: 244, column: 5, scope: !674)
!775 = !DILocation(line: 244, column: 22, scope: !674, atomGroup: 17, atomRank: 1)
!776 = !DILocation(line: 245, column: 25, scope: !674)
!777 = !DILocation(line: 245, column: 36, scope: !674)
!778 = !DILocation(line: 245, column: 25, scope: !674, atomGroup: 18, atomRank: 2)
!779 = !DILocation(line: 245, column: 11, scope: !674)
!780 = !DILocation(line: 245, column: 5, scope: !674)
!781 = !DILocation(line: 245, column: 22, scope: !674, atomGroup: 18, atomRank: 1)
!782 = !DILocation(line: 246, column: 25, scope: !674)
!783 = !DILocation(line: 246, column: 36, scope: !674)
!784 = !DILocation(line: 246, column: 25, scope: !674, atomGroup: 19, atomRank: 2)
!785 = !DILocation(line: 246, column: 11, scope: !674)
!786 = !DILocation(line: 246, column: 5, scope: !674)
!787 = !DILocation(line: 246, column: 22, scope: !674, atomGroup: 19, atomRank: 1)
!788 = !DILocation(line: 247, column: 25, scope: !674)
!789 = !DILocation(line: 247, column: 36, scope: !674)
!790 = !DILocation(line: 247, column: 25, scope: !674, atomGroup: 20, atomRank: 2)
!791 = !DILocation(line: 247, column: 11, scope: !674)
!792 = !DILocation(line: 247, column: 5, scope: !674)
!793 = !DILocation(line: 247, column: 22, scope: !674, atomGroup: 20, atomRank: 1)
!794 = !DILocation(line: 248, column: 25, scope: !674)
!795 = !DILocation(line: 248, column: 36, scope: !674)
!796 = !DILocation(line: 248, column: 25, scope: !674, atomGroup: 21, atomRank: 2)
!797 = !DILocation(line: 248, column: 11, scope: !674)
!798 = !DILocation(line: 248, column: 5, scope: !674)
!799 = !DILocation(line: 248, column: 22, scope: !674, atomGroup: 21, atomRank: 1)
!800 = !DILocation(line: 249, column: 11, scope: !674)
!801 = !DILocation(line: 249, column: 18, scope: !674, atomGroup: 22, atomRank: 1)
!802 = !DILocation(line: 250, column: 11, scope: !674)
!803 = !DILocation(line: 250, column: 16, scope: !674, atomGroup: 23, atomRank: 1)
!804 = !DILocation(line: 252, column: 13, scope: !674)
!805 = !DILocation(line: 252, column: 24, scope: !674)
!806 = !DILocation(line: 253, column: 11, scope: !674)
!807 = !DILocation(line: 253, column: 13, scope: !674, atomGroup: 25, atomRank: 1)
!808 = !DILocation(line: 254, column: 11, scope: !674)
!809 = !DILocation(line: 254, column: 13, scope: !674, atomGroup: 26, atomRank: 1)
!810 = !DILocation(line: 255, column: 11, scope: !674)
!811 = !DILocation(line: 255, column: 22, scope: !674, atomGroup: 27, atomRank: 1)
!812 = !DILocation(line: 256, column: 23, scope: !674, atomGroup: 28, atomRank: 3)
!813 = !DILocation(line: 256, column: 23, scope: !674, atomGroup: 28, atomRank: 2)
!814 = !DILocation(line: 256, column: 11, scope: !674)
!815 = !DILocation(line: 256, column: 21, scope: !674, atomGroup: 28, atomRank: 1)
!816 = !DILocation(line: 257, column: 38, scope: !674)
!817 = !DILocation(line: 257, column: 49, scope: !674)
!818 = !DILocation(line: 257, column: 5, scope: !674)
!819 = !DILocation(line: 258, column: 27, scope: !674)
!820 = !DILocation(line: 258, column: 38, scope: !674)
!821 = !DILocation(line: 258, column: 27, scope: !674, atomGroup: 29, atomRank: 2)
!822 = !DILocation(line: 258, column: 11, scope: !674)
!823 = !DILocation(line: 258, column: 24, scope: !674, atomGroup: 29, atomRank: 1)
!824 = !DILocation(line: 259, column: 11, scope: !674)
!825 = !DILocation(line: 259, column: 18, scope: !674, atomGroup: 30, atomRank: 1)
!826 = !DILocation(line: 260, column: 11, scope: !674)
!827 = !DILocation(line: 260, column: 16, scope: !674, atomGroup: 31, atomRank: 1)
!828 = !DILocation(line: 262, column: 13, scope: !674)
!829 = !DILocation(line: 262, column: 24, scope: !674)
!830 = !DILocation(line: 262, column: 10, scope: !674, atomGroup: 32, atomRank: 1)
!831 = !DILocation(line: 263, column: 1, scope: !674, atomGroup: 33, atomRank: 1)
!832 = !DISubprogram(name: "Heap_Alloc", scope: !833, file: !833, line: 23, type: !834, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!833 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3")
!834 = !DISubroutineType(types: !835)
!835 = !{!836, !8, !5, !8, !8}
!836 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!837 = !DISubprogram(name: "memset", scope: !13, file: !13, line: 28, type: !838, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!838 = !DISubroutineType(types: !839)
!839 = !{!836, !836, !8, !5}
!840 = !DISubprogram(name: "HudSprite_InitTex", scope: !13, file: !13, line: 25, type: !841, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!841 = !DISubroutineType(types: !842)
!842 = !{null, !565, !653, !8, !8}
!843 = !DISubprogram(name: "HudSprite_Center", scope: !13, file: !13, line: 24, type: !844, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!844 = !DISubroutineType(types: !845)
!845 = !{null, !565}
!846 = distinct !DISubprogram(name: "HudTimer_Term", scope: !13, file: !13, line: 266, type: !323, scopeLine: 266, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !847, keyInstructions: true)
!847 = !{!848}
!848 = !DILocalVariable(name: "i", scope: !846, file: !13, line: 267, type: !8)
!849 = !DILocation(line: 269, column: 9, scope: !850)
!850 = distinct !DILexicalBlock(scope: !846, file: !13, line: 269, column: 9)
!851 = !DILocation(line: 269, column: 20, scope: !850)
!852 = !DILocation(line: 269, column: 24, scope: !850, atomGroup: 1, atomRank: 2)
!853 = !DILocation(line: 269, column: 24, scope: !850, atomGroup: 1, atomRank: 1)
!854 = !DILocation(line: 270, column: 19, scope: !855)
!855 = distinct !DILexicalBlock(scope: !850, file: !13, line: 269, column: 30)
!856 = !DILocation(line: 270, column: 9, scope: !855)
!857 = !DILocation(line: 273, column: 13, scope: !858)
!858 = distinct !DILexicalBlock(scope: !859, file: !13, line: 273, column: 13)
!859 = distinct !DILexicalBlock(scope: !860, file: !13, line: 272, column: 29)
!860 = distinct !DILexicalBlock(scope: !846, file: !13, line: 272, column: 5)
!861 = !DILocation(line: 271, column: 5, scope: !855)
!862 = !DILocation(line: 0, scope: !846)
!863 = !DILocation(line: 273, column: 24, scope: !858)
!864 = !DILocation(line: 273, column: 32, scope: !858)
!865 = !DILocation(line: 273, column: 40, scope: !858, atomGroup: 5, atomRank: 2)
!866 = !DILocation(line: 273, column: 40, scope: !858, atomGroup: 5, atomRank: 1)
!867 = !DILocation(line: 274, column: 23, scope: !868)
!868 = distinct !DILexicalBlock(scope: !858, file: !13, line: 273, column: 46)
!869 = !DILocation(line: 274, column: 13, scope: !868)
!870 = !DILocation(line: 276, column: 13, scope: !871)
!871 = distinct !DILexicalBlock(scope: !859, file: !13, line: 276, column: 13)
!872 = !DILocation(line: 276, column: 24, scope: !871)
!873 = !DILocation(line: 275, column: 9, scope: !868)
!874 = !DILocation(line: 276, column: 32, scope: !871)
!875 = !DILocation(line: 276, column: 42, scope: !871, atomGroup: 6, atomRank: 2)
!876 = !DILocation(line: 276, column: 42, scope: !871, atomGroup: 6, atomRank: 1)
!877 = !DILocation(line: 277, column: 23, scope: !878)
!878 = distinct !DILexicalBlock(scope: !871, file: !13, line: 276, column: 48)
!879 = !DILocation(line: 277, column: 13, scope: !878)
!880 = !DILocation(line: 278, column: 9, scope: !878)
!881 = !DILocation(line: 273, column: 40, scope: !858, atomGroup: 46, atomRank: 2)
!882 = !DILocation(line: 273, column: 40, scope: !858, atomGroup: 46, atomRank: 1)
!883 = !DILocation(line: 276, column: 42, scope: !871, atomGroup: 47, atomRank: 2)
!884 = !DILocation(line: 276, column: 42, scope: !871, atomGroup: 47, atomRank: 1)
!885 = !DILocation(line: 280, column: 9, scope: !886)
!886 = distinct !DILexicalBlock(scope: !846, file: !13, line: 280, column: 9)
!887 = !DILocation(line: 280, column: 20, scope: !886)
!888 = !DILocation(line: 280, column: 25, scope: !886, atomGroup: 9, atomRank: 2)
!889 = !DILocation(line: 280, column: 25, scope: !886, atomGroup: 9, atomRank: 1)
!890 = !DILocation(line: 281, column: 19, scope: !891)
!891 = distinct !DILexicalBlock(scope: !886, file: !13, line: 280, column: 31)
!892 = !DILocation(line: 281, column: 9, scope: !891)
!893 = !DILocation(line: 283, column: 9, scope: !894)
!894 = distinct !DILexicalBlock(scope: !846, file: !13, line: 283, column: 9)
!895 = !DILocation(line: 282, column: 5, scope: !891)
!896 = !DILocation(line: 283, column: 19, scope: !894, atomGroup: 10, atomRank: 2)
!897 = !DILocation(line: 283, column: 19, scope: !894, atomGroup: 10, atomRank: 1)
!898 = !DILocation(line: 284, column: 19, scope: !899)
!899 = distinct !DILexicalBlock(scope: !894, file: !13, line: 283, column: 25)
!900 = !DILocation(line: 284, column: 9, scope: !899)
!901 = !DILocation(line: 285, column: 5, scope: !899)
!902 = !DILocation(line: 286, column: 1, scope: !846, atomGroup: 11, atomRank: 1)
!903 = !DISubprogram(name: "Heap_Free", scope: !833, file: !833, line: 24, type: !904, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!904 = !DISubroutineType(types: !905)
!905 = !{null, !836}
!906 = distinct !DISubprogram(name: "HudTimer_SetTime", scope: !13, file: !13, line: 289, type: !907, scopeLine: 289, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !909, keyInstructions: true)
!907 = !DISubroutineType(types: !908)
!908 = !{null, !8}
!909 = !{!910, !911}
!910 = !DILocalVariable(name: "seconds", arg: 1, scope: !906, file: !13, line: 289, type: !8)
!911 = !DILocalVariable(name: "spr", scope: !906, file: !13, line: 290, type: !50)
!912 = !DILocation(line: 0, scope: !906)
!913 = !DILocation(line: 292, column: 23, scope: !906)
!914 = !DILocation(line: 292, column: 34, scope: !906)
!915 = !DILocation(line: 292, column: 34, scope: !906, atomGroup: 1, atomRank: 2)
!916 = !DILocation(line: 292, column: 16, scope: !906)
!917 = !DILocation(line: 292, column: 21, scope: !906, atomGroup: 1, atomRank: 1)
!918 = !DILocation(line: 293, column: 5, scope: !906)
!919 = !DILocation(line: 293, column: 16, scope: !906)
!920 = !DILocation(line: 293, column: 22, scope: !906, atomGroup: 2, atomRank: 1)
!921 = !DILocation(line: 294, column: 5, scope: !906)
!922 = !DILocation(line: 294, column: 16, scope: !906)
!923 = !DILocation(line: 294, column: 24, scope: !906, atomGroup: 3, atomRank: 1)
!924 = !DILocation(line: 295, column: 12, scope: !906)
!925 = !DILocation(line: 295, column: 23, scope: !906)
!926 = !DILocation(line: 296, column: 23, scope: !906)
!927 = !DILocation(line: 296, column: 5, scope: !906)
!928 = !DILocation(line: 297, column: 5, scope: !906)
!929 = !DILocation(line: 298, column: 5, scope: !906)
!930 = !DILocation(line: 299, column: 5, scope: !906)
!931 = !DILocation(line: 300, column: 21, scope: !906)
!932 = !DILocation(line: 300, column: 32, scope: !906)
!933 = !DILocation(line: 300, column: 20, scope: !906)
!934 = !DILocation(line: 300, column: 5, scope: !906)
!935 = !DILocation(line: 301, column: 1, scope: !906, atomGroup: 5, atomRank: 1)
!936 = distinct !DISubprogram(name: "HudTimer_SetCount", scope: !13, file: !13, line: 305, type: !907, scopeLine: 305, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !937, keyInstructions: true)
!937 = !{!938, !939}
!938 = !DILocalVariable(name: "count", arg: 1, scope: !936, file: !13, line: 305, type: !8)
!939 = !DILocalVariable(name: "spr", scope: !936, file: !13, line: 306, type: !50)
!940 = !DILocation(line: 0, scope: !936)
!941 = !DILocation(line: 308, column: 5, scope: !936)
!942 = !DILocation(line: 308, column: 16, scope: !936)
!943 = !DILocation(line: 308, column: 21, scope: !936, atomGroup: 1, atomRank: 1)
!944 = !DILocation(line: 309, column: 5, scope: !936)
!945 = !DILocation(line: 309, column: 16, scope: !936)
!946 = !DILocation(line: 309, column: 22, scope: !936, atomGroup: 2, atomRank: 1)
!947 = !DILocation(line: 310, column: 5, scope: !936)
!948 = !DILocation(line: 310, column: 16, scope: !936)
!949 = !DILocation(line: 310, column: 24, scope: !936, atomGroup: 3, atomRank: 1)
!950 = !DILocation(line: 311, column: 12, scope: !936)
!951 = !DILocation(line: 311, column: 23, scope: !936)
!952 = !DILocation(line: 312, column: 23, scope: !936)
!953 = !DILocation(line: 312, column: 5, scope: !936)
!954 = !DILocation(line: 313, column: 5, scope: !936)
!955 = !DILocation(line: 314, column: 5, scope: !936)
!956 = !DILocation(line: 315, column: 5, scope: !936)
!957 = !DILocation(line: 316, column: 21, scope: !936)
!958 = !DILocation(line: 316, column: 32, scope: !936)
!959 = !DILocation(line: 316, column: 20, scope: !936)
!960 = !DILocation(line: 316, column: 5, scope: !936)
!961 = !DILocation(line: 317, column: 1, scope: !936, atomGroup: 5, atomRank: 1)
!962 = distinct !DISubprogram(name: "HudTimer_ShowMark", scope: !13, file: !13, line: 320, type: !323, scopeLine: 320, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!963 = !DILocation(line: 321, column: 5, scope: !962)
!964 = !DILocation(line: 321, column: 16, scope: !962)
!965 = !DILocation(line: 321, column: 21, scope: !962, atomGroup: 1, atomRank: 1)
!966 = !DILocation(line: 322, column: 1, scope: !962, atomGroup: 2, atomRank: 1)
!967 = distinct !DISubprogram(name: "HudTimer_ShowMark2", scope: !13, file: !13, line: 325, type: !323, scopeLine: 325, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!968 = !DILocation(line: 326, column: 5, scope: !967)
!969 = !DILocation(line: 326, column: 16, scope: !967)
!970 = !DILocation(line: 326, column: 21, scope: !967, atomGroup: 1, atomRank: 1)
!971 = !DILocation(line: 327, column: 1, scope: !967, atomGroup: 2, atomRank: 1)
!972 = distinct !DISubprogram(name: "HudTimer_Reset", scope: !13, file: !13, line: 330, type: !323, scopeLine: 330, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!973 = !DILocation(line: 331, column: 5, scope: !972)
!974 = !DILocation(line: 331, column: 16, scope: !972)
!975 = !DILocation(line: 331, column: 22, scope: !972, atomGroup: 1, atomRank: 1)
!976 = !DILocation(line: 332, column: 5, scope: !972)
!977 = !DILocation(line: 332, column: 16, scope: !972)
!978 = !DILocation(line: 332, column: 21, scope: !972, atomGroup: 2, atomRank: 1)
!979 = !DILocation(line: 333, column: 5, scope: !972)
!980 = !DILocation(line: 333, column: 16, scope: !972)
!981 = !DILocation(line: 333, column: 21, scope: !972, atomGroup: 3, atomRank: 1)
!982 = !DILocation(line: 334, column: 13, scope: !972)
!983 = !DILocation(line: 334, column: 24, scope: !972)
!984 = !DILocation(line: 334, column: 12, scope: !972)
!985 = !DILocation(line: 334, column: 5, scope: !972)
!986 = !DILocation(line: 335, column: 13, scope: !972)
!987 = !DILocation(line: 335, column: 24, scope: !972)
!988 = !DILocation(line: 335, column: 12, scope: !972)
!989 = !DILocation(line: 335, column: 5, scope: !972)
!990 = !DILocation(line: 336, column: 1, scope: !972, atomGroup: 4, atomRank: 1)
