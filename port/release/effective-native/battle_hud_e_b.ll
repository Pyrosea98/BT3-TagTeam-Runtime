; ModuleID = '/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c'
source_filename = "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.HudPromptIconDef = type { i8, i8, i8, i8, i16, [6 x i8] }
%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.HudETex = type { [40 x i8], i32, [20 x i8] }
%struct.Ramp = type { i32, i32, float, float, float, float }
%struct.HudPromptIcon = type { i32, i32, i32, i32, i32, i32 }
%struct.HudESprite = type { i32, i16, i16, [4 x i16], [4 x i16], i8, i8, i8, i8 }
%struct.HudPromptPos = type { i32, i32 }
%struct.HudENode = type { %union.anon, float, float, float, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%union.anon = type { i32 }

@gHudPrompt = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@sHudPromptActionHint = internal unnamed_addr global [2 x i32] zeroinitializer, align 4, !dbg !13
@gHudPromptIconDefs = external global [16 x %struct.HudPromptIconDef], align 16
@gHudPromptIconDefs16 = external global [17 x %struct.HudPromptIconDef], align 16
@__const.HudPrompt_UpdateButton.tbl = private unnamed_addr constant [16 x i32] [i32 22, i32 21, i32 20, i32 23, i32 54, i32 55, i32 69, i32 70, i32 37, i32 43, i32 41, i32 39, i32 40, i32 44, i32 38, i32 42], align 16
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@gHudPromptCueDefs = external local_unnamed_addr global [4 x %struct.HudPromptIconDef], align 16
@sHudPromptName = internal global [2 x [160 x i16]] zeroinitializer, align 16, !dbg !19

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudPrompt_SetActionHint(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !196 {
    #dbg_value(i32 %0, !200, !DIExpression(), !202)
    #dbg_value(i32 %1, !201, !DIExpression(), !202)
  %3 = sext i32 %0 to i64, !dbg !203
  %4 = getelementptr inbounds i32, ptr @sHudPromptActionHint, i64 %3, !dbg !203
  store i32 %1, ptr %4, align 4, !dbg !204
  ret void, !dbg !205
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_UpdateRoot(ptr noundef %0) #1 !dbg !206 {
    #dbg_value(ptr %0, !211, !DIExpression(), !212)
  %2 = tail call ptr @Battle_GetWork() #11, !dbg !213
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 6640, !dbg !215
  %4 = load i64, ptr %3, align 8, !dbg !215
  %5 = and i64 %4, 256, !dbg !216
  %6 = icmp eq i64 %5, 0, !dbg !217
  %7 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !218
  br i1 %6, label %8, label %17, !dbg !219

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !220
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !220
  %11 = icmp eq i32 %10, 0, !dbg !221
  br i1 %11, label %12, label %17, !dbg !222

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 200, !dbg !223
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !225
  %15 = tail call i32 @Ramp_Step(ptr noundef %14) #11, !dbg !226
  %16 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !218
  br label %17, !dbg !227

17:                                               ; preds = %12, %8, %1
  %18 = phi ptr addrspace(271) [ %16, %12 ], [ %7, %8 ], [ %7, %1 ], !dbg !218
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 216, !dbg !228
  %20 = load float, ptr addrspace(271) %19, align 4, !dbg !228
  %21 = fmul float %20, -2.560000e+02, !dbg !229
  %22 = fptosi float %21 to i32, !dbg !218
  %23 = fmul float %20, 2.240000e+02, !dbg !230
  %24 = fptosi float %23 to i32, !dbg !231
  tail call void @HudNode_SetPos(ptr noundef %0, i32 noundef %22, i32 noundef %24) #11, !dbg !232
  ret void, !dbg !233
}

; Function Attrs: noimplicitfloat
declare !dbg !234 dso_local ptr @Battle_GetWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !392 dso_local i32 @Ramp_Step(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !396 dso_local void @HudNode_SetPos(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudPrompt_ClearIconMark(i32 noundef %0) local_unnamed_addr #3 !dbg !399 {
    #dbg_value(i32 %0, !403, !DIExpression(), !405)
  %2 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !406
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !407
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !407
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !408
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !408
  %7 = getelementptr inbounds %struct.HudETex, ptr addrspace(271) %6, i32 %0, !dbg !409
    #dbg_value(ptr addrspace(271) %7, !404, !DIExpression(), !405)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !410
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !411
  ret void, !dbg !412
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #4

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudPrompt_ClearIconMarks() local_unnamed_addr #5 !dbg !413 {
  %1 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !422
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !423
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !423
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !424
    #dbg_value(i32 %4, !417, !DIExpression(), !425)
    #dbg_value(i32 0, !418, !DIExpression(), !425)
  %5 = icmp sgt i32 %4, 0, !dbg !426
  br i1 %5, label %6, label %63, !dbg !427

6:                                                ; preds = %0
  %7 = and i32 %4, 3, !dbg !428
  %8 = icmp ult i32 %4, 4, !dbg !428
  br i1 %8, label %47, label %9, !dbg !428

9:                                                ; preds = %6
  %10 = and i32 %4, 2147483644, !dbg !428
  br label %11, !dbg !428

11:                                               ; preds = %11, %9
  %12 = phi i32 [ 0, %9 ], [ %42, %11 ]
  %13 = phi i32 [ 0, %9 ], [ %43, %11 ]
    #dbg_value(i32 %12, !418, !DIExpression(), !425)
  %14 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !429
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !430
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !430
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 16, !dbg !431
  %18 = load ptr addrspace(271), ptr addrspace(271) %17, align 4, !dbg !431
  %19 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %18, i32 %12, !dbg !432
    #dbg_value(ptr addrspace(271) %19, !419, !DIExpression(), !433)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 40, !dbg !434
  store i32 0, ptr addrspace(271) %20, align 4, !dbg !435
    #dbg_value(i32 %12, !418, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !425)
  %21 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !429
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !430
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !430
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !431
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !431
  %26 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %25, i32 %12, !dbg !436
    #dbg_value(ptr addrspace(271) %26, !419, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !433)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 104, !dbg !434
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !437
    #dbg_value(i32 %12, !418, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !425)
  %28 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !429
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 12, !dbg !430
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !430
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !431
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !431
  %33 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %32, i32 %12, !dbg !438
    #dbg_value(ptr addrspace(271) %33, !419, !DIExpression(DW_OP_plus_uconst, 128, DW_OP_stack_value), !433)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 168, !dbg !434
  store i32 0, ptr addrspace(271) %34, align 4, !dbg !439
    #dbg_value(i32 %12, !418, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !425)
  %35 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !429
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 12, !dbg !430
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !430
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 16, !dbg !431
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !431
  %40 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %39, i32 %12, !dbg !440
    #dbg_value(ptr addrspace(271) %40, !419, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !433)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 232, !dbg !434
  store i32 0, ptr addrspace(271) %41, align 4, !dbg !441
  %42 = add nuw nsw i32 %12, 4, !dbg !442
    #dbg_value(i32 %42, !418, !DIExpression(), !425)
  %43 = add i32 %13, 4, !dbg !443
  %44 = icmp eq i32 %43, %10, !dbg !443
  br i1 %44, label %45, label %11, !dbg !443, !llvm.loop !444

45:                                               ; preds = %11
  %46 = icmp eq i32 %7, 0, !dbg !428
  br i1 %46, label %63, label %47, !dbg !428

47:                                               ; preds = %45, %6
  %48 = phi i32 [ 0, %6 ], [ %42, %45 ]
  %49 = icmp ne i32 %7, 0, !dbg !446
  tail call void @llvm.assume(i1 %49), !dbg !446
  br label %50, !dbg !446

50:                                               ; preds = %50, %47
  %51 = phi i32 [ %60, %50 ], [ %48, %47 ]
  %52 = phi i32 [ %61, %50 ], [ 0, %47 ]
    #dbg_value(i32 %51, !418, !DIExpression(), !425)
  %53 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !429
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 12, !dbg !430
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !430
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 16, !dbg !431
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !431
  %58 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %57, i32 %51, !dbg !447
    #dbg_value(ptr addrspace(271) %58, !419, !DIExpression(), !433)
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 40, !dbg !434
  store i32 0, ptr addrspace(271) %59, align 4, !dbg !448
  %60 = add nuw nsw i32 %51, 1, !dbg !449
    #dbg_value(i32 %60, !418, !DIExpression(), !425)
  %61 = add i32 %52, 1, !dbg !450
  %62 = icmp eq i32 %61, %7, !dbg !450
  br i1 %62, label %63, label %50, !dbg !450, !llvm.loop !451

63:                                               ; preds = %45, %50, %0
  ret void, !dbg !453
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_ApplyIconDef(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef captures(none) %2) local_unnamed_addr #1 !dbg !454 {
    #dbg_value(ptr %0, !461, !DIExpression(), !484)
    #dbg_value(ptr %1, !462, !DIExpression(), !484)
    #dbg_value(ptr %2, !463, !DIExpression(), !484)
    #dbg_value(float 1.000000e+00, !466, !DIExpression(), !484)
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !485
  %5 = load i32, ptr %4, align 4, !dbg !486
  switch i32 %5, label %31 [
    i32 0, label %6
    i32 4, label %14
    i32 1, label %22
    i32 3, label %36
  ], !dbg !487

6:                                                ; preds = %3
    #dbg_value(i32 0, !467, !DIExpression(), !484)
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 3, !dbg !488
  %8 = load i8, ptr %7, align 1, !dbg !488
  %9 = zext i8 %8 to i32, !dbg !490
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !491
  %11 = load i16, ptr %10, align 2, !dbg !491
  %12 = zext i16 %11 to i32, !dbg !492
  %13 = tail call i32 @llvm.umin.i32(i32 %9, i32 %12), !dbg !490
    #dbg_value(i32 %13, !468, !DIExpression(), !484)
  br label %36, !dbg !493

14:                                               ; preds = %3
  %15 = getelementptr inbounds nuw i8, ptr %1, i64 3, !dbg !494
  %16 = load i8, ptr %15, align 1, !dbg !494
  %17 = zext i8 %16 to i32, !dbg !495
  %18 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !496
  %19 = load i16, ptr %18, align 2, !dbg !496
  %20 = zext i16 %19 to i32, !dbg !497
  %21 = tail call i32 @llvm.umin.i32(i32 %17, i32 %20), !dbg !495
    #dbg_value(i32 %21, !467, !DIExpression(), !484)
    #dbg_value(i32 %21, !468, !DIExpression(), !484)
  br label %36, !dbg !498

22:                                               ; preds = %3
  %23 = getelementptr inbounds nuw i8, ptr %1, i64 3, !dbg !499
  %24 = load i8, ptr %23, align 1, !dbg !499
  %25 = zext i8 %24 to i32, !dbg !500
  %26 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !501
  %27 = load i16, ptr %26, align 2, !dbg !501
  %28 = zext i16 %27 to i32, !dbg !502
  %29 = tail call i32 @llvm.umin.i32(i32 %25, i32 %28), !dbg !500
    #dbg_value(i32 %29, !467, !DIExpression(), !484)
  %30 = add nuw nsw i32 %28, 1, !dbg !503
    #dbg_value(i32 %30, !468, !DIExpression(), !484)
  br label %36, !dbg !504

31:                                               ; preds = %3
    #dbg_value(i32 0, !467, !DIExpression(), !484)
  %32 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !505
  %33 = load i16, ptr %32, align 2, !dbg !505
  %34 = zext i16 %33 to i32, !dbg !506
  %35 = add nuw nsw i32 %34, 1, !dbg !507
    #dbg_value(i32 %35, !468, !DIExpression(), !484)
  br label %36, !dbg !508

36:                                               ; preds = %3, %31, %22, %14, %6
  %37 = phi i32 [ 0, %31 ], [ 0, %6 ], [ %21, %14 ], [ %29, %22 ], [ 0, %3 ], !dbg !509
  %38 = phi i32 [ %35, %31 ], [ %13, %6 ], [ %21, %14 ], [ %30, %22 ], [ 0, %3 ], !dbg !509
    #dbg_value(i32 %38, !468, !DIExpression(), !484)
    #dbg_value(i32 %37, !467, !DIExpression(), !484)
  %39 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !510
  %40 = load i32, ptr %39, align 4, !dbg !511
    #dbg_value(i32 %40, !469, !DIExpression(), !484)
  %41 = icmp sgt i32 %40, -1, !dbg !512
  %42 = icmp slt i32 %40, %37
  %43 = select i1 %41, i1 %42, i1 false, !dbg !514
  br i1 %43, label %59, label %44, !dbg !514

44:                                               ; preds = %36
    #dbg_value(i32 %40, !469, !DIExpression(), !484)
  %45 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !515
  %46 = load i32, ptr %45, align 4, !dbg !515
  %47 = icmp ne i32 %46, 0, !dbg !517
  %48 = icmp slt i32 %40, 0
  %49 = and i1 %48, %47, !dbg !518
  br i1 %49, label %59, label %50, !dbg !518

50:                                               ; preds = %44
    #dbg_value(i32 %40, !469, !DIExpression(), !484)
  %51 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %52 = load i32, ptr %51, align 4, !dbg !519
  br i1 %48, label %53, label %61, !dbg !520

53:                                               ; preds = %50
  %54 = icmp sgt i32 %52, 19, !dbg !521
  br i1 %54, label %58, label %55, !dbg !524

55:                                               ; preds = %53
  %56 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %57 = load i32, ptr %56, align 4, !dbg !525
  br label %82, !dbg !524

58:                                               ; preds = %53
  store i32 %37, ptr %39, align 4, !dbg !526
    #dbg_value(i32 %37, !469, !DIExpression(), !484)
  store i32 0, ptr %51, align 4, !dbg !528
  br label %98, !dbg !529

59:                                               ; preds = %44, %36
  store i32 %37, ptr %39, align 4, !dbg !484
  %60 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !484
  store i32 0, ptr %60, align 4, !dbg !484
  br label %61, !dbg !530

61:                                               ; preds = %59, %50
  %62 = phi i32 [ %52, %50 ], [ 0, %59 ], !dbg !531
  %63 = phi i32 [ %40, %50 ], [ %37, %59 ]
  %64 = getelementptr inbounds nuw i8, ptr %1, i64 6, !dbg !530
  %65 = addrspacecast ptr %64 to ptr addrspace(271), !dbg !532
    #dbg_value(ptr addrspace(271) %65, !470, !DIExpression(), !533)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 %63, !dbg !534
  %67 = load i8, ptr addrspace(271) %66, align 1, !dbg !534
  %68 = sext i8 %67 to i32, !dbg !534
  %69 = icmp slt i32 %62, %68, !dbg !535
  br i1 %69, label %98, label %70, !dbg !536

70:                                               ; preds = %61
  %71 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !531
  %72 = add nuw nsw i32 %63, 1, !dbg !537
    #dbg_value(i32 %72, !474, !DIExpression(), !538)
  %73 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !539
  store i32 %63, ptr %73, align 4, !dbg !540
  store i32 %72, ptr %39, align 4, !dbg !541
  store i32 0, ptr %71, align 4, !dbg !542
  %74 = icmp samesign ult i32 %63, 5, !dbg !543
  %75 = icmp samesign ult i32 %72, %38
  %76 = select i1 %74, i1 %75, i1 false, !dbg !545
  br i1 %76, label %77, label %81, !dbg !545

77:                                               ; preds = %70
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 %72, !dbg !546
  %79 = load i8, ptr addrspace(271) %78, align 1, !dbg !546
  %80 = icmp eq i8 %79, 0, !dbg !547
  br i1 %80, label %81, label %98, !dbg !548

81:                                               ; preds = %77, %70
  store i32 -1, ptr %39, align 4, !dbg !549
    #dbg_value(i32 -1, !469, !DIExpression(), !484)
  br label %82, !dbg !551

82:                                               ; preds = %55, %81
  %83 = phi i32 [ %57, %55 ], [ %63, %81 ], !dbg !525
    #dbg_value(i32 poison, !469, !DIExpression(), !484)
  %84 = getelementptr inbounds nuw i8, ptr %1, i64 2, !dbg !552
  %85 = load i8, ptr %84, align 2, !dbg !552
  %86 = zext i8 %85 to i32, !dbg !553
  %87 = add nuw nsw i32 %86, 1, !dbg !554
    #dbg_value(i32 %87, !477, !DIExpression(), !555)
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 1, !dbg !556
  %89 = load i8, ptr %88, align 1, !dbg !556
  %90 = zext i8 %89 to i32, !dbg !558
  %91 = tail call i32 @llvm.umin.i32(i32 %87, i32 %90), !dbg !559
    #dbg_value(i32 %91, !477, !DIExpression(), !555)
  %92 = srem i32 %83, 2, !dbg !560
  %93 = mul nsw i32 %92, %90, !dbg !561
    #dbg_value(i32 %93, !464, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !484)
  %94 = add nsw i32 %93, %91, !dbg !562
    #dbg_value(i32 %94, !464, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !484)
  %95 = sdiv i32 %83, 2, !dbg !563
  %96 = mul nsw i32 %95, %90, !dbg !564
    #dbg_value(i32 %96, !464, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !484)
  %97 = add nsw i32 %96, %90, !dbg !565
    #dbg_value(i32 %97, !464, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !484)
    #dbg_value(i32 %93, !465, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !484)
    #dbg_value(i32 %94, !465, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !484)
    #dbg_value(i32 %96, !465, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !484)
    #dbg_value(i32 %97, !465, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !484)
  br label %114, !dbg !566

98:                                               ; preds = %58, %61, %77
  %99 = phi i32 [ %72, %77 ], [ %63, %61 ], [ %37, %58 ]
    #dbg_value(i32 %99, !469, !DIExpression(), !484)
  %100 = getelementptr inbounds nuw i8, ptr %1, i64 2, !dbg !567
  %101 = load i8, ptr %100, align 2, !dbg !567
  %102 = zext i8 %101 to i32, !dbg !568
  %103 = add nuw nsw i32 %102, 1, !dbg !569
    #dbg_value(i32 %103, !481, !DIExpression(), !570)
  %104 = getelementptr inbounds nuw i8, ptr %1, i64 1, !dbg !571
  %105 = load i8, ptr %104, align 1, !dbg !571
  %106 = zext i8 %105 to i32, !dbg !573
  %107 = tail call i32 @llvm.umin.i32(i32 %103, i32 %106), !dbg !574
    #dbg_value(i32 %107, !481, !DIExpression(), !570)
  %108 = trunc i32 %99 to i1, !dbg !575
  %109 = select i1 %108, i32 %106, i32 0, !dbg !575
    #dbg_value(i32 %109, !464, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !484)
  %110 = add nuw nsw i32 %109, %107, !dbg !576
    #dbg_value(i32 %110, !464, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !484)
  %111 = lshr i32 %99, 1, !dbg !577
  %112 = mul nuw nsw i32 %111, %106, !dbg !578
    #dbg_value(i32 %112, !464, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !484)
  %113 = add nuw nsw i32 %112, %106, !dbg !579
    #dbg_value(i32 %113, !464, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !484)
    #dbg_value(i32 %109, !465, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !484)
    #dbg_value(i32 %110, !465, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !484)
    #dbg_value(i32 %112, !465, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !484)
    #dbg_value(i32 %113, !465, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !484)
  br label %114

114:                                              ; preds = %98, %82
  %115 = phi i32 [ %94, %82 ], [ %110, %98 ], !dbg !580
  %116 = phi i32 [ %93, %82 ], [ %109, %98 ], !dbg !580
  %117 = phi i32 [ %96, %82 ], [ %112, %98 ], !dbg !580
  %118 = phi i32 [ %97, %82 ], [ %113, %98 ], !dbg !580
    #dbg_value(i32 %118, !464, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !484)
    #dbg_value(i32 %117, !464, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !484)
    #dbg_value(i32 %115, !464, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !484)
    #dbg_value(i32 %116, !465, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !484)
    #dbg_value(i32 %115, !465, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !484)
    #dbg_value(i32 %117, !465, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !484)
    #dbg_value(i32 %118, !465, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !484)
    #dbg_value(i32 %116, !464, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !484)
  %119 = load i8, ptr %1, align 2, !dbg !581
  %120 = zext i8 %119 to i32, !dbg !582
  tail call void @HudSprite_SetTex(ptr noundef %0, i32 noundef %120, i32 noundef 0) #11, !dbg !583
  tail call void @HudSprite_SetRect(ptr noundef %0, i32 noundef %116, i32 noundef %115, i32 noundef %117, i32 noundef %118) #11, !dbg !584
  tail call void @HudSprite_Center(ptr noundef %0) #11, !dbg !585
  tail call void @HudSprite_SetUv(ptr noundef %0, i32 noundef %116, i32 noundef %115, i32 noundef %117, i32 noundef %118) #11, !dbg !586
  ret void, !dbg !587
}

; Function Attrs: noimplicitfloat
declare !dbg !588 dso_local void @HudSprite_SetTex(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !591 dso_local void @HudSprite_SetRect(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !594 dso_local void @HudSprite_Center(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !597 dso_local void @HudSprite_SetUv(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_ApplyIcon(ptr noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #1 !dbg !598 {
    #dbg_value(ptr %0, !602, !DIExpression(), !604)
    #dbg_value(ptr %1, !603, !DIExpression(), !604)
  %3 = load i32, ptr %1, align 4, !dbg !605
  %4 = icmp slt i32 %3, 16, !dbg !607
  br i1 %4, label %5, label %8, !dbg !608

5:                                                ; preds = %2
  %6 = sext i32 %3 to i64, !dbg !609
  %7 = getelementptr inbounds %struct.HudPromptIconDef, ptr @gHudPromptIconDefs, i64 %6, !dbg !609
  br label %20, !dbg !611

8:                                                ; preds = %2
  %9 = icmp samesign ult i32 %3, 33, !dbg !612
  br i1 %9, label %10, label %14, !dbg !614

10:                                               ; preds = %8
  %11 = zext nneg i32 %3 to i64, !dbg !615
  %12 = getelementptr %struct.HudPromptIconDef, ptr @gHudPromptIconDefs16, i64 %11, !dbg !615
  %13 = getelementptr i8, ptr %12, i64 -192, !dbg !615
  br label %20, !dbg !617

14:                                               ; preds = %8
  %15 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !618
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !620
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !620
  %18 = getelementptr inbounds nuw %struct.HudPromptIconDef, ptr addrspace(271) %17, i32 %3, !dbg !618
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !621
  br label %20

20:                                               ; preds = %10, %14, %5
  %21 = phi ptr [ %13, %10 ], [ %19, %14 ], [ %7, %5 ]
  tail call void @HudPrompt_ApplyIconDef(ptr noundef %0, ptr noundef %21, ptr noundef nonnull %1) #12, !dbg !622
  ret void, !dbg !623
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_UpdateButton(ptr noundef %0) #1 !dbg !624 {
    #dbg_value(ptr %0, !626, !DIExpression(), !667)
    #dbg_value(float 1.000000e+00, !627, !DIExpression(), !667)
  %2 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !668
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 20, !dbg !669
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !670
    #dbg_value(i32 %4, !628, !DIExpression(), !667)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !671
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !671
    #dbg_value(ptr addrspace(271) %6, !629, !DIExpression(), !667)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !672
  %8 = getelementptr inbounds i32, ptr addrspace(271) %7, i32 %4, !dbg !673
    #dbg_value(ptr addrspace(271) %8, !638, !DIExpression(), !667)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !674
  %10 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %9, i32 %4, !dbg !675
    #dbg_value(ptr addrspace(271) %10, !635, !DIExpression(), !667)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 80, !dbg !676
  %12 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %11, i32 %4, !dbg !677
    #dbg_value(ptr addrspace(271) %12, !640, !DIExpression(), !667)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 512, !dbg !678
  %14 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %13, i32 %4, !dbg !679
    #dbg_value(ptr addrspace(271) %14, !637, !DIExpression(), !667)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 712, !dbg !680
  %16 = getelementptr inbounds i32, ptr addrspace(271) %15, i32 %4, !dbg !681
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !682
    #dbg_value(i32 %17, !641, !DIExpression(), !667)
  %18 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !683
  %19 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !684
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !685
  tail call void @HudSprite_InitTex(ptr noundef %18, ptr noundef %20, i32 noundef 0, i32 noundef 0) #11, !dbg !686
  tail call void @HudSprite_Center(ptr noundef %18) #11, !dbg !687
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 84, !dbg !688
    #dbg_value(ptr addrspace(271) %21, !642, !DIExpression(), !667)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 28, !dbg !689
    #dbg_value(ptr addrspace(271) %22, !643, !DIExpression(), !667)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 56, !dbg !690
    #dbg_value(ptr addrspace(271) %23, !634, !DIExpression(), !667)
  %24 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !691
  %25 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !692
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !693
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !692
  tail call void @HudSprite_InitTex(ptr noundef %24, ptr noundef %27, i32 noundef 7, i32 noundef 0) #11, !dbg !694
  tail call void @HudSprite_Center(ptr noundef %24) #11, !dbg !695
  tail call void @HudSprite_Move(ptr noundef %24, i32 noundef 0, i32 noundef -24) #11, !dbg !696
  tail call void @HudNode_Show(ptr noundef %0, i32 noundef 1) #11, !dbg !697
  %28 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !698
  tail call void @HudSprite_Show(ptr noundef %28, i32 noundef 1) #11, !dbg !699
  %29 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !700
  tail call void @HudSprite_Show(ptr noundef %29, i32 noundef 0) #11, !dbg !701
  tail call void @HudSprite_Show(ptr noundef %18, i32 noundef 1) #11, !dbg !702
  tail call void @HudSprite_Show(ptr noundef %24, i32 noundef 1) #11, !dbg !703
  %30 = load i32, ptr addrspace(271) %8, align 4, !dbg !704
  switch i32 %30, label %425 [
    i32 1, label %37
    i32 2, label %31
    i32 3, label %96
    i32 4, label %124
    i32 5, label %33
    i32 6, label %183
    i32 7, label %200
    i32 8, label %35
    i32 9, label %259
    i32 10, label %303
    i32 11, label %312
    i32 12, label %337
    i32 14, label %337
    i32 16, label %337
    i32 18, label %337
    i32 13, label %341
    i32 15, label %341
    i32 17, label %341
    i32 19, label %341
    i32 20, label %370
    i32 22, label %370
    i32 24, label %370
    i32 26, label %370
    i32 21, label %374
    i32 23, label %374
    i32 25, label %374
    i32 27, label %374
    i32 40, label %403
    i32 41, label %407
    i32 42, label %421
  ], !dbg !705

31:                                               ; preds = %1
  %32 = shl nsw i32 %17, 2, !dbg !706
  br label %66, !dbg !705

33:                                               ; preds = %1
  %34 = shl nsw i32 %17, 2, !dbg !707
  br label %153, !dbg !705

35:                                               ; preds = %1
  %36 = shl nsw i32 %17, 2, !dbg !708
  br label %229, !dbg !705

37:                                               ; preds = %1
  tail call void @HudSprite_Show(ptr noundef %24, i32 noundef 0) #11, !dbg !709
  %38 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !710
  tail call void @Ramp_Start(ptr noundef %38, float noundef 0x3FD1EB8500000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !711
  %39 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !712
  tail call void @Ramp_Start(ptr noundef %39, float noundef 0x3FB9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !713
  %40 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !714
  tail call void @Ramp_Start(ptr noundef %40, float noundef 1.500000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !715
  store i32 2, ptr addrspace(271) %8, align 4, !dbg !716
  %41 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !717
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 16, !dbg !718
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !718
  %44 = shl nsw i32 %17, 2, !dbg !719
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 128, !dbg !720
  %46 = getelementptr inbounds i32, ptr addrspace(271) %45, i32 %4, !dbg !721
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !721
  %48 = add nsw i32 %47, %44, !dbg !722
  %49 = sext i32 %48 to i64, !dbg !723
  %50 = getelementptr inbounds i32, ptr @__const.HudPrompt_UpdateButton.tbl, i64 %49, !dbg !723
  %51 = load i32, ptr %50, align 4, !dbg !723
  %52 = getelementptr inbounds %struct.HudPromptIconDef, ptr addrspace(271) %43, i32 %51, !dbg !717
  %53 = load i8, ptr addrspace(271) %52, align 2, !dbg !724
  %54 = zext i8 %53 to i32, !dbg !725
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 136, !dbg !726
  %56 = getelementptr inbounds %struct.HudPromptIcon, ptr addrspace(271) %55, i32 %4, !dbg !727
  store i32 %54, ptr addrspace(271) %56, align 4, !dbg !728
  %57 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !729
  %58 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %57, i32 %4, !dbg !729
  %59 = getelementptr i8, ptr addrspace(271) %58, i32 144, !dbg !730
  store i32 0, ptr addrspace(271) %59, align 4, !dbg !731
  %60 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !732
  %61 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %60, i32 %4, !dbg !732
  %62 = getelementptr i8, ptr addrspace(271) %61, i32 156, !dbg !733
  store i32 1, ptr addrspace(271) %62, align 4, !dbg !734
  %63 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !735
  %64 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %63, i32 %4, !dbg !735
  %65 = getelementptr i8, ptr addrspace(271) %64, i32 148, !dbg !736
  store i32 2, ptr addrspace(271) %65, align 4, !dbg !737
  br label %66, !dbg !735

66:                                               ; preds = %31, %37
  %67 = phi i32 [ %32, %31 ], [ %44, %37 ], !dbg !706
  %68 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !738
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !739
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !739
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 128, !dbg !740
  %72 = getelementptr inbounds i32, ptr addrspace(271) %71, i32 %4, !dbg !741
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !741
  %74 = add nsw i32 %73, %67, !dbg !742
  %75 = sext i32 %74 to i64, !dbg !743
  %76 = getelementptr inbounds i32, ptr @__const.HudPrompt_UpdateButton.tbl, i64 %75, !dbg !743
  %77 = load i32, ptr %76, align 4, !dbg !743
  %78 = getelementptr inbounds %struct.HudPromptIconDef, ptr addrspace(271) %70, i32 %77, !dbg !738
  %79 = load i8, ptr addrspace(271) %78, align 2, !dbg !744
  %80 = zext i8 %79 to i32, !dbg !745
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 136, !dbg !746
  %82 = getelementptr inbounds %struct.HudPromptIcon, ptr addrspace(271) %81, i32 %4, !dbg !747
  store i32 %80, ptr addrspace(271) %82, align 4, !dbg !748
  tail call void @HudSprite_Show(ptr noundef %24, i32 noundef 0) #11, !dbg !749
    #dbg_value(ptr poison, !750, !DIExpression(), !754)
  %83 = tail call ptr @Battle_GetWork() #11, !dbg !757
  %84 = getelementptr inbounds nuw i8, ptr %83, i64 6640, !dbg !759
  %85 = load i64, ptr %84, align 8, !dbg !759
  %86 = and i64 %85, 256, !dbg !760
  %87 = icmp eq i64 %86, 0, !dbg !761
  br i1 %87, label %88, label %93, !dbg !762

88:                                               ; preds = %66
  %89 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !763
    #dbg_value(ptr %89, !750, !DIExpression(), !754)
  %90 = tail call i32 @Ramp_Step(ptr noundef %89) #11, !dbg !764
    #dbg_value(i32 %90, !753, !DIExpression(), !754)
  %91 = icmp eq i32 %90, 0, !dbg !766
  br i1 %91, label %93, label %92, !dbg !767

92:                                               ; preds = %88
  store i32 3, ptr addrspace(271) %8, align 4, !dbg !768
  br label %93, !dbg !770

93:                                               ; preds = %66, %92, %88
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !771
  %95 = load float, ptr addrspace(271) %94, align 4, !dbg !772
    #dbg_value(float %95, !627, !DIExpression(), !667)
  br label %429, !dbg !773

96:                                               ; preds = %1
  %97 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !774
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 16, !dbg !775
  %99 = load ptr addrspace(271), ptr addrspace(271) %98, align 4, !dbg !775
  %100 = shl nsw i32 %17, 2, !dbg !776
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 128, !dbg !777
  %102 = getelementptr inbounds i32, ptr addrspace(271) %101, i32 %4, !dbg !778
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !778
  %104 = add nsw i32 %103, %100, !dbg !779
  %105 = sext i32 %104 to i64, !dbg !780
  %106 = getelementptr inbounds i32, ptr @__const.HudPrompt_UpdateButton.tbl, i64 %105, !dbg !780
  %107 = load i32, ptr %106, align 4, !dbg !780
  %108 = getelementptr inbounds %struct.HudPromptIconDef, ptr addrspace(271) %99, i32 %107, !dbg !774
  %109 = load i8, ptr addrspace(271) %108, align 2, !dbg !781
  %110 = zext i8 %109 to i32, !dbg !782
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 136, !dbg !783
  %112 = getelementptr inbounds %struct.HudPromptIcon, ptr addrspace(271) %111, i32 %4, !dbg !784
  store i32 %110, ptr addrspace(271) %112, align 4, !dbg !785
  tail call void @HudSprite_Show(ptr noundef %24, i32 noundef 0) #11, !dbg !786
  %113 = tail call ptr @Battle_GetWork() #11, !dbg !787
  %114 = getelementptr inbounds nuw i8, ptr %113, i64 6640, !dbg !789
  %115 = load i64, ptr %114, align 8, !dbg !789
  %116 = and i64 %115, 256, !dbg !790
  %117 = icmp eq i64 %116, 0, !dbg !791
  br i1 %117, label %118, label %429, !dbg !792

118:                                              ; preds = %96
  %119 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !793
  %120 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %119, i32 %4, !dbg !793
  %121 = getelementptr i8, ptr addrspace(271) %120, i32 144, !dbg !795
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !796
  %123 = add nsw i32 %122, 1, !dbg !797
  store i32 %123, ptr addrspace(271) %121, align 4, !dbg !798
  br label %429, !dbg !799

124:                                              ; preds = %1
  %125 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !800
  tail call void @Ramp_Start(ptr noundef %125, float noundef 0x3FD1EB8500000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !801
  %126 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !802
  tail call void @Ramp_Start(ptr noundef %126, float noundef 0x3FB9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !803
  %127 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !804
  tail call void @Ramp_Start(ptr noundef %127, float noundef 1.500000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !805
  store i32 5, ptr addrspace(271) %8, align 4, !dbg !806
  %128 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !807
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 16, !dbg !808
  %130 = load ptr addrspace(271), ptr addrspace(271) %129, align 4, !dbg !808
  %131 = shl nsw i32 %17, 2, !dbg !809
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 128, !dbg !810
  %133 = getelementptr inbounds i32, ptr addrspace(271) %132, i32 %4, !dbg !811
  %134 = load i32, ptr addrspace(271) %133, align 4, !dbg !811
  %135 = add nsw i32 %134, %131, !dbg !812
  %136 = sext i32 %135 to i64, !dbg !813
  %137 = getelementptr inbounds i32, ptr @__const.HudPrompt_UpdateButton.tbl, i64 %136, !dbg !813
  %138 = load i32, ptr %137, align 4, !dbg !813
  %139 = getelementptr inbounds %struct.HudPromptIconDef, ptr addrspace(271) %130, i32 %138, !dbg !807
  %140 = load i8, ptr addrspace(271) %139, align 2, !dbg !814
  %141 = zext i8 %140 to i32, !dbg !815
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 136, !dbg !816
  %143 = getelementptr inbounds %struct.HudPromptIcon, ptr addrspace(271) %142, i32 %4, !dbg !817
  store i32 %141, ptr addrspace(271) %143, align 4, !dbg !818
  %144 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !819
  %145 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %144, i32 %4, !dbg !819
  %146 = getelementptr i8, ptr addrspace(271) %145, i32 144, !dbg !820
  store i32 0, ptr addrspace(271) %146, align 4, !dbg !821
  %147 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !822
  %148 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %147, i32 %4, !dbg !822
  %149 = getelementptr i8, ptr addrspace(271) %148, i32 140, !dbg !823
  store i32 1, ptr addrspace(271) %149, align 4, !dbg !824
  %150 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !825
  %151 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %150, i32 %4, !dbg !825
  %152 = getelementptr i8, ptr addrspace(271) %151, i32 156, !dbg !826
  store i32 1, ptr addrspace(271) %152, align 4, !dbg !827
  br label %153, !dbg !825

153:                                              ; preds = %33, %124
  %154 = phi i32 [ %34, %33 ], [ %131, %124 ], !dbg !707
  %155 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !828
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 16, !dbg !829
  %157 = load ptr addrspace(271), ptr addrspace(271) %156, align 4, !dbg !829
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 128, !dbg !830
  %159 = getelementptr inbounds i32, ptr addrspace(271) %158, i32 %4, !dbg !831
  %160 = load i32, ptr addrspace(271) %159, align 4, !dbg !831
  %161 = add nsw i32 %160, %154, !dbg !832
  %162 = sext i32 %161 to i64, !dbg !833
  %163 = getelementptr inbounds i32, ptr @__const.HudPrompt_UpdateButton.tbl, i64 %162, !dbg !833
  %164 = load i32, ptr %163, align 4, !dbg !833
  %165 = getelementptr inbounds %struct.HudPromptIconDef, ptr addrspace(271) %157, i32 %164, !dbg !828
  %166 = load i8, ptr addrspace(271) %165, align 2, !dbg !834
  %167 = zext i8 %166 to i32, !dbg !835
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 136, !dbg !836
  %169 = getelementptr inbounds %struct.HudPromptIcon, ptr addrspace(271) %168, i32 %4, !dbg !837
  store i32 %167, ptr addrspace(271) %169, align 4, !dbg !838
    #dbg_value(ptr poison, !750, !DIExpression(), !839)
  %170 = tail call ptr @Battle_GetWork() #11, !dbg !842
  %171 = getelementptr inbounds nuw i8, ptr %170, i64 6640, !dbg !843
  %172 = load i64, ptr %171, align 8, !dbg !843
  %173 = and i64 %172, 256, !dbg !844
  %174 = icmp eq i64 %173, 0, !dbg !845
  br i1 %174, label %175, label %180, !dbg !846

175:                                              ; preds = %153
  %176 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !847
    #dbg_value(ptr %176, !750, !DIExpression(), !839)
  %177 = tail call i32 @Ramp_Step(ptr noundef %176) #11, !dbg !848
    #dbg_value(i32 %177, !753, !DIExpression(), !839)
  %178 = icmp eq i32 %177, 0, !dbg !849
  br i1 %178, label %180, label %179, !dbg !850

179:                                              ; preds = %175
  store i32 6, ptr addrspace(271) %8, align 4, !dbg !851
  br label %180, !dbg !853

180:                                              ; preds = %153, %179, %175
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !854
  %182 = load float, ptr addrspace(271) %181, align 4, !dbg !855
    #dbg_value(float %182, !627, !DIExpression(), !667)
  br label %429, !dbg !856

183:                                              ; preds = %1
  %184 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !857
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 16, !dbg !858
  %186 = load ptr addrspace(271), ptr addrspace(271) %185, align 4, !dbg !858
  %187 = shl nsw i32 %17, 2, !dbg !859
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 128, !dbg !860
  %189 = getelementptr inbounds i32, ptr addrspace(271) %188, i32 %4, !dbg !861
  %190 = load i32, ptr addrspace(271) %189, align 4, !dbg !861
  %191 = add nsw i32 %190, %187, !dbg !862
  %192 = sext i32 %191 to i64, !dbg !863
  %193 = getelementptr inbounds i32, ptr @__const.HudPrompt_UpdateButton.tbl, i64 %192, !dbg !863
  %194 = load i32, ptr %193, align 4, !dbg !863
  %195 = getelementptr inbounds %struct.HudPromptIconDef, ptr addrspace(271) %186, i32 %194, !dbg !857
  %196 = load i8, ptr addrspace(271) %195, align 2, !dbg !864
  %197 = zext i8 %196 to i32, !dbg !865
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 136, !dbg !866
  %199 = getelementptr inbounds %struct.HudPromptIcon, ptr addrspace(271) %198, i32 %4, !dbg !867
  store i32 %197, ptr addrspace(271) %199, align 4, !dbg !868
  br label %429, !dbg !869

200:                                              ; preds = %1
  %201 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !870
  tail call void @Ramp_Start(ptr noundef %201, float noundef 0x3FD1EB8500000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !871
  %202 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !872
  tail call void @Ramp_Start(ptr noundef %202, float noundef 0x3FB9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !873
  %203 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !874
  tail call void @Ramp_Start(ptr noundef %203, float noundef 1.500000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !875
  store i32 8, ptr addrspace(271) %8, align 4, !dbg !876
  %204 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !877
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 16, !dbg !878
  %206 = load ptr addrspace(271), ptr addrspace(271) %205, align 4, !dbg !878
  %207 = shl nsw i32 %17, 2, !dbg !879
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 128, !dbg !880
  %209 = getelementptr inbounds i32, ptr addrspace(271) %208, i32 %4, !dbg !881
  %210 = load i32, ptr addrspace(271) %209, align 4, !dbg !881
  %211 = add nsw i32 %210, %207, !dbg !882
  %212 = sext i32 %211 to i64, !dbg !883
  %213 = getelementptr inbounds i32, ptr @__const.HudPrompt_UpdateButton.tbl, i64 %212, !dbg !883
  %214 = load i32, ptr %213, align 4, !dbg !883
  %215 = getelementptr inbounds %struct.HudPromptIconDef, ptr addrspace(271) %206, i32 %214, !dbg !877
  %216 = load i8, ptr addrspace(271) %215, align 2, !dbg !884
  %217 = zext i8 %216 to i32, !dbg !885
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 136, !dbg !886
  %219 = getelementptr inbounds %struct.HudPromptIcon, ptr addrspace(271) %218, i32 %4, !dbg !887
  store i32 %217, ptr addrspace(271) %219, align 4, !dbg !888
  %220 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !889
  %221 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %220, i32 %4, !dbg !889
  %222 = getelementptr i8, ptr addrspace(271) %221, i32 144, !dbg !890
  store i32 0, ptr addrspace(271) %222, align 4, !dbg !891
  %223 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !892
  %224 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %223, i32 %4, !dbg !892
  %225 = getelementptr i8, ptr addrspace(271) %224, i32 140, !dbg !893
  store i32 0, ptr addrspace(271) %225, align 4, !dbg !894
  %226 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !895
  %227 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %226, i32 %4, !dbg !895
  %228 = getelementptr i8, ptr addrspace(271) %227, i32 156, !dbg !896
  store i32 1, ptr addrspace(271) %228, align 4, !dbg !897
  br label %229, !dbg !895

229:                                              ; preds = %35, %200
  %230 = phi i32 [ %36, %35 ], [ %207, %200 ], !dbg !708
  %231 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !898
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 16, !dbg !899
  %233 = load ptr addrspace(271), ptr addrspace(271) %232, align 4, !dbg !899
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 128, !dbg !900
  %235 = getelementptr inbounds i32, ptr addrspace(271) %234, i32 %4, !dbg !901
  %236 = load i32, ptr addrspace(271) %235, align 4, !dbg !901
  %237 = add nsw i32 %236, %230, !dbg !902
  %238 = sext i32 %237 to i64, !dbg !903
  %239 = getelementptr inbounds i32, ptr @__const.HudPrompt_UpdateButton.tbl, i64 %238, !dbg !903
  %240 = load i32, ptr %239, align 4, !dbg !903
  %241 = getelementptr inbounds %struct.HudPromptIconDef, ptr addrspace(271) %233, i32 %240, !dbg !898
  %242 = load i8, ptr addrspace(271) %241, align 2, !dbg !904
  %243 = zext i8 %242 to i32, !dbg !905
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 136, !dbg !906
  %245 = getelementptr inbounds %struct.HudPromptIcon, ptr addrspace(271) %244, i32 %4, !dbg !907
  store i32 %243, ptr addrspace(271) %245, align 4, !dbg !908
    #dbg_value(ptr poison, !750, !DIExpression(), !909)
  %246 = tail call ptr @Battle_GetWork() #11, !dbg !912
  %247 = getelementptr inbounds nuw i8, ptr %246, i64 6640, !dbg !913
  %248 = load i64, ptr %247, align 8, !dbg !913
  %249 = and i64 %248, 256, !dbg !914
  %250 = icmp eq i64 %249, 0, !dbg !915
  br i1 %250, label %251, label %256, !dbg !916

251:                                              ; preds = %229
  %252 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !917
    #dbg_value(ptr %252, !750, !DIExpression(), !909)
  %253 = tail call i32 @Ramp_Step(ptr noundef %252) #11, !dbg !918
    #dbg_value(i32 %253, !753, !DIExpression(), !909)
  %254 = icmp eq i32 %253, 0, !dbg !919
  br i1 %254, label %256, label %255, !dbg !920

255:                                              ; preds = %251
  store i32 9, ptr addrspace(271) %8, align 4, !dbg !921
  br label %256, !dbg !923

256:                                              ; preds = %229, %255, %251
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !924
  %258 = load float, ptr addrspace(271) %257, align 4, !dbg !925
    #dbg_value(float %258, !627, !DIExpression(), !667)
  br label %429, !dbg !926

259:                                              ; preds = %1
  %260 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !927
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 16, !dbg !928
  %262 = load ptr addrspace(271), ptr addrspace(271) %261, align 4, !dbg !928
  %263 = shl nsw i32 %17, 2, !dbg !929
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 128, !dbg !930
  %265 = getelementptr inbounds i32, ptr addrspace(271) %264, i32 %4, !dbg !931
  %266 = load i32, ptr addrspace(271) %265, align 4, !dbg !931
  %267 = add nsw i32 %266, %263, !dbg !932
  %268 = sext i32 %267 to i64, !dbg !933
  %269 = getelementptr inbounds i32, ptr @__const.HudPrompt_UpdateButton.tbl, i64 %268, !dbg !933
  %270 = load i32, ptr %269, align 4, !dbg !933
  %271 = getelementptr inbounds %struct.HudPromptIconDef, ptr addrspace(271) %262, i32 %270, !dbg !927
  %272 = load i8, ptr addrspace(271) %271, align 2, !dbg !934
  %273 = zext i8 %272 to i32, !dbg !935
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 136, !dbg !936
  %275 = getelementptr inbounds %struct.HudPromptIcon, ptr addrspace(271) %274, i32 %4, !dbg !937
  store i32 %273, ptr addrspace(271) %275, align 4, !dbg !938
  %276 = tail call ptr @Battle_GetWork() #11, !dbg !939
  %277 = getelementptr inbounds nuw i8, ptr %276, i64 6640, !dbg !941
  %278 = load i64, ptr %277, align 8, !dbg !941
  %279 = and i64 %278, 256, !dbg !942
  %280 = icmp eq i64 %279, 0, !dbg !943
  br i1 %280, label %281, label %286, !dbg !944

281:                                              ; preds = %259
  %282 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !945
  %283 = tail call i32 @Ramp_Step(ptr noundef %282) #11, !dbg !948
  %284 = icmp eq i32 %283, 0, !dbg !949
  br i1 %284, label %286, label %285, !dbg !950

285:                                              ; preds = %281
  tail call void @Ramp_Start(ptr noundef %282, float noundef 1.500000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !951
  br label %286, !dbg !953

286:                                              ; preds = %281, %285, %259
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !954
  %288 = load float, ptr addrspace(271) %287, align 4, !dbg !954
  %289 = fmul float %288, 0x4004CCCCC0000000, !dbg !955
  %290 = fadd float %289, 0xBFE9999980000000, !dbg !956
    #dbg_value(float %290, !645, !DIExpression(), !957)
  %291 = fcmp ogt float %290, 0x3FECCCCCC0000000, !dbg !958
  %292 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !960
  %293 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %292, i32 %4, !dbg !960
  %294 = getelementptr i8, ptr addrspace(271) %293, i32 140, !dbg !960
  %295 = zext i1 %291 to i32
  store i32 %295, ptr addrspace(271) %294, align 4, !dbg !960
  %296 = fcmp olt float %290, 1.000000e+00, !dbg !961
  %297 = select i1 %296, float %290, float 1.000000e+00, !dbg !962
    #dbg_value(float %297, !645, !DIExpression(), !957)
  %298 = fcmp ogt float %297, 0.000000e+00, !dbg !963
  %299 = select i1 %298, float %297, float 0.000000e+00, !dbg !964
    #dbg_value(float %299, !648, !DIExpression(), !957)
  %300 = fsub float 1.000000e+00, %299, !dbg !965
  %301 = fmul float %300, -1.600000e+01, !dbg !966
  %302 = fptosi float %301 to i32, !dbg !967
  tail call void @HudSprite_Move(ptr noundef %24, i32 noundef 0, i32 noundef %302) #11, !dbg !968
  br label %429, !dbg !969

303:                                              ; preds = %1
  tail call void @HudSprite_Show(ptr noundef %24, i32 noundef 0) #11, !dbg !970
  %304 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !971
  tail call void @Ramp_Start(ptr noundef %304, float noundef 0x3FD1EB8500000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !972
  %305 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !973
  tail call void @Ramp_Start(ptr noundef %305, float noundef 0x3FB9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !974
  %306 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !975
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 128, !dbg !976
  %308 = getelementptr inbounds i32, ptr addrspace(271) %307, i32 %4, !dbg !975
  %309 = load i32, ptr addrspace(271) %308, align 4, !dbg !977
  %310 = trunc i32 %309 to i16, !dbg !978
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !979
  store i16 %310, ptr addrspace(271) %311, align 4, !dbg !980
  store i32 11, ptr addrspace(271) %8, align 4, !dbg !981
  br label %312, !dbg !982

312:                                              ; preds = %1, %303
  tail call void @HudSprite_Show(ptr noundef %24, i32 noundef 0) #11, !dbg !983
    #dbg_value(ptr poison, !750, !DIExpression(), !984)
  %313 = tail call ptr @Battle_GetWork() #11, !dbg !987
  %314 = getelementptr inbounds nuw i8, ptr %313, i64 6640, !dbg !988
  %315 = load i64, ptr %314, align 8, !dbg !988
  %316 = and i64 %315, 256, !dbg !989
  %317 = icmp eq i64 %316, 0, !dbg !990
  br i1 %317, label %318, label %334, !dbg !991

318:                                              ; preds = %312
  %319 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !992
    #dbg_value(ptr %319, !750, !DIExpression(), !984)
  %320 = tail call i32 @Ramp_Step(ptr noundef %319) #11, !dbg !993
    #dbg_value(i32 %320, !753, !DIExpression(), !984)
  %321 = icmp eq i32 %320, 0, !dbg !994
  br i1 %321, label %334, label %322, !dbg !995

322:                                              ; preds = %318
  %323 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !996
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 128, !dbg !998
  %325 = getelementptr inbounds i32, ptr addrspace(271) %324, i32 %4, !dbg !996
  %326 = load i32, ptr addrspace(271) %325, align 4, !dbg !999
  %327 = add nsw i32 %326, 1, !dbg !1000
  store i32 %327, ptr addrspace(271) %325, align 4, !dbg !1001
  %328 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1002
  %329 = getelementptr inbounds nuw i8, ptr addrspace(271) %328, i32 128, !dbg !1003
  %330 = getelementptr inbounds i32, ptr addrspace(271) %329, i32 %4, !dbg !1002
  %331 = load i32, ptr addrspace(271) %330, align 4, !dbg !1004
  %332 = trunc i32 %331 to i16, !dbg !1005
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !1006
  store i16 %332, ptr addrspace(271) %333, align 4, !dbg !1007
  store i32 12, ptr addrspace(271) %8, align 4, !dbg !1008
  br label %334, !dbg !1009

334:                                              ; preds = %312, %322, %318
  %335 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !1010
  %336 = load float, ptr addrspace(271) %335, align 4, !dbg !1011
    #dbg_value(float %336, !627, !DIExpression(), !667)
  br label %429, !dbg !1012

337:                                              ; preds = %1, %1, %1, %1
  %338 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1013
  tail call void @Ramp_Start(ptr noundef %338, float noundef 0x3F9EB851E0000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !1014
  %339 = load i32, ptr addrspace(271) %8, align 4, !dbg !1015
  %340 = add nsw i32 %339, 1, !dbg !1016
  store i32 %340, ptr addrspace(271) %8, align 4, !dbg !1017
  br label %341, !dbg !1018

341:                                              ; preds = %1, %1, %1, %1, %337
  tail call void @HudSprite_Show(ptr noundef %24, i32 noundef 0) #11, !dbg !1019
    #dbg_value(ptr poison, !750, !DIExpression(), !1020)
  %342 = tail call ptr @Battle_GetWork() #11, !dbg !1023
  %343 = getelementptr inbounds nuw i8, ptr %342, i64 6640, !dbg !1024
  %344 = load i64, ptr %343, align 8, !dbg !1024
  %345 = and i64 %344, 256, !dbg !1025
  %346 = icmp eq i64 %345, 0, !dbg !1026
  br i1 %346, label %347, label %429, !dbg !1027

347:                                              ; preds = %341
  %348 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1028
    #dbg_value(ptr %348, !750, !DIExpression(), !1020)
  %349 = tail call i32 @Ramp_Step(ptr noundef %348) #11, !dbg !1029
    #dbg_value(i32 %349, !753, !DIExpression(), !1020)
  %350 = icmp eq i32 %349, 0, !dbg !1030
  br i1 %350, label %429, label %351, !dbg !1031

351:                                              ; preds = %347
  %352 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1032
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %352, i32 128, !dbg !1034
  %354 = getelementptr inbounds i32, ptr addrspace(271) %353, i32 %4, !dbg !1032
  %355 = load i32, ptr addrspace(271) %354, align 4, !dbg !1035
  %356 = add nsw i32 %355, 1, !dbg !1036
  store i32 %356, ptr addrspace(271) %354, align 4, !dbg !1037
  %357 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1038
  %358 = getelementptr inbounds nuw i8, ptr addrspace(271) %357, i32 128, !dbg !1039
  %359 = getelementptr inbounds i32, ptr addrspace(271) %358, i32 %4, !dbg !1038
  %360 = load i32, ptr addrspace(271) %359, align 4, !dbg !1040
  %361 = trunc i32 %360 to i16, !dbg !1041
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !1042
  store i16 %361, ptr addrspace(271) %362, align 4, !dbg !1043
  %363 = load i32, ptr addrspace(271) %8, align 4, !dbg !1044
  %364 = add nsw i32 %363, 1, !dbg !1045
  store i32 %364, ptr addrspace(271) %8, align 4, !dbg !1046
  %365 = icmp eq i32 %364, 20, !dbg !1047
  br i1 %365, label %366, label %429, !dbg !1049

366:                                              ; preds = %351
  %367 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1050
  %368 = getelementptr inbounds nuw i8, ptr addrspace(271) %367, i32 184, !dbg !1052
  %369 = getelementptr inbounds i32, ptr addrspace(271) %368, i32 %4, !dbg !1050
  store i32 1, ptr addrspace(271) %369, align 4, !dbg !1053
  br label %429, !dbg !1054

370:                                              ; preds = %1, %1, %1, %1
  %371 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1055
  tail call void @Ramp_Start(ptr noundef %371, float noundef 0x3F9EB851E0000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !1056
  %372 = load i32, ptr addrspace(271) %8, align 4, !dbg !1057
  %373 = add nsw i32 %372, 1, !dbg !1058
  store i32 %373, ptr addrspace(271) %8, align 4, !dbg !1059
  br label %374, !dbg !1060

374:                                              ; preds = %1, %1, %1, %1, %370
  tail call void @HudSprite_Show(ptr noundef %24, i32 noundef 0) #11, !dbg !1061
    #dbg_value(ptr poison, !750, !DIExpression(), !1062)
  %375 = tail call ptr @Battle_GetWork() #11, !dbg !1065
  %376 = getelementptr inbounds nuw i8, ptr %375, i64 6640, !dbg !1066
  %377 = load i64, ptr %376, align 8, !dbg !1066
  %378 = and i64 %377, 256, !dbg !1067
  %379 = icmp eq i64 %378, 0, !dbg !1068
  br i1 %379, label %380, label %429, !dbg !1069

380:                                              ; preds = %374
  %381 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1070
    #dbg_value(ptr %381, !750, !DIExpression(), !1062)
  %382 = tail call i32 @Ramp_Step(ptr noundef %381) #11, !dbg !1071
    #dbg_value(i32 %382, !753, !DIExpression(), !1062)
  %383 = icmp eq i32 %382, 0, !dbg !1072
  br i1 %383, label %429, label %384, !dbg !1073

384:                                              ; preds = %380
  %385 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1074
  %386 = getelementptr inbounds nuw i8, ptr addrspace(271) %385, i32 128, !dbg !1076
  %387 = getelementptr inbounds i32, ptr addrspace(271) %386, i32 %4, !dbg !1074
  %388 = load i32, ptr addrspace(271) %387, align 4, !dbg !1077
  %389 = add nsw i32 %388, -1, !dbg !1078
  store i32 %389, ptr addrspace(271) %387, align 4, !dbg !1079
  %390 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1080
  %391 = getelementptr inbounds nuw i8, ptr addrspace(271) %390, i32 128, !dbg !1081
  %392 = getelementptr inbounds i32, ptr addrspace(271) %391, i32 %4, !dbg !1080
  %393 = load i32, ptr addrspace(271) %392, align 4, !dbg !1082
  %394 = trunc i32 %393 to i16, !dbg !1083
  %395 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 32, !dbg !1084
  store i16 %394, ptr addrspace(271) %395, align 4, !dbg !1085
  %396 = load i32, ptr addrspace(271) %8, align 4, !dbg !1086
  %397 = add nsw i32 %396, 1, !dbg !1087
  store i32 %397, ptr addrspace(271) %8, align 4, !dbg !1088
  %398 = icmp eq i32 %397, 28, !dbg !1089
  br i1 %398, label %399, label %429, !dbg !1091

399:                                              ; preds = %384
  store i32 12, ptr addrspace(271) %8, align 4, !dbg !1092
  %400 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1094
  %401 = getelementptr inbounds nuw i8, ptr addrspace(271) %400, i32 184, !dbg !1095
  %402 = getelementptr inbounds i32, ptr addrspace(271) %401, i32 %4, !dbg !1094
  store i32 0, ptr addrspace(271) %402, align 4, !dbg !1096
  br label %429, !dbg !1097

403:                                              ; preds = %1
  %404 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1098
  tail call void @Ramp_Start(ptr noundef %404, float noundef 0x3FD1EB8500000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !1099
  %405 = load i32, ptr addrspace(271) %8, align 4, !dbg !1100
  %406 = add nsw i32 %405, 1, !dbg !1101
  store i32 %406, ptr addrspace(271) %8, align 4, !dbg !1102
  br label %407, !dbg !1103

407:                                              ; preds = %1, %403
  tail call void @HudSprite_Show(ptr noundef %24, i32 noundef 0) #11, !dbg !1104
    #dbg_value(ptr poison, !750, !DIExpression(), !1105)
  %408 = tail call ptr @Battle_GetWork() #11, !dbg !1108
  %409 = getelementptr inbounds nuw i8, ptr %408, i64 6640, !dbg !1109
  %410 = load i64, ptr %409, align 8, !dbg !1109
  %411 = and i64 %410, 256, !dbg !1110
  %412 = icmp eq i64 %411, 0, !dbg !1111
  br i1 %412, label %413, label %418, !dbg !1112

413:                                              ; preds = %407
  %414 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1113
    #dbg_value(ptr %414, !750, !DIExpression(), !1105)
  %415 = tail call i32 @Ramp_Step(ptr noundef %414) #11, !dbg !1114
    #dbg_value(i32 %415, !753, !DIExpression(), !1105)
  %416 = icmp eq i32 %415, 0, !dbg !1115
  br i1 %416, label %418, label %417, !dbg !1116

417:                                              ; preds = %413
  store i32 42, ptr addrspace(271) %8, align 4, !dbg !1117
  br label %418, !dbg !1119

418:                                              ; preds = %407, %417, %413
  %419 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 16, !dbg !1120
  %420 = load float, ptr addrspace(271) %419, align 4, !dbg !1121
    #dbg_value(float %420, !627, !DIExpression(), !667)
  br label %429, !dbg !1122

421:                                              ; preds = %1
  tail call void @HudNode_Show(ptr noundef %0, i32 noundef 0) #11, !dbg !1123
  tail call void @HudSprite_Show(ptr noundef %28, i32 noundef 0) #11, !dbg !1124
  tail call void @HudSprite_Show(ptr noundef %29, i32 noundef 0) #11, !dbg !1125
  tail call void @HudSprite_Show(ptr noundef %18, i32 noundef 0) #11, !dbg !1126
  tail call void @HudSprite_Show(ptr noundef %24, i32 noundef 0) #11, !dbg !1127
  %422 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1128
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %422, i32 192, !dbg !1129
  %424 = getelementptr inbounds i32, ptr addrspace(271) %423, i32 %4, !dbg !1128
  store i32 13, ptr addrspace(271) %424, align 4, !dbg !1130
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !1131
  br label %429, !dbg !1132

425:                                              ; preds = %1
  tail call void @HudNode_Show(ptr noundef %0, i32 noundef 0) #11, !dbg !1133
  tail call void @HudSprite_Show(ptr noundef %28, i32 noundef 0) #11, !dbg !1134
  tail call void @HudSprite_Show(ptr noundef %29, i32 noundef 0) #11, !dbg !1135
  tail call void @HudSprite_Show(ptr noundef %18, i32 noundef 0) #11, !dbg !1136
  tail call void @HudSprite_Show(ptr noundef %24, i32 noundef 0) #11, !dbg !1137
  %426 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1138
  %427 = getelementptr inbounds nuw i8, ptr addrspace(271) %426, i32 192, !dbg !1139
  %428 = getelementptr inbounds i32, ptr addrspace(271) %427, i32 %4, !dbg !1138
  store i32 13, ptr addrspace(271) %428, align 4, !dbg !1140
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !1141
  br label %429, !dbg !1142

429:                                              ; preds = %374, %341, %380, %399, %384, %347, %366, %351, %96, %118, %425, %421, %418, %334, %286, %256, %183, %180, %93
  %430 = phi float [ 1.000000e+00, %425 ], [ %95, %93 ], [ 1.000000e+00, %96 ], [ 1.000000e+00, %118 ], [ %182, %180 ], [ 1.000000e+00, %183 ], [ %258, %256 ], [ 1.000000e+00, %286 ], [ %336, %334 ], [ 1.000000e+00, %366 ], [ 1.000000e+00, %351 ], [ 1.000000e+00, %347 ], [ 1.000000e+00, %399 ], [ 1.000000e+00, %384 ], [ 1.000000e+00, %380 ], [ %420, %418 ], [ 1.000000e+00, %421 ], [ 1.000000e+00, %341 ], [ 1.000000e+00, %374 ], !dbg !667
    #dbg_value(float %430, !627, !DIExpression(), !667)
  %431 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1143
  %432 = getelementptr inbounds nuw i8, ptr addrspace(271) %431, i32 192, !dbg !1144
  %433 = getelementptr inbounds i32, ptr addrspace(271) %432, i32 %4, !dbg !1143
  %434 = load i32, ptr addrspace(271) %433, align 4, !dbg !1143
  %435 = icmp eq i32 %434, 12, !dbg !1145
  br i1 %435, label %445, label %436, !dbg !1146

436:                                              ; preds = %429
  %437 = getelementptr inbounds nuw i8, ptr addrspace(271) %431, i32 16, !dbg !1147
  %438 = load ptr addrspace(271), ptr addrspace(271) %437, align 4, !dbg !1147
  %439 = getelementptr inbounds nuw i8, ptr addrspace(271) %431, i32 136, !dbg !1149
  %440 = getelementptr inbounds %struct.HudPromptIcon, ptr addrspace(271) %439, i32 %4, !dbg !1150
  %441 = load i32, ptr addrspace(271) %440, align 4, !dbg !1151
  %442 = getelementptr inbounds %struct.HudPromptIconDef, ptr addrspace(271) %438, i32 %441, !dbg !1152
  %443 = addrspacecast ptr addrspace(271) %442 to ptr, !dbg !1153
  %444 = addrspacecast ptr addrspace(271) %440 to ptr, !dbg !1154
  tail call void @HudPrompt_ApplyIconDef(ptr noundef %28, ptr noundef %443, ptr noundef %444) #12, !dbg !1155
  br label %474, !dbg !1156

445:                                              ; preds = %429
  %446 = getelementptr inbounds nuw i8, ptr addrspace(271) %431, i32 128, !dbg !1157
  %447 = icmp eq i32 %17, 1, !dbg !1158
  %448 = load ptr addrspace(271), ptr addrspace(271) %431, align 4, !dbg !1159
  %449 = addrspacecast ptr addrspace(271) %448 to ptr, !dbg !1159
  %450 = getelementptr inbounds i32, ptr addrspace(271) %446, i32 %4, !dbg !1159
  %451 = load i32, ptr addrspace(271) %450, align 4, !dbg !1159
  br i1 %447, label %453, label %452, !dbg !1160

452:                                              ; preds = %445
  tail call void @HudSprite_InitTex(ptr noundef %28, ptr noundef %449, i32 noundef %451, i32 noundef 0) #11, !dbg !1161
  tail call void @HudSprite_Center(ptr noundef %28) #11, !dbg !1163
  br label %474, !dbg !1164

453:                                              ; preds = %445
  %454 = ashr i32 %451, 8, !dbg !1165
  tail call void @HudSprite_InitTex(ptr noundef %28, ptr noundef %449, i32 noundef %454, i32 noundef 0) #11, !dbg !1166
  tail call void @HudSprite_Center(ptr noundef %28) #11, !dbg !1167
  %455 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1168
  %456 = getelementptr inbounds nuw i8, ptr addrspace(271) %455, i32 20, !dbg !1169
  %457 = load i32, ptr addrspace(271) %456, align 4, !dbg !1169
  %458 = tail call i32 @Port_HudSwap() #11, !dbg !1170
  %459 = icmp eq i32 %457, %458, !dbg !1171
  %460 = select i1 %459, i32 -14, i32 14, !dbg !1172
    #dbg_value(i32 %460, !649, !DIExpression(), !1173)
    #dbg_value(ptr addrspace(271) %22, !654, !DIExpression(), !1173)
  tail call void @HudSprite_Move(ptr noundef %28, i32 noundef %460, i32 noundef 0) #11, !dbg !1174
  tail call void @HudSprite_Show(ptr noundef %28, i32 noundef 1) #11, !dbg !1175
  %461 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1176
  %462 = load ptr addrspace(271), ptr addrspace(271) %461, align 4, !dbg !1177
  %463 = addrspacecast ptr addrspace(271) %462 to ptr, !dbg !1176
  %464 = getelementptr inbounds nuw i8, ptr addrspace(271) %461, i32 128, !dbg !1178
  %465 = getelementptr inbounds i32, ptr addrspace(271) %464, i32 %4, !dbg !1179
  %466 = load i32, ptr addrspace(271) %465, align 4, !dbg !1179
  %467 = and i32 %466, 255, !dbg !1180
  tail call void @HudSprite_InitTex(ptr noundef %29, ptr noundef %463, i32 noundef %467, i32 noundef 0) #11, !dbg !1181
  tail call void @HudSprite_Center(ptr noundef %29) #11, !dbg !1182
  %468 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1183
  %469 = getelementptr inbounds nuw i8, ptr addrspace(271) %468, i32 20, !dbg !1184
  %470 = load i32, ptr addrspace(271) %469, align 4, !dbg !1184
  %471 = tail call i32 @Port_HudSwap() #11, !dbg !1185
  %472 = icmp eq i32 %470, %471, !dbg !1186
  %473 = select i1 %472, i32 12, i32 -12, !dbg !1187
    #dbg_value(i32 %473, !655, !DIExpression(), !1188)
    #dbg_value(ptr addrspace(271) %23, !657, !DIExpression(), !1188)
  tail call void @HudSprite_Move(ptr noundef %29, i32 noundef %473, i32 noundef 0) #11, !dbg !1189
  tail call void @HudSprite_Show(ptr noundef %29, i32 noundef 1) #11, !dbg !1190
  br label %474

474:                                              ; preds = %452, %453, %436
  %475 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1191
    #dbg_value(ptr %475, !750, !DIExpression(), !1193)
  %476 = tail call ptr @Battle_GetWork() #11, !dbg !1195
  %477 = getelementptr inbounds nuw i8, ptr %476, i64 6640, !dbg !1196
  %478 = load i64, ptr %477, align 8, !dbg !1196
  %479 = and i64 %478, 256, !dbg !1197
  %480 = icmp eq i64 %479, 0, !dbg !1198
  br i1 %480, label %481, label %492, !dbg !1199

481:                                              ; preds = %474
  %482 = tail call i32 @Ramp_Step(ptr noundef %475) #11, !dbg !1200
    #dbg_value(i32 %482, !753, !DIExpression(), !1193)
  %483 = icmp eq i32 %482, 0, !dbg !1201
  br i1 %483, label %492, label %484, !dbg !1202

484:                                              ; preds = %481
  %485 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !1203
  %486 = load float, ptr addrspace(271) %485, align 4, !dbg !1203
  %487 = fcmp oeq float %486, 1.000000e+00, !dbg !1206
  br i1 %487, label %488, label %489, !dbg !1207

488:                                              ; preds = %484
  tail call void @Ramp_Start(ptr noundef %475, float noundef 0x3FB9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !1208
  br label %492, !dbg !1210

489:                                              ; preds = %484
  %490 = fcmp oeq float %486, 0.000000e+00, !dbg !1211
  br i1 %490, label %491, label %492, !dbg !1213

491:                                              ; preds = %489
  tail call void @Ramp_Start(ptr noundef %475, float noundef 0x3FB9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !1214
  br label %492, !dbg !1216

492:                                              ; preds = %474, %488, %491, %489, %481
  %493 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 16, !dbg !1217
  %494 = load float, ptr addrspace(271) %493, align 4, !dbg !1217
  %495 = fmul float %494, 0x3FD9999980000000, !dbg !1218
  %496 = fadd float %495, 0x3FF3333320000000, !dbg !1219
    #dbg_value(float %496, !644, !DIExpression(), !667)
  %497 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1220
  %498 = getelementptr inbounds nuw i8, ptr addrspace(271) %497, i32 192, !dbg !1222
  %499 = getelementptr inbounds i32, ptr addrspace(271) %498, i32 %4, !dbg !1220
  %500 = load i32, ptr addrspace(271) %499, align 4, !dbg !1220
  %501 = icmp eq i32 %500, 12, !dbg !1223
  %502 = fmul float %496, 0x3FF3333320000000
  %503 = select i1 %501, float %502, float %496, !dbg !1224
    #dbg_value(float %503, !644, !DIExpression(), !667)
  tail call void @HudSprite_Scale(ptr noundef %18, float noundef %503, float noundef %503) #11, !dbg !1225
  %504 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1226
  %505 = getelementptr inbounds nuw i8, ptr addrspace(271) %504, i32 192, !dbg !1227
  %506 = getelementptr inbounds i32, ptr addrspace(271) %505, i32 %4, !dbg !1226
  %507 = load i32, ptr addrspace(271) %506, align 4, !dbg !1226
  %508 = icmp eq i32 %507, 12, !dbg !1228
  %509 = select i1 %508, float 1.000000e+00, float 0x3FF70A3D60000000, !dbg !1229
    #dbg_value(float %509, !644, !DIExpression(), !667)
  tail call void @HudSprite_Scale(ptr noundef %28, float noundef %509, float noundef %509) #11, !dbg !1230
  %510 = fmul float %430, 1.280000e+02, !dbg !1231
  %511 = fptoui float %510 to i8, !dbg !1232
  %512 = zext i8 %511 to i32, !dbg !1232
  tail call void @HudSprite_SetColor(ptr noundef %28, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %512) #11, !dbg !1233
  tail call void @HudSprite_SetColor(ptr noundef %29, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %512) #11, !dbg !1234
  tail call void @HudSprite_SetColor(ptr noundef %18, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %512) #11, !dbg !1235
  %513 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !1236
  %514 = load float, ptr addrspace(271) %513, align 4, !dbg !1236
  %515 = fmul float %514, 0x4004CCCCC0000000, !dbg !1237
  %516 = fadd float %515, 0xBFE9999980000000, !dbg !1238
    #dbg_value(float %516, !658, !DIExpression(), !1239)
  %517 = fcmp olt float %516, 1.000000e+00, !dbg !1240
  %518 = fmul float %430, %516, !dbg !1242
  %519 = select i1 %517, float %518, float %430, !dbg !1242
    #dbg_value(float %519, !627, !DIExpression(), !667)
  %520 = fcmp ogt float %519, 0.000000e+00, !dbg !1243
  %521 = select i1 %520, float %519, float 0.000000e+00, !dbg !1244
  %522 = fmul float %519, %521, !dbg !1245
    #dbg_value(float %522, !660, !DIExpression(), !1239)
  %523 = fmul float %522, 1.280000e+02, !dbg !1246
  %524 = fptoui float %523 to i8, !dbg !1247
  %525 = zext i8 %524 to i32, !dbg !1247
  tail call void @HudSprite_SetColor(ptr noundef %24, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %525) #11, !dbg !1248
  %526 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1249
  %527 = getelementptr inbounds nuw i8, ptr addrspace(271) %526, i32 184, !dbg !1250
  %528 = getelementptr inbounds i32, ptr addrspace(271) %527, i32 %4, !dbg !1249
  %529 = load i32, ptr addrspace(271) %528, align 4, !dbg !1249
  %530 = tail call i32 @Port_HudSwap() #11, !dbg !1251
  %531 = xor i32 %529, %530, !dbg !1252
  %532 = xor i32 %531, %4, !dbg !1252
    #dbg_value(i32 %532, !661, !DIExpression(), !1253)
    #dbg_value(ptr addrspace(271) %22, !663, !DIExpression(), !1253)
  tail call void @HudSprite_SetMirror(ptr noundef %28, i32 noundef %532) #11, !dbg !1254
  %533 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1255
  %534 = getelementptr inbounds nuw i8, ptr addrspace(271) %533, i32 184, !dbg !1256
  %535 = getelementptr inbounds i32, ptr addrspace(271) %534, i32 %4, !dbg !1255
  %536 = load i32, ptr addrspace(271) %535, align 4, !dbg !1255
  %537 = tail call i32 @Port_HudSwap() #11, !dbg !1257
  %538 = xor i32 %536, %537, !dbg !1258
  %539 = xor i32 %538, %4, !dbg !1258
    #dbg_value(i32 %539, !664, !DIExpression(), !1259)
    #dbg_value(ptr addrspace(271) %23, !666, !DIExpression(), !1259)
  tail call void @HudSprite_SetMirror(ptr noundef %29, i32 noundef %539) #11, !dbg !1260
  tail call void @HudSprite_Move(ptr noundef %18, i32 noundef 1, i32 noundef -2) #11, !dbg !1261
  ret void, !dbg !1262
}

; Function Attrs: noimplicitfloat
declare !dbg !1263 dso_local void @HudSprite_InitTex(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1267 dso_local void @HudSprite_Move(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1268 dso_local void @HudNode_Show(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1271 dso_local void @HudSprite_Show(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1274 dso_local void @Ramp_Start(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1277 dso_local i32 @Port_HudSwap() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1280 dso_local void @HudSprite_Scale(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1283 dso_local void @HudSprite_SetColor(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1284 dso_local void @HudSprite_SetMirror(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_UpdateCue() #1 !dbg !1285 {
  %1 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1298
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 660, !dbg !1299
    #dbg_value(ptr addrspace(271) %2, !1287, !DIExpression(), !1300)
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 656, !dbg !1301
    #dbg_value(ptr addrspace(271) %3, !1288, !DIExpression(), !1300)
    #dbg_value(float 1.000000e+00, !1289, !DIExpression(), !1300)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1302
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1303
    #dbg_value(i32 %5, !1290, !DIExpression(), !1300)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !1304
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !1304
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 140, !dbg !1305
    #dbg_value(ptr addrspace(271) %8, !1291, !DIExpression(), !1300)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 112, !dbg !1306
    #dbg_value(ptr addrspace(271) %9, !1292, !DIExpression(), !1300)
  %10 = sext i32 %5 to i64, !dbg !1307
  %11 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %10, !dbg !1307
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 384, !dbg !1308
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !1309
    #dbg_value(ptr addrspace(271) %13, !1293, !DIExpression(), !1300)
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !1310
    #dbg_value(i32 %14, !1294, !DIExpression(), !1300)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 684, !dbg !1311
    #dbg_value(ptr addrspace(271) %15, !1295, !DIExpression(), !1300)
  %16 = icmp sgt i32 %14, 3, !dbg !1312
  br i1 %16, label %17, label %20, !dbg !1314

17:                                               ; preds = %0
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !1315
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1317
    #dbg_value(i32 %19, !1294, !DIExpression(), !1300)
  br label %20, !dbg !1318

20:                                               ; preds = %17, %0
  %21 = phi i32 [ %19, %17 ], [ %14, %0 ], !dbg !1300
    #dbg_value(i32 %21, !1294, !DIExpression(), !1300)
  %22 = icmp eq i32 %5, 0, !dbg !1319
  br i1 %22, label %23, label %125, !dbg !1321

23:                                               ; preds = %20
  %24 = sext i32 %21 to i64, !dbg !1322
  %25 = getelementptr inbounds %struct.HudPromptIconDef, ptr @gHudPromptCueDefs, i64 %24, !dbg !1323
  %26 = addrspacecast ptr %25 to ptr addrspace(271), !dbg !1324
    #dbg_value(ptr addrspace(271) %26, !1296, !DIExpression(), !1300)
  %27 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1325
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 12, !dbg !1326
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !1326
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !1327
  %31 = load i8, ptr addrspace(271) %26, align 2, !dbg !1328
  %32 = zext i8 %31 to i32, !dbg !1329
  tail call void @HudSprite_InitTex(ptr noundef %27, ptr noundef %30, i32 noundef %32, i32 noundef 0) #11, !dbg !1330
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 2, !dbg !1331
  %34 = load i8, ptr addrspace(271) %33, align 2, !dbg !1331
  %35 = zext i8 %34 to i32, !dbg !1332
  %36 = add nuw nsw i32 %35, 1, !dbg !1333
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 1, !dbg !1334
  %38 = load i8, ptr addrspace(271) %37, align 1, !dbg !1334
  %39 = zext i8 %38 to i32, !dbg !1335
  %40 = tail call i32 @llvm.umin.i32(i32 %36, i32 %39), !dbg !1336
  tail call void @HudSprite_SetRect(ptr noundef %27, i32 noundef 0, i32 noundef %40, i32 noundef 0, i32 noundef %39) #11, !dbg !1337
  %41 = load i8, ptr addrspace(271) %33, align 2, !dbg !1338
  %42 = zext i8 %41 to i32, !dbg !1339
  %43 = add nuw nsw i32 %42, 1, !dbg !1340
  %44 = load i8, ptr addrspace(271) %37, align 1, !dbg !1341
  %45 = zext i8 %44 to i32, !dbg !1342
  %46 = tail call i32 @llvm.umin.i32(i32 %43, i32 %45), !dbg !1343
  tail call void @HudSprite_SetUv(ptr noundef %27, i32 noundef 0, i32 noundef %46, i32 noundef 0, i32 noundef %45) #11, !dbg !1344
  tail call void @HudSprite_Center(ptr noundef %27) #11, !dbg !1345
  %47 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1346
  %48 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1347
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !1348
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !1347
  tail call void @HudSprite_InitTex(ptr noundef %47, ptr noundef %50, i32 noundef 8, i32 noundef 0) #11, !dbg !1349
  tail call void @HudSprite_Center(ptr noundef %47) #11, !dbg !1350
  tail call void @HudSprite_Show(ptr noundef %27, i32 noundef 1) #11, !dbg !1351
  tail call void @HudSprite_Show(ptr noundef %47, i32 noundef 1) #11, !dbg !1352
  %51 = load i32, ptr addrspace(271) %3, align 4, !dbg !1353
  switch i32 %51, label %83 [
    i32 0, label %52
    i32 1, label %55
    i32 2, label %84
    i32 3, label %69
  ], !dbg !1354

52:                                               ; preds = %23
  %53 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1355
  tail call void @Ramp_Start(ptr noundef %53, float noundef 0x3FD1EB8500000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !1357
  %54 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1358
  tail call void @Ramp_Start(ptr noundef %54, float noundef 0x3FB9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !1359
  store i32 1, ptr addrspace(271) %3, align 4, !dbg !1360
  br label %55, !dbg !1361

55:                                               ; preds = %23, %52
    #dbg_value(ptr poison, !750, !DIExpression(), !1362)
  %56 = tail call ptr @Battle_GetWork() #11, !dbg !1365
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 6640, !dbg !1366
  %58 = load i64, ptr %57, align 8, !dbg !1366
  %59 = and i64 %58, 256, !dbg !1367
  %60 = icmp eq i64 %59, 0, !dbg !1368
  br i1 %60, label %61, label %66, !dbg !1369

61:                                               ; preds = %55
  %62 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1370
    #dbg_value(ptr %62, !750, !DIExpression(), !1362)
  %63 = tail call i32 @Ramp_Step(ptr noundef %62) #11, !dbg !1371
    #dbg_value(i32 %63, !753, !DIExpression(), !1362)
  %64 = icmp eq i32 %63, 0, !dbg !1372
  br i1 %64, label %66, label %65, !dbg !1373

65:                                               ; preds = %61
  store i32 2, ptr addrspace(271) %3, align 4, !dbg !1374
  br label %66, !dbg !1376

66:                                               ; preds = %55, %65, %61
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 676, !dbg !1377
  %68 = load float, ptr addrspace(271) %67, align 4, !dbg !1378
    #dbg_value(float %68, !1289, !DIExpression(), !1300)
  br label %84, !dbg !1379

69:                                               ; preds = %23
    #dbg_value(ptr poison, !750, !DIExpression(), !1380)
  %70 = tail call ptr @Battle_GetWork() #11, !dbg !1383
  %71 = getelementptr inbounds nuw i8, ptr %70, i64 6640, !dbg !1384
  %72 = load i64, ptr %71, align 8, !dbg !1384
  %73 = and i64 %72, 256, !dbg !1385
  %74 = icmp eq i64 %73, 0, !dbg !1386
  br i1 %74, label %75, label %80, !dbg !1387

75:                                               ; preds = %69
  %76 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1388
    #dbg_value(ptr %76, !750, !DIExpression(), !1380)
  %77 = tail call i32 @Ramp_Step(ptr noundef %76) #11, !dbg !1389
    #dbg_value(i32 %77, !753, !DIExpression(), !1380)
  %78 = icmp eq i32 %77, 0, !dbg !1390
  br i1 %78, label %80, label %79, !dbg !1391

79:                                               ; preds = %75
  store i32 4, ptr addrspace(271) %3, align 4, !dbg !1392
  br label %80, !dbg !1394

80:                                               ; preds = %69, %79, %75
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 676, !dbg !1395
  %82 = load float, ptr addrspace(271) %81, align 4, !dbg !1396
    #dbg_value(float %82, !1289, !DIExpression(), !1300)
  br label %84, !dbg !1397

83:                                               ; preds = %23
  tail call void @HudSprite_Show(ptr noundef %27, i32 noundef 0) #11, !dbg !1398
  tail call void @HudSprite_Show(ptr noundef %47, i32 noundef 0) #11, !dbg !1399
  store i32 4, ptr addrspace(271) %3, align 4, !dbg !1400
  br label %84, !dbg !1401

84:                                               ; preds = %83, %80, %23, %66
  %85 = phi float [ 1.000000e+00, %83 ], [ %68, %66 ], [ 1.000000e+00, %23 ], [ %82, %80 ], !dbg !1300
    #dbg_value(float %85, !1289, !DIExpression(), !1300)
  %86 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1402
    #dbg_value(ptr %86, !750, !DIExpression(), !1404)
  %87 = tail call ptr @Battle_GetWork() #11, !dbg !1406
  %88 = getelementptr inbounds nuw i8, ptr %87, i64 6640, !dbg !1407
  %89 = load i64, ptr %88, align 8, !dbg !1407
  %90 = and i64 %89, 256, !dbg !1408
  %91 = icmp eq i64 %90, 0, !dbg !1409
  br i1 %91, label %92, label %103, !dbg !1410

92:                                               ; preds = %84
  %93 = tail call i32 @Ramp_Step(ptr noundef %86) #11, !dbg !1411
    #dbg_value(i32 %93, !753, !DIExpression(), !1404)
  %94 = icmp eq i32 %93, 0, !dbg !1412
  br i1 %94, label %103, label %95, !dbg !1413

95:                                               ; preds = %92
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 700, !dbg !1414
  %97 = load float, ptr addrspace(271) %96, align 4, !dbg !1414
  %98 = fcmp oeq float %97, 1.000000e+00, !dbg !1417
  br i1 %98, label %99, label %100, !dbg !1418

99:                                               ; preds = %95
  tail call void @Ramp_Start(ptr noundef %86, float noundef 0x3FB9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !1419
  br label %103, !dbg !1421

100:                                              ; preds = %95
  %101 = fcmp oeq float %97, 0.000000e+00, !dbg !1422
  br i1 %101, label %102, label %103, !dbg !1424

102:                                              ; preds = %100
  tail call void @Ramp_Start(ptr noundef %86, float noundef 0x3FB9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !1425
  br label %103, !dbg !1427

103:                                              ; preds = %84, %99, %102, %100, %92
  %104 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1428
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 708, !dbg !1430
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !1430
  %107 = icmp eq i32 %106, 0, !dbg !1431
  br i1 %107, label %108, label %114, !dbg !1432

108:                                              ; preds = %103
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 700, !dbg !1433
  %110 = load float, ptr addrspace(271) %109, align 4, !dbg !1433
  %111 = fmul float %110, 0x3FD9999980000000, !dbg !1435
  %112 = fadd float %111, 0x3FF3333320000000, !dbg !1436
  %113 = fmul float %112, 0x3FF3333320000000, !dbg !1437
    #dbg_value(float %113, !1297, !DIExpression(), !1300)
  br label %114

114:                                              ; preds = %103, %108
  %115 = phi float [ %113, %108 ], [ 0x3FF3333320000000, %103 ], !dbg !1438
    #dbg_value(float %115, !1297, !DIExpression(), !1300)
  tail call void @HudSprite_Scale(ptr noundef %47, float noundef %115, float noundef %115) #11, !dbg !1439
  tail call void @HudSprite_Scale(ptr noundef %27, float noundef 0x3FF3333320000000, float noundef 0x3FF3333320000000) #11, !dbg !1440
  tail call void @HudSprite_Move(ptr noundef %27, i32 noundef 2, i32 noundef 0) #11, !dbg !1441
  %116 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1442
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 708, !dbg !1444
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !1444
  %119 = icmp eq i32 %118, 0, !dbg !1445
  %120 = fmul float %85, 5.000000e-01
  %121 = select i1 %119, float %85, float %120, !dbg !1446
    #dbg_value(float %121, !1289, !DIExpression(), !1300)
  %122 = fmul float %121, 1.280000e+02, !dbg !1447
  %123 = fptoui float %122 to i8, !dbg !1448
  %124 = zext i8 %123 to i32, !dbg !1448
  tail call void @HudSprite_SetColor(ptr noundef %27, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %124) #11, !dbg !1449
  tail call void @HudSprite_SetColor(ptr noundef %47, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %124) #11, !dbg !1450
  tail call void @HudSprite_Move(ptr noundef %47, i32 noundef 1, i32 noundef -2) #11, !dbg !1451
  br label %125, !dbg !1452

125:                                              ; preds = %20, %114
  ret void, !dbg !1453
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_DrawButton() #1 !dbg !1454 {
  %1 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1468
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1469
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1470
    #dbg_value(i32 %3, !1457, !DIExpression(), !1471)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 192, !dbg !1472
  %5 = sext i32 %3 to i64, !dbg !1473
  %6 = getelementptr inbounds i32, ptr addrspace(271) %4, i32 %3, !dbg !1473
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !1474
    #dbg_value(i32 %7, !1459, !DIExpression(), !1471)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !1475
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !1475
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 28, !dbg !1476
    #dbg_value(ptr addrspace(271) %10, !1460, !DIExpression(), !1471)
  %11 = tail call i32 @Battle_IsSplitScreen() #11, !dbg !1477
  %12 = icmp eq i32 %11, 0, !dbg !1478
  %13 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1479
  br i1 %12, label %14, label %45, !dbg !1481

14:                                               ; preds = %0
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 712, !dbg !1482
  %16 = getelementptr inbounds i32, ptr addrspace(271) %15, i32 %3, !dbg !1483
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1483
  %18 = icmp eq i32 %17, 0, !dbg !1484
  %19 = icmp ult i32 %7, 13, !dbg !1485
  %20 = select i1 %18, i1 %19, i1 false, !dbg !1485
  br i1 %20, label %21, label %45, !dbg !1485

21:                                               ; preds = %14
  %22 = getelementptr inbounds i32, ptr @sHudPromptActionHint, i64 %5, !dbg !1486
  %23 = load i32, ptr %22, align 4, !dbg !1487
    #dbg_value(i32 %23, !1461, !DIExpression(), !1488)
  %24 = getelementptr %struct.Ramp, ptr addrspace(271) %13, i32 %3, !dbg !1489
  %25 = getelementptr i8, ptr addrspace(271) %24, i32 48, !dbg !1490
  %26 = load float, ptr addrspace(271) %25, align 4, !dbg !1490
  %27 = fmul float %26, 2.550000e+02, !dbg !1491
  %28 = fptosi float %27 to i32, !dbg !1492
    #dbg_value(i32 %28, !1464, !DIExpression(), !1488)
  %29 = load i32, ptr addrspace(271) %10, align 4, !dbg !1493
  %30 = and i32 %29, 1, !dbg !1494
  %31 = icmp eq i32 %30, 0, !dbg !1495
  br i1 %31, label %32, label %37, !dbg !1496

32:                                               ; preds = %21
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 55, !dbg !1497
  %34 = load i8, ptr addrspace(271) %33, align 1, !dbg !1497
  %35 = zext i8 %34 to i32, !dbg !1498
  %36 = shl nuw nsw i32 %35, 1, !dbg !1499
  br label %37, !dbg !1500

37:                                               ; preds = %21, %32
  %38 = phi i32 [ %36, %32 ], [ 0, %21 ], !dbg !1501
    #dbg_value(i32 %38, !1465, !DIExpression(), !1488)
    #dbg_value(i32 %7, !1466, !DIExpression(), !1488)
  %39 = tail call i32 @Port_HudSwap() #11, !dbg !1502
  %40 = xor i32 %39, %3, !dbg !1503
    #dbg_value(i32 %40, !1467, !DIExpression(), !1488)
  %41 = tail call i32 @Port_EsenciaCombatPrompt(i32 noundef %40, i32 noundef %7, i32 noundef %38, i32 noundef %28, i32 noundef %23) #11, !dbg !1504
  %42 = icmp eq i32 %41, 0, !dbg !1505
  br i1 %42, label %43, label %150, !dbg !1506

43:                                               ; preds = %37
  %44 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1479
  br label %45, !dbg !1506

45:                                               ; preds = %43, %14, %0
  %46 = phi ptr addrspace(271) [ %44, %43 ], [ %13, %14 ], [ %13, %0 ], !dbg !1479
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 12, !dbg !1507
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !1507
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1508
    #dbg_value(i32 %49, !417, !DIExpression(), !1509)
    #dbg_value(i32 0, !418, !DIExpression(), !1509)
  %50 = icmp sgt i32 %49, 0, !dbg !1510
  br i1 %50, label %51, label %110, !dbg !1511

51:                                               ; preds = %45
  %52 = and i32 %49, 3, !dbg !1512
  %53 = icmp ult i32 %49, 4, !dbg !1512
  br i1 %53, label %92, label %54, !dbg !1512

54:                                               ; preds = %51
  %55 = and i32 %49, 2147483644, !dbg !1512
  br label %56, !dbg !1512

56:                                               ; preds = %56, %54
  %57 = phi i32 [ 0, %54 ], [ %87, %56 ]
  %58 = phi i32 [ 0, %54 ], [ %88, %56 ]
    #dbg_value(i32 %57, !418, !DIExpression(), !1509)
  %59 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1513
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 12, !dbg !1514
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !1514
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 16, !dbg !1515
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !1515
  %64 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %63, i32 %57, !dbg !1516
    #dbg_value(ptr addrspace(271) %64, !419, !DIExpression(), !1517)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 40, !dbg !1518
  store i32 0, ptr addrspace(271) %65, align 4, !dbg !1519
    #dbg_value(i32 %57, !418, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1509)
  %66 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1513
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 12, !dbg !1514
  %68 = load ptr addrspace(271), ptr addrspace(271) %67, align 4, !dbg !1514
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 16, !dbg !1515
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !1515
  %71 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %70, i32 %57, !dbg !1520
    #dbg_value(ptr addrspace(271) %71, !419, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !1517)
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 104, !dbg !1518
  store i32 0, ptr addrspace(271) %72, align 4, !dbg !1521
    #dbg_value(i32 %57, !418, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !1509)
  %73 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1513
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 12, !dbg !1514
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !1514
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 16, !dbg !1515
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !1515
  %78 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %77, i32 %57, !dbg !1522
    #dbg_value(ptr addrspace(271) %78, !419, !DIExpression(DW_OP_plus_uconst, 128, DW_OP_stack_value), !1517)
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 168, !dbg !1518
  store i32 0, ptr addrspace(271) %79, align 4, !dbg !1523
    #dbg_value(i32 %57, !418, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1509)
  %80 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1513
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 12, !dbg !1514
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !1514
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 16, !dbg !1515
  %84 = load ptr addrspace(271), ptr addrspace(271) %83, align 4, !dbg !1515
  %85 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %84, i32 %57, !dbg !1524
    #dbg_value(ptr addrspace(271) %85, !419, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !1517)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 232, !dbg !1518
  store i32 0, ptr addrspace(271) %86, align 4, !dbg !1525
  %87 = add nuw nsw i32 %57, 4, !dbg !1526
    #dbg_value(i32 %87, !418, !DIExpression(), !1509)
  %88 = add i32 %58, 4, !dbg !1527
  %89 = icmp eq i32 %88, %55, !dbg !1527
  br i1 %89, label %90, label %56, !dbg !1527, !llvm.loop !1528

90:                                               ; preds = %56
  %91 = icmp eq i32 %52, 0, !dbg !1512
  br i1 %91, label %108, label %92, !dbg !1512

92:                                               ; preds = %90, %51
  %93 = phi i32 [ 0, %51 ], [ %87, %90 ]
  %94 = icmp ne i32 %52, 0, !dbg !1530
  tail call void @llvm.assume(i1 %94), !dbg !1530
  br label %95, !dbg !1530

95:                                               ; preds = %95, %92
  %96 = phi i32 [ %105, %95 ], [ %93, %92 ]
  %97 = phi i32 [ %106, %95 ], [ 0, %92 ]
    #dbg_value(i32 %96, !418, !DIExpression(), !1509)
  %98 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1513
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 12, !dbg !1514
  %100 = load ptr addrspace(271), ptr addrspace(271) %99, align 4, !dbg !1514
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 16, !dbg !1515
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !1515
  %103 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %102, i32 %96, !dbg !1531
    #dbg_value(ptr addrspace(271) %103, !419, !DIExpression(), !1517)
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 40, !dbg !1518
  store i32 0, ptr addrspace(271) %104, align 4, !dbg !1532
  %105 = add nuw nsw i32 %96, 1, !dbg !1533
    #dbg_value(i32 %105, !418, !DIExpression(), !1509)
  %106 = add i32 %97, 1, !dbg !1534
  %107 = icmp eq i32 %106, %52, !dbg !1534
  br i1 %107, label %108, label %95, !dbg !1534, !llvm.loop !1535

108:                                              ; preds = %95, %90
  %109 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1536
  br label %110, !dbg !1536

110:                                              ; preds = %108, %45
  %111 = phi ptr addrspace(271) [ %109, %108 ], [ %46, %45 ], !dbg !1536
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 4, !dbg !1537
  %113 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !1537
  %114 = addrspacecast ptr addrspace(271) %113 to ptr, !dbg !1538
  %115 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !1539
  %116 = addrspacecast ptr addrspace(271) %115 to ptr, !dbg !1540
  tail call void @HudSprite_Draw(ptr noundef %114, ptr noundef %116, i32 noundef 0) #11, !dbg !1541
  %117 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1542
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 4, !dbg !1543
  %119 = load ptr addrspace(271), ptr addrspace(271) %118, align 4, !dbg !1543
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %119, i32 28, !dbg !1544
    #dbg_value(ptr addrspace(271) %120, !1456, !DIExpression(), !1545)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 192, !dbg !1546
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 20, !dbg !1548
  %123 = load i32, ptr addrspace(271) %122, align 4, !dbg !1548
  %124 = getelementptr inbounds i32, ptr addrspace(271) %121, i32 %123, !dbg !1549
  %125 = load i32, ptr addrspace(271) %124, align 4, !dbg !1549
  %126 = icmp eq i32 %125, 12, !dbg !1550
  %127 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !1551
  br i1 %126, label %132, label %128, !dbg !1552

128:                                              ; preds = %110
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 12, !dbg !1553
  %130 = load ptr addrspace(271), ptr addrspace(271) %129, align 4, !dbg !1553
  %131 = addrspacecast ptr addrspace(271) %130 to ptr, !dbg !1555
  tail call void @HudSprite_DrawAt(ptr noundef %127, ptr noundef %131, i32 noundef 0, i32 noundef 10880, i32 noundef 11408) #11, !dbg !1556
  br label %135, !dbg !1557

132:                                              ; preds = %110
  %133 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !1558
  %134 = addrspacecast ptr addrspace(271) %133 to ptr, !dbg !1560
  tail call void @HudSprite_Draw(ptr noundef %127, ptr noundef %134, i32 noundef 0) #11, !dbg !1561
  br label %135

135:                                              ; preds = %132, %128
  %136 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1562
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 4, !dbg !1563
  %138 = load ptr addrspace(271), ptr addrspace(271) %137, align 4, !dbg !1563
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 56, !dbg !1562
  %140 = addrspacecast ptr addrspace(271) %139 to ptr, !dbg !1564
  %141 = load ptr addrspace(271), ptr addrspace(271) %136, align 4, !dbg !1565
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !1566
  tail call void @HudSprite_Draw(ptr noundef %140, ptr noundef %142, i32 noundef 0) #11, !dbg !1567
  %143 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1568
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 4, !dbg !1569
  %145 = load ptr addrspace(271), ptr addrspace(271) %144, align 4, !dbg !1569
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 84, !dbg !1568
  %147 = addrspacecast ptr addrspace(271) %146 to ptr, !dbg !1570
  %148 = load ptr addrspace(271), ptr addrspace(271) %143, align 4, !dbg !1571
  %149 = addrspacecast ptr addrspace(271) %148 to ptr, !dbg !1572
  tail call void @HudSprite_Draw(ptr noundef %147, ptr noundef %149, i32 noundef 0) #11, !dbg !1573
  br label %150, !dbg !1574

150:                                              ; preds = %37, %135
  ret void, !dbg !1575
}

; Function Attrs: noimplicitfloat
declare !dbg !1576 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1579 dso_local i32 @Port_EsenciaCombatPrompt(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1582 dso_local void @HudSprite_Draw(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1585 dso_local void @HudSprite_DrawAt(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_DrawCue() #1 !dbg !1588 {
  %1 = tail call i32 @Port_StoryPromptView() #11, !dbg !1589
  %2 = icmp eq i32 %1, 0, !dbg !1592
  br i1 %2, label %3, label %88, !dbg !1593

3:                                                ; preds = %0
  %4 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1594
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !1596
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1596
  %7 = icmp eq i32 %6, 0, !dbg !1597
  br i1 %7, label %8, label %88, !dbg !1598

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 12, !dbg !1599
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !1599
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1602
    #dbg_value(i32 %11, !417, !DIExpression(), !1603)
    #dbg_value(i32 0, !418, !DIExpression(), !1603)
  %12 = icmp sgt i32 %11, 0, !dbg !1604
  br i1 %12, label %13, label %72, !dbg !1605

13:                                               ; preds = %8
  %14 = and i32 %11, 3, !dbg !1606
  %15 = icmp ult i32 %11, 4, !dbg !1606
  br i1 %15, label %54, label %16, !dbg !1606

16:                                               ; preds = %13
  %17 = and i32 %11, 2147483644, !dbg !1606
  br label %18, !dbg !1606

18:                                               ; preds = %18, %16
  %19 = phi i32 [ 0, %16 ], [ %49, %18 ]
  %20 = phi i32 [ 0, %16 ], [ %50, %18 ]
    #dbg_value(i32 %19, !418, !DIExpression(), !1603)
  %21 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1607
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 12, !dbg !1608
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !1608
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 16, !dbg !1609
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !1609
  %26 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %25, i32 %19, !dbg !1610
    #dbg_value(ptr addrspace(271) %26, !419, !DIExpression(), !1611)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 40, !dbg !1612
  store i32 0, ptr addrspace(271) %27, align 4, !dbg !1613
    #dbg_value(i32 %19, !418, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1603)
  %28 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1607
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 12, !dbg !1608
  %30 = load ptr addrspace(271), ptr addrspace(271) %29, align 4, !dbg !1608
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 16, !dbg !1609
  %32 = load ptr addrspace(271), ptr addrspace(271) %31, align 4, !dbg !1609
  %33 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %32, i32 %19, !dbg !1614
    #dbg_value(ptr addrspace(271) %33, !419, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !1611)
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 104, !dbg !1612
  store i32 0, ptr addrspace(271) %34, align 4, !dbg !1615
    #dbg_value(i32 %19, !418, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !1603)
  %35 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1607
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 12, !dbg !1608
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !1608
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 16, !dbg !1609
  %39 = load ptr addrspace(271), ptr addrspace(271) %38, align 4, !dbg !1609
  %40 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %39, i32 %19, !dbg !1616
    #dbg_value(ptr addrspace(271) %40, !419, !DIExpression(DW_OP_plus_uconst, 128, DW_OP_stack_value), !1611)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 168, !dbg !1612
  store i32 0, ptr addrspace(271) %41, align 4, !dbg !1617
    #dbg_value(i32 %19, !418, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1603)
  %42 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1607
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 12, !dbg !1608
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !1608
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16, !dbg !1609
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !1609
  %47 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %46, i32 %19, !dbg !1618
    #dbg_value(ptr addrspace(271) %47, !419, !DIExpression(DW_OP_plus_uconst, 192, DW_OP_stack_value), !1611)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %47, i32 232, !dbg !1612
  store i32 0, ptr addrspace(271) %48, align 4, !dbg !1619
  %49 = add nuw nsw i32 %19, 4, !dbg !1620
    #dbg_value(i32 %49, !418, !DIExpression(), !1603)
  %50 = add i32 %20, 4, !dbg !1621
  %51 = icmp eq i32 %50, %17, !dbg !1621
  br i1 %51, label %52, label %18, !dbg !1621, !llvm.loop !1622

52:                                               ; preds = %18
  %53 = icmp eq i32 %14, 0, !dbg !1606
  br i1 %53, label %70, label %54, !dbg !1606

54:                                               ; preds = %52, %13
  %55 = phi i32 [ 0, %13 ], [ %49, %52 ]
  %56 = icmp ne i32 %14, 0, !dbg !1624
  tail call void @llvm.assume(i1 %56), !dbg !1624
  br label %57, !dbg !1624

57:                                               ; preds = %57, %54
  %58 = phi i32 [ %67, %57 ], [ %55, %54 ]
  %59 = phi i32 [ %68, %57 ], [ 0, %54 ]
    #dbg_value(i32 %58, !418, !DIExpression(), !1603)
  %60 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1607
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 12, !dbg !1608
  %62 = load ptr addrspace(271), ptr addrspace(271) %61, align 4, !dbg !1608
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 16, !dbg !1609
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !1609
  %65 = getelementptr inbounds nuw %struct.HudETex, ptr addrspace(271) %64, i32 %58, !dbg !1625
    #dbg_value(ptr addrspace(271) %65, !419, !DIExpression(), !1611)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 40, !dbg !1612
  store i32 0, ptr addrspace(271) %66, align 4, !dbg !1626
  %67 = add nuw nsw i32 %58, 1, !dbg !1627
    #dbg_value(i32 %67, !418, !DIExpression(), !1603)
  %68 = add i32 %59, 1, !dbg !1628
  %69 = icmp eq i32 %68, %14, !dbg !1628
  br i1 %69, label %70, label %57, !dbg !1628, !llvm.loop !1629

70:                                               ; preds = %57, %52
  %71 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1630
  br label %72, !dbg !1630

72:                                               ; preds = %70, %8
  %73 = phi ptr addrspace(271) [ %71, %70 ], [ %4, %8 ], !dbg !1630
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 4, !dbg !1631
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !1631
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 112, !dbg !1630
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1632
  %78 = load ptr addrspace(271), ptr addrspace(271) %73, align 4, !dbg !1633
  %79 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !1634
  tail call void @HudSprite_Draw(ptr noundef %77, ptr noundef %79, i32 noundef 0) #11, !dbg !1635
  %80 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1636
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 4, !dbg !1637
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !1637
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 140, !dbg !1636
  %84 = addrspacecast ptr addrspace(271) %83 to ptr, !dbg !1638
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 12, !dbg !1639
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !1639
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !1640
  tail call void @HudSprite_DrawAt(ptr noundef %84, ptr noundef %87, i32 noundef 0, i32 noundef 10880, i32 noundef 11408) #11, !dbg !1641
  br label %88, !dbg !1642

88:                                               ; preds = %0, %72, %3
  ret void, !dbg !1643
}

; Function Attrs: noimplicitfloat
declare !dbg !1644 dso_local i32 @Port_StoryPromptView() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_UpdateCommand(ptr noundef readonly captures(none) %0) #1 !dbg !1645 {
    #dbg_value(ptr %0, !1647, !DIExpression(), !1669)
  %2 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1670
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 20, !dbg !1671
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1672
    #dbg_value(i32 %4, !1648, !DIExpression(), !1669)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !1673
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !1674
    #dbg_value(ptr addrspace(271) %6, !1649, !DIExpression(), !1669)
    #dbg_value(i32 0, !1657, !DIExpression(), !1669)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 288, !dbg !1675
    #dbg_value(ptr addrspace(271) %30, !1650, !DIExpression(), !1669)
    #dbg_value(ptr addrspace(271) %66, !1652, !DIExpression(), !1669)
    #dbg_value(ptr addrspace(271) %68, !1653, !DIExpression(), !1669)
    #dbg_value(ptr addrspace(271) %70, !1654, !DIExpression(), !1669)
    #dbg_value(ptr addrspace(271) %72, !1658, !DIExpression(), !1669)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 280, !dbg !1676
    #dbg_value(ptr addrspace(271) %8, !1660, !DIExpression(), !1669)
  %9 = getelementptr inbounds i32, ptr addrspace(271) %7, i32 %4, !dbg !1677
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1678
    #dbg_value(i32 %10, !1659, !DIExpression(), !1669)
    #dbg_value(ptr addrspace(271) %31, !1655, !DIExpression(), !1669)
    #dbg_value(ptr addrspace(271) %32, !1661, !DIExpression(), !1669)
    #dbg_value(ptr addrspace(271) %33, !1656, !DIExpression(), !1669)
    #dbg_value(i32 0, !1663, !DIExpression(), !1669)
  %11 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1679
  %12 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !1682
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !1683
  tail call void @HudSprite_InitTex(ptr noundef %11, ptr noundef %13, i32 noundef 7, i32 noundef 0) #11, !dbg !1684
  tail call void @HudSprite_Center(ptr noundef %11) #11, !dbg !1685
  tail call void @HudSprite_Move(ptr noundef %11, i32 noundef 0, i32 noundef -22) #11, !dbg !1686
    #dbg_value(i32 1, !1663, !DIExpression(), !1669)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 308, !dbg !1687
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1679
  %16 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1683
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !1682
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1683
  tail call void @HudSprite_InitTex(ptr noundef %15, ptr noundef %18, i32 noundef 7, i32 noundef 0) #11, !dbg !1684
  tail call void @HudSprite_Center(ptr noundef %15) #11, !dbg !1685
  tail call void @HudSprite_Move(ptr noundef %15, i32 noundef 0, i32 noundef -22) #11, !dbg !1686
    #dbg_value(i32 2, !1663, !DIExpression(), !1669)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 336, !dbg !1687
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !1679
  %21 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1683
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !1682
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !1683
  tail call void @HudSprite_InitTex(ptr noundef %20, ptr noundef %23, i32 noundef 7, i32 noundef 0) #11, !dbg !1684
  tail call void @HudSprite_Center(ptr noundef %20) #11, !dbg !1685
  tail call void @HudSprite_Move(ptr noundef %20, i32 noundef 0, i32 noundef -22) #11, !dbg !1686
    #dbg_value(i32 3, !1663, !DIExpression(), !1669)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 364, !dbg !1687
  %25 = addrspacecast ptr addrspace(271) %24 to ptr, !dbg !1679
  %26 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !1683
  %27 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !1682
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !1683
  tail call void @HudSprite_InitTex(ptr noundef %25, ptr noundef %28, i32 noundef 7, i32 noundef 0) #11, !dbg !1684
  tail call void @HudSprite_Center(ptr noundef %25) #11, !dbg !1685
  tail call void @HudSprite_Move(ptr noundef %25, i32 noundef 0, i32 noundef -22) #11, !dbg !1686
    #dbg_value(i32 4, !1663, !DIExpression(), !1669)
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 296, !dbg !1688
  %30 = getelementptr inbounds [4 x %struct.HudPromptIcon], ptr addrspace(271) %29, i32 %4, !dbg !1689
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 504, !dbg !1690
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 168, !dbg !1691
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 392, !dbg !1692
  br label %34, !dbg !1693

34:                                               ; preds = %1, %61
  %35 = phi i32 [ %62, %61 ], [ 0, %1 ]
    #dbg_value(i32 %35, !1663, !DIExpression(), !1669)
  %36 = icmp slt i32 %35, %10, !dbg !1694
  %37 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %32, i32 %35, !dbg !1698
  %38 = addrspacecast ptr addrspace(271) %37 to ptr, !dbg !1698
  br i1 %36, label %39, label %54, !dbg !1699

39:                                               ; preds = %34
  tail call void @HudSprite_Show(ptr noundef %38, i32 noundef 1) #11, !dbg !1700
  %40 = getelementptr inbounds nuw %struct.HudPromptIcon, ptr addrspace(271) %30, i32 %35, !dbg !1702
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !1704
  %42 = icmp slt i32 %41, 16, !dbg !1705
  br i1 %42, label %43, label %51, !dbg !1706

43:                                               ; preds = %39
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 12, !dbg !1707
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1707
  %46 = icmp ult i32 %45, 2, !dbg !1710
  %47 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %8, i32 %35, !dbg !1711
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !1711
  br i1 %46, label %49, label %50, !dbg !1712

49:                                               ; preds = %43
  tail call void @HudSprite_Show(ptr noundef %48, i32 noundef 1) #11, !dbg !1713
  br label %61, !dbg !1715

50:                                               ; preds = %43
  tail call void @HudSprite_Show(ptr noundef %48, i32 noundef 0) #11, !dbg !1716
  br label %61

51:                                               ; preds = %39
  %52 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %8, i32 %35, !dbg !1718
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !1720
  tail call void @HudSprite_Show(ptr noundef %53, i32 noundef 0) #11, !dbg !1721
  br label %61

54:                                               ; preds = %34
  tail call void @HudSprite_Show(ptr noundef %38, i32 noundef 0) #11, !dbg !1722
  %55 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %8, i32 %35, !dbg !1724
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !1725
  tail call void @HudSprite_Show(ptr noundef %56, i32 noundef 0) #11, !dbg !1726
  %57 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %33, i32 %35, !dbg !1727
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !1728
  tail call void @HudSprite_Show(ptr noundef %58, i32 noundef 0) #11, !dbg !1729
  %59 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %31, i32 %35, !dbg !1730
  %60 = addrspacecast ptr addrspace(271) %59 to ptr, !dbg !1731
  tail call void @HudSprite_Show(ptr noundef %60, i32 noundef 0) #11, !dbg !1732
  br label %61

61:                                               ; preds = %54, %49, %50, %51
  %62 = add nuw nsw i32 %35, 1, !dbg !1733
    #dbg_value(i32 %62, !1663, !DIExpression(), !1669)
  %63 = icmp eq i32 %62, 4, !dbg !1734
  br i1 %63, label %64, label %34, !dbg !1735, !llvm.loop !1736

64:                                               ; preds = %61
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 240, !dbg !1738
  %66 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %65, i32 %4, !dbg !1739
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 608, !dbg !1740
  %68 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %67, i32 %4, !dbg !1741
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 560, !dbg !1742
  %70 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %69, i32 %4, !dbg !1743
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 232, !dbg !1744
  %72 = getelementptr inbounds i32, ptr addrspace(271) %71, i32 %4, !dbg !1745
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1746
  switch i32 %73, label %218 [
    i32 0, label %74
    i32 1, label %107
    i32 2, label %120
    i32 3, label %175
    i32 5, label %188
    i32 6, label %192
    i32 4, label %206
    i32 7, label %206
    i32 9, label %217
  ], !dbg !1747

74:                                               ; preds = %64, %98
  %75 = phi i32 [ %99, %98 ], [ %73, %64 ]
    #dbg_value(i32 %75, !1663, !DIExpression(), !1669)
  %76 = icmp slt i32 %75, %10, !dbg !1748
  br i1 %76, label %77, label %93, !dbg !1753

77:                                               ; preds = %74
  %78 = getelementptr inbounds nuw %struct.HudPromptIcon, ptr addrspace(271) %30, i32 %75, !dbg !1754
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 8, !dbg !1756
  store i32 0, ptr addrspace(271) %79, align 4, !dbg !1757
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 4, !dbg !1758
  store i32 0, ptr addrspace(271) %80, align 4, !dbg !1759
  %81 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %32, i32 %75, !dbg !1760
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !1761
  tail call void @HudSprite_Show(ptr noundef %82, i32 noundef 1) #11, !dbg !1762
  %83 = load i32, ptr addrspace(271) %78, align 4, !dbg !1763
  %84 = icmp slt i32 %83, 16, !dbg !1765
  br i1 %84, label %85, label %98, !dbg !1766

85:                                               ; preds = %77
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 12, !dbg !1767
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !1767
  %88 = icmp ult i32 %87, 2, !dbg !1770
  %89 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %8, i32 %75, !dbg !1771
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !1771
  br i1 %88, label %91, label %92, !dbg !1772

91:                                               ; preds = %85
  tail call void @HudSprite_Show(ptr noundef %90, i32 noundef 1) #11, !dbg !1773
  br label %98, !dbg !1775

92:                                               ; preds = %85
  tail call void @HudSprite_Show(ptr noundef %90, i32 noundef 0) #11, !dbg !1776
  br label %98

93:                                               ; preds = %74
  %94 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %32, i32 %75, !dbg !1778
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !1780
  tail call void @HudSprite_Show(ptr noundef %95, i32 noundef 0) #11, !dbg !1781
  %96 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %8, i32 %75, !dbg !1782
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !1783
  tail call void @HudSprite_Show(ptr noundef %97, i32 noundef 0) #11, !dbg !1784
  br label %98

98:                                               ; preds = %93, %91, %92, %77
  %99 = add nuw nsw i32 %75, 1, !dbg !1785
    #dbg_value(i32 %99, !1663, !DIExpression(), !1669)
  %100 = icmp eq i32 %99, 4, !dbg !1786
  br i1 %100, label %101, label %74, !dbg !1787, !llvm.loop !1788

101:                                              ; preds = %98
  %102 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !1791
  tail call void @Ramp_Start(ptr noundef %102, float noundef 0x3FB9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !1792
  %103 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1793
  tail call void @Ramp_Start(ptr noundef %103, float noundef 0x3FB9999980000000, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !1794
  %104 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !1795
  tail call void @Ramp_Start(ptr noundef %104, float noundef 1.500000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !1796
  %105 = load i32, ptr addrspace(271) %72, align 4, !dbg !1797
  %106 = add nsw i32 %105, 1, !dbg !1798
  store i32 %106, ptr addrspace(271) %72, align 4, !dbg !1799
  br label %107, !dbg !1800

107:                                              ; preds = %64, %101
  %108 = tail call ptr @Battle_GetWork() #11, !dbg !1801
  %109 = getelementptr inbounds nuw i8, ptr %108, i64 6640, !dbg !1803
  %110 = load i64, ptr %109, align 8, !dbg !1803
  %111 = and i64 %110, 256, !dbg !1804
  %112 = icmp eq i64 %111, 0, !dbg !1805
  br i1 %112, label %113, label %243, !dbg !1806

113:                                              ; preds = %107
  %114 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !1807
  %115 = tail call i32 @Ramp_Step(ptr noundef %114) #11, !dbg !1810
  %116 = icmp eq i32 %115, 0, !dbg !1811
  br i1 %116, label %243, label %117, !dbg !1812

117:                                              ; preds = %113
  %118 = load i32, ptr addrspace(271) %72, align 4, !dbg !1813
  %119 = add nsw i32 %118, 1, !dbg !1815
  store i32 %119, ptr addrspace(271) %72, align 4, !dbg !1816
  br label %243, !dbg !1817

120:                                              ; preds = %64
  %121 = tail call ptr @Battle_GetWork() #11, !dbg !1818
  %122 = getelementptr inbounds nuw i8, ptr %121, i64 6640, !dbg !1820
  %123 = load i64, ptr %122, align 8, !dbg !1820
  %124 = and i64 %123, 256, !dbg !1821
  %125 = icmp eq i64 %124, 0, !dbg !1822
  br i1 %125, label %126, label %131, !dbg !1823

126:                                              ; preds = %120
  %127 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !1824
  %128 = tail call i32 @Ramp_Step(ptr noundef %127) #11, !dbg !1827
  %129 = icmp eq i32 %128, 0, !dbg !1828
  br i1 %129, label %131, label %130, !dbg !1829

130:                                              ; preds = %126
  tail call void @Ramp_Start(ptr noundef %127, float noundef 1.500000e+00, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !1830
  br label %131, !dbg !1832

131:                                              ; preds = %126, %130, %120
  %132 = tail call ptr @Battle_GetWork() #11, !dbg !1833
  %133 = getelementptr inbounds nuw i8, ptr %132, i64 6640, !dbg !1835
  %134 = load i64, ptr %133, align 8, !dbg !1835
  %135 = and i64 %134, 256, !dbg !1836
  %136 = icmp eq i64 %135, 0, !dbg !1837
    #dbg_value(i32 0, !1663, !DIExpression(), !1669)
  %137 = icmp sgt i32 %10, 0
  %138 = select i1 %136, i1 %137, i1 false, !dbg !1838
  br i1 %138, label %139, label %243, !dbg !1838

139:                                              ; preds = %131
  %140 = and i32 %10, 1, !dbg !1839
  %141 = icmp eq i32 %10, 1, !dbg !1839
  br i1 %141, label %229, label %142, !dbg !1839

142:                                              ; preds = %139
  %143 = and i32 %10, 2147483646, !dbg !1839
  br label %144, !dbg !1839

144:                                              ; preds = %171, %142
  %145 = phi i32 [ 0, %142 ], [ %172, %171 ]
  %146 = phi i32 [ 0, %142 ], [ %173, %171 ]
    #dbg_value(i32 %145, !1663, !DIExpression(), !1669)
  %147 = getelementptr inbounds nuw %struct.HudPromptIcon, ptr addrspace(271) %30, i32 %145, !dbg !1841
  %148 = load i32, ptr addrspace(271) %147, align 4, !dbg !1845
  %149 = icmp slt i32 %148, 16, !dbg !1846
  br i1 %149, label %150, label %154, !dbg !1847

150:                                              ; preds = %144
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 12, !dbg !1848
  %152 = load i32, ptr addrspace(271) %151, align 4, !dbg !1848
  %153 = icmp ult i32 %152, 2, !dbg !1851
  br i1 %153, label %158, label %154, !dbg !1851

154:                                              ; preds = %150, %144
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 8, !dbg !1852
  %156 = load i32, ptr addrspace(271) %155, align 4, !dbg !1853
  %157 = add nsw i32 %156, 1, !dbg !1854
  store i32 %157, ptr addrspace(271) %155, align 4, !dbg !1855
  br label %158, !dbg !1856

158:                                              ; preds = %150, %154
    #dbg_value(i32 %145, !1663, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1669)
  %159 = getelementptr inbounds nuw %struct.HudPromptIcon, ptr addrspace(271) %30, i32 %145, !dbg !1841
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 24, !dbg !1841
  %161 = load i32, ptr addrspace(271) %160, align 4, !dbg !1845
  %162 = icmp slt i32 %161, 16, !dbg !1857
  br i1 %162, label %163, label %167, !dbg !1858

163:                                              ; preds = %158
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 36, !dbg !1848
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !1848
  %166 = icmp ult i32 %165, 2, !dbg !1859
  br i1 %166, label %171, label %167, !dbg !1859

167:                                              ; preds = %163, %158
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 32, !dbg !1852
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !1853
  %170 = add nsw i32 %169, 1, !dbg !1860
  store i32 %170, ptr addrspace(271) %168, align 4, !dbg !1861
  br label %171, !dbg !1862

171:                                              ; preds = %167, %163
  %172 = add nuw nsw i32 %145, 2, !dbg !1863
    #dbg_value(i32 %172, !1663, !DIExpression(), !1669)
  %173 = add i32 %146, 2, !dbg !1864
  %174 = icmp eq i32 %173, %143, !dbg !1864
  br i1 %174, label %227, label %144, !dbg !1864, !llvm.loop !1865

175:                                              ; preds = %64
  %176 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !1867
  tail call void @Ramp_Start(ptr noundef %176, float noundef 0x3FD3333320000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !1868
  %177 = load i32, ptr addrspace(271) %72, align 4, !dbg !1869
  %178 = add nsw i32 %177, 1, !dbg !1870
  store i32 %178, ptr addrspace(271) %72, align 4, !dbg !1871
  %179 = tail call ptr @Battle_GetWork() #11, !dbg !1872
  %180 = getelementptr inbounds nuw i8, ptr %179, i64 6640, !dbg !1874
  %181 = load i64, ptr %180, align 8, !dbg !1874
  %182 = and i64 %181, 256, !dbg !1875
  %183 = icmp eq i64 %182, 0, !dbg !1876
  br i1 %183, label %184, label %243, !dbg !1877

184:                                              ; preds = %175
  %185 = tail call i32 @Ramp_Step(ptr noundef %176) #11, !dbg !1878
  %186 = icmp eq i32 %185, 0, !dbg !1881
  br i1 %186, label %243, label %187, !dbg !1882

187:                                              ; preds = %184
  store i32 9, ptr addrspace(271) %72, align 4, !dbg !1883
  br label %243, !dbg !1885

188:                                              ; preds = %64
  %189 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !1886
  tail call void @Ramp_Start(ptr noundef %189, float noundef 0x3FE9999980000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !1887
  %190 = load i32, ptr addrspace(271) %72, align 4, !dbg !1888
  %191 = add nsw i32 %190, 1, !dbg !1889
  store i32 %191, ptr addrspace(271) %72, align 4, !dbg !1890
  br label %192, !dbg !1891

192:                                              ; preds = %64, %188
  %193 = tail call ptr @Battle_GetWork() #11, !dbg !1892
  %194 = getelementptr inbounds nuw i8, ptr %193, i64 6640, !dbg !1894
  %195 = load i64, ptr %194, align 8, !dbg !1894
  %196 = and i64 %195, 256, !dbg !1895
  %197 = icmp eq i64 %196, 0, !dbg !1896
  br i1 %197, label %198, label %243, !dbg !1897

198:                                              ; preds = %192
  %199 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !1898
  %200 = tail call i32 @Ramp_Step(ptr noundef %199) #11, !dbg !1901
  %201 = icmp eq i32 %200, 0, !dbg !1902
  br i1 %201, label %243, label %202, !dbg !1903

202:                                              ; preds = %198
  %203 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !1904
  tail call void @Ramp_Start(ptr noundef %203, float noundef 5.000000e-01, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !1906
  %204 = load i32, ptr addrspace(271) %72, align 4, !dbg !1907
  %205 = add nsw i32 %204, 1, !dbg !1908
  store i32 %205, ptr addrspace(271) %72, align 4, !dbg !1909
  br label %243, !dbg !1910

206:                                              ; preds = %64, %64
  %207 = tail call ptr @Battle_GetWork() #11, !dbg !1911
  %208 = getelementptr inbounds nuw i8, ptr %207, i64 6640, !dbg !1913
  %209 = load i64, ptr %208, align 8, !dbg !1913
  %210 = and i64 %209, 256, !dbg !1914
  %211 = icmp eq i64 %210, 0, !dbg !1915
  br i1 %211, label %212, label %243, !dbg !1916

212:                                              ; preds = %206
  %213 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !1917
  %214 = tail call i32 @Ramp_Step(ptr noundef %213) #11, !dbg !1920
  %215 = icmp eq i32 %214, 0, !dbg !1921
  br i1 %215, label %243, label %216, !dbg !1922

216:                                              ; preds = %212
  store i32 9, ptr addrspace(271) %72, align 4, !dbg !1923
  br label %243, !dbg !1925

217:                                              ; preds = %64
  store i32 -1, ptr addrspace(271) %72, align 4, !dbg !1926
  br label %218, !dbg !1927

218:                                              ; preds = %217, %64
    #dbg_value(i32 0, !1663, !DIExpression(), !1669)
  %219 = icmp sgt i32 %10, 0, !dbg !1928
  br i1 %219, label %221, label %220, !dbg !1930

220:                                              ; preds = %221, %218
    #dbg_value(i32 0, !1663, !DIExpression(), !1669)
  tail call void @HudSprite_Show(ptr noundef %11, i32 noundef 0) #11, !dbg !1931
    #dbg_value(i32 1, !1663, !DIExpression(), !1669)
  tail call void @HudSprite_Show(ptr noundef %15, i32 noundef 0) #11, !dbg !1931
    #dbg_value(i32 2, !1663, !DIExpression(), !1669)
  tail call void @HudSprite_Show(ptr noundef %20, i32 noundef 0) #11, !dbg !1931
    #dbg_value(i32 3, !1663, !DIExpression(), !1669)
  tail call void @HudSprite_Show(ptr noundef %25, i32 noundef 0) #11, !dbg !1931
    #dbg_value(i32 4, !1663, !DIExpression(), !1669)
  br label %243, !dbg !1934

221:                                              ; preds = %218, %221
  %222 = phi i32 [ %225, %221 ], [ 0, %218 ]
    #dbg_value(i32 %222, !1663, !DIExpression(), !1669)
  %223 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %32, i32 %222, !dbg !1935
  %224 = addrspacecast ptr addrspace(271) %223 to ptr, !dbg !1937
  tail call void @HudSprite_Show(ptr noundef %224, i32 noundef 0) #11, !dbg !1938
  %225 = add nuw nsw i32 %222, 1, !dbg !1939
    #dbg_value(i32 %225, !1663, !DIExpression(), !1669)
  %226 = icmp eq i32 %225, %10, !dbg !1940
  br i1 %226, label %220, label %221, !dbg !1941, !llvm.loop !1942

227:                                              ; preds = %171
  %228 = icmp eq i32 %140, 0, !dbg !1945
  br i1 %228, label %243, label %229, !dbg !1945

229:                                              ; preds = %227, %139
  %230 = phi i32 [ 0, %139 ], [ %172, %227 ]
  %231 = icmp ne i32 %140, 0, !dbg !1847
  tail call void @llvm.assume(i1 %231), !dbg !1847
    #dbg_value(i32 %230, !1663, !DIExpression(), !1669)
  %232 = getelementptr inbounds nuw %struct.HudPromptIcon, ptr addrspace(271) %30, i32 %230, !dbg !1841
  %233 = load i32, ptr addrspace(271) %232, align 4, !dbg !1845
  %234 = icmp slt i32 %233, 16, !dbg !1946
  br i1 %234, label %235, label %239, !dbg !1947

235:                                              ; preds = %229
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 12, !dbg !1848
  %237 = load i32, ptr addrspace(271) %236, align 4, !dbg !1848
  %238 = icmp ult i32 %237, 2, !dbg !1948
  br i1 %238, label %243, label %239, !dbg !1948

239:                                              ; preds = %235, %229
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 8, !dbg !1852
  %241 = load i32, ptr addrspace(271) %240, align 4, !dbg !1853
  %242 = add nsw i32 %241, 1, !dbg !1949
  store i32 %242, ptr addrspace(271) %240, align 4, !dbg !1950
  br label %243, !dbg !1951

243:                                              ; preds = %227, %239, %235, %220, %206, %216, %212, %192, %202, %198, %175, %187, %184, %131, %107, %117, %113
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 16, !dbg !1934
  %245 = load float, ptr addrspace(271) %244, align 4, !dbg !1934
  %246 = fmul float %245, 0x4004CCCCC0000000, !dbg !1952
  %247 = fadd float %246, 0xBFE9999980000000, !dbg !1953
    #dbg_value(float %247, !1662, !DIExpression(), !1669)
  %248 = fcmp ogt float %247, 0.000000e+00, !dbg !1954
  %249 = select i1 %248, float %247, float 0.000000e+00, !dbg !1955
    #dbg_value(float %249, !1662, !DIExpression(), !1669)
  %250 = fcmp olt float %249, 1.000000e+00, !dbg !1956
  %251 = select i1 %250, float %249, float 1.000000e+00, !dbg !1957
    #dbg_value(float %251, !1662, !DIExpression(), !1669)
    #dbg_value(i32 0, !1663, !DIExpression(), !1669)
  %252 = icmp sgt i32 %10, 0, !dbg !1958
  br i1 %252, label %253, label %287, !dbg !1960

253:                                              ; preds = %243
  %254 = fcmp ogt float %251, 0x3FECCCCCC0000000
  %255 = fsub float 1.000000e+00, %251
  %256 = fmul float %255, -1.600000e+01
  %257 = fptosi float %256 to i32
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 16
  %259 = zext i1 %254 to i32
  br label %260, !dbg !1960

260:                                              ; preds = %253, %284
  %261 = phi i32 [ 0, %253 ], [ %285, %284 ]
    #dbg_value(i32 %261, !1663, !DIExpression(), !1669)
  %262 = getelementptr inbounds nuw %struct.HudPromptIcon, ptr addrspace(271) %30, i32 %261, !dbg !1961
  %263 = load i32, ptr addrspace(271) %262, align 4, !dbg !1964
  %264 = icmp slt i32 %263, 16, !dbg !1965
  br i1 %264, label %265, label %284, !dbg !1966

265:                                              ; preds = %260
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 12, !dbg !1967
  %267 = load i32, ptr addrspace(271) %266, align 4, !dbg !1967
  switch i32 %267, label %284 [
    i32 1, label %268
    i32 0, label %272
  ], !dbg !1970

268:                                              ; preds = %265
  %269 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %8, i32 %261, !dbg !1971
  %270 = addrspacecast ptr addrspace(271) %269 to ptr, !dbg !1973
  %271 = load float, ptr addrspace(271) %258, align 4, !dbg !1974
  br label %278, !dbg !1975

272:                                              ; preds = %265
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 4, !dbg !1976
  store i32 %259, ptr addrspace(271) %273, align 4, !dbg !1976
  %274 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %8, i32 %261, !dbg !1980
  %275 = addrspacecast ptr addrspace(271) %274 to ptr, !dbg !1981
  tail call void @HudSprite_Move(ptr noundef %275, i32 noundef 0, i32 noundef %257) #11, !dbg !1982
  %276 = load float, ptr addrspace(271) %258, align 4, !dbg !1983
  %277 = fmul float %251, %276, !dbg !1984
  br label %278, !dbg !1985

278:                                              ; preds = %268, %272
  %279 = phi float [ %277, %272 ], [ %271, %268 ]
  %280 = phi ptr [ %275, %272 ], [ %270, %268 ]
  %281 = fmul float %279, 1.280000e+02, !dbg !1986
  %282 = fptoui float %281 to i8, !dbg !1986
  %283 = zext i8 %282 to i32, !dbg !1986
  tail call void @HudSprite_SetColor(ptr noundef %280, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %283) #11, !dbg !1986
  br label %284, !dbg !1987

284:                                              ; preds = %278, %265, %260
  %285 = add nuw nsw i32 %261, 1, !dbg !1987
    #dbg_value(i32 %285, !1663, !DIExpression(), !1669)
  %286 = icmp eq i32 %285, %10, !dbg !1988
  br i1 %286, label %287, label %260, !dbg !1989, !llvm.loop !1990

287:                                              ; preds = %284, %243
  %288 = tail call ptr @Battle_GetWork() #11, !dbg !1993
  %289 = getelementptr inbounds nuw i8, ptr %288, i64 6640, !dbg !1995
  %290 = load i64, ptr %289, align 8, !dbg !1995
  %291 = and i64 %290, 256, !dbg !1996
  %292 = icmp eq i64 %291, 0, !dbg !1997
  br i1 %292, label %293, label %296, !dbg !1998

293:                                              ; preds = %287
  %294 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1999
  %295 = tail call i32 @Ramp_Step(ptr noundef %294) #11, !dbg !2001
  br label %296, !dbg !2002

296:                                              ; preds = %293, %287
    #dbg_value(i32 0, !1663, !DIExpression(), !1669)
    #dbg_value(i32 0, !1657, !DIExpression(), !1669)
  br i1 %252, label %297, label %412, !dbg !2003

297:                                              ; preds = %296
  %298 = add nsw i32 %10, -1
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 16
  br label %302, !dbg !2003

300:                                              ; preds = %369
    #dbg_value(i32 0, !1663, !DIExpression(), !1669)
  %301 = getelementptr inbounds nuw i8, ptr %0, i64 16
  br label %377, !dbg !2004

302:                                              ; preds = %297, %369
  %303 = phi i32 [ 0, %297 ], [ %370, %369 ]
  %304 = phi i32 [ 0, %297 ], [ %375, %369 ]
    #dbg_value(i32 %303, !1657, !DIExpression(), !1669)
    #dbg_value(i32 %304, !1663, !DIExpression(), !1669)
  %305 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %32, i32 %304, !dbg !2005
  %306 = addrspacecast ptr addrspace(271) %305 to ptr, !dbg !2006
  %307 = getelementptr inbounds nuw %struct.HudPromptIcon, ptr addrspace(271) %30, i32 %304, !dbg !2007
  %308 = addrspacecast ptr addrspace(271) %307 to ptr, !dbg !2008
    #dbg_value(ptr %306, !602, !DIExpression(), !2009)
    #dbg_value(ptr %308, !603, !DIExpression(), !2009)
  %309 = load i32, ptr %308, align 4, !dbg !2011
  %310 = icmp slt i32 %309, 16, !dbg !2012
  br i1 %310, label %311, label %314, !dbg !2013

311:                                              ; preds = %302
  %312 = sext i32 %309 to i64, !dbg !2014
  %313 = getelementptr inbounds %struct.HudPromptIconDef, ptr @gHudPromptIconDefs, i64 %312, !dbg !2014
  br label %326, !dbg !2015

314:                                              ; preds = %302
  %315 = icmp samesign ult i32 %309, 33, !dbg !2016
  br i1 %315, label %316, label %320, !dbg !2017

316:                                              ; preds = %314
  %317 = zext nneg i32 %309 to i64, !dbg !2018
  %318 = getelementptr %struct.HudPromptIconDef, ptr @gHudPromptIconDefs16, i64 %317, !dbg !2018
  %319 = getelementptr i8, ptr %318, i64 -192, !dbg !2018
  br label %326, !dbg !2019

320:                                              ; preds = %314
  %321 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2020
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 16, !dbg !2021
  %323 = load ptr addrspace(271), ptr addrspace(271) %322, align 4, !dbg !2021
  %324 = getelementptr inbounds nuw %struct.HudPromptIconDef, ptr addrspace(271) %323, i32 %309, !dbg !2020
  %325 = addrspacecast ptr addrspace(271) %324 to ptr, !dbg !2022
  br label %326

326:                                              ; preds = %311, %316, %320
  %327 = phi ptr [ %319, %316 ], [ %325, %320 ], [ %313, %311 ]
  tail call void @HudPrompt_ApplyIconDef(ptr noundef %306, ptr noundef %327, ptr noundef nonnull %308) #12, !dbg !2023
  %328 = load i32, ptr addrspace(271) %72, align 4, !dbg !2024
  %329 = add nsw i32 %328, -5, !dbg !2025
  %330 = icmp ult i32 %329, 2, !dbg !2026
  br i1 %330, label %331, label %349, !dbg !2027

331:                                              ; preds = %326
  %332 = load float, ptr addrspace(271) %244, align 4, !dbg !2028
  %333 = fsub float 1.000000e+00, %332, !dbg !2029
  %334 = fmul float %333, 1.500000e+00, !dbg !2030
  %335 = fadd float %334, 1.000000e+00, !dbg !2031
    #dbg_value(float %335, !1664, !DIExpression(), !2032)
  %336 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %33, i32 %304, !dbg !2033
  %p32fix.1 = addrspacecast ptr addrspace(271) %336 to ptr
  %p32fix.2 = addrspacecast ptr addrspace(271) %305 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %p32fix.1, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.2, i64 28, i1 false), !dbg !2034
  %337 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %31, i32 %304, !dbg !2035
  %338 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %8, i32 %304, !dbg !2036
  %p32fix.3 = addrspacecast ptr addrspace(271) %337 to ptr
  %p32fix.4 = addrspacecast ptr addrspace(271) %338 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(28) %p32fix.3, ptr noundef nonnull align 4 dereferenceable(28) %p32fix.4, i64 28, i1 false), !dbg !2037
  %339 = addrspacecast ptr addrspace(271) %336 to ptr, !dbg !2038
  tail call void @HudSprite_Scale(ptr noundef %339, float noundef %335, float noundef %335) #11, !dbg !2039
  %340 = load float, ptr addrspace(271) %244, align 4, !dbg !2040
  %341 = fmul float %340, 1.280000e+02, !dbg !2041
  %342 = fptoui float %341 to i8, !dbg !2042
  %343 = zext i8 %342 to i32, !dbg !2042
  tail call void @HudSprite_SetColor(ptr noundef %339, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %343) #11, !dbg !2043
  %344 = addrspacecast ptr addrspace(271) %337 to ptr, !dbg !2044
  tail call void @HudSprite_Scale(ptr noundef %344, float noundef %335, float noundef %335) #11, !dbg !2045
  %345 = load float, ptr addrspace(271) %244, align 4, !dbg !2046
  %346 = fmul float %345, 1.280000e+02, !dbg !2047
  %347 = fptoui float %346 to i8, !dbg !2048
  %348 = zext i8 %347 to i32, !dbg !2048
  tail call void @HudSprite_SetColor(ptr noundef %344, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %348) #11, !dbg !2049
  br label %354, !dbg !2050

349:                                              ; preds = %326
  %350 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %33, i32 %304, !dbg !2051
  %351 = addrspacecast ptr addrspace(271) %350 to ptr, !dbg !2053
  tail call void @HudSprite_Show(ptr noundef %351, i32 noundef 0) #11, !dbg !2054
  %352 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %31, i32 %304, !dbg !2055
  %353 = addrspacecast ptr addrspace(271) %352 to ptr, !dbg !2056
  tail call void @HudSprite_Show(ptr noundef %353, i32 noundef 0) #11, !dbg !2057
  br label %354

354:                                              ; preds = %349, %331
  %355 = phi ptr [ %353, %349 ], [ %344, %331 ], !dbg !2058
  %356 = phi ptr [ %351, %349 ], [ %339, %331 ], !dbg !2059
  tail call void @HudSprite_Move(ptr noundef %306, i32 noundef %303, i32 noundef 0) #11, !dbg !2060
  %357 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %8, i32 %304, !dbg !2061
  %358 = addrspacecast ptr addrspace(271) %357 to ptr, !dbg !2062
  tail call void @HudSprite_Move(ptr noundef %358, i32 noundef %303, i32 noundef 0) #11, !dbg !2063
  tail call void @HudSprite_Move(ptr noundef %356, i32 noundef %303, i32 noundef 0) #11, !dbg !2064
  tail call void @HudSprite_Move(ptr noundef %355, i32 noundef %303, i32 noundef 0) #11, !dbg !2065
  %359 = icmp slt i32 %304, %298, !dbg !2066
  br i1 %359, label %360, label %369, !dbg !2068

360:                                              ; preds = %354
  %361 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 8, !dbg !2069
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %305, i32 10, !dbg !2071
  %363 = load i16, ptr addrspace(271) %362, align 2, !dbg !2071
  %364 = sext i16 %363 to i32, !dbg !2071
  %365 = load i16, ptr addrspace(271) %361, align 4, !dbg !2072
  %366 = sext i16 %365 to i32, !dbg !2072
  %367 = add i32 %303, %364, !dbg !2073
  %368 = sub i32 %367, %366, !dbg !2074
    #dbg_value(i32 %368, !1657, !DIExpression(), !1669)
  br label %369, !dbg !2075

369:                                              ; preds = %360, %354
  %370 = phi i32 [ %368, %360 ], [ %303, %354 ], !dbg !1669
    #dbg_value(i32 %370, !1657, !DIExpression(), !1669)
  %371 = load float, ptr addrspace(271) %299, align 4, !dbg !2076
  %372 = fmul float %371, 1.280000e+02, !dbg !2077
  %373 = fptoui float %372 to i8, !dbg !2078
  %374 = zext i8 %373 to i32, !dbg !2078
  tail call void @HudSprite_SetColor(ptr noundef %306, i32 noundef 128, i32 noundef 128, i32 noundef 128, i32 noundef %374) #11, !dbg !2079
  %375 = add nuw nsw i32 %304, 1, !dbg !2080
    #dbg_value(i32 %375, !1663, !DIExpression(), !1669)
  %376 = icmp eq i32 %375, %10, !dbg !2081
  br i1 %376, label %300, label %302, !dbg !2082, !llvm.loop !2083

377:                                              ; preds = %300, %409
  %378 = phi i32 [ 0, %300 ], [ %410, %409 ]
    #dbg_value(i32 %378, !1663, !DIExpression(), !1669)
  %379 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2086
  %380 = getelementptr inbounds nuw i8, ptr addrspace(271) %379, i32 20, !dbg !2090
  %381 = load i32, ptr addrspace(271) %380, align 4, !dbg !2090
  %382 = tail call i32 @Port_HudSwap() #11, !dbg !2091
  %383 = icmp eq i32 %381, %382, !dbg !2092
  br i1 %383, label %409, label %384, !dbg !2093

384:                                              ; preds = %377
  %385 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %32, i32 %378, !dbg !2094
  %386 = addrspacecast ptr addrspace(271) %385 to ptr, !dbg !2096
  %387 = load i32, ptr %301, align 4, !dbg !2097
  %388 = mul nsw i32 %387, -2, !dbg !2098
  %389 = sub i32 %388, %370, !dbg !2099
  %390 = add i32 %389, 512, !dbg !2099
  tail call void @HudSprite_Move(ptr noundef %386, i32 noundef %390, i32 noundef 0) #11, !dbg !2100
  %391 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %8, i32 %378, !dbg !2101
  %392 = addrspacecast ptr addrspace(271) %391 to ptr, !dbg !2102
  %393 = load i32, ptr %301, align 4, !dbg !2103
  %394 = mul nsw i32 %393, -2, !dbg !2104
  %395 = sub i32 %394, %370, !dbg !2105
  %396 = add i32 %395, 512, !dbg !2105
  tail call void @HudSprite_Move(ptr noundef %392, i32 noundef %396, i32 noundef 0) #11, !dbg !2106
  %397 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %33, i32 %378, !dbg !2107
  %398 = addrspacecast ptr addrspace(271) %397 to ptr, !dbg !2108
  %399 = load i32, ptr %301, align 4, !dbg !2109
  %400 = mul nsw i32 %399, -2, !dbg !2110
  %401 = sub i32 %400, %370, !dbg !2111
  %402 = add i32 %401, 512, !dbg !2111
  tail call void @HudSprite_Move(ptr noundef %398, i32 noundef %402, i32 noundef 0) #11, !dbg !2112
  %403 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %31, i32 %378, !dbg !2113
  %404 = addrspacecast ptr addrspace(271) %403 to ptr, !dbg !2114
  %405 = load i32, ptr %301, align 4, !dbg !2115
  %406 = mul nsw i32 %405, -2, !dbg !2116
  %407 = sub i32 %406, %370, !dbg !2117
  %408 = add i32 %407, 512, !dbg !2117
  tail call void @HudSprite_Move(ptr noundef %404, i32 noundef %408, i32 noundef 0) #11, !dbg !2118
  br label %409, !dbg !2119

409:                                              ; preds = %377, %384
  %410 = add nuw nsw i32 %378, 1, !dbg !2120
    #dbg_value(i32 %410, !1663, !DIExpression(), !1669)
  %411 = icmp eq i32 %410, %10, !dbg !2121
  br i1 %411, label %412, label %377, !dbg !2122, !llvm.loop !2123

412:                                              ; preds = %409, %296
  %413 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 12, !dbg !2126
  %414 = load i32, ptr addrspace(271) %413, align 4, !dbg !2126
  %415 = icmp eq i32 %414, 3, !dbg !2128
  br i1 %415, label %458, label %416, !dbg !2129

416:                                              ; preds = %412
  %417 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2130
  %418 = getelementptr inbounds nuw i8, ptr addrspace(271) %417, i32 20, !dbg !2133
  %419 = load i32, ptr addrspace(271) %418, align 4, !dbg !2133
  %420 = tail call i32 @Port_HudSwap() #11, !dbg !2134
  %421 = icmp eq i32 %419, %420, !dbg !2135
  %422 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2136
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %422, i32 488, !dbg !2136
  %424 = getelementptr inbounds nuw i8, ptr addrspace(271) %422, i32 20, !dbg !2136
  %425 = load i32, ptr addrspace(271) %424, align 4, !dbg !2136
  %426 = getelementptr inbounds %struct.HudPromptPos, ptr addrspace(271) %423, i32 %425, !dbg !2136
  %427 = select i1 %421, i32 176, i32 178
  %428 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %427, !dbg !2136
  %429 = load i16, ptr addrspace(271) %428, align 2, !dbg !2136
  %430 = sext i16 %429 to i32, !dbg !2136
  store i32 %430, ptr addrspace(271) %426, align 4, !dbg !2136
  %431 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 180, !dbg !2137
  %432 = load i16, ptr addrspace(271) %431, align 4, !dbg !2137
  %433 = sext i16 %432 to i32, !dbg !2137
  %434 = add nsw i32 %433, -32, !dbg !2138
  %435 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2139
  %436 = getelementptr inbounds nuw i8, ptr addrspace(271) %435, i32 20, !dbg !2140
  %437 = load i32, ptr addrspace(271) %436, align 4, !dbg !2140
  %438 = getelementptr %struct.HudPromptPos, ptr addrspace(271) %435, i32 %437, !dbg !2139
  %439 = getelementptr i8, ptr addrspace(271) %438, i32 492, !dbg !2141
  store i32 %434, ptr addrspace(271) %439, align 4, !dbg !2142
  %440 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2143
  %441 = load i32, ptr %440, align 4, !dbg !2143
  %442 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2144
  %443 = getelementptr inbounds nuw i8, ptr addrspace(271) %442, i32 488, !dbg !2145
  %444 = getelementptr inbounds nuw i8, ptr addrspace(271) %442, i32 20, !dbg !2146
  %445 = load i32, ptr addrspace(271) %444, align 4, !dbg !2146
  %446 = getelementptr inbounds %struct.HudPromptPos, ptr addrspace(271) %443, i32 %445, !dbg !2144
  %447 = load i32, ptr addrspace(271) %446, align 4, !dbg !2147
  %448 = add nsw i32 %447, %441, !dbg !2148
  store i32 %448, ptr addrspace(271) %446, align 4, !dbg !2149
  %449 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !2150
  %450 = load i32, ptr %449, align 4, !dbg !2150
  %451 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2151
  %452 = getelementptr inbounds nuw i8, ptr addrspace(271) %451, i32 20, !dbg !2152
  %453 = load i32, ptr addrspace(271) %452, align 4, !dbg !2152
  %454 = getelementptr %struct.HudPromptPos, ptr addrspace(271) %451, i32 %453, !dbg !2151
  %455 = getelementptr i8, ptr addrspace(271) %454, i32 492, !dbg !2153
  %456 = load i32, ptr addrspace(271) %455, align 4, !dbg !2154
  %457 = add nsw i32 %456, %450, !dbg !2155
  store i32 %457, ptr addrspace(271) %455, align 4, !dbg !2156
  br label %458, !dbg !2157

458:                                              ; preds = %416, %412
  ret void, !dbg !2158
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_DrawCommand() #1 !dbg !2159 {
  %1 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2180
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !2181
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !2182
    #dbg_value(i32 %3, !2162, !DIExpression(), !2183)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 296, !dbg !2184
  %5 = getelementptr inbounds [4 x %struct.HudPromptIcon], ptr addrspace(271) %4, i32 %3, !dbg !2185
    #dbg_value(ptr addrspace(271) %5, !2165, !DIExpression(), !2183)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !2186
  %7 = load ptr addrspace(271), ptr addrspace(271) %6, align 4, !dbg !2186
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 168, !dbg !2187
    #dbg_value(ptr addrspace(271) %8, !2168, !DIExpression(), !2183)
  %9 = tail call i32 @Battle_IsSplitScreen() #11, !dbg !2188
  %10 = icmp eq i32 %9, 0, !dbg !2189
  br i1 %10, label %11, label %45, !dbg !2190

11:                                               ; preds = %0
  %12 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2191
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 288, !dbg !2192
  %14 = getelementptr inbounds i32, ptr addrspace(271) %13, i32 %3, !dbg !2191
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2191
  %16 = icmp eq i32 %15, 1, !dbg !2193
  br i1 %16, label %17, label %45, !dbg !2194

17:                                               ; preds = %11
  %18 = load i32, ptr addrspace(271) %5, align 4, !dbg !2195
  %19 = icmp ult i32 %18, 4, !dbg !2196
  br i1 %19, label %20, label %45, !dbg !2197

20:                                               ; preds = %17
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !2198
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !2198
  %23 = add i32 %22, -1, !dbg !2199
  %24 = icmp ult i32 %23, 2, !dbg !2199
  br i1 %24, label %25, label %45, !dbg !2199

25:                                               ; preds = %20
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 232, !dbg !2200
  %27 = getelementptr inbounds i32, ptr addrspace(271) %26, i32 %3, !dbg !2201
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !2201
  %29 = icmp eq i32 %28, 6, !dbg !2202
  %30 = zext i1 %29 to i32, !dbg !2203
    #dbg_value(i32 %30, !2171, !DIExpression(), !2204)
  %31 = load i32, ptr addrspace(271) %8, align 4, !dbg !2205
  %32 = and i32 %31, 1, !dbg !2206
  %33 = icmp eq i32 %32, 0, !dbg !2207
  br i1 %33, label %34, label %39, !dbg !2208

34:                                               ; preds = %25
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 195, !dbg !2209
  %36 = load i8, ptr addrspace(271) %35, align 1, !dbg !2209
  %37 = zext i8 %36 to i32, !dbg !2210
  %38 = shl nuw nsw i32 %37, 1, !dbg !2211
  br label %39, !dbg !2212

39:                                               ; preds = %25, %34
  %40 = phi i32 [ %38, %34 ], [ 0, %25 ], !dbg !2213
    #dbg_value(i32 %40, !2174, !DIExpression(), !2204)
    #dbg_value(i32 %18, !2175, !DIExpression(), !2204)
  %41 = tail call i32 @Port_HudSwap() #11, !dbg !2214
  %42 = xor i32 %41, %3, !dbg !2215
    #dbg_value(i32 %42, !2176, !DIExpression(), !2204)
  %43 = tail call i32 @Port_EsenciaTechniqueBoost(i32 noundef %42, i32 noundef %18, i32 noundef %40, i32 noundef %30) #11, !dbg !2216
  %44 = icmp eq i32 %43, 0, !dbg !2217
  br i1 %44, label %45, label %104, !dbg !2218

45:                                               ; preds = %20, %39, %17, %11, %0
  br label %46, !dbg !2219

46:                                               ; preds = %45, %46
  %47 = phi i32 [ %102, %46 ], [ 0, %45 ]
    #dbg_value(i32 %47, !2161, !DIExpression(), !2220)
  %48 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2221
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 4, !dbg !2222
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !2222
  %51 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %50, i32 %47, !dbg !2223
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 168, !dbg !2223
    #dbg_value(ptr addrspace(271) %52, !2177, !DIExpression(), !2224)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %51, i32 172, !dbg !2225
  %54 = load i16, ptr addrspace(271) %53, align 4, !dbg !2225
  %55 = sext i16 %54 to i32, !dbg !2226
    #dbg_value(i32 %55, !403, !DIExpression(), !2227)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 12, !dbg !2229
  %57 = load ptr addrspace(271), ptr addrspace(271) %56, align 4, !dbg !2229
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 16, !dbg !2230
  %59 = load ptr addrspace(271), ptr addrspace(271) %58, align 4, !dbg !2230
  %60 = getelementptr inbounds %struct.HudETex, ptr addrspace(271) %59, i32 %55, !dbg !2231
    #dbg_value(ptr addrspace(271) %60, !404, !DIExpression(), !2227)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 40, !dbg !2232
  store i32 0, ptr addrspace(271) %61, align 4, !dbg !2233
  %62 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !2234
  %63 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2235
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 12, !dbg !2236
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !2236
  %66 = addrspacecast ptr addrspace(271) %65 to ptr, !dbg !2235
  tail call void @HudSprite_DrawAt(ptr noundef %62, ptr noundef %66, i32 noundef 0, i32 noundef 10880, i32 noundef 11408) #11, !dbg !2237
  %67 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2238
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 4, !dbg !2239
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !2239
  %70 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %69, i32 %47, !dbg !2238
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 280, !dbg !2238
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !2240
  %73 = load ptr addrspace(271), ptr addrspace(271) %67, align 4, !dbg !2241
  %74 = addrspacecast ptr addrspace(271) %73 to ptr, !dbg !2242
  tail call void @HudSprite_Draw(ptr noundef %72, ptr noundef %74, i32 noundef 0) #11, !dbg !2243
  %75 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2244
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 4, !dbg !2245
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !2245
  %78 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %77, i32 %47, !dbg !2246
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 392, !dbg !2246
    #dbg_value(ptr addrspace(271) %79, !2177, !DIExpression(), !2224)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 396, !dbg !2247
  %81 = load i16, ptr addrspace(271) %80, align 4, !dbg !2247
  %82 = sext i16 %81 to i32, !dbg !2248
    #dbg_value(i32 %82, !403, !DIExpression(), !2249)
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 12, !dbg !2251
  %84 = load ptr addrspace(271), ptr addrspace(271) %83, align 4, !dbg !2251
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 16, !dbg !2252
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !2252
  %87 = getelementptr inbounds %struct.HudETex, ptr addrspace(271) %86, i32 %82, !dbg !2253
    #dbg_value(ptr addrspace(271) %87, !404, !DIExpression(), !2249)
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 40, !dbg !2254
  store i32 0, ptr addrspace(271) %88, align 4, !dbg !2255
  %89 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !2256
  %90 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2257
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 12, !dbg !2258
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 4, !dbg !2258
  %93 = addrspacecast ptr addrspace(271) %92 to ptr, !dbg !2257
  tail call void @HudSprite_DrawAt(ptr noundef %89, ptr noundef %93, i32 noundef 0, i32 noundef 10880, i32 noundef 11408) #11, !dbg !2259
  %94 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2260
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 4, !dbg !2261
  %96 = load ptr addrspace(271), ptr addrspace(271) %95, align 4, !dbg !2261
  %97 = getelementptr inbounds nuw %struct.HudESprite, ptr addrspace(271) %96, i32 %47, !dbg !2260
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 504, !dbg !2260
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !2262
  %100 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !2263
  %101 = addrspacecast ptr addrspace(271) %100 to ptr, !dbg !2264
  tail call void @HudSprite_Draw(ptr noundef %99, ptr noundef %101, i32 noundef 0) #11, !dbg !2265
  %102 = add nuw nsw i32 %47, 1, !dbg !2266
    #dbg_value(i32 %102, !2161, !DIExpression(), !2220)
  %103 = icmp eq i32 %102, 4, !dbg !2267
  br i1 %103, label %104, label %46, !dbg !2268, !llvm.loop !2269

104:                                              ; preds = %46, %39
  ret void, !dbg !2271
}

; Function Attrs: noimplicitfloat
declare !dbg !2272 dso_local i32 @Port_EsenciaTechniqueBoost(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_SelectSide(i32 noundef %0) local_unnamed_addr #1 !dbg !2275 {
    #dbg_value(i32 %0, !2277, !DIExpression(), !2279)
  %2 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2280
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 20, !dbg !2281
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !2282
  %4 = tail call i32 @Port_HudSwap() #11, !dbg !2283
  %5 = icmp eq i32 %0, %4, !dbg !2284
  %6 = select i1 %5, i32 16, i32 17, !dbg !2284
  tail call void @Port_GsMarker(i32 noundef %6) #11, !dbg !2285
  %7 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2286
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !2287
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !2287
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 1344, !dbg !2288
    #dbg_value(ptr addrspace(271) %10, !2278, !DIExpression(), !2279)
  %11 = tail call i32 @Port_HudSwap() #11, !dbg !2289
  %12 = icmp eq i32 %0, %11, !dbg !2290
  %13 = load i8, ptr addrspace(271) %10, align 4, !dbg !2291
  %14 = select i1 %12, i8 0, i8 2, !dbg !2291
  %15 = and i8 %13, -3, !dbg !2291
  %16 = or disjoint i8 %15, %14, !dbg !2292
  store i8 %16, ptr addrspace(271) %10, align 4, !dbg !2293
  ret void, !dbg !2294
}

; Function Attrs: noimplicitfloat
declare !dbg !2295 dso_local void @Port_GsMarker(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudPrompt_ShowCue() local_unnamed_addr #3 !dbg !2296 {
  %1 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2297
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 656, !dbg !2299
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !2299
  %4 = icmp ugt i32 %3, 2, !dbg !2300
  br i1 %4, label %5, label %6, !dbg !2301

5:                                                ; preds = %0
  store i32 0, ptr addrspace(271) %2, align 4, !dbg !2302
  br label %6, !dbg !2304

6:                                                ; preds = %5, %0
  ret void, !dbg !2305
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_HideCue() local_unnamed_addr #1 !dbg !2306 {
  %1 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2309
    #dbg_value(ptr addrspace(271) %1, !2308, !DIExpression(DW_OP_plus_uconst, 660, DW_OP_stack_value), !2310)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 656, !dbg !2311
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !2311
  %4 = icmp ult i32 %3, 3, !dbg !2313
  br i1 %4, label %5, label %10, !dbg !2314

5:                                                ; preds = %0
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 660, !dbg !2315
    #dbg_value(ptr addrspace(271) %6, !2308, !DIExpression(), !2310)
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !2316
  tail call void @Ramp_Start(ptr noundef %7, float noundef 0x3FD1EB8500000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !2318
  %8 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2319
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 656, !dbg !2320
  store i32 3, ptr addrspace(271) %9, align 4, !dbg !2321
  br label %10, !dbg !2322

10:                                               ; preds = %5, %0
  ret void, !dbg !2323
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudPrompt_SetCueDim(i32 noundef %0) local_unnamed_addr #7 !dbg !2324 {
    #dbg_value(i32 %0, !2326, !DIExpression(), !2327)
  %2 = icmp eq i32 %0, 0, !dbg !2328
  %3 = zext i1 %2 to i32, !dbg !2329
  %4 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2330
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 708, !dbg !2331
  store i32 %3, ptr addrspace(271) %5, align 4, !dbg !2332
  ret void, !dbg !2333
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_SetButton(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #1 !dbg !2334 {
    #dbg_value(i32 %0, !2338, !DIExpression(), !2342)
    #dbg_value(i32 %1, !2339, !DIExpression(), !2342)
    #dbg_value(i32 %2, !2340, !DIExpression(), !2342)
  %4 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2343
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !2344
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !2344
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 28, !dbg !2345
    #dbg_value(ptr addrspace(271) %7, !2341, !DIExpression(), !2342)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 712, !dbg !2346
  %9 = getelementptr inbounds i32, ptr addrspace(271) %8, i32 %0, !dbg !2347
  store i32 %2, ptr addrspace(271) %9, align 4, !dbg !2348
  %10 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2349
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !2351
  %12 = getelementptr inbounds i32, ptr addrspace(271) %11, i32 %0, !dbg !2349
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2349
  %14 = add nsw i32 %13, -1, !dbg !2352
  %15 = icmp ult i32 %14, 38, !dbg !2353
  br i1 %15, label %16, label %21, !dbg !2354

16:                                               ; preds = %3
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 192, !dbg !2355
  %18 = getelementptr inbounds i32, ptr addrspace(271) %17, i32 %0, !dbg !2356
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2356
  %20 = icmp eq i32 %19, %1, !dbg !2357
  br i1 %20, label %97, label %21, !dbg !2358

21:                                               ; preds = %16, %3
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 232, !dbg !2359
  %23 = getelementptr inbounds i32, ptr addrspace(271) %22, i32 %0, !dbg !2361
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !2361
  %25 = icmp sgt i32 %24, -1, !dbg !2362
  br i1 %25, label %97, label %26, !dbg !2363

26:                                               ; preds = %21
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 192, !dbg !2364
  %28 = getelementptr inbounds i32, ptr addrspace(271) %27, i32 %0, !dbg !2365
  store i32 %1, ptr addrspace(271) %28, align 4, !dbg !2366
  switch i32 %1, label %97 [
    i32 2, label %29
    i32 3, label %33
    i32 1, label %37
    i32 0, label %41
    i32 6, label %45
    i32 7, label %49
    i32 5, label %53
    i32 4, label %57
    i32 10, label %61
    i32 11, label %65
    i32 9, label %69
    i32 8, label %73
    i32 12, label %77
  ], !dbg !2367

29:                                               ; preds = %26
  %30 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2368
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 24, !dbg !2370
  %32 = getelementptr inbounds i32, ptr addrspace(271) %31, i32 %0, !dbg !2368
  store i32 1, ptr addrspace(271) %32, align 4, !dbg !2371
  br label %87, !dbg !2372

33:                                               ; preds = %26
  %34 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2373
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 24, !dbg !2374
  %36 = getelementptr inbounds i32, ptr addrspace(271) %35, i32 %0, !dbg !2373
  store i32 1, ptr addrspace(271) %36, align 4, !dbg !2375
  br label %87, !dbg !2376

37:                                               ; preds = %26
  %38 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2377
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 24, !dbg !2378
  %40 = getelementptr inbounds i32, ptr addrspace(271) %39, i32 %0, !dbg !2377
  store i32 1, ptr addrspace(271) %40, align 4, !dbg !2379
  br label %87, !dbg !2380

41:                                               ; preds = %26
  %42 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2381
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 24, !dbg !2382
  %44 = getelementptr inbounds i32, ptr addrspace(271) %43, i32 %0, !dbg !2381
  store i32 1, ptr addrspace(271) %44, align 4, !dbg !2383
  br label %87, !dbg !2384

45:                                               ; preds = %26
  %46 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2385
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 24, !dbg !2386
  %48 = getelementptr inbounds i32, ptr addrspace(271) %47, i32 %0, !dbg !2385
  store i32 4, ptr addrspace(271) %48, align 4, !dbg !2387
  br label %87, !dbg !2388

49:                                               ; preds = %26
  %50 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2389
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 24, !dbg !2390
  %52 = getelementptr inbounds i32, ptr addrspace(271) %51, i32 %0, !dbg !2389
  store i32 4, ptr addrspace(271) %52, align 4, !dbg !2391
  br label %87, !dbg !2392

53:                                               ; preds = %26
  %54 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2393
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 24, !dbg !2394
  %56 = getelementptr inbounds i32, ptr addrspace(271) %55, i32 %0, !dbg !2393
  store i32 4, ptr addrspace(271) %56, align 4, !dbg !2395
  br label %87, !dbg !2396

57:                                               ; preds = %26
  %58 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2397
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 24, !dbg !2398
  %60 = getelementptr inbounds i32, ptr addrspace(271) %59, i32 %0, !dbg !2397
  store i32 4, ptr addrspace(271) %60, align 4, !dbg !2399
  br label %87, !dbg !2400

61:                                               ; preds = %26
  %62 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2401
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 24, !dbg !2402
  %64 = getelementptr inbounds i32, ptr addrspace(271) %63, i32 %0, !dbg !2401
  store i32 7, ptr addrspace(271) %64, align 4, !dbg !2403
  br label %87, !dbg !2404

65:                                               ; preds = %26
  %66 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2405
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 24, !dbg !2406
  %68 = getelementptr inbounds i32, ptr addrspace(271) %67, i32 %0, !dbg !2405
  store i32 7, ptr addrspace(271) %68, align 4, !dbg !2407
  br label %87, !dbg !2408

69:                                               ; preds = %26
  %70 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2409
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 24, !dbg !2410
  %72 = getelementptr inbounds i32, ptr addrspace(271) %71, i32 %0, !dbg !2409
  store i32 7, ptr addrspace(271) %72, align 4, !dbg !2411
  br label %87, !dbg !2412

73:                                               ; preds = %26
  %74 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2413
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 24, !dbg !2414
  %76 = getelementptr inbounds i32, ptr addrspace(271) %75, i32 %0, !dbg !2413
  store i32 7, ptr addrspace(271) %76, align 4, !dbg !2415
  br label %87, !dbg !2416

77:                                               ; preds = %26
  %78 = icmp eq i32 %2, 1, !dbg !2417
  br i1 %78, label %93, label %79, !dbg !2419

79:                                               ; preds = %77
  %80 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2420
  %81 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2422
  %82 = load ptr addrspace(271), ptr addrspace(271) %81, align 4, !dbg !2423
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !2422
  tail call void @HudSprite_InitTex(ptr noundef %80, ptr noundef %83, i32 noundef 1, i32 noundef 0) #11, !dbg !2424
  %84 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2425
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 128, !dbg !2426
  %86 = getelementptr inbounds i32, ptr addrspace(271) %85, i32 %0, !dbg !2425
  store i32 1, ptr addrspace(271) %86, align 4, !dbg !2427
  tail call void @HudSprite_Center(ptr noundef %80) #11, !dbg !2428
  br label %87, !dbg !2429

87:                                               ; preds = %29, %33, %37, %41, %45, %49, %53, %57, %61, %65, %69, %73, %79
  %88 = phi i32 [ 24, %79 ], [ 128, %73 ], [ 128, %69 ], [ 128, %65 ], [ 128, %61 ], [ 128, %57 ], [ 128, %53 ], [ 128, %49 ], [ 128, %45 ], [ 128, %41 ], [ 128, %37 ], [ 128, %33 ], [ 128, %29 ]
  %89 = phi i32 [ 10, %79 ], [ 0, %73 ], [ 1, %69 ], [ 3, %65 ], [ 2, %61 ], [ 0, %57 ], [ 1, %53 ], [ 3, %49 ], [ 2, %45 ], [ 0, %41 ], [ 1, %37 ], [ 3, %33 ], [ 2, %29 ]
  %90 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2430
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 %88, !dbg !2430
  %92 = getelementptr inbounds i32, ptr addrspace(271) %91, i32 %0, !dbg !2430
  store i32 %89, ptr addrspace(271) %92, align 4, !dbg !2430
  br label %93, !dbg !2430

93:                                               ; preds = %87, %77
  %94 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2430
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 184, !dbg !2430
  %96 = getelementptr inbounds i32, ptr addrspace(271) %95, i32 %0, !dbg !2430
  store i32 0, ptr addrspace(271) %96, align 4, !dbg !2430
  br label %97, !dbg !2431

97:                                               ; preds = %93, %26, %21, %16
  ret void, !dbg !2431
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_HudPromptSetCommand(i32 noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, i32 noundef %5) local_unnamed_addr #1 !dbg !2432 {
  %7 = alloca [160 x i16], align 16, !DIAssignID !2466
    #dbg_assign(i1 poison, !2443, !DIExpression(), !2466, ptr %7, !DIExpression(), !2467)
    #dbg_value(i32 %0, !2437, !DIExpression(), !2467)
    #dbg_value(i32 %1, !2438, !DIExpression(), !2467)
    #dbg_value(i32 %2, !2439, !DIExpression(), !2467)
    #dbg_value(ptr %3, !2440, !DIExpression(), !2467)
    #dbg_value(ptr %4, !2441, !DIExpression(), !2467)
    #dbg_value(i32 %5, !2442, !DIExpression(), !2467)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #13, !dbg !2468
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(320) %7, i8 0, i64 320, i1 false), !dbg !2469, !DIAssignID !2470
    #dbg_assign(i8 0, !2443, !DIExpression(), !2470, ptr %7, !DIExpression(), !2467)
  %8 = icmp slt i32 %2, 1, !dbg !2471
  br i1 %8, label %209, label %9, !dbg !2473

9:                                                ; preds = %6
  %10 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2474
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 24, !dbg !2476
  %12 = sext i32 %0 to i64, !dbg !2474
  %13 = getelementptr inbounds i32, ptr addrspace(271) %11, i32 %0, !dbg !2474
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !2474
  %15 = icmp sgt i32 %14, 0, !dbg !2477
  br i1 %15, label %209, label %16, !dbg !2478

16:                                               ; preds = %9
  %17 = icmp sgt i32 %5, -1, !dbg !2479
  br i1 %17, label %18, label %32, !dbg !2480

18:                                               ; preds = %16
  %19 = tail call ptr @BtlCtrl_GetObj(i32 noundef %1) #11, !dbg !2481
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !2482
    #dbg_value(ptr addrspace(271) %20, !2447, !DIExpression(), !2483)
  %21 = icmp eq ptr addrspace(271) %20, null, !dbg !2484
  br i1 %21, label %25, label %22, !dbg !2485

22:                                               ; preds = %18
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 188, !dbg !2486
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !2486
  br label %25, !dbg !2487

25:                                               ; preds = %18, %22
  %26 = phi ptr addrspace(271) [ %24, %22 ], [ null, %18 ], !dbg !2487
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !2487
  call void @BtlText_CopyName(ptr noundef nonnull %7, i32 noundef 160, ptr noundef %27, i32 noundef %5) #11, !dbg !2488
  %28 = load i16, ptr %7, align 16, !dbg !2489
  %29 = icmp eq i16 %28, 0, !dbg !2491
  %30 = select i1 %29, i32 -1, i32 %5, !dbg !2492
    #dbg_value(i32 %30, !2442, !DIExpression(), !2467)
  %31 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2493
  br label %32, !dbg !2494

32:                                               ; preds = %25, %16
  %33 = phi ptr addrspace(271) [ %31, %25 ], [ %10, %16 ], !dbg !2493
  %34 = phi i32 [ %30, %25 ], [ %5, %16 ]
    #dbg_value(i32 %34, !2442, !DIExpression(), !2467)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 224, !dbg !2495
  %36 = getelementptr inbounds i32, ptr addrspace(271) %35, i32 %0, !dbg !2493
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !2493
  %38 = icmp eq i32 %37, 1, !dbg !2496
  br i1 %38, label %39, label %121, !dbg !2497

39:                                               ; preds = %32
    #dbg_value(i32 1, !2460, !DIExpression(), !2498)
  %40 = icmp sgt i32 %34, -1, !dbg !2499
  br i1 %40, label %41, label %46, !dbg !2501

41:                                               ; preds = %39
  %42 = getelementptr inbounds [160 x i16], ptr @sHudPromptName, i64 %12, !dbg !2502
  %43 = call i32 @memcmp(ptr noundef nonnull %42, ptr noundef nonnull %7, i64 noundef 320) #11, !dbg !2503
  %44 = icmp eq i32 %43, 0, !dbg !2504
  %45 = zext i1 %44 to i32, !dbg !2505
  br label %46, !dbg !2505

46:                                               ; preds = %39, %41
  %47 = phi i32 [ 1, %39 ], [ %45, %41 ], !dbg !2498
    #dbg_value(i32 %47, !2460, !DIExpression(), !2498)
    #dbg_value(i32 0, !2446, !DIExpression(), !2467)
  %48 = load ptr addrspace(271), ptr @gHudPrompt, align 4
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 296
  %50 = getelementptr inbounds [4 x %struct.HudPromptIcon], ptr addrspace(271) %49, i32 %0
  %51 = getelementptr [4 x %struct.HudPromptIcon], ptr addrspace(271) %48, i32 %0
  %52 = zext nneg i32 %2 to i64, !dbg !2506
  %53 = and i64 %52, 1, !dbg !2508
  %54 = icmp eq i32 %2, 1, !dbg !2508
  br i1 %54, label %95, label %55, !dbg !2508

55:                                               ; preds = %46
  %56 = and i64 %52, 2147483646, !dbg !2509
  br label %57, !dbg !2509

57:                                               ; preds = %57, %55
  %58 = phi i64 [ 0, %55 ], [ %90, %57 ]
  %59 = phi i32 [ %47, %55 ], [ %89, %57 ]
  %60 = phi i64 [ 0, %55 ], [ %91, %57 ]
    #dbg_value(i32 %59, !2460, !DIExpression(), !2498)
    #dbg_value(i64 %58, !2446, !DIExpression(), !2467)
  %61 = getelementptr inbounds nuw i32, ptr %3, i64 %58, !dbg !2510
  %62 = load i32, ptr %61, align 4, !dbg !2510
  %63 = trunc nuw nsw i64 %58 to i32, !dbg !2513
  %64 = getelementptr inbounds nuw %struct.HudPromptIcon, ptr addrspace(271) %50, i32 %63, !dbg !2513
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !2514
  %66 = icmp eq i32 %62, %65, !dbg !2515
    #dbg_value(i32 poison, !2460, !DIExpression(), !2498)
  %67 = getelementptr inbounds nuw i32, ptr %4, i64 %58, !dbg !2516
  %68 = load i32, ptr %67, align 4, !dbg !2516
  %69 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %51, i32 %63, !dbg !2518
  %70 = getelementptr i8, ptr addrspace(271) %69, i32 308, !dbg !2519
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !2519
  %72 = icmp eq i32 %68, %71, !dbg !2520
    #dbg_value(i32 poison, !2460, !DIExpression(), !2498)
  %73 = or disjoint i64 %58, 1, !dbg !2521
    #dbg_value(i64 %73, !2446, !DIExpression(), !2467)
  %74 = getelementptr inbounds nuw i32, ptr %3, i64 %73, !dbg !2510
  %75 = load i32, ptr %74, align 4, !dbg !2510
  %76 = trunc nuw nsw i64 %73 to i32, !dbg !2513
  %77 = getelementptr inbounds nuw %struct.HudPromptIcon, ptr addrspace(271) %50, i32 %76, !dbg !2513
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !2514
  %79 = icmp eq i32 %75, %78, !dbg !2522
    #dbg_value(i32 poison, !2460, !DIExpression(), !2498)
  %80 = getelementptr inbounds nuw i32, ptr %4, i64 %73, !dbg !2516
  %81 = load i32, ptr %80, align 4, !dbg !2516
  %82 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %51, i32 %76, !dbg !2518
  %83 = getelementptr i8, ptr addrspace(271) %82, i32 308, !dbg !2519
  %84 = load i32, ptr addrspace(271) %83, align 4, !dbg !2519
  %85 = icmp eq i32 %81, %84, !dbg !2523
  %86 = select i1 %85, i1 %79, i1 false, !dbg !2524
  %87 = select i1 %86, i1 %72, i1 false, !dbg !2524
  %88 = select i1 %87, i1 %66, i1 false, !dbg !2524
  %89 = select i1 %88, i32 %59, i32 0, !dbg !2524
    #dbg_value(i32 %89, !2460, !DIExpression(), !2498)
  %90 = add nuw nsw i64 %58, 2, !dbg !2525
    #dbg_value(i64 %90, !2446, !DIExpression(), !2467)
  %91 = add i64 %60, 2, !dbg !2526
  %92 = icmp eq i64 %91, %56, !dbg !2526
  br i1 %92, label %93, label %57, !dbg !2526, !llvm.loop !2527

93:                                               ; preds = %57
  %94 = icmp eq i64 %53, 0, !dbg !2508
  br i1 %94, label %113, label %95, !dbg !2508

95:                                               ; preds = %93, %46
  %96 = phi i64 [ 0, %46 ], [ %90, %93 ]
  %97 = phi i32 [ %47, %46 ], [ %89, %93 ]
  %98 = icmp ne i64 %53, 0, !dbg !2529
  call void @llvm.assume(i1 %98), !dbg !2529
    #dbg_value(i32 %97, !2460, !DIExpression(), !2498)
    #dbg_value(i64 %96, !2446, !DIExpression(), !2467)
  %99 = getelementptr inbounds nuw i32, ptr %3, i64 %96, !dbg !2510
  %100 = load i32, ptr %99, align 4, !dbg !2510
  %101 = trunc nuw nsw i64 %96 to i32, !dbg !2513
  %102 = getelementptr inbounds nuw %struct.HudPromptIcon, ptr addrspace(271) %50, i32 %101, !dbg !2513
  %103 = load i32, ptr addrspace(271) %102, align 4, !dbg !2514
  %104 = icmp eq i32 %100, %103, !dbg !2530
    #dbg_value(i32 poison, !2460, !DIExpression(), !2498)
  %105 = getelementptr inbounds nuw i32, ptr %4, i64 %96, !dbg !2516
  %106 = load i32, ptr %105, align 4, !dbg !2516
  %107 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %51, i32 %101, !dbg !2518
  %108 = getelementptr i8, ptr addrspace(271) %107, i32 308, !dbg !2519
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !2519
  %110 = icmp eq i32 %106, %109, !dbg !2531
  %111 = select i1 %110, i1 %104, i1 false, !dbg !2532
  %112 = select i1 %111, i32 %97, i32 0, !dbg !2532
    #dbg_value(i32 %112, !2460, !DIExpression(), !2498)
    #dbg_value(i64 %96, !2446, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !2467)
  br label %113

113:                                              ; preds = %93, %95
  %114 = phi i32 [ %89, %93 ], [ %112, %95 ], !dbg !2533
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 504
  %116 = getelementptr inbounds i32, ptr addrspace(271) %115, i32 %0
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !2534
  %118 = icmp ne i32 %34, %117, !dbg !2536
    #dbg_value(i32 poison, !2460, !DIExpression(), !2498)
  %119 = icmp eq i32 %114, 0, !dbg !2537
  %120 = select i1 %118, i1 true, i1 %119, !dbg !2537
  br i1 %120, label %121, label %209

121:                                              ; preds = %113, %32
  %122 = phi ptr addrspace(271) [ %48, %113 ], [ %33, %32 ]
  %123 = icmp slt i32 %34, 0, !dbg !2539
  br i1 %123, label %124, label %135, !dbg !2540

124:                                              ; preds = %121
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 608, !dbg !2541
  %126 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %125, i32 %0, !dbg !2542
    #dbg_value(ptr addrspace(271) %126, !2463, !DIExpression(), !2543)
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 16, !dbg !2544
  %128 = load float, ptr addrspace(271) %127, align 4, !dbg !2544
  %129 = fcmp ogt float %128, 0.000000e+00, !dbg !2546
  br i1 %129, label %130, label %132, !dbg !2547

130:                                              ; preds = %124
  %131 = addrspacecast ptr addrspace(271) %126 to ptr, !dbg !2548
  call void @Ramp_Start(ptr noundef %131, float noundef 0x3FD3333320000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !2550
  br label %141, !dbg !2551

132:                                              ; preds = %124
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 504, !dbg !2552
  %134 = getelementptr inbounds i32, ptr addrspace(271) %133, i32 %0, !dbg !2554
  store i32 %34, ptr addrspace(271) %134, align 4, !dbg !2555
  br label %141

135:                                              ; preds = %121
  %136 = getelementptr inbounds [160 x i16], ptr @sHudPromptName, i64 %12, !dbg !2556
  %137 = call i32 @memcpy(ptr noundef nonnull %136, ptr noundef nonnull %7, i64 noundef 320) #11, !dbg !2558
  %138 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2559
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 504, !dbg !2560
  %140 = getelementptr inbounds i32, ptr addrspace(271) %139, i32 %0, !dbg !2559
  store i32 %34, ptr addrspace(271) %140, align 4, !dbg !2561
  br label %141

141:                                              ; preds = %130, %132, %135
  %142 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2562
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 224, !dbg !2564
  %144 = getelementptr inbounds i32, ptr addrspace(271) %143, i32 %0, !dbg !2562
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !2562
  %146 = icmp eq i32 %145, 1, !dbg !2565
  br i1 %146, label %151, label %147, !dbg !2566

147:                                              ; preds = %141
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 232, !dbg !2567
  %149 = getelementptr inbounds i32, ptr addrspace(271) %148, i32 %0, !dbg !2569
  store i32 0, ptr addrspace(271) %149, align 4, !dbg !2570
  %150 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2571
  br label %151, !dbg !2572

151:                                              ; preds = %147, %141
  %152 = phi ptr addrspace(271) [ %150, %147 ], [ %142, %141 ], !dbg !2571
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 224, !dbg !2573
  %154 = getelementptr inbounds i32, ptr addrspace(271) %153, i32 %0, !dbg !2571
  store i32 1, ptr addrspace(271) %154, align 4, !dbg !2574
  %155 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2575
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 288, !dbg !2576
  %157 = getelementptr inbounds i32, ptr addrspace(271) %156, i32 %0, !dbg !2575
  store i32 %2, ptr addrspace(271) %157, align 4, !dbg !2577
    #dbg_value(i32 0, !2446, !DIExpression(), !2467)
  %158 = zext nneg i32 %2 to i64, !dbg !2578
  br label %159, !dbg !2578

159:                                              ; preds = %151, %206
  %160 = phi i64 [ 0, %151 ], [ %207, %206 ]
    #dbg_value(i64 %160, !2446, !DIExpression(), !2467)
  %161 = icmp samesign ult i64 %160, %158, !dbg !2579
  br i1 %161, label %162, label %198, !dbg !2583

162:                                              ; preds = %159
  %163 = getelementptr inbounds nuw i32, ptr %3, i64 %160, !dbg !2584
  %164 = load i32, ptr %163, align 4, !dbg !2586
  %165 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2587
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %165, i32 296, !dbg !2588
  %167 = getelementptr inbounds [4 x %struct.HudPromptIcon], ptr addrspace(271) %166, i32 %0, !dbg !2587
  %168 = trunc nuw nsw i64 %160 to i32, !dbg !2587
  %169 = getelementptr inbounds nuw %struct.HudPromptIcon, ptr addrspace(271) %167, i32 %168, !dbg !2587
  store i32 %164, ptr addrspace(271) %169, align 4, !dbg !2589
  %170 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2590
  %171 = getelementptr [4 x %struct.HudPromptIcon], ptr addrspace(271) %170, i32 %0, !dbg !2590
  %172 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %171, i32 %168, !dbg !2590
  %173 = getelementptr i8, ptr addrspace(271) %172, i32 300, !dbg !2591
  store i32 0, ptr addrspace(271) %173, align 4, !dbg !2592
  %174 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2593
  %175 = getelementptr [4 x %struct.HudPromptIcon], ptr addrspace(271) %174, i32 %0, !dbg !2593
  %176 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %175, i32 %168, !dbg !2593
  %177 = getelementptr i8, ptr addrspace(271) %176, i32 304, !dbg !2594
  store i32 0, ptr addrspace(271) %177, align 4, !dbg !2595
  %178 = getelementptr inbounds nuw i32, ptr %4, i64 %160, !dbg !2596
  %179 = load i32, ptr %178, align 4, !dbg !2597
  %180 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2598
  %181 = getelementptr [4 x %struct.HudPromptIcon], ptr addrspace(271) %180, i32 %0, !dbg !2598
  %182 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %181, i32 %168, !dbg !2598
  %183 = getelementptr i8, ptr addrspace(271) %182, i32 308, !dbg !2599
  store i32 %179, ptr addrspace(271) %183, align 4, !dbg !2600
  %184 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2601
  %185 = getelementptr [4 x %struct.HudPromptIcon], ptr addrspace(271) %184, i32 %0, !dbg !2601
  %186 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %185, i32 %168, !dbg !2601
  %187 = getelementptr i8, ptr addrspace(271) %186, i32 316, !dbg !2602
  store i32 0, ptr addrspace(271) %187, align 4, !dbg !2603
  %188 = load i32, ptr %163, align 4, !dbg !2604
  %189 = icmp ult i32 %188, 16, !dbg !2606
  br i1 %189, label %190, label %206, !dbg !2607

190:                                              ; preds = %162
  %191 = load i32, ptr %178, align 4, !dbg !2608
  %192 = icmp eq i32 %191, 2, !dbg !2609
  br i1 %192, label %193, label %206, !dbg !2610

193:                                              ; preds = %190
  %194 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2611
  %195 = getelementptr [4 x %struct.HudPromptIcon], ptr addrspace(271) %194, i32 %0, !dbg !2611
  %196 = getelementptr %struct.HudPromptIcon, ptr addrspace(271) %195, i32 %168, !dbg !2611
  %197 = getelementptr i8, ptr addrspace(271) %196, i32 316, !dbg !2613
  store i32 1, ptr addrspace(271) %197, align 4, !dbg !2614
  br label %206, !dbg !2615

198:                                              ; preds = %159
  %199 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2616
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 296, !dbg !2618
  %201 = getelementptr inbounds [4 x %struct.HudPromptIcon], ptr addrspace(271) %200, i32 %0, !dbg !2616
  %202 = trunc nuw nsw i64 %160 to i32, !dbg !2616
  %203 = getelementptr inbounds nuw %struct.HudPromptIcon, ptr addrspace(271) %201, i32 %202, !dbg !2616
  %204 = addrspacecast ptr addrspace(271) %203 to ptr, !dbg !2619
  %205 = call ptr @memset(ptr noundef %204, i32 noundef 0, i32 noundef 24) #11, !dbg !2620
  br label %206

206:                                              ; preds = %198, %193, %190, %162
  %207 = add nuw nsw i64 %160, 1, !dbg !2621
    #dbg_value(i64 %207, !2446, !DIExpression(), !2467)
  %208 = icmp eq i64 %207, 4, !dbg !2622
  br i1 %208, label %209, label %159, !dbg !2623, !llvm.loop !2624

209:                                              ; preds = %206, %9, %6, %113
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #13, !dbg !2627
  ret void, !dbg !2628
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #8

; Function Attrs: noimplicitfloat
declare !dbg !2629 dso_local ptr @BtlCtrl_GetObj(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2633 dso_local void @BtlText_CopyName(ptr noundef, i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2639 dso_local i32 @memcmp(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2640 dso_local i32 @memcpy(...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2641 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_ClearCommand(i32 noundef %0) local_unnamed_addr #1 !dbg !2645 {
    #dbg_value(i32 %0, !2647, !DIExpression(), !2649)
  %2 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2650
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 608, !dbg !2651
  %4 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %3, i32 %0, !dbg !2652
    #dbg_value(ptr addrspace(271) %4, !2648, !DIExpression(), !2649)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 224, !dbg !2653
  %6 = getelementptr inbounds i32, ptr addrspace(271) %5, i32 %0, !dbg !2655
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !2655
  %8 = icmp eq i32 %7, 0, !dbg !2656
  br i1 %8, label %30, label %9, !dbg !2657

9:                                                ; preds = %1
  store i32 0, ptr addrspace(271) %6, align 4, !dbg !2658
  %10 = tail call ptr @Battle_GetWork() #11, !dbg !2660
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 6640, !dbg !2662
  %12 = load i64, ptr %11, align 8, !dbg !2662
  %13 = and i64 %12, 256, !dbg !2663
  %14 = icmp eq i64 %13, 0, !dbg !2664
  %15 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2665
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 232, !dbg !2665
  %17 = getelementptr inbounds i32, ptr addrspace(271) %16, i32 %0, !dbg !2665
  br i1 %14, label %20, label %18, !dbg !2666

18:                                               ; preds = %9
  store i32 9, ptr addrspace(271) %17, align 4, !dbg !2667
  %19 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2669
  tail call void @Ramp_Stop(ptr noundef %19) #11, !dbg !2670
  br label %26, !dbg !2671

20:                                               ; preds = %9
  store i32 3, ptr addrspace(271) %17, align 4, !dbg !2672
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 16, !dbg !2674
  %22 = load float, ptr addrspace(271) %21, align 4, !dbg !2674
  %23 = fcmp ogt float %22, 0.000000e+00, !dbg !2676
  br i1 %23, label %24, label %26, !dbg !2677

24:                                               ; preds = %20
  %25 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !2678
  tail call void @Ramp_Start(ptr noundef %25, float noundef 0x3FD3333320000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !2680
  br label %30, !dbg !2681

26:                                               ; preds = %20, %18
  %27 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2682
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 504, !dbg !2683
  %29 = getelementptr inbounds i32, ptr addrspace(271) %28, i32 %0, !dbg !2682
  store i32 -1, ptr addrspace(271) %29, align 4, !dbg !2684
  br label %30, !dbg !2685

30:                                               ; preds = %1, %26, %24
  ret void, !dbg !2686
}

; Function Attrs: noimplicitfloat
declare !dbg !2687 dso_local void @Ramp_Stop(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_AcceptCommand(i32 noundef %0) local_unnamed_addr #1 !dbg !2690 {
    #dbg_value(i32 %0, !2692, !DIExpression(), !2695)
  %2 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2696
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 224, !dbg !2697
  %4 = getelementptr inbounds i32, ptr addrspace(271) %3, i32 %0, !dbg !2696
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2698
    #dbg_value(i32 %5, !2693, !DIExpression(), !2695)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 608, !dbg !2699
  %7 = getelementptr inbounds %struct.Ramp, ptr addrspace(271) %6, i32 %0, !dbg !2700
    #dbg_value(ptr addrspace(271) %7, !2694, !DIExpression(), !2695)
  %8 = icmp eq i32 %5, 0, !dbg !2701
  br i1 %8, label %22, label %9, !dbg !2703

9:                                                ; preds = %1
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !2704
  %10 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2706
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 232, !dbg !2707
  %12 = getelementptr inbounds i32, ptr addrspace(271) %11, i32 %0, !dbg !2706
  store i32 5, ptr addrspace(271) %12, align 4, !dbg !2708
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !2709
  %14 = load float, ptr addrspace(271) %13, align 4, !dbg !2709
  %15 = fcmp ogt float %14, 0.000000e+00, !dbg !2711
  br i1 %15, label %16, label %18, !dbg !2712

16:                                               ; preds = %9
  %17 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2713
  tail call void @Ramp_Start(ptr noundef %17, float noundef 0x3FD3333320000000, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !2715
  br label %22, !dbg !2716

18:                                               ; preds = %9
  %19 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2717
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 504, !dbg !2718
  %21 = getelementptr inbounds i32, ptr addrspace(271) %20, i32 %0, !dbg !2717
  store i32 -1, ptr addrspace(271) %21, align 4, !dbg !2719
  br label %22, !dbg !2720

22:                                               ; preds = %1, %18, %16
  ret void, !dbg !2721
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_SlideOut(float noundef %0) local_unnamed_addr #1 !dbg !2722 {
    #dbg_value(float %0, !2726, !DIExpression(), !2727)
  %2 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2728
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 200, !dbg !2729
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2730
  tail call void @Ramp_Start(ptr noundef %4, float noundef %0, float noundef 0.000000e+00, float noundef 1.000000e+00) #11, !dbg !2731
  ret void, !dbg !2732
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_SlideIn(float noundef %0) local_unnamed_addr #1 !dbg !2733 {
    #dbg_value(float %0, !2735, !DIExpression(), !2736)
  %2 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2737
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 200, !dbg !2738
  %4 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !2739
  tail call void @Ramp_Start(ptr noundef %4, float noundef %0, float noundef 1.000000e+00, float noundef 0.000000e+00) #11, !dbg !2740
  ret void, !dbg !2741
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @HudPrompt_ClearButton(i32 noundef %0) local_unnamed_addr #3 !dbg !2742 {
    #dbg_value(i32 %0, !2744, !DIExpression(), !2745)
  %2 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2746
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 24, !dbg !2748
  %4 = getelementptr inbounds i32, ptr addrspace(271) %3, i32 %0, !dbg !2746
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2746
  %6 = add nsw i32 %5, -1, !dbg !2749
  %7 = icmp ult i32 %6, 38, !dbg !2750
  br i1 %7, label %8, label %9, !dbg !2751

8:                                                ; preds = %1
  store i32 40, ptr addrspace(271) %4, align 4, !dbg !2752
  br label %9, !dbg !2754

9:                                                ; preds = %8, %1
  ret void, !dbg !2755
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_DrawNames() local_unnamed_addr #1 !dbg !2756 {
    #dbg_value(i32 0, !2758, !DIExpression(), !2776)
    #dbg_value(i64 0, !2758, !DIExpression(), !2776)
  %1 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2777
    #dbg_value(ptr addrspace(271) %1, !2759, !DIExpression(), !2778)
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 624, !dbg !2779
  %3 = load float, ptr addrspace(271) %2, align 4, !dbg !2780
    #dbg_value(float %3, !2762, !DIExpression(), !2778)
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 488, !dbg !2781
    #dbg_value(ptr addrspace(271) %4, !2763, !DIExpression(), !2778)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 504, !dbg !2782
    #dbg_value(i32 poison, !2765, !DIExpression(), !2778)
  %6 = fcmp ugt float %3, 0.000000e+00, !dbg !2783
  br i1 %6, label %8, label %7, !dbg !2785

7:                                                ; preds = %0
  store i32 -1, ptr addrspace(271) %5, align 4, !dbg !2786
    #dbg_value(i32 -1, !2765, !DIExpression(), !2778)
  br label %22, !dbg !2788

8:                                                ; preds = %0
  %9 = load i32, ptr addrspace(271) %5, align 4, !dbg !2789
    #dbg_value(i32 %9, !2765, !DIExpression(), !2778)
  %10 = icmp sgt i32 %9, -1, !dbg !2790
  br i1 %10, label %11, label %22, !dbg !2791

11:                                               ; preds = %8
  %12 = tail call i32 @Port_HudSwap() #11, !dbg !2792
  %13 = icmp eq i32 %12, 0, !dbg !2793
  %14 = select i1 %13, i32 16, i32 17, !dbg !2793
  tail call void @Port_GsMarker(i32 noundef %14) #11, !dbg !2794
  %15 = load i16, ptr @sHudPromptName, align 16, !dbg !2795
  %16 = icmp eq i16 %15, 0, !dbg !2796
  br i1 %16, label %22, label %17, !dbg !2797

17:                                               ; preds = %11
    #dbg_value(float %3, !2766, !DIExpression(), !2798)
  %18 = tail call i32 @Port_HudSwap() #11, !dbg !2799
    #dbg_value(i32 %18, !2772, !DIExpression(), !2798)
    #dbg_value(ptr @sHudPromptName, !2773, !DIExpression(), !2798)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 492, !dbg !2800
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2801
    #dbg_value(i32 %20, !2774, !DIExpression(), !2798)
  %21 = load i32, ptr addrspace(271) %4, align 4, !dbg !2802
    #dbg_value(i32 %21, !2775, !DIExpression(), !2798)
  tail call void @BtlText_DrawName(i32 noundef %21, i32 noundef %20, ptr noundef nonnull @sHudPromptName, i32 noundef %18, float noundef %3) #11, !dbg !2803
  br label %22, !dbg !2804

22:                                               ; preds = %7, %11, %17, %8
    #dbg_value(i64 1, !2758, !DIExpression(), !2776)
  %23 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2777
    #dbg_value(ptr addrspace(271) %23, !2759, !DIExpression(DW_OP_plus_uconst, 24, DW_OP_stack_value), !2778)
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 648, !dbg !2779
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !2805
    #dbg_value(float %25, !2762, !DIExpression(), !2778)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 496, !dbg !2806
    #dbg_value(ptr addrspace(271) %26, !2763, !DIExpression(), !2778)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 508, !dbg !2807
    #dbg_value(i32 poison, !2765, !DIExpression(), !2778)
  %28 = fcmp ugt float %25, 0.000000e+00, !dbg !2808
  br i1 %28, label %30, label %29, !dbg !2809

29:                                               ; preds = %22
  store i32 -1, ptr addrspace(271) %27, align 4, !dbg !2810
    #dbg_value(i32 -1, !2765, !DIExpression(), !2778)
  br label %45, !dbg !2811

30:                                               ; preds = %22
  %31 = load i32, ptr addrspace(271) %27, align 4, !dbg !2812
    #dbg_value(i32 %31, !2765, !DIExpression(), !2778)
  %32 = icmp sgt i32 %31, -1, !dbg !2813
  br i1 %32, label %33, label %45, !dbg !2814

33:                                               ; preds = %30
  %34 = tail call i32 @Port_HudSwap() #11, !dbg !2792
  %35 = icmp eq i32 %34, 1, !dbg !2793
  %36 = select i1 %35, i32 16, i32 17, !dbg !2793
  tail call void @Port_GsMarker(i32 noundef %36) #11, !dbg !2794
  %37 = load i16, ptr getelementptr inbounds nuw (i8, ptr @sHudPromptName, i64 320), align 16, !dbg !2795
  %38 = icmp eq i16 %37, 0, !dbg !2815
  br i1 %38, label %45, label %39, !dbg !2816

39:                                               ; preds = %33
    #dbg_value(float %25, !2766, !DIExpression(), !2798)
  %40 = tail call i32 @Port_HudSwap() #11, !dbg !2799
  %41 = xor i32 %40, 1, !dbg !2817
    #dbg_value(i32 %41, !2772, !DIExpression(), !2798)
    #dbg_value(ptr getelementptr inbounds nuw (i8, ptr @sHudPromptName, i64 320), !2773, !DIExpression(), !2798)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 500, !dbg !2800
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !2818
    #dbg_value(i32 %43, !2774, !DIExpression(), !2798)
  %44 = load i32, ptr addrspace(271) %26, align 4, !dbg !2819
    #dbg_value(i32 %44, !2775, !DIExpression(), !2798)
  tail call void @BtlText_DrawName(i32 noundef %44, i32 noundef %43, ptr noundef nonnull getelementptr inbounds nuw (i8, ptr @sHudPromptName, i64 320), i32 noundef %41, float noundef %25) #11, !dbg !2803
  br label %45, !dbg !2804

45:                                               ; preds = %39, %33, %30, %29
    #dbg_value(i64 2, !2758, !DIExpression(), !2776)
  ret void, !dbg !2820
}

; Function Attrs: noimplicitfloat
declare !dbg !2821 dso_local void @BtlText_DrawName(i32 noundef, i32 noundef, ptr noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_Init(ptr noundef writeonly captures(none) initializes((0, 4)) %0, ptr noundef %1) local_unnamed_addr #1 !dbg !2824 {
    #dbg_value(ptr %0, !2829, !DIExpression(), !2836)
    #dbg_value(ptr %1, !2830, !DIExpression(), !2836)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 720, i32 noundef 32, i32 noundef 0, i32 noundef 2) #11, !dbg !2837
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2838
  store ptr addrspace(271) %4, ptr @gHudPrompt, align 4, !dbg !2839
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 720) #11, !dbg !2840
  %6 = tail call ptr @Heap_Alloc(i32 noundef 616, i32 noundef 32, i32 noundef 0, i32 noundef 2) #11, !dbg !2841
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2842
  %8 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2843
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !2844
  store ptr addrspace(271) %7, ptr addrspace(271) %9, align 4, !dbg !2845
  %10 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2846
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !2847
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !2847
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2846
  %14 = tail call ptr @memset(ptr noundef %13, i32 noundef 0, i32 noundef 616) #11, !dbg !2848
  %15 = tail call ptr @Heap_Alloc(i32 noundef 1512, i32 noundef 32, i32 noundef 0, i32 noundef 2) #11, !dbg !2849
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !2850
  %17 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2851
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !2852
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !2853
  %19 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2854
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !2855
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !2855
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !2854
  %23 = tail call ptr @memset(ptr noundef %22, i32 noundef 0, i32 noundef 1512) #11, !dbg !2856
    #dbg_value(i32 0, !2833, !DIExpression(), !2836)
    #dbg_value(i32 0, !2833, !DIExpression(), !2836)
  %24 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2857
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 24, !dbg !2860
  store i32 -1, ptr addrspace(271) %25, align 4, !dbg !2861
  %26 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2862
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 232, !dbg !2863
  store i32 -1, ptr addrspace(271) %27, align 4, !dbg !2864
    #dbg_value(i32 1, !2833, !DIExpression(), !2836)
  %28 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2857
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 28, !dbg !2857
  store i32 -1, ptr addrspace(271) %29, align 4, !dbg !2865
  %30 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2862
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 236, !dbg !2862
  store i32 -1, ptr addrspace(271) %31, align 4, !dbg !2866
    #dbg_value(i32 2, !2833, !DIExpression(), !2836)
    #dbg_value(i32 384, !2834, !DIExpression(), !2836)
    #dbg_value(i32 8, !2835, !DIExpression(), !2836)
  %32 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2867
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 656, !dbg !2868
  store i32 -1, ptr addrspace(271) %33, align 4, !dbg !2869
  %34 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !2870
  %35 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2871
  store ptr addrspace(271) %34, ptr addrspace(271) %35, align 4, !dbg !2872
  %36 = tail call ptr @FontIcon_GetRes() #11, !dbg !2873
  %37 = addrspacecast ptr %36 to ptr addrspace(271), !dbg !2874
  %38 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2875
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 12, !dbg !2876
  store ptr addrspace(271) %37, ptr addrspace(271) %39, align 4, !dbg !2877
  %40 = tail call ptr @FontIcon_GetDefs() #11, !dbg !2878
  %41 = addrspacecast ptr %40 to ptr addrspace(271), !dbg !2879
  %42 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2880
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 16, !dbg !2881
  store ptr addrspace(271) %41, ptr addrspace(271) %43, align 4, !dbg !2882
  %44 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2883
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !2884
  %46 = load ptr addrspace(271), ptr addrspace(271) %45, align 4, !dbg !2884
    #dbg_value(ptr addrspace(271) %46, !2831, !DIExpression(), !2836)
  %47 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !2885
  tail call void @HudSprite_InitTex(ptr noundef %47, ptr noundef %1, i32 noundef 0, i32 noundef 0) #11, !dbg !2886
  tail call void @HudSprite_Center(ptr noundef %47) #11, !dbg !2887
  tail call void @HudSprite_Show(ptr noundef %47, i32 noundef 0) #11, !dbg !2888
  %48 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2889
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 4, !dbg !2890
  %50 = load ptr addrspace(271), ptr addrspace(271) %49, align 4, !dbg !2890
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 112, !dbg !2891
    #dbg_value(ptr addrspace(271) %51, !2831, !DIExpression(), !2836)
  %52 = addrspacecast ptr addrspace(271) %51 to ptr, !dbg !2892
  tail call void @HudSprite_InitTex(ptr noundef %52, ptr noundef %1, i32 noundef 8, i32 noundef 0) #11, !dbg !2893
  tail call void @HudSprite_Center(ptr noundef %52) #11, !dbg !2894
  tail call void @HudSprite_Show(ptr noundef %52, i32 noundef 0) #11, !dbg !2895
  %53 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2896
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %53, i32 4, !dbg !2897
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !2897
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %55, i32 28, !dbg !2898
    #dbg_value(ptr addrspace(271) %56, !2831, !DIExpression(), !2836)
  %57 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !2899
  tail call void @HudSprite_InitTex(ptr noundef %57, ptr noundef %1, i32 noundef 1, i32 noundef 0) #11, !dbg !2900
  tail call void @HudSprite_Center(ptr noundef %57) #11, !dbg !2901
  tail call void @HudSprite_Show(ptr noundef %57, i32 noundef 0) #11, !dbg !2902
  %58 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2903
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 4, !dbg !2904
  %60 = load ptr addrspace(271), ptr addrspace(271) %59, align 4, !dbg !2904
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 140, !dbg !2905
    #dbg_value(ptr addrspace(271) %61, !2831, !DIExpression(), !2836)
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !2906
  tail call void @HudSprite_InitTex(ptr noundef %62, ptr noundef %1, i32 noundef 1, i32 noundef 0) #11, !dbg !2907
  tail call void @HudSprite_Center(ptr noundef %62) #11, !dbg !2908
  tail call void @HudSprite_Show(ptr noundef %62, i32 noundef 0) #11, !dbg !2909
  %63 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2910
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 4, !dbg !2911
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !2911
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 56, !dbg !2912
    #dbg_value(ptr addrspace(271) %66, !2831, !DIExpression(), !2836)
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !2913
  tail call void @HudSprite_InitTex(ptr noundef %67, ptr noundef %1, i32 noundef 1, i32 noundef 0) #11, !dbg !2914
  tail call void @HudSprite_Center(ptr noundef %67) #11, !dbg !2915
  tail call void @HudSprite_Show(ptr noundef %67, i32 noundef 0) #11, !dbg !2916
  %68 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2917
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %68, i32 4, !dbg !2918
  %70 = load ptr addrspace(271), ptr addrspace(271) %69, align 4, !dbg !2918
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 84, !dbg !2919
    #dbg_value(ptr addrspace(271) %71, !2831, !DIExpression(), !2836)
  %72 = addrspacecast ptr addrspace(271) %71 to ptr, !dbg !2920
  tail call void @HudSprite_InitTex(ptr noundef %72, ptr noundef %1, i32 noundef 7, i32 noundef 0) #11, !dbg !2921
  tail call void @HudSprite_Center(ptr noundef %72) #11, !dbg !2922
  tail call void @HudSprite_Show(ptr noundef %72, i32 noundef 0) #11, !dbg !2923
  %73 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2924
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 4, !dbg !2925
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !2925
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 168, !dbg !2926
    #dbg_value(ptr addrspace(271) %76, !2831, !DIExpression(), !2836)
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !2927
  tail call void @HudSprite_SetColor(ptr noundef %77, i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef 128) #11, !dbg !2928
  tail call void @HudSprite_SetRect(ptr noundef %77, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #11, !dbg !2929
  tail call void @HudSprite_Show(ptr noundef %77, i32 noundef 0) #11, !dbg !2930
  %78 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2931
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 4, !dbg !2932
  %80 = load ptr addrspace(271), ptr addrspace(271) %79, align 4, !dbg !2932
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 196, !dbg !2933
    #dbg_value(ptr addrspace(271) %81, !2831, !DIExpression(), !2836)
  %82 = addrspacecast ptr addrspace(271) %81 to ptr, !dbg !2934
  tail call void @HudSprite_SetColor(ptr noundef %82, i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef 128) #11, !dbg !2935
  tail call void @HudSprite_SetRect(ptr noundef %82, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #11, !dbg !2936
  tail call void @HudSprite_Show(ptr noundef %82, i32 noundef 0) #11, !dbg !2937
  %83 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2938
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 4, !dbg !2939
  %85 = load ptr addrspace(271), ptr addrspace(271) %84, align 4, !dbg !2939
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 224, !dbg !2940
    #dbg_value(ptr addrspace(271) %86, !2831, !DIExpression(), !2836)
  %87 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !2941
  tail call void @HudSprite_SetColor(ptr noundef %87, i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef 128) #11, !dbg !2942
  tail call void @HudSprite_SetRect(ptr noundef %87, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #11, !dbg !2943
  tail call void @HudSprite_Show(ptr noundef %87, i32 noundef 0) #11, !dbg !2944
  %88 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2945
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 4, !dbg !2946
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !2946
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 252, !dbg !2947
    #dbg_value(ptr addrspace(271) %91, !2831, !DIExpression(), !2836)
  %92 = addrspacecast ptr addrspace(271) %91 to ptr, !dbg !2948
  tail call void @HudSprite_SetColor(ptr noundef %92, i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef 128) #11, !dbg !2949
  tail call void @HudSprite_SetRect(ptr noundef %92, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #11, !dbg !2950
  tail call void @HudSprite_Show(ptr noundef %92, i32 noundef 0) #11, !dbg !2951
  %93 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2952
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 4, !dbg !2953
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !2953
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 280, !dbg !2954
    #dbg_value(ptr addrspace(271) %96, !2831, !DIExpression(), !2836)
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !2955
  tail call void @HudSprite_SetColor(ptr noundef %97, i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef 128) #11, !dbg !2956
  tail call void @HudSprite_SetRect(ptr noundef %97, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #11, !dbg !2957
  tail call void @HudSprite_Show(ptr noundef %97, i32 noundef 0) #11, !dbg !2958
  %98 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2959
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 4, !dbg !2960
  %100 = load ptr addrspace(271), ptr addrspace(271) %99, align 4, !dbg !2960
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 308, !dbg !2961
    #dbg_value(ptr addrspace(271) %101, !2831, !DIExpression(), !2836)
  %102 = addrspacecast ptr addrspace(271) %101 to ptr, !dbg !2962
  tail call void @HudSprite_SetColor(ptr noundef %102, i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef 128) #11, !dbg !2963
  tail call void @HudSprite_SetRect(ptr noundef %102, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #11, !dbg !2964
  tail call void @HudSprite_Show(ptr noundef %102, i32 noundef 0) #11, !dbg !2965
  %103 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2966
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 4, !dbg !2967
  %105 = load ptr addrspace(271), ptr addrspace(271) %104, align 4, !dbg !2967
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %105, i32 336, !dbg !2968
    #dbg_value(ptr addrspace(271) %106, !2831, !DIExpression(), !2836)
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !2969
  tail call void @HudSprite_SetColor(ptr noundef %107, i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef 128) #11, !dbg !2970
  tail call void @HudSprite_SetRect(ptr noundef %107, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #11, !dbg !2971
  tail call void @HudSprite_Show(ptr noundef %107, i32 noundef 0) #11, !dbg !2972
  %108 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2973
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 4, !dbg !2974
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 4, !dbg !2974
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 364, !dbg !2975
    #dbg_value(ptr addrspace(271) %111, !2831, !DIExpression(), !2836)
  %112 = addrspacecast ptr addrspace(271) %111 to ptr, !dbg !2976
  tail call void @HudSprite_SetColor(ptr noundef %112, i32 noundef 255, i32 noundef 255, i32 noundef 255, i32 noundef 128) #11, !dbg !2977
  tail call void @HudSprite_SetRect(ptr noundef %112, i32 noundef 0, i32 noundef 32, i32 noundef 0, i32 noundef 32) #11, !dbg !2978
  tail call void @HudSprite_Show(ptr noundef %112, i32 noundef 0) #11, !dbg !2979
  %113 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2980
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 8, !dbg !2981
  %115 = load ptr addrspace(271), ptr addrspace(271) %114, align 4, !dbg !2981
    #dbg_value(ptr addrspace(271) %115, !2832, !DIExpression(DW_OP_plus_uconst, 1344, DW_OP_stack_value), !2836)
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 1360, !dbg !2982
  store i32 64, ptr addrspace(271) %116, align 4, !dbg !2983
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 1364, !dbg !2984
  store i32 384, ptr addrspace(271) %117, align 4, !dbg !2985
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 1376, !dbg !2986
  store i32 4, ptr addrspace(271) %118, align 4, !dbg !2987
  %119 = tail call ptr @Heap_Alloc(i32 noundef 16, i32 noundef 32, i32 noundef 0, i32 noundef 2) #11, !dbg !2988
  %120 = addrspacecast ptr %119 to ptr addrspace(271), !dbg !2989
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 1380, !dbg !2990
  store ptr addrspace(271) %120, ptr addrspace(271) %121, align 4, !dbg !2991
  %122 = load i32, ptr addrspace(271) %118, align 4, !dbg !2992
  %123 = shl i32 %122, 2, !dbg !2993
  %124 = tail call ptr @memset(ptr noundef %119, i32 noundef 0, i32 noundef %123) #11, !dbg !2994
  %125 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2995
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 4, !dbg !2996
  %127 = load ptr addrspace(271), ptr addrspace(271) %126, align 4, !dbg !2996
  %128 = load ptr addrspace(271), ptr addrspace(271) %121, align 4, !dbg !2997
  store ptr addrspace(271) %127, ptr addrspace(271) %128, align 4, !dbg !2998
  %129 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !2999
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %129, i32 4, !dbg !3000
  %131 = load ptr addrspace(271), ptr addrspace(271) %130, align 4, !dbg !3000
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 28, !dbg !3001
  %133 = load ptr addrspace(271), ptr addrspace(271) %121, align 4, !dbg !3002
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 4, !dbg !3003
  store ptr addrspace(271) %132, ptr addrspace(271) %134, align 4, !dbg !3004
  %135 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3005
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %135, i32 4, !dbg !3006
  %137 = load ptr addrspace(271), ptr addrspace(271) %136, align 4, !dbg !3006
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %137, i32 56, !dbg !3007
  %139 = load ptr addrspace(271), ptr addrspace(271) %121, align 4, !dbg !3008
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 8, !dbg !3009
  store ptr addrspace(271) %138, ptr addrspace(271) %140, align 4, !dbg !3010
  %141 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3011
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 4, !dbg !3012
  %143 = load ptr addrspace(271), ptr addrspace(271) %142, align 4, !dbg !3012
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 84, !dbg !3013
  %145 = load ptr addrspace(271), ptr addrspace(271) %121, align 4, !dbg !3014
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 12, !dbg !3015
  store ptr addrspace(271) %144, ptr addrspace(271) %146, align 4, !dbg !3016
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 1392, !dbg !3017
  store ptr addrspace(271) addrspacecast (ptr @HudPrompt_UpdateButton to ptr addrspace(271)), ptr addrspace(271) %147, align 4, !dbg !3018
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 1396, !dbg !3019
  store ptr addrspace(271) addrspacecast (ptr @HudPrompt_DrawButton to ptr addrspace(271)), ptr addrspace(271) %148, align 4, !dbg !3020
  %149 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3021
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 8, !dbg !3022
  %151 = load ptr addrspace(271), ptr addrspace(271) %150, align 4, !dbg !3022
    #dbg_value(ptr addrspace(271) %151, !2832, !DIExpression(DW_OP_plus_uconst, 1400, DW_OP_stack_value), !2836)
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 1416, !dbg !3023
  store i32 256, ptr addrspace(271) %152, align 4, !dbg !3024
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 1420, !dbg !3025
  store i32 384, ptr addrspace(271) %153, align 4, !dbg !3026
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 1432, !dbg !3027
  store i32 2, ptr addrspace(271) %154, align 4, !dbg !3028
  %155 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #11, !dbg !3029
  %156 = addrspacecast ptr %155 to ptr addrspace(271), !dbg !3030
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 1436, !dbg !3031
  store ptr addrspace(271) %156, ptr addrspace(271) %157, align 4, !dbg !3032
  %158 = load i32, ptr addrspace(271) %154, align 4, !dbg !3033
  %159 = shl i32 %158, 2, !dbg !3034
  %160 = tail call ptr @memset(ptr noundef %155, i32 noundef 0, i32 noundef %159) #11, !dbg !3035
  %161 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3036
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 4, !dbg !3037
  %163 = load ptr addrspace(271), ptr addrspace(271) %162, align 4, !dbg !3037
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 112, !dbg !3038
  %165 = load ptr addrspace(271), ptr addrspace(271) %157, align 4, !dbg !3039
  store ptr addrspace(271) %164, ptr addrspace(271) %165, align 4, !dbg !3040
  %166 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3041
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 4, !dbg !3042
  %168 = load ptr addrspace(271), ptr addrspace(271) %167, align 4, !dbg !3042
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 140, !dbg !3043
  %170 = load ptr addrspace(271), ptr addrspace(271) %157, align 4, !dbg !3044
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 4, !dbg !3045
  store ptr addrspace(271) %169, ptr addrspace(271) %171, align 4, !dbg !3046
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 1448, !dbg !3047
  store ptr addrspace(271) addrspacecast (ptr @HudPrompt_UpdateCue to ptr addrspace(271)), ptr addrspace(271) %172, align 4, !dbg !3048
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 1452, !dbg !3049
  store ptr addrspace(271) addrspacecast (ptr @HudPrompt_DrawCue to ptr addrspace(271)), ptr addrspace(271) %173, align 4, !dbg !3050
  %174 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3051
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 8, !dbg !3052
  %176 = load ptr addrspace(271), ptr addrspace(271) %175, align 4, !dbg !3052
    #dbg_value(ptr addrspace(271) %176, !2832, !DIExpression(DW_OP_plus_uconst, 1456, DW_OP_stack_value), !2836)
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 1472, !dbg !3053
  store i32 60, ptr addrspace(271) %177, align 4, !dbg !3054
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 1476, !dbg !3055
  store i32 400, ptr addrspace(271) %178, align 4, !dbg !3056
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 1488, !dbg !3057
  store i32 8, ptr addrspace(271) %179, align 4, !dbg !3058
  %180 = tail call ptr @Heap_Alloc(i32 noundef 32, i32 noundef 32, i32 noundef 0, i32 noundef 2) #11, !dbg !3059
  %181 = addrspacecast ptr %180 to ptr addrspace(271), !dbg !3060
  %182 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 1492, !dbg !3061
  store ptr addrspace(271) %181, ptr addrspace(271) %182, align 4, !dbg !3062
  %183 = load i32, ptr addrspace(271) %179, align 4, !dbg !3063
  %184 = shl i32 %183, 2, !dbg !3064
  %185 = tail call ptr @memset(ptr noundef %180, i32 noundef 0, i32 noundef %184) #11, !dbg !3065
  %186 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3066
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 4, !dbg !3067
  %188 = load ptr addrspace(271), ptr addrspace(271) %187, align 4, !dbg !3067
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 168, !dbg !3068
  %190 = load ptr addrspace(271), ptr addrspace(271) %182, align 4, !dbg !3069
  store ptr addrspace(271) %189, ptr addrspace(271) %190, align 4, !dbg !3070
  %191 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3071
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %191, i32 4, !dbg !3072
  %193 = load ptr addrspace(271), ptr addrspace(271) %192, align 4, !dbg !3072
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 196, !dbg !3073
  %195 = load ptr addrspace(271), ptr addrspace(271) %182, align 4, !dbg !3074
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 4, !dbg !3075
  store ptr addrspace(271) %194, ptr addrspace(271) %196, align 4, !dbg !3076
  %197 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3077
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 4, !dbg !3078
  %199 = load ptr addrspace(271), ptr addrspace(271) %198, align 4, !dbg !3078
  %200 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 224, !dbg !3079
  %201 = load ptr addrspace(271), ptr addrspace(271) %182, align 4, !dbg !3080
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 8, !dbg !3081
  store ptr addrspace(271) %200, ptr addrspace(271) %202, align 4, !dbg !3082
  %203 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3083
  %204 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 4, !dbg !3084
  %205 = load ptr addrspace(271), ptr addrspace(271) %204, align 4, !dbg !3084
  %206 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 252, !dbg !3085
  %207 = load ptr addrspace(271), ptr addrspace(271) %182, align 4, !dbg !3086
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 12, !dbg !3087
  store ptr addrspace(271) %206, ptr addrspace(271) %208, align 4, !dbg !3088
  %209 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3089
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 4, !dbg !3090
  %211 = load ptr addrspace(271), ptr addrspace(271) %210, align 4, !dbg !3090
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 280, !dbg !3091
  %213 = load ptr addrspace(271), ptr addrspace(271) %182, align 4, !dbg !3092
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 16, !dbg !3093
  store ptr addrspace(271) %212, ptr addrspace(271) %214, align 4, !dbg !3094
  %215 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3095
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %215, i32 4, !dbg !3096
  %217 = load ptr addrspace(271), ptr addrspace(271) %216, align 4, !dbg !3096
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %217, i32 308, !dbg !3097
  %219 = load ptr addrspace(271), ptr addrspace(271) %182, align 4, !dbg !3098
  %220 = getelementptr inbounds nuw i8, ptr addrspace(271) %219, i32 20, !dbg !3099
  store ptr addrspace(271) %218, ptr addrspace(271) %220, align 4, !dbg !3100
  %221 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3101
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %221, i32 4, !dbg !3102
  %223 = load ptr addrspace(271), ptr addrspace(271) %222, align 4, !dbg !3102
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 336, !dbg !3103
  %225 = load ptr addrspace(271), ptr addrspace(271) %182, align 4, !dbg !3104
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %225, i32 24, !dbg !3105
  store ptr addrspace(271) %224, ptr addrspace(271) %226, align 4, !dbg !3106
  %227 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3107
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 4, !dbg !3108
  %229 = load ptr addrspace(271), ptr addrspace(271) %228, align 4, !dbg !3108
  %230 = getelementptr inbounds nuw i8, ptr addrspace(271) %229, i32 364, !dbg !3109
  %231 = load ptr addrspace(271), ptr addrspace(271) %182, align 4, !dbg !3110
  %232 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 28, !dbg !3111
  store ptr addrspace(271) %230, ptr addrspace(271) %232, align 4, !dbg !3112
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 1504, !dbg !3113
  store ptr addrspace(271) addrspacecast (ptr @HudPrompt_UpdateCommand to ptr addrspace(271)), ptr addrspace(271) %233, align 4, !dbg !3114
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 1508, !dbg !3115
  store ptr addrspace(271) addrspacecast (ptr @HudPrompt_DrawCommand to ptr addrspace(271)), ptr addrspace(271) %234, align 4, !dbg !3116
  %235 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3117
  %236 = getelementptr inbounds nuw i8, ptr addrspace(271) %235, i32 8, !dbg !3118
  %237 = load ptr addrspace(271), ptr addrspace(271) %236, align 4, !dbg !3118
    #dbg_value(ptr addrspace(271) %237, !2832, !DIExpression(DW_OP_plus_uconst, 1288, DW_OP_stack_value), !2836)
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 1304, !dbg !3119
  store i32 0, ptr addrspace(271) %238, align 4, !dbg !3120
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 1308, !dbg !3121
  store i32 0, ptr addrspace(271) %239, align 4, !dbg !3122
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 1328, !dbg !3123
  store i32 3, ptr addrspace(271) %240, align 4, !dbg !3124
  %241 = tail call ptr @Heap_Alloc(i32 noundef 12, i32 noundef 32, i32 noundef 0, i32 noundef 2) #11, !dbg !3125
  %242 = addrspacecast ptr %241 to ptr addrspace(271), !dbg !3126
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 1332, !dbg !3127
  store ptr addrspace(271) %242, ptr addrspace(271) %243, align 4, !dbg !3128
  %244 = load i32, ptr addrspace(271) %240, align 4, !dbg !3129
  %245 = shl i32 %244, 2, !dbg !3130
  %246 = tail call ptr @memset(ptr noundef %241, i32 noundef 0, i32 noundef %245) #11, !dbg !3131
  %247 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3132
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 8, !dbg !3133
  %249 = load ptr addrspace(271), ptr addrspace(271) %248, align 4, !dbg !3133
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 1344, !dbg !3134
  %251 = load ptr addrspace(271), ptr addrspace(271) %243, align 4, !dbg !3135
  store ptr addrspace(271) %250, ptr addrspace(271) %251, align 4, !dbg !3136
  %252 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3137
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 8, !dbg !3138
  %254 = load ptr addrspace(271), ptr addrspace(271) %253, align 4, !dbg !3138
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %254, i32 1400, !dbg !3139
  %256 = load ptr addrspace(271), ptr addrspace(271) %243, align 4, !dbg !3140
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %256, i32 4, !dbg !3141
  store ptr addrspace(271) %255, ptr addrspace(271) %257, align 4, !dbg !3142
  %258 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3143
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 8, !dbg !3144
  %260 = load ptr addrspace(271), ptr addrspace(271) %259, align 4, !dbg !3144
  %261 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 1456, !dbg !3145
  %262 = load ptr addrspace(271), ptr addrspace(271) %243, align 4, !dbg !3146
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %262, i32 8, !dbg !3147
  store ptr addrspace(271) %261, ptr addrspace(271) %263, align 4, !dbg !3148
  %264 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 1340, !dbg !3149
  store ptr addrspace(271) null, ptr addrspace(271) %264, align 4, !dbg !3150
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 1336, !dbg !3151
  store ptr addrspace(271) addrspacecast (ptr @HudPrompt_UpdateRoot to ptr addrspace(271)), ptr addrspace(271) %265, align 4, !dbg !3152
  %266 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3153
  %267 = getelementptr inbounds nuw i8, ptr addrspace(271) %266, i32 8, !dbg !3154
  %268 = load ptr addrspace(271), ptr addrspace(271) %267, align 4, !dbg !3154
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %268, i32 1288, !dbg !3155
  store ptr addrspace(271) %269, ptr %0, align 4, !dbg !3156
  ret void, !dbg !3157
}

; Function Attrs: noimplicitfloat
declare !dbg !3158 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3162 dso_local ptr @FontIcon_GetRes() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3165 dso_local ptr @FontIcon_GetDefs() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_Term() local_unnamed_addr #1 !dbg !3168 {
  %1 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3171
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !3173
  %3 = load ptr addrspace(271), ptr addrspace(271) %2, align 4, !dbg !3173
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !3174
  br i1 %4, label %8, label %5, !dbg !3175

5:                                                ; preds = %0
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !3176
  tail call void @Heap_Free(ptr noundef %6) #11, !dbg !3178
  %7 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3179
  br label %8, !dbg !3183

8:                                                ; preds = %5, %0
  %9 = phi ptr addrspace(271) [ %1, %0 ], [ %7, %5 ]
  br label %10, !dbg !3184

10:                                               ; preds = %8, %34
  %11 = phi ptr addrspace(271) [ %35, %34 ], [ %9, %8 ]
  %12 = phi i32 [ %36, %34 ], [ 0, %8 ]
    #dbg_value(i32 %12, !3170, !DIExpression(), !3185)
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 8, !dbg !3186
  %14 = load ptr addrspace(271), ptr addrspace(271) %13, align 4, !dbg !3186
  %15 = getelementptr inbounds nuw %struct.HudENode, ptr addrspace(271) %14, i32 %12, !dbg !3179
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 36, !dbg !3187
  %17 = load ptr addrspace(271), ptr addrspace(271) %16, align 4, !dbg !3187
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !3188
  br i1 %18, label %24, label %19, !dbg !3189

19:                                               ; preds = %10
  %20 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3190
  tail call void @Heap_Free(ptr noundef %20) #11, !dbg !3192
  %21 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3193
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 8
  %23 = load ptr addrspace(271), ptr addrspace(271) %22, align 4, !dbg !3195
  br label %24, !dbg !3196

24:                                               ; preds = %19, %10
  %25 = phi ptr addrspace(271) [ %23, %19 ], [ %14, %10 ], !dbg !3195
  %26 = phi ptr addrspace(271) [ %21, %19 ], [ %11, %10 ], !dbg !3193
  %27 = getelementptr inbounds nuw %struct.HudENode, ptr addrspace(271) %25, i32 %12, !dbg !3193
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 44, !dbg !3197
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !3197
  %30 = icmp eq ptr addrspace(271) %29, null, !dbg !3198
  br i1 %30, label %34, label %31, !dbg !3199

31:                                               ; preds = %24
  %32 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !3200
  tail call void @Heap_Free(ptr noundef %32) #11, !dbg !3202
  %33 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3179
  br label %34, !dbg !3203

34:                                               ; preds = %24, %31
  %35 = phi ptr addrspace(271) [ %26, %24 ], [ %33, %31 ]
  %36 = add nuw nsw i32 %12, 1, !dbg !3204
    #dbg_value(i32 %36, !3170, !DIExpression(), !3185)
  %37 = icmp eq i32 %36, 27, !dbg !3205
  br i1 %37, label %38, label %10, !dbg !3206, !llvm.loop !3207

38:                                               ; preds = %34
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 8, !dbg !3209
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !3209
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !3211
  br i1 %41, label %45, label %42, !dbg !3212

42:                                               ; preds = %38
  %43 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !3213
  tail call void @Heap_Free(ptr noundef %43) #11, !dbg !3215
  %44 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3216
  br label %45, !dbg !3218

45:                                               ; preds = %42, %38
  %46 = phi ptr addrspace(271) [ %44, %42 ], [ %35, %38 ], !dbg !3216
  %47 = icmp eq ptr addrspace(271) %46, null, !dbg !3219
  br i1 %47, label %50, label %48, !dbg !3220

48:                                               ; preds = %45
  %49 = addrspacecast ptr addrspace(271) %46 to ptr, !dbg !3221
  tail call void @Heap_Free(ptr noundef %49) #11, !dbg !3223
  br label %50, !dbg !3224

50:                                               ; preds = %48, %45
  ret void, !dbg !3225
}

; Function Attrs: noimplicitfloat
declare !dbg !3226 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @HudPrompt_Reset() local_unnamed_addr #1 !dbg !3229 {
    #dbg_value(i32 0, !3231, !DIExpression(), !3232)
  br label %1, !dbg !3233

1:                                                ; preds = %0, %1
  %2 = phi i1 [ true, %0 ], [ false, %1 ]
  %3 = phi i32 [ 0, %0 ], [ 1, %1 ]
    #dbg_value(i32 %3, !3231, !DIExpression(), !3232)
  %4 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3234
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 24, !dbg !3237
  %6 = getelementptr inbounds nuw i32, ptr addrspace(271) %5, i32 %3, !dbg !3234
  store i32 -1, ptr addrspace(271) %6, align 4, !dbg !3238
  %7 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3239
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !3240
  %9 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %8, i32 %3, !dbg !3239
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !3241
  tail call void @Ramp_Stop(ptr noundef %10) #11, !dbg !3242
  %11 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3243
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 80, !dbg !3244
  %13 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %12, i32 %3, !dbg !3243
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !3245
  tail call void @Ramp_Stop(ptr noundef %14) #11, !dbg !3246
  %15 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3247
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 240, !dbg !3248
  %17 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %16, i32 %3, !dbg !3247
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !3249
  tail call void @Ramp_Stop(ptr noundef %18) #11, !dbg !3250
  %19 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3251
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 512, !dbg !3252
  %21 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %20, i32 %3, !dbg !3251
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !3253
  tail call void @Ramp_Stop(ptr noundef %22) #11, !dbg !3254
  %23 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3255
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 560, !dbg !3256
  %25 = getelementptr inbounds nuw %struct.Ramp, ptr addrspace(271) %24, i32 %3, !dbg !3255
  %26 = addrspacecast ptr addrspace(271) %25 to ptr, !dbg !3257
  tail call void @Ramp_Stop(ptr noundef %26) #11, !dbg !3258
  %27 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3259
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 128, !dbg !3260
  %29 = getelementptr inbounds nuw i32, ptr addrspace(271) %28, i32 %3, !dbg !3259
  store i32 0, ptr addrspace(271) %29, align 4, !dbg !3261
  %30 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3262
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 184, !dbg !3263
  %32 = getelementptr inbounds nuw i32, ptr addrspace(271) %31, i32 %3, !dbg !3262
  store i32 0, ptr addrspace(271) %32, align 4, !dbg !3264
  %33 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3265
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %33, i32 192, !dbg !3266
  %35 = getelementptr inbounds nuw i32, ptr addrspace(271) %34, i32 %3, !dbg !3265
  store i32 0, ptr addrspace(271) %35, align 4, !dbg !3267
  %36 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3268
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 232, !dbg !3269
  %38 = getelementptr inbounds nuw i32, ptr addrspace(271) %37, i32 %3, !dbg !3268
  store i32 -1, ptr addrspace(271) %38, align 4, !dbg !3270
  %39 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3271
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 288, !dbg !3272
  %41 = getelementptr inbounds nuw i32, ptr addrspace(271) %40, i32 %3, !dbg !3271
  store i32 0, ptr addrspace(271) %41, align 4, !dbg !3273
  %42 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3274
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 224, !dbg !3275
  %44 = getelementptr inbounds nuw i32, ptr addrspace(271) %43, i32 %3, !dbg !3274
  store i32 0, ptr addrspace(271) %44, align 4, !dbg !3276
  %45 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3277
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 504, !dbg !3278
  %47 = getelementptr inbounds nuw i32, ptr addrspace(271) %46, i32 %3, !dbg !3277
  store i32 -1, ptr addrspace(271) %47, align 4, !dbg !3279
  %48 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3280
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 488, !dbg !3281
  %50 = getelementptr inbounds nuw %struct.HudPromptPos, ptr addrspace(271) %49, i32 %3, !dbg !3280
  store i32 -1, ptr addrspace(271) %50, align 4, !dbg !3282
  %51 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3283
  %52 = getelementptr inbounds nuw %struct.HudPromptPos, ptr addrspace(271) %51, i32 %3, !dbg !3283
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 492, !dbg !3284
  store i32 -1, ptr addrspace(271) %53, align 4, !dbg !3285
  %54 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3286
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 656, !dbg !3287
  store i32 -1, ptr addrspace(271) %55, align 4, !dbg !3288
  %56 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3289
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 684, !dbg !3290
  %58 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !3291
  tail call void @Ramp_Stop(ptr noundef %58) #11, !dbg !3292
  %59 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3293
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 660, !dbg !3294
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !3295
  tail call void @Ramp_Stop(ptr noundef %61) #11, !dbg !3296
  %62 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3297
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 136, !dbg !3298
  %64 = getelementptr inbounds nuw %struct.HudPromptIcon, ptr addrspace(271) %63, i32 %3, !dbg !3297
  %65 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !3299
  %66 = tail call ptr @memset(ptr noundef %65, i32 noundef 0, i32 noundef 24) #11, !dbg !3300
  %67 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3301
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 296, !dbg !3302
  %69 = getelementptr inbounds nuw [4 x %struct.HudPromptIcon], ptr addrspace(271) %68, i32 %3, !dbg !3301
  %70 = addrspacecast ptr addrspace(271) %69 to ptr, !dbg !3301
  %71 = tail call ptr @memset(ptr noundef %70, i32 noundef 0, i32 noundef 96) #11, !dbg !3303
    #dbg_value(i32 %3, !3231, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !3232)
  br i1 %2, label %1, label %72, !dbg !3304, !llvm.loop !3305

72:                                               ; preds = %1
  %73 = load ptr addrspace(271), ptr @gHudPrompt, align 4, !dbg !3308
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 200, !dbg !3309
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !3310
  tail call void @Ramp_Stop(ptr noundef %75) #11, !dbg !3311
  ret void, !dbg !3312
}

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #9

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #10

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nofree noimplicitfloat norecurse nosync nounwind memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #11 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #12 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #13 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!188, !189, !190, !191, !192, !193, !194}
!llvm.ident = !{!195}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gHudPrompt", scope: !2, file: !15, line: 31, type: !26, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !12, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/port/build/gen/src/src/battle/hud_e_b.c", directory: "/tmp/bt3")
!4 = !{!5, !8, !10}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !9)
!9 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !11)
!11 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!12 = !{!0, !13, !19}
!13 = !DIGlobalVariableExpression(var: !14, expr: !DIExpression())
!14 = distinct !DIGlobalVariable(name: "sHudPromptActionHint", scope: !2, file: !15, line: 54, type: !16, isLocal: true, isDefinition: true)
!15 = !DIFile(filename: "port/build/gen/src/src/battle/hud_e_b.c", directory: "/tmp/bt3")
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 64, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 2)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(name: "sHudPromptName", scope: !2, file: !15, line: 79, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 5120, elements: !24)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !6, line: 16, baseType: !23)
!23 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!24 = !{!18, !25}
!25 = !DISubrange(count: 160)
!26 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudPrompt", file: !28, line: 152, baseType: !29)
!28 = !DIFile(filename: "include/battle/hud_e.h", directory: "/tmp/bt3")
!29 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudPrompt", file: !28, line: 116, size: 5760, elements: !30)
!30 = !{!31, !55, !74, !109, !110, !126, !127, !128, !140, !141, !158, !159, !164, !165, !172, !179, !180, !181, !182, !183, !184, !185, !186, !187}
!31 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !29, file: !28, line: 117, baseType: !32, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudERes", file: !28, line: 64, baseType: !34)
!34 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudERes", file: !28, line: 60, size: 160, elements: !35)
!35 = !{!36, !37, !41}
!36 = !DIDerivedType(tag: DW_TAG_member, name: "texCount", scope: !34, file: !28, line: 61, baseType: !5, size: 32)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !34, file: !28, line: 62, baseType: !38, size: 96, offset: 32)
!38 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 96, elements: !39)
!39 = !{!40}
!40 = !DISubrange(count: 3)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !34, file: !28, line: 63, baseType: !42, size: 32, offset: 128)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudETex", file: !28, line: 57, baseType: !44)
!44 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudETex", file: !28, line: 53, size: 512, elements: !45)
!45 = !{!46, !50, !51}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !44, file: !28, line: 54, baseType: !47, size: 320)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 320, elements: !48)
!48 = !{!49}
!49 = !DISubrange(count: 40)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "mark", scope: !44, file: !28, line: 55, baseType: !5, size: 32, offset: 320)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !44, file: !28, line: 56, baseType: !52, size: 160, offset: 352)
!52 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 160, elements: !53)
!53 = !{!54}
!54 = !DISubrange(count: 20)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "spr", scope: !29, file: !28, line: 118, baseType: !56, size: 32, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudESprite", file: !28, line: 26, baseType: !58)
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudESprite", file: !28, line: 19, size: 224, elements: !59)
!59 = !{!60, !61, !64, !65, !69, !70, !71, !72, !73}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !58, file: !28, line: 20, baseType: !10, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !58, file: !28, line: 21, baseType: !62, size: 16, offset: 32)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !6, line: 15, baseType: !63)
!63 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "texSub", scope: !58, file: !28, line: 22, baseType: !62, size: 16, offset: 48)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !58, file: !28, line: 23, baseType: !66, size: 64, offset: 64)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !62, size: 64, elements: !67)
!67 = !{!68}
!68 = !DISubrange(count: 4)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !58, file: !28, line: 24, baseType: !66, size: 64, offset: 128)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "r", scope: !58, file: !28, line: 25, baseType: !8, size: 8, offset: 192)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "g", scope: !58, file: !28, line: 25, baseType: !8, size: 8, offset: 200)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "b", scope: !58, file: !28, line: 25, baseType: !8, size: 8, offset: 208)
!73 = !DIDerivedType(tag: DW_TAG_member, name: "a", scope: !58, file: !28, line: 25, baseType: !8, size: 8, offset: 216)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "node", scope: !29, file: !28, line: 119, baseType: !75, size: 32, offset: 64)
!75 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudENode", file: !28, line: 50, baseType: !77)
!77 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudENode", file: !28, line: 29, size: 448, elements: !78)
!78 = !{!79, !88, !91, !92, !93, !94, !95, !96, !97, !98, !100, !101, !104, !108}
!79 = !DIDerivedType(tag: DW_TAG_member, scope: !77, file: !28, line: 30, baseType: !80, size: 32)
!80 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !77, file: !28, line: 30, size: 32, elements: !81)
!81 = !{!82, !83}
!82 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !80, file: !28, line: 31, baseType: !10, size: 32)
!83 = !DIDerivedType(tag: DW_TAG_member, scope: !80, file: !28, line: 32, baseType: !84, size: 32)
!84 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !80, file: !28, line: 32, size: 32, elements: !85)
!85 = !{!86, !87}
!86 = !DIDerivedType(tag: DW_TAG_member, name: "hidden", scope: !84, file: !28, line: 33, baseType: !10, size: 1, flags: DIFlagBitField, extraData: i64 0)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "mirror", scope: !84, file: !28, line: 34, baseType: !10, size: 1, offset: 1, flags: DIFlagBitField, extraData: i64 0)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !77, file: !28, line: 37, baseType: !89, size: 32, offset: 32)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !90)
!90 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!91 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !77, file: !28, line: 38, baseType: !89, size: 32, offset: 64)
!92 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !77, file: !28, line: 39, baseType: !89, size: 32, offset: 96)
!93 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !77, file: !28, line: 40, baseType: !5, size: 32, offset: 128)
!94 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !77, file: !28, line: 41, baseType: !5, size: 32, offset: 160)
!95 = !DIDerivedType(tag: DW_TAG_member, name: "ofsX", scope: !77, file: !28, line: 42, baseType: !5, size: 32, offset: 192)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "ofsY", scope: !77, file: !28, line: 43, baseType: !5, size: 32, offset: 224)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "sprCount", scope: !77, file: !28, line: 44, baseType: !10, size: 32, offset: 256)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "sprList", scope: !77, file: !28, line: 45, baseType: !99, size: 32, offset: 288)
!99 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !56, size: 32)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "childCount", scope: !77, file: !28, line: 46, baseType: !10, size: 32, offset: 320)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "childList", scope: !77, file: !28, line: 47, baseType: !102, size: 32, offset: 352)
!102 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !103, size: 32)
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 32)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "update", scope: !77, file: !28, line: 48, baseType: !105, size: 32, offset: 384)
!105 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 32)
!106 = !DISubroutineType(types: !107)
!107 = !{null, null}
!108 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !77, file: !28, line: 49, baseType: !105, size: 32, offset: 416)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "iconRes", scope: !29, file: !28, line: 120, baseType: !32, size: 32, offset: 96)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "iconDefs", scope: !29, file: !28, line: 121, baseType: !111, size: 32, offset: 128)
!111 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 32)
!112 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudPromptIconDef", file: !28, line: 97, baseType: !113)
!113 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudPromptIconDef", file: !28, line: 89, size: 96, elements: !114)
!114 = !{!115, !116, !117, !118, !119, !120}
!115 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !113, file: !28, line: 90, baseType: !8, size: 8)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "cell", scope: !113, file: !28, line: 92, baseType: !8, size: 8, offset: 8)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "width", scope: !113, file: !28, line: 93, baseType: !8, size: 8, offset: 16)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !113, file: !28, line: 94, baseType: !8, size: 8, offset: 24)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !113, file: !28, line: 95, baseType: !22, size: 16, offset: 32)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !113, file: !28, line: 96, baseType: !121, size: 48, offset: 48)
!121 = !DICompositeType(tag: DW_TAG_array_type, baseType: !122, size: 48, elements: !124)
!122 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !6, line: 13, baseType: !123)
!123 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!124 = !{!125}
!125 = !DISubrange(count: 6)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !29, file: !28, line: 122, baseType: !5, size: 32, offset: 160)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "btnState", scope: !29, file: !28, line: 123, baseType: !16, size: 64, offset: 192)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "btnPulse", scope: !29, file: !28, line: 124, baseType: !129, size: 384, offset: 256)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !130, size: 384, elements: !17)
!130 = !DIDerivedType(tag: DW_TAG_typedef, name: "Ramp", file: !131, line: 37, baseType: !132)
!131 = !DIFile(filename: "include/sys/ramp.h", directory: "/tmp/bt3")
!132 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Ramp", file: !131, line: 30, size: 192, elements: !133)
!133 = !{!134, !135, !136, !137, !138, !139}
!134 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !132, file: !131, line: 31, baseType: !5, size: 32)
!135 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !132, file: !131, line: 32, baseType: !5, size: 32, offset: 32)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !132, file: !131, line: 33, baseType: !89, size: 32, offset: 64)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !132, file: !131, line: 34, baseType: !89, size: 32, offset: 96)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !132, file: !131, line: 35, baseType: !89, size: 32, offset: 128)
!139 = !DIDerivedType(tag: DW_TAG_member, name: "target", scope: !132, file: !131, line: 36, baseType: !89, size: 32, offset: 160)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "btnRamp", scope: !29, file: !28, line: 125, baseType: !129, size: 384, offset: 640)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "btn", scope: !29, file: !28, line: 131, baseType: !142, size: 576, offset: 1024)
!142 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !29, file: !28, line: 126, size: 576, elements: !143)
!143 = !{!144, !145, !156, !157}
!144 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !142, file: !28, line: 127, baseType: !16, size: 64)
!145 = !DIDerivedType(tag: DW_TAG_member, name: "icon", scope: !142, file: !28, line: 128, baseType: !146, size: 384, offset: 64)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !147, size: 384, elements: !17)
!147 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudPromptIcon", file: !28, line: 108, baseType: !148)
!148 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudPromptIcon", file: !28, line: 100, size: 192, elements: !149)
!149 = !{!150, !151, !152, !153, !154, !155}
!150 = !DIDerivedType(tag: DW_TAG_member, name: "icon", scope: !148, file: !28, line: 101, baseType: !5, size: 32)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !148, file: !28, line: 103, baseType: !5, size: 32, offset: 32)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !148, file: !28, line: 104, baseType: !5, size: 32, offset: 64)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !148, file: !28, line: 105, baseType: !5, size: 32, offset: 96)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "last", scope: !148, file: !28, line: 106, baseType: !5, size: 32, offset: 128)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "restart", scope: !148, file: !28, line: 107, baseType: !5, size: 32, offset: 160)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "flip", scope: !142, file: !28, line: 129, baseType: !16, size: 64, offset: 448)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !142, file: !28, line: 130, baseType: !16, size: 64, offset: 512)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "slide", scope: !29, file: !28, line: 132, baseType: !130, size: 192, offset: 1600)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "cmd", scope: !29, file: !28, line: 136, baseType: !160, size: 128, offset: 1792)
!160 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !29, file: !28, line: 133, size: 128, elements: !161)
!161 = !{!162, !163}
!162 = !DIDerivedType(tag: DW_TAG_member, name: "on", scope: !160, file: !28, line: 134, baseType: !16, size: 64)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !160, file: !28, line: 135, baseType: !16, size: 64, offset: 64)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "cmdRamp", scope: !29, file: !28, line: 137, baseType: !129, size: 384, offset: 1920)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !29, file: !28, line: 141, baseType: !166, size: 1600, offset: 2304)
!166 = distinct !DICompositeType(tag: DW_TAG_structure_type, scope: !29, file: !28, line: 138, size: 1600, elements: !167)
!167 = !{!168, !169}
!168 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !166, file: !28, line: 139, baseType: !16, size: 64)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "icon", scope: !166, file: !28, line: 140, baseType: !170, size: 1536, offset: 64)
!170 = !DICompositeType(tag: DW_TAG_array_type, baseType: !147, size: 1536, elements: !171)
!171 = !{!18, !68}
!172 = !DIDerivedType(tag: DW_TAG_member, name: "namePos", scope: !29, file: !28, line: 142, baseType: !173, size: 128, offset: 3904)
!173 = !DICompositeType(tag: DW_TAG_array_type, baseType: !174, size: 128, elements: !17)
!174 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudPromptPos", file: !28, line: 114, baseType: !175)
!175 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudPromptPos", file: !28, line: 111, size: 64, elements: !176)
!176 = !{!177, !178}
!177 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !175, file: !28, line: 112, baseType: !5, size: 32)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !175, file: !28, line: 113, baseType: !5, size: 32, offset: 32)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "nameIdx", scope: !29, file: !28, line: 143, baseType: !16, size: 64, offset: 4032)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "btnBlink", scope: !29, file: !28, line: 144, baseType: !129, size: 384, offset: 4096)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "cmdBlink", scope: !29, file: !28, line: 145, baseType: !129, size: 384, offset: 4480)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "nameFade", scope: !29, file: !28, line: 146, baseType: !129, size: 384, offset: 4864)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "cueState", scope: !29, file: !28, line: 147, baseType: !5, size: 32, offset: 5248)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "cueRamp", scope: !29, file: !28, line: 148, baseType: !130, size: 192, offset: 5280)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "cuePulse", scope: !29, file: !28, line: 149, baseType: !130, size: 192, offset: 5472)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "cueDim", scope: !29, file: !28, line: 150, baseType: !5, size: 32, offset: 5664)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "btnGroup", scope: !29, file: !28, line: 151, baseType: !16, size: 64, offset: 5696)
!188 = !{i32 7, !"Dwarf Version", i32 4}
!189 = !{i32 2, !"Debug Info Version", i32 3}
!190 = !{i32 1, !"wchar_size", i32 2}
!191 = !{i32 8, !"PIC Level", i32 2}
!192 = !{i32 7, !"uwtable", i32 2}
!193 = !{i32 1, !"MaxTLSAlign", i32 65536}
!194 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!195 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!196 = distinct !DISubprogram(name: "HudPrompt_SetActionHint", scope: !15, file: !15, line: 56, type: !197, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !199, keyInstructions: true)
!197 = !DISubroutineType(types: !198)
!198 = !{null, !5, !5}
!199 = !{!200, !201}
!200 = !DILocalVariable(name: "side", arg: 1, scope: !196, file: !15, line: 56, type: !5)
!201 = !DILocalVariable(name: "active", arg: 2, scope: !196, file: !15, line: 56, type: !5)
!202 = !DILocation(line: 0, scope: !196)
!203 = !DILocation(line: 57, column: 5, scope: !196)
!204 = !DILocation(line: 57, column: 32, scope: !196, atomGroup: 1, atomRank: 1)
!205 = !DILocation(line: 58, column: 1, scope: !196, atomGroup: 2, atomRank: 1)
!206 = distinct !DISubprogram(name: "HudPrompt_UpdateRoot", scope: !15, file: !15, line: 89, type: !207, scopeLine: 89, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !210, keyInstructions: true)
!207 = !DISubroutineType(types: !208)
!208 = !{null, !209}
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 64)
!210 = !{!211}
!211 = !DILocalVariable(name: "node", arg: 1, scope: !206, file: !15, line: 89, type: !209)
!212 = !DILocation(line: 0, scope: !206)
!213 = !DILocation(line: 90, column: 11, scope: !214)
!214 = distinct !DILexicalBlock(scope: !206, file: !15, line: 90, column: 9)
!215 = !DILocation(line: 90, column: 29, scope: !214)
!216 = !DILocation(line: 90, column: 35, scope: !214)
!217 = !DILocation(line: 90, column: 35, scope: !214, atomGroup: 1, atomRank: 2)
!218 = !DILocation(line: 93, column: 26, scope: !206)
!219 = !DILocation(line: 90, column: 44, scope: !214, atomGroup: 1, atomRank: 1)
!220 = !DILocation(line: 90, column: 59, scope: !214)
!221 = !DILocation(line: 90, column: 64, scope: !214, atomGroup: 2, atomRank: 2)
!222 = !DILocation(line: 90, column: 44, scope: !214, atomGroup: 2, atomRank: 1)
!223 = !DILocation(line: 91, column: 32, scope: !224)
!224 = distinct !DILexicalBlock(scope: !214, file: !15, line: 90, column: 70)
!225 = !DILocation(line: 91, column: 19, scope: !224)
!226 = !DILocation(line: 91, column: 9, scope: !224)
!227 = !DILocation(line: 92, column: 5, scope: !224)
!228 = !DILocation(line: 93, column: 44, scope: !206)
!229 = !DILocation(line: 93, column: 50, scope: !206)
!230 = !DILocation(line: 93, column: 94, scope: !206)
!231 = !DILocation(line: 93, column: 70, scope: !206)
!232 = !DILocation(line: 93, column: 5, scope: !206)
!233 = !DILocation(line: 94, column: 1, scope: !206, atomGroup: 3, atomRank: 1)
!234 = !DISubprogram(name: "Battle_GetWork", scope: !235, file: !235, line: 263, type: !236, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!235 = !DIFile(filename: "include/battle/battle.h", directory: "/tmp/bt3")
!236 = !DISubroutineType(types: !237)
!237 = !{!238}
!238 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !239, size: 64)
!239 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !235, line: 260, baseType: !240)
!240 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !235, line: 252, size: 53248, elements: !241)
!241 = !{!242, !336, !346, !372, !389, !390, !391}
!242 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !240, file: !235, line: 253, baseType: !243, size: 11584)
!243 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !235, line: 210, baseType: !244)
!244 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !235, line: 201, size: 11584, elements: !245)
!245 = !{!246, !248, !249, !262, !274, !275, !334, !335}
!246 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !244, file: !235, line: 202, baseType: !247, size: 32)
!247 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 32, elements: !67)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !244, file: !235, line: 203, baseType: !5, size: 32, offset: 32)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !244, file: !235, line: 204, baseType: !250, size: 288, offset: 64)
!250 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !235, line: 189, baseType: !251)
!251 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !235, line: 179, size: 288, elements: !252)
!252 = !{!253, !254, !255, !256, !257, !258, !259, !260, !261}
!253 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !251, file: !235, line: 180, baseType: !5, size: 32)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !251, file: !235, line: 181, baseType: !5, size: 32, offset: 32)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !251, file: !235, line: 182, baseType: !5, size: 32, offset: 64)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !251, file: !235, line: 183, baseType: !5, size: 32, offset: 96)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !251, file: !235, line: 184, baseType: !5, size: 32, offset: 128)
!258 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !251, file: !235, line: 185, baseType: !5, size: 32, offset: 160)
!259 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !251, file: !235, line: 186, baseType: !5, size: 32, offset: 192)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !251, file: !235, line: 187, baseType: !5, size: 32, offset: 224)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !251, file: !235, line: 188, baseType: !5, size: 32, offset: 256)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !244, file: !235, line: 205, baseType: !263, size: 1152, offset: 352)
!263 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !235, line: 198, baseType: !264)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !235, line: 192, size: 1152, elements: !265)
!265 = !{!266, !267, !268, !269, !270}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !264, file: !235, line: 193, baseType: !5, size: 32)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !264, file: !235, line: 194, baseType: !16, size: 64, offset: 32)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !264, file: !235, line: 195, baseType: !16, size: 64, offset: 96)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !264, file: !235, line: 196, baseType: !5, size: 32, offset: 160)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !264, file: !235, line: 197, baseType: !271, size: 960, offset: 192)
!271 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 960, elements: !272)
!272 = !{!273}
!273 = !DISubrange(count: 120)
!274 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !244, file: !235, line: 206, baseType: !5, size: 32, offset: 1504)
!275 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !244, file: !235, line: 207, baseType: !276, size: 9984, offset: 1536)
!276 = !DICompositeType(tag: DW_TAG_array_type, baseType: !277, size: 9984, elements: !17)
!277 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !235, line: 176, baseType: !278)
!278 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !235, line: 162, size: 4992, elements: !279)
!279 = !{!280, !281, !310, !311, !312, !313, !314, !315, !316, !324, !331, !332, !333}
!280 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !278, file: !235, line: 163, baseType: !5, size: 32)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !278, file: !235, line: 164, baseType: !282, size: 4000, offset: 32)
!282 = !DICompositeType(tag: DW_TAG_array_type, baseType: !283, size: 4000, elements: !308)
!283 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !235, line: 147, baseType: !284)
!284 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !235, line: 132, size: 800, elements: !285)
!285 = !{!286, !287, !288, !289, !290, !291, !299, !301, !302, !304, !306}
!286 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !284, file: !235, line: 133, baseType: !5, size: 32)
!287 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !284, file: !235, line: 134, baseType: !5, size: 32, offset: 32)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !284, file: !235, line: 135, baseType: !5, size: 32, offset: 64)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !284, file: !235, line: 136, baseType: !5, size: 32, offset: 96)
!290 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !284, file: !235, line: 137, baseType: !89, size: 32, offset: 128)
!291 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !284, file: !235, line: 138, baseType: !292, size: 128, offset: 160)
!292 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !235, line: 129, baseType: !293)
!293 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !235, line: 127, size: 128, elements: !294)
!294 = !{!295}
!295 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !293, file: !235, line: 128, baseType: !296, size: 128)
!296 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 128, elements: !297)
!297 = !{!298}
!298 = !DISubrange(count: 8)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !284, file: !235, line: 139, baseType: !300, size: 256, offset: 288)
!300 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 256, elements: !297)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !284, file: !235, line: 141, baseType: !5, size: 32, offset: 544)
!302 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !284, file: !235, line: 143, baseType: !303, size: 128, offset: 576)
!303 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 128, elements: !67)
!304 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !284, file: !235, line: 144, baseType: !305, size: 32, offset: 704)
!305 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!306 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !284, file: !235, line: 146, baseType: !307, size: 64, offset: 736)
!307 = !DICompositeType(tag: DW_TAG_array_type, baseType: !305, size: 64, elements: !17)
!308 = !{!309}
!309 = !DISubrange(count: 5)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !278, file: !235, line: 165, baseType: !5, size: 32, offset: 4032)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !278, file: !235, line: 166, baseType: !5, size: 32, offset: 4064)
!312 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !278, file: !235, line: 167, baseType: !5, size: 32, offset: 4096)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !278, file: !235, line: 168, baseType: !5, size: 32, offset: 4128)
!314 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !278, file: !235, line: 169, baseType: !5, size: 32, offset: 4160)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !278, file: !235, line: 170, baseType: !5, size: 32, offset: 4192)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !278, file: !235, line: 171, baseType: !317, size: 512, offset: 4224)
!317 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !235, line: 159, baseType: !318)
!318 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !235, line: 157, size: 512, elements: !319)
!319 = !{!320}
!320 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !318, file: !235, line: 158, baseType: !321, size: 512)
!321 = !DICompositeType(tag: DW_TAG_array_type, baseType: !322, size: 512, elements: !297)
!322 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !323)
!323 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !278, file: !235, line: 172, baseType: !325, size: 96, offset: 4736)
!325 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !235, line: 154, baseType: !326)
!326 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !235, line: 150, size: 96, elements: !327)
!327 = !{!328, !329, !330}
!328 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !326, file: !235, line: 151, baseType: !5, size: 32)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !326, file: !235, line: 152, baseType: !5, size: 32, offset: 32)
!330 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !326, file: !235, line: 153, baseType: !5, size: 32, offset: 64)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !278, file: !235, line: 173, baseType: !325, size: 96, offset: 4832)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !278, file: !235, line: 174, baseType: !5, size: 32, offset: 4928)
!333 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !278, file: !235, line: 175, baseType: !5, size: 32, offset: 4960)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !244, file: !235, line: 208, baseType: !5, size: 32, offset: 11520)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !244, file: !235, line: 209, baseType: !5, size: 32, offset: 11552)
!336 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !240, file: !235, line: 254, baseType: !337, size: 40064, offset: 11584)
!337 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !235, line: 217, baseType: !338)
!338 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !235, line: 213, size: 40064, elements: !339)
!339 = !{!340, !341, !342}
!340 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !338, file: !235, line: 214, baseType: !5, size: 32)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !338, file: !235, line: 215, baseType: !5, size: 32, offset: 32)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !338, file: !235, line: 216, baseType: !343, size: 40000, offset: 64)
!343 = !DICompositeType(tag: DW_TAG_array_type, baseType: !283, size: 40000, elements: !344)
!344 = !{!345}
!345 = !DISubrange(count: 50)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !240, file: !235, line: 255, baseType: !347, size: 576, offset: 51648)
!347 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !235, line: 233, baseType: !348)
!348 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !235, line: 221, size: 576, elements: !349)
!349 = !{!350, !351, !352, !353, !354, !355, !356, !357, !358, !360, !371}
!350 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !348, file: !235, line: 222, baseType: !5, size: 32)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !348, file: !235, line: 223, baseType: !5, size: 32, offset: 32)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !348, file: !235, line: 224, baseType: !5, size: 32, offset: 64)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !348, file: !235, line: 225, baseType: !5, size: 32, offset: 96)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !348, file: !235, line: 226, baseType: !322, size: 64, offset: 128)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !348, file: !235, line: 227, baseType: !5, size: 32, offset: 192)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !348, file: !235, line: 228, baseType: !16, size: 64, offset: 224)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !348, file: !235, line: 229, baseType: !16, size: 64, offset: 288)
!358 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !348, file: !235, line: 230, baseType: !359, size: 64, offset: 352)
!359 = !DICompositeType(tag: DW_TAG_array_type, baseType: !89, size: 64, elements: !17)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !348, file: !235, line: 231, baseType: !361, size: 128, offset: 416)
!361 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !235, line: 124, baseType: !362)
!362 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !235, line: 116, size: 128, elements: !363)
!363 = !{!364, !365, !366, !367, !368, !369, !370}
!364 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !362, file: !235, line: 117, baseType: !10, size: 32)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !362, file: !235, line: 118, baseType: !62, size: 16, offset: 32)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !362, file: !235, line: 119, baseType: !62, size: 16, offset: 48)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !362, file: !235, line: 120, baseType: !62, size: 16, offset: 64)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !362, file: !235, line: 121, baseType: !62, size: 16, offset: 80)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !362, file: !235, line: 122, baseType: !62, size: 16, offset: 96)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !362, file: !235, line: 123, baseType: !62, size: 16, offset: 112)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !348, file: !235, line: 232, baseType: !5, size: 32, offset: 544)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !240, file: !235, line: 256, baseType: !373, size: 896, offset: 52224)
!373 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !235, line: 249, baseType: !374)
!374 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !235, line: 243, size: 896, elements: !375)
!375 = !{!376, !377, !378, !387, !388}
!376 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !374, file: !235, line: 244, baseType: !5, size: 32)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !374, file: !235, line: 245, baseType: !5, size: 32, offset: 32)
!378 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !374, file: !235, line: 246, baseType: !379, size: 768, offset: 64)
!379 = !DICompositeType(tag: DW_TAG_array_type, baseType: !380, size: 768, elements: !17)
!380 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !235, line: 240, baseType: !381)
!381 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !235, line: 236, size: 384, elements: !382)
!382 = !{!383, !385, !386}
!383 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !381, file: !235, line: 237, baseType: !384, size: 128)
!384 = !DICompositeType(tag: DW_TAG_array_type, baseType: !322, size: 128, elements: !17)
!385 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !381, file: !235, line: 238, baseType: !384, size: 128, offset: 128)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !381, file: !235, line: 239, baseType: !384, size: 128, offset: 256)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !374, file: !235, line: 247, baseType: !5, size: 32, offset: 832)
!388 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !374, file: !235, line: 248, baseType: !5, size: 32, offset: 864)
!389 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !240, file: !235, line: 257, baseType: !322, size: 64, offset: 53120)
!390 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !240, file: !235, line: 258, baseType: !5, size: 32, offset: 53184)
!391 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !240, file: !235, line: 259, baseType: !5, size: 32, offset: 53216)
!392 = !DISubprogram(name: "Ramp_Step", scope: !131, file: !131, line: 41, type: !393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!393 = !DISubroutineType(types: !394)
!394 = !{!5, !395}
!395 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !130, size: 64)
!396 = !DISubprogram(name: "HudNode_SetPos", scope: !15, file: !15, line: 75, type: !397, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!397 = !DISubroutineType(types: !398)
!398 = !{null, !209, !5, !5}
!399 = distinct !DISubprogram(name: "HudPrompt_ClearIconMark", scope: !15, file: !15, line: 97, type: !400, scopeLine: 97, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !402, keyInstructions: true)
!400 = !DISubroutineType(types: !401)
!401 = !{null, !5}
!402 = !{!403, !404}
!403 = !DILocalVariable(name: "tex", arg: 1, scope: !399, file: !15, line: 97, type: !5)
!404 = !DILocalVariable(name: "t", scope: !399, file: !15, line: 98, type: !42)
!405 = !DILocation(line: 0, scope: !399)
!406 = !DILocation(line: 98, column: 35, scope: !399)
!407 = !DILocation(line: 98, column: 47, scope: !399)
!408 = !DILocation(line: 98, column: 56, scope: !399)
!409 = !DILocation(line: 98, column: 35, scope: !399, atomGroup: 1, atomRank: 2)
!410 = !DILocation(line: 100, column: 8, scope: !399)
!411 = !DILocation(line: 100, column: 13, scope: !399, atomGroup: 2, atomRank: 1)
!412 = !DILocation(line: 101, column: 1, scope: !399, atomGroup: 3, atomRank: 1)
!413 = distinct !DISubprogram(name: "HudPrompt_ClearIconMarks", scope: !15, file: !15, line: 104, type: !414, scopeLine: 104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !416, keyInstructions: true)
!414 = !DISubroutineType(types: !415)
!415 = !{null}
!416 = !{!417, !418, !419}
!417 = !DILocalVariable(name: "n", scope: !413, file: !15, line: 105, type: !5)
!418 = !DILocalVariable(name: "i", scope: !413, file: !15, line: 106, type: !5)
!419 = !DILocalVariable(name: "t", scope: !420, file: !15, line: 109, type: !42)
!420 = distinct !DILexicalBlock(scope: !421, file: !15, line: 108, column: 29)
!421 = distinct !DILexicalBlock(scope: !413, file: !15, line: 108, column: 5)
!422 = !DILocation(line: 105, column: 13, scope: !413)
!423 = !DILocation(line: 105, column: 25, scope: !413)
!424 = !DILocation(line: 105, column: 34, scope: !413, atomGroup: 1, atomRank: 2)
!425 = !DILocation(line: 0, scope: !413)
!426 = !DILocation(line: 108, column: 19, scope: !421, atomGroup: 126, atomRank: 1)
!427 = !DILocation(line: 108, column: 5, scope: !413, atomGroup: 127, atomRank: 1)
!428 = !DILocation(line: 108, column: 5, scope: !413)
!429 = !DILocation(line: 109, column: 39, scope: !420)
!430 = !DILocation(line: 109, column: 51, scope: !420)
!431 = !DILocation(line: 109, column: 60, scope: !420)
!432 = !DILocation(line: 109, column: 39, scope: !420, atomGroup: 5, atomRank: 2)
!433 = !DILocation(line: 0, scope: !420)
!434 = !DILocation(line: 111, column: 12, scope: !420)
!435 = !DILocation(line: 111, column: 17, scope: !420, atomGroup: 6, atomRank: 1)
!436 = !DILocation(line: 109, column: 39, scope: !420, atomGroup: 218, atomRank: 2)
!437 = !DILocation(line: 111, column: 17, scope: !420, atomGroup: 219, atomRank: 1)
!438 = !DILocation(line: 109, column: 39, scope: !420, atomGroup: 223, atomRank: 2)
!439 = !DILocation(line: 111, column: 17, scope: !420, atomGroup: 224, atomRank: 1)
!440 = !DILocation(line: 109, column: 39, scope: !420, atomGroup: 228, atomRank: 2)
!441 = !DILocation(line: 111, column: 17, scope: !420, atomGroup: 229, atomRank: 1)
!442 = !DILocation(line: 108, column: 25, scope: !421, atomGroup: 230, atomRank: 2)
!443 = !DILocation(line: 108, column: 5, scope: !413, atomGroup: 232, atomRank: 1)
!444 = distinct !{!444, !428, !445}
!445 = !DILocation(line: 112, column: 5, scope: !413)
!446 = !DILocation(line: 108, column: 5, scope: !413, atomGroup: 4, atomRank: 1)
!447 = !DILocation(line: 109, column: 39, scope: !420, atomGroup: 213, atomRank: 2)
!448 = !DILocation(line: 111, column: 17, scope: !420, atomGroup: 214, atomRank: 1)
!449 = !DILocation(line: 108, column: 25, scope: !421, atomGroup: 215, atomRank: 2)
!450 = !DILocation(line: 108, column: 5, scope: !413, atomGroup: 217, atomRank: 1)
!451 = distinct !{!451, !452}
!452 = !{!"llvm.loop.unroll.disable"}
!453 = !DILocation(line: 113, column: 1, scope: !413, atomGroup: 9, atomRank: 1)
!454 = distinct !DISubprogram(name: "HudPrompt_ApplyIconDef", scope: !15, file: !15, line: 138, type: !455, scopeLine: 138, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !460, keyInstructions: true)
!455 = !DISubroutineType(types: !456)
!456 = !{null, !457, !458, !459}
!457 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 64)
!458 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 64)
!459 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !147, size: 64)
!460 = !{!461, !462, !463, !464, !465, !466, !467, !468, !469, !470, !474, !477, !481}
!461 = !DILocalVariable(name: "spr", arg: 1, scope: !454, file: !15, line: 138, type: !457)
!462 = !DILocalVariable(name: "def", arg: 2, scope: !454, file: !15, line: 138, type: !458)
!463 = !DILocalVariable(name: "icon", arg: 3, scope: !454, file: !15, line: 138, type: !459)
!464 = !DILocalVariable(name: "pos", scope: !454, file: !15, line: 139, type: !303)
!465 = !DILocalVariable(name: "uv", scope: !454, file: !15, line: 140, type: !303)
!466 = !DILocalVariable(name: "scale", scope: !454, file: !15, line: 141, type: !89)
!467 = !DILocalVariable(name: "lo", scope: !454, file: !15, line: 142, type: !5)
!468 = !DILocalVariable(name: "hi", scope: !454, file: !15, line: 143, type: !5)
!469 = !DILocalVariable(name: "frame", scope: !454, file: !15, line: 144, type: !5)
!470 = !DILocalVariable(name: "time", scope: !471, file: !15, line: 189, type: !473)
!471 = distinct !DILexicalBlock(scope: !472, file: !15, line: 188, column: 12)
!472 = distinct !DILexicalBlock(scope: !454, file: !15, line: 182, column: 9)
!473 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !122, size: 32)
!474 = !DILocalVariable(name: "next", scope: !475, file: !15, line: 192, type: !5)
!475 = distinct !DILexicalBlock(scope: !476, file: !15, line: 191, column: 41)
!476 = distinct !DILexicalBlock(scope: !471, file: !15, line: 191, column: 13)
!477 = !DILocalVariable(name: "w", scope: !478, file: !15, line: 205, type: !5)
!478 = distinct !DILexicalBlock(scope: !479, file: !15, line: 205, column: 9)
!479 = distinct !DILexicalBlock(scope: !480, file: !15, line: 204, column: 20)
!480 = distinct !DILexicalBlock(scope: !454, file: !15, line: 204, column: 9)
!481 = !DILocalVariable(name: "w", scope: !482, file: !15, line: 207, type: !5)
!482 = distinct !DILexicalBlock(scope: !483, file: !15, line: 207, column: 9)
!483 = distinct !DILexicalBlock(scope: !480, file: !15, line: 206, column: 12)
!484 = !DILocation(line: 0, scope: !454)
!485 = !DILocation(line: 146, column: 19, scope: !454)
!486 = !DILocation(line: 146, column: 19, scope: !454, atomGroup: 2, atomRank: 2)
!487 = !DILocation(line: 146, column: 5, scope: !454, atomGroup: 2, atomRank: 1)
!488 = !DILocation(line: 149, column: 25, scope: !489)
!489 = distinct !DILexicalBlock(scope: !454, file: !15, line: 146, column: 25)
!490 = !DILocation(line: 149, column: 19, scope: !489)
!491 = !DILocation(line: 149, column: 42, scope: !489)
!492 = !DILocation(line: 149, column: 36, scope: !489)
!493 = !DILocation(line: 150, column: 13, scope: !489, atomGroup: 6, atomRank: 1)
!494 = !DILocation(line: 152, column: 25, scope: !489)
!495 = !DILocation(line: 152, column: 19, scope: !489)
!496 = !DILocation(line: 152, column: 42, scope: !489)
!497 = !DILocation(line: 152, column: 36, scope: !489)
!498 = !DILocation(line: 154, column: 13, scope: !489, atomGroup: 11, atomRank: 1)
!499 = !DILocation(line: 156, column: 25, scope: !489)
!500 = !DILocation(line: 156, column: 19, scope: !489)
!501 = !DILocation(line: 156, column: 42, scope: !489)
!502 = !DILocation(line: 156, column: 36, scope: !489)
!503 = !DILocation(line: 157, column: 30, scope: !489, atomGroup: 14, atomRank: 2)
!504 = !DILocation(line: 158, column: 13, scope: !489, atomGroup: 15, atomRank: 1)
!505 = !DILocation(line: 166, column: 23, scope: !489)
!506 = !DILocation(line: 166, column: 18, scope: !489)
!507 = !DILocation(line: 166, column: 30, scope: !489, atomGroup: 20, atomRank: 2)
!508 = !DILocation(line: 167, column: 13, scope: !489, atomGroup: 21, atomRank: 1)
!509 = !DILocation(line: 0, scope: !489)
!510 = !DILocation(line: 169, column: 19, scope: !454)
!511 = !DILocation(line: 169, column: 19, scope: !454, atomGroup: 22, atomRank: 2)
!512 = !DILocation(line: 170, column: 15, scope: !513, atomGroup: 23, atomRank: 2)
!513 = distinct !DILexicalBlock(scope: !454, file: !15, line: 170, column: 9)
!514 = !DILocation(line: 170, column: 20, scope: !513, atomGroup: 23, atomRank: 1)
!515 = !DILocation(line: 175, column: 15, scope: !516)
!516 = distinct !DILexicalBlock(scope: !454, file: !15, line: 175, column: 9)
!517 = !DILocation(line: 175, column: 9, scope: !516, atomGroup: 28, atomRank: 2)
!518 = !DILocation(line: 175, column: 9, scope: !516, atomGroup: 28, atomRank: 1)
!519 = !DILocation(line: 0, scope: !472)
!520 = !DILocation(line: 182, column: 15, scope: !472, atomGroup: 33, atomRank: 1)
!521 = !DILocation(line: 183, column: 25, scope: !522, atomGroup: 34, atomRank: 2)
!522 = distinct !DILexicalBlock(scope: !523, file: !15, line: 183, column: 13)
!523 = distinct !DILexicalBlock(scope: !472, file: !15, line: 182, column: 20)
!524 = !DILocation(line: 183, column: 25, scope: !522, atomGroup: 34, atomRank: 1)
!525 = !DILocation(line: 205, column: 91, scope: !478)
!526 = !DILocation(line: 184, column: 25, scope: !527, atomGroup: 35, atomRank: 1)
!527 = distinct !DILexicalBlock(scope: !522, file: !15, line: 183, column: 32)
!528 = !DILocation(line: 186, column: 25, scope: !527, atomGroup: 37, atomRank: 1)
!529 = !DILocation(line: 187, column: 9, scope: !527)
!530 = !DILocation(line: 189, column: 41, scope: !471)
!531 = !DILocation(line: 191, column: 19, scope: !476)
!532 = !DILocation(line: 189, column: 36, scope: !471, atomGroup: 38, atomRank: 2)
!533 = !DILocation(line: 0, scope: !471)
!534 = !DILocation(line: 191, column: 28, scope: !476)
!535 = !DILocation(line: 191, column: 25, scope: !476, atomGroup: 39, atomRank: 2)
!536 = !DILocation(line: 191, column: 25, scope: !476, atomGroup: 39, atomRank: 1)
!537 = !DILocation(line: 192, column: 30, scope: !475, atomGroup: 40, atomRank: 2)
!538 = !DILocation(line: 0, scope: !475)
!539 = !DILocation(line: 194, column: 19, scope: !475)
!540 = !DILocation(line: 194, column: 24, scope: !475, atomGroup: 41, atomRank: 1)
!541 = !DILocation(line: 195, column: 25, scope: !475, atomGroup: 42, atomRank: 1)
!542 = !DILocation(line: 196, column: 25, scope: !475, atomGroup: 43, atomRank: 1)
!543 = !DILocation(line: 197, column: 22, scope: !544, atomGroup: 44, atomRank: 2)
!544 = distinct !DILexicalBlock(scope: !475, file: !15, line: 197, column: 17)
!545 = !DILocation(line: 197, column: 27, scope: !544, atomGroup: 44, atomRank: 1)
!546 = !DILocation(line: 197, column: 44, scope: !544)
!547 = !DILocation(line: 197, column: 55, scope: !544, atomGroup: 46, atomRank: 2)
!548 = !DILocation(line: 197, column: 41, scope: !544, atomGroup: 46, atomRank: 1)
!549 = !DILocation(line: 198, column: 29, scope: !550, atomGroup: 47, atomRank: 1)
!550 = distinct !DILexicalBlock(scope: !544, file: !15, line: 197, column: 61)
!551 = !DILocation(line: 200, column: 13, scope: !550)
!552 = !DILocation(line: 205, column: 24, scope: !478)
!553 = !DILocation(line: 205, column: 19, scope: !478)
!554 = !DILocation(line: 205, column: 30, scope: !478, atomGroup: 51, atomRank: 2)
!555 = !DILocation(line: 0, scope: !478)
!556 = !DILocation(line: 205, column: 49, scope: !557)
!557 = distinct !DILexicalBlock(scope: !478, file: !15, line: 205, column: 39)
!558 = !DILocation(line: 205, column: 44, scope: !557)
!559 = !DILocation(line: 205, column: 41, scope: !557, atomGroup: 52, atomRank: 1)
!560 = !DILocation(line: 205, column: 97, scope: !478)
!561 = !DILocation(line: 205, column: 102, scope: !478, atomGroup: 54, atomRank: 2)
!562 = !DILocation(line: 205, column: 155, scope: !478, atomGroup: 55, atomRank: 2)
!563 = !DILocation(line: 205, column: 198, scope: !478)
!564 = !DILocation(line: 205, column: 203, scope: !478, atomGroup: 56, atomRank: 2)
!565 = !DILocation(line: 205, column: 256, scope: !478, atomGroup: 57, atomRank: 2)
!566 = !DILocation(line: 206, column: 5, scope: !479)
!567 = !DILocation(line: 207, column: 24, scope: !482)
!568 = !DILocation(line: 207, column: 19, scope: !482)
!569 = !DILocation(line: 207, column: 30, scope: !482, atomGroup: 62, atomRank: 2)
!570 = !DILocation(line: 0, scope: !482)
!571 = !DILocation(line: 207, column: 49, scope: !572)
!572 = distinct !DILexicalBlock(scope: !482, file: !15, line: 207, column: 39)
!573 = !DILocation(line: 207, column: 44, scope: !572)
!574 = !DILocation(line: 207, column: 41, scope: !572, atomGroup: 63, atomRank: 1)
!575 = !DILocation(line: 207, column: 97, scope: !482, atomGroup: 65, atomRank: 2)
!576 = !DILocation(line: 207, column: 145, scope: !482, atomGroup: 66, atomRank: 2)
!577 = !DILocation(line: 207, column: 183, scope: !482)
!578 = !DILocation(line: 207, column: 188, scope: !482, atomGroup: 67, atomRank: 2)
!579 = !DILocation(line: 207, column: 236, scope: !482, atomGroup: 68, atomRank: 2)
!580 = !DILocation(line: 0, scope: !480)
!581 = !DILocation(line: 209, column: 32, scope: !454)
!582 = !DILocation(line: 209, column: 27, scope: !454)
!583 = !DILocation(line: 209, column: 5, scope: !454)
!584 = !DILocation(line: 210, column: 5, scope: !454)
!585 = !DILocation(line: 211, column: 5, scope: !454)
!586 = !DILocation(line: 212, column: 5, scope: !454)
!587 = !DILocation(line: 213, column: 1, scope: !454, atomGroup: 73, atomRank: 1)
!588 = !DISubprogram(name: "HudSprite_SetTex", scope: !15, file: !15, line: 66, type: !589, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!589 = !DISubroutineType(types: !590)
!590 = !{null, !457, !5, !5}
!591 = !DISubprogram(name: "HudSprite_SetRect", scope: !15, file: !15, line: 64, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!592 = !DISubroutineType(types: !593)
!593 = !{null, !457, !5, !5, !5, !5}
!594 = !DISubprogram(name: "HudSprite_Center", scope: !15, file: !15, line: 70, type: !595, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!595 = !DISubroutineType(types: !596)
!596 = !{null, !457}
!597 = !DISubprogram(name: "HudSprite_SetUv", scope: !15, file: !15, line: 65, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!598 = distinct !DISubprogram(name: "HudPrompt_ApplyIcon", scope: !15, file: !15, line: 217, type: !599, scopeLine: 217, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !601, keyInstructions: true)
!599 = !DISubroutineType(types: !600)
!600 = !{null, !457, !459}
!601 = !{!602, !603}
!602 = !DILocalVariable(name: "spr", arg: 1, scope: !598, file: !15, line: 217, type: !457)
!603 = !DILocalVariable(name: "icon", arg: 2, scope: !598, file: !15, line: 217, type: !459)
!604 = !DILocation(line: 0, scope: !598)
!605 = !DILocation(line: 218, column: 15, scope: !606)
!606 = distinct !DILexicalBlock(scope: !598, file: !15, line: 218, column: 9)
!607 = !DILocation(line: 218, column: 20, scope: !606, atomGroup: 1, atomRank: 2)
!608 = !DILocation(line: 218, column: 20, scope: !606, atomGroup: 1, atomRank: 1)
!609 = !DILocation(line: 219, column: 38, scope: !610)
!610 = distinct !DILexicalBlock(scope: !606, file: !15, line: 218, column: 26)
!611 = !DILocation(line: 220, column: 5, scope: !610)
!612 = !DILocation(line: 220, column: 27, scope: !613, atomGroup: 2, atomRank: 2)
!613 = distinct !DILexicalBlock(scope: !606, file: !15, line: 220, column: 16)
!614 = !DILocation(line: 220, column: 27, scope: !613, atomGroup: 2, atomRank: 1)
!615 = !DILocation(line: 221, column: 38, scope: !616)
!616 = distinct !DILexicalBlock(scope: !613, file: !15, line: 220, column: 33)
!617 = !DILocation(line: 222, column: 5, scope: !616)
!618 = !DILocation(line: 223, column: 38, scope: !619)
!619 = distinct !DILexicalBlock(scope: !613, file: !15, line: 222, column: 12)
!620 = !DILocation(line: 223, column: 50, scope: !619)
!621 = !DILocation(line: 223, column: 37, scope: !619)
!622 = !DILocation(line: 0, scope: !606)
!623 = !DILocation(line: 225, column: 1, scope: !598, atomGroup: 3, atomRank: 1)
!624 = distinct !DISubprogram(name: "HudPrompt_UpdateButton", scope: !15, file: !15, line: 252, type: !207, scopeLine: 252, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !625, keyInstructions: true)
!625 = !{!626, !627, !628, !629, !630, !634, !635, !637, !638, !640, !641, !642, !643, !644, !645, !648, !649, !654, !655, !657, !658, !660, !661, !663, !664, !666}
!626 = !DILocalVariable(name: "node", arg: 1, scope: !624, file: !15, line: 252, type: !209)
!627 = !DILocalVariable(name: "alpha", scope: !624, file: !15, line: 253, type: !89)
!628 = !DILocalVariable(name: "side", scope: !624, file: !15, line: 254, type: !5)
!629 = !DILocalVariable(name: "base", scope: !624, file: !15, line: 255, type: !56)
!630 = !DILocalVariable(name: "tbl", scope: !624, file: !15, line: 256, type: !631)
!631 = !DICompositeType(tag: DW_TAG_array_type, baseType: !5, size: 512, elements: !632)
!632 = !{!633}
!633 = !DISubrange(count: 16)
!634 = !DILocalVariable(name: "icon2", scope: !624, file: !15, line: 257, type: !56)
!635 = !DILocalVariable(name: "pulse", scope: !624, file: !15, line: 258, type: !636)
!636 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !130, size: 32)
!637 = !DILocalVariable(name: "blink", scope: !624, file: !15, line: 259, type: !636)
!638 = !DILocalVariable(name: "state", scope: !624, file: !15, line: 260, type: !639)
!639 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 32)
!640 = !DILocalVariable(name: "ramp", scope: !624, file: !15, line: 261, type: !636)
!641 = !DILocalVariable(name: "group", scope: !624, file: !15, line: 262, type: !5)
!642 = !DILocalVariable(name: "glow", scope: !624, file: !15, line: 263, type: !56)
!643 = !DILocalVariable(name: "icon", scope: !624, file: !15, line: 264, type: !56)
!644 = !DILocalVariable(name: "t", scope: !624, file: !15, line: 265, type: !89)
!645 = !DILocalVariable(name: "drop", scope: !646, file: !15, line: 358, type: !89)
!646 = distinct !DILexicalBlock(scope: !647, file: !15, line: 357, column: 13)
!647 = distinct !DILexicalBlock(scope: !624, file: !15, line: 286, column: 21)
!648 = !DILocalVariable(name: "d", scope: !646, file: !15, line: 359, type: !89)
!649 = !DILocalVariable(name: "__r2l1", scope: !650, file: !15, line: 470, type: !7)
!650 = distinct !DILexicalBlock(scope: !651, file: !15, line: 470, column: 10)
!651 = distinct !DILexicalBlock(scope: !652, file: !15, line: 467, column: 12)
!652 = distinct !DILexicalBlock(scope: !653, file: !15, line: 464, column: 16)
!653 = distinct !DILexicalBlock(scope: !624, file: !15, line: 462, column: 9)
!654 = !DILocalVariable(name: "__r2l2", scope: !650, file: !15, line: 470, type: !56)
!655 = !DILocalVariable(name: "__r2l3", scope: !656, file: !15, line: 474, type: !7)
!656 = distinct !DILexicalBlock(scope: !651, file: !15, line: 474, column: 10)
!657 = !DILocalVariable(name: "__r2l4", scope: !656, file: !15, line: 474, type: !56)
!658 = !DILocalVariable(name: "drop", scope: !659, file: !15, line: 495, type: !89)
!659 = distinct !DILexicalBlock(scope: !624, file: !15, line: 494, column: 5)
!660 = !DILocalVariable(name: "a", scope: !659, file: !15, line: 496, type: !89)
!661 = !DILocalVariable(name: "__r2l5", scope: !662, file: !15, line: 504, type: !7)
!662 = distinct !DILexicalBlock(scope: !624, file: !15, line: 504, column: 6)
!663 = !DILocalVariable(name: "__r2l6", scope: !662, file: !15, line: 504, type: !56)
!664 = !DILocalVariable(name: "__r2l7", scope: !665, file: !15, line: 505, type: !7)
!665 = distinct !DILexicalBlock(scope: !624, file: !15, line: 505, column: 6)
!666 = !DILocalVariable(name: "__r2l8", scope: !665, file: !15, line: 505, type: !56)
!667 = !DILocation(line: 0, scope: !624)
!668 = !DILocation(line: 254, column: 16, scope: !624)
!669 = !DILocation(line: 254, column: 28, scope: !624)
!670 = !DILocation(line: 254, column: 28, scope: !624, atomGroup: 2, atomRank: 2)
!671 = !DILocation(line: 255, column: 53, scope: !624)
!672 = !DILocation(line: 267, column: 26, scope: !624)
!673 = !DILocation(line: 267, column: 14, scope: !624, atomGroup: 5, atomRank: 2)
!674 = !DILocation(line: 268, column: 26, scope: !624)
!675 = !DILocation(line: 268, column: 14, scope: !624, atomGroup: 6, atomRank: 2)
!676 = !DILocation(line: 269, column: 25, scope: !624)
!677 = !DILocation(line: 269, column: 13, scope: !624, atomGroup: 7, atomRank: 2)
!678 = !DILocation(line: 270, column: 26, scope: !624)
!679 = !DILocation(line: 270, column: 14, scope: !624, atomGroup: 8, atomRank: 2)
!680 = !DILocation(line: 271, column: 25, scope: !624)
!681 = !DILocation(line: 271, column: 13, scope: !624)
!682 = !DILocation(line: 271, column: 13, scope: !624, atomGroup: 9, atomRank: 2)
!683 = !DILocation(line: 273, column: 23, scope: !624)
!684 = !DILocation(line: 273, column: 41, scope: !624)
!685 = !DILocation(line: 273, column: 29, scope: !624)
!686 = !DILocation(line: 273, column: 5, scope: !624)
!687 = !DILocation(line: 274, column: 5, scope: !624)
!688 = !DILocation(line: 275, column: 13, scope: !624, atomGroup: 10, atomRank: 2)
!689 = !DILocation(line: 276, column: 13, scope: !624, atomGroup: 11, atomRank: 2)
!690 = !DILocation(line: 277, column: 14, scope: !624, atomGroup: 12, atomRank: 2)
!691 = !DILocation(line: 278, column: 23, scope: !624)
!692 = !DILocation(line: 278, column: 29, scope: !624)
!693 = !DILocation(line: 278, column: 41, scope: !624)
!694 = !DILocation(line: 278, column: 5, scope: !624)
!695 = !DILocation(line: 279, column: 5, scope: !624)
!696 = !DILocation(line: 280, column: 5, scope: !624)
!697 = !DILocation(line: 281, column: 5, scope: !624)
!698 = !DILocation(line: 282, column: 20, scope: !624)
!699 = !DILocation(line: 282, column: 5, scope: !624)
!700 = !DILocation(line: 283, column: 20, scope: !624)
!701 = !DILocation(line: 283, column: 5, scope: !624)
!702 = !DILocation(line: 284, column: 5, scope: !624)
!703 = !DILocation(line: 285, column: 5, scope: !624)
!704 = !DILocation(line: 286, column: 13, scope: !624, atomGroup: 13, atomRank: 2)
!705 = !DILocation(line: 286, column: 5, scope: !624, atomGroup: 13, atomRank: 1)
!706 = !DILocation(line: 299, column: 78, scope: !647)
!707 = !DILocation(line: 324, column: 78, scope: !647)
!708 = !DILocation(line: 344, column: 78, scope: !647)
!709 = !DILocation(line: 288, column: 13, scope: !647)
!710 = !DILocation(line: 289, column: 24, scope: !647)
!711 = !DILocation(line: 289, column: 13, scope: !647)
!712 = !DILocation(line: 290, column: 24, scope: !647)
!713 = !DILocation(line: 290, column: 13, scope: !647)
!714 = !DILocation(line: 291, column: 24, scope: !647)
!715 = !DILocation(line: 291, column: 13, scope: !647)
!716 = !DILocation(line: 292, column: 20, scope: !647, atomGroup: 14, atomRank: 1)
!717 = !DILocation(line: 293, column: 47, scope: !647)
!718 = !DILocation(line: 293, column: 59, scope: !647)
!719 = !DILocation(line: 293, column: 78, scope: !647)
!720 = !DILocation(line: 293, column: 96, scope: !647)
!721 = !DILocation(line: 293, column: 84, scope: !647)
!722 = !DILocation(line: 293, column: 82, scope: !647)
!723 = !DILocation(line: 293, column: 68, scope: !647)
!724 = !DILocation(line: 293, column: 114, scope: !647, atomGroup: 15, atomRank: 3)
!725 = !DILocation(line: 293, column: 47, scope: !647, atomGroup: 15, atomRank: 2)
!726 = !DILocation(line: 293, column: 29, scope: !647)
!727 = !DILocation(line: 293, column: 13, scope: !647)
!728 = !DILocation(line: 293, column: 45, scope: !647, atomGroup: 15, atomRank: 1)
!729 = !DILocation(line: 294, column: 13, scope: !647)
!730 = !DILocation(line: 294, column: 40, scope: !647)
!731 = !DILocation(line: 294, column: 46, scope: !647, atomGroup: 16, atomRank: 1)
!732 = !DILocation(line: 295, column: 13, scope: !647)
!733 = !DILocation(line: 295, column: 40, scope: !647)
!734 = !DILocation(line: 295, column: 48, scope: !647, atomGroup: 17, atomRank: 1)
!735 = !DILocation(line: 296, column: 13, scope: !647)
!736 = !DILocation(line: 296, column: 40, scope: !647)
!737 = !DILocation(line: 296, column: 45, scope: !647, atomGroup: 18, atomRank: 1)
!738 = !DILocation(line: 299, column: 47, scope: !647)
!739 = !DILocation(line: 299, column: 59, scope: !647)
!740 = !DILocation(line: 299, column: 96, scope: !647)
!741 = !DILocation(line: 299, column: 84, scope: !647)
!742 = !DILocation(line: 299, column: 82, scope: !647)
!743 = !DILocation(line: 299, column: 68, scope: !647)
!744 = !DILocation(line: 299, column: 114, scope: !647, atomGroup: 19, atomRank: 3)
!745 = !DILocation(line: 299, column: 47, scope: !647, atomGroup: 19, atomRank: 2)
!746 = !DILocation(line: 299, column: 29, scope: !647)
!747 = !DILocation(line: 299, column: 13, scope: !647)
!748 = !DILocation(line: 299, column: 45, scope: !647, atomGroup: 19, atomRank: 1)
!749 = !DILocation(line: 300, column: 13, scope: !647)
!750 = !DILocalVariable(name: "ramp", arg: 1, scope: !751, file: !15, line: 228, type: !395)
!751 = distinct !DISubprogram(name: "HudPrompt_StepRamp", scope: !15, file: !15, line: 228, type: !393, scopeLine: 228, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !752, keyInstructions: true)
!752 = !{!750, !753}
!753 = !DILocalVariable(name: "r", scope: !751, file: !15, line: 229, type: !5)
!754 = !DILocation(line: 0, scope: !751, inlinedAt: !755)
!755 = distinct !DILocation(line: 301, column: 17, scope: !756)
!756 = distinct !DILexicalBlock(scope: !647, file: !15, line: 301, column: 17)
!757 = !DILocation(line: 231, column: 11, scope: !758, inlinedAt: !755)
!758 = distinct !DILexicalBlock(scope: !751, file: !15, line: 231, column: 9)
!759 = !DILocation(line: 231, column: 29, scope: !758, inlinedAt: !755)
!760 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !755)
!761 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !755, atomGroup: 1, atomRank: 2)
!762 = !DILocation(line: 231, column: 9, scope: !758, inlinedAt: !755, atomGroup: 1, atomRank: 1)
!763 = !DILocation(line: 301, column: 36, scope: !756)
!764 = !DILocation(line: 232, column: 13, scope: !765, inlinedAt: !755, atomGroup: 2, atomRank: 2)
!765 = distinct !DILexicalBlock(scope: !758, file: !15, line: 231, column: 45)
!766 = !DILocation(line: 301, column: 17, scope: !756, atomGroup: 20, atomRank: 2)
!767 = !DILocation(line: 301, column: 17, scope: !756, atomGroup: 20, atomRank: 1)
!768 = !DILocation(line: 302, column: 24, scope: !769, atomGroup: 21, atomRank: 1)
!769 = distinct !DILexicalBlock(scope: !756, file: !15, line: 301, column: 43)
!770 = !DILocation(line: 303, column: 13, scope: !769)
!771 = !DILocation(line: 304, column: 27, scope: !647)
!772 = !DILocation(line: 304, column: 27, scope: !647, atomGroup: 22, atomRank: 2)
!773 = !DILocation(line: 305, column: 13, scope: !647, atomGroup: 23, atomRank: 1)
!774 = !DILocation(line: 307, column: 47, scope: !647)
!775 = !DILocation(line: 307, column: 59, scope: !647)
!776 = !DILocation(line: 307, column: 78, scope: !647)
!777 = !DILocation(line: 307, column: 96, scope: !647)
!778 = !DILocation(line: 307, column: 84, scope: !647)
!779 = !DILocation(line: 307, column: 82, scope: !647)
!780 = !DILocation(line: 307, column: 68, scope: !647)
!781 = !DILocation(line: 307, column: 114, scope: !647, atomGroup: 24, atomRank: 3)
!782 = !DILocation(line: 307, column: 47, scope: !647, atomGroup: 24, atomRank: 2)
!783 = !DILocation(line: 307, column: 29, scope: !647)
!784 = !DILocation(line: 307, column: 13, scope: !647)
!785 = !DILocation(line: 307, column: 45, scope: !647, atomGroup: 24, atomRank: 1)
!786 = !DILocation(line: 308, column: 13, scope: !647)
!787 = !DILocation(line: 309, column: 19, scope: !788)
!788 = distinct !DILexicalBlock(scope: !647, file: !15, line: 309, column: 17)
!789 = !DILocation(line: 309, column: 37, scope: !788)
!790 = !DILocation(line: 309, column: 43, scope: !788)
!791 = !DILocation(line: 309, column: 43, scope: !788, atomGroup: 25, atomRank: 2)
!792 = !DILocation(line: 309, column: 17, scope: !788, atomGroup: 25, atomRank: 1)
!793 = !DILocation(line: 310, column: 17, scope: !794)
!794 = distinct !DILexicalBlock(scope: !788, file: !15, line: 309, column: 53)
!795 = !DILocation(line: 310, column: 44, scope: !794)
!796 = !DILocation(line: 310, column: 49, scope: !794)
!797 = !DILocation(line: 310, column: 49, scope: !794, atomGroup: 26, atomRank: 2)
!798 = !DILocation(line: 310, column: 49, scope: !794, atomGroup: 26, atomRank: 1)
!799 = !DILocation(line: 311, column: 13, scope: !794)
!800 = !DILocation(line: 314, column: 24, scope: !647)
!801 = !DILocation(line: 314, column: 13, scope: !647)
!802 = !DILocation(line: 315, column: 24, scope: !647)
!803 = !DILocation(line: 315, column: 13, scope: !647)
!804 = !DILocation(line: 316, column: 24, scope: !647)
!805 = !DILocation(line: 316, column: 13, scope: !647)
!806 = !DILocation(line: 317, column: 20, scope: !647, atomGroup: 28, atomRank: 1)
!807 = !DILocation(line: 318, column: 47, scope: !647)
!808 = !DILocation(line: 318, column: 59, scope: !647)
!809 = !DILocation(line: 318, column: 78, scope: !647)
!810 = !DILocation(line: 318, column: 96, scope: !647)
!811 = !DILocation(line: 318, column: 84, scope: !647)
!812 = !DILocation(line: 318, column: 82, scope: !647)
!813 = !DILocation(line: 318, column: 68, scope: !647)
!814 = !DILocation(line: 318, column: 114, scope: !647, atomGroup: 29, atomRank: 3)
!815 = !DILocation(line: 318, column: 47, scope: !647, atomGroup: 29, atomRank: 2)
!816 = !DILocation(line: 318, column: 29, scope: !647)
!817 = !DILocation(line: 318, column: 13, scope: !647)
!818 = !DILocation(line: 318, column: 45, scope: !647, atomGroup: 29, atomRank: 1)
!819 = !DILocation(line: 319, column: 13, scope: !647)
!820 = !DILocation(line: 319, column: 40, scope: !647)
!821 = !DILocation(line: 319, column: 46, scope: !647, atomGroup: 30, atomRank: 1)
!822 = !DILocation(line: 320, column: 13, scope: !647)
!823 = !DILocation(line: 320, column: 40, scope: !647)
!824 = !DILocation(line: 320, column: 46, scope: !647, atomGroup: 31, atomRank: 1)
!825 = !DILocation(line: 321, column: 13, scope: !647)
!826 = !DILocation(line: 321, column: 40, scope: !647)
!827 = !DILocation(line: 321, column: 48, scope: !647, atomGroup: 32, atomRank: 1)
!828 = !DILocation(line: 324, column: 47, scope: !647)
!829 = !DILocation(line: 324, column: 59, scope: !647)
!830 = !DILocation(line: 324, column: 96, scope: !647)
!831 = !DILocation(line: 324, column: 84, scope: !647)
!832 = !DILocation(line: 324, column: 82, scope: !647)
!833 = !DILocation(line: 324, column: 68, scope: !647)
!834 = !DILocation(line: 324, column: 114, scope: !647, atomGroup: 33, atomRank: 3)
!835 = !DILocation(line: 324, column: 47, scope: !647, atomGroup: 33, atomRank: 2)
!836 = !DILocation(line: 324, column: 29, scope: !647)
!837 = !DILocation(line: 324, column: 13, scope: !647)
!838 = !DILocation(line: 324, column: 45, scope: !647, atomGroup: 33, atomRank: 1)
!839 = !DILocation(line: 0, scope: !751, inlinedAt: !840)
!840 = distinct !DILocation(line: 325, column: 17, scope: !841)
!841 = distinct !DILexicalBlock(scope: !647, file: !15, line: 325, column: 17)
!842 = !DILocation(line: 231, column: 11, scope: !758, inlinedAt: !840)
!843 = !DILocation(line: 231, column: 29, scope: !758, inlinedAt: !840)
!844 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !840)
!845 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !840, atomGroup: 1, atomRank: 2)
!846 = !DILocation(line: 231, column: 9, scope: !758, inlinedAt: !840, atomGroup: 1, atomRank: 1)
!847 = !DILocation(line: 325, column: 36, scope: !841)
!848 = !DILocation(line: 232, column: 13, scope: !765, inlinedAt: !840, atomGroup: 2, atomRank: 2)
!849 = !DILocation(line: 325, column: 17, scope: !841, atomGroup: 34, atomRank: 2)
!850 = !DILocation(line: 325, column: 17, scope: !841, atomGroup: 34, atomRank: 1)
!851 = !DILocation(line: 326, column: 24, scope: !852, atomGroup: 35, atomRank: 1)
!852 = distinct !DILexicalBlock(scope: !841, file: !15, line: 325, column: 43)
!853 = !DILocation(line: 327, column: 13, scope: !852)
!854 = !DILocation(line: 328, column: 27, scope: !647)
!855 = !DILocation(line: 328, column: 27, scope: !647, atomGroup: 36, atomRank: 2)
!856 = !DILocation(line: 329, column: 13, scope: !647, atomGroup: 37, atomRank: 1)
!857 = !DILocation(line: 331, column: 47, scope: !647)
!858 = !DILocation(line: 331, column: 59, scope: !647)
!859 = !DILocation(line: 331, column: 78, scope: !647)
!860 = !DILocation(line: 331, column: 96, scope: !647)
!861 = !DILocation(line: 331, column: 84, scope: !647)
!862 = !DILocation(line: 331, column: 82, scope: !647)
!863 = !DILocation(line: 331, column: 68, scope: !647)
!864 = !DILocation(line: 331, column: 114, scope: !647, atomGroup: 38, atomRank: 3)
!865 = !DILocation(line: 331, column: 47, scope: !647, atomGroup: 38, atomRank: 2)
!866 = !DILocation(line: 331, column: 29, scope: !647)
!867 = !DILocation(line: 331, column: 13, scope: !647)
!868 = !DILocation(line: 331, column: 45, scope: !647, atomGroup: 38, atomRank: 1)
!869 = !DILocation(line: 332, column: 13, scope: !647, atomGroup: 39, atomRank: 1)
!870 = !DILocation(line: 334, column: 24, scope: !647)
!871 = !DILocation(line: 334, column: 13, scope: !647)
!872 = !DILocation(line: 335, column: 24, scope: !647)
!873 = !DILocation(line: 335, column: 13, scope: !647)
!874 = !DILocation(line: 336, column: 24, scope: !647)
!875 = !DILocation(line: 336, column: 13, scope: !647)
!876 = !DILocation(line: 337, column: 20, scope: !647, atomGroup: 40, atomRank: 1)
!877 = !DILocation(line: 338, column: 47, scope: !647)
!878 = !DILocation(line: 338, column: 59, scope: !647)
!879 = !DILocation(line: 338, column: 78, scope: !647)
!880 = !DILocation(line: 338, column: 96, scope: !647)
!881 = !DILocation(line: 338, column: 84, scope: !647)
!882 = !DILocation(line: 338, column: 82, scope: !647)
!883 = !DILocation(line: 338, column: 68, scope: !647)
!884 = !DILocation(line: 338, column: 114, scope: !647, atomGroup: 41, atomRank: 3)
!885 = !DILocation(line: 338, column: 47, scope: !647, atomGroup: 41, atomRank: 2)
!886 = !DILocation(line: 338, column: 29, scope: !647)
!887 = !DILocation(line: 338, column: 13, scope: !647)
!888 = !DILocation(line: 338, column: 45, scope: !647, atomGroup: 41, atomRank: 1)
!889 = !DILocation(line: 339, column: 13, scope: !647)
!890 = !DILocation(line: 339, column: 40, scope: !647)
!891 = !DILocation(line: 339, column: 46, scope: !647, atomGroup: 42, atomRank: 1)
!892 = !DILocation(line: 340, column: 13, scope: !647)
!893 = !DILocation(line: 340, column: 40, scope: !647)
!894 = !DILocation(line: 340, column: 46, scope: !647, atomGroup: 43, atomRank: 1)
!895 = !DILocation(line: 341, column: 13, scope: !647)
!896 = !DILocation(line: 341, column: 40, scope: !647)
!897 = !DILocation(line: 341, column: 48, scope: !647, atomGroup: 44, atomRank: 1)
!898 = !DILocation(line: 344, column: 47, scope: !647)
!899 = !DILocation(line: 344, column: 59, scope: !647)
!900 = !DILocation(line: 344, column: 96, scope: !647)
!901 = !DILocation(line: 344, column: 84, scope: !647)
!902 = !DILocation(line: 344, column: 82, scope: !647)
!903 = !DILocation(line: 344, column: 68, scope: !647)
!904 = !DILocation(line: 344, column: 114, scope: !647, atomGroup: 45, atomRank: 3)
!905 = !DILocation(line: 344, column: 47, scope: !647, atomGroup: 45, atomRank: 2)
!906 = !DILocation(line: 344, column: 29, scope: !647)
!907 = !DILocation(line: 344, column: 13, scope: !647)
!908 = !DILocation(line: 344, column: 45, scope: !647, atomGroup: 45, atomRank: 1)
!909 = !DILocation(line: 0, scope: !751, inlinedAt: !910)
!910 = distinct !DILocation(line: 345, column: 17, scope: !911)
!911 = distinct !DILexicalBlock(scope: !647, file: !15, line: 345, column: 17)
!912 = !DILocation(line: 231, column: 11, scope: !758, inlinedAt: !910)
!913 = !DILocation(line: 231, column: 29, scope: !758, inlinedAt: !910)
!914 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !910)
!915 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !910, atomGroup: 1, atomRank: 2)
!916 = !DILocation(line: 231, column: 9, scope: !758, inlinedAt: !910, atomGroup: 1, atomRank: 1)
!917 = !DILocation(line: 345, column: 36, scope: !911)
!918 = !DILocation(line: 232, column: 13, scope: !765, inlinedAt: !910, atomGroup: 2, atomRank: 2)
!919 = !DILocation(line: 345, column: 17, scope: !911, atomGroup: 46, atomRank: 2)
!920 = !DILocation(line: 345, column: 17, scope: !911, atomGroup: 46, atomRank: 1)
!921 = !DILocation(line: 346, column: 24, scope: !922, atomGroup: 47, atomRank: 1)
!922 = distinct !DILexicalBlock(scope: !911, file: !15, line: 345, column: 43)
!923 = !DILocation(line: 347, column: 13, scope: !922)
!924 = !DILocation(line: 348, column: 27, scope: !647)
!925 = !DILocation(line: 348, column: 27, scope: !647, atomGroup: 48, atomRank: 2)
!926 = !DILocation(line: 349, column: 13, scope: !647, atomGroup: 49, atomRank: 1)
!927 = !DILocation(line: 351, column: 47, scope: !647)
!928 = !DILocation(line: 351, column: 59, scope: !647)
!929 = !DILocation(line: 351, column: 78, scope: !647)
!930 = !DILocation(line: 351, column: 96, scope: !647)
!931 = !DILocation(line: 351, column: 84, scope: !647)
!932 = !DILocation(line: 351, column: 82, scope: !647)
!933 = !DILocation(line: 351, column: 68, scope: !647)
!934 = !DILocation(line: 351, column: 114, scope: !647, atomGroup: 50, atomRank: 3)
!935 = !DILocation(line: 351, column: 47, scope: !647, atomGroup: 50, atomRank: 2)
!936 = !DILocation(line: 351, column: 29, scope: !647)
!937 = !DILocation(line: 351, column: 13, scope: !647)
!938 = !DILocation(line: 351, column: 45, scope: !647, atomGroup: 50, atomRank: 1)
!939 = !DILocation(line: 352, column: 19, scope: !940)
!940 = distinct !DILexicalBlock(scope: !647, file: !15, line: 352, column: 17)
!941 = !DILocation(line: 352, column: 37, scope: !940)
!942 = !DILocation(line: 352, column: 43, scope: !940)
!943 = !DILocation(line: 352, column: 43, scope: !940, atomGroup: 51, atomRank: 2)
!944 = !DILocation(line: 352, column: 17, scope: !940, atomGroup: 51, atomRank: 1)
!945 = !DILocation(line: 353, column: 31, scope: !946)
!946 = distinct !DILexicalBlock(scope: !947, file: !15, line: 353, column: 21)
!947 = distinct !DILexicalBlock(scope: !940, file: !15, line: 352, column: 53)
!948 = !DILocation(line: 353, column: 21, scope: !946)
!949 = !DILocation(line: 353, column: 21, scope: !946, atomGroup: 52, atomRank: 2)
!950 = !DILocation(line: 353, column: 21, scope: !946, atomGroup: 52, atomRank: 1)
!951 = !DILocation(line: 354, column: 21, scope: !952)
!952 = distinct !DILexicalBlock(scope: !946, file: !15, line: 353, column: 39)
!953 = !DILocation(line: 355, column: 17, scope: !952)
!954 = !DILocation(line: 358, column: 35, scope: !646)
!955 = !DILocation(line: 358, column: 41, scope: !646)
!956 = !DILocation(line: 358, column: 57, scope: !646, atomGroup: 53, atomRank: 2)
!957 = !DILocation(line: 0, scope: !646)
!958 = !DILocation(line: 361, column: 35, scope: !959, atomGroup: 54, atomRank: 2)
!959 = distinct !DILexicalBlock(scope: !646, file: !15, line: 361, column: 21)
!960 = !DILocation(line: 0, scope: !959)
!961 = !DILocation(line: 366, column: 32, scope: !646, atomGroup: 58, atomRank: 2)
!962 = !DILocation(line: 366, column: 25, scope: !646, atomGroup: 58, atomRank: 1)
!963 = !DILocation(line: 367, column: 29, scope: !646, atomGroup: 60, atomRank: 2)
!964 = !DILocation(line: 367, column: 21, scope: !646, atomGroup: 60, atomRank: 1)
!965 = !DILocation(line: 368, column: 56, scope: !646)
!966 = !DILocation(line: 368, column: 61, scope: !646)
!967 = !DILocation(line: 368, column: 41, scope: !646)
!968 = !DILocation(line: 368, column: 17, scope: !646)
!969 = !DILocation(line: 370, column: 13, scope: !647, atomGroup: 61, atomRank: 1)
!970 = !DILocation(line: 372, column: 13, scope: !647)
!971 = !DILocation(line: 373, column: 24, scope: !647)
!972 = !DILocation(line: 373, column: 13, scope: !647)
!973 = !DILocation(line: 374, column: 24, scope: !647)
!974 = !DILocation(line: 374, column: 13, scope: !647)
!975 = !DILocation(line: 375, column: 25, scope: !647)
!976 = !DILocation(line: 375, column: 37, scope: !647)
!977 = !DILocation(line: 375, column: 25, scope: !647, atomGroup: 62, atomRank: 3)
!978 = !DILocation(line: 375, column: 25, scope: !647, atomGroup: 62, atomRank: 2)
!979 = !DILocation(line: 375, column: 19, scope: !647)
!980 = !DILocation(line: 375, column: 23, scope: !647, atomGroup: 62, atomRank: 1)
!981 = !DILocation(line: 376, column: 20, scope: !647, atomGroup: 63, atomRank: 1)
!982 = !DILocation(line: 376, column: 13, scope: !647)
!983 = !DILocation(line: 379, column: 13, scope: !647)
!984 = !DILocation(line: 0, scope: !751, inlinedAt: !985)
!985 = distinct !DILocation(line: 380, column: 17, scope: !986)
!986 = distinct !DILexicalBlock(scope: !647, file: !15, line: 380, column: 17)
!987 = !DILocation(line: 231, column: 11, scope: !758, inlinedAt: !985)
!988 = !DILocation(line: 231, column: 29, scope: !758, inlinedAt: !985)
!989 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !985)
!990 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !985, atomGroup: 1, atomRank: 2)
!991 = !DILocation(line: 231, column: 9, scope: !758, inlinedAt: !985, atomGroup: 1, atomRank: 1)
!992 = !DILocation(line: 380, column: 36, scope: !986)
!993 = !DILocation(line: 232, column: 13, scope: !765, inlinedAt: !985, atomGroup: 2, atomRank: 2)
!994 = !DILocation(line: 380, column: 17, scope: !986, atomGroup: 64, atomRank: 2)
!995 = !DILocation(line: 380, column: 17, scope: !986, atomGroup: 64, atomRank: 1)
!996 = !DILocation(line: 381, column: 17, scope: !997)
!997 = distinct !DILexicalBlock(scope: !986, file: !15, line: 380, column: 43)
!998 = !DILocation(line: 381, column: 29, scope: !997)
!999 = !DILocation(line: 381, column: 44, scope: !997)
!1000 = !DILocation(line: 381, column: 44, scope: !997, atomGroup: 65, atomRank: 2)
!1001 = !DILocation(line: 381, column: 44, scope: !997, atomGroup: 65, atomRank: 1)
!1002 = !DILocation(line: 382, column: 29, scope: !997)
!1003 = !DILocation(line: 382, column: 41, scope: !997)
!1004 = !DILocation(line: 382, column: 29, scope: !997, atomGroup: 66, atomRank: 3)
!1005 = !DILocation(line: 382, column: 29, scope: !997, atomGroup: 66, atomRank: 2)
!1006 = !DILocation(line: 382, column: 23, scope: !997)
!1007 = !DILocation(line: 382, column: 27, scope: !997, atomGroup: 66, atomRank: 1)
!1008 = !DILocation(line: 383, column: 24, scope: !997, atomGroup: 67, atomRank: 1)
!1009 = !DILocation(line: 384, column: 13, scope: !997)
!1010 = !DILocation(line: 385, column: 27, scope: !647)
!1011 = !DILocation(line: 385, column: 27, scope: !647, atomGroup: 68, atomRank: 2)
!1012 = !DILocation(line: 386, column: 13, scope: !647, atomGroup: 69, atomRank: 1)
!1013 = !DILocation(line: 391, column: 24, scope: !647)
!1014 = !DILocation(line: 391, column: 13, scope: !647)
!1015 = !DILocation(line: 392, column: 21, scope: !647)
!1016 = !DILocation(line: 392, column: 21, scope: !647, atomGroup: 70, atomRank: 2)
!1017 = !DILocation(line: 392, column: 21, scope: !647, atomGroup: 70, atomRank: 1)
!1018 = !DILocation(line: 392, column: 13, scope: !647)
!1019 = !DILocation(line: 398, column: 13, scope: !647)
!1020 = !DILocation(line: 0, scope: !751, inlinedAt: !1021)
!1021 = distinct !DILocation(line: 399, column: 17, scope: !1022)
!1022 = distinct !DILexicalBlock(scope: !647, file: !15, line: 399, column: 17)
!1023 = !DILocation(line: 231, column: 11, scope: !758, inlinedAt: !1021)
!1024 = !DILocation(line: 231, column: 29, scope: !758, inlinedAt: !1021)
!1025 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1021)
!1026 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1021, atomGroup: 1, atomRank: 2)
!1027 = !DILocation(line: 231, column: 9, scope: !758, inlinedAt: !1021, atomGroup: 1, atomRank: 1)
!1028 = !DILocation(line: 399, column: 36, scope: !1022)
!1029 = !DILocation(line: 232, column: 13, scope: !765, inlinedAt: !1021, atomGroup: 2, atomRank: 2)
!1030 = !DILocation(line: 399, column: 17, scope: !1022, atomGroup: 71, atomRank: 2)
!1031 = !DILocation(line: 399, column: 17, scope: !1022, atomGroup: 71, atomRank: 1)
!1032 = !DILocation(line: 400, column: 17, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !1022, file: !15, line: 399, column: 43)
!1034 = !DILocation(line: 400, column: 29, scope: !1033)
!1035 = !DILocation(line: 400, column: 44, scope: !1033)
!1036 = !DILocation(line: 400, column: 44, scope: !1033, atomGroup: 72, atomRank: 2)
!1037 = !DILocation(line: 400, column: 44, scope: !1033, atomGroup: 72, atomRank: 1)
!1038 = !DILocation(line: 401, column: 29, scope: !1033)
!1039 = !DILocation(line: 401, column: 41, scope: !1033)
!1040 = !DILocation(line: 401, column: 29, scope: !1033, atomGroup: 73, atomRank: 3)
!1041 = !DILocation(line: 401, column: 29, scope: !1033, atomGroup: 73, atomRank: 2)
!1042 = !DILocation(line: 401, column: 23, scope: !1033)
!1043 = !DILocation(line: 401, column: 27, scope: !1033, atomGroup: 73, atomRank: 1)
!1044 = !DILocation(line: 402, column: 25, scope: !1033)
!1045 = !DILocation(line: 402, column: 25, scope: !1033, atomGroup: 74, atomRank: 2)
!1046 = !DILocation(line: 402, column: 25, scope: !1033, atomGroup: 74, atomRank: 1)
!1047 = !DILocation(line: 403, column: 28, scope: !1048, atomGroup: 75, atomRank: 2)
!1048 = distinct !DILexicalBlock(scope: !1033, file: !15, line: 403, column: 21)
!1049 = !DILocation(line: 403, column: 28, scope: !1048, atomGroup: 75, atomRank: 1)
!1050 = !DILocation(line: 404, column: 21, scope: !1051)
!1051 = distinct !DILexicalBlock(scope: !1048, file: !15, line: 403, column: 35)
!1052 = !DILocation(line: 404, column: 37, scope: !1051)
!1053 = !DILocation(line: 404, column: 48, scope: !1051, atomGroup: 76, atomRank: 1)
!1054 = !DILocation(line: 405, column: 17, scope: !1051)
!1055 = !DILocation(line: 412, column: 24, scope: !647)
!1056 = !DILocation(line: 412, column: 13, scope: !647)
!1057 = !DILocation(line: 413, column: 21, scope: !647)
!1058 = !DILocation(line: 413, column: 21, scope: !647, atomGroup: 78, atomRank: 2)
!1059 = !DILocation(line: 413, column: 21, scope: !647, atomGroup: 78, atomRank: 1)
!1060 = !DILocation(line: 413, column: 13, scope: !647)
!1061 = !DILocation(line: 419, column: 13, scope: !647)
!1062 = !DILocation(line: 0, scope: !751, inlinedAt: !1063)
!1063 = distinct !DILocation(line: 420, column: 17, scope: !1064)
!1064 = distinct !DILexicalBlock(scope: !647, file: !15, line: 420, column: 17)
!1065 = !DILocation(line: 231, column: 11, scope: !758, inlinedAt: !1063)
!1066 = !DILocation(line: 231, column: 29, scope: !758, inlinedAt: !1063)
!1067 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1063)
!1068 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1063, atomGroup: 1, atomRank: 2)
!1069 = !DILocation(line: 231, column: 9, scope: !758, inlinedAt: !1063, atomGroup: 1, atomRank: 1)
!1070 = !DILocation(line: 420, column: 36, scope: !1064)
!1071 = !DILocation(line: 232, column: 13, scope: !765, inlinedAt: !1063, atomGroup: 2, atomRank: 2)
!1072 = !DILocation(line: 420, column: 17, scope: !1064, atomGroup: 79, atomRank: 2)
!1073 = !DILocation(line: 420, column: 17, scope: !1064, atomGroup: 79, atomRank: 1)
!1074 = !DILocation(line: 421, column: 17, scope: !1075)
!1075 = distinct !DILexicalBlock(scope: !1064, file: !15, line: 420, column: 43)
!1076 = !DILocation(line: 421, column: 29, scope: !1075)
!1077 = !DILocation(line: 421, column: 44, scope: !1075)
!1078 = !DILocation(line: 421, column: 44, scope: !1075, atomGroup: 80, atomRank: 2)
!1079 = !DILocation(line: 421, column: 44, scope: !1075, atomGroup: 80, atomRank: 1)
!1080 = !DILocation(line: 422, column: 29, scope: !1075)
!1081 = !DILocation(line: 422, column: 41, scope: !1075)
!1082 = !DILocation(line: 422, column: 29, scope: !1075, atomGroup: 81, atomRank: 3)
!1083 = !DILocation(line: 422, column: 29, scope: !1075, atomGroup: 81, atomRank: 2)
!1084 = !DILocation(line: 422, column: 23, scope: !1075)
!1085 = !DILocation(line: 422, column: 27, scope: !1075, atomGroup: 81, atomRank: 1)
!1086 = !DILocation(line: 423, column: 25, scope: !1075)
!1087 = !DILocation(line: 423, column: 25, scope: !1075, atomGroup: 82, atomRank: 2)
!1088 = !DILocation(line: 423, column: 25, scope: !1075, atomGroup: 82, atomRank: 1)
!1089 = !DILocation(line: 424, column: 28, scope: !1090, atomGroup: 83, atomRank: 2)
!1090 = distinct !DILexicalBlock(scope: !1075, file: !15, line: 424, column: 21)
!1091 = !DILocation(line: 424, column: 28, scope: !1090, atomGroup: 83, atomRank: 1)
!1092 = !DILocation(line: 425, column: 28, scope: !1093, atomGroup: 84, atomRank: 1)
!1093 = distinct !DILexicalBlock(scope: !1090, file: !15, line: 424, column: 35)
!1094 = !DILocation(line: 426, column: 21, scope: !1093)
!1095 = !DILocation(line: 426, column: 37, scope: !1093)
!1096 = !DILocation(line: 426, column: 48, scope: !1093, atomGroup: 85, atomRank: 1)
!1097 = !DILocation(line: 427, column: 17, scope: !1093)
!1098 = !DILocation(line: 431, column: 24, scope: !647)
!1099 = !DILocation(line: 431, column: 13, scope: !647)
!1100 = !DILocation(line: 432, column: 21, scope: !647)
!1101 = !DILocation(line: 432, column: 21, scope: !647, atomGroup: 87, atomRank: 2)
!1102 = !DILocation(line: 432, column: 21, scope: !647, atomGroup: 87, atomRank: 1)
!1103 = !DILocation(line: 432, column: 13, scope: !647)
!1104 = !DILocation(line: 435, column: 13, scope: !647)
!1105 = !DILocation(line: 0, scope: !751, inlinedAt: !1106)
!1106 = distinct !DILocation(line: 436, column: 17, scope: !1107)
!1107 = distinct !DILexicalBlock(scope: !647, file: !15, line: 436, column: 17)
!1108 = !DILocation(line: 231, column: 11, scope: !758, inlinedAt: !1106)
!1109 = !DILocation(line: 231, column: 29, scope: !758, inlinedAt: !1106)
!1110 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1106)
!1111 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1106, atomGroup: 1, atomRank: 2)
!1112 = !DILocation(line: 231, column: 9, scope: !758, inlinedAt: !1106, atomGroup: 1, atomRank: 1)
!1113 = !DILocation(line: 436, column: 36, scope: !1107)
!1114 = !DILocation(line: 232, column: 13, scope: !765, inlinedAt: !1106, atomGroup: 2, atomRank: 2)
!1115 = !DILocation(line: 436, column: 17, scope: !1107, atomGroup: 88, atomRank: 2)
!1116 = !DILocation(line: 436, column: 17, scope: !1107, atomGroup: 88, atomRank: 1)
!1117 = !DILocation(line: 437, column: 24, scope: !1118, atomGroup: 89, atomRank: 1)
!1118 = distinct !DILexicalBlock(scope: !1107, file: !15, line: 436, column: 43)
!1119 = !DILocation(line: 438, column: 13, scope: !1118)
!1120 = !DILocation(line: 439, column: 27, scope: !647)
!1121 = !DILocation(line: 439, column: 27, scope: !647, atomGroup: 90, atomRank: 2)
!1122 = !DILocation(line: 440, column: 13, scope: !647, atomGroup: 91, atomRank: 1)
!1123 = !DILocation(line: 442, column: 13, scope: !647)
!1124 = !DILocation(line: 443, column: 13, scope: !647)
!1125 = !DILocation(line: 444, column: 13, scope: !647)
!1126 = !DILocation(line: 445, column: 13, scope: !647)
!1127 = !DILocation(line: 446, column: 13, scope: !647)
!1128 = !DILocation(line: 447, column: 13, scope: !647)
!1129 = !DILocation(line: 447, column: 29, scope: !647)
!1130 = !DILocation(line: 447, column: 40, scope: !647, atomGroup: 92, atomRank: 1)
!1131 = !DILocation(line: 448, column: 20, scope: !647, atomGroup: 93, atomRank: 1)
!1132 = !DILocation(line: 449, column: 13, scope: !647, atomGroup: 94, atomRank: 1)
!1133 = !DILocation(line: 453, column: 13, scope: !647)
!1134 = !DILocation(line: 454, column: 13, scope: !647)
!1135 = !DILocation(line: 455, column: 13, scope: !647)
!1136 = !DILocation(line: 456, column: 13, scope: !647)
!1137 = !DILocation(line: 457, column: 13, scope: !647)
!1138 = !DILocation(line: 458, column: 13, scope: !647)
!1139 = !DILocation(line: 458, column: 29, scope: !647)
!1140 = !DILocation(line: 458, column: 40, scope: !647, atomGroup: 95, atomRank: 1)
!1141 = !DILocation(line: 459, column: 20, scope: !647, atomGroup: 96, atomRank: 1)
!1142 = !DILocation(line: 460, column: 13, scope: !647, atomGroup: 97, atomRank: 1)
!1143 = !DILocation(line: 462, column: 9, scope: !653)
!1144 = !DILocation(line: 462, column: 25, scope: !653)
!1145 = !DILocation(line: 462, column: 36, scope: !653, atomGroup: 98, atomRank: 2)
!1146 = !DILocation(line: 462, column: 36, scope: !653, atomGroup: 98, atomRank: 1)
!1147 = !DILocation(line: 463, column: 51, scope: !1148)
!1148 = distinct !DILexicalBlock(scope: !653, file: !15, line: 462, column: 43)
!1149 = !DILocation(line: 463, column: 76, scope: !1148)
!1150 = !DILocation(line: 463, column: 60, scope: !1148)
!1151 = !DILocation(line: 463, column: 87, scope: !1148)
!1152 = !DILocation(line: 463, column: 39, scope: !1148)
!1153 = !DILocation(line: 463, column: 38, scope: !1148)
!1154 = !DILocation(line: 463, column: 94, scope: !1148)
!1155 = !DILocation(line: 463, column: 9, scope: !1148)
!1156 = !DILocation(line: 464, column: 5, scope: !1148)
!1157 = !DILocation(line: 462, column: 21, scope: !653)
!1158 = !DILocation(line: 464, column: 22, scope: !652, atomGroup: 99, atomRank: 2)
!1159 = !DILocation(line: 0, scope: !652)
!1160 = !DILocation(line: 464, column: 22, scope: !652, atomGroup: 99, atomRank: 1)
!1161 = !DILocation(line: 465, column: 9, scope: !1162)
!1162 = distinct !DILexicalBlock(scope: !652, file: !15, line: 464, column: 28)
!1163 = !DILocation(line: 466, column: 9, scope: !1162)
!1164 = !DILocation(line: 467, column: 5, scope: !1162)
!1165 = !DILocation(line: 468, column: 78, scope: !651)
!1166 = !DILocation(line: 468, column: 9, scope: !651)
!1167 = !DILocation(line: 469, column: 9, scope: !651)
!1168 = !DILocation(line: 470, column: 36, scope: !650)
!1169 = !DILocation(line: 470, column: 48, scope: !650)
!1170 = !DILocation(line: 470, column: 56, scope: !650)
!1171 = !DILocation(line: 470, column: 72, scope: !650)
!1172 = !DILocation(line: 470, column: 34, scope: !650, atomGroup: 100, atomRank: 2)
!1173 = !DILocation(line: 0, scope: !650)
!1174 = !DILocation(line: 470, column: 119, scope: !650)
!1175 = !DILocation(line: 471, column: 9, scope: !651)
!1176 = !DILocation(line: 472, column: 34, scope: !651)
!1177 = !DILocation(line: 472, column: 46, scope: !651)
!1178 = !DILocation(line: 472, column: 67, scope: !651)
!1179 = !DILocation(line: 472, column: 55, scope: !651)
!1180 = !DILocation(line: 472, column: 51, scope: !651)
!1181 = !DILocation(line: 472, column: 9, scope: !651)
!1182 = !DILocation(line: 473, column: 9, scope: !651)
!1183 = !DILocation(line: 474, column: 36, scope: !656)
!1184 = !DILocation(line: 474, column: 48, scope: !656)
!1185 = !DILocation(line: 474, column: 56, scope: !656)
!1186 = !DILocation(line: 474, column: 34, scope: !656)
!1187 = !DILocation(line: 474, column: 34, scope: !656, atomGroup: 102, atomRank: 2)
!1188 = !DILocation(line: 0, scope: !656)
!1189 = !DILocation(line: 474, column: 115, scope: !656)
!1190 = !DILocation(line: 475, column: 9, scope: !651)
!1191 = !DILocation(line: 477, column: 28, scope: !1192)
!1192 = distinct !DILexicalBlock(scope: !624, file: !15, line: 477, column: 9)
!1193 = !DILocation(line: 0, scope: !751, inlinedAt: !1194)
!1194 = distinct !DILocation(line: 477, column: 9, scope: !1192)
!1195 = !DILocation(line: 231, column: 11, scope: !758, inlinedAt: !1194)
!1196 = !DILocation(line: 231, column: 29, scope: !758, inlinedAt: !1194)
!1197 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1194)
!1198 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1194, atomGroup: 1, atomRank: 2)
!1199 = !DILocation(line: 231, column: 9, scope: !758, inlinedAt: !1194, atomGroup: 1, atomRank: 1)
!1200 = !DILocation(line: 232, column: 13, scope: !765, inlinedAt: !1194, atomGroup: 2, atomRank: 2)
!1201 = !DILocation(line: 477, column: 9, scope: !1192, atomGroup: 104, atomRank: 2)
!1202 = !DILocation(line: 477, column: 9, scope: !1192, atomGroup: 104, atomRank: 1)
!1203 = !DILocation(line: 478, column: 20, scope: !1204)
!1204 = distinct !DILexicalBlock(scope: !1205, file: !15, line: 478, column: 13)
!1205 = distinct !DILexicalBlock(scope: !1192, file: !15, line: 477, column: 36)
!1206 = !DILocation(line: 478, column: 26, scope: !1204, atomGroup: 105, atomRank: 2)
!1207 = !DILocation(line: 478, column: 26, scope: !1204, atomGroup: 105, atomRank: 1)
!1208 = !DILocation(line: 479, column: 13, scope: !1209)
!1209 = distinct !DILexicalBlock(scope: !1204, file: !15, line: 478, column: 44)
!1210 = !DILocation(line: 480, column: 9, scope: !1209)
!1211 = !DILocation(line: 480, column: 33, scope: !1212, atomGroup: 106, atomRank: 2)
!1212 = distinct !DILexicalBlock(scope: !1204, file: !15, line: 480, column: 20)
!1213 = !DILocation(line: 480, column: 33, scope: !1212, atomGroup: 106, atomRank: 1)
!1214 = !DILocation(line: 481, column: 13, scope: !1215)
!1215 = distinct !DILexicalBlock(scope: !1212, file: !15, line: 480, column: 44)
!1216 = !DILocation(line: 482, column: 9, scope: !1215)
!1217 = !DILocation(line: 484, column: 16, scope: !624)
!1218 = !DILocation(line: 484, column: 22, scope: !624)
!1219 = !DILocation(line: 484, column: 38, scope: !624, atomGroup: 107, atomRank: 2)
!1220 = !DILocation(line: 485, column: 9, scope: !1221)
!1221 = distinct !DILexicalBlock(scope: !624, file: !15, line: 485, column: 9)
!1222 = !DILocation(line: 485, column: 25, scope: !1221)
!1223 = !DILocation(line: 485, column: 36, scope: !1221, atomGroup: 108, atomRank: 2)
!1224 = !DILocation(line: 485, column: 36, scope: !1221, atomGroup: 108, atomRank: 1)
!1225 = !DILocation(line: 488, column: 5, scope: !624)
!1226 = !DILocation(line: 489, column: 10, scope: !624)
!1227 = !DILocation(line: 489, column: 26, scope: !624)
!1228 = !DILocation(line: 489, column: 37, scope: !624)
!1229 = !DILocation(line: 489, column: 9, scope: !624, atomGroup: 110, atomRank: 2)
!1230 = !DILocation(line: 490, column: 5, scope: !624)
!1231 = !DILocation(line: 491, column: 59, scope: !624)
!1232 = !DILocation(line: 491, column: 48, scope: !624)
!1233 = !DILocation(line: 491, column: 5, scope: !624)
!1234 = !DILocation(line: 492, column: 5, scope: !624)
!1235 = !DILocation(line: 493, column: 5, scope: !624)
!1236 = !DILocation(line: 495, column: 27, scope: !659)
!1237 = !DILocation(line: 495, column: 33, scope: !659)
!1238 = !DILocation(line: 495, column: 49, scope: !659, atomGroup: 111, atomRank: 2)
!1239 = !DILocation(line: 0, scope: !659)
!1240 = !DILocation(line: 498, column: 18, scope: !1241, atomGroup: 112, atomRank: 2)
!1241 = distinct !DILexicalBlock(scope: !659, file: !15, line: 498, column: 13)
!1242 = !DILocation(line: 498, column: 18, scope: !1241, atomGroup: 112, atomRank: 1)
!1243 = !DILocation(line: 501, column: 29, scope: !659, atomGroup: 115, atomRank: 2)
!1244 = !DILocation(line: 501, column: 22, scope: !659, atomGroup: 115, atomRank: 1)
!1245 = !DILocation(line: 501, column: 19, scope: !659, atomGroup: 114, atomRank: 2)
!1246 = !DILocation(line: 502, column: 59, scope: !659)
!1247 = !DILocation(line: 502, column: 52, scope: !659)
!1248 = !DILocation(line: 502, column: 9, scope: !659)
!1249 = !DILocation(line: 504, column: 30, scope: !662)
!1250 = !DILocation(line: 504, column: 46, scope: !662)
!1251 = !DILocation(line: 504, column: 69, scope: !662)
!1252 = !DILocation(line: 504, column: 57, scope: !662, atomGroup: 116, atomRank: 2)
!1253 = !DILocation(line: 0, scope: !662)
!1254 = !DILocation(line: 504, column: 116, scope: !662)
!1255 = !DILocation(line: 505, column: 30, scope: !665)
!1256 = !DILocation(line: 505, column: 46, scope: !665)
!1257 = !DILocation(line: 505, column: 69, scope: !665)
!1258 = !DILocation(line: 505, column: 57, scope: !665, atomGroup: 118, atomRank: 2)
!1259 = !DILocation(line: 0, scope: !665)
!1260 = !DILocation(line: 505, column: 117, scope: !665)
!1261 = !DILocation(line: 506, column: 5, scope: !624)
!1262 = !DILocation(line: 507, column: 1, scope: !624, atomGroup: 120, atomRank: 1)
!1263 = !DISubprogram(name: "HudSprite_InitTex", scope: !15, file: !15, line: 71, type: !1264, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1264 = !DISubroutineType(types: !1265)
!1265 = !{null, !457, !1266, !5, !5}
!1266 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 64)
!1267 = !DISubprogram(name: "HudSprite_Move", scope: !15, file: !15, line: 68, type: !589, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1268 = !DISubprogram(name: "HudNode_Show", scope: !15, file: !15, line: 74, type: !1269, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1269 = !DISubroutineType(types: !1270)
!1270 = !{null, !209, !5}
!1271 = !DISubprogram(name: "HudSprite_Show", scope: !15, file: !15, line: 48, type: !1272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1272 = !DISubroutineType(types: !1273)
!1273 = !{null, !457, !5}
!1274 = !DISubprogram(name: "Ramp_Start", scope: !131, file: !131, line: 40, type: !1275, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1275 = !DISubroutineType(types: !1276)
!1276 = !{null, !395, !89, !89, !89}
!1277 = !DISubprogram(name: "Port_HudSwap", scope: !15, file: !15, line: 53, type: !1278, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1278 = !DISubroutineType(types: !1279)
!1279 = !{!7}
!1280 = !DISubprogram(name: "HudSprite_Scale", scope: !15, file: !15, line: 69, type: !1281, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1281 = !DISubroutineType(types: !1282)
!1282 = !{null, !457, !89, !89}
!1283 = !DISubprogram(name: "HudSprite_SetColor", scope: !15, file: !15, line: 67, type: !592, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1284 = !DISubprogram(name: "HudSprite_SetMirror", scope: !15, file: !15, line: 63, type: !1272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1285 = distinct !DISubprogram(name: "HudPrompt_UpdateCue", scope: !15, file: !15, line: 519, type: !414, scopeLine: 519, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1286, keyInstructions: true)
!1286 = !{!1287, !1288, !1289, !1290, !1291, !1292, !1293, !1294, !1295, !1296, !1297}
!1287 = !DILocalVariable(name: "ramp", scope: !1285, file: !15, line: 520, type: !636)
!1288 = !DILocalVariable(name: "state", scope: !1285, file: !15, line: 521, type: !639)
!1289 = !DILocalVariable(name: "alpha", scope: !1285, file: !15, line: 522, type: !89)
!1290 = !DILocalVariable(name: "side", scope: !1285, file: !15, line: 523, type: !5)
!1291 = !DILocalVariable(name: "icon", scope: !1285, file: !15, line: 524, type: !56)
!1292 = !DILocalVariable(name: "base", scope: !1285, file: !15, line: 525, type: !56)
!1293 = !DILocalVariable(name: "status", scope: !1285, file: !15, line: 526, type: !639)
!1294 = !DILocalVariable(name: "type", scope: !1285, file: !15, line: 527, type: !5)
!1295 = !DILocalVariable(name: "pulse", scope: !1285, file: !15, line: 528, type: !636)
!1296 = !DILocalVariable(name: "def", scope: !1285, file: !15, line: 529, type: !111)
!1297 = !DILocalVariable(name: "s", scope: !1285, file: !15, line: 530, type: !89)
!1298 = !DILocation(line: 520, column: 35, scope: !1285)
!1299 = !DILocation(line: 520, column: 47, scope: !1285, atomGroup: 1, atomRank: 2)
!1300 = !DILocation(line: 0, scope: !1285)
!1301 = !DILocation(line: 521, column: 47, scope: !1285, atomGroup: 2, atomRank: 2)
!1302 = !DILocation(line: 523, column: 28, scope: !1285)
!1303 = !DILocation(line: 523, column: 28, scope: !1285, atomGroup: 4, atomRank: 2)
!1304 = !DILocation(line: 524, column: 53, scope: !1285)
!1305 = !DILocation(line: 524, column: 41, scope: !1285, atomGroup: 5, atomRank: 2)
!1306 = !DILocation(line: 525, column: 41, scope: !1285, atomGroup: 6, atomRank: 2)
!1307 = !DILocation(line: 526, column: 36, scope: !1285)
!1308 = !DILocation(line: 526, column: 47, scope: !1285, atomGroup: 7, atomRank: 3)
!1309 = !DILocation(line: 526, column: 35, scope: !1285, atomGroup: 7, atomRank: 2)
!1310 = !DILocation(line: 527, column: 16, scope: !1285, atomGroup: 8, atomRank: 2)
!1311 = !DILocation(line: 528, column: 48, scope: !1285, atomGroup: 9, atomRank: 2)
!1312 = !DILocation(line: 532, column: 14, scope: !1313, atomGroup: 10, atomRank: 2)
!1313 = distinct !DILexicalBlock(scope: !1285, file: !15, line: 532, column: 9)
!1314 = !DILocation(line: 532, column: 14, scope: !1313, atomGroup: 10, atomRank: 1)
!1315 = !DILocation(line: 533, column: 16, scope: !1316)
!1316 = distinct !DILexicalBlock(scope: !1313, file: !15, line: 532, column: 20)
!1317 = !DILocation(line: 533, column: 16, scope: !1316, atomGroup: 11, atomRank: 2)
!1318 = !DILocation(line: 534, column: 5, scope: !1316)
!1319 = !DILocation(line: 535, column: 14, scope: !1320, atomGroup: 12, atomRank: 2)
!1320 = distinct !DILexicalBlock(scope: !1285, file: !15, line: 535, column: 9)
!1321 = !DILocation(line: 535, column: 14, scope: !1320, atomGroup: 12, atomRank: 1)
!1322 = !DILocation(line: 538, column: 12, scope: !1285)
!1323 = !DILocation(line: 538, column: 12, scope: !1285, atomGroup: 14, atomRank: 3)
!1324 = !DILocation(line: 538, column: 11, scope: !1285, atomGroup: 14, atomRank: 2)
!1325 = !DILocation(line: 539, column: 23, scope: !1285)
!1326 = !DILocation(line: 539, column: 41, scope: !1285)
!1327 = !DILocation(line: 539, column: 29, scope: !1285)
!1328 = !DILocation(line: 539, column: 55, scope: !1285)
!1329 = !DILocation(line: 539, column: 50, scope: !1285)
!1330 = !DILocation(line: 539, column: 5, scope: !1285)
!1331 = !DILocation(line: 540, column: 39, scope: !1285)
!1332 = !DILocation(line: 540, column: 34, scope: !1285)
!1333 = !DILocation(line: 540, column: 45, scope: !1285)
!1334 = !DILocation(line: 540, column: 58, scope: !1285)
!1335 = !DILocation(line: 540, column: 52, scope: !1285)
!1336 = !DILocation(line: 540, column: 33, scope: !1285)
!1337 = !DILocation(line: 540, column: 5, scope: !1285)
!1338 = !DILocation(line: 541, column: 37, scope: !1285)
!1339 = !DILocation(line: 541, column: 32, scope: !1285)
!1340 = !DILocation(line: 541, column: 43, scope: !1285)
!1341 = !DILocation(line: 541, column: 56, scope: !1285)
!1342 = !DILocation(line: 541, column: 50, scope: !1285)
!1343 = !DILocation(line: 541, column: 31, scope: !1285, atomGroup: 16, atomRank: 1)
!1344 = !DILocation(line: 541, column: 5, scope: !1285)
!1345 = !DILocation(line: 542, column: 5, scope: !1285)
!1346 = !DILocation(line: 543, column: 23, scope: !1285)
!1347 = !DILocation(line: 543, column: 29, scope: !1285)
!1348 = !DILocation(line: 543, column: 41, scope: !1285)
!1349 = !DILocation(line: 543, column: 5, scope: !1285)
!1350 = !DILocation(line: 544, column: 5, scope: !1285)
!1351 = !DILocation(line: 545, column: 5, scope: !1285)
!1352 = !DILocation(line: 546, column: 5, scope: !1285)
!1353 = !DILocation(line: 547, column: 13, scope: !1285, atomGroup: 17, atomRank: 2)
!1354 = !DILocation(line: 547, column: 5, scope: !1285, atomGroup: 17, atomRank: 1)
!1355 = !DILocation(line: 549, column: 24, scope: !1356)
!1356 = distinct !DILexicalBlock(scope: !1285, file: !15, line: 547, column: 21)
!1357 = !DILocation(line: 549, column: 13, scope: !1356)
!1358 = !DILocation(line: 550, column: 24, scope: !1356)
!1359 = !DILocation(line: 550, column: 13, scope: !1356)
!1360 = !DILocation(line: 551, column: 20, scope: !1356, atomGroup: 18, atomRank: 1)
!1361 = !DILocation(line: 551, column: 13, scope: !1356)
!1362 = !DILocation(line: 0, scope: !751, inlinedAt: !1363)
!1363 = distinct !DILocation(line: 554, column: 17, scope: !1364)
!1364 = distinct !DILexicalBlock(scope: !1356, file: !15, line: 554, column: 17)
!1365 = !DILocation(line: 231, column: 11, scope: !758, inlinedAt: !1363)
!1366 = !DILocation(line: 231, column: 29, scope: !758, inlinedAt: !1363)
!1367 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1363)
!1368 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1363, atomGroup: 1, atomRank: 2)
!1369 = !DILocation(line: 231, column: 9, scope: !758, inlinedAt: !1363, atomGroup: 1, atomRank: 1)
!1370 = !DILocation(line: 554, column: 36, scope: !1364)
!1371 = !DILocation(line: 232, column: 13, scope: !765, inlinedAt: !1363, atomGroup: 2, atomRank: 2)
!1372 = !DILocation(line: 554, column: 17, scope: !1364, atomGroup: 19, atomRank: 2)
!1373 = !DILocation(line: 554, column: 17, scope: !1364, atomGroup: 19, atomRank: 1)
!1374 = !DILocation(line: 555, column: 24, scope: !1375, atomGroup: 20, atomRank: 1)
!1375 = distinct !DILexicalBlock(scope: !1364, file: !15, line: 554, column: 43)
!1376 = !DILocation(line: 556, column: 13, scope: !1375)
!1377 = !DILocation(line: 557, column: 27, scope: !1356)
!1378 = !DILocation(line: 557, column: 27, scope: !1356, atomGroup: 21, atomRank: 2)
!1379 = !DILocation(line: 558, column: 13, scope: !1356, atomGroup: 22, atomRank: 1)
!1380 = !DILocation(line: 0, scope: !751, inlinedAt: !1381)
!1381 = distinct !DILocation(line: 562, column: 17, scope: !1382)
!1382 = distinct !DILexicalBlock(scope: !1356, file: !15, line: 562, column: 17)
!1383 = !DILocation(line: 231, column: 11, scope: !758, inlinedAt: !1381)
!1384 = !DILocation(line: 231, column: 29, scope: !758, inlinedAt: !1381)
!1385 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1381)
!1386 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1381, atomGroup: 1, atomRank: 2)
!1387 = !DILocation(line: 231, column: 9, scope: !758, inlinedAt: !1381, atomGroup: 1, atomRank: 1)
!1388 = !DILocation(line: 562, column: 36, scope: !1382)
!1389 = !DILocation(line: 232, column: 13, scope: !765, inlinedAt: !1381, atomGroup: 2, atomRank: 2)
!1390 = !DILocation(line: 562, column: 17, scope: !1382, atomGroup: 23, atomRank: 2)
!1391 = !DILocation(line: 562, column: 17, scope: !1382, atomGroup: 23, atomRank: 1)
!1392 = !DILocation(line: 563, column: 24, scope: !1393, atomGroup: 24, atomRank: 1)
!1393 = distinct !DILexicalBlock(scope: !1382, file: !15, line: 562, column: 43)
!1394 = !DILocation(line: 564, column: 13, scope: !1393)
!1395 = !DILocation(line: 565, column: 27, scope: !1356)
!1396 = !DILocation(line: 565, column: 27, scope: !1356, atomGroup: 25, atomRank: 2)
!1397 = !DILocation(line: 566, column: 13, scope: !1356, atomGroup: 26, atomRank: 1)
!1398 = !DILocation(line: 569, column: 13, scope: !1356)
!1399 = !DILocation(line: 570, column: 13, scope: !1356)
!1400 = !DILocation(line: 571, column: 20, scope: !1356, atomGroup: 27, atomRank: 1)
!1401 = !DILocation(line: 572, column: 13, scope: !1356, atomGroup: 28, atomRank: 1)
!1402 = !DILocation(line: 574, column: 28, scope: !1403)
!1403 = distinct !DILexicalBlock(scope: !1285, file: !15, line: 574, column: 9)
!1404 = !DILocation(line: 0, scope: !751, inlinedAt: !1405)
!1405 = distinct !DILocation(line: 574, column: 9, scope: !1403)
!1406 = !DILocation(line: 231, column: 11, scope: !758, inlinedAt: !1405)
!1407 = !DILocation(line: 231, column: 29, scope: !758, inlinedAt: !1405)
!1408 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1405)
!1409 = !DILocation(line: 231, column: 35, scope: !758, inlinedAt: !1405, atomGroup: 1, atomRank: 2)
!1410 = !DILocation(line: 231, column: 9, scope: !758, inlinedAt: !1405, atomGroup: 1, atomRank: 1)
!1411 = !DILocation(line: 232, column: 13, scope: !765, inlinedAt: !1405, atomGroup: 2, atomRank: 2)
!1412 = !DILocation(line: 574, column: 9, scope: !1403, atomGroup: 29, atomRank: 2)
!1413 = !DILocation(line: 574, column: 9, scope: !1403, atomGroup: 29, atomRank: 1)
!1414 = !DILocation(line: 575, column: 20, scope: !1415)
!1415 = distinct !DILexicalBlock(scope: !1416, file: !15, line: 575, column: 13)
!1416 = distinct !DILexicalBlock(scope: !1403, file: !15, line: 574, column: 36)
!1417 = !DILocation(line: 575, column: 26, scope: !1415, atomGroup: 30, atomRank: 2)
!1418 = !DILocation(line: 575, column: 26, scope: !1415, atomGroup: 30, atomRank: 1)
!1419 = !DILocation(line: 576, column: 13, scope: !1420)
!1420 = distinct !DILexicalBlock(scope: !1415, file: !15, line: 575, column: 44)
!1421 = !DILocation(line: 577, column: 9, scope: !1420)
!1422 = !DILocation(line: 577, column: 33, scope: !1423, atomGroup: 31, atomRank: 2)
!1423 = distinct !DILexicalBlock(scope: !1415, file: !15, line: 577, column: 20)
!1424 = !DILocation(line: 577, column: 33, scope: !1423, atomGroup: 31, atomRank: 1)
!1425 = !DILocation(line: 578, column: 13, scope: !1426)
!1426 = distinct !DILexicalBlock(scope: !1423, file: !15, line: 577, column: 44)
!1427 = !DILocation(line: 579, column: 9, scope: !1426)
!1428 = !DILocation(line: 581, column: 9, scope: !1429)
!1429 = distinct !DILexicalBlock(scope: !1285, file: !15, line: 581, column: 9)
!1430 = !DILocation(line: 581, column: 21, scope: !1429)
!1431 = !DILocation(line: 581, column: 9, scope: !1429, atomGroup: 32, atomRank: 2)
!1432 = !DILocation(line: 581, column: 9, scope: !1429, atomGroup: 32, atomRank: 1)
!1433 = !DILocation(line: 584, column: 21, scope: !1434)
!1434 = distinct !DILexicalBlock(scope: !1429, file: !15, line: 583, column: 12)
!1435 = !DILocation(line: 584, column: 27, scope: !1434)
!1436 = !DILocation(line: 584, column: 43, scope: !1434)
!1437 = !DILocation(line: 584, column: 60, scope: !1434, atomGroup: 34, atomRank: 2)
!1438 = !DILocation(line: 0, scope: !1429)
!1439 = !DILocation(line: 586, column: 5, scope: !1285)
!1440 = !DILocation(line: 587, column: 5, scope: !1285)
!1441 = !DILocation(line: 588, column: 5, scope: !1285)
!1442 = !DILocation(line: 589, column: 9, scope: !1443)
!1443 = distinct !DILexicalBlock(scope: !1285, file: !15, line: 589, column: 9)
!1444 = !DILocation(line: 589, column: 21, scope: !1443)
!1445 = !DILocation(line: 589, column: 9, scope: !1443, atomGroup: 35, atomRank: 2)
!1446 = !DILocation(line: 589, column: 9, scope: !1443, atomGroup: 35, atomRank: 1)
!1447 = !DILocation(line: 592, column: 59, scope: !1285)
!1448 = !DILocation(line: 592, column: 48, scope: !1285)
!1449 = !DILocation(line: 592, column: 5, scope: !1285)
!1450 = !DILocation(line: 593, column: 5, scope: !1285)
!1451 = !DILocation(line: 594, column: 5, scope: !1285)
!1452 = !DILocation(line: 595, column: 1, scope: !1285)
!1453 = !DILocation(line: 595, column: 1, scope: !1285, atomGroup: 37, atomRank: 1)
!1454 = distinct !DISubprogram(name: "HudPrompt_DrawButton", scope: !15, file: !15, line: 610, type: !414, scopeLine: 610, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1455, keyInstructions: true)
!1455 = !{!1456, !1457, !1459, !1460, !1461, !1464, !1465, !1466, !1467}
!1456 = !DILocalVariable(name: "icon", scope: !1454, file: !15, line: 611, type: !56)
!1457 = !DILocalVariable(name: "side", scope: !1458, file: !15, line: 617, type: !5)
!1458 = distinct !DILexicalBlock(scope: !1454, file: !15, line: 614, column: 5)
!1459 = !DILocalVariable(name: "kind", scope: !1458, file: !15, line: 617, type: !5)
!1460 = !DILocalVariable(name: "active", scope: !1458, file: !15, line: 618, type: !56)
!1461 = !DILocalVariable(name: "__r2l9", scope: !1462, file: !15, line: 620, type: !5)
!1462 = distinct !DILexicalBlock(scope: !1463, file: !15, line: 620, column: 14)
!1463 = distinct !DILexicalBlock(scope: !1458, file: !15, line: 619, column: 13)
!1464 = !DILocalVariable(name: "__r2l10", scope: !1462, file: !15, line: 620, type: !5)
!1465 = !DILocalVariable(name: "__r2l11", scope: !1462, file: !15, line: 620, type: !7)
!1466 = !DILocalVariable(name: "__r2l12", scope: !1462, file: !15, line: 620, type: !5)
!1467 = !DILocalVariable(name: "__r2l13", scope: !1462, file: !15, line: 620, type: !7)
!1468 = !DILocation(line: 617, column: 18, scope: !1458)
!1469 = !DILocation(line: 617, column: 30, scope: !1458)
!1470 = !DILocation(line: 617, column: 30, scope: !1458, atomGroup: 1, atomRank: 2)
!1471 = !DILocation(line: 0, scope: !1458)
!1472 = !DILocation(line: 617, column: 57, scope: !1458)
!1473 = !DILocation(line: 617, column: 41, scope: !1458)
!1474 = !DILocation(line: 617, column: 41, scope: !1458, atomGroup: 2, atomRank: 2)
!1475 = !DILocation(line: 618, column: 57, scope: !1458)
!1476 = !DILocation(line: 618, column: 45, scope: !1458, atomGroup: 3, atomRank: 2)
!1477 = !DILocation(line: 619, column: 14, scope: !1463)
!1478 = !DILocation(line: 619, column: 14, scope: !1463, atomGroup: 4, atomRank: 2)
!1479 = !DILocation(line: 105, column: 13, scope: !413, inlinedAt: !1480)
!1480 = distinct !DILocation(line: 623, column: 5, scope: !1454)
!1481 = !DILocation(line: 619, column: 37, scope: !1463, atomGroup: 4, atomRank: 1)
!1482 = !DILocation(line: 619, column: 53, scope: !1463)
!1483 = !DILocation(line: 619, column: 41, scope: !1463)
!1484 = !DILocation(line: 619, column: 41, scope: !1463, atomGroup: 5, atomRank: 2)
!1485 = !DILocation(line: 619, column: 68, scope: !1463, atomGroup: 5, atomRank: 1)
!1486 = !DILocation(line: 620, column: 38, scope: !1462)
!1487 = !DILocation(line: 620, column: 38, scope: !1462, atomGroup: 8, atomRank: 2)
!1488 = !DILocation(line: 0, scope: !1462)
!1489 = !DILocation(line: 620, column: 96, scope: !1462)
!1490 = !DILocation(line: 620, column: 123, scope: !1462)
!1491 = !DILocation(line: 620, column: 128, scope: !1462, atomGroup: 9, atomRank: 3)
!1492 = !DILocation(line: 620, column: 90, scope: !1462, atomGroup: 9, atomRank: 2)
!1493 = !DILocation(line: 620, column: 178, scope: !1462)
!1494 = !DILocation(line: 620, column: 183, scope: !1462)
!1495 = !DILocation(line: 620, column: 183, scope: !1462, atomGroup: 11, atomRank: 2)
!1496 = !DILocation(line: 620, column: 169, scope: !1462, atomGroup: 11, atomRank: 1)
!1497 = !DILocation(line: 620, column: 197, scope: !1462)
!1498 = !DILocation(line: 620, column: 189, scope: !1462)
!1499 = !DILocation(line: 620, column: 198, scope: !1462)
!1500 = !DILocation(line: 620, column: 169, scope: !1462)
!1501 = !DILocation(line: 620, column: 169, scope: !1462, atomGroup: 10, atomRank: 2)
!1502 = !DILocation(line: 620, column: 266, scope: !1462)
!1503 = !DILocation(line: 620, column: 264, scope: !1462, atomGroup: 13, atomRank: 2)
!1504 = !DILocation(line: 620, column: 284, scope: !1462)
!1505 = !DILocation(line: 620, column: 13, scope: !1463, atomGroup: 14, atomRank: 2)
!1506 = !DILocation(line: 619, column: 91, scope: !1463, atomGroup: 14, atomRank: 1)
!1507 = !DILocation(line: 105, column: 25, scope: !413, inlinedAt: !1480)
!1508 = !DILocation(line: 105, column: 34, scope: !413, inlinedAt: !1480, atomGroup: 1, atomRank: 2)
!1509 = !DILocation(line: 0, scope: !413, inlinedAt: !1480)
!1510 = !DILocation(line: 108, column: 19, scope: !421, inlinedAt: !1480, atomGroup: 126, atomRank: 1)
!1511 = !DILocation(line: 108, column: 5, scope: !413, inlinedAt: !1480, atomGroup: 127, atomRank: 1)
!1512 = !DILocation(line: 108, column: 5, scope: !413, inlinedAt: !1480)
!1513 = !DILocation(line: 109, column: 39, scope: !420, inlinedAt: !1480)
!1514 = !DILocation(line: 109, column: 51, scope: !420, inlinedAt: !1480)
!1515 = !DILocation(line: 109, column: 60, scope: !420, inlinedAt: !1480)
!1516 = !DILocation(line: 109, column: 39, scope: !420, inlinedAt: !1480, atomGroup: 5, atomRank: 2)
!1517 = !DILocation(line: 0, scope: !420, inlinedAt: !1480)
!1518 = !DILocation(line: 111, column: 12, scope: !420, inlinedAt: !1480)
!1519 = !DILocation(line: 111, column: 17, scope: !420, inlinedAt: !1480, atomGroup: 6, atomRank: 1)
!1520 = !DILocation(line: 109, column: 39, scope: !420, inlinedAt: !1480, atomGroup: 238, atomRank: 2)
!1521 = !DILocation(line: 111, column: 17, scope: !420, inlinedAt: !1480, atomGroup: 239, atomRank: 1)
!1522 = !DILocation(line: 109, column: 39, scope: !420, inlinedAt: !1480, atomGroup: 243, atomRank: 2)
!1523 = !DILocation(line: 111, column: 17, scope: !420, inlinedAt: !1480, atomGroup: 244, atomRank: 1)
!1524 = !DILocation(line: 109, column: 39, scope: !420, inlinedAt: !1480, atomGroup: 248, atomRank: 2)
!1525 = !DILocation(line: 111, column: 17, scope: !420, inlinedAt: !1480, atomGroup: 249, atomRank: 1)
!1526 = !DILocation(line: 108, column: 25, scope: !421, inlinedAt: !1480, atomGroup: 250, atomRank: 2)
!1527 = !DILocation(line: 108, column: 5, scope: !413, inlinedAt: !1480, atomGroup: 252, atomRank: 1)
!1528 = distinct !{!1528, !1512, !1529}
!1529 = !DILocation(line: 112, column: 5, scope: !413, inlinedAt: !1480)
!1530 = !DILocation(line: 108, column: 5, scope: !413, inlinedAt: !1480, atomGroup: 4, atomRank: 1)
!1531 = !DILocation(line: 109, column: 39, scope: !420, inlinedAt: !1480, atomGroup: 233, atomRank: 2)
!1532 = !DILocation(line: 111, column: 17, scope: !420, inlinedAt: !1480, atomGroup: 234, atomRank: 1)
!1533 = !DILocation(line: 108, column: 25, scope: !421, inlinedAt: !1480, atomGroup: 235, atomRank: 2)
!1534 = !DILocation(line: 108, column: 5, scope: !413, inlinedAt: !1480, atomGroup: 237, atomRank: 1)
!1535 = distinct !{!1535, !452}
!1536 = !DILocation(line: 624, column: 21, scope: !1454)
!1537 = !DILocation(line: 624, column: 33, scope: !1454)
!1538 = !DILocation(line: 624, column: 20, scope: !1454)
!1539 = !DILocation(line: 624, column: 53, scope: !1454)
!1540 = !DILocation(line: 624, column: 41, scope: !1454)
!1541 = !DILocation(line: 624, column: 5, scope: !1454)
!1542 = !DILocation(line: 625, column: 13, scope: !1454)
!1543 = !DILocation(line: 625, column: 25, scope: !1454)
!1544 = !DILocation(line: 625, column: 13, scope: !1454, atomGroup: 16, atomRank: 2)
!1545 = !DILocation(line: 0, scope: !1454)
!1546 = !DILocation(line: 626, column: 25, scope: !1547)
!1547 = distinct !DILexicalBlock(scope: !1454, file: !15, line: 626, column: 9)
!1548 = !DILocation(line: 626, column: 42, scope: !1547)
!1549 = !DILocation(line: 626, column: 9, scope: !1547)
!1550 = !DILocation(line: 626, column: 48, scope: !1547, atomGroup: 17, atomRank: 2)
!1551 = !DILocation(line: 0, scope: !1547)
!1552 = !DILocation(line: 626, column: 48, scope: !1547, atomGroup: 17, atomRank: 1)
!1553 = !DILocation(line: 627, column: 44, scope: !1554)
!1554 = distinct !DILexicalBlock(scope: !1547, file: !15, line: 626, column: 55)
!1555 = !DILocation(line: 627, column: 32, scope: !1554)
!1556 = !DILocation(line: 627, column: 9, scope: !1554)
!1557 = !DILocation(line: 628, column: 5, scope: !1554)
!1558 = !DILocation(line: 629, column: 42, scope: !1559)
!1559 = distinct !DILexicalBlock(scope: !1547, file: !15, line: 628, column: 12)
!1560 = !DILocation(line: 629, column: 30, scope: !1559)
!1561 = !DILocation(line: 629, column: 9, scope: !1559)
!1562 = !DILocation(line: 631, column: 21, scope: !1454)
!1563 = !DILocation(line: 631, column: 33, scope: !1454)
!1564 = !DILocation(line: 631, column: 20, scope: !1454)
!1565 = !DILocation(line: 631, column: 53, scope: !1454)
!1566 = !DILocation(line: 631, column: 41, scope: !1454)
!1567 = !DILocation(line: 631, column: 5, scope: !1454)
!1568 = !DILocation(line: 632, column: 21, scope: !1454)
!1569 = !DILocation(line: 632, column: 33, scope: !1454)
!1570 = !DILocation(line: 632, column: 20, scope: !1454)
!1571 = !DILocation(line: 632, column: 53, scope: !1454)
!1572 = !DILocation(line: 632, column: 41, scope: !1454)
!1573 = !DILocation(line: 632, column: 5, scope: !1454)
!1574 = !DILocation(line: 633, column: 1, scope: !1454)
!1575 = !DILocation(line: 633, column: 1, scope: !1454, atomGroup: 18, atomRank: 1)
!1576 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !15, file: !15, line: 616, type: !1577, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1577 = !DISubroutineType(types: !1578)
!1578 = !{!5}
!1579 = !DISubprogram(name: "Port_EsenciaCombatPrompt", scope: !15, file: !15, line: 615, type: !1580, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1580 = !DISubroutineType(types: !1581)
!1581 = !{!7, !5, !5, !5, !5, !5}
!1582 = !DISubprogram(name: "HudSprite_Draw", scope: !15, file: !15, line: 73, type: !1583, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1583 = !DISubroutineType(types: !1584)
!1584 = !{null, !457, !1266, !5}
!1585 = !DISubprogram(name: "HudSprite_DrawAt", scope: !15, file: !15, line: 72, type: !1586, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1586 = !DISubroutineType(types: !1587)
!1587 = !{null, !457, !1266, !5, !5, !5}
!1588 = distinct !DISubprogram(name: "HudPrompt_DrawCue", scope: !15, file: !15, line: 636, type: !414, scopeLine: 636, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1589 = !DILocation(line: 638, column: 47, scope: !1590)
!1590 = distinct !DILexicalBlock(scope: !1591, file: !15, line: 638, column: 47)
!1591 = distinct !DILexicalBlock(scope: !1588, file: !15, line: 638, column: 5)
!1592 = !DILocation(line: 638, column: 47, scope: !1590, atomGroup: 1, atomRank: 2)
!1593 = !DILocation(line: 638, column: 47, scope: !1590, atomGroup: 1, atomRank: 1)
!1594 = !DILocation(line: 640, column: 9, scope: !1595)
!1595 = distinct !DILexicalBlock(scope: !1588, file: !15, line: 640, column: 9)
!1596 = !DILocation(line: 640, column: 21, scope: !1595)
!1597 = !DILocation(line: 640, column: 26, scope: !1595, atomGroup: 3, atomRank: 2)
!1598 = !DILocation(line: 640, column: 26, scope: !1595, atomGroup: 3, atomRank: 1)
!1599 = !DILocation(line: 105, column: 25, scope: !413, inlinedAt: !1600)
!1600 = distinct !DILocation(line: 641, column: 9, scope: !1601)
!1601 = distinct !DILexicalBlock(scope: !1595, file: !15, line: 640, column: 32)
!1602 = !DILocation(line: 105, column: 34, scope: !413, inlinedAt: !1600, atomGroup: 1, atomRank: 2)
!1603 = !DILocation(line: 0, scope: !413, inlinedAt: !1600)
!1604 = !DILocation(line: 108, column: 19, scope: !421, inlinedAt: !1600, atomGroup: 126, atomRank: 1)
!1605 = !DILocation(line: 108, column: 5, scope: !413, inlinedAt: !1600, atomGroup: 127, atomRank: 1)
!1606 = !DILocation(line: 108, column: 5, scope: !413, inlinedAt: !1600)
!1607 = !DILocation(line: 109, column: 39, scope: !420, inlinedAt: !1600)
!1608 = !DILocation(line: 109, column: 51, scope: !420, inlinedAt: !1600)
!1609 = !DILocation(line: 109, column: 60, scope: !420, inlinedAt: !1600)
!1610 = !DILocation(line: 109, column: 39, scope: !420, inlinedAt: !1600, atomGroup: 5, atomRank: 2)
!1611 = !DILocation(line: 0, scope: !420, inlinedAt: !1600)
!1612 = !DILocation(line: 111, column: 12, scope: !420, inlinedAt: !1600)
!1613 = !DILocation(line: 111, column: 17, scope: !420, inlinedAt: !1600, atomGroup: 6, atomRank: 1)
!1614 = !DILocation(line: 109, column: 39, scope: !420, inlinedAt: !1600, atomGroup: 258, atomRank: 2)
!1615 = !DILocation(line: 111, column: 17, scope: !420, inlinedAt: !1600, atomGroup: 259, atomRank: 1)
!1616 = !DILocation(line: 109, column: 39, scope: !420, inlinedAt: !1600, atomGroup: 263, atomRank: 2)
!1617 = !DILocation(line: 111, column: 17, scope: !420, inlinedAt: !1600, atomGroup: 264, atomRank: 1)
!1618 = !DILocation(line: 109, column: 39, scope: !420, inlinedAt: !1600, atomGroup: 268, atomRank: 2)
!1619 = !DILocation(line: 111, column: 17, scope: !420, inlinedAt: !1600, atomGroup: 269, atomRank: 1)
!1620 = !DILocation(line: 108, column: 25, scope: !421, inlinedAt: !1600, atomGroup: 270, atomRank: 2)
!1621 = !DILocation(line: 108, column: 5, scope: !413, inlinedAt: !1600, atomGroup: 272, atomRank: 1)
!1622 = distinct !{!1622, !1606, !1623}
!1623 = !DILocation(line: 112, column: 5, scope: !413, inlinedAt: !1600)
!1624 = !DILocation(line: 108, column: 5, scope: !413, inlinedAt: !1600, atomGroup: 4, atomRank: 1)
!1625 = !DILocation(line: 109, column: 39, scope: !420, inlinedAt: !1600, atomGroup: 253, atomRank: 2)
!1626 = !DILocation(line: 111, column: 17, scope: !420, inlinedAt: !1600, atomGroup: 254, atomRank: 1)
!1627 = !DILocation(line: 108, column: 25, scope: !421, inlinedAt: !1600, atomGroup: 255, atomRank: 2)
!1628 = !DILocation(line: 108, column: 5, scope: !413, inlinedAt: !1600, atomGroup: 257, atomRank: 1)
!1629 = distinct !{!1629, !452}
!1630 = !DILocation(line: 642, column: 25, scope: !1601)
!1631 = !DILocation(line: 642, column: 37, scope: !1601)
!1632 = !DILocation(line: 642, column: 24, scope: !1601)
!1633 = !DILocation(line: 642, column: 57, scope: !1601)
!1634 = !DILocation(line: 642, column: 45, scope: !1601)
!1635 = !DILocation(line: 642, column: 9, scope: !1601)
!1636 = !DILocation(line: 643, column: 27, scope: !1601)
!1637 = !DILocation(line: 643, column: 39, scope: !1601)
!1638 = !DILocation(line: 643, column: 26, scope: !1601)
!1639 = !DILocation(line: 643, column: 59, scope: !1601)
!1640 = !DILocation(line: 643, column: 47, scope: !1601)
!1641 = !DILocation(line: 643, column: 9, scope: !1601)
!1642 = !DILocation(line: 644, column: 5, scope: !1601)
!1643 = !DILocation(line: 645, column: 1, scope: !1588, atomGroup: 4, atomRank: 1)
!1644 = !DISubprogram(name: "Port_StoryPromptView", scope: !15, file: !15, line: 638, type: !1278, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1645 = distinct !DISubprogram(name: "HudPrompt_UpdateCommand", scope: !15, file: !15, line: 656, type: !207, scopeLine: 656, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1646, keyInstructions: true)
!1646 = !{!1647, !1648, !1649, !1650, !1652, !1653, !1654, !1655, !1656, !1657, !1658, !1659, !1660, !1661, !1662, !1663, !1664}
!1647 = !DILocalVariable(name: "node", arg: 1, scope: !1645, file: !15, line: 656, type: !209)
!1648 = !DILocalVariable(name: "side", scope: !1645, file: !15, line: 657, type: !5)
!1649 = !DILocalVariable(name: "spr", scope: !1645, file: !15, line: 658, type: !56)
!1650 = !DILocalVariable(name: "icons", scope: !1645, file: !15, line: 659, type: !1651)
!1651 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !147, size: 32)
!1652 = !DILocalVariable(name: "ramp", scope: !1645, file: !15, line: 660, type: !636)
!1653 = !DILocalVariable(name: "name", scope: !1645, file: !15, line: 661, type: !636)
!1654 = !DILocalVariable(name: "blink", scope: !1645, file: !15, line: 662, type: !636)
!1655 = !DILocalVariable(name: "ghostGlow", scope: !1645, file: !15, line: 663, type: !56)
!1656 = !DILocalVariable(name: "ghost", scope: !1645, file: !15, line: 664, type: !56)
!1657 = !DILocalVariable(name: "x", scope: !1645, file: !15, line: 665, type: !5)
!1658 = !DILocalVariable(name: "state", scope: !1645, file: !15, line: 666, type: !639)
!1659 = !DILocalVariable(name: "count", scope: !1645, file: !15, line: 667, type: !5)
!1660 = !DILocalVariable(name: "glow", scope: !1645, file: !15, line: 668, type: !56)
!1661 = !DILocalVariable(name: "icon", scope: !1645, file: !15, line: 669, type: !56)
!1662 = !DILocalVariable(name: "drop", scope: !1645, file: !15, line: 670, type: !89)
!1663 = !DILocalVariable(name: "i", scope: !1645, file: !15, line: 671, type: !5)
!1664 = !DILocalVariable(name: "s", scope: !1665, file: !15, line: 826, type: !89)
!1665 = distinct !DILexicalBlock(scope: !1666, file: !15, line: 825, column: 36)
!1666 = distinct !DILexicalBlock(scope: !1667, file: !15, line: 825, column: 13)
!1667 = distinct !DILexicalBlock(scope: !1668, file: !15, line: 823, column: 33)
!1668 = distinct !DILexicalBlock(scope: !1645, file: !15, line: 823, column: 5)
!1669 = !DILocation(line: 0, scope: !1645)
!1670 = !DILocation(line: 657, column: 16, scope: !1645)
!1671 = !DILocation(line: 657, column: 28, scope: !1645)
!1672 = !DILocation(line: 657, column: 28, scope: !1645, atomGroup: 1, atomRank: 2)
!1673 = !DILocation(line: 658, column: 51, scope: !1645)
!1674 = !DILocation(line: 658, column: 51, scope: !1645, atomGroup: 2, atomRank: 2)
!1675 = !DILocation(line: 673, column: 25, scope: !1645)
!1676 = !DILocation(line: 678, column: 13, scope: !1645, atomGroup: 9, atomRank: 2)
!1677 = !DILocation(line: 679, column: 13, scope: !1645)
!1678 = !DILocation(line: 679, column: 13, scope: !1645, atomGroup: 10, atomRank: 2)
!1679 = !DILocation(line: 685, column: 27, scope: !1680)
!1680 = distinct !DILexicalBlock(scope: !1681, file: !15, line: 684, column: 29)
!1681 = distinct !DILexicalBlock(scope: !1645, file: !15, line: 684, column: 5)
!1682 = !DILocation(line: 685, column: 49, scope: !1680)
!1683 = !DILocation(line: 685, column: 37, scope: !1680)
!1684 = !DILocation(line: 685, column: 9, scope: !1680)
!1685 = !DILocation(line: 686, column: 9, scope: !1680)
!1686 = !DILocation(line: 687, column: 9, scope: !1680)
!1687 = !DILocation(line: 685, column: 28, scope: !1680)
!1688 = !DILocation(line: 673, column: 29, scope: !1645)
!1689 = !DILocation(line: 673, column: 13, scope: !1645)
!1690 = !DILocation(line: 680, column: 18, scope: !1645, atomGroup: 11, atomRank: 2)
!1691 = !DILocation(line: 681, column: 13, scope: !1645, atomGroup: 12, atomRank: 2)
!1692 = !DILocation(line: 682, column: 14, scope: !1645, atomGroup: 13, atomRank: 2)
!1693 = !DILocation(line: 689, column: 5, scope: !1645)
!1694 = !DILocation(line: 690, column: 15, scope: !1695, atomGroup: 22, atomRank: 2)
!1695 = distinct !DILexicalBlock(scope: !1696, file: !15, line: 690, column: 13)
!1696 = distinct !DILexicalBlock(scope: !1697, file: !15, line: 689, column: 29)
!1697 = distinct !DILexicalBlock(scope: !1645, file: !15, line: 689, column: 5)
!1698 = !DILocation(line: 0, scope: !1695)
!1699 = !DILocation(line: 690, column: 15, scope: !1695, atomGroup: 22, atomRank: 1)
!1700 = !DILocation(line: 691, column: 13, scope: !1701)
!1701 = distinct !DILexicalBlock(scope: !1695, file: !15, line: 690, column: 24)
!1702 = !DILocation(line: 692, column: 17, scope: !1703)
!1703 = distinct !DILexicalBlock(scope: !1701, file: !15, line: 692, column: 17)
!1704 = !DILocation(line: 692, column: 26, scope: !1703)
!1705 = !DILocation(line: 692, column: 31, scope: !1703, atomGroup: 23, atomRank: 2)
!1706 = !DILocation(line: 692, column: 31, scope: !1703, atomGroup: 23, atomRank: 1)
!1707 = !DILocation(line: 693, column: 35, scope: !1708)
!1708 = distinct !DILexicalBlock(scope: !1709, file: !15, line: 693, column: 21)
!1709 = distinct !DILexicalBlock(scope: !1703, file: !15, line: 692, column: 37)
!1710 = !DILocation(line: 693, column: 40, scope: !1708, atomGroup: 24, atomRank: 2)
!1711 = !DILocation(line: 0, scope: !1708)
!1712 = !DILocation(line: 693, column: 40, scope: !1708, atomGroup: 24, atomRank: 1)
!1713 = !DILocation(line: 694, column: 21, scope: !1714)
!1714 = distinct !DILexicalBlock(scope: !1708, file: !15, line: 693, column: 45)
!1715 = !DILocation(line: 695, column: 17, scope: !1714)
!1716 = !DILocation(line: 696, column: 21, scope: !1717)
!1717 = distinct !DILexicalBlock(scope: !1708, file: !15, line: 695, column: 24)
!1718 = !DILocation(line: 699, column: 33, scope: !1719)
!1719 = distinct !DILexicalBlock(scope: !1703, file: !15, line: 698, column: 20)
!1720 = !DILocation(line: 699, column: 32, scope: !1719)
!1721 = !DILocation(line: 699, column: 17, scope: !1719)
!1722 = !DILocation(line: 702, column: 13, scope: !1723)
!1723 = distinct !DILexicalBlock(scope: !1695, file: !15, line: 701, column: 16)
!1724 = !DILocation(line: 703, column: 29, scope: !1723)
!1725 = !DILocation(line: 703, column: 28, scope: !1723)
!1726 = !DILocation(line: 703, column: 13, scope: !1723)
!1727 = !DILocation(line: 704, column: 29, scope: !1723)
!1728 = !DILocation(line: 704, column: 28, scope: !1723)
!1729 = !DILocation(line: 704, column: 13, scope: !1723)
!1730 = !DILocation(line: 705, column: 29, scope: !1723)
!1731 = !DILocation(line: 705, column: 28, scope: !1723)
!1732 = !DILocation(line: 705, column: 13, scope: !1723)
!1733 = !DILocation(line: 689, column: 25, scope: !1697, atomGroup: 25, atomRank: 2)
!1734 = !DILocation(line: 689, column: 19, scope: !1697, atomGroup: 20, atomRank: 1)
!1735 = !DILocation(line: 689, column: 5, scope: !1645, atomGroup: 21, atomRank: 1)
!1736 = distinct !{!1736, !1693, !1737}
!1737 = !DILocation(line: 707, column: 5, scope: !1645)
!1738 = !DILocation(line: 674, column: 25, scope: !1645)
!1739 = !DILocation(line: 674, column: 13, scope: !1645, atomGroup: 5, atomRank: 2)
!1740 = !DILocation(line: 675, column: 25, scope: !1645)
!1741 = !DILocation(line: 675, column: 13, scope: !1645, atomGroup: 6, atomRank: 2)
!1742 = !DILocation(line: 676, column: 26, scope: !1645)
!1743 = !DILocation(line: 676, column: 14, scope: !1645, atomGroup: 7, atomRank: 2)
!1744 = !DILocation(line: 677, column: 30, scope: !1645)
!1745 = !DILocation(line: 677, column: 14, scope: !1645, atomGroup: 8, atomRank: 2)
!1746 = !DILocation(line: 708, column: 13, scope: !1645, atomGroup: 27, atomRank: 2)
!1747 = !DILocation(line: 708, column: 5, scope: !1645, atomGroup: 27, atomRank: 1)
!1748 = !DILocation(line: 711, column: 23, scope: !1749, atomGroup: 31, atomRank: 2)
!1749 = distinct !DILexicalBlock(scope: !1750, file: !15, line: 711, column: 21)
!1750 = distinct !DILexicalBlock(scope: !1751, file: !15, line: 710, column: 37)
!1751 = distinct !DILexicalBlock(scope: !1752, file: !15, line: 710, column: 13)
!1752 = distinct !DILexicalBlock(scope: !1645, file: !15, line: 708, column: 21)
!1753 = !DILocation(line: 711, column: 23, scope: !1749, atomGroup: 31, atomRank: 1)
!1754 = !DILocation(line: 712, column: 21, scope: !1755)
!1755 = distinct !DILexicalBlock(scope: !1749, file: !15, line: 711, column: 32)
!1756 = !DILocation(line: 712, column: 30, scope: !1755)
!1757 = !DILocation(line: 712, column: 36, scope: !1755, atomGroup: 32, atomRank: 1)
!1758 = !DILocation(line: 713, column: 30, scope: !1755)
!1759 = !DILocation(line: 713, column: 36, scope: !1755, atomGroup: 33, atomRank: 1)
!1760 = !DILocation(line: 714, column: 37, scope: !1755)
!1761 = !DILocation(line: 714, column: 36, scope: !1755)
!1762 = !DILocation(line: 714, column: 21, scope: !1755)
!1763 = !DILocation(line: 715, column: 34, scope: !1764)
!1764 = distinct !DILexicalBlock(scope: !1755, file: !15, line: 715, column: 25)
!1765 = !DILocation(line: 715, column: 39, scope: !1764, atomGroup: 34, atomRank: 2)
!1766 = !DILocation(line: 715, column: 39, scope: !1764, atomGroup: 34, atomRank: 1)
!1767 = !DILocation(line: 716, column: 43, scope: !1768)
!1768 = distinct !DILexicalBlock(scope: !1769, file: !15, line: 716, column: 29)
!1769 = distinct !DILexicalBlock(scope: !1764, file: !15, line: 715, column: 45)
!1770 = !DILocation(line: 716, column: 48, scope: !1768, atomGroup: 35, atomRank: 2)
!1771 = !DILocation(line: 0, scope: !1768)
!1772 = !DILocation(line: 716, column: 48, scope: !1768, atomGroup: 35, atomRank: 1)
!1773 = !DILocation(line: 717, column: 29, scope: !1774)
!1774 = distinct !DILexicalBlock(scope: !1768, file: !15, line: 716, column: 53)
!1775 = !DILocation(line: 718, column: 25, scope: !1774)
!1776 = !DILocation(line: 719, column: 29, scope: !1777)
!1777 = distinct !DILexicalBlock(scope: !1768, file: !15, line: 718, column: 32)
!1778 = !DILocation(line: 723, column: 37, scope: !1779)
!1779 = distinct !DILexicalBlock(scope: !1749, file: !15, line: 722, column: 24)
!1780 = !DILocation(line: 723, column: 36, scope: !1779)
!1781 = !DILocation(line: 723, column: 21, scope: !1779)
!1782 = !DILocation(line: 724, column: 37, scope: !1779)
!1783 = !DILocation(line: 724, column: 36, scope: !1779)
!1784 = !DILocation(line: 724, column: 21, scope: !1779)
!1785 = !DILocation(line: 710, column: 33, scope: !1751, atomGroup: 36, atomRank: 2)
!1786 = !DILocation(line: 710, column: 27, scope: !1751, atomGroup: 29, atomRank: 1)
!1787 = !DILocation(line: 710, column: 13, scope: !1752, atomGroup: 30, atomRank: 1)
!1788 = distinct !{!1788, !1789, !1790}
!1789 = !DILocation(line: 710, column: 13, scope: !1752)
!1790 = !DILocation(line: 726, column: 13, scope: !1752)
!1791 = !DILocation(line: 727, column: 24, scope: !1752)
!1792 = !DILocation(line: 727, column: 13, scope: !1752)
!1793 = !DILocation(line: 728, column: 24, scope: !1752)
!1794 = !DILocation(line: 728, column: 13, scope: !1752)
!1795 = !DILocation(line: 729, column: 24, scope: !1752)
!1796 = !DILocation(line: 729, column: 13, scope: !1752)
!1797 = !DILocation(line: 730, column: 21, scope: !1752)
!1798 = !DILocation(line: 730, column: 21, scope: !1752, atomGroup: 38, atomRank: 2)
!1799 = !DILocation(line: 730, column: 21, scope: !1752, atomGroup: 38, atomRank: 1)
!1800 = !DILocation(line: 730, column: 13, scope: !1752)
!1801 = !DILocation(line: 733, column: 19, scope: !1802)
!1802 = distinct !DILexicalBlock(scope: !1752, file: !15, line: 733, column: 17)
!1803 = !DILocation(line: 733, column: 37, scope: !1802)
!1804 = !DILocation(line: 733, column: 43, scope: !1802)
!1805 = !DILocation(line: 733, column: 43, scope: !1802, atomGroup: 39, atomRank: 2)
!1806 = !DILocation(line: 733, column: 17, scope: !1802, atomGroup: 39, atomRank: 1)
!1807 = !DILocation(line: 734, column: 31, scope: !1808)
!1808 = distinct !DILexicalBlock(scope: !1809, file: !15, line: 734, column: 21)
!1809 = distinct !DILexicalBlock(scope: !1802, file: !15, line: 733, column: 53)
!1810 = !DILocation(line: 734, column: 21, scope: !1808)
!1811 = !DILocation(line: 734, column: 21, scope: !1808, atomGroup: 40, atomRank: 2)
!1812 = !DILocation(line: 734, column: 21, scope: !1808, atomGroup: 40, atomRank: 1)
!1813 = !DILocation(line: 735, column: 29, scope: !1814)
!1814 = distinct !DILexicalBlock(scope: !1808, file: !15, line: 734, column: 38)
!1815 = !DILocation(line: 735, column: 29, scope: !1814, atomGroup: 41, atomRank: 2)
!1816 = !DILocation(line: 735, column: 29, scope: !1814, atomGroup: 41, atomRank: 1)
!1817 = !DILocation(line: 736, column: 17, scope: !1814)
!1818 = !DILocation(line: 740, column: 19, scope: !1819)
!1819 = distinct !DILexicalBlock(scope: !1752, file: !15, line: 740, column: 17)
!1820 = !DILocation(line: 740, column: 37, scope: !1819)
!1821 = !DILocation(line: 740, column: 43, scope: !1819)
!1822 = !DILocation(line: 740, column: 43, scope: !1819, atomGroup: 43, atomRank: 2)
!1823 = !DILocation(line: 740, column: 17, scope: !1819, atomGroup: 43, atomRank: 1)
!1824 = !DILocation(line: 741, column: 31, scope: !1825)
!1825 = distinct !DILexicalBlock(scope: !1826, file: !15, line: 741, column: 21)
!1826 = distinct !DILexicalBlock(scope: !1819, file: !15, line: 740, column: 53)
!1827 = !DILocation(line: 741, column: 21, scope: !1825)
!1828 = !DILocation(line: 741, column: 21, scope: !1825, atomGroup: 44, atomRank: 2)
!1829 = !DILocation(line: 741, column: 21, scope: !1825, atomGroup: 44, atomRank: 1)
!1830 = !DILocation(line: 742, column: 21, scope: !1831)
!1831 = distinct !DILexicalBlock(scope: !1825, file: !15, line: 741, column: 39)
!1832 = !DILocation(line: 743, column: 17, scope: !1831)
!1833 = !DILocation(line: 745, column: 19, scope: !1834)
!1834 = distinct !DILexicalBlock(scope: !1752, file: !15, line: 745, column: 17)
!1835 = !DILocation(line: 745, column: 37, scope: !1834)
!1836 = !DILocation(line: 745, column: 43, scope: !1834)
!1837 = !DILocation(line: 745, column: 43, scope: !1834, atomGroup: 45, atomRank: 2)
!1838 = !DILocation(line: 745, column: 17, scope: !1834, atomGroup: 45, atomRank: 1)
!1839 = !DILocation(line: 746, column: 17, scope: !1840)
!1840 = distinct !DILexicalBlock(scope: !1834, file: !15, line: 745, column: 53)
!1841 = !DILocation(line: 747, column: 25, scope: !1842)
!1842 = distinct !DILexicalBlock(scope: !1843, file: !15, line: 747, column: 25)
!1843 = distinct !DILexicalBlock(scope: !1844, file: !15, line: 746, column: 45)
!1844 = distinct !DILexicalBlock(scope: !1840, file: !15, line: 746, column: 17)
!1845 = !DILocation(line: 747, column: 34, scope: !1842)
!1846 = !DILocation(line: 747, column: 39, scope: !1842, atomGroup: 49, atomRank: 2)
!1847 = !DILocation(line: 747, column: 39, scope: !1842, atomGroup: 49, atomRank: 1)
!1848 = !DILocation(line: 748, column: 38, scope: !1849)
!1849 = distinct !DILexicalBlock(scope: !1850, file: !15, line: 748, column: 29)
!1850 = distinct !DILexicalBlock(scope: !1842, file: !15, line: 747, column: 45)
!1851 = !DILocation(line: 748, column: 43, scope: !1849, atomGroup: 50, atomRank: 1)
!1852 = !DILocation(line: 755, column: 30, scope: !1843)
!1853 = !DILocation(line: 755, column: 35, scope: !1843)
!1854 = !DILocation(line: 755, column: 35, scope: !1843, atomGroup: 54, atomRank: 2)
!1855 = !DILocation(line: 755, column: 35, scope: !1843, atomGroup: 54, atomRank: 1)
!1856 = !DILocation(line: 756, column: 17, scope: !1843, atomGroup: 56, atomRank: 1)
!1857 = !DILocation(line: 747, column: 39, scope: !1842, atomGroup: 280, atomRank: 2)
!1858 = !DILocation(line: 747, column: 39, scope: !1842, atomGroup: 280, atomRank: 1)
!1859 = !DILocation(line: 748, column: 43, scope: !1849, atomGroup: 281, atomRank: 1)
!1860 = !DILocation(line: 755, column: 35, scope: !1843, atomGroup: 282, atomRank: 2)
!1861 = !DILocation(line: 755, column: 35, scope: !1843, atomGroup: 282, atomRank: 1)
!1862 = !DILocation(line: 756, column: 17, scope: !1843, atomGroup: 283, atomRank: 1)
!1863 = !DILocation(line: 746, column: 41, scope: !1844, atomGroup: 284, atomRank: 2)
!1864 = !DILocation(line: 746, column: 17, scope: !1840, atomGroup: 286, atomRank: 1)
!1865 = distinct !{!1865, !1839, !1866}
!1866 = !DILocation(line: 756, column: 17, scope: !1840)
!1867 = !DILocation(line: 760, column: 24, scope: !1752)
!1868 = !DILocation(line: 760, column: 13, scope: !1752)
!1869 = !DILocation(line: 761, column: 21, scope: !1752)
!1870 = !DILocation(line: 761, column: 21, scope: !1752, atomGroup: 58, atomRank: 2)
!1871 = !DILocation(line: 761, column: 21, scope: !1752, atomGroup: 58, atomRank: 1)
!1872 = !DILocation(line: 763, column: 19, scope: !1873)
!1873 = distinct !DILexicalBlock(scope: !1752, file: !15, line: 763, column: 17)
!1874 = !DILocation(line: 763, column: 37, scope: !1873)
!1875 = !DILocation(line: 763, column: 43, scope: !1873)
!1876 = !DILocation(line: 763, column: 43, scope: !1873, atomGroup: 59, atomRank: 2)
!1877 = !DILocation(line: 763, column: 17, scope: !1873, atomGroup: 59, atomRank: 1)
!1878 = !DILocation(line: 764, column: 21, scope: !1879)
!1879 = distinct !DILexicalBlock(scope: !1880, file: !15, line: 764, column: 21)
!1880 = distinct !DILexicalBlock(scope: !1873, file: !15, line: 763, column: 53)
!1881 = !DILocation(line: 764, column: 21, scope: !1879, atomGroup: 60, atomRank: 2)
!1882 = !DILocation(line: 764, column: 21, scope: !1879, atomGroup: 60, atomRank: 1)
!1883 = !DILocation(line: 765, column: 28, scope: !1884, atomGroup: 61, atomRank: 1)
!1884 = distinct !DILexicalBlock(scope: !1879, file: !15, line: 764, column: 38)
!1885 = !DILocation(line: 766, column: 17, scope: !1884)
!1886 = !DILocation(line: 770, column: 24, scope: !1752)
!1887 = !DILocation(line: 770, column: 13, scope: !1752)
!1888 = !DILocation(line: 771, column: 21, scope: !1752)
!1889 = !DILocation(line: 771, column: 21, scope: !1752, atomGroup: 63, atomRank: 2)
!1890 = !DILocation(line: 771, column: 21, scope: !1752, atomGroup: 63, atomRank: 1)
!1891 = !DILocation(line: 771, column: 13, scope: !1752)
!1892 = !DILocation(line: 774, column: 19, scope: !1893)
!1893 = distinct !DILexicalBlock(scope: !1752, file: !15, line: 774, column: 17)
!1894 = !DILocation(line: 774, column: 37, scope: !1893)
!1895 = !DILocation(line: 774, column: 43, scope: !1893)
!1896 = !DILocation(line: 774, column: 43, scope: !1893, atomGroup: 64, atomRank: 2)
!1897 = !DILocation(line: 774, column: 17, scope: !1893, atomGroup: 64, atomRank: 1)
!1898 = !DILocation(line: 775, column: 31, scope: !1899)
!1899 = distinct !DILexicalBlock(scope: !1900, file: !15, line: 775, column: 21)
!1900 = distinct !DILexicalBlock(scope: !1893, file: !15, line: 774, column: 53)
!1901 = !DILocation(line: 775, column: 21, scope: !1899)
!1902 = !DILocation(line: 775, column: 21, scope: !1899, atomGroup: 65, atomRank: 2)
!1903 = !DILocation(line: 775, column: 21, scope: !1899, atomGroup: 65, atomRank: 1)
!1904 = !DILocation(line: 776, column: 32, scope: !1905)
!1905 = distinct !DILexicalBlock(scope: !1899, file: !15, line: 775, column: 39)
!1906 = !DILocation(line: 776, column: 21, scope: !1905)
!1907 = !DILocation(line: 777, column: 29, scope: !1905)
!1908 = !DILocation(line: 777, column: 29, scope: !1905, atomGroup: 66, atomRank: 2)
!1909 = !DILocation(line: 777, column: 29, scope: !1905, atomGroup: 66, atomRank: 1)
!1910 = !DILocation(line: 778, column: 17, scope: !1905)
!1911 = !DILocation(line: 783, column: 19, scope: !1912)
!1912 = distinct !DILexicalBlock(scope: !1752, file: !15, line: 783, column: 17)
!1913 = !DILocation(line: 783, column: 37, scope: !1912)
!1914 = !DILocation(line: 783, column: 43, scope: !1912)
!1915 = !DILocation(line: 783, column: 43, scope: !1912, atomGroup: 68, atomRank: 2)
!1916 = !DILocation(line: 783, column: 17, scope: !1912, atomGroup: 68, atomRank: 1)
!1917 = !DILocation(line: 784, column: 31, scope: !1918)
!1918 = distinct !DILexicalBlock(scope: !1919, file: !15, line: 784, column: 21)
!1919 = distinct !DILexicalBlock(scope: !1912, file: !15, line: 783, column: 53)
!1920 = !DILocation(line: 784, column: 21, scope: !1918)
!1921 = !DILocation(line: 784, column: 21, scope: !1918, atomGroup: 69, atomRank: 2)
!1922 = !DILocation(line: 784, column: 21, scope: !1918, atomGroup: 69, atomRank: 1)
!1923 = !DILocation(line: 785, column: 28, scope: !1924, atomGroup: 70, atomRank: 1)
!1924 = distinct !DILexicalBlock(scope: !1918, file: !15, line: 784, column: 38)
!1925 = !DILocation(line: 786, column: 17, scope: !1924)
!1926 = !DILocation(line: 790, column: 20, scope: !1752, atomGroup: 72, atomRank: 1)
!1927 = !DILocation(line: 790, column: 13, scope: !1752)
!1928 = !DILocation(line: 794, column: 27, scope: !1929, atomGroup: 150, atomRank: 1)
!1929 = distinct !DILexicalBlock(scope: !1752, file: !15, line: 794, column: 13)
!1930 = !DILocation(line: 794, column: 13, scope: !1752, atomGroup: 151, atomRank: 1)
!1931 = !DILocation(line: 798, column: 17, scope: !1932)
!1932 = distinct !DILexicalBlock(scope: !1933, file: !15, line: 797, column: 37)
!1933 = distinct !DILexicalBlock(scope: !1752, file: !15, line: 797, column: 13)
!1934 = !DILocation(line: 802, column: 19, scope: !1645)
!1935 = !DILocation(line: 795, column: 33, scope: !1936)
!1936 = distinct !DILexicalBlock(scope: !1929, file: !15, line: 794, column: 41)
!1937 = !DILocation(line: 795, column: 32, scope: !1936)
!1938 = !DILocation(line: 795, column: 17, scope: !1936)
!1939 = !DILocation(line: 794, column: 37, scope: !1929, atomGroup: 76, atomRank: 2)
!1940 = !DILocation(line: 794, column: 27, scope: !1929, atomGroup: 74, atomRank: 1)
!1941 = !DILocation(line: 794, column: 13, scope: !1752, atomGroup: 75, atomRank: 1)
!1942 = distinct !{!1942, !1943, !1944}
!1943 = !DILocation(line: 794, column: 13, scope: !1752)
!1944 = !DILocation(line: 796, column: 13, scope: !1752)
!1945 = !DILocation(line: 747, column: 39, scope: !1842)
!1946 = !DILocation(line: 747, column: 39, scope: !1842, atomGroup: 273, atomRank: 2)
!1947 = !DILocation(line: 747, column: 39, scope: !1842, atomGroup: 273, atomRank: 1)
!1948 = !DILocation(line: 748, column: 43, scope: !1849, atomGroup: 274, atomRank: 1)
!1949 = !DILocation(line: 755, column: 35, scope: !1843, atomGroup: 275, atomRank: 2)
!1950 = !DILocation(line: 755, column: 35, scope: !1843, atomGroup: 275, atomRank: 1)
!1951 = !DILocation(line: 756, column: 17, scope: !1843, atomGroup: 276, atomRank: 1)
!1952 = !DILocation(line: 802, column: 25, scope: !1645)
!1953 = !DILocation(line: 802, column: 41, scope: !1645, atomGroup: 84, atomRank: 2)
!1954 = !DILocation(line: 803, column: 20, scope: !1645, atomGroup: 86, atomRank: 2)
!1955 = !DILocation(line: 803, column: 13, scope: !1645, atomGroup: 86, atomRank: 1)
!1956 = !DILocation(line: 804, column: 20, scope: !1645, atomGroup: 88, atomRank: 2)
!1957 = !DILocation(line: 804, column: 13, scope: !1645, atomGroup: 88, atomRank: 1)
!1958 = !DILocation(line: 805, column: 19, scope: !1959, atomGroup: 154, atomRank: 1)
!1959 = distinct !DILexicalBlock(scope: !1645, file: !15, line: 805, column: 5)
!1960 = !DILocation(line: 805, column: 5, scope: !1645, atomGroup: 155, atomRank: 1)
!1961 = !DILocation(line: 806, column: 13, scope: !1962)
!1962 = distinct !DILexicalBlock(scope: !1963, file: !15, line: 806, column: 13)
!1963 = distinct !DILexicalBlock(scope: !1959, file: !15, line: 805, column: 33)
!1964 = !DILocation(line: 806, column: 22, scope: !1962)
!1965 = !DILocation(line: 806, column: 27, scope: !1962, atomGroup: 92, atomRank: 2)
!1966 = !DILocation(line: 806, column: 27, scope: !1962, atomGroup: 92, atomRank: 1)
!1967 = !DILocation(line: 807, column: 26, scope: !1968)
!1968 = distinct !DILexicalBlock(scope: !1969, file: !15, line: 807, column: 17)
!1969 = distinct !DILexicalBlock(scope: !1962, file: !15, line: 806, column: 33)
!1970 = !DILocation(line: 807, column: 31, scope: !1968, atomGroup: 93, atomRank: 1)
!1971 = !DILocation(line: 808, column: 37, scope: !1972)
!1972 = distinct !DILexicalBlock(scope: !1968, file: !15, line: 807, column: 37)
!1973 = !DILocation(line: 808, column: 36, scope: !1972)
!1974 = !DILocation(line: 808, column: 75, scope: !1972)
!1975 = !DILocation(line: 809, column: 13, scope: !1972)
!1976 = !DILocation(line: 0, scope: !1977)
!1977 = distinct !DILexicalBlock(scope: !1978, file: !15, line: 810, column: 21)
!1978 = distinct !DILexicalBlock(scope: !1979, file: !15, line: 809, column: 44)
!1979 = distinct !DILexicalBlock(scope: !1968, file: !15, line: 809, column: 24)
!1980 = !DILocation(line: 815, column: 33, scope: !1978)
!1981 = !DILocation(line: 815, column: 32, scope: !1978)
!1982 = !DILocation(line: 815, column: 17, scope: !1978)
!1983 = !DILocation(line: 816, column: 82, scope: !1978)
!1984 = !DILocation(line: 816, column: 74, scope: !1978)
!1985 = !DILocation(line: 817, column: 13, scope: !1978)
!1986 = !DILocation(line: 0, scope: !1968)
!1987 = !DILocation(line: 805, column: 29, scope: !1959, atomGroup: 98, atomRank: 2)
!1988 = !DILocation(line: 805, column: 19, scope: !1959, atomGroup: 90, atomRank: 1)
!1989 = !DILocation(line: 805, column: 5, scope: !1645, atomGroup: 91, atomRank: 1)
!1990 = distinct !{!1990, !1991, !1992}
!1991 = !DILocation(line: 805, column: 5, scope: !1645)
!1992 = !DILocation(line: 819, column: 5, scope: !1645)
!1993 = !DILocation(line: 820, column: 11, scope: !1994)
!1994 = distinct !DILexicalBlock(scope: !1645, file: !15, line: 820, column: 9)
!1995 = !DILocation(line: 820, column: 29, scope: !1994)
!1996 = !DILocation(line: 820, column: 35, scope: !1994)
!1997 = !DILocation(line: 820, column: 35, scope: !1994, atomGroup: 100, atomRank: 2)
!1998 = !DILocation(line: 820, column: 9, scope: !1994, atomGroup: 100, atomRank: 1)
!1999 = !DILocation(line: 821, column: 19, scope: !2000)
!2000 = distinct !DILexicalBlock(scope: !1994, file: !15, line: 820, column: 45)
!2001 = !DILocation(line: 821, column: 9, scope: !2000)
!2002 = !DILocation(line: 822, column: 5, scope: !2000)
!2003 = !DILocation(line: 823, column: 5, scope: !1645, atomGroup: 157, atomRank: 1)
!2004 = !DILocation(line: 847, column: 5, scope: !1645, atomGroup: 159, atomRank: 1)
!2005 = !DILocation(line: 824, column: 30, scope: !1667)
!2006 = !DILocation(line: 824, column: 29, scope: !1667)
!2007 = !DILocation(line: 824, column: 40, scope: !1667)
!2008 = !DILocation(line: 824, column: 39, scope: !1667)
!2009 = !DILocation(line: 0, scope: !598, inlinedAt: !2010)
!2010 = distinct !DILocation(line: 824, column: 9, scope: !1667)
!2011 = !DILocation(line: 218, column: 15, scope: !606, inlinedAt: !2010)
!2012 = !DILocation(line: 218, column: 20, scope: !606, inlinedAt: !2010, atomGroup: 1, atomRank: 2)
!2013 = !DILocation(line: 218, column: 20, scope: !606, inlinedAt: !2010, atomGroup: 1, atomRank: 1)
!2014 = !DILocation(line: 219, column: 38, scope: !610, inlinedAt: !2010)
!2015 = !DILocation(line: 220, column: 5, scope: !610, inlinedAt: !2010)
!2016 = !DILocation(line: 220, column: 27, scope: !613, inlinedAt: !2010, atomGroup: 2, atomRank: 2)
!2017 = !DILocation(line: 220, column: 27, scope: !613, inlinedAt: !2010, atomGroup: 2, atomRank: 1)
!2018 = !DILocation(line: 221, column: 38, scope: !616, inlinedAt: !2010)
!2019 = !DILocation(line: 222, column: 5, scope: !616, inlinedAt: !2010)
!2020 = !DILocation(line: 223, column: 38, scope: !619, inlinedAt: !2010)
!2021 = !DILocation(line: 223, column: 50, scope: !619, inlinedAt: !2010)
!2022 = !DILocation(line: 223, column: 37, scope: !619, inlinedAt: !2010)
!2023 = !DILocation(line: 0, scope: !606, inlinedAt: !2010)
!2024 = !DILocation(line: 825, column: 19, scope: !1666)
!2025 = !DILocation(line: 825, column: 26, scope: !1666)
!2026 = !DILocation(line: 825, column: 31, scope: !1666, atomGroup: 104, atomRank: 2)
!2027 = !DILocation(line: 825, column: 31, scope: !1666, atomGroup: 104, atomRank: 1)
!2028 = !DILocation(line: 826, column: 45, scope: !1665)
!2029 = !DILocation(line: 826, column: 36, scope: !1665)
!2030 = !DILocation(line: 826, column: 52, scope: !1665)
!2031 = !DILocation(line: 826, column: 68, scope: !1665, atomGroup: 105, atomRank: 2)
!2032 = !DILocation(line: 0, scope: !1665)
!2033 = !DILocation(line: 828, column: 13, scope: !1665)
!2034 = !DILocation(line: 828, column: 24, scope: !1665, atomGroup: 106, atomRank: 1)
!2035 = !DILocation(line: 829, column: 13, scope: !1665)
!2036 = !DILocation(line: 829, column: 28, scope: !1665)
!2037 = !DILocation(line: 829, column: 28, scope: !1665, atomGroup: 107, atomRank: 1)
!2038 = !DILocation(line: 830, column: 29, scope: !1665)
!2039 = !DILocation(line: 830, column: 13, scope: !1665)
!2040 = !DILocation(line: 831, column: 73, scope: !1665)
!2041 = !DILocation(line: 831, column: 79, scope: !1665)
!2042 = !DILocation(line: 831, column: 61, scope: !1665)
!2043 = !DILocation(line: 831, column: 13, scope: !1665)
!2044 = !DILocation(line: 832, column: 29, scope: !1665)
!2045 = !DILocation(line: 832, column: 13, scope: !1665)
!2046 = !DILocation(line: 833, column: 77, scope: !1665)
!2047 = !DILocation(line: 833, column: 83, scope: !1665)
!2048 = !DILocation(line: 833, column: 65, scope: !1665)
!2049 = !DILocation(line: 833, column: 13, scope: !1665)
!2050 = !DILocation(line: 834, column: 9, scope: !1665)
!2051 = !DILocation(line: 835, column: 29, scope: !2052)
!2052 = distinct !DILexicalBlock(scope: !1666, file: !15, line: 834, column: 16)
!2053 = !DILocation(line: 835, column: 28, scope: !2052)
!2054 = !DILocation(line: 835, column: 13, scope: !2052)
!2055 = !DILocation(line: 836, column: 29, scope: !2052)
!2056 = !DILocation(line: 836, column: 28, scope: !2052)
!2057 = !DILocation(line: 836, column: 13, scope: !2052)
!2058 = !DILocation(line: 841, column: 24, scope: !1667)
!2059 = !DILocation(line: 840, column: 24, scope: !1667)
!2060 = !DILocation(line: 838, column: 9, scope: !1667)
!2061 = !DILocation(line: 839, column: 25, scope: !1667)
!2062 = !DILocation(line: 839, column: 24, scope: !1667)
!2063 = !DILocation(line: 839, column: 9, scope: !1667)
!2064 = !DILocation(line: 840, column: 9, scope: !1667)
!2065 = !DILocation(line: 841, column: 9, scope: !1667)
!2066 = !DILocation(line: 842, column: 15, scope: !2067, atomGroup: 108, atomRank: 2)
!2067 = distinct !DILexicalBlock(scope: !1667, file: !15, line: 842, column: 13)
!2068 = !DILocation(line: 842, column: 15, scope: !2067, atomGroup: 108, atomRank: 1)
!2069 = !DILocation(line: 843, column: 26, scope: !2070)
!2070 = distinct !DILexicalBlock(scope: !2067, file: !15, line: 842, column: 28)
!2071 = !DILocation(line: 843, column: 18, scope: !2070)
!2072 = !DILocation(line: 843, column: 35, scope: !2070)
!2073 = !DILocation(line: 843, column: 33, scope: !2070)
!2074 = !DILocation(line: 843, column: 15, scope: !2070, atomGroup: 109, atomRank: 2)
!2075 = !DILocation(line: 844, column: 9, scope: !2070)
!2076 = !DILocation(line: 845, column: 67, scope: !1667)
!2077 = !DILocation(line: 845, column: 73, scope: !1667)
!2078 = !DILocation(line: 845, column: 56, scope: !1667)
!2079 = !DILocation(line: 845, column: 9, scope: !1667)
!2080 = !DILocation(line: 823, column: 29, scope: !1668, atomGroup: 110, atomRank: 2)
!2081 = !DILocation(line: 823, column: 19, scope: !1668, atomGroup: 102, atomRank: 1)
!2082 = !DILocation(line: 823, column: 5, scope: !1645, atomGroup: 103, atomRank: 1)
!2083 = distinct !{!2083, !2084, !2085}
!2084 = !DILocation(line: 823, column: 5, scope: !1645)
!2085 = !DILocation(line: 846, column: 5, scope: !1645)
!2086 = !DILocation(line: 848, column: 15, scope: !2087)
!2087 = distinct !DILexicalBlock(scope: !2088, file: !15, line: 848, column: 13)
!2088 = distinct !DILexicalBlock(scope: !2089, file: !15, line: 847, column: 33)
!2089 = distinct !DILexicalBlock(scope: !1645, file: !15, line: 847, column: 5)
!2090 = !DILocation(line: 848, column: 27, scope: !2087)
!2091 = !DILocation(line: 848, column: 35, scope: !2087)
!2092 = !DILocation(line: 848, column: 51, scope: !2087, atomGroup: 115, atomRank: 2)
!2093 = !DILocation(line: 848, column: 51, scope: !2087, atomGroup: 115, atomRank: 1)
!2094 = !DILocation(line: 849, column: 29, scope: !2095)
!2095 = distinct !DILexicalBlock(scope: !2087, file: !15, line: 848, column: 57)
!2096 = !DILocation(line: 849, column: 28, scope: !2095)
!2097 = !DILocation(line: 849, column: 46, scope: !2095)
!2098 = !DILocation(line: 849, column: 48, scope: !2095)
!2099 = !DILocation(line: 849, column: 57, scope: !2095)
!2100 = !DILocation(line: 849, column: 13, scope: !2095)
!2101 = !DILocation(line: 850, column: 29, scope: !2095)
!2102 = !DILocation(line: 850, column: 28, scope: !2095)
!2103 = !DILocation(line: 850, column: 46, scope: !2095)
!2104 = !DILocation(line: 850, column: 48, scope: !2095)
!2105 = !DILocation(line: 850, column: 57, scope: !2095)
!2106 = !DILocation(line: 850, column: 13, scope: !2095)
!2107 = !DILocation(line: 851, column: 29, scope: !2095)
!2108 = !DILocation(line: 851, column: 28, scope: !2095)
!2109 = !DILocation(line: 851, column: 47, scope: !2095)
!2110 = !DILocation(line: 851, column: 49, scope: !2095)
!2111 = !DILocation(line: 851, column: 58, scope: !2095)
!2112 = !DILocation(line: 851, column: 13, scope: !2095)
!2113 = !DILocation(line: 852, column: 29, scope: !2095)
!2114 = !DILocation(line: 852, column: 28, scope: !2095)
!2115 = !DILocation(line: 852, column: 51, scope: !2095)
!2116 = !DILocation(line: 852, column: 53, scope: !2095)
!2117 = !DILocation(line: 852, column: 62, scope: !2095)
!2118 = !DILocation(line: 852, column: 13, scope: !2095)
!2119 = !DILocation(line: 853, column: 9, scope: !2095)
!2120 = !DILocation(line: 847, column: 29, scope: !2089, atomGroup: 116, atomRank: 2)
!2121 = !DILocation(line: 847, column: 19, scope: !2089, atomGroup: 113, atomRank: 1)
!2122 = !DILocation(line: 847, column: 5, scope: !1645, atomGroup: 114, atomRank: 1)
!2123 = distinct !{!2123, !2124, !2125}
!2124 = !DILocation(line: 847, column: 5, scope: !1645)
!2125 = !DILocation(line: 854, column: 5, scope: !1645)
!2126 = !DILocation(line: 855, column: 18, scope: !2127)
!2127 = distinct !DILexicalBlock(scope: !1645, file: !15, line: 855, column: 9)
!2128 = !DILocation(line: 855, column: 23, scope: !2127, atomGroup: 118, atomRank: 2)
!2129 = !DILocation(line: 855, column: 23, scope: !2127, atomGroup: 118, atomRank: 1)
!2130 = !DILocation(line: 856, column: 15, scope: !2131)
!2131 = distinct !DILexicalBlock(scope: !2132, file: !15, line: 856, column: 13)
!2132 = distinct !DILexicalBlock(scope: !2127, file: !15, line: 855, column: 29)
!2133 = !DILocation(line: 856, column: 27, scope: !2131)
!2134 = !DILocation(line: 856, column: 35, scope: !2131)
!2135 = !DILocation(line: 856, column: 51, scope: !2131, atomGroup: 119, atomRank: 2)
!2136 = !DILocation(line: 0, scope: !2131)
!2137 = !DILocation(line: 861, column: 55, scope: !2132)
!2138 = !DILocation(line: 861, column: 70, scope: !2132, atomGroup: 122, atomRank: 2)
!2139 = !DILocation(line: 861, column: 11, scope: !2132)
!2140 = !DILocation(line: 861, column: 43, scope: !2132)
!2141 = !DILocation(line: 861, column: 51, scope: !2132)
!2142 = !DILocation(line: 861, column: 53, scope: !2132, atomGroup: 122, atomRank: 1)
!2143 = !DILocation(line: 862, column: 64, scope: !2132)
!2144 = !DILocation(line: 862, column: 13, scope: !2132)
!2145 = !DILocation(line: 862, column: 25, scope: !2132)
!2146 = !DILocation(line: 862, column: 45, scope: !2132)
!2147 = !DILocation(line: 862, column: 55, scope: !2132)
!2148 = !DILocation(line: 862, column: 55, scope: !2132, atomGroup: 123, atomRank: 2)
!2149 = !DILocation(line: 862, column: 55, scope: !2132, atomGroup: 123, atomRank: 1)
!2150 = !DILocation(line: 863, column: 64, scope: !2132)
!2151 = !DILocation(line: 863, column: 13, scope: !2132)
!2152 = !DILocation(line: 863, column: 45, scope: !2132)
!2153 = !DILocation(line: 863, column: 53, scope: !2132)
!2154 = !DILocation(line: 863, column: 55, scope: !2132)
!2155 = !DILocation(line: 863, column: 55, scope: !2132, atomGroup: 124, atomRank: 2)
!2156 = !DILocation(line: 863, column: 55, scope: !2132, atomGroup: 124, atomRank: 1)
!2157 = !DILocation(line: 864, column: 5, scope: !2132)
!2158 = !DILocation(line: 865, column: 1, scope: !1645, atomGroup: 125, atomRank: 1)
!2159 = distinct !DISubprogram(name: "HudPrompt_DrawCommand", scope: !15, file: !15, line: 868, type: !414, scopeLine: 868, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2160, keyInstructions: true)
!2160 = !{!2161, !2162, !2165, !2168, !2171, !2174, !2175, !2176, !2177}
!2161 = !DILocalVariable(name: "i", scope: !2159, file: !15, line: 869, type: !5)
!2162 = !DILocalVariable(name: "side", scope: !2163, file: !15, line: 873, type: !2164)
!2163 = distinct !DILexicalBlock(scope: !2159, file: !15, line: 872, column: 5)
!2164 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !5)
!2165 = !DILocalVariable(name: "icon", scope: !2163, file: !15, line: 874, type: !2166)
!2166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2167, size: 32)
!2167 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !147)
!2168 = !DILocalVariable(name: "sprite", scope: !2163, file: !15, line: 875, type: !2169)
!2169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2170, size: 32)
!2170 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !57)
!2171 = !DILocalVariable(name: "__r2l14", scope: !2172, file: !15, line: 881, type: !7)
!2172 = distinct !DILexicalBlock(scope: !2173, file: !15, line: 881, column: 14)
!2173 = distinct !DILexicalBlock(scope: !2163, file: !15, line: 879, column: 13)
!2174 = !DILocalVariable(name: "__r2l15", scope: !2172, file: !15, line: 881, type: !7)
!2175 = !DILocalVariable(name: "__r2l16", scope: !2172, file: !15, line: 881, type: !5)
!2176 = !DILocalVariable(name: "__r2l17", scope: !2172, file: !15, line: 881, type: !7)
!2177 = !DILocalVariable(name: "spr", scope: !2178, file: !15, line: 887, type: !56)
!2178 = distinct !DILexicalBlock(scope: !2179, file: !15, line: 886, column: 29)
!2179 = distinct !DILexicalBlock(scope: !2159, file: !15, line: 886, column: 5)
!2180 = !DILocation(line: 873, column: 26, scope: !2163)
!2181 = !DILocation(line: 873, column: 38, scope: !2163)
!2182 = !DILocation(line: 873, column: 38, scope: !2163, atomGroup: 1, atomRank: 2)
!2183 = !DILocation(line: 0, scope: !2163)
!2184 = !DILocation(line: 874, column: 70, scope: !2163)
!2185 = !DILocation(line: 874, column: 54, scope: !2163)
!2186 = !DILocation(line: 875, column: 65, scope: !2163)
!2187 = !DILocation(line: 875, column: 53, scope: !2163, atomGroup: 3, atomRank: 2)
!2188 = !DILocation(line: 879, column: 14, scope: !2173)
!2189 = !DILocation(line: 879, column: 14, scope: !2173, atomGroup: 4, atomRank: 2)
!2190 = !DILocation(line: 879, column: 37, scope: !2173, atomGroup: 4, atomRank: 1)
!2191 = !DILocation(line: 879, column: 40, scope: !2173)
!2192 = !DILocation(line: 879, column: 52, scope: !2173)
!2193 = !DILocation(line: 879, column: 68, scope: !2173, atomGroup: 5, atomRank: 2)
!2194 = !DILocation(line: 879, column: 73, scope: !2173, atomGroup: 5, atomRank: 1)
!2195 = !DILocation(line: 880, column: 24, scope: !2173)
!2196 = !DILocation(line: 880, column: 29, scope: !2173, atomGroup: 6, atomRank: 2)
!2197 = !DILocation(line: 880, column: 33, scope: !2173, atomGroup: 6, atomRank: 1)
!2198 = !DILocation(line: 880, column: 43, scope: !2173)
!2199 = !DILocation(line: 880, column: 53, scope: !2173, atomGroup: 7, atomRank: 1)
!2200 = !DILocation(line: 881, column: 55, scope: !2172)
!2201 = !DILocation(line: 881, column: 39, scope: !2172)
!2202 = !DILocation(line: 881, column: 67, scope: !2172, atomGroup: 9, atomRank: 3)
!2203 = !DILocation(line: 881, column: 67, scope: !2172, atomGroup: 9, atomRank: 2)
!2204 = !DILocation(line: 0, scope: !2172)
!2205 = !DILocation(line: 881, column: 106, scope: !2172)
!2206 = !DILocation(line: 881, column: 111, scope: !2172)
!2207 = !DILocation(line: 881, column: 111, scope: !2172, atomGroup: 11, atomRank: 2)
!2208 = !DILocation(line: 881, column: 97, scope: !2172, atomGroup: 11, atomRank: 1)
!2209 = !DILocation(line: 881, column: 129, scope: !2172)
!2210 = !DILocation(line: 881, column: 121, scope: !2172)
!2211 = !DILocation(line: 881, column: 130, scope: !2172)
!2212 = !DILocation(line: 881, column: 97, scope: !2172)
!2213 = !DILocation(line: 881, column: 97, scope: !2172, atomGroup: 10, atomRank: 2)
!2214 = !DILocation(line: 881, column: 204, scope: !2172)
!2215 = !DILocation(line: 881, column: 202, scope: !2172, atomGroup: 13, atomRank: 2)
!2216 = !DILocation(line: 881, column: 222, scope: !2172)
!2217 = !DILocation(line: 881, column: 13, scope: !2173, atomGroup: 14, atomRank: 2)
!2218 = !DILocation(line: 880, column: 73, scope: !2173, atomGroup: 14, atomRank: 1)
!2219 = !DILocation(line: 886, column: 5, scope: !2159)
!2220 = !DILocation(line: 0, scope: !2159)
!2221 = !DILocation(line: 887, column: 44, scope: !2178)
!2222 = !DILocation(line: 887, column: 56, scope: !2178)
!2223 = !DILocation(line: 887, column: 44, scope: !2178, atomGroup: 19, atomRank: 2)
!2224 = !DILocation(line: 0, scope: !2178)
!2225 = !DILocation(line: 889, column: 38, scope: !2178)
!2226 = !DILocation(line: 889, column: 33, scope: !2178)
!2227 = !DILocation(line: 0, scope: !399, inlinedAt: !2228)
!2228 = distinct !DILocation(line: 889, column: 9, scope: !2178)
!2229 = !DILocation(line: 98, column: 47, scope: !399, inlinedAt: !2228)
!2230 = !DILocation(line: 98, column: 56, scope: !399, inlinedAt: !2228)
!2231 = !DILocation(line: 98, column: 35, scope: !399, inlinedAt: !2228, atomGroup: 1, atomRank: 2)
!2232 = !DILocation(line: 100, column: 8, scope: !399, inlinedAt: !2228)
!2233 = !DILocation(line: 100, column: 13, scope: !399, inlinedAt: !2228, atomGroup: 2, atomRank: 1)
!2234 = !DILocation(line: 890, column: 26, scope: !2178)
!2235 = !DILocation(line: 890, column: 31, scope: !2178)
!2236 = !DILocation(line: 890, column: 43, scope: !2178)
!2237 = !DILocation(line: 890, column: 9, scope: !2178)
!2238 = !DILocation(line: 891, column: 25, scope: !2178)
!2239 = !DILocation(line: 891, column: 37, scope: !2178)
!2240 = !DILocation(line: 891, column: 24, scope: !2178)
!2241 = !DILocation(line: 891, column: 62, scope: !2178)
!2242 = !DILocation(line: 891, column: 50, scope: !2178)
!2243 = !DILocation(line: 891, column: 9, scope: !2178)
!2244 = !DILocation(line: 892, column: 16, scope: !2178)
!2245 = !DILocation(line: 892, column: 28, scope: !2178)
!2246 = !DILocation(line: 892, column: 16, scope: !2178, atomGroup: 20, atomRank: 2)
!2247 = !DILocation(line: 893, column: 38, scope: !2178)
!2248 = !DILocation(line: 893, column: 33, scope: !2178)
!2249 = !DILocation(line: 0, scope: !399, inlinedAt: !2250)
!2250 = distinct !DILocation(line: 893, column: 9, scope: !2178)
!2251 = !DILocation(line: 98, column: 47, scope: !399, inlinedAt: !2250)
!2252 = !DILocation(line: 98, column: 56, scope: !399, inlinedAt: !2250)
!2253 = !DILocation(line: 98, column: 35, scope: !399, inlinedAt: !2250, atomGroup: 1, atomRank: 2)
!2254 = !DILocation(line: 100, column: 8, scope: !399, inlinedAt: !2250)
!2255 = !DILocation(line: 100, column: 13, scope: !399, inlinedAt: !2250, atomGroup: 2, atomRank: 1)
!2256 = !DILocation(line: 894, column: 26, scope: !2178)
!2257 = !DILocation(line: 894, column: 31, scope: !2178)
!2258 = !DILocation(line: 894, column: 43, scope: !2178)
!2259 = !DILocation(line: 894, column: 9, scope: !2178)
!2260 = !DILocation(line: 895, column: 25, scope: !2178)
!2261 = !DILocation(line: 895, column: 37, scope: !2178)
!2262 = !DILocation(line: 895, column: 24, scope: !2178)
!2263 = !DILocation(line: 895, column: 62, scope: !2178)
!2264 = !DILocation(line: 895, column: 50, scope: !2178)
!2265 = !DILocation(line: 895, column: 9, scope: !2178)
!2266 = !DILocation(line: 886, column: 25, scope: !2179, atomGroup: 21, atomRank: 2)
!2267 = !DILocation(line: 886, column: 19, scope: !2179, atomGroup: 17, atomRank: 1)
!2268 = !DILocation(line: 886, column: 5, scope: !2159, atomGroup: 18, atomRank: 1)
!2269 = distinct !{!2269, !2219, !2270}
!2270 = !DILocation(line: 896, column: 5, scope: !2159)
!2271 = !DILocation(line: 897, column: 1, scope: !2159, atomGroup: 23, atomRank: 1)
!2272 = !DISubprogram(name: "Port_EsenciaTechniqueBoost", scope: !15, file: !15, line: 877, type: !2273, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2273 = !DISubroutineType(types: !2274)
!2274 = !{!7, !7, !7, !7, !7}
!2275 = distinct !DISubprogram(name: "HudPrompt_SelectSide", scope: !15, file: !15, line: 911, type: !400, scopeLine: 911, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2276, keyInstructions: true)
!2276 = !{!2277, !2278}
!2277 = !DILocalVariable(name: "side", arg: 1, scope: !2275, file: !15, line: 911, type: !5)
!2278 = !DILocalVariable(name: "node", scope: !2275, file: !15, line: 912, type: !75)
!2279 = !DILocation(line: 0, scope: !2275)
!2280 = !DILocation(line: 914, column: 5, scope: !2275)
!2281 = !DILocation(line: 914, column: 17, scope: !2275)
!2282 = !DILocation(line: 914, column: 22, scope: !2275, atomGroup: 1, atomRank: 1)
!2283 = !DILocation(line: 916, column: 29, scope: !2275)
!2284 = !DILocation(line: 916, column: 19, scope: !2275)
!2285 = !DILocation(line: 916, column: 5, scope: !2275)
!2286 = !DILocation(line: 918, column: 13, scope: !2275)
!2287 = !DILocation(line: 918, column: 25, scope: !2275)
!2288 = !DILocation(line: 918, column: 13, scope: !2275, atomGroup: 2, atomRank: 2)
!2289 = !DILocation(line: 919, column: 30, scope: !2275)
!2290 = !DILocation(line: 919, column: 46, scope: !2275)
!2291 = !DILocation(line: 919, column: 18, scope: !2275)
!2292 = !DILocation(line: 919, column: 18, scope: !2275, atomGroup: 3, atomRank: 2)
!2293 = !DILocation(line: 919, column: 18, scope: !2275, atomGroup: 3, atomRank: 1)
!2294 = !DILocation(line: 920, column: 1, scope: !2275, atomGroup: 4, atomRank: 1)
!2295 = !DISubprogram(name: "Port_GsMarker", scope: !15, file: !15, line: 908, type: !400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2296 = distinct !DISubprogram(name: "HudPrompt_ShowCue", scope: !15, file: !15, line: 923, type: !414, scopeLine: 923, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!2297 = !DILocation(line: 924, column: 14, scope: !2298)
!2298 = distinct !DILexicalBlock(scope: !2296, file: !15, line: 924, column: 9)
!2299 = !DILocation(line: 924, column: 26, scope: !2298)
!2300 = !DILocation(line: 924, column: 35, scope: !2298, atomGroup: 1, atomRank: 2)
!2301 = !DILocation(line: 924, column: 35, scope: !2298, atomGroup: 1, atomRank: 1)
!2302 = !DILocation(line: 925, column: 30, scope: !2303, atomGroup: 2, atomRank: 1)
!2303 = distinct !DILexicalBlock(scope: !2298, file: !15, line: 924, column: 41)
!2304 = !DILocation(line: 926, column: 5, scope: !2303)
!2305 = !DILocation(line: 927, column: 1, scope: !2296, atomGroup: 3, atomRank: 1)
!2306 = distinct !DISubprogram(name: "HudPrompt_HideCue", scope: !15, file: !15, line: 930, type: !414, scopeLine: 930, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2307, keyInstructions: true)
!2307 = !{!2308}
!2308 = !DILocalVariable(name: "ramp", scope: !2306, file: !15, line: 931, type: !636)
!2309 = !DILocation(line: 931, column: 35, scope: !2306)
!2310 = !DILocation(line: 0, scope: !2306)
!2311 = !DILocation(line: 933, column: 26, scope: !2312)
!2312 = distinct !DILexicalBlock(scope: !2306, file: !15, line: 933, column: 9)
!2313 = !DILocation(line: 933, column: 35, scope: !2312, atomGroup: 2, atomRank: 2)
!2314 = !DILocation(line: 933, column: 35, scope: !2312, atomGroup: 2, atomRank: 1)
!2315 = !DILocation(line: 931, column: 47, scope: !2306, atomGroup: 1, atomRank: 2)
!2316 = !DILocation(line: 934, column: 20, scope: !2317)
!2317 = distinct !DILexicalBlock(scope: !2312, file: !15, line: 933, column: 40)
!2318 = !DILocation(line: 934, column: 9, scope: !2317)
!2319 = !DILocation(line: 935, column: 9, scope: !2317)
!2320 = !DILocation(line: 935, column: 21, scope: !2317)
!2321 = !DILocation(line: 935, column: 30, scope: !2317, atomGroup: 3, atomRank: 1)
!2322 = !DILocation(line: 936, column: 5, scope: !2317)
!2323 = !DILocation(line: 937, column: 1, scope: !2306, atomGroup: 4, atomRank: 1)
!2324 = distinct !DISubprogram(name: "HudPrompt_SetCueDim", scope: !15, file: !15, line: 940, type: !400, scopeLine: 940, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2325, keyInstructions: true)
!2325 = !{!2326}
!2326 = !DILocalVariable(name: "canAct", arg: 1, scope: !2324, file: !15, line: 940, type: !5)
!2327 = !DILocation(line: 0, scope: !2324)
!2328 = !DILocation(line: 941, column: 33, scope: !2324, atomGroup: 1, atomRank: 3)
!2329 = !DILocation(line: 941, column: 33, scope: !2324, atomGroup: 1, atomRank: 2)
!2330 = !DILocation(line: 941, column: 5, scope: !2324)
!2331 = !DILocation(line: 941, column: 17, scope: !2324)
!2332 = !DILocation(line: 941, column: 24, scope: !2324, atomGroup: 1, atomRank: 1)
!2333 = !DILocation(line: 942, column: 1, scope: !2324, atomGroup: 2, atomRank: 1)
!2334 = distinct !DISubprogram(name: "HudPrompt_SetButton", scope: !15, file: !15, line: 948, type: !2335, scopeLine: 948, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2337, keyInstructions: true)
!2335 = !DISubroutineType(types: !2336)
!2336 = !{null, !5, !5, !5}
!2337 = !{!2338, !2339, !2340, !2341}
!2338 = !DILocalVariable(name: "side", arg: 1, scope: !2334, file: !15, line: 948, type: !5)
!2339 = !DILocalVariable(name: "button", arg: 2, scope: !2334, file: !15, line: 948, type: !5)
!2340 = !DILocalVariable(name: "group", arg: 3, scope: !2334, file: !15, line: 948, type: !5)
!2341 = !DILocalVariable(name: "icon", scope: !2334, file: !15, line: 949, type: !56)
!2342 = !DILocation(line: 0, scope: !2334)
!2343 = !DILocation(line: 949, column: 41, scope: !2334)
!2344 = !DILocation(line: 949, column: 53, scope: !2334)
!2345 = !DILocation(line: 949, column: 41, scope: !2334, atomGroup: 1, atomRank: 2)
!2346 = !DILocation(line: 951, column: 17, scope: !2334)
!2347 = !DILocation(line: 951, column: 5, scope: !2334)
!2348 = !DILocation(line: 951, column: 32, scope: !2334, atomGroup: 2, atomRank: 1)
!2349 = !DILocation(line: 952, column: 15, scope: !2350)
!2350 = distinct !DILexicalBlock(scope: !2334, file: !15, line: 952, column: 9)
!2351 = !DILocation(line: 952, column: 27, scope: !2350)
!2352 = !DILocation(line: 952, column: 42, scope: !2350)
!2353 = !DILocation(line: 952, column: 47, scope: !2350, atomGroup: 3, atomRank: 2)
!2354 = !DILocation(line: 952, column: 52, scope: !2350, atomGroup: 3, atomRank: 1)
!2355 = !DILocation(line: 952, column: 71, scope: !2350)
!2356 = !DILocation(line: 952, column: 55, scope: !2350)
!2357 = !DILocation(line: 952, column: 82, scope: !2350, atomGroup: 4, atomRank: 2)
!2358 = !DILocation(line: 952, column: 52, scope: !2350, atomGroup: 4, atomRank: 1)
!2359 = !DILocation(line: 955, column: 25, scope: !2360)
!2360 = distinct !DILexicalBlock(scope: !2334, file: !15, line: 955, column: 9)
!2361 = !DILocation(line: 955, column: 9, scope: !2360)
!2362 = !DILocation(line: 955, column: 37, scope: !2360, atomGroup: 6, atomRank: 2)
!2363 = !DILocation(line: 955, column: 37, scope: !2360, atomGroup: 6, atomRank: 1)
!2364 = !DILocation(line: 958, column: 21, scope: !2334)
!2365 = !DILocation(line: 958, column: 5, scope: !2334)
!2366 = !DILocation(line: 958, column: 32, scope: !2334, atomGroup: 8, atomRank: 1)
!2367 = !DILocation(line: 959, column: 5, scope: !2334, atomGroup: 9, atomRank: 1)
!2368 = !DILocation(line: 961, column: 13, scope: !2369)
!2369 = distinct !DILexicalBlock(scope: !2334, file: !15, line: 959, column: 21)
!2370 = !DILocation(line: 961, column: 25, scope: !2369)
!2371 = !DILocation(line: 961, column: 40, scope: !2369, atomGroup: 10, atomRank: 1)
!2372 = !DILocation(line: 964, column: 13, scope: !2369, atomGroup: 13, atomRank: 1)
!2373 = !DILocation(line: 966, column: 13, scope: !2369)
!2374 = !DILocation(line: 966, column: 25, scope: !2369)
!2375 = !DILocation(line: 966, column: 40, scope: !2369, atomGroup: 14, atomRank: 1)
!2376 = !DILocation(line: 969, column: 13, scope: !2369, atomGroup: 17, atomRank: 1)
!2377 = !DILocation(line: 971, column: 13, scope: !2369)
!2378 = !DILocation(line: 971, column: 25, scope: !2369)
!2379 = !DILocation(line: 971, column: 40, scope: !2369, atomGroup: 18, atomRank: 1)
!2380 = !DILocation(line: 974, column: 13, scope: !2369, atomGroup: 21, atomRank: 1)
!2381 = !DILocation(line: 976, column: 13, scope: !2369)
!2382 = !DILocation(line: 976, column: 25, scope: !2369)
!2383 = !DILocation(line: 976, column: 40, scope: !2369, atomGroup: 22, atomRank: 1)
!2384 = !DILocation(line: 979, column: 13, scope: !2369, atomGroup: 25, atomRank: 1)
!2385 = !DILocation(line: 981, column: 13, scope: !2369)
!2386 = !DILocation(line: 981, column: 25, scope: !2369)
!2387 = !DILocation(line: 981, column: 40, scope: !2369, atomGroup: 26, atomRank: 1)
!2388 = !DILocation(line: 984, column: 13, scope: !2369, atomGroup: 29, atomRank: 1)
!2389 = !DILocation(line: 986, column: 13, scope: !2369)
!2390 = !DILocation(line: 986, column: 25, scope: !2369)
!2391 = !DILocation(line: 986, column: 40, scope: !2369, atomGroup: 30, atomRank: 1)
!2392 = !DILocation(line: 989, column: 13, scope: !2369, atomGroup: 33, atomRank: 1)
!2393 = !DILocation(line: 991, column: 13, scope: !2369)
!2394 = !DILocation(line: 991, column: 25, scope: !2369)
!2395 = !DILocation(line: 991, column: 40, scope: !2369, atomGroup: 34, atomRank: 1)
!2396 = !DILocation(line: 994, column: 13, scope: !2369, atomGroup: 37, atomRank: 1)
!2397 = !DILocation(line: 996, column: 13, scope: !2369)
!2398 = !DILocation(line: 996, column: 25, scope: !2369)
!2399 = !DILocation(line: 996, column: 40, scope: !2369, atomGroup: 38, atomRank: 1)
!2400 = !DILocation(line: 999, column: 13, scope: !2369, atomGroup: 41, atomRank: 1)
!2401 = !DILocation(line: 1001, column: 13, scope: !2369)
!2402 = !DILocation(line: 1001, column: 25, scope: !2369)
!2403 = !DILocation(line: 1001, column: 40, scope: !2369, atomGroup: 42, atomRank: 1)
!2404 = !DILocation(line: 1004, column: 13, scope: !2369, atomGroup: 45, atomRank: 1)
!2405 = !DILocation(line: 1006, column: 13, scope: !2369)
!2406 = !DILocation(line: 1006, column: 25, scope: !2369)
!2407 = !DILocation(line: 1006, column: 40, scope: !2369, atomGroup: 46, atomRank: 1)
!2408 = !DILocation(line: 1009, column: 13, scope: !2369, atomGroup: 49, atomRank: 1)
!2409 = !DILocation(line: 1011, column: 13, scope: !2369)
!2410 = !DILocation(line: 1011, column: 25, scope: !2369)
!2411 = !DILocation(line: 1011, column: 40, scope: !2369, atomGroup: 50, atomRank: 1)
!2412 = !DILocation(line: 1014, column: 13, scope: !2369, atomGroup: 53, atomRank: 1)
!2413 = !DILocation(line: 1016, column: 13, scope: !2369)
!2414 = !DILocation(line: 1016, column: 25, scope: !2369)
!2415 = !DILocation(line: 1016, column: 40, scope: !2369, atomGroup: 54, atomRank: 1)
!2416 = !DILocation(line: 1019, column: 13, scope: !2369, atomGroup: 57, atomRank: 1)
!2417 = !DILocation(line: 1021, column: 23, scope: !2418, atomGroup: 58, atomRank: 2)
!2418 = distinct !DILexicalBlock(scope: !2369, file: !15, line: 1021, column: 17)
!2419 = !DILocation(line: 1021, column: 23, scope: !2418, atomGroup: 58, atomRank: 1)
!2420 = !DILocation(line: 1022, column: 35, scope: !2421)
!2421 = distinct !DILexicalBlock(scope: !2418, file: !15, line: 1021, column: 29)
!2422 = !DILocation(line: 1022, column: 41, scope: !2421)
!2423 = !DILocation(line: 1022, column: 53, scope: !2421)
!2424 = !DILocation(line: 1022, column: 17, scope: !2421)
!2425 = !DILocation(line: 1023, column: 17, scope: !2421)
!2426 = !DILocation(line: 1023, column: 29, scope: !2421)
!2427 = !DILocation(line: 1023, column: 45, scope: !2421, atomGroup: 59, atomRank: 1)
!2428 = !DILocation(line: 1024, column: 17, scope: !2421)
!2429 = !DILocation(line: 1026, column: 13, scope: !2421)
!2430 = !DILocation(line: 0, scope: !2369)
!2431 = !DILocation(line: 1030, column: 1, scope: !2334, atomGroup: 63, atomRank: 1)
!2432 = distinct !DISubprogram(name: "Port_HudPromptSetCommand", scope: !15, file: !15, line: 1036, type: !2433, scopeLine: 1036, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2436, keyInstructions: true)
!2433 = !DISubroutineType(types: !2434)
!2434 = !{null, !5, !5, !5, !2435, !2435, !5}
!2435 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !5, size: 64)
!2436 = !{!2437, !2438, !2439, !2440, !2441, !2442, !2443, !2446, !2447, !2460, !2463}
!2437 = !DILocalVariable(name: "side", arg: 1, scope: !2432, file: !15, line: 1036, type: !5)
!2438 = !DILocalVariable(name: "actor", arg: 2, scope: !2432, file: !15, line: 1036, type: !5)
!2439 = !DILocalVariable(name: "count", arg: 3, scope: !2432, file: !15, line: 1036, type: !5)
!2440 = !DILocalVariable(name: "icons", arg: 4, scope: !2432, file: !15, line: 1036, type: !2435)
!2441 = !DILocalVariable(name: "modes", arg: 5, scope: !2432, file: !15, line: 1036, type: !2435)
!2442 = !DILocalVariable(name: "nameIdx", arg: 6, scope: !2432, file: !15, line: 1036, type: !5)
!2443 = !DILocalVariable(name: "name", scope: !2432, file: !15, line: 1037, type: !2444)
!2444 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 2560, elements: !2445)
!2445 = !{!25}
!2446 = !DILocalVariable(name: "i", scope: !2432, file: !15, line: 1041, type: !5)
!2447 = !DILocalVariable(name: "obj", scope: !2448, file: !15, line: 1051, type: !2450)
!2448 = distinct !DILexicalBlock(scope: !2449, file: !15, line: 1050, column: 23)
!2449 = distinct !DILexicalBlock(scope: !2432, file: !15, line: 1050, column: 9)
!2450 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2451, size: 32)
!2451 = !DIDerivedType(tag: DW_TAG_typedef, name: "HudPromptObj", file: !15, line: 45, baseType: !2452)
!2452 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "HudPromptObj", file: !15, line: 38, size: 1536, elements: !2453)
!2453 = !{!2454, !2458}
!2454 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !2452, file: !15, line: 39, baseType: !2455, size: 1504)
!2455 = !DICompositeType(tag: DW_TAG_array_type, baseType: !8, size: 1504, elements: !2456)
!2456 = !{!2457}
!2457 = !DISubrange(count: 188)
!2458 = !DIDerivedType(tag: DW_TAG_member, name: "skillScript", scope: !2452, file: !15, line: 41, baseType: !2459, size: 32, offset: 1504)
!2459 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 32)
!2460 = !DILocalVariable(name: "same", scope: !2461, file: !15, line: 1058, type: !5)
!2461 = distinct !DILexicalBlock(scope: !2462, file: !15, line: 1057, column: 40)
!2462 = distinct !DILexicalBlock(scope: !2432, file: !15, line: 1057, column: 9)
!2463 = !DILocalVariable(name: "name", scope: !2464, file: !15, line: 1081, type: !636)
!2464 = distinct !DILexicalBlock(scope: !2465, file: !15, line: 1080, column: 22)
!2465 = distinct !DILexicalBlock(scope: !2432, file: !15, line: 1080, column: 9)
!2466 = distinct !DIAssignID()
!2467 = !DILocation(line: 0, scope: !2432)
!2468 = !DILocation(line: 1037, column: 5, scope: !2432)
!2469 = !DILocation(line: 1037, column: 9, scope: !2432, atomGroup: 1, atomRank: 1)
!2470 = distinct !DIAssignID()
!2471 = !DILocation(line: 1043, column: 15, scope: !2472, atomGroup: 2, atomRank: 2)
!2472 = distinct !DILexicalBlock(scope: !2432, file: !15, line: 1043, column: 9)
!2473 = !DILocation(line: 1043, column: 15, scope: !2472, atomGroup: 2, atomRank: 1)
!2474 = !DILocation(line: 1046, column: 9, scope: !2475)
!2475 = distinct !DILexicalBlock(scope: !2432, file: !15, line: 1046, column: 9)
!2476 = !DILocation(line: 1046, column: 21, scope: !2475)
!2477 = !DILocation(line: 1046, column: 36, scope: !2475, atomGroup: 4, atomRank: 2)
!2478 = !DILocation(line: 1046, column: 36, scope: !2475, atomGroup: 4, atomRank: 1)
!2479 = !DILocation(line: 1050, column: 17, scope: !2449, atomGroup: 6, atomRank: 2)
!2480 = !DILocation(line: 1050, column: 17, scope: !2449, atomGroup: 6, atomRank: 1)
!2481 = !DILocation(line: 1051, column: 45, scope: !2448, atomGroup: 7, atomRank: 3)
!2482 = !DILocation(line: 1051, column: 45, scope: !2448, atomGroup: 7, atomRank: 2)
!2483 = !DILocation(line: 0, scope: !2448)
!2484 = !DILocation(line: 1053, column: 26, scope: !2448, atomGroup: 8, atomRank: 2)
!2485 = !DILocation(line: 1053, column: 26, scope: !2448, atomGroup: 8, atomRank: 1)
!2486 = !DILocation(line: 1053, column: 37, scope: !2448)
!2487 = !DILocation(line: 1053, column: 26, scope: !2448)
!2488 = !DILocation(line: 1052, column: 9, scope: !2448)
!2489 = !DILocation(line: 1054, column: 14, scope: !2490)
!2490 = distinct !DILexicalBlock(scope: !2448, file: !15, line: 1054, column: 13)
!2491 = !DILocation(line: 1054, column: 14, scope: !2490, atomGroup: 9, atomRank: 2)
!2492 = !DILocation(line: 1054, column: 13, scope: !2490, atomGroup: 9, atomRank: 1)
!2493 = !DILocation(line: 1057, column: 9, scope: !2462)
!2494 = !DILocation(line: 1055, column: 5, scope: !2448)
!2495 = !DILocation(line: 1057, column: 21, scope: !2462)
!2496 = !DILocation(line: 1057, column: 34, scope: !2462, atomGroup: 11, atomRank: 2)
!2497 = !DILocation(line: 1057, column: 34, scope: !2462, atomGroup: 11, atomRank: 1)
!2498 = !DILocation(line: 0, scope: !2461)
!2499 = !DILocation(line: 1060, column: 21, scope: !2500, atomGroup: 13, atomRank: 2)
!2500 = distinct !DILexicalBlock(scope: !2461, file: !15, line: 1060, column: 13)
!2501 = !DILocation(line: 1060, column: 26, scope: !2500, atomGroup: 13, atomRank: 1)
!2502 = !DILocation(line: 1060, column: 36, scope: !2500)
!2503 = !DILocation(line: 1060, column: 29, scope: !2500)
!2504 = !DILocation(line: 1060, column: 78, scope: !2500, atomGroup: 14, atomRank: 2)
!2505 = !DILocation(line: 1060, column: 26, scope: !2500, atomGroup: 14, atomRank: 1)
!2506 = !DILocation(line: 1065, column: 23, scope: !2507, atomGroup: 17, atomRank: 1)
!2507 = distinct !DILexicalBlock(scope: !2461, file: !15, line: 1065, column: 9)
!2508 = !DILocation(line: 1065, column: 9, scope: !2461)
!2509 = !DILocation(line: 1065, column: 9, scope: !2461, atomGroup: 181, atomRank: 1)
!2510 = !DILocation(line: 1066, column: 17, scope: !2511)
!2511 = distinct !DILexicalBlock(scope: !2512, file: !15, line: 1066, column: 17)
!2512 = distinct !DILexicalBlock(scope: !2507, file: !15, line: 1065, column: 37)
!2513 = !DILocation(line: 1066, column: 29, scope: !2511)
!2514 = !DILocation(line: 1066, column: 59, scope: !2511)
!2515 = !DILocation(line: 1066, column: 26, scope: !2511, atomGroup: 19, atomRank: 2)
!2516 = !DILocation(line: 1069, column: 17, scope: !2517)
!2517 = distinct !DILexicalBlock(scope: !2512, file: !15, line: 1069, column: 17)
!2518 = !DILocation(line: 1069, column: 29, scope: !2517)
!2519 = !DILocation(line: 1069, column: 59, scope: !2517)
!2520 = !DILocation(line: 1069, column: 26, scope: !2517, atomGroup: 21, atomRank: 2)
!2521 = !DILocation(line: 1065, column: 33, scope: !2507, atomGroup: 23, atomRank: 2)
!2522 = !DILocation(line: 1066, column: 26, scope: !2511, atomGroup: 292, atomRank: 2)
!2523 = !DILocation(line: 1069, column: 26, scope: !2517, atomGroup: 293, atomRank: 2)
!2524 = !DILocation(line: 1069, column: 26, scope: !2517, atomGroup: 293, atomRank: 1)
!2525 = !DILocation(line: 1065, column: 33, scope: !2507, atomGroup: 294, atomRank: 2)
!2526 = !DILocation(line: 1065, column: 9, scope: !2461, atomGroup: 296, atomRank: 1)
!2527 = distinct !{!2527, !2508, !2528}
!2528 = !DILocation(line: 1072, column: 9, scope: !2461)
!2529 = !DILocation(line: 1065, column: 9, scope: !2461, atomGroup: 18, atomRank: 1)
!2530 = !DILocation(line: 1066, column: 26, scope: !2511, atomGroup: 287, atomRank: 2)
!2531 = !DILocation(line: 1069, column: 26, scope: !2517, atomGroup: 288, atomRank: 2)
!2532 = !DILocation(line: 1069, column: 26, scope: !2517, atomGroup: 288, atomRank: 1)
!2533 = !DILocation(line: 1069, column: 26, scope: !2517, atomGroup: 21, atomRank: 1)
!2534 = !DILocation(line: 1073, column: 24, scope: !2535)
!2535 = distinct !DILexicalBlock(scope: !2461, file: !15, line: 1073, column: 13)
!2536 = !DILocation(line: 1073, column: 21, scope: !2535, atomGroup: 25, atomRank: 2)
!2537 = !DILocation(line: 1076, column: 13, scope: !2538, atomGroup: 27, atomRank: 2)
!2538 = distinct !DILexicalBlock(scope: !2461, file: !15, line: 1076, column: 13)
!2539 = !DILocation(line: 1080, column: 17, scope: !2465, atomGroup: 29, atomRank: 2)
!2540 = !DILocation(line: 1080, column: 17, scope: !2465, atomGroup: 29, atomRank: 1)
!2541 = !DILocation(line: 1081, column: 51, scope: !2464)
!2542 = !DILocation(line: 1081, column: 39, scope: !2464, atomGroup: 30, atomRank: 2)
!2543 = !DILocation(line: 0, scope: !2464)
!2544 = !DILocation(line: 1083, column: 28, scope: !2545)
!2545 = distinct !DILexicalBlock(scope: !2464, file: !15, line: 1083, column: 13)
!2546 = !DILocation(line: 1083, column: 20, scope: !2545, atomGroup: 31, atomRank: 2)
!2547 = !DILocation(line: 1083, column: 20, scope: !2545, atomGroup: 31, atomRank: 1)
!2548 = !DILocation(line: 1084, column: 24, scope: !2549)
!2549 = distinct !DILexicalBlock(scope: !2545, file: !15, line: 1083, column: 35)
!2550 = !DILocation(line: 1084, column: 13, scope: !2549)
!2551 = !DILocation(line: 1085, column: 9, scope: !2549)
!2552 = !DILocation(line: 1086, column: 25, scope: !2553)
!2553 = distinct !DILexicalBlock(scope: !2545, file: !15, line: 1085, column: 16)
!2554 = !DILocation(line: 1086, column: 13, scope: !2553)
!2555 = !DILocation(line: 1086, column: 39, scope: !2553, atomGroup: 32, atomRank: 1)
!2556 = !DILocation(line: 1090, column: 16, scope: !2557)
!2557 = distinct !DILexicalBlock(scope: !2465, file: !15, line: 1088, column: 12)
!2558 = !DILocation(line: 1090, column: 9, scope: !2557)
!2559 = !DILocation(line: 1092, column: 9, scope: !2557)
!2560 = !DILocation(line: 1092, column: 21, scope: !2557)
!2561 = !DILocation(line: 1092, column: 35, scope: !2557, atomGroup: 33, atomRank: 1)
!2562 = !DILocation(line: 1094, column: 9, scope: !2563)
!2563 = distinct !DILexicalBlock(scope: !2432, file: !15, line: 1094, column: 9)
!2564 = !DILocation(line: 1094, column: 21, scope: !2563)
!2565 = !DILocation(line: 1094, column: 34, scope: !2563, atomGroup: 34, atomRank: 2)
!2566 = !DILocation(line: 1094, column: 34, scope: !2563, atomGroup: 34, atomRank: 1)
!2567 = !DILocation(line: 1095, column: 25, scope: !2568)
!2568 = distinct !DILexicalBlock(scope: !2563, file: !15, line: 1094, column: 40)
!2569 = !DILocation(line: 1095, column: 9, scope: !2568)
!2570 = !DILocation(line: 1095, column: 37, scope: !2568, atomGroup: 35, atomRank: 1)
!2571 = !DILocation(line: 1097, column: 5, scope: !2432)
!2572 = !DILocation(line: 1096, column: 5, scope: !2568)
!2573 = !DILocation(line: 1097, column: 17, scope: !2432)
!2574 = !DILocation(line: 1097, column: 30, scope: !2432, atomGroup: 36, atomRank: 1)
!2575 = !DILocation(line: 1098, column: 5, scope: !2432)
!2576 = !DILocation(line: 1098, column: 17, scope: !2432)
!2577 = !DILocation(line: 1098, column: 33, scope: !2432, atomGroup: 37, atomRank: 1)
!2578 = !DILocation(line: 1099, column: 5, scope: !2432, atomGroup: 183, atomRank: 1)
!2579 = !DILocation(line: 1100, column: 15, scope: !2580, atomGroup: 41, atomRank: 2)
!2580 = distinct !DILexicalBlock(scope: !2581, file: !15, line: 1100, column: 13)
!2581 = distinct !DILexicalBlock(scope: !2582, file: !15, line: 1099, column: 29)
!2582 = distinct !DILexicalBlock(scope: !2432, file: !15, line: 1099, column: 5)
!2583 = !DILocation(line: 1100, column: 15, scope: !2580, atomGroup: 41, atomRank: 1)
!2584 = !DILocation(line: 1101, column: 50, scope: !2585)
!2585 = distinct !DILexicalBlock(scope: !2580, file: !15, line: 1100, column: 24)
!2586 = !DILocation(line: 1101, column: 50, scope: !2585, atomGroup: 42, atomRank: 2)
!2587 = !DILocation(line: 1101, column: 13, scope: !2585)
!2588 = !DILocation(line: 1101, column: 29, scope: !2585)
!2589 = !DILocation(line: 1101, column: 48, scope: !2585, atomGroup: 42, atomRank: 1)
!2590 = !DILocation(line: 1102, column: 13, scope: !2585)
!2591 = !DILocation(line: 1102, column: 43, scope: !2585)
!2592 = !DILocation(line: 1102, column: 49, scope: !2585, atomGroup: 43, atomRank: 1)
!2593 = !DILocation(line: 1103, column: 13, scope: !2585)
!2594 = !DILocation(line: 1103, column: 43, scope: !2585)
!2595 = !DILocation(line: 1103, column: 49, scope: !2585, atomGroup: 44, atomRank: 1)
!2596 = !DILocation(line: 1104, column: 50, scope: !2585)
!2597 = !DILocation(line: 1104, column: 50, scope: !2585, atomGroup: 45, atomRank: 2)
!2598 = !DILocation(line: 1104, column: 13, scope: !2585)
!2599 = !DILocation(line: 1104, column: 43, scope: !2585)
!2600 = !DILocation(line: 1104, column: 48, scope: !2585, atomGroup: 45, atomRank: 1)
!2601 = !DILocation(line: 1105, column: 13, scope: !2585)
!2602 = !DILocation(line: 1105, column: 43, scope: !2585)
!2603 = !DILocation(line: 1105, column: 51, scope: !2585, atomGroup: 46, atomRank: 1)
!2604 = !DILocation(line: 1106, column: 22, scope: !2605)
!2605 = distinct !DILexicalBlock(scope: !2585, file: !15, line: 1106, column: 17)
!2606 = !DILocation(line: 1106, column: 31, scope: !2605, atomGroup: 47, atomRank: 2)
!2607 = !DILocation(line: 1106, column: 36, scope: !2605, atomGroup: 47, atomRank: 1)
!2608 = !DILocation(line: 1106, column: 39, scope: !2605)
!2609 = !DILocation(line: 1106, column: 48, scope: !2605, atomGroup: 48, atomRank: 2)
!2610 = !DILocation(line: 1106, column: 36, scope: !2605, atomGroup: 48, atomRank: 1)
!2611 = !DILocation(line: 1107, column: 17, scope: !2612)
!2612 = distinct !DILexicalBlock(scope: !2605, file: !15, line: 1106, column: 54)
!2613 = !DILocation(line: 1107, column: 47, scope: !2612)
!2614 = !DILocation(line: 1107, column: 55, scope: !2612, atomGroup: 49, atomRank: 1)
!2615 = !DILocation(line: 1108, column: 13, scope: !2612)
!2616 = !DILocation(line: 1110, column: 21, scope: !2617)
!2617 = distinct !DILexicalBlock(scope: !2580, file: !15, line: 1109, column: 16)
!2618 = !DILocation(line: 1110, column: 37, scope: !2617)
!2619 = !DILocation(line: 1110, column: 20, scope: !2617)
!2620 = !DILocation(line: 1110, column: 13, scope: !2617)
!2621 = !DILocation(line: 1099, column: 25, scope: !2582, atomGroup: 50, atomRank: 2)
!2622 = !DILocation(line: 1099, column: 19, scope: !2582, atomGroup: 39, atomRank: 1)
!2623 = !DILocation(line: 1099, column: 5, scope: !2432, atomGroup: 40, atomRank: 1)
!2624 = distinct !{!2624, !2625, !2626}
!2625 = !DILocation(line: 1099, column: 5, scope: !2432)
!2626 = !DILocation(line: 1112, column: 5, scope: !2432)
!2627 = !DILocation(line: 1113, column: 1, scope: !2432)
!2628 = !DILocation(line: 1113, column: 1, scope: !2432, atomGroup: 52, atomRank: 1)
!2629 = !DISubprogram(name: "BtlCtrl_GetObj", scope: !15, file: !15, line: 83, type: !2630, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2630 = !DISubroutineType(types: !2631)
!2631 = !{!2632, !5}
!2632 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2451, size: 64)
!2633 = !DISubprogram(name: "BtlText_CopyName", scope: !15, file: !15, line: 80, type: !2634, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2634 = !DISubroutineType(types: !2635)
!2635 = !{null, !2636, !5, !2637, !5}
!2636 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!2637 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2638, size: 64)
!2638 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!2639 = !DISubprogram(name: "memcmp", scope: !15, file: !15, line: 1060, type: !1278, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!2640 = !DISubprogram(name: "memcpy", scope: !15, file: !15, line: 1090, type: !1278, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!2641 = !DISubprogram(name: "memset", scope: !15, file: !15, line: 86, type: !2642, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2642 = !DISubroutineType(types: !2643)
!2643 = !{!2644, !2644, !5, !10}
!2644 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!2645 = distinct !DISubprogram(name: "HudPrompt_ClearCommand", scope: !15, file: !15, line: 1117, type: !400, scopeLine: 1117, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2646, keyInstructions: true)
!2646 = !{!2647, !2648}
!2647 = !DILocalVariable(name: "side", arg: 1, scope: !2645, file: !15, line: 1117, type: !5)
!2648 = !DILocalVariable(name: "name", scope: !2645, file: !15, line: 1118, type: !636)
!2649 = !DILocation(line: 0, scope: !2645)
!2650 = !DILocation(line: 1118, column: 35, scope: !2645)
!2651 = !DILocation(line: 1118, column: 47, scope: !2645)
!2652 = !DILocation(line: 1118, column: 35, scope: !2645, atomGroup: 1, atomRank: 2)
!2653 = !DILocation(line: 1120, column: 21, scope: !2654)
!2654 = distinct !DILexicalBlock(scope: !2645, file: !15, line: 1120, column: 9)
!2655 = !DILocation(line: 1120, column: 9, scope: !2654)
!2656 = !DILocation(line: 1120, column: 9, scope: !2654, atomGroup: 2, atomRank: 2)
!2657 = !DILocation(line: 1120, column: 9, scope: !2654, atomGroup: 2, atomRank: 1)
!2658 = !DILocation(line: 1121, column: 34, scope: !2659, atomGroup: 3, atomRank: 1)
!2659 = distinct !DILexicalBlock(scope: !2654, file: !15, line: 1120, column: 35)
!2660 = !DILocation(line: 1122, column: 14, scope: !2661)
!2661 = distinct !DILexicalBlock(scope: !2659, file: !15, line: 1122, column: 13)
!2662 = !DILocation(line: 1122, column: 32, scope: !2661)
!2663 = !DILocation(line: 1122, column: 38, scope: !2661)
!2664 = !DILocation(line: 1122, column: 38, scope: !2661, atomGroup: 4, atomRank: 2)
!2665 = !DILocation(line: 0, scope: !2661)
!2666 = !DILocation(line: 1122, column: 13, scope: !2661, atomGroup: 4, atomRank: 1)
!2667 = !DILocation(line: 1123, column: 41, scope: !2668, atomGroup: 5, atomRank: 1)
!2668 = distinct !DILexicalBlock(scope: !2661, file: !15, line: 1122, column: 48)
!2669 = !DILocation(line: 1124, column: 23, scope: !2668)
!2670 = !DILocation(line: 1124, column: 13, scope: !2668)
!2671 = !DILocation(line: 1125, column: 9, scope: !2668)
!2672 = !DILocation(line: 1126, column: 41, scope: !2673, atomGroup: 6, atomRank: 1)
!2673 = distinct !DILexicalBlock(scope: !2661, file: !15, line: 1125, column: 16)
!2674 = !DILocation(line: 1127, column: 32, scope: !2675)
!2675 = distinct !DILexicalBlock(scope: !2673, file: !15, line: 1127, column: 17)
!2676 = !DILocation(line: 1127, column: 24, scope: !2675, atomGroup: 7, atomRank: 2)
!2677 = !DILocation(line: 1127, column: 24, scope: !2675, atomGroup: 7, atomRank: 1)
!2678 = !DILocation(line: 1128, column: 28, scope: !2679)
!2679 = distinct !DILexicalBlock(scope: !2675, file: !15, line: 1127, column: 39)
!2680 = !DILocation(line: 1128, column: 17, scope: !2679)
!2681 = !DILocation(line: 1129, column: 17, scope: !2679, atomGroup: 8, atomRank: 1)
!2682 = !DILocation(line: 1132, column: 9, scope: !2659)
!2683 = !DILocation(line: 1132, column: 21, scope: !2659)
!2684 = !DILocation(line: 1132, column: 35, scope: !2659, atomGroup: 9, atomRank: 1)
!2685 = !DILocation(line: 1133, column: 5, scope: !2659)
!2686 = !DILocation(line: 1134, column: 1, scope: !2645, atomGroup: 10, atomRank: 1)
!2687 = !DISubprogram(name: "Ramp_Stop", scope: !131, file: !131, line: 39, type: !2688, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2688 = !DISubroutineType(types: !2689)
!2689 = !{null, !395}
!2690 = distinct !DISubprogram(name: "HudPrompt_AcceptCommand", scope: !15, file: !15, line: 1137, type: !400, scopeLine: 1137, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2691, keyInstructions: true)
!2691 = !{!2692, !2693, !2694}
!2692 = !DILocalVariable(name: "side", arg: 1, scope: !2690, file: !15, line: 1137, type: !5)
!2693 = !DILocalVariable(name: "on", scope: !2690, file: !15, line: 1138, type: !5)
!2694 = !DILocalVariable(name: "name", scope: !2690, file: !15, line: 1139, type: !636)
!2695 = !DILocation(line: 0, scope: !2690)
!2696 = !DILocation(line: 1138, column: 14, scope: !2690)
!2697 = !DILocation(line: 1138, column: 26, scope: !2690)
!2698 = !DILocation(line: 1138, column: 14, scope: !2690, atomGroup: 1, atomRank: 2)
!2699 = !DILocation(line: 1139, column: 47, scope: !2690)
!2700 = !DILocation(line: 1139, column: 35, scope: !2690, atomGroup: 2, atomRank: 2)
!2701 = !DILocation(line: 1141, column: 9, scope: !2702, atomGroup: 3, atomRank: 2)
!2702 = distinct !DILexicalBlock(scope: !2690, file: !15, line: 1141, column: 9)
!2703 = !DILocation(line: 1141, column: 9, scope: !2702, atomGroup: 3, atomRank: 1)
!2704 = !DILocation(line: 1142, column: 34, scope: !2705, atomGroup: 4, atomRank: 1)
!2705 = distinct !DILexicalBlock(scope: !2702, file: !15, line: 1141, column: 13)
!2706 = !DILocation(line: 1143, column: 9, scope: !2705)
!2707 = !DILocation(line: 1143, column: 25, scope: !2705)
!2708 = !DILocation(line: 1143, column: 37, scope: !2705, atomGroup: 5, atomRank: 1)
!2709 = !DILocation(line: 1144, column: 28, scope: !2710)
!2710 = distinct !DILexicalBlock(scope: !2705, file: !15, line: 1144, column: 13)
!2711 = !DILocation(line: 1144, column: 20, scope: !2710, atomGroup: 6, atomRank: 2)
!2712 = !DILocation(line: 1144, column: 20, scope: !2710, atomGroup: 6, atomRank: 1)
!2713 = !DILocation(line: 1145, column: 24, scope: !2714)
!2714 = distinct !DILexicalBlock(scope: !2710, file: !15, line: 1144, column: 35)
!2715 = !DILocation(line: 1145, column: 13, scope: !2714)
!2716 = !DILocation(line: 1146, column: 13, scope: !2714, atomGroup: 7, atomRank: 1)
!2717 = !DILocation(line: 1148, column: 9, scope: !2705)
!2718 = !DILocation(line: 1148, column: 21, scope: !2705)
!2719 = !DILocation(line: 1148, column: 35, scope: !2705, atomGroup: 8, atomRank: 1)
!2720 = !DILocation(line: 1149, column: 5, scope: !2705)
!2721 = !DILocation(line: 1150, column: 1, scope: !2690, atomGroup: 9, atomRank: 1)
!2722 = distinct !DISubprogram(name: "HudPrompt_SlideOut", scope: !15, file: !15, line: 1153, type: !2723, scopeLine: 1153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2725, keyInstructions: true)
!2723 = !DISubroutineType(types: !2724)
!2724 = !{null, !89}
!2725 = !{!2726}
!2726 = !DILocalVariable(name: "seconds", arg: 1, scope: !2722, file: !15, line: 1153, type: !89)
!2727 = !DILocation(line: 0, scope: !2722)
!2728 = !DILocation(line: 1154, column: 17, scope: !2722)
!2729 = !DILocation(line: 1154, column: 29, scope: !2722)
!2730 = !DILocation(line: 1154, column: 16, scope: !2722)
!2731 = !DILocation(line: 1154, column: 5, scope: !2722)
!2732 = !DILocation(line: 1155, column: 1, scope: !2722, atomGroup: 1, atomRank: 1)
!2733 = distinct !DISubprogram(name: "HudPrompt_SlideIn", scope: !15, file: !15, line: 1158, type: !2723, scopeLine: 1158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2734, keyInstructions: true)
!2734 = !{!2735}
!2735 = !DILocalVariable(name: "seconds", arg: 1, scope: !2733, file: !15, line: 1158, type: !89)
!2736 = !DILocation(line: 0, scope: !2733)
!2737 = !DILocation(line: 1159, column: 17, scope: !2733)
!2738 = !DILocation(line: 1159, column: 29, scope: !2733)
!2739 = !DILocation(line: 1159, column: 16, scope: !2733)
!2740 = !DILocation(line: 1159, column: 5, scope: !2733)
!2741 = !DILocation(line: 1160, column: 1, scope: !2733, atomGroup: 1, atomRank: 1)
!2742 = distinct !DISubprogram(name: "HudPrompt_ClearButton", scope: !15, file: !15, line: 1163, type: !400, scopeLine: 1163, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2743, keyInstructions: true)
!2743 = !{!2744}
!2744 = !DILocalVariable(name: "side", arg: 1, scope: !2742, file: !15, line: 1163, type: !5)
!2745 = !DILocation(line: 0, scope: !2742)
!2746 = !DILocation(line: 1164, column: 15, scope: !2747)
!2747 = distinct !DILexicalBlock(scope: !2742, file: !15, line: 1164, column: 9)
!2748 = !DILocation(line: 1164, column: 27, scope: !2747)
!2749 = !DILocation(line: 1164, column: 42, scope: !2747)
!2750 = !DILocation(line: 1164, column: 47, scope: !2747, atomGroup: 1, atomRank: 2)
!2751 = !DILocation(line: 1164, column: 47, scope: !2747, atomGroup: 1, atomRank: 1)
!2752 = !DILocation(line: 1165, column: 36, scope: !2753, atomGroup: 2, atomRank: 1)
!2753 = distinct !DILexicalBlock(scope: !2747, file: !15, line: 1164, column: 53)
!2754 = !DILocation(line: 1166, column: 5, scope: !2753)
!2755 = !DILocation(line: 1167, column: 1, scope: !2742, atomGroup: 3, atomRank: 1)
!2756 = distinct !DISubprogram(name: "HudPrompt_DrawNames", scope: !15, file: !15, line: 1172, type: !414, scopeLine: 1172, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2757, keyInstructions: true)
!2757 = !{!2758, !2759, !2762, !2763, !2765, !2766, !2772, !2773, !2774, !2775}
!2758 = !DILocalVariable(name: "i", scope: !2756, file: !15, line: 1173, type: !5)
!2759 = !DILocalVariable(name: "fade", scope: !2760, file: !15, line: 1176, type: !636)
!2760 = distinct !DILexicalBlock(scope: !2761, file: !15, line: 1175, column: 29)
!2761 = distinct !DILexicalBlock(scope: !2756, file: !15, line: 1175, column: 5)
!2762 = !DILocalVariable(name: "alpha", scope: !2760, file: !15, line: 1177, type: !89)
!2763 = !DILocalVariable(name: "pos", scope: !2760, file: !15, line: 1178, type: !2764)
!2764 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !174, size: 32)
!2765 = !DILocalVariable(name: "idx", scope: !2760, file: !15, line: 1179, type: !5)
!2766 = !DILocalVariable(name: "__r2l18", scope: !2767, file: !15, line: 1191, type: !89)
!2767 = distinct !DILexicalBlock(scope: !2768, file: !15, line: 1191, column: 18)
!2768 = distinct !DILexicalBlock(scope: !2769, file: !15, line: 1190, column: 39)
!2769 = distinct !DILexicalBlock(scope: !2770, file: !15, line: 1190, column: 17)
!2770 = distinct !DILexicalBlock(scope: !2771, file: !15, line: 1185, column: 23)
!2771 = distinct !DILexicalBlock(scope: !2760, file: !15, line: 1185, column: 13)
!2772 = !DILocalVariable(name: "__r2l19", scope: !2767, file: !15, line: 1191, type: !7)
!2773 = !DILocalVariable(name: "__r2l20", scope: !2767, file: !15, line: 1191, type: !2636)
!2774 = !DILocalVariable(name: "__r2l21", scope: !2767, file: !15, line: 1191, type: !5)
!2775 = !DILocalVariable(name: "__r2l22", scope: !2767, file: !15, line: 1191, type: !5)
!2776 = !DILocation(line: 0, scope: !2756)
!2777 = !DILocation(line: 1176, column: 39, scope: !2760)
!2778 = !DILocation(line: 0, scope: !2760)
!2779 = !DILocation(line: 1177, column: 27, scope: !2760)
!2780 = !DILocation(line: 1177, column: 27, scope: !2760, atomGroup: 5, atomRank: 2)
!2781 = !DILocation(line: 1178, column: 58, scope: !2760)
!2782 = !DILocation(line: 1179, column: 31, scope: !2760)
!2783 = !DILocation(line: 1181, column: 19, scope: !2784, atomGroup: 8, atomRank: 2)
!2784 = distinct !DILexicalBlock(scope: !2760, file: !15, line: 1181, column: 13)
!2785 = !DILocation(line: 1181, column: 19, scope: !2784, atomGroup: 8, atomRank: 1)
!2786 = !DILocation(line: 1182, column: 36, scope: !2787, atomGroup: 9, atomRank: 1)
!2787 = distinct !DILexicalBlock(scope: !2784, file: !15, line: 1181, column: 30)
!2788 = !DILocation(line: 1185, column: 17, scope: !2771, atomGroup: 184, atomRank: 1)
!2789 = !DILocation(line: 1179, column: 19, scope: !2760, atomGroup: 7, atomRank: 2)
!2790 = !DILocation(line: 1185, column: 17, scope: !2771, atomGroup: 11, atomRank: 2)
!2791 = !DILocation(line: 1185, column: 17, scope: !2771, atomGroup: 11, atomRank: 1)
!2792 = !DILocation(line: 1187, column: 34, scope: !2770)
!2793 = !DILocation(line: 1187, column: 27, scope: !2770)
!2794 = !DILocation(line: 1187, column: 13, scope: !2770)
!2795 = !DILocation(line: 1190, column: 17, scope: !2769)
!2796 = !DILocation(line: 1190, column: 17, scope: !2769, atomGroup: 12, atomRank: 2)
!2797 = !DILocation(line: 1190, column: 17, scope: !2769, atomGroup: 12, atomRank: 1)
!2798 = !DILocation(line: 0, scope: !2767)
!2799 = !DILocation(line: 1191, column: 81, scope: !2767)
!2800 = !DILocation(line: 1191, column: 170, scope: !2767)
!2801 = !DILocation(line: 1191, column: 170, scope: !2767, atomGroup: 16, atomRank: 2)
!2802 = !DILocation(line: 1191, column: 202, scope: !2767, atomGroup: 17, atomRank: 2)
!2803 = !DILocation(line: 1191, column: 206, scope: !2767)
!2804 = !DILocation(line: 1192, column: 13, scope: !2768)
!2805 = !DILocation(line: 1177, column: 27, scope: !2760, atomGroup: 188, atomRank: 2)
!2806 = !DILocation(line: 1178, column: 46, scope: !2760, atomGroup: 189, atomRank: 2)
!2807 = !DILocation(line: 1179, column: 19, scope: !2760)
!2808 = !DILocation(line: 1181, column: 19, scope: !2784, atomGroup: 190, atomRank: 2)
!2809 = !DILocation(line: 1181, column: 19, scope: !2784, atomGroup: 190, atomRank: 1)
!2810 = !DILocation(line: 1182, column: 36, scope: !2787, atomGroup: 191, atomRank: 1)
!2811 = !DILocation(line: 1185, column: 17, scope: !2771, atomGroup: 192, atomRank: 1)
!2812 = !DILocation(line: 1179, column: 19, scope: !2760, atomGroup: 193, atomRank: 2)
!2813 = !DILocation(line: 1185, column: 17, scope: !2771, atomGroup: 194, atomRank: 2)
!2814 = !DILocation(line: 1185, column: 17, scope: !2771, atomGroup: 194, atomRank: 1)
!2815 = !DILocation(line: 1190, column: 17, scope: !2769, atomGroup: 195, atomRank: 2)
!2816 = !DILocation(line: 1190, column: 17, scope: !2769, atomGroup: 195, atomRank: 1)
!2817 = !DILocation(line: 1191, column: 79, scope: !2767, atomGroup: 196, atomRank: 2)
!2818 = !DILocation(line: 1191, column: 170, scope: !2767, atomGroup: 197, atomRank: 2)
!2819 = !DILocation(line: 1191, column: 202, scope: !2767, atomGroup: 198, atomRank: 2)
!2820 = !DILocation(line: 1199, column: 1, scope: !2756, atomGroup: 20, atomRank: 1)
!2821 = !DISubprogram(name: "BtlText_DrawName", scope: !15, file: !15, line: 81, type: !2822, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2822 = !DISubroutineType(types: !2823)
!2823 = !{null, !5, !5, !2636, !5, !89}
!2824 = distinct !DISubprogram(name: "HudPrompt_Init", scope: !15, file: !15, line: 1210, type: !2825, scopeLine: 1210, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2828, keyInstructions: true)
!2825 = !DISubroutineType(types: !2826)
!2826 = !{null, !2827, !1266}
!2827 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 64)
!2828 = !{!2829, !2830, !2831, !2832, !2833, !2834, !2835}
!2829 = !DILocalVariable(name: "out", arg: 1, scope: !2824, file: !15, line: 1210, type: !2827)
!2830 = !DILocalVariable(name: "res", arg: 2, scope: !2824, file: !15, line: 1210, type: !1266)
!2831 = !DILocalVariable(name: "spr", scope: !2824, file: !15, line: 1211, type: !56)
!2832 = !DILocalVariable(name: "node", scope: !2824, file: !15, line: 1212, type: !75)
!2833 = !DILocalVariable(name: "i", scope: !2824, file: !15, line: 1213, type: !5)
!2834 = !DILocalVariable(name: "y", scope: !2824, file: !15, line: 1214, type: !5)
!2835 = !DILocalVariable(name: "rowCount", scope: !2824, file: !15, line: 1215, type: !5)
!2836 = !DILocation(line: 0, scope: !2824)
!2837 = !DILocation(line: 1217, column: 18, scope: !2824, atomGroup: 1, atomRank: 3)
!2838 = !DILocation(line: 1217, column: 18, scope: !2824, atomGroup: 1, atomRank: 2)
!2839 = !DILocation(line: 1217, column: 16, scope: !2824, atomGroup: 1, atomRank: 1)
!2840 = !DILocation(line: 1218, column: 5, scope: !2824)
!2841 = !DILocation(line: 1219, column: 23, scope: !2824, atomGroup: 2, atomRank: 3)
!2842 = !DILocation(line: 1219, column: 23, scope: !2824, atomGroup: 2, atomRank: 2)
!2843 = !DILocation(line: 1219, column: 5, scope: !2824)
!2844 = !DILocation(line: 1219, column: 17, scope: !2824)
!2845 = !DILocation(line: 1219, column: 21, scope: !2824, atomGroup: 2, atomRank: 1)
!2846 = !DILocation(line: 1220, column: 12, scope: !2824)
!2847 = !DILocation(line: 1220, column: 24, scope: !2824)
!2848 = !DILocation(line: 1220, column: 5, scope: !2824)
!2849 = !DILocation(line: 1221, column: 24, scope: !2824, atomGroup: 3, atomRank: 3)
!2850 = !DILocation(line: 1221, column: 24, scope: !2824, atomGroup: 3, atomRank: 2)
!2851 = !DILocation(line: 1221, column: 5, scope: !2824)
!2852 = !DILocation(line: 1221, column: 17, scope: !2824)
!2853 = !DILocation(line: 1221, column: 22, scope: !2824, atomGroup: 3, atomRank: 1)
!2854 = !DILocation(line: 1222, column: 12, scope: !2824)
!2855 = !DILocation(line: 1222, column: 24, scope: !2824)
!2856 = !DILocation(line: 1222, column: 5, scope: !2824)
!2857 = !DILocation(line: 1224, column: 9, scope: !2858)
!2858 = distinct !DILexicalBlock(scope: !2859, file: !15, line: 1223, column: 29)
!2859 = distinct !DILexicalBlock(scope: !2824, file: !15, line: 1223, column: 5)
!2860 = !DILocation(line: 1224, column: 21, scope: !2858)
!2861 = !DILocation(line: 1224, column: 33, scope: !2858, atomGroup: 7, atomRank: 1)
!2862 = !DILocation(line: 1225, column: 9, scope: !2858)
!2863 = !DILocation(line: 1225, column: 25, scope: !2858)
!2864 = !DILocation(line: 1225, column: 34, scope: !2858, atomGroup: 8, atomRank: 1)
!2865 = !DILocation(line: 1224, column: 33, scope: !2858, atomGroup: 204, atomRank: 1)
!2866 = !DILocation(line: 1225, column: 34, scope: !2858, atomGroup: 205, atomRank: 1)
!2867 = !DILocation(line: 1229, column: 5, scope: !2824)
!2868 = !DILocation(line: 1229, column: 17, scope: !2824)
!2869 = !DILocation(line: 1229, column: 26, scope: !2824, atomGroup: 13, atomRank: 1)
!2870 = !DILocation(line: 1230, column: 23, scope: !2824, atomGroup: 14, atomRank: 2)
!2871 = !DILocation(line: 1230, column: 5, scope: !2824)
!2872 = !DILocation(line: 1230, column: 21, scope: !2824, atomGroup: 14, atomRank: 1)
!2873 = !DILocation(line: 1231, column: 27, scope: !2824, atomGroup: 15, atomRank: 3)
!2874 = !DILocation(line: 1231, column: 27, scope: !2824, atomGroup: 15, atomRank: 2)
!2875 = !DILocation(line: 1231, column: 5, scope: !2824)
!2876 = !DILocation(line: 1231, column: 17, scope: !2824)
!2877 = !DILocation(line: 1231, column: 25, scope: !2824, atomGroup: 15, atomRank: 1)
!2878 = !DILocation(line: 1232, column: 28, scope: !2824, atomGroup: 16, atomRank: 3)
!2879 = !DILocation(line: 1232, column: 28, scope: !2824, atomGroup: 16, atomRank: 2)
!2880 = !DILocation(line: 1232, column: 5, scope: !2824)
!2881 = !DILocation(line: 1232, column: 17, scope: !2824)
!2882 = !DILocation(line: 1232, column: 26, scope: !2824, atomGroup: 16, atomRank: 1)
!2883 = !DILocation(line: 1234, column: 12, scope: !2824)
!2884 = !DILocation(line: 1234, column: 24, scope: !2824)
!2885 = !DILocation(line: 1235, column: 23, scope: !2824)
!2886 = !DILocation(line: 1235, column: 5, scope: !2824)
!2887 = !DILocation(line: 1236, column: 5, scope: !2824)
!2888 = !DILocation(line: 1237, column: 5, scope: !2824)
!2889 = !DILocation(line: 1239, column: 12, scope: !2824)
!2890 = !DILocation(line: 1239, column: 24, scope: !2824)
!2891 = !DILocation(line: 1239, column: 12, scope: !2824, atomGroup: 18, atomRank: 2)
!2892 = !DILocation(line: 1240, column: 23, scope: !2824)
!2893 = !DILocation(line: 1240, column: 5, scope: !2824)
!2894 = !DILocation(line: 1241, column: 5, scope: !2824)
!2895 = !DILocation(line: 1242, column: 5, scope: !2824)
!2896 = !DILocation(line: 1244, column: 12, scope: !2824)
!2897 = !DILocation(line: 1244, column: 24, scope: !2824)
!2898 = !DILocation(line: 1244, column: 12, scope: !2824, atomGroup: 19, atomRank: 2)
!2899 = !DILocation(line: 1245, column: 23, scope: !2824)
!2900 = !DILocation(line: 1245, column: 5, scope: !2824)
!2901 = !DILocation(line: 1246, column: 5, scope: !2824)
!2902 = !DILocation(line: 1247, column: 5, scope: !2824)
!2903 = !DILocation(line: 1249, column: 12, scope: !2824)
!2904 = !DILocation(line: 1249, column: 24, scope: !2824)
!2905 = !DILocation(line: 1249, column: 12, scope: !2824, atomGroup: 20, atomRank: 2)
!2906 = !DILocation(line: 1250, column: 23, scope: !2824)
!2907 = !DILocation(line: 1250, column: 5, scope: !2824)
!2908 = !DILocation(line: 1251, column: 5, scope: !2824)
!2909 = !DILocation(line: 1252, column: 5, scope: !2824)
!2910 = !DILocation(line: 1254, column: 12, scope: !2824)
!2911 = !DILocation(line: 1254, column: 24, scope: !2824)
!2912 = !DILocation(line: 1254, column: 12, scope: !2824, atomGroup: 21, atomRank: 2)
!2913 = !DILocation(line: 1255, column: 23, scope: !2824)
!2914 = !DILocation(line: 1255, column: 5, scope: !2824)
!2915 = !DILocation(line: 1256, column: 5, scope: !2824)
!2916 = !DILocation(line: 1257, column: 5, scope: !2824)
!2917 = !DILocation(line: 1259, column: 12, scope: !2824)
!2918 = !DILocation(line: 1259, column: 24, scope: !2824)
!2919 = !DILocation(line: 1259, column: 12, scope: !2824, atomGroup: 22, atomRank: 2)
!2920 = !DILocation(line: 1260, column: 23, scope: !2824)
!2921 = !DILocation(line: 1260, column: 5, scope: !2824)
!2922 = !DILocation(line: 1261, column: 5, scope: !2824)
!2923 = !DILocation(line: 1262, column: 5, scope: !2824)
!2924 = !DILocation(line: 1264, column: 12, scope: !2824)
!2925 = !DILocation(line: 1264, column: 24, scope: !2824)
!2926 = !DILocation(line: 1264, column: 12, scope: !2824, atomGroup: 23, atomRank: 2)
!2927 = !DILocation(line: 1264, column: 51, scope: !2824)
!2928 = !DILocation(line: 1264, column: 32, scope: !2824)
!2929 = !DILocation(line: 1264, column: 81, scope: !2824)
!2930 = !DILocation(line: 1264, column: 119, scope: !2824)
!2931 = !DILocation(line: 1265, column: 12, scope: !2824)
!2932 = !DILocation(line: 1265, column: 24, scope: !2824)
!2933 = !DILocation(line: 1265, column: 12, scope: !2824, atomGroup: 24, atomRank: 2)
!2934 = !DILocation(line: 1265, column: 51, scope: !2824)
!2935 = !DILocation(line: 1265, column: 32, scope: !2824)
!2936 = !DILocation(line: 1265, column: 81, scope: !2824)
!2937 = !DILocation(line: 1265, column: 119, scope: !2824)
!2938 = !DILocation(line: 1266, column: 12, scope: !2824)
!2939 = !DILocation(line: 1266, column: 24, scope: !2824)
!2940 = !DILocation(line: 1266, column: 12, scope: !2824, atomGroup: 25, atomRank: 2)
!2941 = !DILocation(line: 1266, column: 51, scope: !2824)
!2942 = !DILocation(line: 1266, column: 32, scope: !2824)
!2943 = !DILocation(line: 1266, column: 81, scope: !2824)
!2944 = !DILocation(line: 1266, column: 119, scope: !2824)
!2945 = !DILocation(line: 1267, column: 12, scope: !2824)
!2946 = !DILocation(line: 1267, column: 24, scope: !2824)
!2947 = !DILocation(line: 1267, column: 12, scope: !2824, atomGroup: 26, atomRank: 2)
!2948 = !DILocation(line: 1267, column: 51, scope: !2824)
!2949 = !DILocation(line: 1267, column: 32, scope: !2824)
!2950 = !DILocation(line: 1267, column: 81, scope: !2824)
!2951 = !DILocation(line: 1267, column: 119, scope: !2824)
!2952 = !DILocation(line: 1268, column: 12, scope: !2824)
!2953 = !DILocation(line: 1268, column: 24, scope: !2824)
!2954 = !DILocation(line: 1268, column: 12, scope: !2824, atomGroup: 27, atomRank: 2)
!2955 = !DILocation(line: 1268, column: 52, scope: !2824)
!2956 = !DILocation(line: 1268, column: 33, scope: !2824)
!2957 = !DILocation(line: 1268, column: 82, scope: !2824)
!2958 = !DILocation(line: 1268, column: 120, scope: !2824)
!2959 = !DILocation(line: 1269, column: 12, scope: !2824)
!2960 = !DILocation(line: 1269, column: 24, scope: !2824)
!2961 = !DILocation(line: 1269, column: 12, scope: !2824, atomGroup: 28, atomRank: 2)
!2962 = !DILocation(line: 1269, column: 52, scope: !2824)
!2963 = !DILocation(line: 1269, column: 33, scope: !2824)
!2964 = !DILocation(line: 1269, column: 82, scope: !2824)
!2965 = !DILocation(line: 1269, column: 120, scope: !2824)
!2966 = !DILocation(line: 1270, column: 12, scope: !2824)
!2967 = !DILocation(line: 1270, column: 24, scope: !2824)
!2968 = !DILocation(line: 1270, column: 12, scope: !2824, atomGroup: 29, atomRank: 2)
!2969 = !DILocation(line: 1270, column: 52, scope: !2824)
!2970 = !DILocation(line: 1270, column: 33, scope: !2824)
!2971 = !DILocation(line: 1270, column: 82, scope: !2824)
!2972 = !DILocation(line: 1270, column: 120, scope: !2824)
!2973 = !DILocation(line: 1271, column: 12, scope: !2824)
!2974 = !DILocation(line: 1271, column: 24, scope: !2824)
!2975 = !DILocation(line: 1271, column: 12, scope: !2824, atomGroup: 30, atomRank: 2)
!2976 = !DILocation(line: 1271, column: 52, scope: !2824)
!2977 = !DILocation(line: 1271, column: 33, scope: !2824)
!2978 = !DILocation(line: 1271, column: 82, scope: !2824)
!2979 = !DILocation(line: 1271, column: 120, scope: !2824)
!2980 = !DILocation(line: 1273, column: 13, scope: !2824)
!2981 = !DILocation(line: 1273, column: 25, scope: !2824)
!2982 = !DILocation(line: 1274, column: 11, scope: !2824)
!2983 = !DILocation(line: 1274, column: 13, scope: !2824, atomGroup: 32, atomRank: 1)
!2984 = !DILocation(line: 1275, column: 11, scope: !2824)
!2985 = !DILocation(line: 1275, column: 13, scope: !2824, atomGroup: 33, atomRank: 1)
!2986 = !DILocation(line: 1276, column: 11, scope: !2824)
!2987 = !DILocation(line: 1276, column: 20, scope: !2824, atomGroup: 34, atomRank: 1)
!2988 = !DILocation(line: 1277, column: 21, scope: !2824, atomGroup: 35, atomRank: 3)
!2989 = !DILocation(line: 1277, column: 21, scope: !2824, atomGroup: 35, atomRank: 2)
!2990 = !DILocation(line: 1277, column: 11, scope: !2824)
!2991 = !DILocation(line: 1277, column: 19, scope: !2824, atomGroup: 35, atomRank: 1)
!2992 = !DILocation(line: 1278, column: 36, scope: !2824)
!2993 = !DILocation(line: 1278, column: 45, scope: !2824)
!2994 = !DILocation(line: 1278, column: 5, scope: !2824)
!2995 = !DILocation(line: 1279, column: 25, scope: !2824)
!2996 = !DILocation(line: 1279, column: 37, scope: !2824)
!2997 = !DILocation(line: 1279, column: 11, scope: !2824)
!2998 = !DILocation(line: 1279, column: 22, scope: !2824, atomGroup: 36, atomRank: 1)
!2999 = !DILocation(line: 1280, column: 25, scope: !2824)
!3000 = !DILocation(line: 1280, column: 37, scope: !2824)
!3001 = !DILocation(line: 1280, column: 25, scope: !2824, atomGroup: 37, atomRank: 2)
!3002 = !DILocation(line: 1280, column: 11, scope: !2824)
!3003 = !DILocation(line: 1280, column: 5, scope: !2824)
!3004 = !DILocation(line: 1280, column: 22, scope: !2824, atomGroup: 37, atomRank: 1)
!3005 = !DILocation(line: 1281, column: 25, scope: !2824)
!3006 = !DILocation(line: 1281, column: 37, scope: !2824)
!3007 = !DILocation(line: 1281, column: 25, scope: !2824, atomGroup: 38, atomRank: 2)
!3008 = !DILocation(line: 1281, column: 11, scope: !2824)
!3009 = !DILocation(line: 1281, column: 5, scope: !2824)
!3010 = !DILocation(line: 1281, column: 22, scope: !2824, atomGroup: 38, atomRank: 1)
!3011 = !DILocation(line: 1282, column: 25, scope: !2824)
!3012 = !DILocation(line: 1282, column: 37, scope: !2824)
!3013 = !DILocation(line: 1282, column: 25, scope: !2824, atomGroup: 39, atomRank: 2)
!3014 = !DILocation(line: 1282, column: 11, scope: !2824)
!3015 = !DILocation(line: 1282, column: 5, scope: !2824)
!3016 = !DILocation(line: 1282, column: 22, scope: !2824, atomGroup: 39, atomRank: 1)
!3017 = !DILocation(line: 1283, column: 11, scope: !2824)
!3018 = !DILocation(line: 1283, column: 18, scope: !2824, atomGroup: 40, atomRank: 1)
!3019 = !DILocation(line: 1284, column: 11, scope: !2824)
!3020 = !DILocation(line: 1284, column: 16, scope: !2824, atomGroup: 41, atomRank: 1)
!3021 = !DILocation(line: 1286, column: 13, scope: !2824)
!3022 = !DILocation(line: 1286, column: 25, scope: !2824)
!3023 = !DILocation(line: 1287, column: 11, scope: !2824)
!3024 = !DILocation(line: 1287, column: 13, scope: !2824, atomGroup: 43, atomRank: 1)
!3025 = !DILocation(line: 1288, column: 11, scope: !2824)
!3026 = !DILocation(line: 1288, column: 13, scope: !2824, atomGroup: 44, atomRank: 1)
!3027 = !DILocation(line: 1289, column: 11, scope: !2824)
!3028 = !DILocation(line: 1289, column: 20, scope: !2824, atomGroup: 45, atomRank: 1)
!3029 = !DILocation(line: 1290, column: 21, scope: !2824, atomGroup: 46, atomRank: 3)
!3030 = !DILocation(line: 1290, column: 21, scope: !2824, atomGroup: 46, atomRank: 2)
!3031 = !DILocation(line: 1290, column: 11, scope: !2824)
!3032 = !DILocation(line: 1290, column: 19, scope: !2824, atomGroup: 46, atomRank: 1)
!3033 = !DILocation(line: 1291, column: 36, scope: !2824)
!3034 = !DILocation(line: 1291, column: 45, scope: !2824)
!3035 = !DILocation(line: 1291, column: 5, scope: !2824)
!3036 = !DILocation(line: 1292, column: 25, scope: !2824)
!3037 = !DILocation(line: 1292, column: 37, scope: !2824)
!3038 = !DILocation(line: 1292, column: 25, scope: !2824, atomGroup: 47, atomRank: 2)
!3039 = !DILocation(line: 1292, column: 11, scope: !2824)
!3040 = !DILocation(line: 1292, column: 22, scope: !2824, atomGroup: 47, atomRank: 1)
!3041 = !DILocation(line: 1293, column: 25, scope: !2824)
!3042 = !DILocation(line: 1293, column: 37, scope: !2824)
!3043 = !DILocation(line: 1293, column: 25, scope: !2824, atomGroup: 48, atomRank: 2)
!3044 = !DILocation(line: 1293, column: 11, scope: !2824)
!3045 = !DILocation(line: 1293, column: 5, scope: !2824)
!3046 = !DILocation(line: 1293, column: 22, scope: !2824, atomGroup: 48, atomRank: 1)
!3047 = !DILocation(line: 1294, column: 11, scope: !2824)
!3048 = !DILocation(line: 1294, column: 18, scope: !2824, atomGroup: 49, atomRank: 1)
!3049 = !DILocation(line: 1295, column: 11, scope: !2824)
!3050 = !DILocation(line: 1295, column: 16, scope: !2824, atomGroup: 50, atomRank: 1)
!3051 = !DILocation(line: 1297, column: 13, scope: !2824)
!3052 = !DILocation(line: 1297, column: 25, scope: !2824)
!3053 = !DILocation(line: 1298, column: 11, scope: !2824)
!3054 = !DILocation(line: 1298, column: 13, scope: !2824, atomGroup: 52, atomRank: 1)
!3055 = !DILocation(line: 1299, column: 11, scope: !2824)
!3056 = !DILocation(line: 1299, column: 13, scope: !2824, atomGroup: 53, atomRank: 1)
!3057 = !DILocation(line: 1300, column: 11, scope: !2824)
!3058 = !DILocation(line: 1300, column: 20, scope: !2824, atomGroup: 54, atomRank: 1)
!3059 = !DILocation(line: 1301, column: 21, scope: !2824, atomGroup: 55, atomRank: 3)
!3060 = !DILocation(line: 1301, column: 21, scope: !2824, atomGroup: 55, atomRank: 2)
!3061 = !DILocation(line: 1301, column: 11, scope: !2824)
!3062 = !DILocation(line: 1301, column: 19, scope: !2824, atomGroup: 55, atomRank: 1)
!3063 = !DILocation(line: 1302, column: 36, scope: !2824)
!3064 = !DILocation(line: 1302, column: 45, scope: !2824)
!3065 = !DILocation(line: 1302, column: 5, scope: !2824)
!3066 = !DILocation(line: 1303, column: 25, scope: !2824)
!3067 = !DILocation(line: 1303, column: 37, scope: !2824)
!3068 = !DILocation(line: 1303, column: 25, scope: !2824, atomGroup: 56, atomRank: 2)
!3069 = !DILocation(line: 1303, column: 11, scope: !2824)
!3070 = !DILocation(line: 1303, column: 22, scope: !2824, atomGroup: 56, atomRank: 1)
!3071 = !DILocation(line: 1304, column: 25, scope: !2824)
!3072 = !DILocation(line: 1304, column: 37, scope: !2824)
!3073 = !DILocation(line: 1304, column: 25, scope: !2824, atomGroup: 57, atomRank: 2)
!3074 = !DILocation(line: 1304, column: 11, scope: !2824)
!3075 = !DILocation(line: 1304, column: 5, scope: !2824)
!3076 = !DILocation(line: 1304, column: 22, scope: !2824, atomGroup: 57, atomRank: 1)
!3077 = !DILocation(line: 1305, column: 25, scope: !2824)
!3078 = !DILocation(line: 1305, column: 37, scope: !2824)
!3079 = !DILocation(line: 1305, column: 25, scope: !2824, atomGroup: 58, atomRank: 2)
!3080 = !DILocation(line: 1305, column: 11, scope: !2824)
!3081 = !DILocation(line: 1305, column: 5, scope: !2824)
!3082 = !DILocation(line: 1305, column: 22, scope: !2824, atomGroup: 58, atomRank: 1)
!3083 = !DILocation(line: 1306, column: 25, scope: !2824)
!3084 = !DILocation(line: 1306, column: 37, scope: !2824)
!3085 = !DILocation(line: 1306, column: 25, scope: !2824, atomGroup: 59, atomRank: 2)
!3086 = !DILocation(line: 1306, column: 11, scope: !2824)
!3087 = !DILocation(line: 1306, column: 5, scope: !2824)
!3088 = !DILocation(line: 1306, column: 22, scope: !2824, atomGroup: 59, atomRank: 1)
!3089 = !DILocation(line: 1307, column: 25, scope: !2824)
!3090 = !DILocation(line: 1307, column: 37, scope: !2824)
!3091 = !DILocation(line: 1307, column: 25, scope: !2824, atomGroup: 60, atomRank: 2)
!3092 = !DILocation(line: 1307, column: 11, scope: !2824)
!3093 = !DILocation(line: 1307, column: 5, scope: !2824)
!3094 = !DILocation(line: 1307, column: 22, scope: !2824, atomGroup: 60, atomRank: 1)
!3095 = !DILocation(line: 1308, column: 25, scope: !2824)
!3096 = !DILocation(line: 1308, column: 37, scope: !2824)
!3097 = !DILocation(line: 1308, column: 25, scope: !2824, atomGroup: 61, atomRank: 2)
!3098 = !DILocation(line: 1308, column: 11, scope: !2824)
!3099 = !DILocation(line: 1308, column: 5, scope: !2824)
!3100 = !DILocation(line: 1308, column: 22, scope: !2824, atomGroup: 61, atomRank: 1)
!3101 = !DILocation(line: 1309, column: 25, scope: !2824)
!3102 = !DILocation(line: 1309, column: 37, scope: !2824)
!3103 = !DILocation(line: 1309, column: 25, scope: !2824, atomGroup: 62, atomRank: 2)
!3104 = !DILocation(line: 1309, column: 11, scope: !2824)
!3105 = !DILocation(line: 1309, column: 5, scope: !2824)
!3106 = !DILocation(line: 1309, column: 22, scope: !2824, atomGroup: 62, atomRank: 1)
!3107 = !DILocation(line: 1310, column: 25, scope: !2824)
!3108 = !DILocation(line: 1310, column: 37, scope: !2824)
!3109 = !DILocation(line: 1310, column: 25, scope: !2824, atomGroup: 63, atomRank: 2)
!3110 = !DILocation(line: 1310, column: 11, scope: !2824)
!3111 = !DILocation(line: 1310, column: 5, scope: !2824)
!3112 = !DILocation(line: 1310, column: 22, scope: !2824, atomGroup: 63, atomRank: 1)
!3113 = !DILocation(line: 1311, column: 11, scope: !2824)
!3114 = !DILocation(line: 1311, column: 18, scope: !2824, atomGroup: 64, atomRank: 1)
!3115 = !DILocation(line: 1312, column: 11, scope: !2824)
!3116 = !DILocation(line: 1312, column: 16, scope: !2824, atomGroup: 65, atomRank: 1)
!3117 = !DILocation(line: 1314, column: 13, scope: !2824)
!3118 = !DILocation(line: 1314, column: 25, scope: !2824)
!3119 = !DILocation(line: 1315, column: 11, scope: !2824)
!3120 = !DILocation(line: 1315, column: 13, scope: !2824, atomGroup: 67, atomRank: 1)
!3121 = !DILocation(line: 1316, column: 11, scope: !2824)
!3122 = !DILocation(line: 1316, column: 13, scope: !2824, atomGroup: 68, atomRank: 1)
!3123 = !DILocation(line: 1317, column: 11, scope: !2824)
!3124 = !DILocation(line: 1317, column: 22, scope: !2824, atomGroup: 69, atomRank: 1)
!3125 = !DILocation(line: 1318, column: 23, scope: !2824, atomGroup: 70, atomRank: 3)
!3126 = !DILocation(line: 1318, column: 23, scope: !2824, atomGroup: 70, atomRank: 2)
!3127 = !DILocation(line: 1318, column: 11, scope: !2824)
!3128 = !DILocation(line: 1318, column: 21, scope: !2824, atomGroup: 70, atomRank: 1)
!3129 = !DILocation(line: 1319, column: 38, scope: !2824)
!3130 = !DILocation(line: 1319, column: 49, scope: !2824)
!3131 = !DILocation(line: 1319, column: 5, scope: !2824)
!3132 = !DILocation(line: 1320, column: 27, scope: !2824)
!3133 = !DILocation(line: 1320, column: 39, scope: !2824)
!3134 = !DILocation(line: 1320, column: 27, scope: !2824, atomGroup: 71, atomRank: 2)
!3135 = !DILocation(line: 1320, column: 11, scope: !2824)
!3136 = !DILocation(line: 1320, column: 24, scope: !2824, atomGroup: 71, atomRank: 1)
!3137 = !DILocation(line: 1321, column: 27, scope: !2824)
!3138 = !DILocation(line: 1321, column: 39, scope: !2824)
!3139 = !DILocation(line: 1321, column: 27, scope: !2824, atomGroup: 72, atomRank: 2)
!3140 = !DILocation(line: 1321, column: 11, scope: !2824)
!3141 = !DILocation(line: 1321, column: 5, scope: !2824)
!3142 = !DILocation(line: 1321, column: 24, scope: !2824, atomGroup: 72, atomRank: 1)
!3143 = !DILocation(line: 1322, column: 27, scope: !2824)
!3144 = !DILocation(line: 1322, column: 39, scope: !2824)
!3145 = !DILocation(line: 1322, column: 27, scope: !2824, atomGroup: 73, atomRank: 2)
!3146 = !DILocation(line: 1322, column: 11, scope: !2824)
!3147 = !DILocation(line: 1322, column: 5, scope: !2824)
!3148 = !DILocation(line: 1322, column: 24, scope: !2824, atomGroup: 73, atomRank: 1)
!3149 = !DILocation(line: 1323, column: 11, scope: !2824)
!3150 = !DILocation(line: 1323, column: 16, scope: !2824, atomGroup: 74, atomRank: 1)
!3151 = !DILocation(line: 1324, column: 11, scope: !2824)
!3152 = !DILocation(line: 1324, column: 18, scope: !2824, atomGroup: 75, atomRank: 1)
!3153 = !DILocation(line: 1326, column: 13, scope: !2824)
!3154 = !DILocation(line: 1326, column: 25, scope: !2824)
!3155 = !DILocation(line: 1326, column: 13, scope: !2824, atomGroup: 76, atomRank: 2)
!3156 = !DILocation(line: 1326, column: 10, scope: !2824, atomGroup: 76, atomRank: 1)
!3157 = !DILocation(line: 1327, column: 1, scope: !2824, atomGroup: 77, atomRank: 1)
!3158 = !DISubprogram(name: "Heap_Alloc", scope: !3159, file: !3159, line: 23, type: !3160, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3159 = !DIFile(filename: "include/sys/heap.h", directory: "/tmp/bt3")
!3160 = !DISubroutineType(types: !3161)
!3161 = !{!2644, !5, !10, !5, !5}
!3162 = !DISubprogram(name: "FontIcon_GetRes", scope: !15, file: !15, line: 84, type: !3163, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3163 = !DISubroutineType(types: !3164)
!3164 = !{!1266}
!3165 = !DISubprogram(name: "FontIcon_GetDefs", scope: !15, file: !15, line: 85, type: !3166, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3166 = !DISubroutineType(types: !3167)
!3167 = !{!458}
!3168 = distinct !DISubprogram(name: "HudPrompt_Term", scope: !15, file: !15, line: 1330, type: !414, scopeLine: 1330, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3169, keyInstructions: true)
!3169 = !{!3170}
!3170 = !DILocalVariable(name: "i", scope: !3168, file: !15, line: 1331, type: !5)
!3171 = !DILocation(line: 1333, column: 9, scope: !3172)
!3172 = distinct !DILexicalBlock(scope: !3168, file: !15, line: 1333, column: 9)
!3173 = !DILocation(line: 1333, column: 21, scope: !3172)
!3174 = !DILocation(line: 1333, column: 25, scope: !3172, atomGroup: 1, atomRank: 2)
!3175 = !DILocation(line: 1333, column: 25, scope: !3172, atomGroup: 1, atomRank: 1)
!3176 = !DILocation(line: 1334, column: 19, scope: !3177)
!3177 = distinct !DILexicalBlock(scope: !3172, file: !15, line: 1333, column: 31)
!3178 = !DILocation(line: 1334, column: 9, scope: !3177)
!3179 = !DILocation(line: 1337, column: 13, scope: !3180)
!3180 = distinct !DILexicalBlock(scope: !3181, file: !15, line: 1337, column: 13)
!3181 = distinct !DILexicalBlock(scope: !3182, file: !15, line: 1336, column: 30)
!3182 = distinct !DILexicalBlock(scope: !3168, file: !15, line: 1336, column: 5)
!3183 = !DILocation(line: 1335, column: 5, scope: !3177)
!3184 = !DILocation(line: 1336, column: 5, scope: !3168)
!3185 = !DILocation(line: 0, scope: !3168)
!3186 = !DILocation(line: 1337, column: 25, scope: !3180)
!3187 = !DILocation(line: 1337, column: 33, scope: !3180)
!3188 = !DILocation(line: 1337, column: 41, scope: !3180, atomGroup: 5, atomRank: 2)
!3189 = !DILocation(line: 1337, column: 41, scope: !3180, atomGroup: 5, atomRank: 1)
!3190 = !DILocation(line: 1338, column: 23, scope: !3191)
!3191 = distinct !DILexicalBlock(scope: !3180, file: !15, line: 1337, column: 47)
!3192 = !DILocation(line: 1338, column: 13, scope: !3191)
!3193 = !DILocation(line: 1340, column: 13, scope: !3194)
!3194 = distinct !DILexicalBlock(scope: !3181, file: !15, line: 1340, column: 13)
!3195 = !DILocation(line: 1340, column: 25, scope: !3194)
!3196 = !DILocation(line: 1339, column: 9, scope: !3191)
!3197 = !DILocation(line: 1340, column: 33, scope: !3194)
!3198 = !DILocation(line: 1340, column: 43, scope: !3194, atomGroup: 6, atomRank: 2)
!3199 = !DILocation(line: 1340, column: 43, scope: !3194, atomGroup: 6, atomRank: 1)
!3200 = !DILocation(line: 1341, column: 23, scope: !3201)
!3201 = distinct !DILexicalBlock(scope: !3194, file: !15, line: 1340, column: 49)
!3202 = !DILocation(line: 1341, column: 13, scope: !3201)
!3203 = !DILocation(line: 1342, column: 9, scope: !3201)
!3204 = !DILocation(line: 1336, column: 26, scope: !3182, atomGroup: 7, atomRank: 2)
!3205 = !DILocation(line: 1336, column: 19, scope: !3182, atomGroup: 3, atomRank: 1)
!3206 = !DILocation(line: 1336, column: 5, scope: !3168, atomGroup: 4, atomRank: 1)
!3207 = distinct !{!3207, !3184, !3208}
!3208 = !DILocation(line: 1343, column: 5, scope: !3168)
!3209 = !DILocation(line: 1344, column: 21, scope: !3210)
!3210 = distinct !DILexicalBlock(scope: !3168, file: !15, line: 1344, column: 9)
!3211 = !DILocation(line: 1344, column: 26, scope: !3210, atomGroup: 9, atomRank: 2)
!3212 = !DILocation(line: 1344, column: 26, scope: !3210, atomGroup: 9, atomRank: 1)
!3213 = !DILocation(line: 1345, column: 19, scope: !3214)
!3214 = distinct !DILexicalBlock(scope: !3210, file: !15, line: 1344, column: 32)
!3215 = !DILocation(line: 1345, column: 9, scope: !3214)
!3216 = !DILocation(line: 1347, column: 9, scope: !3217)
!3217 = distinct !DILexicalBlock(scope: !3168, file: !15, line: 1347, column: 9)
!3218 = !DILocation(line: 1346, column: 5, scope: !3214)
!3219 = !DILocation(line: 1347, column: 20, scope: !3217, atomGroup: 10, atomRank: 2)
!3220 = !DILocation(line: 1347, column: 20, scope: !3217, atomGroup: 10, atomRank: 1)
!3221 = !DILocation(line: 1348, column: 19, scope: !3222)
!3222 = distinct !DILexicalBlock(scope: !3217, file: !15, line: 1347, column: 26)
!3223 = !DILocation(line: 1348, column: 9, scope: !3222)
!3224 = !DILocation(line: 1349, column: 5, scope: !3222)
!3225 = !DILocation(line: 1350, column: 1, scope: !3168, atomGroup: 11, atomRank: 1)
!3226 = !DISubprogram(name: "Heap_Free", scope: !3159, file: !3159, line: 24, type: !3227, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3227 = !DISubroutineType(types: !3228)
!3228 = !{null, !2644}
!3229 = distinct !DISubprogram(name: "HudPrompt_Reset", scope: !15, file: !15, line: 1353, type: !414, scopeLine: 1353, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3230, keyInstructions: true)
!3230 = !{!3231}
!3231 = !DILocalVariable(name: "i", scope: !3229, file: !15, line: 1354, type: !5)
!3232 = !DILocation(line: 0, scope: !3229)
!3233 = !DILocation(line: 1356, column: 5, scope: !3229, atomGroup: 212, atomRank: 1)
!3234 = !DILocation(line: 1357, column: 9, scope: !3235)
!3235 = distinct !DILexicalBlock(scope: !3236, file: !15, line: 1356, column: 29)
!3236 = distinct !DILexicalBlock(scope: !3229, file: !15, line: 1356, column: 5)
!3237 = !DILocation(line: 1357, column: 21, scope: !3235)
!3238 = !DILocation(line: 1357, column: 33, scope: !3235, atomGroup: 4, atomRank: 1)
!3239 = !DILocation(line: 1358, column: 20, scope: !3235)
!3240 = !DILocation(line: 1358, column: 32, scope: !3235)
!3241 = !DILocation(line: 1358, column: 19, scope: !3235)
!3242 = !DILocation(line: 1358, column: 9, scope: !3235)
!3243 = !DILocation(line: 1359, column: 20, scope: !3235)
!3244 = !DILocation(line: 1359, column: 32, scope: !3235)
!3245 = !DILocation(line: 1359, column: 19, scope: !3235)
!3246 = !DILocation(line: 1359, column: 9, scope: !3235)
!3247 = !DILocation(line: 1360, column: 20, scope: !3235)
!3248 = !DILocation(line: 1360, column: 32, scope: !3235)
!3249 = !DILocation(line: 1360, column: 19, scope: !3235)
!3250 = !DILocation(line: 1360, column: 9, scope: !3235)
!3251 = !DILocation(line: 1361, column: 20, scope: !3235)
!3252 = !DILocation(line: 1361, column: 32, scope: !3235)
!3253 = !DILocation(line: 1361, column: 19, scope: !3235)
!3254 = !DILocation(line: 1361, column: 9, scope: !3235)
!3255 = !DILocation(line: 1362, column: 20, scope: !3235)
!3256 = !DILocation(line: 1362, column: 32, scope: !3235)
!3257 = !DILocation(line: 1362, column: 19, scope: !3235)
!3258 = !DILocation(line: 1362, column: 9, scope: !3235)
!3259 = !DILocation(line: 1363, column: 9, scope: !3235)
!3260 = !DILocation(line: 1363, column: 21, scope: !3235)
!3261 = !DILocation(line: 1363, column: 34, scope: !3235, atomGroup: 5, atomRank: 1)
!3262 = !DILocation(line: 1364, column: 9, scope: !3235)
!3263 = !DILocation(line: 1364, column: 25, scope: !3235)
!3264 = !DILocation(line: 1364, column: 33, scope: !3235, atomGroup: 6, atomRank: 1)
!3265 = !DILocation(line: 1365, column: 9, scope: !3235)
!3266 = !DILocation(line: 1365, column: 25, scope: !3235)
!3267 = !DILocation(line: 1365, column: 33, scope: !3235, atomGroup: 7, atomRank: 1)
!3268 = !DILocation(line: 1366, column: 9, scope: !3235)
!3269 = !DILocation(line: 1366, column: 25, scope: !3235)
!3270 = !DILocation(line: 1366, column: 34, scope: !3235, atomGroup: 8, atomRank: 1)
!3271 = !DILocation(line: 1367, column: 9, scope: !3235)
!3272 = !DILocation(line: 1367, column: 21, scope: !3235)
!3273 = !DILocation(line: 1367, column: 34, scope: !3235, atomGroup: 9, atomRank: 1)
!3274 = !DILocation(line: 1368, column: 9, scope: !3235)
!3275 = !DILocation(line: 1368, column: 21, scope: !3235)
!3276 = !DILocation(line: 1368, column: 31, scope: !3235, atomGroup: 10, atomRank: 1)
!3277 = !DILocation(line: 1369, column: 9, scope: !3235)
!3278 = !DILocation(line: 1369, column: 21, scope: !3235)
!3279 = !DILocation(line: 1369, column: 32, scope: !3235, atomGroup: 11, atomRank: 1)
!3280 = !DILocation(line: 1370, column: 11, scope: !3235)
!3281 = !DILocation(line: 1370, column: 23, scope: !3235)
!3282 = !DILocation(line: 1370, column: 38, scope: !3235, atomGroup: 12, atomRank: 1)
!3283 = !DILocation(line: 1371, column: 11, scope: !3235)
!3284 = !DILocation(line: 1371, column: 36, scope: !3235)
!3285 = !DILocation(line: 1371, column: 38, scope: !3235, atomGroup: 13, atomRank: 1)
!3286 = !DILocation(line: 1372, column: 9, scope: !3235)
!3287 = !DILocation(line: 1372, column: 21, scope: !3235)
!3288 = !DILocation(line: 1372, column: 30, scope: !3235, atomGroup: 14, atomRank: 1)
!3289 = !DILocation(line: 1373, column: 20, scope: !3235)
!3290 = !DILocation(line: 1373, column: 32, scope: !3235)
!3291 = !DILocation(line: 1373, column: 19, scope: !3235)
!3292 = !DILocation(line: 1373, column: 9, scope: !3235)
!3293 = !DILocation(line: 1374, column: 20, scope: !3235)
!3294 = !DILocation(line: 1374, column: 32, scope: !3235)
!3295 = !DILocation(line: 1374, column: 19, scope: !3235)
!3296 = !DILocation(line: 1374, column: 9, scope: !3235)
!3297 = !DILocation(line: 1375, column: 17, scope: !3235)
!3298 = !DILocation(line: 1375, column: 33, scope: !3235)
!3299 = !DILocation(line: 1375, column: 16, scope: !3235)
!3300 = !DILocation(line: 1375, column: 9, scope: !3235)
!3301 = !DILocation(line: 1376, column: 16, scope: !3235)
!3302 = !DILocation(line: 1376, column: 32, scope: !3235)
!3303 = !DILocation(line: 1376, column: 9, scope: !3235)
!3304 = !DILocation(line: 1356, column: 5, scope: !3229, atomGroup: 3, atomRank: 1)
!3305 = distinct !{!3305, !3306, !3307}
!3306 = !DILocation(line: 1356, column: 5, scope: !3229)
!3307 = !DILocation(line: 1377, column: 5, scope: !3229)
!3308 = !DILocation(line: 1378, column: 16, scope: !3229)
!3309 = !DILocation(line: 1378, column: 28, scope: !3229)
!3310 = !DILocation(line: 1378, column: 15, scope: !3229)
!3311 = !DILocation(line: 1378, column: 5, scope: !3229)
!3312 = !DILocation(line: 1379, column: 1, scope: !3229, atomGroup: 17, atomRank: 1)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
