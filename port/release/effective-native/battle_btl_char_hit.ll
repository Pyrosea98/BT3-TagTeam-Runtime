; ModuleID = '/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c'
source_filename = "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }

@gPortBodyTouch = external local_unnamed_addr global [32 x i32], align 16
@.str.1 = private unnamed_addr constant [12 x i8] c"Baby Vegeta\00", align 1, !dbg !0
@.str.4 = private unnamed_addr constant [4 x i8] c"Boo\00", align 1, !dbg !7
@.str.5 = private unnamed_addr constant [10 x i8] c"Majin Kuu\00", align 1, !dbg !12
@.str.6 = private unnamed_addr constant [10 x i8] c"Majin Duu\00", align 1, !dbg !17
@.str.7 = private unnamed_addr constant [5 x i8] c"Baby\00", align 1, !dbg !19
@.str.8 = private unnamed_addr constant [9 x i8] c"Super 17\00", align 1, !dbg !24
@.str.9 = private unnamed_addr constant [10 x i8] c"Super #17\00", align 1, !dbg !29
@.str.10 = private unnamed_addr constant [14 x i8] c"Super Android\00", align 1, !dbg !31
@.str.11 = private unnamed_addr constant [8 x i8] c"Android\00", align 1, !dbg !36
@.str.12 = private unnamed_addr constant [3 x i8] c"17\00", align 1, !dbg !41
@.str.13 = private unnamed_addr constant [3 x i8] c"18\00", align 1, !dbg !46
@.str.14 = private unnamed_addr constant [8 x i8] c"Cell Jr\00", align 1, !dbg !48
@.str.15 = private unnamed_addr constant [10 x i8] c"Bio-Broly\00", align 1, !dbg !50
@.str.16 = private unnamed_addr constant [10 x i8] c"Bio Broly\00", align 1, !dbg !52
@.str.17 = private unnamed_addr constant [5 x i8] c"Gero\00", align 1, !dbg !54
@.str.18 = private unnamed_addr constant [7 x i8] c"Wheelo\00", align 1, !dbg !56
@.str.19 = private unnamed_addr constant [7 x i8] c"Willow\00", align 1, !dbg !61
@.str.20 = private unnamed_addr constant [11 x i8] c"Hatchiyack\00", align 1, !dbg !63
@.str.21 = private unnamed_addr constant [10 x i8] c"Hatchiyak\00", align 1, !dbg !68
@.str.22 = private unnamed_addr constant [6 x i8] c"Metal\00", align 1, !dbg !70
@.str.23 = private unnamed_addr constant [6 x i8] c"robot\00", align 1, !dbg !75
@.str.24 = private unnamed_addr constant [7 x i8] c"Lychee\00", align 1, !dbg !77
@.str.25 = private unnamed_addr constant [6 x i8] c"Rilld\00", align 1, !dbg !79
@.str.26 = private unnamed_addr constant [6 x i8] c"Rildo\00", align 1, !dbg !81
@.str.27 = private unnamed_addr constant [9 x i8] c"Tamagami\00", align 1, !dbg !83
@.str.28 = private unnamed_addr constant [5 x i8] c"Luud\00", align 1, !dbg !85
@.str.33 = private unnamed_addr constant [7 x i8] c"Cooler\00", align 1, !dbg !87
@.str.34 = private unnamed_addr constant [6 x i8] c"Jeice\00", align 1, !dbg !89
@.str.35 = private unnamed_addr constant [7 x i8] c"Burter\00", align 1, !dbg !91
@.str.36 = private unnamed_addr constant [8 x i8] c"Janemba\00", align 1, !dbg !93
@.str.37 = private unnamed_addr constant [8 x i8] c"Piccolo\00", align 1, !dbg !95
@.str.38 = private unnamed_addr constant [8 x i8] c"Piccoro\00", align 1, !dbg !97
@.str.39 = private unnamed_addr constant [5 x i8] c"Cell\00", align 1, !dbg !99
@.str.40 = private unnamed_addr constant [7 x i8] c"Saibam\00", align 1, !dbg !101
@.str.41 = private unnamed_addr constant [11 x i8] c"Tambourine\00", align 1, !dbg !103
@.str.42 = private unnamed_addr constant [5 x i8] c"Drum\00", align 1, !dbg !105
@.str.43 = private unnamed_addr constant [7 x i8] c"Cymbal\00", align 1, !dbg !107
@.str.44 = private unnamed_addr constant [5 x i8] c"Slug\00", align 1, !dbg !109
@.str.45 = private unnamed_addr constant [7 x i8] c"Garlic\00", align 1, !dbg !111
@.str.46 = private unnamed_addr constant [6 x i8] c"Nouva\00", align 1, !dbg !113
@.str.47 = private unnamed_addr constant [6 x i8] c"Nuova\00", align 1, !dbg !115
@.str.48 = private unnamed_addr constant [4 x i8] c"Eis\00", align 1, !dbg !117
@.str.49 = private unnamed_addr constant [4 x i8] c"Syn\00", align 1, !dbg !119
@.str.50 = private unnamed_addr constant [6 x i8] c"Omega\00", align 1, !dbg !121
@switch.table.BtlColl_GetGuardKind = private unnamed_addr constant [12 x i32] [i32 4, i32 0, i32 0, i32 1, i32 1, i32 2, i32 2, i32 3, i32 3, i32 4, i32 0, i32 5], align 4
@switch.table.BtlColl_IsGuarding = private unnamed_addr constant [10 x i32] [i32 1, i32 0, i32 0, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 1], align 4
@switch.table.BtlHit_ApplyHit = private unnamed_addr constant [44 x i32] [i32 1, i32 1, i32 1, i32 1, i32 1, i32 1, i32 0, i32 4, i32 4, i32 0, i32 2, i32 2, i32 2, i32 3, i32 2, i32 0, i32 0, i32 0, i32 4, i32 4, i32 4, i32 4, i32 4, i32 4, i32 1, i32 1, i32 0, i32 0, i32 0, i32 0, i32 1, i32 1, i32 0, i32 4, i32 4, i32 3, i32 3, i32 1, i32 0, i32 0, i32 0, i32 0, i32 1, i32 1], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlHit_IsFromBehind(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !157 {
    #dbg_value(ptr %0, !277, !DIExpression(), !282)
    #dbg_value(ptr %1, !278, !DIExpression(), !282)
  %3 = tail call ptr @BtlChar_GetPos(ptr noundef %1) #8, !dbg !283
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !284
    #dbg_value(ptr addrspace(271) %4, !279, !DIExpression(), !282)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !285
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !285
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %1) #8, !dbg !286
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 100, !dbg !287
  %9 = load float, ptr %8, align 4, !dbg !287
  %10 = fadd float %6, %9, !dbg !288
  %11 = tail call float @BtlUtil_WrapAngle(float noundef %10) #8, !dbg !289
    #dbg_value(float %11, !281, !DIExpression(), !282)
  %12 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !290
  %13 = getelementptr inbounds nuw i8, ptr %12, i64 148, !dbg !291
  %14 = load float, ptr %13, align 4, !dbg !291
  %15 = fsub float %11, %14, !dbg !292
  %16 = tail call float @BtlUtil_WrapAngle(float noundef %15) #8, !dbg !293
    #dbg_value(float %16, !281, !DIExpression(), !282)
  %17 = tail call float @llvm.fabs.f32(float %16), !dbg !294
  %18 = fcmp olt float %17, 0x3FF921FB40000000, !dbg !296
  %19 = zext i1 %18 to i32, !dbg !282
  ret i32 %19, !dbg !297
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !298 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !302 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local range(i32 0, 5) i32 @BtlHit_GetVoiceKind(i32 noundef %0) local_unnamed_addr #4 !dbg !305 {
    #dbg_value(i32 %0, !309, !DIExpression(), !310)
  %2 = add i32 %0, -5, !dbg !311
  %3 = icmp ult i32 %2, 44, !dbg !311
  br i1 %3, label %4, label %8, !dbg !311

4:                                                ; preds = %1
  %5 = zext nneg i32 %2 to i64, !dbg !311
  %6 = getelementptr inbounds nuw i32, ptr @switch.table.BtlHit_ApplyHit, i64 %5, !dbg !311
  %7 = load i32, ptr %6, align 4, !dbg !311
  br label %8, !dbg !311

8:                                                ; preds = %1, %4
  %9 = phi i32 [ %7, %4 ], [ 0, %1 ], !dbg !310
  ret i32 %9, !dbg !312
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlHit_GetHitNo(ptr noundef %0) local_unnamed_addr #0 !dbg !313 {
    #dbg_value(ptr %0, !317, !DIExpression(), !345)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !346
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !347
    #dbg_value(ptr addrspace(271) %3, !318, !DIExpression(), !345)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 5728, !dbg !348
  %5 = load ptr addrspace(271), ptr addrspace(271) %4, align 4, !dbg !348
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 98336, !dbg !350
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !350
  %8 = and i32 %7, 251658240, !dbg !351
  %9 = icmp eq i32 %8, 0, !dbg !352
  br i1 %9, label %14, label %10, !dbg !353

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3245, !dbg !354
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !356
  %13 = sext i8 %12 to i32, !dbg !357
  br label %20, !dbg !358

14:                                               ; preds = %1
  %15 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 101) #8, !dbg !359
  %16 = icmp eq i32 %15, 0, !dbg !361
  br i1 %16, label %20, label %17, !dbg !362

17:                                               ; preds = %14
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 3912, !dbg !363
  %19 = load i32, ptr %18, align 4, !dbg !365
  br label %20, !dbg !366

20:                                               ; preds = %14, %17, %10
  %21 = phi i32 [ %13, %10 ], [ %19, %17 ], [ -1, %14 ], !dbg !345
  ret i32 %21, !dbg !367
}

; Function Attrs: noimplicitfloat
declare !dbg !368 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !372 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlHit_ApplyGuard(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !375 {
    #dbg_value(ptr %0, !379, !DIExpression(), !394)
    #dbg_value(ptr %1, !380, !DIExpression(), !394)
    #dbg_value(i32 %2, !381, !DIExpression(), !394)
  %4 = tail call i32 @BtlAtk_GetFlags(ptr noundef %0) #8, !dbg !395
  %5 = and i32 %4, 65536, !dbg !397
  %6 = icmp eq i32 %5, 0, !dbg !398
  br i1 %6, label %8, label %7, !dbg !399

7:                                                ; preds = %3
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 37) #8, !dbg !400
  br label %8, !dbg !402

8:                                                ; preds = %7, %3
  %9 = tail call i32 @BtlAtk_GetFlags(ptr noundef %0) #8, !dbg !403
  %10 = and i32 %9, 131072, !dbg !405
  %11 = icmp eq i32 %10, 0, !dbg !406
  br i1 %11, label %13, label %12, !dbg !407

12:                                               ; preds = %8
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 38) #8, !dbg !408
  br label %13, !dbg !410

13:                                               ; preds = %12, %8
  %14 = tail call i32 @BtlAtk_GetFlags(ptr noundef %0) #8, !dbg !411
  %15 = and i32 %14, 262144, !dbg !413
  %16 = icmp eq i32 %15, 0, !dbg !414
  br i1 %16, label %18, label %17, !dbg !415

17:                                               ; preds = %13
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 39) #8, !dbg !416
  br label %18, !dbg !418

18:                                               ; preds = %17, %13
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 138) #8, !dbg !419
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 93) #8, !dbg !420
  switch i32 %2, label %33 [
    i32 1, label %19
    i32 0, label %20
    i32 2, label %20
    i32 3, label %20
    i32 4, label %20
    i32 5, label %21
    i32 6, label %26
    i32 7, label %27
    i32 8, label %30
  ], !dbg !421

19:                                               ; preds = %18
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 34) #8, !dbg !422
  br label %33, !dbg !424

20:                                               ; preds = %18, %18, %18, %18
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 28) #8, !dbg !425
  br label %33, !dbg !426

21:                                               ; preds = %18
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 108) #8, !dbg !427
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 134) #8, !dbg !428
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 3456, !dbg !429
  %23 = load i32, ptr %22, align 4, !dbg !430
  %24 = tail call i32 @llvm.smin.i32(i32 %23, i32 50000), !dbg !431
  %25 = add nsw i32 %24, 50000, !dbg !431
  store i32 %25, ptr %22, align 4, !dbg !433
  br label %33, !dbg !431

26:                                               ; preds = %18
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 33) #8, !dbg !434
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 111) #8, !dbg !435
  br label %33, !dbg !436

27:                                               ; preds = %18
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 36) #8, !dbg !437
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 111) #8, !dbg !438
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 4900, !dbg !439
  store i32 2, ptr %28, align 4, !dbg !440
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 4904, !dbg !441
  store i32 1, ptr %29, align 4, !dbg !442
  br label %33, !dbg !443

30:                                               ; preds = %18
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 33) #8, !dbg !444
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 111) #8, !dbg !445
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 4900, !dbg !446
  store i32 2, ptr %31, align 4, !dbg !447
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 4904, !dbg !448
  store i32 1, ptr %32, align 4, !dbg !449
  br label %33, !dbg !450

33:                                               ; preds = %21, %18, %30, %27, %26, %20, %19
  %34 = load i32, ptr %0, align 4, !dbg !451
  %35 = load i32, ptr %1, align 4, !dbg !453
  %36 = tail call i32 @Port_PowerArmorTier(i32 noundef %34, i32 noundef %35) #9, !dbg !454
  %37 = icmp sgt i32 %36, 1, !dbg !455
  br i1 %37, label %38, label %41, !dbg !456

38:                                               ; preds = %33
  %39 = getelementptr inbounds nuw i8, ptr %1, i64 4016, !dbg !457
  store i32 2, ptr %39, align 4, !dbg !459
  %40 = getelementptr inbounds nuw i8, ptr %1, i64 4072, !dbg !460
  store i32 3, ptr %40, align 4, !dbg !461
  br label %80, !dbg !462

41:                                               ; preds = %33
    #dbg_value(float 1.000000e+00, !382, !DIExpression(), !394)
  switch i32 %2, label %58 [
    i32 8, label %55
    i32 7, label %52
    i32 2, label %42
    i32 3, label %43
    i32 4, label %44
    i32 5, label %45
    i32 6, label %51
  ], !dbg !463

42:                                               ; preds = %41
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 104) #8, !dbg !464
  br label %58, !dbg !465

43:                                               ; preds = %41
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 105) #8, !dbg !466
  br label %58, !dbg !467

44:                                               ; preds = %41
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 106) #8, !dbg !468
  br label %58, !dbg !469

45:                                               ; preds = %41
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %1, i32 noundef 32) #8, !dbg !470
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 109) #8, !dbg !471
  %46 = tail call i32 @BtlAtk_GetGuardKiCost(ptr noundef nonnull %0) #8, !dbg !472
    #dbg_value(i32 %46, !386, !DIExpression(), !473)
    #dbg_value(ptr %1, !389, !DIExpression(), !473)
  %47 = tail call i32 @BtlMember_SpendKi(ptr noundef nonnull %1, i32 noundef %46, i32 noundef 0) #8, !dbg !474
  %48 = tail call i32 @BtlMember_IsKiEmpty(ptr noundef nonnull %1) #8, !dbg !475
  %49 = icmp eq i32 %48, 0, !dbg !477
  br i1 %49, label %58, label %50, !dbg !478

50:                                               ; preds = %45
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %1, i32 noundef 190) #8, !dbg !479
  br label %58, !dbg !481

51:                                               ; preds = %41
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 110) #8, !dbg !482
  tail call void @BtlMember_AddBlast(ptr noundef nonnull %1, i32 noundef 50000) #8, !dbg !483
    #dbg_value(float 5.000000e-01, !382, !DIExpression(), !394)
  br label %58, !dbg !484

52:                                               ; preds = %41
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 112) #8, !dbg !485
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %1, i32 noundef 18) #8, !dbg !486
  %53 = getelementptr inbounds nuw i8, ptr %1, i64 4900, !dbg !487
  store i32 3, ptr %53, align 4, !dbg !488
  %54 = getelementptr inbounds nuw i8, ptr %1, i64 4904, !dbg !489
  store i32 0, ptr %54, align 4, !dbg !490
  br label %58, !dbg !491

55:                                               ; preds = %41
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 123) #8, !dbg !492
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 4900, !dbg !493
  store i32 3, ptr %56, align 4, !dbg !494
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 4904, !dbg !495
  store i32 0, ptr %57, align 4, !dbg !496
  br label %58, !dbg !497

58:                                               ; preds = %45, %50, %41, %55, %52, %51, %44, %43, %42
  %59 = phi float [ 1.000000e+00, %41 ], [ 1.000000e+00, %55 ], [ 1.000000e+00, %52 ], [ 1.000000e+00, %42 ], [ 1.000000e+00, %43 ], [ 1.000000e+00, %44 ], [ 5.000000e-01, %51 ], [ 5.000000e-01, %50 ], [ 5.000000e-01, %45 ], !dbg !394
    #dbg_value(float %59, !382, !DIExpression(), !394)
  %60 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #8, !dbg !498
  %61 = addrspacecast ptr %60 to ptr addrspace(271), !dbg !499
    #dbg_value(ptr addrspace(271) %61, !385, !DIExpression(), !394)
  %62 = tail call float @BtlAtk_GetPushOnGuard(ptr noundef nonnull %0) #8, !dbg !500
  %63 = fmul float %59, %62, !dbg !501
    #dbg_value(float %63, !390, !DIExpression(), !502)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 148, !dbg !503
  %65 = load float, ptr addrspace(271) %64, align 4, !dbg !504
    #dbg_value(float %65, !392, !DIExpression(), !502)
    #dbg_value(ptr %1, !393, !DIExpression(), !502)
  tail call void @BtlMove_SetImpulseYaw(ptr noundef nonnull %1, float noundef %65, float noundef %63) #8, !dbg !505
  %66 = tail call i32 @BtlAtk_GetGuardFlagSel(ptr noundef nonnull %0) #8, !dbg !506
  switch i32 %66, label %70 [
    i32 0, label %68
    i32 1, label %67
  ], !dbg !507

67:                                               ; preds = %58
  br label %68, !dbg !508

68:                                               ; preds = %58, %67
  %69 = phi i32 [ 103, %67 ], [ 102, %58 ]
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef %69) #8, !dbg !510
  br label %70, !dbg !511

70:                                               ; preds = %68, %58
  %71 = tail call float @BtlAtk_GetShakePowerB(ptr noundef nonnull %0) #8, !dbg !511
    #dbg_value(float %71, !383, !DIExpression(), !394)
  %72 = tail call float @BtlAtk_GetShakeTimeB(ptr noundef nonnull %0) #8, !dbg !512
    #dbg_value(float %72, !384, !DIExpression(), !394)
  %73 = tail call i32 @BtlAtk_GetFlags(ptr noundef nonnull %0) #8, !dbg !513
  %74 = and i32 %73, 2048, !dbg !515
  %75 = icmp eq i32 %74, 0, !dbg !516
  br i1 %75, label %77, label %76, !dbg !517

76:                                               ; preds = %70
  tail call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef %71, float noundef %72) #8, !dbg !518
  br label %77, !dbg !520

77:                                               ; preds = %76, %70
  tail call void @ChrCam_AddShake(ptr noundef nonnull %1, float noundef %71, float noundef %72) #8, !dbg !521
  %78 = fmul float %71, 5.000000e-01, !dbg !522
  %79 = fmul float %72, 5.000000e-01, !dbg !523
  tail call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef %78, float noundef %79) #8, !dbg !524
  tail call void @BtlChar_Vibrate(ptr noundef nonnull %1, float noundef %78, float noundef %79) #8, !dbg !525
  br label %80, !dbg !526

80:                                               ; preds = %77, %38
  ret void, !dbg !527
}

; Function Attrs: noimplicitfloat
declare !dbg !528 dso_local i32 @BtlAtk_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !529 dso_local void @BtlChar_SetFxBit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !532 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !533 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !534 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_PowerArmorTier(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !535 {
    #dbg_value(i32 %0, !539, !DIExpression(), !560)
    #dbg_value(i32 %1, !540, !DIExpression(), !560)
  %3 = or i32 %1, %0, !dbg !561
  %4 = icmp slt i32 %3, 0, !dbg !561
  %5 = icmp eq i32 %0, %1
  %6 = or i1 %5, %4, !dbg !561
  br i1 %6, label %91, label %7, !dbg !561

7:                                                ; preds = %2
  %8 = tail call i32 @BtlChar_GetCount() #8, !dbg !563
  %9 = icmp slt i32 %0, %8, !dbg !564
  br i1 %9, label %10, label %91, !dbg !565

10:                                               ; preds = %7
  %11 = tail call i32 @BtlChar_GetCount() #8, !dbg !566
  %12 = icmp slt i32 %1, %11, !dbg !567
  br i1 %12, label %13, label %91, !dbg !568

13:                                               ; preds = %10
  %14 = tail call i32 @Port_NetActive() #8, !dbg !569
  %15 = icmp eq i32 %14, 0, !dbg !570
  br i1 %15, label %16, label %91, !dbg !571

16:                                               ; preds = %13
  %17 = tail call i32 @BattleReplay_IsActive() #8, !dbg !572
  %18 = icmp eq i32 %17, 0, !dbg !573
  br i1 %18, label %19, label %91, !dbg !574

19:                                               ; preds = %16
  %20 = tail call i32 @Port_StoryHeld(i32 noundef %0) #8, !dbg !575
  %21 = icmp eq i32 %20, 0, !dbg !577
  br i1 %21, label %22, label %91, !dbg !578

22:                                               ; preds = %19
  %23 = tail call i32 @Port_StoryHeld(i32 noundef %1) #8, !dbg !579
  %24 = icmp eq i32 %23, 0, !dbg !580
  br i1 %24, label %25, label %91, !dbg !581

25:                                               ; preds = %22
  %26 = tail call i32 @Port_SequencePartner(i32 noundef %0) #8, !dbg !582
  %27 = icmp sgt i32 %26, -1, !dbg !583
  br i1 %27, label %91, label %28, !dbg !584

28:                                               ; preds = %25
  %29 = tail call i32 @Port_SequencePartner(i32 noundef %1) #8, !dbg !585
  %30 = icmp sgt i32 %29, -1, !dbg !586
  br i1 %30, label %91, label %31, !dbg !587

31:                                               ; preds = %28
  %32 = tail call i32 @Port_DragonPowerTier(i32 noundef %0, i32 noundef %1) #8, !dbg !588
    #dbg_value(i32 %32, !556, !DIExpression(), !589)
  %33 = icmp slt i32 %32, 0, !dbg !590
  br i1 %33, label %34, label %91

34:                                               ; preds = %31
  %35 = tail call i32 @Port_PercentArmorActive() #8, !dbg !592
  %36 = icmp eq i32 %35, 0, !dbg !594
  br i1 %36, label %39, label %37, !dbg !595

37:                                               ; preds = %34
  %38 = tail call fastcc i32 @percent_armor_tier(i32 noundef %0, i32 noundef %1) #9, !dbg !596
  br label %91, !dbg !597

39:                                               ; preds = %34
  %40 = tail call ptr @BtlChar_Get(i32 noundef %0) #8, !dbg !598
  %41 = addrspacecast ptr %40 to ptr addrspace(271), !dbg !599
    #dbg_value(ptr addrspace(271) %41, !541, !DIExpression(), !560)
  %42 = tail call ptr @BtlChar_Get(i32 noundef %1) #8, !dbg !600
  %43 = addrspacecast ptr %42 to ptr addrspace(271), !dbg !601
    #dbg_value(ptr addrspace(271) %43, !543, !DIExpression(), !560)
  %44 = icmp ne ptr addrspace(271) %41, null, !dbg !602
  %45 = icmp ne ptr addrspace(271) %43, null
  %46 = select i1 %44, i1 %45, i1 false, !dbg !604
  br i1 %46, label %47, label %91, !dbg !604

47:                                               ; preds = %39
  %48 = tail call ptr @BtlMember_GetActive(ptr noundef %40) #8, !dbg !605
  %49 = addrspacecast ptr %48 to ptr addrspace(271), !dbg !606
    #dbg_value(ptr addrspace(271) %49, !544, !DIExpression(), !560)
  %50 = tail call ptr @BtlMember_GetActive(ptr noundef %42) #8, !dbg !607
  %51 = addrspacecast ptr %50 to ptr addrspace(271), !dbg !608
    #dbg_value(ptr addrspace(271) %51, !551, !DIExpression(), !560)
  %52 = icmp ne ptr addrspace(271) %49, null, !dbg !609
  %53 = icmp ne ptr addrspace(271) %51, null
  %54 = select i1 %52, i1 %53, i1 false, !dbg !611
  br i1 %54, label %55, label %91, !dbg !611

55:                                               ; preds = %47
  %56 = load i32, ptr addrspace(271) %49, align 4, !dbg !612
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 4, !dbg !613
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !613
  %59 = tail call i64 @Port_CharaPowerValue(i32 noundef %56, i32 noundef %58) #8, !dbg !614
    #dbg_value(i64 %59, !552, !DIExpression(), !560)
  %60 = load i32, ptr addrspace(271) %51, align 4, !dbg !615
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 4, !dbg !616
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !616
  %63 = tail call i64 @Port_CharaPowerValue(i32 noundef %60, i32 noundef %62) #8, !dbg !617
    #dbg_value(i64 %63, !553, !DIExpression(), !560)
  %64 = tail call i32 @Port_WorldFinalRank(i32 noundef %0) #8, !dbg !618
  %65 = tail call i64 @Port_WorldFinalPower(i32 noundef %64, i64 noundef %59) #8, !dbg !619
    #dbg_value(i64 %65, !552, !DIExpression(), !560)
  %66 = tail call i32 @Port_WorldFinalRank(i32 noundef %1) #8, !dbg !620
  %67 = tail call i64 @Port_WorldFinalPower(i32 noundef %66, i64 noundef %63) #8, !dbg !621
    #dbg_value(i64 %67, !553, !DIExpression(), !560)
  %68 = load i32, ptr addrspace(271) %49, align 4, !dbg !622
  %69 = tail call i32 @Port_StoryActorPower(i32 noundef %0, i32 noundef %68) #8, !dbg !623
    #dbg_value(i32 %69, !554, !DIExpression(), !560)
  %70 = load i32, ptr addrspace(271) %51, align 4, !dbg !624
  %71 = tail call i32 @Port_StoryActorPower(i32 noundef %1, i32 noundef %70) #8, !dbg !625
    #dbg_value(i32 %71, !555, !DIExpression(), !560)
  %72 = icmp sgt i32 %69, 0, !dbg !626
  %73 = zext nneg i32 %69 to i64
  %74 = select i1 %72, i64 %73, i64 %65, !dbg !628
    #dbg_value(i64 %74, !552, !DIExpression(), !560)
  %75 = icmp sgt i32 %71, 0, !dbg !629
  %76 = zext nneg i32 %71 to i64, !dbg !631
  %77 = select i1 %75, i64 %76, i64 %67, !dbg !631
    #dbg_value(i64 %77, !553, !DIExpression(), !560)
  %78 = tail call i32 @Port_BattleScaleMode() #8, !dbg !632
    #dbg_value(i32 %78, !558, !DIExpression(), !633)
  %79 = icmp sgt i32 %78, 1, !dbg !634
  br i1 %79, label %80, label %91

80:                                               ; preds = %55
    #dbg_value(i64 %74, !636, !DIExpression(), !643)
    #dbg_value(i64 %77, !642, !DIExpression(), !643)
  %81 = icmp slt i64 %74, 1, !dbg !645
  %82 = icmp slt i64 %77, 1
  %83 = or i1 %81, %82, !dbg !647
  br i1 %83, label %91, label %84, !dbg !647

84:                                               ; preds = %80
  %85 = udiv i64 %77, 50, !dbg !648
  %86 = icmp samesign ugt i64 %74, %85, !dbg !649
  br i1 %86, label %87, label %91, !dbg !650

87:                                               ; preds = %84
    #dbg_value(i64 %74, !651, !DIExpression(), !655)
    #dbg_value(i64 %77, !654, !DIExpression(), !655)
  %88 = udiv i64 %77, 5, !dbg !657
  %89 = icmp samesign ule i64 %74, %88, !dbg !658
  %90 = zext i1 %89 to i32, !dbg !659
  br label %91, !dbg !660

91:                                               ; preds = %87, %84, %80, %47, %39, %19, %22, %25, %28, %2, %7, %10, %13, %16, %55, %31, %37
  %92 = phi i32 [ %32, %31 ], [ 0, %2 ], [ %38, %37 ], [ 0, %47 ], [ 0, %55 ], [ 0, %39 ], [ 0, %19 ], [ 0, %16 ], [ 0, %13 ], [ 0, %10 ], [ 0, %7 ], [ 0, %28 ], [ 0, %25 ], [ 0, %22 ], [ 0, %80 ], [ %90, %87 ], [ 2, %84 ], !dbg !560
  ret i32 %92, !dbg !661
}

; Function Attrs: noimplicitfloat
declare !dbg !662 dso_local i32 @BtlAtk_GetGuardKiCost(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !663 dso_local i32 @BtlMember_SpendKi(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !666 dso_local i32 @BtlMember_IsKiEmpty(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !667 dso_local void @BtlMember_AddBlast(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !668 dso_local void @BtlChar_PlayVoice(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !669 dso_local float @BtlAtk_GetPushOnGuard(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !672 dso_local void @BtlMove_SetImpulseYaw(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !675 dso_local i32 @BtlAtk_GetGuardFlagSel(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !676 dso_local float @BtlAtk_GetShakePowerB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !677 dso_local float @BtlAtk_GetShakeTimeB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !678 dso_local void @ChrCam_AddShake(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !679 dso_local void @BtlChar_Vibrate(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @BtlHit_CheckNear(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !680 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !688
    #dbg_assign(i1 poison, !684, !DIExpression(), !688, ptr %3, !DIExpression(), !689)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !690
    #dbg_assign(i1 poison, !685, !DIExpression(), !690, ptr %4, !DIExpression(), !689)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !691
    #dbg_assign(i1 poison, !686, !DIExpression(), !691, ptr %5, !DIExpression(), !689)
    #dbg_value(ptr %0, !682, !DIExpression(), !689)
    #dbg_value(ptr %1, !683, !DIExpression(), !689)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !692
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !693
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !694
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 66) #8, !dbg !695
  %7 = icmp eq i32 %6, 0, !dbg !697
  br i1 %7, label %8, label %34, !dbg !698

8:                                                ; preds = %2
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 74) #8, !dbg !699
  %10 = icmp eq i32 %9, 0, !dbg !701
  br i1 %10, label %11, label %14, !dbg !702

11:                                               ; preds = %8
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 75) #8, !dbg !703
  %13 = icmp eq i32 %12, 0, !dbg !705
  br i1 %13, label %34, label %14, !dbg !706

14:                                               ; preds = %11, %8
  %15 = phi float [ 5.000000e+00, %8 ], [ 2.000000e+00, %11 ]
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !707
  %17 = load i32, ptr %16, align 4, !dbg !707
  %18 = tail call float @BtlCharApi_GetHeight(i32 noundef %17) #8, !dbg !707
  %19 = fmul float %18, %15, !dbg !707
    #dbg_value(float %19, !687, !DIExpression(), !689)
  %20 = fcmp olt float %19, 2.000000e+01, !dbg !708
  %21 = select i1 %20, float 2.000000e+01, float %19, !dbg !710
    #dbg_value(float %21, !687, !DIExpression(), !689)
  %22 = fcmp ogt float %21, 1.500000e+02, !dbg !711
  %23 = select i1 %22, float 1.500000e+02, float %21, !dbg !713
    #dbg_value(float %23, !687, !DIExpression(), !689)
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !714
  %25 = load i32, ptr %24, align 4, !dbg !714
  call void @BtlCharApi_GetNodePos(i32 noundef %25, i32 noundef 3, ptr noundef nonnull %3) #8, !dbg !715
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !716
  %27 = load i32, ptr %26, align 4, !dbg !716
  call void @BtlCharApi_GetNodePos(i32 noundef %27, i32 noundef 3, ptr noundef nonnull %4) #8, !dbg !717
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %4) #8, !dbg !718
  %28 = call float @Vec3_Length(ptr noundef nonnull %5) #8, !dbg !719
  %29 = fcmp olt float %28, %23, !dbg !721
  br i1 %29, label %30, label %34, !dbg !722

30:                                               ; preds = %14
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 101) #8, !dbg !723
  %31 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 75) #8, !dbg !725
  %32 = icmp eq i32 %31, 0, !dbg !727
  br i1 %32, label %34, label %33, !dbg !728

33:                                               ; preds = %30
  call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 75) #8, !dbg !729
  br label %34, !dbg !731

34:                                               ; preds = %14, %33, %30, %11, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !732
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !732
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !732
  ret i32 0, !dbg !733
}

; Function Attrs: noimplicitfloat
declare !dbg !734 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !737 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !741 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !744 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_PercentImpact(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !747 {
    #dbg_value(i32 %0, !751, !DIExpression(), !771)
    #dbg_value(i32 %1, !752, !DIExpression(), !771)
    #dbg_value(i32 %2, !753, !DIExpression(), !771)
    #dbg_value(i32 %3, !754, !DIExpression(), !771)
    #dbg_value(i32 %4, !755, !DIExpression(), !771)
  %6 = icmp slt i32 %4, 1, !dbg !772
  br i1 %6, label %89, label %7, !dbg !774

7:                                                ; preds = %5
  %8 = tail call i32 @Port_PercentArmorActive() #8, !dbg !775
  %9 = icmp eq i32 %8, 0, !dbg !776
  %10 = or i32 %1, %0, !dbg !777
  %11 = icmp slt i32 %10, 0, !dbg !777
  %12 = or i1 %11, %9, !dbg !777
  %13 = icmp eq i32 %0, %1
  %14 = or i1 %13, %12, !dbg !777
  br i1 %14, label %89, label %15, !dbg !777

15:                                               ; preds = %7
  %16 = tail call i32 @BtlChar_GetCount() #8, !dbg !778
  %17 = icmp slt i32 %0, %16, !dbg !779
  br i1 %17, label %18, label %89, !dbg !780

18:                                               ; preds = %15
  %19 = tail call i32 @BtlChar_GetCount() #8, !dbg !781
  %20 = icmp slt i32 %1, %19, !dbg !782
  br i1 %20, label %21, label %89, !dbg !783

21:                                               ; preds = %18
  %22 = tail call ptr @BtlChar_Get(i32 noundef %0) #8, !dbg !784
    #dbg_value(ptr %22, !756, !DIExpression(), !771)
  %23 = tail call ptr @BtlChar_Get(i32 noundef %1) #8, !dbg !785
    #dbg_value(ptr %23, !757, !DIExpression(), !771)
  %24 = icmp ne ptr %22, null, !dbg !786
  %25 = icmp ne ptr %23, null
  %26 = select i1 %24, i1 %25, i1 false, !dbg !788
  br i1 %26, label %27, label %89, !dbg !788

27:                                               ; preds = %21
  %28 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %22) #8, !dbg !789
    #dbg_value(ptr %28, !758, !DIExpression(), !771)
  %29 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %23) #8, !dbg !790
    #dbg_value(ptr %29, !760, !DIExpression(), !771)
  %30 = icmp ne ptr %28, null, !dbg !791
  %31 = icmp ne ptr %29, null
  %32 = select i1 %30, i1 %31, i1 false, !dbg !793
  br i1 %32, label %33, label %89, !dbg !793

33:                                               ; preds = %27
  %34 = icmp sgt i32 %2, -1, !dbg !794
  br i1 %34, label %39, label %35, !dbg !795

35:                                               ; preds = %33
  %36 = load i32, ptr %28, align 4, !dbg !796
  %37 = getelementptr inbounds nuw i8, ptr %28, i64 4, !dbg !797
  %38 = load i32, ptr %37, align 4, !dbg !797
  br label %39, !dbg !798

39:                                               ; preds = %33, %35
  %40 = phi i32 [ %36, %35 ], [ %2, %33 ]
  %41 = phi i32 [ %38, %35 ], [ %3, %33 ], !dbg !798
  %42 = tail call fastcc i64 @tournament_actor_power(i32 noundef %0, i32 noundef %40, i32 noundef %41) #9, !dbg !799
    #dbg_value(i64 %42, !761, !DIExpression(), !771)
  %43 = load i32, ptr %29, align 4, !dbg !800
  %44 = getelementptr inbounds nuw i8, ptr %29, i64 4, !dbg !801
  %45 = load i32, ptr %44, align 4, !dbg !801
  %46 = tail call fastcc i64 @tournament_actor_power(i32 noundef %1, i32 noundef %43, i32 noundef %45) #9, !dbg !802
    #dbg_value(i64 %46, !762, !DIExpression(), !771)
  %47 = icmp sgt i64 %42, 0, !dbg !803
  %48 = icmp sgt i64 %46, %42
  %49 = select i1 %47, i1 %48, i1 false, !dbg !805
  br i1 %49, label %50, label %89, !dbg !805

50:                                               ; preds = %39
  %51 = tail call i32 @Port_PercentArmorTier(i64 noundef %42, i64 noundef %46) #8, !dbg !806
  %52 = icmp eq i32 %51, 2, !dbg !807
  br i1 %52, label %53, label %89, !dbg !808

53:                                               ; preds = %50
    #dbg_value(i64 %42, !763, !DIExpression(), !771)
    #dbg_value(i64 %46, !765, !DIExpression(), !771)
    #dbg_value(i64 0, !766, !DIExpression(), !771)
  %54 = zext nneg i32 %4 to i64, !dbg !809
  %55 = tail call { i64, i1 } @llvm.umul.with.overflow.i64(i64 %54, i64 %42), !dbg !810
  %56 = extractvalue { i64, i1 } %55, 1, !dbg !810
  br i1 %56, label %60, label %57, !dbg !811

57:                                               ; preds = %53
  %58 = mul i64 %42, %54, !dbg !812
  %59 = udiv i64 %58, %46, !dbg !813
    #dbg_value(i64 %59, !766, !DIExpression(), !771)
  br label %84, !dbg !814

60:                                               ; preds = %53, %79
  %61 = phi i32 [ %82, %79 ], [ 1073741824, %53 ]
  %62 = phi i64 [ %81, %79 ], [ 0, %53 ]
  %63 = phi i64 [ %80, %79 ], [ 0, %53 ]
    #dbg_value(i32 %61, !770, !DIExpression(), !815)
    #dbg_value(i64 %62, !767, !DIExpression(), !815)
    #dbg_value(i64 %63, !766, !DIExpression(), !771)
  %64 = shl i64 %63, 1, !dbg !816
    #dbg_value(i64 %64, !766, !DIExpression(), !771)
  %65 = shl i64 %62, 1, !dbg !819
    #dbg_value(i64 %65, !767, !DIExpression(), !815)
  %66 = icmp uge i64 %65, %46, !dbg !820
  %67 = zext i1 %66 to i64, !dbg !822
  %68 = or disjoint i64 %64, %67, !dbg !822
  %69 = select i1 %66, i64 %46, i64 0, !dbg !822
  %70 = sub nuw i64 %65, %69, !dbg !822
    #dbg_value(i64 %70, !767, !DIExpression(), !815)
    #dbg_value(i64 %68, !766, !DIExpression(), !771)
  %71 = and i32 %61, %4, !dbg !823
  %72 = icmp eq i32 %71, 0, !dbg !825
  br i1 %72, label %79, label %73, !dbg !826

73:                                               ; preds = %60
  %74 = add i64 %70, %42, !dbg !827
    #dbg_value(i64 %74, !767, !DIExpression(), !815)
  %75 = icmp ult i64 %74, %46, !dbg !829
  br i1 %75, label %79, label %76, !dbg !831

76:                                               ; preds = %73
  %77 = sub nuw i64 %74, %46, !dbg !832
    #dbg_value(i64 %77, !767, !DIExpression(), !815)
  %78 = add i64 %68, 1, !dbg !834
    #dbg_value(i64 %78, !766, !DIExpression(), !771)
  br label %79, !dbg !835

79:                                               ; preds = %60, %76, %73
  %80 = phi i64 [ %78, %76 ], [ %68, %73 ], [ %68, %60 ], !dbg !836
  %81 = phi i64 [ %77, %76 ], [ %74, %73 ], [ %70, %60 ], !dbg !836
    #dbg_value(i64 %81, !767, !DIExpression(), !815)
    #dbg_value(i64 %80, !766, !DIExpression(), !771)
  %82 = lshr i32 %61, 1, !dbg !837
    #dbg_value(i32 %82, !770, !DIExpression(), !815)
  %83 = icmp eq i32 %82, 0, !dbg !838
  br i1 %83, label %84, label %60, !dbg !839, !llvm.loop !840

84:                                               ; preds = %79, %57
  %85 = phi i64 [ %59, %57 ], [ %80, %79 ], !dbg !771
    #dbg_value(i64 %85, !766, !DIExpression(), !771)
  %86 = icmp eq i64 %85, 0, !dbg !843
  %87 = trunc i64 %85 to i32, !dbg !844
  %88 = select i1 %86, i32 1, i32 %87, !dbg !844
  br label %89

89:                                               ; preds = %21, %84, %50, %39, %27, %5, %7, %15, %18
  %90 = phi i32 [ %4, %5 ], [ %4, %18 ], [ %4, %15 ], [ %4, %7 ], [ %4, %21 ], [ %4, %27 ], [ %88, %84 ], [ %4, %50 ], [ %4, %39 ], !dbg !771
  ret i32 %90, !dbg !845
}

; Function Attrs: noimplicitfloat
declare !dbg !846 dso_local i32 @Port_PercentArmorActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !849 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !852 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !855 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc i64 @tournament_actor_power(i32 noundef %0, i32 noundef %1, i32 noundef %2) unnamed_addr #0 !dbg !858 {
    #dbg_value(i32 %0, !862, !DIExpression(), !865)
    #dbg_value(i32 %1, !863, !DIExpression(), !865)
    #dbg_value(i32 %2, !864, !DIExpression(), !865)
  %4 = tail call i32 @Port_WorldFinalRank(i32 noundef %0) #8, !dbg !866
  %5 = tail call i64 @Port_CharaPowerValue(i32 noundef %1, i32 noundef %2) #8, !dbg !867
  %6 = tail call i64 @Port_WorldFinalPower(i32 noundef %4, i64 noundef %5) #8, !dbg !868
  ret i64 %6, !dbg !869
}

; Function Attrs: noimplicitfloat
declare !dbg !870 dso_local i32 @Port_PercentArmorTier(i64 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_PowerArmorStopsDamage(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !871 {
    #dbg_value(i32 %0, !873, !DIExpression(), !877)
    #dbg_value(i32 %1, !874, !DIExpression(), !877)
  %3 = tail call i32 @Port_DragonPowerTier(i32 noundef %0, i32 noundef %1) #8, !dbg !878
    #dbg_value(i32 %3, !875, !DIExpression(), !879)
  %4 = icmp slt i32 %3, 0, !dbg !880
  %5 = icmp samesign ugt i32 %3, 1, !dbg !882
  br i1 %4, label %6, label %12

6:                                                ; preds = %2
  %7 = tail call i32 @Port_PercentArmorActive() #8, !dbg !883
  %8 = icmp eq i32 %7, 0, !dbg !884
  br i1 %8, label %12, label %9, !dbg !885

9:                                                ; preds = %6
  %10 = tail call fastcc i32 @percent_armor_tier(i32 noundef %0, i32 noundef %1) #9, !dbg !886
  %11 = icmp eq i32 %10, 2, !dbg !887
  br label %12

12:                                               ; preds = %2, %6, %9
  %13 = phi i1 [ %5, %2 ], [ false, %6 ], [ %11, %9 ]
  %14 = zext i1 %13 to i32, !dbg !877
  ret i32 %14, !dbg !888
}

; Function Attrs: noimplicitfloat
declare !dbg !889 dso_local i32 @Port_DragonPowerTier(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc i32 @percent_armor_tier(i32 noundef %0, i32 noundef %1) unnamed_addr #0 !dbg !890 {
    #dbg_value(i32 %0, !892, !DIExpression(), !901)
    #dbg_value(i32 %1, !893, !DIExpression(), !901)
  %3 = or i32 %1, %0, !dbg !902
  %4 = icmp slt i32 %3, 0, !dbg !902
  %5 = icmp eq i32 %0, %1
  %6 = or i1 %5, %4, !dbg !902
  br i1 %6, label %47, label %7, !dbg !902

7:                                                ; preds = %2
  %8 = tail call i32 @BtlChar_GetCount() #8, !dbg !904
  %9 = icmp slt i32 %0, %8, !dbg !905
  br i1 %9, label %10, label %47, !dbg !906

10:                                               ; preds = %7
  %11 = tail call i32 @BtlChar_GetCount() #8, !dbg !907
  %12 = icmp slt i32 %1, %11, !dbg !908
  br i1 %12, label %13, label %47, !dbg !909

13:                                               ; preds = %10
  %14 = tail call ptr @BtlChar_Get(i32 noundef %0) #8, !dbg !910
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !911
    #dbg_value(ptr addrspace(271) %15, !894, !DIExpression(), !901)
  %16 = tail call ptr @BtlChar_Get(i32 noundef %1) #8, !dbg !912
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !913
    #dbg_value(ptr addrspace(271) %17, !895, !DIExpression(), !901)
  %18 = icmp eq ptr addrspace(271) %15, null, !dbg !914
  br i1 %18, label %21, label %19, !dbg !915

19:                                               ; preds = %13
  %20 = tail call ptr @BtlMember_GetActive(ptr noundef %14) #8, !dbg !916
  br label %21, !dbg !917

21:                                               ; preds = %13, %19
  %22 = phi ptr [ %20, %19 ], [ null, %13 ], !dbg !918
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !919
    #dbg_value(ptr addrspace(271) %23, !896, !DIExpression(), !901)
  %24 = icmp eq ptr addrspace(271) %17, null, !dbg !920
  br i1 %24, label %27, label %25, !dbg !921

25:                                               ; preds = %21
  %26 = tail call ptr @BtlMember_GetActive(ptr noundef %16) #8, !dbg !922
  br label %27, !dbg !923

27:                                               ; preds = %21, %25
  %28 = phi ptr [ %26, %25 ], [ null, %21 ], !dbg !924
  %29 = addrspacecast ptr %28 to ptr addrspace(271), !dbg !925
    #dbg_value(ptr addrspace(271) %29, !897, !DIExpression(), !901)
  %30 = icmp ne ptr addrspace(271) %23, null, !dbg !926
  %31 = icmp ne ptr addrspace(271) %29, null
  %32 = select i1 %30, i1 %31, i1 false, !dbg !928
  br i1 %32, label %33, label %47, !dbg !928

33:                                               ; preds = %27
  %34 = load i32, ptr addrspace(271) %29, align 4, !dbg !929
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !930
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !930
    #dbg_value(i32 %1, !862, !DIExpression(), !931)
    #dbg_value(i32 %34, !863, !DIExpression(), !931)
    #dbg_value(i32 %36, !864, !DIExpression(), !931)
  %37 = tail call i32 @Port_WorldFinalRank(i32 noundef %1) #8, !dbg !933
  %38 = tail call i64 @Port_CharaPowerValue(i32 noundef %34, i32 noundef %36) #8, !dbg !934
  %39 = tail call i64 @Port_WorldFinalPower(i32 noundef %37, i64 noundef %38) #8, !dbg !935
    #dbg_value(i64 %39, !898, !DIExpression(), !936)
  %40 = load i32, ptr addrspace(271) %23, align 4, !dbg !937
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 4, !dbg !938
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !938
    #dbg_value(i32 %0, !862, !DIExpression(), !939)
    #dbg_value(i32 %40, !863, !DIExpression(), !939)
    #dbg_value(i32 %42, !864, !DIExpression(), !939)
  %43 = tail call i32 @Port_WorldFinalRank(i32 noundef %0) #8, !dbg !941
  %44 = tail call i64 @Port_CharaPowerValue(i32 noundef %40, i32 noundef %42) #8, !dbg !942
  %45 = tail call i64 @Port_WorldFinalPower(i32 noundef %43, i64 noundef %44) #8, !dbg !943
    #dbg_value(i64 %45, !900, !DIExpression(), !936)
  %46 = tail call i32 @Port_PercentArmorTier(i64 noundef %45, i64 noundef %39) #8, !dbg !944
  br label %47, !dbg !945

47:                                               ; preds = %27, %2, %7, %10, %33
  %48 = phi i32 [ 0, %2 ], [ %46, %33 ], [ 0, %10 ], [ 0, %7 ], [ 0, %27 ], !dbg !901
  ret i32 %48, !dbg !946
}

; Function Attrs: noimplicitfloat
declare !dbg !947 dso_local i32 @Port_NetActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !948 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !949 dso_local i32 @Port_StoryHeld(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !952 dso_local i32 @Port_SequencePartner(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !953 dso_local i64 @Port_CharaPowerValue(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !956 dso_local i64 @Port_WorldFinalPower(i32 noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !959 dso_local i32 @Port_WorldFinalRank(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !960 dso_local i32 @Port_StoryActorPower(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !961 dso_local i32 @Port_BattleScaleMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_Case07PowerTier(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !962 {
    #dbg_value(i32 %0, !964, !DIExpression(), !973)
    #dbg_value(i32 %1, !965, !DIExpression(), !973)
  %3 = tail call i32 @Port_DragonPowerTier(i32 noundef %0, i32 noundef %1) #8, !dbg !974
    #dbg_value(i32 %3, !966, !DIExpression(), !975)
  %4 = icmp slt i32 %3, 0, !dbg !976
  br i1 %4, label %5, label %46

5:                                                ; preds = %2
  %6 = tail call i32 @Port_PercentArmorActive() #8, !dbg !978
  %7 = icmp eq i32 %6, 0, !dbg !980
  br i1 %7, label %10, label %8, !dbg !981

8:                                                ; preds = %5
  %9 = tail call fastcc i32 @percent_armor_tier(i32 noundef %0, i32 noundef %1) #9, !dbg !982
  br label %46, !dbg !983

10:                                               ; preds = %5
  %11 = tail call ptr @BtlChar_Get(i32 noundef %0) #8, !dbg !984
  %12 = tail call ptr @BtlMember_GetActive(ptr noundef %11) #8, !dbg !985
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !986
    #dbg_value(ptr addrspace(271) %13, !968, !DIExpression(), !973)
  %14 = tail call ptr @BtlChar_Get(i32 noundef %1) #8, !dbg !987
  %15 = tail call ptr @BtlMember_GetActive(ptr noundef %14) #8, !dbg !988
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !989
    #dbg_value(ptr addrspace(271) %16, !969, !DIExpression(), !973)
  %17 = tail call i32 @Port_BattleScaleMode() #8, !dbg !990
  %18 = icmp sgt i32 %17, 1, !dbg !992
  %19 = icmp ne ptr addrspace(271) %13, null
  %20 = select i1 %18, i1 %19, i1 false, !dbg !993
  %21 = icmp ne ptr addrspace(271) %16, null
  %22 = select i1 %20, i1 %21, i1 false, !dbg !993
  br i1 %22, label %23, label %46, !dbg !993

23:                                               ; preds = %10
  %24 = load i32, ptr addrspace(271) %16, align 4, !dbg !994
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 4, !dbg !995
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !995
    #dbg_value(i32 %1, !862, !DIExpression(), !996)
    #dbg_value(i32 %24, !863, !DIExpression(), !996)
    #dbg_value(i32 %26, !864, !DIExpression(), !996)
  %27 = tail call i32 @Port_WorldFinalRank(i32 noundef %1) #8, !dbg !998
  %28 = tail call i64 @Port_CharaPowerValue(i32 noundef %24, i32 noundef %26) #8, !dbg !999
  %29 = tail call i64 @Port_WorldFinalPower(i32 noundef %27, i64 noundef %28) #8, !dbg !1000
    #dbg_value(i64 %29, !970, !DIExpression(), !1001)
  %30 = load i32, ptr addrspace(271) %13, align 4, !dbg !1002
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !1003
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !1003
    #dbg_value(i32 %0, !862, !DIExpression(), !1004)
    #dbg_value(i32 %30, !863, !DIExpression(), !1004)
    #dbg_value(i32 %32, !864, !DIExpression(), !1004)
  %33 = tail call i32 @Port_WorldFinalRank(i32 noundef %0) #8, !dbg !1006
  %34 = tail call i64 @Port_CharaPowerValue(i32 noundef %30, i32 noundef %32) #8, !dbg !1007
  %35 = tail call i64 @Port_WorldFinalPower(i32 noundef %33, i64 noundef %34) #8, !dbg !1008
    #dbg_value(i64 %35, !972, !DIExpression(), !1001)
    #dbg_value(i64 %35, !636, !DIExpression(), !1009)
    #dbg_value(i64 %29, !642, !DIExpression(), !1009)
  %36 = icmp slt i64 %35, 1, !dbg !1011
  %37 = icmp slt i64 %29, 1
  %38 = or i1 %37, %36, !dbg !1012
  br i1 %38, label %46, label %39, !dbg !1012

39:                                               ; preds = %23
  %40 = udiv i64 %29, 50, !dbg !1013
  %41 = icmp samesign ugt i64 %35, %40, !dbg !1014
  br i1 %41, label %42, label %46, !dbg !1015

42:                                               ; preds = %39
    #dbg_value(i64 %35, !651, !DIExpression(), !1016)
    #dbg_value(i64 %29, !654, !DIExpression(), !1016)
  %43 = udiv i64 %29, 5, !dbg !1018
  %44 = icmp samesign ule i64 %35, %43, !dbg !1019
  %45 = zext i1 %44 to i32, !dbg !1020
  br label %46, !dbg !1021

46:                                               ; preds = %42, %39, %23, %2, %10, %8
  %47 = phi i32 [ %9, %8 ], [ %3, %2 ], [ 0, %10 ], [ 0, %23 ], [ %45, %42 ], [ 2, %39 ], !dbg !973
  ret i32 %47, !dbg !1022
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i64 0, -9223372036854775808) i64 @Port_CombatPowerGapForProfile(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !1023 {
    #dbg_value(i32 %0, !1027, !DIExpression(), !1037)
    #dbg_value(i32 %1, !1028, !DIExpression(), !1037)
    #dbg_value(i32 %2, !1029, !DIExpression(), !1037)
    #dbg_value(i32 %3, !1030, !DIExpression(), !1037)
  %5 = or i32 %1, %0, !dbg !1038
  %6 = icmp slt i32 %5, 0, !dbg !1038
  %7 = icmp eq i32 %0, %1
  %8 = or i1 %7, %6, !dbg !1038
  br i1 %8, label %75, label %9, !dbg !1038

9:                                                ; preds = %4
  %10 = tail call i32 @BtlChar_GetCount() #8, !dbg !1040
  %11 = icmp slt i32 %0, %10, !dbg !1041
  br i1 %11, label %12, label %75, !dbg !1042

12:                                               ; preds = %9
  %13 = tail call i32 @BtlChar_GetCount() #8, !dbg !1043
  %14 = icmp slt i32 %1, %13, !dbg !1044
  br i1 %14, label %15, label %75, !dbg !1045

15:                                               ; preds = %12
  %16 = tail call i32 @Port_StoryActive() #8, !dbg !1046
  %17 = icmp eq i32 %16, 0, !dbg !1048
  br i1 %17, label %18, label %75, !dbg !1049

18:                                               ; preds = %15
  %19 = tail call i32 @Port_ScenarioActive() #8, !dbg !1050
  %20 = icmp eq i32 %19, 0, !dbg !1051
  br i1 %20, label %21, label %75, !dbg !1052

21:                                               ; preds = %18
  %22 = tail call i32 @Port_NetActive() #8, !dbg !1053
  %23 = icmp eq i32 %22, 0, !dbg !1054
  br i1 %23, label %24, label %75, !dbg !1055

24:                                               ; preds = %21
  %25 = tail call i32 @BattleReplay_IsActive() #8, !dbg !1056
  %26 = icmp eq i32 %25, 0, !dbg !1057
  br i1 %26, label %27, label %75, !dbg !1058

27:                                               ; preds = %24
  %28 = tail call i32 @Port_BattleScaleMode() #8, !dbg !1059
  %29 = icmp slt i32 %28, 2, !dbg !1060
  br i1 %29, label %75, label %30, !dbg !1061

30:                                               ; preds = %27
  %31 = tail call i32 @Port_PercentArmorActive() #8, !dbg !1062
  %32 = icmp eq i32 %31, 0, !dbg !1063
  br i1 %32, label %33, label %75, !dbg !1064

33:                                               ; preds = %30
  %34 = tail call ptr @BtlChar_Get(i32 noundef %0) #8, !dbg !1065
  %35 = addrspacecast ptr %34 to ptr addrspace(271), !dbg !1066
    #dbg_value(ptr addrspace(271) %35, !1031, !DIExpression(), !1037)
  %36 = tail call ptr @BtlChar_Get(i32 noundef %1) #8, !dbg !1067
  %37 = addrspacecast ptr %36 to ptr addrspace(271), !dbg !1068
    #dbg_value(ptr addrspace(271) %37, !1032, !DIExpression(), !1037)
  %38 = icmp eq ptr addrspace(271) %35, null, !dbg !1069
  br i1 %38, label %41, label %39, !dbg !1070

39:                                               ; preds = %33
  %40 = tail call ptr @BtlMember_GetActive(ptr noundef %34) #8, !dbg !1071
  br label %41, !dbg !1072

41:                                               ; preds = %33, %39
  %42 = phi ptr [ %40, %39 ], [ null, %33 ], !dbg !1073
  %43 = addrspacecast ptr %42 to ptr addrspace(271), !dbg !1074
    #dbg_value(ptr addrspace(271) %43, !1033, !DIExpression(), !1037)
  %44 = icmp eq ptr addrspace(271) %37, null, !dbg !1075
  br i1 %44, label %47, label %45, !dbg !1076

45:                                               ; preds = %41
  %46 = tail call ptr @BtlMember_GetActive(ptr noundef %36) #8, !dbg !1077
  br label %47, !dbg !1078

47:                                               ; preds = %41, %45
  %48 = phi ptr [ %46, %45 ], [ null, %41 ], !dbg !1079
  %49 = addrspacecast ptr %48 to ptr addrspace(271), !dbg !1080
    #dbg_value(ptr addrspace(271) %49, !1034, !DIExpression(), !1037)
  %50 = icmp ne ptr addrspace(271) %43, null, !dbg !1081
  %51 = icmp ne ptr addrspace(271) %49, null
  %52 = select i1 %50, i1 %51, i1 false, !dbg !1083
  br i1 %52, label %53, label %75, !dbg !1083

53:                                               ; preds = %47
  %54 = icmp sgt i32 %2, -1, !dbg !1084
  br i1 %54, label %59, label %55, !dbg !1085

55:                                               ; preds = %53
  %56 = load i32, ptr addrspace(271) %43, align 4, !dbg !1086
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 4, !dbg !1087
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !1087
  br label %59, !dbg !1088

59:                                               ; preds = %53, %55
  %60 = phi i32 [ %56, %55 ], [ %2, %53 ]
  %61 = phi i32 [ %58, %55 ], [ %3, %53 ], !dbg !1088
  %62 = tail call fastcc i64 @tournament_actor_power(i32 noundef %0, i32 noundef %60, i32 noundef %61) #9, !dbg !1089
    #dbg_value(i64 %62, !1035, !DIExpression(), !1037)
  %63 = load i32, ptr addrspace(271) %49, align 4, !dbg !1090
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 4, !dbg !1091
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1091
  %66 = tail call fastcc i64 @tournament_actor_power(i32 noundef %1, i32 noundef %63, i32 noundef %65) #9, !dbg !1092
    #dbg_value(i64 %66, !1036, !DIExpression(), !1037)
    #dbg_value(i64 %62, !636, !DIExpression(), !1093)
    #dbg_value(i64 %66, !642, !DIExpression(), !1093)
  %67 = icmp slt i64 %62, 1, !dbg !1095
  %68 = icmp slt i64 %66, 1
  %69 = or i1 %67, %68, !dbg !1096
  %70 = udiv i64 %66, 50
  %71 = icmp samesign ugt i64 %62, %70
  %72 = select i1 %69, i1 true, i1 %71, !dbg !1096
  br i1 %72, label %75, label %73, !dbg !1096

73:                                               ; preds = %59
  %74 = udiv i64 %66, %62, !dbg !1097
  br label %75, !dbg !1098

75:                                               ; preds = %59, %73, %47, %15, %18, %21, %24, %27, %30, %4, %9, %12
  %76 = phi i64 [ 0, %15 ], [ 0, %4 ], [ 0, %47 ], [ 0, %12 ], [ 0, %9 ], [ 0, %30 ], [ 0, %27 ], [ 0, %24 ], [ 0, %21 ], [ 0, %18 ], [ %74, %73 ], [ 0, %59 ], !dbg !1037
  ret i64 %76, !dbg !1099
}

; Function Attrs: noimplicitfloat
declare !dbg !1100 dso_local i32 @Port_StoryActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1101 dso_local i32 @Port_ScenarioActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i64 0, -9223372036854775808) i64 @Port_CombatPowerGap(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1102 {
    #dbg_value(i32 %0, !1104, !DIExpression(), !1106)
    #dbg_value(i32 %1, !1105, !DIExpression(), !1106)
  %3 = tail call i64 @Port_CombatPowerGapForProfile(i32 noundef %0, i32 noundef %1, i32 noundef -1, i32 noundef 0) #9, !dbg !1107
  ret i64 %3, !dbg !1108
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_PowerArmorProtectsFinish(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1109 {
    #dbg_value(i32 %0, !1111, !DIExpression(), !1113)
    #dbg_value(i32 %1, !1112, !DIExpression(), !1113)
    #dbg_value(i32 %0, !873, !DIExpression(), !1114)
    #dbg_value(i32 %1, !874, !DIExpression(), !1114)
  %3 = tail call i32 @Port_DragonPowerTier(i32 noundef %0, i32 noundef %1) #8, !dbg !1116
    #dbg_value(i32 %3, !875, !DIExpression(), !1117)
  %4 = icmp slt i32 %3, 0, !dbg !1118
  br i1 %4, label %5, label %11

5:                                                ; preds = %2
  %6 = tail call i32 @Port_PercentArmorActive() #8, !dbg !1119
  %7 = icmp eq i32 %6, 0, !dbg !1120
  br i1 %7, label %13, label %8, !dbg !1121

8:                                                ; preds = %5
  %9 = tail call fastcc i32 @percent_armor_tier(i32 noundef %0, i32 noundef %1) #9, !dbg !1122
  %10 = icmp eq i32 %9, 2, !dbg !1123
  br i1 %10, label %17, label %13, !dbg !1124

11:                                               ; preds = %2
  %12 = icmp samesign ugt i32 %3, 1, !dbg !1125
  br i1 %12, label %17, label %13, !dbg !1126

13:                                               ; preds = %8, %5, %11
    #dbg_value(i32 %0, !1104, !DIExpression(), !1127)
    #dbg_value(i32 %1, !1105, !DIExpression(), !1127)
  %14 = tail call range(i64 0, -9223372036854775808) i64 @Port_CombatPowerGapForProfile(i32 noundef %0, i32 noundef %1, i32 noundef -1, i32 noundef 0) #9, !dbg !1129
  %15 = icmp ne i64 %14, 0, !dbg !1130
  %16 = zext i1 %15 to i32, !dbg !1131
  br label %17, !dbg !1132

17:                                               ; preds = %8, %13, %11
  %18 = phi i32 [ 1, %11 ], [ %16, %13 ], [ 1, %8 ]
  ret i32 %18, !dbg !1133
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlHit_CheckGrab(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1134 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1166
    #dbg_assign(i1 poison, !1138, !DIExpression(), !1166, ptr %3, !DIExpression(), !1167)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !1168
    #dbg_assign(i1 poison, !1139, !DIExpression(), !1168, ptr %4, !DIExpression(), !1167)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1169
    #dbg_assign(i1 poison, !1140, !DIExpression(), !1169, ptr %5, !DIExpression(), !1167)
    #dbg_value(ptr %0, !1136, !DIExpression(), !1167)
    #dbg_value(ptr %1, !1137, !DIExpression(), !1167)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1170
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !1171
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !1172
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 66) #8, !dbg !1173
  %7 = icmp eq i32 %6, 0, !dbg !1175
  br i1 %7, label %8, label %67, !dbg !1176

8:                                                ; preds = %2
    #dbg_value(i32 -1, !1141, !DIExpression(), !1167)
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 76) #8, !dbg !1177
  %10 = icmp eq i32 %9, 0, !dbg !1179
  %11 = sext i1 %10 to i32, !dbg !1180
    #dbg_value(i32 %11, !1141, !DIExpression(), !1167)
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 77) #8, !dbg !1181
  %13 = icmp eq i32 %12, 0, !dbg !1183
  %14 = select i1 %13, i32 %11, i32 1, !dbg !1184
    #dbg_value(i32 %14, !1141, !DIExpression(), !1167)
  %15 = select i1 %13, i1 %10, i1 false, !dbg !1185
  br i1 %15, label %67, label %16, !dbg !1187

16:                                               ; preds = %8
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 76) #8, !dbg !1188
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 77) #8, !dbg !1189
  %17 = load i32, ptr %0, align 4, !dbg !1190
  %18 = load i32, ptr %1, align 4, !dbg !1192
  %19 = tail call i32 @Port_PowerArmorTier(i32 noundef %17, i32 noundef %18) #9, !dbg !1193
  %20 = icmp sgt i32 %19, 1, !dbg !1194
  br i1 %20, label %67, label %21, !dbg !1195

21:                                               ; preds = %16
  %22 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %1) #8, !dbg !1196
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 4, !dbg !1197
  %24 = load i32, ptr %23, align 4, !dbg !1198
    #dbg_value(i32 %24, !1142, !DIExpression(), !1167)
  %25 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %1) #8, !dbg !1199
    #dbg_value(ptr %25, !1161, !DIExpression(), !1200)
    #dbg_value(i32 %24, !1164, !DIExpression(), !1200)
    #dbg_value(i32 %24, !1201, !DIExpression(), !1207)
    #dbg_value(ptr %25, !1206, !DIExpression(), !1207)
  %26 = shl nsw i32 %24, 1, !dbg !1209
  %27 = getelementptr inbounds nuw i8, ptr %25, i64 32, !dbg !1210
  %28 = load i32, ptr %27, align 4, !dbg !1210
  %29 = icmp ne i32 %28, 0, !dbg !1211
  %30 = zext i1 %29 to i32, !dbg !1211
  %31 = or disjoint i32 %26, %30, !dbg !1212
    #dbg_value(i32 %31, !1142, !DIExpression(), !1167)
  %32 = tail call i32 @BtlParam_GetFlags(ptr noundef nonnull %1) #8, !dbg !1213
  %33 = shl i32 16777216, %31, !dbg !1215
  %34 = and i32 %33, %32, !dbg !1216
  %35 = icmp eq i32 %34, 0, !dbg !1217
  br i1 %35, label %36, label %67, !dbg !1218

36:                                               ; preds = %21
  %37 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %1, i32 noundef 311) #8, !dbg !1219
  %38 = icmp eq i32 %37, 0, !dbg !1221
  br i1 %38, label %39, label %67, !dbg !1222

39:                                               ; preds = %36
    #dbg_value(float 1.000000e+02, !1143, !DIExpression(), !1167)
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1223
  %41 = load i32, ptr %40, align 4, !dbg !1223
  call void @BtlCharApi_GetNodePos(i32 noundef %41, i32 noundef 3, ptr noundef nonnull %3) #8, !dbg !1224
  %42 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1225
  %43 = load i32, ptr %42, align 4, !dbg !1225
  call void @BtlCharApi_GetNodePos(i32 noundef %43, i32 noundef 3, ptr noundef nonnull %4) #8, !dbg !1226
  call void @Vec4_Sub(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %4) #8, !dbg !1227
  %44 = call float @Vec3_Length(ptr noundef nonnull %5) #8, !dbg !1228
  %45 = fcmp ogt float %44, 1.000000e+02, !dbg !1230
  br i1 %45, label %67, label %46, !dbg !1231

46:                                               ; preds = %39
  %47 = call i32 @BtlAnim_GetId(ptr noundef nonnull %1) #8, !dbg !1232
  %48 = call i32 @BtlAnim_GetFlags(i32 noundef %47) #8, !dbg !1233
    #dbg_value(i32 %48, !1144, !DIExpression(), !1167)
  %49 = and i32 %48, 2048, !dbg !1234
    #dbg_value(i32 %49, !1160, !DIExpression(), !1167)
  %50 = and i32 %48, 32768, !dbg !1235
    #dbg_value(i32 %50, !1145, !DIExpression(), !1167)
  %51 = icmp eq i32 %49, 0, !dbg !1236
  br i1 %51, label %52, label %54, !dbg !1238

52:                                               ; preds = %46
  %53 = call i32 @BtlHit_IsFromBehind(ptr noundef nonnull %0, ptr noundef nonnull %1) #9, !dbg !1239
    #dbg_value(i32 %53, !1145, !DIExpression(), !1167)
  br label %54, !dbg !1241

54:                                               ; preds = %52, %46
  %55 = phi i32 [ %50, %46 ], [ %53, %52 ], !dbg !1167
    #dbg_value(i32 %55, !1145, !DIExpression(), !1167)
  %56 = icmp eq i32 %55, 0, !dbg !1242
  br i1 %56, label %57, label %67, !dbg !1244

57:                                               ; preds = %54
  %58 = call i32 @BtlSkill_GetFrames(ptr noundef nonnull %0, i32 noundef %14) #8, !dbg !1245
    #dbg_value(i32 %58, !1145, !DIExpression(), !1167)
  %59 = getelementptr inbounds nuw i8, ptr %1, i64 4016, !dbg !1246
  %60 = getelementptr inbounds nuw i8, ptr %1, i64 4028, !dbg !1247
  store i32 0, ptr %60, align 4, !dbg !1248
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 4088, !dbg !1249
  store i32 %58, ptr %61, align 4, !dbg !1250
  %62 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #8, !dbg !1251
  %63 = getelementptr inbounds nuw i8, ptr %62, i64 148, !dbg !1252
  %64 = load float, ptr %63, align 4, !dbg !1253
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 4044, !dbg !1254
  store float %64, ptr %65, align 4, !dbg !1255
  call void @BtlChar_PlayVoice(ptr noundef nonnull %1, i32 noundef 0) #8, !dbg !1256
  %66 = select i1 %51, i32 9, i32 14
  store i32 %66, ptr %59, align 4, !dbg !1257
  call void @BtlChar_ClearFlag(ptr noundef nonnull %1, i32 noundef 5) #8, !dbg !1259
    #dbg_value(i32 1, !1145, !DIExpression(), !1167)
  br label %67, !dbg !1260

67:                                               ; preds = %57, %54, %39, %36, %21, %16, %8, %2
  %68 = phi i32 [ 0, %39 ], [ 0, %2 ], [ 0, %8 ], [ 0, %16 ], [ 0, %21 ], [ 0, %36 ], [ 1, %57 ], [ 0, %54 ], !dbg !1167
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !1261
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !1261
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1261
  ret i32 %68, !dbg !1262
}

; Function Attrs: noimplicitfloat
declare !dbg !1263 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1266 dso_local i32 @BtlParam_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1267 dso_local i32 @BtlAnim_GetFlags(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1270 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1271 dso_local i32 @BtlSkill_GetFrames(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef i32 @BtlHit_Stub() local_unnamed_addr #4 !dbg !1272 {
  ret i32 1, !dbg !1273
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlHit_CheckTouch(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1274 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1292
    #dbg_assign(i1 poison, !1278, !DIExpression(), !1292, ptr %3, !DIExpression(), !1293)
    #dbg_value(ptr %0, !1276, !DIExpression(), !1293)
    #dbg_value(ptr %1, !1277, !DIExpression(), !1293)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !1294
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 66) #8, !dbg !1295
  %5 = icmp eq i32 %4, 0, !dbg !1297
  br i1 %5, label %6, label %40, !dbg !1298

6:                                                ; preds = %2
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 79) #8, !dbg !1299
  %8 = icmp eq i32 %7, 0, !dbg !1301
  br i1 %8, label %40, label %9, !dbg !1302

9:                                                ; preds = %6
    #dbg_value(float 0x3FF3333320000000, !1283, !DIExpression(), !1293)
  %10 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %0) #8, !dbg !1303
  %11 = icmp ne i32 %10, 0, !dbg !1304
    #dbg_value(i1 %11, !1284, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1293)
  %12 = tail call ptr @BtlChar_GetPos(ptr noundef %1) #8, !dbg !1305
    #dbg_value(ptr addrspace(271) poison, !1286, !DIExpression(), !1293)
  %13 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !1306
    #dbg_value(ptr %13, !1287, !DIExpression(), !1307)
    #dbg_value(ptr addrspace(271) poison, !1289, !DIExpression(), !1307)
    #dbg_value(ptr %3, !1291, !DIExpression(), !1307)
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef %12, ptr noundef %13) #8, !dbg !1308
  %14 = call float @BtlUtil_LengthXZ(ptr noundef nonnull %3) #8, !dbg !1309
    #dbg_value(float %14, !1285, !DIExpression(), !1293)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1310
  %16 = load i32, ptr %15, align 4, !dbg !1310
  %17 = call float @BtlCharApi_GetRadius(i32 noundef %16) #8, !dbg !1311
  %18 = fmul float %17, 0x3FF3333320000000, !dbg !1312
  %19 = fsub float %14, %18, !dbg !1313
    #dbg_value(float %19, !1285, !DIExpression(), !1293)
  %20 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !1314
  %21 = load i32, ptr %20, align 4, !dbg !1314
  %22 = call float @BtlCharApi_GetRadius(i32 noundef %21) #8, !dbg !1315
  %23 = fmul float %22, 0x3FF3333320000000, !dbg !1316
    #dbg_value(float poison, !1285, !DIExpression(), !1293)
  %24 = fcmp olt float %19, %23, !dbg !1317
  br i1 %24, label %25, label %38, !dbg !1319

25:                                               ; preds = %9
  %26 = load i32, ptr %15, align 4, !dbg !1320
  %27 = call float @BtlCharApi_GetHeight(i32 noundef %26) #8, !dbg !1322
    #dbg_value(float poison, !1279, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1293)
  %28 = load i32, ptr %20, align 4, !dbg !1323
  %29 = call float @BtlCharApi_GetHeight(i32 noundef %28) #8, !dbg !1324
    #dbg_value(float poison, !1279, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1293)
  %30 = fmul float %27, 0xBFF3333320000000, !dbg !1325
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !1327
  %32 = load float, ptr %31, align 4, !dbg !1327
  %33 = fcmp olt float %30, %32, !dbg !1328
  %34 = fmul float %29, 0x3FF3333320000000
    #dbg_value(float %34, !1279, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1293)
  %35 = fcmp olt float %32, %34
  %36 = select i1 %33, i1 %35, i1 false, !dbg !1329
  %37 = select i1 %36, i1 true, i1 %11, !dbg !1329
    #dbg_value(i1 %37, !1284, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1293)
  br i1 %37, label %39, label %40, !dbg !1330

38:                                               ; preds = %9
    #dbg_value(i1 %11, !1284, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1293)
  br i1 %11, label %39, label %40, !dbg !1332

39:                                               ; preds = %25, %38
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 101) #8, !dbg !1333
  call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 79) #8, !dbg !1335
  br label %40, !dbg !1336

40:                                               ; preds = %25, %38, %39, %6, %2
  %41 = phi i32 [ 0, %2 ], [ 0, %6 ], [ 1, %39 ], [ 0, %38 ], [ 0, %25 ], !dbg !1293
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1337
  ret i32 %41, !dbg !1338
}

; Function Attrs: noimplicitfloat
declare !dbg !1339 dso_local i32 @BtlMove_IsBlockedByOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1340 dso_local float @BtlUtil_LengthXZ(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1341 dso_local float @BtlCharApi_GetRadius(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlHit_IsVoid(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1342 {
    #dbg_value(ptr %0, !1344, !DIExpression(), !1349)
    #dbg_value(ptr %1, !1345, !DIExpression(), !1349)
  %3 = tail call i32 @BtlAtk_GetId(ptr noundef %0) #8, !dbg !1350
    #dbg_value(i32 %3, !1346, !DIExpression(), !1349)
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 186) #8, !dbg !1351
  %5 = icmp eq i32 %4, 0, !dbg !1353
  br i1 %5, label %6, label %40, !dbg !1354

6:                                                ; preds = %2
  %7 = icmp eq i32 %3, 85, !dbg !1355
  br i1 %7, label %8, label %11, !dbg !1357

8:                                                ; preds = %6
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 67) #8, !dbg !1358
  %10 = icmp eq i32 %9, 0, !dbg !1361
  br i1 %10, label %14, label %40, !dbg !1362

11:                                               ; preds = %6
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 66) #8, !dbg !1363
  %13 = icmp eq i32 %12, 0, !dbg !1366
  br i1 %13, label %14, label %40, !dbg !1367

14:                                               ; preds = %11, %8
    #dbg_value(ptr %0, !277, !DIExpression(), !1368)
    #dbg_value(ptr %1, !278, !DIExpression(), !1368)
  %15 = tail call ptr @BtlChar_GetPos(ptr noundef %1) #8, !dbg !1370
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1371
    #dbg_value(ptr addrspace(271) %16, !279, !DIExpression(), !1368)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 20, !dbg !1372
  %18 = load float, ptr addrspace(271) %17, align 4, !dbg !1372
  %19 = tail call ptr @BtlChar_GetPos(ptr noundef %1) #8, !dbg !1373
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 100, !dbg !1374
  %21 = load float, ptr %20, align 4, !dbg !1374
  %22 = fadd float %18, %21, !dbg !1375
  %23 = tail call float @BtlUtil_WrapAngle(float noundef %22) #8, !dbg !1376
    #dbg_value(float %23, !281, !DIExpression(), !1368)
  %24 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !1377
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 148, !dbg !1378
  %26 = load float, ptr %25, align 4, !dbg !1378
  %27 = fsub float %23, %26, !dbg !1379
  %28 = tail call float @BtlUtil_WrapAngle(float noundef %27) #8, !dbg !1380
    #dbg_value(float %28, !281, !DIExpression(), !1368)
    #dbg_value(i1 poison, !1347, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1349)
  %29 = tail call i32 @BtlAnim_GetId(ptr noundef %1) #8, !dbg !1381
  %30 = tail call i32 @BtlAnim_GetFlags(i32 noundef %29) #8, !dbg !1382
    #dbg_value(i32 %30, !1348, !DIExpression(), !1349)
  %31 = tail call i32 @BtlAtk_GetId(ptr noundef %0) #8, !dbg !1383
  %32 = icmp eq i32 %31, 86, !dbg !1385
  br i1 %32, label %33, label %39, !dbg !1386

33:                                               ; preds = %14
  %34 = tail call float @llvm.fabs.f32(float %28), !dbg !1387
  %35 = fcmp uge float %34, 0x3FF921FB40000000, !dbg !1388
    #dbg_value(i1 %35, !1347, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1349)
    #dbg_value(i1 %35, !1347, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1349)
  %36 = and i32 %30, 34816, !dbg !1389
  %37 = icmp ne i32 %36, 34816, !dbg !1389
  %38 = select i1 %37, i1 %35, i1 false, !dbg !1389
  br i1 %38, label %39, label %40, !dbg !1389

39:                                               ; preds = %33, %14
  br label %40, !dbg !1392

40:                                               ; preds = %33, %11, %8, %2, %39
  %41 = phi i32 [ 1, %8 ], [ 1, %2 ], [ 1, %11 ], [ 1, %33 ], [ 0, %39 ], !dbg !1349
  ret i32 %41, !dbg !1393
}

; Function Attrs: noimplicitfloat
declare !dbg !1394 dso_local i32 @BtlAtk_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlHit_CheckDodge(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1395 {
    #dbg_value(ptr %0, !1397, !DIExpression(), !1413)
    #dbg_value(ptr %1, !1398, !DIExpression(), !1413)
  %3 = tail call i32 @BtlChar_IsFree(ptr noundef %1) #8, !dbg !1414
  %4 = icmp eq i32 %3, 0, !dbg !1416
  br i1 %4, label %181, label %5, !dbg !1417

5:                                                ; preds = %2
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 90) #8, !dbg !1418
  %7 = icmp eq i32 %6, 0, !dbg !1420
  br i1 %7, label %8, label %181, !dbg !1421

8:                                                ; preds = %5
  %9 = tail call i32 @BtlAnim_GetId(ptr noundef %1) #8, !dbg !1422
  %10 = tail call i32 @BtlAnim_GetFlags(i32 noundef %9) #8, !dbg !1423
    #dbg_value(i32 %10, !1400, !DIExpression(), !1413)
    #dbg_value(i32 0, !1403, !DIExpression(), !1413)
  %11 = and i32 %10, 177, !dbg !1424
  %12 = icmp ne i32 %11, 0, !dbg !1426
  %13 = zext i1 %12 to i32, !dbg !1427
    #dbg_value(i32 %13, !1403, !DIExpression(), !1413)
  %14 = and i32 %10, 2097152, !dbg !1428
  %15 = icmp eq i32 %14, 0, !dbg !1429
  br i1 %15, label %28, label %16, !dbg !1430

16:                                               ; preds = %8
  %17 = tail call ptr @BtlChar_GetObj(ptr noundef %1) #8, !dbg !1431
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 3245, !dbg !1432
  %19 = load i8, ptr %18, align 1, !dbg !1433
    #dbg_value(i8 %19, !1410, !DIExpression(DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1434)
  %20 = tail call ptr @BtlChar_GetObj(ptr noundef %1) #8, !dbg !1435
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 3244, !dbg !1436
  %22 = load i8, ptr %21, align 4, !dbg !1436
  %23 = xor i8 %22, %19, !dbg !1437
    #dbg_value(i8 %23, !1410, !DIExpression(DW_OP_constu, 18446744073709551615, DW_OP_xor, DW_OP_LLVM_convert, 8, DW_ATE_signed, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_stack_value), !1434)
  %24 = icmp eq i8 %23, -1, !dbg !1438
  %25 = select i1 %24, i32 1, i32 %13, !dbg !1440
    #dbg_value(i32 %25, !1403, !DIExpression(), !1413)
  %26 = tail call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 96) #8, !dbg !1441
  %27 = icmp eq i32 %26, 0, !dbg !1443
    #dbg_value(i32 poison, !1403, !DIExpression(), !1413)
  br i1 %27, label %28, label %31, !dbg !1434

28:                                               ; preds = %16, %8
  %29 = phi i32 [ %13, %8 ], [ %25, %16 ], !dbg !1413
    #dbg_value(i32 %29, !1403, !DIExpression(), !1413)
  %30 = icmp eq i32 %29, 0, !dbg !1444
  br i1 %30, label %144, label %31, !dbg !1446

31:                                               ; preds = %16, %28
  %32 = tail call i32 @BtlAtk_GetFlags(ptr noundef %0) #8, !dbg !1447
    #dbg_value(i32 %32, !1399, !DIExpression(), !1413)
    #dbg_value(i32 0, !1404, !DIExpression(), !1413)
    #dbg_value(i32 0, !1405, !DIExpression(), !1413)
    #dbg_value(i32 0, !1406, !DIExpression(), !1413)
    #dbg_value(i32 0, !1407, !DIExpression(), !1413)
    #dbg_value(i32 0, !1408, !DIExpression(), !1413)
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 4200, !dbg !1449
  %34 = load i32, ptr %33, align 4, !dbg !1450
    #dbg_value(i32 %34, !1401, !DIExpression(), !1413)
    #dbg_value(i32 0, !1402, !DIExpression(), !1413)
  %35 = shl i32 %32, 5, !dbg !1451
  %36 = ashr i32 %35, 31, !dbg !1451
    #dbg_value(i32 %32, !1402, !DIExpression(DW_OP_constu, 26, DW_OP_shr, DW_OP_constu, 1, DW_OP_and, DW_OP_stack_value), !1413)
  %37 = add i32 %36, %34, !dbg !1453
    #dbg_value(i32 %37, !1401, !DIExpression(), !1413)
  %38 = icmp slt i32 %37, 1, !dbg !1454
  %39 = and i32 %32, 1
  %40 = icmp eq i32 %39, 0
  %41 = or i1 %40, %38, !dbg !1456
  br i1 %41, label %67, label %42, !dbg !1456

42:                                               ; preds = %31
    #dbg_value(ptr %0, !317, !DIExpression(), !1457)
  %43 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !1459
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !1460
    #dbg_value(ptr addrspace(271) %44, !318, !DIExpression(), !1457)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 5728, !dbg !1461
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !1461
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 98336, !dbg !1462
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1462
  %49 = and i32 %48, 251658240, !dbg !1463
  %50 = icmp eq i32 %49, 0, !dbg !1464
  br i1 %50, label %55, label %51, !dbg !1465

51:                                               ; preds = %42
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 3245, !dbg !1466
  %53 = load i8, ptr addrspace(271) %52, align 1, !dbg !1467
  %54 = sext i8 %53 to i32, !dbg !1468
  br label %61, !dbg !1469

55:                                               ; preds = %42
  %56 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 101) #8, !dbg !1470
  %57 = icmp eq i32 %56, 0, !dbg !1471
  br i1 %57, label %67, label %58, !dbg !1472

58:                                               ; preds = %55
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 3912, !dbg !1473
  %60 = load i32, ptr %59, align 4, !dbg !1474
  br label %61, !dbg !1475

61:                                               ; preds = %51, %58
  %62 = phi i32 [ %54, %51 ], [ %60, %58 ], !dbg !1457
  %63 = icmp eq i32 %62, 0, !dbg !1476
  br i1 %63, label %64, label %67, !dbg !1477

64:                                               ; preds = %61
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 300) #8, !dbg !1478
    #dbg_value(i32 1, !1404, !DIExpression(), !1413)
    #dbg_value(i32 1, !1406, !DIExpression(), !1413)
  %65 = and i32 %32, 1048576, !dbg !1480
  %66 = icmp eq i32 %65, 0, !dbg !1482
  br i1 %66, label %97, label %89, !dbg !1483

67:                                               ; preds = %55, %61, %31
    #dbg_value(i32 poison, !1408, !DIExpression(), !1413)
    #dbg_value(i32 poison, !1406, !DIExpression(), !1413)
    #dbg_value(i32 poison, !1404, !DIExpression(), !1413)
  %68 = getelementptr inbounds nuw i8, ptr %1, i64 3584, !dbg !1484
  %69 = load i32, ptr %68, align 4, !dbg !1484
  %70 = icmp sgt i32 %69, 0, !dbg !1488
  br i1 %70, label %71, label %73, !dbg !1489

71:                                               ; preds = %67
  %72 = add nsw i32 %69, -1, !dbg !1490
  store i32 %72, ptr %68, align 4, !dbg !1492
    #dbg_value(i32 1, !1404, !DIExpression(), !1413)
    #dbg_value(i32 1, !1407, !DIExpression(), !1413)
  br label %73, !dbg !1493

73:                                               ; preds = %71, %67
  %74 = phi i32 [ 1, %71 ], [ 0, %67 ], !dbg !1494
    #dbg_value(i32 %74, !1407, !DIExpression(), !1413)
    #dbg_value(i32 %74, !1404, !DIExpression(), !1413)
  %75 = getelementptr inbounds nuw i8, ptr %1, i64 3588, !dbg !1495
  %76 = load i32, ptr %75, align 4, !dbg !1495
  %77 = icmp slt i32 %76, 1, !dbg !1497
  br i1 %77, label %80, label %78, !dbg !1498

78:                                               ; preds = %73
  %79 = add nsw i32 %76, -1, !dbg !1499
  store i32 %79, ptr %75, align 4, !dbg !1501
    #dbg_value(i32 1, !1404, !DIExpression(), !1413)
    #dbg_value(i32 1, !1405, !DIExpression(), !1413)
    #dbg_value(i32 1, !1407, !DIExpression(), !1413)
  br label %80, !dbg !1502

80:                                               ; preds = %78, %73
  %81 = phi i32 [ 1, %78 ], [ %74, %73 ], !dbg !1503
    #dbg_value(i32 %81, !1407, !DIExpression(), !1413)
    #dbg_value(i32 poison, !1405, !DIExpression(), !1413)
    #dbg_value(i32 %81, !1404, !DIExpression(), !1413)
  %82 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %1, i32 noundef 86) #8, !dbg !1504
  %83 = icmp eq i32 %82, 0, !dbg !1506
  %84 = select i1 %83, i32 %81, i32 1, !dbg !1507
    #dbg_value(i32 %84, !1407, !DIExpression(), !1413)
    #dbg_value(i32 %84, !1404, !DIExpression(), !1413)
  %85 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %1, i32 noundef 87) #8, !dbg !1508
  %86 = icmp eq i32 %85, 0, !dbg !1510
  br i1 %86, label %87, label %94, !dbg !1511

87:                                               ; preds = %80
    #dbg_value(i32 %84, !1407, !DIExpression(), !1413)
    #dbg_value(i32 poison, !1405, !DIExpression(), !1413)
    #dbg_value(i32 %84, !1404, !DIExpression(), !1413)
  %88 = icmp eq i32 %84, 0, !dbg !1512
  br i1 %88, label %144, label %94, !dbg !1514

89:                                               ; preds = %64
  %90 = tail call i32 @BtlMember_HasKi(ptr noundef nonnull %1, i32 noundef 20000) #8, !dbg !1515
  %91 = icmp eq i32 %90, 0, !dbg !1517
    #dbg_value(i1 %91, !1408, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1413)
    #dbg_value(i32 0, !1407, !DIExpression(), !1413)
    #dbg_value(i32 0, !1405, !DIExpression(), !1413)
    #dbg_value(i32 1, !1404, !DIExpression(), !1413)
  br i1 %91, label %97, label %92, !dbg !1518

92:                                               ; preds = %89
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 124) #8, !dbg !1521
  %93 = tail call i32 @BtlMember_SpendKi(ptr noundef nonnull %1, i32 noundef 20000, i32 noundef 0) #8, !dbg !1523
  br label %131, !dbg !1524

94:                                               ; preds = %80, %87
  %95 = phi i32 [ 1, %87 ], [ %84, %80 ]
  br i1 %77, label %97, label %96, !dbg !1526

96:                                               ; preds = %94
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 119) #8, !dbg !1528
  br label %136, !dbg !1530

97:                                               ; preds = %64, %89, %94
  %98 = phi i32 [ %95, %94 ], [ 0, %89 ], [ 0, %64 ]
  %99 = phi i1 [ true, %94 ], [ false, %89 ], [ false, %64 ]
  %100 = and i32 %32, 8388608, !dbg !1531
  %101 = icmp eq i32 %100, 0, !dbg !1534
  br i1 %101, label %109, label %102, !dbg !1535

102:                                              ; preds = %97
  %103 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !1536
    #dbg_value(i32 %103, !1409, !DIExpression(), !1413)
  %104 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %1, i32 noundef 64) #8, !dbg !1538
  %105 = icmp eq i32 %104, 0, !dbg !1540
  %106 = select i1 %105, i32 %103, i32 0, !dbg !1541
    #dbg_value(i32 %106, !1409, !DIExpression(), !1413)
  %107 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %1, i32 noundef 128) #8, !dbg !1542
  %108 = icmp eq i32 %107, 0, !dbg !1544
  br i1 %108, label %119, label %124, !dbg !1545

109:                                              ; preds = %97
  %110 = tail call i32 @BtlChar_FrameMod(i32 noundef 3) #8, !dbg !1546
    #dbg_value(i32 %110, !1409, !DIExpression(), !1413)
  %111 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %1, i32 noundef 64) #8, !dbg !1548
  %112 = icmp eq i32 %111, 0, !dbg !1550
  %113 = select i1 %112, i32 %110, i32 0, !dbg !1551
    #dbg_value(i32 %113, !1409, !DIExpression(), !1413)
  %114 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %1, i32 noundef 128) #8, !dbg !1552
  %115 = icmp eq i32 %114, 0, !dbg !1554
  %116 = select i1 %115, i32 %113, i32 1, !dbg !1555
    #dbg_value(i32 %116, !1409, !DIExpression(), !1413)
  %117 = tail call i32 @BtlInput_IsHeld(ptr noundef nonnull %1, i32 noundef 32) #8, !dbg !1556
  %118 = icmp eq i32 %117, 0, !dbg !1558
  br i1 %118, label %119, label %124, !dbg !1559

119:                                              ; preds = %102, %109
  %120 = phi i32 [ %116, %109 ], [ %106, %102 ], !dbg !1560
    #dbg_value(i32 %120, !1409, !DIExpression(), !1413)
  %121 = icmp ult i32 %120, 3, !dbg !1561
  br i1 %121, label %122, label %126, !dbg !1561

122:                                              ; preds = %119
  %123 = or disjoint i32 %120, 116, !dbg !1561
  br label %124, !dbg !1561

124:                                              ; preds = %109, %102, %122
  %125 = phi i32 [ 117, %102 ], [ %123, %122 ], [ 118, %109 ]
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef %125) #8, !dbg !1562
  br label %126, !dbg !1564

126:                                              ; preds = %119, %124
  %127 = and i32 %32, 16777216, !dbg !1564
  %128 = icmp eq i32 %127, 0, !dbg !1566
  br i1 %128, label %130, label %129, !dbg !1567

129:                                              ; preds = %126
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 120) #8, !dbg !1568
  br i1 %99, label %136, label %131, !dbg !1570

130:                                              ; preds = %126
  br i1 %99, label %136, label %131, !dbg !1524

131:                                              ; preds = %129, %92, %130
  %132 = phi i32 [ 0, %92 ], [ %98, %130 ], [ %98, %129 ]
  %133 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %1, i32 noundef 33) #8, !dbg !1571
  %134 = icmp eq i32 %133, 0, !dbg !1572
  br i1 %134, label %136, label %135, !dbg !1573

135:                                              ; preds = %131
  tail call void @BtlMember_AddBlast(ptr noundef nonnull %1, i32 noundef 100000) #8, !dbg !1574
  br label %136, !dbg !1576

136:                                              ; preds = %96, %129, %135, %131, %130
  %137 = phi i32 [ %132, %135 ], [ %132, %131 ], [ %98, %130 ], [ %95, %96 ], [ %98, %129 ]
  %138 = icmp eq i32 %137, 0, !dbg !1577
  br i1 %138, label %181, label %139, !dbg !1579

139:                                              ; preds = %136
  %140 = getelementptr inbounds nuw i8, ptr %1, i64 3596, !dbg !1580
  %141 = load i32, ptr %140, align 4, !dbg !1582
  switch i32 %141, label %181 [
    i32 0, label %142
    i32 1, label %143
  ], !dbg !1583

142:                                              ; preds = %139
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 222) #8, !dbg !1584
  br label %181, !dbg !1586

143:                                              ; preds = %139
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 223) #8, !dbg !1587
  br label %181, !dbg !1588

144:                                              ; preds = %87, %28
  %145 = tail call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 78) #8, !dbg !1589
  %146 = icmp eq i32 %145, 0, !dbg !1591
  br i1 %146, label %181, label %147, !dbg !1592

147:                                              ; preds = %144
  %148 = tail call i32 @BtlParam_GetFlags2(ptr noundef %1) #8, !dbg !1593
  %149 = and i32 %148, 128, !dbg !1594
  %150 = icmp eq i32 %149, 0, !dbg !1595
  br i1 %150, label %181, label %151, !dbg !1596

151:                                              ; preds = %147
  %152 = tail call i32 @BtlParam_GetUnk2(ptr noundef %0) #8, !dbg !1597
  %153 = icmp eq i32 %152, 4, !dbg !1598
  br i1 %153, label %181, label %154, !dbg !1599

154:                                              ; preds = %151
    #dbg_value(ptr %0, !277, !DIExpression(), !1600)
    #dbg_value(ptr %1, !278, !DIExpression(), !1600)
  %155 = tail call ptr @BtlChar_GetPos(ptr noundef %1) #8, !dbg !1602
  %156 = addrspacecast ptr %155 to ptr addrspace(271), !dbg !1603
    #dbg_value(ptr addrspace(271) %156, !279, !DIExpression(), !1600)
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 20, !dbg !1604
  %158 = load float, ptr addrspace(271) %157, align 4, !dbg !1604
  %159 = tail call ptr @BtlChar_GetPos(ptr noundef %1) #8, !dbg !1605
  %160 = getelementptr inbounds nuw i8, ptr %159, i64 100, !dbg !1606
  %161 = load float, ptr %160, align 4, !dbg !1606
  %162 = fadd float %158, %161, !dbg !1607
  %163 = tail call float @BtlUtil_WrapAngle(float noundef %162) #8, !dbg !1608
    #dbg_value(float %163, !281, !DIExpression(), !1600)
  %164 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !1609
  %165 = getelementptr inbounds nuw i8, ptr %164, i64 148, !dbg !1610
  %166 = load float, ptr %165, align 4, !dbg !1610
  %167 = fsub float %163, %166, !dbg !1611
  %168 = tail call float @BtlUtil_WrapAngle(float noundef %167) #8, !dbg !1612
    #dbg_value(float %168, !281, !DIExpression(), !1600)
  %169 = tail call float @llvm.fabs.f32(float %168), !dbg !1613
  %170 = fcmp uge float %169, 0x3FF921FB40000000, !dbg !1614
  br i1 %170, label %171, label %181, !dbg !1615

171:                                              ; preds = %154
  %172 = tail call i32 @BtlAtk_GetId(ptr noundef %0) #8, !dbg !1616
  %173 = icmp ult i32 %172, 11, !dbg !1617
  br i1 %173, label %174, label %181, !dbg !1618

174:                                              ; preds = %171
  tail call void @BtlChar_SetFlag(ptr noundef %1, i32 noundef 125) #8, !dbg !1619
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 126) #8, !dbg !1621
  %175 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !1622
  %176 = getelementptr inbounds nuw i8, ptr %175, i64 3245, !dbg !1624
  %177 = load i8, ptr %176, align 1, !dbg !1624
  %178 = icmp eq i8 %177, 0, !dbg !1625
  br i1 %178, label %179, label %181, !dbg !1626

179:                                              ; preds = %174
  %180 = tail call i32 @BtlMember_SpendKi(ptr noundef %0, i32 noundef 2000, i32 noundef 0) #8, !dbg !1627
  br label %181, !dbg !1629

181:                                              ; preds = %144, %147, %151, %154, %171, %174, %179, %136, %139, %143, %142, %5, %2
  %182 = phi i32 [ 0, %2 ], [ 0, %5 ], [ 1, %174 ], [ 1, %136 ], [ 1, %142 ], [ 1, %143 ], [ 1, %139 ], [ 1, %179 ], [ 0, %171 ], [ 0, %154 ], [ 0, %151 ], [ 0, %147 ], [ 0, %144 ], !dbg !1413
  ret i32 %182, !dbg !1630
}

; Function Attrs: noimplicitfloat
declare !dbg !1631 dso_local i32 @BtlChar_IsFree(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1632 dso_local i32 @BtlMember_HasKi(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1633 dso_local i32 @BtlChar_FrameMod(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1634 dso_local i32 @BtlInput_IsHeld(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1637 dso_local i32 @BtlMember_HasAbility(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1638 dso_local i32 @BtlParam_GetFlags2(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1641 dso_local i32 @BtlParam_GetUnk2(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlHit_CheckArmor(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1642 {
    #dbg_value(ptr %0, !1644, !DIExpression(), !1647)
    #dbg_value(ptr %1, !1645, !DIExpression(), !1647)
  %3 = tail call i32 @BtlAnim_GetId(ptr noundef %1) #8, !dbg !1648
  %4 = tail call i32 @BtlAnim_GetFlags(i32 noundef %3) #8, !dbg !1650
  %5 = and i32 %4, 512, !dbg !1651
  %6 = icmp eq i32 %5, 0, !dbg !1652
  br i1 %6, label %11, label %7, !dbg !1653

7:                                                ; preds = %2
    #dbg_value(i32 0, !1646, !DIExpression(), !1647)
  %8 = tail call i32 @BtlAtk_GetFlags(ptr noundef %0) #8, !dbg !1654
  %9 = lshr i32 %8, 1, !dbg !1656
  %10 = and i32 %9, 1, !dbg !1656
    #dbg_value(i32 %10, !1646, !DIExpression(), !1647)
  br label %11, !dbg !1657

11:                                               ; preds = %2, %7
  %12 = phi i32 [ %10, %7 ], [ 0, %2 ], !dbg !1647
  ret i32 %12, !dbg !1658
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlHit_CheckRepel(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1659 {
    #dbg_value(ptr %0, !1661, !DIExpression(), !1663)
    #dbg_value(ptr %1, !1662, !DIExpression(), !1663)
  %3 = tail call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 89) #8, !dbg !1664
  %4 = icmp eq i32 %3, 0, !dbg !1666
  br i1 %4, label %5, label %8, !dbg !1667

5:                                                ; preds = %2
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 83) #8, !dbg !1668
  %7 = icmp eq i32 %6, 0, !dbg !1669
  br i1 %7, label %9, label %8, !dbg !1670

8:                                                ; preds = %5, %2
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 111) #8, !dbg !1671
  br label %9, !dbg !1673

9:                                                ; preds = %5, %8
  %10 = phi i32 [ 1, %8 ], [ 0, %5 ], !dbg !1663
  ret i32 %10, !dbg !1674
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlHit_CheckGuard(ptr noundef %0, ptr noundef %1, ptr noundef writeonly captures(none) initializes((0, 4)) %2) local_unnamed_addr #0 !dbg !1675 {
    #dbg_value(ptr %0, !1680, !DIExpression(), !1685)
    #dbg_value(ptr %1, !1681, !DIExpression(), !1685)
    #dbg_value(ptr %2, !1682, !DIExpression(), !1685)
  store i32 1, ptr %2, align 4, !dbg !1686
  %4 = tail call i32 @BtlChar_IsFree(ptr noundef %1) #8, !dbg !1687
  %5 = icmp eq i32 %4, 0, !dbg !1689
  br i1 %5, label %99, label %6, !dbg !1690

6:                                                ; preds = %3
    #dbg_value(ptr %1, !1691, !DIExpression(), !1694)
  %7 = tail call i32 @BtlAnim_GetId(ptr noundef %1) #8, !dbg !1696
  %8 = add i32 %7, -236, !dbg !1697
  %9 = icmp ult i32 %8, 12, !dbg !1697
  br i1 %9, label %10, label %14, !dbg !1697

10:                                               ; preds = %6
  %11 = zext nneg i32 %8 to i64, !dbg !1697
  %12 = getelementptr inbounds nuw i32, ptr @switch.table.BtlColl_GetGuardKind, i64 %11, !dbg !1697
  %13 = load i32, ptr %12, align 4, !dbg !1697
  br label %14, !dbg !1697

14:                                               ; preds = %6, %10
  %15 = phi i32 [ %13, %10 ], [ 0, %6 ], !dbg !1694
    #dbg_value(i32 %15, !1683, !DIExpression(), !1685)
  %16 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !1698
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 3245, !dbg !1700
  %18 = load i8, ptr %17, align 1, !dbg !1700
  %19 = icmp eq i8 %18, 0, !dbg !1701
  br i1 %19, label %20, label %30, !dbg !1702

20:                                               ; preds = %14
  %21 = tail call i32 @BtlAnim_GetId(ptr noundef %1) #8, !dbg !1703
  %22 = tail call i32 @BtlAnim_GetFlags(i32 noundef %21) #8, !dbg !1704
  %23 = and i32 %22, 49, !dbg !1705
  %24 = icmp eq i32 %23, 0, !dbg !1706
  br i1 %24, label %30, label %25, !dbg !1707

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 4208, !dbg !1708
  %27 = load i32, ptr %26, align 4, !dbg !1708
  %28 = icmp sgt i32 %27, 0, !dbg !1709
  br i1 %28, label %29, label %30, !dbg !1710

29:                                               ; preds = %25
  tail call void @BtlHit_ApplyGuard(ptr noundef %0, ptr noundef nonnull %1, i32 noundef 8) #9, !dbg !1711
  store i32 0, ptr %2, align 4, !dbg !1713
  br label %99, !dbg !1714

30:                                               ; preds = %14, %20, %25
    #dbg_value(ptr %0, !277, !DIExpression(), !1715)
    #dbg_value(ptr %1, !278, !DIExpression(), !1715)
  %31 = tail call ptr @BtlChar_GetPos(ptr noundef %1) #8, !dbg !1720
  %32 = addrspacecast ptr %31 to ptr addrspace(271), !dbg !1721
    #dbg_value(ptr addrspace(271) %32, !279, !DIExpression(), !1715)
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 20, !dbg !1722
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !1722
  %35 = tail call ptr @BtlChar_GetPos(ptr noundef %1) #8, !dbg !1723
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 100, !dbg !1724
  %37 = load float, ptr %36, align 4, !dbg !1724
  %38 = fadd float %34, %37, !dbg !1725
  %39 = tail call float @BtlUtil_WrapAngle(float noundef %38) #8, !dbg !1726
    #dbg_value(float %39, !281, !DIExpression(), !1715)
  %40 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !1727
  %41 = getelementptr inbounds nuw i8, ptr %40, i64 148, !dbg !1728
  %42 = load float, ptr %41, align 4, !dbg !1728
  %43 = fsub float %39, %42, !dbg !1729
  %44 = tail call float @BtlUtil_WrapAngle(float noundef %43) #8, !dbg !1730
    #dbg_value(float %44, !281, !DIExpression(), !1715)
  %45 = tail call float @llvm.fabs.f32(float %44), !dbg !1731
  %46 = fcmp uge float %45, 0x3FF921FB40000000, !dbg !1732
  br i1 %46, label %47, label %99, !dbg !1733

47:                                               ; preds = %30
  %48 = tail call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 64) #8, !dbg !1734
  %49 = icmp eq i32 %48, 0, !dbg !1736
  br i1 %49, label %54, label %50, !dbg !1737

50:                                               ; preds = %47
  %51 = tail call i32 @BtlAtk_GetId(ptr noundef %0) #8, !dbg !1738
  %52 = icmp ult i32 %51, 11, !dbg !1739
  br i1 %52, label %53, label %54, !dbg !1740

53:                                               ; preds = %50
  tail call void @BtlHit_ApplyGuard(ptr noundef %0, ptr noundef %1, i32 noundef 1) #9, !dbg !1741
  br label %99, !dbg !1743

54:                                               ; preds = %50, %47
  %55 = tail call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 65) #8, !dbg !1744
  %56 = icmp eq i32 %55, 0, !dbg !1746
  br i1 %56, label %79, label %57, !dbg !1747

57:                                               ; preds = %54
  %58 = tail call i32 @BtlAtk_GetFlags(ptr noundef %0) #8, !dbg !1748
  %59 = and i32 %58, 16, !dbg !1749
  %60 = icmp eq i32 %59, 0, !dbg !1750
  br i1 %60, label %79, label %61, !dbg !1751

61:                                               ; preds = %57
  %62 = tail call i32 @BtlInput_IsCmdHeld(ptr noundef %1, i32 noundef 16) #8, !dbg !1752
  %63 = icmp eq i32 %62, 0, !dbg !1753
  br i1 %63, label %79, label %64, !dbg !1754

64:                                               ; preds = %61
  %65 = tail call i32 @BtlInput_IsHeld(ptr noundef %1, i32 noundef 16) #8, !dbg !1755
  %66 = icmp eq i32 %65, 0, !dbg !1758
  br i1 %66, label %70, label %67, !dbg !1759

67:                                               ; preds = %64
  %68 = tail call i32 @BtlAtk_GetGuardKindB(ptr noundef %0) #8, !dbg !1760
  switch i32 %68, label %79 [
    i32 0, label %69
    i32 2, label %69
  ], !dbg !1762

69:                                               ; preds = %67, %67
  tail call void @BtlHit_ApplyGuard(ptr noundef %0, ptr noundef %1, i32 noundef 2) #9, !dbg !1763
  br label %99, !dbg !1765

70:                                               ; preds = %64
  %71 = tail call i32 @BtlInput_IsHeld(ptr noundef %1, i32 noundef 32) #8, !dbg !1766
  %72 = icmp eq i32 %71, 0, !dbg !1768
  br i1 %72, label %76, label %73, !dbg !1769

73:                                               ; preds = %70
  %74 = tail call i32 @BtlAtk_GetGuardKindC(ptr noundef %0) #8, !dbg !1770
  switch i32 %74, label %79 [
    i32 0, label %75
    i32 2, label %75
  ], !dbg !1772

75:                                               ; preds = %73, %73
  tail call void @BtlHit_ApplyGuard(ptr noundef %0, ptr noundef %1, i32 noundef 3) #9, !dbg !1773
  br label %99, !dbg !1775

76:                                               ; preds = %70
  %77 = tail call i32 @BtlAtk_GetGuardKindA(ptr noundef %0) #8, !dbg !1776
  switch i32 %77, label %79 [
    i32 0, label %78
    i32 2, label %78
  ], !dbg !1778

78:                                               ; preds = %76, %76
  tail call void @BtlHit_ApplyGuard(ptr noundef %0, ptr noundef %1, i32 noundef 4) #9, !dbg !1779
  br label %99, !dbg !1781

79:                                               ; preds = %67, %76, %73, %61, %57, %54
  switch i32 %15, label %90 [
    i32 0, label %99
    i32 1, label %80
    i32 2, label %82
    i32 3, label %84
    i32 5, label %86
    i32 4, label %88
  ], !dbg !1782

80:                                               ; preds = %79
  %81 = tail call i32 @BtlAtk_GetGuardKindA(ptr noundef %0) #8, !dbg !1784
    #dbg_value(i32 %81, !1684, !DIExpression(), !1685)
  br label %91, !dbg !1786

82:                                               ; preds = %79
  %83 = tail call i32 @BtlAtk_GetGuardKindB(ptr noundef %0) #8, !dbg !1787
    #dbg_value(i32 %83, !1684, !DIExpression(), !1685)
  br label %91, !dbg !1788

84:                                               ; preds = %79
  %85 = tail call i32 @BtlAtk_GetGuardKindC(ptr noundef %0) #8, !dbg !1789
    #dbg_value(i32 %85, !1684, !DIExpression(), !1685)
  br label %91, !dbg !1790

86:                                               ; preds = %79
  %87 = tail call i32 @BtlAtk_GetGuardKindE(ptr noundef %0) #8, !dbg !1791
    #dbg_value(i32 %87, !1684, !DIExpression(), !1685)
  br label %91, !dbg !1792

88:                                               ; preds = %79
  %89 = tail call i32 @BtlAtk_GetBestGuardKind(ptr noundef %0) #8, !dbg !1793
    #dbg_value(i32 %89, !1684, !DIExpression(), !1685)
  br label %91, !dbg !1794

90:                                               ; preds = %79
  unreachable

91:                                               ; preds = %88, %86, %84, %82, %80
  %92 = phi i32 [ %89, %88 ], [ %81, %80 ], [ %83, %82 ], [ %85, %84 ], [ %87, %86 ], !dbg !1685
    #dbg_value(i32 %92, !1684, !DIExpression(), !1685)
  switch i32 %92, label %98 [
    i32 3, label %99
    i32 0, label %96
    i32 1, label %93
    i32 2, label %94
    i32 4, label %95
  ], !dbg !1795

93:                                               ; preds = %91
  br label %96, !dbg !1797

94:                                               ; preds = %91
  br label %96, !dbg !1799

95:                                               ; preds = %91
  br label %96, !dbg !1800

96:                                               ; preds = %91, %93, %94, %95
  %97 = phi i32 [ 7, %95 ], [ 6, %94 ], [ 5, %93 ], [ %92, %91 ]
  tail call void @BtlHit_ApplyGuard(ptr noundef %0, ptr noundef %1, i32 noundef %97) #9, !dbg !1801
  br label %98, !dbg !1802

98:                                               ; preds = %96, %91
  br label %99, !dbg !1802

99:                                               ; preds = %91, %79, %30, %3, %98, %78, %75, %69, %53, %29
  %100 = phi i32 [ 1, %29 ], [ 0, %3 ], [ 1, %53 ], [ 0, %30 ], [ %15, %79 ], [ 1, %98 ], [ 1, %69 ], [ 1, %75 ], [ 1, %78 ], [ 0, %91 ], !dbg !1685
  ret i32 %100, !dbg !1803
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 6) i32 @BtlColl_GetGuardKind(ptr noundef %0) local_unnamed_addr #0 !dbg !1692 {
    #dbg_value(ptr %0, !1691, !DIExpression(), !1804)
  %2 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #8, !dbg !1805
  %3 = add i32 %2, -236, !dbg !1806
  %4 = icmp ult i32 %3, 12, !dbg !1806
  br i1 %4, label %5, label %9, !dbg !1806

5:                                                ; preds = %1
  %6 = zext nneg i32 %3 to i64, !dbg !1806
  %7 = getelementptr inbounds nuw i32, ptr @switch.table.BtlColl_GetGuardKind, i64 %6, !dbg !1806
  %8 = load i32, ptr %7, align 4, !dbg !1806
  br label %9, !dbg !1806

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !1804
  ret i32 %10, !dbg !1807
}

; Function Attrs: noimplicitfloat
declare !dbg !1808 dso_local i32 @BtlInput_IsCmdHeld(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1809 dso_local i32 @BtlAtk_GetGuardKindB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1810 dso_local i32 @BtlAtk_GetGuardKindC(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1811 dso_local i32 @BtlAtk_GetGuardKindA(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1812 dso_local i32 @BtlAtk_GetGuardKindE(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1813 dso_local i32 @BtlAtk_GetBestGuardKind(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlHit_CheckThrowBreak(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1814 {
    #dbg_value(ptr %0, !1816, !DIExpression(), !1819)
    #dbg_value(ptr %1, !1817, !DIExpression(), !1819)
  %3 = tail call i32 @BtlAtk_GetId(ptr noundef %0) #8, !dbg !1820
  %4 = icmp eq i32 %3, 85, !dbg !1822
  br i1 %4, label %5, label %51, !dbg !1823

5:                                                ; preds = %2
  %6 = tail call i32 @BtlParam_GetUnk2(ptr noundef %1) #8, !dbg !1824
  %7 = icmp eq i32 %6, 4, !dbg !1826
  br i1 %7, label %8, label %9, !dbg !1827

8:                                                ; preds = %5
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 122) #8, !dbg !1828
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %1, i32 noundef 68) #8, !dbg !1830
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 0) #8, !dbg !1831
  br label %51, !dbg !1832

9:                                                ; preds = %5
  %10 = tail call i32 @BtlParam_GetFlags(ptr noundef %1) #8, !dbg !1833
  %11 = and i32 %10, 16384, !dbg !1835
  %12 = icmp eq i32 %11, 0, !dbg !1836
  br i1 %12, label %18, label %13, !dbg !1837

13:                                               ; preds = %9
  %14 = tail call i32 @BtlAtk_GetFlags(ptr noundef %0) #8, !dbg !1838
  %15 = and i32 %14, 16384, !dbg !1839
  %16 = icmp eq i32 %15, 0, !dbg !1840
  br i1 %16, label %18, label %17, !dbg !1841

17:                                               ; preds = %13
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 122) #8, !dbg !1842
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %1, i32 noundef 68) #8, !dbg !1844
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 0) #8, !dbg !1845
  br label %51, !dbg !1846

18:                                               ; preds = %13, %9
  %19 = tail call i32 @BtlChar_IsFree(ptr noundef %1) #8, !dbg !1847
  %20 = icmp eq i32 %19, 0, !dbg !1849
  br i1 %20, label %51, label %21, !dbg !1850

21:                                               ; preds = %18
  %22 = tail call i32 @BtlAnim_GetId(ptr noundef %1) #8, !dbg !1851
  %23 = tail call i32 @BtlAnim_GetFlags(i32 noundef %22) #8, !dbg !1852
    #dbg_value(i32 %23, !1818, !DIExpression(), !1819)
  %24 = and i32 %23, 49, !dbg !1853
  %25 = icmp ne i32 %24, 0, !dbg !1855
  %26 = and i32 %23, 2048
  %27 = icmp eq i32 %26, 0
  %28 = and i1 %25, %27, !dbg !1856
  br i1 %28, label %29, label %51, !dbg !1856

29:                                               ; preds = %21
    #dbg_value(ptr %0, !277, !DIExpression(), !1857)
    #dbg_value(ptr %1, !278, !DIExpression(), !1857)
  %30 = tail call ptr @BtlChar_GetPos(ptr noundef %1) #8, !dbg !1859
  %31 = addrspacecast ptr %30 to ptr addrspace(271), !dbg !1860
    #dbg_value(ptr addrspace(271) %31, !279, !DIExpression(), !1857)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 20, !dbg !1861
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !1861
  %34 = tail call ptr @BtlChar_GetPos(ptr noundef %1) #8, !dbg !1862
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 100, !dbg !1863
  %36 = load float, ptr %35, align 4, !dbg !1863
  %37 = fadd float %33, %36, !dbg !1864
  %38 = tail call float @BtlUtil_WrapAngle(float noundef %37) #8, !dbg !1865
    #dbg_value(float %38, !281, !DIExpression(), !1857)
  %39 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !1866
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 148, !dbg !1867
  %41 = load float, ptr %40, align 4, !dbg !1867
  %42 = fsub float %38, %41, !dbg !1868
  %43 = tail call float @BtlUtil_WrapAngle(float noundef %42) #8, !dbg !1869
    #dbg_value(float %43, !281, !DIExpression(), !1857)
  %44 = tail call float @llvm.fabs.f32(float %43), !dbg !1870
  %45 = fcmp uge float %44, 0x3FF921FB40000000, !dbg !1871
  br i1 %45, label %46, label %51, !dbg !1872

46:                                               ; preds = %29
  %47 = getelementptr inbounds nuw i8, ptr %1, i64 4216, !dbg !1873
  %48 = load i32, ptr %47, align 4, !dbg !1873
  %49 = icmp sgt i32 %48, 0, !dbg !1874
  br i1 %49, label %50, label %51, !dbg !1875

50:                                               ; preds = %46
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 122) #8, !dbg !1876
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %1, i32 noundef 121) #8, !dbg !1878
  tail call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %1, i32 noundef 68) #8, !dbg !1879
  tail call void @BtlChar_PlayVoice(ptr noundef %0, i32 noundef 0) #8, !dbg !1880
  tail call void @BtlChar_PlayVoice(ptr noundef nonnull %1, i32 noundef 17) #8, !dbg !1881
  br label %51, !dbg !1882

51:                                               ; preds = %21, %29, %46, %18, %2, %50, %17, %8
  %52 = phi i32 [ 0, %2 ], [ 1, %8 ], [ 1, %17 ], [ 0, %18 ], [ 1, %50 ], [ 0, %46 ], [ 0, %29 ], [ 0, %21 ], !dbg !1819
  ret i32 %52, !dbg !1883
}

; Function Attrs: noimplicitfloat
declare !dbg !1884 dso_local void @BtlCharSnd_PlayCommon(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlHit_BeginFrame(ptr noundef %0) local_unnamed_addr #0 !dbg !1885 {
    #dbg_value(ptr %0, !1889, !DIExpression(), !1895)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3888, !dbg !1896
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1897
    #dbg_value(ptr addrspace(271) %3, !1890, !DIExpression(), !1895)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4016, !dbg !1898
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1899
    #dbg_value(ptr addrspace(271) %5, !1892, !DIExpression(), !1895)
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !1900
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1901
    #dbg_value(ptr addrspace(271) %7, !1894, !DIExpression(), !1895)
  store i32 1, ptr addrspace(271) %5, align 4, !dbg !1902
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 43) #8, !dbg !1903
  %9 = icmp eq i32 %8, 0, !dbg !1905
  br i1 %9, label %11, label %10, !dbg !1906

10:                                               ; preds = %1
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 96) #8, !dbg !1907
  br label %11, !dbg !1909

11:                                               ; preds = %10, %1
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 3245, !dbg !1910
  %13 = load i8, ptr addrspace(271) %12, align 1, !dbg !1910
  %14 = icmp sgt i8 %13, -1, !dbg !1912
  br i1 %14, label %15, label %20, !dbg !1913

15:                                               ; preds = %11
  %16 = zext nneg i8 %13 to i32, !dbg !1914
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1915
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !1915
  %19 = icmp eq i32 %18, %16, !dbg !1918
  br i1 %19, label %38, label %37, !dbg !1919

20:                                               ; preds = %11
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1920
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1920
  %23 = icmp sgt i32 %22, -1, !dbg !1923
  br i1 %23, label %24, label %37, !dbg !1924

24:                                               ; preds = %20
  %25 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 96) #8, !dbg !1925
  %26 = icmp eq i32 %25, 0, !dbg !1928
  br i1 %26, label %27, label %37, !dbg !1929

27:                                               ; preds = %24
  %28 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 43) #8, !dbg !1930
  %29 = icmp eq i32 %28, 0, !dbg !1931
  br i1 %29, label %30, label %37, !dbg !1932

30:                                               ; preds = %27
  %31 = load i8, ptr addrspace(271) %12, align 1, !dbg !1933
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 3244, !dbg !1934
  %33 = load i8, ptr addrspace(271) %32, align 4, !dbg !1934
  %34 = xor i8 %33, %31, !dbg !1935
  %35 = icmp eq i8 %34, -1, !dbg !1935
  br i1 %35, label %36, label %37, !dbg !1936

36:                                               ; preds = %30
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 92) #8, !dbg !1937
  br label %37, !dbg !1939

37:                                               ; preds = %20, %36, %30, %27, %24, %15
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 96) #8, !dbg !1940
  br label %38, !dbg !1941

38:                                               ; preds = %37, %15
  %39 = load i8, ptr addrspace(271) %12, align 1, !dbg !1941
  %40 = sext i8 %39 to i32, !dbg !1942
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 20, !dbg !1943
  store i32 %40, ptr addrspace(271) %41, align 4, !dbg !1944
  ret void, !dbg !1945
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlHit_CheckClash() local_unnamed_addr #0 !dbg !1946 {
    #dbg_value(i32 0, !1948, !DIExpression(), !1957)
  %1 = tail call i32 @BtlChar_GetCount() #8, !dbg !1958
  %2 = icmp sgt i32 %1, 0, !dbg !1959
  br i1 %2, label %3, label %86, !dbg !1960

3:                                                ; preds = %0, %82
  %4 = phi i32 [ %83, %82 ], [ 0, %0 ]
    #dbg_value(i32 %4, !1948, !DIExpression(), !1957)
  %5 = tail call ptr @BtlChar_Get(i32 noundef %4) #8, !dbg !1961
    #dbg_value(ptr addrspace(271) poison, !1949, !DIExpression(), !1962)
  %6 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %5) #8, !dbg !1963
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #8, !dbg !1964
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !1965
    #dbg_value(ptr addrspace(271) %8, !1952, !DIExpression(), !1962)
  %9 = tail call i32 @BtlChar_GetCount() #8, !dbg !1966
  %10 = icmp sgt i32 %9, 2, !dbg !1968
  br i1 %10, label %11, label %24, !dbg !1969

11:                                               ; preds = %3
  %12 = load i32, ptr addrspace(271) %8, align 4, !dbg !1970
  %13 = tail call i32 @Port_IsEnemy(i32 noundef %4, i32 noundef %12) #8, !dbg !1973
  %14 = icmp eq i32 %13, 0, !dbg !1974
  br i1 %14, label %82, label %15, !dbg !1975

15:                                               ; preds = %11
  %16 = tail call i32 @Port_ClashBusy() #8, !dbg !1976
  %17 = icmp eq i32 %16, 0, !dbg !1977
  br i1 %17, label %18, label %82, !dbg !1978

18:                                               ; preds = %15
  %19 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %5) #8, !dbg !1979
  %20 = icmp eq i32 %19, 0, !dbg !1980
  br i1 %20, label %21, label %24, !dbg !1981

21:                                               ; preds = %18
  %22 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %7) #8, !dbg !1982
  %23 = icmp eq i32 %22, %4, !dbg !1983
  br i1 %23, label %24, label %82, !dbg !1984

24:                                               ; preds = %18, %21, %3
  %25 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 3) #8, !dbg !1985
  %26 = icmp eq i32 %25, 0, !dbg !1986
  br i1 %26, label %82, label %27, !dbg !1987

27:                                               ; preds = %24
    #dbg_value(i32 0, !1953, !DIExpression(), !1988)
  %28 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 71) #8, !dbg !1989
  %29 = icmp eq i32 %28, 0, !dbg !1991
  br i1 %29, label %33, label %30, !dbg !1992

30:                                               ; preds = %27
  %31 = tail call i32 @BtlChar_TestFlag(ptr noundef %7, i32 noundef 71) #8, !dbg !1993
  %32 = icmp ne i32 %31, 0, !dbg !1994
  br label %33, !dbg !1995

33:                                               ; preds = %30, %27
  %34 = phi i1 [ false, %27 ], [ %32, %30 ], !dbg !1988
    #dbg_value(i32 poison, !1953, !DIExpression(), !1988)
    #dbg_value(i32 0, !1956, !DIExpression(), !1988)
  %35 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 72) #8, !dbg !1996
  %36 = icmp eq i32 %35, 0, !dbg !1998
  br i1 %36, label %41, label %37, !dbg !1999

37:                                               ; preds = %33
  %38 = tail call i32 @BtlChar_TestFlag(ptr noundef %7, i32 noundef 72) #8, !dbg !2000
  %39 = icmp ne i32 %38, 0, !dbg !2001
  %40 = zext i1 %39 to i32, !dbg !2002
  br label %41, !dbg !2002

41:                                               ; preds = %37, %33
  %42 = phi i32 [ 0, %33 ], [ %40, %37 ], !dbg !1988
    #dbg_value(i32 %42, !1956, !DIExpression(), !1988)
  %43 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 71) #8, !dbg !2003
  %44 = icmp eq i32 %43, 0, !dbg !2005
  br i1 %44, label %49, label %45, !dbg !2006

45:                                               ; preds = %41
  %46 = tail call i32 @BtlChar_TestFlag(ptr noundef %7, i32 noundef 72) #8, !dbg !2007
  %47 = icmp eq i32 %46, 0, !dbg !2008
  %48 = select i1 %47, i32 %42, i32 1, !dbg !2009
  br label %49, !dbg !2009

49:                                               ; preds = %45, %41
  %50 = phi i32 [ %42, %41 ], [ %48, %45 ], !dbg !1988
    #dbg_value(i32 %50, !1956, !DIExpression(), !1988)
  %51 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 72) #8, !dbg !2010
  %52 = icmp eq i32 %51, 0, !dbg !2012
  br i1 %52, label %57, label %53, !dbg !2013

53:                                               ; preds = %49
  %54 = tail call i32 @BtlChar_TestFlag(ptr noundef %7, i32 noundef 71) #8, !dbg !2014
  %55 = icmp eq i32 %54, 0, !dbg !2015
  %56 = select i1 %55, i32 %50, i32 1, !dbg !2016
  br label %57, !dbg !2016

57:                                               ; preds = %53, %49
  %58 = phi i32 [ %50, %49 ], [ %56, %53 ], !dbg !1988
    #dbg_value(i32 %58, !1956, !DIExpression(), !1988)
  %59 = icmp ne i32 %58, 0
  %60 = or i1 %34, %59, !dbg !2017
  br i1 %60, label %61, label %82, !dbg !2017

61:                                               ; preds = %57
  %62 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %5) #8, !dbg !2019
  %63 = icmp eq i32 %62, 0, !dbg !2020
  br i1 %63, label %64, label %67, !dbg !2021

64:                                               ; preds = %61
  %65 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %7) #8, !dbg !2022
  %66 = icmp eq i32 %65, 0, !dbg !2023
  br i1 %66, label %82, label %67, !dbg !2024

67:                                               ; preds = %64, %61
  %68 = addrspacecast ptr %5 to ptr addrspace(271)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 4900, !dbg !2025
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4900, !dbg !2025
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 4904, !dbg !2025
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4904, !dbg !2025
  br i1 %34, label %73, label %74, !dbg !2028

73:                                               ; preds = %67
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 97) #8, !dbg !2029
  tail call void @BtlChar_SetFlag(ptr noundef %7, i32 noundef 97) #8, !dbg !2031
  store i32 6, ptr addrspace(271) %69, align 4, !dbg !2032
  store i32 6, ptr addrspace(271) %70, align 4, !dbg !2033
  store i32 0, ptr addrspace(271) %71, align 4, !dbg !2034
  store i32 0, ptr addrspace(271) %72, align 4, !dbg !2035
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %5, i32 noundef 79) #8, !dbg !2036
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %7, i32 noundef 75) #8, !dbg !2037
  br label %75, !dbg !2038

74:                                               ; preds = %67
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 98) #8, !dbg !2039
  tail call void @BtlChar_SetFlag(ptr noundef %7, i32 noundef 98) #8, !dbg !2041
  store i32 2, ptr addrspace(271) %69, align 4, !dbg !2042
  store i32 2, ptr addrspace(271) %70, align 4, !dbg !2043
  store i32 0, ptr addrspace(271) %71, align 4, !dbg !2044
  store i32 0, ptr addrspace(271) %72, align 4, !dbg !2045
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %5, i32 noundef 79) #8, !dbg !2046
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %7, i32 noundef 75) #8, !dbg !2047
  tail call void @BtlChar_SetFxBit(ptr noundef %5, i32 noundef 44) #8, !dbg !2048
  br label %75

75:                                               ; preds = %74, %73
  %76 = tail call i32 @BtlChar_GetCount() #8, !dbg !2049
  %77 = icmp sgt i32 %76, 2, !dbg !2051
  br i1 %77, label %78, label %81, !dbg !2052

78:                                               ; preds = %75
  %79 = load i32, ptr addrspace(271) %8, align 4, !dbg !2053
  %80 = tail call i32 @Port_ClashPair(i32 noundef %4, i32 noundef %79) #8, !dbg !2055
  br label %81, !dbg !2056

81:                                               ; preds = %75, %78
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 68) #8, !dbg !2057
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 69) #8, !dbg !2058
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 70) #8, !dbg !2059
  tail call void @BtlChar_SetFlag(ptr noundef %7, i32 noundef 68) #8, !dbg !2060
  tail call void @BtlChar_SetFlag(ptr noundef %7, i32 noundef 69) #8, !dbg !2061
  tail call void @BtlChar_SetFlag(ptr noundef %7, i32 noundef 70) #8, !dbg !2062
  br label %86

82:                                               ; preds = %11, %21, %15, %57, %64, %24
  %83 = add nuw nsw i32 %4, 1, !dbg !2063
    #dbg_value(i32 %83, !1948, !DIExpression(), !1957)
  %84 = tail call i32 @BtlChar_GetCount() #8, !dbg !1958
  %85 = icmp slt i32 %83, %84, !dbg !2064
  br i1 %85, label %3, label %86, !dbg !2065, !llvm.loop !2066

86:                                               ; preds = %82, %0, %81
  %87 = phi i32 [ 1, %81 ], [ 0, %0 ], [ 0, %82 ]
  ret i32 %87, !dbg !2069
}

; Function Attrs: noimplicitfloat
declare !dbg !2070 dso_local i32 @BtlOpp_GetPlayer(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2071 dso_local i32 @Port_IsEnemy(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2074 dso_local i32 @Port_ClashBusy() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2075 dso_local i32 @Port_ClashPair(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlHit_CheckRush() local_unnamed_addr #0 !dbg !2076 {
    #dbg_value(i32 0, !2078, !DIExpression(), !2095)
  %1 = tail call i32 @BtlChar_GetCount() #8, !dbg !2096
  %2 = icmp sgt i32 %1, 0, !dbg !2097
  br i1 %2, label %3, label %164, !dbg !2098

3:                                                ; preds = %0, %160
  %4 = phi i32 [ %161, %160 ], [ 0, %0 ]
    #dbg_value(i32 %4, !2078, !DIExpression(), !2095)
  %5 = tail call ptr @BtlChar_Get(i32 noundef %4) #8, !dbg !2099
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2100
    #dbg_value(ptr addrspace(271) %6, !2079, !DIExpression(), !2101)
  %7 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %5) #8, !dbg !2102
  %8 = tail call ptr @BtlChar_Get(i32 noundef %7) #8, !dbg !2103
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !2104
    #dbg_value(ptr addrspace(271) %9, !2082, !DIExpression(), !2101)
    #dbg_value(i32 0, !2087, !DIExpression(), !2101)
  %10 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 73) #8, !dbg !2105
  %11 = icmp eq i32 %10, 0, !dbg !2107
  br i1 %11, label %160, label %12, !dbg !2108

12:                                               ; preds = %3
  %13 = tail call i32 @BtlMove_IsBlockedByOpponent(ptr noundef %5) #8, !dbg !2109
  %14 = icmp eq i32 %13, 0, !dbg !2111
  br i1 %14, label %160, label %15, !dbg !2112

15:                                               ; preds = %12
  %16 = tail call i32 @BtlAnim_GetId(ptr noundef %5) #8, !dbg !2113
  %17 = tail call i32 @BtlAnim_GetFlags(i32 noundef %16) #8, !dbg !2114
  %18 = tail call i32 @BtlAnim_GetId(ptr noundef %8) #8, !dbg !2115
  %19 = tail call i32 @BtlAnim_GetFlags(i32 noundef %18) #8, !dbg !2116
    #dbg_value(i32 %19, !2083, !DIExpression(), !2101)
  %20 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %5) #8, !dbg !2117
    #dbg_value(i32 %20, !2084, !DIExpression(), !2101)
  %21 = tail call i32 @BtlSuper_GetFlags(ptr noundef %5, i32 noundef %20) #8, !dbg !2118
    #dbg_value(i32 %21, !2085, !DIExpression(), !2101)
  %22 = load i32, ptr addrspace(271) %6, align 4, !dbg !2119
  %23 = load i32, ptr addrspace(271) %9, align 4, !dbg !2121
  %24 = tail call i32 @Port_StoryAuthoredVictim(i32 noundef %22, i32 noundef %23, i32 noundef %20) #8, !dbg !2122
    #dbg_value(i32 %24, !2087, !DIExpression(), !2101)
  %25 = tail call i32 @BtlChar_TestFlag(ptr noundef %8, i32 noundef 66) #8, !dbg !2123
  %26 = icmp eq i32 %25, 0, !dbg !2125
  %27 = and i32 %19, 2048
  %28 = icmp eq i32 %27, 0
  %29 = select i1 %26, i1 %28, i1 false, !dbg !2126
  br i1 %29, label %30, label %156, !dbg !2126

30:                                               ; preds = %15
  %31 = tail call i32 @BtlChar_TestFlag(ptr noundef %8, i32 noundef 73) #8, !dbg !2127
  %32 = icmp eq i32 %31, 0, !dbg !2129
  br i1 %32, label %39, label %33, !dbg !2130

33:                                               ; preds = %30
  %34 = tail call i32 @BtlChar_TestFlag(ptr noundef %8, i32 noundef 165) #8, !dbg !2131
  %35 = icmp eq i32 %34, 0, !dbg !2132
  br i1 %35, label %39, label %36, !dbg !2133

36:                                               ; preds = %33
  %37 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 165) #8, !dbg !2134
  %38 = icmp eq i32 %37, 0, !dbg !2135
  br i1 %38, label %156, label %39, !dbg !2136

39:                                               ; preds = %36, %33, %30
  %40 = tail call i32 @BtlParam_GetUnk2(ptr noundef %8) #8, !dbg !2137
  %41 = icmp eq i32 %40, 4, !dbg !2139
  %42 = and i32 %21, 134217728
  %43 = icmp eq i32 %42, 0
  %44 = select i1 %41, i1 %43, i1 false, !dbg !2140
  br i1 %44, label %48, label %45, !dbg !2140

45:                                               ; preds = %39
  %46 = tail call i32 @BtlChar_TestFlag(ptr noundef %8, i32 noundef 89) #8, !dbg !2141
  %47 = icmp eq i32 %46, 0, !dbg !2142
  br i1 %47, label %49, label %48, !dbg !2143

48:                                               ; preds = %39, %45
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 100) #8, !dbg !2144
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 297) #8, !dbg !2146
  br label %160, !dbg !2147

49:                                               ; preds = %45
  %50 = icmp eq i32 %24, 0, !dbg !2148
  br i1 %50, label %51, label %153, !dbg !2150

51:                                               ; preds = %49
  %52 = tail call i32 @BtlChar_IsFree(ptr noundef %8) #8, !dbg !2151
  %53 = icmp eq i32 %52, 0, !dbg !2152
  br i1 %53, label %95, label %54, !dbg !2153

54:                                               ; preds = %51
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4220, !dbg !2154
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !2154
  %57 = icmp sgt i32 %56, 0, !dbg !2155
  br i1 %57, label %58, label %95, !dbg !2156

58:                                               ; preds = %54
  %59 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 165) #8, !dbg !2157
  %60 = icmp eq i32 %59, 0, !dbg !2160
  br i1 %60, label %82, label %61, !dbg !2161

61:                                               ; preds = %58
  %62 = and i32 %19, 49, !dbg !2162
  %63 = icmp eq i32 %62, 0, !dbg !2165
  br i1 %63, label %95, label %64, !dbg !2166

64:                                               ; preds = %61
    #dbg_value(ptr %5, !277, !DIExpression(), !2167)
    #dbg_value(ptr %8, !278, !DIExpression(), !2167)
  %65 = tail call ptr @BtlChar_GetPos(ptr noundef %8) #8, !dbg !2169
  %66 = addrspacecast ptr %65 to ptr addrspace(271), !dbg !2170
    #dbg_value(ptr addrspace(271) %66, !279, !DIExpression(), !2167)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 20, !dbg !2171
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !2171
  %69 = tail call ptr @BtlChar_GetPos(ptr noundef %8) #8, !dbg !2172
  %70 = getelementptr inbounds nuw i8, ptr %69, i64 100, !dbg !2173
  %71 = load float, ptr %70, align 4, !dbg !2173
  %72 = fadd float %68, %71, !dbg !2174
  %73 = tail call float @BtlUtil_WrapAngle(float noundef %72) #8, !dbg !2175
    #dbg_value(float %73, !281, !DIExpression(), !2167)
  %74 = tail call ptr @BtlChar_GetPos(ptr noundef %5) #8, !dbg !2176
  %75 = getelementptr inbounds nuw i8, ptr %74, i64 148, !dbg !2177
  %76 = load float, ptr %75, align 4, !dbg !2177
  %77 = fsub float %73, %76, !dbg !2178
  %78 = tail call float @BtlUtil_WrapAngle(float noundef %77) #8, !dbg !2179
    #dbg_value(float %78, !281, !DIExpression(), !2167)
  %79 = tail call float @llvm.fabs.f32(float %78), !dbg !2180
  %80 = fcmp uge float %79, 0x3FF921FB40000000, !dbg !2181
  br i1 %80, label %81, label %95, !dbg !2182

81:                                               ; preds = %64
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 122) #8, !dbg !2183
  tail call void @BtlChar_SetFlag(ptr noundef %8, i32 noundef 121) #8, !dbg !2185
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %8, i32 noundef 68) #8, !dbg !2186
  tail call void @BtlChar_PlayVoice(ptr noundef %5, i32 noundef 0) #8, !dbg !2187
  tail call void @BtlChar_PlayVoice(ptr noundef %8, i32 noundef 17) #8, !dbg !2188
  br label %160, !dbg !2189

82:                                               ; preds = %58
  %83 = and i32 %19, 177, !dbg !2190
  %84 = icmp eq i32 %83, 0, !dbg !2193
  br i1 %84, label %95, label %85, !dbg !2194

85:                                               ; preds = %82
  %86 = tail call i32 @BtlChar_TestFlag(ptr noundef %8, i32 noundef 90) #8, !dbg !2195
  %87 = icmp eq i32 %86, 0, !dbg !2196
  br i1 %87, label %88, label %95, !dbg !2197

88:                                               ; preds = %85
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 99) #8, !dbg !2198
  %89 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !2200
  %90 = icmp eq i32 %89, 0, !dbg !2202
  %91 = select i1 %90, i32 117, i32 116
    #dbg_value(i32 %91, !2086, !DIExpression(), !2101)
  tail call void @BtlChar_SetFlag(ptr noundef %8, i32 noundef %91) #8, !dbg !2203
  %92 = tail call i32 @BtlMember_HasAbility(ptr noundef %8, i32 noundef 34) #8, !dbg !2204
  %93 = icmp eq i32 %92, 0, !dbg !2206
  br i1 %93, label %160, label %94, !dbg !2207

94:                                               ; preds = %88
  tail call void @BtlMember_AddBlast(ptr noundef %8, i32 noundef 100000) #8, !dbg !2208
  br label %160, !dbg !2210

95:                                               ; preds = %51, %54, %82, %85, %61, %64
  %96 = tail call i32 @BtlChar_IsFree(ptr noundef %8) #8, !dbg !2211
  %97 = icmp eq i32 %96, 0, !dbg !2212
  br i1 %97, label %130, label %98, !dbg !2213

98:                                               ; preds = %95
  %99 = tail call i32 @BtlChar_TestFlag(ptr noundef %8, i32 noundef 90) #8, !dbg !2214
  %100 = icmp eq i32 %99, 0, !dbg !2215
  br i1 %100, label %101, label %130, !dbg !2216

101:                                              ; preds = %98
    #dbg_value(i32 0, !2088, !DIExpression(), !2217)
    #dbg_value(i32 0, !2091, !DIExpression(), !2217)
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 3584, !dbg !2218
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !2218
  %104 = icmp slt i32 %103, 1, !dbg !2220
    #dbg_value(i32 poison, !2088, !DIExpression(), !2217)
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 3588, !dbg !2221
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !2221
  %107 = icmp slt i32 %106, 1, !dbg !2223
    #dbg_value(i32 poison, !2091, !DIExpression(), !2217)
  %108 = and i1 %104, %107, !dbg !2224
  %109 = and i32 %19, 177
  %110 = icmp eq i32 %109, 0
  %111 = select i1 %108, i1 true, i1 %110, !dbg !2224
  br i1 %111, label %130, label %112, !dbg !2224

112:                                              ; preds = %101
  br i1 %104, label %115, label %113, !dbg !2226

113:                                              ; preds = %112
  %114 = add nsw i32 %103, -1, !dbg !2229
  store i32 %114, ptr addrspace(271) %102, align 4, !dbg !2231
  br label %115, !dbg !2232

115:                                              ; preds = %113, %112
  br i1 %107, label %118, label %116, !dbg !2233

116:                                              ; preds = %115
  %117 = add nsw i32 %106, -1, !dbg !2235
  store i32 %117, ptr addrspace(271) %105, align 4, !dbg !2237
  br label %118, !dbg !2238

118:                                              ; preds = %116, %115
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 99) #8, !dbg !2239
  br i1 %104, label %123, label %119, !dbg !2240

119:                                              ; preds = %118
  %120 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !2242
  %121 = icmp eq i32 %120, 0, !dbg !2245
  %122 = select i1 %121, i32 117, i32 116
    #dbg_value(i32 %122, !2086, !DIExpression(), !2101)
  tail call void @BtlChar_SetFlag(ptr noundef %8, i32 noundef %122) #8, !dbg !2246
  br label %123, !dbg !2247

123:                                              ; preds = %119, %118
  br i1 %107, label %125, label %124, !dbg !2248

124:                                              ; preds = %123
  tail call void @BtlChar_SetFlag(ptr noundef %8, i32 noundef 119) #8, !dbg !2250
  br label %125, !dbg !2252

125:                                              ; preds = %124, %123
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 3596, !dbg !2253
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !2254
  switch i32 %127, label %160 [
    i32 0, label %128
    i32 1, label %129
  ], !dbg !2255

128:                                              ; preds = %125
  tail call void @BtlChar_SetFlag(ptr noundef %8, i32 noundef 222) #8, !dbg !2256
  br label %160, !dbg !2258

129:                                              ; preds = %125
  tail call void @BtlChar_SetFlag(ptr noundef %8, i32 noundef 223) #8, !dbg !2259
  br label %160, !dbg !2260

130:                                              ; preds = %95, %98, %101
    #dbg_value(ptr %8, !2261, !DIExpression(), !2265)
    #dbg_value(ptr %8, !1691, !DIExpression(), !2268)
  %131 = tail call i32 @BtlAnim_GetId(ptr noundef %8) #8, !dbg !2270
  switch i32 %131, label %153 [
    i32 239, label %132
    i32 240, label %132
    i32 241, label %132
    i32 242, label %132
    i32 243, label %132
    i32 244, label %132
    i32 236, label %132
    i32 245, label %132
  ], !dbg !2271

132:                                              ; preds = %130, %130, %130, %130, %130, %130, %130, %130
    #dbg_value(i32 poison, !2264, !DIExpression(), !2265)
  %133 = tail call i32 @BtlHit_IsFromBehind(ptr noundef %5, ptr noundef %8) #9, !dbg !2272
  %134 = icmp eq i32 %133, 0, !dbg !2273
  %135 = and i32 %21, 1
  %136 = icmp eq i32 %135, 0
  %137 = select i1 %134, i1 %136, i1 false, !dbg !2274
  br i1 %137, label %138, label %153, !dbg !2274

138:                                              ; preds = %132
  %139 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 165) #8, !dbg !2275
  %140 = icmp eq i32 %139, 0, !dbg !2276
  br i1 %140, label %141, label %153, !dbg !2277

141:                                              ; preds = %138
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 111) #8, !dbg !2278
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 297) #8, !dbg !2280
  tail call void @BtlChar_SetFxBit(ptr noundef %8, i32 noundef 32) #8, !dbg !2281
  tail call void @BtlChar_SetFlag(ptr noundef %8, i32 noundef 109) #8, !dbg !2282
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %5, i32 noundef 66) #8, !dbg !2283
  tail call void @BtlChar_SetFlag(ptr noundef %8, i32 noundef 148) #8, !dbg !2284
  %142 = tail call ptr @BtlChar_GetPos(ptr noundef %5) #8, !dbg !2285
  %143 = getelementptr inbounds nuw i8, ptr %142, i64 148, !dbg !2286
  %144 = load float, ptr %143, align 4, !dbg !2286
  %145 = fadd float %144, 0x400921FB40000000, !dbg !2287
  %146 = tail call float @BtlUtil_WrapAngle(float noundef %145) #8, !dbg !2288
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4048, !dbg !2289
  store float %146, ptr addrspace(271) %147, align 4, !dbg !2290
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4052, !dbg !2291
  store float 0.000000e+00, ptr addrspace(271) %148, align 4, !dbg !2292
  %149 = tail call i32 @BtlMember_SpendKi(ptr noundef %8, i32 noundef 20000, i32 noundef 0) #8, !dbg !2293
  %150 = tail call i32 @BtlMember_IsKiEmpty(ptr noundef %8) #8, !dbg !2294
  %151 = icmp eq i32 %150, 0, !dbg !2296
  br i1 %151, label %160, label %152, !dbg !2297

152:                                              ; preds = %141
  tail call void @BtlChar_SetHeldFlag(ptr noundef %8, i32 noundef 190) #8, !dbg !2298
  br label %160, !dbg !2300

153:                                              ; preds = %130, %49, %138, %132
  %154 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 3) #8, !dbg !2301
  %155 = icmp eq i32 %154, 0, !dbg !2302
  br i1 %155, label %156, label %157, !dbg !2303

156:                                              ; preds = %153, %36, %15
    #dbg_label(!2092, !2304)
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 99) #8, !dbg !2305
  br label %160, !dbg !2306

157:                                              ; preds = %153
  %158 = tail call i32 @BtlColl_StartThrow(ptr noundef %5, ptr noundef %8, i32 noundef %20, i32 noundef %21) #8, !dbg !2307
  %159 = icmp eq i32 %158, 0, !dbg !2309
  br i1 %159, label %160, label %164, !dbg !2310

160:                                              ; preds = %157, %129, %125, %128, %156, %48, %141, %88, %81, %12, %3, %94, %152
  %161 = add nuw nsw i32 %4, 1, !dbg !2311
    #dbg_value(i32 %161, !2078, !DIExpression(), !2095)
  %162 = tail call i32 @BtlChar_GetCount() #8, !dbg !2096
  %163 = icmp slt i32 %161, %162, !dbg !2312
  br i1 %163, label %3, label %164, !dbg !2313, !llvm.loop !2314

164:                                              ; preds = %160, %157, %0
  %165 = phi i32 [ 0, %0 ], [ 1, %157 ], [ 0, %160 ]
  ret i32 %165, !dbg !2317
}

; Function Attrs: noimplicitfloat
declare !dbg !2318 dso_local i32 @BtlAct_GetCurrentClass(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2319 dso_local i32 @BtlSuper_GetFlags(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2322 dso_local i32 @Port_StoryAuthoredVictim(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlColl_IsGuarding(ptr noundef %0) local_unnamed_addr #0 !dbg !2262 {
    #dbg_value(ptr %0, !2261, !DIExpression(), !2325)
    #dbg_value(ptr %0, !1691, !DIExpression(), !2326)
  %2 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #8, !dbg !2328
  %3 = add i32 %2, -236, !dbg !2329
  %4 = icmp ult i32 %3, 10, !dbg !2329
  br i1 %4, label %5, label %9, !dbg !2329

5:                                                ; preds = %1
  %6 = zext nneg i32 %3 to i64, !dbg !2329
  %7 = getelementptr inbounds nuw i32, ptr @switch.table.BtlColl_IsGuarding, i64 %6, !dbg !2329
  %8 = load i32, ptr %7, align 4, !dbg !2329
  br label %9, !dbg !2329

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !2326
    #dbg_value(i32 poison, !2264, !DIExpression(), !2325)
  ret i32 %10, !dbg !2330
}

; Function Attrs: noimplicitfloat
declare !dbg !2331 dso_local i32 @BtlColl_StartThrow(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlHit_CheckProximityAll() local_unnamed_addr #0 !dbg !2334 {
    #dbg_value(i32 0, !2338, !DIExpression(), !2348)
  %1 = tail call i32 @BtlChar_GetCount() #8, !dbg !2349
  %2 = icmp sgt i32 %1, 0, !dbg !2350
  br i1 %2, label %3, label %24, !dbg !2351

3:                                                ; preds = %0, %20
  %4 = phi i32 [ %21, %20 ], [ 0, %0 ]
    #dbg_value(i32 %4, !2338, !DIExpression(), !2348)
    #dbg_value(i32 0, !2339, !DIExpression(), !2348)
  %5 = tail call i32 @BtlChar_GetCount() #8, !dbg !2352
  %6 = icmp sgt i32 %5, 0, !dbg !2353
  br i1 %6, label %7, label %20, !dbg !2354

7:                                                ; preds = %3, %16
  %8 = phi i32 [ %17, %16 ], [ 0, %3 ]
    #dbg_value(i32 %8, !2339, !DIExpression(), !2348)
  %9 = icmp eq i32 %4, %8, !dbg !2355
  br i1 %9, label %16, label %10, !dbg !2356

10:                                               ; preds = %7
  %11 = tail call ptr @BtlChar_Get(i32 noundef %4) #8, !dbg !2357
    #dbg_value(ptr addrspace(271) poison, !2340, !DIExpression(), !2358)
  %12 = tail call ptr @BtlChar_Get(i32 noundef %8) #8, !dbg !2359
    #dbg_value(ptr addrspace(271) poison, !2347, !DIExpression(), !2358)
  %13 = tail call i32 @BtlHit_CheckNear(ptr noundef %11, ptr noundef %12) #9, !dbg !2360
  %14 = tail call i32 @BtlHit_CheckGrab(ptr noundef %11, ptr noundef %12) #9, !dbg !2361
  %15 = tail call i32 @BtlHit_CheckTouch(ptr noundef %11, ptr noundef %12) #9, !dbg !2362
  br label %16, !dbg !2363

16:                                               ; preds = %7, %10
  %17 = add nuw nsw i32 %8, 1, !dbg !2364
    #dbg_value(i32 %17, !2339, !DIExpression(), !2348)
  %18 = tail call i32 @BtlChar_GetCount() #8, !dbg !2352
  %19 = icmp slt i32 %17, %18, !dbg !2365
  br i1 %19, label %7, label %20, !dbg !2366, !llvm.loop !2367

20:                                               ; preds = %16, %3
  %21 = add nuw nsw i32 %4, 1, !dbg !2370
    #dbg_value(i32 %21, !2338, !DIExpression(), !2348)
  %22 = tail call i32 @BtlChar_GetCount() #8, !dbg !2349
  %23 = icmp slt i32 %21, %22, !dbg !2371
  br i1 %23, label %3, label %24, !dbg !2372, !llvm.loop !2373

24:                                               ; preds = %20, %0
  ret void, !dbg !2376
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlHit_TestHit(ptr noundef %0) local_unnamed_addr #0 !dbg !2377 {
  %2 = alloca i32, align 4, !DIAssignID !2410
    #dbg_assign(i1 poison, !2382, !DIExpression(), !2410, ptr %2, !DIExpression(), !2411)
    #dbg_value(ptr %0, !2379, !DIExpression(), !2411)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 3888, !dbg !2412
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2413
    #dbg_value(ptr addrspace(271) %4, !2380, !DIExpression(), !2411)
  %5 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !2414
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !2415
    #dbg_value(ptr addrspace(271) %6, !2381, !DIExpression(), !2411)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2416
  %7 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 96) #8, !dbg !2417
  %8 = icmp eq i32 %7, 0, !dbg !2419
  br i1 %8, label %9, label %127, !dbg !2420

9:                                                ; preds = %1
  %10 = tail call i32 @BtlAtk_GetId(ptr noundef %0) #8, !dbg !2421
  %11 = icmp eq i32 %10, -1, !dbg !2423
  br i1 %11, label %127, label %12, !dbg !2424

12:                                               ; preds = %9
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 5728, !dbg !2425
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !2425
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 98336, !dbg !2426
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !2426
  %17 = and i32 %16, 251658240, !dbg !2427
  %18 = icmp eq i32 %17, 0, !dbg !2428
  br i1 %18, label %19, label %22, !dbg !2429

19:                                               ; preds = %12
  %20 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 101) #8, !dbg !2430
  %21 = icmp eq i32 %20, 0, !dbg !2431
  br i1 %21, label %120, label %22, !dbg !2432

22:                                               ; preds = %19, %12
    #dbg_value(i32 0, !2383, !DIExpression(), !2433)
  %23 = tail call i32 @BtlOpp_GetPlayer(ptr noundef %0) #8, !dbg !2434
    #dbg_value(i32 %23, !2386, !DIExpression(), !2433)
  %24 = tail call ptr @BtlChar_Get(i32 noundef %23) #8, !dbg !2435
  %25 = addrspacecast ptr %24 to ptr addrspace(271), !dbg !2436
    #dbg_value(ptr addrspace(271) %25, !2387, !DIExpression(), !2433)
    #dbg_value(i32 0, !2388, !DIExpression(), !2433)
  %26 = tail call i32 @BtlChar_GetCount() #8, !dbg !2437
  %27 = icmp sgt i32 %26, 2, !dbg !2438
  br i1 %27, label %28, label %77, !dbg !2439

28:                                               ; preds = %22
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2440
  %30 = load i32, ptr %29, align 4, !dbg !2440
    #dbg_value(i32 %30, !2441, !DIExpression(), !2445)
  %31 = icmp ugt i32 %30, 31, !dbg !2447
  br i1 %31, label %36, label %32, !dbg !2448

32:                                               ; preds = %28
  %33 = zext nneg i32 %30 to i64, !dbg !2449
  %34 = getelementptr inbounds nuw i32, ptr @gPortBodyTouch, i64 %33, !dbg !2449
  %35 = load i32, ptr %34, align 4, !dbg !2449
  br label %36, !dbg !2450

36:                                               ; preds = %28, %32
  %37 = phi i32 [ %35, %32 ], [ 0, %28 ], !dbg !2451
    #dbg_value(i32 %37, !2392, !DIExpression(), !2452)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 12, !dbg !2453
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !2453
    #dbg_value(i32 %39, !2454, !DIExpression(), !2459)
    #dbg_value(i32 %39, !2441, !DIExpression(), !2461)
  %40 = icmp ugt i32 %39, 31, !dbg !2463
  %41 = shl nuw i32 1, %39, !dbg !2464
  %42 = select i1 %40, i32 0, i32 %41, !dbg !2464
  %43 = and i32 %42, %37, !dbg !2465
  %44 = icmp eq i32 %43, 0, !dbg !2466
    #dbg_value(i1 %44, !2393, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2452)
  br i1 %44, label %45, label %72, !dbg !2467

45:                                               ; preds = %36
    #dbg_value(i32 %23, !2386, !DIExpression(), !2433)
    #dbg_value(ptr addrspace(271) %25, !2387, !DIExpression(), !2433)
    #dbg_value(i32 0, !2388, !DIExpression(), !2433)
    #dbg_value(i32 0, !2393, !DIExpression(), !2452)
    #dbg_value(i32 0, !2389, !DIExpression(), !2452)
  %46 = tail call i32 @BtlChar_GetCount() #8, !dbg !2468
  %47 = icmp sgt i32 %46, 0, !dbg !2469
  br i1 %47, label %48, label %69, !dbg !2470

48:                                               ; preds = %45, %65
  %49 = phi i32 [ %66, %65 ], [ 0, %45 ]
    #dbg_value(i32 %49, !2389, !DIExpression(), !2452)
  %50 = tail call ptr @BtlChar_Get(i32 noundef %49) #8, !dbg !2471
  %51 = addrspacecast ptr %50 to ptr addrspace(271), !dbg !2472
    #dbg_value(ptr addrspace(271) %51, !2394, !DIExpression(), !2473)
  %52 = icmp eq i32 %49, %23, !dbg !2474
  br i1 %52, label %65, label %53, !dbg !2476

53:                                               ; preds = %48
  %54 = load i32, ptr %0, align 4, !dbg !2477
  %55 = tail call i32 @Port_IsEnemy(i32 noundef %54, i32 noundef %49) #8, !dbg !2478
  %56 = icmp eq i32 %55, 0, !dbg !2479
  br i1 %56, label %65, label %57, !dbg !2480

57:                                               ; preds = %53
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 12, !dbg !2481
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !2481
    #dbg_value(i32 %59, !2454, !DIExpression(), !2482)
    #dbg_value(i32 %59, !2441, !DIExpression(), !2484)
  %60 = icmp ugt i32 %59, 31, !dbg !2486
  %61 = shl nuw i32 1, %59, !dbg !2487
  %62 = select i1 %60, i32 0, i32 %61, !dbg !2487
  %63 = and i32 %62, %37, !dbg !2488
  %64 = icmp eq i32 %63, 0, !dbg !2489
  br i1 %64, label %65, label %72, !dbg !2490

65:                                               ; preds = %48, %53, %57
    #dbg_value(i32 %23, !2386, !DIExpression(), !2433)
    #dbg_value(ptr addrspace(271) %25, !2387, !DIExpression(), !2433)
    #dbg_value(i32 0, !2388, !DIExpression(), !2433)
    #dbg_value(i32 0, !2393, !DIExpression(), !2452)
  %66 = add nuw nsw i32 %49, 1, !dbg !2491
    #dbg_value(i32 %66, !2389, !DIExpression(), !2452)
  %67 = tail call i32 @BtlChar_GetCount() #8, !dbg !2468
  %68 = icmp slt i32 %66, %67, !dbg !2492
  br i1 %68, label %48, label %69, !dbg !2493, !llvm.loop !2494

69:                                               ; preds = %65, %45
    #dbg_value(i32 %23, !2386, !DIExpression(), !2433)
    #dbg_value(ptr addrspace(271) %25, !2387, !DIExpression(), !2433)
    #dbg_value(i32 0, !2388, !DIExpression(), !2433)
    #dbg_value(i32 0, !2393, !DIExpression(), !2452)
  %70 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 101) #8, !dbg !2497
  %71 = icmp eq i32 %70, 0, !dbg !2499
  br i1 %71, label %77, label %72, !dbg !2500

72:                                               ; preds = %57, %36, %69
  %73 = phi i32 [ %23, %36 ], [ %23, %69 ], [ %49, %57 ]
  %74 = phi ptr [ %24, %36 ], [ %24, %69 ], [ %50, %57 ]
  %75 = phi i32 [ 0, %36 ], [ 0, %69 ], [ 1, %57 ]
  %76 = load i32, ptr %0, align 4, !dbg !2501
  tail call void @Port_TargetHit(i32 noundef %76, i32 noundef %73) #8, !dbg !2503
  br label %77

77:                                               ; preds = %72, %69, %22
  %78 = phi i32 [ 0, %22 ], [ %75, %72 ], [ -1, %69 ], !dbg !2504
  %79 = phi ptr [ %24, %22 ], [ %74, %72 ], [ %24, %69 ], !dbg !2505
  %80 = phi i32 [ %23, %22 ], [ %73, %72 ], [ %23, %69 ], !dbg !2506
    #dbg_value(i32 %80, !2386, !DIExpression(), !2433)
    #dbg_value(ptr addrspace(271) poison, !2387, !DIExpression(), !2433)
    #dbg_value(i32 %78, !2388, !DIExpression(), !2433)
  %81 = tail call float @BtlOpp_GetYawFromFacing(ptr noundef %0) #8, !dbg !2507
    #dbg_value(i1 poison, !2383, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !2433)
  %82 = tail call i32 @BtlAtk_GetFlags(ptr noundef %0) #8, !dbg !2509
  %83 = icmp eq i32 %78, 0, !dbg !2511
  br i1 %83, label %84, label %90, !dbg !2513

84:                                               ; preds = %77
  %85 = and i32 %82, 8, !dbg !2514
  %86 = icmp eq i32 %85, 0, !dbg !2515
  %87 = tail call float @llvm.fabs.f32(float %81), !dbg !2516
  %88 = fcmp uge float %87, 0x3FF921FB40000000, !dbg !2515
  %89 = select i1 %86, i1 %88, i1 false, !dbg !2515
  br i1 %89, label %120, label %92, !dbg !2517

90:                                               ; preds = %77
  %91 = icmp slt i32 %78, 1, !dbg !2515
  br i1 %91, label %120, label %92, !dbg !2518

92:                                               ; preds = %84, %90
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 96) #8, !dbg !2519
  %93 = tail call i32 @BtlHit_IsVoid(ptr noundef %0, ptr noundef %79) #9, !dbg !2520
  %94 = icmp eq i32 %93, 0, !dbg !2521
  br i1 %94, label %95, label %104, !dbg !2522

95:                                               ; preds = %92
  %96 = tail call i32 @BtlHit_CheckDodge(ptr noundef %0, ptr noundef %79) #9, !dbg !2523
  %97 = icmp eq i32 %96, 0, !dbg !2524
  br i1 %97, label %98, label %104, !dbg !2525

98:                                               ; preds = %95
  %99 = tail call i32 @BtlHit_CheckArmor(ptr noundef %0, ptr noundef %79) #9, !dbg !2526
  %100 = icmp eq i32 %99, 0, !dbg !2527
  br i1 %100, label %101, label %104, !dbg !2528

101:                                              ; preds = %98
  %102 = tail call i32 @BtlHit_CheckRepel(ptr noundef %0, ptr noundef %79) #9, !dbg !2529
  %103 = icmp eq i32 %102, 0, !dbg !2530
  br i1 %103, label %105, label %104, !dbg !2531

104:                                              ; preds = %101, %98, %95, %92
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 92) #8, !dbg !2532
  br label %120, !dbg !2534

105:                                              ; preds = %101
  %106 = call i32 @BtlHit_CheckGuard(ptr noundef %0, ptr noundef %79, ptr noundef nonnull %2) #9, !dbg !2535
  %107 = icmp eq i32 %106, 0, !dbg !2536
  br i1 %107, label %115, label %108, !dbg !2537

108:                                              ; preds = %105
  %109 = load i32, ptr %2, align 4, !dbg !2538
  %110 = icmp eq i32 %109, 0, !dbg !2539
  br i1 %110, label %120, label %111, !dbg !2540

111:                                              ; preds = %108
  %112 = load i32, ptr %0, align 4, !dbg !2541
    #dbg_value(i32 %112, !2399, !DIExpression(), !2542)
  %113 = tail call i32 @BtlAtk_GetGuardDamage(ptr noundef nonnull %0) #8, !dbg !2543
    #dbg_value(i32 %113, !2408, !DIExpression(), !2542)
    #dbg_value(ptr addrspace(271) poison, !2409, !DIExpression(), !2542)
  %114 = tail call i32 @Port_CombatDamageFrom(ptr noundef %79, i32 noundef %113, i32 noundef 12, i32 noundef %112) #8, !dbg !2544
  br label %120, !dbg !2545

115:                                              ; preds = %105
  %116 = tail call i32 @BtlHit_CheckThrowBreak(ptr noundef %0, ptr noundef %79) #9, !dbg !2546
  %117 = icmp eq i32 %116, 0, !dbg !2548
  br i1 %117, label %118, label %120, !dbg !2549

118:                                              ; preds = %115
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2550
  store i32 %80, ptr addrspace(271) %119, align 4, !dbg !2552
  br label %120, !dbg !2553

120:                                              ; preds = %84, %90, %111, %108, %118, %115, %104, %19
  %121 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 101) #8, !dbg !2554
  %122 = icmp eq i32 %121, 0, !dbg !2556
  br i1 %122, label %127, label %123, !dbg !2557

123:                                              ; preds = %120
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 3912, !dbg !2558
  %125 = load i32, ptr %124, align 4, !dbg !2560
  %126 = add nsw i32 %125, 1, !dbg !2561
  store i32 %126, ptr %124, align 4, !dbg !2562
  br label %127, !dbg !2563

127:                                              ; preds = %120, %123, %9, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2564
  ret void, !dbg !2565
}

; Function Attrs: noimplicitfloat
declare !dbg !2566 dso_local void @Port_TargetHit(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2569 dso_local float @BtlOpp_GetYawFromFacing(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2570 dso_local i32 @BtlAtk_GetGuardDamage(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2571 dso_local i32 @Port_CombatDamageFrom(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlHit_ResolveTrades() local_unnamed_addr #0 !dbg !2575 {
    #dbg_value(i32 0, !2577, !DIExpression(), !2597)
  %1 = tail call i32 @BtlChar_GetCount() #8, !dbg !2598
  %2 = icmp sgt i32 %1, 0, !dbg !2599
  br i1 %2, label %6, label %114, !dbg !2600

3:                                                ; preds = %110, %6
    #dbg_value(i32 %8, !2577, !DIExpression(), !2597)
  %4 = tail call i32 @BtlChar_GetCount() #8, !dbg !2598
  %5 = icmp slt i32 %8, %4, !dbg !2601
  br i1 %5, label %6, label %114, !dbg !2602

6:                                                ; preds = %0, %3
  %7 = phi i32 [ %8, %3 ], [ 0, %0 ]
    #dbg_value(i32 %7, !2577, !DIExpression(), !2597)
  %8 = add nuw nsw i32 %7, 1, !dbg !2603
    #dbg_value(i32 %8, !2578, !DIExpression(), !2597)
  %9 = tail call i32 @BtlChar_GetCount() #8, !dbg !2604
  %10 = icmp slt i32 %8, %9, !dbg !2605
  br i1 %10, label %11, label %3, !dbg !2606

11:                                               ; preds = %6, %110
  %12 = phi i32 [ %111, %110 ], [ %8, %6 ]
    #dbg_value(i32 %12, !2578, !DIExpression(), !2597)
  %13 = tail call ptr @BtlChar_Get(i32 noundef %7) #8, !dbg !2607
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !2608
    #dbg_value(ptr addrspace(271) %14, !2579, !DIExpression(), !2609)
  %15 = tail call ptr @BtlChar_Get(i32 noundef %12) #8, !dbg !2610
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !2611
    #dbg_value(ptr addrspace(271) %16, !2584, !DIExpression(), !2609)
    #dbg_value(ptr addrspace(271) %14, !2585, !DIExpression(DW_OP_plus_uconst, 3888, DW_OP_stack_value), !2609)
    #dbg_value(ptr addrspace(271) %16, !2586, !DIExpression(DW_OP_plus_uconst, 3888, DW_OP_stack_value), !2609)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 3904, !dbg !2612
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !2612
  %19 = load i32, ptr addrspace(271) %16, align 4, !dbg !2613
  %20 = icmp eq i32 %18, %19, !dbg !2614
  br i1 %20, label %21, label %110, !dbg !2615

21:                                               ; preds = %11
    #dbg_value(ptr addrspace(271) %16, !2586, !DIExpression(DW_OP_plus_uconst, 3888, DW_OP_stack_value), !2609)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 3904, !dbg !2616
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !2616
  %24 = load i32, ptr addrspace(271) %14, align 4, !dbg !2617
  %25 = icmp eq i32 %23, %24, !dbg !2618
  br i1 %25, label %26, label %110, !dbg !2619

26:                                               ; preds = %21
    #dbg_value(ptr %13, !2620, !DIExpression(), !2626)
    #dbg_value(ptr %15, !2623, !DIExpression(), !2626)
  %27 = tail call i32 @BtlAct_GetCurrent(ptr noundef %13) #8, !dbg !2628
    #dbg_value(i32 %27, !2624, !DIExpression(), !2626)
  %28 = tail call i32 @BtlAct_GetCurrent(ptr noundef %15) #8, !dbg !2629
    #dbg_value(i32 %28, !2625, !DIExpression(), !2626)
  %29 = tail call i32 @Port_NetActive() #8, !dbg !2630
  %30 = icmp eq i32 %29, 0, !dbg !2632
  br i1 %30, label %31, label %102, !dbg !2633

31:                                               ; preds = %26
  %32 = tail call i32 @BattleReplay_IsActive() #8, !dbg !2634
  %33 = icmp eq i32 %32, 0, !dbg !2635
  br i1 %33, label %34, label %102, !dbg !2636

34:                                               ; preds = %31
  %35 = tail call i32 @Battle_GetMode() #8, !dbg !2637
  %36 = icmp eq i32 %35, 1, !dbg !2638
  br i1 %36, label %102, label %37, !dbg !2639

37:                                               ; preds = %34
  %38 = tail call i32 @BtlSeq_GetState() #8, !dbg !2640
  %39 = icmp eq i32 %38, 3, !dbg !2641
  br i1 %39, label %40, label %102, !dbg !2642

40:                                               ; preds = %37
  %41 = tail call i32 @Port_ClashBusy() #8, !dbg !2643
  %42 = icmp eq i32 %41, 0, !dbg !2644
  br i1 %42, label %43, label %102, !dbg !2645

43:                                               ; preds = %40
  %44 = load i32, ptr %13, align 4, !dbg !2646
  %45 = load i32, ptr %15, align 4, !dbg !2647
  %46 = tail call i32 @Port_IsEnemy(i32 noundef %44, i32 noundef %45) #8, !dbg !2648
  %47 = icmp eq i32 %46, 0, !dbg !2649
  br i1 %47, label %102, label %48, !dbg !2650

48:                                               ; preds = %43
  %49 = add i32 %27, -77, !dbg !2651
  %50 = icmp ult i32 %49, -6, !dbg !2651
  %51 = add i32 %28, -77, !dbg !2651
  %52 = icmp ult i32 %51, -6, !dbg !2651
  %53 = select i1 %50, i1 true, i1 %52, !dbg !2651
  br i1 %53, label %102, label %54, !dbg !2651

54:                                               ; preds = %48
  %55 = getelementptr inbounds nuw i8, ptr %13, i64 3448, !dbg !2653
  %56 = load float, ptr %55, align 4, !dbg !2653
  %57 = fcmp ogt float %56, 0.000000e+00, !dbg !2654
  br i1 %57, label %58, label %102, !dbg !2655

58:                                               ; preds = %54
  %59 = getelementptr inbounds nuw i8, ptr %15, i64 3448, !dbg !2656
  %60 = load float, ptr %59, align 4, !dbg !2656
  %61 = fcmp ogt float %60, 0.000000e+00, !dbg !2657
  br i1 %61, label %62, label %102, !dbg !2658

62:                                               ; preds = %58
  %63 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %13) #8, !dbg !2659
  %64 = load i32, ptr %63, align 4, !dbg !2661
  %65 = icmp slt i32 %64, 1, !dbg !2662
  br i1 %65, label %102, label %66, !dbg !2663

66:                                               ; preds = %62
  %67 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef nonnull %15) #8, !dbg !2664
  %68 = load i32, ptr %67, align 4, !dbg !2665
  %69 = icmp slt i32 %68, 1, !dbg !2666
  br i1 %69, label %102, label %70, !dbg !2667

70:                                               ; preds = %66
  %71 = tail call i32 @Port_VanishPathsReady() #8, !dbg !2668
  %72 = icmp eq i32 %71, 0, !dbg !2669
  br i1 %72, label %102, label %73, !dbg !2670

73:                                               ; preds = %70
  %74 = load i32, ptr %13, align 4, !dbg !2671
  %75 = load i32, ptr %15, align 4, !dbg !2672
  %76 = tail call i32 @Port_ClashPair(i32 noundef %74, i32 noundef %75) #8, !dbg !2673
  %77 = icmp eq i32 %76, 0, !dbg !2674
  br i1 %77, label %102, label %78, !dbg !2675

78:                                               ; preds = %73
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %13, i32 noundef 98) #8, !dbg !2676
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %15, i32 noundef 98) #8, !dbg !2677
  %79 = getelementptr inbounds nuw i8, ptr %15, i64 4900, !dbg !2678
  store i32 2, ptr %79, align 4, !dbg !2679
  %80 = getelementptr inbounds nuw i8, ptr %13, i64 4900, !dbg !2680
  store i32 2, ptr %80, align 4, !dbg !2681
  %81 = getelementptr inbounds nuw i8, ptr %15, i64 4904, !dbg !2682
  store i32 0, ptr %81, align 4, !dbg !2683
  %82 = getelementptr inbounds nuw i8, ptr %13, i64 4904, !dbg !2684
  store i32 0, ptr %82, align 4, !dbg !2685
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %13, i32 noundef 44) #8, !dbg !2686
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %15, i32 noundef 44) #8, !dbg !2687
  store i32 -1, ptr addrspace(271) %22, align 4, !dbg !2688
  store i32 -1, ptr addrspace(271) %17, align 4, !dbg !2689
    #dbg_value(i32 0, !2587, !DIExpression(), !2690)
  %83 = tail call i32 @BtlChar_GetCount() #8, !dbg !2691
  %84 = icmp sgt i32 %83, 0, !dbg !2692
  br i1 %84, label %85, label %114, !dbg !2693

85:                                               ; preds = %78, %98
  %86 = phi i32 [ %99, %98 ], [ 0, %78 ]
    #dbg_value(i32 %86, !2587, !DIExpression(), !2690)
  %87 = tail call ptr @BtlChar_Get(i32 noundef %86) #8, !dbg !2694
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 3888, !dbg !2695
  %89 = addrspacecast ptr %88 to ptr addrspace(271), !dbg !2696
    #dbg_value(ptr addrspace(271) %89, !2592, !DIExpression(), !2697)
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %89, i32 16, !dbg !2698
  %91 = load i32, ptr addrspace(271) %90, align 4, !dbg !2698
  %92 = load i32, ptr addrspace(271) %14, align 4, !dbg !2700
  %93 = icmp eq i32 %91, %92, !dbg !2701
  br i1 %93, label %97, label %94, !dbg !2702

94:                                               ; preds = %85
  %95 = load i32, ptr addrspace(271) %16, align 4, !dbg !2703
  %96 = icmp eq i32 %91, %95, !dbg !2704
  br i1 %96, label %97, label %98, !dbg !2705

97:                                               ; preds = %94, %85
  store i32 -1, ptr addrspace(271) %90, align 4, !dbg !2706
  br label %98, !dbg !2707

98:                                               ; preds = %97, %94
  %99 = add nuw nsw i32 %86, 1, !dbg !2708
    #dbg_value(i32 %99, !2587, !DIExpression(), !2690)
  %100 = tail call i32 @BtlChar_GetCount() #8, !dbg !2691
  %101 = icmp slt i32 %99, %100, !dbg !2709
  br i1 %101, label %85, label %114, !dbg !2710, !llvm.loop !2711

102:                                              ; preds = %26, %48, %43, %40, %37, %34, %31, %58, %54, %73, %70, %66, %62
  %103 = tail call i32 @BtlAtk_GetPriority(ptr noundef %13) #8, !dbg !2714
    #dbg_value(i32 %103, !2595, !DIExpression(), !2715)
  %104 = tail call i32 @BtlAtk_GetPriority(ptr noundef %15) #8, !dbg !2716
    #dbg_value(i32 %104, !2596, !DIExpression(), !2715)
  %105 = icmp sgt i32 %103, %104, !dbg !2717
  br i1 %105, label %106, label %107, !dbg !2719

106:                                              ; preds = %102
  store i32 -1, ptr addrspace(271) %22, align 4, !dbg !2720
  br label %110, !dbg !2722

107:                                              ; preds = %102
  %108 = icmp slt i32 %103, %104, !dbg !2723
  store i32 -1, ptr addrspace(271) %17, align 4, !dbg !2725
  br i1 %108, label %110, label %109, !dbg !2726

109:                                              ; preds = %107
  store i32 -1, ptr addrspace(271) %22, align 4, !dbg !2727
  tail call void @BtlChar_SetFxBit(ptr noundef %13, i32 noundef 34) #8, !dbg !2729
  tail call void @BtlChar_SetFxBit(ptr noundef %15, i32 noundef 34) #8, !dbg !2730
  tail call void @ChrCam_AddShake(ptr noundef %13, float noundef 2.000000e+00, float noundef 0x3FD3333320000000) #8, !dbg !2731
  tail call void @ChrCam_AddShake(ptr noundef %15, float noundef 2.000000e+00, float noundef 0x3FD3333320000000) #8, !dbg !2732
  tail call void @BtlChar_Vibrate(ptr noundef %13, float noundef 1.000000e+00, float noundef 0x3FB9999980000000) #8, !dbg !2733
  tail call void @BtlChar_Vibrate(ptr noundef %15, float noundef 1.000000e+00, float noundef 0x3FB9999980000000) #8, !dbg !2734
  tail call void @BtlChar_SetHeldFlag(ptr noundef %13, i32 noundef 93) #8, !dbg !2735
  tail call void @BtlChar_SetHeldFlag(ptr noundef %15, i32 noundef 93) #8, !dbg !2736
  br label %110

110:                                              ; preds = %107, %106, %109, %21, %11
  %111 = add nuw nsw i32 %12, 1, !dbg !2737
    #dbg_value(i32 %111, !2578, !DIExpression(), !2597)
  %112 = tail call i32 @BtlChar_GetCount() #8, !dbg !2604
  %113 = icmp slt i32 %111, %112, !dbg !2738
  br i1 %113, label %11, label %3, !dbg !2739, !llvm.loop !2740

114:                                              ; preds = %3, %98, %0, %78
  ret void, !dbg !2743
}

; Function Attrs: noimplicitfloat
declare !dbg !2744 dso_local i32 @BtlAtk_GetPriority(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlHit_ApplyHit(ptr noundef %0) local_unnamed_addr #0 !dbg !2745 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2821
    #dbg_assign(i1 poison, !2822, !DIExpression(), !2821, ptr %2, !DIExpression(), !2846)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2848
    #dbg_assign(i1 poison, !2838, !DIExpression(), !2848, ptr %3, !DIExpression(), !2846)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !2849
    #dbg_assign(i1 poison, !2839, !DIExpression(), !2849, ptr %4, !DIExpression(), !2846)
  %5 = alloca i32, align 4, !DIAssignID !2850
    #dbg_assign(i1 poison, !2842, !DIExpression(), !2850, ptr %5, !DIExpression(), !2851)
  %6 = alloca i32, align 4, !DIAssignID !2852
    #dbg_assign(i1 poison, !2844, !DIExpression(), !2852, ptr %6, !DIExpression(), !2851)
  %7 = alloca i32, align 4, !DIAssignID !2853
    #dbg_value(ptr %0, !2747, !DIExpression(), !2854)
    #dbg_value(i32 0, !2748, !DIExpression(), !2854)
    #dbg_value(i32 0, !2749, !DIExpression(), !2854)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 3904, !dbg !2855
  %9 = load i32, ptr %8, align 4, !dbg !2855
  %10 = icmp slt i32 %9, 0, !dbg !2857
  br i1 %10, label %907, label %11, !dbg !2858

11:                                               ; preds = %1
  %12 = tail call ptr @BtlChar_Get(i32 noundef %9) #8, !dbg !2859
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !2860
    #dbg_value(ptr addrspace(271) %13, !2750, !DIExpression(), !2854)
  %14 = tail call ptr @BtlChar_GetObj(ptr noundef %12) #8, !dbg !2861
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !2862
    #dbg_value(ptr addrspace(271) %15, !2751, !DIExpression(), !2854)
  %16 = tail call i32 @BtlAtk_GetId(ptr noundef nonnull %0) #8, !dbg !2863
    #dbg_value(i32 %16, !2752, !DIExpression(), !2854)
  %17 = tail call i32 @BtlAtk_GetFlags(ptr noundef nonnull %0) #8, !dbg !2864
    #dbg_value(i32 %17, !2753, !DIExpression(), !2854)
  %18 = tail call i32 @BtlAnim_GetId(ptr noundef %12) #8, !dbg !2865
    #dbg_value(i32 %18, !2754, !DIExpression(), !2854)
  %19 = tail call i32 @BtlAnim_GetFlags(i32 noundef %18) #8, !dbg !2866
    #dbg_value(i32 %19, !2755, !DIExpression(), !2854)
  %20 = and i32 %17, 268435456, !dbg !2867
  %21 = icmp eq i32 %20, 0, !dbg !2869
  br i1 %21, label %24, label %22, !dbg !2870

22:                                               ; preds = %11
  %23 = tail call float @BtlOpp_GetYaw(ptr noundef nonnull %0) #8, !dbg !2871
    #dbg_value(float %23, !2756, !DIExpression(), !2854)
  br label %28, !dbg !2873

24:                                               ; preds = %11
  %25 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #8, !dbg !2874
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 148, !dbg !2876
  %27 = load float, ptr %26, align 4, !dbg !2877
    #dbg_value(float %27, !2756, !DIExpression(), !2854)
  br label %28

28:                                               ; preds = %24, %22
  %29 = phi float [ %23, %22 ], [ %27, %24 ], !dbg !2878
    #dbg_value(float %29, !2756, !DIExpression(), !2854)
    #dbg_value(ptr %0, !277, !DIExpression(), !2879)
    #dbg_value(ptr %12, !278, !DIExpression(), !2879)
  %30 = tail call ptr @BtlChar_GetPos(ptr noundef %12) #8, !dbg !2881
  %31 = addrspacecast ptr %30 to ptr addrspace(271), !dbg !2882
    #dbg_value(ptr addrspace(271) %31, !279, !DIExpression(), !2879)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 20, !dbg !2883
  %33 = load float, ptr addrspace(271) %32, align 4, !dbg !2883
  %34 = tail call ptr @BtlChar_GetPos(ptr noundef %12) #8, !dbg !2884
  %35 = getelementptr inbounds nuw i8, ptr %34, i64 100, !dbg !2885
  %36 = load float, ptr %35, align 4, !dbg !2885
  %37 = fadd float %33, %36, !dbg !2886
  %38 = tail call float @BtlUtil_WrapAngle(float noundef %37) #8, !dbg !2887
    #dbg_value(float %38, !281, !DIExpression(), !2879)
  %39 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #8, !dbg !2888
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 148, !dbg !2889
  %41 = load float, ptr %40, align 4, !dbg !2889
  %42 = fsub float %38, %41, !dbg !2890
  %43 = tail call float @BtlUtil_WrapAngle(float noundef %42) #8, !dbg !2891
    #dbg_value(float %43, !281, !DIExpression(), !2879)
  %44 = tail call float @llvm.fabs.f32(float %43), !dbg !2892
  %45 = fcmp olt float %44, 0x3FF921FB40000000, !dbg !2893
  %46 = zext i1 %45 to i32, !dbg !2879
    #dbg_value(i32 %46, !2757, !DIExpression(), !2854)
  %47 = and i32 %19, 4096, !dbg !2894
  %48 = icmp eq i32 %47, 0, !dbg !2895
  br i1 %48, label %51, label %49, !dbg !2896

49:                                               ; preds = %28
  %50 = tail call i32 @BtlAtk_GetReactionD(ptr noundef nonnull %0) #8, !dbg !2897
    #dbg_value(i32 %50, !2758, !DIExpression(), !2854)
  br label %153, !dbg !2899

51:                                               ; preds = %28
  %52 = and i32 %19, 8192, !dbg !2900
  %53 = icmp eq i32 %52, 0, !dbg !2901
  br i1 %53, label %56, label %54, !dbg !2902

54:                                               ; preds = %51
  %55 = tail call i32 @BtlAtk_GetReactionE(ptr noundef nonnull %0) #8, !dbg !2903
    #dbg_value(i32 %55, !2758, !DIExpression(), !2854)
  br label %153, !dbg !2905

56:                                               ; preds = %51
  %57 = and i32 %19, 16384, !dbg !2906
  %58 = icmp eq i32 %57, 0, !dbg !2907
  br i1 %58, label %59, label %62, !dbg !2908

59:                                               ; preds = %56
  %60 = tail call i32 @BtlAct_GetCurrent(ptr noundef %12) #8, !dbg !2909
  %61 = icmp eq i32 %60, 223, !dbg !2910
  br i1 %61, label %62, label %64, !dbg !2911

62:                                               ; preds = %59, %56
  %63 = tail call i32 @BtlAtk_GetReactionC(ptr noundef nonnull %0) #8, !dbg !2912
    #dbg_value(i32 %63, !2758, !DIExpression(), !2854)
  br label %153, !dbg !2914

64:                                               ; preds = %59
  %65 = and i32 %18, -2, !dbg !2915
  %66 = icmp ne i32 %65, 174, !dbg !2915
  %67 = and i32 %19, 512
  %68 = icmp eq i32 %67, 0
  %69 = select i1 %66, i1 %68, i1 false, !dbg !2916
  br i1 %69, label %72, label %70, !dbg !2916

70:                                               ; preds = %64
  %71 = tail call i32 @BtlAtk_GetReactionG(ptr noundef nonnull %0) #8, !dbg !2917
    #dbg_value(i32 %71, !2758, !DIExpression(), !2854)
  br label %153, !dbg !2919

72:                                               ; preds = %64
    #dbg_value(i32 0, !2763, !DIExpression(), !2920)
  %73 = tail call i32 @BtlParam_GetFlags(ptr noundef %12) #8, !dbg !2921
  %74 = lshr i32 %73, 2, !dbg !2923
  %75 = and i32 %74, 1, !dbg !2923
    #dbg_value(i32 %75, !2763, !DIExpression(), !2920)
  %76 = tail call i32 @BtlParam_GetFlags(ptr noundef %12) #8, !dbg !2924
  %77 = shl i32 %76, 28, !dbg !2926
  %78 = ashr i32 %77, 31, !dbg !2926
  %79 = add nsw i32 %78, %75, !dbg !2926
    #dbg_value(i32 %79, !2763, !DIExpression(), !2920)
  %80 = tail call i32 @BtlParam_GetFlags(ptr noundef nonnull %0) #8, !dbg !2927
  %81 = shl i32 %80, 29, !dbg !2929
  %82 = ashr i32 %81, 31, !dbg !2929
  %83 = add nsw i32 %79, %82, !dbg !2929
    #dbg_value(i32 %83, !2763, !DIExpression(), !2920)
  %84 = tail call i32 @BtlParam_GetFlags(ptr noundef nonnull %0) #8, !dbg !2930
  %85 = lshr i32 %84, 3, !dbg !2932
  %86 = and i32 %85, 1, !dbg !2932
  %87 = add nsw i32 %83, %86, !dbg !2932
    #dbg_value(i32 %87, !2763, !DIExpression(), !2920)
  %88 = tail call i32 @BtlAct_TestPoweredSkill(ptr noundef %12, i32 noundef 64) #8, !dbg !2933
  %89 = icmp ne i32 %88, 0, !dbg !2935
  %90 = zext i1 %89 to i32, !dbg !2936
  %91 = add nsw i32 %87, %90, !dbg !2936
    #dbg_value(i32 %91, !2763, !DIExpression(), !2920)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 3604, !dbg !2937
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !2937
  %94 = icmp sgt i32 %93, 0, !dbg !2939
  %95 = zext i1 %94 to i32, !dbg !2940
  %96 = add nsw i32 %91, %95, !dbg !2940
    #dbg_value(i32 %96, !2763, !DIExpression(), !2920)
  %97 = tail call i32 @BtlMember_HasAbility(ptr noundef %12, i32 noundef 70) #8, !dbg !2941
  %98 = icmp ne i32 %97, 0, !dbg !2943
  %99 = zext i1 %98 to i32, !dbg !2944
  %100 = add nsw i32 %96, %99, !dbg !2944
    #dbg_value(i32 %100, !2763, !DIExpression(), !2920)
  %101 = tail call i32 @BtlAct_TestPoweredSkill(ptr noundef nonnull %0, i32 noundef 256) #8, !dbg !2945
  %102 = icmp ne i32 %101, 0, !dbg !2947
  %103 = sext i1 %102 to i32, !dbg !2948
  %104 = add nsw i32 %100, %103, !dbg !2948
    #dbg_value(i32 %104, !2763, !DIExpression(), !2920)
  %105 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 71) #8, !dbg !2949
  %106 = icmp eq i32 %105, 0, !dbg !2951
  br i1 %106, label %109, label %107, !dbg !2952

107:                                              ; preds = %72
  %108 = add nsw i32 %104, -1, !dbg !2953
    #dbg_value(i32 %108, !2763, !DIExpression(), !2920)
  br label %117, !dbg !2955

109:                                              ; preds = %72
  %110 = tail call i32 @BtlMember_HasAbility(ptr noundef nonnull %0, i32 noundef 112) #8, !dbg !2956
  %111 = icmp eq i32 %110, 0, !dbg !2958
  br i1 %111, label %117, label %112, !dbg !2959

112:                                              ; preds = %109
  %113 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 6) #8, !dbg !2960
  %114 = icmp ne i32 %113, 0, !dbg !2963
  %115 = sext i1 %114 to i32, !dbg !2964
  %116 = add nsw i32 %104, %115, !dbg !2964
  br label %117, !dbg !2964

117:                                              ; preds = %112, %109, %107
  %118 = phi i32 [ %108, %107 ], [ %104, %109 ], [ %116, %112 ], !dbg !2920
    #dbg_value(i32 %118, !2763, !DIExpression(), !2920)
  %119 = tail call i32 @BtlAtk_GetUnk2C(ptr noundef nonnull %0) #8, !dbg !2965
    #dbg_value(!DIArgList(i32 %118, i32 %119), !2763, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_arg, 1, DW_OP_minus, DW_OP_stack_value), !2920)
  %120 = icmp sle i32 %118, %119, !dbg !2966
  %121 = and i32 %17, 4
  %122 = icmp eq i32 %121, 0
  %123 = select i1 %120, i1 true, i1 %122, !dbg !2968
  br i1 %123, label %128, label %124, !dbg !2968

124:                                              ; preds = %117
    #dbg_value(i32 2, !2758, !DIExpression(), !2854)
  %125 = tail call i32 @BtlParam_GetFlags(ptr noundef %12) #8, !dbg !2969
  %126 = lshr i32 %125, 2, !dbg !2972
  %127 = and i32 %126, 1, !dbg !2972
    #dbg_value(i32 %127, !2748, !DIExpression(), !2854)
  br label %161, !dbg !2973

128:                                              ; preds = %117
  %129 = and i32 %19, 2048, !dbg !2974
  %130 = icmp eq i32 %129, 0, !dbg !2976
  br i1 %130, label %133, label %131, !dbg !2977

131:                                              ; preds = %128
  %132 = tail call i32 @BtlAtk_GetReactionB(ptr noundef nonnull %0) #8, !dbg !2978
    #dbg_value(i32 %132, !2758, !DIExpression(), !2854)
  br label %153, !dbg !2980

133:                                              ; preds = %128
  %134 = and i32 %19, 256, !dbg !2981
  %135 = icmp eq i32 %134, 0, !dbg !2983
  br i1 %135, label %151, label %136, !dbg !2984

136:                                              ; preds = %133
  br i1 %45, label %147, label %137, !dbg !2985

137:                                              ; preds = %136
  %138 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %14, i64 noundef 1, i32 noundef 0, i32 noundef 3) #8, !dbg !2988
  %139 = icmp eq i32 %138, 0, !dbg !2989
  br i1 %139, label %149, label %140, !dbg !2990

140:                                              ; preds = %137
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 3245, !dbg !2991
  %142 = load i8, ptr addrspace(271) %141, align 1, !dbg !2991
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 3244, !dbg !2992
  %144 = load i8, ptr addrspace(271) %143, align 4, !dbg !2992
  %145 = xor i8 %144, %142, !dbg !2993
  %146 = icmp eq i8 %145, -1, !dbg !2993
  br i1 %146, label %147, label %149, !dbg !2994

147:                                              ; preds = %140, %136
  %148 = tail call i32 @BtlAtk_GetReaction(ptr noundef nonnull %0) #8, !dbg !2995
    #dbg_value(i32 %148, !2758, !DIExpression(), !2854)
  br label %153, !dbg !2997

149:                                              ; preds = %140, %137
  %150 = tail call i32 @BtlAtk_GetReactionF(ptr noundef nonnull %0) #8, !dbg !2998
    #dbg_value(i32 %150, !2758, !DIExpression(), !2854)
  br label %153

151:                                              ; preds = %133
  %152 = tail call i32 @BtlAtk_GetReaction(ptr noundef nonnull %0) #8, !dbg !3000
    #dbg_value(i32 %152, !2758, !DIExpression(), !2854)
  br label %153

153:                                              ; preds = %151, %149, %147, %131, %54, %70, %62, %49
  %154 = phi i32 [ %50, %49 ], [ %55, %54 ], [ %63, %62 ], [ %71, %70 ], [ %152, %151 ], [ %150, %149 ], [ %132, %131 ], [ %148, %147 ], !dbg !3002
    #dbg_value(i32 0, !2748, !DIExpression(), !2854)
    #dbg_value(i32 %154, !2758, !DIExpression(), !2854)
  switch i32 %154, label %161 [
    i32 1, label %155
    i32 20, label %156
    i32 49, label %168
    i32 21, label %168
    i32 22, label %168
    i32 37, label %168
  ], !dbg !3003

155:                                              ; preds = %153
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 92) #8, !dbg !3005
  br label %907, !dbg !3007

156:                                              ; preds = %153
  %157 = tail call i32 @BtlParam_GetFlags(ptr noundef nonnull %0) #8, !dbg !3008
  %158 = and i32 %157, 512, !dbg !3012
  %159 = icmp eq i32 %158, 0, !dbg !3013
  %160 = select i1 %159, i32 20, i32 37, !dbg !3014
  br label %168, !dbg !3014

161:                                              ; preds = %153, %124
  %162 = phi i32 [ 2, %124 ], [ %154, %153 ]
  %163 = phi i32 [ %127, %124 ], [ 0, %153 ]
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 3608, !dbg !3015
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !3015
  %166 = icmp sgt i32 %165, 0, !dbg !3018
  %167 = select i1 %166, i32 2, i32 %162, !dbg !3019
  br label %168, !dbg !3019

168:                                              ; preds = %156, %153, %153, %153, %153, %161
  %169 = phi i32 [ 0, %156 ], [ %163, %161 ], [ 0, %153 ], [ 0, %153 ], [ 0, %153 ], [ 0, %153 ]
  %170 = phi i32 [ %160, %156 ], [ %167, %161 ], [ %154, %153 ], [ %154, %153 ], [ %154, %153 ], [ %154, %153 ], !dbg !2854
  %171 = phi i32 [ 1, %156 ], [ 0, %161 ], [ 1, %153 ], [ 1, %153 ], [ 1, %153 ], [ 1, %153 ], !dbg !2854
    #dbg_value(i32 %171, !2749, !DIExpression(), !2854)
    #dbg_value(i32 %170, !2758, !DIExpression(), !2854)
  %172 = icmp ne i32 %170, 2, !dbg !3020
  %173 = add i32 %16, -87, !dbg !3021
  %174 = icmp ult i32 %173, -2, !dbg !3021
  %175 = select i1 %172, i1 %174, i1 false, !dbg !3021
  br i1 %175, label %176, label %190, !dbg !3021

176:                                              ; preds = %168
  %177 = tail call ptr @BtlMember_GetActive(ptr noundef nonnull %0) #8, !dbg !3022
  %178 = addrspacecast ptr %177 to ptr addrspace(271), !dbg !3023
    #dbg_value(ptr addrspace(271) %178, !2769, !DIExpression(), !3024)
  %179 = load i32, ptr %0, align 4, !dbg !3025
  %180 = load i32, ptr addrspace(271) %13, align 4, !dbg !3027
  %181 = icmp eq ptr addrspace(271) %178, null, !dbg !3028
  br i1 %181, label %184, label %182, !dbg !3029

182:                                              ; preds = %176
  %183 = load i32, ptr addrspace(271) %178, align 4, !dbg !3030
  br label %184, !dbg !3031

184:                                              ; preds = %176, %182
  %185 = phi i32 [ %183, %182 ], [ -1, %176 ], !dbg !3031
  %186 = tail call i32 @Port_StoryPunchArmor(i32 noundef %179, i32 noundef %180, i32 noundef %16, i32 noundef %170, i32 noundef %185) #8, !dbg !3032
  %187 = icmp eq i32 %186, 0, !dbg !3033
  %188 = select i1 %187, i32 %170, i32 2, !dbg !3034
  %189 = select i1 %187, i32 %171, i32 0, !dbg !3034
    #dbg_value(i32 %189, !2749, !DIExpression(), !2854)
    #dbg_value(i32 %188, !2758, !DIExpression(), !2854)
  br label %190, !dbg !3035

190:                                              ; preds = %184, %168
  %191 = phi i32 [ %188, %184 ], [ %170, %168 ], !dbg !2854
  %192 = phi i32 [ %189, %184 ], [ %171, %168 ], !dbg !2854
    #dbg_value(i32 %192, !2749, !DIExpression(), !2854)
    #dbg_value(i32 %191, !2758, !DIExpression(), !2854)
  %193 = load i32, ptr %0, align 4, !dbg !3036
  %194 = load i32, ptr addrspace(271) %13, align 4, !dbg !3037
  %195 = tail call i32 @Port_PowerArmorTier(i32 noundef %193, i32 noundef %194) #9, !dbg !3038
    #dbg_value(i32 %195, !2772, !DIExpression(), !3039)
  %196 = icmp sgt i32 %195, 1, !dbg !3040
  br i1 %196, label %218, label %197, !dbg !3041

197:                                              ; preds = %190
  %198 = icmp eq i32 %195, 1, !dbg !3042
  br i1 %198, label %199, label %220, !dbg !3043

199:                                              ; preds = %197
    #dbg_value(i32 %191, !2774, !DIExpression(), !3044)
  %200 = tail call i32 @BtlAct_GetCurrent(ptr noundef nonnull %0) #8, !dbg !3045
    #dbg_value(i32 %200, !2777, !DIExpression(), !3044)
    #dbg_value(i32 %16, !2778, !DIExpression(), !3044)
    #dbg_value(i32 %16, !3046, !DIExpression(), !3051)
    #dbg_value(i32 %200, !3049, !DIExpression(), !3051)
    #dbg_value(i32 %191, !3050, !DIExpression(), !3051)
  %201 = or i32 %200, %16, !dbg !3053
  %202 = icmp slt i32 %201, 0, !dbg !3053
  %203 = icmp sgt i32 %200, 235
  %204 = or i1 %203, %202, !dbg !3053
  br i1 %204, label %220, label %205, !dbg !3053

205:                                              ; preds = %199
  switch i32 %16, label %206 [
    i32 102, label %220
    i32 87, label %220
    i32 86, label %220
    i32 85, label %220
  ], !dbg !3055

206:                                              ; preds = %205
  switch i32 %191, label %207 [
    i32 41, label %220
    i32 34, label %220
    i32 30, label %220
    i32 29, label %220
    i32 14, label %220
    i32 9, label %220
  ], !dbg !3057

207:                                              ; preds = %206
  %208 = icmp sgt i32 %16, 84, !dbg !3059
  %209 = add i32 %16, -95
  %210 = icmp ult i32 %209, -6
  %211 = and i1 %208, %210
  %212 = add i32 %16, -108
  %213 = icmp ult i32 %212, -5
  %214 = and i1 %213, %211, !dbg !3060
  %215 = add i32 %16, -135, !dbg !3060
  %216 = icmp ult i32 %215, -9, !dbg !3060
  %217 = select i1 %214, i1 %216, i1 false, !dbg !3061
  br i1 %217, label %220, label %218, !dbg !3062

218:                                              ; preds = %207, %190
    #dbg_value(i32 2, !2758, !DIExpression(), !2854)
    #dbg_value(i32 0, !2749, !DIExpression(), !2854)
    #dbg_value(i32 0, !2748, !DIExpression(), !2854)
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4028, !dbg !3063
  store i32 %46, ptr addrspace(271) %219, align 4, !dbg !3065
  br label %220, !dbg !3066

220:                                              ; preds = %206, %206, %206, %206, %206, %206, %205, %205, %205, %205, %199, %218, %207, %197
  %221 = phi i32 [ 2, %218 ], [ %191, %207 ], [ %191, %197 ], [ %191, %199 ], [ %191, %205 ], [ %191, %205 ], [ %191, %205 ], [ %191, %205 ], [ %191, %206 ], [ %191, %206 ], [ %191, %206 ], [ %191, %206 ], [ %191, %206 ], [ %191, %206 ], !dbg !2854
  %222 = phi i32 [ 0, %218 ], [ %192, %207 ], [ %192, %197 ], [ %192, %199 ], [ %192, %205 ], [ %192, %205 ], [ %192, %205 ], [ %192, %205 ], [ %192, %206 ], [ %192, %206 ], [ %192, %206 ], [ %192, %206 ], [ %192, %206 ], [ %192, %206 ], !dbg !2854
  %223 = phi i32 [ 0, %218 ], [ %169, %207 ], [ %169, %197 ], [ %169, %199 ], [ %169, %205 ], [ %169, %205 ], [ %169, %205 ], [ %169, %205 ], [ %169, %206 ], [ %169, %206 ], [ %169, %206 ], [ %169, %206 ], [ %169, %206 ], [ %169, %206 ], !dbg !2854
    #dbg_value(i32 %223, !2748, !DIExpression(), !2854)
    #dbg_value(i32 %222, !2749, !DIExpression(), !2854)
    #dbg_value(i32 %221, !2758, !DIExpression(), !2854)
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4016, !dbg !3067
  store i32 %221, ptr addrspace(271) %224, align 4, !dbg !3068
  %225 = tail call float @BtlAtk_GetPushOnHit(ptr noundef nonnull %0) #8, !dbg !3069
    #dbg_value(float %225, !2779, !DIExpression(), !3070)
    #dbg_value(i32 %221, !2781, !DIExpression(), !3070)
  %226 = load i32, ptr addrspace(271) %13, align 4, !dbg !3071
    #dbg_value(i32 %226, !2782, !DIExpression(), !3070)
  %227 = load i32, ptr %0, align 4, !dbg !3072
    #dbg_value(i32 %227, !2783, !DIExpression(), !3070)
  tail call void @Port_GrabRecoil(i32 noundef %227, i32 noundef %226, i32 noundef %221, float noundef %225) #8, !dbg !3073
  %228 = icmp eq i32 %221, 2, !dbg !3074
  br i1 %228, label %271, label %229, !dbg !3075

229:                                              ; preds = %220
  %230 = tail call i32 @BtlAtk_GetReactionSub(ptr noundef nonnull %0) #8, !dbg !3076
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4020, !dbg !3077
  store i32 %230, ptr addrspace(271) %231, align 4, !dbg !3078
  %232 = tail call i32 @BtlChar_TestMemberUnk70(ptr noundef nonnull %0) #8, !dbg !3079
  %233 = icmp eq i32 %232, 0, !dbg !3081
  br i1 %233, label %235, label %234, !dbg !3082

234:                                              ; preds = %229
  store i32 19, ptr addrspace(271) %231, align 4, !dbg !3083
  br label %235, !dbg !3085

235:                                              ; preds = %234, %229
  %236 = lshr i32 %17, 10, !dbg !3086
  %237 = and i32 %236, 1, !dbg !3087
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4036, !dbg !3088
  store i32 %237, ptr addrspace(271) %238, align 4, !dbg !3089
  %239 = icmp eq i32 %221, 20, !dbg !3090
  br i1 %239, label %248, label %240, !dbg !3092

240:                                              ; preds = %235
  %241 = and i32 %17, 33554432, !dbg !3093
  %242 = icmp eq i32 %241, 0, !dbg !3095
  %243 = getelementptr inbounds nuw i8, ptr %0, i64 3448, !dbg !3096
  %244 = load float, ptr %243, align 4, !dbg !3096
  br i1 %242, label %245, label %248, !dbg !3097

245:                                              ; preds = %240
  %246 = tail call float @BtlParam_GetHitReactScale(ptr noundef %12) #8, !dbg !3098
  %247 = fmul float %244, %246, !dbg !3100
  br label %248

248:                                              ; preds = %240, %235, %245
  %249 = phi float [ 1.000000e+00, %235 ], [ %247, %245 ], [ %244, %240 ]
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4040, !dbg !3101
  store float %249, ptr addrspace(271) %250, align 4, !dbg !3101
  %251 = and i32 %17, 64, !dbg !3102
  %252 = icmp eq i32 %251, 0, !dbg !3104
  br i1 %252, label %254, label %253, !dbg !3105

253:                                              ; preds = %248
  tail call void @BtlChar_SetHeldFlag(ptr noundef %12, i32 noundef 14) #8, !dbg !3106
  br label %254, !dbg !3108

254:                                              ; preds = %253, %248
  %255 = and i32 %17, 4194304, !dbg !3109
  %256 = icmp eq i32 %255, 0, !dbg !3111
  br i1 %256, label %258, label %257, !dbg !3112

257:                                              ; preds = %254
  tail call void @BtlChar_SetHeldFlag(ptr noundef %12, i32 noundef 30) #8, !dbg !3113
  br label %258, !dbg !3115

258:                                              ; preds = %257, %254
  %259 = load i32, ptr addrspace(271) %238, align 4, !dbg !3116
  %260 = icmp eq i32 %259, 0, !dbg !3117
  br i1 %260, label %261, label %276, !dbg !3118

261:                                              ; preds = %258
  %262 = load i32, ptr addrspace(271) %224, align 4, !dbg !3119
    #dbg_value(i32 %262, !309, !DIExpression(), !3120)
  %263 = add i32 %262, -5, !dbg !3122
  %264 = icmp ult i32 %263, 44, !dbg !3122
  br i1 %264, label %265, label %269, !dbg !3122

265:                                              ; preds = %261
  %266 = zext nneg i32 %263 to i64, !dbg !3122
  %267 = getelementptr inbounds nuw i32, ptr @switch.table.BtlHit_ApplyHit, i64 %266, !dbg !3122
  %268 = load i32, ptr %267, align 4, !dbg !3122
  br label %269, !dbg !3122

269:                                              ; preds = %261, %265
  %270 = phi i32 [ %268, %265 ], [ 0, %261 ], !dbg !3120
    #dbg_value(i32 %270, !2784, !DIExpression(), !3123)
    #dbg_value(ptr addrspace(271) %13, !2790, !DIExpression(), !3123)
  tail call void @BtlChar_PlayVoice(ptr noundef %12, i32 noundef %270) #8, !dbg !3124
  br label %276, !dbg !3125

271:                                              ; preds = %220
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4072, !dbg !3126
  store i32 3, ptr addrspace(271) %272, align 4, !dbg !3128
  %273 = icmp eq i32 %223, 0, !dbg !3129
  br i1 %273, label %276, label %274, !dbg !3131

274:                                              ; preds = %271
  %275 = tail call i32 @BtlMember_SpendKi(ptr noundef %12, i32 noundef 2000, i32 noundef 0) #8, !dbg !3132
  br label %276, !dbg !3134

276:                                              ; preds = %271, %274, %258, %269
  %277 = tail call i32 @BtlAtk_GetHitFxKind(ptr noundef nonnull %0) #8, !dbg !3135
  %278 = icmp eq i32 %277, 0, !dbg !3137
  br i1 %278, label %280, label %279, !dbg !3138

279:                                              ; preds = %276
  tail call void @BtlChar_SetFxBit(ptr noundef %12, i32 noundef 29) #8, !dbg !3139
  br label %280, !dbg !3141

280:                                              ; preds = %279, %276
  %281 = tail call float @BtlAtk_GetShakePower(ptr noundef nonnull %0) #8, !dbg !3142
    #dbg_value(float %281, !2759, !DIExpression(), !2854)
  %282 = tail call float @BtlAtk_GetShakeTime(ptr noundef nonnull %0) #8, !dbg !3143
    #dbg_value(float %282, !2760, !DIExpression(), !2854)
  %283 = and i32 %17, 2048, !dbg !3144
  %284 = icmp eq i32 %283, 0, !dbg !3146
  br i1 %284, label %286, label %285, !dbg !3147

285:                                              ; preds = %280
  tail call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef %281, float noundef %282) #8, !dbg !3148
  br label %286, !dbg !3150

286:                                              ; preds = %285, %280
  tail call void @ChrCam_AddShake(ptr noundef %12, float noundef %281, float noundef %282) #8, !dbg !3151
  %287 = fmul float %281, 5.000000e-01, !dbg !3152
  %288 = fmul float %282, 5.000000e-01, !dbg !3153
  tail call void @BtlChar_Vibrate(ptr noundef nonnull %0, float noundef %287, float noundef %288) #8, !dbg !3154
  tail call void @BtlChar_Vibrate(ptr noundef %12, float noundef %287, float noundef %288) #8, !dbg !3155
  %289 = and i32 %17, 524288, !dbg !3156
  %290 = icmp eq i32 %289, 0, !dbg !3158
  br i1 %290, label %291, label %292, !dbg !3159

291:                                              ; preds = %286
  tail call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 27) #8, !dbg !3160
  br label %292, !dbg !3162

292:                                              ; preds = %291, %286
    #dbg_assign(i1 poison, !2845, !DIExpression(), !2853, ptr %7, !DIExpression(), !2851)
    #dbg_value(ptr %0, !2828, !DIExpression(), !3163)
    #dbg_value(i32 %221, !2829, !DIExpression(), !3163)
    #dbg_value(i32 %16, !2830, !DIExpression(), !3163)
  %293 = icmp slt i32 %221, 3, !dbg !3164
  %294 = add i32 %16, -85, !dbg !3166
  %295 = icmp ult i32 %294, 2, !dbg !3166
  %296 = or i1 %295, %293, !dbg !3166
  br i1 %296, label %747, label %297, !dbg !3166

297:                                              ; preds = %292
  %298 = tail call i32 @BtlAtk_GetHitFxKind(ptr noundef nonnull %0) #8, !dbg !3167
    #dbg_value(i32 %298, !2831, !DIExpression(), !3163)
  %299 = add i32 %298, -6, !dbg !3168
  %300 = icmp ult i32 %299, -5, !dbg !3168
  br i1 %300, label %747, label %301, !dbg !3168

301:                                              ; preds = %297
  %302 = tail call i32 @BtlAtk_GetId(ptr noundef nonnull %0) #8, !dbg !3170
    #dbg_value(i32 %302, !2833, !DIExpression(), !3163)
    #dbg_value(i32 %302, !3171, !DIExpression(), !3177)
    #dbg_value(i32 %221, !3176, !DIExpression(), !3177)
  %303 = add i32 %302, -34, !dbg !3180
  %304 = icmp ult i32 %303, -15, !dbg !3180
  %305 = add i32 %302, -108
  %306 = icmp ult i32 %305, -5
  %307 = and i1 %304, %306
  %308 = add i32 %302, -83
  %309 = icmp ult i32 %308, -5
  %310 = and i1 %309, %307
  %311 = add i32 %302, -135
  %312 = icmp ult i32 %311, -9
  %313 = and i1 %312, %310, !dbg !3180
  %314 = add nsw i32 %221, -29, !dbg !3180
  %315 = icmp ult i32 %314, -6, !dbg !3180
  %316 = select i1 %313, i1 %315, i1 false, !dbg !3182
  br i1 %316, label %747, label %317, !dbg !3183

317:                                              ; preds = %301
  %318 = load i32, ptr %0, align 4, !dbg !3184
  %319 = load i32, ptr %8, align 4, !dbg !3186
  %320 = tail call i32 @Port_PowerArmorTier(i32 noundef %318, i32 noundef %319) #9, !dbg !3187
  %321 = icmp eq i32 %320, 0, !dbg !3188
  br i1 %321, label %322, label %747, !dbg !3189

322:                                              ; preds = %317
  %323 = load i32, ptr %8, align 4, !dbg !3190
  %324 = tail call ptr @BtlChar_Get(i32 noundef %323) #8, !dbg !3191
  %325 = tail call ptr @BtlMember_GetActive(ptr noundef %324) #8, !dbg !3192
  %326 = addrspacecast ptr %325 to ptr addrspace(271), !dbg !3193
    #dbg_value(ptr addrspace(271) %326, !2836, !DIExpression(), !3163)
  %327 = icmp eq ptr addrspace(271) %326, null, !dbg !3194
  br i1 %327, label %747, label %328, !dbg !3196

328:                                              ; preds = %322
  %329 = load i32, ptr addrspace(271) %326, align 4, !dbg !3197
    #dbg_value(i32 %329, !3198, !DIExpression(), !3204)
  %330 = tail call ptr @Port_CharaName(i32 noundef %329) #8, !dbg !3206
    #dbg_value(ptr %330, !3201, !DIExpression(), !3204)
  %331 = icmp eq ptr %330, null, !dbg !3207
  br i1 %331, label %687, label %332, !dbg !3209

332:                                              ; preds = %328
  %333 = load i8, ptr %330, align 1, !dbg !3210
  %334 = icmp eq i8 %333, 0, !dbg !3211
  br i1 %334, label %687, label %340, !dbg !3212

335:                                              ; preds = %340, %431, %427, %420, %416, %409, %405, %398, %394, %387, %383, %376, %372, %365, %361, %354, %350
    #dbg_value(i64 %342, !3213, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3226)
  %336 = add i64 %342, 1, !dbg !3229
    #dbg_value(i64 %336, !3213, !DIExpression(), !3226)
  %337 = getelementptr inbounds nuw i8, ptr %330, i64 %336, !dbg !3230
  %338 = load i8, ptr %337, align 1, !dbg !3230
  %339 = icmp eq i8 %338, 0, !dbg !3231
  br i1 %339, label %443, label %340, !dbg !3232, !llvm.loop !3233

340:                                              ; preds = %332, %335
  %341 = phi i8 [ %338, %335 ], [ %333, %332 ], !dbg !3236
  %342 = phi i64 [ %336, %335 ], [ 0, %332 ]
  %343 = getelementptr inbounds nuw i8, ptr %330, i64 %342, !dbg !3237
    #dbg_value(i64 %342, !3213, !DIExpression(), !3226)
    #dbg_value(i64 0, !3223, !DIExpression(), !3238)
  %344 = zext i8 %341 to i32, !dbg !3239
    #dbg_value(i32 %344, !3240, !DIExpression(), !3243)
  %345 = add i8 %341, -65, !dbg !3245
  %346 = icmp ult i8 %345, 26, !dbg !3245
  %347 = add nuw nsw i32 %344, 32, !dbg !3245
  %348 = select i1 %346, i32 %347, i32 %344, !dbg !3245
    #dbg_value(i32 66, !3240, !DIExpression(), !3246)
  %349 = icmp eq i32 %348, 98, !dbg !3248
  br i1 %349, label %350, label %335, !dbg !3249

350:                                              ; preds = %340
    #dbg_value(i64 1, !3223, !DIExpression(), !3238)
  %351 = getelementptr i8, ptr %343, i64 1, !dbg !3236
  %352 = load i8, ptr %351, align 1, !dbg !3236
  %353 = icmp eq i8 %352, 0, !dbg !3250
  br i1 %353, label %335, label %354, !dbg !3251

354:                                              ; preds = %350
  %355 = zext i8 %352 to i32, !dbg !3239
    #dbg_value(i32 %355, !3240, !DIExpression(), !3243)
  %356 = add i8 %352, -65, !dbg !3252
  %357 = icmp ult i8 %356, 26, !dbg !3252
  %358 = add nuw nsw i32 %355, 32, !dbg !3252
  %359 = select i1 %357, i32 %358, i32 %355, !dbg !3252
    #dbg_value(i32 97, !3240, !DIExpression(), !3246)
  %360 = icmp eq i32 %359, 97, !dbg !3248
  br i1 %360, label %361, label %335, !dbg !3253

361:                                              ; preds = %354
    #dbg_value(i64 2, !3223, !DIExpression(), !3238)
  %362 = getelementptr i8, ptr %343, i64 2, !dbg !3236
  %363 = load i8, ptr %362, align 1, !dbg !3236
  %364 = icmp eq i8 %363, 0, !dbg !3254
  br i1 %364, label %335, label %365, !dbg !3255

365:                                              ; preds = %361
  %366 = zext i8 %363 to i32, !dbg !3239
    #dbg_value(i32 %366, !3240, !DIExpression(), !3243)
  %367 = add i8 %363, -65, !dbg !3256
  %368 = icmp ult i8 %367, 26, !dbg !3256
  %369 = add nuw nsw i32 %366, 32, !dbg !3256
  %370 = select i1 %368, i32 %369, i32 %366, !dbg !3256
    #dbg_value(i32 98, !3240, !DIExpression(), !3246)
  %371 = icmp eq i32 %370, 98, !dbg !3248
  br i1 %371, label %372, label %335, !dbg !3257

372:                                              ; preds = %365
    #dbg_value(i64 3, !3223, !DIExpression(), !3238)
  %373 = getelementptr i8, ptr %343, i64 3, !dbg !3236
  %374 = load i8, ptr %373, align 1, !dbg !3236
  %375 = icmp eq i8 %374, 0, !dbg !3258
  br i1 %375, label %335, label %376, !dbg !3259

376:                                              ; preds = %372
  %377 = zext i8 %374 to i32, !dbg !3239
    #dbg_value(i32 %377, !3240, !DIExpression(), !3243)
  %378 = add i8 %374, -65, !dbg !3260
  %379 = icmp ult i8 %378, 26, !dbg !3260
  %380 = add nuw nsw i32 %377, 32, !dbg !3260
  %381 = select i1 %379, i32 %380, i32 %377, !dbg !3260
    #dbg_value(i32 121, !3240, !DIExpression(), !3246)
  %382 = icmp eq i32 %381, 121, !dbg !3248
  br i1 %382, label %383, label %335, !dbg !3261

383:                                              ; preds = %376
    #dbg_value(i64 4, !3223, !DIExpression(), !3238)
  %384 = getelementptr i8, ptr %343, i64 4, !dbg !3236
  %385 = load i8, ptr %384, align 1, !dbg !3236
  %386 = icmp eq i8 %385, 0, !dbg !3262
  br i1 %386, label %335, label %387, !dbg !3263

387:                                              ; preds = %383
  %388 = zext i8 %385 to i32, !dbg !3239
    #dbg_value(i32 %388, !3240, !DIExpression(), !3243)
  %389 = add i8 %385, -65, !dbg !3264
  %390 = icmp ult i8 %389, 26, !dbg !3264
  %391 = add nuw nsw i32 %388, 32, !dbg !3264
  %392 = select i1 %390, i32 %391, i32 %388, !dbg !3264
    #dbg_value(i32 32, !3240, !DIExpression(), !3246)
  %393 = icmp eq i32 %392, 32, !dbg !3248
  br i1 %393, label %394, label %335, !dbg !3265

394:                                              ; preds = %387
    #dbg_value(i64 5, !3223, !DIExpression(), !3238)
  %395 = getelementptr i8, ptr %343, i64 5, !dbg !3236
  %396 = load i8, ptr %395, align 1, !dbg !3236
  %397 = icmp eq i8 %396, 0, !dbg !3266
  br i1 %397, label %335, label %398, !dbg !3267

398:                                              ; preds = %394
  %399 = zext i8 %396 to i32, !dbg !3239
    #dbg_value(i32 %399, !3240, !DIExpression(), !3243)
  %400 = add i8 %396, -65, !dbg !3268
  %401 = icmp ult i8 %400, 26, !dbg !3268
  %402 = add nuw nsw i32 %399, 32, !dbg !3268
  %403 = select i1 %401, i32 %402, i32 %399, !dbg !3268
    #dbg_value(i32 71, !3240, !DIExpression(), !3246)
  %404 = icmp eq i32 %403, 103, !dbg !3248
  br i1 %404, label %405, label %335, !dbg !3269

405:                                              ; preds = %398
    #dbg_value(i64 6, !3223, !DIExpression(), !3238)
  %406 = getelementptr i8, ptr %343, i64 6, !dbg !3236
  %407 = load i8, ptr %406, align 1, !dbg !3236
  %408 = icmp eq i8 %407, 0, !dbg !3270
  br i1 %408, label %335, label %409, !dbg !3271

409:                                              ; preds = %405
  %410 = zext i8 %407 to i32, !dbg !3239
    #dbg_value(i32 %410, !3240, !DIExpression(), !3243)
  %411 = add i8 %407, -65, !dbg !3272
  %412 = icmp ult i8 %411, 26, !dbg !3272
  %413 = add nuw nsw i32 %410, 32, !dbg !3272
  %414 = select i1 %412, i32 %413, i32 %410, !dbg !3272
    #dbg_value(i32 111, !3240, !DIExpression(), !3246)
  %415 = icmp eq i32 %414, 111, !dbg !3248
  br i1 %415, label %416, label %335, !dbg !3273

416:                                              ; preds = %409
    #dbg_value(i64 7, !3223, !DIExpression(), !3238)
  %417 = getelementptr i8, ptr %343, i64 7, !dbg !3236
  %418 = load i8, ptr %417, align 1, !dbg !3236
  %419 = icmp eq i8 %418, 0, !dbg !3274
  br i1 %419, label %335, label %420, !dbg !3275

420:                                              ; preds = %416
  %421 = zext i8 %418 to i32, !dbg !3239
    #dbg_value(i32 %421, !3240, !DIExpression(), !3243)
  %422 = add i8 %418, -65, !dbg !3276
  %423 = icmp ult i8 %422, 26, !dbg !3276
  %424 = add nuw nsw i32 %421, 32, !dbg !3276
  %425 = select i1 %423, i32 %424, i32 %421, !dbg !3276
    #dbg_value(i32 107, !3240, !DIExpression(), !3246)
  %426 = icmp eq i32 %425, 107, !dbg !3248
  br i1 %426, label %427, label %335, !dbg !3277

427:                                              ; preds = %420
    #dbg_value(i64 8, !3223, !DIExpression(), !3238)
  %428 = getelementptr i8, ptr %343, i64 8, !dbg !3236
  %429 = load i8, ptr %428, align 1, !dbg !3236
  %430 = icmp eq i8 %429, 0, !dbg !3278
  br i1 %430, label %335, label %431, !dbg !3279

431:                                              ; preds = %427
  %432 = zext i8 %429 to i32, !dbg !3239
    #dbg_value(i32 %432, !3240, !DIExpression(), !3243)
  %433 = add i8 %429, -65, !dbg !3280
  %434 = icmp ult i8 %433, 26, !dbg !3280
  %435 = add nuw nsw i32 %432, 32, !dbg !3280
  %436 = select i1 %434, i32 %435, i32 %432, !dbg !3280
    #dbg_value(i32 117, !3240, !DIExpression(), !3246)
  %437 = icmp eq i32 %436, 117, !dbg !3248
  br i1 %437, label %687, label %335, !dbg !3281

438:                                              ; preds = %468
  %439 = add i64 %444, 1, !dbg !3282
    #dbg_value(i64 %439, !3213, !DIExpression(), !3284)
  %440 = getelementptr inbounds nuw i8, ptr %330, i64 %439, !dbg !3285
  %441 = load i8, ptr %440, align 1, !dbg !3285
  %442 = icmp eq i8 %441, 0, !dbg !3286
  br i1 %442, label %475, label %443, !dbg !3287, !llvm.loop !3288

443:                                              ; preds = %335, %438
  %444 = phi i64 [ %439, %438 ], [ 0, %335 ]
  %445 = getelementptr inbounds nuw i8, ptr %330, i64 %444, !dbg !3291
    #dbg_value(i64 %444, !3213, !DIExpression(), !3284)
    #dbg_value(i64 0, !3223, !DIExpression(), !3292)
  br label %446, !dbg !3293

446:                                              ; preds = %465, %443
  %447 = phi i64 [ %466, %465 ], [ 0, %443 ]
    #dbg_value(i64 %447, !3223, !DIExpression(), !3292)
  %448 = getelementptr i8, ptr %445, i64 %447, !dbg !3294
  %449 = load i8, ptr %448, align 1, !dbg !3294
  %450 = icmp eq i8 %449, 0, !dbg !3295
  br i1 %450, label %468, label %451, !dbg !3296

451:                                              ; preds = %446
  %452 = zext i8 %449 to i32, !dbg !3297
    #dbg_value(i32 %452, !3240, !DIExpression(), !3298)
  %453 = add i8 %449, -65, !dbg !3300
  %454 = icmp ult i8 %453, 26, !dbg !3300
  %455 = add nuw nsw i32 %452, 32, !dbg !3300
  %456 = select i1 %454, i32 %455, i32 %452, !dbg !3300
  %457 = getelementptr inbounds nuw i8, ptr @.str.1, i64 %447, !dbg !3301
  %458 = load i8, ptr %457, align 1, !dbg !3301
  %459 = zext i8 %458 to i32, !dbg !3302
    #dbg_value(i32 %459, !3240, !DIExpression(), !3303)
  %460 = add i8 %458, -65, !dbg !3305
  %461 = icmp ult i8 %460, 26, !dbg !3305
  %462 = add nuw nsw i32 %459, 32, !dbg !3305
  %463 = select i1 %461, i32 %462, i32 %459, !dbg !3305
  %464 = icmp eq i32 %456, %463, !dbg !3306
  br i1 %464, label %465, label %468, !dbg !3307

465:                                              ; preds = %451
  %466 = add nuw nsw i64 %447, 1, !dbg !3308
    #dbg_value(i64 %466, !3223, !DIExpression(), !3292)
  %467 = icmp eq i64 %466, 11, !dbg !3310
  br i1 %467, label %687, label %446, !dbg !3311, !llvm.loop !3312

468:                                              ; preds = %451, %446
  %469 = icmp eq i64 %447, 11, !dbg !3314
    #dbg_value(i64 %444, !3213, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3284)
  br i1 %469, label %687, label %438

470:                                              ; preds = %475, %566, %562, %555, %551, %544, %540, %533, %529, %522, %518, %511, %507, %500, %496, %489, %485
    #dbg_value(i64 %477, !3213, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3316)
  %471 = add i64 %477, 1, !dbg !3318
    #dbg_value(i64 %471, !3213, !DIExpression(), !3316)
  %472 = getelementptr inbounds nuw i8, ptr %330, i64 %471, !dbg !3319
  %473 = load i8, ptr %472, align 1, !dbg !3319
  %474 = icmp eq i8 %473, 0, !dbg !3320
  br i1 %474, label %578, label %475, !dbg !3321, !llvm.loop !3322

475:                                              ; preds = %438, %470
  %476 = phi i8 [ %473, %470 ], [ %333, %438 ], !dbg !3325
  %477 = phi i64 [ %471, %470 ], [ 0, %438 ]
  %478 = getelementptr inbounds nuw i8, ptr %330, i64 %477, !dbg !3326
    #dbg_value(i64 %477, !3213, !DIExpression(), !3316)
    #dbg_value(i64 0, !3223, !DIExpression(), !3327)
  %479 = zext i8 %476 to i32, !dbg !3328
    #dbg_value(i32 %479, !3240, !DIExpression(), !3329)
  %480 = add i8 %476, -65, !dbg !3331
  %481 = icmp ult i8 %480, 26, !dbg !3331
  %482 = add nuw nsw i32 %479, 32, !dbg !3331
  %483 = select i1 %481, i32 %482, i32 %479, !dbg !3331
    #dbg_value(i32 66, !3240, !DIExpression(), !3332)
  %484 = icmp eq i32 %483, 98, !dbg !3334
  br i1 %484, label %485, label %470, !dbg !3335

485:                                              ; preds = %475
    #dbg_value(i64 1, !3223, !DIExpression(), !3327)
  %486 = getelementptr i8, ptr %478, i64 1, !dbg !3325
  %487 = load i8, ptr %486, align 1, !dbg !3325
  %488 = icmp eq i8 %487, 0, !dbg !3336
  br i1 %488, label %470, label %489, !dbg !3337

489:                                              ; preds = %485
  %490 = zext i8 %487 to i32, !dbg !3328
    #dbg_value(i32 %490, !3240, !DIExpression(), !3329)
  %491 = add i8 %487, -65, !dbg !3338
  %492 = icmp ult i8 %491, 26, !dbg !3338
  %493 = add nuw nsw i32 %490, 32, !dbg !3338
  %494 = select i1 %492, i32 %493, i32 %490, !dbg !3338
    #dbg_value(i32 97, !3240, !DIExpression(), !3332)
  %495 = icmp eq i32 %494, 97, !dbg !3334
  br i1 %495, label %496, label %470, !dbg !3339

496:                                              ; preds = %489
    #dbg_value(i64 2, !3223, !DIExpression(), !3327)
  %497 = getelementptr i8, ptr %478, i64 2, !dbg !3325
  %498 = load i8, ptr %497, align 1, !dbg !3325
  %499 = icmp eq i8 %498, 0, !dbg !3340
  br i1 %499, label %470, label %500, !dbg !3341

500:                                              ; preds = %496
  %501 = zext i8 %498 to i32, !dbg !3328
    #dbg_value(i32 %501, !3240, !DIExpression(), !3329)
  %502 = add i8 %498, -65, !dbg !3342
  %503 = icmp ult i8 %502, 26, !dbg !3342
  %504 = add nuw nsw i32 %501, 32, !dbg !3342
  %505 = select i1 %503, i32 %504, i32 %501, !dbg !3342
    #dbg_value(i32 98, !3240, !DIExpression(), !3332)
  %506 = icmp eq i32 %505, 98, !dbg !3334
  br i1 %506, label %507, label %470, !dbg !3343

507:                                              ; preds = %500
    #dbg_value(i64 3, !3223, !DIExpression(), !3327)
  %508 = getelementptr i8, ptr %478, i64 3, !dbg !3325
  %509 = load i8, ptr %508, align 1, !dbg !3325
  %510 = icmp eq i8 %509, 0, !dbg !3344
  br i1 %510, label %470, label %511, !dbg !3345

511:                                              ; preds = %507
  %512 = zext i8 %509 to i32, !dbg !3328
    #dbg_value(i32 %512, !3240, !DIExpression(), !3329)
  %513 = add i8 %509, -65, !dbg !3346
  %514 = icmp ult i8 %513, 26, !dbg !3346
  %515 = add nuw nsw i32 %512, 32, !dbg !3346
  %516 = select i1 %514, i32 %515, i32 %512, !dbg !3346
    #dbg_value(i32 121, !3240, !DIExpression(), !3332)
  %517 = icmp eq i32 %516, 121, !dbg !3334
  br i1 %517, label %518, label %470, !dbg !3347

518:                                              ; preds = %511
    #dbg_value(i64 4, !3223, !DIExpression(), !3327)
  %519 = getelementptr i8, ptr %478, i64 4, !dbg !3325
  %520 = load i8, ptr %519, align 1, !dbg !3325
  %521 = icmp eq i8 %520, 0, !dbg !3348
  br i1 %521, label %470, label %522, !dbg !3349

522:                                              ; preds = %518
  %523 = zext i8 %520 to i32, !dbg !3328
    #dbg_value(i32 %523, !3240, !DIExpression(), !3329)
  %524 = add i8 %520, -65, !dbg !3350
  %525 = icmp ult i8 %524, 26, !dbg !3350
  %526 = add nuw nsw i32 %523, 32, !dbg !3350
  %527 = select i1 %525, i32 %526, i32 %523, !dbg !3350
    #dbg_value(i32 45, !3240, !DIExpression(), !3332)
  %528 = icmp eq i32 %527, 45, !dbg !3334
  br i1 %528, label %529, label %470, !dbg !3351

529:                                              ; preds = %522
    #dbg_value(i64 5, !3223, !DIExpression(), !3327)
  %530 = getelementptr i8, ptr %478, i64 5, !dbg !3325
  %531 = load i8, ptr %530, align 1, !dbg !3325
  %532 = icmp eq i8 %531, 0, !dbg !3352
  br i1 %532, label %470, label %533, !dbg !3353

533:                                              ; preds = %529
  %534 = zext i8 %531 to i32, !dbg !3328
    #dbg_value(i32 %534, !3240, !DIExpression(), !3329)
  %535 = add i8 %531, -65, !dbg !3354
  %536 = icmp ult i8 %535, 26, !dbg !3354
  %537 = add nuw nsw i32 %534, 32, !dbg !3354
  %538 = select i1 %536, i32 %537, i32 %534, !dbg !3354
    #dbg_value(i32 66, !3240, !DIExpression(), !3332)
  %539 = icmp eq i32 %538, 98, !dbg !3334
  br i1 %539, label %540, label %470, !dbg !3355

540:                                              ; preds = %533
    #dbg_value(i64 6, !3223, !DIExpression(), !3327)
  %541 = getelementptr i8, ptr %478, i64 6, !dbg !3325
  %542 = load i8, ptr %541, align 1, !dbg !3325
  %543 = icmp eq i8 %542, 0, !dbg !3356
  br i1 %543, label %470, label %544, !dbg !3357

544:                                              ; preds = %540
  %545 = zext i8 %542 to i32, !dbg !3328
    #dbg_value(i32 %545, !3240, !DIExpression(), !3329)
  %546 = add i8 %542, -65, !dbg !3358
  %547 = icmp ult i8 %546, 26, !dbg !3358
  %548 = add nuw nsw i32 %545, 32, !dbg !3358
  %549 = select i1 %547, i32 %548, i32 %545, !dbg !3358
    #dbg_value(i32 97, !3240, !DIExpression(), !3332)
  %550 = icmp eq i32 %549, 97, !dbg !3334
  br i1 %550, label %551, label %470, !dbg !3359

551:                                              ; preds = %544
    #dbg_value(i64 7, !3223, !DIExpression(), !3327)
  %552 = getelementptr i8, ptr %478, i64 7, !dbg !3325
  %553 = load i8, ptr %552, align 1, !dbg !3325
  %554 = icmp eq i8 %553, 0, !dbg !3360
  br i1 %554, label %470, label %555, !dbg !3361

555:                                              ; preds = %551
  %556 = zext i8 %553 to i32, !dbg !3328
    #dbg_value(i32 %556, !3240, !DIExpression(), !3329)
  %557 = add i8 %553, -65, !dbg !3362
  %558 = icmp ult i8 %557, 26, !dbg !3362
  %559 = add nuw nsw i32 %556, 32, !dbg !3362
  %560 = select i1 %558, i32 %559, i32 %556, !dbg !3362
    #dbg_value(i32 98, !3240, !DIExpression(), !3332)
  %561 = icmp eq i32 %560, 98, !dbg !3334
  br i1 %561, label %562, label %470, !dbg !3363

562:                                              ; preds = %555
    #dbg_value(i64 8, !3223, !DIExpression(), !3327)
  %563 = getelementptr i8, ptr %478, i64 8, !dbg !3325
  %564 = load i8, ptr %563, align 1, !dbg !3325
  %565 = icmp eq i8 %564, 0, !dbg !3364
  br i1 %565, label %470, label %566, !dbg !3365

566:                                              ; preds = %562
  %567 = zext i8 %564 to i32, !dbg !3328
    #dbg_value(i32 %567, !3240, !DIExpression(), !3329)
  %568 = add i8 %564, -65, !dbg !3366
  %569 = icmp ult i8 %568, 26, !dbg !3366
  %570 = add nuw nsw i32 %567, 32, !dbg !3366
  %571 = select i1 %569, i32 %570, i32 %567, !dbg !3366
    #dbg_value(i32 121, !3240, !DIExpression(), !3332)
  %572 = icmp eq i32 %571, 121, !dbg !3334
  br i1 %572, label %687, label %470, !dbg !3367

573:                                              ; preds = %578, %603, %599, %592, %588
    #dbg_value(i64 %580, !3213, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3368)
  %574 = add i64 %580, 1, !dbg !3371
    #dbg_value(i64 %574, !3213, !DIExpression(), !3368)
  %575 = getelementptr inbounds nuw i8, ptr %330, i64 %574, !dbg !3372
  %576 = load i8, ptr %575, align 1, !dbg !3372
  %577 = icmp eq i8 %576, 0, !dbg !3373
  br i1 %577, label %610, label %578, !dbg !3374, !llvm.loop !3375

578:                                              ; preds = %470, %573
  %579 = phi i8 [ %576, %573 ], [ %333, %470 ], !dbg !3378
  %580 = phi i64 [ %574, %573 ], [ 0, %470 ]
  %581 = getelementptr inbounds nuw i8, ptr %330, i64 %580, !dbg !3379
    #dbg_value(i64 %580, !3213, !DIExpression(), !3368)
    #dbg_value(i64 0, !3223, !DIExpression(), !3380)
  %582 = zext i8 %579 to i32, !dbg !3381
    #dbg_value(i32 %582, !3240, !DIExpression(), !3382)
  %583 = add i8 %579, -65, !dbg !3384
  %584 = icmp ult i8 %583, 26, !dbg !3384
  %585 = add nuw nsw i32 %582, 32, !dbg !3384
  %586 = select i1 %584, i32 %585, i32 %582, !dbg !3384
    #dbg_value(i32 66, !3240, !DIExpression(), !3385)
  %587 = icmp eq i32 %586, 98, !dbg !3387
  br i1 %587, label %588, label %573, !dbg !3388

588:                                              ; preds = %578
    #dbg_value(i64 1, !3223, !DIExpression(), !3380)
  %589 = getelementptr i8, ptr %581, i64 1, !dbg !3378
  %590 = load i8, ptr %589, align 1, !dbg !3378
  %591 = icmp eq i8 %590, 0, !dbg !3389
  br i1 %591, label %573, label %592, !dbg !3390

592:                                              ; preds = %588
  %593 = zext i8 %590 to i32, !dbg !3381
    #dbg_value(i32 %593, !3240, !DIExpression(), !3382)
  %594 = add i8 %590, -65, !dbg !3391
  %595 = icmp ult i8 %594, 26, !dbg !3391
  %596 = add nuw nsw i32 %593, 32, !dbg !3391
  %597 = select i1 %595, i32 %596, i32 %593, !dbg !3391
    #dbg_value(i32 117, !3240, !DIExpression(), !3385)
  %598 = icmp eq i32 %597, 117, !dbg !3387
  br i1 %598, label %599, label %573, !dbg !3392

599:                                              ; preds = %592
    #dbg_value(i64 2, !3223, !DIExpression(), !3380)
  %600 = getelementptr i8, ptr %581, i64 2, !dbg !3378
  %601 = load i8, ptr %600, align 1, !dbg !3378
  %602 = icmp eq i8 %601, 0, !dbg !3393
  br i1 %602, label %573, label %603, !dbg !3394

603:                                              ; preds = %599
  %604 = zext i8 %601 to i32, !dbg !3381
    #dbg_value(i32 %604, !3240, !DIExpression(), !3382)
  %605 = add i8 %601, -65, !dbg !3395
  %606 = icmp ult i8 %605, 26, !dbg !3395
  %607 = add nuw nsw i32 %604, 32, !dbg !3395
  %608 = select i1 %606, i32 %607, i32 %604, !dbg !3395
    #dbg_value(i32 117, !3240, !DIExpression(), !3385)
  %609 = icmp eq i32 %608, 117, !dbg !3387
  br i1 %609, label %747, label %573, !dbg !3396

610:                                              ; preds = %573
  %611 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.4) #9, !dbg !3397
  %612 = icmp eq i32 %611, 0, !dbg !3398
  br i1 %612, label %613, label %747, !dbg !3399

613:                                              ; preds = %610
  %614 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.5) #9, !dbg !3400
  %615 = icmp eq i32 %614, 0, !dbg !3401
  br i1 %615, label %616, label %747, !dbg !3402

616:                                              ; preds = %613
  %617 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.6) #9, !dbg !3403
  %618 = icmp eq i32 %617, 0, !dbg !3404
  br i1 %618, label %619, label %747, !dbg !3405

619:                                              ; preds = %616
  %620 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.7) #9, !dbg !3406
  %621 = icmp eq i32 %620, 0, !dbg !3408
  br i1 %621, label %622, label %747, !dbg !3409

622:                                              ; preds = %619
  %623 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.8) #9, !dbg !3410
  %624 = icmp eq i32 %623, 0, !dbg !3412
  br i1 %624, label %625, label %747, !dbg !3413

625:                                              ; preds = %622
  %626 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.9) #9, !dbg !3414
  %627 = icmp eq i32 %626, 0, !dbg !3415
  br i1 %627, label %628, label %747, !dbg !3416

628:                                              ; preds = %625
  %629 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.10) #9, !dbg !3417
  %630 = icmp eq i32 %629, 0, !dbg !3418
  br i1 %630, label %631, label %747, !dbg !3419

631:                                              ; preds = %628
  %632 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.11) #9, !dbg !3420
  %633 = icmp eq i32 %632, 0, !dbg !3422
  br i1 %633, label %640, label %634, !dbg !3423

634:                                              ; preds = %631
  %635 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.12) #9, !dbg !3424
  %636 = icmp eq i32 %635, 0, !dbg !3425
  br i1 %636, label %637, label %687, !dbg !3426

637:                                              ; preds = %634
  %638 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.13) #9, !dbg !3427
  %639 = xor i32 %638, 1, !dbg !3428
  br label %684, !dbg !3428

640:                                              ; preds = %631
  %641 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.14) #9, !dbg !3429
  %642 = icmp eq i32 %641, 0, !dbg !3431
  br i1 %642, label %643, label %747, !dbg !3432

643:                                              ; preds = %640
  %644 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.15) #9, !dbg !3433
  %645 = icmp eq i32 %644, 0, !dbg !3435
  br i1 %645, label %646, label %747, !dbg !3436

646:                                              ; preds = %643
  %647 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.16) #9, !dbg !3437
  %648 = icmp eq i32 %647, 0, !dbg !3438
  br i1 %648, label %649, label %747, !dbg !3439

649:                                              ; preds = %646
  %650 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.17) #9, !dbg !3440
  %651 = icmp eq i32 %650, 0, !dbg !3442
  br i1 %651, label %652, label %747, !dbg !3443

652:                                              ; preds = %649
  %653 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.18) #9, !dbg !3444
  %654 = icmp eq i32 %653, 0, !dbg !3445
  br i1 %654, label %655, label %747, !dbg !3446

655:                                              ; preds = %652
  %656 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.19) #9, !dbg !3447
  %657 = icmp eq i32 %656, 0, !dbg !3448
  br i1 %657, label %658, label %747, !dbg !3449

658:                                              ; preds = %655
  %659 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.20) #9, !dbg !3450
  %660 = icmp eq i32 %659, 0, !dbg !3451
  br i1 %660, label %661, label %747, !dbg !3452

661:                                              ; preds = %658
  %662 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.21) #9, !dbg !3453
  %663 = icmp eq i32 %662, 0, !dbg !3454
  br i1 %663, label %664, label %747, !dbg !3455

664:                                              ; preds = %661
  %665 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.22) #9, !dbg !3456
  %666 = icmp eq i32 %665, 0, !dbg !3458
  br i1 %666, label %667, label %747, !dbg !3459

667:                                              ; preds = %664
  %668 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.23) #9, !dbg !3460
  %669 = icmp eq i32 %668, 0, !dbg !3461
  br i1 %669, label %670, label %747, !dbg !3462

670:                                              ; preds = %667
  %671 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.24) #9, !dbg !3463
  %672 = icmp eq i32 %671, 0, !dbg !3464
  br i1 %672, label %673, label %747, !dbg !3465

673:                                              ; preds = %670
  %674 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.25) #9, !dbg !3466
  %675 = icmp eq i32 %674, 0, !dbg !3467
  br i1 %675, label %676, label %747, !dbg !3468

676:                                              ; preds = %673
  %677 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.26) #9, !dbg !3469
  %678 = icmp eq i32 %677, 0, !dbg !3470
  br i1 %678, label %679, label %747, !dbg !3471

679:                                              ; preds = %676
  %680 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.27) #9, !dbg !3472
  %681 = icmp eq i32 %680, 0, !dbg !3474
  br i1 %681, label %682, label %747, !dbg !3475

682:                                              ; preds = %679
  %683 = tail call fastcc i32 @blood_has(ptr noundef %330, ptr noundef nonnull @.str.28) #9, !dbg !3476
  br label %684, !dbg !3477

684:                                              ; preds = %682, %637
  %685 = phi i32 [ %683, %682 ], [ %639, %637 ], !dbg !3204
  %686 = icmp eq i32 %685, 0, !dbg !3478
  br i1 %686, label %687, label %747, !dbg !3479

687:                                              ; preds = %431, %468, %465, %566, %684, %634, %332, %328
  %688 = tail call i32 @BtlAtk_GetDamage(ptr noundef nonnull %0) #8, !dbg !3480
    #dbg_value(i32 %688, !2832, !DIExpression(), !3163)
  %689 = icmp slt i32 %688, 1, !dbg !3481
  br i1 %689, label %747, label %690, !dbg !3483

690:                                              ; preds = %687
  %691 = uitofp nneg i32 %688 to float, !dbg !3484
  %692 = fdiv float %691, 9.000000e+02, !dbg !3485
  %693 = fadd float %692, 0x3FE1999980000000, !dbg !3486
    #dbg_value(float %693, !2834, !DIExpression(), !3163)
  %694 = fcmp ogt float %693, 0x3FF6666660000000, !dbg !3487
  %695 = select i1 %694, float 0x3FF6666660000000, float %693, !dbg !3489
    #dbg_value(float %695, !2834, !DIExpression(), !3163)
    #dbg_value(i32 0, !2835, !DIExpression(), !3163)
  %696 = load i32, ptr %8, align 4, !dbg !3490
  %697 = tail call ptr @BtlChar_Get(i32 noundef %696) #8, !dbg !3491
  %698 = addrspacecast ptr %697 to ptr addrspace(271), !dbg !3492
    #dbg_value(ptr addrspace(271) %698, !2837, !DIExpression(), !2846)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !3493
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !3493
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !3493
  %699 = icmp eq ptr addrspace(271) %698, null, !dbg !3494
  br i1 %699, label %746, label %700, !dbg !3496

700:                                              ; preds = %690
  %701 = getelementptr inbounds nuw i8, ptr addrspace(271) %698, i32 12, !dbg !3497
  %702 = load i32, ptr addrspace(271) %701, align 4, !dbg !3497
  %703 = tail call float @BtlCharApi_GetHeight(i32 noundef %702) #8, !dbg !3498
    #dbg_value(float %703, !2841, !DIExpression(), !2846)
  %704 = load i32, ptr addrspace(271) %701, align 4, !dbg !3499
  call void @BtlCharApi_GetNodePos(i32 noundef %704, i32 noundef 16, ptr noundef nonnull %2) #8, !dbg !3500
  %705 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3501
  %706 = load i32, ptr %705, align 4, !dbg !3501
  call void @BtlCharApi_GetPos(i32 noundef %706, ptr noundef nonnull %3) #8, !dbg !3502
  %707 = load float, ptr %2, align 4, !dbg !3503
  %708 = load float, ptr %3, align 4, !dbg !3504
  %709 = fsub float %707, %708, !dbg !3505
    #dbg_assign(float %709, !2839, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3506, ptr %4, !DIExpression(), !2846)
  %710 = getelementptr inbounds nuw i8, ptr %4, i64 4, !dbg !3507
  store float 0xBFBEB851E0000000, ptr %710, align 4, !dbg !3508, !DIAssignID !3509
    #dbg_assign(float 0xBFBEB851E0000000, !2839, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !3509, ptr %710, !DIExpression(), !2846)
  %711 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3510
  %712 = load float, ptr %711, align 4, !dbg !3510
  %713 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !3511
  %714 = load float, ptr %713, align 4, !dbg !3511
  %715 = fsub float %712, %714, !dbg !3512
  %716 = getelementptr inbounds nuw i8, ptr %4, i64 8, !dbg !3513
    #dbg_assign(float %715, !2839, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3514, ptr %716, !DIExpression(), !2846)
  %717 = fmul float %709, %709, !dbg !3515
  %718 = fmul float %715, %715, !dbg !3516
  %719 = fadd float %717, %718, !dbg !3517
  %720 = call float @Port_sqrtf(float noundef %719) #8, !dbg !3518
    #dbg_value(float %720, !2840, !DIExpression(), !2846)
  %721 = fcmp ogt float %720, 0x3F847AE140000000, !dbg !3519
  br i1 %721, label %722, label %725, !dbg !3521

722:                                              ; preds = %700
  %723 = fdiv float %709, %720, !dbg !3522
    #dbg_assign(float %723, !2839, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3524, ptr %4, !DIExpression(), !2846)
  %724 = fdiv float %715, %720, !dbg !3525
    #dbg_assign(float %724, !2839, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3526, ptr %716, !DIExpression(), !2846)
  br label %725, !dbg !3527

725:                                              ; preds = %722, %700
  %726 = phi float [ %723, %722 ], [ 0.000000e+00, %700 ], !dbg !3528
  %727 = phi float [ %724, %722 ], [ 1.000000e+00, %700 ], !dbg !3529
  store float %726, ptr %4, align 4, !dbg !3528, !DIAssignID !3524
  store float %727, ptr %716, align 4, !dbg !3529, !DIAssignID !3526
  %728 = fmul float %703, %726, !dbg !3530
  %729 = fmul float %728, 0x3FC70A3D60000000, !dbg !3531
  %730 = load float, ptr %2, align 4, !dbg !3532
  %731 = fsub float %730, %729, !dbg !3533
  store float %731, ptr %2, align 4, !dbg !3534, !DIAssignID !3535
    #dbg_assign(float %731, !2822, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3535, ptr %2, !DIExpression(), !2846)
  %732 = fmul float %703, %727, !dbg !3536
  %733 = fmul float %732, 0x3FC70A3D60000000, !dbg !3537
  %734 = load float, ptr %711, align 4, !dbg !3538
  %735 = fsub float %734, %733, !dbg !3539
  store float %735, ptr %711, align 4, !dbg !3540, !DIAssignID !3541
    #dbg_assign(float %735, !2822, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !3541, ptr %711, !DIExpression(), !2846)
  %736 = load i32, ptr addrspace(271) %701, align 4, !dbg !3542
  %737 = call float @BtlCharApi_GetGroundY(i32 noundef %736) #8, !dbg !3543
  %738 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !3544
  store float %737, ptr %738, align 4, !dbg !3545, !DIAssignID !3546
    #dbg_assign(float %737, !2839, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3546, ptr %738, !DIExpression(), !2846)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !3547
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !3547
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #10, !dbg !3547
  %739 = load i32, ptr addrspace(271) %326, align 4, !dbg !3548
  call fastcc void @Blood_Color(i32 noundef %739, ptr noundef %5, ptr noundef %6, ptr noundef %7) #9, !dbg !3549
  %740 = load i32, ptr %5, align 4, !dbg !3550
  %741 = load i32, ptr %6, align 4, !dbg !3551
  %742 = load i32, ptr %7, align 4, !dbg !3552
  call void @Port_Fx_SetTint(i32 noundef %740, i32 noundef %741, i32 noundef %742) #8, !dbg !3553
  %743 = fmul float %695, %703, !dbg !3554
  %744 = fmul float %743, 2.560000e+02, !dbg !3555
  %745 = fptosi float %744 to i32, !dbg !3556
  call void @Port_Fx_WorldSpit(ptr noundef nonnull %2, ptr noundef nonnull %4, i32 noundef %745) #8, !dbg !3557
  call void @Port_Fx_ResetTint() #8, !dbg !3558
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #10, !dbg !3559
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !3559
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !3559
  br label %746, !dbg !3560

746:                                              ; preds = %725, %690
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !3560
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !3560
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !3560
  br label %747

747:                                              ; preds = %603, %292, %297, %301, %317, %322, %610, %613, %616, %619, %622, %625, %628, %640, %643, %646, %649, %652, %655, %658, %661, %664, %667, %670, %673, %676, %679, %684, %687, %746
  %748 = and i32 %17, 65536, !dbg !3561
  %749 = icmp eq i32 %748, 0, !dbg !3563
  br i1 %749, label %751, label %750, !dbg !3564

750:                                              ; preds = %747
  call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 37) #8, !dbg !3565
  br label %751, !dbg !3567

751:                                              ; preds = %750, %747
  %752 = and i32 %17, 131072, !dbg !3568
  %753 = icmp eq i32 %752, 0, !dbg !3570
  br i1 %753, label %755, label %754, !dbg !3571

754:                                              ; preds = %751
  call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 38) #8, !dbg !3572
  br label %755, !dbg !3574

755:                                              ; preds = %754, %751
  %756 = and i32 %17, 262144, !dbg !3575
  %757 = icmp eq i32 %756, 0, !dbg !3577
  br i1 %757, label %759, label %758, !dbg !3578

758:                                              ; preds = %755
  call void @BtlChar_SetFxBit(ptr noundef nonnull %0, i32 noundef 39) #8, !dbg !3579
  br label %759, !dbg !3581

759:                                              ; preds = %758, %755
  call void @BtlChar_ClearFlag(ptr noundef nonnull %0, i32 noundef 138) #8, !dbg !3582
  call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 91) #8, !dbg !3583
  %760 = and i32 %19, 2, !dbg !3584
  %761 = icmp eq i32 %760, 0, !dbg !3586
  br i1 %761, label %763, label %762, !dbg !3587

762:                                              ; preds = %759
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 113) #8, !dbg !3588
  br label %763, !dbg !3590

763:                                              ; preds = %762, %759
  %764 = and i32 %17, 512, !dbg !3591
  %765 = icmp eq i32 %764, 0, !dbg !3593
  br i1 %765, label %767, label %766, !dbg !3594

766:                                              ; preds = %763
  call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 134) #8, !dbg !3595
  br label %767, !dbg !3597

767:                                              ; preds = %766, %763
  %768 = and i32 %17, 32, !dbg !3598
  %769 = icmp eq i32 %768, 0, !dbg !3600
  br i1 %769, label %771, label %770, !dbg !3601

770:                                              ; preds = %767
  call void @BtlMove_AimVerticalAtOpponent(ptr noundef nonnull %0, i32 noundef 0) #8, !dbg !3602
  br label %771, !dbg !3604

771:                                              ; preds = %770, %767
  %772 = icmp eq i32 %221, 49, !dbg !3605
  br i1 %772, label %773, label %774, !dbg !3607

773:                                              ; preds = %771
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 127) #8, !dbg !3608
  br label %775, !dbg !3610

774:                                              ; preds = %771
  br i1 %228, label %833, label %775, !dbg !3610

775:                                              ; preds = %773, %774
  %776 = icmp eq i32 %222, 0, !dbg !3611
  br i1 %776, label %796, label %777, !dbg !3612

777:                                              ; preds = %775
  %778 = call float @BtlAtk_GetLaunchAngleA(ptr noundef nonnull %0) #8, !dbg !3613
    #dbg_value(float %778, !2791, !DIExpression(), !3614)
  %779 = call float @BtlAtk_GetLaunchAngleB(ptr noundef nonnull %0) #8, !dbg !3615
    #dbg_value(float %779, !2796, !DIExpression(), !3614)
  %780 = lshr i32 %17, 12, !dbg !3616
  %781 = and i32 %780, 1, !dbg !3617
  %782 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4028, !dbg !3618
  store i32 %781, ptr addrspace(271) %782, align 4, !dbg !3619
  %783 = call i32 @BtlChar_TestMemberUnk70(ptr noundef nonnull %0) #8, !dbg !3620
  %784 = icmp ne i32 %783, 0, !dbg !3622
  %785 = icmp eq i32 %16, 85
  %786 = select i1 %784, i1 %785, i1 false, !dbg !3623
  br i1 %786, label %787, label %788, !dbg !3623

787:                                              ; preds = %777
  store i32 0, ptr addrspace(271) %782, align 4, !dbg !3624
    #dbg_value(float 0.000000e+00, !2791, !DIExpression(), !3614)
    #dbg_value(float 0xBFE921FB20000000, !2796, !DIExpression(), !3614)
  br label %788, !dbg !3626

788:                                              ; preds = %787, %777
  %789 = phi float [ 0xBFE921FB20000000, %787 ], [ %779, %777 ], !dbg !3614
  %790 = phi float [ 0.000000e+00, %787 ], [ %778, %777 ], !dbg !3614
    #dbg_value(float %790, !2791, !DIExpression(), !3614)
    #dbg_value(float %789, !2796, !DIExpression(), !3614)
  %791 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4044, !dbg !3627
  store float %29, ptr addrspace(271) %791, align 4, !dbg !3628
  %792 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4056, !dbg !3629
  store float %790, ptr addrspace(271) %792, align 4, !dbg !3630
  %793 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4060, !dbg !3631
  store float %789, ptr addrspace(271) %793, align 4, !dbg !3632
  %794 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4048, !dbg !3633
  store float 0.000000e+00, ptr addrspace(271) %794, align 4, !dbg !3634
  %795 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4052, !dbg !3635
  store float 0.000000e+00, ptr addrspace(271) %795, align 4, !dbg !3636
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 68) #8, !dbg !3637
  call void @BtlChar_SetFlag(ptr noundef %12, i32 noundef 68) #8, !dbg !3638
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 69) #8, !dbg !3639
  call void @BtlChar_SetFlag(ptr noundef %12, i32 noundef 69) #8, !dbg !3640
  call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 70) #8, !dbg !3641
  call void @BtlChar_SetFlag(ptr noundef %12, i32 noundef 70) #8, !dbg !3642
  br label %833, !dbg !3643

796:                                              ; preds = %775
  %797 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4028, !dbg !3644
  store i32 %46, ptr addrspace(271) %797, align 4, !dbg !3645
  %798 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4044, !dbg !3646
  store float %29, ptr addrspace(271) %798, align 4, !dbg !3647
  %799 = call float @BtlAtk_GetPushOnHit(ptr noundef nonnull %0) #8, !dbg !3648
    #dbg_value(float %799, !2797, !DIExpression(), !3649)
  %800 = load float, ptr addrspace(271) %798, align 4, !dbg !3650
    #dbg_value(float %800, !2800, !DIExpression(), !3649)
    #dbg_value(ptr addrspace(271) %13, !2801, !DIExpression(), !3649)
  call void @BtlMove_SetImpulseYaw(ptr noundef %12, float noundef %800, float noundef %799) #8, !dbg !3651
  %801 = and i32 %17, 256, !dbg !3652
  %802 = icmp eq i32 %801, 0, !dbg !3654
  br i1 %802, label %830, label %803, !dbg !3655

803:                                              ; preds = %796
  call void @BtlChar_SetFlag(ptr noundef %12, i32 noundef 148) #8, !dbg !3656
  %804 = call float @BtlAtk_GetLaunchAngleA(ptr noundef nonnull %0) #8, !dbg !3658
    #dbg_value(float %804, !2761, !DIExpression(), !2854)
  %805 = call float @BtlAtk_GetLaunchAngleB(ptr noundef nonnull %0) #8, !dbg !3659
    #dbg_value(float %805, !2762, !DIExpression(), !2854)
  %806 = and i32 %17, 2097152, !dbg !3660
  %807 = icmp eq i32 %806, 0, !dbg !3662
  br i1 %807, label %812, label %808, !dbg !3663

808:                                              ; preds = %803
    #dbg_value(float 0.000000e+00, !2761, !DIExpression(), !2854)
  %809 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #8, !dbg !3664
  %810 = getelementptr inbounds nuw i8, ptr %809, i64 144, !dbg !3666
  %811 = load float, ptr %810, align 4, !dbg !3667
    #dbg_value(float %811, !2762, !DIExpression(), !2854)
  br label %812, !dbg !3668

812:                                              ; preds = %808, %803
  %813 = phi float [ %811, %808 ], [ %805, %803 ], !dbg !3669
  %814 = phi float [ 0.000000e+00, %808 ], [ %804, %803 ], !dbg !3669
    #dbg_value(float %814, !2761, !DIExpression(), !2854)
    #dbg_value(float %813, !2762, !DIExpression(), !2854)
  %815 = load i32, ptr addrspace(271) %797, align 4, !dbg !3670
  %816 = icmp eq i32 %815, 0, !dbg !3672
  %817 = load float, ptr addrspace(271) %798, align 4, !dbg !3673
  %818 = fadd float %814, %817, !dbg !3673
  %819 = call float @BtlUtil_WrapAngle(float noundef %818) #8, !dbg !3673
  br i1 %816, label %822, label %820, !dbg !3674

820:                                              ; preds = %812
  %821 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4048, !dbg !3675
  store float %819, ptr addrspace(271) %821, align 4, !dbg !3677
  br label %827, !dbg !3678

822:                                              ; preds = %812
  %823 = fadd float %819, 0x400921FB40000000, !dbg !3679
  %824 = call float @BtlUtil_WrapAngle(float noundef %823) #8, !dbg !3681
  %825 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4048, !dbg !3682
  store float %824, ptr addrspace(271) %825, align 4, !dbg !3683
  %826 = fneg float %813, !dbg !3684
  br label %827

827:                                              ; preds = %822, %820
  %828 = phi float [ %813, %820 ], [ %826, %822 ]
  %829 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4052, !dbg !3673
  store float %828, ptr addrspace(271) %829, align 4, !dbg !3673
  br label %830, !dbg !3685

830:                                              ; preds = %827, %796
  %831 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4056, !dbg !3685
  store float 0.000000e+00, ptr addrspace(271) %831, align 4, !dbg !3686
  %832 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4060, !dbg !3687
  store float 0.000000e+00, ptr addrspace(271) %832, align 4, !dbg !3688
  br label %833

833:                                              ; preds = %788, %830, %774
  %834 = icmp eq i32 %16, 85, !dbg !3689
  br i1 %834, label %835, label %839, !dbg !3690

835:                                              ; preds = %833
  %836 = call i32 @BtlParam_GetFlags(ptr noundef nonnull %0) #8, !dbg !3691
  %837 = lshr i32 %836, 19, !dbg !3692
  %838 = and i32 %837, 1, !dbg !3693
    #dbg_value(i32 %838, !2802, !DIExpression(), !3694)
  br label %839, !dbg !3695

839:                                              ; preds = %833, %835
  %840 = phi i32 [ %838, %835 ], [ 0, %833 ], !dbg !3696
  %841 = getelementptr inbounds nuw i8, ptr %0, i64 4032, !dbg !3696
  store i32 %840, ptr %841, align 4, !dbg !3696
  %842 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4032, !dbg !3696
  store i32 %840, ptr addrspace(271) %842, align 4, !dbg !3696
  %843 = call i32 @BtlAtk_GetDamage(ptr noundef nonnull %0) #8, !dbg !3697
  switch i32 %221, label %846 [
    i32 20, label %844
    i32 22, label %844
    i32 37, label %844
  ], !dbg !3698

844:                                              ; preds = %839, %839, %839
  %845 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4076, !dbg !3699
  store i32 %843, ptr addrspace(271) %845, align 4, !dbg !3700
  br label %890, !dbg !3701

846:                                              ; preds = %839
    #dbg_value(i32 0, !2805, !DIExpression(), !3702)
    #dbg_value(i32 %843, !2808, !DIExpression(), !3702)
  %847 = add i32 %16, -117, !dbg !3703
  %848 = icmp ult i32 %847, 4, !dbg !3703
  br i1 %848, label %849, label %865, !dbg !3703

849:                                              ; preds = %846
  %850 = getelementptr inbounds nuw i8, ptr %0, i64 3464, !dbg !3704
  %851 = load i32, ptr %850, align 4, !dbg !3704
  %852 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 3464, !dbg !3705
  %853 = load i32, ptr addrspace(271) %852, align 4, !dbg !3705
  %854 = add i32 %851, -1, !dbg !3706
  %855 = add i32 %854, %853, !dbg !3707
  %856 = call i32 @BtlUtil_Clamp(i32 noundef %855, i32 noundef 0, i32 noundef 5) #8, !dbg !3708
    #dbg_value(i32 %856, !2812, !DIExpression(), !3709)
    #dbg_value(i32 %843, !2814, !DIExpression(), !3709)
    #dbg_value(i32 %843, !3710, !DIExpression(), !3716)
    #dbg_value(i32 %856, !3714, !DIExpression(), !3716)
    #dbg_value(i32 5, !3715, !DIExpression(), !3716)
  %857 = sext i32 %843 to i64, !dbg !3718
  %858 = sext i32 %856 to i64, !dbg !3719
  %859 = mul nsw i64 %858, %857, !dbg !3720
  %860 = sdiv i64 %859, 5, !dbg !3721
    #dbg_value(i64 %860, !3722, !DIExpression(), !3727)
  %861 = call i64 @llvm.smax.i64(i64 range(i64 -922337203255980851, 922337203685477581) %860, i64 -2147483648), !dbg !3729
  %862 = call i64 @llvm.smin.i64(i64 %861, i64 2147483647), !dbg !3729
  %863 = trunc nsw i64 %862 to i32, !dbg !3729
    #dbg_value(i32 %863, !2809, !DIExpression(), !3730)
    #dbg_value(i32 %843, !2815, !DIExpression(), !3730)
    #dbg_value(i32 %843, !3731, !DIExpression(), !3735)
    #dbg_value(i32 %863, !3734, !DIExpression(), !3735)
    #dbg_value(!DIArgList(i32 %843, i32 %863), !3722, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !3737)
  %864 = call noundef i32 @llvm.sadd.sat.i32(i32 %843, i32 %863), !dbg !3739
    #dbg_value(i32 %864, !2808, !DIExpression(), !3702)
  br label %878, !dbg !3740

865:                                              ; preds = %846
  %866 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4028, !dbg !3741
  %867 = load i32, ptr addrspace(271) %866, align 4, !dbg !3741
  %868 = icmp ne i32 %867, 0, !dbg !3743
  %869 = and i32 %17, 134217728
  %870 = icmp eq i32 %869, 0
  %871 = select i1 %868, i1 %870, i1 false, !dbg !3744
  %872 = and i32 %19, 2048
  %873 = icmp eq i32 %872, 0
  %874 = select i1 %871, i1 %873, i1 false, !dbg !3744
  br i1 %874, label %875, label %878, !dbg !3744

875:                                              ; preds = %865
  %876 = sdiv i32 %843, 5, !dbg !3745
    #dbg_value(i32 %843, !3731, !DIExpression(), !3749)
    #dbg_value(i32 %876, !3734, !DIExpression(), !3749)
    #dbg_value(!DIArgList(i32 %843, i32 %876), !3722, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !3751)
  %877 = call noundef i32 @llvm.sadd.sat.i32(i32 %843, i32 %876), !dbg !3753
    #dbg_value(i32 %877, !2808, !DIExpression(), !3702)
  br label %878, !dbg !3754

878:                                              ; preds = %865, %875, %849
  %879 = phi i32 [ %864, %849 ], [ %843, %865 ], [ %877, %875 ], !dbg !3702
    #dbg_value(i32 %879, !2808, !DIExpression(), !3702)
  switch i32 %16, label %886 [
    i32 67, label %880
    i32 68, label %880
    i32 69, label %880
    i32 70, label %880
    i32 71, label %880
    i32 62, label %881
    i32 63, label %881
    i32 64, label %881
    i32 65, label %881
    i32 66, label %881
    i32 97, label %882
    i32 98, label %882
  ], !dbg !3755

880:                                              ; preds = %878, %878, %878, %878, %878
    #dbg_value(i32 134217728, !2805, !DIExpression(), !3702)
  br label %886, !dbg !3756

881:                                              ; preds = %878, %878, %878, %878, %878
    #dbg_value(i32 67108864, !2805, !DIExpression(), !3702)
  br label %886, !dbg !3758

882:                                              ; preds = %878, %878
  %883 = getelementptr inbounds nuw i8, ptr %0, i64 3596, !dbg !3759
  %884 = load i32, ptr %883, align 4, !dbg !3759
  %885 = add nsw i32 %884, 2097152, !dbg !3760
    #dbg_value(i32 %885, !2805, !DIExpression(), !3702)
  br label %886, !dbg !3761

886:                                              ; preds = %878, %882, %881, %880
  %887 = phi i32 [ 0, %878 ], [ 134217728, %880 ], [ 67108864, %881 ], [ %885, %882 ], !dbg !3702
    #dbg_value(i32 %887, !2805, !DIExpression(), !3702)
  %888 = load i32, ptr %0, align 4, !dbg !3762
  %889 = call i32 @Port_CombatDamageFrom(ptr noundef %12, i32 noundef %879, i32 noundef %887, i32 noundef %888) #8, !dbg !3763
  br label %890

890:                                              ; preds = %886, %844
  %891 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3764
  %892 = load i32, ptr %891, align 4, !dbg !3764
  %893 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !3766
  %894 = load i32, ptr addrspace(271) %893, align 4, !dbg !3766
  call void @Port_StoryAttackContact(i32 noundef %892, i32 noundef %894, i32 noundef %16) #8, !dbg !3767
  %895 = call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 152) #8, !dbg !3768
  %896 = icmp eq i32 %895, 0, !dbg !3769
  br i1 %896, label %897, label %899, !dbg !3770

897:                                              ; preds = %890
  %898 = call i32 @BtlAtk_GetKiGain(ptr noundef nonnull %0) #8, !dbg !3771
    #dbg_value(i32 %898, !2816, !DIExpression(), !3772)
    #dbg_value(ptr %0, !2820, !DIExpression(), !3772)
  call void @BtlMember_AddKi(ptr noundef nonnull %0, i32 noundef %898) #8, !dbg !3773
  br label %899, !dbg !3774

899:                                              ; preds = %897, %890
  %900 = call i32 @BtlAtk_GetUnk10(ptr noundef nonnull %0) #8, !dbg !3775
  %901 = getelementptr inbounds nuw i8, ptr %0, i64 3456, !dbg !3776
  %902 = load i32, ptr %901, align 4, !dbg !3777
  %903 = add nsw i32 %902, %900, !dbg !3778
  %904 = call i32 @llvm.smin.i32(i32 %903, i32 100000), !dbg !3779
  store i32 %904, ptr %901, align 4, !dbg !2854
  call void @BtlChar_RaiseFirstClash(ptr noundef nonnull %0) #8, !dbg !3781
  %905 = call float @BtlAtk_GetShakeTime(ptr noundef nonnull %0) #8, !dbg !3782
  %906 = fmul float %905, 2.000000e+00, !dbg !3783
  call void @BtlChar_AddStageTimer(float noundef %906) #8, !dbg !3784
  br label %907, !dbg !3785

907:                                              ; preds = %1, %899, %155
  ret void, !dbg !3786
}

; Function Attrs: noimplicitfloat
declare !dbg !3787 dso_local float @BtlOpp_GetYaw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3788 dso_local i32 @BtlAtk_GetReactionD(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3789 dso_local i32 @BtlAtk_GetReactionE(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3790 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3791 dso_local i32 @BtlAtk_GetReactionC(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3792 dso_local i32 @BtlAtk_GetReactionG(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3793 dso_local i32 @BtlAct_TestPoweredSkill(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3794 dso_local i32 @BtlAtk_GetUnk2C(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3795 dso_local i32 @BtlAtk_GetReactionB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3796 dso_local i32 @BtlObjAnim_QueryEvent(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3800 dso_local i32 @BtlAtk_GetReaction(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3801 dso_local i32 @BtlAtk_GetReactionF(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3802 dso_local i32 @Port_StoryPunchArmor(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3803 dso_local float @BtlAtk_GetPushOnHit(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3804 dso_local void @Port_GrabRecoil(i32 noundef, i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3808 dso_local i32 @BtlAtk_GetReactionSub(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3809 dso_local i32 @BtlChar_TestMemberUnk70(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3810 dso_local float @BtlParam_GetHitReactScale(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3811 dso_local i32 @BtlAtk_GetHitFxKind(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3812 dso_local float @BtlAtk_GetShakePower(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3813 dso_local float @BtlAtk_GetShakeTime(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3814 dso_local void @BtlMove_AimVerticalAtOpponent(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3815 dso_local float @BtlAtk_GetLaunchAngleA(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3816 dso_local float @BtlAtk_GetLaunchAngleB(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3817 dso_local i32 @BtlAtk_GetDamage(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3818 dso_local i32 @BtlUtil_Clamp(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3821 dso_local void @Port_StoryAttackContact(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3824 dso_local i32 @BtlAtk_GetKiGain(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3825 dso_local void @BtlMember_AddKi(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3826 dso_local i32 @BtlAtk_GetUnk10(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3827 dso_local void @BtlChar_RaiseFirstClash(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3828 dso_local void @BtlChar_AddStageTimer(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlColl_Update() local_unnamed_addr #0 !dbg !3831 {
    #dbg_value(i32 0, !3833, !DIExpression(), !3835)
  %1 = tail call i32 @BtlChar_GetCount() #8, !dbg !3836
  %2 = icmp sgt i32 %1, 0, !dbg !3838
  br i1 %2, label %3, label %9, !dbg !3839

3:                                                ; preds = %0, %3
  %4 = phi i32 [ %6, %3 ], [ 0, %0 ]
    #dbg_value(i32 %4, !3833, !DIExpression(), !3835)
  %5 = tail call ptr @BtlChar_Get(i32 noundef %4) #8, !dbg !3840
  tail call void @BtlHit_BeginFrame(ptr noundef %5) #9, !dbg !3842
  %6 = add nuw nsw i32 %4, 1, !dbg !3843
    #dbg_value(i32 %6, !3833, !DIExpression(), !3835)
  %7 = tail call i32 @BtlChar_GetCount() #8, !dbg !3836
  %8 = icmp slt i32 %6, %7, !dbg !3844
  br i1 %8, label %3, label %9, !dbg !3845, !llvm.loop !3846

9:                                                ; preds = %3, %0
  %10 = tail call i32 @BtlHit_CheckClash() #9, !dbg !3849
  %11 = icmp eq i32 %10, 0, !dbg !3851
  br i1 %11, label %12, label %34, !dbg !3852

12:                                               ; preds = %9
  %13 = tail call i32 @BtlHit_CheckRush() #9, !dbg !3853
  %14 = icmp eq i32 %13, 0, !dbg !3855
  br i1 %14, label %15, label %34, !dbg !3856

15:                                               ; preds = %12
  tail call void @BtlHit_CheckProximityAll() #9, !dbg !3857
    #dbg_value(i32 0, !3833, !DIExpression(), !3835)
  %16 = tail call i32 @BtlChar_GetCount() #8, !dbg !3859
  %17 = icmp sgt i32 %16, 0, !dbg !3861
  br i1 %17, label %18, label %25, !dbg !3862

18:                                               ; preds = %15, %18
  %19 = phi i32 [ %22, %18 ], [ 0, %15 ]
    #dbg_value(i32 %19, !3833, !DIExpression(), !3835)
  %20 = tail call ptr @BtlChar_Get(i32 noundef %19) #8, !dbg !3863
    #dbg_value(ptr addrspace(271) poison, !3834, !DIExpression(), !3835)
    #dbg_value(ptr %20, !3865, !DIExpression(), !3868)
  %21 = getelementptr inbounds nuw i8, ptr %20, i64 3904, !dbg !3870
  store i32 -1, ptr %21, align 4, !dbg !3871
  tail call void @BtlHit_TestHit(ptr noundef %20) #9, !dbg !3872
  %22 = add nuw nsw i32 %19, 1, !dbg !3873
    #dbg_value(i32 %22, !3833, !DIExpression(), !3835)
  %23 = tail call i32 @BtlChar_GetCount() #8, !dbg !3859
  %24 = icmp slt i32 %22, %23, !dbg !3874
  br i1 %24, label %18, label %25, !dbg !3875, !llvm.loop !3876

25:                                               ; preds = %18, %15
  tail call void @BtlHit_ResolveTrades() #9, !dbg !3879
    #dbg_value(i32 0, !3833, !DIExpression(), !3835)
  %26 = tail call i32 @BtlChar_GetCount() #8, !dbg !3880
  %27 = icmp sgt i32 %26, 0, !dbg !3882
  br i1 %27, label %28, label %34, !dbg !3883

28:                                               ; preds = %25, %28
  %29 = phi i32 [ %31, %28 ], [ 0, %25 ]
    #dbg_value(i32 %29, !3833, !DIExpression(), !3835)
  %30 = tail call ptr @BtlChar_Get(i32 noundef %29) #8, !dbg !3884
  tail call void @BtlHit_ApplyHit(ptr noundef %30) #9, !dbg !3886
  %31 = add nuw nsw i32 %29, 1, !dbg !3887
    #dbg_value(i32 %31, !3833, !DIExpression(), !3835)
  %32 = tail call i32 @BtlChar_GetCount() #8, !dbg !3880
  %33 = icmp slt i32 %31, %32, !dbg !3888
  br i1 %33, label %28, label %34, !dbg !3889, !llvm.loop !3890

34:                                               ; preds = %28, %25, %12, %9
  ret void, !dbg !3893
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlColl_UpdateFrozen(ptr noundef writeonly captures(none) initializes((3904, 3908)) %0) local_unnamed_addr #5 !dbg !3866 {
    #dbg_value(ptr %0, !3865, !DIExpression(), !3894)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 3904, !dbg !3895
  store i32 -1, ptr %2, align 4, !dbg !3896
  ret void, !dbg !3897
}

; Function Attrs: noimplicitfloat
declare !dbg !3898 dso_local i32 @Battle_GetMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3899 dso_local i32 @BtlSeq_GetState() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3900 dso_local i32 @Port_VanishPathsReady() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3901 dso_local void @BtlCharApi_GetPos(i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3904 dso_local float @Port_sqrtf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3908 dso_local float @BtlCharApi_GetGroundY(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @Blood_Color(i32 noundef %0, ptr noundef nonnull writeonly captures(none) %1, ptr noundef nonnull writeonly captures(none) %2, ptr noundef nonnull writeonly captures(none) %3) unnamed_addr #0 !dbg !3909 {
    #dbg_value(i32 %0, !3914, !DIExpression(), !3922)
    #dbg_value(ptr %1, !3915, !DIExpression(), !3922)
    #dbg_value(ptr %2, !3916, !DIExpression(), !3922)
    #dbg_value(ptr %3, !3917, !DIExpression(), !3922)
  %5 = tail call ptr @Port_CharaName(i32 noundef %0) #8, !dbg !3923
    #dbg_value(ptr %5, !3918, !DIExpression(), !3922)
    #dbg_value(i32 172, !3919, !DIExpression(), !3922)
    #dbg_value(i32 22, !3920, !DIExpression(), !3922)
    #dbg_value(i32 28, !3921, !DIExpression(), !3922)
  %6 = icmp eq ptr %5, null, !dbg !3924
  br i1 %6, label %323, label %7, !dbg !3926

7:                                                ; preds = %4
    #dbg_value(i64 poison, !3220, !DIExpression(), !3927)
  %8 = load i8, ptr %5, align 1, !dbg !3931
  %9 = icmp eq i8 %8, 0, !dbg !3933
  br i1 %9, label %268, label %15, !dbg !3934

10:                                               ; preds = %15, %25, %29, %36, %40, %47, %51, %58, %62, %69, %73
    #dbg_value(i64 %17, !3213, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3927)
  %11 = add i64 %17, 1, !dbg !3935
    #dbg_value(i64 %11, !3213, !DIExpression(), !3927)
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 %11, !dbg !3936
  %13 = load i8, ptr %12, align 1, !dbg !3936
  %14 = icmp eq i8 %13, 0, !dbg !3937
  br i1 %14, label %85, label %15, !dbg !3938, !llvm.loop !3939

15:                                               ; preds = %7, %10
  %16 = phi i8 [ %13, %10 ], [ %8, %7 ], !dbg !3942
  %17 = phi i64 [ %11, %10 ], [ 0, %7 ]
  %18 = getelementptr inbounds nuw i8, ptr %5, i64 %17, !dbg !3943
    #dbg_value(i64 %17, !3213, !DIExpression(), !3927)
    #dbg_value(i64 0, !3223, !DIExpression(), !3944)
  %19 = zext i8 %16 to i32, !dbg !3945
    #dbg_value(i32 %19, !3240, !DIExpression(), !3946)
  %20 = add i8 %16, -65, !dbg !3948
  %21 = icmp ult i8 %20, 26, !dbg !3948
  %22 = add nuw nsw i32 %19, 32, !dbg !3948
  %23 = select i1 %21, i32 %22, i32 %19, !dbg !3948
    #dbg_value(i32 90, !3240, !DIExpression(), !3949)
  %24 = icmp eq i32 %23, 122, !dbg !3951
  br i1 %24, label %25, label %10, !dbg !3952

25:                                               ; preds = %15
    #dbg_value(i64 1, !3223, !DIExpression(), !3944)
  %26 = getelementptr i8, ptr %18, i64 1, !dbg !3942
  %27 = load i8, ptr %26, align 1, !dbg !3942
  %28 = icmp eq i8 %27, 0, !dbg !3953
  br i1 %28, label %10, label %29, !dbg !3954

29:                                               ; preds = %25
  %30 = zext i8 %27 to i32, !dbg !3945
    #dbg_value(i32 %30, !3240, !DIExpression(), !3946)
  %31 = add i8 %27, -65, !dbg !3955
  %32 = icmp ult i8 %31, 26, !dbg !3955
  %33 = add nuw nsw i32 %30, 32, !dbg !3955
  %34 = select i1 %32, i32 %33, i32 %30, !dbg !3955
    #dbg_value(i32 97, !3240, !DIExpression(), !3949)
  %35 = icmp eq i32 %34, 97, !dbg !3951
  br i1 %35, label %36, label %10, !dbg !3956

36:                                               ; preds = %29
    #dbg_value(i64 2, !3223, !DIExpression(), !3944)
  %37 = getelementptr i8, ptr %18, i64 2, !dbg !3942
  %38 = load i8, ptr %37, align 1, !dbg !3942
  %39 = icmp eq i8 %38, 0, !dbg !3957
  br i1 %39, label %10, label %40, !dbg !3958

40:                                               ; preds = %36
  %41 = zext i8 %38 to i32, !dbg !3945
    #dbg_value(i32 %41, !3240, !DIExpression(), !3946)
  %42 = add i8 %38, -65, !dbg !3959
  %43 = icmp ult i8 %42, 26, !dbg !3959
  %44 = add nuw nsw i32 %41, 32, !dbg !3959
  %45 = select i1 %43, i32 %44, i32 %41, !dbg !3959
    #dbg_value(i32 114, !3240, !DIExpression(), !3949)
  %46 = icmp eq i32 %45, 114, !dbg !3951
  br i1 %46, label %47, label %10, !dbg !3960

47:                                               ; preds = %40
    #dbg_value(i64 3, !3223, !DIExpression(), !3944)
  %48 = getelementptr i8, ptr %18, i64 3, !dbg !3942
  %49 = load i8, ptr %48, align 1, !dbg !3942
  %50 = icmp eq i8 %49, 0, !dbg !3961
  br i1 %50, label %10, label %51, !dbg !3962

51:                                               ; preds = %47
  %52 = zext i8 %49 to i32, !dbg !3945
    #dbg_value(i32 %52, !3240, !DIExpression(), !3946)
  %53 = add i8 %49, -65, !dbg !3963
  %54 = icmp ult i8 %53, 26, !dbg !3963
  %55 = add nuw nsw i32 %52, 32, !dbg !3963
  %56 = select i1 %54, i32 %55, i32 %52, !dbg !3963
    #dbg_value(i32 98, !3240, !DIExpression(), !3949)
  %57 = icmp eq i32 %56, 98, !dbg !3951
  br i1 %57, label %58, label %10, !dbg !3964

58:                                               ; preds = %51
    #dbg_value(i64 4, !3223, !DIExpression(), !3944)
  %59 = getelementptr i8, ptr %18, i64 4, !dbg !3942
  %60 = load i8, ptr %59, align 1, !dbg !3942
  %61 = icmp eq i8 %60, 0, !dbg !3965
  br i1 %61, label %10, label %62, !dbg !3966

62:                                               ; preds = %58
  %63 = zext i8 %60 to i32, !dbg !3945
    #dbg_value(i32 %63, !3240, !DIExpression(), !3946)
  %64 = add i8 %60, -65, !dbg !3967
  %65 = icmp ult i8 %64, 26, !dbg !3967
  %66 = add nuw nsw i32 %63, 32, !dbg !3967
  %67 = select i1 %65, i32 %66, i32 %63, !dbg !3967
    #dbg_value(i32 111, !3240, !DIExpression(), !3949)
  %68 = icmp eq i32 %67, 111, !dbg !3951
  br i1 %68, label %69, label %10, !dbg !3968

69:                                               ; preds = %62
    #dbg_value(i64 5, !3223, !DIExpression(), !3944)
  %70 = getelementptr i8, ptr %18, i64 5, !dbg !3942
  %71 = load i8, ptr %70, align 1, !dbg !3942
  %72 = icmp eq i8 %71, 0, !dbg !3969
  br i1 %72, label %10, label %73, !dbg !3970

73:                                               ; preds = %69
  %74 = zext i8 %71 to i32, !dbg !3945
    #dbg_value(i32 %74, !3240, !DIExpression(), !3946)
  %75 = add i8 %71, -65, !dbg !3971
  %76 = icmp ult i8 %75, 26, !dbg !3971
  %77 = add nuw nsw i32 %74, 32, !dbg !3971
  %78 = select i1 %76, i32 %77, i32 %74, !dbg !3971
    #dbg_value(i32 110, !3240, !DIExpression(), !3949)
  %79 = icmp eq i32 %78, 110, !dbg !3951
  br i1 %79, label %323, label %10, !dbg !3972

80:                                               ; preds = %85, %95, %99, %106, %110, %117, %121, %128, %132, %139, %143
    #dbg_value(i64 %87, !3213, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3973)
  %81 = add i64 %87, 1, !dbg !3975
    #dbg_value(i64 %81, !3213, !DIExpression(), !3973)
  %82 = getelementptr inbounds nuw i8, ptr %5, i64 %81, !dbg !3976
  %83 = load i8, ptr %82, align 1, !dbg !3976
  %84 = icmp eq i8 %83, 0, !dbg !3977
  br i1 %84, label %155, label %85, !dbg !3978, !llvm.loop !3979

85:                                               ; preds = %10, %80
  %86 = phi i8 [ %83, %80 ], [ %8, %10 ], !dbg !3982
  %87 = phi i64 [ %81, %80 ], [ 0, %10 ]
  %88 = getelementptr inbounds nuw i8, ptr %5, i64 %87, !dbg !3983
    #dbg_value(i64 %87, !3213, !DIExpression(), !3973)
    #dbg_value(i64 0, !3223, !DIExpression(), !3984)
  %89 = zext i8 %86 to i32, !dbg !3985
    #dbg_value(i32 %89, !3240, !DIExpression(), !3986)
  %90 = add i8 %86, -65, !dbg !3988
  %91 = icmp ult i8 %90, 26, !dbg !3988
  %92 = add nuw nsw i32 %89, 32, !dbg !3988
  %93 = select i1 %91, i32 %92, i32 %89, !dbg !3988
    #dbg_value(i32 68, !3240, !DIExpression(), !3989)
  %94 = icmp eq i32 %93, 100, !dbg !3991
  br i1 %94, label %95, label %80, !dbg !3992

95:                                               ; preds = %85
    #dbg_value(i64 1, !3223, !DIExpression(), !3984)
  %96 = getelementptr i8, ptr %88, i64 1, !dbg !3982
  %97 = load i8, ptr %96, align 1, !dbg !3982
  %98 = icmp eq i8 %97, 0, !dbg !3993
  br i1 %98, label %80, label %99, !dbg !3994

99:                                               ; preds = %95
  %100 = zext i8 %97 to i32, !dbg !3985
    #dbg_value(i32 %100, !3240, !DIExpression(), !3986)
  %101 = add i8 %97, -65, !dbg !3995
  %102 = icmp ult i8 %101, 26, !dbg !3995
  %103 = add nuw nsw i32 %100, 32, !dbg !3995
  %104 = select i1 %102, i32 %103, i32 %100, !dbg !3995
    #dbg_value(i32 97, !3240, !DIExpression(), !3989)
  %105 = icmp eq i32 %104, 97, !dbg !3991
  br i1 %105, label %106, label %80, !dbg !3996

106:                                              ; preds = %99
    #dbg_value(i64 2, !3223, !DIExpression(), !3984)
  %107 = getelementptr i8, ptr %88, i64 2, !dbg !3982
  %108 = load i8, ptr %107, align 1, !dbg !3982
  %109 = icmp eq i8 %108, 0, !dbg !3997
  br i1 %109, label %80, label %110, !dbg !3998

110:                                              ; preds = %106
  %111 = zext i8 %108 to i32, !dbg !3985
    #dbg_value(i32 %111, !3240, !DIExpression(), !3986)
  %112 = add i8 %108, -65, !dbg !3999
  %113 = icmp ult i8 %112, 26, !dbg !3999
  %114 = add nuw nsw i32 %111, 32, !dbg !3999
  %115 = select i1 %113, i32 %114, i32 %111, !dbg !3999
    #dbg_value(i32 98, !3240, !DIExpression(), !3989)
  %116 = icmp eq i32 %115, 98, !dbg !3991
  br i1 %116, label %117, label %80, !dbg !4000

117:                                              ; preds = %110
    #dbg_value(i64 3, !3223, !DIExpression(), !3984)
  %118 = getelementptr i8, ptr %88, i64 3, !dbg !3982
  %119 = load i8, ptr %118, align 1, !dbg !3982
  %120 = icmp eq i8 %119, 0, !dbg !4001
  br i1 %120, label %80, label %121, !dbg !4002

121:                                              ; preds = %117
  %122 = zext i8 %119 to i32, !dbg !3985
    #dbg_value(i32 %122, !3240, !DIExpression(), !3986)
  %123 = add i8 %119, -65, !dbg !4003
  %124 = icmp ult i8 %123, 26, !dbg !4003
  %125 = add nuw nsw i32 %122, 32, !dbg !4003
  %126 = select i1 %124, i32 %125, i32 %122, !dbg !4003
    #dbg_value(i32 117, !3240, !DIExpression(), !3989)
  %127 = icmp eq i32 %126, 117, !dbg !3991
  br i1 %127, label %128, label %80, !dbg !4004

128:                                              ; preds = %121
    #dbg_value(i64 4, !3223, !DIExpression(), !3984)
  %129 = getelementptr i8, ptr %88, i64 4, !dbg !3982
  %130 = load i8, ptr %129, align 1, !dbg !3982
  %131 = icmp eq i8 %130, 0, !dbg !4005
  br i1 %131, label %80, label %132, !dbg !4006

132:                                              ; preds = %128
  %133 = zext i8 %130 to i32, !dbg !3985
    #dbg_value(i32 %133, !3240, !DIExpression(), !3986)
  %134 = add i8 %130, -65, !dbg !4007
  %135 = icmp ult i8 %134, 26, !dbg !4007
  %136 = add nuw nsw i32 %133, 32, !dbg !4007
  %137 = select i1 %135, i32 %136, i32 %133, !dbg !4007
    #dbg_value(i32 114, !3240, !DIExpression(), !3989)
  %138 = icmp eq i32 %137, 114, !dbg !3991
  br i1 %138, label %139, label %80, !dbg !4008

139:                                              ; preds = %132
    #dbg_value(i64 5, !3223, !DIExpression(), !3984)
  %140 = getelementptr i8, ptr %88, i64 5, !dbg !3982
  %141 = load i8, ptr %140, align 1, !dbg !3982
  %142 = icmp eq i8 %141, 0, !dbg !4009
  br i1 %142, label %80, label %143, !dbg !4010

143:                                              ; preds = %139
  %144 = zext i8 %141 to i32, !dbg !3985
    #dbg_value(i32 %144, !3240, !DIExpression(), !3986)
  %145 = add i8 %141, -65, !dbg !4011
  %146 = icmp ult i8 %145, 26, !dbg !4011
  %147 = add nuw nsw i32 %144, 32, !dbg !4011
  %148 = select i1 %146, i32 %147, i32 %144, !dbg !4011
    #dbg_value(i32 97, !3240, !DIExpression(), !3989)
  %149 = icmp eq i32 %148, 97, !dbg !3991
  br i1 %149, label %323, label %80, !dbg !4012

150:                                              ; preds = %155, %165, %169, %176, %180, %187, %191, %198, %202
    #dbg_value(i64 %157, !3213, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4013)
  %151 = add i64 %157, 1, !dbg !4015
    #dbg_value(i64 %151, !3213, !DIExpression(), !4013)
  %152 = getelementptr inbounds nuw i8, ptr %5, i64 %151, !dbg !4016
  %153 = load i8, ptr %152, align 1, !dbg !4016
  %154 = icmp eq i8 %153, 0, !dbg !4017
  br i1 %154, label %214, label %155, !dbg !4018, !llvm.loop !4019

155:                                              ; preds = %80, %150
  %156 = phi i8 [ %153, %150 ], [ %8, %80 ], !dbg !4022
  %157 = phi i64 [ %151, %150 ], [ 0, %80 ]
  %158 = getelementptr inbounds nuw i8, ptr %5, i64 %157, !dbg !4023
    #dbg_value(i64 %157, !3213, !DIExpression(), !4013)
    #dbg_value(i64 0, !3223, !DIExpression(), !4024)
  %159 = zext i8 %156 to i32, !dbg !4025
    #dbg_value(i32 %159, !3240, !DIExpression(), !4026)
  %160 = add i8 %156, -65, !dbg !4028
  %161 = icmp ult i8 %160, 26, !dbg !4028
  %162 = add nuw nsw i32 %159, 32, !dbg !4028
  %163 = select i1 %161, i32 %162, i32 %159, !dbg !4028
    #dbg_value(i32 71, !3240, !DIExpression(), !4029)
  %164 = icmp eq i32 %163, 103, !dbg !4031
  br i1 %164, label %165, label %150, !dbg !4032

165:                                              ; preds = %155
    #dbg_value(i64 1, !3223, !DIExpression(), !4024)
  %166 = getelementptr i8, ptr %158, i64 1, !dbg !4022
  %167 = load i8, ptr %166, align 1, !dbg !4022
  %168 = icmp eq i8 %167, 0, !dbg !4033
  br i1 %168, label %150, label %169, !dbg !4034

169:                                              ; preds = %165
  %170 = zext i8 %167 to i32, !dbg !4025
    #dbg_value(i32 %170, !3240, !DIExpression(), !4026)
  %171 = add i8 %167, -65, !dbg !4035
  %172 = icmp ult i8 %171, 26, !dbg !4035
  %173 = add nuw nsw i32 %170, 32, !dbg !4035
  %174 = select i1 %172, i32 %173, i32 %170, !dbg !4035
    #dbg_value(i32 105, !3240, !DIExpression(), !4029)
  %175 = icmp eq i32 %174, 105, !dbg !4031
  br i1 %175, label %176, label %150, !dbg !4036

176:                                              ; preds = %169
    #dbg_value(i64 2, !3223, !DIExpression(), !4024)
  %177 = getelementptr i8, ptr %158, i64 2, !dbg !4022
  %178 = load i8, ptr %177, align 1, !dbg !4022
  %179 = icmp eq i8 %178, 0, !dbg !4037
  br i1 %179, label %150, label %180, !dbg !4038

180:                                              ; preds = %176
  %181 = zext i8 %178 to i32, !dbg !4025
    #dbg_value(i32 %181, !3240, !DIExpression(), !4026)
  %182 = add i8 %178, -65, !dbg !4039
  %183 = icmp ult i8 %182, 26, !dbg !4039
  %184 = add nuw nsw i32 %181, 32, !dbg !4039
  %185 = select i1 %183, i32 %184, i32 %181, !dbg !4039
    #dbg_value(i32 110, !3240, !DIExpression(), !4029)
  %186 = icmp eq i32 %185, 110, !dbg !4031
  br i1 %186, label %187, label %150, !dbg !4040

187:                                              ; preds = %180
    #dbg_value(i64 3, !3223, !DIExpression(), !4024)
  %188 = getelementptr i8, ptr %158, i64 3, !dbg !4022
  %189 = load i8, ptr %188, align 1, !dbg !4022
  %190 = icmp eq i8 %189, 0, !dbg !4041
  br i1 %190, label %150, label %191, !dbg !4042

191:                                              ; preds = %187
  %192 = zext i8 %189 to i32, !dbg !4025
    #dbg_value(i32 %192, !3240, !DIExpression(), !4026)
  %193 = add i8 %189, -65, !dbg !4043
  %194 = icmp ult i8 %193, 26, !dbg !4043
  %195 = add nuw nsw i32 %192, 32, !dbg !4043
  %196 = select i1 %194, i32 %195, i32 %192, !dbg !4043
    #dbg_value(i32 121, !3240, !DIExpression(), !4029)
  %197 = icmp eq i32 %196, 121, !dbg !4031
  br i1 %197, label %198, label %150, !dbg !4044

198:                                              ; preds = %191
    #dbg_value(i64 4, !3223, !DIExpression(), !4024)
  %199 = getelementptr i8, ptr %158, i64 4, !dbg !4022
  %200 = load i8, ptr %199, align 1, !dbg !4022
  %201 = icmp eq i8 %200, 0, !dbg !4045
  br i1 %201, label %150, label %202, !dbg !4046

202:                                              ; preds = %198
  %203 = zext i8 %200 to i32, !dbg !4025
    #dbg_value(i32 %203, !3240, !DIExpression(), !4026)
  %204 = add i8 %200, -65, !dbg !4047
  %205 = icmp ult i8 %204, 26, !dbg !4047
  %206 = add nuw nsw i32 %203, 32, !dbg !4047
  %207 = select i1 %205, i32 %206, i32 %203, !dbg !4047
    #dbg_value(i32 117, !3240, !DIExpression(), !4029)
  %208 = icmp eq i32 %207, 117, !dbg !4031
  br i1 %208, label %323, label %150, !dbg !4048

209:                                              ; preds = %214, %224, %228, %235, %239, %246, %250, %257, %261
    #dbg_value(i64 %216, !3213, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4049)
  %210 = add i64 %216, 1, !dbg !4051
    #dbg_value(i64 %210, !3213, !DIExpression(), !4049)
  %211 = getelementptr inbounds nuw i8, ptr %5, i64 %210, !dbg !4052
  %212 = load i8, ptr %211, align 1, !dbg !4052
  %213 = icmp eq i8 %212, 0, !dbg !4053
  br i1 %213, label %268, label %214, !dbg !4054, !llvm.loop !4055

214:                                              ; preds = %150, %209
  %215 = phi i8 [ %212, %209 ], [ %8, %150 ], !dbg !4058
  %216 = phi i64 [ %210, %209 ], [ 0, %150 ]
  %217 = getelementptr inbounds nuw i8, ptr %5, i64 %216, !dbg !4059
    #dbg_value(i64 %216, !3213, !DIExpression(), !4049)
    #dbg_value(i64 0, !3223, !DIExpression(), !4060)
  %218 = zext i8 %215 to i32, !dbg !4061
    #dbg_value(i32 %218, !3240, !DIExpression(), !4062)
  %219 = add i8 %215, -65, !dbg !4064
  %220 = icmp ult i8 %219, 26, !dbg !4064
  %221 = add nuw nsw i32 %218, 32, !dbg !4064
  %222 = select i1 %220, i32 %221, i32 %218, !dbg !4064
    #dbg_value(i32 71, !3240, !DIExpression(), !4065)
  %223 = icmp eq i32 %222, 103, !dbg !4067
  br i1 %223, label %224, label %209, !dbg !4068

224:                                              ; preds = %214
    #dbg_value(i64 1, !3223, !DIExpression(), !4060)
  %225 = getelementptr i8, ptr %217, i64 1, !dbg !4058
  %226 = load i8, ptr %225, align 1, !dbg !4058
  %227 = icmp eq i8 %226, 0, !dbg !4069
  br i1 %227, label %209, label %228, !dbg !4070

228:                                              ; preds = %224
  %229 = zext i8 %226 to i32, !dbg !4061
    #dbg_value(i32 %229, !3240, !DIExpression(), !4062)
  %230 = add i8 %226, -65, !dbg !4071
  %231 = icmp ult i8 %230, 26, !dbg !4071
  %232 = add nuw nsw i32 %229, 32, !dbg !4071
  %233 = select i1 %231, i32 %232, i32 %229, !dbg !4071
    #dbg_value(i32 117, !3240, !DIExpression(), !4065)
  %234 = icmp eq i32 %233, 117, !dbg !4067
  br i1 %234, label %235, label %209, !dbg !4072

235:                                              ; preds = %228
    #dbg_value(i64 2, !3223, !DIExpression(), !4060)
  %236 = getelementptr i8, ptr %217, i64 2, !dbg !4058
  %237 = load i8, ptr %236, align 1, !dbg !4058
  %238 = icmp eq i8 %237, 0, !dbg !4073
  br i1 %238, label %209, label %239, !dbg !4074

239:                                              ; preds = %235
  %240 = zext i8 %237 to i32, !dbg !4061
    #dbg_value(i32 %240, !3240, !DIExpression(), !4062)
  %241 = add i8 %237, -65, !dbg !4075
  %242 = icmp ult i8 %241, 26, !dbg !4075
  %243 = add nuw nsw i32 %240, 32, !dbg !4075
  %244 = select i1 %242, i32 %243, i32 %240, !dbg !4075
    #dbg_value(i32 108, !3240, !DIExpression(), !4065)
  %245 = icmp eq i32 %244, 108, !dbg !4067
  br i1 %245, label %246, label %209, !dbg !4076

246:                                              ; preds = %239
    #dbg_value(i64 3, !3223, !DIExpression(), !4060)
  %247 = getelementptr i8, ptr %217, i64 3, !dbg !4058
  %248 = load i8, ptr %247, align 1, !dbg !4058
  %249 = icmp eq i8 %248, 0, !dbg !4077
  br i1 %249, label %209, label %250, !dbg !4078

250:                                              ; preds = %246
  %251 = zext i8 %248 to i32, !dbg !4061
    #dbg_value(i32 %251, !3240, !DIExpression(), !4062)
  %252 = add i8 %248, -65, !dbg !4079
  %253 = icmp ult i8 %252, 26, !dbg !4079
  %254 = add nuw nsw i32 %251, 32, !dbg !4079
  %255 = select i1 %253, i32 %254, i32 %251, !dbg !4079
    #dbg_value(i32 100, !3240, !DIExpression(), !4065)
  %256 = icmp eq i32 %255, 100, !dbg !4067
  br i1 %256, label %257, label %209, !dbg !4080

257:                                              ; preds = %250
    #dbg_value(i64 4, !3223, !DIExpression(), !4060)
  %258 = getelementptr i8, ptr %217, i64 4, !dbg !4058
  %259 = load i8, ptr %258, align 1, !dbg !4058
  %260 = icmp eq i8 %259, 0, !dbg !4081
  br i1 %260, label %209, label %261, !dbg !4082

261:                                              ; preds = %257
  %262 = zext i8 %259 to i32, !dbg !4061
    #dbg_value(i32 %262, !3240, !DIExpression(), !4062)
  %263 = add i8 %259, -65, !dbg !4083
  %264 = icmp ult i8 %263, 26, !dbg !4083
  %265 = add nuw nsw i32 %262, 32, !dbg !4083
  %266 = select i1 %264, i32 %265, i32 %262, !dbg !4083
    #dbg_value(i32 111, !3240, !DIExpression(), !4065)
  %267 = icmp eq i32 %266, 111, !dbg !4067
  br i1 %267, label %323, label %209, !dbg !4084

268:                                              ; preds = %209, %7
  %269 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.33) #9, !dbg !4085
  %270 = icmp eq i32 %269, 0, !dbg !4086
  br i1 %270, label %271, label %323, !dbg !4087

271:                                              ; preds = %268
  %272 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.34) #9, !dbg !4088
  %273 = icmp eq i32 %272, 0, !dbg !4090
  br i1 %273, label %274, label %323, !dbg !4091

274:                                              ; preds = %271
  %275 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.35) #9, !dbg !4092
  %276 = icmp eq i32 %275, 0, !dbg !4094
  br i1 %276, label %277, label %323, !dbg !4095

277:                                              ; preds = %274
  %278 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.36) #9, !dbg !4096
  %279 = icmp eq i32 %278, 0, !dbg !4098
  br i1 %279, label %280, label %323, !dbg !4099

280:                                              ; preds = %277
  %281 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.37) #9, !dbg !4100
  %282 = icmp eq i32 %281, 0, !dbg !4102
  br i1 %282, label %283, label %322, !dbg !4103

283:                                              ; preds = %280
  %284 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.38) #9, !dbg !4104
  %285 = icmp eq i32 %284, 0, !dbg !4105
  br i1 %285, label %286, label %322, !dbg !4106

286:                                              ; preds = %283
  %287 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.39) #9, !dbg !4107
  %288 = icmp eq i32 %287, 0, !dbg !4108
  br i1 %288, label %289, label %322, !dbg !4109

289:                                              ; preds = %286
  %290 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.40) #9, !dbg !4110
  %291 = icmp eq i32 %290, 0, !dbg !4111
  br i1 %291, label %292, label %322, !dbg !4112

292:                                              ; preds = %289
  %293 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.41) #9, !dbg !4113
  %294 = icmp eq i32 %293, 0, !dbg !4114
  br i1 %294, label %295, label %322, !dbg !4115

295:                                              ; preds = %292
  %296 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.42) #9, !dbg !4116
  %297 = icmp eq i32 %296, 0, !dbg !4117
  br i1 %297, label %298, label %322, !dbg !4118

298:                                              ; preds = %295
  %299 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.43) #9, !dbg !4119
  %300 = icmp eq i32 %299, 0, !dbg !4120
  br i1 %300, label %301, label %322, !dbg !4121

301:                                              ; preds = %298
  %302 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.44) #9, !dbg !4122
  %303 = icmp eq i32 %302, 0, !dbg !4123
  br i1 %303, label %304, label %322, !dbg !4124

304:                                              ; preds = %301
  %305 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.45) #9, !dbg !4125
  %306 = icmp eq i32 %305, 0, !dbg !4126
  br i1 %306, label %307, label %322, !dbg !4127

307:                                              ; preds = %304
  %308 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.46) #9, !dbg !4128
  %309 = icmp eq i32 %308, 0, !dbg !4129
  br i1 %309, label %310, label %322, !dbg !4130

310:                                              ; preds = %307
  %311 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.47) #9, !dbg !4131
  %312 = icmp eq i32 %311, 0, !dbg !4132
  br i1 %312, label %313, label %322, !dbg !4133

313:                                              ; preds = %310
  %314 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.48) #9, !dbg !4134
  %315 = icmp eq i32 %314, 0, !dbg !4135
  br i1 %315, label %316, label %322, !dbg !4136

316:                                              ; preds = %313
  %317 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.49) #9, !dbg !4137
  %318 = icmp eq i32 %317, 0, !dbg !4138
  br i1 %318, label %319, label %322, !dbg !4139

319:                                              ; preds = %316
  %320 = tail call fastcc i32 @blood_has(ptr noundef %5, ptr noundef nonnull @.str.50) #9, !dbg !4140
  %321 = icmp eq i32 %320, 0, !dbg !4141
  br i1 %321, label %323, label %322, !dbg !4142

322:                                              ; preds = %319, %316, %313, %310, %307, %304, %301, %298, %295, %292, %289, %286, %283, %280
    #dbg_value(i32 176, !3919, !DIExpression(), !3922)
    #dbg_value(i32 64, !3920, !DIExpression(), !3922)
    #dbg_value(i32 202, !3921, !DIExpression(), !3922)
  br label %323, !dbg !4143

323:                                              ; preds = %73, %143, %202, %261, %4, %322, %319, %268, %271, %274, %277
  %324 = phi i32 [ 172, %4 ], [ 124, %277 ], [ 255, %271 ], [ 62, %274 ], [ 176, %322 ], [ 172, %319 ], [ 198, %268 ], [ 198, %202 ], [ 198, %143 ], [ 198, %261 ], [ 198, %73 ], !dbg !3922
  %325 = phi i32 [ 22, %4 ], [ 44, %277 ], [ 92, %271 ], [ 96, %274 ], [ 64, %322 ], [ 22, %319 ], [ 126, %268 ], [ 126, %202 ], [ 126, %143 ], [ 126, %261 ], [ 126, %73 ], !dbg !3922
  %326 = phi i32 [ 28, %4 ], [ 158, %277 ], [ 176, %271 ], [ 204, %274 ], [ 202, %322 ], [ 28, %319 ], [ 226, %268 ], [ 226, %202 ], [ 226, %143 ], [ 226, %261 ], [ 226, %73 ], !dbg !3922
    #dbg_value(i32 %326, !3921, !DIExpression(), !3922)
    #dbg_value(i32 %325, !3920, !DIExpression(), !3922)
    #dbg_value(i32 %324, !3919, !DIExpression(), !3922)
  store i32 %324, ptr %1, align 4, !dbg !4145
  store i32 %325, ptr %2, align 4, !dbg !4148
  store i32 %326, ptr %3, align 4, !dbg !4151
  ret void, !dbg !4154
}

; Function Attrs: noimplicitfloat
declare !dbg !4155 dso_local void @Port_Fx_SetTint(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4156 dso_local void @Port_Fx_WorldSpit(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4161 dso_local void @Port_Fx_ResetTint() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !4162 dso_local ptr @Port_CharaName(i32 noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable
define internal fastcc range(i32 0, 2) i32 @blood_has(ptr noundef nonnull readonly captures(none) %0, ptr noundef readonly captures(none) %1) unnamed_addr #6 !dbg !3214 {
    #dbg_value(ptr %0, !3218, !DIExpression(), !4165)
    #dbg_value(ptr %1, !3219, !DIExpression(), !4165)
    #dbg_value(i64 0, !3220, !DIExpression(), !4165)
  br label %3, !dbg !4166

3:                                                ; preds = %3, %2
  %4 = phi i64 [ 0, %2 ], [ %8, %3 ], !dbg !4165
    #dbg_value(i64 %4, !3220, !DIExpression(), !4165)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 %4, !dbg !4167
  %6 = load i8, ptr %5, align 1, !dbg !4167
  %7 = icmp eq i8 %6, 0, !dbg !4168
  %8 = add i64 %4, 1, !dbg !4169
    #dbg_value(i64 %8, !3220, !DIExpression(), !4165)
  br i1 %7, label %9, label %3, !dbg !4170, !llvm.loop !4171

9:                                                ; preds = %3
  %10 = load i8, ptr %0, align 1, !dbg !4173
  %11 = icmp eq i8 %10, 0, !dbg !4174
  %12 = icmp eq i64 %4, 0
  %13 = or i1 %12, %11, !dbg !4175
  br i1 %13, label %46, label %19, !dbg !4175

14:                                               ; preds = %44
  %15 = add i64 %20, 1, !dbg !4176
    #dbg_value(i64 %15, !3213, !DIExpression(), !4165)
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 %15, !dbg !4177
  %17 = load i8, ptr %16, align 1, !dbg !4177
  %18 = icmp eq i8 %17, 0, !dbg !4178
  br i1 %18, label %46, label %19, !dbg !4179, !llvm.loop !4180

19:                                               ; preds = %9, %14
  %20 = phi i64 [ %15, %14 ], [ 0, %9 ]
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 %20, !dbg !4183
    #dbg_value(i64 %20, !3213, !DIExpression(), !4165)
    #dbg_value(i64 0, !3223, !DIExpression(), !4184)
  br label %22, !dbg !4185

22:                                               ; preds = %19, %41
  %23 = phi i64 [ %42, %41 ], [ 0, %19 ]
    #dbg_value(i64 %23, !3223, !DIExpression(), !4184)
  %24 = getelementptr i8, ptr %21, i64 %23, !dbg !4186
  %25 = load i8, ptr %24, align 1, !dbg !4186
  %26 = icmp eq i8 %25, 0, !dbg !4187
  br i1 %26, label %44, label %27, !dbg !4188

27:                                               ; preds = %22
  %28 = zext i8 %25 to i32, !dbg !4189
    #dbg_value(i32 %28, !3240, !DIExpression(), !4190)
  %29 = add i8 %25, -65, !dbg !4192
  %30 = icmp ult i8 %29, 26, !dbg !4192
  %31 = add nuw nsw i32 %28, 32, !dbg !4192
  %32 = select i1 %30, i32 %31, i32 %28, !dbg !4192
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 %23, !dbg !4193
  %34 = load i8, ptr %33, align 1, !dbg !4193
  %35 = zext i8 %34 to i32, !dbg !4194
    #dbg_value(i32 %35, !3240, !DIExpression(), !4195)
  %36 = add i8 %34, -65, !dbg !4197
  %37 = icmp ult i8 %36, 26, !dbg !4197
  %38 = add nuw nsw i32 %35, 32, !dbg !4197
  %39 = select i1 %37, i32 %38, i32 %35, !dbg !4197
  %40 = icmp eq i32 %32, %39, !dbg !4198
  br i1 %40, label %41, label %44, !dbg !4199

41:                                               ; preds = %27
  %42 = add nuw i64 %23, 1, !dbg !4200
    #dbg_value(i64 %42, !3223, !DIExpression(), !4184)
  %43 = icmp eq i64 %42, %4, !dbg !4201
  br i1 %43, label %46, label %22, !dbg !4202, !llvm.loop !4203

44:                                               ; preds = %27, %22
  %45 = icmp eq i64 %23, %4, !dbg !4205
    #dbg_value(i64 %20, !3213, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !4165)
  br i1 %45, label %46, label %14

46:                                               ; preds = %44, %14, %41, %9
  %47 = phi i32 [ 0, %9 ], [ 1, %41 ], [ 1, %44 ], [ 0, %14 ], !dbg !4165
  ret i32 %47, !dbg !4206
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare { i64, i1 } @llvm.umul.with.overflow.i64(i64, i64) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smin.i64(i64, i64) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.sadd.sat.i32(i32, i32) #7

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { nofree noimplicitfloat norecurse nosync nounwind memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #7 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!123}
!llvm.module.flags = !{!149, !150, !151, !152, !153, !154, !155}
!llvm.ident = !{!156}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 63, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "port/include/mod_blood.h", directory: "/tmp/bt3-pc-scratch-v1/finales-poder")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 96, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 12)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 66, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 32, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 4)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 66, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 80, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 10)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 66, type: !14, isLocal: true, isDefinition: true)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !2, line: 69, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 5)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !2, line: 74, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 72, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 9)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !2, line: 74, type: !14, isLocal: true, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(scope: null, file: !2, line: 74, type: !33, isLocal: true, isDefinition: true)
!33 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !34)
!34 = !{!35}
!35 = !DISubrange(count: 14)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(scope: null, file: !2, line: 79, type: !38, isLocal: true, isDefinition: true)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 64, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 8)
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !2, line: 79, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 24, elements: !44)
!44 = !{!45}
!45 = !DISubrange(count: 3)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(scope: null, file: !2, line: 79, type: !43, isLocal: true, isDefinition: true)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(scope: null, file: !2, line: 82, type: !38, isLocal: true, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(scope: null, file: !2, line: 86, type: !14, isLocal: true, isDefinition: true)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !2, line: 86, type: !14, isLocal: true, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(scope: null, file: !2, line: 90, type: !21, isLocal: true, isDefinition: true)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !2, line: 90, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 56, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 7)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !2, line: 90, type: !58, isLocal: true, isDefinition: true)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !2, line: 90, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 88, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 11)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !2, line: 91, type: !14, isLocal: true, isDefinition: true)
!70 = !DIGlobalVariableExpression(var: !71, expr: !DIExpression())
!71 = distinct !DIGlobalVariable(scope: null, file: !2, line: 94, type: !72, isLocal: true, isDefinition: true)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !73)
!73 = !{!74}
!74 = !DISubrange(count: 6)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !2, line: 94, type: !72, isLocal: true, isDefinition: true)
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(scope: null, file: !2, line: 94, type: !58, isLocal: true, isDefinition: true)
!79 = !DIGlobalVariableExpression(var: !80, expr: !DIExpression())
!80 = distinct !DIGlobalVariable(scope: null, file: !2, line: 94, type: !72, isLocal: true, isDefinition: true)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(scope: null, file: !2, line: 95, type: !72, isLocal: true, isDefinition: true)
!83 = !DIGlobalVariableExpression(var: !84, expr: !DIExpression())
!84 = distinct !DIGlobalVariable(scope: null, file: !2, line: 98, type: !26, isLocal: true, isDefinition: true)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !2, line: 98, type: !21, isLocal: true, isDefinition: true)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !2, line: 110, type: !58, isLocal: true, isDefinition: true)
!89 = !DIGlobalVariableExpression(var: !90, expr: !DIExpression())
!90 = distinct !DIGlobalVariable(scope: null, file: !2, line: 112, type: !72, isLocal: true, isDefinition: true)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(scope: null, file: !2, line: 114, type: !58, isLocal: true, isDefinition: true)
!93 = !DIGlobalVariableExpression(var: !94, expr: !DIExpression())
!94 = distinct !DIGlobalVariable(scope: null, file: !2, line: 116, type: !38, isLocal: true, isDefinition: true)
!95 = !DIGlobalVariableExpression(var: !96, expr: !DIExpression())
!96 = distinct !DIGlobalVariable(scope: null, file: !2, line: 118, type: !38, isLocal: true, isDefinition: true)
!97 = !DIGlobalVariableExpression(var: !98, expr: !DIExpression())
!98 = distinct !DIGlobalVariable(scope: null, file: !2, line: 118, type: !38, isLocal: true, isDefinition: true)
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(scope: null, file: !2, line: 118, type: !21, isLocal: true, isDefinition: true)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(scope: null, file: !2, line: 118, type: !58, isLocal: true, isDefinition: true)
!103 = !DIGlobalVariableExpression(var: !104, expr: !DIExpression())
!104 = distinct !DIGlobalVariable(scope: null, file: !2, line: 119, type: !65, isLocal: true, isDefinition: true)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !2, line: 119, type: !21, isLocal: true, isDefinition: true)
!107 = !DIGlobalVariableExpression(var: !108, expr: !DIExpression())
!108 = distinct !DIGlobalVariable(scope: null, file: !2, line: 119, type: !58, isLocal: true, isDefinition: true)
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(scope: null, file: !2, line: 120, type: !21, isLocal: true, isDefinition: true)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(scope: null, file: !2, line: 120, type: !58, isLocal: true, isDefinition: true)
!113 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression())
!114 = distinct !DIGlobalVariable(scope: null, file: !2, line: 121, type: !72, isLocal: true, isDefinition: true)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !2, line: 121, type: !72, isLocal: true, isDefinition: true)
!117 = !DIGlobalVariableExpression(var: !118, expr: !DIExpression())
!118 = distinct !DIGlobalVariable(scope: null, file: !2, line: 121, type: !9, isLocal: true, isDefinition: true)
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(scope: null, file: !2, line: 121, type: !9, isLocal: true, isDefinition: true)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(scope: null, file: !2, line: 121, type: !72, isLocal: true, isDefinition: true)
!123 = distinct !DICompileUnit(language: DW_LANG_C89, file: !124, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !125, globals: !134, splitDebugInlining: false, nameTableKind: None)
!124 = !DIFile(filename: "/tmp/bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c", directory: "/tmp/bt3-pc-scratch-v1/finales-poder")
!125 = !{!126, !127, !128, !130, !131, !132, !133}
!126 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!127 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!128 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !129, line: 18, baseType: !126)
!129 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/finales-poder")
!130 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!132 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!133 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!134 = !{!135, !0, !137, !139, !7, !12, !17, !19, !24, !29, !31, !36, !41, !46, !48, !50, !52, !54, !56, !61, !63, !68, !70, !75, !77, !79, !81, !83, !85, !141, !143, !145, !147, !87, !89, !91, !93, !95, !97, !99, !101, !103, !105, !107, !109, !111, !113, !115, !117, !119, !121}
!135 = !DIGlobalVariableExpression(var: !136, expr: !DIExpression())
!136 = distinct !DIGlobalVariable(scope: null, file: !2, line: 63, type: !14, isLocal: true, isDefinition: true)
!137 = !DIGlobalVariableExpression(var: !138, expr: !DIExpression())
!138 = distinct !DIGlobalVariable(scope: null, file: !2, line: 63, type: !14, isLocal: true, isDefinition: true)
!139 = !DIGlobalVariableExpression(var: !140, expr: !DIExpression())
!140 = distinct !DIGlobalVariable(scope: null, file: !2, line: 66, type: !9, isLocal: true, isDefinition: true)
!141 = !DIGlobalVariableExpression(var: !142, expr: !DIExpression())
!142 = distinct !DIGlobalVariable(scope: null, file: !2, line: 109, type: !58, isLocal: true, isDefinition: true)
!143 = !DIGlobalVariableExpression(var: !144, expr: !DIExpression())
!144 = distinct !DIGlobalVariable(scope: null, file: !2, line: 109, type: !58, isLocal: true, isDefinition: true)
!145 = !DIGlobalVariableExpression(var: !146, expr: !DIExpression())
!146 = distinct !DIGlobalVariable(scope: null, file: !2, line: 109, type: !72, isLocal: true, isDefinition: true)
!147 = !DIGlobalVariableExpression(var: !148, expr: !DIExpression())
!148 = distinct !DIGlobalVariable(scope: null, file: !2, line: 109, type: !72, isLocal: true, isDefinition: true)
!149 = !{i32 7, !"Dwarf Version", i32 4}
!150 = !{i32 2, !"Debug Info Version", i32 3}
!151 = !{i32 1, !"wchar_size", i32 2}
!152 = !{i32 8, !"PIC Level", i32 2}
!153 = !{i32 7, !"uwtable", i32 2}
!154 = !{i32 1, !"MaxTLSAlign", i32 65536}
!155 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!156 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!157 = distinct !DISubprogram(name: "BtlHit_IsFromBehind", scope: !158, file: !158, line: 153, type: !159, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !276, keyInstructions: true)
!158 = !DIFile(filename: "bt3-regresiones-ea69fb99-v2/src/battle/btl_char_hit.c", directory: "/tmp")
!159 = !DISubroutineType(types: !160)
!160 = !{!161, !162, !162}
!161 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !129, line: 17, baseType: !127)
!162 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !163, size: 64)
!163 = !DIDerivedType(tag: DW_TAG_typedef, name: "HitChr", file: !164, line: 155, baseType: !165)
!164 = !DIFile(filename: "include/battle/btl_char_hit.h", directory: "/tmp/bt3-pc-scratch-v1/finales-poder")
!165 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HitChr", file: !164, line: 119, size: 45056, elements: !166)
!166 = !{!167, !168, !169, !170, !171, !198, !202, !203, !204, !205, !206, !207, !211, !212, !213, !214, !215, !216, !217, !218, !222, !230, !234, !256, !260, !261, !262, !263, !264, !265, !266, !270, !271, !272}
!167 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !165, file: !164, line: 120, baseType: !161, size: 32)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !165, file: !164, line: 121, baseType: !161, size: 32, offset: 32)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !165, file: !164, line: 122, baseType: !161, size: 32, offset: 64)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !165, file: !164, line: 123, baseType: !161, size: 32, offset: 96)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !165, file: !164, line: 124, baseType: !172, size: 1216, offset: 128)
!172 = !DIDerivedType(tag: DW_TAG_typedef, name: "HitPose", file: !164, line: 53, baseType: !173)
!173 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HitPose", file: !164, line: 45, size: 1216, elements: !174)
!174 = !{!175, !184, !185, !190, !192, !196, !197}
!175 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !173, file: !164, line: 46, baseType: !176, size: 128)
!176 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !177, line: 13, baseType: !178)
!177 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-pc-scratch-v1/finales-poder")
!178 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !177, line: 8, size: 128, elements: !179)
!179 = !{!180, !181, !182, !183}
!180 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !178, file: !177, line: 9, baseType: !130, size: 32)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !178, file: !177, line: 10, baseType: !130, size: 32, offset: 32)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !178, file: !177, line: 11, baseType: !130, size: 32, offset: 64)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !178, file: !177, line: 12, baseType: !130, size: 32, offset: 96)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !173, file: !164, line: 47, baseType: !176, size: 128, offset: 128)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !173, file: !164, line: 48, baseType: !186, size: 544, offset: 256)
!186 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 544, elements: !188)
!187 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !129, line: 14, baseType: !132)
!188 = !{!189}
!189 = !DISubrange(count: 68)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "unk64", scope: !173, file: !164, line: 49, baseType: !191, size: 32, offset: 800)
!191 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !129, line: 21, baseType: !130)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "unk68", scope: !173, file: !164, line: 50, baseType: !193, size: 320, offset: 832)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 320, elements: !194)
!194 = !{!195}
!195 = !DISubrange(count: 40)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !173, file: !164, line: 51, baseType: !191, size: 32, offset: 1152)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !173, file: !164, line: 52, baseType: !191, size: 32, offset: 1184)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "unkA8", scope: !165, file: !164, line: 125, baseType: !199, size: 26240, offset: 1344)
!199 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 26240, elements: !200)
!200 = !{!201}
!201 = !DISubrange(count: 3280)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "unkD78", scope: !165, file: !164, line: 126, baseType: !191, size: 32, offset: 27584)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "unkD7C", scope: !165, file: !164, line: 127, baseType: !161, size: 32, offset: 27616)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "unkD80", scope: !165, file: !164, line: 128, baseType: !161, size: 32, offset: 27648)
!205 = !DIDerivedType(tag: DW_TAG_member, name: "unkD84", scope: !165, file: !164, line: 129, baseType: !161, size: 32, offset: 27680)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "unkD88", scope: !165, file: !164, line: 130, baseType: !161, size: 32, offset: 27712)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8C", scope: !165, file: !164, line: 131, baseType: !208, size: 928, offset: 27744)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 928, elements: !209)
!209 = !{!210}
!210 = !DISubrange(count: 116)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "dodges", scope: !165, file: !164, line: 132, baseType: !161, size: 32, offset: 28672)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "dodgesB", scope: !165, file: !164, line: 133, baseType: !161, size: 32, offset: 28704)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "unkE08", scope: !165, file: !164, line: 134, baseType: !161, size: 32, offset: 28736)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "unkE0C", scope: !165, file: !164, line: 135, baseType: !161, size: 32, offset: 28768)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "unkE10", scope: !165, file: !164, line: 137, baseType: !161, size: 32, offset: 28800)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "unkE14", scope: !165, file: !164, line: 138, baseType: !161, size: 32, offset: 28832)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "unkE18", scope: !165, file: !164, line: 139, baseType: !161, size: 32, offset: 28864)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "unkE1C", scope: !165, file: !164, line: 140, baseType: !219, size: 2208, offset: 28896)
!219 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 2208, elements: !220)
!220 = !{!221}
!221 = !DISubrange(count: 276)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !165, file: !164, line: 141, baseType: !223, size: 224, offset: 31104)
!223 = !DIDerivedType(tag: DW_TAG_typedef, name: "HitStatus", file: !164, line: 95, baseType: !224)
!224 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HitStatus", file: !164, line: 90, size: 224, elements: !225)
!225 = !{!226, !227, !228, !229}
!226 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !224, file: !164, line: 91, baseType: !176, size: 128)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !224, file: !164, line: 92, baseType: !161, size: 32, offset: 128)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "lastHitNo", scope: !224, file: !164, line: 93, baseType: !161, size: 32, offset: 160)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "contact", scope: !224, file: !164, line: 94, baseType: !161, size: 32, offset: 192)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "unkF4C", scope: !165, file: !164, line: 142, baseType: !231, size: 800, offset: 31328)
!231 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 800, elements: !232)
!232 = !{!233}
!233 = !DISubrange(count: 100)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "react", scope: !165, file: !164, line: 143, baseType: !235, size: 608, offset: 32128)
!235 = !DIDerivedType(tag: DW_TAG_typedef, name: "HitReact", file: !164, line: 116, baseType: !236)
!236 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HitReact", file: !164, line: 98, size: 608, elements: !237)
!237 = !{!238, !239, !240, !241, !242, !243, !244, !245, !246, !247, !248, !249, !250, !252, !253, !254, !255}
!238 = !DIDerivedType(tag: DW_TAG_member, name: "reaction", scope: !236, file: !164, line: 99, baseType: !161, size: 32)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !236, file: !164, line: 100, baseType: !161, size: 32, offset: 32)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !236, file: !164, line: 101, baseType: !161, size: 32, offset: 64)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "back", scope: !236, file: !164, line: 102, baseType: !161, size: 32, offset: 96)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !236, file: !164, line: 103, baseType: !161, size: 32, offset: 128)
!243 = !DIDerivedType(tag: DW_TAG_member, name: "silent", scope: !236, file: !164, line: 104, baseType: !161, size: 32, offset: 160)
!244 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !236, file: !164, line: 105, baseType: !191, size: 32, offset: 192)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !236, file: !164, line: 106, baseType: !191, size: 32, offset: 224)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "turnYaw", scope: !236, file: !164, line: 107, baseType: !191, size: 32, offset: 256)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "turnPitch", scope: !236, file: !164, line: 108, baseType: !191, size: 32, offset: 288)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "launchA", scope: !236, file: !164, line: 109, baseType: !191, size: 32, offset: 320)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "launchB", scope: !236, file: !164, line: 110, baseType: !191, size: 32, offset: 352)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !236, file: !164, line: 111, baseType: !251, size: 64, offset: 384)
!251 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 64, elements: !39)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !236, file: !164, line: 112, baseType: !161, size: 32, offset: 448)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "damage", scope: !236, file: !164, line: 113, baseType: !161, size: 32, offset: 480)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "unk40", scope: !236, file: !164, line: 114, baseType: !251, size: 64, offset: 512)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !236, file: !164, line: 115, baseType: !161, size: 32, offset: 576)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "unkFFC", scope: !165, file: !164, line: 144, baseType: !257, size: 864, offset: 32736)
!257 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 864, elements: !258)
!258 = !{!259}
!259 = !DISubrange(count: 108)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "unk1068", scope: !165, file: !164, line: 145, baseType: !161, size: 32, offset: 33600)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "unk106C", scope: !165, file: !164, line: 146, baseType: !161, size: 32, offset: 33632)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "unk1070", scope: !165, file: !164, line: 147, baseType: !161, size: 32, offset: 33664)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "unk1074", scope: !165, file: !164, line: 148, baseType: !161, size: 32, offset: 33696)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "unk1078", scope: !165, file: !164, line: 149, baseType: !161, size: 32, offset: 33728)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "unk107C", scope: !165, file: !164, line: 150, baseType: !161, size: 32, offset: 33760)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "unk1080", scope: !165, file: !164, line: 151, baseType: !267, size: 5408, offset: 33792)
!267 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 5408, elements: !268)
!268 = !{!269}
!269 = !DISubrange(count: 676)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "stopLen", scope: !165, file: !164, line: 152, baseType: !161, size: 32, offset: 39200)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "stopDelay", scope: !165, file: !164, line: 153, baseType: !161, size: 32, offset: 39232)
!272 = !DIDerivedType(tag: DW_TAG_member, name: "unk132C", scope: !165, file: !164, line: 154, baseType: !273, size: 5792, offset: 39264)
!273 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 5792, elements: !274)
!274 = !{!275}
!275 = !DISubrange(count: 724)
!276 = !{!277, !278, !279, !281}
!277 = !DILocalVariable(name: "atk", arg: 1, scope: !157, file: !158, line: 153, type: !162)
!278 = !DILocalVariable(name: "def", arg: 2, scope: !157, file: !158, line: 153, type: !162)
!279 = !DILocalVariable(name: "pd", scope: !157, file: !158, line: 154, type: !280)
!280 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !172, size: 32)
!281 = !DILocalVariable(name: "ang", scope: !157, file: !158, line: 155, type: !191)
!282 = !DILocation(line: 0, scope: !157)
!283 = !DILocation(line: 154, column: 35, scope: !157, atomGroup: 1, atomRank: 3)
!284 = !DILocation(line: 154, column: 35, scope: !157, atomGroup: 1, atomRank: 2)
!285 = !DILocation(line: 155, column: 41, scope: !157)
!286 = !DILocation(line: 155, column: 45, scope: !157)
!287 = !DILocation(line: 155, column: 66, scope: !157)
!288 = !DILocation(line: 155, column: 43, scope: !157)
!289 = !DILocation(line: 155, column: 15, scope: !157, atomGroup: 2, atomRank: 2)
!290 = !DILocation(line: 157, column: 35, scope: !157)
!291 = !DILocation(line: 157, column: 56, scope: !157)
!292 = !DILocation(line: 157, column: 33, scope: !157)
!293 = !DILocation(line: 157, column: 11, scope: !157, atomGroup: 3, atomRank: 2)
!294 = !DILocation(line: 158, column: 9, scope: !295)
!295 = distinct !DILexicalBlock(scope: !157, file: !158, line: 158, column: 9)
!296 = !DILocation(line: 158, column: 30, scope: !295, atomGroup: 4, atomRank: 2)
!297 = !DILocation(line: 162, column: 1, scope: !157, atomGroup: 7, atomRank: 1)
!298 = !DISubprogram(name: "BtlChar_GetPos", scope: !158, file: !158, line: 54, type: !299, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!299 = !DISubroutineType(types: !300)
!300 = !{!301, !162}
!301 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !172, size: 64)
!302 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !158, file: !158, line: 147, type: !303, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!303 = !DISubroutineType(types: !304)
!304 = !{!191, !191}
!305 = distinct !DISubprogram(name: "BtlHit_GetVoiceKind", scope: !158, file: !158, line: 165, type: !306, scopeLine: 165, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !308, keyInstructions: true)
!306 = !DISubroutineType(types: !307)
!307 = !{!161, !161}
!308 = !{!309}
!309 = !DILocalVariable(name: "reaction", arg: 1, scope: !305, file: !158, line: 165, type: !161)
!310 = !DILocation(line: 0, scope: !305)
!311 = !DILocation(line: 166, column: 5, scope: !305, atomGroup: 1, atomRank: 1)
!312 = !DILocation(line: 181, column: 1, scope: !305, atomGroup: 8, atomRank: 1)
!313 = distinct !DISubprogram(name: "BtlHit_GetHitNo", scope: !158, file: !158, line: 186, type: !314, scopeLine: 186, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !316, keyInstructions: true)
!314 = !DISubroutineType(types: !315)
!315 = !{!161, !162}
!316 = !{!317, !318}
!317 = !DILocalVariable(name: "chr", arg: 1, scope: !313, file: !158, line: 186, type: !162)
!318 = !DILocalVariable(name: "obj", scope: !313, file: !158, line: 187, type: !319)
!319 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !320, size: 32)
!320 = !DIDerivedType(tag: DW_TAG_typedef, name: "HitObj", file: !164, line: 68, baseType: !321)
!321 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HitObj", file: !164, line: 62, size: 45856, elements: !322)
!322 = !{!323, !327, !330, !331, !335}
!323 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !321, file: !164, line: 63, baseType: !324, size: 25952)
!324 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 25952, elements: !325)
!325 = !{!326}
!326 = !DISubrange(count: 3244)
!327 = !DIDerivedType(tag: DW_TAG_member, name: "unkCAC", scope: !321, file: !164, line: 64, baseType: !328, size: 8, offset: 25952)
!328 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !129, line: 13, baseType: !329)
!329 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "hitNo", scope: !321, file: !164, line: 65, baseType: !328, size: 8, offset: 25960)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "unkCAE", scope: !321, file: !164, line: 66, baseType: !332, size: 19856, offset: 25968)
!332 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 19856, elements: !333)
!333 = !{!334}
!334 = !DISubrange(count: 2482)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !321, file: !164, line: 67, baseType: !336, size: 32, offset: 45824)
!336 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !337, size: 32)
!337 = !DIDerivedType(tag: DW_TAG_typedef, name: "HitObjWork", file: !164, line: 59, baseType: !338)
!338 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HitObjWork", file: !164, line: 56, size: 786720, elements: !339)
!339 = !{!340, !344}
!340 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !338, file: !164, line: 57, baseType: !341, size: 786688)
!341 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 786688, elements: !342)
!342 = !{!343}
!343 = !DISubrange(count: 98336)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "unk18020", scope: !338, file: !164, line: 58, baseType: !128, size: 32, offset: 786688)
!345 = !DILocation(line: 0, scope: !313)
!346 = !DILocation(line: 187, column: 35, scope: !313, atomGroup: 1, atomRank: 3)
!347 = !DILocation(line: 187, column: 35, scope: !313, atomGroup: 1, atomRank: 2)
!348 = !DILocation(line: 189, column: 14, scope: !349)
!349 = distinct !DILexicalBlock(scope: !313, file: !158, line: 189, column: 9)
!350 = !DILocation(line: 189, column: 20, scope: !349)
!351 = !DILocation(line: 189, column: 29, scope: !349)
!352 = !DILocation(line: 189, column: 29, scope: !349, atomGroup: 2, atomRank: 2)
!353 = !DILocation(line: 189, column: 29, scope: !349, atomGroup: 2, atomRank: 1)
!354 = !DILocation(line: 190, column: 21, scope: !355)
!355 = distinct !DILexicalBlock(scope: !349, file: !158, line: 189, column: 42)
!356 = !DILocation(line: 190, column: 21, scope: !355, atomGroup: 3, atomRank: 3)
!357 = !DILocation(line: 190, column: 16, scope: !355, atomGroup: 3, atomRank: 2)
!358 = !DILocation(line: 190, column: 9, scope: !355, atomGroup: 3, atomRank: 1)
!359 = !DILocation(line: 192, column: 9, scope: !360)
!360 = distinct !DILexicalBlock(scope: !313, file: !158, line: 192, column: 9)
!361 = !DILocation(line: 192, column: 9, scope: !360, atomGroup: 4, atomRank: 2)
!362 = !DILocation(line: 192, column: 9, scope: !360, atomGroup: 4, atomRank: 1)
!363 = !DILocation(line: 193, column: 28, scope: !364)
!364 = distinct !DILexicalBlock(scope: !360, file: !158, line: 192, column: 38)
!365 = !DILocation(line: 193, column: 28, scope: !364, atomGroup: 5, atomRank: 2)
!366 = !DILocation(line: 193, column: 9, scope: !364, atomGroup: 5, atomRank: 1)
!367 = !DILocation(line: 196, column: 1, scope: !313, atomGroup: 7, atomRank: 1)
!368 = !DISubprogram(name: "BtlChar_GetObj", scope: !158, file: !158, line: 55, type: !369, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!369 = !DISubroutineType(types: !370)
!370 = !{!371, !162}
!371 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !320, size: 64)
!372 = !DISubprogram(name: "BtlChar_TestFlag", scope: !158, file: !158, line: 58, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!373 = !DISubroutineType(types: !374)
!374 = !{!161, !162, !161}
!375 = distinct !DISubprogram(name: "BtlHit_ApplyGuard", scope: !158, file: !158, line: 201, type: !376, scopeLine: 201, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !378, keyInstructions: true)
!376 = !DISubroutineType(types: !377)
!377 = !{null, !162, !162, !128}
!378 = !{!379, !380, !381, !382, !383, !384, !385, !386, !389, !390, !392, !393}
!379 = !DILocalVariable(name: "atk", arg: 1, scope: !375, file: !158, line: 201, type: !162)
!380 = !DILocalVariable(name: "def", arg: 2, scope: !375, file: !158, line: 201, type: !162)
!381 = !DILocalVariable(name: "result", arg: 3, scope: !375, file: !158, line: 201, type: !128)
!382 = !DILocalVariable(name: "scale", scope: !375, file: !158, line: 202, type: !191)
!383 = !DILocalVariable(name: "power", scope: !375, file: !158, line: 203, type: !191)
!384 = !DILocalVariable(name: "time", scope: !375, file: !158, line: 204, type: !191)
!385 = !DILocalVariable(name: "pose", scope: !375, file: !158, line: 205, type: !280)
!386 = !DILocalVariable(name: "__r2l1", scope: !387, file: !158, line: 273, type: !161)
!387 = distinct !DILexicalBlock(scope: !388, file: !158, line: 273, column: 10)
!388 = distinct !DILexicalBlock(scope: !375, file: !158, line: 257, column: 21)
!389 = !DILocalVariable(name: "__r2l2", scope: !387, file: !158, line: 273, type: !162)
!390 = !DILocalVariable(name: "__r2l3", scope: !391, file: !158, line: 297, type: !191)
!391 = distinct !DILexicalBlock(scope: !375, file: !158, line: 297, column: 6)
!392 = !DILocalVariable(name: "__r2l4", scope: !391, file: !158, line: 297, type: !191)
!393 = !DILocalVariable(name: "__r2l5", scope: !391, file: !158, line: 297, type: !162)
!394 = !DILocation(line: 0, scope: !375)
!395 = !DILocation(line: 207, column: 9, scope: !396)
!396 = distinct !DILexicalBlock(scope: !375, file: !158, line: 207, column: 9)
!397 = !DILocation(line: 207, column: 30, scope: !396)
!398 = !DILocation(line: 207, column: 30, scope: !396, atomGroup: 1, atomRank: 2)
!399 = !DILocation(line: 207, column: 30, scope: !396, atomGroup: 1, atomRank: 1)
!400 = !DILocation(line: 208, column: 9, scope: !401)
!401 = distinct !DILexicalBlock(scope: !396, file: !158, line: 207, column: 41)
!402 = !DILocation(line: 209, column: 5, scope: !401)
!403 = !DILocation(line: 210, column: 9, scope: !404)
!404 = distinct !DILexicalBlock(scope: !375, file: !158, line: 210, column: 9)
!405 = !DILocation(line: 210, column: 30, scope: !404)
!406 = !DILocation(line: 210, column: 30, scope: !404, atomGroup: 2, atomRank: 2)
!407 = !DILocation(line: 210, column: 30, scope: !404, atomGroup: 2, atomRank: 1)
!408 = !DILocation(line: 211, column: 9, scope: !409)
!409 = distinct !DILexicalBlock(scope: !404, file: !158, line: 210, column: 41)
!410 = !DILocation(line: 212, column: 5, scope: !409)
!411 = !DILocation(line: 213, column: 9, scope: !412)
!412 = distinct !DILexicalBlock(scope: !375, file: !158, line: 213, column: 9)
!413 = !DILocation(line: 213, column: 30, scope: !412)
!414 = !DILocation(line: 213, column: 30, scope: !412, atomGroup: 3, atomRank: 2)
!415 = !DILocation(line: 213, column: 30, scope: !412, atomGroup: 3, atomRank: 1)
!416 = !DILocation(line: 214, column: 9, scope: !417)
!417 = distinct !DILexicalBlock(scope: !412, file: !158, line: 213, column: 41)
!418 = !DILocation(line: 215, column: 5, scope: !417)
!419 = !DILocation(line: 216, column: 5, scope: !375)
!420 = !DILocation(line: 217, column: 5, scope: !375)
!421 = !DILocation(line: 218, column: 5, scope: !375, atomGroup: 4, atomRank: 1)
!422 = !DILocation(line: 220, column: 9, scope: !423)
!423 = distinct !DILexicalBlock(scope: !375, file: !158, line: 218, column: 21)
!424 = !DILocation(line: 221, column: 9, scope: !423, atomGroup: 5, atomRank: 1)
!425 = !DILocation(line: 226, column: 9, scope: !423)
!426 = !DILocation(line: 227, column: 9, scope: !423, atomGroup: 6, atomRank: 1)
!427 = !DILocation(line: 229, column: 9, scope: !423)
!428 = !DILocation(line: 230, column: 9, scope: !423)
!429 = !DILocation(line: 231, column: 14, scope: !423)
!430 = !DILocation(line: 231, column: 21, scope: !423)
!431 = !DILocation(line: 232, column: 25, scope: !432, atomGroup: 8, atomRank: 1)
!432 = distinct !DILexicalBlock(scope: !423, file: !158, line: 232, column: 13)
!433 = !DILocation(line: 0, scope: !432)
!434 = !DILocation(line: 237, column: 9, scope: !423)
!435 = !DILocation(line: 238, column: 9, scope: !423)
!436 = !DILocation(line: 239, column: 9, scope: !423, atomGroup: 11, atomRank: 1)
!437 = !DILocation(line: 241, column: 9, scope: !423)
!438 = !DILocation(line: 242, column: 9, scope: !423)
!439 = !DILocation(line: 243, column: 14, scope: !423)
!440 = !DILocation(line: 243, column: 22, scope: !423, atomGroup: 12, atomRank: 1)
!441 = !DILocation(line: 244, column: 14, scope: !423)
!442 = !DILocation(line: 244, column: 24, scope: !423, atomGroup: 13, atomRank: 1)
!443 = !DILocation(line: 245, column: 9, scope: !423, atomGroup: 14, atomRank: 1)
!444 = !DILocation(line: 247, column: 9, scope: !423)
!445 = !DILocation(line: 248, column: 9, scope: !423)
!446 = !DILocation(line: 249, column: 14, scope: !423)
!447 = !DILocation(line: 249, column: 22, scope: !423, atomGroup: 15, atomRank: 1)
!448 = !DILocation(line: 250, column: 14, scope: !423)
!449 = !DILocation(line: 250, column: 24, scope: !423, atomGroup: 16, atomRank: 1)
!450 = !DILocation(line: 251, column: 9, scope: !423, atomGroup: 17, atomRank: 1)
!451 = !DILocation(line: 254, column: 33, scope: !452)
!452 = distinct !DILexicalBlock(scope: !375, file: !158, line: 254, column: 8)
!453 = !DILocation(line: 254, column: 45, scope: !452)
!454 = !DILocation(line: 254, column: 8, scope: !452)
!455 = !DILocation(line: 254, column: 52, scope: !452, atomGroup: 18, atomRank: 2)
!456 = !DILocation(line: 254, column: 52, scope: !452, atomGroup: 18, atomRank: 1)
!457 = !DILocation(line: 254, column: 62, scope: !458)
!458 = distinct !DILexicalBlock(scope: !452, file: !158, line: 254, column: 56)
!459 = !DILocation(line: 254, column: 76, scope: !458, atomGroup: 19, atomRank: 1)
!460 = !DILocation(line: 254, column: 90, scope: !458)
!461 = !DILocation(line: 254, column: 95, scope: !458, atomGroup: 20, atomRank: 1)
!462 = !DILocation(line: 254, column: 98, scope: !458, atomGroup: 21, atomRank: 1)
!463 = !DILocation(line: 257, column: 5, scope: !375, atomGroup: 23, atomRank: 1)
!464 = !DILocation(line: 262, column: 9, scope: !388)
!465 = !DILocation(line: 263, column: 9, scope: !388, atomGroup: 25, atomRank: 1)
!466 = !DILocation(line: 265, column: 9, scope: !388)
!467 = !DILocation(line: 266, column: 9, scope: !388, atomGroup: 26, atomRank: 1)
!468 = !DILocation(line: 268, column: 9, scope: !388)
!469 = !DILocation(line: 269, column: 9, scope: !388, atomGroup: 27, atomRank: 1)
!470 = !DILocation(line: 271, column: 9, scope: !388)
!471 = !DILocation(line: 272, column: 9, scope: !388)
!472 = !DILocation(line: 273, column: 34, scope: !387, atomGroup: 28, atomRank: 2)
!473 = !DILocation(line: 0, scope: !387)
!474 = !DILocation(line: 273, column: 91, scope: !387)
!475 = !DILocation(line: 274, column: 13, scope: !476)
!476 = distinct !DILexicalBlock(scope: !388, file: !158, line: 274, column: 13)
!477 = !DILocation(line: 274, column: 13, scope: !476, atomGroup: 30, atomRank: 2)
!478 = !DILocation(line: 274, column: 13, scope: !476, atomGroup: 30, atomRank: 1)
!479 = !DILocation(line: 275, column: 13, scope: !480)
!480 = distinct !DILexicalBlock(scope: !476, file: !158, line: 274, column: 39)
!481 = !DILocation(line: 276, column: 9, scope: !480)
!482 = !DILocation(line: 280, column: 9, scope: !388)
!483 = !DILocation(line: 281, column: 9, scope: !388)
!484 = !DILocation(line: 283, column: 9, scope: !388, atomGroup: 34, atomRank: 1)
!485 = !DILocation(line: 285, column: 9, scope: !388)
!486 = !DILocation(line: 286, column: 9, scope: !388)
!487 = !DILocation(line: 287, column: 14, scope: !388)
!488 = !DILocation(line: 287, column: 22, scope: !388, atomGroup: 35, atomRank: 1)
!489 = !DILocation(line: 288, column: 14, scope: !388)
!490 = !DILocation(line: 288, column: 24, scope: !388, atomGroup: 36, atomRank: 1)
!491 = !DILocation(line: 289, column: 9, scope: !388, atomGroup: 37, atomRank: 1)
!492 = !DILocation(line: 291, column: 9, scope: !388)
!493 = !DILocation(line: 292, column: 14, scope: !388)
!494 = !DILocation(line: 292, column: 22, scope: !388, atomGroup: 38, atomRank: 1)
!495 = !DILocation(line: 293, column: 14, scope: !388)
!496 = !DILocation(line: 293, column: 24, scope: !388, atomGroup: 39, atomRank: 1)
!497 = !DILocation(line: 294, column: 9, scope: !388, atomGroup: 40, atomRank: 1)
!498 = !DILocation(line: 296, column: 12, scope: !375, atomGroup: 41, atomRank: 3)
!499 = !DILocation(line: 296, column: 12, scope: !375, atomGroup: 41, atomRank: 2)
!500 = !DILocation(line: 297, column: 30, scope: !391)
!501 = !DILocation(line: 297, column: 57, scope: !391, atomGroup: 42, atomRank: 2)
!502 = !DILocation(line: 0, scope: !391)
!503 = !DILocation(line: 297, column: 95, scope: !391)
!504 = !DILocation(line: 297, column: 95, scope: !391, atomGroup: 43, atomRank: 2)
!505 = !DILocation(line: 297, column: 129, scope: !391)
!506 = !DILocation(line: 298, column: 13, scope: !375, atomGroup: 45, atomRank: 2)
!507 = !DILocation(line: 298, column: 5, scope: !375, atomGroup: 45, atomRank: 1)
!508 = !DILocation(line: 304, column: 9, scope: !509, atomGroup: 47, atomRank: 1)
!509 = distinct !DILexicalBlock(scope: !375, file: !158, line: 298, column: 42)
!510 = !DILocation(line: 0, scope: !509)
!511 = !DILocation(line: 306, column: 13, scope: !375, atomGroup: 48, atomRank: 2)
!512 = !DILocation(line: 307, column: 12, scope: !375, atomGroup: 49, atomRank: 2)
!513 = !DILocation(line: 308, column: 9, scope: !514)
!514 = distinct !DILexicalBlock(scope: !375, file: !158, line: 308, column: 9)
!515 = !DILocation(line: 308, column: 30, scope: !514)
!516 = !DILocation(line: 308, column: 30, scope: !514, atomGroup: 50, atomRank: 2)
!517 = !DILocation(line: 308, column: 30, scope: !514, atomGroup: 50, atomRank: 1)
!518 = !DILocation(line: 309, column: 9, scope: !519)
!519 = distinct !DILexicalBlock(scope: !514, file: !158, line: 308, column: 39)
!520 = !DILocation(line: 310, column: 5, scope: !519)
!521 = !DILocation(line: 311, column: 5, scope: !375)
!522 = !DILocation(line: 312, column: 32, scope: !375)
!523 = !DILocation(line: 312, column: 54, scope: !375)
!524 = !DILocation(line: 312, column: 5, scope: !375)
!525 = !DILocation(line: 313, column: 5, scope: !375)
!526 = !DILocation(line: 314, column: 1, scope: !375)
!527 = !DILocation(line: 314, column: 1, scope: !375, atomGroup: 51, atomRank: 1)
!528 = !DISubprogram(name: "BtlAtk_GetFlags", scope: !158, file: !158, line: 100, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!529 = !DISubprogram(name: "BtlChar_SetFxBit", scope: !158, file: !158, line: 62, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!530 = !DISubroutineType(types: !531)
!531 = !{null, !162, !161}
!532 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !158, file: !158, line: 61, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!533 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !158, file: !158, line: 60, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!534 = !DISubprogram(name: "BtlChar_SetFlag", scope: !158, file: !158, line: 59, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!535 = distinct !DISubprogram(name: "Port_PowerArmorTier", scope: !158, file: !158, line: 412, type: !536, scopeLine: 412, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !538, keyInstructions: true)
!536 = !DISubroutineType(types: !537)
!537 = !{!127, !127, !127}
!538 = !{!539, !540, !541, !543, !544, !551, !552, !553, !554, !555, !556, !558}
!539 = !DILocalVariable(name: "by", arg: 1, scope: !535, file: !158, line: 412, type: !127)
!540 = !DILocalVariable(name: "at", arg: 2, scope: !535, file: !158, line: 412, type: !127)
!541 = !DILocalVariable(name: "atk", scope: !535, file: !158, line: 415, type: !542)
!542 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !163, size: 32)
!543 = !DILocalVariable(name: "def", scope: !535, file: !158, line: 415, type: !542)
!544 = !DILocalVariable(name: "a", scope: !535, file: !158, line: 415, type: !545)
!545 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !546, size: 32)
!546 = !DIDerivedType(tag: DW_TAG_typedef, name: "HitMember", file: !164, line: 74, baseType: !547)
!547 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HitMember", file: !164, line: 71, size: 64, elements: !548)
!548 = !{!549, !550}
!549 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !547, file: !164, line: 72, baseType: !161, size: 32)
!550 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !547, file: !164, line: 73, baseType: !161, size: 32, offset: 32)
!551 = !DILocalVariable(name: "d", scope: !535, file: !158, line: 415, type: !545)
!552 = !DILocalVariable(name: "ap", scope: !535, file: !158, line: 415, type: !133)
!553 = !DILocalVariable(name: "dp", scope: !535, file: !158, line: 415, type: !133)
!554 = !DILocalVariable(name: "eraA", scope: !535, file: !158, line: 415, type: !127)
!555 = !DILocalVariable(name: "eraD", scope: !535, file: !158, line: 415, type: !127)
!556 = !DILocalVariable(name: "tier", scope: !557, file: !158, line: 418, type: !127)
!557 = distinct !DILexicalBlock(scope: !535, file: !158, line: 418, column: 2)
!558 = !DILocalVariable(name: "mode", scope: !559, file: !158, line: 424, type: !127)
!559 = distinct !DILexicalBlock(scope: !535, file: !158, line: 424, column: 2)
!560 = !DILocation(line: 0, scope: !535)
!561 = !DILocation(line: 416, column: 9, scope: !562, atomGroup: 1, atomRank: 1)
!562 = distinct !DILexicalBlock(scope: !535, file: !158, line: 416, column: 5)
!563 = !DILocation(line: 416, column: 29, scope: !562)
!564 = !DILocation(line: 416, column: 27, scope: !562, atomGroup: 4, atomRank: 2)
!565 = !DILocation(line: 416, column: 47, scope: !562, atomGroup: 4, atomRank: 1)
!566 = !DILocation(line: 416, column: 53, scope: !562)
!567 = !DILocation(line: 416, column: 51, scope: !562, atomGroup: 5, atomRank: 2)
!568 = !DILocation(line: 416, column: 71, scope: !562, atomGroup: 5, atomRank: 1)
!569 = !DILocation(line: 416, column: 73, scope: !562)
!570 = !DILocation(line: 416, column: 73, scope: !562, atomGroup: 6, atomRank: 2)
!571 = !DILocation(line: 416, column: 89, scope: !562, atomGroup: 6, atomRank: 1)
!572 = !DILocation(line: 416, column: 91, scope: !562)
!573 = !DILocation(line: 416, column: 91, scope: !562, atomGroup: 7, atomRank: 2)
!574 = !DILocation(line: 416, column: 89, scope: !562, atomGroup: 7, atomRank: 1)
!575 = !DILocation(line: 417, column: 5, scope: !576)
!576 = distinct !DILexicalBlock(scope: !535, file: !158, line: 417, column: 5)
!577 = !DILocation(line: 417, column: 5, scope: !576, atomGroup: 9, atomRank: 2)
!578 = !DILocation(line: 417, column: 23, scope: !576, atomGroup: 9, atomRank: 1)
!579 = !DILocation(line: 417, column: 25, scope: !576)
!580 = !DILocation(line: 417, column: 25, scope: !576, atomGroup: 10, atomRank: 2)
!581 = !DILocation(line: 417, column: 43, scope: !576, atomGroup: 10, atomRank: 1)
!582 = !DILocation(line: 417, column: 45, scope: !576)
!583 = !DILocation(line: 417, column: 69, scope: !576, atomGroup: 11, atomRank: 2)
!584 = !DILocation(line: 417, column: 72, scope: !576, atomGroup: 11, atomRank: 1)
!585 = !DILocation(line: 417, column: 74, scope: !576)
!586 = !DILocation(line: 417, column: 98, scope: !576, atomGroup: 12, atomRank: 2)
!587 = !DILocation(line: 417, column: 72, scope: !576, atomGroup: 12, atomRank: 1)
!588 = !DILocation(line: 418, column: 12, scope: !557, atomGroup: 14, atomRank: 2)
!589 = !DILocation(line: 0, scope: !557)
!590 = !DILocation(line: 418, column: 47, scope: !591, atomGroup: 15, atomRank: 2)
!591 = distinct !DILexicalBlock(scope: !557, file: !158, line: 418, column: 43)
!592 = !DILocation(line: 419, column: 6, scope: !593)
!593 = distinct !DILexicalBlock(scope: !535, file: !158, line: 419, column: 6)
!594 = !DILocation(line: 419, column: 6, scope: !593, atomGroup: 17, atomRank: 2)
!595 = !DILocation(line: 419, column: 6, scope: !593, atomGroup: 17, atomRank: 1)
!596 = !DILocation(line: 419, column: 40, scope: !593, atomGroup: 18, atomRank: 2)
!597 = !DILocation(line: 419, column: 33, scope: !593, atomGroup: 18, atomRank: 1)
!598 = !DILocation(line: 420, column: 6, scope: !535, atomGroup: 19, atomRank: 3)
!599 = !DILocation(line: 420, column: 6, scope: !535, atomGroup: 19, atomRank: 2)
!600 = !DILocation(line: 420, column: 26, scope: !535, atomGroup: 20, atomRank: 3)
!601 = !DILocation(line: 420, column: 26, scope: !535, atomGroup: 20, atomRank: 2)
!602 = !DILocation(line: 420, column: 46, scope: !603, atomGroup: 21, atomRank: 2)
!603 = distinct !DILexicalBlock(scope: !535, file: !158, line: 420, column: 45)
!604 = !DILocation(line: 420, column: 49, scope: !603, atomGroup: 21, atomRank: 1)
!605 = !DILocation(line: 421, column: 4, scope: !535, atomGroup: 24, atomRank: 3)
!606 = !DILocation(line: 421, column: 4, scope: !535, atomGroup: 24, atomRank: 2)
!607 = !DILocation(line: 421, column: 31, scope: !535, atomGroup: 25, atomRank: 3)
!608 = !DILocation(line: 421, column: 31, scope: !535, atomGroup: 25, atomRank: 2)
!609 = !DILocation(line: 421, column: 60, scope: !610, atomGroup: 26, atomRank: 2)
!610 = distinct !DILexicalBlock(scope: !535, file: !158, line: 421, column: 59)
!611 = !DILocation(line: 421, column: 61, scope: !610, atomGroup: 26, atomRank: 1)
!612 = !DILocation(line: 422, column: 29, scope: !535)
!613 = !DILocation(line: 422, column: 38, scope: !535)
!614 = !DILocation(line: 422, column: 5, scope: !535, atomGroup: 29, atomRank: 2)
!615 = !DILocation(line: 422, column: 74, scope: !535)
!616 = !DILocation(line: 422, column: 83, scope: !535)
!617 = !DILocation(line: 422, column: 50, scope: !535, atomGroup: 30, atomRank: 2)
!618 = !DILocation(line: 423, column: 115, scope: !535)
!619 = !DILocation(line: 423, column: 94, scope: !535, atomGroup: 31, atomRank: 2)
!620 = !DILocation(line: 423, column: 167, scope: !535)
!621 = !DILocation(line: 423, column: 146, scope: !535, atomGroup: 32, atomRank: 2)
!622 = !DILocation(line: 423, column: 227, scope: !535)
!623 = !DILocation(line: 423, column: 200, scope: !535, atomGroup: 33, atomRank: 2)
!624 = !DILocation(line: 423, column: 266, scope: !535)
!625 = !DILocation(line: 423, column: 239, scope: !535, atomGroup: 34, atomRank: 2)
!626 = !DILocation(line: 423, column: 280, scope: !627, atomGroup: 35, atomRank: 2)
!627 = distinct !DILexicalBlock(scope: !535, file: !158, line: 423, column: 276)
!628 = !DILocation(line: 423, column: 280, scope: !627, atomGroup: 35, atomRank: 1)
!629 = !DILocation(line: 423, column: 298, scope: !630, atomGroup: 37, atomRank: 2)
!630 = distinct !DILexicalBlock(scope: !535, file: !158, line: 423, column: 294)
!631 = !DILocation(line: 423, column: 298, scope: !630, atomGroup: 37, atomRank: 1)
!632 = !DILocation(line: 424, column: 50, scope: !559, atomGroup: 39, atomRank: 2)
!633 = !DILocation(line: 0, scope: !559)
!634 = !DILocation(line: 424, column: 80, scope: !635, atomGroup: 40, atomRank: 2)
!635 = distinct !DILexicalBlock(scope: !559, file: !158, line: 424, column: 76)
!636 = !DILocalVariable(name: "attacker", arg: 1, scope: !637, file: !638, line: 15, type: !133)
!637 = distinct !DISubprogram(name: "PA_Tier", scope: !638, file: !638, line: 15, type: !639, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !641, keyInstructions: true)
!638 = !DIFile(filename: "port/include/mod_power_armor.h", directory: "/tmp/bt3-pc-scratch-v1/finales-poder")
!639 = !DISubroutineType(types: !640)
!640 = !{!127, !133, !133}
!641 = !{!636, !642}
!642 = !DILocalVariable(name: "defender", arg: 2, scope: !637, file: !638, line: 15, type: !133)
!643 = !DILocation(line: 0, scope: !637, inlinedAt: !644)
!644 = distinct !DILocation(line: 425, column: 9, scope: !535)
!645 = !DILocation(line: 16, column: 13, scope: !646, inlinedAt: !644, atomGroup: 1, atomRank: 2)
!646 = distinct !DILexicalBlock(scope: !637, file: !638, line: 16, column: 5)
!647 = !DILocation(line: 16, column: 16, scope: !646, inlinedAt: !644, atomGroup: 1, atomRank: 1)
!648 = !DILocation(line: 17, column: 27, scope: !637, inlinedAt: !644)
!649 = !DILocation(line: 17, column: 17, scope: !637, inlinedAt: !644, atomGroup: 5, atomRank: 2)
!650 = !DILocation(line: 17, column: 9, scope: !637, inlinedAt: !644, atomGroup: 5, atomRank: 1)
!651 = !DILocalVariable(name: "attacker", arg: 1, scope: !652, file: !638, line: 11, type: !133)
!652 = distinct !DISubprogram(name: "PA_Outclassed", scope: !638, file: !638, line: 11, type: !639, scopeLine: 11, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !653, keyInstructions: true)
!653 = !{!651, !654}
!654 = !DILocalVariable(name: "defender", arg: 2, scope: !652, file: !638, line: 11, type: !133)
!655 = !DILocation(line: 0, scope: !652, inlinedAt: !656)
!656 = distinct !DILocation(line: 17, column: 33, scope: !637, inlinedAt: !644)
!657 = !DILocation(line: 13, column: 51, scope: !652, inlinedAt: !656)
!658 = !DILocation(line: 13, column: 41, scope: !652, inlinedAt: !656)
!659 = !DILocation(line: 13, column: 31, scope: !652, inlinedAt: !656, atomGroup: 1, atomRank: 2)
!660 = !DILocation(line: 17, column: 9, scope: !637, inlinedAt: !644)
!661 = !DILocation(line: 426, column: 1, scope: !535, atomGroup: 43, atomRank: 1)
!662 = !DISubprogram(name: "BtlAtk_GetGuardKiCost", scope: !158, file: !158, line: 105, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!663 = !DISubprogram(name: "BtlMember_SpendKi", scope: !158, file: !158, line: 93, type: !664, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!664 = !DISubroutineType(types: !665)
!665 = !{!161, !162, !161, !161}
!666 = !DISubprogram(name: "BtlMember_IsKiEmpty", scope: !158, file: !158, line: 94, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!667 = !DISubprogram(name: "BtlMember_AddBlast", scope: !158, file: !158, line: 95, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!668 = !DISubprogram(name: "BtlChar_PlayVoice", scope: !158, file: !158, line: 64, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!669 = !DISubprogram(name: "BtlAtk_GetPushOnGuard", scope: !158, file: !158, line: 116, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!670 = !DISubroutineType(types: !671)
!671 = !{!191, !162}
!672 = !DISubprogram(name: "BtlMove_SetImpulseYaw", scope: !158, file: !158, line: 76, type: !673, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!673 = !DISubroutineType(types: !674)
!674 = !{null, !162, !191, !191}
!675 = !DISubprogram(name: "BtlAtk_GetGuardFlagSel", scope: !158, file: !158, line: 129, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!676 = !DISubprogram(name: "BtlAtk_GetShakePowerB", scope: !158, file: !158, line: 121, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!677 = !DISubprogram(name: "BtlAtk_GetShakeTimeB", scope: !158, file: !158, line: 122, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!678 = !DISubprogram(name: "ChrCam_AddShake", scope: !158, file: !158, line: 69, type: !673, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!679 = !DISubprogram(name: "BtlChar_Vibrate", scope: !158, file: !158, line: 65, type: !673, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!680 = distinct !DISubprogram(name: "BtlHit_CheckNear", scope: !158, file: !158, line: 318, type: !159, scopeLine: 318, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !681, keyInstructions: true)
!681 = !{!682, !683, !684, !685, !686, !687}
!682 = !DILocalVariable(name: "a", arg: 1, scope: !680, file: !158, line: 318, type: !162)
!683 = !DILocalVariable(name: "b", arg: 2, scope: !680, file: !158, line: 318, type: !162)
!684 = !DILocalVariable(name: "pa", scope: !680, file: !158, line: 319, type: !176)
!685 = !DILocalVariable(name: "pb", scope: !680, file: !158, line: 320, type: !176)
!686 = !DILocalVariable(name: "d", scope: !680, file: !158, line: 321, type: !176)
!687 = !DILocalVariable(name: "range", scope: !680, file: !158, line: 322, type: !191)
!688 = distinct !DIAssignID()
!689 = !DILocation(line: 0, scope: !680)
!690 = distinct !DIAssignID()
!691 = distinct !DIAssignID()
!692 = !DILocation(line: 319, column: 5, scope: !680)
!693 = !DILocation(line: 320, column: 5, scope: !680)
!694 = !DILocation(line: 321, column: 5, scope: !680)
!695 = !DILocation(line: 324, column: 9, scope: !696)
!696 = distinct !DILexicalBlock(scope: !680, file: !158, line: 324, column: 9)
!697 = !DILocation(line: 324, column: 9, scope: !696, atomGroup: 1, atomRank: 2)
!698 = !DILocation(line: 324, column: 9, scope: !696, atomGroup: 1, atomRank: 1)
!699 = !DILocation(line: 327, column: 9, scope: !700)
!700 = distinct !DILexicalBlock(scope: !680, file: !158, line: 327, column: 9)
!701 = !DILocation(line: 327, column: 9, scope: !700, atomGroup: 3, atomRank: 2)
!702 = !DILocation(line: 327, column: 9, scope: !700, atomGroup: 3, atomRank: 1)
!703 = !DILocation(line: 329, column: 16, scope: !704)
!704 = distinct !DILexicalBlock(scope: !700, file: !158, line: 329, column: 16)
!705 = !DILocation(line: 329, column: 16, scope: !704, atomGroup: 5, atomRank: 2)
!706 = !DILocation(line: 329, column: 16, scope: !704, atomGroup: 5, atomRank: 1)
!707 = !DILocation(line: 0, scope: !700)
!708 = !DILocation(line: 334, column: 15, scope: !709, atomGroup: 8, atomRank: 2)
!709 = distinct !DILexicalBlock(scope: !680, file: !158, line: 334, column: 9)
!710 = !DILocation(line: 334, column: 15, scope: !709, atomGroup: 8, atomRank: 1)
!711 = !DILocation(line: 337, column: 23, scope: !712, atomGroup: 10, atomRank: 2)
!712 = distinct !DILexicalBlock(scope: !680, file: !158, line: 337, column: 9)
!713 = !DILocation(line: 337, column: 23, scope: !712, atomGroup: 10, atomRank: 1)
!714 = !DILocation(line: 340, column: 30, scope: !680)
!715 = !DILocation(line: 340, column: 5, scope: !680)
!716 = !DILocation(line: 341, column: 30, scope: !680)
!717 = !DILocation(line: 341, column: 5, scope: !680)
!718 = !DILocation(line: 342, column: 5, scope: !680)
!719 = !DILocation(line: 343, column: 9, scope: !720)
!720 = distinct !DILexicalBlock(scope: !680, file: !158, line: 343, column: 9)
!721 = !DILocation(line: 343, column: 25, scope: !720, atomGroup: 12, atomRank: 2)
!722 = !DILocation(line: 343, column: 25, scope: !720, atomGroup: 12, atomRank: 1)
!723 = !DILocation(line: 344, column: 9, scope: !724)
!724 = distinct !DILexicalBlock(scope: !720, file: !158, line: 343, column: 34)
!725 = !DILocation(line: 345, column: 13, scope: !726)
!726 = distinct !DILexicalBlock(scope: !724, file: !158, line: 345, column: 13)
!727 = !DILocation(line: 345, column: 13, scope: !726, atomGroup: 13, atomRank: 2)
!728 = !DILocation(line: 345, column: 13, scope: !726, atomGroup: 13, atomRank: 1)
!729 = !DILocation(line: 346, column: 13, scope: !730)
!730 = distinct !DILexicalBlock(scope: !726, file: !158, line: 345, column: 40)
!731 = !DILocation(line: 347, column: 9, scope: !730)
!732 = !DILocation(line: 350, column: 1, scope: !680)
!733 = !DILocation(line: 350, column: 1, scope: !680, atomGroup: 15, atomRank: 1)
!734 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !158, file: !158, line: 141, type: !735, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!735 = !DISubroutineType(types: !736)
!736 = !{!191, !161}
!737 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !158, file: !158, line: 143, type: !738, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!738 = !DISubroutineType(types: !739)
!739 = !{null, !161, !161, !740}
!740 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !176, size: 64)
!741 = !DISubprogram(name: "Vec4_Sub", scope: !158, file: !158, line: 145, type: !742, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!742 = !DISubroutineType(types: !743)
!743 = !{null, !740, !740, !740}
!744 = !DISubprogram(name: "Vec3_Length", scope: !158, file: !158, line: 146, type: !745, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!745 = !DISubroutineType(types: !746)
!746 = !{!191, !740}
!747 = distinct !DISubprogram(name: "Port_PercentImpact", scope: !158, file: !158, line: 380, type: !748, scopeLine: 380, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !750, keyInstructions: true)
!748 = !DISubroutineType(types: !749)
!749 = !{!127, !127, !127, !127, !127, !127}
!750 = !{!751, !752, !753, !754, !755, !756, !757, !758, !760, !761, !762, !763, !765, !766, !767, !770}
!751 = !DILocalVariable(name: "by", arg: 1, scope: !747, file: !158, line: 380, type: !127)
!752 = !DILocalVariable(name: "at", arg: 2, scope: !747, file: !158, line: 380, type: !127)
!753 = !DILocalVariable(name: "profile", arg: 3, scope: !747, file: !158, line: 380, type: !127)
!754 = !DILocalVariable(name: "costume", arg: 4, scope: !747, file: !158, line: 380, type: !127)
!755 = !DILocalVariable(name: "amount", arg: 5, scope: !747, file: !158, line: 380, type: !127)
!756 = !DILocalVariable(name: "src", scope: !747, file: !158, line: 384, type: !162)
!757 = !DILocalVariable(name: "dst", scope: !747, file: !158, line: 384, type: !162)
!758 = !DILocalVariable(name: "a", scope: !747, file: !158, line: 386, type: !759)
!759 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !546, size: 64)
!760 = !DILocalVariable(name: "b", scope: !747, file: !158, line: 386, type: !759)
!761 = !DILocalVariable(name: "attack", scope: !747, file: !158, line: 388, type: !133)
!762 = !DILocalVariable(name: "defense", scope: !747, file: !158, line: 389, type: !133)
!763 = !DILocalVariable(name: "x", scope: !747, file: !158, line: 391, type: !764)
!764 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!765 = !DILocalVariable(name: "y", scope: !747, file: !158, line: 391, type: !764)
!766 = !DILocalVariable(name: "value", scope: !747, file: !158, line: 391, type: !764)
!767 = !DILocalVariable(name: "rem", scope: !768, file: !158, line: 395, type: !764)
!768 = distinct !DILexicalBlock(scope: !769, file: !158, line: 393, column: 10)
!769 = distinct !DILexicalBlock(scope: !747, file: !158, line: 392, column: 8)
!770 = !DILocalVariable(name: "bit", scope: !768, file: !158, line: 396, type: !126)
!771 = !DILocation(line: 0, scope: !747)
!772 = !DILocation(line: 382, column: 15, scope: !773, atomGroup: 1, atomRank: 2)
!773 = distinct !DILexicalBlock(scope: !747, file: !158, line: 382, column: 8)
!774 = !DILocation(line: 382, column: 20, scope: !773, atomGroup: 1, atomRank: 1)
!775 = !DILocation(line: 382, column: 24, scope: !773)
!776 = !DILocation(line: 382, column: 24, scope: !773, atomGroup: 2, atomRank: 2)
!777 = !DILocation(line: 382, column: 50, scope: !773, atomGroup: 2, atomRank: 1)
!778 = !DILocation(line: 383, column: 12, scope: !773)
!779 = !DILocation(line: 383, column: 10, scope: !773, atomGroup: 6, atomRank: 2)
!780 = !DILocation(line: 383, column: 31, scope: !773, atomGroup: 6, atomRank: 1)
!781 = !DILocation(line: 383, column: 38, scope: !773)
!782 = !DILocation(line: 383, column: 36, scope: !773, atomGroup: 7, atomRank: 2)
!783 = !DILocation(line: 383, column: 31, scope: !773, atomGroup: 7, atomRank: 1)
!784 = !DILocation(line: 384, column: 36, scope: !747, atomGroup: 9, atomRank: 2)
!785 = !DILocation(line: 384, column: 57, scope: !747, atomGroup: 10, atomRank: 2)
!786 = !DILocation(line: 385, column: 9, scope: !787, atomGroup: 11, atomRank: 2)
!787 = distinct !DILexicalBlock(scope: !747, file: !158, line: 385, column: 8)
!788 = !DILocation(line: 385, column: 13, scope: !787, atomGroup: 11, atomRank: 1)
!789 = !DILocation(line: 386, column: 44, scope: !747, atomGroup: 14, atomRank: 2)
!790 = !DILocation(line: 386, column: 72, scope: !747, atomGroup: 15, atomRank: 2)
!791 = !DILocation(line: 387, column: 9, scope: !792, atomGroup: 16, atomRank: 2)
!792 = distinct !DILexicalBlock(scope: !747, file: !158, line: 387, column: 8)
!793 = !DILocation(line: 387, column: 11, scope: !792, atomGroup: 16, atomRank: 1)
!794 = !DILocation(line: 388, column: 55, scope: !747, atomGroup: 20, atomRank: 2)
!795 = !DILocation(line: 388, column: 48, scope: !747, atomGroup: 20, atomRank: 1)
!796 = !DILocation(line: 388, column: 70, scope: !747)
!797 = !DILocation(line: 388, column: 98, scope: !747)
!798 = !DILocation(line: 388, column: 76, scope: !747)
!799 = !DILocation(line: 388, column: 22, scope: !747, atomGroup: 19, atomRank: 2)
!800 = !DILocation(line: 389, column: 52, scope: !747)
!801 = !DILocation(line: 389, column: 61, scope: !747)
!802 = !DILocation(line: 389, column: 23, scope: !747, atomGroup: 22, atomRank: 2)
!803 = !DILocation(line: 390, column: 14, scope: !804, atomGroup: 23, atomRank: 2)
!804 = distinct !DILexicalBlock(scope: !747, file: !158, line: 390, column: 8)
!805 = !DILocation(line: 390, column: 18, scope: !804, atomGroup: 23, atomRank: 1)
!806 = !DILocation(line: 390, column: 40, scope: !804)
!807 = !DILocation(line: 390, column: 77, scope: !804, atomGroup: 25, atomRank: 2)
!808 = !DILocation(line: 390, column: 37, scope: !804, atomGroup: 25, atomRank: 1)
!809 = !DILocation(line: 392, column: 21, scope: !769)
!810 = !DILocation(line: 392, column: 10, scope: !769, atomGroup: 30, atomRank: 2)
!811 = !DILocation(line: 392, column: 10, scope: !769, atomGroup: 30, atomRank: 1)
!812 = !DILocation(line: 392, column: 46, scope: !769)
!813 = !DILocation(line: 392, column: 63, scope: !769, atomGroup: 31, atomRank: 2)
!814 = !DILocation(line: 392, column: 39, scope: !769)
!815 = !DILocation(line: 0, scope: !768)
!816 = !DILocation(line: 397, column: 18, scope: !817, atomGroup: 36, atomRank: 2)
!817 = distinct !DILexicalBlock(scope: !818, file: !158, line: 396, column: 46)
!818 = distinct !DILexicalBlock(scope: !768, file: !158, line: 396, column: 9)
!819 = !DILocation(line: 397, column: 26, scope: !817, atomGroup: 37, atomRank: 2)
!820 = !DILocation(line: 398, column: 19, scope: !821, atomGroup: 38, atomRank: 2)
!821 = distinct !DILexicalBlock(scope: !817, file: !158, line: 398, column: 16)
!822 = !DILocation(line: 398, column: 19, scope: !821, atomGroup: 38, atomRank: 1)
!823 = !DILocation(line: 399, column: 32, scope: !824)
!824 = distinct !DILexicalBlock(scope: !817, file: !158, line: 399, column: 16)
!825 = !DILocation(line: 399, column: 32, scope: !824, atomGroup: 41, atomRank: 2)
!826 = !DILocation(line: 399, column: 32, scope: !824, atomGroup: 41, atomRank: 1)
!827 = !DILocation(line: 399, column: 41, scope: !828, atomGroup: 42, atomRank: 2)
!828 = distinct !DILexicalBlock(scope: !824, file: !158, line: 399, column: 37)
!829 = !DILocation(line: 399, column: 52, scope: !830, atomGroup: 43, atomRank: 2)
!830 = distinct !DILexicalBlock(scope: !828, file: !158, line: 399, column: 49)
!831 = !DILocation(line: 399, column: 52, scope: !830, atomGroup: 43, atomRank: 1)
!832 = !DILocation(line: 399, column: 60, scope: !833, atomGroup: 44, atomRank: 2)
!833 = distinct !DILexicalBlock(scope: !830, file: !158, line: 399, column: 56)
!834 = !DILocation(line: 399, column: 65, scope: !833, atomGroup: 45, atomRank: 2)
!835 = !DILocation(line: 399, column: 73, scope: !833)
!836 = !DILocation(line: 0, scope: !817)
!837 = !DILocation(line: 396, column: 40, scope: !818, atomGroup: 46, atomRank: 2)
!838 = !DILocation(line: 396, column: 9, scope: !768, atomGroup: 34, atomRank: 1)
!839 = !DILocation(line: 396, column: 9, scope: !768, atomGroup: 35, atomRank: 1)
!840 = distinct !{!840, !841, !842}
!841 = !DILocation(line: 396, column: 9, scope: !768)
!842 = !DILocation(line: 400, column: 9, scope: !768)
!843 = !DILocation(line: 402, column: 12, scope: !747, atomGroup: 49, atomRank: 2)
!844 = !DILocation(line: 402, column: 12, scope: !747, atomGroup: 49, atomRank: 1)
!845 = !DILocation(line: 403, column: 1, scope: !747, atomGroup: 50, atomRank: 1)
!846 = !DISubprogram(name: "Port_PercentArmorActive", scope: !158, file: !158, line: 358, type: !847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!847 = !DISubroutineType(types: !848)
!848 = !{!127}
!849 = !DISubprogram(name: "BtlChar_GetCount", scope: !158, file: !158, line: 52, type: !850, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!850 = !DISubroutineType(types: !851)
!851 = !{!161}
!852 = !DISubprogram(name: "BtlChar_Get", scope: !158, file: !158, line: 53, type: !853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!853 = !DISubroutineType(types: !854)
!854 = !{!162, !161}
!855 = !DISubprogram(name: "BtlMember_GetActive", scope: !158, file: !158, line: 88, type: !856, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!856 = !DISubroutineType(types: !857)
!857 = !{!759, !162}
!858 = distinct !DISubprogram(name: "tournament_actor_power", scope: !158, file: !158, line: 362, type: !859, scopeLine: 362, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !861, keyInstructions: true)
!859 = !DISubroutineType(types: !860)
!860 = !{!133, !127, !127, !127}
!861 = !{!862, !863, !864}
!862 = !DILocalVariable(name: "actor", arg: 1, scope: !858, file: !158, line: 362, type: !127)
!863 = !DILocalVariable(name: "character", arg: 2, scope: !858, file: !158, line: 362, type: !127)
!864 = !DILocalVariable(name: "costume", arg: 3, scope: !858, file: !158, line: 362, type: !127)
!865 = !DILocation(line: 0, scope: !858)
!866 = !DILocation(line: 363, column: 30, scope: !858)
!867 = !DILocation(line: 363, column: 57, scope: !858)
!868 = !DILocation(line: 363, column: 9, scope: !858, atomGroup: 1, atomRank: 2)
!869 = !DILocation(line: 363, column: 2, scope: !858, atomGroup: 1, atomRank: 1)
!870 = !DISubprogram(name: "Port_PercentArmorTier", scope: !158, file: !158, line: 358, type: !639, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!871 = distinct !DISubprogram(name: "Port_PowerArmorStopsDamage", scope: !158, file: !158, line: 406, type: !536, scopeLine: 406, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !872, keyInstructions: true)
!872 = !{!873, !874, !875}
!873 = !DILocalVariable(name: "by", arg: 1, scope: !871, file: !158, line: 406, type: !127)
!874 = !DILocalVariable(name: "at", arg: 2, scope: !871, file: !158, line: 406, type: !127)
!875 = !DILocalVariable(name: "tier", scope: !876, file: !158, line: 407, type: !127)
!876 = distinct !DILexicalBlock(scope: !871, file: !158, line: 407, column: 5)
!877 = !DILocation(line: 0, scope: !871)
!878 = !DILocation(line: 407, column: 15, scope: !876, atomGroup: 1, atomRank: 2)
!879 = !DILocation(line: 0, scope: !876)
!880 = !DILocation(line: 407, column: 50, scope: !881, atomGroup: 2, atomRank: 2)
!881 = distinct !DILexicalBlock(scope: !876, file: !158, line: 407, column: 46)
!882 = !DILocation(line: 407, column: 50, scope: !881, atomGroup: 2, atomRank: 1)
!883 = !DILocation(line: 408, column: 12, scope: !871)
!884 = !DILocation(line: 408, column: 12, scope: !871, atomGroup: 5, atomRank: 2)
!885 = !DILocation(line: 408, column: 38, scope: !871, atomGroup: 5, atomRank: 1)
!886 = !DILocation(line: 408, column: 41, scope: !871)
!887 = !DILocation(line: 408, column: 68, scope: !871)
!888 = !DILocation(line: 409, column: 1, scope: !871, atomGroup: 6, atomRank: 1)
!889 = !DISubprogram(name: "Port_DragonPowerTier", scope: !158, file: !158, line: 405, type: !536, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!890 = distinct !DISubprogram(name: "percent_armor_tier", scope: !158, file: !158, line: 365, type: !536, scopeLine: 365, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !891, keyInstructions: true)
!891 = !{!892, !893, !894, !895, !896, !897, !898, !900}
!892 = !DILocalVariable(name: "by", arg: 1, scope: !890, file: !158, line: 365, type: !127)
!893 = !DILocalVariable(name: "at", arg: 2, scope: !890, file: !158, line: 365, type: !127)
!894 = !DILocalVariable(name: "attacker", scope: !890, file: !158, line: 367, type: !542)
!895 = !DILocalVariable(name: "defender", scope: !890, file: !158, line: 367, type: !542)
!896 = !DILocalVariable(name: "a", scope: !890, file: !158, line: 368, type: !545)
!897 = !DILocalVariable(name: "d", scope: !890, file: !158, line: 368, type: !545)
!898 = !DILocalVariable(name: "__r2l6", scope: !899, file: !158, line: 377, type: !133)
!899 = distinct !DILexicalBlock(scope: !890, file: !158, line: 377, column: 13)
!900 = !DILocalVariable(name: "__r2l7", scope: !899, file: !158, line: 377, type: !133)
!901 = !DILocation(line: 0, scope: !890)
!902 = !DILocation(line: 369, column: 16, scope: !903, atomGroup: 1, atomRank: 1)
!903 = distinct !DILexicalBlock(scope: !890, file: !158, line: 369, column: 9)
!904 = !DILocation(line: 369, column: 47, scope: !903)
!905 = !DILocation(line: 369, column: 44, scope: !903, atomGroup: 4, atomRank: 2)
!906 = !DILocation(line: 369, column: 66, scope: !903, atomGroup: 4, atomRank: 1)
!907 = !DILocation(line: 369, column: 75, scope: !903)
!908 = !DILocation(line: 369, column: 72, scope: !903, atomGroup: 5, atomRank: 2)
!909 = !DILocation(line: 369, column: 66, scope: !903, atomGroup: 5, atomRank: 1)
!910 = !DILocation(line: 371, column: 16, scope: !890, atomGroup: 7, atomRank: 3)
!911 = !DILocation(line: 371, column: 16, scope: !890, atomGroup: 7, atomRank: 2)
!912 = !DILocation(line: 372, column: 16, scope: !890, atomGroup: 8, atomRank: 3)
!913 = !DILocation(line: 372, column: 16, scope: !890, atomGroup: 8, atomRank: 2)
!914 = !DILocation(line: 373, column: 9, scope: !890, atomGroup: 10, atomRank: 2)
!915 = !DILocation(line: 373, column: 9, scope: !890, atomGroup: 10, atomRank: 1)
!916 = !DILocation(line: 373, column: 20, scope: !890)
!917 = !DILocation(line: 373, column: 9, scope: !890)
!918 = !DILocation(line: 373, column: 9, scope: !890, atomGroup: 9, atomRank: 3)
!919 = !DILocation(line: 373, column: 9, scope: !890, atomGroup: 9, atomRank: 2)
!920 = !DILocation(line: 374, column: 9, scope: !890, atomGroup: 12, atomRank: 2)
!921 = !DILocation(line: 374, column: 9, scope: !890, atomGroup: 12, atomRank: 1)
!922 = !DILocation(line: 374, column: 20, scope: !890)
!923 = !DILocation(line: 374, column: 9, scope: !890)
!924 = !DILocation(line: 374, column: 9, scope: !890, atomGroup: 11, atomRank: 3)
!925 = !DILocation(line: 374, column: 9, scope: !890, atomGroup: 11, atomRank: 2)
!926 = !DILocation(line: 375, column: 10, scope: !927, atomGroup: 13, atomRank: 2)
!927 = distinct !DILexicalBlock(scope: !890, file: !158, line: 375, column: 9)
!928 = !DILocation(line: 375, column: 12, scope: !927, atomGroup: 13, atomRank: 1)
!929 = !DILocation(line: 377, column: 66, scope: !899)
!930 = !DILocation(line: 377, column: 76, scope: !899)
!931 = !DILocation(line: 0, scope: !858, inlinedAt: !932)
!932 = distinct !DILocation(line: 377, column: 37, scope: !899)
!933 = !DILocation(line: 363, column: 30, scope: !858, inlinedAt: !932)
!934 = !DILocation(line: 363, column: 57, scope: !858, inlinedAt: !932)
!935 = !DILocation(line: 363, column: 9, scope: !858, inlinedAt: !932, atomGroup: 1, atomRank: 2)
!936 = !DILocation(line: 0, scope: !899)
!937 = !DILocation(line: 377, column: 138, scope: !899)
!938 = !DILocation(line: 377, column: 148, scope: !899)
!939 = !DILocation(line: 0, scope: !858, inlinedAt: !940)
!940 = distinct !DILocation(line: 377, column: 109, scope: !899)
!941 = !DILocation(line: 363, column: 30, scope: !858, inlinedAt: !940)
!942 = !DILocation(line: 363, column: 57, scope: !858, inlinedAt: !940)
!943 = !DILocation(line: 363, column: 9, scope: !858, inlinedAt: !940, atomGroup: 1, atomRank: 2)
!944 = !DILocation(line: 377, column: 159, scope: !899, atomGroup: 16, atomRank: 2)
!945 = !DILocation(line: 377, column: 5, scope: !890, atomGroup: 16, atomRank: 1)
!946 = !DILocation(line: 378, column: 1, scope: !890, atomGroup: 19, atomRank: 1)
!947 = !DISubprogram(name: "Port_NetActive", scope: !158, file: !158, line: 413, type: !847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!948 = !DISubprogram(name: "BattleReplay_IsActive", scope: !158, file: !158, line: 413, type: !847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!949 = !DISubprogram(name: "Port_StoryHeld", scope: !158, file: !158, line: 413, type: !950, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!950 = !DISubroutineType(types: !951)
!951 = !{!127, !127}
!952 = !DISubprogram(name: "Port_SequencePartner", scope: !158, file: !158, line: 413, type: !950, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!953 = !DISubprogram(name: "Port_CharaPowerValue", scope: !158, file: !158, line: 414, type: !954, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!954 = !DISubroutineType(types: !955)
!955 = !{!133, !127, !127}
!956 = !DISubprogram(name: "Port_WorldFinalPower", scope: !158, file: !158, line: 423, type: !957, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!957 = !DISubroutineType(types: !958)
!958 = !{!133, !127, !133}
!959 = !DISubprogram(name: "Port_WorldFinalRank", scope: !158, file: !158, line: 423, type: !950, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!960 = !DISubprogram(name: "Port_StoryActorPower", scope: !158, file: !158, line: 414, type: !536, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!961 = !DISubprogram(name: "Port_BattleScaleMode", scope: !158, file: !158, line: 424, type: !847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!962 = distinct !DISubprogram(name: "Port_Case07PowerTier", scope: !158, file: !158, line: 427, type: !536, scopeLine: 427, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !963, keyInstructions: true)
!963 = !{!964, !965, !966, !968, !969, !970, !972}
!964 = !DILocalVariable(name: "source", arg: 1, scope: !962, file: !158, line: 427, type: !127)
!965 = !DILocalVariable(name: "target", arg: 2, scope: !962, file: !158, line: 427, type: !127)
!966 = !DILocalVariable(name: "tier", scope: !967, file: !158, line: 428, type: !127)
!967 = distinct !DILexicalBlock(scope: !962, file: !158, line: 428, column: 5)
!968 = !DILocalVariable(name: "a", scope: !962, file: !158, line: 433, type: !545)
!969 = !DILocalVariable(name: "d", scope: !962, file: !158, line: 434, type: !545)
!970 = !DILocalVariable(name: "__r2l8", scope: !971, file: !158, line: 437, type: !133)
!971 = distinct !DILexicalBlock(scope: !962, file: !158, line: 437, column: 13)
!972 = !DILocalVariable(name: "__r2l9", scope: !971, file: !158, line: 437, type: !133)
!973 = !DILocation(line: 0, scope: !962)
!974 = !DILocation(line: 428, column: 15, scope: !967, atomGroup: 1, atomRank: 2)
!975 = !DILocation(line: 0, scope: !967)
!976 = !DILocation(line: 428, column: 58, scope: !977, atomGroup: 2, atomRank: 2)
!977 = distinct !DILexicalBlock(scope: !967, file: !158, line: 428, column: 54)
!978 = !DILocation(line: 429, column: 9, scope: !979)
!979 = distinct !DILexicalBlock(scope: !962, file: !158, line: 429, column: 9)
!980 = !DILocation(line: 429, column: 9, scope: !979, atomGroup: 4, atomRank: 2)
!981 = !DILocation(line: 429, column: 9, scope: !979, atomGroup: 4, atomRank: 1)
!982 = !DILocation(line: 430, column: 16, scope: !979, atomGroup: 5, atomRank: 2)
!983 = !DILocation(line: 430, column: 9, scope: !979, atomGroup: 5, atomRank: 1)
!984 = !DILocation(line: 433, column: 56, scope: !962)
!985 = !DILocation(line: 433, column: 36, scope: !962, atomGroup: 6, atomRank: 3)
!986 = !DILocation(line: 433, column: 36, scope: !962, atomGroup: 6, atomRank: 2)
!987 = !DILocation(line: 434, column: 56, scope: !962)
!988 = !DILocation(line: 434, column: 36, scope: !962, atomGroup: 7, atomRank: 3)
!989 = !DILocation(line: 434, column: 36, scope: !962, atomGroup: 7, atomRank: 2)
!990 = !DILocation(line: 435, column: 9, scope: !991)
!991 = distinct !DILexicalBlock(scope: !962, file: !158, line: 435, column: 9)
!992 = !DILocation(line: 435, column: 32, scope: !991, atomGroup: 8, atomRank: 2)
!993 = !DILocation(line: 435, column: 36, scope: !991, atomGroup: 8, atomRank: 1)
!994 = !DILocation(line: 437, column: 70, scope: !971)
!995 = !DILocation(line: 437, column: 80, scope: !971)
!996 = !DILocation(line: 0, scope: !858, inlinedAt: !997)
!997 = distinct !DILocation(line: 437, column: 37, scope: !971)
!998 = !DILocation(line: 363, column: 30, scope: !858, inlinedAt: !997)
!999 = !DILocation(line: 363, column: 57, scope: !858, inlinedAt: !997)
!1000 = !DILocation(line: 363, column: 9, scope: !858, inlinedAt: !997, atomGroup: 1, atomRank: 2)
!1001 = !DILocation(line: 0, scope: !971)
!1002 = !DILocation(line: 437, column: 146, scope: !971)
!1003 = !DILocation(line: 437, column: 156, scope: !971)
!1004 = !DILocation(line: 0, scope: !858, inlinedAt: !1005)
!1005 = distinct !DILocation(line: 437, column: 113, scope: !971)
!1006 = !DILocation(line: 363, column: 30, scope: !858, inlinedAt: !1005)
!1007 = !DILocation(line: 363, column: 57, scope: !858, inlinedAt: !1005)
!1008 = !DILocation(line: 363, column: 9, scope: !858, inlinedAt: !1005, atomGroup: 1, atomRank: 2)
!1009 = !DILocation(line: 0, scope: !637, inlinedAt: !1010)
!1010 = distinct !DILocation(line: 437, column: 167, scope: !971)
!1011 = !DILocation(line: 16, column: 13, scope: !646, inlinedAt: !1010, atomGroup: 1, atomRank: 2)
!1012 = !DILocation(line: 16, column: 16, scope: !646, inlinedAt: !1010, atomGroup: 1, atomRank: 1)
!1013 = !DILocation(line: 17, column: 27, scope: !637, inlinedAt: !1010)
!1014 = !DILocation(line: 17, column: 17, scope: !637, inlinedAt: !1010, atomGroup: 5, atomRank: 2)
!1015 = !DILocation(line: 17, column: 9, scope: !637, inlinedAt: !1010, atomGroup: 5, atomRank: 1)
!1016 = !DILocation(line: 0, scope: !652, inlinedAt: !1017)
!1017 = distinct !DILocation(line: 17, column: 33, scope: !637, inlinedAt: !1010)
!1018 = !DILocation(line: 13, column: 51, scope: !652, inlinedAt: !1017)
!1019 = !DILocation(line: 13, column: 41, scope: !652, inlinedAt: !1017)
!1020 = !DILocation(line: 13, column: 31, scope: !652, inlinedAt: !1017, atomGroup: 1, atomRank: 2)
!1021 = !DILocation(line: 17, column: 9, scope: !637, inlinedAt: !1010)
!1022 = !DILocation(line: 438, column: 1, scope: !962, atomGroup: 15, atomRank: 1)
!1023 = distinct !DISubprogram(name: "Port_CombatPowerGapForProfile", scope: !158, file: !158, line: 441, type: !1024, scopeLine: 441, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1026, keyInstructions: true)
!1024 = !DISubroutineType(types: !1025)
!1025 = !{!133, !127, !127, !127, !127}
!1026 = !{!1027, !1028, !1029, !1030, !1031, !1032, !1033, !1034, !1035, !1036}
!1027 = !DILocalVariable(name: "by", arg: 1, scope: !1023, file: !158, line: 441, type: !127)
!1028 = !DILocalVariable(name: "at", arg: 2, scope: !1023, file: !158, line: 441, type: !127)
!1029 = !DILocalVariable(name: "profile", arg: 3, scope: !1023, file: !158, line: 441, type: !127)
!1030 = !DILocalVariable(name: "costume", arg: 4, scope: !1023, file: !158, line: 441, type: !127)
!1031 = !DILocalVariable(name: "attacker", scope: !1023, file: !158, line: 445, type: !542)
!1032 = !DILocalVariable(name: "defender", scope: !1023, file: !158, line: 445, type: !542)
!1033 = !DILocalVariable(name: "a", scope: !1023, file: !158, line: 446, type: !545)
!1034 = !DILocalVariable(name: "d", scope: !1023, file: !158, line: 446, type: !545)
!1035 = !DILocalVariable(name: "attackPower", scope: !1023, file: !158, line: 447, type: !133)
!1036 = !DILocalVariable(name: "defensePower", scope: !1023, file: !158, line: 447, type: !133)
!1037 = !DILocation(line: 0, scope: !1023)
!1038 = !DILocation(line: 449, column: 16, scope: !1039, atomGroup: 1, atomRank: 1)
!1039 = distinct !DILexicalBlock(scope: !1023, file: !158, line: 449, column: 9)
!1040 = !DILocation(line: 449, column: 47, scope: !1039)
!1041 = !DILocation(line: 449, column: 44, scope: !1039, atomGroup: 4, atomRank: 2)
!1042 = !DILocation(line: 449, column: 66, scope: !1039, atomGroup: 4, atomRank: 1)
!1043 = !DILocation(line: 449, column: 75, scope: !1039)
!1044 = !DILocation(line: 449, column: 72, scope: !1039, atomGroup: 5, atomRank: 2)
!1045 = !DILocation(line: 449, column: 66, scope: !1039, atomGroup: 5, atomRank: 1)
!1046 = !DILocation(line: 451, column: 9, scope: !1047)
!1047 = distinct !DILexicalBlock(scope: !1023, file: !158, line: 451, column: 9)
!1048 = !DILocation(line: 451, column: 9, scope: !1047, atomGroup: 7, atomRank: 2)
!1049 = !DILocation(line: 451, column: 28, scope: !1047, atomGroup: 7, atomRank: 1)
!1050 = !DILocation(line: 451, column: 31, scope: !1047)
!1051 = !DILocation(line: 451, column: 31, scope: !1047, atomGroup: 8, atomRank: 2)
!1052 = !DILocation(line: 451, column: 53, scope: !1047, atomGroup: 8, atomRank: 1)
!1053 = !DILocation(line: 451, column: 56, scope: !1047)
!1054 = !DILocation(line: 451, column: 56, scope: !1047, atomGroup: 9, atomRank: 2)
!1055 = !DILocation(line: 451, column: 73, scope: !1047, atomGroup: 9, atomRank: 1)
!1056 = !DILocation(line: 451, column: 76, scope: !1047)
!1057 = !DILocation(line: 451, column: 76, scope: !1047, atomGroup: 10, atomRank: 2)
!1058 = !DILocation(line: 451, column: 100, scope: !1047, atomGroup: 10, atomRank: 1)
!1059 = !DILocation(line: 452, column: 9, scope: !1047)
!1060 = !DILocation(line: 452, column: 32, scope: !1047, atomGroup: 11, atomRank: 2)
!1061 = !DILocation(line: 452, column: 36, scope: !1047, atomGroup: 11, atomRank: 1)
!1062 = !DILocation(line: 452, column: 39, scope: !1047)
!1063 = !DILocation(line: 452, column: 39, scope: !1047, atomGroup: 12, atomRank: 2)
!1064 = !DILocation(line: 452, column: 36, scope: !1047, atomGroup: 12, atomRank: 1)
!1065 = !DILocation(line: 454, column: 16, scope: !1023, atomGroup: 14, atomRank: 3)
!1066 = !DILocation(line: 454, column: 16, scope: !1023, atomGroup: 14, atomRank: 2)
!1067 = !DILocation(line: 455, column: 16, scope: !1023, atomGroup: 15, atomRank: 3)
!1068 = !DILocation(line: 455, column: 16, scope: !1023, atomGroup: 15, atomRank: 2)
!1069 = !DILocation(line: 456, column: 9, scope: !1023, atomGroup: 17, atomRank: 2)
!1070 = !DILocation(line: 456, column: 9, scope: !1023, atomGroup: 17, atomRank: 1)
!1071 = !DILocation(line: 456, column: 20, scope: !1023)
!1072 = !DILocation(line: 456, column: 9, scope: !1023)
!1073 = !DILocation(line: 456, column: 9, scope: !1023, atomGroup: 16, atomRank: 3)
!1074 = !DILocation(line: 456, column: 9, scope: !1023, atomGroup: 16, atomRank: 2)
!1075 = !DILocation(line: 457, column: 9, scope: !1023, atomGroup: 19, atomRank: 2)
!1076 = !DILocation(line: 457, column: 9, scope: !1023, atomGroup: 19, atomRank: 1)
!1077 = !DILocation(line: 457, column: 20, scope: !1023)
!1078 = !DILocation(line: 457, column: 9, scope: !1023)
!1079 = !DILocation(line: 457, column: 9, scope: !1023, atomGroup: 18, atomRank: 3)
!1080 = !DILocation(line: 457, column: 9, scope: !1023, atomGroup: 18, atomRank: 2)
!1081 = !DILocation(line: 458, column: 10, scope: !1082, atomGroup: 20, atomRank: 2)
!1082 = distinct !DILexicalBlock(scope: !1023, file: !158, line: 458, column: 9)
!1083 = !DILocation(line: 458, column: 12, scope: !1082, atomGroup: 20, atomRank: 1)
!1084 = !DILocation(line: 460, column: 52, scope: !1023, atomGroup: 24, atomRank: 2)
!1085 = !DILocation(line: 460, column: 45, scope: !1023, atomGroup: 24, atomRank: 1)
!1086 = !DILocation(line: 460, column: 67, scope: !1023)
!1087 = !DILocation(line: 460, column: 95, scope: !1023)
!1088 = !DILocation(line: 460, column: 73, scope: !1023)
!1089 = !DILocation(line: 460, column: 19, scope: !1023, atomGroup: 23, atomRank: 2)
!1090 = !DILocation(line: 461, column: 49, scope: !1023)
!1091 = !DILocation(line: 461, column: 59, scope: !1023)
!1092 = !DILocation(line: 461, column: 20, scope: !1023, atomGroup: 26, atomRank: 2)
!1093 = !DILocation(line: 0, scope: !637, inlinedAt: !1094)
!1094 = distinct !DILocation(line: 462, column: 12, scope: !1023)
!1095 = !DILocation(line: 16, column: 13, scope: !646, inlinedAt: !1094, atomGroup: 1, atomRank: 2)
!1096 = !DILocation(line: 16, column: 16, scope: !646, inlinedAt: !1094, atomGroup: 1, atomRank: 1)
!1097 = !DILocation(line: 462, column: 67, scope: !1023)
!1098 = !DILocation(line: 462, column: 12, scope: !1023)
!1099 = !DILocation(line: 463, column: 1, scope: !1023, atomGroup: 29, atomRank: 1)
!1100 = !DISubprogram(name: "Port_StoryActive", scope: !158, file: !158, line: 443, type: !847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1101 = !DISubprogram(name: "Port_ScenarioActive", scope: !158, file: !158, line: 443, type: !847, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1102 = distinct !DISubprogram(name: "Port_CombatPowerGap", scope: !158, file: !158, line: 464, type: !954, scopeLine: 464, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1103, keyInstructions: true)
!1103 = !{!1104, !1105}
!1104 = !DILocalVariable(name: "by", arg: 1, scope: !1102, file: !158, line: 464, type: !127)
!1105 = !DILocalVariable(name: "at", arg: 2, scope: !1102, file: !158, line: 464, type: !127)
!1106 = !DILocation(line: 0, scope: !1102)
!1107 = !DILocation(line: 465, column: 12, scope: !1102, atomGroup: 1, atomRank: 2)
!1108 = !DILocation(line: 465, column: 5, scope: !1102, atomGroup: 1, atomRank: 1)
!1109 = distinct !DISubprogram(name: "Port_PowerArmorProtectsFinish", scope: !158, file: !158, line: 470, type: !536, scopeLine: 470, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1110, keyInstructions: true)
!1110 = !{!1111, !1112}
!1111 = !DILocalVariable(name: "by", arg: 1, scope: !1109, file: !158, line: 470, type: !127)
!1112 = !DILocalVariable(name: "at", arg: 2, scope: !1109, file: !158, line: 470, type: !127)
!1113 = !DILocation(line: 0, scope: !1109)
!1114 = !DILocation(line: 0, scope: !871, inlinedAt: !1115)
!1115 = distinct !DILocation(line: 471, column: 12, scope: !1109)
!1116 = !DILocation(line: 407, column: 15, scope: !876, inlinedAt: !1115, atomGroup: 1, atomRank: 2)
!1117 = !DILocation(line: 0, scope: !876, inlinedAt: !1115)
!1118 = !DILocation(line: 407, column: 50, scope: !881, inlinedAt: !1115, atomGroup: 2, atomRank: 2)
!1119 = !DILocation(line: 408, column: 12, scope: !871, inlinedAt: !1115)
!1120 = !DILocation(line: 408, column: 12, scope: !871, inlinedAt: !1115, atomGroup: 5, atomRank: 2)
!1121 = !DILocation(line: 408, column: 38, scope: !871, inlinedAt: !1115, atomGroup: 5, atomRank: 1)
!1122 = !DILocation(line: 408, column: 41, scope: !871, inlinedAt: !1115)
!1123 = !DILocation(line: 408, column: 68, scope: !871, inlinedAt: !1115)
!1124 = !DILocation(line: 471, column: 47, scope: !1109, atomGroup: 201, atomRank: 1)
!1125 = !DILocation(line: 407, column: 50, scope: !881, inlinedAt: !1115, atomGroup: 2, atomRank: 1)
!1126 = !DILocation(line: 471, column: 47, scope: !1109, atomGroup: 2, atomRank: 1)
!1127 = !DILocation(line: 0, scope: !1102, inlinedAt: !1128)
!1128 = distinct !DILocation(line: 471, column: 50, scope: !1109)
!1129 = !DILocation(line: 465, column: 12, scope: !1102, inlinedAt: !1128, atomGroup: 1, atomRank: 2)
!1130 = !DILocation(line: 471, column: 78, scope: !1109)
!1131 = !DILocation(line: 471, column: 47, scope: !1109, atomGroup: 1, atomRank: 2)
!1132 = !DILocation(line: 471, column: 47, scope: !1109)
!1133 = !DILocation(line: 471, column: 5, scope: !1109, atomGroup: 1, atomRank: 1)
!1134 = distinct !DISubprogram(name: "BtlHit_CheckGrab", scope: !158, file: !158, line: 478, type: !159, scopeLine: 478, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1135, keyInstructions: true)
!1135 = !{!1136, !1137, !1138, !1139, !1140, !1141, !1142, !1143, !1144, !1145, !1146, !1160, !1161, !1164, !1165}
!1136 = !DILocalVariable(name: "a", arg: 1, scope: !1134, file: !158, line: 478, type: !162)
!1137 = !DILocalVariable(name: "b", arg: 2, scope: !1134, file: !158, line: 478, type: !162)
!1138 = !DILocalVariable(name: "pa", scope: !1134, file: !158, line: 479, type: !176)
!1139 = !DILocalVariable(name: "pb", scope: !1134, file: !158, line: 480, type: !176)
!1140 = !DILocalVariable(name: "d", scope: !1134, file: !158, line: 481, type: !176)
!1141 = !DILocalVariable(name: "dir", scope: !1134, file: !158, line: 482, type: !161)
!1142 = !DILocalVariable(name: "n", scope: !1134, file: !158, line: 483, type: !161)
!1143 = !DILocalVariable(name: "range", scope: !1134, file: !158, line: 484, type: !191)
!1144 = !DILocalVariable(name: "flags", scope: !1134, file: !158, line: 485, type: !128)
!1145 = !DILocalVariable(name: "t", scope: !1134, file: !158, line: 486, type: !161)
!1146 = !DILocalVariable(name: "g", scope: !1134, file: !158, line: 487, type: !1147)
!1147 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1148, size: 32)
!1148 = !DIDerivedType(tag: DW_TAG_typedef, name: "HitGauge", file: !164, line: 87, baseType: !1149)
!1149 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HitGauge", file: !164, line: 77, size: 288, elements: !1150)
!1150 = !{!1151, !1152, !1153, !1154, !1155, !1156, !1157, !1158, !1159}
!1151 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !1149, file: !164, line: 78, baseType: !161, size: 32)
!1152 = !DIDerivedType(tag: DW_TAG_member, name: "healthMax", scope: !1149, file: !164, line: 79, baseType: !161, size: 32, offset: 32)
!1153 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !1149, file: !164, line: 80, baseType: !161, size: 32, offset: 64)
!1154 = !DIDerivedType(tag: DW_TAG_member, name: "ki", scope: !1149, file: !164, line: 81, baseType: !161, size: 32, offset: 96)
!1155 = !DIDerivedType(tag: DW_TAG_member, name: "kiMax", scope: !1149, file: !164, line: 82, baseType: !161, size: 32, offset: 128)
!1156 = !DIDerivedType(tag: DW_TAG_member, name: "blast", scope: !1149, file: !164, line: 83, baseType: !161, size: 32, offset: 160)
!1157 = !DIDerivedType(tag: DW_TAG_member, name: "blastMax", scope: !1149, file: !164, line: 84, baseType: !161, size: 32, offset: 192)
!1158 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !1149, file: !164, line: 85, baseType: !161, size: 32, offset: 224)
!1159 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !1149, file: !164, line: 86, baseType: !161, size: 32, offset: 256)
!1160 = !DILocalVariable(name: "is800", scope: !1134, file: !158, line: 488, type: !161)
!1161 = !DILocalVariable(name: "__r2l10", scope: !1162, file: !158, line: 509, type: !1163)
!1162 = distinct !DILexicalBlock(scope: !1134, file: !158, line: 509, column: 10)
!1163 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1148, size: 64)
!1164 = !DILocalVariable(name: "__r2l11", scope: !1162, file: !158, line: 509, type: !161)
!1165 = !DILabel(scope: !1134, name: "end", file: !158, line: 545, column: 1)
!1166 = distinct !DIAssignID()
!1167 = !DILocation(line: 0, scope: !1134)
!1168 = distinct !DIAssignID()
!1169 = distinct !DIAssignID()
!1170 = !DILocation(line: 479, column: 5, scope: !1134)
!1171 = !DILocation(line: 480, column: 5, scope: !1134)
!1172 = !DILocation(line: 481, column: 5, scope: !1134)
!1173 = !DILocation(line: 490, column: 9, scope: !1174)
!1174 = distinct !DILexicalBlock(scope: !1134, file: !158, line: 490, column: 9)
!1175 = !DILocation(line: 490, column: 9, scope: !1174, atomGroup: 1, atomRank: 2)
!1176 = !DILocation(line: 490, column: 9, scope: !1174, atomGroup: 1, atomRank: 1)
!1177 = !DILocation(line: 494, column: 9, scope: !1178)
!1178 = distinct !DILexicalBlock(scope: !1134, file: !158, line: 494, column: 9)
!1179 = !DILocation(line: 494, column: 9, scope: !1178, atomGroup: 4, atomRank: 2)
!1180 = !DILocation(line: 494, column: 9, scope: !1178, atomGroup: 4, atomRank: 1)
!1181 = !DILocation(line: 497, column: 9, scope: !1182)
!1182 = distinct !DILexicalBlock(scope: !1134, file: !158, line: 497, column: 9)
!1183 = !DILocation(line: 497, column: 9, scope: !1182, atomGroup: 6, atomRank: 2)
!1184 = !DILocation(line: 497, column: 9, scope: !1182, atomGroup: 6, atomRank: 1)
!1185 = !DILocation(line: 500, column: 13, scope: !1186, atomGroup: 8, atomRank: 2)
!1186 = distinct !DILexicalBlock(scope: !1134, file: !158, line: 500, column: 9)
!1187 = !DILocation(line: 500, column: 13, scope: !1186, atomGroup: 8, atomRank: 1)
!1188 = !DILocation(line: 503, column: 5, scope: !1134)
!1189 = !DILocation(line: 504, column: 5, scope: !1134)
!1190 = !DILocation(line: 506, column: 31, scope: !1191)
!1191 = distinct !DILexicalBlock(scope: !1134, file: !158, line: 506, column: 8)
!1192 = !DILocation(line: 506, column: 41, scope: !1191)
!1193 = !DILocation(line: 506, column: 8, scope: !1191)
!1194 = !DILocation(line: 506, column: 48, scope: !1191, atomGroup: 10, atomRank: 2)
!1195 = !DILocation(line: 506, column: 48, scope: !1191, atomGroup: 10, atomRank: 1)
!1196 = !DILocation(line: 508, column: 9, scope: !1134)
!1197 = !DILocation(line: 508, column: 33, scope: !1134)
!1198 = !DILocation(line: 508, column: 33, scope: !1134, atomGroup: 12, atomRank: 2)
!1199 = !DILocation(line: 509, column: 35, scope: !1162, atomGroup: 14, atomRank: 2)
!1200 = !DILocation(line: 0, scope: !1162)
!1201 = !DILocalVariable(name: "n", arg: 1, scope: !1202, file: !158, line: 353, type: !161)
!1202 = distinct !DISubprogram(name: "BtlHit_FormIndex", scope: !158, file: !158, line: 353, type: !1203, scopeLine: 353, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1205, keyInstructions: true)
!1203 = !DISubroutineType(types: !1204)
!1204 = !{!161, !161, !1163}
!1205 = !{!1201, !1206}
!1206 = !DILocalVariable(name: "g", arg: 2, scope: !1202, file: !158, line: 353, type: !1163)
!1207 = !DILocation(line: 0, scope: !1202, inlinedAt: !1208)
!1208 = distinct !DILocation(line: 509, column: 92, scope: !1162)
!1209 = !DILocation(line: 354, column: 14, scope: !1202, inlinedAt: !1208)
!1210 = !DILocation(line: 354, column: 24, scope: !1202, inlinedAt: !1208)
!1211 = !DILocation(line: 354, column: 32, scope: !1202, inlinedAt: !1208)
!1212 = !DILocation(line: 354, column: 18, scope: !1202, inlinedAt: !1208, atomGroup: 1, atomRank: 2)
!1213 = !DILocation(line: 510, column: 9, scope: !1214)
!1214 = distinct !DILexicalBlock(scope: !1134, file: !158, line: 510, column: 9)
!1215 = !DILocation(line: 510, column: 43, scope: !1214)
!1216 = !DILocation(line: 510, column: 30, scope: !1214)
!1217 = !DILocation(line: 510, column: 30, scope: !1214, atomGroup: 16, atomRank: 2)
!1218 = !DILocation(line: 510, column: 30, scope: !1214, atomGroup: 16, atomRank: 1)
!1219 = !DILocation(line: 513, column: 9, scope: !1220)
!1220 = distinct !DILexicalBlock(scope: !1134, file: !158, line: 513, column: 9)
!1221 = !DILocation(line: 513, column: 9, scope: !1220, atomGroup: 18, atomRank: 2)
!1222 = !DILocation(line: 513, column: 9, scope: !1220, atomGroup: 18, atomRank: 1)
!1223 = !DILocation(line: 517, column: 30, scope: !1134)
!1224 = !DILocation(line: 517, column: 5, scope: !1134)
!1225 = !DILocation(line: 518, column: 30, scope: !1134)
!1226 = !DILocation(line: 518, column: 5, scope: !1134)
!1227 = !DILocation(line: 519, column: 5, scope: !1134)
!1228 = !DILocation(line: 520, column: 17, scope: !1229)
!1229 = distinct !DILexicalBlock(scope: !1134, file: !158, line: 520, column: 9)
!1230 = !DILocation(line: 520, column: 15, scope: !1229, atomGroup: 21, atomRank: 2)
!1231 = !DILocation(line: 520, column: 15, scope: !1229, atomGroup: 21, atomRank: 1)
!1232 = !DILocation(line: 523, column: 30, scope: !1134)
!1233 = !DILocation(line: 523, column: 13, scope: !1134, atomGroup: 23, atomRank: 2)
!1234 = !DILocation(line: 524, column: 19, scope: !1134, atomGroup: 24, atomRank: 2)
!1235 = !DILocation(line: 525, column: 15, scope: !1134, atomGroup: 25, atomRank: 2)
!1236 = !DILocation(line: 526, column: 10, scope: !1237, atomGroup: 26, atomRank: 2)
!1237 = distinct !DILexicalBlock(scope: !1134, file: !158, line: 526, column: 9)
!1238 = !DILocation(line: 526, column: 9, scope: !1237, atomGroup: 26, atomRank: 1)
!1239 = !DILocation(line: 527, column: 13, scope: !1240, atomGroup: 27, atomRank: 2)
!1240 = distinct !DILexicalBlock(scope: !1237, file: !158, line: 526, column: 17)
!1241 = !DILocation(line: 528, column: 5, scope: !1240)
!1242 = !DILocation(line: 529, column: 9, scope: !1243, atomGroup: 28, atomRank: 2)
!1243 = distinct !DILexicalBlock(scope: !1134, file: !158, line: 529, column: 9)
!1244 = !DILocation(line: 529, column: 9, scope: !1243, atomGroup: 28, atomRank: 1)
!1245 = !DILocation(line: 533, column: 9, scope: !1134, atomGroup: 31, atomRank: 2)
!1246 = !DILocation(line: 534, column: 8, scope: !1134)
!1247 = !DILocation(line: 534, column: 14, scope: !1134)
!1248 = !DILocation(line: 534, column: 19, scope: !1134, atomGroup: 32, atomRank: 1)
!1249 = !DILocation(line: 535, column: 14, scope: !1134)
!1250 = !DILocation(line: 535, column: 20, scope: !1134, atomGroup: 33, atomRank: 1)
!1251 = !DILocation(line: 536, column: 20, scope: !1134)
!1252 = !DILocation(line: 536, column: 39, scope: !1134)
!1253 = !DILocation(line: 536, column: 39, scope: !1134, atomGroup: 34, atomRank: 2)
!1254 = !DILocation(line: 536, column: 14, scope: !1134)
!1255 = !DILocation(line: 536, column: 18, scope: !1134, atomGroup: 34, atomRank: 1)
!1256 = !DILocation(line: 537, column: 5, scope: !1134)
!1257 = !DILocation(line: 0, scope: !1258)
!1258 = distinct !DILexicalBlock(scope: !1134, file: !158, line: 538, column: 9)
!1259 = !DILocation(line: 543, column: 5, scope: !1134)
!1260 = !DILocation(line: 544, column: 5, scope: !1134)
!1261 = !DILocation(line: 547, column: 1, scope: !1134)
!1262 = !DILocation(line: 547, column: 1, scope: !1134, atomGroup: 40, atomRank: 1)
!1263 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !158, file: !158, line: 89, type: !1264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1264 = !DISubroutineType(types: !1265)
!1265 = !{!1163, !162}
!1266 = !DISubprogram(name: "BtlParam_GetFlags", scope: !158, file: !158, line: 133, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1267 = !DISubprogram(name: "BtlAnim_GetFlags", scope: !158, file: !158, line: 81, type: !1268, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1268 = !DISubroutineType(types: !1269)
!1269 = !{!128, !161}
!1270 = !DISubprogram(name: "BtlAnim_GetId", scope: !158, file: !158, line: 80, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1271 = !DISubprogram(name: "BtlSkill_GetFrames", scope: !158, file: !158, line: 138, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1272 = distinct !DISubprogram(name: "BtlHit_Stub", scope: !158, file: !158, line: 550, type: !850, scopeLine: 550, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, keyInstructions: true)
!1273 = !DILocation(line: 551, column: 5, scope: !1272, atomGroup: 1, atomRank: 1)
!1274 = distinct !DISubprogram(name: "BtlHit_CheckTouch", scope: !158, file: !158, line: 556, type: !159, scopeLine: 556, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1275, keyInstructions: true)
!1275 = !{!1276, !1277, !1278, !1279, !1283, !1284, !1285, !1286, !1287, !1289, !1291}
!1276 = !DILocalVariable(name: "a", arg: 1, scope: !1274, file: !158, line: 556, type: !162)
!1277 = !DILocalVariable(name: "b", arg: 2, scope: !1274, file: !158, line: 556, type: !162)
!1278 = !DILocalVariable(name: "d", scope: !1274, file: !158, line: 557, type: !176)
!1279 = !DILocalVariable(name: "h", scope: !1274, file: !158, line: 558, type: !1280)
!1280 = !DICompositeType(tag: DW_TAG_array_type, baseType: !191, size: 64, elements: !1281)
!1281 = !{!1282}
!1282 = !DISubrange(count: 2)
!1283 = !DILocalVariable(name: "k", scope: !1274, file: !158, line: 559, type: !191)
!1284 = !DILocalVariable(name: "hit", scope: !1274, file: !158, line: 560, type: !161)
!1285 = !DILocalVariable(name: "dist", scope: !1274, file: !158, line: 561, type: !191)
!1286 = !DILocalVariable(name: "pb", scope: !1274, file: !158, line: 562, type: !280)
!1287 = !DILocalVariable(name: "__r2l12", scope: !1288, file: !158, line: 573, type: !740)
!1288 = distinct !DILexicalBlock(scope: !1274, file: !158, line: 573, column: 6)
!1289 = !DILocalVariable(name: "__r2l13", scope: !1288, file: !158, line: 573, type: !1290)
!1290 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !176, size: 32)
!1291 = !DILocalVariable(name: "__r2l14", scope: !1288, file: !158, line: 573, type: !740)
!1292 = distinct !DIAssignID()
!1293 = !DILocation(line: 0, scope: !1274)
!1294 = !DILocation(line: 557, column: 5, scope: !1274)
!1295 = !DILocation(line: 564, column: 9, scope: !1296)
!1296 = distinct !DILexicalBlock(scope: !1274, file: !158, line: 564, column: 9)
!1297 = !DILocation(line: 564, column: 9, scope: !1296, atomGroup: 1, atomRank: 2)
!1298 = !DILocation(line: 564, column: 9, scope: !1296, atomGroup: 1, atomRank: 1)
!1299 = !DILocation(line: 567, column: 10, scope: !1300)
!1300 = distinct !DILexicalBlock(scope: !1274, file: !158, line: 567, column: 9)
!1301 = !DILocation(line: 567, column: 10, scope: !1300, atomGroup: 3, atomRank: 2)
!1302 = !DILocation(line: 567, column: 9, scope: !1300, atomGroup: 3, atomRank: 1)
!1303 = !DILocation(line: 571, column: 11, scope: !1274)
!1304 = !DILocation(line: 571, column: 42, scope: !1274, atomGroup: 6, atomRank: 3)
!1305 = !DILocation(line: 572, column: 10, scope: !1274, atomGroup: 7, atomRank: 3)
!1306 = !DILocation(line: 573, column: 32, scope: !1288)
!1307 = !DILocation(line: 0, scope: !1288)
!1308 = !DILocation(line: 573, column: 119, scope: !1288)
!1309 = !DILocation(line: 574, column: 12, scope: !1274, atomGroup: 11, atomRank: 2)
!1310 = !DILocation(line: 575, column: 37, scope: !1274)
!1311 = !DILocation(line: 575, column: 13, scope: !1274)
!1312 = !DILocation(line: 575, column: 44, scope: !1274)
!1313 = !DILocation(line: 575, column: 10, scope: !1274, atomGroup: 12, atomRank: 2)
!1314 = !DILocation(line: 576, column: 37, scope: !1274)
!1315 = !DILocation(line: 576, column: 13, scope: !1274)
!1316 = !DILocation(line: 576, column: 44, scope: !1274)
!1317 = !DILocation(line: 577, column: 14, scope: !1318, atomGroup: 14, atomRank: 2)
!1318 = distinct !DILexicalBlock(scope: !1274, file: !158, line: 577, column: 9)
!1319 = !DILocation(line: 577, column: 14, scope: !1318, atomGroup: 14, atomRank: 1)
!1320 = !DILocation(line: 578, column: 40, scope: !1321)
!1321 = distinct !DILexicalBlock(scope: !1318, file: !158, line: 577, column: 24)
!1322 = !DILocation(line: 578, column: 16, scope: !1321)
!1323 = !DILocation(line: 579, column: 40, scope: !1321)
!1324 = !DILocation(line: 579, column: 16, scope: !1321)
!1325 = !DILocation(line: 580, column: 13, scope: !1326)
!1326 = distinct !DILexicalBlock(scope: !1321, file: !158, line: 580, column: 13)
!1327 = !DILocation(line: 580, column: 23, scope: !1326)
!1328 = !DILocation(line: 580, column: 19, scope: !1326, atomGroup: 17, atomRank: 2)
!1329 = !DILocation(line: 580, column: 25, scope: !1326, atomGroup: 17, atomRank: 1)
!1330 = !DILocation(line: 584, column: 9, scope: !1331, atomGroup: 202, atomRank: 1)
!1331 = distinct !DILexicalBlock(scope: !1274, file: !158, line: 584, column: 9)
!1332 = !DILocation(line: 584, column: 9, scope: !1331, atomGroup: 20, atomRank: 1)
!1333 = !DILocation(line: 585, column: 9, scope: !1334)
!1334 = distinct !DILexicalBlock(scope: !1331, file: !158, line: 584, column: 14)
!1335 = !DILocation(line: 586, column: 9, scope: !1334)
!1336 = !DILocation(line: 587, column: 5, scope: !1334)
!1337 = !DILocation(line: 589, column: 1, scope: !1274)
!1338 = !DILocation(line: 589, column: 1, scope: !1274, atomGroup: 22, atomRank: 1)
!1339 = !DISubprogram(name: "BtlMove_IsBlockedByOpponent", scope: !158, file: !158, line: 75, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1340 = !DISubprogram(name: "BtlUtil_LengthXZ", scope: !158, file: !158, line: 148, type: !745, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1341 = !DISubprogram(name: "BtlCharApi_GetRadius", scope: !158, file: !158, line: 142, type: !735, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1342 = distinct !DISubprogram(name: "BtlHit_IsVoid", scope: !158, file: !158, line: 593, type: !159, scopeLine: 593, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1343, keyInstructions: true)
!1343 = !{!1344, !1345, !1346, !1347, !1348}
!1344 = !DILocalVariable(name: "atk", arg: 1, scope: !1342, file: !158, line: 593, type: !162)
!1345 = !DILocalVariable(name: "def", arg: 2, scope: !1342, file: !158, line: 593, type: !162)
!1346 = !DILocalVariable(name: "k", scope: !1342, file: !158, line: 594, type: !161)
!1347 = !DILocalVariable(name: "behind", scope: !1342, file: !158, line: 595, type: !161)
!1348 = !DILocalVariable(name: "flags", scope: !1342, file: !158, line: 596, type: !128)
!1349 = !DILocation(line: 0, scope: !1342)
!1350 = !DILocation(line: 594, column: 13, scope: !1342, atomGroup: 1, atomRank: 2)
!1351 = !DILocation(line: 598, column: 9, scope: !1352)
!1352 = distinct !DILexicalBlock(scope: !1342, file: !158, line: 598, column: 9)
!1353 = !DILocation(line: 598, column: 9, scope: !1352, atomGroup: 2, atomRank: 2)
!1354 = !DILocation(line: 598, column: 9, scope: !1352, atomGroup: 2, atomRank: 1)
!1355 = !DILocation(line: 601, column: 11, scope: !1356, atomGroup: 4, atomRank: 2)
!1356 = distinct !DILexicalBlock(scope: !1342, file: !158, line: 601, column: 9)
!1357 = !DILocation(line: 601, column: 11, scope: !1356, atomGroup: 4, atomRank: 1)
!1358 = !DILocation(line: 602, column: 13, scope: !1359)
!1359 = distinct !DILexicalBlock(scope: !1360, file: !158, line: 602, column: 13)
!1360 = distinct !DILexicalBlock(scope: !1356, file: !158, line: 601, column: 20)
!1361 = !DILocation(line: 602, column: 13, scope: !1359, atomGroup: 5, atomRank: 2)
!1362 = !DILocation(line: 602, column: 13, scope: !1359, atomGroup: 5, atomRank: 1)
!1363 = !DILocation(line: 606, column: 13, scope: !1364)
!1364 = distinct !DILexicalBlock(scope: !1365, file: !158, line: 606, column: 13)
!1365 = distinct !DILexicalBlock(scope: !1356, file: !158, line: 605, column: 12)
!1366 = !DILocation(line: 606, column: 13, scope: !1364, atomGroup: 7, atomRank: 2)
!1367 = !DILocation(line: 606, column: 13, scope: !1364, atomGroup: 7, atomRank: 1)
!1368 = !DILocation(line: 0, scope: !157, inlinedAt: !1369)
!1369 = distinct !DILocation(line: 610, column: 14, scope: !1342)
!1370 = !DILocation(line: 154, column: 35, scope: !157, inlinedAt: !1369, atomGroup: 1, atomRank: 3)
!1371 = !DILocation(line: 154, column: 35, scope: !157, inlinedAt: !1369, atomGroup: 1, atomRank: 2)
!1372 = !DILocation(line: 155, column: 41, scope: !157, inlinedAt: !1369)
!1373 = !DILocation(line: 155, column: 45, scope: !157, inlinedAt: !1369)
!1374 = !DILocation(line: 155, column: 66, scope: !157, inlinedAt: !1369)
!1375 = !DILocation(line: 155, column: 43, scope: !157, inlinedAt: !1369)
!1376 = !DILocation(line: 155, column: 15, scope: !157, inlinedAt: !1369, atomGroup: 2, atomRank: 2)
!1377 = !DILocation(line: 157, column: 35, scope: !157, inlinedAt: !1369)
!1378 = !DILocation(line: 157, column: 56, scope: !157, inlinedAt: !1369)
!1379 = !DILocation(line: 157, column: 33, scope: !157, inlinedAt: !1369)
!1380 = !DILocation(line: 157, column: 11, scope: !157, inlinedAt: !1369, atomGroup: 3, atomRank: 2)
!1381 = !DILocation(line: 611, column: 30, scope: !1342)
!1382 = !DILocation(line: 611, column: 13, scope: !1342, atomGroup: 10, atomRank: 2)
!1383 = !DILocation(line: 612, column: 9, scope: !1384)
!1384 = distinct !DILexicalBlock(scope: !1342, file: !158, line: 612, column: 9)
!1385 = !DILocation(line: 612, column: 27, scope: !1384, atomGroup: 11, atomRank: 2)
!1386 = !DILocation(line: 612, column: 27, scope: !1384, atomGroup: 11, atomRank: 1)
!1387 = !DILocation(line: 158, column: 9, scope: !295, inlinedAt: !1369)
!1388 = !DILocation(line: 158, column: 30, scope: !295, inlinedAt: !1369, atomGroup: 4, atomRank: 2)
!1389 = !DILocation(line: 613, column: 19, scope: !1390, atomGroup: 12, atomRank: 1)
!1390 = distinct !DILexicalBlock(scope: !1391, file: !158, line: 613, column: 13)
!1391 = distinct !DILexicalBlock(scope: !1384, file: !158, line: 612, column: 36)
!1392 = !DILocation(line: 622, column: 5, scope: !1342, atomGroup: 17, atomRank: 1)
!1393 = !DILocation(line: 623, column: 1, scope: !1342, atomGroup: 18, atomRank: 1)
!1394 = !DISubprogram(name: "BtlAtk_GetId", scope: !158, file: !158, line: 99, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1395 = distinct !DISubprogram(name: "BtlHit_CheckDodge", scope: !158, file: !158, line: 630, type: !159, scopeLine: 630, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1396, keyInstructions: true)
!1396 = !{!1397, !1398, !1399, !1400, !1401, !1402, !1403, !1404, !1405, !1406, !1407, !1408, !1409, !1410}
!1397 = !DILocalVariable(name: "atk", arg: 1, scope: !1395, file: !158, line: 630, type: !162)
!1398 = !DILocalVariable(name: "def", arg: 2, scope: !1395, file: !158, line: 630, type: !162)
!1399 = !DILocalVariable(name: "flags", scope: !1395, file: !158, line: 631, type: !128)
!1400 = !DILocalVariable(name: "st", scope: !1395, file: !158, line: 632, type: !128)
!1401 = !DILocalVariable(name: "lvl", scope: !1395, file: !158, line: 633, type: !161)
!1402 = !DILocalVariable(name: "half", scope: !1395, file: !158, line: 634, type: !161)
!1403 = !DILocalVariable(name: "on", scope: !1395, file: !158, line: 635, type: !161)
!1404 = !DILocalVariable(name: "done", scope: !1395, file: !158, line: 636, type: !161)
!1405 = !DILocalVariable(name: "strike", scope: !1395, file: !158, line: 637, type: !161)
!1406 = !DILocalVariable(name: "free", scope: !1395, file: !158, line: 638, type: !161)
!1407 = !DILocalVariable(name: "counted", scope: !1395, file: !158, line: 639, type: !161)
!1408 = !DILocalVariable(name: "paid", scope: !1395, file: !158, line: 640, type: !161)
!1409 = !DILocalVariable(name: "dir", scope: !1395, file: !158, line: 641, type: !161)
!1410 = !DILocalVariable(name: "d", scope: !1411, file: !158, line: 655, type: !161)
!1411 = distinct !DILexicalBlock(scope: !1412, file: !158, line: 654, column: 24)
!1412 = distinct !DILexicalBlock(scope: !1395, file: !158, line: 654, column: 9)
!1413 = !DILocation(line: 0, scope: !1395)
!1414 = !DILocation(line: 643, column: 10, scope: !1415)
!1415 = distinct !DILexicalBlock(scope: !1395, file: !158, line: 643, column: 9)
!1416 = !DILocation(line: 643, column: 10, scope: !1415, atomGroup: 1, atomRank: 2)
!1417 = !DILocation(line: 643, column: 9, scope: !1415, atomGroup: 1, atomRank: 1)
!1418 = !DILocation(line: 646, column: 9, scope: !1419)
!1419 = distinct !DILexicalBlock(scope: !1395, file: !158, line: 646, column: 9)
!1420 = !DILocation(line: 646, column: 9, scope: !1419, atomGroup: 3, atomRank: 2)
!1421 = !DILocation(line: 646, column: 9, scope: !1419, atomGroup: 3, atomRank: 1)
!1422 = !DILocation(line: 649, column: 27, scope: !1395)
!1423 = !DILocation(line: 649, column: 10, scope: !1395, atomGroup: 5, atomRank: 2)
!1424 = !DILocation(line: 651, column: 12, scope: !1425)
!1425 = distinct !DILexicalBlock(scope: !1395, file: !158, line: 651, column: 9)
!1426 = !DILocation(line: 651, column: 12, scope: !1425, atomGroup: 7, atomRank: 2)
!1427 = !DILocation(line: 651, column: 12, scope: !1425, atomGroup: 7, atomRank: 1)
!1428 = !DILocation(line: 654, column: 12, scope: !1412)
!1429 = !DILocation(line: 654, column: 12, scope: !1412, atomGroup: 9, atomRank: 2)
!1430 = !DILocation(line: 654, column: 12, scope: !1412, atomGroup: 9, atomRank: 1)
!1431 = !DILocation(line: 655, column: 17, scope: !1411)
!1432 = !DILocation(line: 655, column: 38, scope: !1411)
!1433 = !DILocation(line: 655, column: 38, scope: !1411, atomGroup: 10, atomRank: 3)
!1434 = !DILocation(line: 0, scope: !1411)
!1435 = !DILocation(line: 656, column: 15, scope: !1411)
!1436 = !DILocation(line: 656, column: 36, scope: !1411)
!1437 = !DILocation(line: 656, column: 11, scope: !1411, atomGroup: 11, atomRank: 2)
!1438 = !DILocation(line: 657, column: 15, scope: !1439, atomGroup: 12, atomRank: 2)
!1439 = distinct !DILexicalBlock(scope: !1411, file: !158, line: 657, column: 13)
!1440 = !DILocation(line: 657, column: 15, scope: !1439, atomGroup: 12, atomRank: 1)
!1441 = !DILocation(line: 660, column: 13, scope: !1442)
!1442 = distinct !DILexicalBlock(scope: !1411, file: !158, line: 660, column: 13)
!1443 = !DILocation(line: 660, column: 13, scope: !1442, atomGroup: 14, atomRank: 2)
!1444 = !DILocation(line: 664, column: 9, scope: !1445, atomGroup: 16, atomRank: 2)
!1445 = distinct !DILexicalBlock(scope: !1395, file: !158, line: 664, column: 9)
!1446 = !DILocation(line: 664, column: 9, scope: !1445, atomGroup: 16, atomRank: 1)
!1447 = !DILocation(line: 665, column: 17, scope: !1448, atomGroup: 17, atomRank: 2)
!1448 = distinct !DILexicalBlock(scope: !1445, file: !158, line: 664, column: 13)
!1449 = !DILocation(line: 671, column: 20, scope: !1448)
!1450 = !DILocation(line: 671, column: 20, scope: !1448, atomGroup: 23, atomRank: 2)
!1451 = !DILocation(line: 673, column: 19, scope: !1452, atomGroup: 25, atomRank: 1)
!1452 = distinct !DILexicalBlock(scope: !1448, file: !158, line: 673, column: 13)
!1453 = !DILocation(line: 676, column: 13, scope: !1448, atomGroup: 27, atomRank: 2)
!1454 = !DILocation(line: 677, column: 17, scope: !1455, atomGroup: 28, atomRank: 2)
!1455 = distinct !DILexicalBlock(scope: !1448, file: !158, line: 677, column: 13)
!1456 = !DILocation(line: 677, column: 21, scope: !1455, atomGroup: 28, atomRank: 1)
!1457 = !DILocation(line: 0, scope: !313, inlinedAt: !1458)
!1458 = distinct !DILocation(line: 677, column: 39, scope: !1455)
!1459 = !DILocation(line: 187, column: 35, scope: !313, inlinedAt: !1458, atomGroup: 1, atomRank: 3)
!1460 = !DILocation(line: 187, column: 35, scope: !313, inlinedAt: !1458, atomGroup: 1, atomRank: 2)
!1461 = !DILocation(line: 189, column: 14, scope: !349, inlinedAt: !1458)
!1462 = !DILocation(line: 189, column: 20, scope: !349, inlinedAt: !1458)
!1463 = !DILocation(line: 189, column: 29, scope: !349, inlinedAt: !1458)
!1464 = !DILocation(line: 189, column: 29, scope: !349, inlinedAt: !1458, atomGroup: 2, atomRank: 2)
!1465 = !DILocation(line: 189, column: 29, scope: !349, inlinedAt: !1458, atomGroup: 2, atomRank: 1)
!1466 = !DILocation(line: 190, column: 21, scope: !355, inlinedAt: !1458)
!1467 = !DILocation(line: 190, column: 21, scope: !355, inlinedAt: !1458, atomGroup: 3, atomRank: 3)
!1468 = !DILocation(line: 190, column: 16, scope: !355, inlinedAt: !1458, atomGroup: 3, atomRank: 2)
!1469 = !DILocation(line: 190, column: 9, scope: !355, inlinedAt: !1458, atomGroup: 3, atomRank: 1)
!1470 = !DILocation(line: 192, column: 9, scope: !360, inlinedAt: !1458)
!1471 = !DILocation(line: 192, column: 9, scope: !360, inlinedAt: !1458, atomGroup: 4, atomRank: 2)
!1472 = !DILocation(line: 192, column: 9, scope: !360, inlinedAt: !1458, atomGroup: 4, atomRank: 1)
!1473 = !DILocation(line: 193, column: 28, scope: !364, inlinedAt: !1458)
!1474 = !DILocation(line: 193, column: 28, scope: !364, inlinedAt: !1458, atomGroup: 5, atomRank: 2)
!1475 = !DILocation(line: 193, column: 9, scope: !364, inlinedAt: !1458, atomGroup: 5, atomRank: 1)
!1476 = !DILocation(line: 677, column: 60, scope: !1455, atomGroup: 30, atomRank: 2)
!1477 = !DILocation(line: 677, column: 36, scope: !1455, atomGroup: 30, atomRank: 1)
!1478 = !DILocation(line: 678, column: 13, scope: !1479)
!1479 = distinct !DILexicalBlock(scope: !1455, file: !158, line: 677, column: 66)
!1480 = !DILocation(line: 681, column: 23, scope: !1481)
!1481 = distinct !DILexicalBlock(scope: !1479, file: !158, line: 681, column: 17)
!1482 = !DILocation(line: 681, column: 23, scope: !1481, atomGroup: 33, atomRank: 2)
!1483 = !DILocation(line: 681, column: 23, scope: !1481, atomGroup: 33, atomRank: 1)
!1484 = !DILocation(line: 686, column: 22, scope: !1485)
!1485 = distinct !DILexicalBlock(scope: !1486, file: !158, line: 686, column: 17)
!1486 = distinct !DILexicalBlock(scope: !1487, file: !158, line: 685, column: 20)
!1487 = distinct !DILexicalBlock(scope: !1448, file: !158, line: 685, column: 13)
!1488 = !DILocation(line: 686, column: 29, scope: !1485, atomGroup: 36, atomRank: 2)
!1489 = !DILocation(line: 686, column: 29, scope: !1485, atomGroup: 36, atomRank: 1)
!1490 = !DILocation(line: 687, column: 28, scope: !1491, atomGroup: 37, atomRank: 2)
!1491 = distinct !DILexicalBlock(scope: !1485, file: !158, line: 686, column: 34)
!1492 = !DILocation(line: 687, column: 28, scope: !1491, atomGroup: 37, atomRank: 1)
!1493 = !DILocation(line: 690, column: 13, scope: !1491)
!1494 = !DILocation(line: 0, scope: !1448)
!1495 = !DILocation(line: 691, column: 22, scope: !1496)
!1496 = distinct !DILexicalBlock(scope: !1486, file: !158, line: 691, column: 17)
!1497 = !DILocation(line: 691, column: 30, scope: !1496, atomGroup: 40, atomRank: 2)
!1498 = !DILocation(line: 691, column: 30, scope: !1496, atomGroup: 40, atomRank: 1)
!1499 = !DILocation(line: 692, column: 29, scope: !1500, atomGroup: 41, atomRank: 2)
!1500 = distinct !DILexicalBlock(scope: !1496, file: !158, line: 691, column: 35)
!1501 = !DILocation(line: 692, column: 29, scope: !1500, atomGroup: 41, atomRank: 1)
!1502 = !DILocation(line: 696, column: 13, scope: !1500)
!1503 = !DILocation(line: 0, scope: !1486)
!1504 = !DILocation(line: 697, column: 17, scope: !1505)
!1505 = distinct !DILexicalBlock(scope: !1486, file: !158, line: 697, column: 17)
!1506 = !DILocation(line: 697, column: 17, scope: !1505, atomGroup: 45, atomRank: 2)
!1507 = !DILocation(line: 697, column: 17, scope: !1505, atomGroup: 45, atomRank: 1)
!1508 = !DILocation(line: 701, column: 17, scope: !1509)
!1509 = distinct !DILexicalBlock(scope: !1486, file: !158, line: 701, column: 17)
!1510 = !DILocation(line: 701, column: 17, scope: !1509, atomGroup: 48, atomRank: 2)
!1511 = !DILocation(line: 701, column: 17, scope: !1509, atomGroup: 48, atomRank: 1)
!1512 = !DILocation(line: 705, column: 13, scope: !1513, atomGroup: 50, atomRank: 2)
!1513 = distinct !DILexicalBlock(scope: !1448, file: !158, line: 705, column: 13)
!1514 = !DILocation(line: 705, column: 13, scope: !1513, atomGroup: 50, atomRank: 1)
!1515 = !DILocation(line: 682, column: 24, scope: !1516)
!1516 = distinct !DILexicalBlock(scope: !1481, file: !158, line: 681, column: 35)
!1517 = !DILocation(line: 682, column: 52, scope: !1516, atomGroup: 34, atomRank: 3)
!1518 = !DILocation(line: 706, column: 17, scope: !1519, atomGroup: 51, atomRank: 1)
!1519 = distinct !DILexicalBlock(scope: !1520, file: !158, line: 706, column: 17)
!1520 = distinct !DILexicalBlock(scope: !1513, file: !158, line: 705, column: 19)
!1521 = !DILocation(line: 707, column: 17, scope: !1522)
!1522 = distinct !DILexicalBlock(scope: !1519, file: !158, line: 706, column: 23)
!1523 = !DILocation(line: 708, column: 17, scope: !1522)
!1524 = !DILocation(line: 747, column: 22, scope: !1525, atomGroup: 71, atomRank: 1)
!1525 = distinct !DILexicalBlock(scope: !1520, file: !158, line: 747, column: 17)
!1526 = !DILocation(line: 709, column: 24, scope: !1527, atomGroup: 52, atomRank: 1)
!1527 = distinct !DILexicalBlock(scope: !1519, file: !158, line: 709, column: 24)
!1528 = !DILocation(line: 710, column: 17, scope: !1529)
!1529 = distinct !DILexicalBlock(scope: !1527, file: !158, line: 709, column: 32)
!1530 = !DILocation(line: 747, column: 22, scope: !1525, atomGroup: 207, atomRank: 1)
!1531 = !DILocation(line: 712, column: 27, scope: !1532)
!1532 = distinct !DILexicalBlock(scope: !1533, file: !158, line: 712, column: 21)
!1533 = distinct !DILexicalBlock(scope: !1527, file: !158, line: 711, column: 20)
!1534 = !DILocation(line: 712, column: 27, scope: !1532, atomGroup: 53, atomRank: 2)
!1535 = !DILocation(line: 712, column: 27, scope: !1532, atomGroup: 53, atomRank: 1)
!1536 = !DILocation(line: 713, column: 27, scope: !1537, atomGroup: 54, atomRank: 2)
!1537 = distinct !DILexicalBlock(scope: !1532, file: !158, line: 712, column: 39)
!1538 = !DILocation(line: 714, column: 25, scope: !1539)
!1539 = distinct !DILexicalBlock(scope: !1537, file: !158, line: 714, column: 25)
!1540 = !DILocation(line: 714, column: 25, scope: !1539, atomGroup: 55, atomRank: 2)
!1541 = !DILocation(line: 714, column: 25, scope: !1539, atomGroup: 55, atomRank: 1)
!1542 = !DILocation(line: 717, column: 25, scope: !1543)
!1543 = distinct !DILexicalBlock(scope: !1537, file: !158, line: 717, column: 25)
!1544 = !DILocation(line: 717, column: 25, scope: !1543, atomGroup: 57, atomRank: 2)
!1545 = !DILocation(line: 717, column: 25, scope: !1543, atomGroup: 57, atomRank: 1)
!1546 = !DILocation(line: 721, column: 27, scope: !1547, atomGroup: 59, atomRank: 2)
!1547 = distinct !DILexicalBlock(scope: !1532, file: !158, line: 720, column: 24)
!1548 = !DILocation(line: 722, column: 25, scope: !1549)
!1549 = distinct !DILexicalBlock(scope: !1547, file: !158, line: 722, column: 25)
!1550 = !DILocation(line: 722, column: 25, scope: !1549, atomGroup: 60, atomRank: 2)
!1551 = !DILocation(line: 722, column: 25, scope: !1549, atomGroup: 60, atomRank: 1)
!1552 = !DILocation(line: 725, column: 25, scope: !1553)
!1553 = distinct !DILexicalBlock(scope: !1547, file: !158, line: 725, column: 25)
!1554 = !DILocation(line: 725, column: 25, scope: !1553, atomGroup: 62, atomRank: 2)
!1555 = !DILocation(line: 725, column: 25, scope: !1553, atomGroup: 62, atomRank: 1)
!1556 = !DILocation(line: 728, column: 25, scope: !1557)
!1557 = distinct !DILexicalBlock(scope: !1547, file: !158, line: 728, column: 25)
!1558 = !DILocation(line: 728, column: 25, scope: !1557, atomGroup: 64, atomRank: 2)
!1559 = !DILocation(line: 728, column: 25, scope: !1557, atomGroup: 64, atomRank: 1)
!1560 = !DILocation(line: 0, scope: !1532)
!1561 = !DILocation(line: 732, column: 17, scope: !1533, atomGroup: 66, atomRank: 1)
!1562 = !DILocation(line: 0, scope: !1563)
!1563 = distinct !DILexicalBlock(scope: !1533, file: !158, line: 732, column: 30)
!1564 = !DILocation(line: 743, column: 27, scope: !1565)
!1565 = distinct !DILexicalBlock(scope: !1533, file: !158, line: 743, column: 21)
!1566 = !DILocation(line: 743, column: 27, scope: !1565, atomGroup: 70, atomRank: 2)
!1567 = !DILocation(line: 743, column: 27, scope: !1565, atomGroup: 70, atomRank: 1)
!1568 = !DILocation(line: 744, column: 21, scope: !1569)
!1569 = distinct !DILexicalBlock(scope: !1565, file: !158, line: 743, column: 40)
!1570 = !DILocation(line: 747, column: 22, scope: !1525, atomGroup: 208, atomRank: 1)
!1571 = !DILocation(line: 747, column: 25, scope: !1525)
!1572 = !DILocation(line: 747, column: 25, scope: !1525, atomGroup: 72, atomRank: 2)
!1573 = !DILocation(line: 747, column: 22, scope: !1525, atomGroup: 72, atomRank: 1)
!1574 = !DILocation(line: 748, column: 17, scope: !1575)
!1575 = distinct !DILexicalBlock(scope: !1525, file: !158, line: 747, column: 58)
!1576 = !DILocation(line: 749, column: 13, scope: !1575)
!1577 = !DILocation(line: 750, column: 17, scope: !1578, atomGroup: 73, atomRank: 2)
!1578 = distinct !DILexicalBlock(scope: !1520, file: !158, line: 750, column: 17)
!1579 = !DILocation(line: 750, column: 17, scope: !1578, atomGroup: 73, atomRank: 1)
!1580 = !DILocation(line: 751, column: 30, scope: !1581)
!1581 = distinct !DILexicalBlock(scope: !1578, file: !158, line: 750, column: 26)
!1582 = !DILocation(line: 751, column: 30, scope: !1581, atomGroup: 74, atomRank: 2)
!1583 = !DILocation(line: 751, column: 17, scope: !1581, atomGroup: 74, atomRank: 1)
!1584 = !DILocation(line: 753, column: 21, scope: !1585)
!1585 = distinct !DILexicalBlock(scope: !1581, file: !158, line: 751, column: 38)
!1586 = !DILocation(line: 754, column: 21, scope: !1585, atomGroup: 75, atomRank: 1)
!1587 = !DILocation(line: 756, column: 21, scope: !1585)
!1588 = !DILocation(line: 757, column: 21, scope: !1585, atomGroup: 76, atomRank: 1)
!1589 = !DILocation(line: 763, column: 9, scope: !1590)
!1590 = distinct !DILexicalBlock(scope: !1395, file: !158, line: 763, column: 9)
!1591 = !DILocation(line: 763, column: 9, scope: !1590, atomGroup: 78, atomRank: 2)
!1592 = !DILocation(line: 763, column: 37, scope: !1590, atomGroup: 78, atomRank: 1)
!1593 = !DILocation(line: 763, column: 41, scope: !1590)
!1594 = !DILocation(line: 763, column: 65, scope: !1590)
!1595 = !DILocation(line: 763, column: 65, scope: !1590, atomGroup: 79, atomRank: 2)
!1596 = !DILocation(line: 763, column: 73, scope: !1590, atomGroup: 79, atomRank: 1)
!1597 = !DILocation(line: 763, column: 76, scope: !1590)
!1598 = !DILocation(line: 763, column: 98, scope: !1590, atomGroup: 80, atomRank: 2)
!1599 = !DILocation(line: 763, column: 103, scope: !1590, atomGroup: 80, atomRank: 1)
!1600 = !DILocation(line: 0, scope: !157, inlinedAt: !1601)
!1601 = distinct !DILocation(line: 764, column: 10, scope: !1590)
!1602 = !DILocation(line: 154, column: 35, scope: !157, inlinedAt: !1601, atomGroup: 1, atomRank: 3)
!1603 = !DILocation(line: 154, column: 35, scope: !157, inlinedAt: !1601, atomGroup: 1, atomRank: 2)
!1604 = !DILocation(line: 155, column: 41, scope: !157, inlinedAt: !1601)
!1605 = !DILocation(line: 155, column: 45, scope: !157, inlinedAt: !1601)
!1606 = !DILocation(line: 155, column: 66, scope: !157, inlinedAt: !1601)
!1607 = !DILocation(line: 155, column: 43, scope: !157, inlinedAt: !1601)
!1608 = !DILocation(line: 155, column: 15, scope: !157, inlinedAt: !1601, atomGroup: 2, atomRank: 2)
!1609 = !DILocation(line: 157, column: 35, scope: !157, inlinedAt: !1601)
!1610 = !DILocation(line: 157, column: 56, scope: !157, inlinedAt: !1601)
!1611 = !DILocation(line: 157, column: 33, scope: !157, inlinedAt: !1601)
!1612 = !DILocation(line: 157, column: 11, scope: !157, inlinedAt: !1601, atomGroup: 3, atomRank: 2)
!1613 = !DILocation(line: 158, column: 9, scope: !295, inlinedAt: !1601)
!1614 = !DILocation(line: 158, column: 30, scope: !295, inlinedAt: !1601, atomGroup: 4, atomRank: 2)
!1615 = !DILocation(line: 764, column: 40, scope: !1590, atomGroup: 81, atomRank: 1)
!1616 = !DILocation(line: 764, column: 48, scope: !1590)
!1617 = !DILocation(line: 764, column: 66, scope: !1590, atomGroup: 82, atomRank: 2)
!1618 = !DILocation(line: 764, column: 40, scope: !1590, atomGroup: 82, atomRank: 1)
!1619 = !DILocation(line: 765, column: 9, scope: !1620)
!1620 = distinct !DILexicalBlock(scope: !1590, file: !158, line: 764, column: 73)
!1621 = !DILocation(line: 766, column: 9, scope: !1620)
!1622 = !DILocation(line: 767, column: 13, scope: !1623)
!1623 = distinct !DILexicalBlock(scope: !1620, file: !158, line: 767, column: 13)
!1624 = !DILocation(line: 767, column: 34, scope: !1623)
!1625 = !DILocation(line: 767, column: 40, scope: !1623, atomGroup: 83, atomRank: 2)
!1626 = !DILocation(line: 767, column: 40, scope: !1623, atomGroup: 83, atomRank: 1)
!1627 = !DILocation(line: 768, column: 13, scope: !1628)
!1628 = distinct !DILexicalBlock(scope: !1623, file: !158, line: 767, column: 46)
!1629 = !DILocation(line: 769, column: 9, scope: !1628)
!1630 = !DILocation(line: 773, column: 1, scope: !1395, atomGroup: 86, atomRank: 1)
!1631 = !DISubprogram(name: "BtlChar_IsFree", scope: !158, file: !158, line: 56, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1632 = !DISubprogram(name: "BtlMember_HasKi", scope: !158, file: !158, line: 92, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1633 = !DISubprogram(name: "BtlChar_FrameMod", scope: !158, file: !158, line: 63, type: !306, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1634 = !DISubprogram(name: "BtlInput_IsHeld", scope: !158, file: !158, line: 70, type: !1635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1635 = !DISubroutineType(types: !1636)
!1636 = !{!161, !162, !128}
!1637 = !DISubprogram(name: "BtlMember_HasAbility", scope: !158, file: !158, line: 96, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1638 = !DISubprogram(name: "BtlParam_GetFlags2", scope: !158, file: !158, line: 134, type: !1639, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1639 = !DISubroutineType(types: !1640)
!1640 = !{!128, !162}
!1641 = !DISubprogram(name: "BtlParam_GetUnk2", scope: !158, file: !158, line: 135, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1642 = distinct !DISubprogram(name: "BtlHit_CheckArmor", scope: !158, file: !158, line: 776, type: !159, scopeLine: 776, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1643, keyInstructions: true)
!1643 = !{!1644, !1645, !1646}
!1644 = !DILocalVariable(name: "atk", arg: 1, scope: !1642, file: !158, line: 776, type: !162)
!1645 = !DILocalVariable(name: "def", arg: 2, scope: !1642, file: !158, line: 776, type: !162)
!1646 = !DILocalVariable(name: "ret", scope: !1642, file: !158, line: 777, type: !161)
!1647 = !DILocation(line: 0, scope: !1642)
!1648 = !DILocation(line: 779, column: 28, scope: !1649)
!1649 = distinct !DILexicalBlock(scope: !1642, file: !158, line: 779, column: 9)
!1650 = !DILocation(line: 779, column: 11, scope: !1649)
!1651 = !DILocation(line: 779, column: 48, scope: !1649)
!1652 = !DILocation(line: 779, column: 48, scope: !1649, atomGroup: 1, atomRank: 2)
!1653 = !DILocation(line: 779, column: 9, scope: !1649, atomGroup: 1, atomRank: 1)
!1654 = !DILocation(line: 783, column: 9, scope: !1655)
!1655 = distinct !DILexicalBlock(scope: !1642, file: !158, line: 783, column: 9)
!1656 = !DILocation(line: 783, column: 30, scope: !1655, atomGroup: 4, atomRank: 1)
!1657 = !DILocation(line: 786, column: 5, scope: !1642, atomGroup: 6, atomRank: 1)
!1658 = !DILocation(line: 787, column: 1, scope: !1642, atomGroup: 7, atomRank: 1)
!1659 = distinct !DISubprogram(name: "BtlHit_CheckRepel", scope: !158, file: !158, line: 790, type: !159, scopeLine: 790, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1660, keyInstructions: true)
!1660 = !{!1661, !1662}
!1661 = !DILocalVariable(name: "atk", arg: 1, scope: !1659, file: !158, line: 790, type: !162)
!1662 = !DILocalVariable(name: "def", arg: 2, scope: !1659, file: !158, line: 790, type: !162)
!1663 = !DILocation(line: 0, scope: !1659)
!1664 = !DILocation(line: 791, column: 9, scope: !1665)
!1665 = distinct !DILexicalBlock(scope: !1659, file: !158, line: 791, column: 9)
!1666 = !DILocation(line: 791, column: 9, scope: !1665, atomGroup: 1, atomRank: 2)
!1667 = !DILocation(line: 791, column: 37, scope: !1665, atomGroup: 1, atomRank: 1)
!1668 = !DILocation(line: 791, column: 40, scope: !1665)
!1669 = !DILocation(line: 791, column: 40, scope: !1665, atomGroup: 2, atomRank: 2)
!1670 = !DILocation(line: 791, column: 37, scope: !1665, atomGroup: 2, atomRank: 1)
!1671 = !DILocation(line: 792, column: 9, scope: !1672)
!1672 = distinct !DILexicalBlock(scope: !1665, file: !158, line: 791, column: 69)
!1673 = !DILocation(line: 793, column: 9, scope: !1672, atomGroup: 3, atomRank: 1)
!1674 = !DILocation(line: 796, column: 1, scope: !1659, atomGroup: 5, atomRank: 1)
!1675 = distinct !DISubprogram(name: "BtlHit_CheckGuard", scope: !158, file: !158, line: 800, type: !1676, scopeLine: 800, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1679, keyInstructions: true)
!1676 = !DISubroutineType(types: !1677)
!1677 = !{!161, !162, !162, !1678}
!1678 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !161, size: 64)
!1679 = !{!1680, !1681, !1682, !1683, !1684}
!1680 = !DILocalVariable(name: "atk", arg: 1, scope: !1675, file: !158, line: 800, type: !162)
!1681 = !DILocalVariable(name: "def", arg: 2, scope: !1675, file: !158, line: 800, type: !162)
!1682 = !DILocalVariable(name: "full", arg: 3, scope: !1675, file: !158, line: 800, type: !1678)
!1683 = !DILocalVariable(name: "guard", scope: !1675, file: !158, line: 801, type: !161)
!1684 = !DILocalVariable(name: "res", scope: !1675, file: !158, line: 802, type: !161)
!1685 = !DILocation(line: 0, scope: !1675)
!1686 = !DILocation(line: 804, column: 11, scope: !1675, atomGroup: 1, atomRank: 1)
!1687 = !DILocation(line: 805, column: 10, scope: !1688)
!1688 = distinct !DILexicalBlock(scope: !1675, file: !158, line: 805, column: 9)
!1689 = !DILocation(line: 805, column: 10, scope: !1688, atomGroup: 2, atomRank: 2)
!1690 = !DILocation(line: 805, column: 9, scope: !1688, atomGroup: 2, atomRank: 1)
!1691 = !DILocalVariable(name: "chr", arg: 1, scope: !1692, file: !158, line: 1755, type: !162)
!1692 = distinct !DISubprogram(name: "BtlColl_GetGuardKind", scope: !158, file: !158, line: 1755, type: !314, scopeLine: 1755, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1693, keyInstructions: true)
!1693 = !{!1691}
!1694 = !DILocation(line: 0, scope: !1692, inlinedAt: !1695)
!1695 = distinct !DILocation(line: 808, column: 13, scope: !1675)
!1696 = !DILocation(line: 1756, column: 13, scope: !1692, inlinedAt: !1695, atomGroup: 1, atomRank: 2)
!1697 = !DILocation(line: 1756, column: 5, scope: !1692, inlinedAt: !1695, atomGroup: 1, atomRank: 1)
!1698 = !DILocation(line: 809, column: 9, scope: !1699)
!1699 = distinct !DILexicalBlock(scope: !1675, file: !158, line: 809, column: 9)
!1700 = !DILocation(line: 809, column: 30, scope: !1699)
!1701 = !DILocation(line: 809, column: 36, scope: !1699, atomGroup: 5, atomRank: 2)
!1702 = !DILocation(line: 809, column: 41, scope: !1699, atomGroup: 5, atomRank: 1)
!1703 = !DILocation(line: 809, column: 62, scope: !1699)
!1704 = !DILocation(line: 809, column: 45, scope: !1699)
!1705 = !DILocation(line: 809, column: 82, scope: !1699)
!1706 = !DILocation(line: 809, column: 82, scope: !1699, atomGroup: 6, atomRank: 2)
!1707 = !DILocation(line: 809, column: 90, scope: !1699, atomGroup: 6, atomRank: 1)
!1708 = !DILocation(line: 809, column: 98, scope: !1699)
!1709 = !DILocation(line: 809, column: 106, scope: !1699, atomGroup: 7, atomRank: 2)
!1710 = !DILocation(line: 809, column: 90, scope: !1699, atomGroup: 7, atomRank: 1)
!1711 = !DILocation(line: 810, column: 9, scope: !1712)
!1712 = distinct !DILexicalBlock(scope: !1699, file: !158, line: 809, column: 111)
!1713 = !DILocation(line: 811, column: 15, scope: !1712, atomGroup: 8, atomRank: 1)
!1714 = !DILocation(line: 812, column: 9, scope: !1712, atomGroup: 9, atomRank: 1)
!1715 = !DILocation(line: 0, scope: !157, inlinedAt: !1716)
!1716 = distinct !DILocation(line: 815, column: 13, scope: !1717)
!1717 = distinct !DILexicalBlock(scope: !1718, file: !158, line: 815, column: 13)
!1718 = distinct !DILexicalBlock(scope: !1719, file: !158, line: 814, column: 21)
!1719 = distinct !DILexicalBlock(scope: !1675, file: !158, line: 814, column: 9)
!1720 = !DILocation(line: 154, column: 35, scope: !157, inlinedAt: !1716, atomGroup: 1, atomRank: 3)
!1721 = !DILocation(line: 154, column: 35, scope: !157, inlinedAt: !1716, atomGroup: 1, atomRank: 2)
!1722 = !DILocation(line: 155, column: 41, scope: !157, inlinedAt: !1716)
!1723 = !DILocation(line: 155, column: 45, scope: !157, inlinedAt: !1716)
!1724 = !DILocation(line: 155, column: 66, scope: !157, inlinedAt: !1716)
!1725 = !DILocation(line: 155, column: 43, scope: !157, inlinedAt: !1716)
!1726 = !DILocation(line: 155, column: 15, scope: !157, inlinedAt: !1716, atomGroup: 2, atomRank: 2)
!1727 = !DILocation(line: 157, column: 35, scope: !157, inlinedAt: !1716)
!1728 = !DILocation(line: 157, column: 56, scope: !157, inlinedAt: !1716)
!1729 = !DILocation(line: 157, column: 33, scope: !157, inlinedAt: !1716)
!1730 = !DILocation(line: 157, column: 11, scope: !157, inlinedAt: !1716, atomGroup: 3, atomRank: 2)
!1731 = !DILocation(line: 158, column: 9, scope: !295, inlinedAt: !1716)
!1732 = !DILocation(line: 158, column: 30, scope: !295, inlinedAt: !1716, atomGroup: 4, atomRank: 2)
!1733 = !DILocation(line: 815, column: 13, scope: !1717, atomGroup: 11, atomRank: 1)
!1734 = !DILocation(line: 819, column: 9, scope: !1735)
!1735 = distinct !DILexicalBlock(scope: !1675, file: !158, line: 819, column: 9)
!1736 = !DILocation(line: 819, column: 9, scope: !1735, atomGroup: 13, atomRank: 2)
!1737 = !DILocation(line: 819, column: 37, scope: !1735, atomGroup: 13, atomRank: 1)
!1738 = !DILocation(line: 819, column: 45, scope: !1735)
!1739 = !DILocation(line: 819, column: 63, scope: !1735, atomGroup: 14, atomRank: 2)
!1740 = !DILocation(line: 819, column: 37, scope: !1735, atomGroup: 14, atomRank: 1)
!1741 = !DILocation(line: 820, column: 9, scope: !1742)
!1742 = distinct !DILexicalBlock(scope: !1735, file: !158, line: 819, column: 70)
!1743 = !DILocation(line: 821, column: 9, scope: !1742, atomGroup: 15, atomRank: 1)
!1744 = !DILocation(line: 823, column: 9, scope: !1745)
!1745 = distinct !DILexicalBlock(scope: !1675, file: !158, line: 823, column: 9)
!1746 = !DILocation(line: 823, column: 9, scope: !1745, atomGroup: 16, atomRank: 2)
!1747 = !DILocation(line: 823, column: 37, scope: !1745, atomGroup: 16, atomRank: 1)
!1748 = !DILocation(line: 823, column: 41, scope: !1745)
!1749 = !DILocation(line: 823, column: 62, scope: !1745)
!1750 = !DILocation(line: 823, column: 62, scope: !1745, atomGroup: 17, atomRank: 2)
!1751 = !DILocation(line: 823, column: 70, scope: !1745, atomGroup: 17, atomRank: 1)
!1752 = !DILocation(line: 823, column: 73, scope: !1745)
!1753 = !DILocation(line: 823, column: 73, scope: !1745, atomGroup: 18, atomRank: 2)
!1754 = !DILocation(line: 823, column: 70, scope: !1745, atomGroup: 18, atomRank: 1)
!1755 = !DILocation(line: 824, column: 13, scope: !1756)
!1756 = distinct !DILexicalBlock(scope: !1757, file: !158, line: 824, column: 13)
!1757 = distinct !DILexicalBlock(scope: !1745, file: !158, line: 823, column: 104)
!1758 = !DILocation(line: 824, column: 13, scope: !1756, atomGroup: 19, atomRank: 2)
!1759 = !DILocation(line: 824, column: 13, scope: !1756, atomGroup: 19, atomRank: 1)
!1760 = !DILocation(line: 825, column: 21, scope: !1761, atomGroup: 20, atomRank: 2)
!1761 = distinct !DILexicalBlock(scope: !1756, file: !158, line: 824, column: 41)
!1762 = !DILocation(line: 825, column: 13, scope: !1761, atomGroup: 20, atomRank: 1)
!1763 = !DILocation(line: 828, column: 17, scope: !1764)
!1764 = distinct !DILexicalBlock(scope: !1761, file: !158, line: 825, column: 48)
!1765 = !DILocation(line: 829, column: 17, scope: !1764, atomGroup: 21, atomRank: 1)
!1766 = !DILocation(line: 831, column: 20, scope: !1767)
!1767 = distinct !DILexicalBlock(scope: !1756, file: !158, line: 831, column: 20)
!1768 = !DILocation(line: 831, column: 20, scope: !1767, atomGroup: 22, atomRank: 2)
!1769 = !DILocation(line: 831, column: 20, scope: !1767, atomGroup: 22, atomRank: 1)
!1770 = !DILocation(line: 832, column: 21, scope: !1771, atomGroup: 23, atomRank: 2)
!1771 = distinct !DILexicalBlock(scope: !1767, file: !158, line: 831, column: 48)
!1772 = !DILocation(line: 832, column: 13, scope: !1771, atomGroup: 23, atomRank: 1)
!1773 = !DILocation(line: 835, column: 17, scope: !1774)
!1774 = distinct !DILexicalBlock(scope: !1771, file: !158, line: 832, column: 48)
!1775 = !DILocation(line: 836, column: 17, scope: !1774, atomGroup: 24, atomRank: 1)
!1776 = !DILocation(line: 839, column: 21, scope: !1777, atomGroup: 25, atomRank: 2)
!1777 = distinct !DILexicalBlock(scope: !1767, file: !158, line: 838, column: 16)
!1778 = !DILocation(line: 839, column: 13, scope: !1777, atomGroup: 25, atomRank: 1)
!1779 = !DILocation(line: 842, column: 17, scope: !1780)
!1780 = distinct !DILexicalBlock(scope: !1777, file: !158, line: 839, column: 48)
!1781 = !DILocation(line: 843, column: 17, scope: !1780, atomGroup: 26, atomRank: 1)
!1782 = !DILocation(line: 847, column: 15, scope: !1783, atomGroup: 27, atomRank: 1)
!1783 = distinct !DILexicalBlock(scope: !1675, file: !158, line: 847, column: 9)
!1784 = !DILocation(line: 853, column: 15, scope: !1785, atomGroup: 31, atomRank: 2)
!1785 = distinct !DILexicalBlock(scope: !1675, file: !158, line: 851, column: 20)
!1786 = !DILocation(line: 854, column: 9, scope: !1785, atomGroup: 32, atomRank: 1)
!1787 = !DILocation(line: 856, column: 15, scope: !1785, atomGroup: 33, atomRank: 2)
!1788 = !DILocation(line: 857, column: 9, scope: !1785, atomGroup: 34, atomRank: 1)
!1789 = !DILocation(line: 859, column: 15, scope: !1785, atomGroup: 35, atomRank: 2)
!1790 = !DILocation(line: 860, column: 9, scope: !1785, atomGroup: 36, atomRank: 1)
!1791 = !DILocation(line: 862, column: 15, scope: !1785, atomGroup: 37, atomRank: 2)
!1792 = !DILocation(line: 863, column: 9, scope: !1785, atomGroup: 38, atomRank: 1)
!1793 = !DILocation(line: 865, column: 15, scope: !1785, atomGroup: 39, atomRank: 2)
!1794 = !DILocation(line: 866, column: 9, scope: !1785, atomGroup: 40, atomRank: 1)
!1795 = !DILocation(line: 871, column: 13, scope: !1796, atomGroup: 43, atomRank: 1)
!1796 = distinct !DILexicalBlock(scope: !1675, file: !158, line: 871, column: 9)
!1797 = !DILocation(line: 880, column: 9, scope: !1798, atomGroup: 47, atomRank: 1)
!1798 = distinct !DILexicalBlock(scope: !1675, file: !158, line: 874, column: 18)
!1799 = !DILocation(line: 883, column: 9, scope: !1798, atomGroup: 48, atomRank: 1)
!1800 = !DILocation(line: 886, column: 9, scope: !1798, atomGroup: 49, atomRank: 1)
!1801 = !DILocation(line: 0, scope: !1798)
!1802 = !DILocation(line: 888, column: 5, scope: !1675, atomGroup: 50, atomRank: 1)
!1803 = !DILocation(line: 889, column: 1, scope: !1675, atomGroup: 51, atomRank: 1)
!1804 = !DILocation(line: 0, scope: !1692)
!1805 = !DILocation(line: 1756, column: 13, scope: !1692, atomGroup: 1, atomRank: 2)
!1806 = !DILocation(line: 1756, column: 5, scope: !1692, atomGroup: 1, atomRank: 1)
!1807 = !DILocation(line: 1777, column: 1, scope: !1692, atomGroup: 9, atomRank: 1)
!1808 = !DISubprogram(name: "BtlInput_IsCmdHeld", scope: !158, file: !158, line: 71, type: !1635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1809 = !DISubprogram(name: "BtlAtk_GetGuardKindB", scope: !158, file: !158, line: 125, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1810 = !DISubprogram(name: "BtlAtk_GetGuardKindC", scope: !158, file: !158, line: 126, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1811 = !DISubprogram(name: "BtlAtk_GetGuardKindA", scope: !158, file: !158, line: 124, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1812 = !DISubprogram(name: "BtlAtk_GetGuardKindE", scope: !158, file: !158, line: 128, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1813 = !DISubprogram(name: "BtlAtk_GetBestGuardKind", scope: !158, file: !158, line: 127, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1814 = distinct !DISubprogram(name: "BtlHit_CheckThrowBreak", scope: !158, file: !158, line: 894, type: !159, scopeLine: 894, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1815, keyInstructions: true)
!1815 = !{!1816, !1817, !1818}
!1816 = !DILocalVariable(name: "atk", arg: 1, scope: !1814, file: !158, line: 894, type: !162)
!1817 = !DILocalVariable(name: "def", arg: 2, scope: !1814, file: !158, line: 894, type: !162)
!1818 = !DILocalVariable(name: "st", scope: !1814, file: !158, line: 895, type: !128)
!1819 = !DILocation(line: 0, scope: !1814)
!1820 = !DILocation(line: 897, column: 9, scope: !1821)
!1821 = distinct !DILexicalBlock(scope: !1814, file: !158, line: 897, column: 9)
!1822 = !DILocation(line: 897, column: 27, scope: !1821, atomGroup: 1, atomRank: 2)
!1823 = !DILocation(line: 897, column: 27, scope: !1821, atomGroup: 1, atomRank: 1)
!1824 = !DILocation(line: 900, column: 9, scope: !1825)
!1825 = distinct !DILexicalBlock(scope: !1814, file: !158, line: 900, column: 9)
!1826 = !DILocation(line: 900, column: 31, scope: !1825, atomGroup: 3, atomRank: 2)
!1827 = !DILocation(line: 900, column: 31, scope: !1825, atomGroup: 3, atomRank: 1)
!1828 = !DILocation(line: 901, column: 9, scope: !1829)
!1829 = distinct !DILexicalBlock(scope: !1825, file: !158, line: 900, column: 37)
!1830 = !DILocation(line: 902, column: 9, scope: !1829)
!1831 = !DILocation(line: 903, column: 9, scope: !1829)
!1832 = !DILocation(line: 904, column: 9, scope: !1829, atomGroup: 4, atomRank: 1)
!1833 = !DILocation(line: 906, column: 10, scope: !1834)
!1834 = distinct !DILexicalBlock(scope: !1814, file: !158, line: 906, column: 9)
!1835 = !DILocation(line: 906, column: 33, scope: !1834)
!1836 = !DILocation(line: 906, column: 33, scope: !1834, atomGroup: 5, atomRank: 2)
!1837 = !DILocation(line: 906, column: 43, scope: !1834, atomGroup: 5, atomRank: 1)
!1838 = !DILocation(line: 906, column: 47, scope: !1834)
!1839 = !DILocation(line: 906, column: 68, scope: !1834)
!1840 = !DILocation(line: 906, column: 68, scope: !1834, atomGroup: 6, atomRank: 2)
!1841 = !DILocation(line: 906, column: 43, scope: !1834, atomGroup: 6, atomRank: 1)
!1842 = !DILocation(line: 907, column: 9, scope: !1843)
!1843 = distinct !DILexicalBlock(scope: !1834, file: !158, line: 906, column: 79)
!1844 = !DILocation(line: 908, column: 9, scope: !1843)
!1845 = !DILocation(line: 909, column: 9, scope: !1843)
!1846 = !DILocation(line: 910, column: 9, scope: !1843, atomGroup: 7, atomRank: 1)
!1847 = !DILocation(line: 912, column: 10, scope: !1848)
!1848 = distinct !DILexicalBlock(scope: !1814, file: !158, line: 912, column: 9)
!1849 = !DILocation(line: 912, column: 10, scope: !1848, atomGroup: 8, atomRank: 2)
!1850 = !DILocation(line: 912, column: 9, scope: !1848, atomGroup: 8, atomRank: 1)
!1851 = !DILocation(line: 915, column: 27, scope: !1814)
!1852 = !DILocation(line: 915, column: 10, scope: !1814, atomGroup: 10, atomRank: 2)
!1853 = !DILocation(line: 916, column: 13, scope: !1854)
!1854 = distinct !DILexicalBlock(scope: !1814, file: !158, line: 916, column: 9)
!1855 = !DILocation(line: 916, column: 13, scope: !1854, atomGroup: 11, atomRank: 2)
!1856 = !DILocation(line: 916, column: 21, scope: !1854, atomGroup: 11, atomRank: 1)
!1857 = !DILocation(line: 0, scope: !157, inlinedAt: !1858)
!1858 = distinct !DILocation(line: 916, column: 42, scope: !1854)
!1859 = !DILocation(line: 154, column: 35, scope: !157, inlinedAt: !1858, atomGroup: 1, atomRank: 3)
!1860 = !DILocation(line: 154, column: 35, scope: !157, inlinedAt: !1858, atomGroup: 1, atomRank: 2)
!1861 = !DILocation(line: 155, column: 41, scope: !157, inlinedAt: !1858)
!1862 = !DILocation(line: 155, column: 45, scope: !157, inlinedAt: !1858)
!1863 = !DILocation(line: 155, column: 66, scope: !157, inlinedAt: !1858)
!1864 = !DILocation(line: 155, column: 43, scope: !157, inlinedAt: !1858)
!1865 = !DILocation(line: 155, column: 15, scope: !157, inlinedAt: !1858, atomGroup: 2, atomRank: 2)
!1866 = !DILocation(line: 157, column: 35, scope: !157, inlinedAt: !1858)
!1867 = !DILocation(line: 157, column: 56, scope: !157, inlinedAt: !1858)
!1868 = !DILocation(line: 157, column: 33, scope: !157, inlinedAt: !1858)
!1869 = !DILocation(line: 157, column: 11, scope: !157, inlinedAt: !1858, atomGroup: 3, atomRank: 2)
!1870 = !DILocation(line: 158, column: 9, scope: !295, inlinedAt: !1858)
!1871 = !DILocation(line: 158, column: 30, scope: !295, inlinedAt: !1858, atomGroup: 4, atomRank: 2)
!1872 = !DILocation(line: 916, column: 72, scope: !1854, atomGroup: 13, atomRank: 1)
!1873 = !DILocation(line: 916, column: 80, scope: !1854)
!1874 = !DILocation(line: 916, column: 88, scope: !1854, atomGroup: 14, atomRank: 2)
!1875 = !DILocation(line: 916, column: 72, scope: !1854, atomGroup: 14, atomRank: 1)
!1876 = !DILocation(line: 917, column: 9, scope: !1877)
!1877 = distinct !DILexicalBlock(scope: !1854, file: !158, line: 916, column: 93)
!1878 = !DILocation(line: 918, column: 9, scope: !1877)
!1879 = !DILocation(line: 919, column: 9, scope: !1877)
!1880 = !DILocation(line: 920, column: 9, scope: !1877)
!1881 = !DILocation(line: 921, column: 9, scope: !1877)
!1882 = !DILocation(line: 922, column: 9, scope: !1877, atomGroup: 15, atomRank: 1)
!1883 = !DILocation(line: 925, column: 1, scope: !1814, atomGroup: 17, atomRank: 1)
!1884 = !DISubprogram(name: "BtlCharSnd_PlayCommon", scope: !158, file: !158, line: 68, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1885 = distinct !DISubprogram(name: "BtlHit_BeginFrame", scope: !158, file: !158, line: 929, type: !1886, scopeLine: 929, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1888, keyInstructions: true)
!1886 = !DISubroutineType(types: !1887)
!1887 = !{null, !162}
!1888 = !{!1889, !1890, !1892, !1894}
!1889 = !DILocalVariable(name: "chr", arg: 1, scope: !1885, file: !158, line: 929, type: !162)
!1890 = !DILocalVariable(name: "st", scope: !1885, file: !158, line: 930, type: !1891)
!1891 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !223, size: 32)
!1892 = !DILocalVariable(name: "react", scope: !1885, file: !158, line: 931, type: !1893)
!1893 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !235, size: 32)
!1894 = !DILocalVariable(name: "obj", scope: !1885, file: !158, line: 932, type: !319)
!1895 = !DILocation(line: 0, scope: !1885)
!1896 = !DILocation(line: 930, column: 43, scope: !1885, atomGroup: 1, atomRank: 3)
!1897 = !DILocation(line: 930, column: 37, scope: !1885, atomGroup: 1, atomRank: 2)
!1898 = !DILocation(line: 931, column: 45, scope: !1885, atomGroup: 2, atomRank: 3)
!1899 = !DILocation(line: 931, column: 39, scope: !1885, atomGroup: 2, atomRank: 2)
!1900 = !DILocation(line: 932, column: 35, scope: !1885, atomGroup: 3, atomRank: 3)
!1901 = !DILocation(line: 932, column: 35, scope: !1885, atomGroup: 3, atomRank: 2)
!1902 = !DILocation(line: 934, column: 21, scope: !1885, atomGroup: 4, atomRank: 1)
!1903 = !DILocation(line: 935, column: 9, scope: !1904)
!1904 = distinct !DILexicalBlock(scope: !1885, file: !158, line: 935, column: 9)
!1905 = !DILocation(line: 935, column: 9, scope: !1904, atomGroup: 5, atomRank: 2)
!1906 = !DILocation(line: 935, column: 9, scope: !1904, atomGroup: 5, atomRank: 1)
!1907 = !DILocation(line: 936, column: 9, scope: !1908)
!1908 = distinct !DILexicalBlock(scope: !1904, file: !158, line: 935, column: 38)
!1909 = !DILocation(line: 937, column: 5, scope: !1908)
!1910 = !DILocation(line: 938, column: 14, scope: !1911)
!1911 = distinct !DILexicalBlock(scope: !1885, file: !158, line: 938, column: 9)
!1912 = !DILocation(line: 938, column: 20, scope: !1911, atomGroup: 6, atomRank: 2)
!1913 = !DILocation(line: 938, column: 20, scope: !1911, atomGroup: 6, atomRank: 1)
!1914 = !DILocation(line: 938, column: 9, scope: !1911)
!1915 = !DILocation(line: 939, column: 17, scope: !1916)
!1916 = distinct !DILexicalBlock(scope: !1917, file: !158, line: 939, column: 13)
!1917 = distinct !DILexicalBlock(scope: !1911, file: !158, line: 938, column: 26)
!1918 = !DILocation(line: 939, column: 27, scope: !1916, atomGroup: 7, atomRank: 2)
!1919 = !DILocation(line: 939, column: 27, scope: !1916, atomGroup: 7, atomRank: 1)
!1920 = !DILocation(line: 943, column: 17, scope: !1921)
!1921 = distinct !DILexicalBlock(scope: !1922, file: !158, line: 943, column: 13)
!1922 = distinct !DILexicalBlock(scope: !1911, file: !158, line: 942, column: 12)
!1923 = !DILocation(line: 943, column: 27, scope: !1921, atomGroup: 8, atomRank: 2)
!1924 = !DILocation(line: 943, column: 27, scope: !1921, atomGroup: 8, atomRank: 1)
!1925 = !DILocation(line: 944, column: 18, scope: !1926)
!1926 = distinct !DILexicalBlock(scope: !1927, file: !158, line: 944, column: 17)
!1927 = distinct !DILexicalBlock(scope: !1921, file: !158, line: 943, column: 33)
!1928 = !DILocation(line: 944, column: 18, scope: !1926, atomGroup: 9, atomRank: 2)
!1929 = !DILocation(line: 944, column: 46, scope: !1926, atomGroup: 9, atomRank: 1)
!1930 = !DILocation(line: 944, column: 50, scope: !1926)
!1931 = !DILocation(line: 944, column: 50, scope: !1926, atomGroup: 10, atomRank: 2)
!1932 = !DILocation(line: 944, column: 78, scope: !1926, atomGroup: 10, atomRank: 1)
!1933 = !DILocation(line: 944, column: 86, scope: !1926)
!1934 = !DILocation(line: 944, column: 101, scope: !1926)
!1935 = !DILocation(line: 944, column: 92, scope: !1926, atomGroup: 11, atomRank: 2)
!1936 = !DILocation(line: 944, column: 78, scope: !1926, atomGroup: 11, atomRank: 1)
!1937 = !DILocation(line: 945, column: 17, scope: !1938)
!1938 = distinct !DILexicalBlock(scope: !1926, file: !158, line: 944, column: 109)
!1939 = !DILocation(line: 946, column: 13, scope: !1938)
!1940 = !DILocation(line: 0, scope: !1911)
!1941 = !DILocation(line: 950, column: 26, scope: !1885, atomGroup: 12, atomRank: 3)
!1942 = !DILocation(line: 950, column: 21, scope: !1885, atomGroup: 12, atomRank: 2)
!1943 = !DILocation(line: 950, column: 9, scope: !1885)
!1944 = !DILocation(line: 950, column: 19, scope: !1885, atomGroup: 12, atomRank: 1)
!1945 = !DILocation(line: 951, column: 1, scope: !1885, atomGroup: 13, atomRank: 1)
!1946 = distinct !DISubprogram(name: "BtlHit_CheckClash", scope: !158, file: !158, line: 955, type: !850, scopeLine: 955, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !1947, keyInstructions: true)
!1947 = !{!1948, !1949, !1952, !1953, !1956}
!1948 = !DILocalVariable(name: "i", scope: !1946, file: !158, line: 956, type: !161)
!1949 = !DILocalVariable(name: "a", scope: !1950, file: !158, line: 959, type: !542)
!1950 = distinct !DILexicalBlock(scope: !1951, file: !158, line: 958, column: 46)
!1951 = distinct !DILexicalBlock(scope: !1946, file: !158, line: 958, column: 5)
!1952 = !DILocalVariable(name: "b", scope: !1950, file: !158, line: 960, type: !542)
!1953 = !DILocalVariable(name: "same", scope: !1954, file: !158, line: 978, type: !161)
!1954 = distinct !DILexicalBlock(scope: !1955, file: !158, line: 977, column: 37)
!1955 = distinct !DILexicalBlock(scope: !1950, file: !158, line: 977, column: 13)
!1956 = !DILocalVariable(name: "mixed", scope: !1954, file: !158, line: 979, type: !161)
!1957 = !DILocation(line: 0, scope: !1946)
!1958 = !DILocation(line: 958, column: 21, scope: !1951)
!1959 = !DILocation(line: 958, column: 19, scope: !1951, atomGroup: 210, atomRank: 1)
!1960 = !DILocation(line: 958, column: 5, scope: !1946, atomGroup: 211, atomRank: 1)
!1961 = !DILocation(line: 959, column: 37, scope: !1950, atomGroup: 4, atomRank: 3)
!1962 = !DILocation(line: 0, scope: !1950)
!1963 = !DILocation(line: 960, column: 49, scope: !1950)
!1964 = !DILocation(line: 960, column: 37, scope: !1950, atomGroup: 5, atomRank: 3)
!1965 = !DILocation(line: 960, column: 37, scope: !1950, atomGroup: 5, atomRank: 2)
!1966 = !DILocation(line: 967, column: 13, scope: !1967)
!1967 = distinct !DILexicalBlock(scope: !1950, file: !158, line: 967, column: 13)
!1968 = !DILocation(line: 967, column: 32, scope: !1967, atomGroup: 6, atomRank: 2)
!1969 = !DILocation(line: 967, column: 32, scope: !1967, atomGroup: 6, atomRank: 1)
!1970 = !DILocation(line: 971, column: 37, scope: !1971)
!1971 = distinct !DILexicalBlock(scope: !1972, file: !158, line: 971, column: 17)
!1972 = distinct !DILexicalBlock(scope: !1967, file: !158, line: 967, column: 37)
!1973 = !DILocation(line: 971, column: 18, scope: !1971)
!1974 = !DILocation(line: 971, column: 18, scope: !1971, atomGroup: 7, atomRank: 2)
!1975 = !DILocation(line: 971, column: 45, scope: !1971, atomGroup: 7, atomRank: 1)
!1976 = !DILocation(line: 971, column: 48, scope: !1971)
!1977 = !DILocation(line: 971, column: 48, scope: !1971, atomGroup: 8, atomRank: 2)
!1978 = !DILocation(line: 971, column: 65, scope: !1971, atomGroup: 8, atomRank: 1)
!1979 = !DILocation(line: 972, column: 19, scope: !1971)
!1980 = !DILocation(line: 972, column: 19, scope: !1971, atomGroup: 9, atomRank: 2)
!1981 = !DILocation(line: 972, column: 50, scope: !1971, atomGroup: 9, atomRank: 1)
!1982 = !DILocation(line: 972, column: 53, scope: !1971)
!1983 = !DILocation(line: 972, column: 73, scope: !1971, atomGroup: 10, atomRank: 2)
!1984 = !DILocation(line: 971, column: 65, scope: !1971, atomGroup: 10, atomRank: 1)
!1985 = !DILocation(line: 977, column: 13, scope: !1955)
!1986 = !DILocation(line: 977, column: 13, scope: !1955, atomGroup: 12, atomRank: 2)
!1987 = !DILocation(line: 977, column: 13, scope: !1955, atomGroup: 12, atomRank: 1)
!1988 = !DILocation(line: 0, scope: !1954)
!1989 = !DILocation(line: 981, column: 17, scope: !1990)
!1990 = distinct !DILexicalBlock(scope: !1954, file: !158, line: 981, column: 17)
!1991 = !DILocation(line: 981, column: 17, scope: !1990, atomGroup: 14, atomRank: 2)
!1992 = !DILocation(line: 981, column: 43, scope: !1990, atomGroup: 14, atomRank: 1)
!1993 = !DILocation(line: 981, column: 46, scope: !1990)
!1994 = !DILocation(line: 981, column: 46, scope: !1990, atomGroup: 15, atomRank: 2)
!1995 = !DILocation(line: 981, column: 43, scope: !1990, atomGroup: 15, atomRank: 1)
!1996 = !DILocation(line: 985, column: 17, scope: !1997)
!1997 = distinct !DILexicalBlock(scope: !1954, file: !158, line: 985, column: 17)
!1998 = !DILocation(line: 985, column: 17, scope: !1997, atomGroup: 18, atomRank: 2)
!1999 = !DILocation(line: 985, column: 43, scope: !1997, atomGroup: 18, atomRank: 1)
!2000 = !DILocation(line: 985, column: 46, scope: !1997)
!2001 = !DILocation(line: 985, column: 46, scope: !1997, atomGroup: 19, atomRank: 2)
!2002 = !DILocation(line: 985, column: 43, scope: !1997, atomGroup: 19, atomRank: 1)
!2003 = !DILocation(line: 988, column: 17, scope: !2004)
!2004 = distinct !DILexicalBlock(scope: !1954, file: !158, line: 988, column: 17)
!2005 = !DILocation(line: 988, column: 17, scope: !2004, atomGroup: 21, atomRank: 2)
!2006 = !DILocation(line: 988, column: 43, scope: !2004, atomGroup: 21, atomRank: 1)
!2007 = !DILocation(line: 988, column: 46, scope: !2004)
!2008 = !DILocation(line: 988, column: 46, scope: !2004, atomGroup: 22, atomRank: 2)
!2009 = !DILocation(line: 988, column: 43, scope: !2004, atomGroup: 22, atomRank: 1)
!2010 = !DILocation(line: 991, column: 17, scope: !2011)
!2011 = distinct !DILexicalBlock(scope: !1954, file: !158, line: 991, column: 17)
!2012 = !DILocation(line: 991, column: 17, scope: !2011, atomGroup: 24, atomRank: 2)
!2013 = !DILocation(line: 991, column: 43, scope: !2011, atomGroup: 24, atomRank: 1)
!2014 = !DILocation(line: 991, column: 46, scope: !2011)
!2015 = !DILocation(line: 991, column: 46, scope: !2011, atomGroup: 25, atomRank: 2)
!2016 = !DILocation(line: 991, column: 43, scope: !2011, atomGroup: 25, atomRank: 1)
!2017 = !DILocation(line: 994, column: 23, scope: !2018, atomGroup: 27, atomRank: 1)
!2018 = distinct !DILexicalBlock(scope: !1954, file: !158, line: 994, column: 17)
!2019 = !DILocation(line: 994, column: 37, scope: !2018)
!2020 = !DILocation(line: 994, column: 37, scope: !2018, atomGroup: 29, atomRank: 2)
!2021 = !DILocation(line: 994, column: 68, scope: !2018, atomGroup: 29, atomRank: 1)
!2022 = !DILocation(line: 994, column: 71, scope: !2018)
!2023 = !DILocation(line: 994, column: 71, scope: !2018, atomGroup: 30, atomRank: 2)
!2024 = !DILocation(line: 994, column: 33, scope: !2018, atomGroup: 30, atomRank: 1)
!2025 = !DILocation(line: 0, scope: !2026)
!2026 = distinct !DILexicalBlock(scope: !2027, file: !158, line: 995, column: 21)
!2027 = distinct !DILexicalBlock(scope: !2018, file: !158, line: 994, column: 104)
!2028 = !DILocation(line: 995, column: 21, scope: !2026, atomGroup: 31, atomRank: 1)
!2029 = !DILocation(line: 996, column: 21, scope: !2030)
!2030 = distinct !DILexicalBlock(scope: !2026, file: !158, line: 995, column: 27)
!2031 = !DILocation(line: 997, column: 21, scope: !2030)
!2032 = !DILocation(line: 998, column: 32, scope: !2030, atomGroup: 32, atomRank: 1)
!2033 = !DILocation(line: 999, column: 32, scope: !2030, atomGroup: 33, atomRank: 1)
!2034 = !DILocation(line: 1000, column: 34, scope: !2030, atomGroup: 34, atomRank: 1)
!2035 = !DILocation(line: 1001, column: 34, scope: !2030, atomGroup: 35, atomRank: 1)
!2036 = !DILocation(line: 1002, column: 21, scope: !2030)
!2037 = !DILocation(line: 1003, column: 21, scope: !2030)
!2038 = !DILocation(line: 1004, column: 17, scope: !2030)
!2039 = !DILocation(line: 1005, column: 21, scope: !2040)
!2040 = distinct !DILexicalBlock(scope: !2026, file: !158, line: 1004, column: 24)
!2041 = !DILocation(line: 1006, column: 21, scope: !2040)
!2042 = !DILocation(line: 1007, column: 32, scope: !2040, atomGroup: 36, atomRank: 1)
!2043 = !DILocation(line: 1008, column: 32, scope: !2040, atomGroup: 37, atomRank: 1)
!2044 = !DILocation(line: 1009, column: 34, scope: !2040, atomGroup: 38, atomRank: 1)
!2045 = !DILocation(line: 1010, column: 34, scope: !2040, atomGroup: 39, atomRank: 1)
!2046 = !DILocation(line: 1011, column: 21, scope: !2040)
!2047 = !DILocation(line: 1012, column: 21, scope: !2040)
!2048 = !DILocation(line: 1013, column: 21, scope: !2040)
!2049 = !DILocation(line: 1016, column: 21, scope: !2050)
!2050 = distinct !DILexicalBlock(scope: !2027, file: !158, line: 1016, column: 21)
!2051 = !DILocation(line: 1016, column: 40, scope: !2050, atomGroup: 40, atomRank: 2)
!2052 = !DILocation(line: 1016, column: 40, scope: !2050, atomGroup: 40, atomRank: 1)
!2053 = !DILocation(line: 1018, column: 42, scope: !2054)
!2054 = distinct !DILexicalBlock(scope: !2050, file: !158, line: 1016, column: 45)
!2055 = !DILocation(line: 1018, column: 21, scope: !2054)
!2056 = !DILocation(line: 1019, column: 17, scope: !2054)
!2057 = !DILocation(line: 1021, column: 17, scope: !2027)
!2058 = !DILocation(line: 1022, column: 17, scope: !2027)
!2059 = !DILocation(line: 1023, column: 17, scope: !2027)
!2060 = !DILocation(line: 1024, column: 17, scope: !2027)
!2061 = !DILocation(line: 1025, column: 17, scope: !2027)
!2062 = !DILocation(line: 1026, column: 17, scope: !2027)
!2063 = !DILocation(line: 958, column: 42, scope: !1951, atomGroup: 42, atomRank: 2)
!2064 = !DILocation(line: 958, column: 19, scope: !1951, atomGroup: 2, atomRank: 1)
!2065 = !DILocation(line: 958, column: 5, scope: !1946, atomGroup: 3, atomRank: 1)
!2066 = distinct !{!2066, !2067, !2068}
!2067 = !DILocation(line: 958, column: 5, scope: !1946)
!2068 = !DILocation(line: 1030, column: 5, scope: !1946)
!2069 = !DILocation(line: 1032, column: 1, scope: !1946, atomGroup: 45, atomRank: 1)
!2070 = !DISubprogram(name: "BtlOpp_GetPlayer", scope: !158, file: !158, line: 72, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2071 = !DISubprogram(name: "Port_IsEnemy", scope: !158, file: !158, line: 968, type: !2072, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2072 = !DISubroutineType(types: !2073)
!2073 = !{!161, !161, !161}
!2074 = !DISubprogram(name: "Port_ClashBusy", scope: !158, file: !158, line: 969, type: !850, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2075 = !DISubprogram(name: "Port_ClashPair", scope: !158, file: !158, line: 1017, type: !2072, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2076 = distinct !DISubprogram(name: "BtlHit_CheckRush", scope: !158, file: !158, line: 1037, type: !850, scopeLine: 1037, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !2077, keyInstructions: true)
!2077 = !{!2078, !2079, !2082, !2083, !2084, !2085, !2086, !2087, !2088, !2091, !2092}
!2078 = !DILocalVariable(name: "i", scope: !2076, file: !158, line: 1038, type: !161)
!2079 = !DILocalVariable(name: "a", scope: !2080, file: !158, line: 1041, type: !542)
!2080 = distinct !DILexicalBlock(scope: !2081, file: !158, line: 1040, column: 46)
!2081 = distinct !DILexicalBlock(scope: !2076, file: !158, line: 1040, column: 5)
!2082 = !DILocalVariable(name: "b", scope: !2080, file: !158, line: 1042, type: !542)
!2083 = !DILocalVariable(name: "st", scope: !2080, file: !158, line: 1043, type: !128)
!2084 = !DILocalVariable(name: "tech", scope: !2080, file: !158, line: 1044, type: !161)
!2085 = !DILocalVariable(name: "tf", scope: !2080, file: !158, line: 1045, type: !128)
!2086 = !DILocalVariable(name: "flag", scope: !2080, file: !158, line: 1046, type: !161)
!2087 = !DILocalVariable(name: "authored", scope: !2080, file: !158, line: 1047, type: !161)
!2088 = !DILocalVariable(name: "n0", scope: !2089, file: !158, line: 1103, type: !161)
!2089 = distinct !DILexicalBlock(scope: !2090, file: !158, line: 1102, column: 75)
!2090 = distinct !DILexicalBlock(scope: !2080, file: !158, line: 1102, column: 13)
!2091 = !DILocalVariable(name: "n1", scope: !2089, file: !158, line: 1104, type: !161)
!2092 = !DILabel(scope: !2093, name: "miss", file: !158, line: 1159, column: 9)
!2093 = distinct !DILexicalBlock(scope: !2094, file: !158, line: 1158, column: 38)
!2094 = distinct !DILexicalBlock(scope: !2080, file: !158, line: 1158, column: 13)
!2095 = !DILocation(line: 0, scope: !2076)
!2096 = !DILocation(line: 1040, column: 21, scope: !2081)
!2097 = !DILocation(line: 1040, column: 19, scope: !2081, atomGroup: 213, atomRank: 1)
!2098 = !DILocation(line: 1040, column: 5, scope: !2076, atomGroup: 214, atomRank: 1)
!2099 = !DILocation(line: 1041, column: 37, scope: !2080, atomGroup: 4, atomRank: 3)
!2100 = !DILocation(line: 1041, column: 37, scope: !2080, atomGroup: 4, atomRank: 2)
!2101 = !DILocation(line: 0, scope: !2080)
!2102 = !DILocation(line: 1042, column: 49, scope: !2080)
!2103 = !DILocation(line: 1042, column: 37, scope: !2080, atomGroup: 5, atomRank: 3)
!2104 = !DILocation(line: 1042, column: 37, scope: !2080, atomGroup: 5, atomRank: 2)
!2105 = !DILocation(line: 1049, column: 14, scope: !2106)
!2106 = distinct !DILexicalBlock(scope: !2080, file: !158, line: 1049, column: 13)
!2107 = !DILocation(line: 1049, column: 14, scope: !2106, atomGroup: 7, atomRank: 2)
!2108 = !DILocation(line: 1049, column: 13, scope: !2106, atomGroup: 7, atomRank: 1)
!2109 = !DILocation(line: 1052, column: 14, scope: !2110)
!2110 = distinct !DILexicalBlock(scope: !2080, file: !158, line: 1052, column: 13)
!2111 = !DILocation(line: 1052, column: 14, scope: !2110, atomGroup: 9, atomRank: 2)
!2112 = !DILocation(line: 1052, column: 13, scope: !2110, atomGroup: 9, atomRank: 1)
!2113 = !DILocation(line: 1055, column: 26, scope: !2080)
!2114 = !DILocation(line: 1055, column: 9, scope: !2080)
!2115 = !DILocation(line: 1056, column: 31, scope: !2080)
!2116 = !DILocation(line: 1056, column: 14, scope: !2080, atomGroup: 11, atomRank: 2)
!2117 = !DILocation(line: 1057, column: 16, scope: !2080, atomGroup: 12, atomRank: 2)
!2118 = !DILocation(line: 1058, column: 14, scope: !2080, atomGroup: 13, atomRank: 2)
!2119 = !DILocation(line: 1060, column: 96, scope: !2120)
!2120 = distinct !DILexicalBlock(scope: !2080, file: !158, line: 1060, column: 9)
!2121 = !DILocation(line: 1060, column: 106, scope: !2120)
!2122 = !DILocation(line: 1060, column: 68, scope: !2120, atomGroup: 14, atomRank: 2)
!2123 = !DILocation(line: 1065, column: 13, scope: !2124)
!2124 = distinct !DILexicalBlock(scope: !2080, file: !158, line: 1065, column: 13)
!2125 = !DILocation(line: 1065, column: 13, scope: !2124, atomGroup: 15, atomRank: 2)
!2126 = !DILocation(line: 1065, column: 39, scope: !2124, atomGroup: 15, atomRank: 1)
!2127 = !DILocation(line: 1068, column: 13, scope: !2128)
!2128 = distinct !DILexicalBlock(scope: !2080, file: !158, line: 1068, column: 13)
!2129 = !DILocation(line: 1068, column: 13, scope: !2128, atomGroup: 18, atomRank: 2)
!2130 = !DILocation(line: 1068, column: 39, scope: !2128, atomGroup: 18, atomRank: 1)
!2131 = !DILocation(line: 1068, column: 42, scope: !2128)
!2132 = !DILocation(line: 1068, column: 42, scope: !2128, atomGroup: 19, atomRank: 2)
!2133 = !DILocation(line: 1068, column: 68, scope: !2128, atomGroup: 19, atomRank: 1)
!2134 = !DILocation(line: 1068, column: 72, scope: !2128)
!2135 = !DILocation(line: 1068, column: 72, scope: !2128, atomGroup: 20, atomRank: 2)
!2136 = !DILocation(line: 1068, column: 68, scope: !2128, atomGroup: 20, atomRank: 1)
!2137 = !DILocation(line: 1071, column: 14, scope: !2138)
!2138 = distinct !DILexicalBlock(scope: !2080, file: !158, line: 1071, column: 13)
!2139 = !DILocation(line: 1071, column: 34, scope: !2138, atomGroup: 22, atomRank: 2)
!2140 = !DILocation(line: 1071, column: 39, scope: !2138, atomGroup: 22, atomRank: 1)
!2141 = !DILocation(line: 1071, column: 64, scope: !2138)
!2142 = !DILocation(line: 1071, column: 64, scope: !2138, atomGroup: 24, atomRank: 2)
!2143 = !DILocation(line: 1071, column: 61, scope: !2138, atomGroup: 24, atomRank: 1)
!2144 = !DILocation(line: 1072, column: 13, scope: !2145)
!2145 = distinct !DILexicalBlock(scope: !2138, file: !158, line: 1071, column: 91)
!2146 = !DILocation(line: 1073, column: 13, scope: !2145)
!2147 = !DILocation(line: 1074, column: 13, scope: !2145, atomGroup: 25, atomRank: 1)
!2148 = !DILocation(line: 1076, column: 14, scope: !2149, atomGroup: 26, atomRank: 2)
!2149 = distinct !DILexicalBlock(scope: !2080, file: !158, line: 1076, column: 13)
!2150 = !DILocation(line: 1076, column: 23, scope: !2149, atomGroup: 26, atomRank: 1)
!2151 = !DILocation(line: 1076, column: 26, scope: !2149)
!2152 = !DILocation(line: 1076, column: 26, scope: !2149, atomGroup: 27, atomRank: 2)
!2153 = !DILocation(line: 1076, column: 44, scope: !2149, atomGroup: 27, atomRank: 1)
!2154 = !DILocation(line: 1076, column: 50, scope: !2149)
!2155 = !DILocation(line: 1076, column: 58, scope: !2149, atomGroup: 28, atomRank: 2)
!2156 = !DILocation(line: 1076, column: 44, scope: !2149, atomGroup: 28, atomRank: 1)
!2157 = !DILocation(line: 1077, column: 17, scope: !2158)
!2158 = distinct !DILexicalBlock(scope: !2159, file: !158, line: 1077, column: 17)
!2159 = distinct !DILexicalBlock(scope: !2149, file: !158, line: 1076, column: 63)
!2160 = !DILocation(line: 1077, column: 17, scope: !2158, atomGroup: 29, atomRank: 2)
!2161 = !DILocation(line: 1077, column: 17, scope: !2158, atomGroup: 29, atomRank: 1)
!2162 = !DILocation(line: 1078, column: 25, scope: !2163)
!2163 = distinct !DILexicalBlock(scope: !2164, file: !158, line: 1078, column: 21)
!2164 = distinct !DILexicalBlock(scope: !2158, file: !158, line: 1077, column: 44)
!2165 = !DILocation(line: 1078, column: 25, scope: !2163, atomGroup: 30, atomRank: 2)
!2166 = !DILocation(line: 1078, column: 33, scope: !2163, atomGroup: 30, atomRank: 1)
!2167 = !DILocation(line: 0, scope: !157, inlinedAt: !2168)
!2168 = distinct !DILocation(line: 1078, column: 37, scope: !2163)
!2169 = !DILocation(line: 154, column: 35, scope: !157, inlinedAt: !2168, atomGroup: 1, atomRank: 3)
!2170 = !DILocation(line: 154, column: 35, scope: !157, inlinedAt: !2168, atomGroup: 1, atomRank: 2)
!2171 = !DILocation(line: 155, column: 41, scope: !157, inlinedAt: !2168)
!2172 = !DILocation(line: 155, column: 45, scope: !157, inlinedAt: !2168)
!2173 = !DILocation(line: 155, column: 66, scope: !157, inlinedAt: !2168)
!2174 = !DILocation(line: 155, column: 43, scope: !157, inlinedAt: !2168)
!2175 = !DILocation(line: 155, column: 15, scope: !157, inlinedAt: !2168, atomGroup: 2, atomRank: 2)
!2176 = !DILocation(line: 157, column: 35, scope: !157, inlinedAt: !2168)
!2177 = !DILocation(line: 157, column: 56, scope: !157, inlinedAt: !2168)
!2178 = !DILocation(line: 157, column: 33, scope: !157, inlinedAt: !2168)
!2179 = !DILocation(line: 157, column: 11, scope: !157, inlinedAt: !2168, atomGroup: 3, atomRank: 2)
!2180 = !DILocation(line: 158, column: 9, scope: !295, inlinedAt: !2168)
!2181 = !DILocation(line: 158, column: 30, scope: !295, inlinedAt: !2168, atomGroup: 4, atomRank: 2)
!2182 = !DILocation(line: 1078, column: 33, scope: !2163, atomGroup: 31, atomRank: 1)
!2183 = !DILocation(line: 1079, column: 21, scope: !2184)
!2184 = distinct !DILexicalBlock(scope: !2163, file: !158, line: 1078, column: 64)
!2185 = !DILocation(line: 1080, column: 21, scope: !2184)
!2186 = !DILocation(line: 1081, column: 21, scope: !2184)
!2187 = !DILocation(line: 1082, column: 21, scope: !2184)
!2188 = !DILocation(line: 1083, column: 21, scope: !2184)
!2189 = !DILocation(line: 1084, column: 21, scope: !2184, atomGroup: 32, atomRank: 1)
!2190 = !DILocation(line: 1087, column: 25, scope: !2191)
!2191 = distinct !DILexicalBlock(scope: !2192, file: !158, line: 1087, column: 21)
!2192 = distinct !DILexicalBlock(scope: !2158, file: !158, line: 1086, column: 20)
!2193 = !DILocation(line: 1087, column: 25, scope: !2191, atomGroup: 33, atomRank: 2)
!2194 = !DILocation(line: 1087, column: 33, scope: !2191, atomGroup: 33, atomRank: 1)
!2195 = !DILocation(line: 1087, column: 37, scope: !2191)
!2196 = !DILocation(line: 1087, column: 37, scope: !2191, atomGroup: 34, atomRank: 2)
!2197 = !DILocation(line: 1087, column: 33, scope: !2191, atomGroup: 34, atomRank: 1)
!2198 = !DILocation(line: 1088, column: 21, scope: !2199)
!2199 = distinct !DILexicalBlock(scope: !2191, file: !158, line: 1087, column: 64)
!2200 = !DILocation(line: 1089, column: 25, scope: !2201)
!2201 = distinct !DILexicalBlock(scope: !2199, file: !158, line: 1089, column: 25)
!2202 = !DILocation(line: 1089, column: 25, scope: !2201, atomGroup: 35, atomRank: 2)
!2203 = !DILocation(line: 1094, column: 21, scope: !2199)
!2204 = !DILocation(line: 1095, column: 25, scope: !2205)
!2205 = distinct !DILexicalBlock(scope: !2199, file: !158, line: 1095, column: 25)
!2206 = !DILocation(line: 1095, column: 25, scope: !2205, atomGroup: 38, atomRank: 2)
!2207 = !DILocation(line: 1095, column: 25, scope: !2205, atomGroup: 38, atomRank: 1)
!2208 = !DILocation(line: 1096, column: 25, scope: !2209)
!2209 = distinct !DILexicalBlock(scope: !2205, file: !158, line: 1095, column: 56)
!2210 = !DILocation(line: 1097, column: 21, scope: !2209)
!2211 = !DILocation(line: 1102, column: 26, scope: !2090)
!2212 = !DILocation(line: 1102, column: 26, scope: !2090, atomGroup: 41, atomRank: 2)
!2213 = !DILocation(line: 1102, column: 44, scope: !2090, atomGroup: 41, atomRank: 1)
!2214 = !DILocation(line: 1102, column: 48, scope: !2090)
!2215 = !DILocation(line: 1102, column: 48, scope: !2090, atomGroup: 42, atomRank: 2)
!2216 = !DILocation(line: 1102, column: 44, scope: !2090, atomGroup: 42, atomRank: 1)
!2217 = !DILocation(line: 0, scope: !2089)
!2218 = !DILocation(line: 1106, column: 20, scope: !2219)
!2219 = distinct !DILexicalBlock(scope: !2089, file: !158, line: 1106, column: 17)
!2220 = !DILocation(line: 1106, column: 27, scope: !2219, atomGroup: 45, atomRank: 2)
!2221 = !DILocation(line: 1109, column: 20, scope: !2222)
!2222 = distinct !DILexicalBlock(scope: !2089, file: !158, line: 1109, column: 17)
!2223 = !DILocation(line: 1109, column: 28, scope: !2222, atomGroup: 47, atomRank: 2)
!2224 = !DILocation(line: 1113, column: 21, scope: !2225, atomGroup: 49, atomRank: 1)
!2225 = distinct !DILexicalBlock(scope: !2089, file: !158, line: 1113, column: 17)
!2226 = !DILocation(line: 1114, column: 21, scope: !2227, atomGroup: 52, atomRank: 1)
!2227 = distinct !DILexicalBlock(scope: !2228, file: !158, line: 1114, column: 21)
!2228 = distinct !DILexicalBlock(scope: !2225, file: !158, line: 1113, column: 44)
!2229 = !DILocation(line: 1115, column: 30, scope: !2230, atomGroup: 53, atomRank: 2)
!2230 = distinct !DILexicalBlock(scope: !2227, file: !158, line: 1114, column: 25)
!2231 = !DILocation(line: 1115, column: 30, scope: !2230, atomGroup: 53, atomRank: 1)
!2232 = !DILocation(line: 1116, column: 17, scope: !2230)
!2233 = !DILocation(line: 1117, column: 21, scope: !2234, atomGroup: 54, atomRank: 1)
!2234 = distinct !DILexicalBlock(scope: !2228, file: !158, line: 1117, column: 21)
!2235 = !DILocation(line: 1118, column: 31, scope: !2236, atomGroup: 55, atomRank: 2)
!2236 = distinct !DILexicalBlock(scope: !2234, file: !158, line: 1117, column: 25)
!2237 = !DILocation(line: 1118, column: 31, scope: !2236, atomGroup: 55, atomRank: 1)
!2238 = !DILocation(line: 1119, column: 17, scope: !2236)
!2239 = !DILocation(line: 1120, column: 17, scope: !2228)
!2240 = !DILocation(line: 1121, column: 21, scope: !2241, atomGroup: 56, atomRank: 1)
!2241 = distinct !DILexicalBlock(scope: !2228, file: !158, line: 1121, column: 21)
!2242 = !DILocation(line: 1122, column: 25, scope: !2243)
!2243 = distinct !DILexicalBlock(scope: !2244, file: !158, line: 1122, column: 25)
!2244 = distinct !DILexicalBlock(scope: !2241, file: !158, line: 1121, column: 25)
!2245 = !DILocation(line: 1122, column: 25, scope: !2243, atomGroup: 57, atomRank: 2)
!2246 = !DILocation(line: 1127, column: 21, scope: !2244)
!2247 = !DILocation(line: 1128, column: 17, scope: !2244)
!2248 = !DILocation(line: 1129, column: 21, scope: !2249, atomGroup: 60, atomRank: 1)
!2249 = distinct !DILexicalBlock(scope: !2228, file: !158, line: 1129, column: 21)
!2250 = !DILocation(line: 1130, column: 21, scope: !2251)
!2251 = distinct !DILexicalBlock(scope: !2249, file: !158, line: 1129, column: 25)
!2252 = !DILocation(line: 1131, column: 17, scope: !2251)
!2253 = !DILocation(line: 1132, column: 28, scope: !2228)
!2254 = !DILocation(line: 1132, column: 28, scope: !2228, atomGroup: 61, atomRank: 2)
!2255 = !DILocation(line: 1132, column: 17, scope: !2228, atomGroup: 61, atomRank: 1)
!2256 = !DILocation(line: 1134, column: 21, scope: !2257)
!2257 = distinct !DILexicalBlock(scope: !2228, file: !158, line: 1132, column: 36)
!2258 = !DILocation(line: 1135, column: 21, scope: !2257, atomGroup: 62, atomRank: 1)
!2259 = !DILocation(line: 1137, column: 21, scope: !2257)
!2260 = !DILocation(line: 1138, column: 21, scope: !2257, atomGroup: 63, atomRank: 1)
!2261 = !DILocalVariable(name: "chr", arg: 1, scope: !2262, file: !158, line: 1780, type: !162)
!2262 = distinct !DISubprogram(name: "BtlColl_IsGuarding", scope: !158, file: !158, line: 1780, type: !314, scopeLine: 1780, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !2263, keyInstructions: true)
!2263 = !{!2261, !2264}
!2264 = !DILocalVariable(name: "kind", scope: !2262, file: !158, line: 1781, type: !161)
!2265 = !DILocation(line: 0, scope: !2262, inlinedAt: !2266)
!2266 = distinct !DILocation(line: 1143, column: 26, scope: !2267)
!2267 = distinct !DILexicalBlock(scope: !2080, file: !158, line: 1143, column: 13)
!2268 = !DILocation(line: 0, scope: !1692, inlinedAt: !2269)
!2269 = distinct !DILocation(line: 1781, column: 16, scope: !2262, inlinedAt: !2266)
!2270 = !DILocation(line: 1756, column: 13, scope: !1692, inlinedAt: !2269, atomGroup: 1, atomRank: 2)
!2271 = !DILocation(line: 1756, column: 5, scope: !1692, inlinedAt: !2269, atomGroup: 1, atomRank: 1)
!2272 = !DILocation(line: 1143, column: 52, scope: !2267)
!2273 = !DILocation(line: 1143, column: 52, scope: !2267, atomGroup: 67, atomRank: 2)
!2274 = !DILocation(line: 1143, column: 78, scope: !2267, atomGroup: 67, atomRank: 1)
!2275 = !DILocation(line: 1143, column: 95, scope: !2267)
!2276 = !DILocation(line: 1143, column: 95, scope: !2267, atomGroup: 69, atomRank: 2)
!2277 = !DILocation(line: 1143, column: 91, scope: !2267, atomGroup: 69, atomRank: 1)
!2278 = !DILocation(line: 1144, column: 13, scope: !2279)
!2279 = distinct !DILexicalBlock(scope: !2267, file: !158, line: 1143, column: 122)
!2280 = !DILocation(line: 1145, column: 13, scope: !2279)
!2281 = !DILocation(line: 1146, column: 13, scope: !2279)
!2282 = !DILocation(line: 1147, column: 13, scope: !2279)
!2283 = !DILocation(line: 1148, column: 13, scope: !2279)
!2284 = !DILocation(line: 1149, column: 13, scope: !2279)
!2285 = !DILocation(line: 1150, column: 50, scope: !2279)
!2286 = !DILocation(line: 1150, column: 69, scope: !2279)
!2287 = !DILocation(line: 1150, column: 73, scope: !2279)
!2288 = !DILocation(line: 1150, column: 32, scope: !2279, atomGroup: 70, atomRank: 2)
!2289 = !DILocation(line: 1150, column: 22, scope: !2279)
!2290 = !DILocation(line: 1150, column: 30, scope: !2279, atomGroup: 70, atomRank: 1)
!2291 = !DILocation(line: 1151, column: 22, scope: !2279)
!2292 = !DILocation(line: 1151, column: 32, scope: !2279, atomGroup: 71, atomRank: 1)
!2293 = !DILocation(line: 1152, column: 13, scope: !2279)
!2294 = !DILocation(line: 1153, column: 17, scope: !2295)
!2295 = distinct !DILexicalBlock(scope: !2279, file: !158, line: 1153, column: 17)
!2296 = !DILocation(line: 1153, column: 17, scope: !2295, atomGroup: 72, atomRank: 2)
!2297 = !DILocation(line: 1153, column: 17, scope: !2295, atomGroup: 72, atomRank: 1)
!2298 = !DILocation(line: 1154, column: 17, scope: !2299)
!2299 = distinct !DILexicalBlock(scope: !2295, file: !158, line: 1153, column: 41)
!2300 = !DILocation(line: 1155, column: 13, scope: !2299)
!2301 = !DILocation(line: 1158, column: 14, scope: !2094)
!2302 = !DILocation(line: 1158, column: 14, scope: !2094, atomGroup: 74, atomRank: 2)
!2303 = !DILocation(line: 1158, column: 13, scope: !2094, atomGroup: 74, atomRank: 1)
!2304 = !DILocation(line: 1159, column: 9, scope: !2093)
!2305 = !DILocation(line: 1160, column: 13, scope: !2093)
!2306 = !DILocation(line: 1161, column: 13, scope: !2093, atomGroup: 75, atomRank: 1)
!2307 = !DILocation(line: 1163, column: 13, scope: !2308)
!2308 = distinct !DILexicalBlock(scope: !2080, file: !158, line: 1163, column: 13)
!2309 = !DILocation(line: 1163, column: 13, scope: !2308, atomGroup: 76, atomRank: 2)
!2310 = !DILocation(line: 0, scope: !2081)
!2311 = !DILocation(line: 1040, column: 42, scope: !2081, atomGroup: 78, atomRank: 2)
!2312 = !DILocation(line: 1040, column: 19, scope: !2081, atomGroup: 2, atomRank: 1)
!2313 = !DILocation(line: 1040, column: 5, scope: !2076, atomGroup: 3, atomRank: 1)
!2314 = distinct !{!2314, !2315, !2316}
!2315 = !DILocation(line: 1040, column: 5, scope: !2076)
!2316 = !DILocation(line: 1166, column: 5, scope: !2076)
!2317 = !DILocation(line: 1168, column: 1, scope: !2076, atomGroup: 81, atomRank: 1)
!2318 = !DISubprogram(name: "BtlAct_GetCurrentClass", scope: !158, file: !158, line: 83, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2319 = !DISubprogram(name: "BtlSuper_GetFlags", scope: !158, file: !158, line: 137, type: !2320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2320 = !DISubroutineType(types: !2321)
!2321 = !{!128, !162, !161}
!2322 = !DISubprogram(name: "Port_StoryAuthoredVictim", scope: !158, file: !158, line: 1060, type: !2323, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2323 = !DISubroutineType(types: !2324)
!2324 = !{!127, !127, !127, !127}
!2325 = !DILocation(line: 0, scope: !2262)
!2326 = !DILocation(line: 0, scope: !1692, inlinedAt: !2327)
!2327 = distinct !DILocation(line: 1781, column: 16, scope: !2262)
!2328 = !DILocation(line: 1756, column: 13, scope: !1692, inlinedAt: !2327, atomGroup: 1, atomRank: 2)
!2329 = !DILocation(line: 1756, column: 5, scope: !1692, inlinedAt: !2327, atomGroup: 1, atomRank: 1)
!2330 = !DILocation(line: 1788, column: 1, scope: !2262, atomGroup: 5, atomRank: 1)
!2331 = !DISubprogram(name: "BtlColl_StartThrow", scope: !158, file: !158, line: 87, type: !2332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2332 = !DISubroutineType(types: !2333)
!2333 = !{!161, !162, !162, !161, !128}
!2334 = distinct !DISubprogram(name: "BtlHit_CheckProximityAll", scope: !158, file: !158, line: 1171, type: !2335, scopeLine: 1171, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !2337, keyInstructions: true)
!2335 = !DISubroutineType(types: !2336)
!2336 = !{null}
!2337 = !{!2338, !2339, !2340, !2347}
!2338 = !DILocalVariable(name: "i", scope: !2334, file: !158, line: 1172, type: !161)
!2339 = !DILocalVariable(name: "j", scope: !2334, file: !158, line: 1173, type: !161)
!2340 = !DILocalVariable(name: "a", scope: !2341, file: !158, line: 1178, type: !542)
!2341 = distinct !DILexicalBlock(scope: !2342, file: !158, line: 1177, column: 25)
!2342 = distinct !DILexicalBlock(scope: !2343, file: !158, line: 1177, column: 17)
!2343 = distinct !DILexicalBlock(scope: !2344, file: !158, line: 1176, column: 50)
!2344 = distinct !DILexicalBlock(scope: !2345, file: !158, line: 1176, column: 9)
!2345 = distinct !DILexicalBlock(scope: !2346, file: !158, line: 1175, column: 46)
!2346 = distinct !DILexicalBlock(scope: !2334, file: !158, line: 1175, column: 5)
!2347 = !DILocalVariable(name: "b", scope: !2341, file: !158, line: 1179, type: !542)
!2348 = !DILocation(line: 0, scope: !2334)
!2349 = !DILocation(line: 1175, column: 21, scope: !2346)
!2350 = !DILocation(line: 1175, column: 19, scope: !2346, atomGroup: 217, atomRank: 1)
!2351 = !DILocation(line: 1175, column: 5, scope: !2334, atomGroup: 218, atomRank: 1)
!2352 = !DILocation(line: 1176, column: 25, scope: !2344)
!2353 = !DILocation(line: 1176, column: 23, scope: !2344, atomGroup: 215, atomRank: 1)
!2354 = !DILocation(line: 1176, column: 9, scope: !2345, atomGroup: 216, atomRank: 1)
!2355 = !DILocation(line: 1177, column: 19, scope: !2342, atomGroup: 7, atomRank: 2)
!2356 = !DILocation(line: 1177, column: 19, scope: !2342, atomGroup: 7, atomRank: 1)
!2357 = !DILocation(line: 1178, column: 45, scope: !2341, atomGroup: 8, atomRank: 3)
!2358 = !DILocation(line: 0, scope: !2341)
!2359 = !DILocation(line: 1179, column: 45, scope: !2341, atomGroup: 9, atomRank: 3)
!2360 = !DILocation(line: 1181, column: 17, scope: !2341)
!2361 = !DILocation(line: 1182, column: 17, scope: !2341)
!2362 = !DILocation(line: 1183, column: 17, scope: !2341)
!2363 = !DILocation(line: 1184, column: 13, scope: !2341)
!2364 = !DILocation(line: 1176, column: 46, scope: !2344, atomGroup: 10, atomRank: 2)
!2365 = !DILocation(line: 1176, column: 23, scope: !2344, atomGroup: 5, atomRank: 1)
!2366 = !DILocation(line: 1176, column: 9, scope: !2345, atomGroup: 6, atomRank: 1)
!2367 = distinct !{!2367, !2368, !2369}
!2368 = !DILocation(line: 1176, column: 9, scope: !2345)
!2369 = !DILocation(line: 1185, column: 9, scope: !2345)
!2370 = !DILocation(line: 1175, column: 42, scope: !2346, atomGroup: 12, atomRank: 2)
!2371 = !DILocation(line: 1175, column: 19, scope: !2346, atomGroup: 2, atomRank: 1)
!2372 = !DILocation(line: 1175, column: 5, scope: !2334, atomGroup: 3, atomRank: 1)
!2373 = distinct !{!2373, !2374, !2375}
!2374 = !DILocation(line: 1175, column: 5, scope: !2334)
!2375 = !DILocation(line: 1186, column: 5, scope: !2334)
!2376 = !DILocation(line: 1187, column: 1, scope: !2334, atomGroup: 14, atomRank: 1)
!2377 = distinct !DISubprogram(name: "BtlHit_TestHit", scope: !158, file: !158, line: 1192, type: !1886, scopeLine: 1192, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !2378, keyInstructions: true)
!2378 = !{!2379, !2380, !2381, !2382, !2383, !2386, !2387, !2388, !2389, !2392, !2393, !2394, !2399, !2408, !2409}
!2379 = !DILocalVariable(name: "chr", arg: 1, scope: !2377, file: !158, line: 1192, type: !162)
!2380 = !DILocalVariable(name: "st", scope: !2377, file: !158, line: 1193, type: !1891)
!2381 = !DILocalVariable(name: "obj", scope: !2377, file: !158, line: 1194, type: !319)
!2382 = !DILocalVariable(name: "full", scope: !2377, file: !158, line: 1195, type: !161)
!2383 = !DILocalVariable(name: "ok", scope: !2384, file: !158, line: 1204, type: !161)
!2384 = distinct !DILexicalBlock(scope: !2385, file: !158, line: 1203, column: 75)
!2385 = distinct !DILexicalBlock(scope: !2377, file: !158, line: 1203, column: 9)
!2386 = !DILocalVariable(name: "oppIdx", scope: !2384, file: !158, line: 1205, type: !161)
!2387 = !DILocalVariable(name: "opp", scope: !2384, file: !158, line: 1206, type: !542)
!2388 = !DILocalVariable(name: "other", scope: !2384, file: !158, line: 1211, type: !161)
!2389 = !DILocalVariable(name: "k", scope: !2390, file: !158, line: 1216, type: !161)
!2390 = distinct !DILexicalBlock(scope: !2391, file: !158, line: 1212, column: 38)
!2391 = distinct !DILexicalBlock(scope: !2384, file: !158, line: 1212, column: 13)
!2392 = !DILocalVariable(name: "touched", scope: !2390, file: !158, line: 1217, type: !126)
!2393 = !DILocalVariable(name: "hit", scope: !2390, file: !158, line: 1218, type: !161)
!2394 = !DILocalVariable(name: "c", scope: !2395, file: !158, line: 1221, type: !542)
!2395 = distinct !DILexicalBlock(scope: !2396, file: !158, line: 1220, column: 58)
!2396 = distinct !DILexicalBlock(scope: !2397, file: !158, line: 1220, column: 17)
!2397 = distinct !DILexicalBlock(scope: !2398, file: !158, line: 1219, column: 23)
!2398 = distinct !DILexicalBlock(scope: !2390, file: !158, line: 1219, column: 17)
!2399 = !DILocalVariable(name: "__r2l15", scope: !2400, file: !158, line: 1260, type: !161)
!2400 = distinct !DILexicalBlock(scope: !2401, file: !158, line: 1260, column: 22)
!2401 = distinct !DILexicalBlock(scope: !2402, file: !158, line: 1259, column: 27)
!2402 = distinct !DILexicalBlock(scope: !2403, file: !158, line: 1259, column: 21)
!2403 = distinct !DILexicalBlock(scope: !2404, file: !158, line: 1258, column: 60)
!2404 = distinct !DILexicalBlock(scope: !2405, file: !158, line: 1258, column: 24)
!2405 = distinct !DILexicalBlock(scope: !2406, file: !158, line: 1255, column: 17)
!2406 = distinct !DILexicalBlock(scope: !2407, file: !158, line: 1250, column: 17)
!2407 = distinct !DILexicalBlock(scope: !2384, file: !158, line: 1250, column: 13)
!2408 = !DILocalVariable(name: "__r2l16", scope: !2400, file: !158, line: 1260, type: !161)
!2409 = !DILocalVariable(name: "__r2l17", scope: !2400, file: !158, line: 1260, type: !542)
!2410 = distinct !DIAssignID()
!2411 = !DILocation(line: 0, scope: !2377)
!2412 = !DILocation(line: 1193, column: 43, scope: !2377, atomGroup: 1, atomRank: 3)
!2413 = !DILocation(line: 1193, column: 37, scope: !2377, atomGroup: 1, atomRank: 2)
!2414 = !DILocation(line: 1194, column: 35, scope: !2377, atomGroup: 2, atomRank: 3)
!2415 = !DILocation(line: 1194, column: 35, scope: !2377, atomGroup: 2, atomRank: 2)
!2416 = !DILocation(line: 1195, column: 5, scope: !2377)
!2417 = !DILocation(line: 1197, column: 9, scope: !2418)
!2418 = distinct !DILexicalBlock(scope: !2377, file: !158, line: 1197, column: 9)
!2419 = !DILocation(line: 1197, column: 9, scope: !2418, atomGroup: 3, atomRank: 2)
!2420 = !DILocation(line: 1197, column: 9, scope: !2418, atomGroup: 3, atomRank: 1)
!2421 = !DILocation(line: 1200, column: 9, scope: !2422)
!2422 = distinct !DILexicalBlock(scope: !2377, file: !158, line: 1200, column: 9)
!2423 = !DILocation(line: 1200, column: 27, scope: !2422, atomGroup: 5, atomRank: 2)
!2424 = !DILocation(line: 1200, column: 27, scope: !2422, atomGroup: 5, atomRank: 1)
!2425 = !DILocation(line: 1203, column: 15, scope: !2385)
!2426 = !DILocation(line: 1203, column: 21, scope: !2385)
!2427 = !DILocation(line: 1203, column: 30, scope: !2385)
!2428 = !DILocation(line: 1203, column: 30, scope: !2385, atomGroup: 7, atomRank: 2)
!2429 = !DILocation(line: 1203, column: 43, scope: !2385, atomGroup: 7, atomRank: 1)
!2430 = !DILocation(line: 1203, column: 46, scope: !2385)
!2431 = !DILocation(line: 1203, column: 46, scope: !2385, atomGroup: 8, atomRank: 2)
!2432 = !DILocation(line: 1203, column: 43, scope: !2385, atomGroup: 8, atomRank: 1)
!2433 = !DILocation(line: 0, scope: !2384)
!2434 = !DILocation(line: 1205, column: 22, scope: !2384, atomGroup: 10, atomRank: 2)
!2435 = !DILocation(line: 1206, column: 39, scope: !2384, atomGroup: 11, atomRank: 3)
!2436 = !DILocation(line: 1206, column: 39, scope: !2384, atomGroup: 11, atomRank: 2)
!2437 = !DILocation(line: 1212, column: 13, scope: !2391)
!2438 = !DILocation(line: 1212, column: 32, scope: !2391, atomGroup: 13, atomRank: 2)
!2439 = !DILocation(line: 1212, column: 32, scope: !2391, atomGroup: 13, atomRank: 1)
!2440 = !DILocation(line: 1217, column: 62, scope: !2390)
!2441 = !DILocalVariable(name: "id", arg: 1, scope: !2442, file: !2443, line: 6, type: !127)
!2442 = distinct !DISubprogram(name: "Port_BodyObjectValid", scope: !2443, file: !2443, line: 6, type: !950, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !2444, keyInstructions: true)
!2443 = !DIFile(filename: "port/include/port_body_contacts.h", directory: "/tmp/bt3-pc-scratch-v1/finales-poder")
!2444 = !{!2441}
!2445 = !DILocation(line: 0, scope: !2442, inlinedAt: !2446)
!2446 = distinct !DILocation(line: 1217, column: 36, scope: !2390)
!2447 = !DILocation(line: 6, column: 67, scope: !2442, inlinedAt: !2446, atomGroup: 1, atomRank: 3)
!2448 = !DILocation(line: 1217, column: 36, scope: !2390, atomGroup: 15, atomRank: 1)
!2449 = !DILocation(line: 1217, column: 71, scope: !2390)
!2450 = !DILocation(line: 1217, column: 36, scope: !2390)
!2451 = !DILocation(line: 1217, column: 36, scope: !2390, atomGroup: 14, atomRank: 2)
!2452 = !DILocation(line: 0, scope: !2390)
!2453 = !DILocation(line: 1218, column: 58, scope: !2390)
!2454 = !DILocalVariable(name: "id", arg: 1, scope: !2455, file: !2443, line: 7, type: !127)
!2455 = distinct !DISubprogram(name: "Port_BodyObjectBit", scope: !2443, file: !2443, line: 7, type: !2456, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !2458, keyInstructions: true)
!2456 = !DISubroutineType(types: !2457)
!2457 = !{!126, !127}
!2458 = !{!2454}
!2459 = !DILocation(line: 0, scope: !2455, inlinedAt: !2460)
!2460 = distinct !DILocation(line: 1218, column: 34, scope: !2390)
!2461 = !DILocation(line: 0, scope: !2442, inlinedAt: !2462)
!2462 = distinct !DILocation(line: 7, column: 62, scope: !2455, inlinedAt: !2460)
!2463 = !DILocation(line: 6, column: 67, scope: !2442, inlinedAt: !2462, atomGroup: 1, atomRank: 3)
!2464 = !DILocation(line: 7, column: 62, scope: !2455, inlinedAt: !2460, atomGroup: 2, atomRank: 1)
!2465 = !DILocation(line: 1218, column: 32, scope: !2390)
!2466 = !DILocation(line: 1218, column: 66, scope: !2390, atomGroup: 16, atomRank: 3)
!2467 = !DILocation(line: 1219, column: 17, scope: !2398, atomGroup: 17, atomRank: 1)
!2468 = !DILocation(line: 1220, column: 33, scope: !2396)
!2469 = !DILocation(line: 1220, column: 31, scope: !2396, atomGroup: 220, atomRank: 1)
!2470 = !DILocation(line: 1220, column: 17, scope: !2397, atomGroup: 221, atomRank: 1)
!2471 = !DILocation(line: 1221, column: 49, scope: !2395, atomGroup: 21, atomRank: 3)
!2472 = !DILocation(line: 1221, column: 49, scope: !2395, atomGroup: 21, atomRank: 2)
!2473 = !DILocation(line: 0, scope: !2395)
!2474 = !DILocation(line: 1222, column: 27, scope: !2475, atomGroup: 22, atomRank: 2)
!2475 = distinct !DILexicalBlock(scope: !2395, file: !158, line: 1222, column: 25)
!2476 = !DILocation(line: 1222, column: 37, scope: !2475, atomGroup: 22, atomRank: 1)
!2477 = !DILocation(line: 1222, column: 58, scope: !2475)
!2478 = !DILocation(line: 1222, column: 40, scope: !2475)
!2479 = !DILocation(line: 1222, column: 40, scope: !2475, atomGroup: 23, atomRank: 2)
!2480 = !DILocation(line: 1222, column: 69, scope: !2475, atomGroup: 23, atomRank: 1)
!2481 = !DILocation(line: 1222, column: 105, scope: !2475)
!2482 = !DILocation(line: 0, scope: !2455, inlinedAt: !2483)
!2483 = distinct !DILocation(line: 1222, column: 83, scope: !2475)
!2484 = !DILocation(line: 0, scope: !2442, inlinedAt: !2485)
!2485 = distinct !DILocation(line: 7, column: 62, scope: !2455, inlinedAt: !2483)
!2486 = !DILocation(line: 6, column: 67, scope: !2442, inlinedAt: !2485, atomGroup: 1, atomRank: 3)
!2487 = !DILocation(line: 7, column: 62, scope: !2455, inlinedAt: !2483, atomGroup: 2, atomRank: 1)
!2488 = !DILocation(line: 1222, column: 81, scope: !2475)
!2489 = !DILocation(line: 1222, column: 81, scope: !2475, atomGroup: 24, atomRank: 2)
!2490 = !DILocation(line: 1222, column: 69, scope: !2475, atomGroup: 24, atomRank: 1)
!2491 = !DILocation(line: 1220, column: 54, scope: !2396, atomGroup: 30, atomRank: 2)
!2492 = !DILocation(line: 1220, column: 31, scope: !2396, atomGroup: 19, atomRank: 1)
!2493 = !DILocation(line: 1220, column: 17, scope: !2397, atomGroup: 20, atomRank: 1)
!2494 = distinct !{!2494, !2495, !2496}
!2495 = !DILocation(line: 1220, column: 17, scope: !2397)
!2496 = !DILocation(line: 1229, column: 17, scope: !2397)
!2497 = !DILocation(line: 1231, column: 26, scope: !2498)
!2498 = distinct !DILexicalBlock(scope: !2390, file: !158, line: 1231, column: 17)
!2499 = !DILocation(line: 1231, column: 26, scope: !2498, atomGroup: 33, atomRank: 2)
!2500 = !DILocation(line: 1231, column: 22, scope: !2498, atomGroup: 33, atomRank: 1)
!2501 = !DILocation(line: 1234, column: 37, scope: !2502)
!2502 = distinct !DILexicalBlock(scope: !2498, file: !158, line: 1233, column: 20)
!2503 = !DILocation(line: 1234, column: 17, scope: !2502)
!2504 = !DILocation(line: 1211, column: 13, scope: !2384, atomGroup: 12, atomRank: 1)
!2505 = !DILocation(line: 1206, column: 33, scope: !2384, atomGroup: 11, atomRank: 1)
!2506 = !DILocation(line: 1205, column: 13, scope: !2384, atomGroup: 10, atomRank: 1)
!2507 = !DILocation(line: 1239, column: 29, scope: !2508)
!2508 = distinct !DILexicalBlock(scope: !2384, file: !158, line: 1239, column: 13)
!2509 = !DILocation(line: 1242, column: 13, scope: !2510)
!2510 = distinct !DILexicalBlock(scope: !2384, file: !158, line: 1242, column: 13)
!2511 = !DILocation(line: 1246, column: 13, scope: !2512, atomGroup: 39, atomRank: 2)
!2512 = distinct !DILexicalBlock(scope: !2384, file: !158, line: 1246, column: 13)
!2513 = !DILocation(line: 1250, column: 13, scope: !2407)
!2514 = !DILocation(line: 1242, column: 34, scope: !2510)
!2515 = !DILocation(line: 1250, column: 13, scope: !2407, atomGroup: 41, atomRank: 2)
!2516 = !DILocation(line: 1239, column: 13, scope: !2508)
!2517 = !DILocation(line: 1250, column: 13, scope: !2407, atomGroup: 222, atomRank: 1)
!2518 = !DILocation(line: 1250, column: 13, scope: !2407, atomGroup: 41, atomRank: 1)
!2519 = !DILocation(line: 1251, column: 13, scope: !2406)
!2520 = !DILocation(line: 1255, column: 17, scope: !2405)
!2521 = !DILocation(line: 1255, column: 17, scope: !2405, atomGroup: 42, atomRank: 2)
!2522 = !DILocation(line: 1255, column: 41, scope: !2405, atomGroup: 42, atomRank: 1)
!2523 = !DILocation(line: 1255, column: 44, scope: !2405)
!2524 = !DILocation(line: 1255, column: 44, scope: !2405, atomGroup: 43, atomRank: 2)
!2525 = !DILocation(line: 1255, column: 72, scope: !2405, atomGroup: 43, atomRank: 1)
!2526 = !DILocation(line: 1255, column: 75, scope: !2405)
!2527 = !DILocation(line: 1255, column: 75, scope: !2405, atomGroup: 44, atomRank: 2)
!2528 = !DILocation(line: 1255, column: 103, scope: !2405, atomGroup: 44, atomRank: 1)
!2529 = !DILocation(line: 1256, column: 17, scope: !2405)
!2530 = !DILocation(line: 1256, column: 17, scope: !2405, atomGroup: 45, atomRank: 2)
!2531 = !DILocation(line: 1255, column: 103, scope: !2405, atomGroup: 45, atomRank: 1)
!2532 = !DILocation(line: 1257, column: 17, scope: !2533)
!2533 = distinct !DILexicalBlock(scope: !2405, file: !158, line: 1256, column: 46)
!2534 = !DILocation(line: 1258, column: 13, scope: !2533)
!2535 = !DILocation(line: 1258, column: 24, scope: !2404)
!2536 = !DILocation(line: 1258, column: 24, scope: !2404, atomGroup: 46, atomRank: 2)
!2537 = !DILocation(line: 1258, column: 24, scope: !2404, atomGroup: 46, atomRank: 1)
!2538 = !DILocation(line: 1259, column: 21, scope: !2402)
!2539 = !DILocation(line: 1259, column: 21, scope: !2402, atomGroup: 47, atomRank: 2)
!2540 = !DILocation(line: 1259, column: 21, scope: !2402, atomGroup: 47, atomRank: 1)
!2541 = !DILocation(line: 1260, column: 52, scope: !2400, atomGroup: 48, atomRank: 2)
!2542 = !DILocation(line: 0, scope: !2400)
!2543 = !DILocation(line: 1260, column: 84, scope: !2400, atomGroup: 49, atomRank: 2)
!2544 = !DILocation(line: 1260, column: 142, scope: !2400)
!2545 = !DILocation(line: 1261, column: 17, scope: !2401)
!2546 = !DILocation(line: 1262, column: 25, scope: !2547)
!2547 = distinct !DILexicalBlock(scope: !2404, file: !158, line: 1262, column: 24)
!2548 = !DILocation(line: 1262, column: 25, scope: !2547, atomGroup: 51, atomRank: 2)
!2549 = !DILocation(line: 1262, column: 24, scope: !2547, atomGroup: 51, atomRank: 1)
!2550 = !DILocation(line: 1263, column: 21, scope: !2551)
!2551 = distinct !DILexicalBlock(scope: !2547, file: !158, line: 1262, column: 59)
!2552 = !DILocation(line: 1263, column: 28, scope: !2551, atomGroup: 52, atomRank: 1)
!2553 = !DILocation(line: 1264, column: 13, scope: !2551)
!2554 = !DILocation(line: 1267, column: 9, scope: !2555)
!2555 = distinct !DILexicalBlock(scope: !2377, file: !158, line: 1267, column: 9)
!2556 = !DILocation(line: 1267, column: 9, scope: !2555, atomGroup: 53, atomRank: 2)
!2557 = !DILocation(line: 1267, column: 9, scope: !2555, atomGroup: 53, atomRank: 1)
!2558 = !DILocation(line: 1268, column: 21, scope: !2559)
!2559 = distinct !DILexicalBlock(scope: !2555, file: !158, line: 1267, column: 38)
!2560 = !DILocation(line: 1268, column: 28, scope: !2559)
!2561 = !DILocation(line: 1268, column: 28, scope: !2559, atomGroup: 54, atomRank: 2)
!2562 = !DILocation(line: 1268, column: 28, scope: !2559, atomGroup: 54, atomRank: 1)
!2563 = !DILocation(line: 1269, column: 5, scope: !2559)
!2564 = !DILocation(line: 1270, column: 1, scope: !2377)
!2565 = !DILocation(line: 1270, column: 1, scope: !2377, atomGroup: 55, atomRank: 1)
!2566 = !DISubprogram(name: "Port_TargetHit", scope: !158, file: !158, line: 1213, type: !2567, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2567 = !DISubroutineType(types: !2568)
!2568 = !{null, !161, !161}
!2569 = !DISubprogram(name: "BtlOpp_GetYawFromFacing", scope: !158, file: !158, line: 74, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2570 = !DISubprogram(name: "BtlAtk_GetGuardDamage", scope: !158, file: !158, line: 103, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2571 = !DISubprogram(name: "Port_CombatDamageFrom", scope: !2572, file: !2572, line: 5, type: !2573, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2572 = !DIFile(filename: "port/include/mod_combat_damage.h", directory: "/tmp/bt3-pc-scratch-v1/finales-poder")
!2573 = !DISubroutineType(types: !2574)
!2574 = !{!127, !131, !127, !127, !127}
!2575 = distinct !DISubprogram(name: "BtlHit_ResolveTrades", scope: !158, file: !158, line: 1290, type: !2335, scopeLine: 1290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !2576, keyInstructions: true)
!2576 = !{!2577, !2578, !2579, !2584, !2585, !2586, !2587, !2592, !2595, !2596}
!2577 = !DILocalVariable(name: "i", scope: !2575, file: !158, line: 1291, type: !161)
!2578 = !DILocalVariable(name: "j", scope: !2575, file: !158, line: 1292, type: !161)
!2579 = !DILocalVariable(name: "a", scope: !2580, file: !158, line: 1296, type: !542)
!2580 = distinct !DILexicalBlock(scope: !2581, file: !158, line: 1295, column: 54)
!2581 = distinct !DILexicalBlock(scope: !2582, file: !158, line: 1295, column: 9)
!2582 = distinct !DILexicalBlock(scope: !2583, file: !158, line: 1294, column: 46)
!2583 = distinct !DILexicalBlock(scope: !2575, file: !158, line: 1294, column: 5)
!2584 = !DILocalVariable(name: "b", scope: !2580, file: !158, line: 1297, type: !542)
!2585 = !DILocalVariable(name: "sa", scope: !2580, file: !158, line: 1298, type: !1891)
!2586 = !DILocalVariable(name: "sb", scope: !2580, file: !158, line: 1299, type: !1891)
!2587 = !DILocalVariable(name: "k", scope: !2588, file: !158, line: 1304, type: !161)
!2588 = distinct !DILexicalBlock(scope: !2589, file: !158, line: 1303, column: 46)
!2589 = distinct !DILexicalBlock(scope: !2590, file: !158, line: 1303, column: 20)
!2590 = distinct !DILexicalBlock(scope: !2591, file: !158, line: 1301, column: 69)
!2591 = distinct !DILexicalBlock(scope: !2580, file: !158, line: 1301, column: 17)
!2592 = !DILocalVariable(name: "s", scope: !2593, file: !158, line: 1305, type: !1891)
!2593 = distinct !DILexicalBlock(scope: !2594, file: !158, line: 1305, column: 54)
!2594 = distinct !DILexicalBlock(scope: !2588, file: !158, line: 1305, column: 21)
!2595 = !DILocalVariable(name: "pa", scope: !2590, file: !158, line: 1309, type: !161)
!2596 = !DILocalVariable(name: "pb", scope: !2590, file: !158, line: 1310, type: !161)
!2597 = !DILocation(line: 0, scope: !2575)
!2598 = !DILocation(line: 1294, column: 21, scope: !2583)
!2599 = !DILocation(line: 1294, column: 19, scope: !2583, atomGroup: 226, atomRank: 1)
!2600 = !DILocation(line: 1294, column: 5, scope: !2575, atomGroup: 227, atomRank: 1)
!2601 = !DILocation(line: 1294, column: 19, scope: !2583, atomGroup: 2, atomRank: 1)
!2602 = !DILocation(line: 1294, column: 5, scope: !2575, atomGroup: 3, atomRank: 1)
!2603 = !DILocation(line: 1295, column: 20, scope: !2582, atomGroup: 4, atomRank: 2)
!2604 = !DILocation(line: 1295, column: 29, scope: !2581)
!2605 = !DILocation(line: 1295, column: 27, scope: !2581, atomGroup: 224, atomRank: 1)
!2606 = !DILocation(line: 1295, column: 9, scope: !2582, atomGroup: 225, atomRank: 1)
!2607 = !DILocation(line: 1296, column: 41, scope: !2580, atomGroup: 7, atomRank: 3)
!2608 = !DILocation(line: 1296, column: 41, scope: !2580, atomGroup: 7, atomRank: 2)
!2609 = !DILocation(line: 0, scope: !2580)
!2610 = !DILocation(line: 1297, column: 41, scope: !2580, atomGroup: 8, atomRank: 3)
!2611 = !DILocation(line: 1297, column: 41, scope: !2580, atomGroup: 8, atomRank: 2)
!2612 = !DILocation(line: 1301, column: 21, scope: !2591)
!2613 = !DILocation(line: 1301, column: 34, scope: !2591)
!2614 = !DILocation(line: 1301, column: 28, scope: !2591, atomGroup: 11, atomRank: 2)
!2615 = !DILocation(line: 1301, column: 41, scope: !2591, atomGroup: 11, atomRank: 1)
!2616 = !DILocation(line: 1301, column: 48, scope: !2591)
!2617 = !DILocation(line: 1301, column: 61, scope: !2591)
!2618 = !DILocation(line: 1301, column: 55, scope: !2591, atomGroup: 12, atomRank: 2)
!2619 = !DILocation(line: 1301, column: 41, scope: !2591, atomGroup: 12, atomRank: 1)
!2620 = !DILocalVariable(name: "a", arg: 1, scope: !2621, file: !158, line: 1275, type: !162)
!2621 = distinct !DISubprogram(name: "Port_ChargedQteTrade", scope: !158, file: !158, line: 1275, type: !159, scopeLine: 1275, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !2622, keyInstructions: true)
!2622 = !{!2620, !2623, !2624, !2625}
!2623 = !DILocalVariable(name: "b", arg: 2, scope: !2621, file: !158, line: 1275, type: !162)
!2624 = !DILocalVariable(name: "aa", scope: !2621, file: !158, line: 1277, type: !161)
!2625 = !DILocalVariable(name: "bb", scope: !2621, file: !158, line: 1277, type: !161)
!2626 = !DILocation(line: 0, scope: !2621, inlinedAt: !2627)
!2627 = distinct !DILocation(line: 1303, column: 20, scope: !2589)
!2628 = !DILocation(line: 1277, column: 9, scope: !2621, inlinedAt: !2627, atomGroup: 1, atomRank: 2)
!2629 = !DILocation(line: 1277, column: 33, scope: !2621, inlinedAt: !2627, atomGroup: 2, atomRank: 2)
!2630 = !DILocation(line: 1278, column: 5, scope: !2631, inlinedAt: !2627)
!2631 = distinct !DILexicalBlock(scope: !2621, file: !158, line: 1278, column: 5)
!2632 = !DILocation(line: 1278, column: 5, scope: !2631, inlinedAt: !2627, atomGroup: 3, atomRank: 2)
!2633 = !DILocation(line: 1278, column: 21, scope: !2631, inlinedAt: !2627, atomGroup: 3, atomRank: 1)
!2634 = !DILocation(line: 1278, column: 23, scope: !2631, inlinedAt: !2627)
!2635 = !DILocation(line: 1278, column: 23, scope: !2631, inlinedAt: !2627, atomGroup: 4, atomRank: 2)
!2636 = !DILocation(line: 1278, column: 46, scope: !2631, inlinedAt: !2627, atomGroup: 4, atomRank: 1)
!2637 = !DILocation(line: 1278, column: 48, scope: !2631, inlinedAt: !2627)
!2638 = !DILocation(line: 1278, column: 64, scope: !2631, inlinedAt: !2627, atomGroup: 5, atomRank: 2)
!2639 = !DILocation(line: 1278, column: 67, scope: !2631, inlinedAt: !2627, atomGroup: 5, atomRank: 1)
!2640 = !DILocation(line: 1278, column: 69, scope: !2631, inlinedAt: !2627)
!2641 = !DILocation(line: 1278, column: 86, scope: !2631, inlinedAt: !2627, atomGroup: 6, atomRank: 2)
!2642 = !DILocation(line: 1278, column: 89, scope: !2631, inlinedAt: !2627, atomGroup: 6, atomRank: 1)
!2643 = !DILocation(line: 1278, column: 91, scope: !2631, inlinedAt: !2627)
!2644 = !DILocation(line: 1278, column: 91, scope: !2631, inlinedAt: !2627, atomGroup: 7, atomRank: 2)
!2645 = !DILocation(line: 1278, column: 107, scope: !2631, inlinedAt: !2627, atomGroup: 7, atomRank: 1)
!2646 = !DILocation(line: 1278, column: 126, scope: !2631, inlinedAt: !2627)
!2647 = !DILocation(line: 1278, column: 136, scope: !2631, inlinedAt: !2627)
!2648 = !DILocation(line: 1278, column: 110, scope: !2631, inlinedAt: !2627)
!2649 = !DILocation(line: 1278, column: 110, scope: !2631, inlinedAt: !2627, atomGroup: 8, atomRank: 2)
!2650 = !DILocation(line: 1278, column: 107, scope: !2631, inlinedAt: !2627, atomGroup: 8, atomRank: 1)
!2651 = !DILocation(line: 1279, column: 12, scope: !2652, inlinedAt: !2627, atomGroup: 10, atomRank: 1)
!2652 = distinct !DILexicalBlock(scope: !2621, file: !158, line: 1279, column: 5)
!2653 = !DILocation(line: 1279, column: 46, scope: !2652, inlinedAt: !2627)
!2654 = !DILocation(line: 1279, column: 52, scope: !2652, inlinedAt: !2627, atomGroup: 14, atomRank: 2)
!2655 = !DILocation(line: 1279, column: 60, scope: !2652, inlinedAt: !2627, atomGroup: 14, atomRank: 1)
!2656 = !DILocation(line: 1279, column: 67, scope: !2652, inlinedAt: !2627)
!2657 = !DILocation(line: 1279, column: 73, scope: !2652, inlinedAt: !2627, atomGroup: 15, atomRank: 2)
!2658 = !DILocation(line: 1279, column: 60, scope: !2652, inlinedAt: !2627, atomGroup: 15, atomRank: 1)
!2659 = !DILocation(line: 1280, column: 5, scope: !2660, inlinedAt: !2627)
!2660 = distinct !DILexicalBlock(scope: !2621, file: !158, line: 1280, column: 5)
!2661 = !DILocation(line: 1280, column: 34, scope: !2660, inlinedAt: !2627)
!2662 = !DILocation(line: 1280, column: 40, scope: !2660, inlinedAt: !2627, atomGroup: 17, atomRank: 2)
!2663 = !DILocation(line: 1280, column: 43, scope: !2660, inlinedAt: !2627, atomGroup: 17, atomRank: 1)
!2664 = !DILocation(line: 1280, column: 45, scope: !2660, inlinedAt: !2627)
!2665 = !DILocation(line: 1280, column: 74, scope: !2660, inlinedAt: !2627)
!2666 = !DILocation(line: 1280, column: 80, scope: !2660, inlinedAt: !2627, atomGroup: 18, atomRank: 2)
!2667 = !DILocation(line: 1280, column: 83, scope: !2660, inlinedAt: !2627, atomGroup: 18, atomRank: 1)
!2668 = !DILocation(line: 1280, column: 86, scope: !2660, inlinedAt: !2627)
!2669 = !DILocation(line: 1280, column: 86, scope: !2660, inlinedAt: !2627, atomGroup: 19, atomRank: 2)
!2670 = !DILocation(line: 1280, column: 109, scope: !2660, inlinedAt: !2627, atomGroup: 19, atomRank: 1)
!2671 = !DILocation(line: 1280, column: 130, scope: !2660, inlinedAt: !2627)
!2672 = !DILocation(line: 1280, column: 140, scope: !2660, inlinedAt: !2627)
!2673 = !DILocation(line: 1280, column: 112, scope: !2660, inlinedAt: !2627)
!2674 = !DILocation(line: 1280, column: 112, scope: !2660, inlinedAt: !2627, atomGroup: 20, atomRank: 2)
!2675 = !DILocation(line: 1280, column: 109, scope: !2660, inlinedAt: !2627, atomGroup: 20, atomRank: 1)
!2676 = !DILocation(line: 1281, column: 2, scope: !2621, inlinedAt: !2627)
!2677 = !DILocation(line: 1281, column: 26, scope: !2621, inlinedAt: !2627)
!2678 = !DILocation(line: 1282, column: 16, scope: !2621, inlinedAt: !2627)
!2679 = !DILocation(line: 1282, column: 23, scope: !2621, inlinedAt: !2627, atomGroup: 23, atomRank: 1)
!2680 = !DILocation(line: 1282, column: 5, scope: !2621, inlinedAt: !2627)
!2681 = !DILocation(line: 1282, column: 12, scope: !2621, inlinedAt: !2627, atomGroup: 22, atomRank: 1)
!2682 = !DILocation(line: 1282, column: 42, scope: !2621, inlinedAt: !2627)
!2683 = !DILocation(line: 1282, column: 51, scope: !2621, inlinedAt: !2627, atomGroup: 25, atomRank: 1)
!2684 = !DILocation(line: 1282, column: 29, scope: !2621, inlinedAt: !2627)
!2685 = !DILocation(line: 1282, column: 38, scope: !2621, inlinedAt: !2627, atomGroup: 24, atomRank: 1)
!2686 = !DILocation(line: 1283, column: 2, scope: !2621, inlinedAt: !2627)
!2687 = !DILocation(line: 1283, column: 27, scope: !2621, inlinedAt: !2627)
!2688 = !DILocation(line: 1304, column: 48, scope: !2588, atomGroup: 15, atomRank: 1)
!2689 = !DILocation(line: 1304, column: 37, scope: !2588, atomGroup: 14, atomRank: 1)
!2690 = !DILocation(line: 0, scope: !2588)
!2691 = !DILocation(line: 1305, column: 31, scope: !2594)
!2692 = !DILocation(line: 1305, column: 30, scope: !2594, atomGroup: 228, atomRank: 1)
!2693 = !DILocation(line: 1305, column: 21, scope: !2588, atomGroup: 229, atomRank: 1)
!2694 = !DILocation(line: 1305, column: 84, scope: !2593)
!2695 = !DILocation(line: 1305, column: 100, scope: !2593, atomGroup: 19, atomRank: 3)
!2696 = !DILocation(line: 1305, column: 83, scope: !2593, atomGroup: 19, atomRank: 2)
!2697 = !DILocation(line: 0, scope: !2593)
!2698 = !DILocation(line: 1305, column: 113, scope: !2699)
!2699 = distinct !DILexicalBlock(scope: !2593, file: !158, line: 1305, column: 110)
!2700 = !DILocation(line: 1305, column: 124, scope: !2699)
!2701 = !DILocation(line: 1305, column: 119, scope: !2699, atomGroup: 20, atomRank: 2)
!2702 = !DILocation(line: 1305, column: 130, scope: !2699, atomGroup: 20, atomRank: 1)
!2703 = !DILocation(line: 1305, column: 146, scope: !2699)
!2704 = !DILocation(line: 1305, column: 141, scope: !2699, atomGroup: 21, atomRank: 2)
!2705 = !DILocation(line: 1305, column: 130, scope: !2699, atomGroup: 21, atomRank: 1)
!2706 = !DILocation(line: 1305, column: 162, scope: !2699, atomGroup: 22, atomRank: 1)
!2707 = !DILocation(line: 1305, column: 153, scope: !2699)
!2708 = !DILocation(line: 1305, column: 51, scope: !2594, atomGroup: 23, atomRank: 2)
!2709 = !DILocation(line: 1305, column: 30, scope: !2594, atomGroup: 17, atomRank: 1)
!2710 = !DILocation(line: 1305, column: 21, scope: !2588, atomGroup: 18, atomRank: 1)
!2711 = distinct !{!2711, !2712, !2713}
!2712 = !DILocation(line: 1305, column: 21, scope: !2588)
!2713 = !DILocation(line: 1305, column: 166, scope: !2588)
!2714 = !DILocation(line: 1309, column: 26, scope: !2590, atomGroup: 26, atomRank: 2)
!2715 = !DILocation(line: 0, scope: !2590)
!2716 = !DILocation(line: 1310, column: 26, scope: !2590, atomGroup: 27, atomRank: 2)
!2717 = !DILocation(line: 1312, column: 24, scope: !2718, atomGroup: 28, atomRank: 2)
!2718 = distinct !DILexicalBlock(scope: !2590, file: !158, line: 1312, column: 21)
!2719 = !DILocation(line: 1312, column: 24, scope: !2718, atomGroup: 28, atomRank: 1)
!2720 = !DILocation(line: 1313, column: 32, scope: !2721, atomGroup: 29, atomRank: 1)
!2721 = distinct !DILexicalBlock(scope: !2718, file: !158, line: 1312, column: 30)
!2722 = !DILocation(line: 1314, column: 17, scope: !2721)
!2723 = !DILocation(line: 1314, column: 31, scope: !2724, atomGroup: 30, atomRank: 2)
!2724 = distinct !DILexicalBlock(scope: !2718, file: !158, line: 1314, column: 28)
!2725 = !DILocation(line: 0, scope: !2724)
!2726 = !DILocation(line: 1314, column: 31, scope: !2724, atomGroup: 30, atomRank: 1)
!2727 = !DILocation(line: 1318, column: 32, scope: !2728, atomGroup: 33, atomRank: 1)
!2728 = distinct !DILexicalBlock(scope: !2724, file: !158, line: 1316, column: 24)
!2729 = !DILocation(line: 1319, column: 21, scope: !2728)
!2730 = !DILocation(line: 1320, column: 21, scope: !2728)
!2731 = !DILocation(line: 1321, column: 21, scope: !2728)
!2732 = !DILocation(line: 1322, column: 21, scope: !2728)
!2733 = !DILocation(line: 1323, column: 21, scope: !2728)
!2734 = !DILocation(line: 1324, column: 21, scope: !2728)
!2735 = !DILocation(line: 1325, column: 21, scope: !2728)
!2736 = !DILocation(line: 1326, column: 21, scope: !2728)
!2737 = !DILocation(line: 1295, column: 50, scope: !2581, atomGroup: 34, atomRank: 2)
!2738 = !DILocation(line: 1295, column: 27, scope: !2581, atomGroup: 5, atomRank: 1)
!2739 = !DILocation(line: 1295, column: 9, scope: !2582, atomGroup: 6, atomRank: 1)
!2740 = distinct !{!2740, !2741, !2742}
!2741 = !DILocation(line: 1295, column: 9, scope: !2582)
!2742 = !DILocation(line: 1329, column: 9, scope: !2582)
!2743 = !DILocation(line: 1331, column: 1, scope: !2575, atomGroup: 38, atomRank: 1)
!2744 = !DISubprogram(name: "BtlAtk_GetPriority", scope: !158, file: !158, line: 101, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2745 = distinct !DISubprogram(name: "BtlHit_ApplyHit", scope: !158, file: !158, line: 1400, type: !1886, scopeLine: 1400, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !2746, keyInstructions: true)
!2746 = !{!2747, !2748, !2749, !2750, !2751, !2752, !2753, !2754, !2755, !2756, !2757, !2758, !2759, !2760, !2761, !2762, !2763, !2769, !2772, !2774, !2777, !2778, !2779, !2781, !2782, !2783, !2784, !2790, !2791, !2796, !2797, !2800, !2801, !2802, !2805, !2808, !2809, !2812, !2814, !2815, !2816, !2820}
!2747 = !DILocalVariable(name: "atk", arg: 1, scope: !2745, file: !158, line: 1400, type: !162)
!2748 = !DILocalVariable(name: "drain", scope: !2745, file: !158, line: 1401, type: !161)
!2749 = !DILocalVariable(name: "launch", scope: !2745, file: !158, line: 1402, type: !161)
!2750 = !DILocalVariable(name: "def", scope: !2745, file: !158, line: 1403, type: !542)
!2751 = !DILocalVariable(name: "dobj", scope: !2745, file: !158, line: 1404, type: !319)
!2752 = !DILocalVariable(name: "kind", scope: !2745, file: !158, line: 1405, type: !161)
!2753 = !DILocalVariable(name: "af", scope: !2745, file: !158, line: 1406, type: !161)
!2754 = !DILocalVariable(name: "state", scope: !2745, file: !158, line: 1407, type: !161)
!2755 = !DILocalVariable(name: "st", scope: !2745, file: !158, line: 1408, type: !128)
!2756 = !DILocalVariable(name: "yaw", scope: !2745, file: !158, line: 1409, type: !191)
!2757 = !DILocalVariable(name: "back", scope: !2745, file: !158, line: 1410, type: !161)
!2758 = !DILocalVariable(name: "react", scope: !2745, file: !158, line: 1411, type: !161)
!2759 = !DILocalVariable(name: "power", scope: !2745, file: !158, line: 1412, type: !191)
!2760 = !DILocalVariable(name: "time", scope: !2745, file: !158, line: 1413, type: !191)
!2761 = !DILocalVariable(name: "a", scope: !2745, file: !158, line: 1414, type: !191)
!2762 = !DILocalVariable(name: "b", scope: !2745, file: !158, line: 1415, type: !191)
!2763 = !DILocalVariable(name: "lvl", scope: !2764, file: !158, line: 1441, type: !161)
!2764 = distinct !DILexicalBlock(scope: !2765, file: !158, line: 1440, column: 12)
!2765 = distinct !DILexicalBlock(scope: !2766, file: !158, line: 1438, column: 16)
!2766 = distinct !DILexicalBlock(scope: !2767, file: !158, line: 1436, column: 16)
!2767 = distinct !DILexicalBlock(scope: !2768, file: !158, line: 1434, column: 16)
!2768 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1432, column: 9)
!2769 = !DILocalVariable(name: "m", scope: !2770, file: !158, line: 1520, type: !545)
!2770 = distinct !DILexicalBlock(scope: !2771, file: !158, line: 1518, column: 53)
!2771 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1518, column: 9)
!2772 = !DILocalVariable(name: "tier", scope: !2773, file: !158, line: 1529, type: !127)
!2773 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1529, column: 5)
!2774 = !DILocalVariable(name: "__r2l18", scope: !2775, file: !158, line: 1530, type: !161)
!2775 = distinct !DILexicalBlock(scope: !2776, file: !158, line: 1530, column: 29)
!2776 = distinct !DILexicalBlock(scope: !2773, file: !158, line: 1530, column: 9)
!2777 = !DILocalVariable(name: "__r2l19", scope: !2775, file: !158, line: 1530, type: !161)
!2778 = !DILocalVariable(name: "__r2l20", scope: !2775, file: !158, line: 1530, type: !161)
!2779 = !DILocalVariable(name: "__r2l21", scope: !2780, file: !158, line: 1535, type: !191)
!2780 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1535, column: 6)
!2781 = !DILocalVariable(name: "__r2l22", scope: !2780, file: !158, line: 1535, type: !161)
!2782 = !DILocalVariable(name: "__r2l23", scope: !2780, file: !158, line: 1535, type: !161)
!2783 = !DILocalVariable(name: "__r2l24", scope: !2780, file: !158, line: 1535, type: !161)
!2784 = !DILocalVariable(name: "__r2l25", scope: !2785, file: !158, line: 1557, type: !161)
!2785 = distinct !DILexicalBlock(scope: !2786, file: !158, line: 1557, column: 14)
!2786 = distinct !DILexicalBlock(scope: !2787, file: !158, line: 1556, column: 37)
!2787 = distinct !DILexicalBlock(scope: !2788, file: !158, line: 1556, column: 13)
!2788 = distinct !DILexicalBlock(scope: !2789, file: !158, line: 1537, column: 21)
!2789 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1537, column: 9)
!2790 = !DILocalVariable(name: "__r2l26", scope: !2785, file: !158, line: 1557, type: !542)
!2791 = !DILocalVariable(name: "la", scope: !2792, file: !158, line: 1607, type: !191)
!2792 = distinct !DILexicalBlock(scope: !2793, file: !158, line: 1606, column: 21)
!2793 = distinct !DILexicalBlock(scope: !2794, file: !158, line: 1606, column: 13)
!2794 = distinct !DILexicalBlock(scope: !2795, file: !158, line: 1605, column: 21)
!2795 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1605, column: 9)
!2796 = !DILocalVariable(name: "lb", scope: !2792, file: !158, line: 1608, type: !191)
!2797 = !DILocalVariable(name: "__r2l27", scope: !2798, file: !158, line: 1630, type: !191)
!2798 = distinct !DILexicalBlock(scope: !2799, file: !158, line: 1630, column: 14)
!2799 = distinct !DILexicalBlock(scope: !2793, file: !158, line: 1627, column: 16)
!2800 = !DILocalVariable(name: "__r2l28", scope: !2798, file: !158, line: 1630, type: !191)
!2801 = !DILocalVariable(name: "__r2l29", scope: !2798, file: !158, line: 1630, type: !542)
!2802 = !DILocalVariable(name: "v", scope: !2803, file: !158, line: 1652, type: !161)
!2803 = distinct !DILexicalBlock(scope: !2804, file: !158, line: 1651, column: 23)
!2804 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1651, column: 9)
!2805 = !DILocalVariable(name: "type", scope: !2806, file: !158, line: 1667, type: !161)
!2806 = distinct !DILexicalBlock(scope: !2807, file: !158, line: 1666, column: 14)
!2807 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1660, column: 20)
!2808 = !DILocalVariable(name: "dmg", scope: !2806, file: !158, line: 1668, type: !161)
!2809 = !DILocalVariable(name: "__r2l34", scope: !2810, file: !158, line: 1675, type: !127)
!2810 = distinct !DILexicalBlock(scope: !2811, file: !158, line: 1675, column: 20)
!2811 = distinct !DILexicalBlock(scope: !2806, file: !158, line: 1670, column: 23)
!2812 = !DILocalVariable(name: "__r2l30", scope: !2813, file: !158, line: 1675, type: !161)
!2813 = distinct !DILexicalBlock(scope: !2810, file: !158, line: 1675, column: 46)
!2814 = !DILocalVariable(name: "__r2l31", scope: !2813, file: !158, line: 1675, type: !161)
!2815 = !DILocalVariable(name: "__r2l35", scope: !2810, file: !158, line: 1675, type: !161)
!2816 = !DILocalVariable(name: "__r2l32", scope: !2817, file: !158, line: 1704, type: !161)
!2817 = distinct !DILexicalBlock(scope: !2818, file: !158, line: 1704, column: 10)
!2818 = distinct !DILexicalBlock(scope: !2819, file: !158, line: 1703, column: 39)
!2819 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1703, column: 9)
!2820 = !DILocalVariable(name: "__r2l33", scope: !2817, file: !158, line: 1704, type: !162)
!2821 = distinct !DIAssignID()
!2822 = !DILocalVariable(name: "p", scope: !2823, file: !158, line: 1381, type: !176)
!2823 = distinct !DILexicalBlock(scope: !2824, file: !158, line: 1381, column: 5)
!2824 = distinct !DISubprogram(name: "port_blood_arm", scope: !158, file: !158, line: 1343, type: !2825, scopeLine: 1343, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !2827, keyInstructions: true)
!2825 = !DISubroutineType(types: !2826)
!2826 = !{null, !162, !161, !161}
!2827 = !{!2828, !2829, !2830, !2831, !2832, !2833, !2834, !2835, !2836, !2837, !2822, !2838, !2839, !2840, !2841, !2842, !2844, !2845}
!2828 = !DILocalVariable(name: "atk", arg: 1, scope: !2824, file: !158, line: 1343, type: !162)
!2829 = !DILocalVariable(name: "react", arg: 2, scope: !2824, file: !158, line: 1343, type: !161)
!2830 = !DILocalVariable(name: "kind", arg: 3, scope: !2824, file: !158, line: 1343, type: !161)
!2831 = !DILocalVariable(name: "fx", scope: !2824, file: !158, line: 1344, type: !161)
!2832 = !DILocalVariable(name: "dmg", scope: !2824, file: !158, line: 1344, type: !161)
!2833 = !DILocalVariable(name: "id", scope: !2824, file: !158, line: 1344, type: !161)
!2834 = !DILocalVariable(name: "scale", scope: !2824, file: !158, line: 1345, type: !130)
!2835 = !DILocalVariable(name: "spit", scope: !2824, file: !158, line: 1346, type: !127)
!2836 = !DILocalVariable(name: "dm", scope: !2824, file: !158, line: 1347, type: !545)
!2837 = !DILocalVariable(name: "def", scope: !2823, file: !158, line: 1381, type: !542)
!2838 = !DILocalVariable(name: "from", scope: !2823, file: !158, line: 1381, type: !176)
!2839 = !DILocalVariable(name: "d", scope: !2823, file: !158, line: 1381, type: !176)
!2840 = !DILocalVariable(name: "len", scope: !2823, file: !158, line: 1385, type: !130)
!2841 = !DILocalVariable(name: "h", scope: !2823, file: !158, line: 1385, type: !130)
!2842 = !DILocalVariable(name: "br", scope: !2843, file: !158, line: 1392, type: !127)
!2843 = distinct !DILexicalBlock(scope: !2823, file: !158, line: 1390, column: 6)
!2844 = !DILocalVariable(name: "bg", scope: !2843, file: !158, line: 1392, type: !127)
!2845 = !DILocalVariable(name: "bb", scope: !2843, file: !158, line: 1392, type: !127)
!2846 = !DILocation(line: 0, scope: !2823, inlinedAt: !2847)
!2847 = distinct !DILocation(line: 1580, column: 5, scope: !2745)
!2848 = distinct !DIAssignID()
!2849 = distinct !DIAssignID()
!2850 = distinct !DIAssignID()
!2851 = !DILocation(line: 0, scope: !2843, inlinedAt: !2847)
!2852 = distinct !DIAssignID()
!2853 = distinct !DIAssignID()
!2854 = !DILocation(line: 0, scope: !2745)
!2855 = !DILocation(line: 1417, column: 21, scope: !2856)
!2856 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1417, column: 9)
!2857 = !DILocation(line: 1417, column: 28, scope: !2856, atomGroup: 3, atomRank: 2)
!2858 = !DILocation(line: 1417, column: 28, scope: !2856, atomGroup: 3, atomRank: 1)
!2859 = !DILocation(line: 1420, column: 11, scope: !2745, atomGroup: 5, atomRank: 3)
!2860 = !DILocation(line: 1420, column: 11, scope: !2745, atomGroup: 5, atomRank: 2)
!2861 = !DILocation(line: 1421, column: 12, scope: !2745, atomGroup: 6, atomRank: 3)
!2862 = !DILocation(line: 1421, column: 12, scope: !2745, atomGroup: 6, atomRank: 2)
!2863 = !DILocation(line: 1422, column: 12, scope: !2745, atomGroup: 7, atomRank: 2)
!2864 = !DILocation(line: 1423, column: 10, scope: !2745, atomGroup: 8, atomRank: 2)
!2865 = !DILocation(line: 1424, column: 13, scope: !2745, atomGroup: 9, atomRank: 2)
!2866 = !DILocation(line: 1425, column: 10, scope: !2745, atomGroup: 10, atomRank: 2)
!2867 = !DILocation(line: 1426, column: 12, scope: !2868)
!2868 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1426, column: 9)
!2869 = !DILocation(line: 1426, column: 12, scope: !2868, atomGroup: 11, atomRank: 2)
!2870 = !DILocation(line: 1426, column: 12, scope: !2868, atomGroup: 11, atomRank: 1)
!2871 = !DILocation(line: 1427, column: 15, scope: !2872, atomGroup: 12, atomRank: 2)
!2872 = distinct !DILexicalBlock(scope: !2868, file: !158, line: 1426, column: 26)
!2873 = !DILocation(line: 1428, column: 5, scope: !2872)
!2874 = !DILocation(line: 1429, column: 15, scope: !2875)
!2875 = distinct !DILexicalBlock(scope: !2868, file: !158, line: 1428, column: 12)
!2876 = !DILocation(line: 1429, column: 36, scope: !2875)
!2877 = !DILocation(line: 1429, column: 36, scope: !2875, atomGroup: 13, atomRank: 2)
!2878 = !DILocation(line: 0, scope: !2868)
!2879 = !DILocation(line: 0, scope: !157, inlinedAt: !2880)
!2880 = distinct !DILocation(line: 1431, column: 12, scope: !2745)
!2881 = !DILocation(line: 154, column: 35, scope: !157, inlinedAt: !2880, atomGroup: 1, atomRank: 3)
!2882 = !DILocation(line: 154, column: 35, scope: !157, inlinedAt: !2880, atomGroup: 1, atomRank: 2)
!2883 = !DILocation(line: 155, column: 41, scope: !157, inlinedAt: !2880)
!2884 = !DILocation(line: 155, column: 45, scope: !157, inlinedAt: !2880)
!2885 = !DILocation(line: 155, column: 66, scope: !157, inlinedAt: !2880)
!2886 = !DILocation(line: 155, column: 43, scope: !157, inlinedAt: !2880)
!2887 = !DILocation(line: 155, column: 15, scope: !157, inlinedAt: !2880, atomGroup: 2, atomRank: 2)
!2888 = !DILocation(line: 157, column: 35, scope: !157, inlinedAt: !2880)
!2889 = !DILocation(line: 157, column: 56, scope: !157, inlinedAt: !2880)
!2890 = !DILocation(line: 157, column: 33, scope: !157, inlinedAt: !2880)
!2891 = !DILocation(line: 157, column: 11, scope: !157, inlinedAt: !2880, atomGroup: 3, atomRank: 2)
!2892 = !DILocation(line: 158, column: 9, scope: !295, inlinedAt: !2880)
!2893 = !DILocation(line: 158, column: 30, scope: !295, inlinedAt: !2880, atomGroup: 4, atomRank: 2)
!2894 = !DILocation(line: 1432, column: 12, scope: !2768)
!2895 = !DILocation(line: 1432, column: 12, scope: !2768, atomGroup: 15, atomRank: 2)
!2896 = !DILocation(line: 1432, column: 12, scope: !2768, atomGroup: 15, atomRank: 1)
!2897 = !DILocation(line: 1433, column: 17, scope: !2898, atomGroup: 16, atomRank: 2)
!2898 = distinct !DILexicalBlock(scope: !2768, file: !158, line: 1432, column: 22)
!2899 = !DILocation(line: 1434, column: 5, scope: !2898)
!2900 = !DILocation(line: 1434, column: 19, scope: !2767)
!2901 = !DILocation(line: 1434, column: 19, scope: !2767, atomGroup: 17, atomRank: 2)
!2902 = !DILocation(line: 1434, column: 19, scope: !2767, atomGroup: 17, atomRank: 1)
!2903 = !DILocation(line: 1435, column: 17, scope: !2904, atomGroup: 18, atomRank: 2)
!2904 = distinct !DILexicalBlock(scope: !2767, file: !158, line: 1434, column: 29)
!2905 = !DILocation(line: 1436, column: 5, scope: !2904)
!2906 = !DILocation(line: 1436, column: 20, scope: !2766)
!2907 = !DILocation(line: 1436, column: 20, scope: !2766, atomGroup: 19, atomRank: 2)
!2908 = !DILocation(line: 1436, column: 30, scope: !2766, atomGroup: 19, atomRank: 1)
!2909 = !DILocation(line: 1436, column: 33, scope: !2766)
!2910 = !DILocation(line: 1436, column: 56, scope: !2766, atomGroup: 20, atomRank: 2)
!2911 = !DILocation(line: 1436, column: 30, scope: !2766, atomGroup: 20, atomRank: 1)
!2912 = !DILocation(line: 1437, column: 17, scope: !2913, atomGroup: 21, atomRank: 2)
!2913 = distinct !DILexicalBlock(scope: !2766, file: !158, line: 1436, column: 65)
!2914 = !DILocation(line: 1438, column: 5, scope: !2913)
!2915 = !DILocation(line: 1438, column: 36, scope: !2765, atomGroup: 22, atomRank: 2)
!2916 = !DILocation(line: 1438, column: 40, scope: !2765, atomGroup: 22, atomRank: 1)
!2917 = !DILocation(line: 1439, column: 17, scope: !2918, atomGroup: 24, atomRank: 2)
!2918 = distinct !DILexicalBlock(scope: !2765, file: !158, line: 1438, column: 57)
!2919 = !DILocation(line: 1440, column: 5, scope: !2918)
!2920 = !DILocation(line: 0, scope: !2764)
!2921 = !DILocation(line: 1443, column: 13, scope: !2922)
!2922 = distinct !DILexicalBlock(scope: !2764, file: !158, line: 1443, column: 13)
!2923 = !DILocation(line: 1443, column: 36, scope: !2922, atomGroup: 26, atomRank: 1)
!2924 = !DILocation(line: 1446, column: 13, scope: !2925)
!2925 = distinct !DILexicalBlock(scope: !2764, file: !158, line: 1446, column: 13)
!2926 = !DILocation(line: 1446, column: 36, scope: !2925, atomGroup: 28, atomRank: 1)
!2927 = !DILocation(line: 1449, column: 13, scope: !2928)
!2928 = distinct !DILexicalBlock(scope: !2764, file: !158, line: 1449, column: 13)
!2929 = !DILocation(line: 1449, column: 36, scope: !2928, atomGroup: 30, atomRank: 1)
!2930 = !DILocation(line: 1452, column: 13, scope: !2931)
!2931 = distinct !DILexicalBlock(scope: !2764, file: !158, line: 1452, column: 13)
!2932 = !DILocation(line: 1452, column: 36, scope: !2931, atomGroup: 32, atomRank: 1)
!2933 = !DILocation(line: 1455, column: 13, scope: !2934)
!2934 = distinct !DILexicalBlock(scope: !2764, file: !158, line: 1455, column: 13)
!2935 = !DILocation(line: 1455, column: 13, scope: !2934, atomGroup: 34, atomRank: 2)
!2936 = !DILocation(line: 1455, column: 13, scope: !2934, atomGroup: 34, atomRank: 1)
!2937 = !DILocation(line: 1458, column: 18, scope: !2938)
!2938 = distinct !DILexicalBlock(scope: !2764, file: !158, line: 1458, column: 13)
!2939 = !DILocation(line: 1458, column: 25, scope: !2938, atomGroup: 36, atomRank: 2)
!2940 = !DILocation(line: 1458, column: 25, scope: !2938, atomGroup: 36, atomRank: 1)
!2941 = !DILocation(line: 1461, column: 13, scope: !2942)
!2942 = distinct !DILexicalBlock(scope: !2764, file: !158, line: 1461, column: 13)
!2943 = !DILocation(line: 1461, column: 13, scope: !2942, atomGroup: 38, atomRank: 2)
!2944 = !DILocation(line: 1461, column: 13, scope: !2942, atomGroup: 38, atomRank: 1)
!2945 = !DILocation(line: 1464, column: 13, scope: !2946)
!2946 = distinct !DILexicalBlock(scope: !2764, file: !158, line: 1464, column: 13)
!2947 = !DILocation(line: 1464, column: 13, scope: !2946, atomGroup: 40, atomRank: 2)
!2948 = !DILocation(line: 1464, column: 13, scope: !2946, atomGroup: 40, atomRank: 1)
!2949 = !DILocation(line: 1467, column: 13, scope: !2950)
!2950 = distinct !DILexicalBlock(scope: !2764, file: !158, line: 1467, column: 13)
!2951 = !DILocation(line: 1467, column: 13, scope: !2950, atomGroup: 42, atomRank: 2)
!2952 = !DILocation(line: 1467, column: 13, scope: !2950, atomGroup: 42, atomRank: 1)
!2953 = !DILocation(line: 1468, column: 16, scope: !2954, atomGroup: 43, atomRank: 2)
!2954 = distinct !DILexicalBlock(scope: !2950, file: !158, line: 1467, column: 46)
!2955 = !DILocation(line: 1469, column: 9, scope: !2954)
!2956 = !DILocation(line: 1469, column: 20, scope: !2957)
!2957 = distinct !DILexicalBlock(scope: !2950, file: !158, line: 1469, column: 20)
!2958 = !DILocation(line: 1469, column: 20, scope: !2957, atomGroup: 44, atomRank: 2)
!2959 = !DILocation(line: 1469, column: 20, scope: !2957, atomGroup: 44, atomRank: 1)
!2960 = !DILocation(line: 1470, column: 17, scope: !2961)
!2961 = distinct !DILexicalBlock(scope: !2962, file: !158, line: 1470, column: 17)
!2962 = distinct !DILexicalBlock(scope: !2957, file: !158, line: 1469, column: 53)
!2963 = !DILocation(line: 1470, column: 17, scope: !2961, atomGroup: 45, atomRank: 2)
!2964 = !DILocation(line: 1470, column: 17, scope: !2961, atomGroup: 45, atomRank: 1)
!2965 = !DILocation(line: 1474, column: 16, scope: !2764)
!2966 = !DILocation(line: 1475, column: 17, scope: !2967, atomGroup: 48, atomRank: 2)
!2967 = distinct !DILexicalBlock(scope: !2764, file: !158, line: 1475, column: 13)
!2968 = !DILocation(line: 1475, column: 21, scope: !2967, atomGroup: 48, atomRank: 1)
!2969 = !DILocation(line: 1477, column: 17, scope: !2970)
!2970 = distinct !DILexicalBlock(scope: !2971, file: !158, line: 1477, column: 17)
!2971 = distinct !DILexicalBlock(scope: !2967, file: !158, line: 1475, column: 34)
!2972 = !DILocation(line: 1477, column: 40, scope: !2970, atomGroup: 51, atomRank: 1)
!2973 = !DILocation(line: 1501, column: 5, scope: !2745, atomGroup: 67, atomRank: 1)
!2974 = !DILocation(line: 1480, column: 23, scope: !2975)
!2975 = distinct !DILexicalBlock(scope: !2967, file: !158, line: 1480, column: 20)
!2976 = !DILocation(line: 1480, column: 23, scope: !2975, atomGroup: 53, atomRank: 2)
!2977 = !DILocation(line: 1480, column: 23, scope: !2975, atomGroup: 53, atomRank: 1)
!2978 = !DILocation(line: 1481, column: 21, scope: !2979, atomGroup: 54, atomRank: 2)
!2979 = distinct !DILexicalBlock(scope: !2975, file: !158, line: 1480, column: 32)
!2980 = !DILocation(line: 1482, column: 9, scope: !2979)
!2981 = !DILocation(line: 1482, column: 23, scope: !2982)
!2982 = distinct !DILexicalBlock(scope: !2975, file: !158, line: 1482, column: 20)
!2983 = !DILocation(line: 1482, column: 23, scope: !2982, atomGroup: 55, atomRank: 2)
!2984 = !DILocation(line: 1482, column: 23, scope: !2982, atomGroup: 55, atomRank: 1)
!2985 = !DILocation(line: 1483, column: 22, scope: !2986, atomGroup: 56, atomRank: 1)
!2986 = distinct !DILexicalBlock(scope: !2987, file: !158, line: 1483, column: 17)
!2987 = distinct !DILexicalBlock(scope: !2982, file: !158, line: 1482, column: 32)
!2988 = !DILocation(line: 1483, column: 26, scope: !2986)
!2989 = !DILocation(line: 1483, column: 26, scope: !2986, atomGroup: 57, atomRank: 2)
!2990 = !DILocation(line: 1483, column: 63, scope: !2986, atomGroup: 57, atomRank: 1)
!2991 = !DILocation(line: 1483, column: 72, scope: !2986)
!2992 = !DILocation(line: 1483, column: 88, scope: !2986)
!2993 = !DILocation(line: 1483, column: 78, scope: !2986, atomGroup: 58, atomRank: 2)
!2994 = !DILocation(line: 1483, column: 22, scope: !2986, atomGroup: 58, atomRank: 1)
!2995 = !DILocation(line: 1484, column: 25, scope: !2996, atomGroup: 59, atomRank: 2)
!2996 = distinct !DILexicalBlock(scope: !2986, file: !158, line: 1483, column: 97)
!2997 = !DILocation(line: 1485, column: 13, scope: !2996)
!2998 = !DILocation(line: 1486, column: 25, scope: !2999, atomGroup: 60, atomRank: 2)
!2999 = distinct !DILexicalBlock(scope: !2986, file: !158, line: 1485, column: 20)
!3000 = !DILocation(line: 1489, column: 21, scope: !3001, atomGroup: 61, atomRank: 2)
!3001 = distinct !DILexicalBlock(scope: !2982, file: !158, line: 1488, column: 16)
!3002 = !DILocation(line: 0, scope: !2768)
!3003 = !DILocation(line: 1492, column: 15, scope: !3004, atomGroup: 62, atomRank: 1)
!3004 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1492, column: 9)
!3005 = !DILocation(line: 1493, column: 9, scope: !3006)
!3006 = distinct !DILexicalBlock(scope: !3004, file: !158, line: 1492, column: 21)
!3007 = !DILocation(line: 1494, column: 9, scope: !3006, atomGroup: 63, atomRank: 1)
!3008 = !DILocation(line: 1497, column: 13, scope: !3009)
!3009 = distinct !DILexicalBlock(scope: !3010, file: !158, line: 1497, column: 13)
!3010 = distinct !DILexicalBlock(scope: !3011, file: !158, line: 1496, column: 24)
!3011 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1496, column: 9)
!3012 = !DILocation(line: 1497, column: 36, scope: !3009)
!3013 = !DILocation(line: 1497, column: 36, scope: !3009, atomGroup: 65, atomRank: 2)
!3014 = !DILocation(line: 1497, column: 36, scope: !3009, atomGroup: 65, atomRank: 1)
!3015 = !DILocation(line: 1510, column: 18, scope: !3016)
!3016 = distinct !DILexicalBlock(scope: !3017, file: !158, line: 1510, column: 13)
!3017 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1501, column: 20)
!3018 = !DILocation(line: 1510, column: 25, scope: !3016, atomGroup: 70, atomRank: 2)
!3019 = !DILocation(line: 1510, column: 25, scope: !3016, atomGroup: 70, atomRank: 1)
!3020 = !DILocation(line: 1518, column: 15, scope: !2771, atomGroup: 73, atomRank: 2)
!3021 = !DILocation(line: 1518, column: 20, scope: !2771, atomGroup: 73, atomRank: 1)
!3022 = !DILocation(line: 1520, column: 40, scope: !2770, atomGroup: 76, atomRank: 3)
!3023 = !DILocation(line: 1520, column: 40, scope: !2770, atomGroup: 76, atomRank: 2)
!3024 = !DILocation(line: 0, scope: !2770)
!3025 = !DILocation(line: 1522, column: 39, scope: !3026)
!3026 = distinct !DILexicalBlock(scope: !2770, file: !158, line: 1522, column: 13)
!3027 = !DILocation(line: 1522, column: 52, scope: !3026)
!3028 = !DILocation(line: 1522, column: 73, scope: !3026, atomGroup: 77, atomRank: 2)
!3029 = !DILocation(line: 1522, column: 73, scope: !3026, atomGroup: 77, atomRank: 1)
!3030 = !DILocation(line: 1522, column: 80, scope: !3026)
!3031 = !DILocation(line: 1522, column: 73, scope: !3026)
!3032 = !DILocation(line: 1522, column: 13, scope: !3026)
!3033 = !DILocation(line: 1522, column: 13, scope: !3026, atomGroup: 78, atomRank: 2)
!3034 = !DILocation(line: 1522, column: 13, scope: !3026, atomGroup: 78, atomRank: 1)
!3035 = !DILocation(line: 1526, column: 5, scope: !2770)
!3036 = !DILocation(line: 1529, column: 40, scope: !2773)
!3037 = !DILocation(line: 1529, column: 52, scope: !2773)
!3038 = !DILocation(line: 1529, column: 15, scope: !2773, atomGroup: 81, atomRank: 2)
!3039 = !DILocation(line: 0, scope: !2773)
!3040 = !DILocation(line: 1530, column: 13, scope: !2776, atomGroup: 82, atomRank: 2)
!3041 = !DILocation(line: 1530, column: 16, scope: !2776, atomGroup: 82, atomRank: 1)
!3042 = !DILocation(line: 1530, column: 23, scope: !2776, atomGroup: 83, atomRank: 2)
!3043 = !DILocation(line: 1530, column: 26, scope: !2776, atomGroup: 83, atomRank: 1)
!3044 = !DILocation(line: 0, scope: !2775)
!3045 = !DILocation(line: 1530, column: 85, scope: !2775, atomGroup: 85, atomRank: 2)
!3046 = !DILocalVariable(name: "kind", arg: 1, scope: !3047, file: !638, line: 4, type: !127)
!3047 = distinct !DISubprogram(name: "PA_Physical", scope: !638, file: !638, line: 4, type: !2323, scopeLine: 4, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !3048, keyInstructions: true)
!3048 = !{!3046, !3049, !3050}
!3049 = !DILocalVariable(name: "action", arg: 2, scope: !3047, file: !638, line: 4, type: !127)
!3050 = !DILocalVariable(name: "reaction", arg: 3, scope: !3047, file: !638, line: 4, type: !127)
!3051 = !DILocation(line: 0, scope: !3047, inlinedAt: !3052)
!3052 = distinct !DILocation(line: 1530, column: 140, scope: !2775)
!3053 = !DILocation(line: 5, column: 11, scope: !3054, inlinedAt: !3052, atomGroup: 1, atomRank: 1)
!3054 = distinct !DILexicalBlock(scope: !3047, file: !638, line: 5, column: 5)
!3055 = !DILocation(line: 7, column: 15, scope: !3056, inlinedAt: !3052, atomGroup: 5, atomRank: 1)
!3056 = distinct !DILexicalBlock(scope: !3047, file: !638, line: 7, column: 5)
!3057 = !DILocation(line: 8, column: 16, scope: !3058, inlinedAt: !3052, atomGroup: 10, atomRank: 1)
!3058 = distinct !DILexicalBlock(scope: !3047, file: !638, line: 8, column: 5)
!3059 = !DILocation(line: 9, column: 13, scope: !3047, inlinedAt: !3052, atomGroup: 19, atomRank: 2)
!3060 = !DILocation(line: 9, column: 19, scope: !3047, inlinedAt: !3052, atomGroup: 19, atomRank: 1)
!3061 = !DILocation(line: 1530, column: 28, scope: !2776, atomGroup: 87, atomRank: 2)
!3062 = !DILocation(line: 1530, column: 16, scope: !2776, atomGroup: 87, atomRank: 1)
!3063 = !DILocation(line: 1530, column: 221, scope: !3064)
!3064 = distinct !DILexicalBlock(scope: !2776, file: !158, line: 1530, column: 184)
!3065 = !DILocation(line: 1530, column: 225, scope: !3064, atomGroup: 91, atomRank: 1)
!3066 = !DILocation(line: 1530, column: 231, scope: !3064)
!3067 = !DILocation(line: 1533, column: 10, scope: !2745)
!3068 = !DILocation(line: 1533, column: 25, scope: !2745, atomGroup: 92, atomRank: 1)
!3069 = !DILocation(line: 1535, column: 31, scope: !2780, atomGroup: 93, atomRank: 2)
!3070 = !DILocation(line: 0, scope: !2780)
!3071 = !DILocation(line: 1535, column: 117, scope: !2780, atomGroup: 95, atomRank: 2)
!3072 = !DILocation(line: 1535, column: 154, scope: !2780, atomGroup: 96, atomRank: 2)
!3073 = !DILocation(line: 1535, column: 163, scope: !2780)
!3074 = !DILocation(line: 1537, column: 15, scope: !2789, atomGroup: 97, atomRank: 2)
!3075 = !DILocation(line: 1537, column: 15, scope: !2789, atomGroup: 97, atomRank: 1)
!3076 = !DILocation(line: 1538, column: 27, scope: !2788, atomGroup: 98, atomRank: 2)
!3077 = !DILocation(line: 1538, column: 20, scope: !2788)
!3078 = !DILocation(line: 1538, column: 25, scope: !2788, atomGroup: 98, atomRank: 1)
!3079 = !DILocation(line: 1539, column: 13, scope: !3080)
!3080 = distinct !DILexicalBlock(scope: !2788, file: !158, line: 1539, column: 13)
!3081 = !DILocation(line: 1539, column: 13, scope: !3080, atomGroup: 99, atomRank: 2)
!3082 = !DILocation(line: 1539, column: 13, scope: !3080, atomGroup: 99, atomRank: 1)
!3083 = !DILocation(line: 1540, column: 29, scope: !3084, atomGroup: 100, atomRank: 1)
!3084 = distinct !DILexicalBlock(scope: !3080, file: !158, line: 1539, column: 43)
!3085 = !DILocation(line: 1541, column: 9, scope: !3084)
!3086 = !DILocation(line: 1542, column: 33, scope: !2788)
!3087 = !DILocation(line: 1542, column: 40, scope: !2788, atomGroup: 101, atomRank: 2)
!3088 = !DILocation(line: 1542, column: 20, scope: !2788)
!3089 = !DILocation(line: 1542, column: 27, scope: !2788, atomGroup: 101, atomRank: 1)
!3090 = !DILocation(line: 1543, column: 19, scope: !3091, atomGroup: 102, atomRank: 2)
!3091 = distinct !DILexicalBlock(scope: !2788, file: !158, line: 1543, column: 13)
!3092 = !DILocation(line: 1543, column: 19, scope: !3091, atomGroup: 102, atomRank: 1)
!3093 = !DILocation(line: 1545, column: 23, scope: !3094)
!3094 = distinct !DILexicalBlock(scope: !3091, file: !158, line: 1545, column: 20)
!3095 = !DILocation(line: 1545, column: 23, scope: !3094, atomGroup: 104, atomRank: 2)
!3096 = !DILocation(line: 0, scope: !3094)
!3097 = !DILocation(line: 1545, column: 23, scope: !3094, atomGroup: 104, atomRank: 1)
!3098 = !DILocation(line: 1548, column: 46, scope: !3099)
!3099 = distinct !DILexicalBlock(scope: !3094, file: !158, line: 1547, column: 16)
!3100 = !DILocation(line: 1548, column: 44, scope: !3099, atomGroup: 106, atomRank: 2)
!3101 = !DILocation(line: 0, scope: !3091)
!3102 = !DILocation(line: 1550, column: 16, scope: !3103)
!3103 = distinct !DILexicalBlock(scope: !2788, file: !158, line: 1550, column: 13)
!3104 = !DILocation(line: 1550, column: 16, scope: !3103, atomGroup: 107, atomRank: 2)
!3105 = !DILocation(line: 1550, column: 16, scope: !3103, atomGroup: 107, atomRank: 1)
!3106 = !DILocation(line: 1551, column: 13, scope: !3107)
!3107 = distinct !DILexicalBlock(scope: !3103, file: !158, line: 1550, column: 24)
!3108 = !DILocation(line: 1552, column: 9, scope: !3107)
!3109 = !DILocation(line: 1553, column: 16, scope: !3110)
!3110 = distinct !DILexicalBlock(scope: !2788, file: !158, line: 1553, column: 13)
!3111 = !DILocation(line: 1553, column: 16, scope: !3110, atomGroup: 108, atomRank: 2)
!3112 = !DILocation(line: 1553, column: 16, scope: !3110, atomGroup: 108, atomRank: 1)
!3113 = !DILocation(line: 1554, column: 13, scope: !3114)
!3114 = distinct !DILexicalBlock(scope: !3110, file: !158, line: 1553, column: 28)
!3115 = !DILocation(line: 1555, column: 9, scope: !3114)
!3116 = !DILocation(line: 1556, column: 24, scope: !2787)
!3117 = !DILocation(line: 1556, column: 31, scope: !2787, atomGroup: 109, atomRank: 2)
!3118 = !DILocation(line: 1556, column: 31, scope: !2787, atomGroup: 109, atomRank: 1)
!3119 = !DILocation(line: 1557, column: 70, scope: !2785)
!3120 = !DILocation(line: 0, scope: !305, inlinedAt: !3121)
!3121 = distinct !DILocation(line: 1557, column: 39, scope: !2785)
!3122 = !DILocation(line: 166, column: 5, scope: !305, inlinedAt: !3121, atomGroup: 1, atomRank: 1)
!3123 = !DILocation(line: 0, scope: !2785)
!3124 = !DILocation(line: 1557, column: 111, scope: !2785)
!3125 = !DILocation(line: 1558, column: 9, scope: !2786)
!3126 = !DILocation(line: 1560, column: 20, scope: !3127)
!3127 = distinct !DILexicalBlock(scope: !2789, file: !158, line: 1559, column: 12)
!3128 = !DILocation(line: 1560, column: 26, scope: !3127, atomGroup: 112, atomRank: 1)
!3129 = !DILocation(line: 1561, column: 13, scope: !3130, atomGroup: 113, atomRank: 2)
!3130 = distinct !DILexicalBlock(scope: !3127, file: !158, line: 1561, column: 13)
!3131 = !DILocation(line: 1561, column: 13, scope: !3130, atomGroup: 113, atomRank: 1)
!3132 = !DILocation(line: 1562, column: 13, scope: !3133)
!3133 = distinct !DILexicalBlock(scope: !3130, file: !158, line: 1561, column: 20)
!3134 = !DILocation(line: 1563, column: 9, scope: !3133)
!3135 = !DILocation(line: 1565, column: 9, scope: !3136)
!3136 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1565, column: 9)
!3137 = !DILocation(line: 1565, column: 9, scope: !3136, atomGroup: 114, atomRank: 2)
!3138 = !DILocation(line: 1565, column: 9, scope: !3136, atomGroup: 114, atomRank: 1)
!3139 = !DILocation(line: 1566, column: 9, scope: !3140)
!3140 = distinct !DILexicalBlock(scope: !3136, file: !158, line: 1565, column: 35)
!3141 = !DILocation(line: 1567, column: 5, scope: !3140)
!3142 = !DILocation(line: 1568, column: 13, scope: !2745, atomGroup: 115, atomRank: 2)
!3143 = !DILocation(line: 1569, column: 12, scope: !2745, atomGroup: 116, atomRank: 2)
!3144 = !DILocation(line: 1570, column: 12, scope: !3145)
!3145 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1570, column: 9)
!3146 = !DILocation(line: 1570, column: 12, scope: !3145, atomGroup: 117, atomRank: 2)
!3147 = !DILocation(line: 1570, column: 12, scope: !3145, atomGroup: 117, atomRank: 1)
!3148 = !DILocation(line: 1571, column: 9, scope: !3149)
!3149 = distinct !DILexicalBlock(scope: !3145, file: !158, line: 1570, column: 21)
!3150 = !DILocation(line: 1572, column: 5, scope: !3149)
!3151 = !DILocation(line: 1573, column: 5, scope: !2745)
!3152 = !DILocation(line: 1574, column: 32, scope: !2745)
!3153 = !DILocation(line: 1574, column: 54, scope: !2745)
!3154 = !DILocation(line: 1574, column: 5, scope: !2745)
!3155 = !DILocation(line: 1575, column: 5, scope: !2745)
!3156 = !DILocation(line: 1576, column: 14, scope: !3157)
!3157 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1576, column: 9)
!3158 = !DILocation(line: 1576, column: 14, scope: !3157, atomGroup: 118, atomRank: 2)
!3159 = !DILocation(line: 1576, column: 9, scope: !3157, atomGroup: 118, atomRank: 1)
!3160 = !DILocation(line: 1577, column: 9, scope: !3161)
!3161 = distinct !DILexicalBlock(scope: !3157, file: !158, line: 1576, column: 26)
!3162 = !DILocation(line: 1578, column: 5, scope: !3161)
!3163 = !DILocation(line: 0, scope: !2824, inlinedAt: !2847)
!3164 = !DILocation(line: 1349, column: 15, scope: !3165, inlinedAt: !2847, atomGroup: 1, atomRank: 2)
!3165 = distinct !DILexicalBlock(scope: !2824, file: !158, line: 1349, column: 9)
!3166 = !DILocation(line: 1349, column: 20, scope: !3165, inlinedAt: !2847, atomGroup: 1, atomRank: 1)
!3167 = !DILocation(line: 1352, column: 10, scope: !2824, inlinedAt: !2847, atomGroup: 5, atomRank: 2)
!3168 = !DILocation(line: 1353, column: 16, scope: !3169, inlinedAt: !2847, atomGroup: 6, atomRank: 1)
!3169 = distinct !DILexicalBlock(scope: !2824, file: !158, line: 1353, column: 9)
!3170 = !DILocation(line: 1356, column: 10, scope: !2824, inlinedAt: !2847, atomGroup: 9, atomRank: 2)
!3171 = !DILocalVariable(name: "id", arg: 1, scope: !3172, file: !158, line: 1324, type: !161)
!3172 = distinct !DISubprogram(name: "port_blood_powerful", scope: !158, file: !158, line: 1324, type: !3173, scopeLine: 1324, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !3175, keyInstructions: true)
!3173 = !DISubroutineType(types: !3174)
!3174 = !{!127, !161, !161}
!3175 = !{!3171, !3176}
!3176 = !DILocalVariable(name: "react", arg: 2, scope: !3172, file: !158, line: 1324, type: !161)
!3177 = !DILocation(line: 0, scope: !3172, inlinedAt: !3178)
!3178 = distinct !DILocation(line: 1357, column: 10, scope: !3179, inlinedAt: !2847)
!3179 = distinct !DILexicalBlock(scope: !2824, file: !158, line: 1357, column: 9)
!3180 = !DILocation(line: 1325, column: 20, scope: !3181, inlinedAt: !3178, atomGroup: 1, atomRank: 1)
!3181 = distinct !DILexicalBlock(scope: !3172, file: !158, line: 1325, column: 9)
!3182 = !DILocation(line: 1357, column: 10, scope: !3179, inlinedAt: !2847, atomGroup: 10, atomRank: 2)
!3183 = !DILocation(line: 1357, column: 9, scope: !3179, inlinedAt: !2847, atomGroup: 10, atomRank: 1)
!3184 = !DILocation(line: 1362, column: 34, scope: !3185, inlinedAt: !2847)
!3185 = distinct !DILexicalBlock(scope: !2824, file: !158, line: 1362, column: 9)
!3186 = !DILocation(line: 1362, column: 54, scope: !3185, inlinedAt: !2847)
!3187 = !DILocation(line: 1362, column: 9, scope: !3185, inlinedAt: !2847)
!3188 = !DILocation(line: 1362, column: 62, scope: !3185, inlinedAt: !2847, atomGroup: 12, atomRank: 2)
!3189 = !DILocation(line: 1362, column: 62, scope: !3185, inlinedAt: !2847, atomGroup: 12, atomRank: 1)
!3190 = !DILocation(line: 1366, column: 54, scope: !2824, inlinedAt: !2847)
!3191 = !DILocation(line: 1366, column: 30, scope: !2824, inlinedAt: !2847)
!3192 = !DILocation(line: 1366, column: 10, scope: !2824, inlinedAt: !2847, atomGroup: 14, atomRank: 3)
!3193 = !DILocation(line: 1366, column: 10, scope: !2824, inlinedAt: !2847, atomGroup: 14, atomRank: 2)
!3194 = !DILocation(line: 1367, column: 12, scope: !3195, inlinedAt: !2847, atomGroup: 15, atomRank: 2)
!3195 = distinct !DILexicalBlock(scope: !2824, file: !158, line: 1367, column: 9)
!3196 = !DILocation(line: 1367, column: 17, scope: !3195, inlinedAt: !2847, atomGroup: 15, atomRank: 1)
!3197 = !DILocation(line: 1367, column: 35, scope: !3195, inlinedAt: !2847)
!3198 = !DILocalVariable(name: "chara", arg: 1, scope: !3199, file: !2, line: 57, type: !127)
!3199 = distinct !DISubprogram(name: "Blood_None", scope: !2, file: !2, line: 57, type: !950, scopeLine: 57, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !3200, keyInstructions: true)
!3200 = !{!3198, !3201}
!3201 = !DILocalVariable(name: "n", scope: !3199, file: !2, line: 58, type: !3202)
!3202 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3203, size: 64)
!3203 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!3204 = !DILocation(line: 0, scope: !3199, inlinedAt: !3205)
!3205 = distinct !DILocation(line: 1367, column: 20, scope: !3195, inlinedAt: !2847)
!3206 = !DILocation(line: 58, column: 21, scope: !3199, inlinedAt: !3205, atomGroup: 1, atomRank: 2)
!3207 = !DILocation(line: 59, column: 11, scope: !3208, inlinedAt: !3205, atomGroup: 2, atomRank: 2)
!3208 = distinct !DILexicalBlock(scope: !3199, file: !2, line: 59, column: 9)
!3209 = !DILocation(line: 59, column: 25, scope: !3208, inlinedAt: !3205, atomGroup: 2, atomRank: 1)
!3210 = !DILocation(line: 59, column: 28, scope: !3208, inlinedAt: !3205)
!3211 = !DILocation(line: 59, column: 31, scope: !3208, inlinedAt: !3205, atomGroup: 3, atomRank: 2)
!3212 = !DILocation(line: 59, column: 25, scope: !3208, inlinedAt: !3205, atomGroup: 3, atomRank: 1)
!3213 = !DILocalVariable(name: "i", scope: !3214, file: !2, line: 39, type: !3221)
!3214 = distinct !DISubprogram(name: "blood_has", scope: !2, file: !2, line: 38, type: !3215, scopeLine: 38, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !3217, keyInstructions: true)
!3215 = !DISubroutineType(types: !3216)
!3216 = !{!127, !3202, !3202}
!3217 = !{!3218, !3219, !3213, !3220, !3223}
!3218 = !DILocalVariable(name: "name", arg: 1, scope: !3214, file: !2, line: 38, type: !3202)
!3219 = !DILocalVariable(name: "key", arg: 2, scope: !3214, file: !2, line: 38, type: !3202)
!3220 = !DILocalVariable(name: "n", scope: !3214, file: !2, line: 39, type: !3221)
!3221 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !3222, line: 18, baseType: !764)
!3222 = !DIFile(filename: "/usr/lib/llvm-22/lib/clang/22/include/__stddef_size_t.h", directory: "")
!3223 = !DILocalVariable(name: "k", scope: !3224, file: !2, line: 45, type: !3221)
!3224 = distinct !DILexicalBlock(scope: !3225, file: !2, line: 44, column: 39)
!3225 = distinct !DILexicalBlock(scope: !3214, file: !2, line: 44, column: 5)
!3226 = !DILocation(line: 0, scope: !3214, inlinedAt: !3227)
!3227 = distinct !DILocation(line: 63, column: 9, scope: !3228, inlinedAt: !3205)
!3228 = distinct !DILexicalBlock(scope: !3199, file: !2, line: 63, column: 9)
!3229 = !DILocation(line: 44, column: 35, scope: !3225, inlinedAt: !3227, atomGroup: 19, atomRank: 2)
!3230 = !DILocation(line: 44, column: 17, scope: !3225, inlinedAt: !3227)
!3231 = !DILocation(line: 44, column: 25, scope: !3225, inlinedAt: !3227, atomGroup: 10, atomRank: 1)
!3232 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !3227, atomGroup: 11, atomRank: 1)
!3233 = distinct !{!3233, !3234, !3235}
!3234 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !3227)
!3235 = !DILocation(line: 52, column: 5, scope: !3214, inlinedAt: !3227)
!3236 = !DILocation(line: 46, column: 25, scope: !3224, inlinedAt: !3227)
!3237 = !DILocation(line: 46, column: 22, scope: !3224, inlinedAt: !3227, atomGroup: 230, atomRank: 1)
!3238 = !DILocation(line: 0, scope: !3224, inlinedAt: !3227)
!3239 = !DILocation(line: 46, column: 60, scope: !3224, inlinedAt: !3227)
!3240 = !DILocalVariable(name: "c", arg: 1, scope: !3241, file: !2, line: 33, type: !127)
!3241 = distinct !DISubprogram(name: "blood_lower", scope: !2, file: !2, line: 33, type: !950, scopeLine: 33, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !3242, keyInstructions: true)
!3242 = !{!3240}
!3243 = !DILocation(line: 0, scope: !3241, inlinedAt: !3244)
!3244 = distinct !DILocation(line: 46, column: 48, scope: !3224, inlinedAt: !3227)
!3245 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3244, atomGroup: 2, atomRank: 1)
!3246 = !DILocation(line: 0, scope: !3241, inlinedAt: !3247)
!3247 = distinct !DILocation(line: 46, column: 91, scope: !3224, inlinedAt: !3227)
!3248 = !DILocation(line: 46, column: 88, scope: !3224, inlinedAt: !3227)
!3249 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3227, atomGroup: 15, atomRank: 1)
!3250 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3227, atomGroup: 238, atomRank: 2)
!3251 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3227, atomGroup: 238, atomRank: 1)
!3252 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3244, atomGroup: 239, atomRank: 1)
!3253 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3227, atomGroup: 241, atomRank: 1)
!3254 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3227, atomGroup: 244, atomRank: 2)
!3255 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3227, atomGroup: 244, atomRank: 1)
!3256 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3244, atomGroup: 245, atomRank: 1)
!3257 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3227, atomGroup: 247, atomRank: 1)
!3258 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3227, atomGroup: 250, atomRank: 2)
!3259 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3227, atomGroup: 250, atomRank: 1)
!3260 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3244, atomGroup: 251, atomRank: 1)
!3261 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3227, atomGroup: 253, atomRank: 1)
!3262 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3227, atomGroup: 256, atomRank: 2)
!3263 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3227, atomGroup: 256, atomRank: 1)
!3264 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3244, atomGroup: 257, atomRank: 1)
!3265 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3227, atomGroup: 259, atomRank: 1)
!3266 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3227, atomGroup: 262, atomRank: 2)
!3267 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3227, atomGroup: 262, atomRank: 1)
!3268 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3244, atomGroup: 263, atomRank: 1)
!3269 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3227, atomGroup: 265, atomRank: 1)
!3270 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3227, atomGroup: 268, atomRank: 2)
!3271 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3227, atomGroup: 268, atomRank: 1)
!3272 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3244, atomGroup: 269, atomRank: 1)
!3273 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3227, atomGroup: 271, atomRank: 1)
!3274 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3227, atomGroup: 274, atomRank: 2)
!3275 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3227, atomGroup: 274, atomRank: 1)
!3276 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3244, atomGroup: 275, atomRank: 1)
!3277 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3227, atomGroup: 277, atomRank: 1)
!3278 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3227, atomGroup: 280, atomRank: 2)
!3279 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3227, atomGroup: 280, atomRank: 1)
!3280 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3244, atomGroup: 281, atomRank: 1)
!3281 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3227, atomGroup: 283, atomRank: 1)
!3282 = !DILocation(line: 44, column: 35, scope: !3225, inlinedAt: !3283, atomGroup: 19, atomRank: 2)
!3283 = distinct !DILocation(line: 63, column: 38, scope: !3228, inlinedAt: !3205)
!3284 = !DILocation(line: 0, scope: !3214, inlinedAt: !3283)
!3285 = !DILocation(line: 44, column: 17, scope: !3225, inlinedAt: !3283)
!3286 = !DILocation(line: 44, column: 25, scope: !3225, inlinedAt: !3283, atomGroup: 10, atomRank: 1)
!3287 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !3283, atomGroup: 11, atomRank: 1)
!3288 = distinct !{!3288, !3289, !3290}
!3289 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !3283)
!3290 = !DILocation(line: 52, column: 5, scope: !3214, inlinedAt: !3283)
!3291 = !DILocation(line: 46, column: 22, scope: !3224, inlinedAt: !3283, atomGroup: 230, atomRank: 1)
!3292 = !DILocation(line: 0, scope: !3224, inlinedAt: !3283)
!3293 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3283)
!3294 = !DILocation(line: 46, column: 25, scope: !3224, inlinedAt: !3283)
!3295 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3283, atomGroup: 14, atomRank: 2)
!3296 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3283, atomGroup: 14, atomRank: 1)
!3297 = !DILocation(line: 46, column: 60, scope: !3224, inlinedAt: !3283)
!3298 = !DILocation(line: 0, scope: !3241, inlinedAt: !3299)
!3299 = distinct !DILocation(line: 46, column: 48, scope: !3224, inlinedAt: !3283)
!3300 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3299, atomGroup: 2, atomRank: 1)
!3301 = !DILocation(line: 46, column: 118, scope: !3224, inlinedAt: !3283)
!3302 = !DILocation(line: 46, column: 103, scope: !3224, inlinedAt: !3283)
!3303 = !DILocation(line: 0, scope: !3241, inlinedAt: !3304)
!3304 = distinct !DILocation(line: 46, column: 91, scope: !3224, inlinedAt: !3283)
!3305 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3304, atomGroup: 2, atomRank: 1)
!3306 = !DILocation(line: 46, column: 88, scope: !3224, inlinedAt: !3283)
!3307 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3283, atomGroup: 15, atomRank: 1)
!3308 = !DILocation(line: 47, column: 14, scope: !3309, inlinedAt: !3283, atomGroup: 16, atomRank: 2)
!3309 = distinct !DILexicalBlock(scope: !3224, file: !2, line: 46, column: 127)
!3310 = !DILocation(line: 46, column: 18, scope: !3224, inlinedAt: !3283, atomGroup: 13, atomRank: 2)
!3311 = !DILocation(line: 46, column: 22, scope: !3224, inlinedAt: !3283, atomGroup: 13, atomRank: 1)
!3312 = distinct !{!3312, !3293, !3313}
!3313 = !DILocation(line: 48, column: 9, scope: !3224, inlinedAt: !3283)
!3314 = !DILocation(line: 49, column: 15, scope: !3315, inlinedAt: !3283, atomGroup: 17, atomRank: 2)
!3315 = distinct !DILexicalBlock(scope: !3224, file: !2, line: 49, column: 13)
!3316 = !DILocation(line: 0, scope: !3214, inlinedAt: !3317)
!3317 = distinct !DILocation(line: 63, column: 69, scope: !3228, inlinedAt: !3205)
!3318 = !DILocation(line: 44, column: 35, scope: !3225, inlinedAt: !3317, atomGroup: 19, atomRank: 2)
!3319 = !DILocation(line: 44, column: 17, scope: !3225, inlinedAt: !3317)
!3320 = !DILocation(line: 44, column: 25, scope: !3225, inlinedAt: !3317, atomGroup: 10, atomRank: 1)
!3321 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !3317, atomGroup: 11, atomRank: 1)
!3322 = distinct !{!3322, !3323, !3324}
!3323 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !3317)
!3324 = !DILocation(line: 52, column: 5, scope: !3214, inlinedAt: !3317)
!3325 = !DILocation(line: 46, column: 25, scope: !3224, inlinedAt: !3317)
!3326 = !DILocation(line: 46, column: 22, scope: !3224, inlinedAt: !3317, atomGroup: 230, atomRank: 1)
!3327 = !DILocation(line: 0, scope: !3224, inlinedAt: !3317)
!3328 = !DILocation(line: 46, column: 60, scope: !3224, inlinedAt: !3317)
!3329 = !DILocation(line: 0, scope: !3241, inlinedAt: !3330)
!3330 = distinct !DILocation(line: 46, column: 48, scope: !3224, inlinedAt: !3317)
!3331 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3330, atomGroup: 2, atomRank: 1)
!3332 = !DILocation(line: 0, scope: !3241, inlinedAt: !3333)
!3333 = distinct !DILocation(line: 46, column: 91, scope: !3224, inlinedAt: !3317)
!3334 = !DILocation(line: 46, column: 88, scope: !3224, inlinedAt: !3317)
!3335 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3317, atomGroup: 15, atomRank: 1)
!3336 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3317, atomGroup: 286, atomRank: 2)
!3337 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3317, atomGroup: 286, atomRank: 1)
!3338 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3330, atomGroup: 287, atomRank: 1)
!3339 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3317, atomGroup: 289, atomRank: 1)
!3340 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3317, atomGroup: 292, atomRank: 2)
!3341 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3317, atomGroup: 292, atomRank: 1)
!3342 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3330, atomGroup: 293, atomRank: 1)
!3343 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3317, atomGroup: 295, atomRank: 1)
!3344 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3317, atomGroup: 298, atomRank: 2)
!3345 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3317, atomGroup: 298, atomRank: 1)
!3346 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3330, atomGroup: 299, atomRank: 1)
!3347 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3317, atomGroup: 301, atomRank: 1)
!3348 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3317, atomGroup: 304, atomRank: 2)
!3349 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3317, atomGroup: 304, atomRank: 1)
!3350 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3330, atomGroup: 305, atomRank: 1)
!3351 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3317, atomGroup: 307, atomRank: 1)
!3352 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3317, atomGroup: 310, atomRank: 2)
!3353 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3317, atomGroup: 310, atomRank: 1)
!3354 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3330, atomGroup: 311, atomRank: 1)
!3355 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3317, atomGroup: 313, atomRank: 1)
!3356 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3317, atomGroup: 316, atomRank: 2)
!3357 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3317, atomGroup: 316, atomRank: 1)
!3358 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3330, atomGroup: 317, atomRank: 1)
!3359 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3317, atomGroup: 319, atomRank: 1)
!3360 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3317, atomGroup: 322, atomRank: 2)
!3361 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3317, atomGroup: 322, atomRank: 1)
!3362 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3330, atomGroup: 323, atomRank: 1)
!3363 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3317, atomGroup: 325, atomRank: 1)
!3364 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3317, atomGroup: 328, atomRank: 2)
!3365 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3317, atomGroup: 328, atomRank: 1)
!3366 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3330, atomGroup: 329, atomRank: 1)
!3367 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3317, atomGroup: 331, atomRank: 1)
!3368 = !DILocation(line: 0, scope: !3214, inlinedAt: !3369)
!3369 = distinct !DILocation(line: 66, column: 9, scope: !3370, inlinedAt: !3205)
!3370 = distinct !DILexicalBlock(scope: !3199, file: !2, line: 66, column: 9)
!3371 = !DILocation(line: 44, column: 35, scope: !3225, inlinedAt: !3369, atomGroup: 19, atomRank: 2)
!3372 = !DILocation(line: 44, column: 17, scope: !3225, inlinedAt: !3369)
!3373 = !DILocation(line: 44, column: 25, scope: !3225, inlinedAt: !3369, atomGroup: 10, atomRank: 1)
!3374 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !3369, atomGroup: 11, atomRank: 1)
!3375 = distinct !{!3375, !3376, !3377}
!3376 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !3369)
!3377 = !DILocation(line: 52, column: 5, scope: !3214, inlinedAt: !3369)
!3378 = !DILocation(line: 46, column: 25, scope: !3224, inlinedAt: !3369)
!3379 = !DILocation(line: 46, column: 22, scope: !3224, inlinedAt: !3369, atomGroup: 230, atomRank: 1)
!3380 = !DILocation(line: 0, scope: !3224, inlinedAt: !3369)
!3381 = !DILocation(line: 46, column: 60, scope: !3224, inlinedAt: !3369)
!3382 = !DILocation(line: 0, scope: !3241, inlinedAt: !3383)
!3383 = distinct !DILocation(line: 46, column: 48, scope: !3224, inlinedAt: !3369)
!3384 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3383, atomGroup: 2, atomRank: 1)
!3385 = !DILocation(line: 0, scope: !3241, inlinedAt: !3386)
!3386 = distinct !DILocation(line: 46, column: 91, scope: !3224, inlinedAt: !3369)
!3387 = !DILocation(line: 46, column: 88, scope: !3224, inlinedAt: !3369)
!3388 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3369, atomGroup: 15, atomRank: 1)
!3389 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3369, atomGroup: 334, atomRank: 2)
!3390 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3369, atomGroup: 334, atomRank: 1)
!3391 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3383, atomGroup: 335, atomRank: 1)
!3392 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3369, atomGroup: 337, atomRank: 1)
!3393 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3369, atomGroup: 340, atomRank: 2)
!3394 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3369, atomGroup: 340, atomRank: 1)
!3395 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3383, atomGroup: 341, atomRank: 1)
!3396 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3369, atomGroup: 343, atomRank: 1)
!3397 = !DILocation(line: 66, column: 32, scope: !3370, inlinedAt: !3205)
!3398 = !DILocation(line: 66, column: 32, scope: !3370, inlinedAt: !3205, atomGroup: 10, atomRank: 2)
!3399 = !DILocation(line: 66, column: 52, scope: !3370, inlinedAt: !3205, atomGroup: 10, atomRank: 1)
!3400 = !DILocation(line: 66, column: 55, scope: !3370, inlinedAt: !3205)
!3401 = !DILocation(line: 66, column: 55, scope: !3370, inlinedAt: !3205, atomGroup: 11, atomRank: 2)
!3402 = !DILocation(line: 66, column: 81, scope: !3370, inlinedAt: !3205, atomGroup: 11, atomRank: 1)
!3403 = !DILocation(line: 66, column: 84, scope: !3370, inlinedAt: !3205)
!3404 = !DILocation(line: 66, column: 84, scope: !3370, inlinedAt: !3205, atomGroup: 12, atomRank: 2)
!3405 = !DILocation(line: 66, column: 81, scope: !3370, inlinedAt: !3205, atomGroup: 12, atomRank: 1)
!3406 = !DILocation(line: 69, column: 9, scope: !3407, inlinedAt: !3205)
!3407 = distinct !DILexicalBlock(scope: !3199, file: !2, line: 69, column: 9)
!3408 = !DILocation(line: 69, column: 9, scope: !3407, inlinedAt: !3205, atomGroup: 14, atomRank: 2)
!3409 = !DILocation(line: 69, column: 9, scope: !3407, inlinedAt: !3205, atomGroup: 14, atomRank: 1)
!3410 = !DILocation(line: 74, column: 9, scope: !3411, inlinedAt: !3205)
!3411 = distinct !DILexicalBlock(scope: !3199, file: !2, line: 74, column: 9)
!3412 = !DILocation(line: 74, column: 9, scope: !3411, inlinedAt: !3205, atomGroup: 16, atomRank: 2)
!3413 = !DILocation(line: 74, column: 34, scope: !3411, inlinedAt: !3205, atomGroup: 16, atomRank: 1)
!3414 = !DILocation(line: 74, column: 37, scope: !3411, inlinedAt: !3205)
!3415 = !DILocation(line: 74, column: 37, scope: !3411, inlinedAt: !3205, atomGroup: 17, atomRank: 2)
!3416 = !DILocation(line: 74, column: 63, scope: !3411, inlinedAt: !3205, atomGroup: 17, atomRank: 1)
!3417 = !DILocation(line: 74, column: 66, scope: !3411, inlinedAt: !3205)
!3418 = !DILocation(line: 74, column: 66, scope: !3411, inlinedAt: !3205, atomGroup: 18, atomRank: 2)
!3419 = !DILocation(line: 74, column: 63, scope: !3411, inlinedAt: !3205, atomGroup: 18, atomRank: 1)
!3420 = !DILocation(line: 79, column: 9, scope: !3421, inlinedAt: !3205)
!3421 = distinct !DILexicalBlock(scope: !3199, file: !2, line: 79, column: 9)
!3422 = !DILocation(line: 79, column: 9, scope: !3421, inlinedAt: !3205, atomGroup: 20, atomRank: 2)
!3423 = !DILocation(line: 79, column: 33, scope: !3421, inlinedAt: !3205, atomGroup: 20, atomRank: 1)
!3424 = !DILocation(line: 79, column: 37, scope: !3421, inlinedAt: !3205)
!3425 = !DILocation(line: 79, column: 37, scope: !3421, inlinedAt: !3205, atomGroup: 21, atomRank: 2)
!3426 = !DILocation(line: 79, column: 56, scope: !3421, inlinedAt: !3205, atomGroup: 21, atomRank: 1)
!3427 = !DILocation(line: 79, column: 59, scope: !3421, inlinedAt: !3205)
!3428 = !DILocation(line: 79, column: 33, scope: !3421, inlinedAt: !3205, atomGroup: 22, atomRank: 1)
!3429 = !DILocation(line: 82, column: 36, scope: !3430, inlinedAt: !3205)
!3430 = distinct !DILexicalBlock(scope: !3199, file: !2, line: 82, column: 9)
!3431 = !DILocation(line: 82, column: 36, scope: !3430, inlinedAt: !3205, atomGroup: 25, atomRank: 2)
!3432 = !DILocation(line: 82, column: 33, scope: !3430, inlinedAt: !3205, atomGroup: 25, atomRank: 1)
!3433 = !DILocation(line: 86, column: 9, scope: !3434, inlinedAt: !3205)
!3434 = distinct !DILexicalBlock(scope: !3199, file: !2, line: 86, column: 9)
!3435 = !DILocation(line: 86, column: 9, scope: !3434, inlinedAt: !3205, atomGroup: 27, atomRank: 2)
!3436 = !DILocation(line: 86, column: 35, scope: !3434, inlinedAt: !3205, atomGroup: 27, atomRank: 1)
!3437 = !DILocation(line: 86, column: 38, scope: !3434, inlinedAt: !3205)
!3438 = !DILocation(line: 86, column: 38, scope: !3434, inlinedAt: !3205, atomGroup: 28, atomRank: 2)
!3439 = !DILocation(line: 86, column: 35, scope: !3434, inlinedAt: !3205, atomGroup: 28, atomRank: 1)
!3440 = !DILocation(line: 90, column: 9, scope: !3441, inlinedAt: !3205)
!3441 = distinct !DILexicalBlock(scope: !3199, file: !2, line: 90, column: 9)
!3442 = !DILocation(line: 90, column: 9, scope: !3441, inlinedAt: !3205, atomGroup: 30, atomRank: 2)
!3443 = !DILocation(line: 90, column: 30, scope: !3441, inlinedAt: !3205, atomGroup: 30, atomRank: 1)
!3444 = !DILocation(line: 90, column: 33, scope: !3441, inlinedAt: !3205)
!3445 = !DILocation(line: 90, column: 33, scope: !3441, inlinedAt: !3205, atomGroup: 31, atomRank: 2)
!3446 = !DILocation(line: 90, column: 56, scope: !3441, inlinedAt: !3205, atomGroup: 31, atomRank: 1)
!3447 = !DILocation(line: 90, column: 59, scope: !3441, inlinedAt: !3205)
!3448 = !DILocation(line: 90, column: 59, scope: !3441, inlinedAt: !3205, atomGroup: 32, atomRank: 2)
!3449 = !DILocation(line: 90, column: 82, scope: !3441, inlinedAt: !3205, atomGroup: 32, atomRank: 1)
!3450 = !DILocation(line: 90, column: 85, scope: !3441, inlinedAt: !3205)
!3451 = !DILocation(line: 90, column: 85, scope: !3441, inlinedAt: !3205, atomGroup: 33, atomRank: 2)
!3452 = !DILocation(line: 90, column: 112, scope: !3441, inlinedAt: !3205, atomGroup: 33, atomRank: 1)
!3453 = !DILocation(line: 91, column: 9, scope: !3441, inlinedAt: !3205)
!3454 = !DILocation(line: 91, column: 9, scope: !3441, inlinedAt: !3205, atomGroup: 34, atomRank: 2)
!3455 = !DILocation(line: 90, column: 112, scope: !3441, inlinedAt: !3205, atomGroup: 34, atomRank: 1)
!3456 = !DILocation(line: 94, column: 9, scope: !3457, inlinedAt: !3205)
!3457 = distinct !DILexicalBlock(scope: !3199, file: !2, line: 94, column: 9)
!3458 = !DILocation(line: 94, column: 9, scope: !3457, inlinedAt: !3205, atomGroup: 36, atomRank: 2)
!3459 = !DILocation(line: 94, column: 31, scope: !3457, inlinedAt: !3205, atomGroup: 36, atomRank: 1)
!3460 = !DILocation(line: 94, column: 34, scope: !3457, inlinedAt: !3205)
!3461 = !DILocation(line: 94, column: 34, scope: !3457, inlinedAt: !3205, atomGroup: 37, atomRank: 2)
!3462 = !DILocation(line: 94, column: 56, scope: !3457, inlinedAt: !3205, atomGroup: 37, atomRank: 1)
!3463 = !DILocation(line: 94, column: 59, scope: !3457, inlinedAt: !3205)
!3464 = !DILocation(line: 94, column: 59, scope: !3457, inlinedAt: !3205, atomGroup: 38, atomRank: 2)
!3465 = !DILocation(line: 94, column: 82, scope: !3457, inlinedAt: !3205, atomGroup: 38, atomRank: 1)
!3466 = !DILocation(line: 94, column: 85, scope: !3457, inlinedAt: !3205)
!3467 = !DILocation(line: 94, column: 85, scope: !3457, inlinedAt: !3205, atomGroup: 39, atomRank: 2)
!3468 = !DILocation(line: 94, column: 107, scope: !3457, inlinedAt: !3205, atomGroup: 39, atomRank: 1)
!3469 = !DILocation(line: 95, column: 9, scope: !3457, inlinedAt: !3205)
!3470 = !DILocation(line: 95, column: 9, scope: !3457, inlinedAt: !3205, atomGroup: 40, atomRank: 2)
!3471 = !DILocation(line: 94, column: 107, scope: !3457, inlinedAt: !3205, atomGroup: 40, atomRank: 1)
!3472 = !DILocation(line: 98, column: 9, scope: !3473, inlinedAt: !3205)
!3473 = distinct !DILexicalBlock(scope: !3199, file: !2, line: 98, column: 9)
!3474 = !DILocation(line: 98, column: 9, scope: !3473, inlinedAt: !3205, atomGroup: 42, atomRank: 2)
!3475 = !DILocation(line: 98, column: 34, scope: !3473, inlinedAt: !3205, atomGroup: 42, atomRank: 1)
!3476 = !DILocation(line: 98, column: 37, scope: !3473, inlinedAt: !3205)
!3477 = !DILocation(line: 98, column: 34, scope: !3473, inlinedAt: !3205, atomGroup: 43, atomRank: 1)
!3478 = !DILocation(line: 1367, column: 20, scope: !3195, inlinedAt: !2847, atomGroup: 16, atomRank: 2)
!3479 = !DILocation(line: 1367, column: 17, scope: !3195, inlinedAt: !2847, atomGroup: 16, atomRank: 1)
!3480 = !DILocation(line: 1370, column: 11, scope: !2824, inlinedAt: !2847, atomGroup: 18, atomRank: 2)
!3481 = !DILocation(line: 1371, column: 13, scope: !3482, inlinedAt: !2847, atomGroup: 19, atomRank: 2)
!3482 = distinct !DILexicalBlock(scope: !2824, file: !158, line: 1371, column: 9)
!3483 = !DILocation(line: 1371, column: 13, scope: !3482, inlinedAt: !2847, atomGroup: 19, atomRank: 1)
!3484 = !DILocation(line: 1374, column: 29, scope: !2824, inlinedAt: !2847)
!3485 = !DILocation(line: 1374, column: 40, scope: !2824, inlinedAt: !2847)
!3486 = !DILocation(line: 1374, column: 27, scope: !2824, inlinedAt: !2847, atomGroup: 21, atomRank: 2)
!3487 = !DILocation(line: 1375, column: 15, scope: !3488, inlinedAt: !2847, atomGroup: 22, atomRank: 2)
!3488 = distinct !DILexicalBlock(scope: !2824, file: !158, line: 1375, column: 9)
!3489 = !DILocation(line: 1375, column: 15, scope: !3488, inlinedAt: !2847, atomGroup: 22, atomRank: 1)
!3490 = !DILocation(line: 1381, column: 57, scope: !2823, inlinedAt: !2847)
!3491 = !DILocation(line: 1381, column: 33, scope: !2823, inlinedAt: !2847, atomGroup: 25, atomRank: 3)
!3492 = !DILocation(line: 1381, column: 33, scope: !2823, inlinedAt: !2847, atomGroup: 25, atomRank: 2)
!3493 = !DILocation(line: 1381, column: 65, scope: !2823, inlinedAt: !2847)
!3494 = !DILocation(line: 1385, column: 22, scope: !3495, inlinedAt: !2847, atomGroup: 26, atomRank: 2)
!3495 = distinct !DILexicalBlock(scope: !2823, file: !158, line: 1385, column: 21)
!3496 = !DILocation(line: 1385, column: 21, scope: !3495, inlinedAt: !2847, atomGroup: 26, atomRank: 1)
!3497 = !DILocation(line: 1385, column: 61, scope: !2823, inlinedAt: !2847)
!3498 = !DILocation(line: 1385, column: 35, scope: !2823, inlinedAt: !2847, atomGroup: 28, atomRank: 2)
!3499 = !DILocation(line: 1386, column: 33, scope: !2823, inlinedAt: !2847)
!3500 = !DILocation(line: 1386, column: 6, scope: !2823, inlinedAt: !2847)
!3501 = !DILocation(line: 1386, column: 71, scope: !2823, inlinedAt: !2847)
!3502 = !DILocation(line: 1386, column: 48, scope: !2823, inlinedAt: !2847)
!3503 = !DILocation(line: 1387, column: 12, scope: !2823, inlinedAt: !2847)
!3504 = !DILocation(line: 1387, column: 19, scope: !2823, inlinedAt: !2847)
!3505 = !DILocation(line: 1387, column: 13, scope: !2823, inlinedAt: !2847, atomGroup: 29, atomRank: 2)
!3506 = distinct !DIAssignID()
!3507 = !DILocation(line: 1387, column: 23, scope: !2823, inlinedAt: !2847)
!3508 = !DILocation(line: 1387, column: 24, scope: !2823, inlinedAt: !2847, atomGroup: 30, atomRank: 1)
!3509 = distinct !DIAssignID()
!3510 = !DILocation(line: 1387, column: 48, scope: !2823, inlinedAt: !2847)
!3511 = !DILocation(line: 1387, column: 55, scope: !2823, inlinedAt: !2847)
!3512 = !DILocation(line: 1387, column: 49, scope: !2823, inlinedAt: !2847, atomGroup: 31, atomRank: 2)
!3513 = !DILocation(line: 1387, column: 44, scope: !2823, inlinedAt: !2847)
!3514 = distinct !DIAssignID()
!3515 = !DILocation(line: 1387, column: 75, scope: !2823, inlinedAt: !2847)
!3516 = !DILocation(line: 1387, column: 83, scope: !2823, inlinedAt: !2847)
!3517 = !DILocation(line: 1387, column: 79, scope: !2823, inlinedAt: !2847)
!3518 = !DILocation(line: 1387, column: 61, scope: !2823, inlinedAt: !2847, atomGroup: 32, atomRank: 2)
!3519 = !DILocation(line: 1388, column: 12, scope: !3520, inlinedAt: !2847, atomGroup: 33, atomRank: 2)
!3520 = distinct !DILexicalBlock(scope: !2823, file: !158, line: 1388, column: 9)
!3521 = !DILocation(line: 1388, column: 12, scope: !3520, inlinedAt: !2847, atomGroup: 33, atomRank: 1)
!3522 = !DILocation(line: 1388, column: 31, scope: !3523, inlinedAt: !2847, atomGroup: 34, atomRank: 2)
!3523 = distinct !DILexicalBlock(scope: !3520, file: !158, line: 1388, column: 27)
!3524 = distinct !DIAssignID()
!3525 = !DILocation(line: 1388, column: 40, scope: !3523, inlinedAt: !2847, atomGroup: 35, atomRank: 2)
!3526 = distinct !DIAssignID()
!3527 = !DILocation(line: 1388, column: 46, scope: !3523, inlinedAt: !2847)
!3528 = !DILocation(line: 1388, scope: !3520, inlinedAt: !2847, atomGroup: 34, atomRank: 1)
!3529 = !DILocation(line: 1388, scope: !3520, inlinedAt: !2847, atomGroup: 35, atomRank: 1)
!3530 = !DILocation(line: 1389, column: 14, scope: !2823, inlinedAt: !2847)
!3531 = !DILocation(line: 1389, column: 16, scope: !2823, inlinedAt: !2847)
!3532 = !DILocation(line: 1389, column: 9, scope: !2823, inlinedAt: !2847)
!3533 = !DILocation(line: 1389, column: 9, scope: !2823, inlinedAt: !2847, atomGroup: 38, atomRank: 2)
!3534 = !DILocation(line: 1389, column: 9, scope: !2823, inlinedAt: !2847, atomGroup: 38, atomRank: 1)
!3535 = distinct !DIAssignID()
!3536 = !DILocation(line: 1389, column: 39, scope: !2823, inlinedAt: !2847)
!3537 = !DILocation(line: 1389, column: 41, scope: !2823, inlinedAt: !2847)
!3538 = !DILocation(line: 1389, column: 34, scope: !2823, inlinedAt: !2847)
!3539 = !DILocation(line: 1389, column: 34, scope: !2823, inlinedAt: !2847, atomGroup: 39, atomRank: 2)
!3540 = !DILocation(line: 1389, column: 34, scope: !2823, inlinedAt: !2847, atomGroup: 39, atomRank: 1)
!3541 = distinct !DIAssignID()
!3542 = !DILocation(line: 1389, column: 87, scope: !2823, inlinedAt: !2847)
!3543 = !DILocation(line: 1389, column: 60, scope: !2823, inlinedAt: !2847, atomGroup: 40, atomRank: 2)
!3544 = !DILocation(line: 1389, column: 58, scope: !2823, inlinedAt: !2847)
!3545 = !DILocation(line: 1389, column: 59, scope: !2823, inlinedAt: !2847, atomGroup: 40, atomRank: 1)
!3546 = distinct !DIAssignID()
!3547 = !DILocation(line: 1392, column: 7, scope: !2843, inlinedAt: !2847)
!3548 = !DILocation(line: 1393, column: 23, scope: !2843, inlinedAt: !2847)
!3549 = !DILocation(line: 1393, column: 7, scope: !2843, inlinedAt: !2847)
!3550 = !DILocation(line: 1393, column: 58, scope: !2843, inlinedAt: !2847)
!3551 = !DILocation(line: 1393, column: 61, scope: !2843, inlinedAt: !2847)
!3552 = !DILocation(line: 1393, column: 64, scope: !2843, inlinedAt: !2847)
!3553 = !DILocation(line: 1393, column: 42, scope: !2843, inlinedAt: !2847)
!3554 = !DILocation(line: 1394, column: 38, scope: !2843, inlinedAt: !2847)
!3555 = !DILocation(line: 1394, column: 44, scope: !2843, inlinedAt: !2847)
!3556 = !DILocation(line: 1394, column: 31, scope: !2843, inlinedAt: !2847)
!3557 = !DILocation(line: 1394, column: 7, scope: !2843, inlinedAt: !2847)
!3558 = !DILocation(line: 1395, column: 7, scope: !2843, inlinedAt: !2847)
!3559 = !DILocation(line: 1395, column: 27, scope: !2823, inlinedAt: !2847)
!3560 = !DILocation(line: 1396, column: 5, scope: !2824, inlinedAt: !2847)
!3561 = !DILocation(line: 1582, column: 12, scope: !3562)
!3562 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1582, column: 9)
!3563 = !DILocation(line: 1582, column: 12, scope: !3562, atomGroup: 119, atomRank: 2)
!3564 = !DILocation(line: 1582, column: 12, scope: !3562, atomGroup: 119, atomRank: 1)
!3565 = !DILocation(line: 1583, column: 9, scope: !3566)
!3566 = distinct !DILexicalBlock(scope: !3562, file: !158, line: 1582, column: 23)
!3567 = !DILocation(line: 1584, column: 5, scope: !3566)
!3568 = !DILocation(line: 1585, column: 12, scope: !3569)
!3569 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1585, column: 9)
!3570 = !DILocation(line: 1585, column: 12, scope: !3569, atomGroup: 120, atomRank: 2)
!3571 = !DILocation(line: 1585, column: 12, scope: !3569, atomGroup: 120, atomRank: 1)
!3572 = !DILocation(line: 1586, column: 9, scope: !3573)
!3573 = distinct !DILexicalBlock(scope: !3569, file: !158, line: 1585, column: 23)
!3574 = !DILocation(line: 1587, column: 5, scope: !3573)
!3575 = !DILocation(line: 1588, column: 12, scope: !3576)
!3576 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1588, column: 9)
!3577 = !DILocation(line: 1588, column: 12, scope: !3576, atomGroup: 121, atomRank: 2)
!3578 = !DILocation(line: 1588, column: 12, scope: !3576, atomGroup: 121, atomRank: 1)
!3579 = !DILocation(line: 1589, column: 9, scope: !3580)
!3580 = distinct !DILexicalBlock(scope: !3576, file: !158, line: 1588, column: 23)
!3581 = !DILocation(line: 1590, column: 5, scope: !3580)
!3582 = !DILocation(line: 1591, column: 5, scope: !2745)
!3583 = !DILocation(line: 1592, column: 5, scope: !2745)
!3584 = !DILocation(line: 1593, column: 12, scope: !3585)
!3585 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1593, column: 9)
!3586 = !DILocation(line: 1593, column: 12, scope: !3585, atomGroup: 122, atomRank: 2)
!3587 = !DILocation(line: 1593, column: 12, scope: !3585, atomGroup: 122, atomRank: 1)
!3588 = !DILocation(line: 1594, column: 9, scope: !3589)
!3589 = distinct !DILexicalBlock(scope: !3585, file: !158, line: 1593, column: 17)
!3590 = !DILocation(line: 1595, column: 5, scope: !3589)
!3591 = !DILocation(line: 1596, column: 12, scope: !3592)
!3592 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1596, column: 9)
!3593 = !DILocation(line: 1596, column: 12, scope: !3592, atomGroup: 123, atomRank: 2)
!3594 = !DILocation(line: 1596, column: 12, scope: !3592, atomGroup: 123, atomRank: 1)
!3595 = !DILocation(line: 1597, column: 9, scope: !3596)
!3596 = distinct !DILexicalBlock(scope: !3592, file: !158, line: 1596, column: 21)
!3597 = !DILocation(line: 1598, column: 5, scope: !3596)
!3598 = !DILocation(line: 1599, column: 12, scope: !3599)
!3599 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1599, column: 9)
!3600 = !DILocation(line: 1599, column: 12, scope: !3599, atomGroup: 124, atomRank: 2)
!3601 = !DILocation(line: 1599, column: 12, scope: !3599, atomGroup: 124, atomRank: 1)
!3602 = !DILocation(line: 1600, column: 9, scope: !3603)
!3603 = distinct !DILexicalBlock(scope: !3599, file: !158, line: 1599, column: 20)
!3604 = !DILocation(line: 1601, column: 5, scope: !3603)
!3605 = !DILocation(line: 1602, column: 15, scope: !3606, atomGroup: 125, atomRank: 2)
!3606 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1602, column: 9)
!3607 = !DILocation(line: 1602, column: 15, scope: !3606, atomGroup: 125, atomRank: 1)
!3608 = !DILocation(line: 1603, column: 9, scope: !3609)
!3609 = distinct !DILexicalBlock(scope: !3606, file: !158, line: 1602, column: 24)
!3610 = !DILocation(line: 1605, column: 15, scope: !2795, atomGroup: 126, atomRank: 1)
!3611 = !DILocation(line: 1606, column: 13, scope: !2793, atomGroup: 127, atomRank: 2)
!3612 = !DILocation(line: 1606, column: 13, scope: !2793, atomGroup: 127, atomRank: 1)
!3613 = !DILocation(line: 1607, column: 22, scope: !2792, atomGroup: 128, atomRank: 2)
!3614 = !DILocation(line: 0, scope: !2792)
!3615 = !DILocation(line: 1608, column: 22, scope: !2792, atomGroup: 129, atomRank: 2)
!3616 = !DILocation(line: 1610, column: 35, scope: !2792)
!3617 = !DILocation(line: 1610, column: 42, scope: !2792, atomGroup: 130, atomRank: 2)
!3618 = !DILocation(line: 1610, column: 24, scope: !2792)
!3619 = !DILocation(line: 1610, column: 29, scope: !2792, atomGroup: 130, atomRank: 1)
!3620 = !DILocation(line: 1611, column: 17, scope: !3621)
!3621 = distinct !DILexicalBlock(scope: !2792, file: !158, line: 1611, column: 17)
!3622 = !DILocation(line: 1611, column: 17, scope: !3621, atomGroup: 131, atomRank: 2)
!3623 = !DILocation(line: 1611, column: 46, scope: !3621, atomGroup: 131, atomRank: 1)
!3624 = !DILocation(line: 1612, column: 33, scope: !3625, atomGroup: 133, atomRank: 1)
!3625 = distinct !DILexicalBlock(scope: !3621, file: !158, line: 1611, column: 63)
!3626 = !DILocation(line: 1615, column: 13, scope: !3625)
!3627 = !DILocation(line: 1616, column: 24, scope: !2792)
!3628 = !DILocation(line: 1616, column: 28, scope: !2792, atomGroup: 136, atomRank: 1)
!3629 = !DILocation(line: 1617, column: 24, scope: !2792)
!3630 = !DILocation(line: 1617, column: 32, scope: !2792, atomGroup: 137, atomRank: 1)
!3631 = !DILocation(line: 1618, column: 24, scope: !2792)
!3632 = !DILocation(line: 1618, column: 32, scope: !2792, atomGroup: 138, atomRank: 1)
!3633 = !DILocation(line: 1619, column: 24, scope: !2792)
!3634 = !DILocation(line: 1619, column: 32, scope: !2792, atomGroup: 139, atomRank: 1)
!3635 = !DILocation(line: 1620, column: 24, scope: !2792)
!3636 = !DILocation(line: 1620, column: 34, scope: !2792, atomGroup: 140, atomRank: 1)
!3637 = !DILocation(line: 1621, column: 13, scope: !2792)
!3638 = !DILocation(line: 1622, column: 13, scope: !2792)
!3639 = !DILocation(line: 1623, column: 13, scope: !2792)
!3640 = !DILocation(line: 1624, column: 13, scope: !2792)
!3641 = !DILocation(line: 1625, column: 13, scope: !2792)
!3642 = !DILocation(line: 1626, column: 13, scope: !2792)
!3643 = !DILocation(line: 1627, column: 9, scope: !2792)
!3644 = !DILocation(line: 1628, column: 24, scope: !2799)
!3645 = !DILocation(line: 1628, column: 29, scope: !2799, atomGroup: 141, atomRank: 1)
!3646 = !DILocation(line: 1629, column: 24, scope: !2799)
!3647 = !DILocation(line: 1629, column: 28, scope: !2799, atomGroup: 142, atomRank: 1)
!3648 = !DILocation(line: 1630, column: 39, scope: !2798, atomGroup: 143, atomRank: 2)
!3649 = !DILocation(line: 0, scope: !2798)
!3650 = !DILocation(line: 1630, column: 100, scope: !2798, atomGroup: 144, atomRank: 2)
!3651 = !DILocation(line: 1630, column: 135, scope: !2798)
!3652 = !DILocation(line: 1631, column: 20, scope: !3653)
!3653 = distinct !DILexicalBlock(scope: !2799, file: !158, line: 1631, column: 17)
!3654 = !DILocation(line: 1631, column: 20, scope: !3653, atomGroup: 146, atomRank: 2)
!3655 = !DILocation(line: 1631, column: 20, scope: !3653, atomGroup: 146, atomRank: 1)
!3656 = !DILocation(line: 1632, column: 17, scope: !3657)
!3657 = distinct !DILexicalBlock(scope: !3653, file: !158, line: 1631, column: 29)
!3658 = !DILocation(line: 1633, column: 21, scope: !3657, atomGroup: 147, atomRank: 2)
!3659 = !DILocation(line: 1634, column: 21, scope: !3657, atomGroup: 148, atomRank: 2)
!3660 = !DILocation(line: 1635, column: 24, scope: !3661)
!3661 = distinct !DILexicalBlock(scope: !3657, file: !158, line: 1635, column: 21)
!3662 = !DILocation(line: 1635, column: 24, scope: !3661, atomGroup: 149, atomRank: 2)
!3663 = !DILocation(line: 1635, column: 24, scope: !3661, atomGroup: 149, atomRank: 1)
!3664 = !DILocation(line: 1637, column: 25, scope: !3665)
!3665 = distinct !DILexicalBlock(scope: !3661, file: !158, line: 1635, column: 36)
!3666 = !DILocation(line: 1637, column: 46, scope: !3665)
!3667 = !DILocation(line: 1637, column: 46, scope: !3665, atomGroup: 151, atomRank: 2)
!3668 = !DILocation(line: 1638, column: 17, scope: !3665)
!3669 = !DILocation(line: 0, scope: !3657)
!3670 = !DILocation(line: 1639, column: 32, scope: !3671)
!3671 = distinct !DILexicalBlock(scope: !3657, file: !158, line: 1639, column: 21)
!3672 = !DILocation(line: 1639, column: 21, scope: !3671, atomGroup: 152, atomRank: 2)
!3673 = !DILocation(line: 0, scope: !3671)
!3674 = !DILocation(line: 1639, column: 21, scope: !3671, atomGroup: 152, atomRank: 1)
!3675 = !DILocation(line: 1640, column: 32, scope: !3676)
!3676 = distinct !DILexicalBlock(scope: !3671, file: !158, line: 1639, column: 38)
!3677 = !DILocation(line: 1640, column: 40, scope: !3676, atomGroup: 153, atomRank: 1)
!3678 = !DILocation(line: 1642, column: 17, scope: !3676)
!3679 = !DILocation(line: 1643, column: 98, scope: !3680)
!3680 = distinct !DILexicalBlock(scope: !3671, file: !158, line: 1642, column: 24)
!3681 = !DILocation(line: 1643, column: 42, scope: !3680, atomGroup: 155, atomRank: 2)
!3682 = !DILocation(line: 1643, column: 32, scope: !3680)
!3683 = !DILocation(line: 1643, column: 40, scope: !3680, atomGroup: 155, atomRank: 1)
!3684 = !DILocation(line: 1644, column: 44, scope: !3680, atomGroup: 156, atomRank: 2)
!3685 = !DILocation(line: 1647, column: 24, scope: !2799)
!3686 = !DILocation(line: 1647, column: 32, scope: !2799, atomGroup: 157, atomRank: 1)
!3687 = !DILocation(line: 1648, column: 24, scope: !2799)
!3688 = !DILocation(line: 1648, column: 32, scope: !2799, atomGroup: 158, atomRank: 1)
!3689 = !DILocation(line: 1651, column: 14, scope: !2804, atomGroup: 159, atomRank: 2)
!3690 = !DILocation(line: 1651, column: 14, scope: !2804, atomGroup: 159, atomRank: 1)
!3691 = !DILocation(line: 1652, column: 18, scope: !2803)
!3692 = !DILocation(line: 1652, column: 41, scope: !2803)
!3693 = !DILocation(line: 1652, column: 48, scope: !2803, atomGroup: 160, atomRank: 2)
!3694 = !DILocation(line: 0, scope: !2803)
!3695 = !DILocation(line: 1656, column: 5, scope: !2803)
!3696 = !DILocation(line: 0, scope: !2804)
!3697 = !DILocation(line: 0, scope: !2807)
!3698 = !DILocation(line: 1660, column: 5, scope: !2745, atomGroup: 165, atomRank: 1)
!3699 = !DILocation(line: 1664, column: 20, scope: !2807)
!3700 = !DILocation(line: 1664, column: 27, scope: !2807, atomGroup: 166, atomRank: 1)
!3701 = !DILocation(line: 1665, column: 9, scope: !2807, atomGroup: 167, atomRank: 1)
!3702 = !DILocation(line: 0, scope: !2806)
!3703 = !DILocation(line: 1670, column: 9, scope: !2806, atomGroup: 170, atomRank: 1)
!3704 = !DILocation(line: 1675, column: 90, scope: !2813)
!3705 = !DILocation(line: 1675, column: 104, scope: !2813)
!3706 = !DILocation(line: 1675, column: 97, scope: !2813)
!3707 = !DILocation(line: 1675, column: 111, scope: !2813)
!3708 = !DILocation(line: 1675, column: 71, scope: !2813, atomGroup: 173, atomRank: 2)
!3709 = !DILocation(line: 0, scope: !2813)
!3710 = !DILocalVariable(name: "a", arg: 1, scope: !3711, file: !3712, line: 7, type: !127)
!3711 = distinct !DISubprogram(name: "MD_MulDiv", scope: !3712, file: !3712, line: 7, type: !2323, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !3713, keyInstructions: true)
!3712 = !DIFile(filename: "port/include/mod_damage_safe.h", directory: "/tmp/bt3-pc-scratch-v1/finales-poder")
!3713 = !{!3710, !3714, !3715}
!3714 = !DILocalVariable(name: "b", arg: 2, scope: !3711, file: !3712, line: 7, type: !127)
!3715 = !DILocalVariable(name: "divisor", arg: 3, scope: !3711, file: !3712, line: 7, type: !127)
!3716 = !DILocation(line: 0, scope: !3711, inlinedAt: !3717)
!3717 = distinct !DILocation(line: 1675, column: 153, scope: !2813)
!3718 = !DILocation(line: 7, column: 71, scope: !3711, inlinedAt: !3717)
!3719 = !DILocation(line: 7, column: 84, scope: !3711, inlinedAt: !3717)
!3720 = !DILocation(line: 7, column: 83, scope: !3711, inlinedAt: !3717)
!3721 = !DILocation(line: 7, column: 85, scope: !3711, inlinedAt: !3717)
!3722 = !DILocalVariable(name: "v", arg: 1, scope: !3723, file: !3712, line: 5, type: !133)
!3723 = distinct !DISubprogram(name: "MD_Clamp", scope: !3712, file: !3712, line: 5, type: !3724, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !3726, keyInstructions: true)
!3724 = !DISubroutineType(types: !3725)
!3725 = !{!127, !133}
!3726 = !{!3722}
!3727 = !DILocation(line: 0, scope: !3723, inlinedAt: !3728)
!3728 = distinct !DILocation(line: 7, column: 62, scope: !3711, inlinedAt: !3717)
!3729 = !DILocation(line: 5, column: 41, scope: !3723, inlinedAt: !3728, atomGroup: 2, atomRank: 1)
!3730 = !DILocation(line: 0, scope: !2810)
!3731 = !DILocalVariable(name: "a", arg: 1, scope: !3732, file: !3712, line: 6, type: !127)
!3732 = distinct !DISubprogram(name: "MD_Add", scope: !3712, file: !3712, line: 6, type: !536, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !3733, keyInstructions: true)
!3733 = !{!3731, !3734}
!3734 = !DILocalVariable(name: "b", arg: 2, scope: !3732, file: !3712, line: 6, type: !127)
!3735 = !DILocation(line: 0, scope: !3732, inlinedAt: !3736)
!3736 = distinct !DILocation(line: 1675, column: 219, scope: !2810)
!3737 = !DILocation(line: 0, scope: !3723, inlinedAt: !3738)
!3738 = distinct !DILocation(line: 6, column: 39, scope: !3732, inlinedAt: !3736)
!3739 = !DILocation(line: 5, column: 41, scope: !3723, inlinedAt: !3738, atomGroup: 2, atomRank: 1)
!3740 = !DILocation(line: 1676, column: 13, scope: !2811, atomGroup: 176, atomRank: 1)
!3741 = !DILocation(line: 1678, column: 28, scope: !3742)
!3742 = distinct !DILexicalBlock(scope: !2811, file: !158, line: 1678, column: 17)
!3743 = !DILocation(line: 1678, column: 17, scope: !3742, atomGroup: 177, atomRank: 2)
!3744 = !DILocation(line: 1678, column: 17, scope: !3742, atomGroup: 177, atomRank: 1)
!3745 = !DILocation(line: 1680, column: 41, scope: !3746)
!3746 = distinct !DILexicalBlock(scope: !3747, file: !158, line: 1679, column: 57)
!3747 = distinct !DILexicalBlock(scope: !3748, file: !158, line: 1679, column: 21)
!3748 = distinct !DILexicalBlock(scope: !3742, file: !158, line: 1678, column: 34)
!3749 = !DILocation(line: 0, scope: !3732, inlinedAt: !3750)
!3750 = distinct !DILocation(line: 1680, column: 27, scope: !3746)
!3751 = !DILocation(line: 0, scope: !3723, inlinedAt: !3752)
!3752 = distinct !DILocation(line: 6, column: 39, scope: !3732, inlinedAt: !3750)
!3753 = !DILocation(line: 5, column: 41, scope: !3723, inlinedAt: !3752, atomGroup: 2, atomRank: 1)
!3754 = !DILocation(line: 1681, column: 17, scope: !3746)
!3755 = !DILocation(line: 1685, column: 9, scope: !2806, atomGroup: 182, atomRank: 1)
!3756 = !DILocation(line: 1688, column: 13, scope: !3757, atomGroup: 184, atomRank: 1)
!3757 = distinct !DILexicalBlock(scope: !2806, file: !158, line: 1685, column: 23)
!3758 = !DILocation(line: 1691, column: 13, scope: !3757, atomGroup: 186, atomRank: 1)
!3759 = !DILocation(line: 1693, column: 36, scope: !3757)
!3760 = !DILocation(line: 1693, column: 29, scope: !3757, atomGroup: 187, atomRank: 2)
!3761 = !DILocation(line: 1694, column: 13, scope: !3757, atomGroup: 188, atomRank: 1)
!3762 = !DILocation(line: 1696, column: 52, scope: !2806)
!3763 = !DILocation(line: 1696, column: 9, scope: !2806)
!3764 = !DILocation(line: 1701, column: 84, scope: !3765)
!3765 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1701, column: 5)
!3766 = !DILocation(line: 1701, column: 94, scope: !3765)
!3767 = !DILocation(line: 1701, column: 55, scope: !3765)
!3768 = !DILocation(line: 1703, column: 10, scope: !2819)
!3769 = !DILocation(line: 1703, column: 10, scope: !2819, atomGroup: 190, atomRank: 2)
!3770 = !DILocation(line: 1703, column: 9, scope: !2819, atomGroup: 190, atomRank: 1)
!3771 = !DILocation(line: 1704, column: 35, scope: !2817, atomGroup: 191, atomRank: 2)
!3772 = !DILocation(line: 0, scope: !2817)
!3773 = !DILocation(line: 1704, column: 88, scope: !2817)
!3774 = !DILocation(line: 1705, column: 5, scope: !2818)
!3775 = !DILocation(line: 1706, column: 20, scope: !2745)
!3776 = !DILocation(line: 1706, column: 10, scope: !2745)
!3777 = !DILocation(line: 1706, column: 17, scope: !2745)
!3778 = !DILocation(line: 1706, column: 17, scope: !2745, atomGroup: 193, atomRank: 2)
!3779 = !DILocation(line: 1707, column: 21, scope: !3780, atomGroup: 194, atomRank: 1)
!3780 = distinct !DILexicalBlock(scope: !2745, file: !158, line: 1707, column: 9)
!3781 = !DILocation(line: 1710, column: 5, scope: !2745)
!3782 = !DILocation(line: 1711, column: 27, scope: !2745)
!3783 = !DILocation(line: 1711, column: 52, scope: !2745)
!3784 = !DILocation(line: 1711, column: 5, scope: !2745)
!3785 = !DILocation(line: 1712, column: 1, scope: !2745)
!3786 = !DILocation(line: 1712, column: 1, scope: !2745, atomGroup: 196, atomRank: 1)
!3787 = !DISubprogram(name: "BtlOpp_GetYaw", scope: !158, file: !158, line: 73, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3788 = !DISubprogram(name: "BtlAtk_GetReactionD", scope: !158, file: !158, line: 110, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3789 = !DISubprogram(name: "BtlAtk_GetReactionE", scope: !158, file: !158, line: 111, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3790 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !158, file: !158, line: 82, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3791 = !DISubprogram(name: "BtlAtk_GetReactionC", scope: !158, file: !158, line: 109, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3792 = !DISubprogram(name: "BtlAtk_GetReactionG", scope: !158, file: !158, line: 114, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3793 = !DISubprogram(name: "BtlAct_TestPoweredSkill", scope: !158, file: !158, line: 84, type: !373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3794 = !DISubprogram(name: "BtlAtk_GetUnk2C", scope: !158, file: !158, line: 130, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3795 = !DISubprogram(name: "BtlAtk_GetReactionB", scope: !158, file: !158, line: 108, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3796 = !DISubprogram(name: "BtlObjAnim_QueryEvent", scope: !158, file: !158, line: 144, type: !3797, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3797 = !DISubroutineType(types: !3798)
!3798 = !{!161, !371, !3799, !161, !161}
!3799 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !129, line: 20, baseType: !764)
!3800 = !DISubprogram(name: "BtlAtk_GetReaction", scope: !158, file: !158, line: 107, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3801 = !DISubprogram(name: "BtlAtk_GetReactionF", scope: !158, file: !158, line: 113, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3802 = !DISubprogram(name: "Port_StoryPunchArmor", scope: !158, file: !158, line: 1519, type: !748, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3803 = !DISubprogram(name: "BtlAtk_GetPushOnHit", scope: !158, file: !158, line: 115, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3804 = !DISubprogram(name: "Port_GrabRecoil", scope: !3805, file: !3805, line: 6, type: !3806, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3805 = !DIFile(filename: "port/include/mod_grab_interrupt.h", directory: "/tmp/bt3-pc-scratch-v1/finales-poder")
!3806 = !DISubroutineType(types: !3807)
!3807 = !{null, !127, !127, !127, !130}
!3808 = !DISubprogram(name: "BtlAtk_GetReactionSub", scope: !158, file: !158, line: 112, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3809 = !DISubprogram(name: "BtlChar_TestMemberUnk70", scope: !158, file: !158, line: 57, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3810 = !DISubprogram(name: "BtlParam_GetHitReactScale", scope: !158, file: !158, line: 136, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3811 = !DISubprogram(name: "BtlAtk_GetHitFxKind", scope: !158, file: !158, line: 123, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3812 = !DISubprogram(name: "BtlAtk_GetShakePower", scope: !158, file: !158, line: 119, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3813 = !DISubprogram(name: "BtlAtk_GetShakeTime", scope: !158, file: !158, line: 120, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3814 = !DISubprogram(name: "BtlMove_AimVerticalAtOpponent", scope: !158, file: !158, line: 77, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3815 = !DISubprogram(name: "BtlAtk_GetLaunchAngleA", scope: !158, file: !158, line: 117, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3816 = !DISubprogram(name: "BtlAtk_GetLaunchAngleB", scope: !158, file: !158, line: 118, type: !670, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3817 = !DISubprogram(name: "BtlAtk_GetDamage", scope: !158, file: !158, line: 102, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3818 = !DISubprogram(name: "BtlUtil_Clamp", scope: !158, file: !158, line: 149, type: !3819, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3819 = !DISubroutineType(types: !3820)
!3820 = !{!161, !161, !161, !161}
!3821 = !DISubprogram(name: "Port_StoryAttackContact", scope: !158, file: !158, line: 1701, type: !3822, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3822 = !DISubroutineType(types: !3823)
!3823 = !{null, !127, !127, !127}
!3824 = !DISubprogram(name: "BtlAtk_GetKiGain", scope: !158, file: !158, line: 104, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3825 = !DISubprogram(name: "BtlMember_AddKi", scope: !158, file: !158, line: 91, type: !530, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3826 = !DISubprogram(name: "BtlAtk_GetUnk10", scope: !158, file: !158, line: 106, type: !314, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3827 = !DISubprogram(name: "BtlChar_RaiseFirstClash", scope: !158, file: !158, line: 67, type: !1886, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3828 = !DISubprogram(name: "BtlChar_AddStageTimer", scope: !158, file: !158, line: 66, type: !3829, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3829 = !DISubroutineType(types: !3830)
!3830 = !{null, !191}
!3831 = distinct !DISubprogram(name: "BtlColl_Update", scope: !158, file: !158, line: 1725, type: !2335, scopeLine: 1725, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !3832, keyInstructions: true)
!3832 = !{!3833, !3834}
!3833 = !DILocalVariable(name: "i", scope: !3831, file: !158, line: 1726, type: !161)
!3834 = !DILocalVariable(name: "chr", scope: !3831, file: !158, line: 1727, type: !542)
!3835 = !DILocation(line: 0, scope: !3831)
!3836 = !DILocation(line: 1729, column: 21, scope: !3837)
!3837 = distinct !DILexicalBlock(scope: !3831, file: !158, line: 1729, column: 5)
!3838 = !DILocation(line: 1729, column: 19, scope: !3837, atomGroup: 461, atomRank: 1)
!3839 = !DILocation(line: 1729, column: 5, scope: !3831, atomGroup: 462, atomRank: 1)
!3840 = !DILocation(line: 1730, column: 27, scope: !3841)
!3841 = distinct !DILexicalBlock(scope: !3837, file: !158, line: 1729, column: 46)
!3842 = !DILocation(line: 1730, column: 9, scope: !3841)
!3843 = !DILocation(line: 1729, column: 42, scope: !3837, atomGroup: 4, atomRank: 2)
!3844 = !DILocation(line: 1729, column: 19, scope: !3837, atomGroup: 2, atomRank: 1)
!3845 = !DILocation(line: 1729, column: 5, scope: !3831, atomGroup: 3, atomRank: 1)
!3846 = distinct !{!3846, !3847, !3848}
!3847 = !DILocation(line: 1729, column: 5, scope: !3831)
!3848 = !DILocation(line: 1731, column: 5, scope: !3831)
!3849 = !DILocation(line: 1732, column: 9, scope: !3850)
!3850 = distinct !DILexicalBlock(scope: !3831, file: !158, line: 1732, column: 9)
!3851 = !DILocation(line: 1732, column: 9, scope: !3850, atomGroup: 6, atomRank: 2)
!3852 = !DILocation(line: 1732, column: 9, scope: !3850, atomGroup: 6, atomRank: 1)
!3853 = !DILocation(line: 1735, column: 10, scope: !3854)
!3854 = distinct !DILexicalBlock(scope: !3831, file: !158, line: 1735, column: 9)
!3855 = !DILocation(line: 1735, column: 10, scope: !3854, atomGroup: 8, atomRank: 2)
!3856 = !DILocation(line: 1735, column: 9, scope: !3854, atomGroup: 8, atomRank: 1)
!3857 = !DILocation(line: 1736, column: 9, scope: !3858)
!3858 = distinct !DILexicalBlock(scope: !3854, file: !158, line: 1735, column: 30)
!3859 = !DILocation(line: 1737, column: 25, scope: !3860)
!3860 = distinct !DILexicalBlock(scope: !3858, file: !158, line: 1737, column: 9)
!3861 = !DILocation(line: 1737, column: 23, scope: !3860, atomGroup: 463, atomRank: 1)
!3862 = !DILocation(line: 1737, column: 9, scope: !3858, atomGroup: 464, atomRank: 1)
!3863 = !DILocation(line: 1738, column: 19, scope: !3864, atomGroup: 12, atomRank: 3)
!3864 = distinct !DILexicalBlock(scope: !3860, file: !158, line: 1737, column: 50)
!3865 = !DILocalVariable(name: "chr", arg: 1, scope: !3866, file: !158, line: 1750, type: !162)
!3866 = distinct !DISubprogram(name: "BtlColl_UpdateFrozen", scope: !158, file: !158, line: 1750, type: !1886, scopeLine: 1750, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !3867, keyInstructions: true)
!3867 = !{!3865}
!3868 = !DILocation(line: 0, scope: !3866, inlinedAt: !3869)
!3869 = distinct !DILocation(line: 1739, column: 13, scope: !3864)
!3870 = !DILocation(line: 1751, column: 17, scope: !3866, inlinedAt: !3869)
!3871 = !DILocation(line: 1751, column: 24, scope: !3866, inlinedAt: !3869, atomGroup: 1, atomRank: 1)
!3872 = !DILocation(line: 1740, column: 13, scope: !3864)
!3873 = !DILocation(line: 1737, column: 46, scope: !3860, atomGroup: 13, atomRank: 2)
!3874 = !DILocation(line: 1737, column: 23, scope: !3860, atomGroup: 10, atomRank: 1)
!3875 = !DILocation(line: 1737, column: 9, scope: !3858, atomGroup: 11, atomRank: 1)
!3876 = distinct !{!3876, !3877, !3878}
!3877 = !DILocation(line: 1737, column: 9, scope: !3858)
!3878 = !DILocation(line: 1741, column: 9, scope: !3858)
!3879 = !DILocation(line: 1742, column: 9, scope: !3858)
!3880 = !DILocation(line: 1743, column: 25, scope: !3881)
!3881 = distinct !DILexicalBlock(scope: !3858, file: !158, line: 1743, column: 9)
!3882 = !DILocation(line: 1743, column: 23, scope: !3881, atomGroup: 465, atomRank: 1)
!3883 = !DILocation(line: 1743, column: 9, scope: !3858, atomGroup: 466, atomRank: 1)
!3884 = !DILocation(line: 1744, column: 29, scope: !3885)
!3885 = distinct !DILexicalBlock(scope: !3881, file: !158, line: 1743, column: 50)
!3886 = !DILocation(line: 1744, column: 13, scope: !3885)
!3887 = !DILocation(line: 1743, column: 46, scope: !3881, atomGroup: 18, atomRank: 2)
!3888 = !DILocation(line: 1743, column: 23, scope: !3881, atomGroup: 16, atomRank: 1)
!3889 = !DILocation(line: 1743, column: 9, scope: !3858, atomGroup: 17, atomRank: 1)
!3890 = distinct !{!3890, !3891, !3892}
!3891 = !DILocation(line: 1743, column: 9, scope: !3858)
!3892 = !DILocation(line: 1745, column: 9, scope: !3858)
!3893 = !DILocation(line: 1747, column: 1, scope: !3831, atomGroup: 20, atomRank: 1)
!3894 = !DILocation(line: 0, scope: !3866)
!3895 = !DILocation(line: 1751, column: 17, scope: !3866)
!3896 = !DILocation(line: 1751, column: 24, scope: !3866, atomGroup: 1, atomRank: 1)
!3897 = !DILocation(line: 1752, column: 1, scope: !3866, atomGroup: 2, atomRank: 1)
!3898 = !DISubprogram(name: "Battle_GetMode", scope: !158, file: !158, line: 1276, type: !850, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3899 = !DISubprogram(name: "BtlSeq_GetState", scope: !158, file: !158, line: 1276, type: !850, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3900 = !DISubprogram(name: "Port_VanishPathsReady", scope: !158, file: !158, line: 1276, type: !850, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3901 = !DISubprogram(name: "BtlCharApi_GetPos", scope: !158, file: !158, line: 1382, type: !3902, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3902 = !DISubroutineType(types: !3903)
!3903 = !{null, !161, !740}
!3904 = !DISubprogram(name: "Port_sqrtf", scope: !3905, file: !3905, line: 11, type: !3906, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3905 = !DIFile(filename: "port/include/port_libm.h", directory: "/tmp/bt3-pc-scratch-v1/finales-poder")
!3906 = !DISubroutineType(types: !3907)
!3907 = !{!130, !130}
!3908 = !DISubprogram(name: "BtlCharApi_GetGroundY", scope: !158, file: !158, line: 1383, type: !735, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3909 = distinct !DISubprogram(name: "Blood_Color", scope: !2, file: !2, line: 105, type: !3910, scopeLine: 105, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !123, retainedNodes: !3913, keyInstructions: true)
!3910 = !DISubroutineType(types: !3911)
!3911 = !{null, !127, !3912, !3912, !3912}
!3912 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !127, size: 64)
!3913 = !{!3914, !3915, !3916, !3917, !3918, !3919, !3920, !3921}
!3914 = !DILocalVariable(name: "chara", arg: 1, scope: !3909, file: !2, line: 105, type: !127)
!3915 = !DILocalVariable(name: "r", arg: 2, scope: !3909, file: !2, line: 105, type: !3912)
!3916 = !DILocalVariable(name: "g", arg: 3, scope: !3909, file: !2, line: 105, type: !3912)
!3917 = !DILocalVariable(name: "b", arg: 4, scope: !3909, file: !2, line: 105, type: !3912)
!3918 = !DILocalVariable(name: "n", scope: !3909, file: !2, line: 106, type: !3202)
!3919 = !DILocalVariable(name: "R", scope: !3909, file: !2, line: 107, type: !127)
!3920 = !DILocalVariable(name: "G", scope: !3909, file: !2, line: 107, type: !127)
!3921 = !DILocalVariable(name: "B", scope: !3909, file: !2, line: 107, type: !127)
!3922 = !DILocation(line: 0, scope: !3909)
!3923 = !DILocation(line: 106, column: 21, scope: !3909, atomGroup: 1, atomRank: 2)
!3924 = !DILocation(line: 108, column: 11, scope: !3925, atomGroup: 5, atomRank: 2)
!3925 = distinct !DILexicalBlock(scope: !3909, file: !2, line: 108, column: 9)
!3926 = !DILocation(line: 108, column: 11, scope: !3925, atomGroup: 5, atomRank: 1)
!3927 = !DILocation(line: 0, scope: !3214, inlinedAt: !3928)
!3928 = distinct !DILocation(line: 109, column: 13, scope: !3929)
!3929 = distinct !DILexicalBlock(scope: !3930, file: !2, line: 109, column: 13)
!3930 = distinct !DILexicalBlock(scope: !3925, file: !2, line: 108, column: 26)
!3931 = !DILocation(line: 41, column: 31, scope: !3932, inlinedAt: !3928)
!3932 = distinct !DILexicalBlock(scope: !3214, file: !2, line: 41, column: 9)
!3933 = !DILocation(line: 41, column: 37, scope: !3932, inlinedAt: !3928, atomGroup: 6, atomRank: 2)
!3934 = !DILocation(line: 41, column: 45, scope: !3932, inlinedAt: !3928, atomGroup: 6, atomRank: 1)
!3935 = !DILocation(line: 44, column: 35, scope: !3225, inlinedAt: !3928, atomGroup: 19, atomRank: 2)
!3936 = !DILocation(line: 44, column: 17, scope: !3225, inlinedAt: !3928)
!3937 = !DILocation(line: 44, column: 25, scope: !3225, inlinedAt: !3928, atomGroup: 10, atomRank: 1)
!3938 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !3928, atomGroup: 11, atomRank: 1)
!3939 = distinct !{!3939, !3940, !3941}
!3940 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !3928)
!3941 = !DILocation(line: 52, column: 5, scope: !3214, inlinedAt: !3928)
!3942 = !DILocation(line: 46, column: 25, scope: !3224, inlinedAt: !3928)
!3943 = !DILocation(line: 46, column: 22, scope: !3224, inlinedAt: !3928, atomGroup: 230, atomRank: 1)
!3944 = !DILocation(line: 0, scope: !3224, inlinedAt: !3928)
!3945 = !DILocation(line: 46, column: 60, scope: !3224, inlinedAt: !3928)
!3946 = !DILocation(line: 0, scope: !3241, inlinedAt: !3947)
!3947 = distinct !DILocation(line: 46, column: 48, scope: !3224, inlinedAt: !3928)
!3948 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3947, atomGroup: 2, atomRank: 1)
!3949 = !DILocation(line: 0, scope: !3241, inlinedAt: !3950)
!3950 = distinct !DILocation(line: 46, column: 91, scope: !3224, inlinedAt: !3928)
!3951 = !DILocation(line: 46, column: 88, scope: !3224, inlinedAt: !3928)
!3952 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3928, atomGroup: 15, atomRank: 1)
!3953 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3928, atomGroup: 350, atomRank: 2)
!3954 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3928, atomGroup: 350, atomRank: 1)
!3955 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3947, atomGroup: 351, atomRank: 1)
!3956 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3928, atomGroup: 353, atomRank: 1)
!3957 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3928, atomGroup: 356, atomRank: 2)
!3958 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3928, atomGroup: 356, atomRank: 1)
!3959 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3947, atomGroup: 357, atomRank: 1)
!3960 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3928, atomGroup: 359, atomRank: 1)
!3961 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3928, atomGroup: 362, atomRank: 2)
!3962 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3928, atomGroup: 362, atomRank: 1)
!3963 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3947, atomGroup: 363, atomRank: 1)
!3964 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3928, atomGroup: 365, atomRank: 1)
!3965 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3928, atomGroup: 368, atomRank: 2)
!3966 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3928, atomGroup: 368, atomRank: 1)
!3967 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3947, atomGroup: 369, atomRank: 1)
!3968 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3928, atomGroup: 371, atomRank: 1)
!3969 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3928, atomGroup: 374, atomRank: 2)
!3970 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3928, atomGroup: 374, atomRank: 1)
!3971 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3947, atomGroup: 375, atomRank: 1)
!3972 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3928, atomGroup: 377, atomRank: 1)
!3973 = !DILocation(line: 0, scope: !3214, inlinedAt: !3974)
!3974 = distinct !DILocation(line: 109, column: 39, scope: !3929)
!3975 = !DILocation(line: 44, column: 35, scope: !3225, inlinedAt: !3974, atomGroup: 19, atomRank: 2)
!3976 = !DILocation(line: 44, column: 17, scope: !3225, inlinedAt: !3974)
!3977 = !DILocation(line: 44, column: 25, scope: !3225, inlinedAt: !3974, atomGroup: 10, atomRank: 1)
!3978 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !3974, atomGroup: 11, atomRank: 1)
!3979 = distinct !{!3979, !3980, !3981}
!3980 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !3974)
!3981 = !DILocation(line: 52, column: 5, scope: !3214, inlinedAt: !3974)
!3982 = !DILocation(line: 46, column: 25, scope: !3224, inlinedAt: !3974)
!3983 = !DILocation(line: 46, column: 22, scope: !3224, inlinedAt: !3974, atomGroup: 230, atomRank: 1)
!3984 = !DILocation(line: 0, scope: !3224, inlinedAt: !3974)
!3985 = !DILocation(line: 46, column: 60, scope: !3224, inlinedAt: !3974)
!3986 = !DILocation(line: 0, scope: !3241, inlinedAt: !3987)
!3987 = distinct !DILocation(line: 46, column: 48, scope: !3224, inlinedAt: !3974)
!3988 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3987, atomGroup: 2, atomRank: 1)
!3989 = !DILocation(line: 0, scope: !3241, inlinedAt: !3990)
!3990 = distinct !DILocation(line: 46, column: 91, scope: !3224, inlinedAt: !3974)
!3991 = !DILocation(line: 46, column: 88, scope: !3224, inlinedAt: !3974)
!3992 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3974, atomGroup: 15, atomRank: 1)
!3993 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3974, atomGroup: 380, atomRank: 2)
!3994 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3974, atomGroup: 380, atomRank: 1)
!3995 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3987, atomGroup: 381, atomRank: 1)
!3996 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3974, atomGroup: 383, atomRank: 1)
!3997 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3974, atomGroup: 386, atomRank: 2)
!3998 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3974, atomGroup: 386, atomRank: 1)
!3999 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3987, atomGroup: 387, atomRank: 1)
!4000 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3974, atomGroup: 389, atomRank: 1)
!4001 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3974, atomGroup: 392, atomRank: 2)
!4002 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3974, atomGroup: 392, atomRank: 1)
!4003 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3987, atomGroup: 393, atomRank: 1)
!4004 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3974, atomGroup: 395, atomRank: 1)
!4005 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3974, atomGroup: 398, atomRank: 2)
!4006 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3974, atomGroup: 398, atomRank: 1)
!4007 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3987, atomGroup: 399, atomRank: 1)
!4008 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3974, atomGroup: 401, atomRank: 1)
!4009 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !3974, atomGroup: 404, atomRank: 2)
!4010 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !3974, atomGroup: 404, atomRank: 1)
!4011 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !3987, atomGroup: 405, atomRank: 1)
!4012 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !3974, atomGroup: 407, atomRank: 1)
!4013 = !DILocation(line: 0, scope: !3214, inlinedAt: !4014)
!4014 = distinct !DILocation(line: 109, column: 65, scope: !3929)
!4015 = !DILocation(line: 44, column: 35, scope: !3225, inlinedAt: !4014, atomGroup: 19, atomRank: 2)
!4016 = !DILocation(line: 44, column: 17, scope: !3225, inlinedAt: !4014)
!4017 = !DILocation(line: 44, column: 25, scope: !3225, inlinedAt: !4014, atomGroup: 10, atomRank: 1)
!4018 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !4014, atomGroup: 11, atomRank: 1)
!4019 = distinct !{!4019, !4020, !4021}
!4020 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !4014)
!4021 = !DILocation(line: 52, column: 5, scope: !3214, inlinedAt: !4014)
!4022 = !DILocation(line: 46, column: 25, scope: !3224, inlinedAt: !4014)
!4023 = !DILocation(line: 46, column: 22, scope: !3224, inlinedAt: !4014, atomGroup: 230, atomRank: 1)
!4024 = !DILocation(line: 0, scope: !3224, inlinedAt: !4014)
!4025 = !DILocation(line: 46, column: 60, scope: !3224, inlinedAt: !4014)
!4026 = !DILocation(line: 0, scope: !3241, inlinedAt: !4027)
!4027 = distinct !DILocation(line: 46, column: 48, scope: !3224, inlinedAt: !4014)
!4028 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !4027, atomGroup: 2, atomRank: 1)
!4029 = !DILocation(line: 0, scope: !3241, inlinedAt: !4030)
!4030 = distinct !DILocation(line: 46, column: 91, scope: !3224, inlinedAt: !4014)
!4031 = !DILocation(line: 46, column: 88, scope: !3224, inlinedAt: !4014)
!4032 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !4014, atomGroup: 15, atomRank: 1)
!4033 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !4014, atomGroup: 410, atomRank: 2)
!4034 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !4014, atomGroup: 410, atomRank: 1)
!4035 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !4027, atomGroup: 411, atomRank: 1)
!4036 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !4014, atomGroup: 413, atomRank: 1)
!4037 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !4014, atomGroup: 416, atomRank: 2)
!4038 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !4014, atomGroup: 416, atomRank: 1)
!4039 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !4027, atomGroup: 417, atomRank: 1)
!4040 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !4014, atomGroup: 419, atomRank: 1)
!4041 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !4014, atomGroup: 422, atomRank: 2)
!4042 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !4014, atomGroup: 422, atomRank: 1)
!4043 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !4027, atomGroup: 423, atomRank: 1)
!4044 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !4014, atomGroup: 425, atomRank: 1)
!4045 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !4014, atomGroup: 428, atomRank: 2)
!4046 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !4014, atomGroup: 428, atomRank: 1)
!4047 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !4027, atomGroup: 429, atomRank: 1)
!4048 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !4014, atomGroup: 431, atomRank: 1)
!4049 = !DILocation(line: 0, scope: !3214, inlinedAt: !4050)
!4050 = distinct !DILocation(line: 109, column: 90, scope: !3929)
!4051 = !DILocation(line: 44, column: 35, scope: !3225, inlinedAt: !4050, atomGroup: 19, atomRank: 2)
!4052 = !DILocation(line: 44, column: 17, scope: !3225, inlinedAt: !4050)
!4053 = !DILocation(line: 44, column: 25, scope: !3225, inlinedAt: !4050, atomGroup: 10, atomRank: 1)
!4054 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !4050, atomGroup: 11, atomRank: 1)
!4055 = distinct !{!4055, !4056, !4057}
!4056 = !DILocation(line: 44, column: 5, scope: !3214, inlinedAt: !4050)
!4057 = !DILocation(line: 52, column: 5, scope: !3214, inlinedAt: !4050)
!4058 = !DILocation(line: 46, column: 25, scope: !3224, inlinedAt: !4050)
!4059 = !DILocation(line: 46, column: 22, scope: !3224, inlinedAt: !4050, atomGroup: 230, atomRank: 1)
!4060 = !DILocation(line: 0, scope: !3224, inlinedAt: !4050)
!4061 = !DILocation(line: 46, column: 60, scope: !3224, inlinedAt: !4050)
!4062 = !DILocation(line: 0, scope: !3241, inlinedAt: !4063)
!4063 = distinct !DILocation(line: 46, column: 48, scope: !3224, inlinedAt: !4050)
!4064 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !4063, atomGroup: 2, atomRank: 1)
!4065 = !DILocation(line: 0, scope: !3241, inlinedAt: !4066)
!4066 = distinct !DILocation(line: 46, column: 91, scope: !3224, inlinedAt: !4050)
!4067 = !DILocation(line: 46, column: 88, scope: !3224, inlinedAt: !4050)
!4068 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !4050, atomGroup: 15, atomRank: 1)
!4069 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !4050, atomGroup: 434, atomRank: 2)
!4070 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !4050, atomGroup: 434, atomRank: 1)
!4071 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !4063, atomGroup: 435, atomRank: 1)
!4072 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !4050, atomGroup: 437, atomRank: 1)
!4073 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !4050, atomGroup: 440, atomRank: 2)
!4074 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !4050, atomGroup: 440, atomRank: 1)
!4075 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !4063, atomGroup: 441, atomRank: 1)
!4076 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !4050, atomGroup: 443, atomRank: 1)
!4077 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !4050, atomGroup: 446, atomRank: 2)
!4078 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !4050, atomGroup: 446, atomRank: 1)
!4079 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !4063, atomGroup: 447, atomRank: 1)
!4080 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !4050, atomGroup: 449, atomRank: 1)
!4081 = !DILocation(line: 46, column: 37, scope: !3224, inlinedAt: !4050, atomGroup: 452, atomRank: 2)
!4082 = !DILocation(line: 46, column: 45, scope: !3224, inlinedAt: !4050, atomGroup: 452, atomRank: 1)
!4083 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !4063, atomGroup: 453, atomRank: 1)
!4084 = !DILocation(line: 46, column: 9, scope: !3224, inlinedAt: !4050, atomGroup: 455, atomRank: 1)
!4085 = !DILocation(line: 110, column: 13, scope: !3929)
!4086 = !DILocation(line: 110, column: 13, scope: !3929, atomGroup: 10, atomRank: 2)
!4087 = !DILocation(line: 109, column: 112, scope: !3929, atomGroup: 10, atomRank: 1)
!4088 = !DILocation(line: 112, column: 20, scope: !4089)
!4089 = distinct !DILexicalBlock(scope: !3929, file: !2, line: 112, column: 20)
!4090 = !DILocation(line: 112, column: 20, scope: !4089, atomGroup: 14, atomRank: 2)
!4091 = !DILocation(line: 112, column: 20, scope: !4089, atomGroup: 14, atomRank: 1)
!4092 = !DILocation(line: 114, column: 20, scope: !4093)
!4093 = distinct !DILexicalBlock(scope: !4089, file: !2, line: 114, column: 20)
!4094 = !DILocation(line: 114, column: 20, scope: !4093, atomGroup: 18, atomRank: 2)
!4095 = !DILocation(line: 114, column: 20, scope: !4093, atomGroup: 18, atomRank: 1)
!4096 = !DILocation(line: 116, column: 20, scope: !4097)
!4097 = distinct !DILexicalBlock(scope: !4093, file: !2, line: 116, column: 20)
!4098 = !DILocation(line: 116, column: 20, scope: !4097, atomGroup: 22, atomRank: 2)
!4099 = !DILocation(line: 116, column: 20, scope: !4097, atomGroup: 22, atomRank: 1)
!4100 = !DILocation(line: 118, column: 20, scope: !4101)
!4101 = distinct !DILexicalBlock(scope: !4097, file: !2, line: 118, column: 20)
!4102 = !DILocation(line: 118, column: 20, scope: !4101, atomGroup: 26, atomRank: 2)
!4103 = !DILocation(line: 118, column: 44, scope: !4101, atomGroup: 26, atomRank: 1)
!4104 = !DILocation(line: 118, column: 47, scope: !4101)
!4105 = !DILocation(line: 118, column: 47, scope: !4101, atomGroup: 27, atomRank: 2)
!4106 = !DILocation(line: 118, column: 71, scope: !4101, atomGroup: 27, atomRank: 1)
!4107 = !DILocation(line: 118, column: 74, scope: !4101)
!4108 = !DILocation(line: 118, column: 74, scope: !4101, atomGroup: 28, atomRank: 2)
!4109 = !DILocation(line: 118, column: 95, scope: !4101, atomGroup: 28, atomRank: 1)
!4110 = !DILocation(line: 118, column: 98, scope: !4101)
!4111 = !DILocation(line: 118, column: 98, scope: !4101, atomGroup: 29, atomRank: 2)
!4112 = !DILocation(line: 118, column: 121, scope: !4101, atomGroup: 29, atomRank: 1)
!4113 = !DILocation(line: 119, column: 20, scope: !4101)
!4114 = !DILocation(line: 119, column: 20, scope: !4101, atomGroup: 30, atomRank: 2)
!4115 = !DILocation(line: 119, column: 47, scope: !4101, atomGroup: 30, atomRank: 1)
!4116 = !DILocation(line: 119, column: 50, scope: !4101)
!4117 = !DILocation(line: 119, column: 50, scope: !4101, atomGroup: 31, atomRank: 2)
!4118 = !DILocation(line: 119, column: 71, scope: !4101, atomGroup: 31, atomRank: 1)
!4119 = !DILocation(line: 119, column: 74, scope: !4101)
!4120 = !DILocation(line: 119, column: 74, scope: !4101, atomGroup: 32, atomRank: 2)
!4121 = !DILocation(line: 119, column: 97, scope: !4101, atomGroup: 32, atomRank: 1)
!4122 = !DILocation(line: 120, column: 20, scope: !4101)
!4123 = !DILocation(line: 120, column: 20, scope: !4101, atomGroup: 33, atomRank: 2)
!4124 = !DILocation(line: 120, column: 41, scope: !4101, atomGroup: 33, atomRank: 1)
!4125 = !DILocation(line: 120, column: 44, scope: !4101)
!4126 = !DILocation(line: 120, column: 44, scope: !4101, atomGroup: 34, atomRank: 2)
!4127 = !DILocation(line: 120, column: 67, scope: !4101, atomGroup: 34, atomRank: 1)
!4128 = !DILocation(line: 121, column: 20, scope: !4101)
!4129 = !DILocation(line: 121, column: 20, scope: !4101, atomGroup: 35, atomRank: 2)
!4130 = !DILocation(line: 121, column: 42, scope: !4101, atomGroup: 35, atomRank: 1)
!4131 = !DILocation(line: 121, column: 45, scope: !4101)
!4132 = !DILocation(line: 121, column: 45, scope: !4101, atomGroup: 36, atomRank: 2)
!4133 = !DILocation(line: 121, column: 67, scope: !4101, atomGroup: 36, atomRank: 1)
!4134 = !DILocation(line: 121, column: 70, scope: !4101)
!4135 = !DILocation(line: 121, column: 70, scope: !4101, atomGroup: 37, atomRank: 2)
!4136 = !DILocation(line: 121, column: 90, scope: !4101, atomGroup: 37, atomRank: 1)
!4137 = !DILocation(line: 121, column: 93, scope: !4101)
!4138 = !DILocation(line: 121, column: 93, scope: !4101, atomGroup: 38, atomRank: 2)
!4139 = !DILocation(line: 121, column: 113, scope: !4101, atomGroup: 38, atomRank: 1)
!4140 = !DILocation(line: 121, column: 116, scope: !4101)
!4141 = !DILocation(line: 121, column: 116, scope: !4101, atomGroup: 39, atomRank: 2)
!4142 = !DILocation(line: 121, column: 113, scope: !4101, atomGroup: 39, atomRank: 1)
!4143 = !DILocation(line: 123, column: 9, scope: !4144)
!4144 = distinct !DILexicalBlock(scope: !4101, file: !2, line: 121, column: 139)
!4145 = !DILocation(line: 125, column: 17, scope: !4146, atomGroup: 44, atomRank: 1)
!4146 = distinct !DILexicalBlock(scope: !4147, file: !2, line: 125, column: 12)
!4147 = distinct !DILexicalBlock(scope: !3909, file: !2, line: 125, column: 9)
!4148 = !DILocation(line: 126, column: 17, scope: !4149, atomGroup: 46, atomRank: 1)
!4149 = distinct !DILexicalBlock(scope: !4150, file: !2, line: 126, column: 12)
!4150 = distinct !DILexicalBlock(scope: !3909, file: !2, line: 126, column: 9)
!4151 = !DILocation(line: 127, column: 17, scope: !4152, atomGroup: 48, atomRank: 1)
!4152 = distinct !DILexicalBlock(scope: !4153, file: !2, line: 127, column: 12)
!4153 = distinct !DILexicalBlock(scope: !3909, file: !2, line: 127, column: 9)
!4154 = !DILocation(line: 128, column: 1, scope: !3909, atomGroup: 49, atomRank: 1)
!4155 = !DISubprogram(name: "Port_Fx_SetTint", scope: !158, file: !158, line: 1392, type: !3822, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4156 = !DISubprogram(name: "Port_Fx_WorldSpit", scope: !158, file: !158, line: 1384, type: !4157, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4157 = !DISubroutineType(types: !4158)
!4158 = !{null, !4159, !4159, !127}
!4159 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4160, size: 64)
!4160 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !176)
!4161 = !DISubprogram(name: "Port_Fx_ResetTint", scope: !158, file: !158, line: 1392, type: !2335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4162 = !DISubprogram(name: "Port_CharaName", scope: !2, file: !2, line: 31, type: !4163, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4163 = !DISubroutineType(types: !4164)
!4164 = !{!3202, !127}
!4165 = !DILocation(line: 0, scope: !3214)
!4166 = !DILocation(line: 40, column: 5, scope: !3214)
!4167 = !DILocation(line: 40, column: 11, scope: !3214)
!4168 = !DILocation(line: 40, column: 5, scope: !3214, atomGroup: 2, atomRank: 1)
!4169 = !DILocation(line: 40, column: 19, scope: !3214, atomGroup: 4, atomRank: 2)
!4170 = !DILocation(line: 40, column: 5, scope: !3214, atomGroup: 3, atomRank: 1)
!4171 = distinct !{!4171, !4166, !4172}
!4172 = !DILocation(line: 40, column: 19, scope: !3214)
!4173 = !DILocation(line: 41, column: 31, scope: !3932)
!4174 = !DILocation(line: 41, column: 37, scope: !3932, atomGroup: 6, atomRank: 2)
!4175 = !DILocation(line: 41, column: 45, scope: !3932, atomGroup: 6, atomRank: 1)
!4176 = !DILocation(line: 44, column: 35, scope: !3225, atomGroup: 19, atomRank: 2)
!4177 = !DILocation(line: 44, column: 17, scope: !3225)
!4178 = !DILocation(line: 44, column: 25, scope: !3225, atomGroup: 10, atomRank: 1)
!4179 = !DILocation(line: 44, column: 5, scope: !3214, atomGroup: 11, atomRank: 1)
!4180 = distinct !{!4180, !4181, !4182}
!4181 = !DILocation(line: 44, column: 5, scope: !3214)
!4182 = !DILocation(line: 52, column: 5, scope: !3214)
!4183 = !DILocation(line: 46, column: 22, scope: !3224, atomGroup: 230, atomRank: 1)
!4184 = !DILocation(line: 0, scope: !3224)
!4185 = !DILocation(line: 46, column: 9, scope: !3224)
!4186 = !DILocation(line: 46, column: 25, scope: !3224)
!4187 = !DILocation(line: 46, column: 37, scope: !3224, atomGroup: 14, atomRank: 2)
!4188 = !DILocation(line: 46, column: 45, scope: !3224, atomGroup: 14, atomRank: 1)
!4189 = !DILocation(line: 46, column: 60, scope: !3224)
!4190 = !DILocation(line: 0, scope: !3241, inlinedAt: !4191)
!4191 = distinct !DILocation(line: 46, column: 48, scope: !3224)
!4192 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !4191, atomGroup: 2, atomRank: 1)
!4193 = !DILocation(line: 46, column: 118, scope: !3224)
!4194 = !DILocation(line: 46, column: 103, scope: !3224)
!4195 = !DILocation(line: 0, scope: !3241, inlinedAt: !4196)
!4196 = distinct !DILocation(line: 46, column: 91, scope: !3224)
!4197 = !DILocation(line: 34, column: 21, scope: !3241, inlinedAt: !4196, atomGroup: 2, atomRank: 1)
!4198 = !DILocation(line: 46, column: 88, scope: !3224)
!4199 = !DILocation(line: 46, column: 9, scope: !3224, atomGroup: 15, atomRank: 1)
!4200 = !DILocation(line: 47, column: 14, scope: !3309, atomGroup: 16, atomRank: 2)
!4201 = !DILocation(line: 46, column: 18, scope: !3224, atomGroup: 13, atomRank: 2)
!4202 = !DILocation(line: 46, column: 22, scope: !3224, atomGroup: 13, atomRank: 1)
!4203 = distinct !{!4203, !4185, !4204}
!4204 = !DILocation(line: 48, column: 9, scope: !3224)
!4205 = !DILocation(line: 49, column: 15, scope: !3315, atomGroup: 17, atomRank: 2)
!4206 = !DILocation(line: 54, column: 1, scope: !3214, atomGroup: 22, atomRank: 1)
