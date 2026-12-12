; ModuleID = '/src/src/sys/gfxm_c.c'
source_filename = "/src/src/sys/gfxm_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Gfx = type { %struct.sceGsDBuff, i32, i32, [24 x i8] }
%struct.sceGsDBuff = type { [2 x %struct.sceGsDispEnv], [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear, [2 x i64], %struct.sceGsDrawEnv1, %struct.sceGsClear }
%struct.sceGsDispEnv = type { i64, i64, i64, i64, i64 }
%struct.sceGsDrawEnv1 = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.sceGsClear = type { i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64, i64 }
%struct.FlashSlot = type { i32, i32 }
%struct.FlashMtx = type { [9 x float] }
%struct.FlashCxform = type { [4 x float], [4 x i16] }
%struct.FlashTag = type { i8, i8, i16, i32 }
%struct.FlashProp = type { i32, float, float, float, float, float, float, %struct.FlashUv, %struct.FlashMtx, %struct.FlashCxform }
%struct.FlashUv = type { i32, i32, i32, i32, i32 }
%struct.FlashQuad = type { i32, [4 x [2 x float]], %struct.FlashUv, [4 x i32] }
%struct.FlashShapeQuad = type { i16, i16, i32, i32, i32, i32, i32 }
%struct.TexBltPacket = type { [4 x i32], [2 x i64], i64, i64 }
%struct.FlashClip = type { [64 x i8], i16, i16, i32, %struct.FlashProp, i32, i32, i32, i32, i32, i32, %struct.FlashTl }
%struct.FlashTl = type { i32, i32, i32, i32, i32, i8, i8, i16 }

@.str = private unnamed_addr constant [4 x i8] c"pad\00", align 1, !dbg !0
@.str.1 = private unnamed_addr constant [5 x i8] c"true\00", align 1, !dbg !7
@.str.2 = private unnamed_addr constant [6 x i8] c"false\00", align 1, !dbg !12
@.str.3 = private unnamed_addr constant [5 x i8] c"trig\00", align 1, !dbg !17
@.str.4 = private unnamed_addr constant [3 x i8] c"se\00", align 1, !dbg !19
@.str.5 = private unnamed_addr constant [8 x i8] c"trigger\00", align 1, !dbg !24
@.str.6 = private unnamed_addr constant [4 x i8] c"end\00", align 1, !dbg !29
@gGfx = external local_unnamed_addr global %struct.Gfx, align 8
@Port_ModMenuDrawScene.names = internal unnamed_addr constant [19 x i32] [i32 ptrtoint (ptr @.str.7 to i32), i32 ptrtoint (ptr @.str.8 to i32), i32 ptrtoint (ptr @.str.9 to i32), i32 ptrtoint (ptr @.str.10 to i32), i32 ptrtoint (ptr @.str.11 to i32), i32 ptrtoint (ptr @.str.12 to i32), i32 ptrtoint (ptr @.str.13 to i32), i32 ptrtoint (ptr @.str.14 to i32), i32 ptrtoint (ptr @.str.15 to i32), i32 ptrtoint (ptr @.str.16 to i32), i32 ptrtoint (ptr @.str.17 to i32), i32 ptrtoint (ptr @.str.18 to i32), i32 ptrtoint (ptr @.str.19 to i32), i32 ptrtoint (ptr @.str.20 to i32), i32 ptrtoint (ptr @.str.21 to i32), i32 ptrtoint (ptr @.str.22 to i32), i32 ptrtoint (ptr @.str.23 to i32), i32 ptrtoint (ptr @.str.24 to i32), i32 ptrtoint (ptr @.str.25 to i32)], align 16, !dbg !31
@.str.7 = private unnamed_addr constant [16 x i8] c"mc_menu_plate_1\00", align 1, !dbg !210
@.str.8 = private unnamed_addr constant [16 x i8] c"mc_menu_plate_2\00", align 1, !dbg !215
@.str.9 = private unnamed_addr constant [16 x i8] c"mc_menu_plate_3\00", align 1, !dbg !217
@.str.10 = private unnamed_addr constant [16 x i8] c"mc_menu_plate_4\00", align 1, !dbg !219
@.str.11 = private unnamed_addr constant [16 x i8] c"mc_menu_plate_5\00", align 1, !dbg !221
@.str.12 = private unnamed_addr constant [16 x i8] c"mc_menu_plate_6\00", align 1, !dbg !223
@.str.13 = private unnamed_addr constant [16 x i8] c"mc_menu_plate_7\00", align 1, !dbg !225
@.str.14 = private unnamed_addr constant [20 x i8] c"mc_menu_yajirusi_up\00", align 1, !dbg !227
@.str.15 = private unnamed_addr constant [22 x i8] c"mc_menu_yajirusi_down\00", align 1, !dbg !232
@.str.16 = private unnamed_addr constant [14 x i8] c"mc_menu_title\00", align 1, !dbg !237
@.str.17 = private unnamed_addr constant [9 x i8] c"mc_title\00", align 1, !dbg !242
@.str.18 = private unnamed_addr constant [14 x i8] c"mc_dragonball\00", align 1, !dbg !245
@.str.19 = private unnamed_addr constant [13 x i8] c"mc_ch_a_db_1\00", align 1, !dbg !247
@.str.20 = private unnamed_addr constant [13 x i8] c"mc_ch_a_db_2\00", align 1, !dbg !252
@.str.21 = private unnamed_addr constant [13 x i8] c"mc_ch_a_db_3\00", align 1, !dbg !254
@.str.22 = private unnamed_addr constant [13 x i8] c"mc_ch_a_db_4\00", align 1, !dbg !256
@.str.23 = private unnamed_addr constant [13 x i8] c"mc_ch_a_db_5\00", align 1, !dbg !258
@.str.24 = private unnamed_addr constant [13 x i8] c"mc_ch_a_db_6\00", align 1, !dbg !260
@.str.25 = private unnamed_addr constant [13 x i8] c"mc_ch_a_db_7\00", align 1, !dbg !262
@.str.26 = private unnamed_addr constant [6 x i8] c"plate\00", align 1, !dbg !264
@.str.27 = private unnamed_addr constant [7 x i8] c"window\00", align 1, !dbg !266
@.str.28 = private unnamed_addr constant [5 x i8] c"waku\00", align 1, !dbg !271
@.str.29 = private unnamed_addr constant [7 x i8] c"cursor\00", align 1, !dbg !273
@.str.30 = private unnamed_addr constant [5 x i8] c"text\00", align 1, !dbg !275
@.str.31 = private unnamed_addr constant [5 x i8] c"icon\00", align 1, !dbg !277
@.str.32 = private unnamed_addr constant [5 x i8] c"face\00", align 1, !dbg !279
@.str.33 = private unnamed_addr constant [6 x i8] c"guide\00", align 1, !dbg !281

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @Flash_CxformIdentity(ptr noundef writeonly captures(none) initializes((0, 24)) %0) local_unnamed_addr #0 !dbg !323 {
    #dbg_value(ptr %0, !328, !DIExpression(), !330)
    #dbg_value(i32 0, !329, !DIExpression(), !330)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16
    #dbg_value(i32 0, !329, !DIExpression(), !330)
    #dbg_value(i64 0, !329, !DIExpression(), !330)
  store float 1.000000e+00, ptr %0, align 4, !dbg !331
  store i16 0, ptr %2, align 4, !dbg !334
    #dbg_value(i64 1, !329, !DIExpression(), !330)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !335
  store float 1.000000e+00, ptr %3, align 4, !dbg !336
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 18, !dbg !337
  store i16 0, ptr %4, align 2, !dbg !338
    #dbg_value(i64 2, !329, !DIExpression(), !330)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !335
  store float 1.000000e+00, ptr %5, align 4, !dbg !339
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !337
  store i16 0, ptr %6, align 4, !dbg !340
    #dbg_value(i64 3, !329, !DIExpression(), !330)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !335
  store float 1.000000e+00, ptr %7, align 4, !dbg !341
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 22, !dbg !337
  store i16 0, ptr %8, align 2, !dbg !342
    #dbg_value(i64 4, !329, !DIExpression(), !330)
  ret void, !dbg !343
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_ReadCxform(ptr noundef %0, ptr noundef writeonly captures(none) initializes((0, 24)) %1, ptr noundef captures(none) %2) local_unnamed_addr #2 !dbg !344 {
  %4 = alloca i32, align 4, !DIAssignID !357
    #dbg_assign(i1 poison, !353, !DIExpression(), !357, ptr %4, !DIExpression(), !358)
    #dbg_value(ptr %0, !350, !DIExpression(), !358)
    #dbg_value(ptr %1, !351, !DIExpression(), !358)
    #dbg_value(ptr %2, !352, !DIExpression(), !358)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !359
  store i32 0, ptr %4, align 4, !dbg !360, !DIAssignID !361
    #dbg_assign(i32 0, !353, !DIExpression(), !361, ptr %4, !DIExpression(), !358)
    #dbg_value(ptr %1, !328, !DIExpression(), !362)
    #dbg_value(i32 0, !329, !DIExpression(), !362)
  %5 = getelementptr inbounds nuw i8, ptr %1, i64 16
    #dbg_value(i64 0, !329, !DIExpression(), !362)
  store float 1.000000e+00, ptr %1, align 4, !dbg !364
  store i16 0, ptr %5, align 4, !dbg !365
    #dbg_value(i64 1, !329, !DIExpression(), !362)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !366
  store float 1.000000e+00, ptr %6, align 4, !dbg !367
  %7 = getelementptr inbounds nuw i8, ptr %1, i64 18, !dbg !368
  store i16 0, ptr %7, align 2, !dbg !369
    #dbg_value(i64 2, !329, !DIExpression(), !362)
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !366
  store float 1.000000e+00, ptr %8, align 4, !dbg !370
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !368
  store i16 0, ptr %9, align 4, !dbg !371
    #dbg_value(i64 3, !329, !DIExpression(), !362)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !366
  store float 1.000000e+00, ptr %10, align 4, !dbg !372
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 22, !dbg !368
  store i16 0, ptr %11, align 2, !dbg !373
    #dbg_value(i64 4, !329, !DIExpression(), !362)
  %12 = load i32, ptr %2, align 4, !dbg !374
  %13 = sext i32 %12 to i64, !dbg !375
  %14 = getelementptr inbounds i8, ptr %0, i64 %13, !dbg !375
  %15 = load i8, ptr %14, align 1, !dbg !376
    #dbg_value(i8 %15, !354, !DIExpression(), !358)
  %16 = add nsw i32 %12, 1, !dbg !377
  store i32 %16, ptr %2, align 4, !dbg !378
  %17 = zext i8 %15 to i32, !dbg !379
  %18 = icmp eq i8 %15, 0, !dbg !381
  br i1 %18, label %114, label %19, !dbg !382

19:                                               ; preds = %3
  %20 = sext i32 %16 to i64, !dbg !383
  %21 = getelementptr inbounds i8, ptr %0, i64 %20, !dbg !383
  %22 = call i32 @Flash_ReadBits(ptr noundef %21, ptr noundef nonnull %4, i8 noundef 4) #13, !dbg !385
  %23 = trunc i32 %22 to i8, !dbg !386
    #dbg_value(i8 %23, !355, !DIExpression(), !358)
  %24 = and i32 %17, 15, !dbg !387
  %25 = icmp eq i32 %24, 0, !dbg !389
  br i1 %25, label %74, label %26, !dbg !390

26:                                               ; preds = %19
    #dbg_value(i64 0, !356, !DIExpression(), !358)
  %27 = and i32 %17, 1, !dbg !391
  %28 = icmp eq i32 %27, 0, !dbg !391
  br i1 %28, label %38, label %29, !dbg !396

29:                                               ; preds = %26
  %30 = load i32, ptr %2, align 4, !dbg !397
  %31 = sext i32 %30 to i64, !dbg !399
  %32 = getelementptr inbounds i8, ptr %0, i64 %31, !dbg !399
  %33 = call i32 @Flash_ReadSBits(ptr noundef %32, ptr noundef nonnull %4, i8 noundef %23) #13, !dbg !400
  %34 = shl i32 %33, 16, !dbg !401
  %35 = ashr exact i32 %34, 16, !dbg !401
  %36 = sitofp i32 %35 to float, !dbg !401
  %37 = fmul float %36, 3.906250e-03, !dbg !402
  store float %37, ptr %1, align 4, !dbg !403
  br label %38, !dbg !404

38:                                               ; preds = %26, %29
    #dbg_value(i64 1, !356, !DIExpression(), !358)
  %39 = and i32 %17, 2, !dbg !405
  %40 = icmp eq i32 %39, 0, !dbg !405
  br i1 %40, label %50, label %41, !dbg !406

41:                                               ; preds = %38
  %42 = load i32, ptr %2, align 4, !dbg !397
  %43 = sext i32 %42 to i64, !dbg !399
  %44 = getelementptr inbounds i8, ptr %0, i64 %43, !dbg !399
  %45 = call i32 @Flash_ReadSBits(ptr noundef %44, ptr noundef nonnull %4, i8 noundef %23) #13, !dbg !400
  %46 = shl i32 %45, 16, !dbg !401
  %47 = ashr exact i32 %46, 16, !dbg !401
  %48 = sitofp i32 %47 to float, !dbg !401
  %49 = fmul float %48, 3.906250e-03, !dbg !407
  store float %49, ptr %6, align 4, !dbg !408
  br label %50, !dbg !404

50:                                               ; preds = %41, %38
    #dbg_value(i64 2, !356, !DIExpression(), !358)
  %51 = and i32 %17, 4, !dbg !409
  %52 = icmp eq i32 %51, 0, !dbg !409
  br i1 %52, label %62, label %53, !dbg !410

53:                                               ; preds = %50
  %54 = load i32, ptr %2, align 4, !dbg !397
  %55 = sext i32 %54 to i64, !dbg !399
  %56 = getelementptr inbounds i8, ptr %0, i64 %55, !dbg !399
  %57 = call i32 @Flash_ReadSBits(ptr noundef %56, ptr noundef nonnull %4, i8 noundef %23) #13, !dbg !400
  %58 = shl i32 %57, 16, !dbg !401
  %59 = ashr exact i32 %58, 16, !dbg !401
  %60 = sitofp i32 %59 to float, !dbg !401
  %61 = fmul float %60, 3.906250e-03, !dbg !411
  store float %61, ptr %8, align 4, !dbg !412
  br label %62, !dbg !404

62:                                               ; preds = %53, %50
    #dbg_value(i64 3, !356, !DIExpression(), !358)
  %63 = and i32 %17, 8, !dbg !413
  %64 = icmp eq i32 %63, 0, !dbg !413
  br i1 %64, label %74, label %65, !dbg !414

65:                                               ; preds = %62
  %66 = load i32, ptr %2, align 4, !dbg !397
  %67 = sext i32 %66 to i64, !dbg !399
  %68 = getelementptr inbounds i8, ptr %0, i64 %67, !dbg !399
  %69 = call i32 @Flash_ReadSBits(ptr noundef %68, ptr noundef nonnull %4, i8 noundef %23) #13, !dbg !400
  %70 = shl i32 %69, 16, !dbg !401
  %71 = ashr exact i32 %70, 16, !dbg !401
  %72 = sitofp i32 %71 to float, !dbg !401
  %73 = fmul float %72, 3.906250e-03, !dbg !415
  store float %73, ptr %10, align 4, !dbg !416
  br label %74, !dbg !404

74:                                               ; preds = %62, %65, %19
  %75 = icmp ult i8 %15, 16, !dbg !417
  br i1 %75, label %114, label %76, !dbg !419

76:                                               ; preds = %74
    #dbg_value(i64 0, !356, !DIExpression(), !358)
  %77 = and i32 %17, 16, !dbg !420
  %78 = icmp eq i32 %77, 0, !dbg !425
  br i1 %78, label %85, label %79, !dbg !426

79:                                               ; preds = %76
  %80 = load i32, ptr %2, align 4, !dbg !427
  %81 = sext i32 %80 to i64, !dbg !429
  %82 = getelementptr inbounds i8, ptr %0, i64 %81, !dbg !429
  %83 = call i32 @Flash_ReadSBits(ptr noundef %82, ptr noundef nonnull %4, i8 noundef %23) #13, !dbg !430
  %84 = trunc i32 %83 to i16, !dbg !431
  store i16 %84, ptr %5, align 2, !dbg !432
  br label %85, !dbg !433

85:                                               ; preds = %76, %79
    #dbg_value(i64 1, !356, !DIExpression(), !358)
  %86 = and i32 %17, 32, !dbg !420
  %87 = icmp eq i32 %86, 0, !dbg !434
  br i1 %87, label %95, label %88, !dbg !435

88:                                               ; preds = %85
  %89 = load i32, ptr %2, align 4, !dbg !427
  %90 = sext i32 %89 to i64, !dbg !429
  %91 = getelementptr inbounds i8, ptr %0, i64 %90, !dbg !429
  %92 = call i32 @Flash_ReadSBits(ptr noundef %91, ptr noundef nonnull %4, i8 noundef %23) #13, !dbg !436
  %93 = trunc i32 %92 to i16, !dbg !437
  %94 = getelementptr inbounds nuw i8, ptr %1, i64 18, !dbg !438
  store i16 %93, ptr %94, align 2, !dbg !439
  br label %95, !dbg !433

95:                                               ; preds = %88, %85
    #dbg_value(i64 2, !356, !DIExpression(), !358)
  %96 = and i32 %17, 64, !dbg !420
  %97 = icmp eq i32 %96, 0, !dbg !440
  br i1 %97, label %105, label %98, !dbg !441

98:                                               ; preds = %95
  %99 = load i32, ptr %2, align 4, !dbg !427
  %100 = sext i32 %99 to i64, !dbg !429
  %101 = getelementptr inbounds i8, ptr %0, i64 %100, !dbg !429
  %102 = call i32 @Flash_ReadSBits(ptr noundef %101, ptr noundef nonnull %4, i8 noundef %23) #13, !dbg !442
  %103 = trunc i32 %102 to i16, !dbg !443
  %104 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !438
  store i16 %103, ptr %104, align 2, !dbg !444
  br label %105, !dbg !433

105:                                              ; preds = %98, %95
    #dbg_value(i64 3, !356, !DIExpression(), !358)
  %106 = icmp sgt i8 %15, -1, !dbg !445
  br i1 %106, label %114, label %107, !dbg !446

107:                                              ; preds = %105
  %108 = load i32, ptr %2, align 4, !dbg !427
  %109 = sext i32 %108 to i64, !dbg !429
  %110 = getelementptr inbounds i8, ptr %0, i64 %109, !dbg !429
  %111 = call i32 @Flash_ReadSBits(ptr noundef %110, ptr noundef nonnull %4, i8 noundef %23) #13, !dbg !447
  %112 = trunc i32 %111 to i16, !dbg !448
  %113 = getelementptr inbounds nuw i8, ptr %1, i64 22, !dbg !438
  store i16 %112, ptr %113, align 2, !dbg !449
  br label %114, !dbg !433

114:                                              ; preds = %105, %107, %74, %3
  %115 = load i32, ptr %4, align 4, !dbg !450
  %116 = lshr i32 %115, 3, !dbg !451
  %117 = load i32, ptr %2, align 4, !dbg !452
  %118 = add i32 %117, %116, !dbg !453
  %119 = and i32 %115, 7, !dbg !454
  %120 = icmp ne i32 %119, 0, !dbg !456
  %121 = zext i1 %120 to i32, !dbg !457
  %122 = add nsw i32 %118, %121, !dbg !457
  store i32 %122, ptr %2, align 4, !dbg !358
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !458
  ret void, !dbg !459
}

; Function Attrs: noimplicitfloat
declare !dbg !460 dso_local i32 @Flash_ReadBits(ptr noundef, ptr noundef, i8 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !464 dso_local i32 @Flash_ReadSBits(ptr noundef, ptr noundef, i8 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_RunFrame(ptr noundef captures(none) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !467 {
  %3 = alloca i16, align 2, !DIAssignID !480
  %4 = alloca i16, align 2, !DIAssignID !481
    #dbg_assign(i1 poison, !474, !DIExpression(), !481, ptr %4, !DIExpression(), !482)
  %5 = alloca i16, align 2, !DIAssignID !483
    #dbg_assign(i1 poison, !475, !DIExpression(), !483, ptr %5, !DIExpression(), !482)
  %6 = alloca i32, align 4, !DIAssignID !484
    #dbg_assign(i1 poison, !476, !DIExpression(), !484, ptr %6, !DIExpression(), !482)
    #dbg_value(ptr %0, !472, !DIExpression(), !482)
    #dbg_value(ptr %1, !473, !DIExpression(), !482)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !485
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !486
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !487
    #dbg_assign(i32 0, !476, !DIExpression(), !488, ptr %6, !DIExpression(), !482)
  store i16 0, ptr %4, align 2, !dbg !489, !DIAssignID !490
    #dbg_assign(i16 0, !474, !DIExpression(), !490, ptr %4, !DIExpression(), !482)
  store i16 0, ptr %5, align 2, !dbg !491, !DIAssignID !492
    #dbg_assign(i16 0, !475, !DIExpression(), !492, ptr %5, !DIExpression(), !482)
  %7 = icmp eq ptr %1, null, !dbg !493
  br i1 %7, label %25, label %8, !dbg !495

8:                                                ; preds = %2, %8
  %9 = phi i64 [ %10, %8 ], [ 0, %2 ], !dbg !496
  %10 = add nuw nsw i64 %9, 1, !dbg !497
    #dbg_assign(i64 %10, !476, !DIExpression(), !498, ptr %6, !DIExpression(), !482)
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 %9, !dbg !499
  %12 = load i8, ptr %11, align 1, !dbg !499
  %13 = icmp eq i8 %12, 0, !dbg !500
  br i1 %13, label %14, label %8, !dbg !501

14:                                               ; preds = %8
  %15 = trunc nsw i64 %10 to i32, !dbg !502
  %16 = shl i64 %10, 32, !dbg !503
  %17 = ashr exact i64 %16, 32, !dbg !503
  %18 = getelementptr inbounds i8, ptr %1, i64 %17, !dbg !503
  %19 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef nonnull %18, i32 noundef 2) #13, !dbg !504
  %20 = add nsw i32 %15, 2, !dbg !505
  store i32 %20, ptr %6, align 4, !dbg !506, !DIAssignID !507
    #dbg_assign(i32 %20, !476, !DIExpression(), !507, ptr %6, !DIExpression(), !482)
  %21 = load i16, ptr %4, align 2, !dbg !508
  %22 = icmp eq i16 %21, 0, !dbg !509
  br i1 %22, label %25, label %23, !dbg !510

23:                                               ; preds = %14
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 4
  br label %34, !dbg !511

25:                                               ; preds = %14, %2
    #dbg_label(!477, !512)
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 21, !dbg !513
  %27 = load i8, ptr %26, align 1, !dbg !514
  %28 = and i8 %27, -2, !dbg !515
  store i8 %28, ptr %26, align 1, !dbg !516
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !517
  %30 = load i32, ptr %29, align 4, !dbg !517
  %31 = icmp eq i32 %30, 0, !dbg !519
  br i1 %31, label %77, label %32, !dbg !520

32:                                               ; preds = %25
  %33 = add i32 %30, -1, !dbg !521
  store i32 %33, ptr %29, align 4, !dbg !523
  br label %77, !dbg !524

34:                                               ; preds = %23, %74
  %35 = load i32, ptr %6, align 4, !dbg !525
  %36 = sext i32 %35 to i64, !dbg !527
  %37 = getelementptr inbounds i8, ptr %1, i64 %36, !dbg !527
  %38 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef nonnull %37, i32 noundef 2) #13, !dbg !528
  %39 = load i32, ptr %6, align 4, !dbg !529
  %40 = add nsw i32 %39, 2, !dbg !530
  store i32 %40, ptr %6, align 4, !dbg !531, !DIAssignID !532
    #dbg_assign(i32 %40, !476, !DIExpression(), !532, ptr %6, !DIExpression(), !482)
  %41 = load i16, ptr %5, align 2, !dbg !533
  switch i16 %41, label %74 [
    i16 4, label %42
    i16 26, label %43
    i16 5, label %44
    i16 28, label %45
    i16 12, label %71
  ], !dbg !534

42:                                               ; preds = %34
  call void @FlashTl_TagPlace(ptr noundef %0, ptr noundef nonnull %1, ptr noundef nonnull %6) #14, !dbg !535
  br label %72, !dbg !537

43:                                               ; preds = %34
  call void @FlashTl_TagPlace2(ptr noundef %0, ptr noundef nonnull %1, ptr noundef nonnull %6) #14, !dbg !538
  br label %72, !dbg !539

44:                                               ; preds = %34
  call void @FlashTl_TagRemove(ptr noundef %0, ptr noundef nonnull %1, ptr noundef nonnull %6) #14, !dbg !540
  br label %72, !dbg !541

45:                                               ; preds = %34
    #dbg_assign(i1 poison, !542, !DIExpression(), !480, ptr %3, !DIExpression(), !550)
    #dbg_value(ptr %0, !547, !DIExpression(), !550)
    #dbg_value(ptr %1, !548, !DIExpression(), !550)
    #dbg_value(ptr %6, !549, !DIExpression(), !550)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !552
  %46 = sext i32 %40 to i64, !dbg !553
  %47 = getelementptr inbounds i8, ptr %1, i64 %46, !dbg !553
  %48 = call ptr @memcpy(ptr noundef nonnull %3, ptr noundef nonnull %47, i32 noundef 2) #13, !dbg !554
  %49 = load i32, ptr %6, align 4, !dbg !555
  %50 = add nsw i32 %49, 2, !dbg !556
  store i32 %50, ptr %6, align 4, !dbg !557, !DIAssignID !558
    #dbg_assign(i32 %50, !476, !DIExpression(), !558, ptr %6, !DIExpression(), !482)
  %51 = load ptr addrspace(271), ptr %24, align 4, !dbg !559
  %52 = load i16, ptr %3, align 2, !dbg !560
  %53 = zext i16 %52 to i32, !dbg !560
  %54 = getelementptr %struct.FlashSlot, ptr addrspace(271) %51, i32 %53, !dbg !561
  %55 = getelementptr i8, ptr addrspace(271) %54, i32 -8, !dbg !561
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !562
    #dbg_value(ptr %56, !563, !DIExpression(), !569)
  %57 = load ptr addrspace(271), ptr %56, align 4, !dbg !571
  %58 = icmp eq ptr addrspace(271) %57, null, !dbg !573
  br i1 %58, label %62, label %59, !dbg !574

59:                                               ; preds = %45
  %60 = addrspacecast ptr addrspace(271) %57 to ptr, !dbg !575
    #dbg_value(ptr %60, !577, !DIExpression(), !583)
  %61 = call ptr @memset(ptr noundef %60, i32 noundef 0, i32 noundef 64) #13, !dbg !585
  store ptr addrspace(271) null, ptr %56, align 4, !dbg !586
  br label %62, !dbg !587

62:                                               ; preds = %59, %45
  %63 = getelementptr inbounds nuw i8, ptr %56, i64 4, !dbg !588
  %64 = load ptr addrspace(271), ptr %63, align 4, !dbg !588
  %65 = icmp eq ptr addrspace(271) %64, null, !dbg !590
  br i1 %65, label %70, label %66, !dbg !591

66:                                               ; preds = %62
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 68, !dbg !592
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !594
  %69 = and i32 %68, -2, !dbg !595
  store i32 %69, ptr addrspace(271) %67, align 4, !dbg !596
  store ptr addrspace(271) null, ptr %63, align 4, !dbg !597
  br label %70, !dbg !598

70:                                               ; preds = %62, %66
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !599
  br label %72, !dbg !600

71:                                               ; preds = %34
  call void @FlashTl_TagActions(ptr noundef %0, ptr noundef nonnull %1, ptr noundef nonnull %6) #14, !dbg !601
  br label %72, !dbg !602

72:                                               ; preds = %71, %70, %44, %43, %42
  %73 = load i16, ptr %5, align 2, !dbg !603
  br label %74, !dbg !603

74:                                               ; preds = %72, %34
  %75 = phi i16 [ %73, %72 ], [ %41, %34 ], !dbg !603
  %76 = icmp eq i16 %75, 1, !dbg !604
  br i1 %76, label %77, label %34, !dbg !605, !llvm.loop !606

77:                                               ; preds = %74, %25, %32
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !608
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !608
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !608
  ret void, !dbg !609
}

; Function Attrs: noimplicitfloat
declare !dbg !610 dso_local ptr @memcpy(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_TagPlace(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !615 {
  %4 = alloca %struct.FlashMtx, align 4, !DIAssignID !625
    #dbg_assign(i1 poison, !620, !DIExpression(), !625, ptr %4, !DIExpression(), !626)
  %5 = alloca %struct.FlashCxform, align 4, !DIAssignID !627
    #dbg_assign(i1 poison, !621, !DIExpression(), !627, ptr %5, !DIExpression(), !626)
  %6 = alloca i16, align 2, !DIAssignID !628
    #dbg_assign(i1 poison, !622, !DIExpression(), !628, ptr %6, !DIExpression(), !626)
  %7 = alloca i16, align 2, !DIAssignID !629
    #dbg_assign(i1 poison, !623, !DIExpression(), !629, ptr %7, !DIExpression(), !626)
    #dbg_value(ptr %0, !617, !DIExpression(), !626)
    #dbg_value(ptr %1, !618, !DIExpression(), !626)
    #dbg_value(ptr %2, !619, !DIExpression(), !626)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !630
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !631
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !632
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !633
  %8 = load i32, ptr %2, align 4, !dbg !634
  %9 = sext i32 %8 to i64, !dbg !635
  %10 = getelementptr inbounds i8, ptr %1, i64 %9, !dbg !635
  %11 = call ptr @memcpy(ptr noundef nonnull %6, ptr noundef %10, i32 noundef 2) #13, !dbg !636
  %12 = load i32, ptr %2, align 4, !dbg !637
  %13 = add nsw i32 %12, 2, !dbg !638
  store i32 %13, ptr %2, align 4, !dbg !639
  %14 = sext i32 %13 to i64, !dbg !640
  %15 = getelementptr inbounds i8, ptr %1, i64 %14, !dbg !640
  %16 = load i8, ptr %15, align 1, !dbg !641
    #dbg_value(i8 %16, !624, !DIExpression(), !626)
  %17 = add nsw i32 %12, 3, !dbg !642
  store i32 %17, ptr %2, align 4, !dbg !643
  %18 = sext i32 %17 to i64, !dbg !644
  %19 = getelementptr inbounds i8, ptr %1, i64 %18, !dbg !644
  %20 = call ptr @memcpy(ptr noundef nonnull %7, ptr noundef %19, i32 noundef 2) #13, !dbg !645
  %21 = load i32, ptr %2, align 4, !dbg !646
  %22 = add nsw i32 %21, 2, !dbg !647
  store i32 %22, ptr %2, align 4, !dbg !648
  switch i8 %16, label %100 [
    i8 4, label %23
    i8 6, label %78
  ], !dbg !649

23:                                               ; preds = %3
  call void @Flash_ReadMtx(ptr noundef nonnull %1, ptr noundef nonnull %4, ptr noundef nonnull %2) #13, !dbg !650
    #dbg_value(ptr %5, !328, !DIExpression(), !652)
    #dbg_value(i32 0, !329, !DIExpression(), !652)
  %24 = getelementptr inbounds nuw i8, ptr %5, i64 16
    #dbg_value(i64 0, !329, !DIExpression(), !652)
  store float 1.000000e+00, ptr %5, align 4, !dbg !654, !DIAssignID !655
    #dbg_assign(float 1.000000e+00, !621, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !655, ptr %5, !DIExpression(), !626)
  store i16 0, ptr %24, align 4, !dbg !656, !DIAssignID !657
    #dbg_assign(i16 0, !621, !DIExpression(DW_OP_LLVM_fragment, 128, 16), !657, ptr %24, !DIExpression(), !626)
    #dbg_value(i64 1, !329, !DIExpression(), !652)
  %25 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !658
  store float 1.000000e+00, ptr %25, align 4, !dbg !659, !DIAssignID !660
    #dbg_assign(float 1.000000e+00, !621, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !660, ptr %25, !DIExpression(), !626)
  %26 = getelementptr inbounds nuw i8, ptr %5, i64 18, !dbg !661
  store i16 0, ptr %26, align 2, !dbg !662, !DIAssignID !663
    #dbg_assign(i16 0, !621, !DIExpression(DW_OP_LLVM_fragment, 144, 16), !663, ptr %26, !DIExpression(), !626)
    #dbg_value(i64 2, !329, !DIExpression(), !652)
  %27 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !658
  store float 1.000000e+00, ptr %27, align 4, !dbg !664, !DIAssignID !665
    #dbg_assign(float 1.000000e+00, !621, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !665, ptr %27, !DIExpression(), !626)
  %28 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !661
  store i16 0, ptr %28, align 4, !dbg !666, !DIAssignID !667
    #dbg_assign(i16 0, !621, !DIExpression(DW_OP_LLVM_fragment, 160, 16), !667, ptr %28, !DIExpression(), !626)
    #dbg_value(i64 3, !329, !DIExpression(), !652)
  %29 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !658
  store float 1.000000e+00, ptr %29, align 4, !dbg !668, !DIAssignID !669
    #dbg_assign(float 1.000000e+00, !621, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !669, ptr %29, !DIExpression(), !626)
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 22, !dbg !661
  store i16 0, ptr %30, align 2, !dbg !670, !DIAssignID !671
    #dbg_assign(i16 0, !621, !DIExpression(DW_OP_LLVM_fragment, 176, 16), !671, ptr %30, !DIExpression(), !626)
    #dbg_value(i64 4, !329, !DIExpression(), !652)
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !672
  %32 = load ptr addrspace(271), ptr %31, align 4, !dbg !672
  %33 = load i16, ptr %6, align 2, !dbg !673
  %34 = zext i16 %33 to i32, !dbg !673
  %35 = getelementptr %struct.FlashSlot, ptr addrspace(271) %32, i32 %34, !dbg !674
  %36 = getelementptr i8, ptr addrspace(271) %35, i32 -8, !dbg !674
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !675
  %38 = load i16, ptr %7, align 2, !dbg !676
  %39 = load ptr addrspace(271), ptr %0, align 4, !dbg !677
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !678
    #dbg_value(ptr %37, !679, !DIExpression(), !689)
    #dbg_value(i16 %38, !685, !DIExpression(), !689)
    #dbg_value(ptr %4, !686, !DIExpression(), !689)
    #dbg_value(ptr %5, !687, !DIExpression(), !689)
    #dbg_value(ptr %40, !688, !DIExpression(), !689)
  %41 = load ptr addrspace(271), ptr %37, align 4, !dbg !691
  %42 = icmp eq ptr addrspace(271) %41, null, !dbg !693
  br i1 %42, label %46, label %43, !dbg !694

43:                                               ; preds = %23
  %44 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !695
    #dbg_value(ptr %44, !577, !DIExpression(), !697)
  %45 = call ptr @memset(ptr noundef %44, i32 noundef 0, i32 noundef 64) #13, !dbg !699
  store ptr addrspace(271) null, ptr %37, align 4, !dbg !700
  br label %46, !dbg !701

46:                                               ; preds = %43, %23
  %47 = getelementptr inbounds nuw i8, ptr %40, i64 40, !dbg !702
  %48 = load ptr addrspace(271), ptr %47, align 4, !dbg !702
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !703
    #dbg_value(ptr %49, !704, !DIExpression(), !714)
    #dbg_value(i16 %38, !710, !DIExpression(), !714)
    #dbg_value(ptr %4, !711, !DIExpression(), !714)
    #dbg_value(ptr %5, !712, !DIExpression(), !714)
    #dbg_value(ptr %49, !716, !DIExpression(), !723)
    #dbg_value(ptr addrspace(271) poison, !722, !DIExpression(), !723)
    #dbg_value(i32 0, !721, !DIExpression(), !723)
  %50 = getelementptr inbounds nuw i8, ptr %49, i64 4
  %51 = load i32, ptr %50, align 4
  %52 = icmp eq i32 %51, 0, !dbg !725
  br i1 %52, label %67, label %53, !dbg !727

53:                                               ; preds = %46
  %54 = load ptr addrspace(271), ptr %49, align 4, !dbg !728
    #dbg_value(ptr addrspace(271) %54, !722, !DIExpression(), !723)
  br label %55, !dbg !729

55:                                               ; preds = %63, %53
  %56 = phi ptr addrspace(271) [ %65, %63 ], [ %54, %53 ]
  %57 = phi i32 [ %64, %63 ], [ 0, %53 ]
    #dbg_value(ptr addrspace(271) %56, !722, !DIExpression(), !723)
    #dbg_value(i32 %57, !721, !DIExpression(), !723)
  %58 = load i16, ptr addrspace(271) %56, align 4, !dbg !730
  %59 = icmp eq i16 %58, 0, !dbg !733
  br i1 %59, label %60, label %63, !dbg !734

60:                                               ; preds = %55
  %61 = addrspacecast ptr addrspace(271) %56 to ptr, !dbg !735
  %62 = call ptr @memset(ptr noundef %61, i32 noundef 0, i32 noundef 64) #13, !dbg !737
  br label %67, !dbg !738

63:                                               ; preds = %55
  %64 = add nuw i32 %57, 1, !dbg !739
    #dbg_value(i32 %64, !721, !DIExpression(), !723)
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 64, !dbg !740
    #dbg_value(ptr addrspace(271) %65, !722, !DIExpression(), !723)
  %66 = icmp eq i32 %64, %51, !dbg !741
  br i1 %66, label %67, label %55, !dbg !742, !llvm.loop !743

67:                                               ; preds = %63, %60, %46
  %68 = phi ptr [ %61, %60 ], [ null, %46 ], [ null, %63 ], !dbg !723
  %69 = addrspacecast ptr %68 to ptr addrspace(271), !dbg !745
    #dbg_value(ptr addrspace(271) %69, !713, !DIExpression(), !714)
  %70 = icmp eq ptr addrspace(271) %69, null, !dbg !746
  br i1 %70, label %75, label %71, !dbg !748

71:                                               ; preds = %67
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 2, !dbg !749
  store i16 %38, ptr addrspace(271) %72, align 2, !dbg !750
  store i16 1, ptr addrspace(271) %69, align 4, !dbg !751
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 4, !dbg !752
  %p32fix.1 = addrspacecast ptr addrspace(271) %73 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %p32fix.1, ptr noundef nonnull readonly align 4 dereferenceable(36) %4, i64 36, i1 false), !dbg !754
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 40, !dbg !756
  %p32fix.2 = addrspacecast ptr addrspace(271) %74 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %p32fix.2, ptr noundef nonnull readonly align 4 dereferenceable(24) %5, i64 24, i1 false), !dbg !758
  br label %75, !dbg !760

75:                                               ; preds = %67, %71
  %76 = phi ptr [ %68, %71 ], [ null, %67 ], !dbg !714
  %77 = addrspacecast ptr %76 to ptr addrspace(271), !dbg !761
  store ptr addrspace(271) %77, ptr %37, align 4, !dbg !762
  br label %100, !dbg !763

78:                                               ; preds = %3
  call void @Flash_ReadMtx(ptr noundef nonnull %1, ptr noundef nonnull %4, ptr noundef nonnull %2) #13, !dbg !764
  call void @Flash_ReadCxform(ptr noundef nonnull %1, ptr noundef nonnull %5, ptr noundef nonnull %2) #14, !dbg !765
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !766
  %80 = load ptr addrspace(271), ptr %79, align 4, !dbg !766
  %81 = load i16, ptr %6, align 2, !dbg !767
  %82 = zext i16 %81 to i32, !dbg !767
  %83 = getelementptr %struct.FlashSlot, ptr addrspace(271) %80, i32 %82, !dbg !768
  %84 = getelementptr i8, ptr addrspace(271) %83, i32 -8, !dbg !768
  %85 = addrspacecast ptr addrspace(271) %84 to ptr, !dbg !769
  %86 = load i16, ptr %7, align 2, !dbg !770
  %87 = load ptr addrspace(271), ptr %0, align 4, !dbg !771
  %88 = addrspacecast ptr addrspace(271) %87 to ptr, !dbg !772
    #dbg_value(ptr %85, !773, !DIExpression(), !784)
    #dbg_value(i16 %86, !779, !DIExpression(), !784)
    #dbg_value(ptr null, !780, !DIExpression(), !784)
    #dbg_value(ptr %4, !781, !DIExpression(), !784)
    #dbg_value(ptr %5, !782, !DIExpression(), !784)
    #dbg_value(ptr %88, !783, !DIExpression(), !784)
  %89 = getelementptr inbounds nuw i8, ptr %85, i64 4, !dbg !786
  %90 = load ptr addrspace(271), ptr %89, align 4, !dbg !786
  %91 = icmp eq ptr addrspace(271) %90, null, !dbg !788
  br i1 %91, label %94, label %92, !dbg !789

92:                                               ; preds = %78
  %93 = addrspacecast ptr addrspace(271) %90 to ptr, !dbg !790
  call void @FlashClip_Reset(ptr noundef %93, i32 poison) #14, !dbg !792
  store ptr addrspace(271) null, ptr %89, align 4, !dbg !793
  br label %94, !dbg !794

94:                                               ; preds = %78, %92
  %95 = getelementptr inbounds nuw i8, ptr %88, i64 36, !dbg !795
  %96 = load ptr addrspace(271), ptr %95, align 4, !dbg !795
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !796
  %98 = call ptr @FlashClip_Start(ptr noundef %97, i16 noundef %86, ptr noundef null, ptr noundef nonnull readonly %4, ptr noundef nonnull readonly %5) #14, !dbg !797
  %99 = addrspacecast ptr %98 to ptr addrspace(271), !dbg !798
  store ptr addrspace(271) %99, ptr %89, align 4, !dbg !799
  br label %100, !dbg !800

100:                                              ; preds = %3, %94, %75
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !801
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !801
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !801
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !801
  ret void, !dbg !802
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_TagPlace2(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !803 {
  %4 = alloca %struct.FlashMtx, align 4, !DIAssignID !819
    #dbg_assign(i1 poison, !808, !DIExpression(), !819, ptr %4, !DIExpression(), !820)
  %5 = alloca %struct.FlashCxform, align 4, !DIAssignID !821
    #dbg_assign(i1 poison, !809, !DIExpression(), !821, ptr %5, !DIExpression(), !820)
  %6 = alloca [64 x i8], align 16, !DIAssignID !822
    #dbg_assign(i1 poison, !810, !DIExpression(), !822, ptr %6, !DIExpression(), !820)
  %7 = alloca i16, align 2, !DIAssignID !823
    #dbg_assign(i1 poison, !811, !DIExpression(), !823, ptr %7, !DIExpression(), !820)
  %8 = alloca i16, align 2, !DIAssignID !824
    #dbg_assign(i1 poison, !812, !DIExpression(), !824, ptr %8, !DIExpression(), !820)
    #dbg_value(ptr %0, !805, !DIExpression(), !820)
    #dbg_value(ptr %1, !806, !DIExpression(), !820)
    #dbg_value(ptr %2, !807, !DIExpression(), !820)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !825
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !826
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !827
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !828
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !829
  call void @Flash_MtxIdentity(ptr noundef nonnull %4) #13, !dbg !830
    #dbg_value(ptr %5, !328, !DIExpression(), !831)
    #dbg_value(i32 0, !329, !DIExpression(), !831)
  %9 = getelementptr inbounds nuw i8, ptr %5, i64 16
    #dbg_value(i64 0, !329, !DIExpression(), !831)
  store float 1.000000e+00, ptr %5, align 4, !dbg !833, !DIAssignID !834
    #dbg_assign(float 1.000000e+00, !809, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !834, ptr %5, !DIExpression(), !820)
  store i16 0, ptr %9, align 4, !dbg !835, !DIAssignID !836
    #dbg_assign(i16 0, !809, !DIExpression(DW_OP_LLVM_fragment, 128, 16), !836, ptr %9, !DIExpression(), !820)
    #dbg_value(i64 1, !329, !DIExpression(), !831)
  %10 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !837
  store float 1.000000e+00, ptr %10, align 4, !dbg !838, !DIAssignID !839
    #dbg_assign(float 1.000000e+00, !809, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !839, ptr %10, !DIExpression(), !820)
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 18, !dbg !840
  store i16 0, ptr %11, align 2, !dbg !841, !DIAssignID !842
    #dbg_assign(i16 0, !809, !DIExpression(DW_OP_LLVM_fragment, 144, 16), !842, ptr %11, !DIExpression(), !820)
    #dbg_value(i64 2, !329, !DIExpression(), !831)
  %12 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !837
  store float 1.000000e+00, ptr %12, align 4, !dbg !843, !DIAssignID !844
    #dbg_assign(float 1.000000e+00, !809, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !844, ptr %12, !DIExpression(), !820)
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 20, !dbg !840
  store i16 0, ptr %13, align 4, !dbg !845, !DIAssignID !846
    #dbg_assign(i16 0, !809, !DIExpression(DW_OP_LLVM_fragment, 160, 16), !846, ptr %13, !DIExpression(), !820)
    #dbg_value(i64 3, !329, !DIExpression(), !831)
  %14 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !837
  store float 1.000000e+00, ptr %14, align 4, !dbg !847, !DIAssignID !848
    #dbg_assign(float 1.000000e+00, !809, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !848, ptr %14, !DIExpression(), !820)
  %15 = getelementptr inbounds nuw i8, ptr %5, i64 22, !dbg !840
  store i16 0, ptr %15, align 2, !dbg !849, !DIAssignID !850
    #dbg_assign(i16 0, !809, !DIExpression(DW_OP_LLVM_fragment, 176, 16), !850, ptr %15, !DIExpression(), !820)
    #dbg_value(i64 4, !329, !DIExpression(), !831)
  %16 = load i32, ptr %2, align 4, !dbg !851
  %17 = sext i32 %16 to i64, !dbg !852
  %18 = getelementptr inbounds i8, ptr %1, i64 %17, !dbg !852
  %19 = load i8, ptr %18, align 1, !dbg !853
    #dbg_value(i8 %19, !813, !DIExpression(), !820)
  %20 = add nsw i32 %16, 1, !dbg !854
  store i32 %20, ptr %2, align 4, !dbg !855
  %21 = sext i32 %20 to i64, !dbg !856
  %22 = getelementptr inbounds i8, ptr %1, i64 %21, !dbg !856
  %23 = call ptr @memcpy(ptr noundef nonnull %7, ptr noundef %22, i32 noundef 2) #13, !dbg !857
  %24 = load i32, ptr %2, align 4, !dbg !858
  %25 = add nsw i32 %24, 2, !dbg !859
  store i32 %25, ptr %2, align 4, !dbg !860
  %26 = zext i8 %19 to i32, !dbg !861
  %27 = and i32 %26, 2, !dbg !863
  %28 = icmp eq i32 %27, 0, !dbg !864
  br i1 %28, label %122, label %29, !dbg !865

29:                                               ; preds = %3
  %30 = sext i32 %25 to i64, !dbg !866
  %31 = getelementptr inbounds i8, ptr %1, i64 %30, !dbg !866
  %32 = load i8, ptr %31, align 1, !dbg !868
    #dbg_value(i8 %32, !814, !DIExpression(), !820)
  %33 = add nsw i32 %24, 3, !dbg !869
  store i32 %33, ptr %2, align 4, !dbg !870
  %34 = sext i32 %33 to i64, !dbg !871
  %35 = getelementptr inbounds i8, ptr %1, i64 %34, !dbg !871
  %36 = call ptr @memcpy(ptr noundef nonnull %8, ptr noundef %35, i32 noundef 2) #13, !dbg !872
  %37 = load i32, ptr %2, align 4, !dbg !873
  %38 = add nsw i32 %37, 2, !dbg !874
  store i32 %38, ptr %2, align 4, !dbg !875
  %39 = and i32 %26, 4, !dbg !876
  %40 = icmp eq i32 %39, 0, !dbg !878
  br i1 %40, label %42, label %41, !dbg !879

41:                                               ; preds = %29
  call void @Flash_ReadMtx(ptr noundef nonnull %1, ptr noundef nonnull %4, ptr noundef nonnull %2) #13, !dbg !880
  br label %42, !dbg !882

42:                                               ; preds = %41, %29
  %43 = and i32 %26, 8, !dbg !883
  %44 = icmp eq i32 %43, 0, !dbg !885
  br i1 %44, label %46, label %45, !dbg !886

45:                                               ; preds = %42
  call void @Flash_ReadCxform(ptr noundef nonnull %1, ptr noundef nonnull %5, ptr noundef nonnull %2) #14, !dbg !887
  br label %46, !dbg !889

46:                                               ; preds = %45, %42
  %47 = and i32 %26, 32, !dbg !890
  %48 = icmp eq i32 %47, 0, !dbg !892
  br i1 %48, label %51, label %49, !dbg !893

49:                                               ; preds = %46
  %50 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 64) #13, !dbg !894
  call void @Flash_ReadString(ptr noundef nonnull %6, ptr noundef nonnull %1, ptr noundef nonnull %2) #13, !dbg !896
  br label %51, !dbg !897

51:                                               ; preds = %49, %46
  switch i8 %32, label %168 [
    i8 4, label %52
    i8 6, label %100
  ], !dbg !898

52:                                               ; preds = %51
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !899
  %54 = load ptr addrspace(271), ptr %53, align 4, !dbg !899
  %55 = load i16, ptr %7, align 2, !dbg !901
  %56 = zext i16 %55 to i32, !dbg !901
  %57 = getelementptr %struct.FlashSlot, ptr addrspace(271) %54, i32 %56, !dbg !902
  %58 = getelementptr i8, ptr addrspace(271) %57, i32 -8, !dbg !902
  %59 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !903
  %60 = load i16, ptr %8, align 2, !dbg !904
  %61 = load ptr addrspace(271), ptr %0, align 4, !dbg !905
  %62 = addrspacecast ptr addrspace(271) %61 to ptr, !dbg !906
    #dbg_value(ptr %59, !679, !DIExpression(), !907)
    #dbg_value(i16 %60, !685, !DIExpression(), !907)
    #dbg_value(ptr %4, !686, !DIExpression(), !907)
    #dbg_value(ptr %5, !687, !DIExpression(), !907)
    #dbg_value(ptr %62, !688, !DIExpression(), !907)
  %63 = load ptr addrspace(271), ptr %59, align 4, !dbg !909
  %64 = icmp eq ptr addrspace(271) %63, null, !dbg !910
  br i1 %64, label %68, label %65, !dbg !911

65:                                               ; preds = %52
  %66 = addrspacecast ptr addrspace(271) %63 to ptr, !dbg !912
    #dbg_value(ptr %66, !577, !DIExpression(), !913)
  %67 = call ptr @memset(ptr noundef %66, i32 noundef 0, i32 noundef 64) #13, !dbg !915
  store ptr addrspace(271) null, ptr %59, align 4, !dbg !916
  br label %68, !dbg !917

68:                                               ; preds = %65, %52
  %69 = getelementptr inbounds nuw i8, ptr %62, i64 40, !dbg !918
  %70 = load ptr addrspace(271), ptr %69, align 4, !dbg !918
  %71 = addrspacecast ptr addrspace(271) %70 to ptr, !dbg !919
    #dbg_value(ptr %71, !704, !DIExpression(), !920)
    #dbg_value(i16 %60, !710, !DIExpression(), !920)
    #dbg_value(ptr %4, !711, !DIExpression(), !920)
    #dbg_value(ptr %5, !712, !DIExpression(), !920)
    #dbg_value(ptr %71, !716, !DIExpression(), !922)
    #dbg_value(ptr addrspace(271) poison, !722, !DIExpression(), !922)
    #dbg_value(i32 0, !721, !DIExpression(), !922)
  %72 = getelementptr inbounds nuw i8, ptr %71, i64 4
  %73 = load i32, ptr %72, align 4
  %74 = icmp eq i32 %73, 0, !dbg !924
  br i1 %74, label %89, label %75, !dbg !925

75:                                               ; preds = %68
  %76 = load ptr addrspace(271), ptr %71, align 4, !dbg !926
    #dbg_value(ptr addrspace(271) %76, !722, !DIExpression(), !922)
  br label %77, !dbg !927

77:                                               ; preds = %85, %75
  %78 = phi ptr addrspace(271) [ %87, %85 ], [ %76, %75 ]
  %79 = phi i32 [ %86, %85 ], [ 0, %75 ]
    #dbg_value(ptr addrspace(271) %78, !722, !DIExpression(), !922)
    #dbg_value(i32 %79, !721, !DIExpression(), !922)
  %80 = load i16, ptr addrspace(271) %78, align 4, !dbg !928
  %81 = icmp eq i16 %80, 0, !dbg !929
  br i1 %81, label %82, label %85, !dbg !930

82:                                               ; preds = %77
  %83 = addrspacecast ptr addrspace(271) %78 to ptr, !dbg !931
  %84 = call ptr @memset(ptr noundef %83, i32 noundef 0, i32 noundef 64) #13, !dbg !932
  br label %89, !dbg !933

85:                                               ; preds = %77
  %86 = add nuw i32 %79, 1, !dbg !934
    #dbg_value(i32 %86, !721, !DIExpression(), !922)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 64, !dbg !935
    #dbg_value(ptr addrspace(271) %87, !722, !DIExpression(), !922)
  %88 = icmp eq i32 %86, %73, !dbg !936
  br i1 %88, label %89, label %77, !dbg !937, !llvm.loop !938

89:                                               ; preds = %85, %82, %68
  %90 = phi ptr [ %83, %82 ], [ null, %68 ], [ null, %85 ], !dbg !922
  %91 = addrspacecast ptr %90 to ptr addrspace(271), !dbg !940
    #dbg_value(ptr addrspace(271) %91, !713, !DIExpression(), !920)
  %92 = icmp eq ptr addrspace(271) %91, null, !dbg !941
  br i1 %92, label %97, label %93, !dbg !942

93:                                               ; preds = %89
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 2, !dbg !943
  store i16 %60, ptr addrspace(271) %94, align 2, !dbg !944
  store i16 1, ptr addrspace(271) %91, align 4, !dbg !945
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 4, !dbg !946
  %p32fix.3 = addrspacecast ptr addrspace(271) %95 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %p32fix.3, ptr noundef nonnull readonly align 4 dereferenceable(36) %4, i64 36, i1 false), !dbg !947
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %91, i32 40, !dbg !948
  %p32fix.4 = addrspacecast ptr addrspace(271) %96 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %p32fix.4, ptr noundef nonnull readonly align 4 dereferenceable(24) %5, i64 24, i1 false), !dbg !949
  br label %97, !dbg !950

97:                                               ; preds = %89, %93
  %98 = phi ptr [ %90, %93 ], [ null, %89 ], !dbg !920
  %99 = addrspacecast ptr %98 to ptr addrspace(271), !dbg !951
  store ptr addrspace(271) %99, ptr %59, align 4, !dbg !952
  br label %168, !dbg !953

100:                                              ; preds = %51
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !954
  %102 = load ptr addrspace(271), ptr %101, align 4, !dbg !954
  %103 = load i16, ptr %7, align 2, !dbg !955
  %104 = zext i16 %103 to i32, !dbg !955
  %105 = getelementptr %struct.FlashSlot, ptr addrspace(271) %102, i32 %104, !dbg !956
  %106 = getelementptr i8, ptr addrspace(271) %105, i32 -8, !dbg !956
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !957
  %108 = load i16, ptr %8, align 2, !dbg !958
  %109 = load ptr addrspace(271), ptr %0, align 4, !dbg !959
  %110 = addrspacecast ptr addrspace(271) %109 to ptr, !dbg !960
    #dbg_value(ptr %107, !773, !DIExpression(), !961)
    #dbg_value(i16 %108, !779, !DIExpression(), !961)
    #dbg_value(ptr %6, !780, !DIExpression(), !961)
    #dbg_value(ptr %4, !781, !DIExpression(), !961)
    #dbg_value(ptr %5, !782, !DIExpression(), !961)
    #dbg_value(ptr %110, !783, !DIExpression(), !961)
  %111 = getelementptr inbounds nuw i8, ptr %107, i64 4, !dbg !963
  %112 = load ptr addrspace(271), ptr %111, align 4, !dbg !963
  %113 = icmp eq ptr addrspace(271) %112, null, !dbg !964
  br i1 %113, label %116, label %114, !dbg !965

114:                                              ; preds = %100
  %115 = addrspacecast ptr addrspace(271) %112 to ptr, !dbg !966
  call void @FlashClip_Reset(ptr noundef %115, i32 poison) #14, !dbg !967
  store ptr addrspace(271) null, ptr %111, align 4, !dbg !968
  br label %116, !dbg !969

116:                                              ; preds = %100, %114
  %117 = getelementptr inbounds nuw i8, ptr %110, i64 36, !dbg !970
  %118 = load ptr addrspace(271), ptr %117, align 4, !dbg !970
  %119 = addrspacecast ptr addrspace(271) %118 to ptr, !dbg !971
  %120 = call ptr @FlashClip_Start(ptr noundef %119, i16 noundef %108, ptr noundef nonnull %6, ptr noundef nonnull readonly %4, ptr noundef nonnull readonly %5) #14, !dbg !972
  %121 = addrspacecast ptr %120 to ptr addrspace(271), !dbg !973
  store ptr addrspace(271) %121, ptr %111, align 4, !dbg !974
  br label %168, !dbg !975

122:                                              ; preds = %3
    #dbg_value(ptr addrspace(271) null, !815, !DIExpression(), !820)
    #dbg_value(ptr addrspace(271) null, !817, !DIExpression(), !820)
  %123 = and i32 %26, 4, !dbg !976
  %124 = icmp eq i32 %123, 0, !dbg !979
  br i1 %124, label %127, label %125, !dbg !980

125:                                              ; preds = %122
  call void @Flash_ReadMtx(ptr noundef nonnull %1, ptr noundef nonnull %4, ptr noundef nonnull %2) #13, !dbg !981
  %126 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !983
    #dbg_value(ptr addrspace(271) %126, !815, !DIExpression(), !820)
  br label %127, !dbg !984

127:                                              ; preds = %125, %122
  %128 = phi ptr addrspace(271) [ %126, %125 ], [ null, %122 ], !dbg !985
    #dbg_value(ptr addrspace(271) %128, !815, !DIExpression(), !820)
  %129 = and i32 %26, 8, !dbg !986
  %130 = icmp eq i32 %129, 0, !dbg !988
  br i1 %130, label %133, label %131, !dbg !989

131:                                              ; preds = %127
  call void @Flash_ReadCxform(ptr noundef nonnull %1, ptr noundef nonnull %5, ptr noundef nonnull %2) #14, !dbg !990
  %132 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !992
    #dbg_value(ptr addrspace(271) %132, !817, !DIExpression(), !820)
  br label %133, !dbg !993

133:                                              ; preds = %131, %127
  %134 = phi ptr addrspace(271) [ %132, %131 ], [ null, %127 ], !dbg !985
    #dbg_value(ptr addrspace(271) %134, !817, !DIExpression(), !820)
  %135 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !994
  %136 = load ptr addrspace(271), ptr %135, align 4, !dbg !994
  %137 = load i16, ptr %7, align 2, !dbg !995
  %138 = zext i16 %137 to i32, !dbg !995
  %139 = getelementptr %struct.FlashSlot, ptr addrspace(271) %136, i32 %138, !dbg !996
  %140 = getelementptr i8, ptr addrspace(271) %139, i32 -8, !dbg !996
  %141 = addrspacecast ptr addrspace(271) %140 to ptr, !dbg !997
  %142 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !998
  %143 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !999
    #dbg_value(ptr %141, !1000, !DIExpression(), !1007)
    #dbg_value(ptr %142, !1005, !DIExpression(), !1007)
    #dbg_value(ptr %143, !1006, !DIExpression(), !1007)
  %144 = load ptr addrspace(271), ptr %141, align 4, !dbg !1009
  %145 = icmp eq ptr addrspace(271) %144, null, !dbg !1011
  br i1 %145, label %155, label %146, !dbg !1012

146:                                              ; preds = %133
  %147 = addrspacecast ptr addrspace(271) %144 to ptr, !dbg !1013
    #dbg_value(ptr %147, !1015, !DIExpression(), !1022)
    #dbg_value(ptr %142, !1020, !DIExpression(), !1022)
    #dbg_value(ptr %143, !1021, !DIExpression(), !1022)
  %148 = icmp eq ptr %142, null, !dbg !1024
  br i1 %148, label %151, label %149, !dbg !1026

149:                                              ; preds = %146
  %150 = getelementptr inbounds nuw i8, ptr %147, i64 4, !dbg !1027
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %150, ptr noundef nonnull readonly align 4 dereferenceable(36) %142, i64 36, i1 false), !dbg !1029
  br label %151, !dbg !1030

151:                                              ; preds = %149, %146
  %152 = icmp eq ptr %143, null, !dbg !1031
  br i1 %152, label %155, label %153, !dbg !1033

153:                                              ; preds = %151
  %154 = getelementptr inbounds nuw i8, ptr %147, i64 40, !dbg !1034
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %154, ptr noundef nonnull readonly align 4 dereferenceable(24) %143, i64 24, i1 false), !dbg !1036
  br label %155, !dbg !1037

155:                                              ; preds = %153, %151, %133
  %156 = getelementptr inbounds nuw i8, ptr %141, i64 4, !dbg !1038
  %157 = load ptr addrspace(271), ptr %156, align 4, !dbg !1038
  %158 = icmp eq ptr addrspace(271) %157, null, !dbg !1040
  br i1 %158, label %168, label %159, !dbg !1041

159:                                              ; preds = %155
  %160 = addrspacecast ptr addrspace(271) %157 to ptr, !dbg !1042
    #dbg_value(ptr %160, !1044, !DIExpression(), !1052)
    #dbg_value(ptr %142, !1050, !DIExpression(), !1052)
    #dbg_value(ptr %143, !1051, !DIExpression(), !1052)
  %161 = icmp eq ptr %142, null, !dbg !1054
  br i1 %161, label %164, label %162, !dbg !1056

162:                                              ; preds = %159
  %163 = getelementptr inbounds nuw i8, ptr %160, i64 120, !dbg !1057
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %163, ptr noundef nonnull readonly align 4 dereferenceable(36) %142, i64 36, i1 false), !dbg !1059
  br label %164, !dbg !1060

164:                                              ; preds = %162, %159
  %165 = icmp eq ptr %143, null, !dbg !1061
  br i1 %165, label %168, label %166, !dbg !1063

166:                                              ; preds = %164
  %167 = getelementptr inbounds nuw i8, ptr %160, i64 156, !dbg !1064
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %167, ptr noundef nonnull readonly align 4 dereferenceable(24) %143, i64 24, i1 false), !dbg !1066
  br label %168, !dbg !1067

168:                                              ; preds = %166, %164, %155, %97, %116, %51
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !1068
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !1068
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1068
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1068
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1068
  ret void, !dbg !1069
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_TagRemove(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef captures(none) %2) local_unnamed_addr #2 !dbg !1070 {
  %4 = alloca i16, align 2, !DIAssignID !1079
    #dbg_assign(i1 poison, !1075, !DIExpression(), !1079, ptr %4, !DIExpression(), !1080)
  %5 = alloca i16, align 2, !DIAssignID !1081
    #dbg_assign(i1 poison, !1076, !DIExpression(), !1081, ptr %5, !DIExpression(), !1080)
    #dbg_value(ptr %0, !1072, !DIExpression(), !1080)
    #dbg_value(ptr %1, !1073, !DIExpression(), !1080)
    #dbg_value(ptr %2, !1074, !DIExpression(), !1080)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1082
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1083
  %6 = load i32, ptr %2, align 4, !dbg !1084
  %7 = sext i32 %6 to i64, !dbg !1085
  %8 = getelementptr inbounds i8, ptr %1, i64 %7, !dbg !1085
  %9 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef %8, i32 noundef 2) #13, !dbg !1086
  %10 = load i32, ptr %2, align 4, !dbg !1087
  %11 = add nsw i32 %10, 2, !dbg !1088
  store i32 %11, ptr %2, align 4, !dbg !1089
  %12 = sext i32 %11 to i64, !dbg !1090
  %13 = getelementptr inbounds i8, ptr %1, i64 %12, !dbg !1090
  %14 = load i8, ptr %13, align 1, !dbg !1091
    #dbg_value(i8 %14, !1077, !DIExpression(), !1080)
  %15 = add nsw i32 %10, 3, !dbg !1092
  store i32 %15, ptr %2, align 4, !dbg !1093
  %16 = sext i32 %15 to i64, !dbg !1094
  %17 = getelementptr inbounds i8, ptr %1, i64 %16, !dbg !1094
  %18 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef %17, i32 noundef 2) #13, !dbg !1095
  %19 = load i32, ptr %2, align 4, !dbg !1096
  %20 = add nsw i32 %19, 2, !dbg !1097
  store i32 %20, ptr %2, align 4, !dbg !1098
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1099
  %22 = load ptr addrspace(271), ptr %21, align 4, !dbg !1099
  %23 = load i16, ptr %4, align 2, !dbg !1100
  %24 = zext i16 %23 to i32, !dbg !1100
  %25 = getelementptr %struct.FlashSlot, ptr addrspace(271) %22, i32 %24, !dbg !1101
  %26 = getelementptr i8, ptr addrspace(271) %25, i32 -8, !dbg !1101
    #dbg_value(ptr addrspace(271) %26, !1078, !DIExpression(), !1080)
  switch i8 %14, label %39 [
    i8 4, label %27
    i8 6, label %33
  ], !dbg !1102

27:                                               ; preds = %3
  %28 = load ptr addrspace(271), ptr addrspace(271) %26, align 4, !dbg !1103
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !1106
  br i1 %29, label %39, label %30, !dbg !1107

30:                                               ; preds = %27
  %31 = addrspacecast ptr addrspace(271) %28 to ptr, !dbg !1108
    #dbg_value(ptr %31, !577, !DIExpression(), !1110)
  %32 = call ptr @memset(ptr noundef %31, i32 noundef 0, i32 noundef 64) #13, !dbg !1112
  store ptr addrspace(271) null, ptr addrspace(271) %26, align 4, !dbg !1113
  br label %39, !dbg !1114

33:                                               ; preds = %3
  %34 = getelementptr i8, ptr addrspace(271) %25, i32 -4, !dbg !1115
  %35 = load ptr addrspace(271), ptr addrspace(271) %34, align 4, !dbg !1115
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !1117
  br i1 %36, label %39, label %37, !dbg !1118

37:                                               ; preds = %33
  %38 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !1119
  call void @FlashClip_Reset(ptr noundef %38, i32 poison) #14, !dbg !1121
  store ptr addrspace(271) null, ptr addrspace(271) %34, align 4, !dbg !1122
  br label %39, !dbg !1123

39:                                               ; preds = %33, %37, %27, %30, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1124
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1124
  ret void, !dbg !1125
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_TagRemove2(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef captures(none) %2) local_unnamed_addr #2 !dbg !543 {
  %4 = alloca i16, align 2, !DIAssignID !1126
    #dbg_assign(i1 poison, !542, !DIExpression(), !1126, ptr %4, !DIExpression(), !1127)
    #dbg_value(ptr %0, !547, !DIExpression(), !1127)
    #dbg_value(ptr %1, !548, !DIExpression(), !1127)
    #dbg_value(ptr %2, !549, !DIExpression(), !1127)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1128
  %5 = load i32, ptr %2, align 4, !dbg !1129
  %6 = sext i32 %5 to i64, !dbg !1130
  %7 = getelementptr inbounds i8, ptr %1, i64 %6, !dbg !1130
  %8 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef %7, i32 noundef 2) #13, !dbg !1131
  %9 = load i32, ptr %2, align 4, !dbg !1132
  %10 = add nsw i32 %9, 2, !dbg !1133
  store i32 %10, ptr %2, align 4, !dbg !1134
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1135
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !1135
  %13 = load i16, ptr %4, align 2, !dbg !1136
  %14 = zext i16 %13 to i32, !dbg !1136
  %15 = getelementptr %struct.FlashSlot, ptr addrspace(271) %12, i32 %14, !dbg !1137
  %16 = getelementptr i8, ptr addrspace(271) %15, i32 -8, !dbg !1137
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1138
    #dbg_value(ptr %17, !563, !DIExpression(), !1139)
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !1141
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !1142
  br i1 %19, label %23, label %20, !dbg !1143

20:                                               ; preds = %3
  %21 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !1144
    #dbg_value(ptr %21, !577, !DIExpression(), !1145)
  %22 = call ptr @memset(ptr noundef %21, i32 noundef 0, i32 noundef 64) #13, !dbg !1147
  store ptr addrspace(271) null, ptr %17, align 4, !dbg !1148
  br label %23, !dbg !1149

23:                                               ; preds = %20, %3
  %24 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !1150
  %25 = load ptr addrspace(271), ptr %24, align 4, !dbg !1150
  %26 = icmp eq ptr addrspace(271) %25, null, !dbg !1151
  br i1 %26, label %31, label %27, !dbg !1152

27:                                               ; preds = %23
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 68, !dbg !1153
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1154
  %30 = and i32 %29, -2, !dbg !1155
  store i32 %30, ptr addrspace(271) %28, align 4, !dbg !1156
  store ptr addrspace(271) null, ptr %24, align 4, !dbg !1157
  br label %31, !dbg !1158

31:                                               ; preds = %23, %27
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1159
  ret void, !dbg !1160
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_TagActions(ptr noundef captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !1161 {
  %4 = alloca i16, align 2, !DIAssignID !1184
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1184, ptr %4, !DIExpression(), !1185)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1186
    #dbg_assign(i1 poison, !1172, !DIExpression(), !1186, ptr %5, !DIExpression(), !1187)
  %6 = alloca [64 x i8], align 16, !DIAssignID !1188
    #dbg_assign(i1 poison, !1174, !DIExpression(), !1188, ptr %6, !DIExpression(), !1187)
  %7 = alloca [64 x i8], align 16, !DIAssignID !1189
    #dbg_assign(i1 poison, !1175, !DIExpression(), !1189, ptr %7, !DIExpression(), !1190)
  %8 = alloca [256 x i8], align 16, !DIAssignID !1191
    #dbg_assign(i1 poison, !1178, !DIExpression(), !1191, ptr %8, !DIExpression(), !1192)
    #dbg_value(ptr %0, !1163, !DIExpression(), !1193)
    #dbg_value(ptr %1, !1164, !DIExpression(), !1193)
    #dbg_value(ptr %2, !1165, !DIExpression(), !1193)
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 21, !dbg !1194
  %10 = load i8, ptr %9, align 1, !dbg !1194
  %11 = and i8 %10, 8, !dbg !1196
  %12 = icmp eq i8 %11, 0, !dbg !1197
  br i1 %12, label %14, label %13, !dbg !1198

13:                                               ; preds = %3
  tail call void @FlashTl_SkipActions(ptr noundef nonnull %0, ptr noundef %1, ptr noundef %2) #14, !dbg !1199
  br label %167, !dbg !1201

14:                                               ; preds = %3
  %15 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !1202
    #dbg_value(ptr addrspace(271) %15, !1166, !DIExpression(), !1193)
  br label %16, !dbg !1203

16:                                               ; preds = %164, %14
  %17 = phi ptr addrspace(271) [ %15, %14 ], [ %165, %164 ], !dbg !1204
    #dbg_value(ptr addrspace(271) %17, !1166, !DIExpression(), !1193)
  %18 = load i32, ptr %2, align 4, !dbg !1205
  %19 = sext i32 %18 to i64, !dbg !1206
  %20 = getelementptr inbounds i8, ptr %1, i64 %19, !dbg !1206
  %21 = load i8, ptr %20, align 1, !dbg !1207
    #dbg_value(i8 %21, !1167, !DIExpression(), !1193)
  %22 = add nsw i32 %18, 1, !dbg !1208
  store i32 %22, ptr %2, align 4, !dbg !1209
  switch i8 %21, label %164 [
    i8 4, label %23
    i8 5, label %30
    i8 6, label %40
    i8 7, label %44
    i8 -127, label %48
    i8 -125, label %61
    i8 -118, label %114
    i8 -117, label %116
    i8 -116, label %151
  ], !dbg !1210

23:                                               ; preds = %16
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !1211
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1211
  %26 = add i32 %25, 1, !dbg !1212
  store i32 %26, ptr addrspace(271) %24, align 4, !dbg !1213
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 21, !dbg !1214
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !1215
  %29 = or i8 %28, 2, !dbg !1216
  store i8 %29, ptr addrspace(271) %27, align 1, !dbg !1217
  br label %164, !dbg !1218

30:                                               ; preds = %16
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !1219
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !1219
  %33 = icmp eq i32 %32, 0, !dbg !1221
  br i1 %33, label %36, label %34, !dbg !1222

34:                                               ; preds = %30
  %35 = add i32 %32, -1, !dbg !1223
  store i32 %35, ptr addrspace(271) %31, align 4, !dbg !1225
  br label %36, !dbg !1226

36:                                               ; preds = %34, %30
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 21, !dbg !1227
  %38 = load i8, ptr addrspace(271) %37, align 1, !dbg !1228
  %39 = or i8 %38, 2, !dbg !1229
  store i8 %39, ptr addrspace(271) %37, align 1, !dbg !1230
  br label %164, !dbg !1231

40:                                               ; preds = %16
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 21, !dbg !1232
  %42 = load i8, ptr addrspace(271) %41, align 1, !dbg !1233
  %43 = or i8 %42, 1, !dbg !1234
  store i8 %43, ptr addrspace(271) %41, align 1, !dbg !1235
  br label %164, !dbg !1236

44:                                               ; preds = %16
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 21, !dbg !1237
  %46 = load i8, ptr addrspace(271) %45, align 1, !dbg !1238
  %47 = and i8 %46, -2, !dbg !1239
  store i8 %47, ptr addrspace(271) %45, align 1, !dbg !1240
  br label %164, !dbg !1241

48:                                               ; preds = %16
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1242
  %49 = sext i32 %22 to i64, !dbg !1243
  %50 = getelementptr inbounds i8, ptr %1, i64 %49, !dbg !1243
  %51 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef %50, i32 noundef 2) #13, !dbg !1244
  %52 = load i32, ptr %2, align 4, !dbg !1245
  %53 = add nsw i32 %52, 2, !dbg !1246
  store i32 %53, ptr %2, align 4, !dbg !1247
  %54 = load i16, ptr %4, align 2, !dbg !1248
  %55 = zext i16 %54 to i32, !dbg !1248
  %56 = add nsw i32 %55, -1, !dbg !1249
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !1250
  store i32 %56, ptr addrspace(271) %57, align 4, !dbg !1251
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 21, !dbg !1252
  %59 = load i8, ptr addrspace(271) %58, align 1, !dbg !1253
  %60 = or i8 %59, 4, !dbg !1254
  store i8 %60, ptr addrspace(271) %58, align 1, !dbg !1255
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1256
  br label %164

61:                                               ; preds = %16
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1257
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !1258
  %62 = call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 64) #13, !dbg !1259
  %63 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 64) #13, !dbg !1260
  call void @Flash_ReadString(ptr noundef nonnull %5, ptr noundef nonnull %1, ptr noundef nonnull %2) #13, !dbg !1261
  call void @Flash_ReadString(ptr noundef nonnull %6, ptr noundef nonnull %1, ptr noundef nonnull %2) #13, !dbg !1262
  %64 = call i32 @strcmp(ptr noundef nonnull %5, ptr noundef nonnull @.str) #13, !dbg !1263
  %65 = icmp eq i32 %64, 0, !dbg !1265
  br i1 %65, label %66, label %82, !dbg !1266

66:                                               ; preds = %61
  %67 = call i32 @strcmp(ptr noundef nonnull %6, ptr noundef nonnull @.str.1) #13, !dbg !1267
  %68 = icmp eq i32 %67, 0, !dbg !1270
  br i1 %68, label %69, label %74, !dbg !1271

69:                                               ; preds = %66
  %70 = load ptr addrspace(271), ptr %0, align 4, !dbg !1272
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 8, !dbg !1274
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !1275
  %73 = or i32 %72, 2, !dbg !1276
  store i32 %73, ptr addrspace(271) %71, align 4, !dbg !1277
  br label %113, !dbg !1278

74:                                               ; preds = %66
  %75 = call i32 @strcmp(ptr noundef nonnull %6, ptr noundef nonnull @.str.2) #13, !dbg !1279
  %76 = icmp eq i32 %75, 0, !dbg !1281
  br i1 %76, label %77, label %113, !dbg !1282

77:                                               ; preds = %74
  %78 = load ptr addrspace(271), ptr %0, align 4, !dbg !1283
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 8, !dbg !1285
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !1286
  %81 = and i32 %80, -3, !dbg !1287
  store i32 %81, ptr addrspace(271) %79, align 4, !dbg !1288
  br label %113, !dbg !1289

82:                                               ; preds = %61
  %83 = call i32 @strcmp(ptr noundef nonnull %5, ptr noundef nonnull @.str.3) #13, !dbg !1290
  %84 = icmp eq i32 %83, 0, !dbg !1292
  br i1 %84, label %85, label %92, !dbg !1293

85:                                               ; preds = %82
  %86 = call i32 @atoi(ptr noundef nonnull %6) #13, !dbg !1294
  %87 = shl nuw i32 1, %86, !dbg !1296
  %88 = load ptr addrspace(271), ptr %0, align 4, !dbg !1297
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 12, !dbg !1298
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1299
  %91 = or i32 %90, %87, !dbg !1300
  store i32 %91, ptr addrspace(271) %89, align 4, !dbg !1301
  br label %113, !dbg !1302

92:                                               ; preds = %82
  %93 = call i32 @strcmp(ptr noundef nonnull %5, ptr noundef nonnull @.str.4) #13, !dbg !1303
  %94 = icmp eq i32 %93, 0, !dbg !1305
  br i1 %94, label %95, label %102, !dbg !1306

95:                                               ; preds = %92
  %96 = call i32 @atoi(ptr noundef nonnull %6) #13, !dbg !1307
  %97 = shl nuw i32 1, %96, !dbg !1309
  %98 = load ptr addrspace(271), ptr %0, align 4, !dbg !1310
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !1311
  %100 = load i32, ptr addrspace(271) %99, align 4, !dbg !1312
  %101 = or i32 %100, %97, !dbg !1313
  store i32 %101, ptr addrspace(271) %99, align 4, !dbg !1314
  br label %113, !dbg !1315

102:                                              ; preds = %92
  %103 = call i32 @strcmp(ptr noundef nonnull %5, ptr noundef nonnull @.str.5) #13, !dbg !1316
  %104 = icmp eq i32 %103, 0, !dbg !1318
  br i1 %104, label %105, label %113, !dbg !1319

105:                                              ; preds = %102
  %106 = call i32 @strcmp(ptr noundef nonnull %6, ptr noundef nonnull @.str.6) #13, !dbg !1320
  %107 = icmp eq i32 %106, 0, !dbg !1323
  br i1 %107, label %108, label %113, !dbg !1324

108:                                              ; preds = %105
  %109 = load ptr addrspace(271), ptr %0, align 4, !dbg !1325
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 8, !dbg !1327
  %111 = load i32, ptr addrspace(271) %110, align 4, !dbg !1328
  %112 = or i32 %111, 8, !dbg !1329
  store i32 %112, ptr addrspace(271) %110, align 4, !dbg !1330
  br label %113, !dbg !1331

113:                                              ; preds = %85, %102, %108, %105, %95, %69, %77, %74
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1332
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1332
  br label %164

114:                                              ; preds = %16
  %115 = add nsw i32 %18, 4, !dbg !1333
  store i32 %115, ptr %2, align 4, !dbg !1334
  br label %164, !dbg !1335

116:                                              ; preds = %16
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !1336
  %117 = call ptr @memset(ptr noundef nonnull %7, i32 noundef 0, i32 noundef 64) #13, !dbg !1337
  call void @Flash_ReadString(ptr noundef nonnull %7, ptr noundef nonnull %1, ptr noundef nonnull %2) #13, !dbg !1338
  %118 = load i8, ptr %7, align 16, !dbg !1339
  %119 = icmp eq i8 %118, 0, !dbg !1341
  br i1 %119, label %149, label %120, !dbg !1342

120:                                              ; preds = %116
  %121 = load ptr addrspace(271), ptr %0, align 4, !dbg !1343
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %121, i32 36, !dbg !1345
  %123 = load ptr addrspace(271), ptr addrspace(271) %122, align 4, !dbg !1345
  %124 = addrspacecast ptr addrspace(271) %123 to ptr, !dbg !1346
    #dbg_value(ptr %124, !1347, !DIExpression(), !1356)
    #dbg_value(ptr %7, !1353, !DIExpression(), !1356)
    #dbg_value(ptr addrspace(271) poison, !1355, !DIExpression(), !1356)
    #dbg_value(i32 0, !1354, !DIExpression(), !1356)
  %125 = getelementptr inbounds nuw i8, ptr %124, i64 4
  %126 = load i32, ptr %125, align 4, !dbg !1358
  %127 = icmp eq i32 %126, 0, !dbg !1360
  br i1 %127, label %141, label %128, !dbg !1361

128:                                              ; preds = %120
  %129 = load ptr addrspace(271), ptr %124, align 4, !dbg !1362
    #dbg_value(ptr addrspace(271) %129, !1355, !DIExpression(), !1356)
  br label %130, !dbg !1363

130:                                              ; preds = %136, %128
  %131 = phi ptr addrspace(271) [ %138, %136 ], [ %129, %128 ]
  %132 = phi i32 [ %137, %136 ], [ 0, %128 ]
    #dbg_value(ptr addrspace(271) %131, !1355, !DIExpression(), !1356)
    #dbg_value(i32 %132, !1354, !DIExpression(), !1356)
  %133 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !1364
  %134 = call i32 @strcmp(ptr noundef %133, ptr noundef nonnull %7) #13, !dbg !1367
  %135 = icmp eq i32 %134, 0, !dbg !1368
  br i1 %135, label %141, label %136, !dbg !1369

136:                                              ; preds = %130
  %137 = add nuw i32 %132, 1, !dbg !1370
    #dbg_value(i32 %137, !1354, !DIExpression(), !1356)
  %138 = getelementptr inbounds nuw i8, ptr addrspace(271) %131, i32 228, !dbg !1371
    #dbg_value(ptr addrspace(271) %138, !1355, !DIExpression(), !1356)
  %139 = load i32, ptr %125, align 4, !dbg !1358
  %140 = icmp ult i32 %137, %139, !dbg !1372
  br i1 %140, label %130, label %141, !dbg !1373, !llvm.loop !1374

141:                                              ; preds = %130, %136, %120
  %142 = phi ptr [ null, %120 ], [ %133, %130 ], [ null, %136 ], !dbg !1356
  %143 = addrspacecast ptr %142 to ptr addrspace(271), !dbg !1376
    #dbg_value(ptr addrspace(271) %143, !1177, !DIExpression(), !1190)
  %144 = icmp eq ptr addrspace(271) %143, null, !dbg !1377
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 204, !dbg !1378
  %146 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !1378
  %147 = select i1 %144, ptr %0, ptr %146, !dbg !1378
  %148 = addrspacecast ptr %147 to ptr addrspace(271), !dbg !1379
    #dbg_value(ptr addrspace(271) %148, !1166, !DIExpression(), !1193)
  br label %149

149:                                              ; preds = %116, %141
  %150 = phi ptr addrspace(271) [ %148, %141 ], [ %15, %116 ], !dbg !1380
    #dbg_value(ptr addrspace(271) %150, !1166, !DIExpression(), !1193)
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !1381
  br label %164

151:                                              ; preds = %16
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !1382
  %152 = call ptr @memset(ptr noundef nonnull %8, i32 noundef 0, i32 noundef 255) #13, !dbg !1383
  call void @Flash_ReadString(ptr noundef nonnull %8, ptr noundef nonnull %1, ptr noundef nonnull %2) #13, !dbg !1384
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !1385
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !1385
  %155 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !1386
  %156 = call i32 @Flash_FindName(ptr noundef %155, ptr noundef nonnull %8) #13, !dbg !1387
    #dbg_value(i32 %156, !1183, !DIExpression(), !1192)
  %157 = icmp sgt i32 %156, -1, !dbg !1388
  br i1 %157, label %158, label %163, !dbg !1390

158:                                              ; preds = %151
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 12, !dbg !1391
  store i32 %156, ptr addrspace(271) %159, align 4, !dbg !1393
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 21, !dbg !1394
  %161 = load i8, ptr addrspace(271) %160, align 1, !dbg !1395
  %162 = or i8 %161, 4, !dbg !1396
  store i8 %162, ptr addrspace(271) %160, align 1, !dbg !1397
  br label %163, !dbg !1398

163:                                              ; preds = %158, %151
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !1399
  br label %164

164:                                              ; preds = %23, %36, %40, %44, %48, %113, %114, %149, %163, %16
  %165 = phi ptr addrspace(271) [ %17, %16 ], [ %17, %23 ], [ %17, %36 ], [ %17, %40 ], [ %17, %44 ], [ %17, %48 ], [ %17, %113 ], [ %17, %114 ], [ %150, %149 ], [ %17, %163 ], !dbg !1193
    #dbg_value(ptr addrspace(271) %165, !1166, !DIExpression(), !1193)
  %166 = icmp eq i8 %21, 0, !dbg !1400
  br i1 %166, label %167, label %16, !dbg !1401, !llvm.loop !1402

167:                                              ; preds = %164, %13
  ret void, !dbg !1404
}

; Function Attrs: noimplicitfloat
declare !dbg !1405 dso_local void @Flash_ReadMtx(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashSlot_SetShape(ptr noundef captures(none) %0, i16 noundef %1, ptr noundef readonly captures(address_is_null) %2, ptr noundef readonly captures(address_is_null) %3, ptr noundef readonly captures(none) %4) local_unnamed_addr #2 !dbg !680 {
    #dbg_value(ptr %0, !679, !DIExpression(), !1408)
    #dbg_value(i16 %1, !685, !DIExpression(), !1408)
    #dbg_value(ptr %2, !686, !DIExpression(), !1408)
    #dbg_value(ptr %3, !687, !DIExpression(), !1408)
    #dbg_value(ptr %4, !688, !DIExpression(), !1408)
  %6 = load ptr addrspace(271), ptr %0, align 4, !dbg !1409
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1410
  br i1 %7, label %11, label %8, !dbg !1411

8:                                                ; preds = %5
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !1412
    #dbg_value(ptr %9, !577, !DIExpression(), !1413)
  %10 = tail call ptr @memset(ptr noundef %9, i32 noundef 0, i32 noundef 64) #13, !dbg !1415
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !1416
  br label %11, !dbg !1417

11:                                               ; preds = %8, %5
  %12 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !1418
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !1418
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !1419
    #dbg_value(ptr %14, !704, !DIExpression(), !1420)
    #dbg_value(i16 %1, !710, !DIExpression(), !1420)
    #dbg_value(ptr %2, !711, !DIExpression(), !1420)
    #dbg_value(ptr %3, !712, !DIExpression(), !1420)
    #dbg_value(ptr %14, !716, !DIExpression(), !1422)
    #dbg_value(ptr addrspace(271) poison, !722, !DIExpression(), !1422)
    #dbg_value(i32 0, !721, !DIExpression(), !1422)
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 4
  %16 = load i32, ptr %15, align 4
  %17 = icmp eq i32 %16, 0, !dbg !1424
  br i1 %17, label %32, label %18, !dbg !1425

18:                                               ; preds = %11
  %19 = load ptr addrspace(271), ptr %14, align 4, !dbg !1426
    #dbg_value(ptr addrspace(271) %19, !722, !DIExpression(), !1422)
  br label %20, !dbg !1427

20:                                               ; preds = %28, %18
  %21 = phi ptr addrspace(271) [ %30, %28 ], [ %19, %18 ]
  %22 = phi i32 [ %29, %28 ], [ 0, %18 ]
    #dbg_value(ptr addrspace(271) %21, !722, !DIExpression(), !1422)
    #dbg_value(i32 %22, !721, !DIExpression(), !1422)
  %23 = load i16, ptr addrspace(271) %21, align 4, !dbg !1428
  %24 = icmp eq i16 %23, 0, !dbg !1429
  br i1 %24, label %25, label %28, !dbg !1430

25:                                               ; preds = %20
  %26 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !1431
  %27 = tail call ptr @memset(ptr noundef %26, i32 noundef 0, i32 noundef 64) #13, !dbg !1432
  br label %32, !dbg !1433

28:                                               ; preds = %20
  %29 = add nuw i32 %22, 1, !dbg !1434
    #dbg_value(i32 %29, !721, !DIExpression(), !1422)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 64, !dbg !1435
    #dbg_value(ptr addrspace(271) %30, !722, !DIExpression(), !1422)
  %31 = icmp eq i32 %29, %16, !dbg !1436
  br i1 %31, label %32, label %20, !dbg !1437, !llvm.loop !1438

32:                                               ; preds = %28, %25, %11
  %33 = phi ptr [ %26, %25 ], [ null, %11 ], [ null, %28 ], !dbg !1422
  %34 = addrspacecast ptr %33 to ptr addrspace(271), !dbg !1440
    #dbg_value(ptr addrspace(271) %34, !713, !DIExpression(), !1420)
  %35 = icmp eq ptr addrspace(271) %34, null, !dbg !1441
  br i1 %35, label %56, label %36, !dbg !1442

36:                                               ; preds = %32
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 2, !dbg !1443
  store i16 %1, ptr addrspace(271) %37, align 2, !dbg !1444
  store i16 1, ptr addrspace(271) %34, align 4, !dbg !1445
  %38 = icmp eq ptr %2, null, !dbg !1446
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 4, !dbg !1447
  br i1 %38, label %41, label %40, !dbg !1448

40:                                               ; preds = %36
  %p32fix.6 = addrspacecast ptr addrspace(271) %39 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %p32fix.6, ptr noundef nonnull readonly align 4 dereferenceable(36) %2, i64 36, i1 false), !dbg !1449
  br label %43, !dbg !1450

41:                                               ; preds = %36
  %42 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !1451
  tail call void @Flash_MtxIdentity(ptr noundef %42) #13, !dbg !1453
  br label %43

43:                                               ; preds = %41, %40
  %44 = icmp eq ptr %3, null, !dbg !1454
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 40, !dbg !1455
  br i1 %44, label %47, label %46, !dbg !1456

46:                                               ; preds = %43
  %p32fix.7 = addrspacecast ptr addrspace(271) %45 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %p32fix.7, ptr noundef nonnull readonly align 4 dereferenceable(24) %3, i64 24, i1 false), !dbg !1457
  br label %56, !dbg !1458

47:                                               ; preds = %43
  %48 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !1459
    #dbg_value(ptr %48, !328, !DIExpression(), !1461)
    #dbg_value(i32 0, !329, !DIExpression(), !1461)
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 16
    #dbg_value(i64 0, !329, !DIExpression(), !1461)
  store float 1.000000e+00, ptr %48, align 4, !dbg !1463
  store i16 0, ptr %49, align 4, !dbg !1464
    #dbg_value(i64 1, !329, !DIExpression(), !1461)
  %50 = getelementptr inbounds nuw i8, ptr %48, i64 4, !dbg !1465
  store float 1.000000e+00, ptr %50, align 4, !dbg !1466
  %51 = getelementptr inbounds nuw i8, ptr %48, i64 18, !dbg !1467
  store i16 0, ptr %51, align 2, !dbg !1468
    #dbg_value(i64 2, !329, !DIExpression(), !1461)
  %52 = getelementptr inbounds nuw i8, ptr %48, i64 8, !dbg !1465
  store float 1.000000e+00, ptr %52, align 4, !dbg !1469
  %53 = getelementptr inbounds nuw i8, ptr %48, i64 20, !dbg !1467
  store i16 0, ptr %53, align 4, !dbg !1470
    #dbg_value(i64 3, !329, !DIExpression(), !1461)
  %54 = getelementptr inbounds nuw i8, ptr %48, i64 12, !dbg !1465
  store float 1.000000e+00, ptr %54, align 4, !dbg !1471
  %55 = getelementptr inbounds nuw i8, ptr %48, i64 22, !dbg !1467
  store i16 0, ptr %55, align 2, !dbg !1472
    #dbg_value(i64 4, !329, !DIExpression(), !1461)
  br label %56

56:                                               ; preds = %32, %46, %47
  %57 = phi ptr [ %33, %46 ], [ %33, %47 ], [ null, %32 ], !dbg !1420
  %58 = addrspacecast ptr %57 to ptr addrspace(271), !dbg !1473
  store ptr addrspace(271) %58, ptr %0, align 4, !dbg !1474
  ret void, !dbg !1475
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashSlot_SetClip(ptr noundef captures(none) %0, i16 noundef %1, ptr noundef %2, ptr noundef readonly captures(address_is_null) %3, ptr noundef readonly captures(address_is_null) %4, ptr noundef readonly captures(none) %5) local_unnamed_addr #2 !dbg !774 {
    #dbg_value(ptr %0, !773, !DIExpression(), !1476)
    #dbg_value(i16 %1, !779, !DIExpression(), !1476)
    #dbg_value(ptr %2, !780, !DIExpression(), !1476)
    #dbg_value(ptr %3, !781, !DIExpression(), !1476)
    #dbg_value(ptr %4, !782, !DIExpression(), !1476)
    #dbg_value(ptr %5, !783, !DIExpression(), !1476)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1477
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !1477
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !1478
  br i1 %9, label %12, label %10, !dbg !1479

10:                                               ; preds = %6
  %11 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1480
  tail call void @FlashClip_Reset(ptr noundef %11, i32 poison) #14, !dbg !1481
  store ptr addrspace(271) null, ptr %7, align 4, !dbg !1482
  br label %12, !dbg !1483

12:                                               ; preds = %10, %6
  %13 = getelementptr inbounds nuw i8, ptr %5, i64 36, !dbg !1484
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !1484
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !1485
  %16 = tail call ptr @FlashClip_Start(ptr noundef %15, i16 noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4) #14, !dbg !1486
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !1487
  store ptr addrspace(271) %17, ptr %7, align 4, !dbg !1488
  ret void, !dbg !1489
}

; Function Attrs: noimplicitfloat
declare !dbg !1490 dso_local void @Flash_MtxIdentity(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1493 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1496 dso_local void @Flash_ReadString(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @FlashSlot_Move(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(address_is_null) %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #4 !dbg !1001 {
    #dbg_value(ptr %0, !1000, !DIExpression(), !1499)
    #dbg_value(ptr %1, !1005, !DIExpression(), !1499)
    #dbg_value(ptr %2, !1006, !DIExpression(), !1499)
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !1500
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1501
  br i1 %5, label %15, label %6, !dbg !1502

6:                                                ; preds = %3
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !1503
    #dbg_value(ptr %7, !1015, !DIExpression(), !1504)
    #dbg_value(ptr %1, !1020, !DIExpression(), !1504)
    #dbg_value(ptr %2, !1021, !DIExpression(), !1504)
  %8 = icmp eq ptr %1, null, !dbg !1506
  br i1 %8, label %11, label %9, !dbg !1507

9:                                                ; preds = %6
  %10 = getelementptr inbounds nuw i8, ptr %7, i64 4, !dbg !1508
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %10, ptr noundef nonnull readonly align 4 dereferenceable(36) %1, i64 36, i1 false), !dbg !1509
  br label %11, !dbg !1510

11:                                               ; preds = %9, %6
  %12 = icmp eq ptr %2, null, !dbg !1511
  br i1 %12, label %15, label %13, !dbg !1512

13:                                               ; preds = %11
  %14 = getelementptr inbounds nuw i8, ptr %7, i64 40, !dbg !1513
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %14, ptr noundef nonnull readonly align 4 dereferenceable(24) %2, i64 24, i1 false), !dbg !1514
  br label %15, !dbg !1515

15:                                               ; preds = %13, %11, %3
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1516
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !1516
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !1517
  br i1 %18, label %28, label %19, !dbg !1518

19:                                               ; preds = %15
  %20 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1519
    #dbg_value(ptr %20, !1044, !DIExpression(), !1520)
    #dbg_value(ptr %1, !1050, !DIExpression(), !1520)
    #dbg_value(ptr %2, !1051, !DIExpression(), !1520)
  %21 = icmp eq ptr %1, null, !dbg !1522
  br i1 %21, label %24, label %22, !dbg !1523

22:                                               ; preds = %19
  %23 = getelementptr inbounds nuw i8, ptr %20, i64 120, !dbg !1524
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %23, ptr noundef nonnull readonly align 4 dereferenceable(36) %1, i64 36, i1 false), !dbg !1525
  br label %24, !dbg !1526

24:                                               ; preds = %22, %19
  %25 = icmp eq ptr %2, null, !dbg !1527
  br i1 %25, label %28, label %26, !dbg !1528

26:                                               ; preds = %24
  %27 = getelementptr inbounds nuw i8, ptr %20, i64 156, !dbg !1529
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %27, ptr noundef nonnull readonly align 4 dereferenceable(24) %2, i64 24, i1 false), !dbg !1530
  br label %28, !dbg !1531

28:                                               ; preds = %26, %24, %15
  ret void, !dbg !1532
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashShape_Free(ptr noundef %0) local_unnamed_addr #2 !dbg !578 {
    #dbg_value(ptr %0, !577, !DIExpression(), !1533)
  %2 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 64) #13, !dbg !1534
  ret void, !dbg !1535
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClip_Reset(ptr noundef %0, i32 %1) local_unnamed_addr #2 !dbg !1536 {
    #dbg_value(ptr %0, !1540, !DIExpression(), !1542)
    #dbg_value(i32 poison, !1541, !DIExpression(), !1542)
  %3 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 64) #13, !dbg !1543
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !1544
  store i32 0, ptr %4, align 4, !dbg !1545
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !1546
  %6 = tail call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 108) #13, !dbg !1547
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 84, !dbg !1548
  store float 1.000000e+00, ptr %7, align 4, !dbg !1549
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !1550
  tail call void @Flash_MtxIdentity(ptr noundef nonnull %8) #13, !dbg !1551
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !1552
    #dbg_value(ptr %9, !328, !DIExpression(), !1553)
    #dbg_value(i32 0, !329, !DIExpression(), !1553)
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 172
    #dbg_value(i64 0, !329, !DIExpression(), !1553)
  store float 1.000000e+00, ptr %9, align 4, !dbg !1555
  store i16 0, ptr %10, align 4, !dbg !1556
    #dbg_value(i64 1, !329, !DIExpression(), !1553)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 160, !dbg !1557
  store float 1.000000e+00, ptr %11, align 4, !dbg !1558
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 174, !dbg !1559
  store i16 0, ptr %12, align 2, !dbg !1560
    #dbg_value(i64 2, !329, !DIExpression(), !1553)
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !1557
  store float 1.000000e+00, ptr %13, align 4, !dbg !1561
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !1559
  store i16 0, ptr %14, align 4, !dbg !1562
    #dbg_value(i64 3, !329, !DIExpression(), !1553)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 168, !dbg !1557
  store float 1.000000e+00, ptr %15, align 4, !dbg !1563
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 178, !dbg !1559
  store i16 0, ptr %16, align 2, !dbg !1564
    #dbg_value(i64 4, !329, !DIExpression(), !1553)
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !1565
  store ptr addrspace(271) null, ptr %17, align 4, !dbg !1566
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 184, !dbg !1567
  store ptr addrspace(271) null, ptr %18, align 4, !dbg !1568
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 188, !dbg !1569
  store ptr addrspace(271) null, ptr %19, align 4, !dbg !1570
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 192, !dbg !1571
  store ptr addrspace(271) null, ptr %20, align 4, !dbg !1572
    #dbg_value(ptr %0, !1573, !DIExpression(DW_OP_plus_uconst, 204, DW_OP_stack_value), !1580)
    #dbg_value(i32 poison, !1578, !DIExpression(), !1580)
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 220, !dbg !1582
  store i32 0, ptr %21, align 4, !dbg !1583
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 216, !dbg !1584
  store i32 0, ptr %22, align 4, !dbg !1585
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !1586
  store i8 0, ptr %23, align 4, !dbg !1587
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 225, !dbg !1588
  store i8 0, ptr %24, align 1, !dbg !1589
    #dbg_value(i32 0, !1579, !DIExpression(), !1580)
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 226
  %26 = load i16, ptr %25, align 2, !dbg !1590
  %27 = icmp eq i16 %26, 0, !dbg !1592
  br i1 %27, label %53, label %28, !dbg !1593

28:                                               ; preds = %2
    #dbg_value(ptr %0, !1573, !DIExpression(DW_OP_plus_uconst, 204, DW_OP_stack_value), !1580)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 208
  br label %30, !dbg !1593

30:                                               ; preds = %48, %28
  %31 = phi i32 [ 0, %28 ], [ %49, %48 ]
    #dbg_value(i32 %31, !1579, !DIExpression(), !1580)
  %32 = load ptr addrspace(271), ptr %29, align 4, !dbg !1594
  %33 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %32, i32 %31, !dbg !1596
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !1597
    #dbg_value(ptr %34, !563, !DIExpression(), !1598)
  %35 = load ptr addrspace(271), ptr %34, align 4, !dbg !1600
  %36 = icmp eq ptr addrspace(271) %35, null, !dbg !1601
  br i1 %36, label %40, label %37, !dbg !1602

37:                                               ; preds = %30
  %38 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !1603
    #dbg_value(ptr %38, !577, !DIExpression(), !1604)
  %39 = tail call ptr @memset(ptr noundef %38, i32 noundef 0, i32 noundef 64) #13, !dbg !1606
  store ptr addrspace(271) null, ptr %34, align 4, !dbg !1607
  br label %40, !dbg !1608

40:                                               ; preds = %37, %30
  %41 = getelementptr inbounds nuw i8, ptr %34, i64 4, !dbg !1609
  %42 = load ptr addrspace(271), ptr %41, align 4, !dbg !1609
  %43 = icmp eq ptr addrspace(271) %42, null, !dbg !1610
  br i1 %43, label %48, label %44, !dbg !1611

44:                                               ; preds = %40
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 68, !dbg !1612
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !1613
  %47 = and i32 %46, -2, !dbg !1614
  store i32 %47, ptr addrspace(271) %45, align 4, !dbg !1615
  store ptr addrspace(271) null, ptr %41, align 4, !dbg !1616
  br label %48, !dbg !1617

48:                                               ; preds = %44, %40
  %49 = add nuw nsw i32 %31, 1, !dbg !1618
    #dbg_value(i32 %49, !1579, !DIExpression(), !1580)
  %50 = load i16, ptr %25, align 2, !dbg !1590
  %51 = zext i16 %50 to i32, !dbg !1619
  %52 = icmp samesign ult i32 %49, %51, !dbg !1620
  br i1 %52, label %30, label %53, !dbg !1621, !llvm.loop !1622

53:                                               ; preds = %48, %2
  ret void, !dbg !1625
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashSlot_Clear(ptr noundef captures(none) %0) local_unnamed_addr #2 !dbg !564 {
    #dbg_value(ptr %0, !563, !DIExpression(), !1626)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !1627
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !1628
  br i1 %3, label %7, label %4, !dbg !1629

4:                                                ; preds = %1
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !1630
    #dbg_value(ptr %5, !577, !DIExpression(), !1631)
  %6 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 64) #13, !dbg !1633
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !1634
  br label %7, !dbg !1635

7:                                                ; preds = %4, %1
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1636
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !1636
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !1637
  br i1 %10, label %15, label %11, !dbg !1638

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !1639
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1640
  %14 = and i32 %13, -2, !dbg !1641
  store i32 %14, ptr addrspace(271) %12, align 4, !dbg !1642
  store ptr addrspace(271) null, ptr %8, align 4, !dbg !1643
  br label %15, !dbg !1644

15:                                               ; preds = %11, %7
  ret void, !dbg !1645
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_SkipActions(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !1646 {
  %4 = alloca [64 x i8], align 16, !DIAssignID !1656
    #dbg_assign(i1 poison, !1651, !DIExpression(), !1656, ptr %4, !DIExpression(), !1657)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1658
    #dbg_assign(i1 poison, !1652, !DIExpression(), !1658, ptr %5, !DIExpression(), !1657)
  %6 = alloca [64 x i8], align 16, !DIAssignID !1659
    #dbg_assign(i1 poison, !1653, !DIExpression(), !1659, ptr %6, !DIExpression(), !1657)
  %7 = alloca [256 x i8], align 16, !DIAssignID !1660
    #dbg_assign(i1 poison, !1654, !DIExpression(), !1660, ptr %7, !DIExpression(), !1657)
    #dbg_value(ptr %0, !1648, !DIExpression(), !1657)
    #dbg_value(ptr %1, !1649, !DIExpression(), !1657)
    #dbg_value(ptr %2, !1650, !DIExpression(), !1657)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1661
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !1662
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !1663
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !1664
  br label %8, !dbg !1665

8:                                                ; preds = %21, %3
  %9 = load i32, ptr %2, align 4, !dbg !1666
  %10 = sext i32 %9 to i64, !dbg !1668
  %11 = getelementptr inbounds i8, ptr %1, i64 %10, !dbg !1668
  %12 = load i8, ptr %11, align 1, !dbg !1669
    #dbg_value(i8 %12, !1655, !DIExpression(), !1657)
  %13 = add nsw i32 %9, 1, !dbg !1670
  store i32 %13, ptr %2, align 4, !dbg !1671
  switch i8 %12, label %21 [
    i8 -127, label %14
    i8 -125, label %16
    i8 -118, label %38
    i8 -117, label %40
    i8 -116, label %42
    i8 0, label %44
  ], !dbg !1672

14:                                               ; preds = %8
  %15 = add nsw i32 %9, 3, !dbg !1673
  store i32 %15, ptr %2, align 4, !dbg !1675
  br label %21, !dbg !1676

16:                                               ; preds = %8
  %17 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 64) #13, !dbg !1677
  %18 = call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 64) #13, !dbg !1678
  call void @Flash_ReadString(ptr noundef nonnull %4, ptr noundef nonnull %1, ptr noundef nonnull %2) #13, !dbg !1679
  call void @Flash_ReadString(ptr noundef nonnull %5, ptr noundef nonnull %1, ptr noundef nonnull %2) #13, !dbg !1680
  %19 = call i32 @strcmp(ptr noundef nonnull %4, ptr noundef nonnull @.str) #13, !dbg !1681
  %20 = icmp eq i32 %19, 0, !dbg !1683
  br i1 %20, label %22, label %21, !dbg !1684

21:                                               ; preds = %16, %30, %33, %25, %42, %40, %38, %14, %8
  br label %8, !dbg !1666

22:                                               ; preds = %16
  %23 = call i32 @strcmp(ptr noundef nonnull %5, ptr noundef nonnull @.str.1) #13, !dbg !1685
  %24 = icmp eq i32 %23, 0, !dbg !1688
  br i1 %24, label %25, label %30, !dbg !1689

25:                                               ; preds = %22
  %26 = load ptr addrspace(271), ptr %0, align 4, !dbg !1690
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 8, !dbg !1692
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1693
  %29 = or i32 %28, 2, !dbg !1694
  store i32 %29, ptr addrspace(271) %27, align 4, !dbg !1695
  br label %21, !dbg !1696

30:                                               ; preds = %22
  %31 = call i32 @strcmp(ptr noundef nonnull %5, ptr noundef nonnull @.str.2) #13, !dbg !1697
  %32 = icmp eq i32 %31, 0, !dbg !1699
  br i1 %32, label %33, label %21, !dbg !1700

33:                                               ; preds = %30
  %34 = load ptr addrspace(271), ptr %0, align 4, !dbg !1701
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %34, i32 8, !dbg !1703
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1704
  %37 = and i32 %36, -3, !dbg !1705
  store i32 %37, ptr addrspace(271) %35, align 4, !dbg !1706
  br label %21, !dbg !1707

38:                                               ; preds = %8
  %39 = add nsw i32 %9, 4, !dbg !1708
  store i32 %39, ptr %2, align 4, !dbg !1709
  br label %21, !dbg !1710

40:                                               ; preds = %8
  %41 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 64) #13, !dbg !1711
  call void @Flash_ReadString(ptr noundef nonnull %6, ptr noundef nonnull %1, ptr noundef nonnull %2) #13, !dbg !1712
  br label %21, !dbg !1713

42:                                               ; preds = %8
  %43 = call ptr @memset(ptr noundef nonnull %7, i32 noundef 0, i32 noundef 255) #13, !dbg !1714
  call void @Flash_ReadString(ptr noundef nonnull %7, ptr noundef nonnull %1, ptr noundef nonnull %2) #13, !dbg !1715
  br label %21, !dbg !1716

44:                                               ; preds = %8
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !1717
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !1717
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !1717
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1717
  ret void, !dbg !1718
}

; Function Attrs: noimplicitfloat
declare !dbg !1719 dso_local i32 @strcmp(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !1723 dso_local i32 @atoi(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @FlashClipList_FindByName(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !1348 {
    #dbg_value(ptr %0, !1347, !DIExpression(), !1726)
    #dbg_value(ptr %1, !1353, !DIExpression(), !1726)
    #dbg_value(ptr addrspace(271) poison, !1355, !DIExpression(), !1726)
    #dbg_value(i32 0, !1354, !DIExpression(), !1726)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %4 = load i32, ptr %3, align 4, !dbg !1727
  %5 = icmp eq i32 %4, 0, !dbg !1728
  br i1 %5, label %19, label %6, !dbg !1729

6:                                                ; preds = %2
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !1730
    #dbg_value(ptr addrspace(271) %7, !1355, !DIExpression(), !1726)
  br label %8, !dbg !1731

8:                                                ; preds = %6, %14
  %9 = phi ptr addrspace(271) [ %16, %14 ], [ %7, %6 ]
  %10 = phi i32 [ %15, %14 ], [ 0, %6 ]
    #dbg_value(ptr addrspace(271) %9, !1355, !DIExpression(), !1726)
    #dbg_value(i32 %10, !1354, !DIExpression(), !1726)
  %11 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !1732
  %12 = tail call i32 @strcmp(ptr noundef %11, ptr noundef %1) #13, !dbg !1733
  %13 = icmp eq i32 %12, 0, !dbg !1734
  br i1 %13, label %19, label %14, !dbg !1735

14:                                               ; preds = %8
  %15 = add nuw i32 %10, 1, !dbg !1736
    #dbg_value(i32 %15, !1354, !DIExpression(), !1726)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 228, !dbg !1737
    #dbg_value(ptr addrspace(271) %16, !1355, !DIExpression(), !1726)
  %17 = load i32, ptr %3, align 4, !dbg !1727
  %18 = icmp ult i32 %15, %17, !dbg !1738
  br i1 %18, label %8, label %19, !dbg !1739, !llvm.loop !1740

19:                                               ; preds = %8, %14, %2
  %20 = phi ptr [ null, %2 ], [ null, %14 ], [ %11, %8 ], !dbg !1726
  ret ptr %20, !dbg !1742
}

; Function Attrs: noimplicitfloat
declare !dbg !1743 dso_local i32 @Flash_FindName(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_Init(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !1746 {
  %4 = alloca %struct.FlashTag, align 4, !DIAssignID !1761
    #dbg_assign(i1 poison, !1753, !DIExpression(), !1761, ptr %4, !DIExpression(), !1762)
    #dbg_value(ptr %0, !1750, !DIExpression(), !1762)
    #dbg_value(ptr %1, !1751, !DIExpression(), !1762)
    #dbg_value(ptr %2, !1752, !DIExpression(), !1762)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !1763
  %5 = call ptr @memset(ptr noundef nonnull %4, i32 noundef 0, i32 noundef 8) #13, !dbg !1764
  %6 = call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 24) #13, !dbg !1765
  %7 = call ptr @memcpy(ptr noundef nonnull %4, ptr noundef %1, i32 noundef 8) #13, !dbg !1766
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !1767
    #dbg_value(ptr %8, !1751, !DIExpression(), !1762)
  %9 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1768
  store ptr addrspace(271) %9, ptr %0, align 4, !dbg !1769
  %10 = getelementptr inbounds nuw i8, ptr %4, i64 2, !dbg !1770
  %11 = load i16, ptr %10, align 2, !dbg !1771
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 22, !dbg !1772
  store i16 %11, ptr %12, align 2, !dbg !1773
  %13 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1774
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !1775
  store ptr addrspace(271) %13, ptr %14, align 4, !dbg !1776
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1777
  %16 = load ptr addrspace(271), ptr %15, align 4, !dbg !1777
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1779
  br i1 %17, label %18, label %27, !dbg !1780

18:                                               ; preds = %3
  %19 = zext i16 %11 to i32, !dbg !1781
  %20 = shl nuw nsw i32 %19, 3, !dbg !1783
  %21 = call ptr @Heap_Alloc(i32 noundef %20, i32 noundef 32, i32 noundef 0, i32 noundef 2) #13, !dbg !1784
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !1785
  store ptr addrspace(271) %22, ptr %15, align 4, !dbg !1786
  %23 = load i16, ptr %12, align 2, !dbg !1787
  %24 = zext i16 %23 to i32, !dbg !1788
  %25 = shl nuw nsw i32 %24, 3, !dbg !1789
  %26 = call ptr @memset(ptr noundef %21, i32 noundef 0, i32 noundef %25) #13, !dbg !1790
  br label %27, !dbg !1791

27:                                               ; preds = %18, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !1792
  ret void, !dbg !1793
}

; Function Attrs: noimplicitfloat
declare !dbg !1794 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_Term(ptr noundef %0) local_unnamed_addr #2 !dbg !1798 {
    #dbg_value(ptr %0, !1802, !DIExpression(), !1803)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !1804
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !1804
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1806
  br i1 %4, label %7, label %5, !dbg !1807

5:                                                ; preds = %1
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !1808
  tail call void @Heap_Free(ptr noundef %6) #13, !dbg !1810
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !1811
  br label %7, !dbg !1812

7:                                                ; preds = %5, %1
  %8 = tail call ptr @memset(ptr noundef nonnull %0, i32 noundef 0, i32 noundef 24) #13, !dbg !1813
  ret void, !dbg !1814
}

; Function Attrs: noimplicitfloat
declare !dbg !1815 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_Rewind(ptr noundef captures(none) initializes((12, 22)) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !1574 {
    #dbg_value(ptr %0, !1573, !DIExpression(), !1816)
    #dbg_value(i32 %1, !1578, !DIExpression(), !1816)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1817
  store i32 0, ptr %3, align 4, !dbg !1818
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1819
  store i32 0, ptr %4, align 4, !dbg !1820
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !1821
  store i8 0, ptr %5, align 4, !dbg !1822
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 21, !dbg !1823
  store i8 0, ptr %6, align 1, !dbg !1824
    #dbg_value(i32 0, !1579, !DIExpression(), !1816)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 22
  %8 = load i16, ptr %7, align 2, !dbg !1825
  %9 = icmp eq i16 %8, 0, !dbg !1826
  br i1 %9, label %35, label %10, !dbg !1827

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 4
  br label %12, !dbg !1827

12:                                               ; preds = %10, %30
  %13 = phi i32 [ 0, %10 ], [ %31, %30 ]
    #dbg_value(i32 %13, !1579, !DIExpression(), !1816)
  %14 = load ptr addrspace(271), ptr %11, align 4, !dbg !1828
  %15 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %14, i32 %13, !dbg !1829
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !1830
    #dbg_value(ptr %16, !563, !DIExpression(), !1831)
  %17 = load ptr addrspace(271), ptr %16, align 4, !dbg !1833
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !1834
  br i1 %18, label %22, label %19, !dbg !1835

19:                                               ; preds = %12
  %20 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !1836
    #dbg_value(ptr %20, !577, !DIExpression(), !1837)
  %21 = tail call ptr @memset(ptr noundef %20, i32 noundef 0, i32 noundef 64) #13, !dbg !1839
  store ptr addrspace(271) null, ptr %16, align 4, !dbg !1840
  br label %22, !dbg !1841

22:                                               ; preds = %19, %12
  %23 = getelementptr inbounds nuw i8, ptr %16, i64 4, !dbg !1842
  %24 = load ptr addrspace(271), ptr %23, align 4, !dbg !1842
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !1843
  br i1 %25, label %30, label %26, !dbg !1844

26:                                               ; preds = %22
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 68, !dbg !1845
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !1846
  %29 = and i32 %28, -2, !dbg !1847
  store i32 %29, ptr addrspace(271) %27, align 4, !dbg !1848
  store ptr addrspace(271) null, ptr %23, align 4, !dbg !1849
  br label %30, !dbg !1850

30:                                               ; preds = %22, %26
  %31 = add nuw nsw i32 %13, 1, !dbg !1851
    #dbg_value(i32 %31, !1579, !DIExpression(), !1816)
  %32 = load i16, ptr %7, align 2, !dbg !1825
  %33 = zext i16 %32 to i32, !dbg !1852
  %34 = icmp samesign ult i32 %31, %33, !dbg !1853
  br i1 %34, label %12, label %35, !dbg !1854, !llvm.loop !1855

35:                                               ; preds = %30, %2
  ret void, !dbg !1858
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_Advance(ptr noundef captures(none) %0, i32 noundef %1, i8 noundef %2, i8 noundef %3) local_unnamed_addr #2 !dbg !1859 {
    #dbg_value(ptr %0, !1863, !DIExpression(), !1885)
    #dbg_value(i32 %1, !1864, !DIExpression(), !1885)
    #dbg_value(i8 %2, !1865, !DIExpression(), !1885)
    #dbg_value(i8 %3, !1866, !DIExpression(), !1885)
    #dbg_value(i32 0, !1867, !DIExpression(), !1885)
  %5 = icmp eq i32 %1, 0, !dbg !1886
  br i1 %5, label %141, label %6, !dbg !1887

6:                                                ; preds = %4
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 21
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 12
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 20
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 22
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %14 = icmp eq i8 %2, 0
  %15 = icmp ne i8 %2, 0
  %16 = icmp ne i8 %3, 0
  %17 = and i1 %15, %16
  br label %18, !dbg !1887

18:                                               ; preds = %6, %138
  %19 = phi i32 [ 0, %6 ], [ %139, %138 ]
    #dbg_value(i32 %19, !1867, !DIExpression(), !1885)
  %20 = load i8, ptr %7, align 1, !dbg !1888
  %21 = zext i8 %20 to i32, !dbg !1889
  %22 = and i32 %21, 5, !dbg !1890
  %23 = icmp eq i32 %22, 0, !dbg !1891
  br i1 %23, label %113, label %24, !dbg !1892

24:                                               ; preds = %18
  %25 = and i32 %21, 4, !dbg !1893
  %26 = icmp eq i32 %25, 0, !dbg !1894
  %27 = load i32, ptr %8, align 4, !dbg !1895
  br i1 %26, label %78, label %28, !dbg !1896

28:                                               ; preds = %24
    #dbg_value(i32 %27, !1869, !DIExpression(), !1885)
  %29 = and i32 %21, 16, !dbg !1897
  %30 = icmp eq i32 %29, 0, !dbg !1899
  br i1 %30, label %33, label %31, !dbg !1900

31:                                               ; preds = %28
  %32 = load i32, ptr %9, align 4, !dbg !1901
    #dbg_value(i32 %32, !1870, !DIExpression(), !1885)
  br label %61, !dbg !1903

33:                                               ; preds = %28
    #dbg_value(ptr %0, !1573, !DIExpression(), !1904)
    #dbg_value(i32 1, !1578, !DIExpression(), !1904)
  store i32 0, ptr %9, align 4, !dbg !1907
  store i32 0, ptr %8, align 4, !dbg !1908
  store i8 0, ptr %10, align 4, !dbg !1909
  store i8 0, ptr %7, align 1, !dbg !1910
    #dbg_value(i32 0, !1579, !DIExpression(), !1904)
  %34 = load i16, ptr %11, align 2, !dbg !1911
  %35 = icmp eq i16 %34, 0, !dbg !1912
  br i1 %35, label %61, label %36, !dbg !1913

36:                                               ; preds = %33, %54
  %37 = phi i32 [ %55, %54 ], [ 0, %33 ]
    #dbg_value(i32 %37, !1579, !DIExpression(), !1904)
  %38 = load ptr addrspace(271), ptr %12, align 4, !dbg !1914
  %39 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %38, i32 %37, !dbg !1915
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !1916
    #dbg_value(ptr %40, !563, !DIExpression(), !1917)
  %41 = load ptr addrspace(271), ptr %40, align 4, !dbg !1919
  %42 = icmp eq ptr addrspace(271) %41, null, !dbg !1920
  br i1 %42, label %46, label %43, !dbg !1921

43:                                               ; preds = %36
  %44 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !1922
    #dbg_value(ptr %44, !577, !DIExpression(), !1923)
  %45 = tail call ptr @memset(ptr noundef %44, i32 noundef 0, i32 noundef 64) #13, !dbg !1925
  store ptr addrspace(271) null, ptr %40, align 4, !dbg !1926
  br label %46, !dbg !1927

46:                                               ; preds = %43, %36
  %47 = getelementptr inbounds nuw i8, ptr %40, i64 4, !dbg !1928
  %48 = load ptr addrspace(271), ptr %47, align 4, !dbg !1928
  %49 = icmp eq ptr addrspace(271) %48, null, !dbg !1929
  br i1 %49, label %54, label %50, !dbg !1930

50:                                               ; preds = %46
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 68, !dbg !1931
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !1932
  %53 = and i32 %52, -2, !dbg !1933
  store i32 %53, ptr addrspace(271) %51, align 4, !dbg !1934
  store ptr addrspace(271) null, ptr %47, align 4, !dbg !1935
  br label %54, !dbg !1936

54:                                               ; preds = %50, %46
  %55 = add nuw nsw i32 %37, 1, !dbg !1937
    #dbg_value(i32 %55, !1579, !DIExpression(), !1904)
  %56 = load i16, ptr %11, align 2, !dbg !1911
  %57 = zext i16 %56 to i32, !dbg !1938
  %58 = icmp samesign ult i32 %55, %57, !dbg !1939
  br i1 %58, label %36, label %59, !dbg !1940, !llvm.loop !1941

59:                                               ; preds = %54
  %60 = load i8, ptr %7, align 1, !dbg !1944
  br label %61, !dbg !1944

61:                                               ; preds = %59, %33, %31
  %62 = phi i8 [ %20, %31 ], [ 0, %33 ], [ %60, %59 ], !dbg !1944
  %63 = phi i32 [ %32, %31 ], [ 0, %33 ], [ 0, %59 ], !dbg !1945
    #dbg_value(i32 %63, !1870, !DIExpression(), !1885)
  %64 = or i8 %62, 9, !dbg !1946
  store i8 %64, ptr %7, align 1, !dbg !1947
    #dbg_value(i32 %63, !1868, !DIExpression(), !1885)
  %65 = icmp ult i32 %63, %27, !dbg !1948
  br i1 %65, label %66, label %75, !dbg !1949

66:                                               ; preds = %61, %66
  %67 = phi i32 [ %71, %66 ], [ %63, %61 ]
    #dbg_value(i32 %67, !1868, !DIExpression(), !1885)
  %68 = load ptr addrspace(271), ptr %13, align 4, !dbg !1950
  %69 = addrspacecast ptr addrspace(271) %68 to ptr, !dbg !1951
  %70 = tail call ptr @Flash_SkipNamed(ptr noundef %69, i32 noundef %67) #13, !dbg !1952
    #dbg_value(ptr %70, !1871, !DIExpression(), !1953)
    #dbg_value(ptr %0, !1881, !DIExpression(), !1953)
  tail call void @FlashTl_RunFrame(ptr noundef nonnull %0, ptr noundef %70) #14, !dbg !1954
  %71 = add i32 %67, 1, !dbg !1955
    #dbg_value(i32 %71, !1868, !DIExpression(), !1885)
  %72 = icmp eq i32 %71, %27, !dbg !1956
  br i1 %72, label %73, label %66, !dbg !1957, !llvm.loop !1958

73:                                               ; preds = %66
  %74 = load i8, ptr %7, align 1, !dbg !1961
  br label %75, !dbg !1962

75:                                               ; preds = %73, %61
  %76 = phi i8 [ %74, %73 ], [ %64, %61 ], !dbg !1961
  store i32 %27, ptr %8, align 4, !dbg !1962
  %77 = and i8 %76, -29, !dbg !1963
  store i8 %77, ptr %7, align 1, !dbg !1964
  br label %78, !dbg !1965

78:                                               ; preds = %75, %24
  %79 = load ptr addrspace(271), ptr %13, align 4, !dbg !1966
  %80 = addrspacecast ptr addrspace(271) %79 to ptr, !dbg !1967
  %81 = tail call ptr @Flash_SkipNamed(ptr noundef %80, i32 noundef %27) #13, !dbg !1968
    #dbg_value(ptr %81, !1882, !DIExpression(), !1969)
    #dbg_value(ptr %0, !1884, !DIExpression(), !1969)
  tail call void @FlashTl_RunFrame(ptr noundef nonnull %0, ptr noundef %81) #14, !dbg !1970
  %82 = load i8, ptr %7, align 1, !dbg !1971
  %83 = and i8 %82, 7, !dbg !1973
  %84 = icmp eq i8 %83, 1, !dbg !1973
  br i1 %84, label %85, label %88, !dbg !1973

85:                                               ; preds = %78
  %86 = load i32, ptr %8, align 4, !dbg !1974
  %87 = add i32 %86, 1, !dbg !1980
  store i32 %87, ptr %8, align 4, !dbg !1981
  br label %88, !dbg !1982

88:                                               ; preds = %85, %78
  br i1 %14, label %138, label %89, !dbg !1983

89:                                               ; preds = %88
    #dbg_value(i32 0, !1868, !DIExpression(), !1885)
  %90 = load i16, ptr %11, align 2, !dbg !1985
  %91 = icmp eq i16 %90, 0, !dbg !1988
  br i1 %91, label %138, label %92, !dbg !1989

92:                                               ; preds = %89, %108
  %93 = phi i32 [ %109, %108 ], [ 0, %89 ]
    #dbg_value(i32 %93, !1868, !DIExpression(), !1885)
  %94 = load ptr addrspace(271), ptr %12, align 4, !dbg !1990
  %95 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %94, i32 %93, !dbg !1992
  %96 = addrspacecast ptr addrspace(271) %95 to ptr, !dbg !1993
    #dbg_value(ptr %96, !1994, !DIExpression(), !2001)
    #dbg_value(i32 %1, !1999, !DIExpression(), !2001)
  %97 = getelementptr inbounds nuw i8, ptr %96, i64 4, !dbg !2003
  %98 = load ptr addrspace(271), ptr %97, align 4, !dbg !2004
    #dbg_value(ptr addrspace(271) %98, !2000, !DIExpression(), !2001)
  %99 = icmp eq ptr addrspace(271) %98, null, !dbg !2005
  br i1 %99, label %108, label %100, !dbg !2007

100:                                              ; preds = %92
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 68, !dbg !2008
  %102 = load i32, ptr addrspace(271) %101, align 4, !dbg !2008
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 204, !dbg !2011
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !2011
  %105 = trunc i32 %102 to i8
  %106 = lshr i8 %105, 3
  %107 = and i8 %106, 1
  tail call void @FlashTl_Advance(ptr noundef %104, i32 noundef %1, i8 noundef 1, i8 noundef %107) #14, !dbg !2011
  br label %108, !dbg !2012

108:                                              ; preds = %100, %92
  %109 = add nuw nsw i32 %93, 1, !dbg !2012
    #dbg_value(i32 %109, !1868, !DIExpression(), !1885)
  %110 = load i16, ptr %11, align 2, !dbg !1985
  %111 = zext i16 %110 to i32, !dbg !2013
  %112 = icmp samesign ult i32 %109, %111, !dbg !2014
  br i1 %112, label %92, label %138, !dbg !2015, !llvm.loop !2016

113:                                              ; preds = %18
  br i1 %17, label %114, label %138, !dbg !2019

114:                                              ; preds = %113
    #dbg_value(i32 0, !1868, !DIExpression(), !1885)
  %115 = load i16, ptr %11, align 2, !dbg !2021
  %116 = icmp eq i16 %115, 0, !dbg !2024
  br i1 %116, label %138, label %117, !dbg !2025

117:                                              ; preds = %114, %133
  %118 = phi i32 [ %134, %133 ], [ 0, %114 ]
    #dbg_value(i32 %118, !1868, !DIExpression(), !1885)
  %119 = load ptr addrspace(271), ptr %12, align 4, !dbg !2026
  %120 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %119, i32 %118, !dbg !2028
  %121 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !2029
    #dbg_value(ptr %121, !1994, !DIExpression(), !2030)
    #dbg_value(i32 %1, !1999, !DIExpression(), !2030)
  %122 = getelementptr inbounds nuw i8, ptr %121, i64 4, !dbg !2032
  %123 = load ptr addrspace(271), ptr %122, align 4, !dbg !2033
    #dbg_value(ptr addrspace(271) %123, !2000, !DIExpression(), !2030)
  %124 = icmp eq ptr addrspace(271) %123, null, !dbg !2034
  br i1 %124, label %133, label %125, !dbg !2035

125:                                              ; preds = %117
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 68, !dbg !2036
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !2036
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %123, i32 204, !dbg !2037
  %129 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !2037
  %130 = trunc i32 %127 to i8
  %131 = lshr i8 %130, 3
  %132 = and i8 %131, 1
  tail call void @FlashTl_Advance(ptr noundef %129, i32 noundef %1, i8 noundef 1, i8 noundef %132) #14, !dbg !2037
  br label %133, !dbg !2038

133:                                              ; preds = %125, %117
  %134 = add nuw nsw i32 %118, 1, !dbg !2038
    #dbg_value(i32 %134, !1868, !DIExpression(), !1885)
  %135 = load i16, ptr %11, align 2, !dbg !2021
  %136 = zext i16 %135 to i32, !dbg !2039
  %137 = icmp samesign ult i32 %134, %136, !dbg !2040
  br i1 %137, label %117, label %138, !dbg !2041, !llvm.loop !2042

138:                                              ; preds = %108, %133, %89, %114, %88, %113
  %139 = add nuw i32 %19, 1, !dbg !2045
    #dbg_value(i32 %139, !1867, !DIExpression(), !1885)
  %140 = icmp eq i32 %139, %1, !dbg !2046
  br i1 %140, label %141, label %18, !dbg !2047, !llvm.loop !2048

141:                                              ; preds = %138, %4
  %142 = icmp eq i8 %2, 0, !dbg !2051
  br i1 %142, label %143, label %170, !dbg !2053

143:                                              ; preds = %141
  %144 = getelementptr inbounds nuw i8, ptr %0, i64 22
    #dbg_value(i32 0, !1868, !DIExpression(), !1885)
  %145 = load i16, ptr %144, align 2, !dbg !2054
  %146 = icmp eq i16 %145, 0, !dbg !2057
  br i1 %146, label %170, label %147, !dbg !2058

147:                                              ; preds = %143
  %148 = getelementptr inbounds nuw i8, ptr %0, i64 4
  br label %149, !dbg !2058

149:                                              ; preds = %147, %165
  %150 = phi i32 [ 0, %147 ], [ %166, %165 ]
    #dbg_value(i32 %150, !1868, !DIExpression(), !1885)
  %151 = load ptr addrspace(271), ptr %148, align 4, !dbg !2059
  %152 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %151, i32 %150, !dbg !2061
  %153 = addrspacecast ptr addrspace(271) %152 to ptr, !dbg !2062
    #dbg_value(ptr %153, !1994, !DIExpression(), !2063)
    #dbg_value(i32 %1, !1999, !DIExpression(), !2063)
  %154 = getelementptr inbounds nuw i8, ptr %153, i64 4, !dbg !2065
  %155 = load ptr addrspace(271), ptr %154, align 4, !dbg !2066
    #dbg_value(ptr addrspace(271) %155, !2000, !DIExpression(), !2063)
  %156 = icmp eq ptr addrspace(271) %155, null, !dbg !2067
  br i1 %156, label %165, label %157, !dbg !2068

157:                                              ; preds = %149
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 68, !dbg !2069
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !2069
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 204, !dbg !2070
  %161 = addrspacecast ptr addrspace(271) %160 to ptr, !dbg !2070
  %162 = trunc i32 %159 to i8
  %163 = lshr i8 %162, 3
  %164 = and i8 %163, 1
  tail call void @FlashTl_Advance(ptr noundef %161, i32 noundef %1, i8 noundef 1, i8 noundef %164) #14, !dbg !2070
  br label %165, !dbg !2071

165:                                              ; preds = %157, %149
  %166 = add nuw nsw i32 %150, 1, !dbg !2071
    #dbg_value(i32 %166, !1868, !DIExpression(), !1885)
  %167 = load i16, ptr %144, align 2, !dbg !2054
  %168 = zext i16 %167 to i32, !dbg !2072
  %169 = icmp samesign ult i32 %166, %168, !dbg !2073
  br i1 %169, label %149, label %170, !dbg !2074, !llvm.loop !2075

170:                                              ; preds = %165, %143, %141
  ret void, !dbg !2078
}

; Function Attrs: noimplicitfloat
declare !dbg !2079 dso_local ptr @Flash_SkipNamed(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashSlot_Advance(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !1995 {
    #dbg_value(ptr %0, !1994, !DIExpression(), !2082)
    #dbg_value(i32 %1, !1999, !DIExpression(), !2082)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2083
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !2084
    #dbg_value(ptr addrspace(271) %4, !2000, !DIExpression(), !2082)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !2085
  br i1 %5, label %14, label %6, !dbg !2086

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 68, !dbg !2087
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2087
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 204, !dbg !2088
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2088
  %11 = trunc i32 %8 to i8
  %12 = lshr i8 %11, 3
  %13 = and i8 %12, 1
  tail call void @FlashTl_Advance(ptr noundef %10, i32 noundef %1, i8 noundef 1, i8 noundef %13) #14, !dbg !2088
  br label %14, !dbg !2089

14:                                               ; preds = %6, %2
  ret void, !dbg !2089
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_Draw(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(address_is_null) %1) local_unnamed_addr #2 !dbg !2090 {
    #dbg_value(ptr %0, !2094, !DIExpression(), !2097)
    #dbg_value(ptr %1, !2095, !DIExpression(), !2097)
    #dbg_value(i32 0, !2096, !DIExpression(), !2097)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 22
  %4 = load i16, ptr %3, align 2, !dbg !2098
  %5 = icmp eq i16 %4, 0, !dbg !2100
  br i1 %5, label %19, label %6, !dbg !2101

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4
  br label %8, !dbg !2101

8:                                                ; preds = %6, %8
  %9 = phi i32 [ 0, %6 ], [ %15, %8 ]
    #dbg_value(i32 %9, !2096, !DIExpression(), !2097)
  %10 = load ptr addrspace(271), ptr %7, align 4, !dbg !2102
  %11 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %10, i32 %9, !dbg !2104
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2105
  %13 = load ptr addrspace(271), ptr %0, align 4, !dbg !2106
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !2107
  tail call void @FlashSlot_Draw(ptr noundef %12, ptr noundef %1, ptr noundef %14) #14, !dbg !2108
  %15 = add nuw nsw i32 %9, 1, !dbg !2109
    #dbg_value(i32 %15, !2096, !DIExpression(), !2097)
  %16 = load i16, ptr %3, align 2, !dbg !2098
  %17 = zext i16 %16 to i32, !dbg !2110
  %18 = icmp samesign ult i32 %15, %17, !dbg !2111
  br i1 %18, label %8, label %19, !dbg !2112, !llvm.loop !2113

19:                                               ; preds = %8, %2
  ret void, !dbg !2116
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashSlot_Draw(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(address_is_null) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #2 !dbg !2117 {
  %4 = alloca %struct.FlashProp, align 4, !DIAssignID !2129
    #dbg_assign(i1 poison, !2124, !DIExpression(), !2129, ptr %4, !DIExpression(), !2130)
    #dbg_value(ptr %0, !2121, !DIExpression(), !2130)
    #dbg_value(ptr %1, !2122, !DIExpression(), !2130)
    #dbg_value(ptr %2, !2123, !DIExpression(), !2130)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !2131
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2132
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !2133
    #dbg_value(ptr addrspace(271) %6, !2126, !DIExpression(), !2130)
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !2134
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !2136
  br i1 %8, label %11, label %9, !dbg !2137

9:                                                ; preds = %3
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !2138
  tail call void @FlashShape_Draw(ptr noundef %10, ptr noundef %1, ptr noundef %2) #14, !dbg !2140
  br label %11, !dbg !2141

11:                                               ; preds = %9, %3
  %12 = icmp eq ptr addrspace(271) %6, null, !dbg !2142
  br i1 %12, label %280, label %13, !dbg !2144

13:                                               ; preds = %11
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 68, !dbg !2145
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2145
  %16 = and i32 %15, 2, !dbg !2146
  %17 = icmp eq i32 %16, 0, !dbg !2147
  br i1 %17, label %280, label %18, !dbg !2148

18:                                               ; preds = %13
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 72, !dbg !2149
  %p32fix.8 = addrspacecast ptr addrspace(271) %19 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(108) %4, ptr noundef nonnull align 4 dereferenceable(108) %p32fix.8, i64 108, i1 false), !dbg !2151, !DIAssignID !2152
    #dbg_assign(i1 poison, !2124, !DIExpression(), !2152, ptr %4, !DIExpression(), !2130)
  %20 = icmp eq ptr %1, null, !dbg !2153
  br i1 %20, label %237, label %21, !dbg !2155

21:                                               ; preds = %18
  %22 = load i32, ptr %1, align 4, !dbg !2156
  %23 = and i32 %22, 12288, !dbg !2158
  %24 = load i32, ptr %4, align 4, !dbg !2159
  %25 = or i32 %24, %23, !dbg !2160
  store i32 %25, ptr %4, align 4, !dbg !2161, !DIAssignID !2162
    #dbg_assign(i32 %25, !2124, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2162, ptr %4, !DIExpression(), !2130)
    #dbg_value(i32 0, !2127, !DIExpression(), !2130)
  %26 = getelementptr inbounds nuw i8, ptr %4, i64 48
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 48
    #dbg_value(i64 0, !2127, !DIExpression(), !2130)
  %28 = load float, ptr %27, align 4
  %29 = getelementptr inbounds nuw i8, ptr %1, i64 52
  %30 = load float, ptr %29, align 4
  %31 = getelementptr inbounds nuw i8, ptr %1, i64 56
  %32 = load float, ptr %31, align 4
    #dbg_value(i64 0, !2128, !DIExpression(), !2130)
  %33 = load float, ptr %26, align 4, !dbg !2163
  %34 = fmul float %33, %28, !dbg !2168
  %35 = getelementptr inbounds nuw i8, ptr %4, i64 60, !dbg !2169
  %36 = load float, ptr %35, align 4, !dbg !2169
  %37 = fmul float %36, %30, !dbg !2170
  %38 = fadd float %34, %37, !dbg !2171
  %39 = getelementptr inbounds nuw i8, ptr %4, i64 72, !dbg !2172
  %40 = load float, ptr %39, align 4, !dbg !2172
  %41 = fmul float %40, %32, !dbg !2173
  %42 = fadd float %38, %41, !dbg !2174
    #dbg_value(float %42, !2125, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2130)
    #dbg_value(i64 1, !2128, !DIExpression(), !2130)
  %43 = getelementptr inbounds nuw i8, ptr %4, i64 52, !dbg !2163
  %44 = load float, ptr %43, align 4, !dbg !2163
  %45 = fmul float %44, %28, !dbg !2168
  %46 = getelementptr inbounds nuw i8, ptr %4, i64 64, !dbg !2169
  %47 = load float, ptr %46, align 4, !dbg !2169
  %48 = fmul float %47, %30, !dbg !2170
  %49 = fadd float %45, %48, !dbg !2171
  %50 = getelementptr inbounds nuw i8, ptr %4, i64 76, !dbg !2172
  %51 = load float, ptr %50, align 4, !dbg !2172
  %52 = fmul float %51, %32, !dbg !2173
  %53 = fadd float %49, %52, !dbg !2175
    #dbg_value(float %53, !2125, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2130)
    #dbg_value(i64 2, !2128, !DIExpression(), !2130)
  %54 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !2163
  %55 = load float, ptr %54, align 4, !dbg !2163
  %56 = fmul float %55, %28, !dbg !2168
  %57 = getelementptr inbounds nuw i8, ptr %4, i64 68, !dbg !2169
  %58 = load float, ptr %57, align 4, !dbg !2169
  %59 = fmul float %58, %30, !dbg !2170
  %60 = fadd float %56, %59, !dbg !2171
  %61 = getelementptr inbounds nuw i8, ptr %4, i64 80, !dbg !2172
  %62 = load float, ptr %61, align 4, !dbg !2172
  %63 = fmul float %62, %32, !dbg !2173
  %64 = fadd float %60, %63, !dbg !2176
    #dbg_value(float %64, !2125, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2130)
    #dbg_value(i64 3, !2128, !DIExpression(), !2130)
    #dbg_value(i64 1, !2127, !DIExpression(), !2130)
  %65 = getelementptr inbounds nuw i8, ptr %1, i64 60
  %66 = load float, ptr %65, align 4
  %67 = getelementptr inbounds nuw i8, ptr %1, i64 64
  %68 = load float, ptr %67, align 4
  %69 = getelementptr inbounds nuw i8, ptr %1, i64 68
  %70 = load float, ptr %69, align 4
    #dbg_value(i64 0, !2128, !DIExpression(), !2130)
  %71 = fmul float %33, %66, !dbg !2168
  %72 = fmul float %36, %68, !dbg !2170
  %73 = fadd float %71, %72, !dbg !2171
  %74 = fmul float %40, %70, !dbg !2173
  %75 = fadd float %73, %74, !dbg !2177
    #dbg_value(float %75, !2125, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2130)
    #dbg_value(i64 1, !2128, !DIExpression(), !2130)
  %76 = fmul float %44, %66, !dbg !2168
  %77 = fmul float %47, %68, !dbg !2170
  %78 = fadd float %76, %77, !dbg !2171
  %79 = fmul float %51, %70, !dbg !2173
  %80 = fadd float %78, %79, !dbg !2178
    #dbg_value(float %80, !2125, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2130)
    #dbg_value(i64 2, !2128, !DIExpression(), !2130)
  %81 = fmul float %55, %66, !dbg !2168
  %82 = fmul float %58, %68, !dbg !2170
  %83 = fadd float %81, %82, !dbg !2171
  %84 = fmul float %62, %70, !dbg !2173
  %85 = fadd float %83, %84, !dbg !2179
    #dbg_value(float %85, !2125, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2130)
    #dbg_value(i64 3, !2128, !DIExpression(), !2130)
    #dbg_value(i64 2, !2127, !DIExpression(), !2130)
  %86 = getelementptr inbounds nuw i8, ptr %1, i64 72
  %87 = load float, ptr %86, align 4
  %88 = getelementptr inbounds nuw i8, ptr %1, i64 76
  %89 = load float, ptr %88, align 4
  %90 = getelementptr inbounds nuw i8, ptr %1, i64 80
  %91 = load float, ptr %90, align 4
    #dbg_value(i64 0, !2128, !DIExpression(), !2130)
  %92 = fmul float %33, %87, !dbg !2168
  %93 = fmul float %36, %89, !dbg !2170
  %94 = fadd float %92, %93, !dbg !2171
  %95 = fmul float %40, %91, !dbg !2173
  %96 = fadd float %94, %95, !dbg !2180
    #dbg_value(float %96, !2125, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2130)
    #dbg_value(i64 1, !2128, !DIExpression(), !2130)
  %97 = fmul float %44, %87, !dbg !2168
  %98 = fmul float %47, %89, !dbg !2170
  %99 = fadd float %97, %98, !dbg !2171
  %100 = fmul float %51, %91, !dbg !2173
  %101 = fadd float %99, %100, !dbg !2181
    #dbg_value(float %101, !2125, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2130)
    #dbg_value(i64 2, !2128, !DIExpression(), !2130)
  %102 = fmul float %55, %87, !dbg !2168
  %103 = fmul float %58, %89, !dbg !2170
  %104 = fadd float %102, %103, !dbg !2171
  %105 = fmul float %62, %91, !dbg !2173
  %106 = fadd float %104, %105, !dbg !2182
    #dbg_value(float %106, !2125, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2130)
    #dbg_value(i64 3, !2128, !DIExpression(), !2130)
    #dbg_value(i64 3, !2127, !DIExpression(), !2130)
  store float %42, ptr %26, align 4, !dbg !2183, !DIAssignID !2184
  store float %53, ptr %43, align 4, !dbg !2183, !DIAssignID !2185
  store float %64, ptr %54, align 4, !dbg !2183, !DIAssignID !2186
  store float %75, ptr %35, align 4, !dbg !2183, !DIAssignID !2187
  %107 = getelementptr inbounds nuw i8, ptr %4, i64 64, !dbg !2183
  store float %80, ptr %107, align 4, !dbg !2183, !DIAssignID !2188
  %108 = getelementptr inbounds nuw i8, ptr %4, i64 68, !dbg !2183
  store float %85, ptr %108, align 4, !dbg !2183, !DIAssignID !2189
  store float %96, ptr %39, align 4, !dbg !2183, !DIAssignID !2190
  %109 = getelementptr inbounds nuw i8, ptr %4, i64 76, !dbg !2183
  store float %101, ptr %109, align 4, !dbg !2183, !DIAssignID !2191
  %110 = getelementptr inbounds nuw i8, ptr %4, i64 80, !dbg !2183
  store float %106, ptr %110, align 4, !dbg !2183, !DIAssignID !2192
    #dbg_assign(float %42, !2124, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2184, ptr %26, !DIExpression(), !2130)
    #dbg_assign(float %53, !2124, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2185, ptr %43, !DIExpression(), !2130)
    #dbg_assign(float %64, !2124, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2186, ptr %54, !DIExpression(), !2130)
    #dbg_assign(float %75, !2124, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2187, ptr %35, !DIExpression(), !2130)
    #dbg_assign(float %80, !2124, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2188, ptr %107, !DIExpression(), !2130)
    #dbg_assign(float %85, !2124, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2189, ptr %108, !DIExpression(), !2130)
    #dbg_assign(float %96, !2124, !DIExpression(DW_OP_LLVM_fragment, 576, 32), !2190, ptr %39, !DIExpression(), !2130)
    #dbg_assign(float %101, !2124, !DIExpression(DW_OP_LLVM_fragment, 608, 32), !2191, ptr %109, !DIExpression(), !2130)
    #dbg_assign(float %106, !2124, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !2192, ptr %110, !DIExpression(), !2130)
  %111 = and i32 %22, 2, !dbg !2193
  %112 = icmp eq i32 %111, 0, !dbg !2195
  br i1 %112, label %122, label %113, !dbg !2196

113:                                              ; preds = %21
  %114 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !2197
  %115 = load float, ptr %114, align 4, !dbg !2197
  %116 = getelementptr inbounds nuw i8, ptr %4, i64 56, !dbg !2199
  %117 = fadd float %115, %64, !dbg !2200
  store float %117, ptr %116, align 4, !dbg !2201, !DIAssignID !2202
    #dbg_assign(float %117, !2124, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2202, ptr %116, !DIExpression(), !2130)
  %118 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !2203
  %119 = load float, ptr %118, align 4, !dbg !2203
  %120 = getelementptr inbounds nuw i8, ptr %4, i64 68, !dbg !2204
  %121 = fadd float %119, %85, !dbg !2205
  store float %121, ptr %120, align 4, !dbg !2206, !DIAssignID !2207
    #dbg_assign(float %121, !2124, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2207, ptr %120, !DIExpression(), !2130)
  br label %122, !dbg !2208

122:                                              ; preds = %21, %113
    #dbg_value(i32 0, !2127, !DIExpression(), !2130)
  %123 = getelementptr inbounds nuw i8, ptr %1, i64 84
  %124 = getelementptr inbounds nuw i8, ptr %4, i64 84
  %125 = getelementptr inbounds nuw i8, ptr %4, i64 100
  %126 = getelementptr inbounds nuw i8, ptr %1, i64 100
  %127 = and i32 %22, 32
  %128 = icmp eq i32 %127, 0
  %129 = getelementptr inbounds nuw i8, ptr %1, i64 24
  %130 = and i32 %22, 8
  %131 = icmp eq i32 %130, 0
  %132 = getelementptr inbounds nuw i8, ptr %1, i64 12
    #dbg_value(i64 0, !2127, !DIExpression(), !2130)
  %133 = load float, ptr %123, align 4, !dbg !2209
  %134 = load float, ptr %124, align 4, !dbg !2212
  %135 = fmul float %133, %134, !dbg !2213
  store float %135, ptr %124, align 4, !dbg !2214
  br i1 %128, label %139, label %136, !dbg !2215

136:                                              ; preds = %122
  %137 = load float, ptr %129, align 4, !dbg !2219
  %138 = fmul float %135, %137, !dbg !2221
  store float %138, ptr %124, align 4, !dbg !2222
  br label %139, !dbg !2223

139:                                              ; preds = %122, %136
  %140 = phi float [ %138, %136 ], [ %135, %122 ], !dbg !2224
  %141 = fcmp ogt float %140, 1.000000e+00, !dbg !2226
  br i1 %141, label %144, label %142, !dbg !2227

142:                                              ; preds = %139
  %143 = fcmp olt float %140, 0.000000e+00, !dbg !2228
  br i1 %143, label %144, label %146, !dbg !2230

144:                                              ; preds = %142, %139
  %145 = phi float [ 1.000000e+00, %139 ], [ 0.000000e+00, %142 ]
  store float %145, ptr %124, align 4, !dbg !2231
  br label %146, !dbg !2232

146:                                              ; preds = %144, %142
  %147 = load i16, ptr %125, align 4, !dbg !2232
  %148 = sext i16 %147 to i32, !dbg !2232
  %149 = load i16, ptr %126, align 2, !dbg !2234
  %150 = sext i16 %149 to i32, !dbg !2234
  %151 = add nsw i32 %150, %148, !dbg !2235
    #dbg_value(i32 %151, !2236, !DIExpression(), !2241)
  %152 = icmp sgt i32 %151, -1, !dbg !2243
  %153 = tail call i32 @llvm.umin.i32(i32 range(i32 -65536, 65535) %151, i32 255), !dbg !2245
  %154 = trunc nuw nsw i32 %153 to i16, !dbg !2245
  %155 = select i1 %152, i16 %154, i16 0, !dbg !2245
  store i16 %155, ptr %125, align 4, !dbg !2246
    #dbg_value(i64 1, !2127, !DIExpression(), !2130)
  %156 = getelementptr inbounds nuw i8, ptr %1, i64 88, !dbg !2209
  %157 = load float, ptr %156, align 4, !dbg !2209
  %158 = getelementptr inbounds nuw i8, ptr %4, i64 88, !dbg !2247
  %159 = load float, ptr %158, align 4, !dbg !2212
  %160 = fmul float %157, %159, !dbg !2248
  store float %160, ptr %158, align 4, !dbg !2249
  br i1 %128, label %164, label %161, !dbg !2250

161:                                              ; preds = %146
  %162 = load float, ptr %129, align 4, !dbg !2219
  %163 = fmul float %160, %162, !dbg !2251
  store float %163, ptr %158, align 4, !dbg !2252
  br label %164, !dbg !2223

164:                                              ; preds = %161, %146
  %165 = phi float [ %163, %161 ], [ %160, %146 ], !dbg !2224
  %166 = fcmp ogt float %165, 1.000000e+00, !dbg !2253
  br i1 %166, label %169, label %167, !dbg !2254

167:                                              ; preds = %164
  %168 = fcmp olt float %165, 0.000000e+00, !dbg !2255
  br i1 %168, label %169, label %171, !dbg !2256

169:                                              ; preds = %164, %167
  %170 = phi float [ 0.000000e+00, %167 ], [ 1.000000e+00, %164 ]
  store float %170, ptr %158, align 4, !dbg !2231
  br label %171, !dbg !2232

171:                                              ; preds = %169, %167
  %172 = getelementptr inbounds nuw i8, ptr %4, i64 102, !dbg !2232
  %173 = load i16, ptr %172, align 2, !dbg !2232
  %174 = sext i16 %173 to i32, !dbg !2232
  %175 = getelementptr inbounds nuw i8, ptr %1, i64 102, !dbg !2234
  %176 = load i16, ptr %175, align 2, !dbg !2234
  %177 = sext i16 %176 to i32, !dbg !2234
  %178 = add nsw i32 %177, %174, !dbg !2235
    #dbg_value(i32 %178, !2236, !DIExpression(), !2241)
  %179 = icmp sgt i32 %178, -1, !dbg !2257
  %180 = tail call i32 @llvm.umin.i32(i32 range(i32 -65536, 65535) %178, i32 255), !dbg !2258
  %181 = trunc nuw nsw i32 %180 to i16, !dbg !2258
  %182 = select i1 %179, i16 %181, i16 0, !dbg !2258
  store i16 %182, ptr %172, align 2, !dbg !2259
    #dbg_value(i64 2, !2127, !DIExpression(), !2130)
  %183 = getelementptr inbounds nuw i8, ptr %1, i64 92, !dbg !2209
  %184 = load float, ptr %183, align 4, !dbg !2209
  %185 = getelementptr inbounds nuw i8, ptr %4, i64 92, !dbg !2247
  %186 = load float, ptr %185, align 4, !dbg !2212
  %187 = fmul float %184, %186, !dbg !2260
  store float %187, ptr %185, align 4, !dbg !2261
  br i1 %128, label %191, label %188, !dbg !2262

188:                                              ; preds = %171
  %189 = load float, ptr %129, align 4, !dbg !2219
  %190 = fmul float %187, %189, !dbg !2263
  store float %190, ptr %185, align 4, !dbg !2264
  br label %191, !dbg !2223

191:                                              ; preds = %188, %171
  %192 = phi float [ %190, %188 ], [ %187, %171 ], !dbg !2224
  %193 = fcmp ogt float %192, 1.000000e+00, !dbg !2265
  br i1 %193, label %196, label %194, !dbg !2266

194:                                              ; preds = %191
  %195 = fcmp olt float %192, 0.000000e+00, !dbg !2267
  br i1 %195, label %196, label %198, !dbg !2268

196:                                              ; preds = %191, %194
  %197 = phi float [ 0.000000e+00, %194 ], [ 1.000000e+00, %191 ]
  store float %197, ptr %185, align 4, !dbg !2231
  br label %198, !dbg !2232

198:                                              ; preds = %196, %194
  %199 = getelementptr inbounds nuw i8, ptr %4, i64 104, !dbg !2232
  %200 = load i16, ptr %199, align 4, !dbg !2232
  %201 = sext i16 %200 to i32, !dbg !2232
  %202 = getelementptr inbounds nuw i8, ptr %1, i64 104, !dbg !2234
  %203 = load i16, ptr %202, align 2, !dbg !2234
  %204 = sext i16 %203 to i32, !dbg !2234
  %205 = add nsw i32 %204, %201, !dbg !2235
    #dbg_value(i32 %205, !2236, !DIExpression(), !2241)
  %206 = icmp sgt i32 %205, -1, !dbg !2269
  %207 = tail call i32 @llvm.umin.i32(i32 range(i32 -65536, 65535) %205, i32 255), !dbg !2270
  %208 = trunc nuw nsw i32 %207 to i16, !dbg !2270
  %209 = select i1 %206, i16 %208, i16 0, !dbg !2270
  store i16 %209, ptr %199, align 4, !dbg !2271
    #dbg_value(i64 3, !2127, !DIExpression(), !2130)
  %210 = getelementptr inbounds nuw i8, ptr %1, i64 96, !dbg !2209
  %211 = load float, ptr %210, align 4, !dbg !2209
  %212 = getelementptr inbounds nuw i8, ptr %4, i64 96, !dbg !2247
  %213 = load float, ptr %212, align 4, !dbg !2212
  %214 = fmul float %211, %213, !dbg !2272
  store float %214, ptr %212, align 4, !dbg !2273
  br i1 %131, label %218, label %215, !dbg !2274

215:                                              ; preds = %198
  %216 = load float, ptr %132, align 4, !dbg !2277
  %217 = fmul float %214, %216, !dbg !2279
  store float %217, ptr %212, align 4, !dbg !2280
  br label %218, !dbg !2281

218:                                              ; preds = %215, %198
  %219 = phi float [ %214, %198 ], [ %217, %215 ], !dbg !2224
  %220 = fcmp ogt float %219, 1.000000e+00, !dbg !2282
  br i1 %220, label %223, label %221, !dbg !2283

221:                                              ; preds = %218
  %222 = fcmp olt float %219, 0.000000e+00, !dbg !2284
  br i1 %222, label %223, label %225, !dbg !2285

223:                                              ; preds = %218, %221
  %224 = phi float [ 0.000000e+00, %221 ], [ 1.000000e+00, %218 ]
  store float %224, ptr %212, align 4, !dbg !2231
  br label %225, !dbg !2232

225:                                              ; preds = %223, %221
  %226 = getelementptr inbounds nuw i8, ptr %4, i64 106, !dbg !2232
  %227 = load i16, ptr %226, align 2, !dbg !2232
  %228 = sext i16 %227 to i32, !dbg !2232
  %229 = getelementptr inbounds nuw i8, ptr %1, i64 106, !dbg !2234
  %230 = load i16, ptr %229, align 2, !dbg !2234
  %231 = sext i16 %230 to i32, !dbg !2234
  %232 = add nsw i32 %231, %228, !dbg !2235
    #dbg_value(i32 %232, !2236, !DIExpression(), !2241)
  %233 = icmp sgt i32 %232, -1, !dbg !2286
  %234 = tail call i32 @llvm.umin.i32(i32 range(i32 -65536, 65535) %232, i32 255), !dbg !2287
  %235 = trunc nuw nsw i32 %234 to i16, !dbg !2287
  %236 = select i1 %233, i16 %235, i16 0, !dbg !2287
  store i16 %236, ptr %226, align 2, !dbg !2288
    #dbg_value(i64 4, !2127, !DIExpression(), !2130)
  br label %237, !dbg !2289

237:                                              ; preds = %225, %18
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 180, !dbg !2289
  %239 = load ptr addrspace(271), ptr addrspace(271) %238, align 4, !dbg !2289
  %240 = icmp eq ptr addrspace(271) %239, null, !dbg !2291
  br i1 %240, label %245, label %241, !dbg !2292

241:                                              ; preds = %237
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 188, !dbg !2293
  %243 = load ptr addrspace(271), ptr addrspace(271) %242, align 4, !dbg !2293
  %244 = addrspacecast ptr addrspace(271) %243 to ptr, !dbg !2295
  %p32fix.9 = addrspacecast ptr addrspace(271) %239 to ptr
  tail call void %p32fix.9(ptr noundef %244) #13, !dbg !2296
  br label %245, !dbg !2297

245:                                              ; preds = %241, %237
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 204, !dbg !2298
  %247 = addrspacecast ptr addrspace(271) %246 to ptr, !dbg !2299
    #dbg_value(ptr %247, !2094, !DIExpression(), !2300)
    #dbg_value(ptr %4, !2095, !DIExpression(), !2300)
    #dbg_value(i32 0, !2096, !DIExpression(), !2300)
  %248 = getelementptr inbounds nuw i8, ptr %247, i64 22
  %249 = load i16, ptr %248, align 2, !dbg !2302
  %250 = icmp eq i16 %249, 0, !dbg !2303
  br i1 %250, label %264, label %251, !dbg !2304

251:                                              ; preds = %245
  %252 = getelementptr inbounds nuw i8, ptr %247, i64 4
  br label %253, !dbg !2304

253:                                              ; preds = %251, %253
  %254 = phi i32 [ 0, %251 ], [ %260, %253 ]
    #dbg_value(i32 %254, !2096, !DIExpression(), !2300)
  %255 = load ptr addrspace(271), ptr %252, align 4, !dbg !2305
  %256 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %255, i32 %254, !dbg !2306
  %257 = addrspacecast ptr addrspace(271) %256 to ptr, !dbg !2307
  %258 = load ptr addrspace(271), ptr %247, align 4, !dbg !2308
  %259 = addrspacecast ptr addrspace(271) %258 to ptr, !dbg !2309
  call void @FlashSlot_Draw(ptr noundef %257, ptr noundef nonnull %4, ptr noundef %259) #14, !dbg !2310
  %260 = add nuw nsw i32 %254, 1, !dbg !2311
    #dbg_value(i32 %260, !2096, !DIExpression(), !2300)
  %261 = load i16, ptr %248, align 2, !dbg !2302
  %262 = zext i16 %261 to i32, !dbg !2312
  %263 = icmp samesign ult i32 %260, %262, !dbg !2313
  br i1 %263, label %253, label %264, !dbg !2314, !llvm.loop !2315

264:                                              ; preds = %253, %245
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 196, !dbg !2318
  %266 = load ptr addrspace(271), ptr addrspace(271) %265, align 4, !dbg !2318
  %267 = icmp eq ptr addrspace(271) %266, null, !dbg !2320
  br i1 %267, label %272, label %268, !dbg !2321

268:                                              ; preds = %264
  %269 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 200, !dbg !2322
  %270 = load ptr addrspace(271), ptr addrspace(271) %269, align 4, !dbg !2322
  %271 = addrspacecast ptr addrspace(271) %270 to ptr, !dbg !2324
  %p32fix.10 = addrspacecast ptr addrspace(271) %266 to ptr
  call void %p32fix.10(ptr noundef %271, ptr noundef nonnull %4) #13, !dbg !2325
  br label %272, !dbg !2326

272:                                              ; preds = %268, %264
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 184, !dbg !2327
  %274 = load ptr addrspace(271), ptr addrspace(271) %273, align 4, !dbg !2327
  %275 = icmp eq ptr addrspace(271) %274, null, !dbg !2329
  br i1 %275, label %280, label %276, !dbg !2330

276:                                              ; preds = %272
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 192, !dbg !2331
  %278 = load ptr addrspace(271), ptr addrspace(271) %277, align 4, !dbg !2331
  %279 = addrspacecast ptr addrspace(271) %278 to ptr, !dbg !2333
  %p32fix.11 = addrspacecast ptr addrspace(271) %274 to ptr
  call void %p32fix.11(ptr noundef %279) #13, !dbg !2334
  br label %280, !dbg !2335

280:                                              ; preds = %272, %276, %13, %11
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !2336
  ret void, !dbg !2337
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_GotoLabel(ptr noundef captures(none) %0, ptr noundef %1, i8 noundef %2) local_unnamed_addr #2 !dbg !2338 {
    #dbg_value(ptr %0, !2342, !DIExpression(), !2346)
    #dbg_value(ptr %1, !2343, !DIExpression(), !2346)
    #dbg_value(i8 %2, !2344, !DIExpression(), !2346)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2347
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !2347
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !2348
  %7 = tail call i32 @Flash_FindName(ptr noundef %6, ptr noundef %1) #13, !dbg !2349
    #dbg_value(i32 %7, !2345, !DIExpression(), !2346)
  %8 = icmp sgt i32 %7, -1, !dbg !2350
  br i1 %8, label %9, label %19, !dbg !2352

9:                                                ; preds = %3
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2353
  %11 = load i32, ptr %10, align 4, !dbg !2355
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2356
  store i32 %11, ptr %12, align 4, !dbg !2357
  store i32 %7, ptr %10, align 4, !dbg !2358
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 21, !dbg !2359
  %14 = load i8, ptr %13, align 1, !dbg !2360
  %15 = or i8 %14, 4, !dbg !2361
  store i8 %15, ptr %13, align 1, !dbg !2362
  %16 = icmp eq i8 %2, 0, !dbg !2363
  br i1 %16, label %17, label %19, !dbg !2365

17:                                               ; preds = %9
  %18 = or i8 %14, 20, !dbg !2366
  store i8 %18, ptr %13, align 1, !dbg !2368
  br label %19, !dbg !2369

19:                                               ; preds = %9, %17, %3
  ret void, !dbg !2370
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashTl_StepFrames(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !2371 {
    #dbg_value(ptr %0, !2373, !DIExpression(), !2376)
    #dbg_value(i32 %1, !2374, !DIExpression(), !2376)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2377
  %4 = load i32, ptr %3, align 4, !dbg !2377
  %5 = add i32 %4, %1, !dbg !2378
    #dbg_value(i32 %5, !2375, !DIExpression(), !2376)
  %6 = icmp sgt i32 %5, -1, !dbg !2379
  br i1 %6, label %7, label %20, !dbg !2381

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2382
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !2382
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !2383
  %11 = tail call ptr @Flash_SkipNamed(ptr noundef %10, i32 noundef %5) #13, !dbg !2384
  %12 = icmp eq ptr %11, null, !dbg !2385
  br i1 %12, label %20, label %13, !dbg !2386

13:                                               ; preds = %7
  store i32 %5, ptr %3, align 4, !dbg !2387
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 21, !dbg !2389
  %15 = load i8, ptr %14, align 1, !dbg !2390
  %16 = or i8 %15, 1, !dbg !2391
  store i8 %16, ptr %14, align 1, !dbg !2392
  %17 = icmp eq i32 %1, 1, !dbg !2393
  br i1 %17, label %20, label %18, !dbg !2395

18:                                               ; preds = %13
  %19 = or i8 %15, 5, !dbg !2396
  store i8 %19, ptr %14, align 1, !dbg !2398
  br label %20, !dbg !2399

20:                                               ; preds = %13, %18, %7, %2
  ret void, !dbg !2400
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @FlashShape_Create(ptr noundef readonly captures(none) %0, i16 noundef %1, ptr noundef readonly captures(address_is_null) %2, ptr noundef readonly captures(address_is_null) %3) local_unnamed_addr #2 !dbg !705 {
    #dbg_value(ptr %0, !704, !DIExpression(), !2401)
    #dbg_value(i16 %1, !710, !DIExpression(), !2401)
    #dbg_value(ptr %2, !711, !DIExpression(), !2401)
    #dbg_value(ptr %3, !712, !DIExpression(), !2401)
    #dbg_value(ptr %0, !716, !DIExpression(), !2402)
    #dbg_value(ptr addrspace(271) poison, !722, !DIExpression(), !2402)
    #dbg_value(i32 0, !721, !DIExpression(), !2402)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %6 = load i32, ptr %5, align 4
  %7 = icmp eq i32 %6, 0, !dbg !2404
  br i1 %7, label %22, label %8, !dbg !2405

8:                                                ; preds = %4
  %9 = load ptr addrspace(271), ptr %0, align 4, !dbg !2406
    #dbg_value(ptr addrspace(271) %9, !722, !DIExpression(), !2402)
  br label %10, !dbg !2407

10:                                               ; preds = %18, %8
  %11 = phi ptr addrspace(271) [ %20, %18 ], [ %9, %8 ]
  %12 = phi i32 [ %19, %18 ], [ 0, %8 ]
    #dbg_value(ptr addrspace(271) %11, !722, !DIExpression(), !2402)
    #dbg_value(i32 %12, !721, !DIExpression(), !2402)
  %13 = load i16, ptr addrspace(271) %11, align 4, !dbg !2408
  %14 = icmp eq i16 %13, 0, !dbg !2409
  br i1 %14, label %15, label %18, !dbg !2410

15:                                               ; preds = %10
  %16 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2411
  %17 = tail call ptr @memset(ptr noundef %16, i32 noundef 0, i32 noundef 64) #13, !dbg !2412
  br label %22, !dbg !2413

18:                                               ; preds = %10
  %19 = add nuw i32 %12, 1, !dbg !2414
    #dbg_value(i32 %19, !721, !DIExpression(), !2402)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 64, !dbg !2415
    #dbg_value(ptr addrspace(271) %20, !722, !DIExpression(), !2402)
  %21 = icmp eq i32 %19, %6, !dbg !2416
  br i1 %21, label %22, label %10, !dbg !2417, !llvm.loop !2418

22:                                               ; preds = %18, %4, %15
  %23 = phi ptr [ %16, %15 ], [ null, %4 ], [ null, %18 ], !dbg !2402
  %24 = addrspacecast ptr %23 to ptr addrspace(271), !dbg !2420
    #dbg_value(ptr addrspace(271) %24, !713, !DIExpression(), !2401)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !2421
  br i1 %25, label %46, label %26, !dbg !2422

26:                                               ; preds = %22
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 2, !dbg !2423
  store i16 %1, ptr addrspace(271) %27, align 2, !dbg !2424
  store i16 1, ptr addrspace(271) %24, align 4, !dbg !2425
  %28 = icmp eq ptr %2, null, !dbg !2426
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 4, !dbg !2427
  br i1 %28, label %31, label %30, !dbg !2428

30:                                               ; preds = %26
  %p32fix.12 = addrspacecast ptr addrspace(271) %29 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %p32fix.12, ptr noundef nonnull align 4 dereferenceable(36) %2, i64 36, i1 false), !dbg !2429
  br label %33, !dbg !2430

31:                                               ; preds = %26
  %32 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !2431
  tail call void @Flash_MtxIdentity(ptr noundef %32) #13, !dbg !2432
  br label %33

33:                                               ; preds = %31, %30
  %34 = icmp eq ptr %3, null, !dbg !2433
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 40, !dbg !2434
  br i1 %34, label %37, label %36, !dbg !2435

36:                                               ; preds = %33
  %p32fix.13 = addrspacecast ptr addrspace(271) %35 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %p32fix.13, ptr noundef nonnull align 4 dereferenceable(24) %3, i64 24, i1 false), !dbg !2436
  br label %46, !dbg !2437

37:                                               ; preds = %33
  %38 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !2438
    #dbg_value(ptr %38, !328, !DIExpression(), !2439)
    #dbg_value(i32 0, !329, !DIExpression(), !2439)
  %39 = getelementptr inbounds nuw i8, ptr %38, i64 16
    #dbg_value(i64 0, !329, !DIExpression(), !2439)
  store float 1.000000e+00, ptr %38, align 4, !dbg !2441
  store i16 0, ptr %39, align 4, !dbg !2442
    #dbg_value(i64 1, !329, !DIExpression(), !2439)
  %40 = getelementptr inbounds nuw i8, ptr %38, i64 4, !dbg !2443
  store float 1.000000e+00, ptr %40, align 4, !dbg !2444
  %41 = getelementptr inbounds nuw i8, ptr %38, i64 18, !dbg !2445
  store i16 0, ptr %41, align 2, !dbg !2446
    #dbg_value(i64 2, !329, !DIExpression(), !2439)
  %42 = getelementptr inbounds nuw i8, ptr %38, i64 8, !dbg !2443
  store float 1.000000e+00, ptr %42, align 4, !dbg !2447
  %43 = getelementptr inbounds nuw i8, ptr %38, i64 20, !dbg !2445
  store i16 0, ptr %43, align 4, !dbg !2448
    #dbg_value(i64 3, !329, !DIExpression(), !2439)
  %44 = getelementptr inbounds nuw i8, ptr %38, i64 12, !dbg !2443
  store float 1.000000e+00, ptr %44, align 4, !dbg !2449
  %45 = getelementptr inbounds nuw i8, ptr %38, i64 22, !dbg !2445
  store i16 0, ptr %45, align 2, !dbg !2450
    #dbg_value(i64 4, !329, !DIExpression(), !2439)
  br label %46

46:                                               ; preds = %36, %37, %22
  %47 = phi ptr [ null, %22 ], [ %23, %37 ], [ %23, %36 ], !dbg !2401
  ret ptr %47, !dbg !2451
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @FlashClip_Start(ptr noundef readonly captures(none) %0, i16 noundef %1, ptr noundef %2, ptr noundef readonly captures(address_is_null) %3, ptr noundef readonly captures(address_is_null) %4) local_unnamed_addr #2 !dbg !2452 {
    #dbg_value(ptr %0, !2456, !DIExpression(), !2467)
    #dbg_value(i16 %1, !2457, !DIExpression(), !2467)
    #dbg_value(ptr %2, !2458, !DIExpression(), !2467)
    #dbg_value(ptr %3, !2459, !DIExpression(), !2467)
    #dbg_value(ptr %4, !2460, !DIExpression(), !2467)
    #dbg_value(ptr %0, !2468, !DIExpression(), !2476)
    #dbg_value(i16 %1, !2473, !DIExpression(), !2476)
    #dbg_value(ptr addrspace(271) poison, !2475, !DIExpression(), !2476)
    #dbg_value(i32 0, !2474, !DIExpression(), !2476)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %7 = load i32, ptr %6, align 4
  %8 = icmp eq i32 %7, 0, !dbg !2478
  br i1 %8, label %28, label %9, !dbg !2480

9:                                                ; preds = %5
  %10 = load ptr addrspace(271), ptr %0, align 4, !dbg !2481
    #dbg_value(ptr addrspace(271) %10, !2475, !DIExpression(), !2476)
  br label %11, !dbg !2482

11:                                               ; preds = %24, %9
  %12 = phi ptr addrspace(271) [ %26, %24 ], [ %10, %9 ]
  %13 = phi i32 [ %25, %24 ], [ 0, %9 ]
    #dbg_value(ptr addrspace(271) %12, !2475, !DIExpression(), !2476)
    #dbg_value(i32 %13, !2474, !DIExpression(), !2476)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 68, !dbg !2483
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !2483
  %16 = and i32 %15, 1, !dbg !2486
  %17 = icmp eq i32 %16, 0, !dbg !2487
  br i1 %17, label %18, label %24, !dbg !2488

18:                                               ; preds = %11
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 64, !dbg !2489
  %20 = load i16, ptr addrspace(271) %19, align 4, !dbg !2489
  %21 = icmp eq i16 %20, %1, !dbg !2490
  br i1 %21, label %22, label %24, !dbg !2491

22:                                               ; preds = %18
  %23 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !2492
  br label %28, !dbg !2494

24:                                               ; preds = %18, %11
  %25 = add nuw i32 %13, 1, !dbg !2495
    #dbg_value(i32 %25, !2474, !DIExpression(), !2476)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 228, !dbg !2496
    #dbg_value(ptr addrspace(271) %26, !2475, !DIExpression(), !2476)
  %27 = icmp eq i32 %25, %7, !dbg !2497
  br i1 %27, label %28, label %11, !dbg !2498, !llvm.loop !2499

28:                                               ; preds = %24, %5, %22
  %29 = phi ptr [ %23, %22 ], [ null, %5 ], [ null, %24 ], !dbg !2476
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !2501
    #dbg_value(ptr addrspace(271) %30, !2461, !DIExpression(), !2467)
  %31 = icmp eq ptr addrspace(271) %30, null, !dbg !2502
  br i1 %31, label %75, label %32, !dbg !2504

32:                                               ; preds = %28
  %33 = tail call ptr @memset(ptr noundef %29, i32 noundef 0, i32 noundef 64) #13, !dbg !2505
  %34 = tail call i32 @strlen(ptr noundef %2) #13, !dbg !2506
    #dbg_value(i32 %34, !2462, !DIExpression(), !2507)
    #dbg_value(ptr %2, !2464, !DIExpression(), !2507)
    #dbg_value(ptr addrspace(271) %30, !2465, !DIExpression(), !2507)
  %35 = tail call ptr @memcpy(ptr noundef %29, ptr noundef %2, i32 noundef %34) #13, !dbg !2508
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 68, !dbg !2509
  %37 = load i32, ptr addrspace(271) %36, align 4, !dbg !2510
  %38 = or i32 %37, 3, !dbg !2511
  store i32 %38, ptr addrspace(271) %36, align 4, !dbg !2512
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 72, !dbg !2513
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !2514
  %41 = tail call ptr @memset(ptr noundef %40, i32 noundef 0, i32 noundef 108) #13, !dbg !2515
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 84, !dbg !2516
  store float 1.000000e+00, ptr addrspace(271) %42, align 4, !dbg !2517
  %43 = icmp eq ptr %3, null, !dbg !2518
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 120, !dbg !2520
  br i1 %43, label %46, label %45, !dbg !2521

45:                                               ; preds = %32
  %p32fix.14 = addrspacecast ptr addrspace(271) %44 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %p32fix.14, ptr noundef nonnull align 4 dereferenceable(36) %3, i64 36, i1 false), !dbg !2522
  br label %48, !dbg !2524

46:                                               ; preds = %32
  %47 = addrspacecast ptr addrspace(271) %44 to ptr, !dbg !2525
  tail call void @Flash_MtxIdentity(ptr noundef %47) #13, !dbg !2527
  br label %48

48:                                               ; preds = %46, %45
  %49 = icmp eq ptr %4, null, !dbg !2528
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 156, !dbg !2530
  br i1 %49, label %52, label %51, !dbg !2531

51:                                               ; preds = %48
  %p32fix.15 = addrspacecast ptr addrspace(271) %50 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %p32fix.15, ptr noundef nonnull align 4 dereferenceable(24) %4, i64 24, i1 false), !dbg !2532
  br label %61, !dbg !2534

52:                                               ; preds = %48
  %53 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !2535
    #dbg_value(ptr %53, !328, !DIExpression(), !2537)
    #dbg_value(i32 0, !329, !DIExpression(), !2537)
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 16
    #dbg_value(i64 0, !329, !DIExpression(), !2537)
  store float 1.000000e+00, ptr %53, align 4, !dbg !2539
  store i16 0, ptr %54, align 4, !dbg !2540
    #dbg_value(i64 1, !329, !DIExpression(), !2537)
  %55 = getelementptr inbounds nuw i8, ptr %53, i64 4, !dbg !2541
  store float 1.000000e+00, ptr %55, align 4, !dbg !2542
  %56 = getelementptr inbounds nuw i8, ptr %53, i64 18, !dbg !2543
  store i16 0, ptr %56, align 2, !dbg !2544
    #dbg_value(i64 2, !329, !DIExpression(), !2537)
  %57 = getelementptr inbounds nuw i8, ptr %53, i64 8, !dbg !2541
  store float 1.000000e+00, ptr %57, align 4, !dbg !2545
  %58 = getelementptr inbounds nuw i8, ptr %53, i64 20, !dbg !2543
  store i16 0, ptr %58, align 4, !dbg !2546
    #dbg_value(i64 3, !329, !DIExpression(), !2537)
  %59 = getelementptr inbounds nuw i8, ptr %53, i64 12, !dbg !2541
  store float 1.000000e+00, ptr %59, align 4, !dbg !2547
  %60 = getelementptr inbounds nuw i8, ptr %53, i64 22, !dbg !2543
  store i16 0, ptr %60, align 2, !dbg !2548
    #dbg_value(i64 4, !329, !DIExpression(), !2537)
  br label %61

61:                                               ; preds = %52, %51
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 180, !dbg !2549
  store ptr addrspace(271) null, ptr addrspace(271) %62, align 4, !dbg !2550
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 184, !dbg !2551
  store ptr addrspace(271) null, ptr addrspace(271) %63, align 4, !dbg !2552
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 188, !dbg !2553
  store ptr addrspace(271) null, ptr addrspace(271) %64, align 4, !dbg !2554
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 192, !dbg !2555
  store ptr addrspace(271) null, ptr addrspace(271) %65, align 4, !dbg !2556
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 225, !dbg !2557
  %67 = load i8, ptr addrspace(271) %66, align 1, !dbg !2558
  %68 = or i8 %67, 1, !dbg !2559
  store i8 %68, ptr addrspace(271) %66, align 1, !dbg !2560
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 220, !dbg !2561
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !2561
  %71 = icmp eq i32 %70, 0, !dbg !2563
  br i1 %71, label %75, label %72, !dbg !2564

72:                                               ; preds = %61
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 216, !dbg !2565
  store i32 %70, ptr addrspace(271) %73, align 4, !dbg !2567
  %74 = or i8 %67, 5, !dbg !2568
  store i8 %74, ptr addrspace(271) %66, align 1, !dbg !2569
  store i32 0, ptr addrspace(271) %69, align 4, !dbg !2570
  br label %75, !dbg !2571

75:                                               ; preds = %61, %72, %28
  %76 = phi ptr [ null, %28 ], [ %29, %72 ], [ %29, %61 ], !dbg !2467
  ret ptr %76, !dbg !2572
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @FlashShape_Set(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(address_is_null) %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #5 !dbg !1016 {
    #dbg_value(ptr %0, !1015, !DIExpression(), !2573)
    #dbg_value(ptr %1, !1020, !DIExpression(), !2573)
    #dbg_value(ptr %2, !1021, !DIExpression(), !2573)
  %4 = icmp eq ptr %1, null, !dbg !2574
  br i1 %4, label %7, label %5, !dbg !2575

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !2576
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %6, ptr noundef nonnull align 4 dereferenceable(36) %1, i64 36, i1 false), !dbg !2577
  br label %7, !dbg !2578

7:                                                ; preds = %5, %3
  %8 = icmp eq ptr %2, null, !dbg !2579
  br i1 %8, label %11, label %9, !dbg !2580

9:                                                ; preds = %7
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !2581
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %10, ptr noundef nonnull align 4 dereferenceable(24) %2, i64 24, i1 false), !dbg !2582
  br label %11, !dbg !2583

11:                                               ; preds = %9, %7
  ret void, !dbg !2584
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @FlashClip_Set(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(address_is_null) %1, ptr noundef readonly captures(address_is_null) %2) local_unnamed_addr #5 !dbg !1045 {
    #dbg_value(ptr %0, !1044, !DIExpression(), !2585)
    #dbg_value(ptr %1, !1050, !DIExpression(), !2585)
    #dbg_value(ptr %2, !1051, !DIExpression(), !2585)
  %4 = icmp eq ptr %1, null, !dbg !2586
  br i1 %4, label %7, label %5, !dbg !2587

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !2588
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(36) %6, ptr noundef nonnull align 4 dereferenceable(36) %1, i64 36, i1 false), !dbg !2589
  br label %7, !dbg !2590

7:                                                ; preds = %5, %3
  %8 = icmp eq ptr %2, null, !dbg !2591
  br i1 %8, label %11, label %9, !dbg !2592

9:                                                ; preds = %7
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 156, !dbg !2593
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %10, ptr noundef nonnull align 4 dereferenceable(24) %2, i64 24, i1 false), !dbg !2594
  br label %11, !dbg !2595

11:                                               ; preds = %9, %7
  ret void, !dbg !2596
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashShape_Draw(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(address_is_null) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #2 !dbg !2597 {
  %4 = alloca %struct.FlashQuad, align 4, !DIAssignID !2642
  %5 = alloca %struct.FlashShapeQuad, align 4, !DIAssignID !2643
    #dbg_assign(i1 poison, !2604, !DIExpression(), !2643, ptr %5, !DIExpression(), !2644)
  %6 = alloca %struct.FlashQuad, align 4, !DIAssignID !2645
    #dbg_assign(i1 poison, !2615, !DIExpression(), !2645, ptr %6, !DIExpression(), !2644)
  %7 = alloca i16, align 2, !DIAssignID !2646
    #dbg_assign(i1 poison, !2626, !DIExpression(), !2646, ptr %7, !DIExpression(), !2644)
  %8 = alloca i16, align 2, !DIAssignID !2647
    #dbg_assign(i1 poison, !2627, !DIExpression(), !2647, ptr %8, !DIExpression(), !2644)
  %9 = alloca i16, align 2, !DIAssignID !2648
    #dbg_assign(i1 poison, !2628, !DIExpression(), !2648, ptr %9, !DIExpression(), !2644)
  %10 = alloca %struct.FlashProp, align 4, !DIAssignID !2649
    #dbg_assign(i1 poison, !2638, !DIExpression(), !2649, ptr %10, !DIExpression(), !2650)
    #dbg_value(ptr %0, !2601, !DIExpression(), !2644)
    #dbg_value(ptr %1, !2602, !DIExpression(), !2644)
    #dbg_value(ptr %2, !2603, !DIExpression(), !2644)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !2651
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #12, !dbg !2652
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #12, !dbg !2653
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #12, !dbg !2654
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #12, !dbg !2655
  %11 = load ptr addrspace(271), ptr %2, align 4, !dbg !2656
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !2657
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 2, !dbg !2658
  %14 = load i16, ptr %13, align 2, !dbg !2658
  %15 = tail call ptr @Flash_GetRecord(ptr noundef %12, i8 noundef 4, i16 noundef %14) #13, !dbg !2659
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !2660
    #dbg_value(ptr addrspace(271) %16, !2629, !DIExpression(), !2644)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 8, !dbg !2661
  %18 = addrspacecast ptr addrspace(271) %17 to ptr, !dbg !2662
  %19 = call ptr @memcpy(ptr noundef nonnull %7, ptr noundef %18, i32 noundef 2) #13, !dbg !2663
    #dbg_value(i32 0, !2632, !DIExpression(), !2644)
  %20 = load i16, ptr %7, align 2, !dbg !2664
  %21 = icmp eq i16 %20, 0, !dbg !2665
  br i1 %21, label %207, label %22, !dbg !2666

22:                                               ; preds = %3
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 10
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %25 = getelementptr inbounds nuw i8, ptr %6, i64 36
  %26 = getelementptr inbounds nuw i8, ptr %6, i64 40
  %27 = getelementptr inbounds nuw i8, ptr %6, i64 52
  %28 = getelementptr inbounds nuw i8, ptr %6, i64 44
  %29 = getelementptr inbounds nuw i8, ptr %6, i64 48
  %30 = getelementptr inbounds nuw i8, ptr %5, i64 8
  %31 = getelementptr inbounds nuw i8, ptr %6, i64 4
  %32 = getelementptr inbounds nuw i8, ptr %6, i64 20
  %33 = getelementptr inbounds nuw i8, ptr %5, i64 12
  %34 = getelementptr inbounds nuw i8, ptr %6, i64 28
  %35 = getelementptr inbounds nuw i8, ptr %5, i64 16
  %36 = getelementptr inbounds nuw i8, ptr %6, i64 12
  %37 = getelementptr inbounds nuw i8, ptr %6, i64 16
  %38 = getelementptr inbounds nuw i8, ptr %5, i64 20
  %39 = getelementptr inbounds nuw i8, ptr %6, i64 32
  %40 = getelementptr inbounds nuw i8, ptr %6, i64 8
  %41 = getelementptr inbounds nuw i8, ptr %6, i64 24
  %42 = getelementptr inbounds nuw i8, ptr %5, i64 4
  %43 = getelementptr inbounds nuw i8, ptr %6, i64 56
  %44 = getelementptr inbounds nuw i8, ptr %6, i64 60
  %45 = getelementptr inbounds nuw i8, ptr %6, i64 64
  %46 = getelementptr inbounds nuw i8, ptr %6, i64 68
  %47 = icmp eq ptr %1, null
  %48 = getelementptr inbounds nuw i8, ptr %1, i64 28
  %49 = getelementptr inbounds nuw i8, ptr %1, i64 44
  %50 = getelementptr inbounds nuw i8, ptr %10, i64 28
  %51 = getelementptr inbounds nuw i8, ptr %10, i64 44
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 40
  %54 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 36
  %56 = getelementptr inbounds nuw i8, ptr %1, i64 40
  %57 = getelementptr inbounds nuw i8, ptr %1, i64 32
  %58 = getelementptr inbounds nuw i8, ptr %4, i64 36
  %59 = getelementptr inbounds nuw i8, ptr %4, i64 44
  %60 = getelementptr inbounds nuw i8, ptr %4, i64 40
  %61 = getelementptr inbounds nuw i8, ptr %4, i64 48
  %62 = getelementptr inbounds nuw i8, ptr %4, i64 52
  %63 = getelementptr inbounds nuw i8, ptr %4, i64 4
  %64 = getelementptr inbounds nuw i8, ptr %4, i64 12
  %65 = getelementptr inbounds nuw i8, ptr %4, i64 20
  %66 = getelementptr inbounds nuw i8, ptr %4, i64 28
  %67 = getelementptr inbounds nuw i8, ptr %4, i64 16
  %68 = getelementptr inbounds nuw i8, ptr %4, i64 8
  %69 = getelementptr inbounds nuw i8, ptr %4, i64 24
  %70 = getelementptr inbounds nuw i8, ptr %4, i64 32
  br label %71, !dbg !2666

71:                                               ; preds = %22, %202
  %72 = phi i32 [ 0, %22 ], [ %203, %202 ]
    #dbg_value(i32 %72, !2632, !DIExpression(), !2644)
    #dbg_value(ptr addrspace(271) poison, !2635, !DIExpression(), !2667)
    #dbg_value(ptr addrspace(271) poison, !2633, !DIExpression(), !2644)
    #dbg_value(ptr addrspace(271) null, !2631, !DIExpression(), !2644)
  %73 = call ptr @memset(ptr noundef nonnull %6, i32 noundef 0, i32 noundef 72) #13, !dbg !2668
  %74 = call ptr @memset(ptr noundef nonnull %5, i32 noundef 0, i32 noundef 24) #13, !dbg !2669
  %75 = mul nuw nsw i32 %72, 24, !dbg !2670
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 %75, !dbg !2671
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !2672
  %78 = call ptr @memcpy(ptr noundef nonnull %5, ptr noundef %77, i32 noundef 24) #13, !dbg !2673
  %79 = load i16, ptr %5, align 4, !dbg !2674
  %80 = icmp sgt i16 %79, -1, !dbg !2676
  br i1 %80, label %81, label %103, !dbg !2677

81:                                               ; preds = %71
  %82 = load ptr addrspace(271), ptr %2, align 4, !dbg !2678
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !2680
  %84 = call ptr @Flash_GetRecord(ptr noundef %83, i8 noundef 3, i16 noundef %79) #13, !dbg !2681
    #dbg_value(ptr addrspace(271) poison, !2630, !DIExpression(), !2644)
  %85 = load ptr addrspace(271), ptr %24, align 4, !dbg !2682
  %86 = load i16, ptr %5, align 4, !dbg !2683
  %87 = sext i16 %86 to i32, !dbg !2684
  %88 = getelementptr inbounds ptr addrspace(271), ptr addrspace(271) %85, i32 %87, !dbg !2684
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !2685
    #dbg_value(ptr addrspace(271) %89, !2631, !DIExpression(), !2644)
  %90 = icmp eq ptr addrspace(271) %89, null, !dbg !2686
  br i1 %90, label %202, label %91, !dbg !2688

91:                                               ; preds = %81
  %92 = addrspacecast ptr %84 to ptr addrspace(271), !dbg !2689
    #dbg_value(ptr addrspace(271) %92, !2630, !DIExpression(), !2644)
  store i32 0, ptr %26, align 4, !dbg !2690, !DIAssignID !2691
    #dbg_assign(i32 0, !2615, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2691, ptr %26, !DIExpression(), !2644)
  store i32 0, ptr %25, align 4, !dbg !2692, !DIAssignID !2693
    #dbg_assign(i32 0, !2615, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2693, ptr %25, !DIExpression(), !2644)
  store i32 0, ptr %27, align 4, !dbg !2694, !DIAssignID !2695
    #dbg_assign(i32 0, !2615, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2695, ptr %27, !DIExpression(), !2644)
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 8, !dbg !2696
  %94 = addrspacecast ptr addrspace(271) %93 to ptr, !dbg !2697
  %95 = call ptr @memcpy(ptr noundef nonnull %8, ptr noundef %94, i32 noundef 2) #13, !dbg !2698
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 10, !dbg !2699
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !2700
  %98 = call ptr @memcpy(ptr noundef nonnull %9, ptr noundef %97, i32 noundef 2) #13, !dbg !2701
  %99 = load i16, ptr %8, align 2, !dbg !2702
  %100 = zext i16 %99 to i32, !dbg !2703
  store i32 %100, ptr %28, align 4, !dbg !2704, !DIAssignID !2705
    #dbg_assign(i32 %100, !2615, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2705, ptr %28, !DIExpression(), !2644)
  %101 = load i16, ptr %9, align 2, !dbg !2706
  %102 = zext i16 %101 to i32, !dbg !2707
  store i32 %102, ptr %29, align 4, !dbg !2708, !DIAssignID !2709
    #dbg_assign(i32 %102, !2615, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2709, ptr %29, !DIExpression(), !2644)
  br label %103, !dbg !2710

103:                                              ; preds = %91, %71
  %104 = phi ptr addrspace(271) [ %89, %91 ], [ null, %71 ], !dbg !2667
    #dbg_value(ptr addrspace(271) %104, !2631, !DIExpression(), !2644)
  %105 = load i32, ptr %30, align 4, !dbg !2711
  %106 = sitofp i32 %105 to float, !dbg !2712
  store float %106, ptr %32, align 4, !dbg !2713, !DIAssignID !2714
    #dbg_assign(float %106, !2615, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !2714, ptr %32, !DIExpression(), !2644)
  %107 = load i32, ptr %33, align 4, !dbg !2715
  %108 = sitofp i32 %107 to float, !dbg !2716
  store float %108, ptr %34, align 4, !dbg !2717, !DIAssignID !2718
    #dbg_assign(float %108, !2615, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2718, ptr %34, !DIExpression(), !2644)
  %109 = load i32, ptr %35, align 4, !dbg !2719
  %110 = sitofp i32 %109 to float, !dbg !2720
  store float %110, ptr %37, align 4, !dbg !2721, !DIAssignID !2722
    #dbg_assign(float %110, !2615, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !2722, ptr %37, !DIExpression(), !2644)
  %111 = load i32, ptr %38, align 4, !dbg !2723
  %112 = sitofp i32 %111 to float, !dbg !2724
  store float %112, ptr %39, align 4, !dbg !2725, !DIAssignID !2726
    #dbg_assign(float %112, !2615, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !2726, ptr %39, !DIExpression(), !2644)
  store float %106, ptr %31, align 4, !dbg !2727, !DIAssignID !2728
    #dbg_assign(float %106, !2615, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2728, ptr %31, !DIExpression(), !2644)
  store float %108, ptr %36, align 4, !dbg !2729, !DIAssignID !2730
    #dbg_assign(float %108, !2615, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2730, ptr %36, !DIExpression(), !2644)
  store float %110, ptr %40, align 4, !dbg !2731, !DIAssignID !2732
    #dbg_assign(float %110, !2615, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2732, ptr %40, !DIExpression(), !2644)
  store float %112, ptr %41, align 4, !dbg !2733, !DIAssignID !2734
    #dbg_assign(float %112, !2615, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !2734, ptr %41, !DIExpression(), !2644)
  %113 = load i32, ptr %42, align 4, !dbg !2735
  %114 = lshr i32 %113, 24, !dbg !2736
  store i32 %114, ptr %43, align 4, !dbg !2737, !DIAssignID !2738
    #dbg_assign(i32 %114, !2615, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !2738, ptr %43, !DIExpression(), !2644)
  %115 = lshr i32 %113, 16, !dbg !2739
  %116 = and i32 %115, 255, !dbg !2740
  store i32 %116, ptr %44, align 4, !dbg !2741, !DIAssignID !2742
    #dbg_assign(i32 %116, !2615, !DIExpression(DW_OP_LLVM_fragment, 480, 32), !2742, ptr %44, !DIExpression(), !2644)
  %117 = lshr i32 %113, 8, !dbg !2743
  %118 = and i32 %117, 255, !dbg !2743
  store i32 %118, ptr %45, align 4, !dbg !2744, !DIAssignID !2745
    #dbg_assign(i32 %118, !2615, !DIExpression(DW_OP_LLVM_fragment, 512, 32), !2745, ptr %45, !DIExpression(), !2644)
  %119 = and i32 %113, 255, !dbg !2746
  store i32 %119, ptr %46, align 4, !dbg !2747, !DIAssignID !2748
    #dbg_assign(i32 %119, !2615, !DIExpression(DW_OP_LLVM_fragment, 544, 32), !2748, ptr %46, !DIExpression(), !2644)
  br i1 %47, label %200, label %120, !dbg !2749

120:                                              ; preds = %103
  %121 = load i32, ptr %1, align 4, !dbg !2750
  %122 = and i32 %121, 16384, !dbg !2751
  %123 = icmp ne i32 %122, 0, !dbg !2752
  %124 = icmp ne ptr addrspace(271) %104, null
  %125 = and i1 %124, %123, !dbg !2753
  br i1 %125, label %126, label %200, !dbg !2753

126:                                              ; preds = %120
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #12, !dbg !2754
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(108) %10, ptr noundef nonnull align 4 dereferenceable(108) %1, i64 108, i1 false), !dbg !2755, !DIAssignID !2756
    #dbg_assign(i1 poison, !2638, !DIExpression(), !2756, ptr %10, !DIExpression(), !2650)
  %127 = load i32, ptr %49, align 4, !dbg !2757
    #dbg_value(i32 %127, !2641, !DIExpression(), !2650)
  %128 = load i32, ptr %10, align 4, !dbg !2758
  %129 = and i32 %128, -16385, !dbg !2759
  store i32 %129, ptr %10, align 4, !dbg !2760, !DIAssignID !2761
    #dbg_assign(i32 %129, !2638, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2761, ptr %10, !DIExpression(), !2650)
  store i32 0, ptr %51, align 4, !dbg !2762, !DIAssignID !2763
    #dbg_assign(i32 0, !2638, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2763, ptr %51, !DIExpression(), !2650)
  store i32 0, ptr %50, align 4, !dbg !2764, !DIAssignID !2765
    #dbg_assign(i32 0, !2638, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !2765, ptr %50, !DIExpression(), !2650)
  call void @FlashDraw_TransformQuad(ptr noundef nonnull %6, ptr noundef nonnull %52, ptr noundef nonnull %53, ptr noundef nonnull %10, ptr noundef nonnull %54) #14, !dbg !2766
  %130 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !2767
  %131 = load i32, ptr %55, align 4, !dbg !2768
  %132 = load i32, ptr %56, align 4, !dbg !2769
  %133 = load i32, ptr %57, align 4, !dbg !2770
  %134 = sub nsw i32 %132, %133, !dbg !2771
  %135 = load i32, ptr %48, align 4, !dbg !2772
    #dbg_assign(i1 poison, !2773, !DIExpression(), !2642, ptr %4, !DIExpression(), !2798)
    #dbg_value(ptr %130, !2780, !DIExpression(), !2798)
    #dbg_value(ptr %6, !2781, !DIExpression(), !2798)
    #dbg_value(i32 %127, !2782, !DIExpression(), !2798)
    #dbg_value(i32 %131, !2783, !DIExpression(), !2798)
    #dbg_value(i32 %134, !2784, !DIExpression(), !2798)
    #dbg_value(i32 %135, !2785, !DIExpression(), !2798)
    #dbg_value(i32 1, !2786, !DIExpression(), !2798)
    #dbg_value(i32 %127, !2787, !DIExpression(), !2798)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !2800
  %136 = icmp sgt i32 %127, 9, !dbg !2801
  br i1 %136, label %137, label %143, !dbg !2802

137:                                              ; preds = %126, %137
  %138 = phi i32 [ %141, %137 ], [ 1, %126 ]
  %139 = phi i32 [ %140, %137 ], [ %127, %126 ]
    #dbg_value(i32 %138, !2786, !DIExpression(), !2798)
    #dbg_value(i32 %139, !2787, !DIExpression(), !2798)
  %140 = udiv i32 %139, 10, !dbg !2803
    #dbg_value(i32 %140, !2787, !DIExpression(), !2798)
  %141 = add nuw nsw i32 %138, 1, !dbg !2805
    #dbg_value(i32 %141, !2786, !DIExpression(), !2798)
  %142 = icmp samesign ugt i32 %139, 99, !dbg !2806
  br i1 %142, label %137, label %143, !dbg !2807, !llvm.loop !2808

143:                                              ; preds = %137, %126
  %144 = phi i32 [ 1, %126 ], [ %141, %137 ], !dbg !2798
    #dbg_value(float %152, !2793, !DIExpression(), !2798)
    #dbg_value(float %155, !2794, !DIExpression(), !2798)
    #dbg_value(i64 0, !2789, !DIExpression(), !2798)
  %145 = load float, ptr %36, align 4, !dbg !2811
    #dbg_value(float %145, !2790, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2798)
  %146 = load float, ptr %31, align 4, !dbg !2814
  %147 = fsub float %145, %146, !dbg !2815
    #dbg_value(float %147, !2792, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2798)
    #dbg_value(i64 1, !2789, !DIExpression(), !2798)
  %148 = load float, ptr %37, align 4, !dbg !2816
    #dbg_value(float %148, !2790, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2798)
  %149 = load float, ptr %40, align 4, !dbg !2814
  %150 = fsub float %148, %149, !dbg !2817
    #dbg_value(float %150, !2792, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2798)
    #dbg_value(i64 2, !2789, !DIExpression(), !2798)
  %151 = uitofp nneg i32 %144 to float, !dbg !2818
  %152 = fdiv float 7.000000e+00, %151, !dbg !2819
  %153 = sitofp i32 %135 to float, !dbg !2820
  %154 = sitofp i32 %131 to float, !dbg !2821
  %155 = fdiv float %153, %154, !dbg !2822
    #dbg_value(i32 %127, !2782, !DIExpression(), !2798)
    #dbg_value(i32 0, !2788, !DIExpression(), !2798)
  %156 = fmul float %152, %147
  %157 = fmul float %155, %156
  %158 = fmul float %152, %150
  %159 = fmul float %155, %158
  br label %160, !dbg !2823

160:                                              ; preds = %160, %143
  %161 = phi i32 [ %127, %143 ], [ %197, %160 ]
  %162 = phi i32 [ 0, %143 ], [ %196, %160 ]
    #dbg_value(i32 %161, !2782, !DIExpression(), !2798)
    #dbg_value(i32 %162, !2788, !DIExpression(), !2798)
  %163 = srem i32 %161, 10, !dbg !2824
    #dbg_value(i32 %163, !2795, !DIExpression(), !2825)
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(72) %4, ptr noundef nonnull readonly align 4 dereferenceable(72) %6, i64 72, i1 false), !dbg !2826, !DIAssignID !2827
    #dbg_assign(i1 poison, !2773, !DIExpression(), !2827, ptr %4, !DIExpression(), !2798)
  %164 = trunc nsw i32 %163 to i8, !dbg !2828
  %165 = srem i8 %164, 4, !dbg !2828
  %166 = sext i8 %165 to i32, !dbg !2828
  %167 = mul nsw i32 %131, %166, !dbg !2829
  store i32 %167, ptr %58, align 4, !dbg !2830, !DIAssignID !2831
    #dbg_assign(i32 %167, !2773, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !2831, ptr %58, !DIExpression(), !2798)
  %168 = add nsw i32 %167, %131, !dbg !2832
  store i32 %168, ptr %59, align 4, !dbg !2833, !DIAssignID !2834
    #dbg_assign(i32 %168, !2773, !DIExpression(DW_OP_LLVM_fragment, 352, 32), !2834, ptr %59, !DIExpression(), !2798)
  %169 = sdiv i8 %164, 4, !dbg !2835
  %170 = sext i8 %169 to i32, !dbg !2835
  %171 = mul nsw i32 %134, %170, !dbg !2836
  store i32 %171, ptr %60, align 4, !dbg !2837, !DIAssignID !2838
    #dbg_assign(i32 %171, !2773, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !2838, ptr %60, !DIExpression(), !2798)
  %172 = add nsw i32 %171, %134, !dbg !2839
  store i32 %172, ptr %61, align 4, !dbg !2840, !DIAssignID !2841
    #dbg_assign(i32 %172, !2773, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !2841, ptr %61, !DIExpression(), !2798)
  store i32 0, ptr %62, align 4, !dbg !2842, !DIAssignID !2843
    #dbg_assign(i32 0, !2773, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !2843, ptr %62, !DIExpression(), !2798)
    #dbg_value(i32 0, !2789, !DIExpression(), !2798)
  %173 = uitofp nneg i32 %162 to float
    #dbg_value(i64 0, !2789, !DIExpression(), !2798)
  %174 = fmul float %157, %173, !dbg !2844
  %175 = fsub float %145, %174, !dbg !2847
  store float %175, ptr %64, align 4, !dbg !2848
  %176 = fsub float %175, %156, !dbg !2849
  store float %176, ptr %63, align 4, !dbg !2850
  %177 = load float, ptr %32, align 4, !dbg !2851
  %178 = fadd float %176, %177, !dbg !2852
  %179 = load float, ptr %31, align 4, !dbg !2853
  %180 = fsub float %178, %179, !dbg !2854
  store float %180, ptr %65, align 4, !dbg !2855
  %181 = load float, ptr %34, align 4, !dbg !2856
  %182 = fadd float %175, %181, !dbg !2857
  %183 = load float, ptr %36, align 4, !dbg !2858
  %184 = fsub float %182, %183, !dbg !2859
  store float %184, ptr %66, align 4, !dbg !2860
    #dbg_value(i64 1, !2789, !DIExpression(), !2798)
  %185 = fmul float %159, %173, !dbg !2844
  %186 = fsub float %148, %185, !dbg !2861
  store float %186, ptr %67, align 4, !dbg !2862
  %187 = fsub float %186, %158, !dbg !2863
  store float %187, ptr %68, align 4, !dbg !2864
  %188 = load float, ptr %41, align 4, !dbg !2851
  %189 = fadd float %187, %188, !dbg !2852
  %190 = load float, ptr %40, align 4, !dbg !2853
  %191 = fsub float %189, %190, !dbg !2865
  store float %191, ptr %69, align 4, !dbg !2866
  %192 = load float, ptr %39, align 4, !dbg !2856
  %193 = fadd float %186, %192, !dbg !2857
  %194 = load float, ptr %37, align 4, !dbg !2858
  %195 = fsub float %193, %194, !dbg !2867
  store float %195, ptr %70, align 4, !dbg !2868
    #dbg_value(i64 2, !2789, !DIExpression(), !2798)
  call void @FlashDraw_Quad(ptr noundef %130, ptr noundef nonnull %4) #14, !dbg !2869
  %196 = add nuw i32 %162, 1, !dbg !2870
    #dbg_value(i32 %196, !2788, !DIExpression(), !2798)
  %197 = sdiv i32 %161, 10, !dbg !2871
    #dbg_value(i32 %197, !2782, !DIExpression(), !2798)
  %198 = icmp eq i32 %196, %144, !dbg !2872
  br i1 %198, label %199, label %160, !dbg !2873, !llvm.loop !2874

199:                                              ; preds = %160
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !2877
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #12, !dbg !2878
  br label %202

200:                                              ; preds = %120, %103
  call void @FlashDraw_TransformQuad(ptr noundef nonnull %6, ptr noundef nonnull %52, ptr noundef nonnull %53, ptr noundef %1, ptr noundef nonnull %54) #14, !dbg !2879
  %201 = addrspacecast ptr addrspace(271) %104 to ptr, !dbg !2880
  call void @FlashDraw_Quad(ptr noundef %201, ptr noundef nonnull %6) #14, !dbg !2881
  br label %202, !dbg !2882

202:                                              ; preds = %81, %200, %199
  %203 = add nuw nsw i32 %72, 1, !dbg !2883
    #dbg_value(i32 %203, !2632, !DIExpression(), !2644)
  %204 = load i16, ptr %7, align 2, !dbg !2664
  %205 = zext i16 %204 to i32, !dbg !2664
  %206 = icmp samesign ult i32 %203, %205, !dbg !2884
  br i1 %206, label %71, label %207, !dbg !2885, !llvm.loop !2886

207:                                              ; preds = %202, %3
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #12, !dbg !2889
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #12, !dbg !2889
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #12, !dbg !2889
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #12, !dbg !2889
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !2889
  ret void, !dbg !2890
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable
define dso_local noundef float @FlashDraw_AdjustY(float noundef returned %0) local_unnamed_addr #7 !dbg !2891 {
    #dbg_value(float %0, !2895, !DIExpression(), !2896)
  ret float %0, !dbg !2897
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i64 17179869184, 0) i64 @FlashDraw_UploadTex(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !2898 {
  %4 = alloca %struct.TexBltPacket, align 8, !DIAssignID !2919
    #dbg_assign(i1 poison, !2905, !DIExpression(), !2919, ptr %4, !DIExpression(), !2920)
    #dbg_value(ptr %0, !2902, !DIExpression(), !2920)
    #dbg_value(i32 %1, !2903, !DIExpression(), !2920)
    #dbg_value(i32 %2, !2904, !DIExpression(), !2920)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !2921
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(48) %4, i8 0, i64 16, i1 false), !dbg !2922, !DIAssignID !2923
    #dbg_assign(i8 0, !2905, !DIExpression(), !2923, ptr %4, !DIExpression(), !2920)
    #dbg_assign(i8 0, !2905, !DIExpression(DW_OP_LLVM_fragment, 128, 256), !2924, ptr poison, !DIExpression(), !2920)
  store i32 268435458, ptr %4, align 8, !dbg !2922, !DIAssignID !2925
    #dbg_assign(i32 268435458, !2905, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2925, ptr %4, !DIExpression(), !2920)
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !2926
  store i32 1342177282, ptr %5, align 4, !dbg !2922, !DIAssignID !2927
    #dbg_assign(i32 1342177282, !2905, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2927, ptr %5, !DIExpression(), !2920)
  %6 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !2926
  store i64 1152921504606879745, ptr %6, align 8, !dbg !2922, !DIAssignID !2928
    #dbg_assign(i64 1152921504606879745, !2905, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !2928, ptr %6, !DIExpression(), !2920)
  %7 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !2926
  store i64 14, ptr %7, align 8, !dbg !2922, !DIAssignID !2929
    #dbg_assign(i64 14, !2905, !DIExpression(DW_OP_LLVM_fragment, 192, 64), !2929, ptr %7, !DIExpression(), !2920)
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !2926
  store i64 80, ptr %8, align 8, !dbg !2922, !DIAssignID !2930
    #dbg_assign(i64 80, !2905, !DIExpression(DW_OP_LLVM_fragment, 320, 64), !2930, ptr %8, !DIExpression(), !2920)
  %9 = shl i32 %1, 6, !dbg !2931
  %10 = ptrtoint ptr %0 to i64, !dbg !2932
  %11 = trunc i64 %10 to i32, !dbg !2932
  %12 = add i32 %9, %11, !dbg !2933
  %13 = inttoptr i32 %12 to ptr addrspace(271), !dbg !2934
    #dbg_value(ptr addrspace(271) %13, !2915, !DIExpression(), !2920)
    #dbg_value(i32 %2, !2917, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !2920)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 8, !dbg !2935
  %15 = load i32, ptr addrspace(271) %14, align 8, !dbg !2935
  %16 = icmp eq i32 %15, 0, !dbg !2937
  %17 = sext i32 %2 to i64, !dbg !2938
    #dbg_value(i64 %17, !2917, !DIExpression(), !2920)
    #dbg_value(i32 poison, !2903, !DIExpression(), !2920)
  %18 = select i1 %16, i32 0, i32 %9, !dbg !2939
  %19 = add i32 %18, %11, !dbg !2940
  %20 = inttoptr i32 %19 to ptr addrspace(271), !dbg !2941
    #dbg_value(ptr addrspace(271) %20, !2916, !DIExpression(), !2920)
  %21 = shl nsw i64 %17, 32, !dbg !2942
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 24, !dbg !2943
  %23 = load i32, ptr addrspace(271) %22, align 8, !dbg !2943
  %24 = zext i32 %23 to i64, !dbg !2944
  %25 = shl i64 %24, 48, !dbg !2945
  %26 = or i64 %25, %21, !dbg !2946
  %27 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !2947
  store i64 %26, ptr %27, align 8, !dbg !2948, !DIAssignID !2949
    #dbg_assign(i64 %26, !2905, !DIExpression(DW_OP_LLVM_fragment, 256, 64), !2949, ptr %27, !DIExpression(), !2920)
  call void @Dma_AddData(ptr noundef nonnull %4, i32 noundef 48) #13, !dbg !2950
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 56, !dbg !2951
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 8, !dbg !2951
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !2952
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !2953
  %32 = load i32, ptr addrspace(271) %31, align 8, !dbg !2953
  call void @Dma_AddRef(ptr noundef %30, i32 noundef %32) #13, !dbg !2954
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 16, !dbg !2955
  %34 = load i32, ptr addrspace(271) %33, align 8, !dbg !2955
    #dbg_value(i32 poison, !2904, !DIExpression(), !2920)
  %35 = add i32 %2, 64, !dbg !2956
  %36 = add i32 %35, %34, !dbg !2957
    #dbg_value(i32 %36, !2904, !DIExpression(), !2920)
  %37 = sext i32 %36 to i64, !dbg !2958
  %38 = shl nsw i64 %37, 32, !dbg !2959
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 28, !dbg !2960
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !2960
  %41 = zext i32 %40 to i64, !dbg !2961
  %42 = shl i64 %41, 48, !dbg !2962
  %43 = or i64 %38, %42, !dbg !2963
  store i64 %43, ptr %27, align 8, !dbg !2964, !DIAssignID !2965
    #dbg_assign(i64 %43, !2905, !DIExpression(DW_OP_LLVM_fragment, 256, 64), !2965, ptr %27, !DIExpression(), !2920)
  call void @Dma_AddData(ptr noundef nonnull %4, i32 noundef 48) #13, !dbg !2966
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 60, !dbg !2967
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !2967
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !2968
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !2969
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !2969
  call void @Dma_AddRef(ptr noundef %46, i32 noundef %48) #13, !dbg !2970
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 48, !dbg !2971
  %50 = load i64, ptr addrspace(271) %49, align 8, !dbg !2972
    #dbg_value(i64 %50, !2918, !DIExpression(), !2920)
  %51 = shl i64 %37, 37, !dbg !2973
    #dbg_value(i64 poison, !2918, !DIExpression(), !2920)
    #dbg_value(i64 poison, !2918, !DIExpression(), !2920)
  %52 = or i64 %51, %50, !dbg !2974
  %53 = or i64 %52, %17, !dbg !2974
  %54 = or i64 %53, 17179869184, !dbg !2974
    #dbg_value(i64 %54, !2918, !DIExpression(), !2920)
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !2975
  ret i64 %54, !dbg !2976
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #8

; Function Attrs: noimplicitfloat
declare !dbg !2977 dso_local void @Dma_AddData(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !2981 dso_local void @Dma_AddRef(ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local nonnull ptr @FlashDraw_PutSprite(ptr noundef writeonly captures(ret: address, provenance) initializes((0, 112)) %0, ptr noundef readonly captures(none) %1, i64 noundef %2) local_unnamed_addr #5 !dbg !2982 {
    #dbg_value(ptr %0, !2987, !DIExpression(), !2994)
    #dbg_value(ptr %1, !2988, !DIExpression(), !2994)
    #dbg_value(i64 %2, !2989, !DIExpression(), !2994)
  store i64 -4323455642275643391, ptr %0, align 8, !dbg !2995
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !2996
  store i64 91617345341153, ptr %4, align 8, !dbg !2997
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !2998
    #dbg_value(ptr %5, !2987, !DIExpression(), !2994)
  %6 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !2999
  %7 = load i32, ptr %6, align 4, !dbg !3000
  %8 = sext i32 %7 to i64, !dbg !3001
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 60, !dbg !3002
  %10 = load i32, ptr %9, align 4, !dbg !3002
  %11 = sext i32 %10 to i64, !dbg !3003
  %12 = shl nsw i64 %11, 8, !dbg !3004
  %13 = or i64 %12, %8, !dbg !3005
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 64, !dbg !3006
  %15 = load i32, ptr %14, align 4, !dbg !3006
  %16 = sext i32 %15 to i64, !dbg !3007
  %17 = shl nsw i64 %16, 16, !dbg !3008
  %18 = or i64 %13, %17, !dbg !3009
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !3010
  %20 = load i32, ptr %19, align 4, !dbg !3010
  %21 = sext i32 %20 to i64, !dbg !3011
  %22 = shl nsw i64 %21, 24, !dbg !3012
  %23 = or i64 %18, %22, !dbg !3013
  store i64 %23, ptr %5, align 8, !dbg !3014
  %24 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3015
  store i64 0, ptr %24, align 8, !dbg !3016
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3017
    #dbg_value(ptr %25, !2987, !DIExpression(), !2994)
  store i64 %2, ptr %25, align 8, !dbg !3018
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3019
  store i64 340, ptr %26, align 8, !dbg !3020
    #dbg_value(ptr %25, !2987, !DIExpression(DW_OP_plus_uconst, 16, DW_OP_stack_value), !2994)
  %27 = getelementptr inbounds nuw i8, ptr %1, i64 36, !dbg !3021
  %28 = load i32, ptr %27, align 4, !dbg !3022
  %29 = add nsw i32 %28, 1, !dbg !3023
    #dbg_value(i32 %29, !2990, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2994)
  %30 = getelementptr inbounds nuw i8, ptr %1, i64 44, !dbg !3024
  %31 = load i32, ptr %30, align 4, !dbg !3024
  %32 = add i32 %31, 268435455, !dbg !3025
    #dbg_value(i32 %31, !2990, !DIExpression(DW_OP_plus_uconst, 268435455, DW_OP_stack_value, DW_OP_LLVM_fragment, 64, 32), !2994)
  %33 = getelementptr inbounds nuw i8, ptr %1, i64 40, !dbg !3026
  %34 = load i32, ptr %33, align 4, !dbg !3026
  %35 = add nsw i32 %34, 1, !dbg !3027
    #dbg_value(i32 %35, !2990, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2994)
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 48, !dbg !3028
  %37 = load i32, ptr %36, align 4, !dbg !3028
  %38 = add i32 %37, 268435455, !dbg !3029
    #dbg_value(i32 %37, !2990, !DIExpression(DW_OP_plus_uconst, 268435455, DW_OP_stack_value, DW_OP_LLVM_fragment, 96, 32), !2994)
  %39 = load i32, ptr %1, align 4, !dbg !3030
  %40 = and i32 %39, 1, !dbg !3032
  %41 = icmp eq i32 %40, 0, !dbg !3033
  %42 = select i1 %41, i32 %29, i32 %31, !dbg !3034
  %43 = select i1 %41, i32 %32, i32 %28, !dbg !3034
    #dbg_value(i32 poison, !2990, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !2994)
    #dbg_value(i32 %42, !2990, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !2994)
  %44 = and i32 %39, 2, !dbg !3035
  %45 = icmp eq i32 %44, 0, !dbg !3037
  %46 = select i1 %45, i32 %35, i32 %37, !dbg !3038
  %47 = select i1 %45, i32 %38, i32 %34, !dbg !3038
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !3039
    #dbg_value(ptr %48, !2987, !DIExpression(), !2994)
    #dbg_value(i32 poison, !2990, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !2994)
    #dbg_value(i32 %46, !2990, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2994)
    #dbg_value(i32 29184, !2992, !DIExpression(), !2994)
    #dbg_value(i32 28672, !2993, !DIExpression(), !2994)
  %49 = shl i32 %42, 4, !dbg !3040
  %50 = sext i32 %49 to i64, !dbg !3041
  %51 = shl i32 %46, 4, !dbg !3042
  %52 = sext i32 %51 to i64, !dbg !3043
  %53 = shl nsw i64 %52, 16, !dbg !3044
  %54 = or i64 %53, %50, !dbg !3045
  store i64 %54, ptr %48, align 8, !dbg !3046
  %55 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !3047
  %56 = load float, ptr %55, align 4, !dbg !3048
  %57 = fmul float %56, 1.600000e+01, !dbg !3049
  %58 = fptosi float %57 to i32, !dbg !3050
  %59 = add nsw i32 %58, 28672, !dbg !3051
  %60 = sext i32 %59 to i64, !dbg !3052
  %61 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3053
  %62 = load float, ptr %61, align 4, !dbg !3053
  %63 = fmul float %62, 1.600000e+01, !dbg !3054
  %64 = fptosi float %63 to i32, !dbg !3055
  %65 = add nsw i32 %64, 29184, !dbg !3056
  %66 = sext i32 %65 to i64, !dbg !3057
  %67 = shl nsw i64 %66, 16, !dbg !3058
  %68 = or i64 %67, %60, !dbg !3059
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3060
  store i64 %68, ptr %69, align 8, !dbg !3061
  %70 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !3062
    #dbg_value(ptr %70, !2987, !DIExpression(), !2994)
  %71 = shl i32 %43, 4, !dbg !3063
  %72 = sext i32 %71 to i64, !dbg !3064
  %73 = or i64 %53, %72, !dbg !3065
  store i64 %73, ptr %70, align 8, !dbg !3066
  %74 = getelementptr inbounds nuw i8, ptr %1, i64 12, !dbg !3067
  %75 = load float, ptr %74, align 4, !dbg !3067
  %76 = fmul float %75, 1.600000e+01, !dbg !3068
  %77 = fptosi float %76 to i32, !dbg !3069
  %78 = add nsw i32 %77, 28672, !dbg !3070
  %79 = sext i32 %78 to i64, !dbg !3071
  %80 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !3072
  %81 = load float, ptr %80, align 4, !dbg !3072
  %82 = fmul float %81, 1.600000e+01, !dbg !3073
  %83 = fptosi float %82 to i32, !dbg !3074
  %84 = add nsw i32 %83, 29184, !dbg !3075
  %85 = sext i32 %84 to i64, !dbg !3076
  %86 = shl nsw i64 %85, 16, !dbg !3077
  %87 = or i64 %86, %79, !dbg !3078
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !3079
  store i64 %87, ptr %88, align 8, !dbg !3080
  %89 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !3081
    #dbg_value(ptr %89, !2987, !DIExpression(), !2994)
  %90 = shl i32 %47, 4, !dbg !3082
  %91 = sext i32 %90 to i64, !dbg !3083
  %92 = shl nsw i64 %91, 16, !dbg !3084
  %93 = or i64 %92, %50, !dbg !3085
  store i64 %93, ptr %89, align 8, !dbg !3086
  %94 = getelementptr inbounds nuw i8, ptr %1, i64 20, !dbg !3087
  %95 = load float, ptr %94, align 4, !dbg !3087
  %96 = fmul float %95, 1.600000e+01, !dbg !3088
  %97 = fptosi float %96 to i32, !dbg !3089
  %98 = add nsw i32 %97, 28672, !dbg !3090
  %99 = sext i32 %98 to i64, !dbg !3091
  %100 = getelementptr inbounds nuw i8, ptr %1, i64 24, !dbg !3092
  %101 = load float, ptr %100, align 4, !dbg !3092
  %102 = fmul float %101, 1.600000e+01, !dbg !3093
  %103 = fptosi float %102 to i32, !dbg !3094
  %104 = add nsw i32 %103, 29184, !dbg !3095
  %105 = sext i32 %104 to i64, !dbg !3096
  %106 = shl nsw i64 %105, 16, !dbg !3097
  %107 = or i64 %106, %99, !dbg !3098
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !3099
  store i64 %107, ptr %108, align 8, !dbg !3100
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !3101
    #dbg_value(ptr %109, !2987, !DIExpression(), !2994)
  %110 = or i64 %92, %72, !dbg !3102
  store i64 %110, ptr %109, align 8, !dbg !3103
  %111 = getelementptr inbounds nuw i8, ptr %1, i64 28, !dbg !3104
  %112 = load float, ptr %111, align 4, !dbg !3104
  %113 = fmul float %112, 1.600000e+01, !dbg !3105
  %114 = fptosi float %113 to i32, !dbg !3106
  %115 = add nsw i32 %114, 28672, !dbg !3107
  %116 = sext i32 %115 to i64, !dbg !3108
  %117 = getelementptr inbounds nuw i8, ptr %1, i64 32, !dbg !3109
  %118 = load float, ptr %117, align 4, !dbg !3109
  %119 = fmul float %118, 1.600000e+01, !dbg !3110
  %120 = fptosi float %119 to i32, !dbg !3111
  %121 = add nsw i32 %120, 29184, !dbg !3112
  %122 = sext i32 %121 to i64, !dbg !3113
  %123 = shl nsw i64 %122, 16, !dbg !3114
  %124 = or i64 %123, %116, !dbg !3115
  %125 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !3116
  store i64 %124, ptr %125, align 8, !dbg !3117
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !3118
    #dbg_value(ptr %126, !2987, !DIExpression(), !2994)
  ret ptr %126, !dbg !3119
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashDraw_FlatQuad(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !3120 {
    #dbg_value(ptr %0, !3124, !DIExpression(), !3129)
  %2 = tail call ptr @Dma_BeginDirect() #13, !dbg !3130
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3131
    #dbg_value(ptr addrspace(271) %3, !3125, !DIExpression(), !3129)
  store i64 1152921504606879748, ptr addrspace(271) %3, align 8, !dbg !3132
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !3133
  store i64 14, ptr addrspace(271) %4, align 8, !dbg !3134
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 16, !dbg !3135
    #dbg_value(ptr addrspace(271) %5, !3125, !DIExpression(), !3129)
  %6 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3136
  %7 = and i32 %6, 1, !dbg !3137
  %8 = icmp eq i32 %7, 0, !dbg !3138
  %9 = select i1 %8, i64 524400, i64 524288, !dbg !3139
  store i64 %9, ptr addrspace(271) %5, align 8, !dbg !3140
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 24, !dbg !3141
  store i64 76, ptr addrspace(271) %10, align 8, !dbg !3142
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 32, !dbg !3143
    #dbg_value(ptr addrspace(271) %11, !3125, !DIExpression(), !3129)
  store i64 1, ptr addrspace(271) %11, align 8, !dbg !3144
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 40, !dbg !3145
  store i64 70, ptr addrspace(271) %12, align 8, !dbg !3146
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 48, !dbg !3147
    #dbg_value(ptr addrspace(271) %13, !3125, !DIExpression(), !3129)
  %14 = load i32, ptr %0, align 4, !dbg !3148
  %15 = and i32 %14, 8, !dbg !3150
  %16 = icmp eq i32 %15, 0, !dbg !3151
  %17 = and i32 %14, 16, !dbg !3152
  %18 = icmp eq i32 %17, 0, !dbg !3152
  %19 = select i1 %18, i64 68, i64 66, !dbg !3152
  %20 = select i1 %16, i64 %19, i64 72, !dbg !3152
  store i64 %20, ptr addrspace(271) %13, align 8, !dbg !3153
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 56, !dbg !3154
  store i64 66, ptr addrspace(271) %21, align 8, !dbg !3155
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !3156
    #dbg_value(ptr addrspace(271) %22, !3125, !DIExpression(), !3129)
  store i64 196608, ptr addrspace(271) %22, align 8, !dbg !3157
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 72, !dbg !3158
  store i64 71, ptr addrspace(271) %23, align 8, !dbg !3159
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 80, !dbg !3160
    #dbg_value(ptr addrspace(271) %24, !3125, !DIExpression(), !3129)
  store i64 7205759403792826369, ptr addrspace(271) %24, align 8, !dbg !3161
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 88, !dbg !3162
  store i64 5592336, ptr addrspace(271) %25, align 8, !dbg !3163
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 96, !dbg !3164
    #dbg_value(ptr addrspace(271) %26, !3125, !DIExpression(), !3129)
  store i64 68, ptr addrspace(271) %26, align 8, !dbg !3165
    #dbg_value(i32 29184, !3127, !DIExpression(), !3129)
    #dbg_value(i32 28672, !3128, !DIExpression(), !3129)
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3166
  %28 = load i32, ptr %27, align 4, !dbg !3167
  %29 = sext i32 %28 to i64, !dbg !3168
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !3169
  %31 = load i32, ptr %30, align 4, !dbg !3169
  %32 = sext i32 %31 to i64, !dbg !3170
  %33 = shl nsw i64 %32, 8, !dbg !3171
  %34 = or i64 %33, %29, !dbg !3172
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !3173
  %36 = load i32, ptr %35, align 4, !dbg !3173
  %37 = sext i32 %36 to i64, !dbg !3174
  %38 = shl nsw i64 %37, 16, !dbg !3175
  %39 = or i64 %34, %38, !dbg !3176
  %40 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !3177
  %41 = load i32, ptr %40, align 4, !dbg !3177
  %42 = sext i32 %41 to i64, !dbg !3178
  %43 = shl nsw i64 %42, 24, !dbg !3179
  %44 = or i64 %39, %43, !dbg !3180
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 104, !dbg !3181
  store i64 %44, ptr addrspace(271) %45, align 8, !dbg !3182
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 112, !dbg !3183
    #dbg_value(ptr addrspace(271) %46, !3125, !DIExpression(), !3129)
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3184
  %48 = load float, ptr %47, align 4, !dbg !3185
  %49 = fmul float %48, 1.600000e+01, !dbg !3186
  %50 = fptosi float %49 to i32, !dbg !3187
  %51 = add nsw i32 %50, 28672, !dbg !3188
  %52 = sext i32 %51 to i64, !dbg !3189
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !3190
  %54 = load float, ptr %53, align 4, !dbg !3190
  %55 = fmul float %54, 1.600000e+01, !dbg !3191
  %56 = fptosi float %55 to i32, !dbg !3192
  %57 = add nsw i32 %56, 29184, !dbg !3193
  %58 = sext i32 %57 to i64, !dbg !3194
  %59 = shl nsw i64 %58, 16, !dbg !3195
  %60 = or i64 %59, %52, !dbg !3196
  store i64 %60, ptr addrspace(271) %46, align 8, !dbg !3197
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3198
  %62 = load float, ptr %61, align 4, !dbg !3198
  %63 = fmul float %62, 1.600000e+01, !dbg !3199
  %64 = fptosi float %63 to i32, !dbg !3200
  %65 = add nsw i32 %64, 28672, !dbg !3201
  %66 = sext i32 %65 to i64, !dbg !3202
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3203
  %68 = load float, ptr %67, align 4, !dbg !3203
  %69 = fmul float %68, 1.600000e+01, !dbg !3204
  %70 = fptosi float %69 to i32, !dbg !3205
  %71 = add nsw i32 %70, 29184, !dbg !3206
  %72 = sext i32 %71 to i64, !dbg !3207
  %73 = shl nsw i64 %72, 16, !dbg !3208
  %74 = or i64 %73, %66, !dbg !3209
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 120, !dbg !3210
  store i64 %74, ptr addrspace(271) %75, align 8, !dbg !3211
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 128, !dbg !3212
    #dbg_value(ptr addrspace(271) %76, !3125, !DIExpression(), !3129)
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3213
  %78 = load float, ptr %77, align 4, !dbg !3213
  %79 = fmul float %78, 1.600000e+01, !dbg !3214
  %80 = fptosi float %79 to i32, !dbg !3215
  %81 = add nsw i32 %80, 28672, !dbg !3216
  %82 = sext i32 %81 to i64, !dbg !3217
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3218
  %84 = load float, ptr %83, align 4, !dbg !3218
  %85 = fmul float %84, 1.600000e+01, !dbg !3219
  %86 = fptosi float %85 to i32, !dbg !3220
  %87 = add nsw i32 %86, 29184, !dbg !3221
  %88 = sext i32 %87 to i64, !dbg !3222
  %89 = shl nsw i64 %88, 16, !dbg !3223
  %90 = or i64 %89, %82, !dbg !3224
  store i64 %90, ptr addrspace(271) %76, align 8, !dbg !3225
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3226
  %92 = load float, ptr %91, align 4, !dbg !3226
  %93 = fmul float %92, 1.600000e+01, !dbg !3227
  %94 = fptosi float %93 to i32, !dbg !3228
  %95 = add nsw i32 %94, 28672, !dbg !3229
  %96 = sext i32 %95 to i64, !dbg !3230
  %97 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3231
  %98 = load float, ptr %97, align 4, !dbg !3231
  %99 = fmul float %98, 1.600000e+01, !dbg !3232
  %100 = fptosi float %99 to i32, !dbg !3233
  %101 = add nsw i32 %100, 29184, !dbg !3234
  %102 = sext i32 %101 to i64, !dbg !3235
  %103 = shl nsw i64 %102, 16, !dbg !3236
  %104 = or i64 %103, %96, !dbg !3237
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 136, !dbg !3238
  store i64 %104, ptr addrspace(271) %105, align 8, !dbg !3239
  %106 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 144, !dbg !3240
    #dbg_value(ptr addrspace(271) %106, !3125, !DIExpression(), !3129)
  %107 = addrspacecast ptr addrspace(271) %106 to ptr, !dbg !3241
  tail call void @Dma_EndDirect(ptr noundef %107) #13, !dbg !3242
  ret void, !dbg !3243
}

; Function Attrs: noimplicitfloat
declare !dbg !3244 dso_local ptr @Dma_BeginDirect() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3247 dso_local void @Dma_EndDirect(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashDraw_MaskQuad(ptr noundef readonly captures(none) %0, i64 noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !3250 {
    #dbg_value(ptr %0, !3254, !DIExpression(), !3260)
    #dbg_value(i64 %1, !3255, !DIExpression(), !3260)
    #dbg_value(i32 %2, !3256, !DIExpression(), !3260)
  %4 = tail call ptr @Dma_BeginDirect() #13, !dbg !3261
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !3262
    #dbg_value(ptr addrspace(271) %5, !3257, !DIExpression(), !3260)
  store i64 1152921504606879751, ptr addrspace(271) %5, align 8, !dbg !3263
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !3264
  store i64 14, ptr addrspace(271) %6, align 8, !dbg !3265
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 16, !dbg !3266
    #dbg_value(ptr addrspace(271) %7, !3257, !DIExpression(), !3260)
  %8 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3267
  %9 = and i32 %8, 1, !dbg !3268
  %10 = icmp eq i32 %9, 0, !dbg !3269
  %11 = select i1 %10, i64 524400, i64 524288, !dbg !3270
    #dbg_value(i64 %11, !3258, !DIExpression(), !3260)
  %12 = icmp eq i32 %2, 0, !dbg !3271
  %13 = select i1 %12, i64 -72057594037927936, i64 72057589742960640, !dbg !3273
  %14 = or disjoint i64 %11, %13, !dbg !3273
    #dbg_value(i64 %14, !3259, !DIExpression(), !3260)
  store i64 %14, ptr addrspace(271) %7, align 8, !dbg !3274
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 24, !dbg !3275
  store i64 76, ptr addrspace(271) %15, align 8, !dbg !3276
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !3277
    #dbg_value(ptr addrspace(271) %16, !3257, !DIExpression(), !3260)
  store i64 1, ptr addrspace(271) %16, align 8, !dbg !3278
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 40, !dbg !3279
  store i64 70, ptr addrspace(271) %17, align 8, !dbg !3280
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 48, !dbg !3281
    #dbg_value(ptr addrspace(271) %18, !3257, !DIExpression(), !3260)
  %19 = select i1 %12, i64 328653, i64 327680, !dbg !3282
  store i64 %19, ptr addrspace(271) %18, align 8, !dbg !3284
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 56, !dbg !3285
  store i64 71, ptr addrspace(271) %20, align 8, !dbg !3286
    #dbg_value(ptr addrspace(271) %5, !3257, !DIExpression(DW_OP_plus_uconst, 64, DW_OP_stack_value), !3260)
  %21 = load i32, ptr %0, align 4, !dbg !3287
  %22 = and i32 %21, 8, !dbg !3289
  %23 = icmp eq i32 %22, 0, !dbg !3290
  br i1 %23, label %26, label %24, !dbg !3291

24:                                               ; preds = %3
  %25 = select i1 %12, i64 88, i64 72, !dbg !3292
  br label %33, !dbg !3294

26:                                               ; preds = %3
  %27 = and i32 %21, 16, !dbg !3295
  %28 = icmp eq i32 %27, 0, !dbg !3297
  br i1 %28, label %31, label %29, !dbg !3298

29:                                               ; preds = %26
  %30 = select i1 %12, i64 82, i64 66, !dbg !3299
  br label %33, !dbg !3301

31:                                               ; preds = %26
  %32 = select i1 %12, i64 84, i64 68, !dbg !3302
  br label %33

33:                                               ; preds = %29, %31, %24
  %34 = phi i64 [ %30, %29 ], [ %32, %31 ], [ %25, %24 ]
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !3304
    #dbg_value(ptr addrspace(271) %35, !3257, !DIExpression(), !3260)
  store i64 %34, ptr addrspace(271) %35, align 8, !dbg !3305
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 72, !dbg !3306
  store i64 66, ptr addrspace(271) %36, align 8, !dbg !3307
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !3308
    #dbg_value(ptr addrspace(271) %37, !3257, !DIExpression(), !3260)
  store i64 0, ptr addrspace(271) %37, align 8, !dbg !3309
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 88, !dbg !3310
  store i64 63, ptr addrspace(271) %38, align 8, !dbg !3311
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 96, !dbg !3312
    #dbg_value(ptr addrspace(271) %39, !3257, !DIExpression(), !3260)
  store i64 96, ptr addrspace(271) %39, align 8, !dbg !3313
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 104, !dbg !3314
  store i64 20, ptr addrspace(271) %40, align 8, !dbg !3315
    #dbg_value(ptr addrspace(271) %5, !3257, !DIExpression(DW_OP_plus_uconst, 112, DW_OP_stack_value), !3260)
  %41 = load i32, ptr %0, align 4, !dbg !3316
  %42 = and i32 %41, 4, !dbg !3318
  %43 = icmp eq i32 %42, 0, !dbg !3319
  %44 = select i1 %43, i64 5, i64 0
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 112, !dbg !3320
    #dbg_value(ptr addrspace(271) %45, !3257, !DIExpression(), !3260)
  store i64 %44, ptr addrspace(271) %45, align 8, !dbg !3321
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 120, !dbg !3322
  store i64 8, ptr addrspace(271) %46, align 8, !dbg !3323
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 128, !dbg !3324
    #dbg_value(ptr addrspace(271) %47, !3257, !DIExpression(), !3260)
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !3325
  %49 = tail call ptr @FlashDraw_PutSprite(ptr noundef %48, ptr noundef nonnull %0, i64 noundef %1) #14, !dbg !3326
  tail call void @Dma_EndDirect(ptr noundef nonnull %49) #13, !dbg !3327
  ret void, !dbg !3328
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashDraw_Quad(ptr noundef %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !3329 {
  %3 = alloca %struct.TexBltPacket, align 8, !DIAssignID !3337
    #dbg_value(ptr %0, !3333, !DIExpression(), !3338)
    #dbg_value(ptr %1, !3334, !DIExpression(), !3338)
  %4 = getelementptr inbounds nuw i8, ptr %1, i64 68, !dbg !3339
  %5 = load i32, ptr %4, align 4, !dbg !3339
  %6 = icmp eq i32 %5, 0, !dbg !3341
  br i1 %6, label %101, label %7, !dbg !3342

7:                                                ; preds = %2
  %8 = icmp eq ptr %0, null, !dbg !3343
  br i1 %8, label %61, label %9, !dbg !3345

9:                                                ; preds = %7
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 52, !dbg !3346
  %11 = load i32, ptr %10, align 4, !dbg !3346
    #dbg_assign(i1 poison, !2905, !DIExpression(), !3337, ptr %3, !DIExpression(), !3348)
    #dbg_value(ptr %0, !2902, !DIExpression(), !3348)
    #dbg_value(i32 %11, !2903, !DIExpression(), !3348)
    #dbg_value(i32 12288, !2904, !DIExpression(), !3348)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !3350
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 8 dereferenceable(48) %3, i8 0, i64 16, i1 false), !dbg !3351, !DIAssignID !3352
    #dbg_assign(i8 0, !2905, !DIExpression(), !3352, ptr %3, !DIExpression(), !3348)
    #dbg_assign(i8 0, !2905, !DIExpression(DW_OP_LLVM_fragment, 128, 256), !3353, ptr poison, !DIExpression(), !3348)
  store i32 268435458, ptr %3, align 8, !dbg !3351, !DIAssignID !3354
    #dbg_assign(i32 268435458, !2905, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !3354, ptr %3, !DIExpression(), !3348)
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !3355
  store i32 1342177282, ptr %12, align 4, !dbg !3351, !DIAssignID !3356
    #dbg_assign(i32 1342177282, !2905, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !3356, ptr %12, !DIExpression(), !3348)
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3355
  store i64 1152921504606879745, ptr %13, align 8, !dbg !3351, !DIAssignID !3357
    #dbg_assign(i64 1152921504606879745, !2905, !DIExpression(DW_OP_LLVM_fragment, 128, 64), !3357, ptr %13, !DIExpression(), !3348)
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !3355
  store i64 14, ptr %14, align 8, !dbg !3351, !DIAssignID !3358
    #dbg_assign(i64 14, !2905, !DIExpression(DW_OP_LLVM_fragment, 192, 64), !3358, ptr %14, !DIExpression(), !3348)
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 40, !dbg !3355
  store i64 80, ptr %15, align 8, !dbg !3351, !DIAssignID !3359
    #dbg_assign(i64 80, !2905, !DIExpression(DW_OP_LLVM_fragment, 320, 64), !3359, ptr %15, !DIExpression(), !3348)
  %16 = shl i32 %11, 6, !dbg !3360
  %17 = ptrtoint ptr %0 to i64, !dbg !3361
  %18 = trunc i64 %17 to i32, !dbg !3361
  %19 = add i32 %16, %18, !dbg !3362
  %20 = inttoptr i32 %19 to ptr addrspace(271), !dbg !3363
    #dbg_value(ptr addrspace(271) %20, !2915, !DIExpression(), !3348)
    #dbg_value(i32 12288, !2917, !DIExpression(DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_stack_value), !3348)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 8, !dbg !3364
  %22 = load i32, ptr addrspace(271) %21, align 8, !dbg !3364
  %23 = icmp eq i32 %22, 0, !dbg !3365
    #dbg_value(i64 12288, !2917, !DIExpression(), !3348)
    #dbg_value(i32 poison, !2903, !DIExpression(), !3348)
  %24 = select i1 %23, i32 0, i32 %16, !dbg !3366
  %25 = add i32 %24, %18, !dbg !3367
  %26 = inttoptr i32 %25 to ptr addrspace(271), !dbg !3368
    #dbg_value(ptr addrspace(271) %26, !2916, !DIExpression(), !3348)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 24, !dbg !3369
  %28 = load i32, ptr addrspace(271) %27, align 8, !dbg !3369
  %29 = zext i32 %28 to i64, !dbg !3370
  %30 = shl i64 %29, 48, !dbg !3371
  %31 = or disjoint i64 %30, 52776558133248, !dbg !3372
  %32 = getelementptr inbounds nuw i8, ptr %3, i64 32, !dbg !3373
  store i64 %31, ptr %32, align 8, !dbg !3374, !DIAssignID !3375
    #dbg_assign(i64 %31, !2905, !DIExpression(DW_OP_LLVM_fragment, 256, 64), !3375, ptr %32, !DIExpression(), !3348)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 48) #13, !dbg !3376
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 56, !dbg !3377
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 8, !dbg !3377
  %35 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !3378
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 8, !dbg !3379
  %37 = load i32, ptr addrspace(271) %36, align 8, !dbg !3379
  call void @Dma_AddRef(ptr noundef %35, i32 noundef %37) #13, !dbg !3380
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 16, !dbg !3381
  %39 = load i32, ptr addrspace(271) %38, align 8, !dbg !3381
    #dbg_value(i32 poison, !2904, !DIExpression(), !3348)
  %40 = add i32 %39, 12352, !dbg !3382
    #dbg_value(i32 %40, !2904, !DIExpression(), !3348)
  %41 = sext i32 %40 to i64, !dbg !3383
  %42 = shl nsw i64 %41, 32, !dbg !3384
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 28, !dbg !3385
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !3385
  %45 = zext i32 %44 to i64, !dbg !3386
  %46 = shl i64 %45, 48, !dbg !3387
  %47 = or i64 %42, %46, !dbg !3388
  store i64 %47, ptr %32, align 8, !dbg !3389, !DIAssignID !3390
    #dbg_assign(i64 %47, !2905, !DIExpression(DW_OP_LLVM_fragment, 256, 64), !3390, ptr %32, !DIExpression(), !3348)
  call void @Dma_AddData(ptr noundef nonnull %3, i32 noundef 48) #13, !dbg !3391
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 60, !dbg !3392
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !3392
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !3393
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 12, !dbg !3394
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !3394
  call void @Dma_AddRef(ptr noundef %50, i32 noundef %52) #13, !dbg !3395
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 48, !dbg !3396
  %54 = load i64, ptr addrspace(271) %53, align 8, !dbg !3397
    #dbg_value(i64 %54, !2918, !DIExpression(), !3348)
  %55 = shl i64 %41, 37, !dbg !3398
    #dbg_value(i64 poison, !2918, !DIExpression(), !3348)
    #dbg_value(i64 poison, !2918, !DIExpression(), !3348)
  %56 = or i64 %55, %54, !dbg !3399
  %57 = or i64 %56, 17179881472, !dbg !3399
    #dbg_value(i64 %57, !2918, !DIExpression(), !3348)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !3400
    #dbg_value(i64 %57, !3335, !DIExpression(), !3338)
  call void @Dma_AddTexFlush() #13, !dbg !3401
  %58 = load i32, ptr %1, align 4, !dbg !3402
  %59 = and i32 %58, 64, !dbg !3404
  %60 = icmp eq i32 %59, 0, !dbg !3405
  br i1 %60, label %63, label %62, !dbg !3406

61:                                               ; preds = %7
  tail call void @FlashDraw_FlatQuad(ptr noundef nonnull %1) #14, !dbg !3407
  br label %101, !dbg !3409

62:                                               ; preds = %9
  call void @Gfx_ClearScreen(i32 noundef 16777215, i32 noundef 0) #13, !dbg !3410
  call void @FlashDraw_MaskQuad(ptr noundef nonnull %1, i64 noundef %57, i32 noundef 1) #14, !dbg !3412
  br label %101, !dbg !3413

63:                                               ; preds = %9
  %64 = and i32 %58, 32, !dbg !3414
  %65 = icmp eq i32 %64, 0, !dbg !3416
  br i1 %65, label %67, label %66, !dbg !3417

66:                                               ; preds = %63
  call void @FlashDraw_MaskQuad(ptr noundef nonnull %1, i64 noundef %57, i32 noundef 0) #14, !dbg !3418
  br label %101, !dbg !3420

67:                                               ; preds = %63
  %68 = call ptr @Dma_BeginDirect() #13, !dbg !3421
  %69 = addrspacecast ptr %68 to ptr addrspace(271), !dbg !3422
    #dbg_value(ptr addrspace(271) %69, !3336, !DIExpression(), !3338)
  store i64 1152921504606879750, ptr addrspace(271) %69, align 8, !dbg !3423
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 8, !dbg !3424
  store i64 14, ptr addrspace(271) %70, align 8, !dbg !3425
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 16, !dbg !3426
    #dbg_value(ptr addrspace(271) %71, !3336, !DIExpression(), !3338)
  %72 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gGfx, i64 564), align 4, !dbg !3427
  %73 = and i32 %72, 1, !dbg !3428
  %74 = icmp eq i32 %73, 0, !dbg !3429
  %75 = select i1 %74, i64 524400, i64 524288, !dbg !3430
  store i64 %75, ptr addrspace(271) %71, align 8, !dbg !3431
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 24, !dbg !3432
  store i64 76, ptr addrspace(271) %76, align 8, !dbg !3433
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 32, !dbg !3434
    #dbg_value(ptr addrspace(271) %77, !3336, !DIExpression(), !3338)
  store i64 1, ptr addrspace(271) %77, align 8, !dbg !3435
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 40, !dbg !3436
  store i64 70, ptr addrspace(271) %78, align 8, !dbg !3437
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 48, !dbg !3438
    #dbg_value(ptr addrspace(271) %79, !3336, !DIExpression(), !3338)
  %80 = load i32, ptr %1, align 4, !dbg !3439
  %81 = and i32 %80, 8, !dbg !3441
  %82 = icmp eq i32 %81, 0, !dbg !3442
  %83 = and i32 %80, 16, !dbg !3443
  %84 = icmp eq i32 %83, 0, !dbg !3443
  %85 = select i1 %84, i64 68, i64 66, !dbg !3443
  %86 = select i1 %82, i64 %85, i64 72, !dbg !3443
  store i64 %86, ptr addrspace(271) %79, align 8, !dbg !3444
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 56, !dbg !3445
  store i64 66, ptr addrspace(271) %87, align 8, !dbg !3446
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 64, !dbg !3447
    #dbg_value(ptr addrspace(271) %88, !3336, !DIExpression(), !3338)
  store i64 96, ptr addrspace(271) %88, align 8, !dbg !3448
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 72, !dbg !3449
  store i64 20, ptr addrspace(271) %89, align 8, !dbg !3450
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 80, !dbg !3451
    #dbg_value(ptr addrspace(271) %90, !3336, !DIExpression(), !3338)
  store i64 196608, ptr addrspace(271) %90, align 8, !dbg !3452
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 88, !dbg !3453
  store i64 71, ptr addrspace(271) %91, align 8, !dbg !3454
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 96, !dbg !3455
    #dbg_value(ptr addrspace(271) %92, !3336, !DIExpression(), !3338)
  %93 = load i32, ptr %1, align 4, !dbg !3456
  %94 = and i32 %93, 4, !dbg !3458
  %95 = icmp eq i32 %94, 0, !dbg !3459
  %96 = select i1 %95, i64 5, i64 0
  store i64 %96, ptr addrspace(271) %92, align 8, !dbg !3460
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 104, !dbg !3461
  store i64 8, ptr addrspace(271) %97, align 8, !dbg !3462
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 112, !dbg !3463
    #dbg_value(ptr addrspace(271) %98, !3336, !DIExpression(), !3338)
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !3464
  %100 = call ptr @FlashDraw_PutSprite(ptr noundef %99, ptr noundef nonnull %1, i64 noundef %57) #14, !dbg !3465
  call void @Dma_EndDirect(ptr noundef nonnull %100) #13, !dbg !3466
  br label %101, !dbg !3467

101:                                              ; preds = %2, %67, %66, %62, %61
  ret void, !dbg !3468
}

; Function Attrs: noimplicitfloat
declare !dbg !3469 dso_local void @Dma_AddTexFlush() local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !3472 dso_local void @Gfx_ClearScreen(i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @FlashDraw_TransformQuad(ptr noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(address_is_null) %3, ptr noundef readonly captures(none) %4) local_unnamed_addr #5 !dbg !3476 {
    #dbg_value(ptr %0, !3480, !DIExpression(), !3507)
    #dbg_value(ptr %1, !3481, !DIExpression(), !3507)
    #dbg_value(ptr %2, !3482, !DIExpression(), !3507)
    #dbg_value(ptr %3, !3483, !DIExpression(), !3507)
    #dbg_value(ptr %4, !3484, !DIExpression(), !3507)
    #dbg_value(i32 0, !3485, !DIExpression(), !3507)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %7 = addrspacecast ptr %6 to ptr addrspace(271)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 8
  %9 = addrspacecast ptr %8 to ptr addrspace(271)
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 12
  %11 = getelementptr inbounds nuw i8, ptr %1, i64 8
  %12 = getelementptr inbounds nuw i8, ptr %1, i64 4
  %13 = getelementptr inbounds nuw i8, ptr %1, i64 16
  %14 = getelementptr inbounds nuw i8, ptr %1, i64 20
  %15 = icmp eq ptr %3, null
    #dbg_value(i32 0, !3485, !DIExpression(), !3507)
  %16 = getelementptr inbounds nuw i8, ptr %4, i64 4
    #dbg_value(i32 0, !3485, !DIExpression(), !3507)
    #dbg_value(ptr addrspace(271) %7, !3490, !DIExpression(), !3508)
    #dbg_value(ptr addrspace(271) %9, !3495, !DIExpression(), !3508)
    #dbg_value(ptr addrspace(271) %7, !3496, !DIExpression(), !3508)
    #dbg_value(ptr addrspace(271) %9, !3497, !DIExpression(), !3508)
  %17 = load float, ptr addrspace(271) %7, align 4, !dbg !3509
    #dbg_value(float %17, !3486, !DIExpression(), !3507)
  %18 = load float, ptr addrspace(271) %9, align 4, !dbg !3510
    #dbg_value(float %18, !3487, !DIExpression(), !3507)
  %19 = load float, ptr %1, align 4, !dbg !3511
  %20 = fmul float %17, %19, !dbg !3512
  %21 = load float, ptr %10, align 4, !dbg !3513
  %22 = fmul float %18, %21, !dbg !3514
  %23 = fadd float %20, %22, !dbg !3515
  %24 = load float, ptr %11, align 4, !dbg !3516
  %25 = fadd float %24, %23, !dbg !3517
  store float %25, ptr addrspace(271) %7, align 4, !dbg !3518
  %26 = load float, ptr %12, align 4, !dbg !3519
  %27 = fmul float %17, %26, !dbg !3520
  %28 = load float, ptr %13, align 4, !dbg !3521
  %29 = fmul float %18, %28, !dbg !3522
  %30 = fadd float %27, %29, !dbg !3523
  %31 = load float, ptr %14, align 4, !dbg !3524
  %32 = fadd float %31, %30, !dbg !3525
  store float %32, ptr addrspace(271) %9, align 4, !dbg !3526
  br i1 %15, label %33, label %40, !dbg !3527

33:                                               ; preds = %5
  %34 = load i32, ptr %4, align 4, !dbg !3529
  %35 = sitofp i32 %34 to float, !dbg !3531
  %36 = fadd float %25, %35, !dbg !3532
  store float %36, ptr addrspace(271) %7, align 4, !dbg !3533
  %37 = load i32, ptr %16, align 4, !dbg !3534
  %38 = sitofp i32 %37 to float, !dbg !3535
  %39 = fadd float %32, %38, !dbg !3536
  store float %39, ptr addrspace(271) %9, align 4, !dbg !3537
  br label %40, !dbg !3538

40:                                               ; preds = %33, %5
    #dbg_value(i32 1, !3485, !DIExpression(), !3507)
    #dbg_value(ptr addrspace(271) %7, !3490, !DIExpression(), !3508)
    #dbg_value(ptr addrspace(271) %9, !3495, !DIExpression(), !3508)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !3539
    #dbg_value(ptr addrspace(271) %41, !3496, !DIExpression(), !3508)
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !3540
    #dbg_value(ptr addrspace(271) %42, !3497, !DIExpression(), !3508)
  %43 = load float, ptr addrspace(271) %41, align 4, !dbg !3541
    #dbg_value(float %43, !3486, !DIExpression(), !3507)
  %44 = load float, ptr addrspace(271) %42, align 4, !dbg !3542
    #dbg_value(float %44, !3487, !DIExpression(), !3507)
  %45 = load float, ptr %1, align 4, !dbg !3511
  %46 = fmul float %43, %45, !dbg !3512
  %47 = load float, ptr %10, align 4, !dbg !3513
  %48 = fmul float %44, %47, !dbg !3514
  %49 = fadd float %46, %48, !dbg !3515
  %50 = load float, ptr %11, align 4, !dbg !3516
  %51 = fadd float %50, %49, !dbg !3543
  store float %51, ptr addrspace(271) %41, align 4, !dbg !3544
  %52 = load float, ptr %12, align 4, !dbg !3519
  %53 = fmul float %43, %52, !dbg !3520
  %54 = load float, ptr %13, align 4, !dbg !3521
  %55 = fmul float %44, %54, !dbg !3522
  %56 = fadd float %53, %55, !dbg !3523
  %57 = load float, ptr %14, align 4, !dbg !3524
  %58 = fadd float %57, %56, !dbg !3545
  store float %58, ptr addrspace(271) %42, align 4, !dbg !3546
  br i1 %15, label %59, label %66, !dbg !3547

59:                                               ; preds = %40
  %60 = load i32, ptr %4, align 4, !dbg !3529
  %61 = sitofp i32 %60 to float, !dbg !3531
  %62 = fadd float %51, %61, !dbg !3548
  store float %62, ptr addrspace(271) %41, align 4, !dbg !3549
  %63 = load i32, ptr %16, align 4, !dbg !3534
  %64 = sitofp i32 %63 to float, !dbg !3535
  %65 = fadd float %58, %64, !dbg !3550
  store float %65, ptr addrspace(271) %42, align 4, !dbg !3551
  br label %66, !dbg !3538

66:                                               ; preds = %59, %40
    #dbg_value(i32 2, !3485, !DIExpression(), !3507)
    #dbg_value(ptr addrspace(271) %7, !3490, !DIExpression(), !3508)
    #dbg_value(ptr addrspace(271) %9, !3495, !DIExpression(), !3508)
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !3552
    #dbg_value(ptr addrspace(271) %67, !3496, !DIExpression(), !3508)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !3553
    #dbg_value(ptr addrspace(271) %68, !3497, !DIExpression(), !3508)
  %69 = load float, ptr addrspace(271) %67, align 4, !dbg !3554
    #dbg_value(float %69, !3486, !DIExpression(), !3507)
  %70 = load float, ptr addrspace(271) %68, align 4, !dbg !3555
    #dbg_value(float %70, !3487, !DIExpression(), !3507)
  %71 = load float, ptr %1, align 4, !dbg !3511
  %72 = fmul float %69, %71, !dbg !3512
  %73 = load float, ptr %10, align 4, !dbg !3513
  %74 = fmul float %70, %73, !dbg !3514
  %75 = fadd float %72, %74, !dbg !3515
  %76 = load float, ptr %11, align 4, !dbg !3516
  %77 = fadd float %76, %75, !dbg !3556
  store float %77, ptr addrspace(271) %67, align 4, !dbg !3557
  %78 = load float, ptr %12, align 4, !dbg !3519
  %79 = fmul float %69, %78, !dbg !3520
  %80 = load float, ptr %13, align 4, !dbg !3521
  %81 = fmul float %70, %80, !dbg !3522
  %82 = fadd float %79, %81, !dbg !3523
  %83 = load float, ptr %14, align 4, !dbg !3524
  %84 = fadd float %83, %82, !dbg !3558
  store float %84, ptr addrspace(271) %68, align 4, !dbg !3559
  br i1 %15, label %85, label %92, !dbg !3560

85:                                               ; preds = %66
  %86 = load i32, ptr %4, align 4, !dbg !3529
  %87 = sitofp i32 %86 to float, !dbg !3531
  %88 = fadd float %77, %87, !dbg !3561
  store float %88, ptr addrspace(271) %67, align 4, !dbg !3562
  %89 = load i32, ptr %16, align 4, !dbg !3534
  %90 = sitofp i32 %89 to float, !dbg !3535
  %91 = fadd float %84, %90, !dbg !3563
  store float %91, ptr addrspace(271) %68, align 4, !dbg !3564
  br label %92, !dbg !3538

92:                                               ; preds = %85, %66
  %93 = phi float [ %91, %85 ], [ %84, %66 ], !dbg !3565
    #dbg_value(i32 3, !3485, !DIExpression(), !3507)
  %94 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !3566
  %95 = load float, ptr %94, align 4, !dbg !3566
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3567
  %97 = load float, ptr %96, align 4, !dbg !3567
  %98 = fadd float %95, %97, !dbg !3568
  %99 = load float, ptr %6, align 4, !dbg !3569
  %100 = fsub float %98, %99, !dbg !3570
  %101 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3571
  store float %100, ptr %101, align 4, !dbg !3572
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !3573
  %103 = load float, ptr %102, align 4, !dbg !3573
  %104 = fadd float %103, %93, !dbg !3574
  %105 = load float, ptr %8, align 4, !dbg !3575
  %106 = fsub float %104, %105, !dbg !3576
  %107 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3577
  store float %106, ptr %107, align 4, !dbg !3578
  %108 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !3579
  %109 = load i32, ptr %108, align 4, !dbg !3580
  %110 = sitofp i32 %109 to float, !dbg !3581
  %111 = load float, ptr %2, align 4, !dbg !3582
  %112 = fmul float %111, %110, !dbg !3583
  %113 = fptosi float %112 to i32, !dbg !3584
  %114 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !3585
  %115 = load i16, ptr %114, align 4, !dbg !3586
  %116 = sext i16 %115 to i32, !dbg !3586
  %117 = add nsw i32 %113, %116, !dbg !3587
    #dbg_value(i32 %117, !3588, !DIExpression(), !3593)
  %118 = tail call i32 @llvm.smax.i32(i32 %117, i32 0), !dbg !3595
  %119 = tail call noundef range(i32 0, 256) i32 @llvm.umin.i32(i32 %118, i32 255), !dbg !3595
  store i32 %119, ptr %108, align 4, !dbg !3596
  %120 = getelementptr inbounds nuw i8, ptr %0, i64 60, !dbg !3597
  %121 = load i32, ptr %120, align 4, !dbg !3597
  %122 = sitofp i32 %121 to float, !dbg !3598
  %123 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !3599
  %124 = load float, ptr %123, align 4, !dbg !3599
  %125 = fmul float %124, %122, !dbg !3600
  %126 = fptosi float %125 to i32, !dbg !3601
  %127 = getelementptr inbounds nuw i8, ptr %2, i64 18, !dbg !3602
  %128 = load i16, ptr %127, align 2, !dbg !3602
  %129 = sext i16 %128 to i32, !dbg !3602
  %130 = add nsw i32 %126, %129, !dbg !3603
    #dbg_value(i32 %130, !3588, !DIExpression(), !3604)
  %131 = tail call i32 @llvm.smax.i32(i32 %130, i32 0), !dbg !3606
  %132 = tail call noundef range(i32 0, 256) i32 @llvm.umin.i32(i32 %131, i32 255), !dbg !3606
  store i32 %132, ptr %120, align 4, !dbg !3607
  %133 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !3608
  %134 = load i32, ptr %133, align 4, !dbg !3608
  %135 = sitofp i32 %134 to float, !dbg !3609
  %136 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !3610
  %137 = load float, ptr %136, align 4, !dbg !3610
  %138 = fmul float %137, %135, !dbg !3611
  %139 = fptosi float %138 to i32, !dbg !3612
  %140 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !3613
  %141 = load i16, ptr %140, align 4, !dbg !3613
  %142 = sext i16 %141 to i32, !dbg !3613
  %143 = add nsw i32 %139, %142, !dbg !3614
    #dbg_value(i32 %143, !3588, !DIExpression(), !3615)
  %144 = tail call i32 @llvm.smax.i32(i32 %143, i32 0), !dbg !3617
  %145 = tail call noundef range(i32 0, 256) i32 @llvm.umin.i32(i32 %144, i32 255), !dbg !3617
  store i32 %145, ptr %133, align 4, !dbg !3618
  %146 = getelementptr inbounds nuw i8, ptr %0, i64 68, !dbg !3619
  %147 = load i32, ptr %146, align 4, !dbg !3619
  %148 = sitofp i32 %147 to float, !dbg !3620
  %149 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !3621
  %150 = load float, ptr %149, align 4, !dbg !3621
  %151 = fmul float %150, %148, !dbg !3622
  %152 = fptosi float %151 to i32, !dbg !3623
  %153 = getelementptr inbounds nuw i8, ptr %2, i64 22, !dbg !3624
  %154 = load i16, ptr %153, align 2, !dbg !3624
  %155 = sext i16 %154 to i32, !dbg !3624
  %156 = add nsw i32 %152, %155, !dbg !3625
    #dbg_value(i32 %156, !3588, !DIExpression(), !3626)
  %157 = tail call i32 @llvm.smax.i32(i32 %156, i32 0), !dbg !3628
  %158 = tail call noundef range(i32 0, 256) i32 @llvm.umin.i32(i32 %157, i32 255), !dbg !3628
  store i32 %158, ptr %146, align 4, !dbg !3629
  br i1 %15, label %460, label %159, !dbg !3630

159:                                              ; preds = %92
  %160 = getelementptr inbounds nuw i8, ptr %3, i64 48, !dbg !3631
  %161 = load float, ptr %160, align 4, !dbg !3632
    #dbg_value(float %161, !3488, !DIExpression(), !3507)
  %162 = getelementptr inbounds nuw i8, ptr %3, i64 64, !dbg !3633
  %163 = load float, ptr %162, align 4, !dbg !3634
    #dbg_value(float %163, !3489, !DIExpression(), !3507)
  %164 = load i32, ptr %3, align 4, !dbg !3635
  %165 = and i32 %164, 16, !dbg !3637
  %166 = icmp eq i32 %165, 0, !dbg !3638
  br i1 %166, label %174, label %167, !dbg !3639

167:                                              ; preds = %159
  %168 = getelementptr inbounds nuw i8, ptr %3, i64 16, !dbg !3640
  %169 = load float, ptr %168, align 4, !dbg !3640
  %170 = fmul float %161, %169, !dbg !3642
    #dbg_value(float %170, !3488, !DIExpression(), !3507)
  %171 = getelementptr inbounds nuw i8, ptr %3, i64 20, !dbg !3643
  %172 = load float, ptr %171, align 4, !dbg !3643
  %173 = fmul float %163, %172, !dbg !3644
    #dbg_value(float %173, !3489, !DIExpression(), !3507)
  br label %174, !dbg !3645

174:                                              ; preds = %167, %159
  %175 = phi float [ %173, %167 ], [ %163, %159 ], !dbg !3646
  %176 = phi float [ %170, %167 ], [ %161, %159 ], !dbg !3646
    #dbg_value(float %176, !3488, !DIExpression(), !3507)
    #dbg_value(float %175, !3489, !DIExpression(), !3507)
    #dbg_value(i32 0, !3485, !DIExpression(), !3507)
  %177 = getelementptr inbounds nuw i8, ptr %3, i64 60
  %178 = getelementptr inbounds nuw i8, ptr %3, i64 56
  %179 = getelementptr inbounds nuw i8, ptr %3, i64 52
  %180 = getelementptr inbounds nuw i8, ptr %3, i64 68
    #dbg_value(i32 0, !3485, !DIExpression(), !3507)
  %181 = getelementptr inbounds nuw i8, ptr %3, i64 4
  %182 = getelementptr inbounds nuw i8, ptr %3, i64 8
    #dbg_value(i32 0, !3485, !DIExpression(), !3507)
    #dbg_value(ptr addrspace(271) %7, !3498, !DIExpression(), !3647)
    #dbg_value(ptr addrspace(271) %9, !3504, !DIExpression(), !3647)
    #dbg_value(ptr addrspace(271) %7, !3505, !DIExpression(), !3647)
    #dbg_value(ptr addrspace(271) %9, !3506, !DIExpression(), !3647)
    #dbg_value(float %99, !3486, !DIExpression(), !3507)
    #dbg_value(float %105, !3487, !DIExpression(), !3507)
  %183 = fmul float %176, %99, !dbg !3648
  %184 = load float, ptr %177, align 4, !dbg !3649
  %185 = fmul float %105, %184, !dbg !3650
  %186 = fadd float %183, %185, !dbg !3651
  %187 = load float, ptr %178, align 4, !dbg !3652
  %188 = fadd float %187, %186, !dbg !3653
  store float %188, ptr addrspace(271) %7, align 4, !dbg !3654
  %189 = load float, ptr %179, align 4, !dbg !3655
  %190 = fmul float %99, %189, !dbg !3656
  %191 = fmul float %175, %105, !dbg !3657
  %192 = fadd float %191, %190, !dbg !3658
  %193 = load float, ptr %180, align 4, !dbg !3659
  %194 = fadd float %193, %192, !dbg !3660
  store float %194, ptr addrspace(271) %9, align 4, !dbg !3661
  %195 = load i32, ptr %3, align 4, !dbg !3662
  %196 = and i32 %195, 2, !dbg !3664
  %197 = icmp eq i32 %196, 0, !dbg !3665
  br i1 %197, label %204, label %198, !dbg !3666

198:                                              ; preds = %174
  %199 = load float, ptr %181, align 4, !dbg !3667
  %200 = fadd float %188, %199, !dbg !3669
  store float %200, ptr addrspace(271) %7, align 4, !dbg !3670
  %201 = load float, ptr %182, align 4, !dbg !3671
  %202 = fadd float %194, %201, !dbg !3672
  store float %202, ptr addrspace(271) %9, align 4, !dbg !3673
  %203 = load i32, ptr %3, align 4, !dbg !3674
  br label %204, !dbg !3676

204:                                              ; preds = %198, %174
  %205 = phi float [ %202, %198 ], [ %194, %174 ]
  %206 = phi float [ %200, %198 ], [ %188, %174 ]
  %207 = phi i32 [ %203, %198 ], [ %195, %174 ], !dbg !3674
  %208 = and i32 %207, 512, !dbg !3677
  %209 = icmp eq i32 %208, 0, !dbg !3678
  br i1 %209, label %210, label %217, !dbg !3679

210:                                              ; preds = %204
  %211 = load i32, ptr %4, align 4, !dbg !3680
  %212 = sitofp i32 %211 to float, !dbg !3682
  %213 = fadd float %206, %212, !dbg !3683
  store float %213, ptr addrspace(271) %7, align 4, !dbg !3684
  %214 = load i32, ptr %16, align 4, !dbg !3685
  %215 = sitofp i32 %214 to float, !dbg !3686
  %216 = fadd float %205, %215, !dbg !3687
  store float %216, ptr addrspace(271) %9, align 4, !dbg !3688
  br label %217, !dbg !3689

217:                                              ; preds = %210, %204
    #dbg_value(i32 1, !3485, !DIExpression(), !3507)
    #dbg_value(ptr addrspace(271) %7, !3498, !DIExpression(), !3647)
    #dbg_value(ptr addrspace(271) %9, !3504, !DIExpression(), !3647)
    #dbg_value(ptr addrspace(271) %41, !3505, !DIExpression(), !3647)
    #dbg_value(ptr addrspace(271) %42, !3506, !DIExpression(), !3647)
  %218 = load float, ptr addrspace(271) %41, align 4, !dbg !3690
    #dbg_value(float %218, !3486, !DIExpression(), !3507)
  %219 = load float, ptr addrspace(271) %42, align 4, !dbg !3691
    #dbg_value(float %219, !3487, !DIExpression(), !3507)
  %220 = fmul float %176, %218, !dbg !3648
  %221 = load float, ptr %177, align 4, !dbg !3649
  %222 = fmul float %219, %221, !dbg !3650
  %223 = fadd float %220, %222, !dbg !3651
  %224 = load float, ptr %178, align 4, !dbg !3652
  %225 = fadd float %224, %223, !dbg !3692
  store float %225, ptr addrspace(271) %41, align 4, !dbg !3693
  %226 = load float, ptr %179, align 4, !dbg !3655
  %227 = fmul float %218, %226, !dbg !3656
  %228 = fmul float %175, %219, !dbg !3657
  %229 = fadd float %228, %227, !dbg !3658
  %230 = load float, ptr %180, align 4, !dbg !3659
  %231 = fadd float %230, %229, !dbg !3694
  store float %231, ptr addrspace(271) %42, align 4, !dbg !3695
  %232 = load i32, ptr %3, align 4, !dbg !3662
  %233 = and i32 %232, 2, !dbg !3664
  %234 = icmp eq i32 %233, 0, !dbg !3696
  br i1 %234, label %241, label %235, !dbg !3697

235:                                              ; preds = %217
  %236 = load float, ptr %181, align 4, !dbg !3667
  %237 = fadd float %225, %236, !dbg !3698
  store float %237, ptr addrspace(271) %41, align 4, !dbg !3699
  %238 = load float, ptr %182, align 4, !dbg !3671
  %239 = fadd float %231, %238, !dbg !3700
  store float %239, ptr addrspace(271) %42, align 4, !dbg !3701
  %240 = load i32, ptr %3, align 4, !dbg !3674
  br label %241, !dbg !3676

241:                                              ; preds = %235, %217
  %242 = phi float [ %239, %235 ], [ %231, %217 ]
  %243 = phi float [ %237, %235 ], [ %225, %217 ]
  %244 = phi i32 [ %240, %235 ], [ %232, %217 ], !dbg !3674
  %245 = and i32 %244, 512, !dbg !3677
  %246 = icmp eq i32 %245, 0, !dbg !3702
  br i1 %246, label %247, label %254, !dbg !3703

247:                                              ; preds = %241
  %248 = load i32, ptr %4, align 4, !dbg !3680
  %249 = sitofp i32 %248 to float, !dbg !3682
  %250 = fadd float %243, %249, !dbg !3704
  store float %250, ptr addrspace(271) %41, align 4, !dbg !3705
  %251 = load i32, ptr %16, align 4, !dbg !3685
  %252 = sitofp i32 %251 to float, !dbg !3686
  %253 = fadd float %242, %252, !dbg !3706
  store float %253, ptr addrspace(271) %42, align 4, !dbg !3707
  br label %254, !dbg !3689

254:                                              ; preds = %247, %241
    #dbg_value(i32 2, !3485, !DIExpression(), !3507)
    #dbg_value(ptr addrspace(271) %7, !3498, !DIExpression(), !3647)
    #dbg_value(ptr addrspace(271) %9, !3504, !DIExpression(), !3647)
    #dbg_value(ptr addrspace(271) %67, !3505, !DIExpression(), !3647)
    #dbg_value(ptr addrspace(271) %68, !3506, !DIExpression(), !3647)
  %255 = load float, ptr addrspace(271) %67, align 4, !dbg !3708
    #dbg_value(float %255, !3486, !DIExpression(), !3507)
  %256 = load float, ptr addrspace(271) %68, align 4, !dbg !3709
    #dbg_value(float %256, !3487, !DIExpression(), !3507)
  %257 = fmul float %176, %255, !dbg !3648
  %258 = load float, ptr %177, align 4, !dbg !3649
  %259 = fmul float %256, %258, !dbg !3650
  %260 = fadd float %257, %259, !dbg !3651
  %261 = load float, ptr %178, align 4, !dbg !3652
  %262 = fadd float %261, %260, !dbg !3710
  store float %262, ptr addrspace(271) %67, align 4, !dbg !3711
  %263 = load float, ptr %179, align 4, !dbg !3655
  %264 = fmul float %255, %263, !dbg !3656
  %265 = fmul float %175, %256, !dbg !3657
  %266 = fadd float %265, %264, !dbg !3658
  %267 = load float, ptr %180, align 4, !dbg !3659
  %268 = fadd float %267, %266, !dbg !3712
  store float %268, ptr addrspace(271) %68, align 4, !dbg !3713
  %269 = load i32, ptr %3, align 4, !dbg !3662
  %270 = and i32 %269, 2, !dbg !3664
  %271 = icmp eq i32 %270, 0, !dbg !3714
  br i1 %271, label %278, label %272, !dbg !3715

272:                                              ; preds = %254
  %273 = load float, ptr %181, align 4, !dbg !3667
  %274 = fadd float %262, %273, !dbg !3716
  store float %274, ptr addrspace(271) %67, align 4, !dbg !3717
  %275 = load float, ptr %182, align 4, !dbg !3671
  %276 = fadd float %268, %275, !dbg !3718
  store float %276, ptr addrspace(271) %68, align 4, !dbg !3719
  %277 = load i32, ptr %3, align 4, !dbg !3674
  br label %278, !dbg !3676

278:                                              ; preds = %272, %254
  %279 = phi float [ %276, %272 ], [ %268, %254 ]
  %280 = phi float [ %274, %272 ], [ %262, %254 ]
  %281 = phi i32 [ %277, %272 ], [ %269, %254 ], !dbg !3674
  %282 = and i32 %281, 512, !dbg !3677
  %283 = icmp eq i32 %282, 0, !dbg !3720
  br i1 %283, label %284, label %291, !dbg !3721

284:                                              ; preds = %278
  %285 = load i32, ptr %4, align 4, !dbg !3680
  %286 = sitofp i32 %285 to float, !dbg !3682
  %287 = fadd float %280, %286, !dbg !3722
  store float %287, ptr addrspace(271) %67, align 4, !dbg !3723
  %288 = load i32, ptr %16, align 4, !dbg !3685
  %289 = sitofp i32 %288 to float, !dbg !3686
  %290 = fadd float %279, %289, !dbg !3724
  store float %290, ptr addrspace(271) %68, align 4, !dbg !3725
  br label %291, !dbg !3689

291:                                              ; preds = %284, %278
  %292 = phi float [ %290, %284 ], [ %279, %278 ], !dbg !3726
    #dbg_value(i32 3, !3485, !DIExpression(), !3507)
  %293 = load float, ptr %94, align 4, !dbg !3727
  %294 = load float, ptr %96, align 4, !dbg !3728
  %295 = fadd float %293, %294, !dbg !3729
  %296 = load float, ptr %6, align 4, !dbg !3730
  %297 = fsub float %295, %296, !dbg !3731
  store float %297, ptr %101, align 4, !dbg !3732
  %298 = load float, ptr %102, align 4, !dbg !3733
  %299 = fadd float %298, %292, !dbg !3734
  %300 = load float, ptr %8, align 4, !dbg !3735
  %301 = fsub float %299, %300, !dbg !3736
  store float %301, ptr %107, align 4, !dbg !3737
  %302 = load i32, ptr %108, align 4, !dbg !3738
  %303 = sitofp i32 %302 to float, !dbg !3739
  %304 = getelementptr inbounds nuw i8, ptr %3, i64 84, !dbg !3740
  %305 = load float, ptr %304, align 4, !dbg !3741
  %306 = fmul float %305, %303, !dbg !3742
  %307 = fptosi float %306 to i32, !dbg !3743
  %308 = getelementptr inbounds nuw i8, ptr %3, i64 100, !dbg !3744
  %309 = load i16, ptr %308, align 4, !dbg !3745
  %310 = sext i16 %309 to i32, !dbg !3745
  %311 = add nsw i32 %307, %310, !dbg !3746
    #dbg_value(i32 %311, !3588, !DIExpression(), !3747)
  %312 = tail call i32 @llvm.smax.i32(i32 %311, i32 0), !dbg !3749
  %313 = tail call noundef range(i32 0, 256) i32 @llvm.umin.i32(i32 %312, i32 255), !dbg !3749
  store i32 %313, ptr %108, align 4, !dbg !3750
  %314 = load i32, ptr %120, align 4, !dbg !3751
  %315 = sitofp i32 %314 to float, !dbg !3752
  %316 = getelementptr inbounds nuw i8, ptr %3, i64 88, !dbg !3753
  %317 = load float, ptr %316, align 4, !dbg !3753
  %318 = fmul float %317, %315, !dbg !3754
  %319 = fptosi float %318 to i32, !dbg !3755
  %320 = getelementptr inbounds nuw i8, ptr %3, i64 102, !dbg !3756
  %321 = load i16, ptr %320, align 2, !dbg !3756
  %322 = sext i16 %321 to i32, !dbg !3756
  %323 = add nsw i32 %319, %322, !dbg !3757
    #dbg_value(i32 %323, !3588, !DIExpression(), !3758)
  %324 = tail call i32 @llvm.smax.i32(i32 %323, i32 0), !dbg !3760
  %325 = tail call noundef range(i32 0, 256) i32 @llvm.umin.i32(i32 %324, i32 255), !dbg !3760
  store i32 %325, ptr %120, align 4, !dbg !3761
  %326 = load i32, ptr %133, align 4, !dbg !3762
  %327 = sitofp i32 %326 to float, !dbg !3763
  %328 = getelementptr inbounds nuw i8, ptr %3, i64 92, !dbg !3764
  %329 = load float, ptr %328, align 4, !dbg !3764
  %330 = fmul float %329, %327, !dbg !3765
  %331 = fptosi float %330 to i32, !dbg !3766
  %332 = getelementptr inbounds nuw i8, ptr %3, i64 104, !dbg !3767
  %333 = load i16, ptr %332, align 4, !dbg !3767
  %334 = sext i16 %333 to i32, !dbg !3767
  %335 = add nsw i32 %331, %334, !dbg !3768
    #dbg_value(i32 %335, !3588, !DIExpression(), !3769)
  %336 = tail call i32 @llvm.smax.i32(i32 %335, i32 0), !dbg !3771
  %337 = tail call noundef range(i32 0, 256) i32 @llvm.umin.i32(i32 %336, i32 255), !dbg !3771
  store i32 %337, ptr %133, align 4, !dbg !3772
  %338 = load i32, ptr %146, align 4, !dbg !3773
  %339 = sitofp i32 %338 to float, !dbg !3774
  %340 = getelementptr inbounds nuw i8, ptr %3, i64 96, !dbg !3775
  %341 = load float, ptr %340, align 4, !dbg !3775
  %342 = fmul float %341, %339, !dbg !3776
  %343 = fptosi float %342 to i32, !dbg !3777
  %344 = getelementptr inbounds nuw i8, ptr %3, i64 106, !dbg !3778
  %345 = load i16, ptr %344, align 2, !dbg !3778
  %346 = sext i16 %345 to i32, !dbg !3778
  %347 = add nsw i32 %343, %346, !dbg !3779
    #dbg_value(i32 %347, !3588, !DIExpression(), !3780)
  %348 = tail call i32 @llvm.smax.i32(i32 %347, i32 0), !dbg !3782
  %349 = tail call noundef range(i32 0, 256) i32 @llvm.umin.i32(i32 %348, i32 255), !dbg !3782
  store i32 %349, ptr %146, align 4, !dbg !3783
  %350 = load i32, ptr %3, align 4, !dbg !3784
  %351 = and i32 %350, 32, !dbg !3786
  %352 = icmp eq i32 %351, 0, !dbg !3787
  br i1 %352, label %374, label %353, !dbg !3788

353:                                              ; preds = %291
  %354 = uitofp nneg i32 %313 to float, !dbg !3789
  %355 = getelementptr inbounds nuw i8, ptr %3, i64 24, !dbg !3791
  %356 = load float, ptr %355, align 4, !dbg !3791
  %357 = fmul float %356, %354, !dbg !3792
  %358 = fptosi float %357 to i32, !dbg !3793
    #dbg_value(i32 %358, !3588, !DIExpression(), !3794)
  %359 = tail call i32 @llvm.smax.i32(i32 %358, i32 0), !dbg !3796
  %360 = tail call noundef range(i32 0, 256) i32 @llvm.umin.i32(i32 %359, i32 255), !dbg !3796
  store i32 %360, ptr %108, align 4, !dbg !3797
  %361 = uitofp nneg i32 %325 to float, !dbg !3798
  %362 = load float, ptr %355, align 4, !dbg !3799
  %363 = fmul float %362, %361, !dbg !3800
  %364 = fptosi float %363 to i32, !dbg !3801
    #dbg_value(i32 %364, !3588, !DIExpression(), !3802)
  %365 = tail call i32 @llvm.smax.i32(i32 %364, i32 0), !dbg !3804
  %366 = tail call noundef range(i32 0, 256) i32 @llvm.umin.i32(i32 %365, i32 255), !dbg !3804
  store i32 %366, ptr %120, align 4, !dbg !3805
  %367 = uitofp nneg i32 %337 to float, !dbg !3806
  %368 = load float, ptr %355, align 4, !dbg !3807
  %369 = fmul float %368, %367, !dbg !3808
  %370 = fptosi float %369 to i32, !dbg !3809
    #dbg_value(i32 %370, !3588, !DIExpression(), !3810)
  %371 = tail call i32 @llvm.smax.i32(i32 %370, i32 0), !dbg !3812
  %372 = tail call noundef range(i32 0, 256) i32 @llvm.umin.i32(i32 %371, i32 255), !dbg !3812
  store i32 %372, ptr %133, align 4, !dbg !3813
  %373 = load i32, ptr %3, align 4, !dbg !3814
  br label %374, !dbg !3816

374:                                              ; preds = %353, %291
  %375 = phi i32 [ %373, %353 ], [ %350, %291 ], !dbg !3814
  %376 = and i32 %375, 8, !dbg !3817
  %377 = icmp eq i32 %376, 0, !dbg !3818
  br i1 %377, label %387, label %378, !dbg !3819

378:                                              ; preds = %374
  %379 = uitofp nneg i32 %349 to float, !dbg !3820
  %380 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !3822
  %381 = load float, ptr %380, align 4, !dbg !3822
  %382 = fmul float %381, %379, !dbg !3823
  %383 = fptosi float %382 to i32, !dbg !3824
    #dbg_value(i32 %383, !3588, !DIExpression(), !3825)
  %384 = tail call i32 @llvm.smax.i32(i32 %383, i32 0), !dbg !3827
  %385 = tail call noundef range(i32 0, 256) i32 @llvm.umin.i32(i32 %384, i32 255), !dbg !3827
  store i32 %385, ptr %146, align 4, !dbg !3828
  %386 = load i32, ptr %3, align 4, !dbg !3829
  br label %387, !dbg !3831

387:                                              ; preds = %378, %374
  %388 = phi i32 [ %386, %378 ], [ %375, %374 ], !dbg !3829
  %389 = and i32 %388, 4, !dbg !3832
  %390 = icmp eq i32 %389, 0, !dbg !3833
  br i1 %390, label %396, label %391, !dbg !3834

391:                                              ; preds = %387
  %392 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !3835
  %393 = getelementptr inbounds nuw i8, ptr %3, i64 28, !dbg !3837
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(20) %392, ptr noundef nonnull align 4 dereferenceable(20) %393, i64 16, i1 false), !dbg !3838
  %394 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !3839
  store i32 0, ptr %394, align 4, !dbg !3840
  %395 = load i32, ptr %3, align 4, !dbg !3841
  br label %396, !dbg !3843

396:                                              ; preds = %391, %387
  %397 = phi i32 [ %395, %391 ], [ %388, %387 ], !dbg !3841
  %398 = and i32 %397, 1, !dbg !3844
  %399 = icmp eq i32 %398, 0, !dbg !3845
  br i1 %399, label %405, label %400, !dbg !3846

400:                                              ; preds = %396
  %401 = getelementptr inbounds nuw i8, ptr %3, i64 44, !dbg !3847
  %402 = load i32, ptr %401, align 4, !dbg !3849
  %403 = getelementptr inbounds nuw i8, ptr %0, i64 52, !dbg !3850
  store i32 %402, ptr %403, align 4, !dbg !3851
  %404 = load i32, ptr %3, align 4, !dbg !3852
  br label %405, !dbg !3854

405:                                              ; preds = %400, %396
  %406 = phi i32 [ %404, %400 ], [ %397, %396 ], !dbg !3852
  %407 = and i32 %406, 64, !dbg !3855
  %408 = icmp eq i32 %407, 0, !dbg !3856
  br i1 %408, label %413, label %409, !dbg !3857

409:                                              ; preds = %405
  %410 = load i32, ptr %0, align 4, !dbg !3858
  %411 = or i32 %410, 1, !dbg !3860
  store i32 %411, ptr %0, align 4, !dbg !3861
  %412 = load i32, ptr %3, align 4, !dbg !3862
  br label %413, !dbg !3864

413:                                              ; preds = %409, %405
  %414 = phi i32 [ %412, %409 ], [ %406, %405 ], !dbg !3862
  %415 = and i32 %414, 128, !dbg !3865
  %416 = icmp eq i32 %415, 0, !dbg !3866
  br i1 %416, label %421, label %417, !dbg !3867

417:                                              ; preds = %413
  %418 = load i32, ptr %0, align 4, !dbg !3868
  %419 = or i32 %418, 2, !dbg !3870
  store i32 %419, ptr %0, align 4, !dbg !3871
  %420 = load i32, ptr %3, align 4, !dbg !3872
  br label %421, !dbg !3874

421:                                              ; preds = %417, %413
  %422 = phi i32 [ %420, %417 ], [ %414, %413 ], !dbg !3872
  %423 = and i32 %422, 256, !dbg !3875
  %424 = icmp eq i32 %423, 0, !dbg !3876
  br i1 %424, label %429, label %425, !dbg !3877

425:                                              ; preds = %421
  %426 = load i32, ptr %0, align 4, !dbg !3878
  %427 = or i32 %426, 4, !dbg !3880
  store i32 %427, ptr %0, align 4, !dbg !3881
  %428 = load i32, ptr %3, align 4, !dbg !3882
  br label %429, !dbg !3884

429:                                              ; preds = %425, %421
  %430 = phi i32 [ %428, %425 ], [ %422, %421 ], !dbg !3882
  %431 = and i32 %430, 1024, !dbg !3885
  %432 = icmp eq i32 %431, 0, !dbg !3886
  br i1 %432, label %437, label %433, !dbg !3887

433:                                              ; preds = %429
  %434 = load i32, ptr %0, align 4, !dbg !3888
  %435 = or i32 %434, 8, !dbg !3890
  store i32 %435, ptr %0, align 4, !dbg !3891
  %436 = load i32, ptr %3, align 4, !dbg !3892
  br label %437, !dbg !3894

437:                                              ; preds = %433, %429
  %438 = phi i32 [ %436, %433 ], [ %430, %429 ], !dbg !3892
  %439 = and i32 %438, 2048, !dbg !3895
  %440 = icmp eq i32 %439, 0, !dbg !3896
  br i1 %440, label %445, label %441, !dbg !3897

441:                                              ; preds = %437
  %442 = load i32, ptr %0, align 4, !dbg !3898
  %443 = or i32 %442, 16, !dbg !3900
  store i32 %443, ptr %0, align 4, !dbg !3901
  %444 = load i32, ptr %3, align 4, !dbg !3902
  br label %445, !dbg !3904

445:                                              ; preds = %441, %437
  %446 = phi i32 [ %444, %441 ], [ %438, %437 ], !dbg !3902
  %447 = and i32 %446, 4096, !dbg !3905
  %448 = icmp eq i32 %447, 0, !dbg !3906
  br i1 %448, label %453, label %449, !dbg !3907

449:                                              ; preds = %445
  %450 = load i32, ptr %0, align 4, !dbg !3908
  %451 = or i32 %450, 32, !dbg !3910
  store i32 %451, ptr %0, align 4, !dbg !3911
  %452 = load i32, ptr %3, align 4, !dbg !3912
  br label %453, !dbg !3914

453:                                              ; preds = %449, %445
  %454 = phi i32 [ %452, %449 ], [ %446, %445 ], !dbg !3912
  %455 = and i32 %454, 8192, !dbg !3915
  %456 = icmp eq i32 %455, 0, !dbg !3916
  br i1 %456, label %460, label %457, !dbg !3917

457:                                              ; preds = %453
  %458 = load i32, ptr %0, align 4, !dbg !3918
  %459 = or i32 %458, 64, !dbg !3920
  store i32 %459, ptr %0, align 4, !dbg !3921
  br label %460, !dbg !3922

460:                                              ; preds = %453, %457, %92
  ret void, !dbg !3923
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_Create(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !3924 {
    #dbg_value(ptr %0, !3929, !DIExpression(), !3936)
    #dbg_value(ptr %1, !3930, !DIExpression(), !3936)
    #dbg_value(ptr %2, !3931, !DIExpression(), !3936)
  %4 = tail call i32 @Flash_CheckHeader(ptr noundef %1) #13, !dbg !3937
  %5 = tail call ptr @memset(ptr noundef %0, i32 noundef 0, i32 noundef 44) #13, !dbg !3938
  %6 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !3939
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !3940
  store ptr addrspace(271) %6, ptr %7, align 4, !dbg !3941
  %8 = getelementptr inbounds nuw i8, ptr %1, i64 8, !dbg !3942
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !3943
  store ptr addrspace(271) %9, ptr %0, align 4, !dbg !3944
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !3945
  store i32 0, ptr %10, align 4, !dbg !3946
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !3947
  store i32 0, ptr %11, align 4, !dbg !3948
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !3949
  store i32 0, ptr %12, align 4, !dbg !3950
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !3951
  %14 = load ptr addrspace(271), ptr %13, align 4, !dbg !3951
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !3953
  br i1 %15, label %16, label %22, !dbg !3954

16:                                               ; preds = %3
  %17 = tail call ptr @Heap_Alloc(i32 noundef 24, i32 noundef 32, i32 noundef 0, i32 noundef 2) #13, !dbg !3955
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !3957
  store ptr addrspace(271) %18, ptr %13, align 4, !dbg !3958
  %19 = tail call ptr @memset(ptr noundef %17, i32 noundef 0, i32 noundef 24) #13, !dbg !3959
  %20 = load ptr addrspace(271), ptr %0, align 4, !dbg !3960
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !3961
  br label %22, !dbg !3962

22:                                               ; preds = %16, %3
  %23 = phi ptr [ %21, %16 ], [ %8, %3 ], !dbg !3960
    #dbg_value(ptr %0, !3932, !DIExpression(), !3963)
  %24 = tail call ptr @Flash_FindTag(ptr noundef %23, i8 noundef 7) #13, !dbg !3964
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 8, !dbg !3965
    #dbg_value(ptr %25, !3934, !DIExpression(), !3963)
  %26 = load ptr addrspace(271), ptr %13, align 4, !dbg !3966
    #dbg_value(ptr addrspace(271) %26, !3935, !DIExpression(), !3963)
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !3967
  tail call void @FlashTl_Init(ptr noundef %27, ptr noundef nonnull %25, ptr noundef nonnull %0) #14, !dbg !3968
  %28 = load ptr addrspace(271), ptr %13, align 4, !dbg !3969
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 21, !dbg !3970
  %30 = load i8, ptr addrspace(271) %29, align 1, !dbg !3971
  %31 = or i8 %30, 1, !dbg !3972
  store i8 %31, ptr addrspace(271) %29, align 1, !dbg !3973
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !3974
  %33 = load ptr addrspace(271), ptr %32, align 4, !dbg !3974
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !3976
  br i1 %34, label %35, label %40, !dbg !3977

35:                                               ; preds = %22
  %36 = tail call ptr @Heap_Alloc(i32 noundef 12, i32 noundef 32, i32 noundef 0, i32 noundef 2) #13, !dbg !3978
  %37 = addrspacecast ptr %36 to ptr addrspace(271), !dbg !3980
  store ptr addrspace(271) %37, ptr %32, align 4, !dbg !3981
  %38 = tail call ptr @memset(ptr noundef %36, i32 noundef 0, i32 noundef 12) #13, !dbg !3982
  %39 = load ptr addrspace(271), ptr %32, align 4, !dbg !3983
  br label %40, !dbg !3984

40:                                               ; preds = %35, %22
  %41 = phi ptr addrspace(271) [ %39, %35 ], [ %33, %22 ], !dbg !3983
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !3985
  tail call void @FlashClipList_Init(ptr noundef %42, ptr noundef nonnull %0) #14, !dbg !3986
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !3987
  %44 = load ptr addrspace(271), ptr %43, align 4, !dbg !3987
  %45 = icmp eq ptr addrspace(271) %44, null, !dbg !3989
  br i1 %45, label %46, label %51, !dbg !3990

46:                                               ; preds = %40
  %47 = tail call ptr @Heap_Alloc(i32 noundef 8, i32 noundef 32, i32 noundef 0, i32 noundef 2) #13, !dbg !3991
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !3993
  store ptr addrspace(271) %48, ptr %43, align 4, !dbg !3994
  %49 = tail call ptr @memset(ptr noundef %47, i32 noundef 0, i32 noundef 8) #13, !dbg !3995
  %50 = load ptr addrspace(271), ptr %43, align 4, !dbg !3996
  br label %51, !dbg !3997

51:                                               ; preds = %46, %40
  %52 = phi ptr addrspace(271) [ %50, %46 ], [ %44, %40 ], !dbg !3996
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !3998
  %54 = load ptr addrspace(271), ptr %13, align 4, !dbg !3999
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 22, !dbg !4000
  %56 = load i16, ptr addrspace(271) %55, align 2, !dbg !4000
  %57 = zext i16 %56 to i32, !dbg !4001
  %58 = load ptr addrspace(271), ptr %32, align 4, !dbg !4002
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 8, !dbg !4003
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !4003
  %61 = add i32 %60, %57, !dbg !4004
    #dbg_value(ptr %53, !4005, !DIExpression(), !4011)
    #dbg_value(i32 %61, !4010, !DIExpression(), !4011)
  %62 = getelementptr inbounds nuw i8, ptr %53, i64 4, !dbg !4013
  store i32 %61, ptr %62, align 4, !dbg !4014
  %63 = load ptr addrspace(271), ptr %53, align 4, !dbg !4015
  %64 = icmp eq ptr addrspace(271) %63, null, !dbg !4017
  br i1 %64, label %65, label %72, !dbg !4018

65:                                               ; preds = %51
  %66 = shl i32 %61, 6, !dbg !4019
  %67 = tail call ptr @Heap_Alloc(i32 noundef %66, i32 noundef 32, i32 noundef 0, i32 noundef 2) #13, !dbg !4021
  %68 = addrspacecast ptr %67 to ptr addrspace(271), !dbg !4022
  store ptr addrspace(271) %68, ptr %53, align 4, !dbg !4023
  %69 = load i32, ptr %62, align 4, !dbg !4024
  %70 = shl i32 %69, 6, !dbg !4025
  %71 = tail call ptr @memset(ptr noundef %67, i32 noundef 0, i32 noundef %70) #13, !dbg !4026
  br label %72, !dbg !4027

72:                                               ; preds = %51, %65
  ret void, !dbg !4028
}

; Function Attrs: noimplicitfloat
declare !dbg !4029 dso_local i32 @Flash_CheckHeader(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !4032 dso_local ptr @Flash_FindTag(ptr noundef, i8 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_Init(ptr noundef captures(none) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !4035 {
  %3 = alloca %struct.FlashTag, align 4, !DIAssignID !4052
    #dbg_assign(i1 poison, !4041, !DIExpression(), !4052, ptr %3, !DIExpression(), !4053)
    #dbg_value(ptr %0, !4039, !DIExpression(), !4053)
    #dbg_value(ptr %1, !4040, !DIExpression(), !4053)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !4054
  %4 = call ptr @memset(ptr noundef nonnull %3, i32 noundef 0, i32 noundef 8) #13, !dbg !4055
  %5 = load ptr addrspace(271), ptr %1, align 4, !dbg !4056
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !4057
  %7 = call ptr @Flash_FindTag(ptr noundef %6, i8 noundef 2) #13, !dbg !4058
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !4059
    #dbg_value(ptr addrspace(271) %8, !4042, !DIExpression(), !4053)
  %9 = icmp eq ptr addrspace(271) %8, null, !dbg !4060
  br i1 %9, label %77, label %10, !dbg !4062

10:                                               ; preds = %2
  %11 = call ptr @memcpy(ptr noundef nonnull %3, ptr noundef %7, i32 noundef 8) #13, !dbg !4063
  %12 = load ptr addrspace(271), ptr %0, align 4, !dbg !4064
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !4066
  br i1 %13, label %14, label %25, !dbg !4067

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 2, !dbg !4068
  %16 = load i16, ptr %15, align 2, !dbg !4068
  %17 = zext i16 %16 to i32, !dbg !4070
  %18 = mul nuw nsw i32 %17, 228, !dbg !4071
  %19 = call ptr @Heap_Alloc(i32 noundef %18, i32 noundef 32, i32 noundef 0, i32 noundef 2) #13, !dbg !4072
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !4073
  store ptr addrspace(271) %20, ptr %0, align 4, !dbg !4074
  %21 = load i16, ptr %15, align 2, !dbg !4075
  %22 = zext i16 %21 to i32, !dbg !4076
  %23 = mul nuw nsw i32 %22, 228, !dbg !4077
  %24 = call ptr @memset(ptr noundef %19, i32 noundef 0, i32 noundef %23) #13, !dbg !4078
  br label %25, !dbg !4079

25:                                               ; preds = %14, %10
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 2, !dbg !4080
  %27 = load i16, ptr %26, align 2, !dbg !4081
  %28 = zext i16 %27 to i32, !dbg !4082
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4083
  store i32 %28, ptr %29, align 4, !dbg !4084
    #dbg_value(i32 0, !4045, !DIExpression(), !4053)
  %30 = icmp eq i16 %27, 0, !dbg !4085
  br i1 %30, label %77, label %31, !dbg !4086

31:                                               ; preds = %25
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 8
  br label %33, !dbg !4086

33:                                               ; preds = %31, %33
  %34 = phi i32 [ 0, %31 ], [ %73, %33 ]
    #dbg_value(i32 %34, !4045, !DIExpression(), !4053)
  %35 = load ptr addrspace(271), ptr %0, align 4, !dbg !4087
  %36 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %35, i32 %34, !dbg !4088
    #dbg_value(ptr addrspace(271) %36, !4044, !DIExpression(), !4053)
  %37 = trunc nuw i32 %34 to i16, !dbg !4089
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 66, !dbg !4090
  store i16 %37, ptr addrspace(271) %38, align 2, !dbg !4091
  %39 = call ptr @Flash_SkipRecords(ptr noundef %7, i16 noundef %37) #13, !dbg !4092
  %40 = addrspacecast ptr %39 to ptr addrspace(271), !dbg !4093
    #dbg_value(ptr addrspace(271) %40, !4043, !DIExpression(), !4053)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 64, !dbg !4094
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !4095
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 8, !dbg !4096
  %44 = addrspacecast ptr addrspace(271) %43 to ptr, !dbg !4097
  %45 = call ptr @memcpy(ptr noundef %42, ptr noundef %44, i32 noundef 2) #13, !dbg !4098
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 68, !dbg !4099
  store i32 0, ptr addrspace(271) %46, align 4, !dbg !4100
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 72, !dbg !4101
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !4102
  %49 = call ptr @memset(ptr noundef %48, i32 noundef 0, i32 noundef 108) #13, !dbg !4103
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 120, !dbg !4104
  %51 = addrspacecast ptr addrspace(271) %50 to ptr, !dbg !4105
  call void @Flash_MtxIdentity(ptr noundef %51) #13, !dbg !4106
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 156, !dbg !4107
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !4108
    #dbg_value(ptr %53, !328, !DIExpression(), !4109)
    #dbg_value(i32 0, !329, !DIExpression(), !4109)
  %54 = getelementptr inbounds nuw i8, ptr %53, i64 16
    #dbg_value(i64 0, !329, !DIExpression(), !4109)
  store float 1.000000e+00, ptr %53, align 4, !dbg !4111
  store i16 0, ptr %54, align 4, !dbg !4112
    #dbg_value(i64 1, !329, !DIExpression(), !4109)
  %55 = getelementptr inbounds nuw i8, ptr %53, i64 4, !dbg !4113
  store float 1.000000e+00, ptr %55, align 4, !dbg !4114
  %56 = getelementptr inbounds nuw i8, ptr %53, i64 18, !dbg !4115
  store i16 0, ptr %56, align 2, !dbg !4116
    #dbg_value(i64 2, !329, !DIExpression(), !4109)
  %57 = getelementptr inbounds nuw i8, ptr %53, i64 8, !dbg !4113
  store float 1.000000e+00, ptr %57, align 4, !dbg !4117
  %58 = getelementptr inbounds nuw i8, ptr %53, i64 20, !dbg !4115
  store i16 0, ptr %58, align 4, !dbg !4118
    #dbg_value(i64 3, !329, !DIExpression(), !4109)
  %59 = getelementptr inbounds nuw i8, ptr %53, i64 12, !dbg !4113
  store float 1.000000e+00, ptr %59, align 4, !dbg !4119
  %60 = getelementptr inbounds nuw i8, ptr %53, i64 22, !dbg !4115
  store i16 0, ptr %60, align 2, !dbg !4120
    #dbg_value(i64 4, !329, !DIExpression(), !4109)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 84, !dbg !4121
  store float 1.000000e+00, ptr addrspace(271) %61, align 4, !dbg !4122
    #dbg_value(ptr %1, !4046, !DIExpression(), !4123)
  %62 = load ptr addrspace(271), ptr %1, align 4, !dbg !4124
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !4125
  %64 = load i16, ptr addrspace(271) %41, align 4, !dbg !4126
  %65 = call ptr @Flash_GetRecord(ptr noundef %63, i8 noundef 6, i16 noundef %64) #13, !dbg !4127
    #dbg_value(ptr %65, !4050, !DIExpression(), !4123)
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 204, !dbg !4128
    #dbg_value(ptr addrspace(271) %66, !4051, !DIExpression(), !4123)
  %67 = addrspacecast ptr addrspace(271) %66 to ptr, !dbg !4129
  call void @FlashTl_Init(ptr noundef %67, ptr noundef %65, ptr noundef nonnull %1) #14, !dbg !4130
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 226, !dbg !4131
  %69 = load i16, ptr addrspace(271) %68, align 2, !dbg !4131
  %70 = zext i16 %69 to i32, !dbg !4132
  %71 = load i32, ptr %32, align 4, !dbg !4133
  %72 = add i32 %71, %70, !dbg !4134
  store i32 %72, ptr %32, align 4, !dbg !4135
  %73 = add nuw nsw i32 %34, 1, !dbg !4136
    #dbg_value(i32 %73, !4045, !DIExpression(), !4053)
  %74 = load i16, ptr %26, align 2, !dbg !4137
  %75 = zext i16 %74 to i32, !dbg !4138
  %76 = icmp samesign ult i32 %73, %75, !dbg !4139
  br i1 %76, label %33, label %77, !dbg !4140, !llvm.loop !4141

77:                                               ; preds = %33, %25, %2
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !4144
  ret void, !dbg !4145
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashShapePool_Init(ptr noundef captures(none) initializes((4, 8)) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !4006 {
    #dbg_value(ptr %0, !4005, !DIExpression(), !4146)
    #dbg_value(i32 %1, !4010, !DIExpression(), !4146)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4147
  store i32 %1, ptr %3, align 4, !dbg !4148
  %4 = load ptr addrspace(271), ptr %0, align 4, !dbg !4149
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !4150
  br i1 %5, label %6, label %13, !dbg !4151

6:                                                ; preds = %2
  %7 = shl i32 %1, 6, !dbg !4152
  %8 = tail call ptr @Heap_Alloc(i32 noundef %7, i32 noundef 32, i32 noundef 0, i32 noundef 2) #13, !dbg !4153
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !4154
  store ptr addrspace(271) %9, ptr %0, align 4, !dbg !4155
  %10 = load i32, ptr %3, align 4, !dbg !4156
  %11 = shl i32 %10, 6, !dbg !4157
  %12 = tail call ptr @memset(ptr noundef %8, i32 noundef 0, i32 noundef %11) #13, !dbg !4158
  br label %13, !dbg !4159

13:                                               ; preds = %6, %2
  ret void, !dbg !4160
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_Destroy(ptr noundef captures(none) %0) local_unnamed_addr #2 !dbg !4161 {
    #dbg_value(ptr %0, !4163, !DIExpression(), !4164)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4165
  %3 = load ptr addrspace(271), ptr %2, align 4, !dbg !4165
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !4167
  br i1 %4, label %16, label %5, !dbg !4168

5:                                                ; preds = %1
  %6 = addrspacecast ptr addrspace(271) %3 to ptr, !dbg !4169
    #dbg_value(ptr %6, !4171, !DIExpression(), !4176)
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !4178
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !4180
  br i1 %8, label %13, label %9, !dbg !4181

9:                                                ; preds = %5
  %10 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !4182
  tail call void @Heap_Free(ptr noundef %10) #13, !dbg !4184
  store ptr addrspace(271) null, ptr %6, align 4, !dbg !4185
  %11 = load ptr addrspace(271), ptr %2, align 4, !dbg !4186
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !4188
  br i1 %12, label %16, label %13, !dbg !4189

13:                                               ; preds = %5, %9
  %14 = phi ptr addrspace(271) [ %11, %9 ], [ %3, %5 ]
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !4190
  tail call void @Heap_Free(ptr noundef %15) #13, !dbg !4192
  store ptr addrspace(271) null, ptr %2, align 4, !dbg !4193
  br label %16, !dbg !4194

16:                                               ; preds = %9, %13, %1
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4195
  %18 = load ptr addrspace(271), ptr %17, align 4, !dbg !4195
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !4197
  br i1 %19, label %51, label %20, !dbg !4198

20:                                               ; preds = %16
  %21 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !4199
    #dbg_value(ptr %21, !4201, !DIExpression(), !4207)
    #dbg_value(i32 0, !4206, !DIExpression(), !4207)
  %22 = getelementptr inbounds nuw i8, ptr %21, i64 4
  %23 = load i32, ptr %22, align 4, !dbg !4209
  %24 = icmp eq i32 %23, 0, !dbg !4211
  br i1 %24, label %41, label %25, !dbg !4212

25:                                               ; preds = %20, %36
  %26 = phi i32 [ %38, %36 ], [ 0, %20 ]
    #dbg_value(i32 %26, !4206, !DIExpression(), !4207)
  %27 = load ptr addrspace(271), ptr %21, align 4, !dbg !4213
  %28 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %27, i32 %26, !dbg !4215
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 204, !dbg !4216
  %30 = addrspacecast ptr addrspace(271) %29 to ptr, !dbg !4217
    #dbg_value(ptr %30, !1802, !DIExpression(), !4218)
  %31 = getelementptr inbounds nuw i8, ptr %30, i64 4, !dbg !4220
  %32 = load ptr addrspace(271), ptr %31, align 4, !dbg !4220
  %33 = icmp eq ptr addrspace(271) %32, null, !dbg !4221
  br i1 %33, label %36, label %34, !dbg !4222

34:                                               ; preds = %25
  %35 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !4223
  tail call void @Heap_Free(ptr noundef %35) #13, !dbg !4224
  store ptr addrspace(271) null, ptr %31, align 4, !dbg !4225
  br label %36, !dbg !4226

36:                                               ; preds = %34, %25
  %37 = tail call ptr @memset(ptr noundef nonnull %30, i32 noundef 0, i32 noundef 24) #13, !dbg !4227
  %38 = add nuw i32 %26, 1, !dbg !4228
    #dbg_value(i32 %38, !4206, !DIExpression(), !4207)
  %39 = load i32, ptr %22, align 4, !dbg !4209
  %40 = icmp ult i32 %38, %39, !dbg !4229
  br i1 %40, label %25, label %41, !dbg !4230, !llvm.loop !4231

41:                                               ; preds = %36, %20
  %42 = load ptr addrspace(271), ptr %21, align 4, !dbg !4234
  %43 = icmp eq ptr addrspace(271) %42, null, !dbg !4236
  br i1 %43, label %46, label %44, !dbg !4237

44:                                               ; preds = %41
  %45 = addrspacecast ptr addrspace(271) %42 to ptr, !dbg !4238
  tail call void @Heap_Free(ptr noundef %45) #13, !dbg !4240
  store ptr addrspace(271) null, ptr %21, align 4, !dbg !4241
  br label %46, !dbg !4242

46:                                               ; preds = %41, %44
  %47 = load ptr addrspace(271), ptr %17, align 4, !dbg !4243
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !4245
  br i1 %48, label %51, label %49, !dbg !4246

49:                                               ; preds = %46
  %50 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !4247
  tail call void @Heap_Free(ptr noundef %50) #13, !dbg !4249
  store ptr addrspace(271) null, ptr %17, align 4, !dbg !4250
  br label %51, !dbg !4251

51:                                               ; preds = %46, %49, %16
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4252
  %53 = load ptr addrspace(271), ptr %52, align 4, !dbg !4252
  %54 = icmp eq ptr addrspace(271) %53, null, !dbg !4254
  br i1 %54, label %68, label %55, !dbg !4255

55:                                               ; preds = %51
  %56 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !4256
    #dbg_value(ptr %56, !1802, !DIExpression(), !4258)
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 4, !dbg !4260
  %58 = load ptr addrspace(271), ptr %57, align 4, !dbg !4260
  %59 = icmp eq ptr addrspace(271) %58, null, !dbg !4261
  br i1 %59, label %62, label %60, !dbg !4262

60:                                               ; preds = %55
  %61 = addrspacecast ptr addrspace(271) %58 to ptr, !dbg !4263
  tail call void @Heap_Free(ptr noundef %61) #13, !dbg !4264
  store ptr addrspace(271) null, ptr %57, align 4, !dbg !4265
  br label %62, !dbg !4266

62:                                               ; preds = %55, %60
  %63 = tail call ptr @memset(ptr noundef nonnull %56, i32 noundef 0, i32 noundef 24) #13, !dbg !4267
  %64 = load ptr addrspace(271), ptr %52, align 4, !dbg !4268
  %65 = icmp eq ptr addrspace(271) %64, null, !dbg !4270
  br i1 %65, label %68, label %66, !dbg !4271

66:                                               ; preds = %62
  %67 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !4272
  tail call void @Heap_Free(ptr noundef %67) #13, !dbg !4274
  store ptr addrspace(271) null, ptr %52, align 4, !dbg !4275
  br label %68, !dbg !4276

68:                                               ; preds = %62, %66, %51
  ret void, !dbg !4277
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashShapePool_Term(ptr noundef captures(none) %0) local_unnamed_addr #2 !dbg !4172 {
    #dbg_value(ptr %0, !4171, !DIExpression(), !4278)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !4279
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !4280
  br i1 %3, label %6, label %4, !dbg !4281

4:                                                ; preds = %1
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !4282
  tail call void @Heap_Free(ptr noundef %5) #13, !dbg !4283
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !4284
  br label %6, !dbg !4285

6:                                                ; preds = %4, %1
  ret void, !dbg !4286
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_Term(ptr noundef captures(none) %0) local_unnamed_addr #2 !dbg !4202 {
    #dbg_value(ptr %0, !4201, !DIExpression(), !4287)
    #dbg_value(i32 0, !4206, !DIExpression(), !4287)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = load i32, ptr %2, align 4, !dbg !4288
  %4 = icmp eq i32 %3, 0, !dbg !4289
  br i1 %4, label %21, label %5, !dbg !4290

5:                                                ; preds = %1, %16
  %6 = phi i32 [ %18, %16 ], [ 0, %1 ]
    #dbg_value(i32 %6, !4206, !DIExpression(), !4287)
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !4291
  %8 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %7, i32 %6, !dbg !4292
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 204, !dbg !4293
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !4294
    #dbg_value(ptr %10, !1802, !DIExpression(), !4295)
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 4, !dbg !4297
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !4297
  %13 = icmp eq ptr addrspace(271) %12, null, !dbg !4298
  br i1 %13, label %16, label %14, !dbg !4299

14:                                               ; preds = %5
  %15 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4300
  tail call void @Heap_Free(ptr noundef %15) #13, !dbg !4301
  store ptr addrspace(271) null, ptr %11, align 4, !dbg !4302
  br label %16, !dbg !4303

16:                                               ; preds = %5, %14
  %17 = tail call ptr @memset(ptr noundef nonnull %10, i32 noundef 0, i32 noundef 24) #13, !dbg !4304
  %18 = add nuw i32 %6, 1, !dbg !4305
    #dbg_value(i32 %18, !4206, !DIExpression(), !4287)
  %19 = load i32, ptr %2, align 4, !dbg !4288
  %20 = icmp ult i32 %18, %19, !dbg !4306
  br i1 %20, label %5, label %21, !dbg !4307, !llvm.loop !4308

21:                                               ; preds = %16, %1
  %22 = load ptr addrspace(271), ptr %0, align 4, !dbg !4311
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !4312
  br i1 %23, label %26, label %24, !dbg !4313

24:                                               ; preds = %21
  %25 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !4314
  tail call void @Heap_Free(ptr noundef %25) #13, !dbg !4315
  store ptr addrspace(271) null, ptr %0, align 4, !dbg !4316
  br label %26, !dbg !4317

26:                                               ; preds = %24, %21
  ret void, !dbg !4318
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_Advance(ptr noundef captures(none) initializes((12, 20)) %0) local_unnamed_addr #2 !dbg !4319 {
    #dbg_value(ptr %0, !4321, !DIExpression(), !4326)
    #dbg_value(ptr addrspace(271) poison, !4322, !DIExpression(), !4326)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !4327
  store i32 0, ptr %2, align 4, !dbg !4328
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !4329
  store i32 0, ptr %3, align 4, !dbg !4330
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4331
  %5 = load i32, ptr %4, align 4, !dbg !4332
  %6 = and i32 %5, -9, !dbg !4333
  store i32 %6, ptr %4, align 4, !dbg !4334
    #dbg_value(ptr addrspace(271) poison, !4324, !DIExpression(), !4326)
  %7 = and i32 %5, 1, !dbg !4335
  %8 = icmp eq i32 %7, 0, !dbg !4337
  br i1 %8, label %16, label %9, !dbg !4338

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !4339
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !4340
    #dbg_value(ptr addrspace(271) %11, !4322, !DIExpression(), !4326)
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4341
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !4341
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !4343
  %15 = load i32, ptr addrspace(271) %11, align 4, !dbg !4344
  tail call void @FlashTl_Advance(ptr noundef %14, i32 noundef %15, i8 noundef 0, i8 noundef 0) #14, !dbg !4345
  br label %16, !dbg !4346

16:                                               ; preds = %9, %1
  ret void, !dbg !4347
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_Draw(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !4348 {
    #dbg_value(ptr %0, !4350, !DIExpression(), !4351)
  tail call void @Gfx_AddDefaultEnv() #13, !dbg !4352
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4353
  %3 = load i32, ptr %2, align 4, !dbg !4353
  %4 = and i32 %3, 4, !dbg !4355
  %5 = icmp eq i32 %4, 0, !dbg !4356
  br i1 %5, label %6, label %26, !dbg !4357

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4358
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !4358
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4360
    #dbg_value(ptr %9, !2094, !DIExpression(), !4361)
    #dbg_value(ptr null, !2095, !DIExpression(), !4361)
    #dbg_value(i32 0, !2096, !DIExpression(), !4361)
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 22
  %11 = load i16, ptr %10, align 2, !dbg !4363
  %12 = icmp eq i16 %11, 0, !dbg !4364
  br i1 %12, label %26, label %13, !dbg !4365

13:                                               ; preds = %6
  %14 = getelementptr inbounds nuw i8, ptr %9, i64 4
  br label %15, !dbg !4365

15:                                               ; preds = %15, %13
  %16 = phi i32 [ 0, %13 ], [ %22, %15 ]
    #dbg_value(i32 %16, !2096, !DIExpression(), !4361)
  %17 = load ptr addrspace(271), ptr %14, align 4, !dbg !4366
  %18 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %17, i32 %16, !dbg !4367
  %19 = addrspacecast ptr addrspace(271) %18 to ptr, !dbg !4368
  %20 = load ptr addrspace(271), ptr %9, align 4, !dbg !4369
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !4370
  tail call void @FlashSlot_Draw(ptr noundef %19, ptr noundef null, ptr noundef %21) #14, !dbg !4371
  %22 = add nuw nsw i32 %16, 1, !dbg !4372
    #dbg_value(i32 %22, !2096, !DIExpression(), !4361)
  %23 = load i16, ptr %10, align 2, !dbg !4363
  %24 = zext i16 %23 to i32, !dbg !4373
  %25 = icmp samesign ult i32 %22, %24, !dbg !4374
  br i1 %25, label %15, label %26, !dbg !4375, !llvm.loop !4376

26:                                               ; preds = %15, %6, %1
  ret void, !dbg !4379
}

; Function Attrs: noimplicitfloat
declare !dbg !4380 dso_local void @Gfx_AddDefaultEnv() local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_Reset(ptr noundef captures(none) initializes((8, 12)) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !4381 {
    #dbg_value(ptr %0, !4385, !DIExpression(), !4387)
    #dbg_value(i32 %1, !4386, !DIExpression(), !4387)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4388
  store i32 1, ptr %3, align 4, !dbg !4389
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4390
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4390
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !4391
    #dbg_value(ptr %6, !1573, !DIExpression(), !4392)
    #dbg_value(i32 %1, !1578, !DIExpression(), !4392)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !4394
  store i32 0, ptr %7, align 4, !dbg !4395
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !4396
  store i32 0, ptr %8, align 4, !dbg !4397
  %9 = getelementptr inbounds nuw i8, ptr %6, i64 20, !dbg !4398
  store i8 0, ptr %9, align 4, !dbg !4399
  %10 = getelementptr inbounds nuw i8, ptr %6, i64 21, !dbg !4400
  store i8 0, ptr %10, align 1, !dbg !4401
    #dbg_value(i32 0, !1579, !DIExpression(), !4392)
  %11 = getelementptr inbounds nuw i8, ptr %6, i64 22
  %12 = load i16, ptr %11, align 2, !dbg !4402
  %13 = icmp eq i16 %12, 0, !dbg !4403
  br i1 %13, label %39, label %14, !dbg !4404

14:                                               ; preds = %2
  %15 = getelementptr inbounds nuw i8, ptr %6, i64 4
  br label %16, !dbg !4404

16:                                               ; preds = %34, %14
  %17 = phi i32 [ 0, %14 ], [ %35, %34 ]
    #dbg_value(i32 %17, !1579, !DIExpression(), !4392)
  %18 = load ptr addrspace(271), ptr %15, align 4, !dbg !4405
  %19 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %18, i32 %17, !dbg !4406
  %20 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !4407
    #dbg_value(ptr %20, !563, !DIExpression(), !4408)
  %21 = load ptr addrspace(271), ptr %20, align 4, !dbg !4410
  %22 = icmp eq ptr addrspace(271) %21, null, !dbg !4411
  br i1 %22, label %26, label %23, !dbg !4412

23:                                               ; preds = %16
  %24 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !4413
    #dbg_value(ptr %24, !577, !DIExpression(), !4414)
  %25 = tail call ptr @memset(ptr noundef %24, i32 noundef 0, i32 noundef 64) #13, !dbg !4416
  store ptr addrspace(271) null, ptr %20, align 4, !dbg !4417
  br label %26, !dbg !4418

26:                                               ; preds = %23, %16
  %27 = getelementptr inbounds nuw i8, ptr %20, i64 4, !dbg !4419
  %28 = load ptr addrspace(271), ptr %27, align 4, !dbg !4419
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !4420
  br i1 %29, label %34, label %30, !dbg !4421

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %28, i32 68, !dbg !4422
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !4423
  %33 = and i32 %32, -2, !dbg !4424
  store i32 %33, ptr addrspace(271) %31, align 4, !dbg !4425
  store ptr addrspace(271) null, ptr %27, align 4, !dbg !4426
  br label %34, !dbg !4427

34:                                               ; preds = %30, %26
  %35 = add nuw nsw i32 %17, 1, !dbg !4428
    #dbg_value(i32 %35, !1579, !DIExpression(), !4392)
  %36 = load i16, ptr %11, align 2, !dbg !4402
  %37 = zext i16 %36 to i32, !dbg !4429
  %38 = icmp samesign ult i32 %35, %37, !dbg !4430
  br i1 %38, label %16, label %39, !dbg !4431, !llvm.loop !4432

39:                                               ; preds = %34, %2
  %40 = load ptr addrspace(271), ptr %4, align 4, !dbg !4435
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 21, !dbg !4436
  %42 = load i8, ptr addrspace(271) %41, align 1, !dbg !4437
  %43 = or i8 %42, 1, !dbg !4438
  store i8 %43, ptr addrspace(271) %41, align 1, !dbg !4439
  %44 = icmp eq i32 %1, 0, !dbg !4440
  br i1 %44, label %45, label %72, !dbg !4442

45:                                               ; preds = %39
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4443
  %47 = load ptr addrspace(271), ptr %46, align 4, !dbg !4443
  %48 = addrspacecast ptr addrspace(271) %47 to ptr, !dbg !4445
    #dbg_value(ptr %48, !4446, !DIExpression(), !4450)
    #dbg_value(i32 0, !4449, !DIExpression(), !4450)
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 4
  %50 = load i32, ptr %49, align 4, !dbg !4452
  %51 = icmp eq i32 %50, 0, !dbg !4454
  br i1 %51, label %60, label %52, !dbg !4455

52:                                               ; preds = %45, %52
  %53 = phi i32 [ %57, %52 ], [ 0, %45 ]
    #dbg_value(i32 %53, !4449, !DIExpression(), !4450)
  %54 = load ptr addrspace(271), ptr %48, align 4, !dbg !4456
  %55 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %54, i32 %53, !dbg !4458
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !4459
  tail call void @FlashClip_Reset(ptr noundef %56, i32 poison) #14, !dbg !4460
  %57 = add nuw i32 %53, 1, !dbg !4461
    #dbg_value(i32 %57, !4449, !DIExpression(), !4450)
  %58 = load i32, ptr %49, align 4, !dbg !4452
  %59 = icmp ult i32 %57, %58, !dbg !4462
  br i1 %59, label %52, label %60, !dbg !4463, !llvm.loop !4464

60:                                               ; preds = %52, %45
  %61 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !4467
  %62 = load ptr addrspace(271), ptr %61, align 4, !dbg !4467
  %63 = addrspacecast ptr addrspace(271) %62 to ptr, !dbg !4468
    #dbg_value(ptr %63, !4469, !DIExpression(), !4472)
  %64 = load ptr addrspace(271), ptr %63, align 4, !dbg !4474
  %65 = icmp eq ptr addrspace(271) %64, null, !dbg !4476
  br i1 %65, label %72, label %66, !dbg !4477

66:                                               ; preds = %60
  %67 = addrspacecast ptr addrspace(271) %64 to ptr, !dbg !4478
  %68 = getelementptr inbounds nuw i8, ptr %63, i64 4, !dbg !4480
  %69 = load i32, ptr %68, align 4, !dbg !4480
  %70 = shl i32 %69, 6, !dbg !4481
  %71 = tail call ptr @memset(ptr noundef %67, i32 noundef 0, i32 noundef %70) #13, !dbg !4482
  br label %72, !dbg !4483

72:                                               ; preds = %66, %60, %39
  ret void, !dbg !4484
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_Reset(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !4447 {
    #dbg_value(ptr %0, !4446, !DIExpression(), !4485)
    #dbg_value(i32 0, !4449, !DIExpression(), !4485)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = load i32, ptr %2, align 4, !dbg !4486
  %4 = icmp eq i32 %3, 0, !dbg !4487
  br i1 %4, label %13, label %5, !dbg !4488

5:                                                ; preds = %1, %5
  %6 = phi i32 [ %10, %5 ], [ 0, %1 ]
    #dbg_value(i32 %6, !4449, !DIExpression(), !4485)
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !4489
  %8 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %7, i32 %6, !dbg !4490
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4491
  tail call void @FlashClip_Reset(ptr noundef %9, i32 poison) #14, !dbg !4492
  %10 = add nuw i32 %6, 1, !dbg !4493
    #dbg_value(i32 %10, !4449, !DIExpression(), !4485)
  %11 = load i32, ptr %2, align 4, !dbg !4486
  %12 = icmp ult i32 %10, %11, !dbg !4494
  br i1 %12, label %5, label %13, !dbg !4495, !llvm.loop !4496

13:                                               ; preds = %5, %1
  ret void, !dbg !4499
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashShapePool_Clear(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !4470 {
    #dbg_value(ptr %0, !4469, !DIExpression(), !4500)
  %2 = load ptr addrspace(271), ptr %0, align 4, !dbg !4501
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !4502
  br i1 %3, label %10, label %4, !dbg !4503

4:                                                ; preds = %1
  %5 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !4504
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4, !dbg !4505
  %7 = load i32, ptr %6, align 4, !dbg !4505
  %8 = shl i32 %7, 6, !dbg !4506
  %9 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef %8) #13, !dbg !4507
  br label %10, !dbg !4508

10:                                               ; preds = %4, %1
  ret void, !dbg !4509
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Flash_Play(ptr noundef captures(none) initializes((20, 24)) %0, i32 noundef %1) local_unnamed_addr #5 !dbg !4510 {
    #dbg_value(ptr %0, !4512, !DIExpression(), !4514)
    #dbg_value(i32 %1, !4513, !DIExpression(), !4514)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 20, !dbg !4515
  store i32 %1, ptr %3, align 4, !dbg !4516
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4517
  %5 = load i32, ptr %4, align 4, !dbg !4518
  %6 = or i32 %5, 1, !dbg !4519
  store i32 %6, ptr %4, align 4, !dbg !4520
  ret void, !dbg !4521
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Flash_Stop(ptr noundef captures(none) %0) local_unnamed_addr #5 !dbg !4522 {
    #dbg_value(ptr %0, !4524, !DIExpression(), !4525)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4526
  %3 = load i32, ptr %2, align 4, !dbg !4527
  %4 = and i32 %3, -2, !dbg !4528
  store i32 %4, ptr %2, align 4, !dbg !4529
  ret void, !dbg !4530
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @Flash_SetOffset(ptr noundef writeonly captures(none) initializes((24, 32)) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !4531 {
    #dbg_value(ptr %0, !4535, !DIExpression(), !4538)
    #dbg_value(i32 %1, !4536, !DIExpression(), !4538)
    #dbg_value(i32 %2, !4537, !DIExpression(), !4538)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !4539
  store i32 %1, ptr %4, align 4, !dbg !4540
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !4541
  store i32 %2, ptr %5, align 4, !dbg !4542
  ret void, !dbg !4543
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @Flash_SetFlag(ptr noundef captures(none) %0, i32 noundef %1, i8 noundef %2) local_unnamed_addr #5 !dbg !4544 {
    #dbg_value(ptr %0, !4548, !DIExpression(), !4551)
    #dbg_value(i32 %1, !4549, !DIExpression(), !4551)
    #dbg_value(i8 %2, !4550, !DIExpression(), !4551)
  %4 = icmp eq i8 %2, 0, !dbg !4552
  br i1 %4, label %9, label %5, !dbg !4554

5:                                                ; preds = %3
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4555
  %7 = load i32, ptr %6, align 4, !dbg !4557
  %8 = or i32 %7, %1, !dbg !4558
  store i32 %8, ptr %6, align 4, !dbg !4559
  br label %14, !dbg !4560

9:                                                ; preds = %3
  %10 = xor i32 %1, -1, !dbg !4561
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !4563
  %12 = load i32, ptr %11, align 4, !dbg !4564
  %13 = and i32 %12, %10, !dbg !4565
  store i32 %13, ptr %11, align 4, !dbg !4566
  br label %14

14:                                               ; preds = %9, %5
  ret void, !dbg !4567
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_GotoLabel(ptr noundef readonly captures(none) %0, ptr noundef %1, i8 noundef %2) local_unnamed_addr #2 !dbg !4568 {
    #dbg_value(ptr %0, !4572, !DIExpression(), !4575)
    #dbg_value(ptr %1, !4573, !DIExpression(), !4575)
    #dbg_value(i8 %2, !4574, !DIExpression(), !4575)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4576
  %5 = load ptr addrspace(271), ptr %4, align 4, !dbg !4576
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !4577
    #dbg_value(ptr %6, !2342, !DIExpression(), !4578)
    #dbg_value(ptr %1, !2343, !DIExpression(), !4578)
    #dbg_value(i8 %2, !2344, !DIExpression(), !4578)
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 8, !dbg !4580
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !4580
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4581
  %10 = tail call i32 @Flash_FindName(ptr noundef %9, ptr noundef %1) #13, !dbg !4582
    #dbg_value(i32 %10, !2345, !DIExpression(), !4578)
  %11 = icmp sgt i32 %10, -1, !dbg !4583
  br i1 %11, label %12, label %22, !dbg !4584

12:                                               ; preds = %3
  %13 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !4585
  %14 = load i32, ptr %13, align 4, !dbg !4586
  %15 = getelementptr inbounds nuw i8, ptr %6, i64 16, !dbg !4587
  store i32 %14, ptr %15, align 4, !dbg !4588
  store i32 %10, ptr %13, align 4, !dbg !4589
  %16 = getelementptr inbounds nuw i8, ptr %6, i64 21, !dbg !4590
  %17 = load i8, ptr %16, align 1, !dbg !4591
  %18 = or i8 %17, 4, !dbg !4592
  store i8 %18, ptr %16, align 1, !dbg !4593
  %19 = icmp eq i8 %2, 0, !dbg !4594
  br i1 %19, label %20, label %22, !dbg !4595

20:                                               ; preds = %12
  %21 = or i8 %17, 20, !dbg !4596
  store i8 %21, ptr %16, align 1, !dbg !4597
  br label %22, !dbg !4598

22:                                               ; preds = %3, %12, %20
  ret void, !dbg !4599
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_StepFrames(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !4600 {
    #dbg_value(ptr %0, !4602, !DIExpression(), !4604)
    #dbg_value(i32 %1, !4603, !DIExpression(), !4604)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !4605
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !4605
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !4606
    #dbg_value(ptr %5, !2373, !DIExpression(), !4607)
    #dbg_value(i32 %1, !2374, !DIExpression(), !4607)
  %6 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !4609
  %7 = load i32, ptr %6, align 4, !dbg !4609
  %8 = add i32 %7, %1, !dbg !4610
    #dbg_value(i32 %8, !2375, !DIExpression(), !4607)
  %9 = icmp sgt i32 %8, -1, !dbg !4611
  br i1 %9, label %10, label %23, !dbg !4612

10:                                               ; preds = %2
  %11 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !4613
  %12 = load ptr addrspace(271), ptr %11, align 4, !dbg !4613
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !4614
  %14 = tail call ptr @Flash_SkipNamed(ptr noundef %13, i32 noundef %8) #13, !dbg !4615
  %15 = icmp eq ptr %14, null, !dbg !4616
  br i1 %15, label %23, label %16, !dbg !4617

16:                                               ; preds = %10
  store i32 %8, ptr %6, align 4, !dbg !4618
  %17 = getelementptr inbounds nuw i8, ptr %5, i64 21, !dbg !4619
  %18 = load i8, ptr %17, align 1, !dbg !4620
  %19 = or i8 %18, 1, !dbg !4621
  store i8 %19, ptr %17, align 1, !dbg !4622
  %20 = icmp eq i32 %1, 1, !dbg !4623
  br i1 %20, label %23, label %21, !dbg !4624

21:                                               ; preds = %16
  %22 = or i8 %18, 5, !dbg !4625
  store i8 %22, ptr %17, align 1, !dbg !4626
  br label %23, !dbg !4627

23:                                               ; preds = %2, %10, %16, %21
  ret void, !dbg !4628
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_FindLabel(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 !dbg !4629 {
    #dbg_value(ptr %0, !4639, !DIExpression(), !4643)
    #dbg_value(ptr %1, !4640, !DIExpression(), !4643)
    #dbg_value(ptr %2, !4641, !DIExpression(), !4643)
    #dbg_value(ptr %3, !4642, !DIExpression(), !4643)
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 8) #13, !dbg !4644
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4645
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !4645
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !4646
  tail call void @FlashClipList_FindRef(ptr noundef %8, ptr noundef %1, ptr noundef %2, ptr noundef %3) #14, !dbg !4647
  ret void, !dbg !4648
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_FindRef(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 !dbg !4649 {
    #dbg_value(ptr %0, !4653, !DIExpression(), !4671)
    #dbg_value(ptr %1, !4654, !DIExpression(), !4671)
    #dbg_value(ptr %2, !4655, !DIExpression(), !4671)
    #dbg_value(ptr %3, !4656, !DIExpression(), !4671)
    #dbg_value(i32 0, !4657, !DIExpression(), !4671)
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 8) #13, !dbg !4672
  %6 = icmp eq ptr %1, null, !dbg !4673
    #dbg_value(ptr addrspace(271) poison, !4659, !DIExpression(), !4671)
    #dbg_value(ptr addrspace(271) poison, !4659, !DIExpression(), !4671)
    #dbg_value(i32 0, !4658, !DIExpression(), !4671)
    #dbg_value(i32 0, !4658, !DIExpression(), !4671)
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %8 = load i32, ptr %7, align 4, !dbg !4674
  %9 = icmp eq i32 %8, 0, !dbg !4674
  br i1 %6, label %54, label %10, !dbg !4675

10:                                               ; preds = %4
  br i1 %9, label %79, label %11, !dbg !4676

11:                                               ; preds = %10
  %12 = load ptr addrspace(271), ptr %0, align 4, !dbg !4677
    #dbg_value(ptr addrspace(271) %12, !4659, !DIExpression(), !4671)
  br label %13, !dbg !4678

13:                                               ; preds = %11, %49
  %14 = phi ptr addrspace(271) [ %51, %49 ], [ %12, %11 ]
  %15 = phi i32 [ %50, %49 ], [ 0, %11 ]
    #dbg_value(ptr addrspace(271) %14, !4659, !DIExpression(), !4671)
    #dbg_value(i32 %15, !4658, !DIExpression(), !4671)
  %16 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !4679
  %17 = tail call i32 @strcmp(ptr noundef %16, ptr noundef nonnull %1) #13, !dbg !4680
  %18 = icmp eq i32 %17, 0, !dbg !4681
  br i1 %18, label %19, label %49, !dbg !4682

19:                                               ; preds = %13
    #dbg_value(ptr addrspace(271) poison, !4660, !DIExpression(), !4683)
    #dbg_value(i32 0, !4667, !DIExpression(), !4683)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 226
    #dbg_value(i32 0, !4657, !DIExpression(), !4671)
  %21 = load i16, ptr addrspace(271) %20, align 2, !dbg !4684
  %22 = icmp eq i16 %21, 0, !dbg !4685
  br i1 %22, label %79, label %23, !dbg !4686

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 208, !dbg !4687
  %25 = load ptr addrspace(271), ptr addrspace(271) %24, align 4, !dbg !4688
    #dbg_value(ptr addrspace(271) %25, !4660, !DIExpression(), !4683)
  br label %26, !dbg !4689

26:                                               ; preds = %23, %44
  %27 = phi i16 [ %45, %44 ], [ %21, %23 ]
  %28 = phi i32 [ %46, %44 ], [ 0, %23 ]
  %29 = phi ptr addrspace(271) [ %32, %44 ], [ %25, %23 ]
    #dbg_value(i32 %28, !4667, !DIExpression(), !4683)
    #dbg_value(ptr addrspace(271) %29, !4660, !DIExpression(), !4683)
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !4690
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !4691
    #dbg_value(ptr addrspace(271) %31, !4668, !DIExpression(), !4692)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8, !dbg !4693
    #dbg_value(ptr addrspace(271) %32, !4660, !DIExpression(), !4683)
  %33 = icmp eq ptr addrspace(271) %31, null, !dbg !4694
  br i1 %33, label %44, label %34, !dbg !4696

34:                                               ; preds = %26
  %35 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !4697
  %36 = tail call i32 @strcmp(ptr noundef %35, ptr noundef %2) #13, !dbg !4698
  %37 = icmp eq i32 %36, 0, !dbg !4699
  br i1 %37, label %40, label %38, !dbg !4700

38:                                               ; preds = %34
  %39 = load i16, ptr addrspace(271) %20, align 2, !dbg !4684
  br label %44, !dbg !4700

40:                                               ; preds = %34
    #dbg_value(i32 1, !4657, !DIExpression(), !4671)
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 66, !dbg !4701
  %42 = load i16, ptr addrspace(271) %41, align 2, !dbg !4703
  %43 = zext i16 %42 to i32, !dbg !4704
  br label %81, !dbg !4705

44:                                               ; preds = %38, %26
  %45 = phi i16 [ %39, %38 ], [ %27, %26 ], !dbg !4684
    #dbg_value(i32 0, !4657, !DIExpression(), !4671)
  %46 = add nuw nsw i32 %28, 1, !dbg !4707
    #dbg_value(i32 %46, !4667, !DIExpression(), !4683)
    #dbg_value(ptr addrspace(271) %32, !4660, !DIExpression(), !4683)
  %47 = zext i16 %45 to i32, !dbg !4708
  %48 = icmp samesign ult i32 %46, %47, !dbg !4709
  br i1 %48, label %26, label %79, !dbg !4710, !llvm.loop !4711

49:                                               ; preds = %13
  %50 = add nuw i32 %15, 1, !dbg !4713
    #dbg_value(i32 %50, !4658, !DIExpression(), !4671)
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 228, !dbg !4714
    #dbg_value(ptr addrspace(271) %51, !4659, !DIExpression(), !4671)
  %52 = load i32, ptr %7, align 4, !dbg !4715
  %53 = icmp ult i32 %50, %52, !dbg !4716
  br i1 %53, label %13, label %79, !dbg !4717, !llvm.loop !4718

54:                                               ; preds = %4
    #dbg_value(i32 0, !4657, !DIExpression(), !4671)
  br i1 %9, label %79, label %55, !dbg !4720

55:                                               ; preds = %54
  %56 = load ptr addrspace(271), ptr %0, align 4, !dbg !4722
    #dbg_value(ptr addrspace(271) %56, !4659, !DIExpression(), !4671)
  %57 = getelementptr inbounds nuw i8, ptr %3, i64 4
  br label %58, !dbg !4720

58:                                               ; preds = %55, %71
  %59 = phi i32 [ 0, %55 ], [ %72, %71 ]
  %60 = phi ptr addrspace(271) [ %56, %55 ], [ %74, %71 ]
  %61 = phi i32 [ 0, %55 ], [ %73, %71 ]
    #dbg_value(i32 %59, !4657, !DIExpression(), !4671)
    #dbg_value(ptr addrspace(271) %60, !4659, !DIExpression(), !4671)
    #dbg_value(i32 %61, !4658, !DIExpression(), !4671)
  %62 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !4723
  %63 = tail call i32 @strcmp(ptr noundef %62, ptr noundef %2) #13, !dbg !4727
  %64 = icmp eq i32 %63, 0, !dbg !4728
  br i1 %64, label %65, label %71, !dbg !4729

65:                                               ; preds = %58
  %66 = icmp eq i32 %59, 0, !dbg !4730
  br i1 %66, label %70, label %67, !dbg !4733

67:                                               ; preds = %65
  %68 = load i32, ptr %57, align 4, !dbg !4734
  %69 = add nsw i32 %68, 1, !dbg !4736
  store i32 %69, ptr %57, align 4, !dbg !4737
  br label %71, !dbg !4738

70:                                               ; preds = %65
  store i32 %61, ptr %3, align 4, !dbg !4739
    #dbg_value(i32 1, !4657, !DIExpression(), !4671)
  br label %71

71:                                               ; preds = %58, %70, %67
  %72 = phi i32 [ 1, %67 ], [ 1, %70 ], [ %59, %58 ], !dbg !4671
    #dbg_value(i32 %72, !4657, !DIExpression(), !4671)
  %73 = add nuw i32 %61, 1, !dbg !4741
    #dbg_value(i32 %73, !4658, !DIExpression(), !4671)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 228, !dbg !4742
    #dbg_value(ptr addrspace(271) %74, !4659, !DIExpression(), !4671)
  %75 = load i32, ptr %7, align 4, !dbg !4743
  %76 = icmp ult i32 %73, %75, !dbg !4744
  br i1 %76, label %58, label %77, !dbg !4745, !llvm.loop !4746

77:                                               ; preds = %71
  %78 = icmp eq i32 %72, 0, !dbg !4749
    #dbg_value(i32 poison, !4657, !DIExpression(), !4671)
  br i1 %78, label %79, label %83, !dbg !4750

79:                                               ; preds = %49, %44, %54, %10, %19, %77
  %80 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !4751
  store i32 0, ptr %80, align 4, !dbg !4753
  br label %81, !dbg !4754

81:                                               ; preds = %79, %40
  %82 = phi i32 [ %43, %40 ], [ -1, %79 ]
  store i32 %82, ptr %3, align 4, !dbg !4671
  br label %83, !dbg !4755

83:                                               ; preds = %81, %77
  ret void, !dbg !4755
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_ClipGotoLabel(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !4756 {
    #dbg_value(ptr %0, !4760, !DIExpression(), !4763)
    #dbg_value(ptr %1, !4761, !DIExpression(), !4763)
    #dbg_value(ptr %2, !4762, !DIExpression(), !4763)
  %4 = load i32, ptr %1, align 4, !dbg !4764
  %5 = icmp sgt i32 %4, -1, !dbg !4766
  br i1 %5, label %6, label %10, !dbg !4767

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4768
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !4768
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !4770
  tail call void @FlashClipList_GotoLabel(ptr noundef %9, ptr noundef nonnull %1, ptr noundef %2) #13, !dbg !4771
  br label %10, !dbg !4772

10:                                               ; preds = %6, %3
  ret void, !dbg !4773
}

; Function Attrs: noimplicitfloat
declare !dbg !4774 dso_local void @FlashClipList_GotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_ClipSetCallbackA(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 !dbg !4777 {
    #dbg_value(ptr %0, !4781, !DIExpression(), !4785)
    #dbg_value(ptr %1, !4782, !DIExpression(), !4785)
    #dbg_value(ptr %2, !4783, !DIExpression(), !4785)
    #dbg_value(ptr %3, !4784, !DIExpression(), !4785)
  %5 = load i32, ptr %1, align 4, !dbg !4786
  %6 = icmp sgt i32 %5, -1, !dbg !4788
  br i1 %6, label %7, label %11, !dbg !4789

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4790
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !4790
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !4792
  tail call void @FlashClipList_SetPreDraw(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %2, ptr noundef %3) #13, !dbg !4793
  br label %11, !dbg !4794

11:                                               ; preds = %7, %4
  ret void, !dbg !4795
}

; Function Attrs: noimplicitfloat
declare !dbg !4796 dso_local void @FlashClipList_SetPreDraw(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_ClipSetCallbackB(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 !dbg !4799 {
    #dbg_value(ptr %0, !4801, !DIExpression(), !4805)
    #dbg_value(ptr %1, !4802, !DIExpression(), !4805)
    #dbg_value(ptr %2, !4803, !DIExpression(), !4805)
    #dbg_value(ptr %3, !4804, !DIExpression(), !4805)
  %5 = load i32, ptr %1, align 4, !dbg !4806
  %6 = icmp sgt i32 %5, -1, !dbg !4808
  br i1 %6, label %7, label %11, !dbg !4809

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4810
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !4810
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !4812
  tail call void @FlashClipList_SetPostDraw(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %2, ptr noundef %3) #13, !dbg !4813
  br label %11, !dbg !4814

11:                                               ; preds = %7, %4
  ret void, !dbg !4815
}

; Function Attrs: noimplicitfloat
declare !dbg !4816 dso_local void @FlashClipList_SetPostDraw(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_ClipSetCallbackC(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 !dbg !4817 {
    #dbg_value(ptr %0, !4819, !DIExpression(), !4823)
    #dbg_value(ptr %1, !4820, !DIExpression(), !4823)
    #dbg_value(ptr %2, !4821, !DIExpression(), !4823)
    #dbg_value(ptr %3, !4822, !DIExpression(), !4823)
  %5 = load i32, ptr %1, align 4, !dbg !4824
  %6 = icmp sgt i32 %5, -1, !dbg !4826
  br i1 %6, label %7, label %11, !dbg !4827

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4828
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !4828
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !4830
  tail call void @FlashClipList_SetDrawOver(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %2, ptr noundef %3) #13, !dbg !4831
  br label %11, !dbg !4832

11:                                               ; preds = %7, %4
  ret void, !dbg !4833
}

; Function Attrs: noimplicitfloat
declare !dbg !4834 dso_local void @FlashClipList_SetDrawOver(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Flash_ClipSetFlags(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2, i8 noundef %3) local_unnamed_addr #2 !dbg !4835 {
    #dbg_value(ptr %0, !4839, !DIExpression(), !4843)
    #dbg_value(ptr %1, !4840, !DIExpression(), !4843)
    #dbg_value(i32 %2, !4841, !DIExpression(), !4843)
    #dbg_value(i8 %3, !4842, !DIExpression(), !4843)
  %5 = load i32, ptr %1, align 4, !dbg !4844
  %6 = icmp sgt i32 %5, -1, !dbg !4846
  br i1 %6, label %7, label %154, !dbg !4847

7:                                                ; preds = %4
  %8 = and i32 %2, 1, !dbg !4848
  %9 = icmp eq i32 %8, 0, !dbg !4851
  br i1 %9, label %84, label %10, !dbg !4852

10:                                               ; preds = %7
  %11 = icmp eq i8 %3, 0, !dbg !4853
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4856
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !4856
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !4856
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !4856
  %16 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %15, i32 %5, !dbg !4856
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 225, !dbg !4856
  %18 = load i8, ptr addrspace(271) %17, align 1, !dbg !4856
  %19 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !4856
  br i1 %11, label %52, label %20, !dbg !4857

20:                                               ; preds = %10
    #dbg_value(ptr %14, !4858, !DIExpression(), !4867)
    #dbg_value(ptr %1, !4863, !DIExpression(), !4867)
    #dbg_value(ptr addrspace(271) %16, !4864, !DIExpression(), !4867)
  %21 = or i8 %18, 1, !dbg !4870
  store i8 %21, ptr addrspace(271) %17, align 1, !dbg !4871
  %22 = load i32, ptr %19, align 4, !dbg !4872
    #dbg_value(i32 %22, !4865, !DIExpression(), !4867)
  %23 = icmp eq i32 %22, 0, !dbg !4873
  br i1 %23, label %84, label %24, !dbg !4875

24:                                               ; preds = %20
  %25 = getelementptr inbounds nuw i8, ptr %14, i64 4
    #dbg_value(i32 1, !4866, !DIExpression(), !4867)
    #dbg_value(i32 %22, !4865, !DIExpression(), !4867)
  %26 = load i32, ptr %25, align 4, !dbg !4876
  %27 = load i32, ptr %1, align 4, !dbg !4879
  %28 = sub i32 %26, %27, !dbg !4880
  %29 = icmp ugt i32 %28, 1, !dbg !4881
  br i1 %29, label %30, label %84, !dbg !4882

30:                                               ; preds = %24
  %31 = addrspacecast ptr addrspace(271) %16 to ptr
  br label %32, !dbg !4882

32:                                               ; preds = %45, %30
  %33 = phi i32 [ 1, %30 ], [ %47, %45 ]
  %34 = phi i32 [ %22, %30 ], [ %46, %45 ]
    #dbg_value(i32 %33, !4866, !DIExpression(), !4867)
    #dbg_value(i32 %34, !4865, !DIExpression(), !4867)
  %35 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %16, i32 %33, !dbg !4883
  %36 = addrspacecast ptr addrspace(271) %35 to ptr, !dbg !4883
  %37 = tail call i32 @strcmp(ptr noundef %36, ptr noundef %31) #13, !dbg !4886
  %38 = icmp eq i32 %37, 0, !dbg !4887
  br i1 %38, label %39, label %45, !dbg !4888

39:                                               ; preds = %32
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 225, !dbg !4889
  %41 = load i8, ptr addrspace(271) %40, align 1, !dbg !4891
  %42 = or i8 %41, 1, !dbg !4892
  store i8 %42, ptr addrspace(271) %40, align 1, !dbg !4893
  %43 = add nsw i32 %34, -1, !dbg !4894
    #dbg_value(i32 %43, !4865, !DIExpression(), !4867)
  %44 = icmp eq i32 %43, 0, !dbg !4895
  br i1 %44, label %84, label %45, !dbg !4897

45:                                               ; preds = %39, %32
  %46 = phi i32 [ %43, %39 ], [ %34, %32 ], !dbg !4867
    #dbg_value(i32 %46, !4865, !DIExpression(), !4867)
  %47 = add nuw i32 %33, 1, !dbg !4898
    #dbg_value(i32 %47, !4866, !DIExpression(), !4867)
  %48 = load i32, ptr %25, align 4, !dbg !4876
  %49 = load i32, ptr %1, align 4, !dbg !4879
  %50 = sub i32 %48, %49, !dbg !4880
  %51 = icmp ult i32 %47, %50, !dbg !4899
  br i1 %51, label %32, label %84, !dbg !4900, !llvm.loop !4901

52:                                               ; preds = %10
    #dbg_value(ptr %14, !4904, !DIExpression(), !4911)
    #dbg_value(ptr %1, !4907, !DIExpression(), !4911)
    #dbg_value(ptr addrspace(271) %16, !4908, !DIExpression(), !4911)
  %53 = and i8 %18, -2, !dbg !4914
  store i8 %53, ptr addrspace(271) %17, align 1, !dbg !4915
  %54 = load i32, ptr %19, align 4, !dbg !4916
    #dbg_value(i32 %54, !4909, !DIExpression(), !4911)
  %55 = icmp eq i32 %54, 0, !dbg !4917
  br i1 %55, label %84, label %56, !dbg !4919

56:                                               ; preds = %52
  %57 = getelementptr inbounds nuw i8, ptr %14, i64 4
    #dbg_value(i32 1, !4910, !DIExpression(), !4911)
    #dbg_value(i32 %54, !4909, !DIExpression(), !4911)
  %58 = load i32, ptr %57, align 4, !dbg !4920
  %59 = load i32, ptr %1, align 4, !dbg !4923
  %60 = sub i32 %58, %59, !dbg !4924
  %61 = icmp ugt i32 %60, 1, !dbg !4925
  br i1 %61, label %62, label %84, !dbg !4926

62:                                               ; preds = %56
  %63 = addrspacecast ptr addrspace(271) %16 to ptr
  br label %64, !dbg !4926

64:                                               ; preds = %77, %62
  %65 = phi i32 [ 1, %62 ], [ %79, %77 ]
  %66 = phi i32 [ %54, %62 ], [ %78, %77 ]
    #dbg_value(i32 %65, !4910, !DIExpression(), !4911)
    #dbg_value(i32 %66, !4909, !DIExpression(), !4911)
  %67 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %16, i32 %65, !dbg !4927
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !4927
  %69 = tail call i32 @strcmp(ptr noundef %68, ptr noundef %63) #13, !dbg !4930
  %70 = icmp eq i32 %69, 0, !dbg !4931
  br i1 %70, label %71, label %77, !dbg !4932

71:                                               ; preds = %64
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 225, !dbg !4933
  %73 = load i8, ptr addrspace(271) %72, align 1, !dbg !4935
  %74 = and i8 %73, -2, !dbg !4936
  store i8 %74, ptr addrspace(271) %72, align 1, !dbg !4937
  %75 = add nsw i32 %66, -1, !dbg !4938
    #dbg_value(i32 %75, !4909, !DIExpression(), !4911)
  %76 = icmp eq i32 %75, 0, !dbg !4939
  br i1 %76, label %84, label %77, !dbg !4941

77:                                               ; preds = %71, %64
  %78 = phi i32 [ %75, %71 ], [ %66, %64 ], !dbg !4911
    #dbg_value(i32 %78, !4909, !DIExpression(), !4911)
  %79 = add nuw i32 %65, 1, !dbg !4942
    #dbg_value(i32 %79, !4910, !DIExpression(), !4911)
  %80 = load i32, ptr %57, align 4, !dbg !4920
  %81 = load i32, ptr %1, align 4, !dbg !4923
  %82 = sub i32 %80, %81, !dbg !4924
  %83 = icmp ult i32 %79, %82, !dbg !4943
  br i1 %83, label %64, label %84, !dbg !4944, !llvm.loop !4945

84:                                               ; preds = %45, %39, %77, %71, %56, %52, %24, %20, %7
  %85 = and i32 %2, 2, !dbg !4948
  %86 = icmp eq i32 %85, 0, !dbg !4950
  br i1 %86, label %91, label %87, !dbg !4951

87:                                               ; preds = %84
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4952
  %89 = load ptr addrspace(271), ptr %88, align 4, !dbg !4952
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !4954
  tail call void @FlashClipList_SetFlags(ptr noundef %90, ptr noundef nonnull %1, i32 noundef 2, i8 noundef %3) #13, !dbg !4955
  br label %91, !dbg !4956

91:                                               ; preds = %87, %84
  %92 = and i32 %2, 1024, !dbg !4957
  %93 = icmp eq i32 %92, 0, !dbg !4959
  br i1 %93, label %98, label %94, !dbg !4960

94:                                               ; preds = %91
  %95 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4961
  %96 = load ptr addrspace(271), ptr %95, align 4, !dbg !4961
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !4963
  tail call void @FlashClipList_SetFlags(ptr noundef %97, ptr noundef nonnull %1, i32 noundef 8, i8 noundef %3) #13, !dbg !4964
  br label %98, !dbg !4965

98:                                               ; preds = %94, %91
  %99 = and i32 %2, 4, !dbg !4966
  %100 = icmp eq i32 %99, 0, !dbg !4968
  br i1 %100, label %105, label %101, !dbg !4969

101:                                              ; preds = %98
  %102 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4970
  %103 = load ptr addrspace(271), ptr %102, align 4, !dbg !4970
  %104 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !4972
  tail call void @FlashClipList_SetOverride(ptr noundef %104, ptr noundef nonnull %1, i32 noundef 64, i8 noundef %3) #13, !dbg !4973
  br label %105, !dbg !4974

105:                                              ; preds = %101, %98
  %106 = and i32 %2, 8, !dbg !4975
  %107 = icmp eq i32 %106, 0, !dbg !4977
  br i1 %107, label %112, label %108, !dbg !4978

108:                                              ; preds = %105
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4979
  %110 = load ptr addrspace(271), ptr %109, align 4, !dbg !4979
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !4981
  tail call void @FlashClipList_SetOverride(ptr noundef %111, ptr noundef nonnull %1, i32 noundef 128, i8 noundef %3) #13, !dbg !4982
  br label %112, !dbg !4983

112:                                              ; preds = %108, %105
  %113 = and i32 %2, 16, !dbg !4984
  %114 = icmp eq i32 %113, 0, !dbg !4986
  br i1 %114, label %119, label %115, !dbg !4987

115:                                              ; preds = %112
  %116 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4988
  %117 = load ptr addrspace(271), ptr %116, align 4, !dbg !4988
  %118 = addrspacecast ptr addrspace(271) %117 to ptr, !dbg !4990
  tail call void @FlashClipList_SetOverride(ptr noundef %118, ptr noundef nonnull %1, i32 noundef 512, i8 noundef %3) #13, !dbg !4991
  br label %119, !dbg !4992

119:                                              ; preds = %115, %112
  %120 = and i32 %2, 32, !dbg !4993
  %121 = icmp eq i32 %120, 0, !dbg !4995
  br i1 %121, label %126, label %122, !dbg !4996

122:                                              ; preds = %119
  %123 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !4997
  %124 = load ptr addrspace(271), ptr %123, align 4, !dbg !4997
  %125 = addrspacecast ptr addrspace(271) %124 to ptr, !dbg !4999
  tail call void @FlashClipList_SetOverride(ptr noundef %125, ptr noundef nonnull %1, i32 noundef 1024, i8 noundef %3) #13, !dbg !5000
  br label %126, !dbg !5001

126:                                              ; preds = %122, %119
  %127 = and i32 %2, 64, !dbg !5002
  %128 = icmp eq i32 %127, 0, !dbg !5004
  br i1 %128, label %133, label %129, !dbg !5005

129:                                              ; preds = %126
  %130 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5006
  %131 = load ptr addrspace(271), ptr %130, align 4, !dbg !5006
  %132 = addrspacecast ptr addrspace(271) %131 to ptr, !dbg !5008
  tail call void @FlashClipList_SetOverride(ptr noundef %132, ptr noundef nonnull %1, i32 noundef 2048, i8 noundef %3) #13, !dbg !5009
  br label %133, !dbg !5010

133:                                              ; preds = %129, %126
  %134 = and i32 %2, 128, !dbg !5011
  %135 = icmp eq i32 %134, 0, !dbg !5013
  br i1 %135, label %140, label %136, !dbg !5014

136:                                              ; preds = %133
  %137 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5015
  %138 = load ptr addrspace(271), ptr %137, align 4, !dbg !5015
  %139 = addrspacecast ptr addrspace(271) %138 to ptr, !dbg !5017
  tail call void @FlashClipList_SetOverride(ptr noundef %139, ptr noundef nonnull %1, i32 noundef 4096, i8 noundef %3) #13, !dbg !5018
  br label %140, !dbg !5019

140:                                              ; preds = %136, %133
  %141 = and i32 %2, 256, !dbg !5020
  %142 = icmp eq i32 %141, 0, !dbg !5022
  br i1 %142, label %147, label %143, !dbg !5023

143:                                              ; preds = %140
  %144 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5024
  %145 = load ptr addrspace(271), ptr %144, align 4, !dbg !5024
  %146 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !5026
  tail call void @FlashClipList_SetOverride(ptr noundef %146, ptr noundef nonnull %1, i32 noundef 8192, i8 noundef %3) #13, !dbg !5027
  br label %147, !dbg !5028

147:                                              ; preds = %143, %140
  %148 = and i32 %2, 512, !dbg !5029
  %149 = icmp eq i32 %148, 0, !dbg !5031
  br i1 %149, label %154, label %150, !dbg !5032

150:                                              ; preds = %147
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5033
  %152 = load ptr addrspace(271), ptr %151, align 4, !dbg !5033
  %153 = addrspacecast ptr addrspace(271) %152 to ptr, !dbg !5035
  tail call void @FlashClipList_SetOverride(ptr noundef %153, ptr noundef nonnull %1, i32 noundef 256, i8 noundef %3) #13, !dbg !5036
  br label %154, !dbg !5037

154:                                              ; preds = %147, %150, %4
  ret i32 undef, !dbg !5038
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_Play(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !4859 {
    #dbg_value(ptr %0, !4858, !DIExpression(), !5039)
    #dbg_value(ptr %1, !4863, !DIExpression(), !5039)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !5040
  %4 = load i32, ptr %1, align 4, !dbg !5041
  %5 = getelementptr inbounds %struct.FlashClip, ptr addrspace(271) %3, i32 %4, !dbg !5042
    #dbg_value(ptr addrspace(271) %5, !4864, !DIExpression(), !5039)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 225, !dbg !5043
  %7 = load i8, ptr addrspace(271) %6, align 1, !dbg !5044
  %8 = or i8 %7, 1, !dbg !5045
  store i8 %8, ptr addrspace(271) %6, align 1, !dbg !5046
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !5047
  %10 = load i32, ptr %9, align 4, !dbg !5048
    #dbg_value(i32 %10, !4865, !DIExpression(), !5039)
  %11 = icmp eq i32 %10, 0, !dbg !5049
  br i1 %11, label %40, label %12, !dbg !5050

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 1, !4866, !DIExpression(), !5039)
    #dbg_value(i32 %10, !4865, !DIExpression(), !5039)
  %14 = load i32, ptr %13, align 4, !dbg !5051
  %15 = load i32, ptr %1, align 4, !dbg !5052
  %16 = sub i32 %14, %15, !dbg !5053
  %17 = icmp ugt i32 %16, 1, !dbg !5054
  br i1 %17, label %18, label %40, !dbg !5055

18:                                               ; preds = %12
  %19 = addrspacecast ptr addrspace(271) %5 to ptr
  br label %20, !dbg !5055

20:                                               ; preds = %18, %33
  %21 = phi i32 [ 1, %18 ], [ %35, %33 ]
  %22 = phi i32 [ %10, %18 ], [ %34, %33 ]
    #dbg_value(i32 %21, !4866, !DIExpression(), !5039)
    #dbg_value(i32 %22, !4865, !DIExpression(), !5039)
  %23 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %5, i32 %21, !dbg !5056
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !5056
  %25 = tail call i32 @strcmp(ptr noundef %24, ptr noundef %19) #13, !dbg !5057
  %26 = icmp eq i32 %25, 0, !dbg !5058
  br i1 %26, label %27, label %33, !dbg !5059

27:                                               ; preds = %20
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 225, !dbg !5060
  %29 = load i8, ptr addrspace(271) %28, align 1, !dbg !5061
  %30 = or i8 %29, 1, !dbg !5062
  store i8 %30, ptr addrspace(271) %28, align 1, !dbg !5063
  %31 = add nsw i32 %22, -1, !dbg !5064
    #dbg_value(i32 %31, !4865, !DIExpression(), !5039)
  %32 = icmp eq i32 %31, 0, !dbg !5065
  br i1 %32, label %40, label %33, !dbg !5066

33:                                               ; preds = %20, %27
  %34 = phi i32 [ %31, %27 ], [ %22, %20 ], !dbg !5039
    #dbg_value(i32 %34, !4865, !DIExpression(), !5039)
  %35 = add nuw i32 %21, 1, !dbg !5067
    #dbg_value(i32 %35, !4866, !DIExpression(), !5039)
  %36 = load i32, ptr %13, align 4, !dbg !5051
  %37 = load i32, ptr %1, align 4, !dbg !5052
  %38 = sub i32 %36, %37, !dbg !5053
  %39 = icmp ult i32 %35, %38, !dbg !5068
  br i1 %39, label %20, label %40, !dbg !5069, !llvm.loop !5070

40:                                               ; preds = %27, %33, %12, %2
  ret void, !dbg !5073
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_Stop(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1) local_unnamed_addr #2 !dbg !4905 {
    #dbg_value(ptr %0, !4904, !DIExpression(), !5074)
    #dbg_value(ptr %1, !4907, !DIExpression(), !5074)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !5075
  %4 = load i32, ptr %1, align 4, !dbg !5076
  %5 = getelementptr inbounds %struct.FlashClip, ptr addrspace(271) %3, i32 %4, !dbg !5077
    #dbg_value(ptr addrspace(271) %5, !4908, !DIExpression(), !5074)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 225, !dbg !5078
  %7 = load i8, ptr addrspace(271) %6, align 1, !dbg !5079
  %8 = and i8 %7, -2, !dbg !5080
  store i8 %8, ptr addrspace(271) %6, align 1, !dbg !5081
  %9 = getelementptr inbounds nuw i8, ptr %1, i64 4, !dbg !5082
  %10 = load i32, ptr %9, align 4, !dbg !5083
    #dbg_value(i32 %10, !4909, !DIExpression(), !5074)
  %11 = icmp eq i32 %10, 0, !dbg !5084
  br i1 %11, label %40, label %12, !dbg !5085

12:                                               ; preds = %2
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 4
    #dbg_value(i32 1, !4910, !DIExpression(), !5074)
    #dbg_value(i32 %10, !4909, !DIExpression(), !5074)
  %14 = load i32, ptr %13, align 4, !dbg !5086
  %15 = load i32, ptr %1, align 4, !dbg !5087
  %16 = sub i32 %14, %15, !dbg !5088
  %17 = icmp ugt i32 %16, 1, !dbg !5089
  br i1 %17, label %18, label %40, !dbg !5090

18:                                               ; preds = %12
  %19 = addrspacecast ptr addrspace(271) %5 to ptr
  br label %20, !dbg !5090

20:                                               ; preds = %18, %33
  %21 = phi i32 [ 1, %18 ], [ %35, %33 ]
  %22 = phi i32 [ %10, %18 ], [ %34, %33 ]
    #dbg_value(i32 %21, !4910, !DIExpression(), !5074)
    #dbg_value(i32 %22, !4909, !DIExpression(), !5074)
  %23 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %5, i32 %21, !dbg !5091
  %24 = addrspacecast ptr addrspace(271) %23 to ptr, !dbg !5091
  %25 = tail call i32 @strcmp(ptr noundef %24, ptr noundef %19) #13, !dbg !5092
  %26 = icmp eq i32 %25, 0, !dbg !5093
  br i1 %26, label %27, label %33, !dbg !5094

27:                                               ; preds = %20
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 225, !dbg !5095
  %29 = load i8, ptr addrspace(271) %28, align 1, !dbg !5096
  %30 = and i8 %29, -2, !dbg !5097
  store i8 %30, ptr addrspace(271) %28, align 1, !dbg !5098
  %31 = add nsw i32 %22, -1, !dbg !5099
    #dbg_value(i32 %31, !4909, !DIExpression(), !5074)
  %32 = icmp eq i32 %31, 0, !dbg !5100
  br i1 %32, label %40, label %33, !dbg !5101

33:                                               ; preds = %20, %27
  %34 = phi i32 [ %31, %27 ], [ %22, %20 ], !dbg !5074
    #dbg_value(i32 %34, !4909, !DIExpression(), !5074)
  %35 = add nuw i32 %21, 1, !dbg !5102
    #dbg_value(i32 %35, !4910, !DIExpression(), !5074)
  %36 = load i32, ptr %13, align 4, !dbg !5086
  %37 = load i32, ptr %1, align 4, !dbg !5087
  %38 = sub i32 %36, %37, !dbg !5088
  %39 = icmp ult i32 %35, %38, !dbg !5103
  br i1 %39, label %20, label %40, !dbg !5104, !llvm.loop !5105

40:                                               ; preds = %27, %33, %12, %2
  ret void, !dbg !5108
}

; Function Attrs: noimplicitfloat
declare !dbg !5109 dso_local void @FlashClipList_SetFlags(ptr noundef, ptr noundef, i32 noundef, i8 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !5112 dso_local void @FlashClipList_SetOverride(ptr noundef, ptr noundef, i32 noundef, i8 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_ClipSetOffset(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #2 !dbg !5113 {
    #dbg_value(ptr %0, !5117, !DIExpression(), !5121)
    #dbg_value(ptr %1, !5118, !DIExpression(), !5121)
    #dbg_value(i32 %2, !5119, !DIExpression(), !5121)
    #dbg_value(i32 %3, !5120, !DIExpression(), !5121)
  %5 = load i32, ptr %1, align 4, !dbg !5122
  %6 = icmp sgt i32 %5, -1, !dbg !5124
  br i1 %6, label %7, label %11, !dbg !5125

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5126
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !5126
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !5128
  tail call void @FlashClipList_SetOffset(ptr noundef %10, ptr noundef nonnull %1, i32 noundef %2, i32 noundef %3) #13, !dbg !5129
  br label %11, !dbg !5130

11:                                               ; preds = %7, %4
  ret void, !dbg !5131
}

; Function Attrs: noimplicitfloat
declare !dbg !5132 dso_local void @FlashClipList_SetOffset(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_ClipSetScale(ptr noundef readonly captures(none) %0, ptr noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #2 !dbg !5135 {
    #dbg_value(ptr %0, !5139, !DIExpression(), !5143)
    #dbg_value(ptr %1, !5140, !DIExpression(), !5143)
    #dbg_value(float %2, !5141, !DIExpression(), !5143)
    #dbg_value(float %3, !5142, !DIExpression(), !5143)
  %5 = load i32, ptr %1, align 4, !dbg !5144
  %6 = icmp slt i32 %5, 0, !dbg !5146
  %7 = fcmp olt float %2, 0.000000e+00
  %8 = or i1 %7, %6, !dbg !5147
  %9 = fcmp olt float %3, 0.000000e+00
  %10 = or i1 %9, %8, !dbg !5147
  br i1 %10, label %15, label %11, !dbg !5147

11:                                               ; preds = %4
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5148
  %13 = load ptr addrspace(271), ptr %12, align 4, !dbg !5148
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !5150
  tail call void @FlashClipList_SetScale(ptr noundef %14, ptr noundef nonnull %1, float noundef %2, float noundef %3) #13, !dbg !5151
  br label %15, !dbg !5152

15:                                               ; preds = %11, %4
  ret void, !dbg !5153
}

; Function Attrs: noimplicitfloat
declare !dbg !5154 dso_local void @FlashClipList_SetScale(ptr noundef, ptr noundef, float noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_ClipSetAlpha(ptr noundef readonly captures(none) %0, ptr noundef %1, float noundef %2) local_unnamed_addr #2 !dbg !5157 {
    #dbg_value(ptr %0, !5161, !DIExpression(), !5164)
    #dbg_value(ptr %1, !5162, !DIExpression(), !5164)
    #dbg_value(float %2, !5163, !DIExpression(), !5164)
  %4 = load i32, ptr %1, align 4, !dbg !5165
  %5 = icmp slt i32 %4, 0, !dbg !5167
  %6 = fcmp olt float %2, 0.000000e+00
  %7 = or i1 %6, %5, !dbg !5168
  br i1 %7, label %12, label %8, !dbg !5168

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5169
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !5169
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !5171
  tail call void @FlashClipList_SetAlpha(ptr noundef %11, ptr noundef nonnull %1, float noundef %2) #13, !dbg !5172
  br label %12, !dbg !5173

12:                                               ; preds = %8, %3
  ret void, !dbg !5174
}

; Function Attrs: noimplicitfloat
declare !dbg !5175 dso_local void @FlashClipList_SetAlpha(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_ClipSetColor(ptr noundef readonly captures(none) %0, ptr noundef %1, float noundef %2) local_unnamed_addr #2 !dbg !5178 {
    #dbg_value(ptr %0, !5180, !DIExpression(), !5183)
    #dbg_value(ptr %1, !5181, !DIExpression(), !5183)
    #dbg_value(float %2, !5182, !DIExpression(), !5183)
  %4 = load i32, ptr %1, align 4, !dbg !5184
  %5 = icmp slt i32 %4, 0, !dbg !5186
  %6 = fcmp olt float %2, 0.000000e+00
  %7 = or i1 %6, %5, !dbg !5187
  br i1 %7, label %12, label %8, !dbg !5187

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5188
  %10 = load ptr addrspace(271), ptr %9, align 4, !dbg !5188
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !5190
  tail call void @FlashClipList_SetColor(ptr noundef %11, ptr noundef nonnull %1, float noundef %2) #13, !dbg !5191
  br label %12, !dbg !5192

12:                                               ; preds = %8, %3
  ret void, !dbg !5193
}

; Function Attrs: noimplicitfloat
declare !dbg !5194 dso_local void @FlashClipList_SetColor(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_ClipSetTex(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #2 !dbg !5195 {
    #dbg_value(ptr %0, !5199, !DIExpression(), !5202)
    #dbg_value(ptr %1, !5200, !DIExpression(), !5202)
    #dbg_value(i32 %2, !5201, !DIExpression(), !5202)
  %4 = load i32, ptr %1, align 4, !dbg !5203
  %5 = icmp sgt i32 %4, -1, !dbg !5205
  br i1 %5, label %6, label %10, !dbg !5206

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5207
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !5207
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !5209
  tail call void @FlashClipList_SetTex(ptr noundef %9, ptr noundef nonnull %1, i32 noundef %2) #13, !dbg !5210
  br label %10, !dbg !5211

10:                                               ; preds = %6, %3
  ret void, !dbg !5212
}

; Function Attrs: noimplicitfloat
declare !dbg !5213 dso_local void @FlashClipList_SetTex(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_ClipSetUv(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #2 !dbg !5216 {
    #dbg_value(ptr %0, !5220, !DIExpression(), !5223)
    #dbg_value(ptr %1, !5221, !DIExpression(), !5223)
    #dbg_value(ptr %2, !5222, !DIExpression(), !5223)
  %4 = load i32, ptr %1, align 4, !dbg !5224
  %5 = icmp sgt i32 %4, -1, !dbg !5226
  br i1 %5, label %6, label %10, !dbg !5227

6:                                                ; preds = %3
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5228
  %8 = load ptr addrspace(271), ptr %7, align 4, !dbg !5228
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !5230
  tail call void @FlashClipList_SetUv(ptr noundef %9, ptr noundef nonnull %1, ptr noundef %2) #13, !dbg !5231
  br label %10, !dbg !5232

10:                                               ; preds = %6, %3
  ret void, !dbg !5233
}

; Function Attrs: noimplicitfloat
declare !dbg !5234 dso_local void @FlashClipList_SetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Flash_ClipSetWideNumber(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #4 !dbg !5237 {
    #dbg_value(ptr %0, !5239, !DIExpression(), !5247)
    #dbg_value(ptr %1, !5240, !DIExpression(), !5247)
    #dbg_value(i32 %2, !5241, !DIExpression(), !5247)
    #dbg_value(i32 %3, !5242, !DIExpression(), !5247)
  %5 = load i32, ptr %1, align 4, !dbg !5248
  %6 = icmp sgt i32 %5, -1, !dbg !5249
  br i1 %6, label %7, label %29, !dbg !5250

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5251
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !5251
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !5252
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !5252
  %12 = icmp ult i32 %5, %11, !dbg !5253
  br i1 %12, label %13, label %29, !dbg !5254

13:                                               ; preds = %7
  %14 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !5255
  %15 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %14, i32 %5, !dbg !5256
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 72, !dbg !5257
    #dbg_value(ptr addrspace(271) %16, !5243, !DIExpression(), !5258)
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !5259
  %18 = and i32 %17, -16385, !dbg !5260
  store i32 %18, ptr addrspace(271) %16, align 4, !dbg !5261
  %19 = icmp sgt i32 %2, 9999999, !dbg !5262
  br i1 %19, label %20, label %24, !dbg !5264

20:                                               ; preds = %13
  %21 = or i32 %17, 16384, !dbg !5265
  store i32 %21, ptr addrspace(271) %16, align 4, !dbg !5267
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 100, !dbg !5268
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 116, !dbg !5269
  store i32 %2, ptr addrspace(271) %23, align 4, !dbg !5270
  store i32 %3, ptr addrspace(271) %22, align 4, !dbg !5271
  br label %29, !dbg !5272

24:                                               ; preds = %13
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 116, !dbg !5273
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !5273
  %27 = icmp sgt i32 %26, 9999999, !dbg !5275
  br i1 %27, label %28, label %29, !dbg !5276

28:                                               ; preds = %24
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !5277
  br label %29, !dbg !5278

29:                                               ; preds = %20, %28, %24, %7, %4
  ret void, !dbg !5279
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Flash_ClipGetPos(ptr noundef readonly captures(none) %0, ptr noundef %1, ptr noundef %2, ptr noundef %3) local_unnamed_addr #2 !dbg !5280 {
    #dbg_value(ptr %0, !5284, !DIExpression(), !5288)
    #dbg_value(ptr %1, !5285, !DIExpression(), !5288)
    #dbg_value(ptr %2, !5286, !DIExpression(), !5288)
    #dbg_value(ptr %3, !5287, !DIExpression(), !5288)
  %5 = load i32, ptr %1, align 4, !dbg !5289
  %6 = icmp sgt i32 %5, -1, !dbg !5291
  br i1 %6, label %7, label %11, !dbg !5292

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5293
  %9 = load ptr addrspace(271), ptr %8, align 4, !dbg !5293
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !5295
  tail call void @FlashClipList_GetPos(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %2, ptr noundef %3) #13, !dbg !5296
  br label %11, !dbg !5297

11:                                               ; preds = %7, %4
  ret void, !dbg !5298
}

; Function Attrs: noimplicitfloat
declare !dbg !5299 dso_local void @FlashClipList_GetPos(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @Flash_ClipGetAlpha(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !5302 {
    #dbg_value(ptr %0, !5306, !DIExpression(), !5309)
    #dbg_value(ptr %1, !5307, !DIExpression(), !5309)
    #dbg_value(float 0.000000e+00, !5308, !DIExpression(), !5309)
  %3 = load i32, ptr %1, align 4, !dbg !5310
  %4 = icmp slt i32 %3, 0, !dbg !5312
  br i1 %4, label %10, label %5, !dbg !5313

5:                                                ; preds = %2
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5314
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !5314
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !5315
  %9 = tail call float @FlashClipList_GetAlpha(ptr noundef %8, ptr noundef nonnull %1) #13, !dbg !5316
  br label %10, !dbg !5317

10:                                               ; preds = %2, %5
  %11 = phi float [ %9, %5 ], [ 0.000000e+00, %2 ], !dbg !5309
  ret float %11, !dbg !5318
}

; Function Attrs: noimplicitfloat
declare !dbg !5319 dso_local float @FlashClipList_GetAlpha(ptr noundef, ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef ptr @FlashShapePool_Alloc(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !717 {
    #dbg_value(ptr %0, !716, !DIExpression(), !5322)
    #dbg_value(ptr addrspace(271) poison, !722, !DIExpression(), !5322)
    #dbg_value(i32 0, !721, !DIExpression(), !5322)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %3 = load i32, ptr %2, align 4
  %4 = icmp eq i32 %3, 0, !dbg !5323
  br i1 %4, label %19, label %5, !dbg !5324

5:                                                ; preds = %1
  %6 = load ptr addrspace(271), ptr %0, align 4, !dbg !5325
    #dbg_value(ptr addrspace(271) %6, !722, !DIExpression(), !5322)
  br label %7, !dbg !5326

7:                                                ; preds = %5, %15
  %8 = phi ptr addrspace(271) [ %17, %15 ], [ %6, %5 ]
  %9 = phi i32 [ %16, %15 ], [ 0, %5 ]
    #dbg_value(ptr addrspace(271) %8, !722, !DIExpression(), !5322)
    #dbg_value(i32 %9, !721, !DIExpression(), !5322)
  %10 = load i16, ptr addrspace(271) %8, align 4, !dbg !5327
  %11 = icmp eq i16 %10, 0, !dbg !5328
  br i1 %11, label %12, label %15, !dbg !5329

12:                                               ; preds = %7
  %13 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !5330
  %14 = tail call ptr @memset(ptr noundef %13, i32 noundef 0, i32 noundef 64) #13, !dbg !5331
  br label %19, !dbg !5332

15:                                               ; preds = %7
  %16 = add nuw i32 %9, 1, !dbg !5333
    #dbg_value(i32 %16, !721, !DIExpression(), !5322)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !5334
    #dbg_value(ptr addrspace(271) %17, !722, !DIExpression(), !5322)
  %18 = icmp eq i32 %16, %3, !dbg !5335
  br i1 %18, label %19, label %7, !dbg !5336, !llvm.loop !5337

19:                                               ; preds = %15, %1, %12
  %20 = phi ptr [ %13, %12 ], [ null, %1 ], [ null, %15 ], !dbg !5322
  ret ptr %20, !dbg !5339
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p0.i64(ptr addrspace(271) noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !5340 dso_local ptr @Flash_GetRecord(ptr noundef, i8 noundef, i16 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat
declare !dbg !5343 dso_local ptr @Flash_SkipRecords(ptr noundef, i16 noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @FlashClipList_Advance(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !5346 {
    #dbg_value(ptr %0, !5350, !DIExpression(), !5353)
    #dbg_value(i32 %1, !5351, !DIExpression(), !5353)
    #dbg_value(i32 0, !5352, !DIExpression(), !5353)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %4 = load i32, ptr %3, align 4, !dbg !5354
  %5 = icmp eq i32 %4, 0, !dbg !5356
  br i1 %5, label %20, label %6, !dbg !5357

6:                                                ; preds = %2, %6
  %7 = phi i32 [ %17, %6 ], [ 0, %2 ]
    #dbg_value(i32 %7, !5352, !DIExpression(), !5353)
  %8 = load ptr addrspace(271), ptr %0, align 4, !dbg !5358
  %9 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %8, i32 %7, !dbg !5361
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !5362
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !5362
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 204, !dbg !5363
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !5363
  %14 = trunc i32 %11 to i8
  %15 = lshr i8 %14, 3
  %16 = and i8 %15, 1
  tail call void @FlashTl_Advance(ptr noundef %13, i32 noundef %1, i8 noundef 1, i8 noundef %16) #14, !dbg !5363
  %17 = add nuw i32 %7, 1, !dbg !5364
    #dbg_value(i32 %17, !5352, !DIExpression(), !5353)
  %18 = load i32, ptr %3, align 4, !dbg !5354
  %19 = icmp ult i32 %17, %18, !dbg !5365
  br i1 %19, label %6, label %20, !dbg !5366, !llvm.loop !5367

20:                                               ; preds = %6, %2
  ret void, !dbg !5370
}

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local ptr @FlashClipList_FindFree(ptr noundef readonly captures(none) %0, i16 noundef %1) local_unnamed_addr #9 !dbg !2469 {
    #dbg_value(ptr %0, !2468, !DIExpression(), !5371)
    #dbg_value(i16 %1, !2473, !DIExpression(), !5371)
    #dbg_value(ptr addrspace(271) poison, !2475, !DIExpression(), !5371)
    #dbg_value(i32 0, !2474, !DIExpression(), !5371)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4
  %4 = load i32, ptr %3, align 4
  %5 = icmp eq i32 %4, 0, !dbg !5372
  br i1 %5, label %25, label %6, !dbg !5373

6:                                                ; preds = %2
  %7 = load ptr addrspace(271), ptr %0, align 4, !dbg !5374
    #dbg_value(ptr addrspace(271) %7, !2475, !DIExpression(), !5371)
  br label %8, !dbg !5375

8:                                                ; preds = %6, %21
  %9 = phi ptr addrspace(271) [ %23, %21 ], [ %7, %6 ]
  %10 = phi i32 [ %22, %21 ], [ 0, %6 ]
    #dbg_value(ptr addrspace(271) %9, !2475, !DIExpression(), !5371)
    #dbg_value(i32 %10, !2474, !DIExpression(), !5371)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 68, !dbg !5376
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !5376
  %13 = and i32 %12, 1, !dbg !5377
  %14 = icmp eq i32 %13, 0, !dbg !5378
  br i1 %14, label %15, label %21, !dbg !5379

15:                                               ; preds = %8
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !5380
  %17 = load i16, ptr addrspace(271) %16, align 4, !dbg !5380
  %18 = icmp eq i16 %17, %1, !dbg !5381
  br i1 %18, label %19, label %21, !dbg !5382

19:                                               ; preds = %15
  %20 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !5383
  br label %25, !dbg !5384

21:                                               ; preds = %8, %15
  %22 = add nuw i32 %10, 1, !dbg !5385
    #dbg_value(i32 %22, !2474, !DIExpression(), !5371)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 228, !dbg !5386
    #dbg_value(ptr addrspace(271) %23, !2475, !DIExpression(), !5371)
  %24 = icmp eq i32 %22, %4, !dbg !5387
  br i1 %24, label %25, label %8, !dbg !5388, !llvm.loop !5389

25:                                               ; preds = %21, %2, %19
  %26 = phi ptr [ %20, %19 ], [ null, %2 ], [ null, %21 ], !dbg !5371
  ret ptr %26, !dbg !5391
}

; Function Attrs: noimplicitfloat
declare !dbg !5392 dso_local i32 @strlen(ptr noundef) local_unnamed_addr #3

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_ModMenuDrawScene(ptr noundef readonly captures(none) %0) local_unnamed_addr #2 !dbg !33 {
  %2 = alloca [32 x ptr addrspace(271)], align 16, !DIAssignID !5395
    #dbg_assign(i1 poison, !285, !DIExpression(), !5395, ptr %2, !DIExpression(), !5396)
  %3 = alloca [32 x i32], align 16, !DIAssignID !5397
    #dbg_assign(i1 poison, !289, !DIExpression(), !5397, ptr %3, !DIExpression(), !5396)
  %4 = alloca [64 x ptr addrspace(271)], align 16, !DIAssignID !5398
    #dbg_assign(i1 poison, !299, !DIExpression(), !5398, ptr %4, !DIExpression(), !5399)
  %5 = alloca [64 x ptr addrspace(271)], align 16, !DIAssignID !5400
    #dbg_assign(i1 poison, !302, !DIExpression(), !5400, ptr %5, !DIExpression(), !5399)
    #dbg_value(ptr %0, !284, !DIExpression(), !5396)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #12, !dbg !5401
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !5402
    #dbg_value(i32 0, !291, !DIExpression(), !5396)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5403
  %7 = load ptr addrspace(271), ptr %6, align 4, !dbg !5403
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !5404
  br i1 %8, label %47, label %9, !dbg !5405

9:                                                ; preds = %1
    #dbg_value(i32 0, !291, !DIExpression(), !5396)
    #dbg_value(i32 0, !292, !DIExpression(), !5396)
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !5406
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !5406
  %12 = icmp sgt i32 %11, 0, !dbg !5407
  br i1 %12, label %13, label %47, !dbg !5408

13:                                               ; preds = %9, %38
  %14 = phi ptr addrspace(271) [ %41, %38 ], [ %7, %9 ]
  %15 = phi i32 [ %39, %38 ], [ 0, %9 ]
  %16 = phi i32 [ %40, %38 ], [ 0, %9 ]
    #dbg_value(i32 %15, !291, !DIExpression(), !5396)
    #dbg_value(i32 %16, !292, !DIExpression(), !5396)
  %17 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !5409
  %18 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %17, i32 %16, !dbg !5410
    #dbg_value(ptr addrspace(271) %18, !294, !DIExpression(), !5411)
    #dbg_value(i32 0, !293, !DIExpression(), !5396)
  %19 = addrspacecast ptr addrspace(271) %18 to ptr
  br label %23, !dbg !5412

20:                                               ; preds = %23
  %21 = add nuw nsw i64 %24, 1, !dbg !5413
    #dbg_value(i32 poison, !293, !DIExpression(), !5396)
  %22 = icmp eq i64 %21, 19, !dbg !5415
  br i1 %22, label %38, label %23, !dbg !5416, !llvm.loop !5417

23:                                               ; preds = %13, %20
  %24 = phi i64 [ 0, %13 ], [ %21, %20 ]
    #dbg_value(i64 %24, !293, !DIExpression(), !5396)
  %25 = getelementptr inbounds nuw ptr addrspace(271), ptr @Port_ModMenuDrawScene.names, i64 %24, !dbg !5420
  %26 = load ptr addrspace(271), ptr %25, align 4, !dbg !5420
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !5420
  %28 = tail call i32 @strcmp(ptr noundef %19, ptr noundef %27) #13, !dbg !5423
  %29 = icmp eq i32 %28, 0, !dbg !5424
    #dbg_value(i64 %24, !293, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !5396)
  br i1 %29, label %30, label %20, !dbg !5425

30:                                               ; preds = %23
  %31 = sext i32 %15 to i64, !dbg !5426
  %32 = getelementptr inbounds ptr addrspace(271), ptr %2, i64 %31, !dbg !5426
  store ptr addrspace(271) %18, ptr %32, align 4, !dbg !5428
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 68, !dbg !5429
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !5430
  %35 = add nsw i32 %15, 1, !dbg !5431
    #dbg_value(i32 %35, !291, !DIExpression(), !5396)
  %36 = getelementptr inbounds i32, ptr %3, i64 %31, !dbg !5432
  store i32 %34, ptr %36, align 4, !dbg !5433
  %37 = and i32 %34, -3, !dbg !5434
  store i32 %37, ptr addrspace(271) %33, align 4, !dbg !5435
  br label %38, !dbg !5436

38:                                               ; preds = %20, %30
  %39 = phi i32 [ %35, %30 ], [ %15, %20 ], !dbg !5396
    #dbg_value(i32 %39, !291, !DIExpression(), !5396)
  %40 = add nuw nsw i32 %16, 1, !dbg !5437
    #dbg_value(i32 %40, !292, !DIExpression(), !5396)
  %41 = load ptr addrspace(271), ptr %6, align 4, !dbg !5438
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %41, i32 4, !dbg !5406
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !5406
  %44 = icmp slt i32 %40, %43, !dbg !5439
  %45 = icmp slt i32 %39, 32, !dbg !5440
  %46 = select i1 %44, i1 %45, i1 false, !dbg !5440
  br i1 %46, label %13, label %47, !dbg !5441, !llvm.loop !5442

47:                                               ; preds = %38, %9, %1
  %48 = phi i32 [ 0, %1 ], [ 0, %9 ], [ %39, %38 ], !dbg !5445
    #dbg_value(i32 %48, !291, !DIExpression(), !5396)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !5446
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #12, !dbg !5447
    #dbg_value(i32 0, !304, !DIExpression(), !5399)
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !5448
  %50 = load ptr addrspace(271), ptr %49, align 4, !dbg !5448
  %51 = icmp eq ptr addrspace(271) %50, null, !dbg !5449
  br i1 %51, label %81, label %52, !dbg !5450

52:                                               ; preds = %47
    #dbg_value(i32 0, !304, !DIExpression(), !5399)
    #dbg_value(i32 0, !292, !DIExpression(), !5396)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 22, !dbg !5451
  %54 = load i16, ptr addrspace(271) %53, align 2, !dbg !5451
  %55 = icmp eq i16 %54, 0, !dbg !5452
  br i1 %55, label %81, label %56, !dbg !5453

56:                                               ; preds = %52, %73
  %57 = phi ptr addrspace(271) [ %74, %73 ], [ %50, %52 ]
  %58 = phi i32 [ %75, %73 ], [ 0, %52 ]
  %59 = phi i32 [ %76, %73 ], [ 0, %52 ]
    #dbg_value(i32 %58, !304, !DIExpression(), !5399)
    #dbg_value(i32 %59, !292, !DIExpression(), !5396)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 4, !dbg !5454
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !5454
  %62 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %61, i32 %59, !dbg !5455
    #dbg_value(ptr addrspace(271) %62, !305, !DIExpression(), !5456)
  %63 = load ptr addrspace(271), ptr addrspace(271) %62, align 4, !dbg !5457
  %64 = icmp ne ptr addrspace(271) %63, null, !dbg !5459
  %65 = icmp slt i32 %58, 64
  %66 = select i1 %64, i1 %65, i1 false, !dbg !5460
  br i1 %66, label %67, label %73, !dbg !5460

67:                                               ; preds = %56
  %68 = sext i32 %58 to i64, !dbg !5461
  %69 = getelementptr inbounds ptr addrspace(271), ptr %4, i64 %68, !dbg !5461
  store ptr addrspace(271) %62, ptr %69, align 4, !dbg !5463
  %70 = add nsw i32 %58, 1, !dbg !5464
    #dbg_value(i32 %70, !304, !DIExpression(), !5399)
  %71 = getelementptr inbounds ptr addrspace(271), ptr %5, i64 %68, !dbg !5465
  store ptr addrspace(271) %63, ptr %71, align 4, !dbg !5466
  store ptr addrspace(271) null, ptr addrspace(271) %62, align 4, !dbg !5467
  %72 = load ptr addrspace(271), ptr %49, align 4, !dbg !5468
  br label %73, !dbg !5469

73:                                               ; preds = %67, %56
  %74 = phi ptr addrspace(271) [ %72, %67 ], [ %57, %56 ], !dbg !5468
  %75 = phi i32 [ %70, %67 ], [ %58, %56 ], !dbg !5399
    #dbg_value(i32 %75, !304, !DIExpression(), !5399)
  %76 = add nuw nsw i32 %59, 1, !dbg !5470
    #dbg_value(i32 %76, !292, !DIExpression(), !5396)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 22, !dbg !5451
  %78 = load i16, ptr addrspace(271) %77, align 2, !dbg !5451
  %79 = zext i16 %78 to i32, !dbg !5471
  %80 = icmp samesign ult i32 %76, %79, !dbg !5472
  br i1 %80, label %56, label %81, !dbg !5473, !llvm.loop !5474

81:                                               ; preds = %73, %52, %47
  %82 = phi i32 [ 0, %47 ], [ 0, %52 ], [ %75, %73 ], !dbg !5477
    #dbg_value(i32 %82, !304, !DIExpression(), !5399)
    #dbg_value(ptr %0, !4350, !DIExpression(), !5478)
  tail call void @Gfx_AddDefaultEnv() #13, !dbg !5480
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !5481
  %84 = load i32, ptr %83, align 4, !dbg !5481
  %85 = and i32 %84, 4, !dbg !5482
  %86 = icmp eq i32 %85, 0, !dbg !5483
  br i1 %86, label %87, label %106, !dbg !5484

87:                                               ; preds = %81
  %88 = load ptr addrspace(271), ptr %49, align 4, !dbg !5485
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !5486
    #dbg_value(ptr %89, !2094, !DIExpression(), !5487)
    #dbg_value(ptr null, !2095, !DIExpression(), !5487)
    #dbg_value(i32 0, !2096, !DIExpression(), !5487)
  %90 = getelementptr inbounds nuw i8, ptr %89, i64 22
  %91 = load i16, ptr %90, align 2, !dbg !5489
  %92 = icmp eq i16 %91, 0, !dbg !5490
  br i1 %92, label %106, label %93, !dbg !5491

93:                                               ; preds = %87
  %94 = getelementptr inbounds nuw i8, ptr %89, i64 4
  br label %95, !dbg !5491

95:                                               ; preds = %95, %93
  %96 = phi i32 [ 0, %93 ], [ %102, %95 ]
    #dbg_value(i32 %96, !2096, !DIExpression(), !5487)
  %97 = load ptr addrspace(271), ptr %94, align 4, !dbg !5492
  %98 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %97, i32 %96, !dbg !5493
  %99 = addrspacecast ptr addrspace(271) %98 to ptr, !dbg !5494
  %100 = load ptr addrspace(271), ptr %89, align 4, !dbg !5495
  %101 = addrspacecast ptr addrspace(271) %100 to ptr, !dbg !5496
  tail call void @FlashSlot_Draw(ptr noundef %99, ptr noundef null, ptr noundef %101) #14, !dbg !5497
  %102 = add nuw nsw i32 %96, 1, !dbg !5498
    #dbg_value(i32 %102, !2096, !DIExpression(), !5487)
  %103 = load i16, ptr %90, align 2, !dbg !5489
  %104 = zext i16 %103 to i32, !dbg !5499
  %105 = icmp samesign ult i32 %102, %104, !dbg !5500
  br i1 %105, label %95, label %106, !dbg !5501, !llvm.loop !5502

106:                                              ; preds = %95, %81, %87
    #dbg_value(i32 0, !292, !DIExpression(), !5396)
  %107 = icmp sgt i32 %82, 0, !dbg !5505
  br i1 %107, label %108, label %154, !dbg !5507

108:                                              ; preds = %106
  %109 = zext nneg i32 %82 to i64, !dbg !5508
  %110 = and i64 %109, 3, !dbg !5509
  %111 = icmp ult i32 %82, 4, !dbg !5509
  br i1 %111, label %141, label %112, !dbg !5509

112:                                              ; preds = %108
  %113 = and i64 %109, 2147483644, !dbg !5509
  br label %114, !dbg !5509

114:                                              ; preds = %114, %112
  %115 = phi i64 [ 0, %112 ], [ %136, %114 ]
  %116 = phi i64 [ 0, %112 ], [ %137, %114 ]
    #dbg_value(i64 %115, !292, !DIExpression(), !5396)
  %117 = getelementptr inbounds nuw ptr addrspace(271), ptr %5, i64 %115, !dbg !5510
  %118 = load ptr addrspace(271), ptr %117, align 16, !dbg !5511
  %119 = getelementptr inbounds nuw ptr addrspace(271), ptr %4, i64 %115, !dbg !5512
  %120 = load ptr addrspace(271), ptr %119, align 16, !dbg !5512
  store ptr addrspace(271) %118, ptr addrspace(271) %120, align 4, !dbg !5513
  %121 = or disjoint i64 %115, 1, !dbg !5514
    #dbg_value(i64 %121, !292, !DIExpression(), !5396)
  %122 = getelementptr inbounds nuw ptr addrspace(271), ptr %5, i64 %121, !dbg !5510
  %123 = load ptr addrspace(271), ptr %122, align 4, !dbg !5515
  %124 = getelementptr inbounds nuw ptr addrspace(271), ptr %4, i64 %121, !dbg !5512
  %125 = load ptr addrspace(271), ptr %124, align 4, !dbg !5512
  store ptr addrspace(271) %123, ptr addrspace(271) %125, align 4, !dbg !5516
  %126 = or disjoint i64 %115, 2, !dbg !5517
    #dbg_value(i64 %126, !292, !DIExpression(), !5396)
  %127 = getelementptr inbounds nuw ptr addrspace(271), ptr %5, i64 %126, !dbg !5510
  %128 = load ptr addrspace(271), ptr %127, align 8, !dbg !5518
  %129 = getelementptr inbounds nuw ptr addrspace(271), ptr %4, i64 %126, !dbg !5512
  %130 = load ptr addrspace(271), ptr %129, align 8, !dbg !5512
  store ptr addrspace(271) %128, ptr addrspace(271) %130, align 4, !dbg !5519
  %131 = or disjoint i64 %115, 3, !dbg !5520
    #dbg_value(i64 %131, !292, !DIExpression(), !5396)
  %132 = getelementptr inbounds nuw ptr addrspace(271), ptr %5, i64 %131, !dbg !5510
  %133 = load ptr addrspace(271), ptr %132, align 4, !dbg !5521
  %134 = getelementptr inbounds nuw ptr addrspace(271), ptr %4, i64 %131, !dbg !5512
  %135 = load ptr addrspace(271), ptr %134, align 4, !dbg !5512
  store ptr addrspace(271) %133, ptr addrspace(271) %135, align 4, !dbg !5522
  %136 = add nuw nsw i64 %115, 4, !dbg !5523
    #dbg_value(i64 %136, !292, !DIExpression(), !5396)
  %137 = add i64 %116, 4, !dbg !5524
  %138 = icmp eq i64 %137, %113, !dbg !5524
  br i1 %138, label %139, label %114, !dbg !5524, !llvm.loop !5525

139:                                              ; preds = %114
  %140 = icmp eq i64 %110, 0, !dbg !5509
  br i1 %140, label %154, label %141, !dbg !5509

141:                                              ; preds = %139, %108
  %142 = phi i64 [ 0, %108 ], [ %136, %139 ]
  %143 = icmp ne i64 %110, 0, !dbg !5527
  tail call void @llvm.assume(i1 %143), !dbg !5527
  br label %144, !dbg !5527

144:                                              ; preds = %144, %141
  %145 = phi i64 [ %142, %141 ], [ %151, %144 ]
  %146 = phi i64 [ 0, %141 ], [ %152, %144 ]
    #dbg_value(i64 %145, !292, !DIExpression(), !5396)
  %147 = getelementptr inbounds nuw ptr addrspace(271), ptr %5, i64 %145, !dbg !5510
  %148 = load ptr addrspace(271), ptr %147, align 4, !dbg !5528
  %149 = getelementptr inbounds nuw ptr addrspace(271), ptr %4, i64 %145, !dbg !5512
  %150 = load ptr addrspace(271), ptr %149, align 4, !dbg !5512
  store ptr addrspace(271) %148, ptr addrspace(271) %150, align 4, !dbg !5529
  %151 = add nuw nsw i64 %145, 1, !dbg !5530
    #dbg_value(i64 %151, !292, !DIExpression(), !5396)
  %152 = add i64 %146, 1, !dbg !5531
  %153 = icmp eq i64 %152, %110, !dbg !5531
  br i1 %153, label %154, label %144, !dbg !5531, !llvm.loop !5532

154:                                              ; preds = %139, %144, %106
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #12, !dbg !5534
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !5534
    #dbg_value(i32 0, !292, !DIExpression(), !5396)
  %155 = icmp sgt i32 %48, 0, !dbg !5535
  br i1 %155, label %156, label %207, !dbg !5537

156:                                              ; preds = %154
  %157 = zext nneg i32 %48 to i64, !dbg !5538
  %158 = and i64 %157, 3, !dbg !5539
  %159 = icmp ult i32 %48, 4, !dbg !5539
  br i1 %159, label %193, label %160, !dbg !5539

160:                                              ; preds = %156
  %161 = and i64 %157, 2147483644, !dbg !5539
  br label %162, !dbg !5539

162:                                              ; preds = %162, %160
  %163 = phi i64 [ 0, %160 ], [ %188, %162 ]
  %164 = phi i64 [ 0, %160 ], [ %189, %162 ]
    #dbg_value(i64 %163, !292, !DIExpression(), !5396)
  %165 = getelementptr inbounds nuw i32, ptr %3, i64 %163, !dbg !5540
  %166 = load i32, ptr %165, align 16, !dbg !5541
  %167 = getelementptr inbounds nuw ptr addrspace(271), ptr %2, i64 %163, !dbg !5542
  %168 = load ptr addrspace(271), ptr %167, align 16, !dbg !5542
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 68, !dbg !5543
  store i32 %166, ptr addrspace(271) %169, align 4, !dbg !5544
  %170 = or disjoint i64 %163, 1, !dbg !5545
    #dbg_value(i64 %170, !292, !DIExpression(), !5396)
  %171 = getelementptr inbounds nuw i32, ptr %3, i64 %170, !dbg !5540
  %172 = load i32, ptr %171, align 4, !dbg !5546
  %173 = getelementptr inbounds nuw ptr addrspace(271), ptr %2, i64 %170, !dbg !5542
  %174 = load ptr addrspace(271), ptr %173, align 4, !dbg !5542
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 68, !dbg !5543
  store i32 %172, ptr addrspace(271) %175, align 4, !dbg !5547
  %176 = or disjoint i64 %163, 2, !dbg !5548
    #dbg_value(i64 %176, !292, !DIExpression(), !5396)
  %177 = getelementptr inbounds nuw i32, ptr %3, i64 %176, !dbg !5540
  %178 = load i32, ptr %177, align 8, !dbg !5549
  %179 = getelementptr inbounds nuw ptr addrspace(271), ptr %2, i64 %176, !dbg !5542
  %180 = load ptr addrspace(271), ptr %179, align 8, !dbg !5542
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 68, !dbg !5543
  store i32 %178, ptr addrspace(271) %181, align 4, !dbg !5550
  %182 = or disjoint i64 %163, 3, !dbg !5551
    #dbg_value(i64 %182, !292, !DIExpression(), !5396)
  %183 = getelementptr inbounds nuw i32, ptr %3, i64 %182, !dbg !5540
  %184 = load i32, ptr %183, align 4, !dbg !5552
  %185 = getelementptr inbounds nuw ptr addrspace(271), ptr %2, i64 %182, !dbg !5542
  %186 = load ptr addrspace(271), ptr %185, align 4, !dbg !5542
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 68, !dbg !5543
  store i32 %184, ptr addrspace(271) %187, align 4, !dbg !5553
  %188 = add nuw nsw i64 %163, 4, !dbg !5554
    #dbg_value(i64 %188, !292, !DIExpression(), !5396)
  %189 = add i64 %164, 4, !dbg !5555
  %190 = icmp eq i64 %189, %161, !dbg !5555
  br i1 %190, label %191, label %162, !dbg !5555, !llvm.loop !5556

191:                                              ; preds = %162
  %192 = icmp eq i64 %158, 0, !dbg !5539
  br i1 %192, label %207, label %193, !dbg !5539

193:                                              ; preds = %191, %156
  %194 = phi i64 [ 0, %156 ], [ %188, %191 ]
  %195 = icmp ne i64 %158, 0, !dbg !5558
  tail call void @llvm.assume(i1 %195), !dbg !5558
  br label %196, !dbg !5558

196:                                              ; preds = %196, %193
  %197 = phi i64 [ %194, %193 ], [ %204, %196 ]
  %198 = phi i64 [ 0, %193 ], [ %205, %196 ]
    #dbg_value(i64 %197, !292, !DIExpression(), !5396)
  %199 = getelementptr inbounds nuw i32, ptr %3, i64 %197, !dbg !5540
  %200 = load i32, ptr %199, align 4, !dbg !5559
  %201 = getelementptr inbounds nuw ptr addrspace(271), ptr %2, i64 %197, !dbg !5542
  %202 = load ptr addrspace(271), ptr %201, align 4, !dbg !5542
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 68, !dbg !5543
  store i32 %200, ptr addrspace(271) %203, align 4, !dbg !5560
  %204 = add nuw nsw i64 %197, 1, !dbg !5561
    #dbg_value(i64 %204, !292, !DIExpression(), !5396)
  %205 = add i64 %198, 1, !dbg !5562
  %206 = icmp eq i64 %205, %158, !dbg !5562
  br i1 %206, label %207, label %196, !dbg !5562, !llvm.loop !5563

207:                                              ; preds = %191, %196, %154
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !5564
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #12, !dbg !5564
  ret void, !dbg !5565
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_TournamentDraw(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #2 !dbg !5566 {
  %3 = alloca [128 x ptr addrspace(271)], align 16, !DIAssignID !5591
    #dbg_assign(i1 poison, !5572, !DIExpression(), !5591, ptr %3, !DIExpression(), !5592)
  %4 = alloca [128 x %struct.FlashCxform], align 16, !DIAssignID !5593
    #dbg_assign(i1 poison, !5576, !DIExpression(), !5593, ptr %4, !DIExpression(), !5592)
    #dbg_value(ptr %0, !5570, !DIExpression(), !5592)
    #dbg_value(ptr %1, !5571, !DIExpression(), !5592)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #12, !dbg !5594
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #12, !dbg !5595
    #dbg_value(i32 0, !5578, !DIExpression(), !5592)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 36, !dbg !5596
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !5596
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !5597
  br i1 %7, label %121, label %8, !dbg !5598

8:                                                ; preds = %2
    #dbg_value(i32 0, !5578, !DIExpression(), !5592)
    #dbg_value(i32 0, !5579, !DIExpression(), !5592)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !5599
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !5599
  %11 = icmp sgt i32 %10, 0, !dbg !5600
  br i1 %11, label %12, label %121, !dbg !5601

12:                                               ; preds = %8
  %13 = icmp eq ptr %1, null
  br label %14, !dbg !5601

14:                                               ; preds = %12, %114
  %15 = phi ptr addrspace(271) [ %6, %12 ], [ %117, %114 ]
  %16 = phi i32 [ 0, %12 ], [ %115, %114 ]
  %17 = phi i32 [ 0, %12 ], [ %116, %114 ]
    #dbg_value(i32 %16, !5578, !DIExpression(), !5592)
    #dbg_value(i32 %17, !5579, !DIExpression(), !5592)
  %18 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !5602
  %19 = getelementptr inbounds nuw %struct.FlashClip, ptr addrspace(271) %18, i32 %17, !dbg !5603
    #dbg_value(ptr addrspace(271) %19, !5581, !DIExpression(), !5604)
  %20 = tail call i32 @strstr(ptr addrspace(271) noundef %19, ptr noundef nonnull @.str.26) #13, !dbg !5605
  %21 = icmp eq i32 %20, 0, !dbg !5606
  br i1 %21, label %22, label %31, !dbg !5607

22:                                               ; preds = %14
  %23 = tail call i32 @strstr(ptr addrspace(271) noundef %19, ptr noundef nonnull @.str.27) #13, !dbg !5608
  %24 = icmp eq i32 %23, 0, !dbg !5609
  br i1 %24, label %25, label %31, !dbg !5610

25:                                               ; preds = %22
  %26 = tail call i32 @strstr(ptr addrspace(271) noundef %19, ptr noundef nonnull @.str.28) #13, !dbg !5611
  %27 = icmp eq i32 %26, 0, !dbg !5612
  br i1 %27, label %28, label %31, !dbg !5613

28:                                               ; preds = %25
  %29 = tail call i32 @strstr(ptr addrspace(271) noundef %19, ptr noundef nonnull @.str.29) #13, !dbg !5614
  %30 = icmp eq i32 %29, 0, !dbg !5615
  br label %31, !dbg !5616

31:                                               ; preds = %28, %25, %22, %14
  %32 = phi i1 [ false, %25 ], [ false, %22 ], [ false, %14 ], [ %30, %28 ]
    #dbg_value(i32 poison, !5585, !DIExpression(), !5604)
  %33 = tail call i32 @strstr(ptr addrspace(271) noundef %19, ptr noundef nonnull @.str.30) #13, !dbg !5617
  %34 = icmp eq i32 %33, 0, !dbg !5618
  br i1 %34, label %35, label %44, !dbg !5619

35:                                               ; preds = %31
  %36 = tail call i32 @strstr(ptr addrspace(271) noundef %19, ptr noundef nonnull @.str.31) #13, !dbg !5620
  %37 = icmp eq i32 %36, 0, !dbg !5621
  br i1 %37, label %38, label %44, !dbg !5622

38:                                               ; preds = %35
  %39 = tail call i32 @strstr(ptr addrspace(271) noundef %19, ptr noundef nonnull @.str.32) #13, !dbg !5623
  %40 = icmp eq i32 %39, 0, !dbg !5624
  br i1 %40, label %41, label %44, !dbg !5625

41:                                               ; preds = %38
  %42 = tail call i32 @strstr(ptr addrspace(271) noundef %19, ptr noundef nonnull @.str.33) #13, !dbg !5626
  %43 = icmp ne i32 %42, 0, !dbg !5627
  br label %44, !dbg !5628

44:                                               ; preds = %41, %38, %35, %31
  %45 = phi i1 [ true, %38 ], [ true, %35 ], [ true, %31 ], [ %43, %41 ]
    #dbg_value(i1 %45, !5586, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !5604)
  br i1 %13, label %50, label %46, !dbg !5629

46:                                               ; preds = %44
  %47 = addrspacecast ptr addrspace(271) %19 to ptr, !dbg !5630
  %48 = tail call i32 @strcmp(ptr noundef %47, ptr noundef nonnull %1) #13, !dbg !5631
  %49 = icmp eq i32 %48, 0, !dbg !5632
  br label %50

50:                                               ; preds = %46, %44
  %51 = phi i1 [ false, %44 ], [ %49, %46 ], !dbg !5604
    #dbg_value(i1 %51, !5587, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !5604)
  %52 = select i1 %32, i1 true, i1 %45, !dbg !5633
  br i1 %52, label %114, label %53, !dbg !5633

53:                                               ; preds = %50
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 208, !dbg !5635
  %55 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !5635
  %56 = icmp eq ptr addrspace(271) %55, null, !dbg !5636
  br i1 %56, label %114, label %57, !dbg !5637

57:                                               ; preds = %53
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 226
    #dbg_value(i32 %16, !5578, !DIExpression(), !5592)
    #dbg_value(i32 0, !5580, !DIExpression(), !5592)
  %59 = load i16, ptr addrspace(271) %58, align 2, !dbg !5638
  %60 = icmp ne i16 %59, 0, !dbg !5639
  %61 = icmp slt i32 %16, 128, !dbg !5640
  %62 = select i1 %60, i1 %61, i1 false, !dbg !5640
  br i1 %62, label %63, label %114, !dbg !5641

63:                                               ; preds = %57
  %64 = select i1 %51, float 0x3FE3333320000000, float 0x3FE1999980000000
  %65 = select i1 %51, float 0x3FE1999980000000, float 0x3FD6666660000000
  %66 = select i1 %51, float 0x3FC9999980000000, float 5.000000e-01
  %67 = select i1 %51, float 0x3FEC28F5C0000000, float 0x3FE851EB80000000
  %68 = select i1 %51, i16 75, i16 40
  %69 = select i1 %51, i16 50, i16 13
  %70 = select i1 %51, i16 8, i16 25
  br label %71, !dbg !5641

71:                                               ; preds = %63, %106
  %72 = phi i16 [ %59, %63 ], [ %107, %106 ]
  %73 = phi i32 [ %16, %63 ], [ %108, %106 ]
  %74 = phi i32 [ 0, %63 ], [ %109, %106 ]
    #dbg_value(i32 %73, !5578, !DIExpression(), !5592)
    #dbg_value(i32 %74, !5580, !DIExpression(), !5592)
  %75 = load ptr addrspace(271), ptr addrspace(271) %54, align 4, !dbg !5642
  %76 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %75, i32 %74, !dbg !5643
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !5644
    #dbg_value(ptr addrspace(271) %77, !5588, !DIExpression(), !5645)
  %78 = icmp eq ptr addrspace(271) %77, null, !dbg !5646
  br i1 %78, label %106, label %79, !dbg !5648

79:                                               ; preds = %71
  %80 = sext i32 %73 to i64, !dbg !5649
  %81 = getelementptr inbounds ptr addrspace(271), ptr %3, i64 %80, !dbg !5649
  store ptr addrspace(271) %77, ptr %81, align 4, !dbg !5651
  %82 = add nsw i32 %73, 1, !dbg !5652
    #dbg_value(i32 %82, !5578, !DIExpression(), !5592)
  %83 = getelementptr inbounds %struct.FlashCxform, ptr %4, i64 %80, !dbg !5653
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 40, !dbg !5654
  %p32fix.16 = addrspacecast ptr addrspace(271) %84 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(24) %83, ptr noundef nonnull align 4 dereferenceable(24) %p32fix.16, i64 24, i1 false), !dbg !5655
  %85 = load float, ptr addrspace(271) %84, align 4, !dbg !5656
  %86 = fmul float %64, %85, !dbg !5657
  store float %86, ptr addrspace(271) %84, align 4, !dbg !5658
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 44, !dbg !5659
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !5660
  %89 = fmul float %65, %88, !dbg !5661
  store float %89, ptr addrspace(271) %87, align 4, !dbg !5662
  %90 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 48, !dbg !5663
  %91 = load float, ptr addrspace(271) %90, align 4, !dbg !5664
  %92 = fmul float %66, %91, !dbg !5665
  store float %92, ptr addrspace(271) %90, align 4, !dbg !5666
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 52, !dbg !5667
  %94 = load float, ptr addrspace(271) %93, align 4, !dbg !5668
  %95 = fmul float %67, %94, !dbg !5669
  store float %95, ptr addrspace(271) %93, align 4, !dbg !5670
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 56, !dbg !5671
  %97 = load i16, ptr addrspace(271) %96, align 4, !dbg !5672
  %98 = add i16 %97, %68, !dbg !5673
  store i16 %98, ptr addrspace(271) %96, align 4, !dbg !5674
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 58, !dbg !5675
  %100 = load i16, ptr addrspace(271) %99, align 2, !dbg !5676
  %101 = add i16 %100, %69, !dbg !5677
  store i16 %101, ptr addrspace(271) %99, align 2, !dbg !5678
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 60, !dbg !5679
  %103 = load i16, ptr addrspace(271) %102, align 4, !dbg !5680
  %104 = add i16 %103, %70, !dbg !5681
  store i16 %104, ptr addrspace(271) %102, align 4, !dbg !5682
  %105 = load i16, ptr addrspace(271) %58, align 2, !dbg !5638
  br label %106, !dbg !5683

106:                                              ; preds = %79, %71
  %107 = phi i16 [ %105, %79 ], [ %72, %71 ], !dbg !5638
  %108 = phi i32 [ %82, %79 ], [ %73, %71 ], !dbg !5592
    #dbg_value(i32 %108, !5578, !DIExpression(), !5592)
  %109 = add nuw nsw i32 %74, 1, !dbg !5684
    #dbg_value(i32 %109, !5580, !DIExpression(), !5592)
  %110 = zext i16 %107 to i32, !dbg !5685
  %111 = icmp samesign ult i32 %109, %110, !dbg !5686
  %112 = icmp slt i32 %108, 128, !dbg !5687
  %113 = select i1 %111, i1 %112, i1 false, !dbg !5687
  br i1 %113, label %71, label %114, !dbg !5688, !llvm.loop !5689

114:                                              ; preds = %106, %57, %50, %53
  %115 = phi i32 [ %16, %50 ], [ %16, %53 ], [ %16, %57 ], [ %108, %106 ], !dbg !5692
    #dbg_value(i32 %115, !5578, !DIExpression(), !5592)
  %116 = add nuw nsw i32 %17, 1, !dbg !5693
    #dbg_value(i32 %116, !5579, !DIExpression(), !5592)
  %117 = load ptr addrspace(271), ptr %5, align 4, !dbg !5694
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 4, !dbg !5599
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !5599
  %120 = icmp slt i32 %116, %119, !dbg !5695
  br i1 %120, label %14, label %121, !dbg !5696, !llvm.loop !5697

121:                                              ; preds = %114, %8, %2
  %122 = phi i32 [ 0, %2 ], [ 0, %8 ], [ %115, %114 ], !dbg !5692
    #dbg_value(i32 %122, !5578, !DIExpression(), !5592)
    #dbg_value(ptr %0, !4350, !DIExpression(), !5700)
  tail call void @Gfx_AddDefaultEnv() #13, !dbg !5702
  %123 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !5703
  %124 = load i32, ptr %123, align 4, !dbg !5703
  %125 = and i32 %124, 4, !dbg !5704
  %126 = icmp eq i32 %125, 0, !dbg !5705
  br i1 %126, label %127, label %147, !dbg !5706

127:                                              ; preds = %121
  %128 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !5707
  %129 = load ptr addrspace(271), ptr %128, align 4, !dbg !5707
  %130 = addrspacecast ptr addrspace(271) %129 to ptr, !dbg !5708
    #dbg_value(ptr %130, !2094, !DIExpression(), !5709)
    #dbg_value(ptr null, !2095, !DIExpression(), !5709)
    #dbg_value(i32 0, !2096, !DIExpression(), !5709)
  %131 = getelementptr inbounds nuw i8, ptr %130, i64 22
  %132 = load i16, ptr %131, align 2, !dbg !5711
  %133 = icmp eq i16 %132, 0, !dbg !5712
  br i1 %133, label %147, label %134, !dbg !5713

134:                                              ; preds = %127
  %135 = getelementptr inbounds nuw i8, ptr %130, i64 4
  br label %136, !dbg !5713

136:                                              ; preds = %136, %134
  %137 = phi i32 [ 0, %134 ], [ %143, %136 ]
    #dbg_value(i32 %137, !2096, !DIExpression(), !5709)
  %138 = load ptr addrspace(271), ptr %135, align 4, !dbg !5714
  %139 = getelementptr inbounds nuw %struct.FlashSlot, ptr addrspace(271) %138, i32 %137, !dbg !5715
  %140 = addrspacecast ptr addrspace(271) %139 to ptr, !dbg !5716
  %141 = load ptr addrspace(271), ptr %130, align 4, !dbg !5717
  %142 = addrspacecast ptr addrspace(271) %141 to ptr, !dbg !5718
  tail call void @FlashSlot_Draw(ptr noundef %140, ptr noundef null, ptr noundef %142) #14, !dbg !5719
  %143 = add nuw nsw i32 %137, 1, !dbg !5720
    #dbg_value(i32 %143, !2096, !DIExpression(), !5709)
  %144 = load i16, ptr %131, align 2, !dbg !5711
  %145 = zext i16 %144 to i32, !dbg !5721
  %146 = icmp samesign ult i32 %143, %145, !dbg !5722
  br i1 %146, label %136, label %147, !dbg !5723, !llvm.loop !5724

147:                                              ; preds = %136, %121, %127
    #dbg_value(i32 %122, !5579, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !5592)
  %148 = icmp sgt i32 %122, 0, !dbg !5727
  br i1 %148, label %149, label %175, !dbg !5729

149:                                              ; preds = %147
  %150 = zext nneg i32 %122 to i64, !dbg !5730
  %151 = and i64 %150, 1, !dbg !5730
  %152 = icmp eq i64 %151, 0, !dbg !5730
  br i1 %152, label %159, label %153, !dbg !5730

153:                                              ; preds = %149
    #dbg_value(i64 %150, !5579, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !5592)
  %154 = add nsw i64 %150, -1, !dbg !5731
    #dbg_value(i64 %154, !5579, !DIExpression(), !5592)
  %155 = getelementptr inbounds nuw ptr addrspace(271), ptr %3, i64 %154, !dbg !5732
  %156 = load ptr addrspace(271), ptr %155, align 4, !dbg !5732
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 40, !dbg !5733
  %158 = getelementptr inbounds nuw %struct.FlashCxform, ptr %4, i64 %154, !dbg !5734
  %p32fix.17 = addrspacecast ptr addrspace(271) %157 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %p32fix.17, ptr noundef nonnull align 8 dereferenceable(24) %158, i64 24, i1 false), !dbg !5735
    #dbg_value(i64 %154, !5579, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !5592)
  br label %159, !dbg !5730

159:                                              ; preds = %153, %149
  %160 = phi i64 [ %150, %149 ], [ %154, %153 ]
  %161 = icmp eq i32 %122, 1, !dbg !5730
  br i1 %161, label %175, label %162, !dbg !5730

162:                                              ; preds = %159, %162
  %163 = phi i64 [ %169, %162 ], [ %160, %159 ]
    #dbg_value(i64 %163, !5579, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !5592)
  %164 = add nsw i64 %163, -1, !dbg !5736
    #dbg_value(i64 %164, !5579, !DIExpression(), !5592)
  %165 = getelementptr inbounds nuw ptr addrspace(271), ptr %3, i64 %164, !dbg !5732
  %166 = load ptr addrspace(271), ptr %165, align 4, !dbg !5732
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 40, !dbg !5733
  %168 = getelementptr inbounds nuw %struct.FlashCxform, ptr %4, i64 %164, !dbg !5734
  %p32fix.18 = addrspacecast ptr addrspace(271) %167 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %p32fix.18, ptr noundef nonnull align 8 dereferenceable(24) %168, i64 24, i1 false), !dbg !5737
    #dbg_value(i64 %164, !5579, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !5592)
  %169 = add nsw i64 %163, -2, !dbg !5738
    #dbg_value(i64 %169, !5579, !DIExpression(), !5592)
  %170 = getelementptr inbounds nuw ptr addrspace(271), ptr %3, i64 %169, !dbg !5732
  %171 = load ptr addrspace(271), ptr %170, align 4, !dbg !5732
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 40, !dbg !5733
  %173 = getelementptr inbounds nuw %struct.FlashCxform, ptr %4, i64 %169, !dbg !5734
  %p32fix.19 = addrspacecast ptr addrspace(271) %172 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(24) %p32fix.19, ptr noundef nonnull align 8 dereferenceable(24) %173, i64 24, i1 false), !dbg !5739
    #dbg_value(i64 %169, !5579, !DIExpression(DW_OP_constu, 1, DW_OP_minus, DW_OP_stack_value), !5592)
  %174 = icmp sgt i64 %163, 2, !dbg !5740
  br i1 %174, label %162, label %175, !dbg !5741, !llvm.loop !5742

175:                                              ; preds = %159, %162, %147
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #12, !dbg !5744
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #12, !dbg !5744
  ret void, !dbg !5745
}

; Function Attrs: noimplicitfloat
declare !dbg !5746 dso_local i32 @strstr(...) local_unnamed_addr #3

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #10

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #10

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #11

attributes #0 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #8 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #9 = { nofree noimplicitfloat norecurse nosync nounwind memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #10 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #11 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #12 = { nounwind }
attributes #13 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #14 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!203}
!llvm.module.flags = !{!315, !316, !317, !318, !319, !320, !321}
!llvm.ident = !{!322}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(scope: null, file: !2, line: 269, type: !3, isLocal: true, isDefinition: true)
!2 = !DIFile(filename: "src/sys/gfxm_c.c", directory: "/src")
!3 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 32, elements: !5)
!4 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!5 = !{!6}
!6 = !DISubrange(count: 4)
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !2, line: 270, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 40, elements: !10)
!10 = !{!11}
!11 = !DISubrange(count: 5)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !2, line: 272, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 48, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 6)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !2, line: 353, type: !9, isLocal: true, isDefinition: true)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !2, line: 355, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 24, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 3)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !2, line: 357, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 64, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 8)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !2, line: 358, type: !3, isLocal: true, isDefinition: true)
!31 = !DIGlobalVariableExpression(var: !32, expr: !DIExpression())
!32 = distinct !DIGlobalVariable(name: "names", scope: !33, file: !2, line: 1729, type: !310, isLocal: true, isDefinition: true)
!33 = distinct !DISubprogram(name: "Port_ModMenuDrawScene", scope: !2, file: !2, line: 1728, type: !34, scopeLine: 1728, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !283, keyInstructions: true)
!34 = !DISubroutineType(types: !35)
!35 = !{null, !36}
!36 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !37, size: 64)
!37 = !DIDerivedType(tag: DW_TAG_typedef, name: "Flash", file: !38, line: 172, baseType: !39)
!38 = !DIFile(filename: "include/sys/gfxm_c.h", directory: "/src")
!39 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Flash", file: !38, line: 161, size: 352, elements: !40)
!40 = !{!41, !46, !82, !83, !84, !85, !86, !90, !186, !196}
!41 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !39, file: !38, line: 162, baseType: !42, size: 32)
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !44, line: 14, baseType: !45)
!44 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!45 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !39, file: !38, line: 163, baseType: !47, size: 32, offset: 32)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 32)
!48 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 32)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashTex", file: !38, line: 40, baseType: !50)
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashTex", file: !38, line: 38, size: 512, elements: !51)
!51 = !{!52}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "ent", scope: !50, file: !38, line: 39, baseType: !53, size: 512)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 512, elements: !80)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexEntry", file: !55, line: 44, baseType: !56)
!55 = !DIFile(filename: "include/sys/gfxm_b_b.h", directory: "/src")
!56 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexEntry", file: !55, line: 29, size: 512, elements: !57)
!57 = !{!58, !61, !62, !65, !66, !67, !68, !69, !70, !71, !72, !74, !77, !79}
!58 = !DIDerivedType(tag: DW_TAG_member, name: "pixOfs", scope: !56, file: !55, line: 30, baseType: !59, size: 32)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !44, line: 18, baseType: !60)
!60 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "clutOfs", scope: !56, file: !55, line: 31, baseType: !59, size: 32, offset: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "pixSize", scope: !56, file: !55, line: 32, baseType: !63, size: 32, offset: 64)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !44, line: 17, baseType: !64)
!64 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "clutSize", scope: !56, file: !55, line: 33, baseType: !63, size: 32, offset: 96)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "tbpStep", scope: !56, file: !55, line: 34, baseType: !63, size: 32, offset: 128)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "cbpStep", scope: !56, file: !55, line: 35, baseType: !63, size: 32, offset: 160)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "pixBlt", scope: !56, file: !55, line: 36, baseType: !59, size: 32, offset: 192)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "clutBlt", scope: !56, file: !55, line: 37, baseType: !59, size: 32, offset: 224)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "tbpOfs", scope: !56, file: !55, line: 38, baseType: !63, size: 32, offset: 256)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "cbpOfs", scope: !56, file: !55, line: 39, baseType: !63, size: 32, offset: 288)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !56, file: !55, line: 40, baseType: !73, size: 64, offset: 320)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 64, elements: !27)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !56, file: !55, line: 41, baseType: !75, size: 64, offset: 384)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !44, line: 20, baseType: !76)
!76 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "pix", scope: !56, file: !55, line: 42, baseType: !78, size: 32, offset: 448)
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!79 = !DIDerivedType(tag: DW_TAG_member, name: "clut", scope: !56, file: !55, line: 43, baseType: !78, size: 32, offset: 480)
!80 = !{!81}
!81 = !DISubrange(count: 1)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !39, file: !38, line: 164, baseType: !59, size: 32, offset: 64)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !39, file: !38, line: 165, baseType: !59, size: 32, offset: 96)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !39, file: !38, line: 166, baseType: !59, size: 32, offset: 128)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "speed", scope: !39, file: !38, line: 167, baseType: !63, size: 32, offset: 160)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "ofs", scope: !39, file: !38, line: 168, baseType: !87, size: 64, offset: 192)
!87 = !DICompositeType(tag: DW_TAG_array_type, baseType: !63, size: 64, elements: !88)
!88 = !{!89}
!89 = !DISubrange(count: 2)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "root", scope: !39, file: !38, line: 169, baseType: !91, size: 32, offset: 256)
!91 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 32)
!92 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashTl", file: !38, line: 85, baseType: !93)
!93 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashTl", file: !38, line: 76, size: 192, elements: !94)
!94 = !{!95, !97, !180, !181, !182, !183, !184, !185}
!95 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !93, file: !38, line: 77, baseType: !96, size: 32)
!96 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !39, size: 32)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "slots", scope: !93, file: !38, line: 78, baseType: !98, size: 32, offset: 32)
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 32)
!99 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashSlot", file: !38, line: 66, baseType: !100)
!100 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashSlot", file: !38, line: 63, size: 64, elements: !101)
!101 = !{!102, !132}
!102 = !DIDerivedType(tag: DW_TAG_member, name: "shape", scope: !100, file: !38, line: 64, baseType: !103, size: 32)
!103 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 32)
!104 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashShape", file: !38, line: 54, baseType: !105)
!105 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashShape", file: !38, line: 49, size: 512, elements: !106)
!106 = !{!107, !110, !111, !122}
!107 = !DIDerivedType(tag: DW_TAG_member, name: "used", scope: !105, file: !38, line: 50, baseType: !108, size: 16)
!108 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !44, line: 16, baseType: !109)
!109 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!110 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !105, file: !38, line: 51, baseType: !108, size: 16, offset: 16)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !105, file: !38, line: 52, baseType: !112, size: 288, offset: 32)
!112 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashMtx", file: !113, line: 23, baseType: !114)
!113 = !DIFile(filename: "include/sys/gfxm_b_c.h", directory: "/src")
!114 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashMtx", file: !113, line: 21, size: 288, elements: !115)
!115 = !{!116}
!116 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !114, file: !113, line: 22, baseType: !117, size: 288)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 288, elements: !120)
!118 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !44, line: 21, baseType: !119)
!119 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!120 = !{!121}
!121 = !DISubrange(count: 9)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "cx", scope: !105, file: !38, line: 53, baseType: !123, size: 192, offset: 320)
!123 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashCxform", file: !38, line: 46, baseType: !124)
!124 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashCxform", file: !38, line: 43, size: 192, elements: !125)
!125 = !{!126, !128}
!126 = !DIDerivedType(tag: DW_TAG_member, name: "mul", scope: !124, file: !38, line: 44, baseType: !127, size: 128)
!127 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 128, elements: !5)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "add", scope: !124, file: !38, line: 45, baseType: !129, size: 64, offset: 128)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !130, size: 64, elements: !5)
!130 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !44, line: 15, baseType: !131)
!131 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "clip", scope: !100, file: !38, line: 65, baseType: !133, size: 32, offset: 32)
!133 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !134, size: 32)
!134 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashClip", file: !38, line: 132, size: 1824, elements: !135)
!135 = !{!136, !140, !141, !142, !143, !165, !170, !171, !172, !173, !178, !179}
!136 = !DIDerivedType(tag: DW_TAG_member, name: "name", scope: !134, file: !38, line: 133, baseType: !137, size: 512)
!137 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 512, elements: !138)
!138 = !{!139}
!139 = !DISubrange(count: 64)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !134, file: !38, line: 134, baseType: !108, size: 16, offset: 512)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !134, file: !38, line: 135, baseType: !108, size: 16, offset: 528)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !134, file: !38, line: 136, baseType: !59, size: 32, offset: 544)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "prop", scope: !134, file: !38, line: 137, baseType: !144, size: 864, offset: 576)
!144 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashProp", file: !38, line: 124, baseType: !145)
!145 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashProp", file: !38, line: 113, size: 864, elements: !146)
!146 = !{!147, !148, !149, !150, !151, !152, !153, !154, !163, !164}
!147 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !145, file: !38, line: 114, baseType: !59, size: 32)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !145, file: !38, line: 115, baseType: !118, size: 32, offset: 32)
!149 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !145, file: !38, line: 116, baseType: !118, size: 32, offset: 64)
!150 = !DIDerivedType(tag: DW_TAG_member, name: "alpha", scope: !145, file: !38, line: 117, baseType: !118, size: 32, offset: 96)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "scaleX", scope: !145, file: !38, line: 118, baseType: !118, size: 32, offset: 128)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "scaleY", scope: !145, file: !38, line: 119, baseType: !118, size: 32, offset: 160)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !145, file: !38, line: 120, baseType: !118, size: 32, offset: 192)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !145, file: !38, line: 121, baseType: !155, size: 160, offset: 224)
!155 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashUv", file: !38, line: 110, baseType: !156)
!156 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashUv", file: !38, line: 104, size: 160, elements: !157)
!157 = !{!158, !159, !160, !161, !162}
!158 = !DIDerivedType(tag: DW_TAG_member, name: "u0", scope: !156, file: !38, line: 105, baseType: !63, size: 32)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "v0", scope: !156, file: !38, line: 106, baseType: !63, size: 32, offset: 32)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "u1", scope: !156, file: !38, line: 107, baseType: !63, size: 32, offset: 64)
!161 = !DIDerivedType(tag: DW_TAG_member, name: "v1", scope: !156, file: !38, line: 108, baseType: !63, size: 32, offset: 96)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !156, file: !38, line: 109, baseType: !63, size: 32, offset: 128)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !145, file: !38, line: 122, baseType: !112, size: 288, offset: 384)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "cx", scope: !145, file: !38, line: 123, baseType: !123, size: 192, offset: 672)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "preDraw", scope: !134, file: !38, line: 138, baseType: !166, size: 32, offset: 1440)
!166 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !167, size: 32)
!167 = !DISubroutineType(types: !168)
!168 = !{null, !169}
!169 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "postDraw", scope: !134, file: !38, line: 139, baseType: !166, size: 32, offset: 1472)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "preArg", scope: !134, file: !38, line: 140, baseType: !78, size: 32, offset: 1504)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "postArg", scope: !134, file: !38, line: 141, baseType: !78, size: 32, offset: 1536)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "drawOver", scope: !134, file: !38, line: 142, baseType: !174, size: 32, offset: 1568)
!174 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !175, size: 32)
!175 = !DISubroutineType(types: !176)
!176 = !{null, !169, !177}
!177 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !144, size: 64)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "overArg", scope: !134, file: !38, line: 143, baseType: !78, size: 32, offset: 1600)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "tl", scope: !134, file: !38, line: 144, baseType: !92, size: 192, offset: 1632)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !93, file: !38, line: 79, baseType: !42, size: 32, offset: 64)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !93, file: !38, line: 80, baseType: !59, size: 32, offset: 96)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !93, file: !38, line: 81, baseType: !59, size: 32, offset: 128)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !93, file: !38, line: 82, baseType: !43, size: 8, offset: 160)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !93, file: !38, line: 83, baseType: !43, size: 8, offset: 168)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "depths", scope: !93, file: !38, line: 84, baseType: !108, size: 16, offset: 176)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "clips", scope: !39, file: !38, line: 170, baseType: !187, size: 32, offset: 288)
!187 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !188, size: 32)
!188 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashClipList", file: !38, line: 152, baseType: !189)
!189 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashClipList", file: !38, line: 148, size: 96, elements: !190)
!190 = !{!191, !194, !195}
!191 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !189, file: !38, line: 149, baseType: !192, size: 32)
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !193, size: 32)
!193 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashClip", file: !38, line: 145, baseType: !134)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !189, file: !38, line: 150, baseType: !59, size: 32, offset: 32)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "depths", scope: !189, file: !38, line: 151, baseType: !59, size: 32, offset: 64)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "shapes", scope: !39, file: !38, line: 171, baseType: !197, size: 32, offset: 320)
!197 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !198, size: 32)
!198 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashShapePool", file: !38, line: 60, baseType: !199)
!199 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashShapePool", file: !38, line: 57, size: 64, elements: !200)
!200 = !{!201, !202}
!201 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !199, file: !38, line: 58, baseType: !103, size: 32)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !199, file: !38, line: 59, baseType: !59, size: 32, offset: 32)
!203 = distinct !DICompileUnit(language: DW_LANG_C89, file: !204, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !205, globals: !209, splitDebugInlining: false, nameTableKind: None)
!204 = !DIFile(filename: "/src/src/sys/gfxm_c.c", directory: "/src")
!205 = !{!130, !43, !166, !174, !206, !59, !75, !207, !63, !118}
!206 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !54, size: 32)
!207 = !DIDerivedType(tag: DW_TAG_typedef, name: "s64", file: !44, line: 19, baseType: !208)
!208 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!209 = !{!0, !7, !12, !17, !19, !24, !29, !210, !215, !217, !219, !221, !223, !225, !227, !232, !237, !242, !245, !247, !252, !254, !256, !258, !260, !262, !31, !264, !266, !271, !273, !275, !277, !279, !281}
!210 = !DIGlobalVariableExpression(var: !211, expr: !DIExpression())
!211 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1730, type: !212, isLocal: true, isDefinition: true)
!212 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !213)
!213 = !{!214}
!214 = !DISubrange(count: 16)
!215 = !DIGlobalVariableExpression(var: !216, expr: !DIExpression())
!216 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1730, type: !212, isLocal: true, isDefinition: true)
!217 = !DIGlobalVariableExpression(var: !218, expr: !DIExpression())
!218 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1730, type: !212, isLocal: true, isDefinition: true)
!219 = !DIGlobalVariableExpression(var: !220, expr: !DIExpression())
!220 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1730, type: !212, isLocal: true, isDefinition: true)
!221 = !DIGlobalVariableExpression(var: !222, expr: !DIExpression())
!222 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1731, type: !212, isLocal: true, isDefinition: true)
!223 = !DIGlobalVariableExpression(var: !224, expr: !DIExpression())
!224 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1731, type: !212, isLocal: true, isDefinition: true)
!225 = !DIGlobalVariableExpression(var: !226, expr: !DIExpression())
!226 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1731, type: !212, isLocal: true, isDefinition: true)
!227 = !DIGlobalVariableExpression(var: !228, expr: !DIExpression())
!228 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1732, type: !229, isLocal: true, isDefinition: true)
!229 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 160, elements: !230)
!230 = !{!231}
!231 = !DISubrange(count: 20)
!232 = !DIGlobalVariableExpression(var: !233, expr: !DIExpression())
!233 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1732, type: !234, isLocal: true, isDefinition: true)
!234 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 176, elements: !235)
!235 = !{!236}
!236 = !DISubrange(count: 22)
!237 = !DIGlobalVariableExpression(var: !238, expr: !DIExpression())
!238 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1732, type: !239, isLocal: true, isDefinition: true)
!239 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 112, elements: !240)
!240 = !{!241}
!241 = !DISubrange(count: 14)
!242 = !DIGlobalVariableExpression(var: !243, expr: !DIExpression())
!243 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1732, type: !244, isLocal: true, isDefinition: true)
!244 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 72, elements: !120)
!245 = !DIGlobalVariableExpression(var: !246, expr: !DIExpression())
!246 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1733, type: !239, isLocal: true, isDefinition: true)
!247 = !DIGlobalVariableExpression(var: !248, expr: !DIExpression())
!248 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1733, type: !249, isLocal: true, isDefinition: true)
!249 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 104, elements: !250)
!250 = !{!251}
!251 = !DISubrange(count: 13)
!252 = !DIGlobalVariableExpression(var: !253, expr: !DIExpression())
!253 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1733, type: !249, isLocal: true, isDefinition: true)
!254 = !DIGlobalVariableExpression(var: !255, expr: !DIExpression())
!255 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1733, type: !249, isLocal: true, isDefinition: true)
!256 = !DIGlobalVariableExpression(var: !257, expr: !DIExpression())
!257 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1734, type: !249, isLocal: true, isDefinition: true)
!258 = !DIGlobalVariableExpression(var: !259, expr: !DIExpression())
!259 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1734, type: !249, isLocal: true, isDefinition: true)
!260 = !DIGlobalVariableExpression(var: !261, expr: !DIExpression())
!261 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1734, type: !249, isLocal: true, isDefinition: true)
!262 = !DIGlobalVariableExpression(var: !263, expr: !DIExpression())
!263 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1734, type: !249, isLocal: true, isDefinition: true)
!264 = !DIGlobalVariableExpression(var: !265, expr: !DIExpression())
!265 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1774, type: !14, isLocal: true, isDefinition: true)
!266 = !DIGlobalVariableExpression(var: !267, expr: !DIExpression())
!267 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1774, type: !268, isLocal: true, isDefinition: true)
!268 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 56, elements: !269)
!269 = !{!270}
!270 = !DISubrange(count: 7)
!271 = !DIGlobalVariableExpression(var: !272, expr: !DIExpression())
!272 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1775, type: !9, isLocal: true, isDefinition: true)
!273 = !DIGlobalVariableExpression(var: !274, expr: !DIExpression())
!274 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1775, type: !268, isLocal: true, isDefinition: true)
!275 = !DIGlobalVariableExpression(var: !276, expr: !DIExpression())
!276 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1776, type: !9, isLocal: true, isDefinition: true)
!277 = !DIGlobalVariableExpression(var: !278, expr: !DIExpression())
!278 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1776, type: !9, isLocal: true, isDefinition: true)
!279 = !DIGlobalVariableExpression(var: !280, expr: !DIExpression())
!280 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1777, type: !9, isLocal: true, isDefinition: true)
!281 = !DIGlobalVariableExpression(var: !282, expr: !DIExpression())
!282 = distinct !DIGlobalVariable(scope: null, file: !2, line: 1777, type: !14, isLocal: true, isDefinition: true)
!283 = !{!284, !285, !289, !291, !292, !293, !294, !299, !302, !304, !305}
!284 = !DILocalVariable(name: "flash", arg: 1, scope: !33, file: !2, line: 1728, type: !36)
!285 = !DILocalVariable(name: "saved", scope: !33, file: !2, line: 1736, type: !286)
!286 = !DICompositeType(tag: DW_TAG_array_type, baseType: !192, size: 1024, elements: !287)
!287 = !{!288}
!288 = !DISubrange(count: 32)
!289 = !DILocalVariable(name: "flags", scope: !33, file: !2, line: 1736, type: !290)
!290 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 1024, elements: !287)
!291 = !DILocalVariable(name: "n", scope: !33, file: !2, line: 1736, type: !63)
!292 = !DILocalVariable(name: "i", scope: !33, file: !2, line: 1736, type: !63)
!293 = !DILocalVariable(name: "j", scope: !33, file: !2, line: 1736, type: !63)
!294 = !DILocalVariable(name: "clip", scope: !295, file: !2, line: 1739, type: !192)
!295 = distinct !DILexicalBlock(scope: !296, file: !2, line: 1738, column: 60)
!296 = distinct !DILexicalBlock(scope: !297, file: !2, line: 1738, column: 9)
!297 = distinct !DILexicalBlock(scope: !298, file: !2, line: 1737, column: 28)
!298 = distinct !DILexicalBlock(scope: !33, file: !2, line: 1737, column: 9)
!299 = !DILocalVariable(name: "slots", scope: !300, file: !2, line: 1751, type: !301)
!300 = distinct !DILexicalBlock(scope: !33, file: !2, line: 1750, column: 5)
!301 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 2048, elements: !138)
!302 = !DILocalVariable(name: "shapes", scope: !300, file: !2, line: 1751, type: !303)
!303 = !DICompositeType(tag: DW_TAG_array_type, baseType: !103, size: 2048, elements: !138)
!304 = !DILocalVariable(name: "count", scope: !300, file: !2, line: 1751, type: !63)
!305 = !DILocalVariable(name: "slot", scope: !306, file: !2, line: 1754, type: !98)
!306 = distinct !DILexicalBlock(scope: !307, file: !2, line: 1753, column: 56)
!307 = distinct !DILexicalBlock(scope: !308, file: !2, line: 1753, column: 13)
!308 = distinct !DILexicalBlock(scope: !309, file: !2, line: 1752, column: 31)
!309 = distinct !DILexicalBlock(scope: !300, file: !2, line: 1752, column: 13)
!310 = !DICompositeType(tag: DW_TAG_array_type, baseType: !311, size: 608, elements: !313)
!311 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !312, size: 32)
!312 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !4)
!313 = !{!314}
!314 = !DISubrange(count: 19)
!315 = !{i32 7, !"Dwarf Version", i32 4}
!316 = !{i32 2, !"Debug Info Version", i32 3}
!317 = !{i32 1, !"wchar_size", i32 2}
!318 = !{i32 8, !"PIC Level", i32 2}
!319 = !{i32 7, !"uwtable", i32 2}
!320 = !{i32 1, !"MaxTLSAlign", i32 65536}
!321 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!322 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!323 = distinct !DISubprogram(name: "Flash_CxformIdentity", scope: !2, file: !2, line: 32, type: !324, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !327, keyInstructions: true)
!324 = !DISubroutineType(types: !325)
!325 = !{null, !326}
!326 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !123, size: 64)
!327 = !{!328, !329}
!328 = !DILocalVariable(name: "cx", arg: 1, scope: !323, file: !2, line: 32, type: !326)
!329 = !DILocalVariable(name: "i", scope: !323, file: !2, line: 33, type: !63)
!330 = !DILocation(line: 0, scope: !323)
!331 = !DILocation(line: 36, column: 20, scope: !332, atomGroup: 4, atomRank: 1)
!332 = distinct !DILexicalBlock(scope: !333, file: !2, line: 35, column: 29)
!333 = distinct !DILexicalBlock(scope: !323, file: !2, line: 35, column: 5)
!334 = !DILocation(line: 37, column: 20, scope: !332, atomGroup: 5, atomRank: 1)
!335 = !DILocation(line: 36, column: 9, scope: !332)
!336 = !DILocation(line: 36, column: 20, scope: !332, atomGroup: 82, atomRank: 1)
!337 = !DILocation(line: 37, column: 9, scope: !332)
!338 = !DILocation(line: 37, column: 20, scope: !332, atomGroup: 83, atomRank: 1)
!339 = !DILocation(line: 36, column: 20, scope: !332, atomGroup: 87, atomRank: 1)
!340 = !DILocation(line: 37, column: 20, scope: !332, atomGroup: 88, atomRank: 1)
!341 = !DILocation(line: 36, column: 20, scope: !332, atomGroup: 92, atomRank: 1)
!342 = !DILocation(line: 37, column: 20, scope: !332, atomGroup: 93, atomRank: 1)
!343 = !DILocation(line: 39, column: 1, scope: !323, atomGroup: 8, atomRank: 1)
!344 = distinct !DISubprogram(name: "Flash_ReadCxform", scope: !2, file: !2, line: 43, type: !345, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !349, keyInstructions: true)
!345 = !DISubroutineType(types: !346)
!346 = !{null, !347, !326, !348}
!347 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!348 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 64)
!349 = !{!350, !351, !352, !353, !354, !355, !356}
!350 = !DILocalVariable(name: "data", arg: 1, scope: !344, file: !2, line: 43, type: !347)
!351 = !DILocalVariable(name: "cx", arg: 2, scope: !344, file: !2, line: 43, type: !326)
!352 = !DILocalVariable(name: "ofs", arg: 3, scope: !344, file: !2, line: 43, type: !348)
!353 = !DILocalVariable(name: "bitPos", scope: !344, file: !2, line: 44, type: !59)
!354 = !DILocalVariable(name: "flags", scope: !344, file: !2, line: 45, type: !43)
!355 = !DILocalVariable(name: "bits", scope: !344, file: !2, line: 46, type: !43)
!356 = !DILocalVariable(name: "i", scope: !344, file: !2, line: 47, type: !59)
!357 = distinct !DIAssignID()
!358 = !DILocation(line: 0, scope: !344)
!359 = !DILocation(line: 44, column: 5, scope: !344)
!360 = !DILocation(line: 44, column: 9, scope: !344, atomGroup: 1, atomRank: 1)
!361 = distinct !DIAssignID()
!362 = !DILocation(line: 0, scope: !323, inlinedAt: !363)
!363 = distinct !DILocation(line: 49, column: 5, scope: !344)
!364 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !363, atomGroup: 4, atomRank: 1)
!365 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !363, atomGroup: 5, atomRank: 1)
!366 = !DILocation(line: 36, column: 9, scope: !332, inlinedAt: !363)
!367 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !363, atomGroup: 82, atomRank: 1)
!368 = !DILocation(line: 37, column: 9, scope: !332, inlinedAt: !363)
!369 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !363, atomGroup: 83, atomRank: 1)
!370 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !363, atomGroup: 87, atomRank: 1)
!371 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !363, atomGroup: 88, atomRank: 1)
!372 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !363, atomGroup: 92, atomRank: 1)
!373 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !363, atomGroup: 93, atomRank: 1)
!374 = !DILocation(line: 50, column: 18, scope: !344)
!375 = !DILocation(line: 50, column: 13, scope: !344)
!376 = !DILocation(line: 50, column: 13, scope: !344, atomGroup: 2, atomRank: 2)
!377 = !DILocation(line: 51, column: 10, scope: !344, atomGroup: 3, atomRank: 2)
!378 = !DILocation(line: 51, column: 10, scope: !344, atomGroup: 3, atomRank: 1)
!379 = !DILocation(line: 52, column: 9, scope: !380)
!380 = distinct !DILexicalBlock(scope: !344, file: !2, line: 52, column: 9)
!381 = !DILocation(line: 52, column: 15, scope: !380, atomGroup: 4, atomRank: 2)
!382 = !DILocation(line: 52, column: 15, scope: !380, atomGroup: 4, atomRank: 1)
!383 = !DILocation(line: 53, column: 36, scope: !384)
!384 = distinct !DILexicalBlock(scope: !380, file: !2, line: 52, column: 21)
!385 = !DILocation(line: 53, column: 16, scope: !384, atomGroup: 5, atomRank: 3)
!386 = !DILocation(line: 53, column: 16, scope: !384, atomGroup: 5, atomRank: 2)
!387 = !DILocation(line: 54, column: 19, scope: !388)
!388 = distinct !DILexicalBlock(scope: !384, file: !2, line: 54, column: 13)
!389 = !DILocation(line: 54, column: 19, scope: !388, atomGroup: 6, atomRank: 2)
!390 = !DILocation(line: 54, column: 19, scope: !388, atomGroup: 6, atomRank: 1)
!391 = !DILocation(line: 56, column: 34, scope: !392, atomGroup: 10, atomRank: 2)
!392 = distinct !DILexicalBlock(scope: !393, file: !2, line: 56, column: 21)
!393 = distinct !DILexicalBlock(scope: !394, file: !2, line: 55, column: 37)
!394 = distinct !DILexicalBlock(scope: !395, file: !2, line: 55, column: 13)
!395 = distinct !DILexicalBlock(scope: !388, file: !2, line: 54, column: 26)
!396 = !DILocation(line: 56, column: 34, scope: !392, atomGroup: 10, atomRank: 1)
!397 = !DILocation(line: 57, column: 62, scope: !398)
!398 = distinct !DILexicalBlock(scope: !392, file: !2, line: 56, column: 39)
!399 = !DILocation(line: 57, column: 60, scope: !398)
!400 = !DILocation(line: 57, column: 39, scope: !398)
!401 = !DILocation(line: 57, column: 34, scope: !398)
!402 = !DILocation(line: 57, column: 83, scope: !398, atomGroup: 11, atomRank: 2)
!403 = !DILocation(line: 57, column: 32, scope: !398, atomGroup: 11, atomRank: 1)
!404 = !DILocation(line: 58, column: 17, scope: !398)
!405 = !DILocation(line: 56, column: 34, scope: !392, atomGroup: 101, atomRank: 2)
!406 = !DILocation(line: 56, column: 34, scope: !392, atomGroup: 101, atomRank: 1)
!407 = !DILocation(line: 57, column: 83, scope: !398, atomGroup: 102, atomRank: 2)
!408 = !DILocation(line: 57, column: 32, scope: !398, atomGroup: 102, atomRank: 1)
!409 = !DILocation(line: 56, column: 34, scope: !392, atomGroup: 106, atomRank: 2)
!410 = !DILocation(line: 56, column: 34, scope: !392, atomGroup: 106, atomRank: 1)
!411 = !DILocation(line: 57, column: 83, scope: !398, atomGroup: 107, atomRank: 2)
!412 = !DILocation(line: 57, column: 32, scope: !398, atomGroup: 107, atomRank: 1)
!413 = !DILocation(line: 56, column: 34, scope: !392, atomGroup: 111, atomRank: 2)
!414 = !DILocation(line: 56, column: 34, scope: !392, atomGroup: 111, atomRank: 1)
!415 = !DILocation(line: 57, column: 83, scope: !398, atomGroup: 112, atomRank: 2)
!416 = !DILocation(line: 57, column: 32, scope: !398, atomGroup: 112, atomRank: 1)
!417 = !DILocation(line: 61, column: 19, scope: !418, atomGroup: 14, atomRank: 2)
!418 = distinct !DILexicalBlock(scope: !384, file: !2, line: 61, column: 13)
!419 = !DILocation(line: 61, column: 19, scope: !418, atomGroup: 14, atomRank: 1)
!420 = !DILocation(line: 63, column: 27, scope: !421)
!421 = distinct !DILexicalBlock(scope: !422, file: !2, line: 63, column: 21)
!422 = distinct !DILexicalBlock(scope: !423, file: !2, line: 62, column: 37)
!423 = distinct !DILexicalBlock(scope: !424, file: !2, line: 62, column: 13)
!424 = distinct !DILexicalBlock(scope: !418, file: !2, line: 61, column: 27)
!425 = !DILocation(line: 63, column: 27, scope: !421, atomGroup: 18, atomRank: 2)
!426 = !DILocation(line: 63, column: 27, scope: !421, atomGroup: 18, atomRank: 1)
!427 = !DILocation(line: 64, column: 57, scope: !428)
!428 = distinct !DILexicalBlock(scope: !421, file: !2, line: 63, column: 43)
!429 = !DILocation(line: 64, column: 55, scope: !428)
!430 = !DILocation(line: 64, column: 34, scope: !428, atomGroup: 19, atomRank: 3)
!431 = !DILocation(line: 64, column: 34, scope: !428, atomGroup: 19, atomRank: 2)
!432 = !DILocation(line: 64, column: 32, scope: !428, atomGroup: 19, atomRank: 1)
!433 = !DILocation(line: 65, column: 17, scope: !428)
!434 = !DILocation(line: 63, column: 27, scope: !421, atomGroup: 116, atomRank: 2)
!435 = !DILocation(line: 63, column: 27, scope: !421, atomGroup: 116, atomRank: 1)
!436 = !DILocation(line: 64, column: 34, scope: !428, atomGroup: 117, atomRank: 3)
!437 = !DILocation(line: 64, column: 34, scope: !428, atomGroup: 117, atomRank: 2)
!438 = !DILocation(line: 64, column: 21, scope: !428)
!439 = !DILocation(line: 64, column: 32, scope: !428, atomGroup: 117, atomRank: 1)
!440 = !DILocation(line: 63, column: 27, scope: !421, atomGroup: 121, atomRank: 2)
!441 = !DILocation(line: 63, column: 27, scope: !421, atomGroup: 121, atomRank: 1)
!442 = !DILocation(line: 64, column: 34, scope: !428, atomGroup: 122, atomRank: 3)
!443 = !DILocation(line: 64, column: 34, scope: !428, atomGroup: 122, atomRank: 2)
!444 = !DILocation(line: 64, column: 32, scope: !428, atomGroup: 122, atomRank: 1)
!445 = !DILocation(line: 63, column: 27, scope: !421, atomGroup: 126, atomRank: 2)
!446 = !DILocation(line: 63, column: 27, scope: !421, atomGroup: 126, atomRank: 1)
!447 = !DILocation(line: 64, column: 34, scope: !428, atomGroup: 127, atomRank: 3)
!448 = !DILocation(line: 64, column: 34, scope: !428, atomGroup: 127, atomRank: 2)
!449 = !DILocation(line: 64, column: 32, scope: !428, atomGroup: 127, atomRank: 1)
!450 = !DILocation(line: 69, column: 13, scope: !344)
!451 = !DILocation(line: 69, column: 20, scope: !344)
!452 = !DILocation(line: 69, column: 10, scope: !344)
!453 = !DILocation(line: 69, column: 10, scope: !344, atomGroup: 22, atomRank: 2)
!454 = !DILocation(line: 70, column: 16, scope: !455)
!455 = distinct !DILexicalBlock(scope: !344, file: !2, line: 70, column: 9)
!456 = !DILocation(line: 70, column: 16, scope: !455, atomGroup: 23, atomRank: 2)
!457 = !DILocation(line: 70, column: 16, scope: !455, atomGroup: 23, atomRank: 1)
!458 = !DILocation(line: 73, column: 1, scope: !344)
!459 = !DILocation(line: 73, column: 1, scope: !344, atomGroup: 25, atomRank: 1)
!460 = !DISubprogram(name: "Flash_ReadBits", scope: !113, file: !113, line: 33, type: !461, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!461 = !DISubroutineType(types: !462)
!462 = !{!59, !347, !463, !43}
!463 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 64)
!464 = !DISubprogram(name: "Flash_ReadSBits", scope: !113, file: !113, line: 34, type: !465, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!465 = !DISubroutineType(types: !466)
!466 = !{!63, !347, !463, !43}
!467 = distinct !DISubprogram(name: "FlashTl_RunFrame", scope: !2, file: !2, line: 77, type: !468, scopeLine: 77, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !471, keyInstructions: true)
!468 = !DISubroutineType(types: !469)
!469 = !{null, !470, !347}
!470 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !92, size: 64)
!471 = !{!472, !473, !474, !475, !476, !477}
!472 = !DILocalVariable(name: "tl", arg: 1, scope: !467, file: !2, line: 77, type: !470)
!473 = !DILocalVariable(name: "frame", arg: 2, scope: !467, file: !2, line: 77, type: !347)
!474 = !DILocalVariable(name: "size", scope: !467, file: !2, line: 78, type: !108)
!475 = !DILocalVariable(name: "code", scope: !467, file: !2, line: 79, type: !108)
!476 = !DILocalVariable(name: "ofs", scope: !467, file: !2, line: 80, type: !63)
!477 = !DILabel(scope: !478, name: "end", file: !2, line: 93, column: 5)
!478 = distinct !DILexicalBlock(scope: !479, file: !2, line: 92, column: 20)
!479 = distinct !DILexicalBlock(scope: !467, file: !2, line: 92, column: 9)
!480 = distinct !DIAssignID()
!481 = distinct !DIAssignID()
!482 = !DILocation(line: 0, scope: !467)
!483 = distinct !DIAssignID()
!484 = distinct !DIAssignID()
!485 = !DILocation(line: 78, column: 5, scope: !467)
!486 = !DILocation(line: 79, column: 5, scope: !467)
!487 = !DILocation(line: 80, column: 5, scope: !467)
!488 = distinct !DIAssignID()
!489 = !DILocation(line: 83, column: 10, scope: !467, atomGroup: 2, atomRank: 1)
!490 = distinct !DIAssignID()
!491 = !DILocation(line: 84, column: 10, scope: !467, atomGroup: 3, atomRank: 1)
!492 = distinct !DIAssignID()
!493 = !DILocation(line: 85, column: 15, scope: !494, atomGroup: 4, atomRank: 2)
!494 = distinct !DILexicalBlock(scope: !467, file: !2, line: 85, column: 9)
!495 = !DILocation(line: 85, column: 15, scope: !494, atomGroup: 4, atomRank: 1)
!496 = !DILocation(line: 88, column: 21, scope: !467)
!497 = !DILocation(line: 88, column: 21, scope: !467, atomGroup: 6, atomRank: 2)
!498 = distinct !DIAssignID()
!499 = !DILocation(line: 88, column: 12, scope: !467)
!500 = !DILocation(line: 88, column: 25, scope: !467, atomGroup: 7, atomRank: 1)
!501 = !DILocation(line: 88, column: 5, scope: !467, atomGroup: 8, atomRank: 1)
!502 = !DILocation(line: 88, column: 21, scope: !467, atomGroup: 6, atomRank: 1)
!503 = !DILocation(line: 90, column: 25, scope: !467)
!504 = !DILocation(line: 90, column: 5, scope: !467)
!505 = !DILocation(line: 91, column: 9, scope: !467, atomGroup: 9, atomRank: 2)
!506 = !DILocation(line: 91, column: 9, scope: !467, atomGroup: 9, atomRank: 1)
!507 = distinct !DIAssignID()
!508 = !DILocation(line: 92, column: 9, scope: !479)
!509 = !DILocation(line: 92, column: 14, scope: !479, atomGroup: 10, atomRank: 2)
!510 = !DILocation(line: 92, column: 14, scope: !479, atomGroup: 10, atomRank: 1)
!511 = !DILocation(line: 100, column: 5, scope: !467)
!512 = !DILocation(line: 93, column: 5, scope: !478)
!513 = !DILocation(line: 94, column: 13, scope: !478)
!514 = !DILocation(line: 94, column: 19, scope: !478)
!515 = !DILocation(line: 94, column: 19, scope: !478, atomGroup: 11, atomRank: 3)
!516 = !DILocation(line: 94, column: 19, scope: !478, atomGroup: 11, atomRank: 1)
!517 = !DILocation(line: 95, column: 17, scope: !518)
!518 = distinct !DILexicalBlock(scope: !478, file: !2, line: 95, column: 13)
!519 = !DILocation(line: 95, column: 23, scope: !518, atomGroup: 12, atomRank: 2)
!520 = !DILocation(line: 95, column: 23, scope: !518, atomGroup: 12, atomRank: 1)
!521 = !DILocation(line: 96, column: 22, scope: !522, atomGroup: 13, atomRank: 2)
!522 = distinct !DILexicalBlock(scope: !518, file: !2, line: 95, column: 29)
!523 = !DILocation(line: 96, column: 22, scope: !522, atomGroup: 13, atomRank: 1)
!524 = !DILocation(line: 97, column: 9, scope: !522)
!525 = !DILocation(line: 101, column: 31, scope: !526)
!526 = distinct !DILexicalBlock(scope: !467, file: !2, line: 100, column: 8)
!527 = !DILocation(line: 101, column: 29, scope: !526)
!528 = !DILocation(line: 101, column: 9, scope: !526)
!529 = !DILocation(line: 102, column: 13, scope: !526)
!530 = !DILocation(line: 102, column: 13, scope: !526, atomGroup: 15, atomRank: 2)
!531 = !DILocation(line: 102, column: 13, scope: !526, atomGroup: 15, atomRank: 1)
!532 = distinct !DIAssignID()
!533 = !DILocation(line: 103, column: 17, scope: !526, atomGroup: 16, atomRank: 3)
!534 = !DILocation(line: 103, column: 9, scope: !526, atomGroup: 16, atomRank: 1)
!535 = !DILocation(line: 105, column: 13, scope: !536)
!536 = distinct !DILexicalBlock(scope: !526, file: !2, line: 103, column: 23)
!537 = !DILocation(line: 106, column: 13, scope: !536, atomGroup: 17, atomRank: 1)
!538 = !DILocation(line: 108, column: 13, scope: !536)
!539 = !DILocation(line: 109, column: 13, scope: !536, atomGroup: 18, atomRank: 1)
!540 = !DILocation(line: 111, column: 13, scope: !536)
!541 = !DILocation(line: 112, column: 13, scope: !536, atomGroup: 19, atomRank: 1)
!542 = !DILocalVariable(name: "depth", scope: !543, file: !2, line: 242, type: !108)
!543 = distinct !DISubprogram(name: "FlashTl_TagRemove2", scope: !2, file: !2, line: 241, type: !544, scopeLine: 241, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !546, keyInstructions: true)
!544 = !DISubroutineType(types: !545)
!545 = !{null, !470, !347, !348}
!546 = !{!547, !548, !549, !542}
!547 = !DILocalVariable(name: "tl", arg: 1, scope: !543, file: !2, line: 241, type: !470)
!548 = !DILocalVariable(name: "data", arg: 2, scope: !543, file: !2, line: 241, type: !347)
!549 = !DILocalVariable(name: "ofs", arg: 3, scope: !543, file: !2, line: 241, type: !348)
!550 = !DILocation(line: 0, scope: !543, inlinedAt: !551)
!551 = distinct !DILocation(line: 114, column: 13, scope: !536)
!552 = !DILocation(line: 242, column: 5, scope: !543, inlinedAt: !551)
!553 = !DILocation(line: 244, column: 25, scope: !543, inlinedAt: !551)
!554 = !DILocation(line: 244, column: 5, scope: !543, inlinedAt: !551)
!555 = !DILocation(line: 245, column: 10, scope: !543, inlinedAt: !551)
!556 = !DILocation(line: 245, column: 10, scope: !543, inlinedAt: !551, atomGroup: 1, atomRank: 2)
!557 = !DILocation(line: 245, column: 10, scope: !543, inlinedAt: !551, atomGroup: 1, atomRank: 1)
!558 = distinct !DIAssignID()
!559 = !DILocation(line: 246, column: 26, scope: !543, inlinedAt: !551)
!560 = !DILocation(line: 246, column: 32, scope: !543, inlinedAt: !551)
!561 = !DILocation(line: 246, column: 22, scope: !543, inlinedAt: !551)
!562 = !DILocation(line: 246, column: 21, scope: !543, inlinedAt: !551)
!563 = !DILocalVariable(name: "slot", arg: 1, scope: !564, file: !2, line: 554, type: !567)
!564 = distinct !DISubprogram(name: "FlashSlot_Clear", scope: !2, file: !2, line: 554, type: !565, scopeLine: 554, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !568, keyInstructions: true)
!565 = !DISubroutineType(types: !566)
!566 = !{null, !567}
!567 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 64)
!568 = !{!563}
!569 = !DILocation(line: 0, scope: !564, inlinedAt: !570)
!570 = distinct !DILocation(line: 246, column: 5, scope: !543, inlinedAt: !551)
!571 = !DILocation(line: 555, column: 15, scope: !572, inlinedAt: !570)
!572 = distinct !DILexicalBlock(scope: !564, file: !2, line: 555, column: 9)
!573 = !DILocation(line: 555, column: 21, scope: !572, inlinedAt: !570, atomGroup: 1, atomRank: 2)
!574 = !DILocation(line: 555, column: 21, scope: !572, inlinedAt: !570, atomGroup: 1, atomRank: 1)
!575 = !DILocation(line: 556, column: 25, scope: !576, inlinedAt: !570)
!576 = distinct !DILexicalBlock(scope: !572, file: !2, line: 555, column: 27)
!577 = !DILocalVariable(name: "shape", arg: 1, scope: !578, file: !2, line: 1402, type: !581)
!578 = distinct !DISubprogram(name: "FlashShape_Free", scope: !2, file: !2, line: 1402, type: !579, scopeLine: 1402, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !582, keyInstructions: true)
!579 = !DISubroutineType(types: !580)
!580 = !{null, !581}
!581 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !104, size: 64)
!582 = !{!577}
!583 = !DILocation(line: 0, scope: !578, inlinedAt: !584)
!584 = distinct !DILocation(line: 556, column: 9, scope: !576, inlinedAt: !570)
!585 = !DILocation(line: 1403, column: 5, scope: !578, inlinedAt: !584)
!586 = !DILocation(line: 557, column: 21, scope: !576, inlinedAt: !570, atomGroup: 2, atomRank: 1)
!587 = !DILocation(line: 558, column: 5, scope: !576, inlinedAt: !570)
!588 = !DILocation(line: 559, column: 15, scope: !589, inlinedAt: !570)
!589 = distinct !DILexicalBlock(scope: !564, file: !2, line: 559, column: 9)
!590 = !DILocation(line: 559, column: 20, scope: !589, inlinedAt: !570, atomGroup: 3, atomRank: 2)
!591 = !DILocation(line: 559, column: 20, scope: !589, inlinedAt: !570, atomGroup: 3, atomRank: 1)
!592 = !DILocation(line: 560, column: 21, scope: !593, inlinedAt: !570)
!593 = distinct !DILexicalBlock(scope: !589, file: !2, line: 559, column: 26)
!594 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !570)
!595 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !570, atomGroup: 4, atomRank: 2)
!596 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !570, atomGroup: 4, atomRank: 1)
!597 = !DILocation(line: 561, column: 20, scope: !593, inlinedAt: !570, atomGroup: 5, atomRank: 1)
!598 = !DILocation(line: 562, column: 5, scope: !593, inlinedAt: !570)
!599 = !DILocation(line: 247, column: 1, scope: !543, inlinedAt: !551)
!600 = !DILocation(line: 115, column: 13, scope: !536, atomGroup: 20, atomRank: 1)
!601 = !DILocation(line: 117, column: 13, scope: !536)
!602 = !DILocation(line: 118, column: 13, scope: !536, atomGroup: 21, atomRank: 1)
!603 = !DILocation(line: 122, column: 14, scope: !467)
!604 = !DILocation(line: 122, column: 19, scope: !467, atomGroup: 22, atomRank: 1)
!605 = !DILocation(line: 122, column: 5, scope: !526, atomGroup: 23, atomRank: 1)
!606 = distinct !{!606, !511, !607}
!607 = !DILocation(line: 122, column: 23, scope: !467)
!608 = !DILocation(line: 123, column: 1, scope: !467)
!609 = !DILocation(line: 123, column: 1, scope: !467, atomGroup: 24, atomRank: 1)
!610 = !DISubprogram(name: "memcpy", scope: !2, file: !2, line: 13, type: !611, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!611 = !DISubroutineType(types: !612)
!612 = !{!169, !169, !613, !59}
!613 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !614, size: 64)
!614 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!615 = distinct !DISubprogram(name: "FlashTl_TagPlace", scope: !2, file: !2, line: 126, type: !544, scopeLine: 126, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !616, keyInstructions: true)
!616 = !{!617, !618, !619, !620, !621, !622, !623, !624}
!617 = !DILocalVariable(name: "tl", arg: 1, scope: !615, file: !2, line: 126, type: !470)
!618 = !DILocalVariable(name: "data", arg: 2, scope: !615, file: !2, line: 126, type: !347)
!619 = !DILocalVariable(name: "ofs", arg: 3, scope: !615, file: !2, line: 126, type: !348)
!620 = !DILocalVariable(name: "mtx", scope: !615, file: !2, line: 127, type: !112)
!621 = !DILocalVariable(name: "cx", scope: !615, file: !2, line: 128, type: !123)
!622 = !DILocalVariable(name: "depth", scope: !615, file: !2, line: 129, type: !108)
!623 = !DILocalVariable(name: "id", scope: !615, file: !2, line: 130, type: !108)
!624 = !DILocalVariable(name: "kind", scope: !615, file: !2, line: 131, type: !43)
!625 = distinct !DIAssignID()
!626 = !DILocation(line: 0, scope: !615)
!627 = distinct !DIAssignID()
!628 = distinct !DIAssignID()
!629 = distinct !DIAssignID()
!630 = !DILocation(line: 127, column: 5, scope: !615)
!631 = !DILocation(line: 128, column: 5, scope: !615)
!632 = !DILocation(line: 129, column: 5, scope: !615)
!633 = !DILocation(line: 130, column: 5, scope: !615)
!634 = !DILocation(line: 133, column: 27, scope: !615)
!635 = !DILocation(line: 133, column: 25, scope: !615)
!636 = !DILocation(line: 133, column: 5, scope: !615)
!637 = !DILocation(line: 134, column: 10, scope: !615)
!638 = !DILocation(line: 134, column: 10, scope: !615, atomGroup: 1, atomRank: 2)
!639 = !DILocation(line: 134, column: 10, scope: !615, atomGroup: 1, atomRank: 1)
!640 = !DILocation(line: 135, column: 12, scope: !615)
!641 = !DILocation(line: 135, column: 12, scope: !615, atomGroup: 2, atomRank: 2)
!642 = !DILocation(line: 136, column: 10, scope: !615, atomGroup: 3, atomRank: 2)
!643 = !DILocation(line: 136, column: 10, scope: !615, atomGroup: 3, atomRank: 1)
!644 = !DILocation(line: 137, column: 22, scope: !615)
!645 = !DILocation(line: 137, column: 5, scope: !615)
!646 = !DILocation(line: 138, column: 10, scope: !615)
!647 = !DILocation(line: 138, column: 10, scope: !615, atomGroup: 4, atomRank: 2)
!648 = !DILocation(line: 138, column: 10, scope: !615, atomGroup: 4, atomRank: 1)
!649 = !DILocation(line: 139, column: 5, scope: !615, atomGroup: 5, atomRank: 1)
!650 = !DILocation(line: 141, column: 9, scope: !651)
!651 = distinct !DILexicalBlock(scope: !615, file: !2, line: 139, column: 19)
!652 = !DILocation(line: 0, scope: !323, inlinedAt: !653)
!653 = distinct !DILocation(line: 142, column: 9, scope: !651)
!654 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !653, atomGroup: 4, atomRank: 1)
!655 = distinct !DIAssignID()
!656 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !653, atomGroup: 5, atomRank: 1)
!657 = distinct !DIAssignID()
!658 = !DILocation(line: 36, column: 9, scope: !332, inlinedAt: !653)
!659 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !653, atomGroup: 82, atomRank: 1)
!660 = distinct !DIAssignID()
!661 = !DILocation(line: 37, column: 9, scope: !332, inlinedAt: !653)
!662 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !653, atomGroup: 83, atomRank: 1)
!663 = distinct !DIAssignID()
!664 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !653, atomGroup: 87, atomRank: 1)
!665 = distinct !DIAssignID()
!666 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !653, atomGroup: 88, atomRank: 1)
!667 = distinct !DIAssignID()
!668 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !653, atomGroup: 92, atomRank: 1)
!669 = distinct !DIAssignID()
!670 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !653, atomGroup: 93, atomRank: 1)
!671 = distinct !DIAssignID()
!672 = !DILocation(line: 143, column: 33, scope: !651)
!673 = !DILocation(line: 143, column: 39, scope: !651)
!674 = !DILocation(line: 143, column: 29, scope: !651)
!675 = !DILocation(line: 143, column: 28, scope: !651)
!676 = !DILocation(line: 143, column: 51, scope: !651)
!677 = !DILocation(line: 143, column: 70, scope: !651)
!678 = !DILocation(line: 143, column: 66, scope: !651)
!679 = !DILocalVariable(name: "slot", arg: 1, scope: !680, file: !2, line: 536, type: !567)
!680 = distinct !DISubprogram(name: "FlashSlot_SetShape", scope: !2, file: !2, line: 536, type: !681, scopeLine: 536, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !684, keyInstructions: true)
!681 = !DISubroutineType(types: !682)
!682 = !{null, !567, !108, !683, !326, !36}
!683 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 64)
!684 = !{!679, !685, !686, !687, !688}
!685 = !DILocalVariable(name: "id", arg: 2, scope: !680, file: !2, line: 536, type: !108)
!686 = !DILocalVariable(name: "mtx", arg: 3, scope: !680, file: !2, line: 536, type: !683)
!687 = !DILocalVariable(name: "cx", arg: 4, scope: !680, file: !2, line: 536, type: !326)
!688 = !DILocalVariable(name: "flash", arg: 5, scope: !680, file: !2, line: 536, type: !36)
!689 = !DILocation(line: 0, scope: !680, inlinedAt: !690)
!690 = distinct !DILocation(line: 143, column: 9, scope: !651)
!691 = !DILocation(line: 537, column: 15, scope: !692, inlinedAt: !690)
!692 = distinct !DILexicalBlock(scope: !680, file: !2, line: 537, column: 9)
!693 = !DILocation(line: 537, column: 21, scope: !692, inlinedAt: !690, atomGroup: 1, atomRank: 2)
!694 = !DILocation(line: 537, column: 21, scope: !692, inlinedAt: !690, atomGroup: 1, atomRank: 1)
!695 = !DILocation(line: 538, column: 25, scope: !696, inlinedAt: !690)
!696 = distinct !DILexicalBlock(scope: !692, file: !2, line: 537, column: 27)
!697 = !DILocation(line: 0, scope: !578, inlinedAt: !698)
!698 = distinct !DILocation(line: 538, column: 9, scope: !696, inlinedAt: !690)
!699 = !DILocation(line: 1403, column: 5, scope: !578, inlinedAt: !698)
!700 = !DILocation(line: 539, column: 21, scope: !696, inlinedAt: !690, atomGroup: 2, atomRank: 1)
!701 = !DILocation(line: 540, column: 5, scope: !696, inlinedAt: !690)
!702 = !DILocation(line: 541, column: 44, scope: !680, inlinedAt: !690)
!703 = !DILocation(line: 541, column: 37, scope: !680, inlinedAt: !690)
!704 = !DILocalVariable(name: "pool", arg: 1, scope: !705, file: !2, line: 1380, type: !708)
!705 = distinct !DISubprogram(name: "FlashShape_Create", scope: !2, file: !2, line: 1380, type: !706, scopeLine: 1380, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !709, keyInstructions: true)
!706 = !DISubroutineType(types: !707)
!707 = !{!581, !708, !108, !683, !326}
!708 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !198, size: 64)
!709 = !{!704, !710, !711, !712, !713}
!710 = !DILocalVariable(name: "id", arg: 2, scope: !705, file: !2, line: 1380, type: !108)
!711 = !DILocalVariable(name: "mtx", arg: 3, scope: !705, file: !2, line: 1380, type: !683)
!712 = !DILocalVariable(name: "cx", arg: 4, scope: !705, file: !2, line: 1380, type: !326)
!713 = !DILocalVariable(name: "shape", scope: !705, file: !2, line: 1381, type: !103)
!714 = !DILocation(line: 0, scope: !705, inlinedAt: !715)
!715 = distinct !DILocation(line: 541, column: 19, scope: !680, inlinedAt: !690)
!716 = !DILocalVariable(name: "pool", arg: 1, scope: !717, file: !2, line: 1366, type: !708)
!717 = distinct !DISubprogram(name: "FlashShapePool_Alloc", scope: !2, file: !2, line: 1366, type: !718, scopeLine: 1366, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !720, keyInstructions: true)
!718 = !DISubroutineType(types: !719)
!719 = !{!581, !708}
!720 = !{!716, !721, !722}
!721 = !DILocalVariable(name: "i", scope: !717, file: !2, line: 1367, type: !59)
!722 = !DILocalVariable(name: "shape", scope: !717, file: !2, line: 1368, type: !103)
!723 = !DILocation(line: 0, scope: !717, inlinedAt: !724)
!724 = distinct !DILocation(line: 1381, column: 41, scope: !705, inlinedAt: !715)
!725 = !DILocation(line: 1370, column: 19, scope: !726, inlinedAt: !724, atomGroup: 131, atomRank: 1)
!726 = distinct !DILexicalBlock(scope: !717, file: !2, line: 1370, column: 5)
!727 = !DILocation(line: 1370, column: 5, scope: !717, inlinedAt: !724, atomGroup: 132, atomRank: 1)
!728 = !DILocation(line: 1368, column: 47, scope: !717, inlinedAt: !724, atomGroup: 1, atomRank: 2)
!729 = !DILocation(line: 1370, column: 5, scope: !717, inlinedAt: !724)
!730 = !DILocation(line: 1371, column: 20, scope: !731, inlinedAt: !724)
!731 = distinct !DILexicalBlock(scope: !732, file: !2, line: 1371, column: 13)
!732 = distinct !DILexicalBlock(scope: !726, file: !2, line: 1370, column: 48)
!733 = !DILocation(line: 1371, column: 25, scope: !731, inlinedAt: !724, atomGroup: 5, atomRank: 2)
!734 = !DILocation(line: 1371, column: 25, scope: !731, inlinedAt: !724, atomGroup: 5, atomRank: 1)
!735 = !DILocation(line: 1372, column: 20, scope: !736, inlinedAt: !724)
!736 = distinct !DILexicalBlock(scope: !731, file: !2, line: 1371, column: 31)
!737 = !DILocation(line: 1372, column: 13, scope: !736, inlinedAt: !724)
!738 = !DILocation(line: 1373, column: 13, scope: !736, inlinedAt: !724, atomGroup: 6, atomRank: 1)
!739 = !DILocation(line: 1370, column: 35, scope: !726, inlinedAt: !724, atomGroup: 7, atomRank: 2)
!740 = !DILocation(line: 1370, column: 44, scope: !726, inlinedAt: !724, atomGroup: 8, atomRank: 2)
!741 = !DILocation(line: 1370, column: 19, scope: !726, inlinedAt: !724, atomGroup: 3, atomRank: 1)
!742 = !DILocation(line: 1370, column: 5, scope: !717, inlinedAt: !724, atomGroup: 4, atomRank: 1)
!743 = distinct !{!743, !729, !744}
!744 = !DILocation(line: 1375, column: 5, scope: !717, inlinedAt: !724)
!745 = !DILocation(line: 1381, column: 41, scope: !705, inlinedAt: !715, atomGroup: 1, atomRank: 2)
!746 = !DILocation(line: 1383, column: 15, scope: !747, inlinedAt: !715, atomGroup: 2, atomRank: 2)
!747 = distinct !DILexicalBlock(scope: !705, file: !2, line: 1383, column: 9)
!748 = !DILocation(line: 1383, column: 15, scope: !747, inlinedAt: !715, atomGroup: 2, atomRank: 1)
!749 = !DILocation(line: 1386, column: 12, scope: !705, inlinedAt: !715)
!750 = !DILocation(line: 1386, column: 15, scope: !705, inlinedAt: !715, atomGroup: 4, atomRank: 1)
!751 = !DILocation(line: 1387, column: 17, scope: !705, inlinedAt: !715, atomGroup: 5, atomRank: 1)
!752 = !DILocation(line: 0, scope: !753, inlinedAt: !715)
!753 = distinct !DILexicalBlock(scope: !705, file: !2, line: 1388, column: 9)
!754 = !DILocation(line: 1389, column: 22, scope: !755, inlinedAt: !715, atomGroup: 7, atomRank: 1)
!755 = distinct !DILexicalBlock(scope: !753, file: !2, line: 1388, column: 19)
!756 = !DILocation(line: 0, scope: !757, inlinedAt: !715)
!757 = distinct !DILexicalBlock(scope: !705, file: !2, line: 1393, column: 9)
!758 = !DILocation(line: 1394, column: 21, scope: !759, inlinedAt: !715, atomGroup: 9, atomRank: 1)
!759 = distinct !DILexicalBlock(scope: !757, file: !2, line: 1393, column: 18)
!760 = !DILocation(line: 1395, column: 5, scope: !759, inlinedAt: !715)
!761 = !DILocation(line: 541, column: 19, scope: !680, inlinedAt: !690, atomGroup: 3, atomRank: 2)
!762 = !DILocation(line: 541, column: 17, scope: !680, inlinedAt: !690, atomGroup: 3, atomRank: 1)
!763 = !DILocation(line: 144, column: 9, scope: !651, atomGroup: 6, atomRank: 1)
!764 = !DILocation(line: 146, column: 9, scope: !651)
!765 = !DILocation(line: 147, column: 9, scope: !651)
!766 = !DILocation(line: 148, column: 32, scope: !651)
!767 = !DILocation(line: 148, column: 38, scope: !651)
!768 = !DILocation(line: 148, column: 28, scope: !651)
!769 = !DILocation(line: 148, column: 27, scope: !651)
!770 = !DILocation(line: 148, column: 50, scope: !651)
!771 = !DILocation(line: 148, column: 72, scope: !651)
!772 = !DILocation(line: 148, column: 68, scope: !651)
!773 = !DILocalVariable(name: "slot", arg: 1, scope: !774, file: !2, line: 545, type: !567)
!774 = distinct !DISubprogram(name: "FlashSlot_SetClip", scope: !2, file: !2, line: 545, type: !775, scopeLine: 545, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !778, keyInstructions: true)
!775 = !DISubroutineType(types: !776)
!776 = !{null, !567, !108, !777, !683, !326, !36}
!777 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 64)
!778 = !{!773, !779, !780, !781, !782, !783}
!779 = !DILocalVariable(name: "id", arg: 2, scope: !774, file: !2, line: 545, type: !108)
!780 = !DILocalVariable(name: "name", arg: 3, scope: !774, file: !2, line: 545, type: !777)
!781 = !DILocalVariable(name: "mtx", arg: 4, scope: !774, file: !2, line: 545, type: !683)
!782 = !DILocalVariable(name: "cx", arg: 5, scope: !774, file: !2, line: 545, type: !326)
!783 = !DILocalVariable(name: "flash", arg: 6, scope: !774, file: !2, line: 545, type: !36)
!784 = !DILocation(line: 0, scope: !774, inlinedAt: !785)
!785 = distinct !DILocation(line: 148, column: 9, scope: !651)
!786 = !DILocation(line: 546, column: 15, scope: !787, inlinedAt: !785)
!787 = distinct !DILexicalBlock(scope: !774, file: !2, line: 546, column: 9)
!788 = !DILocation(line: 546, column: 20, scope: !787, inlinedAt: !785, atomGroup: 1, atomRank: 2)
!789 = !DILocation(line: 546, column: 20, scope: !787, inlinedAt: !785, atomGroup: 1, atomRank: 1)
!790 = !DILocation(line: 547, column: 25, scope: !791, inlinedAt: !785)
!791 = distinct !DILexicalBlock(scope: !787, file: !2, line: 546, column: 26)
!792 = !DILocation(line: 547, column: 9, scope: !791, inlinedAt: !785)
!793 = !DILocation(line: 548, column: 20, scope: !791, inlinedAt: !785, atomGroup: 2, atomRank: 1)
!794 = !DILocation(line: 549, column: 5, scope: !791, inlinedAt: !785)
!795 = !DILocation(line: 550, column: 41, scope: !774, inlinedAt: !785)
!796 = !DILocation(line: 550, column: 34, scope: !774, inlinedAt: !785)
!797 = !DILocation(line: 550, column: 18, scope: !774, inlinedAt: !785, atomGroup: 3, atomRank: 3)
!798 = !DILocation(line: 550, column: 18, scope: !774, inlinedAt: !785, atomGroup: 3, atomRank: 2)
!799 = !DILocation(line: 550, column: 16, scope: !774, inlinedAt: !785, atomGroup: 3, atomRank: 1)
!800 = !DILocation(line: 149, column: 9, scope: !651, atomGroup: 7, atomRank: 1)
!801 = !DILocation(line: 151, column: 1, scope: !615)
!802 = !DILocation(line: 151, column: 1, scope: !615, atomGroup: 8, atomRank: 1)
!803 = distinct !DISubprogram(name: "FlashTl_TagPlace2", scope: !2, file: !2, line: 155, type: !544, scopeLine: 155, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !804, keyInstructions: true)
!804 = !{!805, !806, !807, !808, !809, !810, !811, !812, !813, !814, !815, !817}
!805 = !DILocalVariable(name: "tl", arg: 1, scope: !803, file: !2, line: 155, type: !470)
!806 = !DILocalVariable(name: "data", arg: 2, scope: !803, file: !2, line: 155, type: !347)
!807 = !DILocalVariable(name: "ofs", arg: 3, scope: !803, file: !2, line: 155, type: !348)
!808 = !DILocalVariable(name: "mtx", scope: !803, file: !2, line: 156, type: !112)
!809 = !DILocalVariable(name: "cx", scope: !803, file: !2, line: 157, type: !123)
!810 = !DILocalVariable(name: "name", scope: !803, file: !2, line: 158, type: !137)
!811 = !DILocalVariable(name: "depth", scope: !803, file: !2, line: 159, type: !108)
!812 = !DILocalVariable(name: "id", scope: !803, file: !2, line: 160, type: !108)
!813 = !DILocalVariable(name: "flags", scope: !803, file: !2, line: 161, type: !43)
!814 = !DILocalVariable(name: "kind", scope: !803, file: !2, line: 162, type: !43)
!815 = !DILocalVariable(name: "pm", scope: !803, file: !2, line: 163, type: !816)
!816 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !112, size: 32)
!817 = !DILocalVariable(name: "pc", scope: !803, file: !2, line: 164, type: !818)
!818 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !123, size: 32)
!819 = distinct !DIAssignID()
!820 = !DILocation(line: 0, scope: !803)
!821 = distinct !DIAssignID()
!822 = distinct !DIAssignID()
!823 = distinct !DIAssignID()
!824 = distinct !DIAssignID()
!825 = !DILocation(line: 156, column: 5, scope: !803)
!826 = !DILocation(line: 157, column: 5, scope: !803)
!827 = !DILocation(line: 158, column: 5, scope: !803)
!828 = !DILocation(line: 159, column: 5, scope: !803)
!829 = !DILocation(line: 160, column: 5, scope: !803)
!830 = !DILocation(line: 166, column: 5, scope: !803)
!831 = !DILocation(line: 0, scope: !323, inlinedAt: !832)
!832 = distinct !DILocation(line: 167, column: 5, scope: !803)
!833 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !832, atomGroup: 4, atomRank: 1)
!834 = distinct !DIAssignID()
!835 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !832, atomGroup: 5, atomRank: 1)
!836 = distinct !DIAssignID()
!837 = !DILocation(line: 36, column: 9, scope: !332, inlinedAt: !832)
!838 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !832, atomGroup: 82, atomRank: 1)
!839 = distinct !DIAssignID()
!840 = !DILocation(line: 37, column: 9, scope: !332, inlinedAt: !832)
!841 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !832, atomGroup: 83, atomRank: 1)
!842 = distinct !DIAssignID()
!843 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !832, atomGroup: 87, atomRank: 1)
!844 = distinct !DIAssignID()
!845 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !832, atomGroup: 88, atomRank: 1)
!846 = distinct !DIAssignID()
!847 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !832, atomGroup: 92, atomRank: 1)
!848 = distinct !DIAssignID()
!849 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !832, atomGroup: 93, atomRank: 1)
!850 = distinct !DIAssignID()
!851 = !DILocation(line: 168, column: 18, scope: !803)
!852 = !DILocation(line: 168, column: 13, scope: !803)
!853 = !DILocation(line: 168, column: 13, scope: !803, atomGroup: 1, atomRank: 2)
!854 = !DILocation(line: 169, column: 10, scope: !803, atomGroup: 2, atomRank: 2)
!855 = !DILocation(line: 169, column: 10, scope: !803, atomGroup: 2, atomRank: 1)
!856 = !DILocation(line: 170, column: 25, scope: !803)
!857 = !DILocation(line: 170, column: 5, scope: !803)
!858 = !DILocation(line: 171, column: 10, scope: !803)
!859 = !DILocation(line: 171, column: 10, scope: !803, atomGroup: 3, atomRank: 2)
!860 = !DILocation(line: 171, column: 10, scope: !803, atomGroup: 3, atomRank: 1)
!861 = !DILocation(line: 172, column: 9, scope: !862)
!862 = distinct !DILexicalBlock(scope: !803, file: !2, line: 172, column: 9)
!863 = !DILocation(line: 172, column: 15, scope: !862)
!864 = !DILocation(line: 172, column: 15, scope: !862, atomGroup: 4, atomRank: 2)
!865 = !DILocation(line: 172, column: 15, scope: !862, atomGroup: 4, atomRank: 1)
!866 = !DILocation(line: 173, column: 16, scope: !867)
!867 = distinct !DILexicalBlock(scope: !862, file: !2, line: 172, column: 20)
!868 = !DILocation(line: 173, column: 16, scope: !867, atomGroup: 5, atomRank: 2)
!869 = !DILocation(line: 174, column: 14, scope: !867, atomGroup: 6, atomRank: 2)
!870 = !DILocation(line: 174, column: 14, scope: !867, atomGroup: 6, atomRank: 1)
!871 = !DILocation(line: 175, column: 26, scope: !867)
!872 = !DILocation(line: 175, column: 9, scope: !867)
!873 = !DILocation(line: 176, column: 14, scope: !867)
!874 = !DILocation(line: 176, column: 14, scope: !867, atomGroup: 7, atomRank: 2)
!875 = !DILocation(line: 176, column: 14, scope: !867, atomGroup: 7, atomRank: 1)
!876 = !DILocation(line: 177, column: 19, scope: !877)
!877 = distinct !DILexicalBlock(scope: !867, file: !2, line: 177, column: 13)
!878 = !DILocation(line: 177, column: 19, scope: !877, atomGroup: 8, atomRank: 2)
!879 = !DILocation(line: 177, column: 19, scope: !877, atomGroup: 8, atomRank: 1)
!880 = !DILocation(line: 178, column: 13, scope: !881)
!881 = distinct !DILexicalBlock(scope: !877, file: !2, line: 177, column: 24)
!882 = !DILocation(line: 179, column: 9, scope: !881)
!883 = !DILocation(line: 180, column: 19, scope: !884)
!884 = distinct !DILexicalBlock(scope: !867, file: !2, line: 180, column: 13)
!885 = !DILocation(line: 180, column: 19, scope: !884, atomGroup: 9, atomRank: 2)
!886 = !DILocation(line: 180, column: 19, scope: !884, atomGroup: 9, atomRank: 1)
!887 = !DILocation(line: 181, column: 13, scope: !888)
!888 = distinct !DILexicalBlock(scope: !884, file: !2, line: 180, column: 24)
!889 = !DILocation(line: 182, column: 9, scope: !888)
!890 = !DILocation(line: 183, column: 19, scope: !891)
!891 = distinct !DILexicalBlock(scope: !867, file: !2, line: 183, column: 13)
!892 = !DILocation(line: 183, column: 19, scope: !891, atomGroup: 10, atomRank: 2)
!893 = !DILocation(line: 183, column: 19, scope: !891, atomGroup: 10, atomRank: 1)
!894 = !DILocation(line: 184, column: 13, scope: !895)
!895 = distinct !DILexicalBlock(scope: !891, file: !2, line: 183, column: 27)
!896 = !DILocation(line: 185, column: 13, scope: !895)
!897 = !DILocation(line: 186, column: 9, scope: !895)
!898 = !DILocation(line: 187, column: 9, scope: !867, atomGroup: 11, atomRank: 1)
!899 = !DILocation(line: 189, column: 37, scope: !900)
!900 = distinct !DILexicalBlock(scope: !867, file: !2, line: 187, column: 23)
!901 = !DILocation(line: 189, column: 43, scope: !900)
!902 = !DILocation(line: 189, column: 33, scope: !900)
!903 = !DILocation(line: 189, column: 32, scope: !900)
!904 = !DILocation(line: 189, column: 55, scope: !900)
!905 = !DILocation(line: 189, column: 74, scope: !900)
!906 = !DILocation(line: 189, column: 70, scope: !900)
!907 = !DILocation(line: 0, scope: !680, inlinedAt: !908)
!908 = distinct !DILocation(line: 189, column: 13, scope: !900)
!909 = !DILocation(line: 537, column: 15, scope: !692, inlinedAt: !908)
!910 = !DILocation(line: 537, column: 21, scope: !692, inlinedAt: !908, atomGroup: 1, atomRank: 2)
!911 = !DILocation(line: 537, column: 21, scope: !692, inlinedAt: !908, atomGroup: 1, atomRank: 1)
!912 = !DILocation(line: 538, column: 25, scope: !696, inlinedAt: !908)
!913 = !DILocation(line: 0, scope: !578, inlinedAt: !914)
!914 = distinct !DILocation(line: 538, column: 9, scope: !696, inlinedAt: !908)
!915 = !DILocation(line: 1403, column: 5, scope: !578, inlinedAt: !914)
!916 = !DILocation(line: 539, column: 21, scope: !696, inlinedAt: !908, atomGroup: 2, atomRank: 1)
!917 = !DILocation(line: 540, column: 5, scope: !696, inlinedAt: !908)
!918 = !DILocation(line: 541, column: 44, scope: !680, inlinedAt: !908)
!919 = !DILocation(line: 541, column: 37, scope: !680, inlinedAt: !908)
!920 = !DILocation(line: 0, scope: !705, inlinedAt: !921)
!921 = distinct !DILocation(line: 541, column: 19, scope: !680, inlinedAt: !908)
!922 = !DILocation(line: 0, scope: !717, inlinedAt: !923)
!923 = distinct !DILocation(line: 1381, column: 41, scope: !705, inlinedAt: !921)
!924 = !DILocation(line: 1370, column: 19, scope: !726, inlinedAt: !923, atomGroup: 131, atomRank: 1)
!925 = !DILocation(line: 1370, column: 5, scope: !717, inlinedAt: !923, atomGroup: 132, atomRank: 1)
!926 = !DILocation(line: 1368, column: 47, scope: !717, inlinedAt: !923, atomGroup: 1, atomRank: 2)
!927 = !DILocation(line: 1370, column: 5, scope: !717, inlinedAt: !923)
!928 = !DILocation(line: 1371, column: 20, scope: !731, inlinedAt: !923)
!929 = !DILocation(line: 1371, column: 25, scope: !731, inlinedAt: !923, atomGroup: 5, atomRank: 2)
!930 = !DILocation(line: 1371, column: 25, scope: !731, inlinedAt: !923, atomGroup: 5, atomRank: 1)
!931 = !DILocation(line: 1372, column: 20, scope: !736, inlinedAt: !923)
!932 = !DILocation(line: 1372, column: 13, scope: !736, inlinedAt: !923)
!933 = !DILocation(line: 1373, column: 13, scope: !736, inlinedAt: !923, atomGroup: 6, atomRank: 1)
!934 = !DILocation(line: 1370, column: 35, scope: !726, inlinedAt: !923, atomGroup: 7, atomRank: 2)
!935 = !DILocation(line: 1370, column: 44, scope: !726, inlinedAt: !923, atomGroup: 8, atomRank: 2)
!936 = !DILocation(line: 1370, column: 19, scope: !726, inlinedAt: !923, atomGroup: 3, atomRank: 1)
!937 = !DILocation(line: 1370, column: 5, scope: !717, inlinedAt: !923, atomGroup: 4, atomRank: 1)
!938 = distinct !{!938, !927, !939}
!939 = !DILocation(line: 1375, column: 5, scope: !717, inlinedAt: !923)
!940 = !DILocation(line: 1381, column: 41, scope: !705, inlinedAt: !921, atomGroup: 1, atomRank: 2)
!941 = !DILocation(line: 1383, column: 15, scope: !747, inlinedAt: !921, atomGroup: 2, atomRank: 2)
!942 = !DILocation(line: 1383, column: 15, scope: !747, inlinedAt: !921, atomGroup: 2, atomRank: 1)
!943 = !DILocation(line: 1386, column: 12, scope: !705, inlinedAt: !921)
!944 = !DILocation(line: 1386, column: 15, scope: !705, inlinedAt: !921, atomGroup: 4, atomRank: 1)
!945 = !DILocation(line: 1387, column: 17, scope: !705, inlinedAt: !921, atomGroup: 5, atomRank: 1)
!946 = !DILocation(line: 0, scope: !753, inlinedAt: !921)
!947 = !DILocation(line: 1389, column: 22, scope: !755, inlinedAt: !921, atomGroup: 7, atomRank: 1)
!948 = !DILocation(line: 0, scope: !757, inlinedAt: !921)
!949 = !DILocation(line: 1394, column: 21, scope: !759, inlinedAt: !921, atomGroup: 9, atomRank: 1)
!950 = !DILocation(line: 1395, column: 5, scope: !759, inlinedAt: !921)
!951 = !DILocation(line: 541, column: 19, scope: !680, inlinedAt: !908, atomGroup: 3, atomRank: 2)
!952 = !DILocation(line: 541, column: 17, scope: !680, inlinedAt: !908, atomGroup: 3, atomRank: 1)
!953 = !DILocation(line: 190, column: 13, scope: !900, atomGroup: 12, atomRank: 1)
!954 = !DILocation(line: 192, column: 36, scope: !900)
!955 = !DILocation(line: 192, column: 42, scope: !900)
!956 = !DILocation(line: 192, column: 32, scope: !900)
!957 = !DILocation(line: 192, column: 31, scope: !900)
!958 = !DILocation(line: 192, column: 54, scope: !900)
!959 = !DILocation(line: 192, column: 79, scope: !900)
!960 = !DILocation(line: 192, column: 75, scope: !900)
!961 = !DILocation(line: 0, scope: !774, inlinedAt: !962)
!962 = distinct !DILocation(line: 192, column: 13, scope: !900)
!963 = !DILocation(line: 546, column: 15, scope: !787, inlinedAt: !962)
!964 = !DILocation(line: 546, column: 20, scope: !787, inlinedAt: !962, atomGroup: 1, atomRank: 2)
!965 = !DILocation(line: 546, column: 20, scope: !787, inlinedAt: !962, atomGroup: 1, atomRank: 1)
!966 = !DILocation(line: 547, column: 25, scope: !791, inlinedAt: !962)
!967 = !DILocation(line: 547, column: 9, scope: !791, inlinedAt: !962)
!968 = !DILocation(line: 548, column: 20, scope: !791, inlinedAt: !962, atomGroup: 2, atomRank: 1)
!969 = !DILocation(line: 549, column: 5, scope: !791, inlinedAt: !962)
!970 = !DILocation(line: 550, column: 41, scope: !774, inlinedAt: !962)
!971 = !DILocation(line: 550, column: 34, scope: !774, inlinedAt: !962)
!972 = !DILocation(line: 550, column: 18, scope: !774, inlinedAt: !962, atomGroup: 3, atomRank: 3)
!973 = !DILocation(line: 550, column: 18, scope: !774, inlinedAt: !962, atomGroup: 3, atomRank: 2)
!974 = !DILocation(line: 550, column: 16, scope: !774, inlinedAt: !962, atomGroup: 3, atomRank: 1)
!975 = !DILocation(line: 193, column: 13, scope: !900, atomGroup: 13, atomRank: 1)
!976 = !DILocation(line: 198, column: 19, scope: !977)
!977 = distinct !DILexicalBlock(scope: !978, file: !2, line: 198, column: 13)
!978 = distinct !DILexicalBlock(scope: !862, file: !2, line: 195, column: 12)
!979 = !DILocation(line: 198, column: 19, scope: !977, atomGroup: 16, atomRank: 2)
!980 = !DILocation(line: 198, column: 19, scope: !977, atomGroup: 16, atomRank: 1)
!981 = !DILocation(line: 199, column: 13, scope: !982)
!982 = distinct !DILexicalBlock(scope: !977, file: !2, line: 198, column: 24)
!983 = !DILocation(line: 200, column: 18, scope: !982, atomGroup: 17, atomRank: 2)
!984 = !DILocation(line: 201, column: 9, scope: !982)
!985 = !DILocation(line: 0, scope: !978)
!986 = !DILocation(line: 202, column: 19, scope: !987)
!987 = distinct !DILexicalBlock(scope: !978, file: !2, line: 202, column: 13)
!988 = !DILocation(line: 202, column: 19, scope: !987, atomGroup: 18, atomRank: 2)
!989 = !DILocation(line: 202, column: 19, scope: !987, atomGroup: 18, atomRank: 1)
!990 = !DILocation(line: 203, column: 13, scope: !991)
!991 = distinct !DILexicalBlock(scope: !987, file: !2, line: 202, column: 24)
!992 = !DILocation(line: 204, column: 18, scope: !991, atomGroup: 19, atomRank: 2)
!993 = !DILocation(line: 205, column: 9, scope: !991)
!994 = !DILocation(line: 206, column: 29, scope: !978)
!995 = !DILocation(line: 206, column: 35, scope: !978)
!996 = !DILocation(line: 206, column: 25, scope: !978)
!997 = !DILocation(line: 206, column: 24, scope: !978)
!998 = !DILocation(line: 206, column: 47, scope: !978)
!999 = !DILocation(line: 206, column: 51, scope: !978)
!1000 = !DILocalVariable(name: "slot", arg: 1, scope: !1001, file: !2, line: 566, type: !567)
!1001 = distinct !DISubprogram(name: "FlashSlot_Move", scope: !2, file: !2, line: 566, type: !1002, scopeLine: 566, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !1004, keyInstructions: true)
!1002 = !DISubroutineType(types: !1003)
!1003 = !{null, !567, !683, !326}
!1004 = !{!1000, !1005, !1006}
!1005 = !DILocalVariable(name: "mtx", arg: 2, scope: !1001, file: !2, line: 566, type: !683)
!1006 = !DILocalVariable(name: "cx", arg: 3, scope: !1001, file: !2, line: 566, type: !326)
!1007 = !DILocation(line: 0, scope: !1001, inlinedAt: !1008)
!1008 = distinct !DILocation(line: 206, column: 9, scope: !978)
!1009 = !DILocation(line: 567, column: 15, scope: !1010, inlinedAt: !1008)
!1010 = distinct !DILexicalBlock(scope: !1001, file: !2, line: 567, column: 9)
!1011 = !DILocation(line: 567, column: 21, scope: !1010, inlinedAt: !1008, atomGroup: 1, atomRank: 2)
!1012 = !DILocation(line: 567, column: 21, scope: !1010, inlinedAt: !1008, atomGroup: 1, atomRank: 1)
!1013 = !DILocation(line: 568, column: 24, scope: !1014, inlinedAt: !1008)
!1014 = distinct !DILexicalBlock(scope: !1010, file: !2, line: 567, column: 27)
!1015 = !DILocalVariable(name: "shape", arg: 1, scope: !1016, file: !2, line: 1407, type: !581)
!1016 = distinct !DISubprogram(name: "FlashShape_Set", scope: !2, file: !2, line: 1407, type: !1017, scopeLine: 1407, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !1019, keyInstructions: true)
!1017 = !DISubroutineType(types: !1018)
!1018 = !{null, !581, !683, !326}
!1019 = !{!1015, !1020, !1021}
!1020 = !DILocalVariable(name: "mtx", arg: 2, scope: !1016, file: !2, line: 1407, type: !683)
!1021 = !DILocalVariable(name: "cx", arg: 3, scope: !1016, file: !2, line: 1407, type: !326)
!1022 = !DILocation(line: 0, scope: !1016, inlinedAt: !1023)
!1023 = distinct !DILocation(line: 568, column: 9, scope: !1014, inlinedAt: !1008)
!1024 = !DILocation(line: 1408, column: 13, scope: !1025, inlinedAt: !1023, atomGroup: 1, atomRank: 2)
!1025 = distinct !DILexicalBlock(scope: !1016, file: !2, line: 1408, column: 9)
!1026 = !DILocation(line: 1408, column: 13, scope: !1025, inlinedAt: !1023, atomGroup: 1, atomRank: 1)
!1027 = !DILocation(line: 1409, column: 16, scope: !1028, inlinedAt: !1023)
!1028 = distinct !DILexicalBlock(scope: !1025, file: !2, line: 1408, column: 19)
!1029 = !DILocation(line: 1409, column: 22, scope: !1028, inlinedAt: !1023, atomGroup: 2, atomRank: 1)
!1030 = !DILocation(line: 1410, column: 5, scope: !1028, inlinedAt: !1023)
!1031 = !DILocation(line: 1411, column: 12, scope: !1032, inlinedAt: !1023, atomGroup: 3, atomRank: 2)
!1032 = distinct !DILexicalBlock(scope: !1016, file: !2, line: 1411, column: 9)
!1033 = !DILocation(line: 1411, column: 12, scope: !1032, inlinedAt: !1023, atomGroup: 3, atomRank: 1)
!1034 = !DILocation(line: 1412, column: 16, scope: !1035, inlinedAt: !1023)
!1035 = distinct !DILexicalBlock(scope: !1032, file: !2, line: 1411, column: 18)
!1036 = !DILocation(line: 1412, column: 21, scope: !1035, inlinedAt: !1023, atomGroup: 4, atomRank: 1)
!1037 = !DILocation(line: 1413, column: 5, scope: !1035, inlinedAt: !1023)
!1038 = !DILocation(line: 570, column: 15, scope: !1039, inlinedAt: !1008)
!1039 = distinct !DILexicalBlock(scope: !1001, file: !2, line: 570, column: 9)
!1040 = !DILocation(line: 570, column: 20, scope: !1039, inlinedAt: !1008, atomGroup: 2, atomRank: 2)
!1041 = !DILocation(line: 570, column: 20, scope: !1039, inlinedAt: !1008, atomGroup: 2, atomRank: 1)
!1042 = !DILocation(line: 571, column: 23, scope: !1043, inlinedAt: !1008)
!1043 = distinct !DILexicalBlock(scope: !1039, file: !2, line: 570, column: 26)
!1044 = !DILocalVariable(name: "clip", arg: 1, scope: !1045, file: !2, line: 1599, type: !1048)
!1045 = distinct !DISubprogram(name: "FlashClip_Set", scope: !2, file: !2, line: 1599, type: !1046, scopeLine: 1599, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !1049, keyInstructions: true)
!1046 = !DISubroutineType(types: !1047)
!1047 = !{null, !1048, !683, !326}
!1048 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !193, size: 64)
!1049 = !{!1044, !1050, !1051}
!1050 = !DILocalVariable(name: "mtx", arg: 2, scope: !1045, file: !2, line: 1599, type: !683)
!1051 = !DILocalVariable(name: "cx", arg: 3, scope: !1045, file: !2, line: 1599, type: !326)
!1052 = !DILocation(line: 0, scope: !1045, inlinedAt: !1053)
!1053 = distinct !DILocation(line: 571, column: 9, scope: !1043, inlinedAt: !1008)
!1054 = !DILocation(line: 1600, column: 13, scope: !1055, inlinedAt: !1053, atomGroup: 1, atomRank: 2)
!1055 = distinct !DILexicalBlock(scope: !1045, file: !2, line: 1600, column: 9)
!1056 = !DILocation(line: 1600, column: 13, scope: !1055, inlinedAt: !1053, atomGroup: 1, atomRank: 1)
!1057 = !DILocation(line: 1601, column: 20, scope: !1058, inlinedAt: !1053)
!1058 = distinct !DILexicalBlock(scope: !1055, file: !2, line: 1600, column: 19)
!1059 = !DILocation(line: 1601, column: 26, scope: !1058, inlinedAt: !1053, atomGroup: 2, atomRank: 1)
!1060 = !DILocation(line: 1602, column: 5, scope: !1058, inlinedAt: !1053)
!1061 = !DILocation(line: 1603, column: 12, scope: !1062, inlinedAt: !1053, atomGroup: 3, atomRank: 2)
!1062 = distinct !DILexicalBlock(scope: !1045, file: !2, line: 1603, column: 9)
!1063 = !DILocation(line: 1603, column: 12, scope: !1062, inlinedAt: !1053, atomGroup: 3, atomRank: 1)
!1064 = !DILocation(line: 1604, column: 20, scope: !1065, inlinedAt: !1053)
!1065 = distinct !DILexicalBlock(scope: !1062, file: !2, line: 1603, column: 18)
!1066 = !DILocation(line: 1604, column: 25, scope: !1065, inlinedAt: !1053, atomGroup: 4, atomRank: 1)
!1067 = !DILocation(line: 1605, column: 5, scope: !1065, inlinedAt: !1053)
!1068 = !DILocation(line: 208, column: 1, scope: !803)
!1069 = !DILocation(line: 208, column: 1, scope: !803, atomGroup: 20, atomRank: 1)
!1070 = distinct !DISubprogram(name: "FlashTl_TagRemove", scope: !2, file: !2, line: 211, type: !544, scopeLine: 211, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !1071, keyInstructions: true)
!1071 = !{!1072, !1073, !1074, !1075, !1076, !1077, !1078}
!1072 = !DILocalVariable(name: "tl", arg: 1, scope: !1070, file: !2, line: 211, type: !470)
!1073 = !DILocalVariable(name: "data", arg: 2, scope: !1070, file: !2, line: 211, type: !347)
!1074 = !DILocalVariable(name: "ofs", arg: 3, scope: !1070, file: !2, line: 211, type: !348)
!1075 = !DILocalVariable(name: "depth", scope: !1070, file: !2, line: 212, type: !108)
!1076 = !DILocalVariable(name: "id", scope: !1070, file: !2, line: 213, type: !108)
!1077 = !DILocalVariable(name: "kind", scope: !1070, file: !2, line: 214, type: !43)
!1078 = !DILocalVariable(name: "slot", scope: !1070, file: !2, line: 215, type: !98)
!1079 = distinct !DIAssignID()
!1080 = !DILocation(line: 0, scope: !1070)
!1081 = distinct !DIAssignID()
!1082 = !DILocation(line: 212, column: 5, scope: !1070)
!1083 = !DILocation(line: 213, column: 5, scope: !1070)
!1084 = !DILocation(line: 217, column: 27, scope: !1070)
!1085 = !DILocation(line: 217, column: 25, scope: !1070)
!1086 = !DILocation(line: 217, column: 5, scope: !1070)
!1087 = !DILocation(line: 218, column: 10, scope: !1070)
!1088 = !DILocation(line: 218, column: 10, scope: !1070, atomGroup: 1, atomRank: 2)
!1089 = !DILocation(line: 218, column: 10, scope: !1070, atomGroup: 1, atomRank: 1)
!1090 = !DILocation(line: 219, column: 12, scope: !1070)
!1091 = !DILocation(line: 219, column: 12, scope: !1070, atomGroup: 2, atomRank: 2)
!1092 = !DILocation(line: 220, column: 10, scope: !1070, atomGroup: 3, atomRank: 2)
!1093 = !DILocation(line: 220, column: 10, scope: !1070, atomGroup: 3, atomRank: 1)
!1094 = !DILocation(line: 221, column: 22, scope: !1070)
!1095 = !DILocation(line: 221, column: 5, scope: !1070)
!1096 = !DILocation(line: 222, column: 10, scope: !1070)
!1097 = !DILocation(line: 222, column: 10, scope: !1070, atomGroup: 4, atomRank: 2)
!1098 = !DILocation(line: 222, column: 10, scope: !1070, atomGroup: 4, atomRank: 1)
!1099 = !DILocation(line: 223, column: 17, scope: !1070)
!1100 = !DILocation(line: 223, column: 23, scope: !1070)
!1101 = !DILocation(line: 223, column: 13, scope: !1070, atomGroup: 5, atomRank: 2)
!1102 = !DILocation(line: 224, column: 5, scope: !1070, atomGroup: 6, atomRank: 1)
!1103 = !DILocation(line: 226, column: 19, scope: !1104)
!1104 = distinct !DILexicalBlock(scope: !1105, file: !2, line: 226, column: 13)
!1105 = distinct !DILexicalBlock(scope: !1070, file: !2, line: 224, column: 19)
!1106 = !DILocation(line: 226, column: 25, scope: !1104, atomGroup: 7, atomRank: 2)
!1107 = !DILocation(line: 226, column: 25, scope: !1104, atomGroup: 7, atomRank: 1)
!1108 = !DILocation(line: 227, column: 29, scope: !1109)
!1109 = distinct !DILexicalBlock(scope: !1104, file: !2, line: 226, column: 31)
!1110 = !DILocation(line: 0, scope: !578, inlinedAt: !1111)
!1111 = distinct !DILocation(line: 227, column: 13, scope: !1109)
!1112 = !DILocation(line: 1403, column: 5, scope: !578, inlinedAt: !1111)
!1113 = !DILocation(line: 228, column: 25, scope: !1109, atomGroup: 8, atomRank: 1)
!1114 = !DILocation(line: 229, column: 9, scope: !1109)
!1115 = !DILocation(line: 232, column: 19, scope: !1116)
!1116 = distinct !DILexicalBlock(scope: !1105, file: !2, line: 232, column: 13)
!1117 = !DILocation(line: 232, column: 24, scope: !1116, atomGroup: 10, atomRank: 2)
!1118 = !DILocation(line: 232, column: 24, scope: !1116, atomGroup: 10, atomRank: 1)
!1119 = !DILocation(line: 233, column: 29, scope: !1120)
!1120 = distinct !DILexicalBlock(scope: !1116, file: !2, line: 232, column: 30)
!1121 = !DILocation(line: 233, column: 13, scope: !1120)
!1122 = !DILocation(line: 234, column: 24, scope: !1120, atomGroup: 11, atomRank: 1)
!1123 = !DILocation(line: 235, column: 9, scope: !1120)
!1124 = !DILocation(line: 238, column: 1, scope: !1070)
!1125 = !DILocation(line: 238, column: 1, scope: !1070, atomGroup: 13, atomRank: 1)
!1126 = distinct !DIAssignID()
!1127 = !DILocation(line: 0, scope: !543)
!1128 = !DILocation(line: 242, column: 5, scope: !543)
!1129 = !DILocation(line: 244, column: 27, scope: !543)
!1130 = !DILocation(line: 244, column: 25, scope: !543)
!1131 = !DILocation(line: 244, column: 5, scope: !543)
!1132 = !DILocation(line: 245, column: 10, scope: !543)
!1133 = !DILocation(line: 245, column: 10, scope: !543, atomGroup: 1, atomRank: 2)
!1134 = !DILocation(line: 245, column: 10, scope: !543, atomGroup: 1, atomRank: 1)
!1135 = !DILocation(line: 246, column: 26, scope: !543)
!1136 = !DILocation(line: 246, column: 32, scope: !543)
!1137 = !DILocation(line: 246, column: 22, scope: !543)
!1138 = !DILocation(line: 246, column: 21, scope: !543)
!1139 = !DILocation(line: 0, scope: !564, inlinedAt: !1140)
!1140 = distinct !DILocation(line: 246, column: 5, scope: !543)
!1141 = !DILocation(line: 555, column: 15, scope: !572, inlinedAt: !1140)
!1142 = !DILocation(line: 555, column: 21, scope: !572, inlinedAt: !1140, atomGroup: 1, atomRank: 2)
!1143 = !DILocation(line: 555, column: 21, scope: !572, inlinedAt: !1140, atomGroup: 1, atomRank: 1)
!1144 = !DILocation(line: 556, column: 25, scope: !576, inlinedAt: !1140)
!1145 = !DILocation(line: 0, scope: !578, inlinedAt: !1146)
!1146 = distinct !DILocation(line: 556, column: 9, scope: !576, inlinedAt: !1140)
!1147 = !DILocation(line: 1403, column: 5, scope: !578, inlinedAt: !1146)
!1148 = !DILocation(line: 557, column: 21, scope: !576, inlinedAt: !1140, atomGroup: 2, atomRank: 1)
!1149 = !DILocation(line: 558, column: 5, scope: !576, inlinedAt: !1140)
!1150 = !DILocation(line: 559, column: 15, scope: !589, inlinedAt: !1140)
!1151 = !DILocation(line: 559, column: 20, scope: !589, inlinedAt: !1140, atomGroup: 3, atomRank: 2)
!1152 = !DILocation(line: 559, column: 20, scope: !589, inlinedAt: !1140, atomGroup: 3, atomRank: 1)
!1153 = !DILocation(line: 560, column: 21, scope: !593, inlinedAt: !1140)
!1154 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !1140)
!1155 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !1140, atomGroup: 4, atomRank: 2)
!1156 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !1140, atomGroup: 4, atomRank: 1)
!1157 = !DILocation(line: 561, column: 20, scope: !593, inlinedAt: !1140, atomGroup: 5, atomRank: 1)
!1158 = !DILocation(line: 562, column: 5, scope: !593, inlinedAt: !1140)
!1159 = !DILocation(line: 247, column: 1, scope: !543)
!1160 = !DILocation(line: 247, column: 1, scope: !543, atomGroup: 2, atomRank: 1)
!1161 = distinct !DISubprogram(name: "FlashTl_TagActions", scope: !2, file: !2, line: 301, type: !544, scopeLine: 301, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !1162, keyInstructions: true)
!1162 = !{!1163, !1164, !1165, !1166, !1167, !1168, !1172, !1174, !1175, !1177, !1178, !1183}
!1163 = !DILocalVariable(name: "tl", arg: 1, scope: !1161, file: !2, line: 301, type: !470)
!1164 = !DILocalVariable(name: "data", arg: 2, scope: !1161, file: !2, line: 301, type: !347)
!1165 = !DILocalVariable(name: "ofs", arg: 3, scope: !1161, file: !2, line: 301, type: !348)
!1166 = !DILocalVariable(name: "cur", scope: !1161, file: !2, line: 302, type: !91)
!1167 = !DILocalVariable(name: "code", scope: !1161, file: !2, line: 303, type: !43)
!1168 = !DILocalVariable(name: "frame", scope: !1169, file: !2, line: 331, type: !108)
!1169 = distinct !DILexicalBlock(scope: !1170, file: !2, line: 330, column: 20)
!1170 = distinct !DILexicalBlock(scope: !1171, file: !2, line: 313, column: 23)
!1171 = distinct !DILexicalBlock(scope: !1161, file: !2, line: 310, column: 8)
!1172 = !DILocalVariable(name: "url", scope: !1173, file: !2, line: 340, type: !137)
!1173 = distinct !DILexicalBlock(scope: !1170, file: !2, line: 339, column: 20)
!1174 = !DILocalVariable(name: "arg", scope: !1173, file: !2, line: 341, type: !137)
!1175 = !DILocalVariable(name: "name", scope: !1176, file: !2, line: 368, type: !137)
!1176 = distinct !DILexicalBlock(scope: !1170, file: !2, line: 367, column: 20)
!1177 = !DILocalVariable(name: "clip", scope: !1176, file: !2, line: 369, type: !192)
!1178 = !DILocalVariable(name: "label", scope: !1179, file: !2, line: 382, type: !1180)
!1179 = distinct !DILexicalBlock(scope: !1170, file: !2, line: 381, column: 20)
!1180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 2048, elements: !1181)
!1181 = !{!1182}
!1182 = !DISubrange(count: 256)
!1183 = !DILocalVariable(name: "index", scope: !1179, file: !2, line: 383, type: !63)
!1184 = distinct !DIAssignID()
!1185 = !DILocation(line: 0, scope: !1169)
!1186 = distinct !DIAssignID()
!1187 = !DILocation(line: 0, scope: !1173)
!1188 = distinct !DIAssignID()
!1189 = distinct !DIAssignID()
!1190 = !DILocation(line: 0, scope: !1176)
!1191 = distinct !DIAssignID()
!1192 = !DILocation(line: 0, scope: !1179)
!1193 = !DILocation(line: 0, scope: !1161)
!1194 = !DILocation(line: 305, column: 13, scope: !1195)
!1195 = distinct !DILexicalBlock(scope: !1161, file: !2, line: 305, column: 9)
!1196 = !DILocation(line: 305, column: 19, scope: !1195)
!1197 = !DILocation(line: 305, column: 19, scope: !1195, atomGroup: 1, atomRank: 2)
!1198 = !DILocation(line: 305, column: 19, scope: !1195, atomGroup: 1, atomRank: 1)
!1199 = !DILocation(line: 306, column: 9, scope: !1200)
!1200 = distinct !DILexicalBlock(scope: !1195, file: !2, line: 305, column: 27)
!1201 = !DILocation(line: 307, column: 9, scope: !1200, atomGroup: 2, atomRank: 1)
!1202 = !DILocation(line: 309, column: 11, scope: !1161, atomGroup: 3, atomRank: 2)
!1203 = !DILocation(line: 310, column: 5, scope: !1161)
!1204 = !DILocation(line: 309, column: 9, scope: !1161, atomGroup: 3, atomRank: 1)
!1205 = !DILocation(line: 311, column: 21, scope: !1171)
!1206 = !DILocation(line: 311, column: 16, scope: !1171)
!1207 = !DILocation(line: 311, column: 16, scope: !1171, atomGroup: 4, atomRank: 2)
!1208 = !DILocation(line: 312, column: 14, scope: !1171, atomGroup: 5, atomRank: 2)
!1209 = !DILocation(line: 312, column: 14, scope: !1171, atomGroup: 5, atomRank: 1)
!1210 = !DILocation(line: 313, column: 9, scope: !1171, atomGroup: 6, atomRank: 1)
!1211 = !DILocation(line: 315, column: 31, scope: !1170)
!1212 = !DILocation(line: 315, column: 37, scope: !1170, atomGroup: 7, atomRank: 2)
!1213 = !DILocation(line: 315, column: 24, scope: !1170, atomGroup: 7, atomRank: 1)
!1214 = !DILocation(line: 316, column: 18, scope: !1170)
!1215 = !DILocation(line: 316, column: 24, scope: !1170)
!1216 = !DILocation(line: 316, column: 24, scope: !1170, atomGroup: 8, atomRank: 3)
!1217 = !DILocation(line: 316, column: 24, scope: !1170, atomGroup: 8, atomRank: 1)
!1218 = !DILocation(line: 317, column: 13, scope: !1170, atomGroup: 9, atomRank: 1)
!1219 = !DILocation(line: 319, column: 22, scope: !1220)
!1220 = distinct !DILexicalBlock(scope: !1170, file: !2, line: 319, column: 17)
!1221 = !DILocation(line: 319, column: 28, scope: !1220, atomGroup: 10, atomRank: 2)
!1222 = !DILocation(line: 319, column: 28, scope: !1220, atomGroup: 10, atomRank: 1)
!1223 = !DILocation(line: 320, column: 27, scope: !1224, atomGroup: 11, atomRank: 2)
!1224 = distinct !DILexicalBlock(scope: !1220, file: !2, line: 319, column: 34)
!1225 = !DILocation(line: 320, column: 27, scope: !1224, atomGroup: 11, atomRank: 1)
!1226 = !DILocation(line: 321, column: 13, scope: !1224)
!1227 = !DILocation(line: 322, column: 18, scope: !1170)
!1228 = !DILocation(line: 322, column: 24, scope: !1170)
!1229 = !DILocation(line: 322, column: 24, scope: !1170, atomGroup: 12, atomRank: 3)
!1230 = !DILocation(line: 322, column: 24, scope: !1170, atomGroup: 12, atomRank: 1)
!1231 = !DILocation(line: 323, column: 13, scope: !1170, atomGroup: 13, atomRank: 1)
!1232 = !DILocation(line: 325, column: 18, scope: !1170)
!1233 = !DILocation(line: 325, column: 24, scope: !1170)
!1234 = !DILocation(line: 325, column: 24, scope: !1170, atomGroup: 14, atomRank: 3)
!1235 = !DILocation(line: 325, column: 24, scope: !1170, atomGroup: 14, atomRank: 1)
!1236 = !DILocation(line: 326, column: 13, scope: !1170, atomGroup: 15, atomRank: 1)
!1237 = !DILocation(line: 328, column: 18, scope: !1170)
!1238 = !DILocation(line: 328, column: 24, scope: !1170)
!1239 = !DILocation(line: 328, column: 24, scope: !1170, atomGroup: 16, atomRank: 3)
!1240 = !DILocation(line: 328, column: 24, scope: !1170, atomGroup: 16, atomRank: 1)
!1241 = !DILocation(line: 329, column: 13, scope: !1170, atomGroup: 17, atomRank: 1)
!1242 = !DILocation(line: 331, column: 13, scope: !1169)
!1243 = !DILocation(line: 333, column: 33, scope: !1169)
!1244 = !DILocation(line: 333, column: 13, scope: !1169)
!1245 = !DILocation(line: 334, column: 18, scope: !1169)
!1246 = !DILocation(line: 334, column: 18, scope: !1169, atomGroup: 18, atomRank: 2)
!1247 = !DILocation(line: 334, column: 18, scope: !1169, atomGroup: 18, atomRank: 1)
!1248 = !DILocation(line: 335, column: 26, scope: !1169)
!1249 = !DILocation(line: 335, column: 32, scope: !1169, atomGroup: 19, atomRank: 2)
!1250 = !DILocation(line: 335, column: 18, scope: !1169)
!1251 = !DILocation(line: 335, column: 24, scope: !1169, atomGroup: 19, atomRank: 1)
!1252 = !DILocation(line: 336, column: 18, scope: !1169)
!1253 = !DILocation(line: 336, column: 24, scope: !1169)
!1254 = !DILocation(line: 336, column: 24, scope: !1169, atomGroup: 20, atomRank: 3)
!1255 = !DILocation(line: 336, column: 24, scope: !1169, atomGroup: 20, atomRank: 1)
!1256 = !DILocation(line: 338, column: 9, scope: !1170)
!1257 = !DILocation(line: 340, column: 13, scope: !1173)
!1258 = !DILocation(line: 341, column: 13, scope: !1173)
!1259 = !DILocation(line: 343, column: 13, scope: !1173)
!1260 = !DILocation(line: 344, column: 13, scope: !1173)
!1261 = !DILocation(line: 345, column: 13, scope: !1173)
!1262 = !DILocation(line: 346, column: 13, scope: !1173)
!1263 = !DILocation(line: 347, column: 17, scope: !1264)
!1264 = distinct !DILexicalBlock(scope: !1173, file: !2, line: 347, column: 17)
!1265 = !DILocation(line: 347, column: 36, scope: !1264, atomGroup: 22, atomRank: 2)
!1266 = !DILocation(line: 347, column: 36, scope: !1264, atomGroup: 22, atomRank: 1)
!1267 = !DILocation(line: 348, column: 21, scope: !1268)
!1268 = distinct !DILexicalBlock(scope: !1269, file: !2, line: 348, column: 21)
!1269 = distinct !DILexicalBlock(scope: !1264, file: !2, line: 347, column: 42)
!1270 = !DILocation(line: 348, column: 41, scope: !1268, atomGroup: 23, atomRank: 2)
!1271 = !DILocation(line: 348, column: 41, scope: !1268, atomGroup: 23, atomRank: 1)
!1272 = !DILocation(line: 349, column: 25, scope: !1273)
!1273 = distinct !DILexicalBlock(scope: !1268, file: !2, line: 348, column: 47)
!1274 = !DILocation(line: 349, column: 32, scope: !1273)
!1275 = !DILocation(line: 349, column: 38, scope: !1273)
!1276 = !DILocation(line: 349, column: 38, scope: !1273, atomGroup: 24, atomRank: 2)
!1277 = !DILocation(line: 349, column: 38, scope: !1273, atomGroup: 24, atomRank: 1)
!1278 = !DILocation(line: 350, column: 17, scope: !1273)
!1279 = !DILocation(line: 350, column: 28, scope: !1280)
!1280 = distinct !DILexicalBlock(scope: !1268, file: !2, line: 350, column: 28)
!1281 = !DILocation(line: 350, column: 49, scope: !1280, atomGroup: 25, atomRank: 2)
!1282 = !DILocation(line: 350, column: 49, scope: !1280, atomGroup: 25, atomRank: 1)
!1283 = !DILocation(line: 351, column: 25, scope: !1284)
!1284 = distinct !DILexicalBlock(scope: !1280, file: !2, line: 350, column: 55)
!1285 = !DILocation(line: 351, column: 32, scope: !1284)
!1286 = !DILocation(line: 351, column: 38, scope: !1284)
!1287 = !DILocation(line: 351, column: 38, scope: !1284, atomGroup: 26, atomRank: 2)
!1288 = !DILocation(line: 351, column: 38, scope: !1284, atomGroup: 26, atomRank: 1)
!1289 = !DILocation(line: 352, column: 17, scope: !1284)
!1290 = !DILocation(line: 353, column: 24, scope: !1291)
!1291 = distinct !DILexicalBlock(scope: !1264, file: !2, line: 353, column: 24)
!1292 = !DILocation(line: 353, column: 44, scope: !1291, atomGroup: 27, atomRank: 2)
!1293 = !DILocation(line: 353, column: 44, scope: !1291, atomGroup: 27, atomRank: 1)
!1294 = !DILocation(line: 354, column: 41, scope: !1295)
!1295 = distinct !DILexicalBlock(scope: !1291, file: !2, line: 353, column: 50)
!1296 = !DILocation(line: 354, column: 38, scope: !1295)
!1297 = !DILocation(line: 354, column: 21, scope: !1295)
!1298 = !DILocation(line: 354, column: 28, scope: !1295)
!1299 = !DILocation(line: 354, column: 33, scope: !1295)
!1300 = !DILocation(line: 354, column: 33, scope: !1295, atomGroup: 28, atomRank: 2)
!1301 = !DILocation(line: 354, column: 33, scope: !1295, atomGroup: 28, atomRank: 1)
!1302 = !DILocation(line: 355, column: 13, scope: !1295)
!1303 = !DILocation(line: 355, column: 24, scope: !1304)
!1304 = distinct !DILexicalBlock(scope: !1291, file: !2, line: 355, column: 24)
!1305 = !DILocation(line: 355, column: 42, scope: !1304, atomGroup: 29, atomRank: 2)
!1306 = !DILocation(line: 355, column: 42, scope: !1304, atomGroup: 29, atomRank: 1)
!1307 = !DILocation(line: 356, column: 39, scope: !1308)
!1308 = distinct !DILexicalBlock(scope: !1304, file: !2, line: 355, column: 48)
!1309 = !DILocation(line: 356, column: 36, scope: !1308)
!1310 = !DILocation(line: 356, column: 21, scope: !1308)
!1311 = !DILocation(line: 356, column: 28, scope: !1308)
!1312 = !DILocation(line: 356, column: 31, scope: !1308)
!1313 = !DILocation(line: 356, column: 31, scope: !1308, atomGroup: 30, atomRank: 2)
!1314 = !DILocation(line: 356, column: 31, scope: !1308, atomGroup: 30, atomRank: 1)
!1315 = !DILocation(line: 357, column: 13, scope: !1308)
!1316 = !DILocation(line: 357, column: 24, scope: !1317)
!1317 = distinct !DILexicalBlock(scope: !1304, file: !2, line: 357, column: 24)
!1318 = !DILocation(line: 357, column: 47, scope: !1317, atomGroup: 31, atomRank: 2)
!1319 = !DILocation(line: 357, column: 47, scope: !1317, atomGroup: 31, atomRank: 1)
!1320 = !DILocation(line: 358, column: 21, scope: !1321)
!1321 = distinct !DILexicalBlock(scope: !1322, file: !2, line: 358, column: 21)
!1322 = distinct !DILexicalBlock(scope: !1317, file: !2, line: 357, column: 53)
!1323 = !DILocation(line: 358, column: 40, scope: !1321, atomGroup: 32, atomRank: 2)
!1324 = !DILocation(line: 358, column: 40, scope: !1321, atomGroup: 32, atomRank: 1)
!1325 = !DILocation(line: 359, column: 25, scope: !1326)
!1326 = distinct !DILexicalBlock(scope: !1321, file: !2, line: 358, column: 46)
!1327 = !DILocation(line: 359, column: 32, scope: !1326)
!1328 = !DILocation(line: 359, column: 38, scope: !1326)
!1329 = !DILocation(line: 359, column: 38, scope: !1326, atomGroup: 33, atomRank: 2)
!1330 = !DILocation(line: 359, column: 38, scope: !1326, atomGroup: 33, atomRank: 1)
!1331 = !DILocation(line: 360, column: 17, scope: !1326)
!1332 = !DILocation(line: 363, column: 9, scope: !1170)
!1333 = !DILocation(line: 365, column: 18, scope: !1170, atomGroup: 35, atomRank: 2)
!1334 = !DILocation(line: 365, column: 18, scope: !1170, atomGroup: 35, atomRank: 1)
!1335 = !DILocation(line: 366, column: 13, scope: !1170, atomGroup: 36, atomRank: 1)
!1336 = !DILocation(line: 368, column: 13, scope: !1176)
!1337 = !DILocation(line: 371, column: 13, scope: !1176)
!1338 = !DILocation(line: 372, column: 13, scope: !1176)
!1339 = !DILocation(line: 373, column: 17, scope: !1340)
!1340 = distinct !DILexicalBlock(scope: !1176, file: !2, line: 373, column: 17)
!1341 = !DILocation(line: 373, column: 25, scope: !1340, atomGroup: 37, atomRank: 2)
!1342 = !DILocation(line: 373, column: 25, scope: !1340, atomGroup: 37, atomRank: 1)
!1343 = !DILocation(line: 376, column: 53, scope: !1344)
!1344 = distinct !DILexicalBlock(scope: !1340, file: !2, line: 375, column: 20)
!1345 = !DILocation(line: 376, column: 60, scope: !1344)
!1346 = !DILocation(line: 376, column: 49, scope: !1344)
!1347 = !DILocalVariable(name: "list", arg: 1, scope: !1348, file: !2, line: 1624, type: !1351)
!1348 = distinct !DISubprogram(name: "FlashClipList_FindByName", scope: !2, file: !2, line: 1624, type: !1349, scopeLine: 1624, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !1352, keyInstructions: true)
!1349 = !DISubroutineType(types: !1350)
!1350 = !{!1048, !1351, !777}
!1351 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !188, size: 64)
!1352 = !{!1347, !1353, !1354, !1355}
!1353 = !DILocalVariable(name: "name", arg: 2, scope: !1348, file: !2, line: 1624, type: !777)
!1354 = !DILocalVariable(name: "i", scope: !1348, file: !2, line: 1625, type: !59)
!1355 = !DILocalVariable(name: "clip", scope: !1348, file: !2, line: 1626, type: !192)
!1356 = !DILocation(line: 0, scope: !1348, inlinedAt: !1357)
!1357 = distinct !DILocation(line: 376, column: 24, scope: !1344)
!1358 = !DILocation(line: 1628, column: 27, scope: !1359, inlinedAt: !1357)
!1359 = distinct !DILexicalBlock(scope: !1348, file: !2, line: 1628, column: 5)
!1360 = !DILocation(line: 1628, column: 19, scope: !1359, inlinedAt: !1357, atomGroup: 137, atomRank: 1)
!1361 = !DILocation(line: 1628, column: 5, scope: !1348, inlinedAt: !1357, atomGroup: 138, atomRank: 1)
!1362 = !DILocation(line: 1626, column: 45, scope: !1348, inlinedAt: !1357, atomGroup: 1, atomRank: 2)
!1363 = !DILocation(line: 1628, column: 5, scope: !1348, inlinedAt: !1357)
!1364 = !DILocation(line: 1629, column: 20, scope: !1365, inlinedAt: !1357)
!1365 = distinct !DILexicalBlock(scope: !1366, file: !2, line: 1629, column: 13)
!1366 = distinct !DILexicalBlock(scope: !1359, file: !2, line: 1628, column: 47)
!1367 = !DILocation(line: 1629, column: 13, scope: !1365, inlinedAt: !1357)
!1368 = !DILocation(line: 1629, column: 38, scope: !1365, inlinedAt: !1357, atomGroup: 5, atomRank: 2)
!1369 = !DILocation(line: 1629, column: 38, scope: !1365, inlinedAt: !1357, atomGroup: 5, atomRank: 1)
!1370 = !DILocation(line: 1628, column: 35, scope: !1359, inlinedAt: !1357, atomGroup: 7, atomRank: 2)
!1371 = !DILocation(line: 1628, column: 43, scope: !1359, inlinedAt: !1357, atomGroup: 8, atomRank: 2)
!1372 = !DILocation(line: 1628, column: 19, scope: !1359, inlinedAt: !1357, atomGroup: 3, atomRank: 1)
!1373 = !DILocation(line: 1628, column: 5, scope: !1348, inlinedAt: !1357, atomGroup: 4, atomRank: 1)
!1374 = distinct !{!1374, !1363, !1375}
!1375 = !DILocation(line: 1632, column: 5, scope: !1348, inlinedAt: !1357)
!1376 = !DILocation(line: 376, column: 24, scope: !1344, atomGroup: 39, atomRank: 2)
!1377 = !DILocation(line: 377, column: 28, scope: !1344, atomGroup: 41, atomRank: 2)
!1378 = !DILocation(line: 377, column: 23, scope: !1344, atomGroup: 41, atomRank: 1)
!1379 = !DILocation(line: 377, column: 23, scope: !1344, atomGroup: 40, atomRank: 2)
!1380 = !DILocation(line: 0, scope: !1340)
!1381 = !DILocation(line: 380, column: 9, scope: !1170)
!1382 = !DILocation(line: 382, column: 13, scope: !1179)
!1383 = !DILocation(line: 385, column: 13, scope: !1179)
!1384 = !DILocation(line: 386, column: 13, scope: !1179)
!1385 = !DILocation(line: 387, column: 41, scope: !1179)
!1386 = !DILocation(line: 387, column: 36, scope: !1179)
!1387 = !DILocation(line: 387, column: 21, scope: !1179, atomGroup: 43, atomRank: 2)
!1388 = !DILocation(line: 388, column: 23, scope: !1389, atomGroup: 44, atomRank: 2)
!1389 = distinct !DILexicalBlock(scope: !1179, file: !2, line: 388, column: 17)
!1390 = !DILocation(line: 388, column: 23, scope: !1389, atomGroup: 44, atomRank: 1)
!1391 = !DILocation(line: 389, column: 22, scope: !1392)
!1392 = distinct !DILexicalBlock(scope: !1389, file: !2, line: 388, column: 29)
!1393 = !DILocation(line: 389, column: 28, scope: !1392, atomGroup: 45, atomRank: 1)
!1394 = !DILocation(line: 390, column: 22, scope: !1392)
!1395 = !DILocation(line: 390, column: 28, scope: !1392)
!1396 = !DILocation(line: 390, column: 28, scope: !1392, atomGroup: 46, atomRank: 3)
!1397 = !DILocation(line: 390, column: 28, scope: !1392, atomGroup: 46, atomRank: 1)
!1398 = !DILocation(line: 391, column: 13, scope: !1392)
!1399 = !DILocation(line: 393, column: 9, scope: !1170)
!1400 = !DILocation(line: 395, column: 19, scope: !1161, atomGroup: 48, atomRank: 1)
!1401 = !DILocation(line: 395, column: 5, scope: !1171, atomGroup: 49, atomRank: 1)
!1402 = distinct !{!1402, !1203, !1403}
!1403 = !DILocation(line: 395, column: 23, scope: !1161)
!1404 = !DILocation(line: 396, column: 1, scope: !1161, atomGroup: 50, atomRank: 1)
!1405 = !DISubprogram(name: "Flash_ReadMtx", scope: !113, file: !113, line: 36, type: !1406, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1406 = !DISubroutineType(types: !1407)
!1407 = !{null, !347, !683, !348}
!1408 = !DILocation(line: 0, scope: !680)
!1409 = !DILocation(line: 537, column: 15, scope: !692)
!1410 = !DILocation(line: 537, column: 21, scope: !692, atomGroup: 1, atomRank: 2)
!1411 = !DILocation(line: 537, column: 21, scope: !692, atomGroup: 1, atomRank: 1)
!1412 = !DILocation(line: 538, column: 25, scope: !696)
!1413 = !DILocation(line: 0, scope: !578, inlinedAt: !1414)
!1414 = distinct !DILocation(line: 538, column: 9, scope: !696)
!1415 = !DILocation(line: 1403, column: 5, scope: !578, inlinedAt: !1414)
!1416 = !DILocation(line: 539, column: 21, scope: !696, atomGroup: 2, atomRank: 1)
!1417 = !DILocation(line: 540, column: 5, scope: !696)
!1418 = !DILocation(line: 541, column: 44, scope: !680)
!1419 = !DILocation(line: 541, column: 37, scope: !680)
!1420 = !DILocation(line: 0, scope: !705, inlinedAt: !1421)
!1421 = distinct !DILocation(line: 541, column: 19, scope: !680)
!1422 = !DILocation(line: 0, scope: !717, inlinedAt: !1423)
!1423 = distinct !DILocation(line: 1381, column: 41, scope: !705, inlinedAt: !1421)
!1424 = !DILocation(line: 1370, column: 19, scope: !726, inlinedAt: !1423, atomGroup: 131, atomRank: 1)
!1425 = !DILocation(line: 1370, column: 5, scope: !717, inlinedAt: !1423, atomGroup: 132, atomRank: 1)
!1426 = !DILocation(line: 1368, column: 47, scope: !717, inlinedAt: !1423, atomGroup: 1, atomRank: 2)
!1427 = !DILocation(line: 1370, column: 5, scope: !717, inlinedAt: !1423)
!1428 = !DILocation(line: 1371, column: 20, scope: !731, inlinedAt: !1423)
!1429 = !DILocation(line: 1371, column: 25, scope: !731, inlinedAt: !1423, atomGroup: 5, atomRank: 2)
!1430 = !DILocation(line: 1371, column: 25, scope: !731, inlinedAt: !1423, atomGroup: 5, atomRank: 1)
!1431 = !DILocation(line: 1372, column: 20, scope: !736, inlinedAt: !1423)
!1432 = !DILocation(line: 1372, column: 13, scope: !736, inlinedAt: !1423)
!1433 = !DILocation(line: 1373, column: 13, scope: !736, inlinedAt: !1423, atomGroup: 6, atomRank: 1)
!1434 = !DILocation(line: 1370, column: 35, scope: !726, inlinedAt: !1423, atomGroup: 7, atomRank: 2)
!1435 = !DILocation(line: 1370, column: 44, scope: !726, inlinedAt: !1423, atomGroup: 8, atomRank: 2)
!1436 = !DILocation(line: 1370, column: 19, scope: !726, inlinedAt: !1423, atomGroup: 3, atomRank: 1)
!1437 = !DILocation(line: 1370, column: 5, scope: !717, inlinedAt: !1423, atomGroup: 4, atomRank: 1)
!1438 = distinct !{!1438, !1427, !1439}
!1439 = !DILocation(line: 1375, column: 5, scope: !717, inlinedAt: !1423)
!1440 = !DILocation(line: 1381, column: 41, scope: !705, inlinedAt: !1421, atomGroup: 1, atomRank: 2)
!1441 = !DILocation(line: 1383, column: 15, scope: !747, inlinedAt: !1421, atomGroup: 2, atomRank: 2)
!1442 = !DILocation(line: 1383, column: 15, scope: !747, inlinedAt: !1421, atomGroup: 2, atomRank: 1)
!1443 = !DILocation(line: 1386, column: 12, scope: !705, inlinedAt: !1421)
!1444 = !DILocation(line: 1386, column: 15, scope: !705, inlinedAt: !1421, atomGroup: 4, atomRank: 1)
!1445 = !DILocation(line: 1387, column: 17, scope: !705, inlinedAt: !1421, atomGroup: 5, atomRank: 1)
!1446 = !DILocation(line: 1388, column: 13, scope: !753, inlinedAt: !1421, atomGroup: 6, atomRank: 2)
!1447 = !DILocation(line: 0, scope: !753, inlinedAt: !1421)
!1448 = !DILocation(line: 1388, column: 13, scope: !753, inlinedAt: !1421, atomGroup: 6, atomRank: 1)
!1449 = !DILocation(line: 1389, column: 22, scope: !755, inlinedAt: !1421, atomGroup: 7, atomRank: 1)
!1450 = !DILocation(line: 1390, column: 5, scope: !755, inlinedAt: !1421)
!1451 = !DILocation(line: 1391, column: 27, scope: !1452, inlinedAt: !1421)
!1452 = distinct !DILexicalBlock(scope: !753, file: !2, line: 1390, column: 12)
!1453 = !DILocation(line: 1391, column: 9, scope: !1452, inlinedAt: !1421)
!1454 = !DILocation(line: 1393, column: 12, scope: !757, inlinedAt: !1421, atomGroup: 8, atomRank: 2)
!1455 = !DILocation(line: 0, scope: !757, inlinedAt: !1421)
!1456 = !DILocation(line: 1393, column: 12, scope: !757, inlinedAt: !1421, atomGroup: 8, atomRank: 1)
!1457 = !DILocation(line: 1394, column: 21, scope: !759, inlinedAt: !1421, atomGroup: 9, atomRank: 1)
!1458 = !DILocation(line: 1395, column: 5, scope: !759, inlinedAt: !1421)
!1459 = !DILocation(line: 1396, column: 30, scope: !1460, inlinedAt: !1421)
!1460 = distinct !DILexicalBlock(scope: !757, file: !2, line: 1395, column: 12)
!1461 = !DILocation(line: 0, scope: !323, inlinedAt: !1462)
!1462 = distinct !DILocation(line: 1396, column: 9, scope: !1460, inlinedAt: !1421)
!1463 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !1462, atomGroup: 4, atomRank: 1)
!1464 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !1462, atomGroup: 5, atomRank: 1)
!1465 = !DILocation(line: 36, column: 9, scope: !332, inlinedAt: !1462)
!1466 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !1462, atomGroup: 82, atomRank: 1)
!1467 = !DILocation(line: 37, column: 9, scope: !332, inlinedAt: !1462)
!1468 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !1462, atomGroup: 83, atomRank: 1)
!1469 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !1462, atomGroup: 87, atomRank: 1)
!1470 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !1462, atomGroup: 88, atomRank: 1)
!1471 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !1462, atomGroup: 92, atomRank: 1)
!1472 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !1462, atomGroup: 93, atomRank: 1)
!1473 = !DILocation(line: 541, column: 19, scope: !680, atomGroup: 3, atomRank: 2)
!1474 = !DILocation(line: 541, column: 17, scope: !680, atomGroup: 3, atomRank: 1)
!1475 = !DILocation(line: 542, column: 1, scope: !680, atomGroup: 4, atomRank: 1)
!1476 = !DILocation(line: 0, scope: !774)
!1477 = !DILocation(line: 546, column: 15, scope: !787)
!1478 = !DILocation(line: 546, column: 20, scope: !787, atomGroup: 1, atomRank: 2)
!1479 = !DILocation(line: 546, column: 20, scope: !787, atomGroup: 1, atomRank: 1)
!1480 = !DILocation(line: 547, column: 25, scope: !791)
!1481 = !DILocation(line: 547, column: 9, scope: !791)
!1482 = !DILocation(line: 548, column: 20, scope: !791, atomGroup: 2, atomRank: 1)
!1483 = !DILocation(line: 549, column: 5, scope: !791)
!1484 = !DILocation(line: 550, column: 41, scope: !774)
!1485 = !DILocation(line: 550, column: 34, scope: !774)
!1486 = !DILocation(line: 550, column: 18, scope: !774, atomGroup: 3, atomRank: 3)
!1487 = !DILocation(line: 550, column: 18, scope: !774, atomGroup: 3, atomRank: 2)
!1488 = !DILocation(line: 550, column: 16, scope: !774, atomGroup: 3, atomRank: 1)
!1489 = !DILocation(line: 551, column: 1, scope: !774, atomGroup: 4, atomRank: 1)
!1490 = !DISubprogram(name: "Flash_MtxIdentity", scope: !113, file: !113, line: 35, type: !1491, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1491 = !DISubroutineType(types: !1492)
!1492 = !{null, !683}
!1493 = !DISubprogram(name: "memset", scope: !2, file: !2, line: 14, type: !1494, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1494 = !DISubroutineType(types: !1495)
!1495 = !{!169, !169, !63, !59}
!1496 = !DISubprogram(name: "Flash_ReadString", scope: !113, file: !113, line: 32, type: !1497, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1497 = !DISubroutineType(types: !1498)
!1498 = !{null, !777, !347, !348}
!1499 = !DILocation(line: 0, scope: !1001)
!1500 = !DILocation(line: 567, column: 15, scope: !1010)
!1501 = !DILocation(line: 567, column: 21, scope: !1010, atomGroup: 1, atomRank: 2)
!1502 = !DILocation(line: 567, column: 21, scope: !1010, atomGroup: 1, atomRank: 1)
!1503 = !DILocation(line: 568, column: 24, scope: !1014)
!1504 = !DILocation(line: 0, scope: !1016, inlinedAt: !1505)
!1505 = distinct !DILocation(line: 568, column: 9, scope: !1014)
!1506 = !DILocation(line: 1408, column: 13, scope: !1025, inlinedAt: !1505, atomGroup: 1, atomRank: 2)
!1507 = !DILocation(line: 1408, column: 13, scope: !1025, inlinedAt: !1505, atomGroup: 1, atomRank: 1)
!1508 = !DILocation(line: 1409, column: 16, scope: !1028, inlinedAt: !1505)
!1509 = !DILocation(line: 1409, column: 22, scope: !1028, inlinedAt: !1505, atomGroup: 2, atomRank: 1)
!1510 = !DILocation(line: 1410, column: 5, scope: !1028, inlinedAt: !1505)
!1511 = !DILocation(line: 1411, column: 12, scope: !1032, inlinedAt: !1505, atomGroup: 3, atomRank: 2)
!1512 = !DILocation(line: 1411, column: 12, scope: !1032, inlinedAt: !1505, atomGroup: 3, atomRank: 1)
!1513 = !DILocation(line: 1412, column: 16, scope: !1035, inlinedAt: !1505)
!1514 = !DILocation(line: 1412, column: 21, scope: !1035, inlinedAt: !1505, atomGroup: 4, atomRank: 1)
!1515 = !DILocation(line: 1413, column: 5, scope: !1035, inlinedAt: !1505)
!1516 = !DILocation(line: 570, column: 15, scope: !1039)
!1517 = !DILocation(line: 570, column: 20, scope: !1039, atomGroup: 2, atomRank: 2)
!1518 = !DILocation(line: 570, column: 20, scope: !1039, atomGroup: 2, atomRank: 1)
!1519 = !DILocation(line: 571, column: 23, scope: !1043)
!1520 = !DILocation(line: 0, scope: !1045, inlinedAt: !1521)
!1521 = distinct !DILocation(line: 571, column: 9, scope: !1043)
!1522 = !DILocation(line: 1600, column: 13, scope: !1055, inlinedAt: !1521, atomGroup: 1, atomRank: 2)
!1523 = !DILocation(line: 1600, column: 13, scope: !1055, inlinedAt: !1521, atomGroup: 1, atomRank: 1)
!1524 = !DILocation(line: 1601, column: 20, scope: !1058, inlinedAt: !1521)
!1525 = !DILocation(line: 1601, column: 26, scope: !1058, inlinedAt: !1521, atomGroup: 2, atomRank: 1)
!1526 = !DILocation(line: 1602, column: 5, scope: !1058, inlinedAt: !1521)
!1527 = !DILocation(line: 1603, column: 12, scope: !1062, inlinedAt: !1521, atomGroup: 3, atomRank: 2)
!1528 = !DILocation(line: 1603, column: 12, scope: !1062, inlinedAt: !1521, atomGroup: 3, atomRank: 1)
!1529 = !DILocation(line: 1604, column: 20, scope: !1065, inlinedAt: !1521)
!1530 = !DILocation(line: 1604, column: 25, scope: !1065, inlinedAt: !1521, atomGroup: 4, atomRank: 1)
!1531 = !DILocation(line: 1605, column: 5, scope: !1065, inlinedAt: !1521)
!1532 = !DILocation(line: 573, column: 1, scope: !1001, atomGroup: 3, atomRank: 1)
!1533 = !DILocation(line: 0, scope: !578)
!1534 = !DILocation(line: 1403, column: 5, scope: !578)
!1535 = !DILocation(line: 1404, column: 1, scope: !578, atomGroup: 1, atomRank: 1)
!1536 = distinct !DISubprogram(name: "FlashClip_Reset", scope: !2, file: !2, line: 1609, type: !1537, scopeLine: 1609, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !1539, keyInstructions: true)
!1537 = !DISubroutineType(types: !1538)
!1538 = !{null, !1048, !63}
!1539 = !{!1540, !1541}
!1540 = !DILocalVariable(name: "clip", arg: 1, scope: !1536, file: !2, line: 1609, type: !1048)
!1541 = !DILocalVariable(name: "arg", arg: 2, scope: !1536, file: !2, line: 1609, type: !63)
!1542 = !DILocation(line: 0, scope: !1536)
!1543 = !DILocation(line: 1610, column: 5, scope: !1536)
!1544 = !DILocation(line: 1611, column: 11, scope: !1536)
!1545 = !DILocation(line: 1611, column: 17, scope: !1536, atomGroup: 1, atomRank: 1)
!1546 = !DILocation(line: 1612, column: 19, scope: !1536)
!1547 = !DILocation(line: 1612, column: 5, scope: !1536)
!1548 = !DILocation(line: 1613, column: 16, scope: !1536)
!1549 = !DILocation(line: 1613, column: 22, scope: !1536, atomGroup: 2, atomRank: 1)
!1550 = !DILocation(line: 1614, column: 35, scope: !1536)
!1551 = !DILocation(line: 1614, column: 5, scope: !1536)
!1552 = !DILocation(line: 1615, column: 38, scope: !1536)
!1553 = !DILocation(line: 0, scope: !323, inlinedAt: !1554)
!1554 = distinct !DILocation(line: 1615, column: 5, scope: !1536)
!1555 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !1554, atomGroup: 4, atomRank: 1)
!1556 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !1554, atomGroup: 5, atomRank: 1)
!1557 = !DILocation(line: 36, column: 9, scope: !332, inlinedAt: !1554)
!1558 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !1554, atomGroup: 82, atomRank: 1)
!1559 = !DILocation(line: 37, column: 9, scope: !332, inlinedAt: !1554)
!1560 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !1554, atomGroup: 83, atomRank: 1)
!1561 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !1554, atomGroup: 87, atomRank: 1)
!1562 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !1554, atomGroup: 88, atomRank: 1)
!1563 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !1554, atomGroup: 92, atomRank: 1)
!1564 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !1554, atomGroup: 93, atomRank: 1)
!1565 = !DILocation(line: 1616, column: 11, scope: !1536)
!1566 = !DILocation(line: 1616, column: 19, scope: !1536, atomGroup: 3, atomRank: 1)
!1567 = !DILocation(line: 1617, column: 11, scope: !1536)
!1568 = !DILocation(line: 1617, column: 20, scope: !1536, atomGroup: 4, atomRank: 1)
!1569 = !DILocation(line: 1618, column: 11, scope: !1536)
!1570 = !DILocation(line: 1618, column: 18, scope: !1536, atomGroup: 5, atomRank: 1)
!1571 = !DILocation(line: 1619, column: 11, scope: !1536)
!1572 = !DILocation(line: 1619, column: 19, scope: !1536, atomGroup: 6, atomRank: 1)
!1573 = !DILocalVariable(name: "tl", arg: 1, scope: !1574, file: !2, line: 425, type: !470)
!1574 = distinct !DISubprogram(name: "FlashTl_Rewind", scope: !2, file: !2, line: 425, type: !1575, scopeLine: 425, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !1577, keyInstructions: true)
!1575 = !DISubroutineType(types: !1576)
!1576 = !{null, !470, !63}
!1577 = !{!1573, !1578, !1579}
!1578 = !DILocalVariable(name: "unused", arg: 2, scope: !1574, file: !2, line: 425, type: !63)
!1579 = !DILocalVariable(name: "i", scope: !1574, file: !2, line: 426, type: !63)
!1580 = !DILocation(line: 0, scope: !1574, inlinedAt: !1581)
!1581 = distinct !DILocation(line: 1620, column: 5, scope: !1536)
!1582 = !DILocation(line: 428, column: 9, scope: !1574, inlinedAt: !1581)
!1583 = !DILocation(line: 428, column: 14, scope: !1574, inlinedAt: !1581, atomGroup: 1, atomRank: 1)
!1584 = !DILocation(line: 429, column: 9, scope: !1574, inlinedAt: !1581)
!1585 = !DILocation(line: 429, column: 15, scope: !1574, inlinedAt: !1581, atomGroup: 2, atomRank: 1)
!1586 = !DILocation(line: 430, column: 9, scope: !1574, inlinedAt: !1581)
!1587 = !DILocation(line: 430, column: 15, scope: !1574, inlinedAt: !1581, atomGroup: 3, atomRank: 1)
!1588 = !DILocation(line: 431, column: 9, scope: !1574, inlinedAt: !1581)
!1589 = !DILocation(line: 431, column: 15, scope: !1574, inlinedAt: !1581, atomGroup: 4, atomRank: 1)
!1590 = !DILocation(line: 432, column: 25, scope: !1591, inlinedAt: !1581)
!1591 = distinct !DILexicalBlock(scope: !1574, file: !2, line: 432, column: 5)
!1592 = !DILocation(line: 432, column: 19, scope: !1591, inlinedAt: !1581, atomGroup: 133, atomRank: 1)
!1593 = !DILocation(line: 432, column: 5, scope: !1574, inlinedAt: !1581, atomGroup: 134, atomRank: 1)
!1594 = !DILocation(line: 433, column: 30, scope: !1595, inlinedAt: !1581)
!1595 = distinct !DILexicalBlock(scope: !1591, file: !2, line: 432, column: 38)
!1596 = !DILocation(line: 433, column: 26, scope: !1595, inlinedAt: !1581)
!1597 = !DILocation(line: 433, column: 25, scope: !1595, inlinedAt: !1581)
!1598 = !DILocation(line: 0, scope: !564, inlinedAt: !1599)
!1599 = distinct !DILocation(line: 433, column: 9, scope: !1595, inlinedAt: !1581)
!1600 = !DILocation(line: 555, column: 15, scope: !572, inlinedAt: !1599)
!1601 = !DILocation(line: 555, column: 21, scope: !572, inlinedAt: !1599, atomGroup: 1, atomRank: 2)
!1602 = !DILocation(line: 555, column: 21, scope: !572, inlinedAt: !1599, atomGroup: 1, atomRank: 1)
!1603 = !DILocation(line: 556, column: 25, scope: !576, inlinedAt: !1599)
!1604 = !DILocation(line: 0, scope: !578, inlinedAt: !1605)
!1605 = distinct !DILocation(line: 556, column: 9, scope: !576, inlinedAt: !1599)
!1606 = !DILocation(line: 1403, column: 5, scope: !578, inlinedAt: !1605)
!1607 = !DILocation(line: 557, column: 21, scope: !576, inlinedAt: !1599, atomGroup: 2, atomRank: 1)
!1608 = !DILocation(line: 558, column: 5, scope: !576, inlinedAt: !1599)
!1609 = !DILocation(line: 559, column: 15, scope: !589, inlinedAt: !1599)
!1610 = !DILocation(line: 559, column: 20, scope: !589, inlinedAt: !1599, atomGroup: 3, atomRank: 2)
!1611 = !DILocation(line: 559, column: 20, scope: !589, inlinedAt: !1599, atomGroup: 3, atomRank: 1)
!1612 = !DILocation(line: 560, column: 21, scope: !593, inlinedAt: !1599)
!1613 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !1599)
!1614 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !1599, atomGroup: 4, atomRank: 2)
!1615 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !1599, atomGroup: 4, atomRank: 1)
!1616 = !DILocation(line: 561, column: 20, scope: !593, inlinedAt: !1599, atomGroup: 5, atomRank: 1)
!1617 = !DILocation(line: 562, column: 5, scope: !593, inlinedAt: !1599)
!1618 = !DILocation(line: 432, column: 34, scope: !1591, inlinedAt: !1581, atomGroup: 8, atomRank: 2)
!1619 = !DILocation(line: 432, column: 21, scope: !1591, inlinedAt: !1581)
!1620 = !DILocation(line: 432, column: 19, scope: !1591, inlinedAt: !1581, atomGroup: 6, atomRank: 1)
!1621 = !DILocation(line: 432, column: 5, scope: !1574, inlinedAt: !1581, atomGroup: 7, atomRank: 1)
!1622 = distinct !{!1622, !1623, !1624}
!1623 = !DILocation(line: 432, column: 5, scope: !1574, inlinedAt: !1581)
!1624 = !DILocation(line: 434, column: 5, scope: !1574, inlinedAt: !1581)
!1625 = !DILocation(line: 1621, column: 1, scope: !1536, atomGroup: 7, atomRank: 1)
!1626 = !DILocation(line: 0, scope: !564)
!1627 = !DILocation(line: 555, column: 15, scope: !572)
!1628 = !DILocation(line: 555, column: 21, scope: !572, atomGroup: 1, atomRank: 2)
!1629 = !DILocation(line: 555, column: 21, scope: !572, atomGroup: 1, atomRank: 1)
!1630 = !DILocation(line: 556, column: 25, scope: !576)
!1631 = !DILocation(line: 0, scope: !578, inlinedAt: !1632)
!1632 = distinct !DILocation(line: 556, column: 9, scope: !576)
!1633 = !DILocation(line: 1403, column: 5, scope: !578, inlinedAt: !1632)
!1634 = !DILocation(line: 557, column: 21, scope: !576, atomGroup: 2, atomRank: 1)
!1635 = !DILocation(line: 558, column: 5, scope: !576)
!1636 = !DILocation(line: 559, column: 15, scope: !589)
!1637 = !DILocation(line: 559, column: 20, scope: !589, atomGroup: 3, atomRank: 2)
!1638 = !DILocation(line: 559, column: 20, scope: !589, atomGroup: 3, atomRank: 1)
!1639 = !DILocation(line: 560, column: 21, scope: !593)
!1640 = !DILocation(line: 560, column: 27, scope: !593)
!1641 = !DILocation(line: 560, column: 27, scope: !593, atomGroup: 4, atomRank: 2)
!1642 = !DILocation(line: 560, column: 27, scope: !593, atomGroup: 4, atomRank: 1)
!1643 = !DILocation(line: 561, column: 20, scope: !593, atomGroup: 5, atomRank: 1)
!1644 = !DILocation(line: 562, column: 5, scope: !593)
!1645 = !DILocation(line: 563, column: 1, scope: !564, atomGroup: 6, atomRank: 1)
!1646 = distinct !DISubprogram(name: "FlashTl_SkipActions", scope: !2, file: !2, line: 250, type: !544, scopeLine: 250, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !1647, keyInstructions: true)
!1647 = !{!1648, !1649, !1650, !1651, !1652, !1653, !1654, !1655}
!1648 = !DILocalVariable(name: "tl", arg: 1, scope: !1646, file: !2, line: 250, type: !470)
!1649 = !DILocalVariable(name: "data", arg: 2, scope: !1646, file: !2, line: 250, type: !347)
!1650 = !DILocalVariable(name: "ofs", arg: 3, scope: !1646, file: !2, line: 250, type: !348)
!1651 = !DILocalVariable(name: "url", scope: !1646, file: !2, line: 251, type: !137)
!1652 = !DILocalVariable(name: "arg", scope: !1646, file: !2, line: 252, type: !137)
!1653 = !DILocalVariable(name: "name", scope: !1646, file: !2, line: 253, type: !137)
!1654 = !DILocalVariable(name: "label", scope: !1646, file: !2, line: 254, type: !1180)
!1655 = !DILocalVariable(name: "code", scope: !1646, file: !2, line: 255, type: !43)
!1656 = distinct !DIAssignID()
!1657 = !DILocation(line: 0, scope: !1646)
!1658 = distinct !DIAssignID()
!1659 = distinct !DIAssignID()
!1660 = distinct !DIAssignID()
!1661 = !DILocation(line: 251, column: 5, scope: !1646)
!1662 = !DILocation(line: 252, column: 5, scope: !1646)
!1663 = !DILocation(line: 253, column: 5, scope: !1646)
!1664 = !DILocation(line: 254, column: 5, scope: !1646)
!1665 = !DILocation(line: 257, column: 5, scope: !1646)
!1666 = !DILocation(line: 258, column: 21, scope: !1667)
!1667 = distinct !DILexicalBlock(scope: !1646, file: !2, line: 257, column: 8)
!1668 = !DILocation(line: 258, column: 16, scope: !1667)
!1669 = !DILocation(line: 258, column: 16, scope: !1667, atomGroup: 1, atomRank: 2)
!1670 = !DILocation(line: 259, column: 14, scope: !1667, atomGroup: 2, atomRank: 2)
!1671 = !DILocation(line: 259, column: 14, scope: !1667, atomGroup: 2, atomRank: 1)
!1672 = !DILocation(line: 260, column: 9, scope: !1667, atomGroup: 3, atomRank: 1)
!1673 = !DILocation(line: 262, column: 18, scope: !1674, atomGroup: 4, atomRank: 2)
!1674 = distinct !DILexicalBlock(scope: !1667, file: !2, line: 260, column: 23)
!1675 = !DILocation(line: 262, column: 18, scope: !1674, atomGroup: 4, atomRank: 1)
!1676 = !DILocation(line: 263, column: 13, scope: !1674, atomGroup: 5, atomRank: 1)
!1677 = !DILocation(line: 265, column: 13, scope: !1674)
!1678 = !DILocation(line: 266, column: 13, scope: !1674)
!1679 = !DILocation(line: 267, column: 13, scope: !1674)
!1680 = !DILocation(line: 268, column: 13, scope: !1674)
!1681 = !DILocation(line: 269, column: 17, scope: !1682)
!1682 = distinct !DILexicalBlock(scope: !1674, file: !2, line: 269, column: 17)
!1683 = !DILocation(line: 269, column: 36, scope: !1682, atomGroup: 6, atomRank: 2)
!1684 = !DILocation(line: 269, column: 36, scope: !1682, atomGroup: 6, atomRank: 1)
!1685 = !DILocation(line: 270, column: 21, scope: !1686)
!1686 = distinct !DILexicalBlock(scope: !1687, file: !2, line: 270, column: 21)
!1687 = distinct !DILexicalBlock(scope: !1682, file: !2, line: 269, column: 42)
!1688 = !DILocation(line: 270, column: 41, scope: !1686, atomGroup: 7, atomRank: 2)
!1689 = !DILocation(line: 270, column: 41, scope: !1686, atomGroup: 7, atomRank: 1)
!1690 = !DILocation(line: 271, column: 25, scope: !1691)
!1691 = distinct !DILexicalBlock(scope: !1686, file: !2, line: 270, column: 47)
!1692 = !DILocation(line: 271, column: 32, scope: !1691)
!1693 = !DILocation(line: 271, column: 38, scope: !1691)
!1694 = !DILocation(line: 271, column: 38, scope: !1691, atomGroup: 8, atomRank: 2)
!1695 = !DILocation(line: 271, column: 38, scope: !1691, atomGroup: 8, atomRank: 1)
!1696 = !DILocation(line: 272, column: 17, scope: !1691)
!1697 = !DILocation(line: 272, column: 28, scope: !1698)
!1698 = distinct !DILexicalBlock(scope: !1686, file: !2, line: 272, column: 28)
!1699 = !DILocation(line: 272, column: 49, scope: !1698, atomGroup: 9, atomRank: 2)
!1700 = !DILocation(line: 272, column: 49, scope: !1698, atomGroup: 9, atomRank: 1)
!1701 = !DILocation(line: 273, column: 25, scope: !1702)
!1702 = distinct !DILexicalBlock(scope: !1698, file: !2, line: 272, column: 55)
!1703 = !DILocation(line: 273, column: 32, scope: !1702)
!1704 = !DILocation(line: 273, column: 38, scope: !1702)
!1705 = !DILocation(line: 273, column: 38, scope: !1702, atomGroup: 10, atomRank: 2)
!1706 = !DILocation(line: 273, column: 38, scope: !1702, atomGroup: 10, atomRank: 1)
!1707 = !DILocation(line: 274, column: 17, scope: !1702)
!1708 = !DILocation(line: 278, column: 18, scope: !1674, atomGroup: 12, atomRank: 2)
!1709 = !DILocation(line: 278, column: 18, scope: !1674, atomGroup: 12, atomRank: 1)
!1710 = !DILocation(line: 279, column: 13, scope: !1674, atomGroup: 13, atomRank: 1)
!1711 = !DILocation(line: 281, column: 13, scope: !1674)
!1712 = !DILocation(line: 282, column: 13, scope: !1674)
!1713 = !DILocation(line: 283, column: 13, scope: !1674, atomGroup: 14, atomRank: 1)
!1714 = !DILocation(line: 285, column: 13, scope: !1674)
!1715 = !DILocation(line: 286, column: 13, scope: !1674)
!1716 = !DILocation(line: 287, column: 13, scope: !1674, atomGroup: 15, atomRank: 1)
!1717 = !DILocation(line: 295, column: 1, scope: !1646)
!1718 = !DILocation(line: 295, column: 1, scope: !1646, atomGroup: 19, atomRank: 1)
!1719 = !DISubprogram(name: "strcmp", scope: !2, file: !2, line: 15, type: !1720, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1720 = !DISubroutineType(types: !1721)
!1721 = !{!63, !1722, !1722}
!1722 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !312, size: 64)
!1723 = !DISubprogram(name: "atoi", scope: !2, file: !2, line: 17, type: !1724, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1724 = !DISubroutineType(types: !1725)
!1725 = !{!63, !1722}
!1726 = !DILocation(line: 0, scope: !1348)
!1727 = !DILocation(line: 1628, column: 27, scope: !1359)
!1728 = !DILocation(line: 1628, column: 19, scope: !1359, atomGroup: 137, atomRank: 1)
!1729 = !DILocation(line: 1628, column: 5, scope: !1348, atomGroup: 138, atomRank: 1)
!1730 = !DILocation(line: 1626, column: 45, scope: !1348, atomGroup: 1, atomRank: 2)
!1731 = !DILocation(line: 1628, column: 5, scope: !1348)
!1732 = !DILocation(line: 1629, column: 20, scope: !1365)
!1733 = !DILocation(line: 1629, column: 13, scope: !1365)
!1734 = !DILocation(line: 1629, column: 38, scope: !1365, atomGroup: 5, atomRank: 2)
!1735 = !DILocation(line: 1629, column: 38, scope: !1365, atomGroup: 5, atomRank: 1)
!1736 = !DILocation(line: 1628, column: 35, scope: !1359, atomGroup: 7, atomRank: 2)
!1737 = !DILocation(line: 1628, column: 43, scope: !1359, atomGroup: 8, atomRank: 2)
!1738 = !DILocation(line: 1628, column: 19, scope: !1359, atomGroup: 3, atomRank: 1)
!1739 = !DILocation(line: 1628, column: 5, scope: !1348, atomGroup: 4, atomRank: 1)
!1740 = distinct !{!1740, !1731, !1741}
!1741 = !DILocation(line: 1632, column: 5, scope: !1348)
!1742 = !DILocation(line: 1634, column: 1, scope: !1348, atomGroup: 11, atomRank: 1)
!1743 = !DISubprogram(name: "Flash_FindName", scope: !113, file: !113, line: 31, type: !1744, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1744 = !DISubroutineType(types: !1745)
!1745 = !{!63, !347, !777}
!1746 = distinct !DISubprogram(name: "FlashTl_Init", scope: !2, file: !2, line: 399, type: !1747, scopeLine: 399, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !1749, keyInstructions: true)
!1747 = !DISubroutineType(types: !1748)
!1748 = !{null, !470, !347, !36}
!1749 = !{!1750, !1751, !1752, !1753}
!1750 = !DILocalVariable(name: "tl", arg: 1, scope: !1746, file: !2, line: 399, type: !470)
!1751 = !DILocalVariable(name: "record", arg: 2, scope: !1746, file: !2, line: 399, type: !347)
!1752 = !DILocalVariable(name: "owner", arg: 3, scope: !1746, file: !2, line: 399, type: !36)
!1753 = !DILocalVariable(name: "hdr", scope: !1746, file: !2, line: 400, type: !1754)
!1754 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashTag", file: !113, line: 18, baseType: !1755)
!1755 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashTag", file: !113, line: 13, size: 64, elements: !1756)
!1756 = !{!1757, !1758, !1759, !1760}
!1757 = !DIDerivedType(tag: DW_TAG_member, name: "code", scope: !1755, file: !113, line: 14, baseType: !43, size: 8)
!1758 = !DIDerivedType(tag: DW_TAG_member, name: "unk01", scope: !1755, file: !113, line: 15, baseType: !43, size: 8, offset: 8)
!1759 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1755, file: !113, line: 16, baseType: !108, size: 16, offset: 16)
!1760 = !DIDerivedType(tag: DW_TAG_member, name: "size", scope: !1755, file: !113, line: 17, baseType: !59, size: 32, offset: 32)
!1761 = distinct !DIAssignID()
!1762 = !DILocation(line: 0, scope: !1746)
!1763 = !DILocation(line: 400, column: 5, scope: !1746)
!1764 = !DILocation(line: 402, column: 5, scope: !1746)
!1765 = !DILocation(line: 403, column: 5, scope: !1746)
!1766 = !DILocation(line: 404, column: 5, scope: !1746)
!1767 = !DILocation(line: 405, column: 12, scope: !1746, atomGroup: 1, atomRank: 2)
!1768 = !DILocation(line: 406, column: 17, scope: !1746, atomGroup: 2, atomRank: 2)
!1769 = !DILocation(line: 406, column: 15, scope: !1746, atomGroup: 2, atomRank: 1)
!1770 = !DILocation(line: 407, column: 22, scope: !1746)
!1771 = !DILocation(line: 407, column: 22, scope: !1746, atomGroup: 3, atomRank: 2)
!1772 = !DILocation(line: 407, column: 9, scope: !1746)
!1773 = !DILocation(line: 407, column: 16, scope: !1746, atomGroup: 3, atomRank: 1)
!1774 = !DILocation(line: 408, column: 18, scope: !1746, atomGroup: 4, atomRank: 2)
!1775 = !DILocation(line: 408, column: 9, scope: !1746)
!1776 = !DILocation(line: 408, column: 16, scope: !1746, atomGroup: 4, atomRank: 1)
!1777 = !DILocation(line: 409, column: 13, scope: !1778)
!1778 = distinct !DILexicalBlock(scope: !1746, file: !2, line: 409, column: 9)
!1779 = !DILocation(line: 409, column: 19, scope: !1778, atomGroup: 5, atomRank: 2)
!1780 = !DILocation(line: 409, column: 19, scope: !1778, atomGroup: 5, atomRank: 1)
!1781 = !DILocation(line: 410, column: 32, scope: !1782)
!1782 = distinct !DILexicalBlock(scope: !1778, file: !2, line: 409, column: 25)
!1783 = !DILocation(line: 410, column: 43, scope: !1782)
!1784 = !DILocation(line: 410, column: 21, scope: !1782, atomGroup: 6, atomRank: 3)
!1785 = !DILocation(line: 410, column: 21, scope: !1782, atomGroup: 6, atomRank: 2)
!1786 = !DILocation(line: 410, column: 19, scope: !1782, atomGroup: 6, atomRank: 1)
!1787 = !DILocation(line: 411, column: 34, scope: !1782)
!1788 = !DILocation(line: 411, column: 30, scope: !1782)
!1789 = !DILocation(line: 411, column: 41, scope: !1782)
!1790 = !DILocation(line: 411, column: 9, scope: !1782)
!1791 = !DILocation(line: 412, column: 5, scope: !1782)
!1792 = !DILocation(line: 413, column: 1, scope: !1746)
!1793 = !DILocation(line: 413, column: 1, scope: !1746, atomGroup: 7, atomRank: 1)
!1794 = !DISubprogram(name: "Heap_Alloc", scope: !1795, file: !1795, line: 23, type: !1796, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1795 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!1796 = !DISubroutineType(types: !1797)
!1797 = !{!169, !63, !59, !63, !63}
!1798 = distinct !DISubprogram(name: "FlashTl_Term", scope: !2, file: !2, line: 416, type: !1799, scopeLine: 416, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !1801, keyInstructions: true)
!1799 = !DISubroutineType(types: !1800)
!1800 = !{null, !470}
!1801 = !{!1802}
!1802 = !DILocalVariable(name: "tl", arg: 1, scope: !1798, file: !2, line: 416, type: !470)
!1803 = !DILocation(line: 0, scope: !1798)
!1804 = !DILocation(line: 417, column: 13, scope: !1805)
!1805 = distinct !DILexicalBlock(scope: !1798, file: !2, line: 417, column: 9)
!1806 = !DILocation(line: 417, column: 19, scope: !1805, atomGroup: 1, atomRank: 2)
!1807 = !DILocation(line: 417, column: 19, scope: !1805, atomGroup: 1, atomRank: 1)
!1808 = !DILocation(line: 418, column: 19, scope: !1809)
!1809 = distinct !DILexicalBlock(scope: !1805, file: !2, line: 417, column: 25)
!1810 = !DILocation(line: 418, column: 9, scope: !1809)
!1811 = !DILocation(line: 419, column: 19, scope: !1809, atomGroup: 2, atomRank: 1)
!1812 = !DILocation(line: 420, column: 5, scope: !1809)
!1813 = !DILocation(line: 421, column: 5, scope: !1798)
!1814 = !DILocation(line: 422, column: 1, scope: !1798, atomGroup: 3, atomRank: 1)
!1815 = !DISubprogram(name: "Heap_Free", scope: !1795, file: !1795, line: 24, type: !167, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1816 = !DILocation(line: 0, scope: !1574)
!1817 = !DILocation(line: 428, column: 9, scope: !1574)
!1818 = !DILocation(line: 428, column: 14, scope: !1574, atomGroup: 1, atomRank: 1)
!1819 = !DILocation(line: 429, column: 9, scope: !1574)
!1820 = !DILocation(line: 429, column: 15, scope: !1574, atomGroup: 2, atomRank: 1)
!1821 = !DILocation(line: 430, column: 9, scope: !1574)
!1822 = !DILocation(line: 430, column: 15, scope: !1574, atomGroup: 3, atomRank: 1)
!1823 = !DILocation(line: 431, column: 9, scope: !1574)
!1824 = !DILocation(line: 431, column: 15, scope: !1574, atomGroup: 4, atomRank: 1)
!1825 = !DILocation(line: 432, column: 25, scope: !1591)
!1826 = !DILocation(line: 432, column: 19, scope: !1591, atomGroup: 133, atomRank: 1)
!1827 = !DILocation(line: 432, column: 5, scope: !1574, atomGroup: 134, atomRank: 1)
!1828 = !DILocation(line: 433, column: 30, scope: !1595)
!1829 = !DILocation(line: 433, column: 26, scope: !1595)
!1830 = !DILocation(line: 433, column: 25, scope: !1595)
!1831 = !DILocation(line: 0, scope: !564, inlinedAt: !1832)
!1832 = distinct !DILocation(line: 433, column: 9, scope: !1595)
!1833 = !DILocation(line: 555, column: 15, scope: !572, inlinedAt: !1832)
!1834 = !DILocation(line: 555, column: 21, scope: !572, inlinedAt: !1832, atomGroup: 1, atomRank: 2)
!1835 = !DILocation(line: 555, column: 21, scope: !572, inlinedAt: !1832, atomGroup: 1, atomRank: 1)
!1836 = !DILocation(line: 556, column: 25, scope: !576, inlinedAt: !1832)
!1837 = !DILocation(line: 0, scope: !578, inlinedAt: !1838)
!1838 = distinct !DILocation(line: 556, column: 9, scope: !576, inlinedAt: !1832)
!1839 = !DILocation(line: 1403, column: 5, scope: !578, inlinedAt: !1838)
!1840 = !DILocation(line: 557, column: 21, scope: !576, inlinedAt: !1832, atomGroup: 2, atomRank: 1)
!1841 = !DILocation(line: 558, column: 5, scope: !576, inlinedAt: !1832)
!1842 = !DILocation(line: 559, column: 15, scope: !589, inlinedAt: !1832)
!1843 = !DILocation(line: 559, column: 20, scope: !589, inlinedAt: !1832, atomGroup: 3, atomRank: 2)
!1844 = !DILocation(line: 559, column: 20, scope: !589, inlinedAt: !1832, atomGroup: 3, atomRank: 1)
!1845 = !DILocation(line: 560, column: 21, scope: !593, inlinedAt: !1832)
!1846 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !1832)
!1847 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !1832, atomGroup: 4, atomRank: 2)
!1848 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !1832, atomGroup: 4, atomRank: 1)
!1849 = !DILocation(line: 561, column: 20, scope: !593, inlinedAt: !1832, atomGroup: 5, atomRank: 1)
!1850 = !DILocation(line: 562, column: 5, scope: !593, inlinedAt: !1832)
!1851 = !DILocation(line: 432, column: 34, scope: !1591, atomGroup: 8, atomRank: 2)
!1852 = !DILocation(line: 432, column: 21, scope: !1591)
!1853 = !DILocation(line: 432, column: 19, scope: !1591, atomGroup: 6, atomRank: 1)
!1854 = !DILocation(line: 432, column: 5, scope: !1574, atomGroup: 7, atomRank: 1)
!1855 = distinct !{!1855, !1856, !1857}
!1856 = !DILocation(line: 432, column: 5, scope: !1574)
!1857 = !DILocation(line: 434, column: 5, scope: !1574)
!1858 = !DILocation(line: 435, column: 1, scope: !1574, atomGroup: 10, atomRank: 1)
!1859 = distinct !DISubprogram(name: "FlashTl_Advance", scope: !2, file: !2, line: 443, type: !1860, scopeLine: 443, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !1862, keyInstructions: true)
!1860 = !DISubroutineType(types: !1861)
!1861 = !{null, !470, !59, !43, !43}
!1862 = !{!1863, !1864, !1865, !1866, !1867, !1868, !1869, !1870, !1871, !1881, !1882, !1884}
!1863 = !DILocalVariable(name: "tl", arg: 1, scope: !1859, file: !2, line: 443, type: !470)
!1864 = !DILocalVariable(name: "count", arg: 2, scope: !1859, file: !2, line: 443, type: !59)
!1865 = !DILocalVariable(name: "children", arg: 3, scope: !1859, file: !2, line: 443, type: !43)
!1866 = !DILocalVariable(name: "force", arg: 4, scope: !1859, file: !2, line: 443, type: !43)
!1867 = !DILocalVariable(name: "n", scope: !1859, file: !2, line: 444, type: !59)
!1868 = !DILocalVariable(name: "i", scope: !1859, file: !2, line: 445, type: !59)
!1869 = !DILocalVariable(name: "target", scope: !1859, file: !2, line: 446, type: !59)
!1870 = !DILocalVariable(name: "start", scope: !1859, file: !2, line: 447, type: !59)
!1871 = !DILocalVariable(name: "__r2l1", scope: !1872, file: !2, line: 461, type: !347)
!1872 = distinct !DILexicalBlock(scope: !1873, file: !2, line: 461, column: 22)
!1873 = distinct !DILexicalBlock(scope: !1874, file: !2, line: 460, column: 50)
!1874 = distinct !DILexicalBlock(scope: !1875, file: !2, line: 460, column: 17)
!1875 = distinct !DILexicalBlock(scope: !1876, file: !2, line: 451, column: 35)
!1876 = distinct !DILexicalBlock(scope: !1877, file: !2, line: 451, column: 17)
!1877 = distinct !DILexicalBlock(scope: !1878, file: !2, line: 450, column: 40)
!1878 = distinct !DILexicalBlock(scope: !1879, file: !2, line: 450, column: 13)
!1879 = distinct !DILexicalBlock(scope: !1880, file: !2, line: 449, column: 33)
!1880 = distinct !DILexicalBlock(scope: !1859, file: !2, line: 449, column: 5)
!1881 = !DILocalVariable(name: "__r2l2", scope: !1872, file: !2, line: 461, type: !470)
!1882 = !DILocalVariable(name: "__r2l3", scope: !1883, file: !2, line: 466, type: !347)
!1883 = distinct !DILexicalBlock(scope: !1877, file: !2, line: 466, column: 14)
!1884 = !DILocalVariable(name: "__r2l4", scope: !1883, file: !2, line: 466, type: !470)
!1885 = !DILocation(line: 0, scope: !1859)
!1886 = !DILocation(line: 449, column: 19, scope: !1880, atomGroup: 145, atomRank: 1)
!1887 = !DILocation(line: 449, column: 5, scope: !1859, atomGroup: 146, atomRank: 1)
!1888 = !DILocation(line: 450, column: 17, scope: !1878)
!1889 = !DILocation(line: 450, column: 13, scope: !1878)
!1890 = !DILocation(line: 450, column: 23, scope: !1878)
!1891 = !DILocation(line: 450, column: 23, scope: !1878, atomGroup: 4, atomRank: 2)
!1892 = !DILocation(line: 450, column: 23, scope: !1878, atomGroup: 4, atomRank: 1)
!1893 = !DILocation(line: 451, column: 27, scope: !1876)
!1894 = !DILocation(line: 451, column: 27, scope: !1876, atomGroup: 5, atomRank: 2)
!1895 = !DILocation(line: 466, column: 70, scope: !1883)
!1896 = !DILocation(line: 451, column: 27, scope: !1876, atomGroup: 5, atomRank: 1)
!1897 = !DILocation(line: 453, column: 31, scope: !1898)
!1898 = distinct !DILexicalBlock(scope: !1875, file: !2, line: 453, column: 21)
!1899 = !DILocation(line: 453, column: 31, scope: !1898, atomGroup: 7, atomRank: 2)
!1900 = !DILocation(line: 453, column: 31, scope: !1898, atomGroup: 7, atomRank: 1)
!1901 = !DILocation(line: 454, column: 33, scope: !1902, atomGroup: 8, atomRank: 2)
!1902 = distinct !DILexicalBlock(scope: !1898, file: !2, line: 453, column: 39)
!1903 = !DILocation(line: 455, column: 17, scope: !1902)
!1904 = !DILocation(line: 0, scope: !1574, inlinedAt: !1905)
!1905 = distinct !DILocation(line: 456, column: 21, scope: !1906)
!1906 = distinct !DILexicalBlock(scope: !1898, file: !2, line: 455, column: 24)
!1907 = !DILocation(line: 428, column: 14, scope: !1574, inlinedAt: !1905, atomGroup: 1, atomRank: 1)
!1908 = !DILocation(line: 429, column: 15, scope: !1574, inlinedAt: !1905, atomGroup: 2, atomRank: 1)
!1909 = !DILocation(line: 430, column: 15, scope: !1574, inlinedAt: !1905, atomGroup: 3, atomRank: 1)
!1910 = !DILocation(line: 431, column: 15, scope: !1574, inlinedAt: !1905, atomGroup: 4, atomRank: 1)
!1911 = !DILocation(line: 432, column: 25, scope: !1591, inlinedAt: !1905)
!1912 = !DILocation(line: 432, column: 19, scope: !1591, inlinedAt: !1905, atomGroup: 133, atomRank: 1)
!1913 = !DILocation(line: 432, column: 5, scope: !1574, inlinedAt: !1905, atomGroup: 134, atomRank: 1)
!1914 = !DILocation(line: 433, column: 30, scope: !1595, inlinedAt: !1905)
!1915 = !DILocation(line: 433, column: 26, scope: !1595, inlinedAt: !1905)
!1916 = !DILocation(line: 433, column: 25, scope: !1595, inlinedAt: !1905)
!1917 = !DILocation(line: 0, scope: !564, inlinedAt: !1918)
!1918 = distinct !DILocation(line: 433, column: 9, scope: !1595, inlinedAt: !1905)
!1919 = !DILocation(line: 555, column: 15, scope: !572, inlinedAt: !1918)
!1920 = !DILocation(line: 555, column: 21, scope: !572, inlinedAt: !1918, atomGroup: 1, atomRank: 2)
!1921 = !DILocation(line: 555, column: 21, scope: !572, inlinedAt: !1918, atomGroup: 1, atomRank: 1)
!1922 = !DILocation(line: 556, column: 25, scope: !576, inlinedAt: !1918)
!1923 = !DILocation(line: 0, scope: !578, inlinedAt: !1924)
!1924 = distinct !DILocation(line: 556, column: 9, scope: !576, inlinedAt: !1918)
!1925 = !DILocation(line: 1403, column: 5, scope: !578, inlinedAt: !1924)
!1926 = !DILocation(line: 557, column: 21, scope: !576, inlinedAt: !1918, atomGroup: 2, atomRank: 1)
!1927 = !DILocation(line: 558, column: 5, scope: !576, inlinedAt: !1918)
!1928 = !DILocation(line: 559, column: 15, scope: !589, inlinedAt: !1918)
!1929 = !DILocation(line: 559, column: 20, scope: !589, inlinedAt: !1918, atomGroup: 3, atomRank: 2)
!1930 = !DILocation(line: 559, column: 20, scope: !589, inlinedAt: !1918, atomGroup: 3, atomRank: 1)
!1931 = !DILocation(line: 560, column: 21, scope: !593, inlinedAt: !1918)
!1932 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !1918)
!1933 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !1918, atomGroup: 4, atomRank: 2)
!1934 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !1918, atomGroup: 4, atomRank: 1)
!1935 = !DILocation(line: 561, column: 20, scope: !593, inlinedAt: !1918, atomGroup: 5, atomRank: 1)
!1936 = !DILocation(line: 562, column: 5, scope: !593, inlinedAt: !1918)
!1937 = !DILocation(line: 432, column: 34, scope: !1591, inlinedAt: !1905, atomGroup: 8, atomRank: 2)
!1938 = !DILocation(line: 432, column: 21, scope: !1591, inlinedAt: !1905)
!1939 = !DILocation(line: 432, column: 19, scope: !1591, inlinedAt: !1905, atomGroup: 6, atomRank: 1)
!1940 = !DILocation(line: 432, column: 5, scope: !1574, inlinedAt: !1905, atomGroup: 7, atomRank: 1)
!1941 = distinct !{!1941, !1942, !1943}
!1942 = !DILocation(line: 432, column: 5, scope: !1574, inlinedAt: !1905)
!1943 = !DILocation(line: 434, column: 5, scope: !1574, inlinedAt: !1905)
!1944 = !DILocation(line: 459, column: 27, scope: !1875)
!1945 = !DILocation(line: 0, scope: !1898)
!1946 = !DILocation(line: 459, column: 27, scope: !1875, atomGroup: 10, atomRank: 3)
!1947 = !DILocation(line: 459, column: 27, scope: !1875, atomGroup: 10, atomRank: 1)
!1948 = !DILocation(line: 460, column: 35, scope: !1874, atomGroup: 139, atomRank: 1)
!1949 = !DILocation(line: 460, column: 17, scope: !1875, atomGroup: 140, atomRank: 1)
!1950 = !DILocation(line: 461, column: 66, scope: !1872)
!1951 = !DILocation(line: 461, column: 62, scope: !1872)
!1952 = !DILocation(line: 461, column: 46, scope: !1872, atomGroup: 14, atomRank: 2)
!1953 = !DILocation(line: 0, scope: !1872)
!1954 = !DILocation(line: 461, column: 106, scope: !1872)
!1955 = !DILocation(line: 460, column: 46, scope: !1874, atomGroup: 16, atomRank: 2)
!1956 = !DILocation(line: 460, column: 35, scope: !1874, atomGroup: 12, atomRank: 1)
!1957 = !DILocation(line: 460, column: 17, scope: !1875, atomGroup: 13, atomRank: 1)
!1958 = distinct !{!1958, !1959, !1960}
!1959 = !DILocation(line: 460, column: 17, scope: !1875)
!1960 = !DILocation(line: 462, column: 17, scope: !1875)
!1961 = !DILocation(line: 464, column: 27, scope: !1875)
!1962 = !DILocation(line: 463, column: 27, scope: !1875, atomGroup: 18, atomRank: 1)
!1963 = !DILocation(line: 464, column: 27, scope: !1875, atomGroup: 19, atomRank: 3)
!1964 = !DILocation(line: 464, column: 27, scope: !1875, atomGroup: 19, atomRank: 1)
!1965 = !DILocation(line: 465, column: 13, scope: !1875)
!1966 = !DILocation(line: 466, column: 58, scope: !1883)
!1967 = !DILocation(line: 466, column: 54, scope: !1883)
!1968 = !DILocation(line: 466, column: 38, scope: !1883, atomGroup: 20, atomRank: 2)
!1969 = !DILocation(line: 0, scope: !1883)
!1970 = !DILocation(line: 466, column: 106, scope: !1883)
!1971 = !DILocation(line: 467, column: 23, scope: !1972)
!1972 = distinct !DILexicalBlock(scope: !1877, file: !2, line: 467, column: 17)
!1973 = !DILocation(line: 467, column: 17, scope: !1972, atomGroup: 22, atomRank: 1)
!1974 = !DILocation(line: 470, column: 34, scope: !1975)
!1975 = distinct !DILexicalBlock(scope: !1976, file: !2, line: 469, column: 49)
!1976 = distinct !DILexicalBlock(scope: !1977, file: !2, line: 469, column: 25)
!1977 = distinct !DILexicalBlock(scope: !1978, file: !2, line: 468, column: 42)
!1978 = distinct !DILexicalBlock(scope: !1979, file: !2, line: 468, column: 21)
!1979 = distinct !DILexicalBlock(scope: !1972, file: !2, line: 467, column: 38)
!1980 = !DILocation(line: 470, column: 34, scope: !1975, atomGroup: 25, atomRank: 2)
!1981 = !DILocation(line: 470, column: 34, scope: !1975, atomGroup: 25, atomRank: 1)
!1982 = !DILocation(line: 471, column: 21, scope: !1975)
!1983 = !DILocation(line: 474, column: 17, scope: !1984, atomGroup: 26, atomRank: 1)
!1984 = distinct !DILexicalBlock(scope: !1877, file: !2, line: 474, column: 17)
!1985 = !DILocation(line: 475, column: 37, scope: !1986)
!1986 = distinct !DILexicalBlock(scope: !1987, file: !2, line: 475, column: 17)
!1987 = distinct !DILexicalBlock(scope: !1984, file: !2, line: 474, column: 27)
!1988 = !DILocation(line: 475, column: 31, scope: !1986, atomGroup: 141, atomRank: 1)
!1989 = !DILocation(line: 475, column: 17, scope: !1987, atomGroup: 142, atomRank: 1)
!1990 = !DILocation(line: 476, column: 44, scope: !1991)
!1991 = distinct !DILexicalBlock(scope: !1986, file: !2, line: 475, column: 50)
!1992 = !DILocation(line: 476, column: 40, scope: !1991)
!1993 = !DILocation(line: 476, column: 39, scope: !1991)
!1994 = !DILocalVariable(name: "slot", arg: 1, scope: !1995, file: !2, line: 576, type: !567)
!1995 = distinct !DISubprogram(name: "FlashSlot_Advance", scope: !2, file: !2, line: 576, type: !1996, scopeLine: 576, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !1998, keyInstructions: true)
!1996 = !DISubroutineType(types: !1997)
!1997 = !{null, !567, !59}
!1998 = !{!1994, !1999, !2000}
!1999 = !DILocalVariable(name: "count", arg: 2, scope: !1995, file: !2, line: 576, type: !59)
!2000 = !DILocalVariable(name: "clip", scope: !1995, file: !2, line: 577, type: !192)
!2001 = !DILocation(line: 0, scope: !1995, inlinedAt: !2002)
!2002 = distinct !DILocation(line: 476, column: 21, scope: !1991)
!2003 = !DILocation(line: 577, column: 45, scope: !1995, inlinedAt: !2002)
!2004 = !DILocation(line: 577, column: 45, scope: !1995, inlinedAt: !2002, atomGroup: 1, atomRank: 2)
!2005 = !DILocation(line: 579, column: 14, scope: !2006, inlinedAt: !2002, atomGroup: 2, atomRank: 2)
!2006 = distinct !DILexicalBlock(scope: !1995, file: !2, line: 579, column: 9)
!2007 = !DILocation(line: 579, column: 14, scope: !2006, inlinedAt: !2002, atomGroup: 2, atomRank: 1)
!2008 = !DILocation(line: 580, column: 19, scope: !2009, inlinedAt: !2002)
!2009 = distinct !DILexicalBlock(scope: !2010, file: !2, line: 580, column: 13)
!2010 = distinct !DILexicalBlock(scope: !2006, file: !2, line: 579, column: 20)
!2011 = !DILocation(line: 0, scope: !2009, inlinedAt: !2002)
!2012 = !DILocation(line: 475, column: 46, scope: !1986, atomGroup: 30, atomRank: 2)
!2013 = !DILocation(line: 475, column: 33, scope: !1986)
!2014 = !DILocation(line: 475, column: 31, scope: !1986, atomGroup: 28, atomRank: 1)
!2015 = !DILocation(line: 475, column: 17, scope: !1987, atomGroup: 29, atomRank: 1)
!2016 = distinct !{!2016, !2017, !2018}
!2017 = !DILocation(line: 475, column: 17, scope: !1987)
!2018 = !DILocation(line: 477, column: 17, scope: !1987)
!2019 = !DILocation(line: 479, column: 29, scope: !2020, atomGroup: 32, atomRank: 1)
!2020 = distinct !DILexicalBlock(scope: !1878, file: !2, line: 479, column: 20)
!2021 = !DILocation(line: 480, column: 33, scope: !2022)
!2022 = distinct !DILexicalBlock(scope: !2023, file: !2, line: 480, column: 13)
!2023 = distinct !DILexicalBlock(scope: !2020, file: !2, line: 479, column: 39)
!2024 = !DILocation(line: 480, column: 27, scope: !2022, atomGroup: 143, atomRank: 1)
!2025 = !DILocation(line: 480, column: 13, scope: !2023, atomGroup: 144, atomRank: 1)
!2026 = !DILocation(line: 481, column: 40, scope: !2027)
!2027 = distinct !DILexicalBlock(scope: !2022, file: !2, line: 480, column: 46)
!2028 = !DILocation(line: 481, column: 36, scope: !2027)
!2029 = !DILocation(line: 481, column: 35, scope: !2027)
!2030 = !DILocation(line: 0, scope: !1995, inlinedAt: !2031)
!2031 = distinct !DILocation(line: 481, column: 17, scope: !2027)
!2032 = !DILocation(line: 577, column: 45, scope: !1995, inlinedAt: !2031)
!2033 = !DILocation(line: 577, column: 45, scope: !1995, inlinedAt: !2031, atomGroup: 1, atomRank: 2)
!2034 = !DILocation(line: 579, column: 14, scope: !2006, inlinedAt: !2031, atomGroup: 2, atomRank: 2)
!2035 = !DILocation(line: 579, column: 14, scope: !2006, inlinedAt: !2031, atomGroup: 2, atomRank: 1)
!2036 = !DILocation(line: 580, column: 19, scope: !2009, inlinedAt: !2031)
!2037 = !DILocation(line: 0, scope: !2009, inlinedAt: !2031)
!2038 = !DILocation(line: 480, column: 42, scope: !2022, atomGroup: 37, atomRank: 2)
!2039 = !DILocation(line: 480, column: 29, scope: !2022)
!2040 = !DILocation(line: 480, column: 27, scope: !2022, atomGroup: 35, atomRank: 1)
!2041 = !DILocation(line: 480, column: 13, scope: !2023, atomGroup: 36, atomRank: 1)
!2042 = distinct !{!2042, !2043, !2044}
!2043 = !DILocation(line: 480, column: 13, scope: !2023)
!2044 = !DILocation(line: 482, column: 13, scope: !2023)
!2045 = !DILocation(line: 449, column: 29, scope: !1880, atomGroup: 39, atomRank: 2)
!2046 = !DILocation(line: 449, column: 19, scope: !1880, atomGroup: 2, atomRank: 1)
!2047 = !DILocation(line: 449, column: 5, scope: !1859, atomGroup: 3, atomRank: 1)
!2048 = distinct !{!2048, !2049, !2050}
!2049 = !DILocation(line: 449, column: 5, scope: !1859)
!2050 = !DILocation(line: 484, column: 5, scope: !1859)
!2051 = !DILocation(line: 485, column: 10, scope: !2052, atomGroup: 41, atomRank: 2)
!2052 = distinct !DILexicalBlock(scope: !1859, file: !2, line: 485, column: 9)
!2053 = !DILocation(line: 485, column: 9, scope: !2052, atomGroup: 41, atomRank: 1)
!2054 = !DILocation(line: 486, column: 29, scope: !2055)
!2055 = distinct !DILexicalBlock(scope: !2056, file: !2, line: 486, column: 9)
!2056 = distinct !DILexicalBlock(scope: !2052, file: !2, line: 485, column: 20)
!2057 = !DILocation(line: 486, column: 23, scope: !2055, atomGroup: 147, atomRank: 1)
!2058 = !DILocation(line: 486, column: 9, scope: !2056, atomGroup: 148, atomRank: 1)
!2059 = !DILocation(line: 487, column: 36, scope: !2060)
!2060 = distinct !DILexicalBlock(scope: !2055, file: !2, line: 486, column: 42)
!2061 = !DILocation(line: 487, column: 32, scope: !2060)
!2062 = !DILocation(line: 487, column: 31, scope: !2060)
!2063 = !DILocation(line: 0, scope: !1995, inlinedAt: !2064)
!2064 = distinct !DILocation(line: 487, column: 13, scope: !2060)
!2065 = !DILocation(line: 577, column: 45, scope: !1995, inlinedAt: !2064)
!2066 = !DILocation(line: 577, column: 45, scope: !1995, inlinedAt: !2064, atomGroup: 1, atomRank: 2)
!2067 = !DILocation(line: 579, column: 14, scope: !2006, inlinedAt: !2064, atomGroup: 2, atomRank: 2)
!2068 = !DILocation(line: 579, column: 14, scope: !2006, inlinedAt: !2064, atomGroup: 2, atomRank: 1)
!2069 = !DILocation(line: 580, column: 19, scope: !2009, inlinedAt: !2064)
!2070 = !DILocation(line: 0, scope: !2009, inlinedAt: !2064)
!2071 = !DILocation(line: 486, column: 38, scope: !2055, atomGroup: 45, atomRank: 2)
!2072 = !DILocation(line: 486, column: 25, scope: !2055)
!2073 = !DILocation(line: 486, column: 23, scope: !2055, atomGroup: 43, atomRank: 1)
!2074 = !DILocation(line: 486, column: 9, scope: !2056, atomGroup: 44, atomRank: 1)
!2075 = distinct !{!2075, !2076, !2077}
!2076 = !DILocation(line: 486, column: 9, scope: !2056)
!2077 = !DILocation(line: 488, column: 9, scope: !2056)
!2078 = !DILocation(line: 490, column: 1, scope: !1859, atomGroup: 47, atomRank: 1)
!2079 = !DISubprogram(name: "Flash_SkipNamed", scope: !113, file: !113, line: 30, type: !2080, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2080 = !DISubroutineType(types: !2081)
!2081 = !{!347, !347, !59}
!2082 = !DILocation(line: 0, scope: !1995)
!2083 = !DILocation(line: 577, column: 45, scope: !1995)
!2084 = !DILocation(line: 577, column: 45, scope: !1995, atomGroup: 1, atomRank: 2)
!2085 = !DILocation(line: 579, column: 14, scope: !2006, atomGroup: 2, atomRank: 2)
!2086 = !DILocation(line: 579, column: 14, scope: !2006, atomGroup: 2, atomRank: 1)
!2087 = !DILocation(line: 580, column: 19, scope: !2009)
!2088 = !DILocation(line: 0, scope: !2009)
!2089 = !DILocation(line: 586, column: 1, scope: !1995, atomGroup: 4, atomRank: 1)
!2090 = distinct !DISubprogram(name: "FlashTl_Draw", scope: !2, file: !2, line: 495, type: !2091, scopeLine: 495, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !2093, keyInstructions: true)
!2091 = !DISubroutineType(types: !2092)
!2092 = !{null, !470, !177}
!2093 = !{!2094, !2095, !2096}
!2094 = !DILocalVariable(name: "tl", arg: 1, scope: !2090, file: !2, line: 495, type: !470)
!2095 = !DILocalVariable(name: "prop", arg: 2, scope: !2090, file: !2, line: 495, type: !177)
!2096 = !DILocalVariable(name: "i", scope: !2090, file: !2, line: 496, type: !63)
!2097 = !DILocation(line: 0, scope: !2090)
!2098 = !DILocation(line: 498, column: 25, scope: !2099)
!2099 = distinct !DILexicalBlock(scope: !2090, file: !2, line: 498, column: 5)
!2100 = !DILocation(line: 498, column: 19, scope: !2099, atomGroup: 304, atomRank: 1)
!2101 = !DILocation(line: 498, column: 5, scope: !2090, atomGroup: 305, atomRank: 1)
!2102 = !DILocation(line: 499, column: 29, scope: !2103)
!2103 = distinct !DILexicalBlock(scope: !2099, file: !2, line: 498, column: 38)
!2104 = !DILocation(line: 499, column: 25, scope: !2103)
!2105 = !DILocation(line: 499, column: 24, scope: !2103)
!2106 = !DILocation(line: 499, column: 49, scope: !2103)
!2107 = !DILocation(line: 499, column: 45, scope: !2103)
!2108 = !DILocation(line: 499, column: 9, scope: !2103)
!2109 = !DILocation(line: 498, column: 34, scope: !2099, atomGroup: 4, atomRank: 2)
!2110 = !DILocation(line: 498, column: 21, scope: !2099)
!2111 = !DILocation(line: 498, column: 19, scope: !2099, atomGroup: 2, atomRank: 1)
!2112 = !DILocation(line: 498, column: 5, scope: !2090, atomGroup: 3, atomRank: 1)
!2113 = distinct !{!2113, !2114, !2115}
!2114 = !DILocation(line: 498, column: 5, scope: !2090)
!2115 = !DILocation(line: 500, column: 5, scope: !2090)
!2116 = !DILocation(line: 501, column: 1, scope: !2090, atomGroup: 6, atomRank: 1)
!2117 = distinct !DISubprogram(name: "FlashSlot_Draw", scope: !2, file: !2, line: 606, type: !2118, scopeLine: 606, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !2120, keyInstructions: true)
!2118 = !DISubroutineType(types: !2119)
!2119 = !{null, !567, !177, !36}
!2120 = !{!2121, !2122, !2123, !2124, !2125, !2126, !2127, !2128}
!2121 = !DILocalVariable(name: "slot", arg: 1, scope: !2117, file: !2, line: 606, type: !567)
!2122 = !DILocalVariable(name: "parent", arg: 2, scope: !2117, file: !2, line: 606, type: !177)
!2123 = !DILocalVariable(name: "flash", arg: 3, scope: !2117, file: !2, line: 606, type: !36)
!2124 = !DILocalVariable(name: "prop", scope: !2117, file: !2, line: 607, type: !144)
!2125 = !DILocalVariable(name: "m", scope: !2117, file: !2, line: 608, type: !112)
!2126 = !DILocalVariable(name: "clip", scope: !2117, file: !2, line: 609, type: !192)
!2127 = !DILocalVariable(name: "i", scope: !2117, file: !2, line: 610, type: !63)
!2128 = !DILocalVariable(name: "j", scope: !2117, file: !2, line: 611, type: !63)
!2129 = distinct !DIAssignID()
!2130 = !DILocation(line: 0, scope: !2117)
!2131 = !DILocation(line: 607, column: 5, scope: !2117)
!2132 = !DILocation(line: 609, column: 45, scope: !2117)
!2133 = !DILocation(line: 609, column: 45, scope: !2117, atomGroup: 1, atomRank: 2)
!2134 = !DILocation(line: 613, column: 15, scope: !2135)
!2135 = distinct !DILexicalBlock(scope: !2117, file: !2, line: 613, column: 9)
!2136 = !DILocation(line: 613, column: 21, scope: !2135, atomGroup: 2, atomRank: 2)
!2137 = !DILocation(line: 613, column: 21, scope: !2135, atomGroup: 2, atomRank: 1)
!2138 = !DILocation(line: 614, column: 25, scope: !2139)
!2139 = distinct !DILexicalBlock(scope: !2135, file: !2, line: 613, column: 27)
!2140 = !DILocation(line: 614, column: 9, scope: !2139)
!2141 = !DILocation(line: 615, column: 5, scope: !2139)
!2142 = !DILocation(line: 616, column: 14, scope: !2143, atomGroup: 3, atomRank: 2)
!2143 = distinct !DILexicalBlock(scope: !2117, file: !2, line: 616, column: 9)
!2144 = !DILocation(line: 616, column: 19, scope: !2143, atomGroup: 3, atomRank: 1)
!2145 = !DILocation(line: 616, column: 29, scope: !2143)
!2146 = !DILocation(line: 616, column: 35, scope: !2143)
!2147 = !DILocation(line: 616, column: 35, scope: !2143, atomGroup: 4, atomRank: 2)
!2148 = !DILocation(line: 616, column: 19, scope: !2143, atomGroup: 4, atomRank: 1)
!2149 = !DILocation(line: 617, column: 22, scope: !2150)
!2150 = distinct !DILexicalBlock(scope: !2143, file: !2, line: 616, column: 41)
!2151 = !DILocation(line: 617, column: 22, scope: !2150, atomGroup: 5, atomRank: 1)
!2152 = distinct !DIAssignID()
!2153 = !DILocation(line: 618, column: 20, scope: !2154, atomGroup: 6, atomRank: 2)
!2154 = distinct !DILexicalBlock(scope: !2150, file: !2, line: 618, column: 13)
!2155 = !DILocation(line: 618, column: 20, scope: !2154, atomGroup: 6, atomRank: 1)
!2156 = !DILocation(line: 619, column: 35, scope: !2157)
!2157 = distinct !DILexicalBlock(scope: !2154, file: !2, line: 618, column: 26)
!2158 = !DILocation(line: 619, column: 41, scope: !2157)
!2159 = !DILocation(line: 619, column: 24, scope: !2157)
!2160 = !DILocation(line: 619, column: 24, scope: !2157, atomGroup: 7, atomRank: 2)
!2161 = !DILocation(line: 619, column: 24, scope: !2157, atomGroup: 7, atomRank: 1)
!2162 = distinct !DIAssignID()
!2163 = !DILocation(line: 622, column: 38, scope: !2164)
!2164 = distinct !DILexicalBlock(scope: !2165, file: !2, line: 621, column: 41)
!2165 = distinct !DILexicalBlock(scope: !2166, file: !2, line: 621, column: 17)
!2166 = distinct !DILexicalBlock(scope: !2167, file: !2, line: 620, column: 37)
!2167 = distinct !DILexicalBlock(scope: !2157, file: !2, line: 620, column: 13)
!2168 = !DILocation(line: 622, column: 52, scope: !2164)
!2169 = !DILocation(line: 622, column: 77, scope: !2164)
!2170 = !DILocation(line: 622, column: 95, scope: !2164)
!2171 = !DILocation(line: 622, column: 75, scope: !2164)
!2172 = !DILocation(line: 623, column: 38, scope: !2164)
!2173 = !DILocation(line: 623, column: 56, scope: !2164)
!2174 = !DILocation(line: 622, column: 122, scope: !2164, atomGroup: 14, atomRank: 2)
!2175 = !DILocation(line: 622, column: 122, scope: !2164, atomGroup: 237, atomRank: 2)
!2176 = !DILocation(line: 622, column: 122, scope: !2164, atomGroup: 241, atomRank: 2)
!2177 = !DILocation(line: 622, column: 122, scope: !2164, atomGroup: 246, atomRank: 2)
!2178 = !DILocation(line: 622, column: 122, scope: !2164, atomGroup: 247, atomRank: 2)
!2179 = !DILocation(line: 622, column: 122, scope: !2164, atomGroup: 248, atomRank: 2)
!2180 = !DILocation(line: 622, column: 122, scope: !2164, atomGroup: 253, atomRank: 2)
!2181 = !DILocation(line: 622, column: 122, scope: !2164, atomGroup: 254, atomRank: 2)
!2182 = !DILocation(line: 622, column: 122, scope: !2164, atomGroup: 255, atomRank: 2)
!2183 = !DILocation(line: 626, column: 24, scope: !2157, atomGroup: 19, atomRank: 1)
!2184 = distinct !DIAssignID()
!2185 = distinct !DIAssignID()
!2186 = distinct !DIAssignID()
!2187 = distinct !DIAssignID()
!2188 = distinct !DIAssignID()
!2189 = distinct !DIAssignID()
!2190 = distinct !DIAssignID()
!2191 = distinct !DIAssignID()
!2192 = distinct !DIAssignID()
!2193 = !DILocation(line: 627, column: 31, scope: !2194)
!2194 = distinct !DILexicalBlock(scope: !2157, file: !2, line: 627, column: 17)
!2195 = !DILocation(line: 627, column: 31, scope: !2194, atomGroup: 20, atomRank: 2)
!2196 = !DILocation(line: 627, column: 31, scope: !2194, atomGroup: 20, atomRank: 1)
!2197 = !DILocation(line: 628, column: 42, scope: !2198)
!2198 = distinct !DILexicalBlock(scope: !2194, file: !2, line: 627, column: 41)
!2199 = !DILocation(line: 628, column: 17, scope: !2198)
!2200 = !DILocation(line: 628, column: 31, scope: !2198, atomGroup: 21, atomRank: 2)
!2201 = !DILocation(line: 628, column: 31, scope: !2198, atomGroup: 21, atomRank: 1)
!2202 = distinct !DIAssignID()
!2203 = !DILocation(line: 629, column: 42, scope: !2198)
!2204 = !DILocation(line: 629, column: 17, scope: !2198)
!2205 = !DILocation(line: 629, column: 31, scope: !2198, atomGroup: 22, atomRank: 2)
!2206 = !DILocation(line: 629, column: 31, scope: !2198, atomGroup: 22, atomRank: 1)
!2207 = distinct !DIAssignID()
!2208 = !DILocation(line: 630, column: 13, scope: !2198)
!2209 = !DILocation(line: 632, column: 35, scope: !2210)
!2210 = distinct !DILexicalBlock(scope: !2211, file: !2, line: 631, column: 37)
!2211 = distinct !DILexicalBlock(scope: !2157, file: !2, line: 631, column: 13)
!2212 = !DILocation(line: 632, column: 32, scope: !2210)
!2213 = !DILocation(line: 632, column: 32, scope: !2210, atomGroup: 26, atomRank: 2)
!2214 = !DILocation(line: 632, column: 32, scope: !2210, atomGroup: 26, atomRank: 1)
!2215 = !DILocation(line: 634, column: 39, scope: !2216, atomGroup: 28, atomRank: 1)
!2216 = distinct !DILexicalBlock(scope: !2217, file: !2, line: 634, column: 25)
!2217 = distinct !DILexicalBlock(scope: !2218, file: !2, line: 633, column: 28)
!2218 = distinct !DILexicalBlock(scope: !2210, file: !2, line: 633, column: 21)
!2219 = !DILocation(line: 635, column: 51, scope: !2220)
!2220 = distinct !DILexicalBlock(scope: !2216, file: !2, line: 634, column: 49)
!2221 = !DILocation(line: 635, column: 40, scope: !2220, atomGroup: 29, atomRank: 2)
!2222 = !DILocation(line: 635, column: 40, scope: !2220, atomGroup: 29, atomRank: 1)
!2223 = !DILocation(line: 636, column: 21, scope: !2220)
!2224 = !DILocation(line: 642, column: 21, scope: !2225)
!2225 = distinct !DILexicalBlock(scope: !2210, file: !2, line: 642, column: 21)
!2226 = !DILocation(line: 642, column: 36, scope: !2225, atomGroup: 32, atomRank: 2)
!2227 = !DILocation(line: 642, column: 36, scope: !2225, atomGroup: 32, atomRank: 1)
!2228 = !DILocation(line: 644, column: 43, scope: !2229, atomGroup: 34, atomRank: 2)
!2229 = distinct !DILexicalBlock(scope: !2225, file: !2, line: 644, column: 28)
!2230 = !DILocation(line: 644, column: 43, scope: !2229, atomGroup: 34, atomRank: 1)
!2231 = !DILocation(line: 0, scope: !2225)
!2232 = !DILocation(line: 648, column: 52, scope: !2233)
!2233 = distinct !DILexicalBlock(scope: !2210, file: !2, line: 648, column: 35)
!2234 = !DILocation(line: 648, column: 69, scope: !2233)
!2235 = !DILocation(line: 648, column: 67, scope: !2233)
!2236 = !DILocalVariable(name: "v", arg: 1, scope: !2237, file: !2, line: 594, type: !63)
!2237 = distinct !DISubprogram(name: "Flash_ClampAdd", scope: !2, file: !2, line: 594, type: !2238, scopeLine: 594, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !2240, keyInstructions: true)
!2238 = !DISubroutineType(types: !2239)
!2239 = !{!130, !63}
!2240 = !{!2236}
!2241 = !DILocation(line: 0, scope: !2237, inlinedAt: !2242)
!2242 = distinct !DILocation(line: 648, column: 37, scope: !2233)
!2243 = !DILocation(line: 595, column: 11, scope: !2244, inlinedAt: !2242, atomGroup: 1, atomRank: 2)
!2244 = distinct !DILexicalBlock(scope: !2237, file: !2, line: 595, column: 9)
!2245 = !DILocation(line: 595, column: 11, scope: !2244, inlinedAt: !2242, atomGroup: 1, atomRank: 1)
!2246 = !DILocation(line: 648, column: 32, scope: !2210, atomGroup: 36, atomRank: 1)
!2247 = !DILocation(line: 632, column: 17, scope: !2210)
!2248 = !DILocation(line: 632, column: 32, scope: !2210, atomGroup: 259, atomRank: 2)
!2249 = !DILocation(line: 632, column: 32, scope: !2210, atomGroup: 259, atomRank: 1)
!2250 = !DILocation(line: 634, column: 39, scope: !2216, atomGroup: 261, atomRank: 1)
!2251 = !DILocation(line: 635, column: 40, scope: !2220, atomGroup: 262, atomRank: 2)
!2252 = !DILocation(line: 635, column: 40, scope: !2220, atomGroup: 262, atomRank: 1)
!2253 = !DILocation(line: 642, column: 36, scope: !2225, atomGroup: 265, atomRank: 2)
!2254 = !DILocation(line: 642, column: 36, scope: !2225, atomGroup: 265, atomRank: 1)
!2255 = !DILocation(line: 644, column: 43, scope: !2229, atomGroup: 266, atomRank: 2)
!2256 = !DILocation(line: 644, column: 43, scope: !2229, atomGroup: 266, atomRank: 1)
!2257 = !DILocation(line: 595, column: 11, scope: !2244, inlinedAt: !2242, atomGroup: 269, atomRank: 2)
!2258 = !DILocation(line: 595, column: 11, scope: !2244, inlinedAt: !2242, atomGroup: 269, atomRank: 1)
!2259 = !DILocation(line: 648, column: 32, scope: !2210, atomGroup: 270, atomRank: 1)
!2260 = !DILocation(line: 632, column: 32, scope: !2210, atomGroup: 274, atomRank: 2)
!2261 = !DILocation(line: 632, column: 32, scope: !2210, atomGroup: 274, atomRank: 1)
!2262 = !DILocation(line: 634, column: 39, scope: !2216, atomGroup: 276, atomRank: 1)
!2263 = !DILocation(line: 635, column: 40, scope: !2220, atomGroup: 277, atomRank: 2)
!2264 = !DILocation(line: 635, column: 40, scope: !2220, atomGroup: 277, atomRank: 1)
!2265 = !DILocation(line: 642, column: 36, scope: !2225, atomGroup: 280, atomRank: 2)
!2266 = !DILocation(line: 642, column: 36, scope: !2225, atomGroup: 280, atomRank: 1)
!2267 = !DILocation(line: 644, column: 43, scope: !2229, atomGroup: 281, atomRank: 2)
!2268 = !DILocation(line: 644, column: 43, scope: !2229, atomGroup: 281, atomRank: 1)
!2269 = !DILocation(line: 595, column: 11, scope: !2244, inlinedAt: !2242, atomGroup: 284, atomRank: 2)
!2270 = !DILocation(line: 595, column: 11, scope: !2244, inlinedAt: !2242, atomGroup: 284, atomRank: 1)
!2271 = !DILocation(line: 648, column: 32, scope: !2210, atomGroup: 285, atomRank: 1)
!2272 = !DILocation(line: 632, column: 32, scope: !2210, atomGroup: 289, atomRank: 2)
!2273 = !DILocation(line: 632, column: 32, scope: !2210, atomGroup: 289, atomRank: 1)
!2274 = !DILocation(line: 638, column: 39, scope: !2275, atomGroup: 293, atomRank: 1)
!2275 = distinct !DILexicalBlock(scope: !2276, file: !2, line: 638, column: 25)
!2276 = distinct !DILexicalBlock(scope: !2218, file: !2, line: 637, column: 24)
!2277 = !DILocation(line: 639, column: 51, scope: !2278)
!2278 = distinct !DILexicalBlock(scope: !2275, file: !2, line: 638, column: 49)
!2279 = !DILocation(line: 639, column: 40, scope: !2278, atomGroup: 294, atomRank: 2)
!2280 = !DILocation(line: 639, column: 40, scope: !2278, atomGroup: 294, atomRank: 1)
!2281 = !DILocation(line: 640, column: 21, scope: !2278)
!2282 = !DILocation(line: 642, column: 36, scope: !2225, atomGroup: 295, atomRank: 2)
!2283 = !DILocation(line: 642, column: 36, scope: !2225, atomGroup: 295, atomRank: 1)
!2284 = !DILocation(line: 644, column: 43, scope: !2229, atomGroup: 296, atomRank: 2)
!2285 = !DILocation(line: 644, column: 43, scope: !2229, atomGroup: 296, atomRank: 1)
!2286 = !DILocation(line: 595, column: 11, scope: !2244, inlinedAt: !2242, atomGroup: 299, atomRank: 2)
!2287 = !DILocation(line: 595, column: 11, scope: !2244, inlinedAt: !2242, atomGroup: 299, atomRank: 1)
!2288 = !DILocation(line: 648, column: 32, scope: !2210, atomGroup: 300, atomRank: 1)
!2289 = !DILocation(line: 651, column: 19, scope: !2290)
!2290 = distinct !DILexicalBlock(scope: !2150, file: !2, line: 651, column: 13)
!2291 = !DILocation(line: 651, column: 27, scope: !2290, atomGroup: 39, atomRank: 2)
!2292 = !DILocation(line: 651, column: 27, scope: !2290, atomGroup: 39, atomRank: 1)
!2293 = !DILocation(line: 652, column: 69, scope: !2294)
!2294 = distinct !DILexicalBlock(scope: !2290, file: !2, line: 651, column: 33)
!2295 = !DILocation(line: 652, column: 63, scope: !2294)
!2296 = !DILocation(line: 652, column: 13, scope: !2294)
!2297 = !DILocation(line: 653, column: 9, scope: !2294)
!2298 = !DILocation(line: 654, column: 29, scope: !2150)
!2299 = !DILocation(line: 654, column: 22, scope: !2150)
!2300 = !DILocation(line: 0, scope: !2090, inlinedAt: !2301)
!2301 = distinct !DILocation(line: 654, column: 9, scope: !2150)
!2302 = !DILocation(line: 498, column: 25, scope: !2099, inlinedAt: !2301)
!2303 = !DILocation(line: 498, column: 19, scope: !2099, inlinedAt: !2301, atomGroup: 235, atomRank: 1)
!2304 = !DILocation(line: 498, column: 5, scope: !2090, inlinedAt: !2301, atomGroup: 236, atomRank: 1)
!2305 = !DILocation(line: 499, column: 29, scope: !2103, inlinedAt: !2301)
!2306 = !DILocation(line: 499, column: 25, scope: !2103, inlinedAt: !2301)
!2307 = !DILocation(line: 499, column: 24, scope: !2103, inlinedAt: !2301)
!2308 = !DILocation(line: 499, column: 49, scope: !2103, inlinedAt: !2301)
!2309 = !DILocation(line: 499, column: 45, scope: !2103, inlinedAt: !2301)
!2310 = !DILocation(line: 499, column: 9, scope: !2103, inlinedAt: !2301)
!2311 = !DILocation(line: 498, column: 34, scope: !2099, inlinedAt: !2301, atomGroup: 4, atomRank: 2)
!2312 = !DILocation(line: 498, column: 21, scope: !2099, inlinedAt: !2301)
!2313 = !DILocation(line: 498, column: 19, scope: !2099, inlinedAt: !2301, atomGroup: 2, atomRank: 1)
!2314 = !DILocation(line: 498, column: 5, scope: !2090, inlinedAt: !2301, atomGroup: 3, atomRank: 1)
!2315 = distinct !{!2315, !2316, !2317}
!2316 = !DILocation(line: 498, column: 5, scope: !2090, inlinedAt: !2301)
!2317 = !DILocation(line: 500, column: 5, scope: !2090, inlinedAt: !2301)
!2318 = !DILocation(line: 655, column: 19, scope: !2319)
!2319 = distinct !DILexicalBlock(scope: !2150, file: !2, line: 655, column: 13)
!2320 = !DILocation(line: 655, column: 28, scope: !2319, atomGroup: 40, atomRank: 2)
!2321 = !DILocation(line: 655, column: 28, scope: !2319, atomGroup: 40, atomRank: 1)
!2322 = !DILocation(line: 656, column: 71, scope: !2323)
!2323 = distinct !DILexicalBlock(scope: !2319, file: !2, line: 655, column: 34)
!2324 = !DILocation(line: 656, column: 65, scope: !2323)
!2325 = !DILocation(line: 656, column: 13, scope: !2323)
!2326 = !DILocation(line: 657, column: 9, scope: !2323)
!2327 = !DILocation(line: 658, column: 19, scope: !2328)
!2328 = distinct !DILexicalBlock(scope: !2150, file: !2, line: 658, column: 13)
!2329 = !DILocation(line: 658, column: 28, scope: !2328, atomGroup: 41, atomRank: 2)
!2330 = !DILocation(line: 658, column: 28, scope: !2328, atomGroup: 41, atomRank: 1)
!2331 = !DILocation(line: 659, column: 71, scope: !2332)
!2332 = distinct !DILexicalBlock(scope: !2328, file: !2, line: 658, column: 34)
!2333 = !DILocation(line: 659, column: 65, scope: !2332)
!2334 = !DILocation(line: 659, column: 13, scope: !2332)
!2335 = !DILocation(line: 660, column: 9, scope: !2332)
!2336 = !DILocation(line: 662, column: 1, scope: !2117)
!2337 = !DILocation(line: 662, column: 1, scope: !2117, atomGroup: 42, atomRank: 1)
!2338 = distinct !DISubprogram(name: "FlashTl_GotoLabel", scope: !2, file: !2, line: 504, type: !2339, scopeLine: 504, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !2341, keyInstructions: true)
!2339 = !DISubroutineType(types: !2340)
!2340 = !{null, !470, !777, !43}
!2341 = !{!2342, !2343, !2344, !2345}
!2342 = !DILocalVariable(name: "tl", arg: 1, scope: !2338, file: !2, line: 504, type: !470)
!2343 = !DILocalVariable(name: "label", arg: 2, scope: !2338, file: !2, line: 504, type: !777)
!2344 = !DILocalVariable(name: "restart", arg: 3, scope: !2338, file: !2, line: 504, type: !43)
!2345 = !DILocalVariable(name: "index", scope: !2338, file: !2, line: 505, type: !63)
!2346 = !DILocation(line: 0, scope: !2338)
!2347 = !DILocation(line: 505, column: 36, scope: !2338)
!2348 = !DILocation(line: 505, column: 32, scope: !2338)
!2349 = !DILocation(line: 505, column: 17, scope: !2338, atomGroup: 1, atomRank: 2)
!2350 = !DILocation(line: 507, column: 15, scope: !2351, atomGroup: 2, atomRank: 2)
!2351 = distinct !DILexicalBlock(scope: !2338, file: !2, line: 507, column: 9)
!2352 = !DILocation(line: 507, column: 15, scope: !2351, atomGroup: 2, atomRank: 1)
!2353 = !DILocation(line: 508, column: 24, scope: !2354)
!2354 = distinct !DILexicalBlock(scope: !2351, file: !2, line: 507, column: 21)
!2355 = !DILocation(line: 508, column: 24, scope: !2354, atomGroup: 3, atomRank: 2)
!2356 = !DILocation(line: 508, column: 13, scope: !2354)
!2357 = !DILocation(line: 508, column: 18, scope: !2354, atomGroup: 3, atomRank: 1)
!2358 = !DILocation(line: 509, column: 19, scope: !2354, atomGroup: 4, atomRank: 1)
!2359 = !DILocation(line: 510, column: 13, scope: !2354)
!2360 = !DILocation(line: 510, column: 19, scope: !2354)
!2361 = !DILocation(line: 510, column: 19, scope: !2354, atomGroup: 5, atomRank: 3)
!2362 = !DILocation(line: 510, column: 19, scope: !2354, atomGroup: 5, atomRank: 1)
!2363 = !DILocation(line: 511, column: 14, scope: !2364, atomGroup: 6, atomRank: 2)
!2364 = distinct !DILexicalBlock(scope: !2354, file: !2, line: 511, column: 13)
!2365 = !DILocation(line: 511, column: 13, scope: !2364, atomGroup: 6, atomRank: 1)
!2366 = !DILocation(line: 512, column: 23, scope: !2367, atomGroup: 7, atomRank: 3)
!2367 = distinct !DILexicalBlock(scope: !2364, file: !2, line: 511, column: 23)
!2368 = !DILocation(line: 512, column: 23, scope: !2367, atomGroup: 7, atomRank: 1)
!2369 = !DILocation(line: 513, column: 9, scope: !2367)
!2370 = !DILocation(line: 515, column: 1, scope: !2338, atomGroup: 8, atomRank: 1)
!2371 = distinct !DISubprogram(name: "FlashTl_StepFrames", scope: !2, file: !2, line: 518, type: !1575, scopeLine: 518, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !2372, keyInstructions: true)
!2372 = !{!2373, !2374, !2375}
!2373 = !DILocalVariable(name: "tl", arg: 1, scope: !2371, file: !2, line: 518, type: !470)
!2374 = !DILocalVariable(name: "step", arg: 2, scope: !2371, file: !2, line: 518, type: !63)
!2375 = !DILocalVariable(name: "frame", scope: !2371, file: !2, line: 519, type: !63)
!2376 = !DILocation(line: 0, scope: !2371)
!2377 = !DILocation(line: 519, column: 21, scope: !2371)
!2378 = !DILocation(line: 519, column: 27, scope: !2371, atomGroup: 1, atomRank: 2)
!2379 = !DILocation(line: 521, column: 15, scope: !2380, atomGroup: 2, atomRank: 2)
!2380 = distinct !DILexicalBlock(scope: !2371, file: !2, line: 521, column: 9)
!2381 = !DILocation(line: 521, column: 20, scope: !2380, atomGroup: 2, atomRank: 1)
!2382 = !DILocation(line: 521, column: 43, scope: !2380)
!2383 = !DILocation(line: 521, column: 39, scope: !2380)
!2384 = !DILocation(line: 521, column: 23, scope: !2380)
!2385 = !DILocation(line: 521, column: 58, scope: !2380, atomGroup: 3, atomRank: 2)
!2386 = !DILocation(line: 521, column: 20, scope: !2380, atomGroup: 3, atomRank: 1)
!2387 = !DILocation(line: 522, column: 19, scope: !2388, atomGroup: 4, atomRank: 1)
!2388 = distinct !DILexicalBlock(scope: !2380, file: !2, line: 521, column: 64)
!2389 = !DILocation(line: 523, column: 13, scope: !2388)
!2390 = !DILocation(line: 523, column: 19, scope: !2388)
!2391 = !DILocation(line: 523, column: 19, scope: !2388, atomGroup: 5, atomRank: 3)
!2392 = !DILocation(line: 523, column: 19, scope: !2388, atomGroup: 5, atomRank: 1)
!2393 = !DILocation(line: 524, column: 18, scope: !2394, atomGroup: 6, atomRank: 2)
!2394 = distinct !DILexicalBlock(scope: !2388, file: !2, line: 524, column: 13)
!2395 = !DILocation(line: 524, column: 18, scope: !2394, atomGroup: 6, atomRank: 1)
!2396 = !DILocation(line: 525, column: 23, scope: !2397, atomGroup: 7, atomRank: 3)
!2397 = distinct !DILexicalBlock(scope: !2394, file: !2, line: 524, column: 24)
!2398 = !DILocation(line: 525, column: 23, scope: !2397, atomGroup: 7, atomRank: 1)
!2399 = !DILocation(line: 526, column: 9, scope: !2397)
!2400 = !DILocation(line: 528, column: 1, scope: !2371, atomGroup: 8, atomRank: 1)
!2401 = !DILocation(line: 0, scope: !705)
!2402 = !DILocation(line: 0, scope: !717, inlinedAt: !2403)
!2403 = distinct !DILocation(line: 1381, column: 41, scope: !705)
!2404 = !DILocation(line: 1370, column: 19, scope: !726, inlinedAt: !2403, atomGroup: 131, atomRank: 1)
!2405 = !DILocation(line: 1370, column: 5, scope: !717, inlinedAt: !2403, atomGroup: 132, atomRank: 1)
!2406 = !DILocation(line: 1368, column: 47, scope: !717, inlinedAt: !2403, atomGroup: 1, atomRank: 2)
!2407 = !DILocation(line: 1370, column: 5, scope: !717, inlinedAt: !2403)
!2408 = !DILocation(line: 1371, column: 20, scope: !731, inlinedAt: !2403)
!2409 = !DILocation(line: 1371, column: 25, scope: !731, inlinedAt: !2403, atomGroup: 5, atomRank: 2)
!2410 = !DILocation(line: 1371, column: 25, scope: !731, inlinedAt: !2403, atomGroup: 5, atomRank: 1)
!2411 = !DILocation(line: 1372, column: 20, scope: !736, inlinedAt: !2403)
!2412 = !DILocation(line: 1372, column: 13, scope: !736, inlinedAt: !2403)
!2413 = !DILocation(line: 1373, column: 13, scope: !736, inlinedAt: !2403, atomGroup: 6, atomRank: 1)
!2414 = !DILocation(line: 1370, column: 35, scope: !726, inlinedAt: !2403, atomGroup: 7, atomRank: 2)
!2415 = !DILocation(line: 1370, column: 44, scope: !726, inlinedAt: !2403, atomGroup: 8, atomRank: 2)
!2416 = !DILocation(line: 1370, column: 19, scope: !726, inlinedAt: !2403, atomGroup: 3, atomRank: 1)
!2417 = !DILocation(line: 1370, column: 5, scope: !717, inlinedAt: !2403, atomGroup: 4, atomRank: 1)
!2418 = distinct !{!2418, !2407, !2419}
!2419 = !DILocation(line: 1375, column: 5, scope: !717, inlinedAt: !2403)
!2420 = !DILocation(line: 1381, column: 41, scope: !705, atomGroup: 1, atomRank: 2)
!2421 = !DILocation(line: 1383, column: 15, scope: !747, atomGroup: 2, atomRank: 2)
!2422 = !DILocation(line: 1383, column: 15, scope: !747, atomGroup: 2, atomRank: 1)
!2423 = !DILocation(line: 1386, column: 12, scope: !705)
!2424 = !DILocation(line: 1386, column: 15, scope: !705, atomGroup: 4, atomRank: 1)
!2425 = !DILocation(line: 1387, column: 17, scope: !705, atomGroup: 5, atomRank: 1)
!2426 = !DILocation(line: 1388, column: 13, scope: !753, atomGroup: 6, atomRank: 2)
!2427 = !DILocation(line: 0, scope: !753)
!2428 = !DILocation(line: 1388, column: 13, scope: !753, atomGroup: 6, atomRank: 1)
!2429 = !DILocation(line: 1389, column: 22, scope: !755, atomGroup: 7, atomRank: 1)
!2430 = !DILocation(line: 1390, column: 5, scope: !755)
!2431 = !DILocation(line: 1391, column: 27, scope: !1452)
!2432 = !DILocation(line: 1391, column: 9, scope: !1452)
!2433 = !DILocation(line: 1393, column: 12, scope: !757, atomGroup: 8, atomRank: 2)
!2434 = !DILocation(line: 0, scope: !757)
!2435 = !DILocation(line: 1393, column: 12, scope: !757, atomGroup: 8, atomRank: 1)
!2436 = !DILocation(line: 1394, column: 21, scope: !759, atomGroup: 9, atomRank: 1)
!2437 = !DILocation(line: 1395, column: 5, scope: !759)
!2438 = !DILocation(line: 1396, column: 30, scope: !1460)
!2439 = !DILocation(line: 0, scope: !323, inlinedAt: !2440)
!2440 = distinct !DILocation(line: 1396, column: 9, scope: !1460)
!2441 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !2440, atomGroup: 4, atomRank: 1)
!2442 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !2440, atomGroup: 5, atomRank: 1)
!2443 = !DILocation(line: 36, column: 9, scope: !332, inlinedAt: !2440)
!2444 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !2440, atomGroup: 82, atomRank: 1)
!2445 = !DILocation(line: 37, column: 9, scope: !332, inlinedAt: !2440)
!2446 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !2440, atomGroup: 83, atomRank: 1)
!2447 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !2440, atomGroup: 87, atomRank: 1)
!2448 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !2440, atomGroup: 88, atomRank: 1)
!2449 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !2440, atomGroup: 92, atomRank: 1)
!2450 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !2440, atomGroup: 93, atomRank: 1)
!2451 = !DILocation(line: 1399, column: 1, scope: !705, atomGroup: 11, atomRank: 1)
!2452 = distinct !DISubprogram(name: "FlashClip_Start", scope: !2, file: !2, line: 1564, type: !2453, scopeLine: 1564, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !2455, keyInstructions: true)
!2453 = !DISubroutineType(types: !2454)
!2454 = !{!1048, !1351, !108, !777, !683, !326}
!2455 = !{!2456, !2457, !2458, !2459, !2460, !2461, !2462, !2464, !2465}
!2456 = !DILocalVariable(name: "list", arg: 1, scope: !2452, file: !2, line: 1564, type: !1351)
!2457 = !DILocalVariable(name: "id", arg: 2, scope: !2452, file: !2, line: 1564, type: !108)
!2458 = !DILocalVariable(name: "name", arg: 3, scope: !2452, file: !2, line: 1564, type: !777)
!2459 = !DILocalVariable(name: "mtx", arg: 4, scope: !2452, file: !2, line: 1564, type: !683)
!2460 = !DILocalVariable(name: "cx", arg: 5, scope: !2452, file: !2, line: 1564, type: !326)
!2461 = !DILocalVariable(name: "clip", scope: !2452, file: !2, line: 1565, type: !192)
!2462 = !DILocalVariable(name: "__r2l11", scope: !2463, file: !2, line: 1571, type: !59)
!2463 = distinct !DILexicalBlock(scope: !2452, file: !2, line: 1571, column: 6)
!2464 = !DILocalVariable(name: "__r2l12", scope: !2463, file: !2, line: 1571, type: !777)
!2465 = !DILocalVariable(name: "__r2l13", scope: !2463, file: !2, line: 1571, type: !2466)
!2466 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!2467 = !DILocation(line: 0, scope: !2452)
!2468 = !DILocalVariable(name: "list", arg: 1, scope: !2469, file: !2, line: 1550, type: !1351)
!2469 = distinct !DISubprogram(name: "FlashClipList_FindFree", scope: !2, file: !2, line: 1550, type: !2470, scopeLine: 1550, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !2472, keyInstructions: true)
!2470 = !DISubroutineType(types: !2471)
!2471 = !{!1048, !1351, !108}
!2472 = !{!2468, !2473, !2474, !2475}
!2473 = !DILocalVariable(name: "id", arg: 2, scope: !2469, file: !2, line: 1550, type: !108)
!2474 = !DILocalVariable(name: "i", scope: !2469, file: !2, line: 1551, type: !59)
!2475 = !DILocalVariable(name: "clip", scope: !2469, file: !2, line: 1552, type: !192)
!2476 = !DILocation(line: 0, scope: !2469, inlinedAt: !2477)
!2477 = distinct !DILocation(line: 1565, column: 39, scope: !2452)
!2478 = !DILocation(line: 1554, column: 19, scope: !2479, inlinedAt: !2477, atomGroup: 135, atomRank: 1)
!2479 = distinct !DILexicalBlock(scope: !2469, file: !2, line: 1554, column: 5)
!2480 = !DILocation(line: 1554, column: 5, scope: !2469, inlinedAt: !2477, atomGroup: 136, atomRank: 1)
!2481 = !DILocation(line: 1552, column: 45, scope: !2469, inlinedAt: !2477, atomGroup: 1, atomRank: 2)
!2482 = !DILocation(line: 1554, column: 5, scope: !2469, inlinedAt: !2477)
!2483 = !DILocation(line: 1555, column: 21, scope: !2484, inlinedAt: !2477)
!2484 = distinct !DILexicalBlock(scope: !2485, file: !2, line: 1555, column: 13)
!2485 = distinct !DILexicalBlock(scope: !2479, file: !2, line: 1554, column: 47)
!2486 = !DILocation(line: 1555, column: 27, scope: !2484, inlinedAt: !2477)
!2487 = !DILocation(line: 1555, column: 27, scope: !2484, inlinedAt: !2477, atomGroup: 5, atomRank: 2)
!2488 = !DILocation(line: 1555, column: 32, scope: !2484, inlinedAt: !2477, atomGroup: 5, atomRank: 1)
!2489 = !DILocation(line: 1555, column: 41, scope: !2484, inlinedAt: !2477)
!2490 = !DILocation(line: 1555, column: 44, scope: !2484, inlinedAt: !2477, atomGroup: 6, atomRank: 2)
!2491 = !DILocation(line: 1555, column: 32, scope: !2484, inlinedAt: !2477, atomGroup: 6, atomRank: 1)
!2492 = !DILocation(line: 1556, column: 20, scope: !2493, inlinedAt: !2477, atomGroup: 7, atomRank: 2)
!2493 = distinct !DILexicalBlock(scope: !2484, file: !2, line: 1555, column: 51)
!2494 = !DILocation(line: 1556, column: 13, scope: !2493, inlinedAt: !2477, atomGroup: 7, atomRank: 1)
!2495 = !DILocation(line: 1554, column: 35, scope: !2479, inlinedAt: !2477, atomGroup: 8, atomRank: 2)
!2496 = !DILocation(line: 1554, column: 43, scope: !2479, inlinedAt: !2477, atomGroup: 9, atomRank: 2)
!2497 = !DILocation(line: 1554, column: 19, scope: !2479, inlinedAt: !2477, atomGroup: 3, atomRank: 1)
!2498 = !DILocation(line: 1554, column: 5, scope: !2469, inlinedAt: !2477, atomGroup: 4, atomRank: 1)
!2499 = distinct !{!2499, !2482, !2500}
!2500 = !DILocation(line: 1558, column: 5, scope: !2469, inlinedAt: !2477)
!2501 = !DILocation(line: 1565, column: 39, scope: !2452, atomGroup: 1, atomRank: 2)
!2502 = !DILocation(line: 1567, column: 14, scope: !2503, atomGroup: 2, atomRank: 2)
!2503 = distinct !DILexicalBlock(scope: !2452, file: !2, line: 1567, column: 9)
!2504 = !DILocation(line: 1567, column: 14, scope: !2503, atomGroup: 2, atomRank: 1)
!2505 = !DILocation(line: 1570, column: 5, scope: !2452)
!2506 = !DILocation(line: 1571, column: 31, scope: !2463, atomGroup: 4, atomRank: 2)
!2507 = !DILocation(line: 0, scope: !2463)
!2508 = !DILocation(line: 1571, column: 112, scope: !2463)
!2509 = !DILocation(line: 1572, column: 11, scope: !2452)
!2510 = !DILocation(line: 1572, column: 17, scope: !2452)
!2511 = !DILocation(line: 1572, column: 17, scope: !2452, atomGroup: 7, atomRank: 2)
!2512 = !DILocation(line: 1572, column: 17, scope: !2452, atomGroup: 7, atomRank: 1)
!2513 = !DILocation(line: 1573, column: 19, scope: !2452)
!2514 = !DILocation(line: 1573, column: 12, scope: !2452)
!2515 = !DILocation(line: 1573, column: 5, scope: !2452)
!2516 = !DILocation(line: 1574, column: 16, scope: !2452)
!2517 = !DILocation(line: 1574, column: 22, scope: !2452, atomGroup: 8, atomRank: 1)
!2518 = !DILocation(line: 1575, column: 13, scope: !2519, atomGroup: 9, atomRank: 2)
!2519 = distinct !DILexicalBlock(scope: !2452, file: !2, line: 1575, column: 9)
!2520 = !DILocation(line: 0, scope: !2519)
!2521 = !DILocation(line: 1575, column: 13, scope: !2519, atomGroup: 9, atomRank: 1)
!2522 = !DILocation(line: 1576, column: 26, scope: !2523, atomGroup: 10, atomRank: 1)
!2523 = distinct !DILexicalBlock(scope: !2519, file: !2, line: 1575, column: 19)
!2524 = !DILocation(line: 1577, column: 5, scope: !2523)
!2525 = !DILocation(line: 1578, column: 27, scope: !2526)
!2526 = distinct !DILexicalBlock(scope: !2519, file: !2, line: 1577, column: 12)
!2527 = !DILocation(line: 1578, column: 9, scope: !2526)
!2528 = !DILocation(line: 1580, column: 12, scope: !2529, atomGroup: 11, atomRank: 2)
!2529 = distinct !DILexicalBlock(scope: !2452, file: !2, line: 1580, column: 9)
!2530 = !DILocation(line: 0, scope: !2529)
!2531 = !DILocation(line: 1580, column: 12, scope: !2529, atomGroup: 11, atomRank: 1)
!2532 = !DILocation(line: 1581, column: 25, scope: !2533, atomGroup: 12, atomRank: 1)
!2533 = distinct !DILexicalBlock(scope: !2529, file: !2, line: 1580, column: 18)
!2534 = !DILocation(line: 1582, column: 5, scope: !2533)
!2535 = !DILocation(line: 1583, column: 30, scope: !2536)
!2536 = distinct !DILexicalBlock(scope: !2529, file: !2, line: 1582, column: 12)
!2537 = !DILocation(line: 0, scope: !323, inlinedAt: !2538)
!2538 = distinct !DILocation(line: 1583, column: 9, scope: !2536)
!2539 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !2538, atomGroup: 4, atomRank: 1)
!2540 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !2538, atomGroup: 5, atomRank: 1)
!2541 = !DILocation(line: 36, column: 9, scope: !332, inlinedAt: !2538)
!2542 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !2538, atomGroup: 82, atomRank: 1)
!2543 = !DILocation(line: 37, column: 9, scope: !332, inlinedAt: !2538)
!2544 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !2538, atomGroup: 83, atomRank: 1)
!2545 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !2538, atomGroup: 87, atomRank: 1)
!2546 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !2538, atomGroup: 88, atomRank: 1)
!2547 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !2538, atomGroup: 92, atomRank: 1)
!2548 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !2538, atomGroup: 93, atomRank: 1)
!2549 = !DILocation(line: 1585, column: 11, scope: !2452)
!2550 = !DILocation(line: 1585, column: 19, scope: !2452, atomGroup: 13, atomRank: 1)
!2551 = !DILocation(line: 1586, column: 11, scope: !2452)
!2552 = !DILocation(line: 1586, column: 20, scope: !2452, atomGroup: 14, atomRank: 1)
!2553 = !DILocation(line: 1587, column: 11, scope: !2452)
!2554 = !DILocation(line: 1587, column: 18, scope: !2452, atomGroup: 15, atomRank: 1)
!2555 = !DILocation(line: 1588, column: 11, scope: !2452)
!2556 = !DILocation(line: 1588, column: 19, scope: !2452, atomGroup: 16, atomRank: 1)
!2557 = !DILocation(line: 1589, column: 14, scope: !2452)
!2558 = !DILocation(line: 1589, column: 20, scope: !2452)
!2559 = !DILocation(line: 1589, column: 20, scope: !2452, atomGroup: 17, atomRank: 3)
!2560 = !DILocation(line: 1589, column: 20, scope: !2452, atomGroup: 17, atomRank: 1)
!2561 = !DILocation(line: 1590, column: 18, scope: !2562)
!2562 = distinct !DILexicalBlock(scope: !2452, file: !2, line: 1590, column: 9)
!2563 = !DILocation(line: 1590, column: 23, scope: !2562, atomGroup: 18, atomRank: 2)
!2564 = !DILocation(line: 1590, column: 23, scope: !2562, atomGroup: 18, atomRank: 1)
!2565 = !DILocation(line: 1591, column: 18, scope: !2566)
!2566 = distinct !DILexicalBlock(scope: !2562, file: !2, line: 1590, column: 29)
!2567 = !DILocation(line: 1591, column: 24, scope: !2566, atomGroup: 19, atomRank: 1)
!2568 = !DILocation(line: 1592, column: 24, scope: !2566, atomGroup: 20, atomRank: 3)
!2569 = !DILocation(line: 1592, column: 24, scope: !2566, atomGroup: 20, atomRank: 1)
!2570 = !DILocation(line: 1593, column: 23, scope: !2566, atomGroup: 21, atomRank: 1)
!2571 = !DILocation(line: 1594, column: 5, scope: !2566)
!2572 = !DILocation(line: 1596, column: 1, scope: !2452, atomGroup: 23, atomRank: 1)
!2573 = !DILocation(line: 0, scope: !1016)
!2574 = !DILocation(line: 1408, column: 13, scope: !1025, atomGroup: 1, atomRank: 2)
!2575 = !DILocation(line: 1408, column: 13, scope: !1025, atomGroup: 1, atomRank: 1)
!2576 = !DILocation(line: 1409, column: 16, scope: !1028)
!2577 = !DILocation(line: 1409, column: 22, scope: !1028, atomGroup: 2, atomRank: 1)
!2578 = !DILocation(line: 1410, column: 5, scope: !1028)
!2579 = !DILocation(line: 1411, column: 12, scope: !1032, atomGroup: 3, atomRank: 2)
!2580 = !DILocation(line: 1411, column: 12, scope: !1032, atomGroup: 3, atomRank: 1)
!2581 = !DILocation(line: 1412, column: 16, scope: !1035)
!2582 = !DILocation(line: 1412, column: 21, scope: !1035, atomGroup: 4, atomRank: 1)
!2583 = !DILocation(line: 1413, column: 5, scope: !1035)
!2584 = !DILocation(line: 1414, column: 1, scope: !1016, atomGroup: 5, atomRank: 1)
!2585 = !DILocation(line: 0, scope: !1045)
!2586 = !DILocation(line: 1600, column: 13, scope: !1055, atomGroup: 1, atomRank: 2)
!2587 = !DILocation(line: 1600, column: 13, scope: !1055, atomGroup: 1, atomRank: 1)
!2588 = !DILocation(line: 1601, column: 20, scope: !1058)
!2589 = !DILocation(line: 1601, column: 26, scope: !1058, atomGroup: 2, atomRank: 1)
!2590 = !DILocation(line: 1602, column: 5, scope: !1058)
!2591 = !DILocation(line: 1603, column: 12, scope: !1062, atomGroup: 3, atomRank: 2)
!2592 = !DILocation(line: 1603, column: 12, scope: !1062, atomGroup: 3, atomRank: 1)
!2593 = !DILocation(line: 1604, column: 20, scope: !1065)
!2594 = !DILocation(line: 1604, column: 25, scope: !1065, atomGroup: 4, atomRank: 1)
!2595 = !DILocation(line: 1605, column: 5, scope: !1065)
!2596 = !DILocation(line: 1606, column: 1, scope: !1045, atomGroup: 5, atomRank: 1)
!2597 = distinct !DISubprogram(name: "FlashShape_Draw", scope: !2, file: !2, line: 1418, type: !2598, scopeLine: 1418, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !2600, keyInstructions: true)
!2598 = !DISubroutineType(types: !2599)
!2599 = !{null, !581, !177, !36}
!2600 = !{!2601, !2602, !2603, !2604, !2615, !2626, !2627, !2628, !2629, !2630, !2631, !2632, !2633, !2635, !2638, !2641}
!2601 = !DILocalVariable(name: "shape", arg: 1, scope: !2597, file: !2, line: 1418, type: !581)
!2602 = !DILocalVariable(name: "prop", arg: 2, scope: !2597, file: !2, line: 1418, type: !177)
!2603 = !DILocalVariable(name: "flash", arg: 3, scope: !2597, file: !2, line: 1418, type: !36)
!2604 = !DILocalVariable(name: "rec", scope: !2597, file: !2, line: 1419, type: !2605)
!2605 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashShapeQuad", file: !38, line: 206, baseType: !2606)
!2606 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashShapeQuad", file: !38, line: 198, size: 192, elements: !2607)
!2607 = !{!2608, !2609, !2610, !2611, !2612, !2613, !2614}
!2608 = !DIDerivedType(tag: DW_TAG_member, name: "image", scope: !2606, file: !38, line: 199, baseType: !130, size: 16)
!2609 = !DIDerivedType(tag: DW_TAG_member, name: "unk02", scope: !2606, file: !38, line: 200, baseType: !108, size: 16, offset: 16)
!2610 = !DIDerivedType(tag: DW_TAG_member, name: "rgba", scope: !2606, file: !38, line: 201, baseType: !59, size: 32, offset: 32)
!2611 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !2606, file: !38, line: 202, baseType: !63, size: 32, offset: 64)
!2612 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !2606, file: !38, line: 203, baseType: !63, size: 32, offset: 96)
!2613 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !2606, file: !38, line: 204, baseType: !63, size: 32, offset: 128)
!2614 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !2606, file: !38, line: 205, baseType: !63, size: 32, offset: 160)
!2615 = !DILocalVariable(name: "quad", scope: !2597, file: !2, line: 1420, type: !2616)
!2616 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashQuad", file: !38, line: 195, baseType: !2617)
!2617 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashQuad", file: !38, line: 190, size: 576, elements: !2618)
!2618 = !{!2619, !2620, !2623, !2624}
!2619 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !2617, file: !38, line: 191, baseType: !59, size: 32)
!2620 = !DIDerivedType(tag: DW_TAG_member, name: "pt", scope: !2617, file: !38, line: 192, baseType: !2621, size: 256, offset: 32)
!2621 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 256, elements: !2622)
!2622 = !{!6, !89}
!2623 = !DIDerivedType(tag: DW_TAG_member, name: "uv", scope: !2617, file: !38, line: 193, baseType: !155, size: 160, offset: 288)
!2624 = !DIDerivedType(tag: DW_TAG_member, name: "rgba", scope: !2617, file: !38, line: 194, baseType: !2625, size: 128, offset: 448)
!2625 = !DICompositeType(tag: DW_TAG_array_type, baseType: !63, size: 128, elements: !5)
!2626 = !DILocalVariable(name: "count", scope: !2597, file: !2, line: 1421, type: !108)
!2627 = !DILocalVariable(name: "w", scope: !2597, file: !2, line: 1422, type: !108)
!2628 = !DILocalVariable(name: "h", scope: !2597, file: !2, line: 1423, type: !108)
!2629 = !DILocalVariable(name: "data", scope: !2597, file: !2, line: 1424, type: !42)
!2630 = !DILocalVariable(name: "img", scope: !2597, file: !2, line: 1425, type: !42)
!2631 = !DILocalVariable(name: "tex", scope: !2597, file: !2, line: 1426, type: !48)
!2632 = !DILocalVariable(name: "i", scope: !2597, file: !2, line: 1427, type: !63)
!2633 = !DILocalVariable(name: "pq", scope: !2597, file: !2, line: 1428, type: !2634)
!2634 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2616, size: 32)
!2635 = !DILocalVariable(name: "pm", scope: !2636, file: !2, line: 1433, type: !2634)
!2636 = distinct !DILexicalBlock(scope: !2637, file: !2, line: 1432, column: 33)
!2637 = distinct !DILexicalBlock(scope: !2597, file: !2, line: 1432, column: 5)
!2638 = !DILocalVariable(name: "regular", scope: !2639, file: !2, line: 1468, type: !144)
!2639 = distinct !DILexicalBlock(scope: !2640, file: !2, line: 1467, column: 53)
!2640 = distinct !DILexicalBlock(scope: !2636, file: !2, line: 1467, column: 13)
!2641 = !DILocalVariable(name: "value", scope: !2639, file: !2, line: 1468, type: !63)
!2642 = distinct !DIAssignID()
!2643 = distinct !DIAssignID()
!2644 = !DILocation(line: 0, scope: !2597)
!2645 = distinct !DIAssignID()
!2646 = distinct !DIAssignID()
!2647 = distinct !DIAssignID()
!2648 = distinct !DIAssignID()
!2649 = distinct !DIAssignID()
!2650 = !DILocation(line: 0, scope: !2639)
!2651 = !DILocation(line: 1419, column: 5, scope: !2597)
!2652 = !DILocation(line: 1420, column: 5, scope: !2597)
!2653 = !DILocation(line: 1421, column: 5, scope: !2597)
!2654 = !DILocation(line: 1422, column: 5, scope: !2597)
!2655 = !DILocation(line: 1423, column: 5, scope: !2597)
!2656 = !DILocation(line: 1430, column: 35, scope: !2597)
!2657 = !DILocation(line: 1430, column: 28, scope: !2597)
!2658 = !DILocation(line: 1430, column: 51, scope: !2597)
!2659 = !DILocation(line: 1430, column: 12, scope: !2597, atomGroup: 1, atomRank: 3)
!2660 = !DILocation(line: 1430, column: 12, scope: !2597, atomGroup: 1, atomRank: 2)
!2661 = !DILocation(line: 1431, column: 25, scope: !2597)
!2662 = !DILocation(line: 1431, column: 20, scope: !2597)
!2663 = !DILocation(line: 1431, column: 5, scope: !2597)
!2664 = !DILocation(line: 1432, column: 21, scope: !2637)
!2665 = !DILocation(line: 1432, column: 19, scope: !2637, atomGroup: 227, atomRank: 1)
!2666 = !DILocation(line: 1432, column: 5, scope: !2597, atomGroup: 228, atomRank: 1)
!2667 = !DILocation(line: 0, scope: !2636)
!2668 = !DILocation(line: 1437, column: 9, scope: !2636)
!2669 = !DILocation(line: 1438, column: 9, scope: !2636)
!2670 = !DILocation(line: 1439, column: 36, scope: !2636)
!2671 = !DILocation(line: 1439, column: 32, scope: !2636)
!2672 = !DILocation(line: 1439, column: 22, scope: !2636)
!2673 = !DILocation(line: 1439, column: 9, scope: !2636)
!2674 = !DILocation(line: 1440, column: 17, scope: !2675)
!2675 = distinct !DILexicalBlock(scope: !2636, file: !2, line: 1440, column: 13)
!2676 = !DILocation(line: 1440, column: 23, scope: !2675, atomGroup: 8, atomRank: 2)
!2677 = !DILocation(line: 1440, column: 23, scope: !2675, atomGroup: 8, atomRank: 1)
!2678 = !DILocation(line: 1441, column: 42, scope: !2679)
!2679 = distinct !DILexicalBlock(scope: !2675, file: !2, line: 1440, column: 29)
!2680 = !DILocation(line: 1441, column: 35, scope: !2679)
!2681 = !DILocation(line: 1441, column: 19, scope: !2679, atomGroup: 9, atomRank: 3)
!2682 = !DILocation(line: 1442, column: 26, scope: !2679)
!2683 = !DILocation(line: 1442, column: 34, scope: !2679)
!2684 = !DILocation(line: 1442, column: 19, scope: !2679)
!2685 = !DILocation(line: 1442, column: 19, scope: !2679, atomGroup: 10, atomRank: 2)
!2686 = !DILocation(line: 1443, column: 21, scope: !2687, atomGroup: 11, atomRank: 2)
!2687 = distinct !DILexicalBlock(scope: !2679, file: !2, line: 1443, column: 17)
!2688 = !DILocation(line: 1443, column: 21, scope: !2687, atomGroup: 11, atomRank: 1)
!2689 = !DILocation(line: 1441, column: 19, scope: !2679, atomGroup: 9, atomRank: 2)
!2690 = !DILocation(line: 1446, column: 24, scope: !2679, atomGroup: 13, atomRank: 1)
!2691 = distinct !DIAssignID()
!2692 = !DILocation(line: 1447, column: 24, scope: !2679, atomGroup: 14, atomRank: 1)
!2693 = distinct !DIAssignID()
!2694 = !DILocation(line: 1448, column: 25, scope: !2679, atomGroup: 15, atomRank: 1)
!2695 = distinct !DIAssignID()
!2696 = !DILocation(line: 1449, column: 28, scope: !2679)
!2697 = !DILocation(line: 1449, column: 24, scope: !2679)
!2698 = !DILocation(line: 1449, column: 13, scope: !2679)
!2699 = !DILocation(line: 1450, column: 28, scope: !2679)
!2700 = !DILocation(line: 1450, column: 24, scope: !2679)
!2701 = !DILocation(line: 1450, column: 13, scope: !2679)
!2702 = !DILocation(line: 1451, column: 26, scope: !2679, atomGroup: 16, atomRank: 3)
!2703 = !DILocation(line: 1451, column: 26, scope: !2679, atomGroup: 16, atomRank: 2)
!2704 = !DILocation(line: 1451, column: 24, scope: !2679, atomGroup: 16, atomRank: 1)
!2705 = distinct !DIAssignID()
!2706 = !DILocation(line: 1452, column: 26, scope: !2679, atomGroup: 17, atomRank: 3)
!2707 = !DILocation(line: 1452, column: 26, scope: !2679, atomGroup: 17, atomRank: 2)
!2708 = !DILocation(line: 1452, column: 24, scope: !2679, atomGroup: 17, atomRank: 1)
!2709 = distinct !DIAssignID()
!2710 = !DILocation(line: 1453, column: 9, scope: !2679)
!2711 = !DILocation(line: 1454, column: 29, scope: !2636, atomGroup: 18, atomRank: 3)
!2712 = !DILocation(line: 1454, column: 25, scope: !2636, atomGroup: 18, atomRank: 2)
!2713 = !DILocation(line: 1454, column: 23, scope: !2636, atomGroup: 18, atomRank: 1)
!2714 = distinct !DIAssignID()
!2715 = !DILocation(line: 1455, column: 29, scope: !2636, atomGroup: 19, atomRank: 3)
!2716 = !DILocation(line: 1455, column: 25, scope: !2636, atomGroup: 19, atomRank: 2)
!2717 = !DILocation(line: 1455, column: 23, scope: !2636, atomGroup: 19, atomRank: 1)
!2718 = distinct !DIAssignID()
!2719 = !DILocation(line: 1456, column: 29, scope: !2636, atomGroup: 20, atomRank: 3)
!2720 = !DILocation(line: 1456, column: 25, scope: !2636, atomGroup: 20, atomRank: 2)
!2721 = !DILocation(line: 1456, column: 23, scope: !2636, atomGroup: 20, atomRank: 1)
!2722 = distinct !DIAssignID()
!2723 = !DILocation(line: 1457, column: 29, scope: !2636, atomGroup: 21, atomRank: 3)
!2724 = !DILocation(line: 1457, column: 25, scope: !2636, atomGroup: 21, atomRank: 2)
!2725 = !DILocation(line: 1457, column: 23, scope: !2636, atomGroup: 21, atomRank: 1)
!2726 = distinct !DIAssignID()
!2727 = !DILocation(line: 1458, column: 23, scope: !2636, atomGroup: 22, atomRank: 1)
!2728 = distinct !DIAssignID()
!2729 = !DILocation(line: 1459, column: 23, scope: !2636, atomGroup: 23, atomRank: 1)
!2730 = distinct !DIAssignID()
!2731 = !DILocation(line: 1460, column: 23, scope: !2636, atomGroup: 24, atomRank: 1)
!2732 = distinct !DIAssignID()
!2733 = !DILocation(line: 1461, column: 23, scope: !2636, atomGroup: 25, atomRank: 1)
!2734 = distinct !DIAssignID()
!2735 = !DILocation(line: 1462, column: 28, scope: !2636)
!2736 = !DILocation(line: 1462, column: 33, scope: !2636, atomGroup: 26, atomRank: 2)
!2737 = !DILocation(line: 1462, column: 22, scope: !2636, atomGroup: 26, atomRank: 1)
!2738 = distinct !DIAssignID()
!2739 = !DILocation(line: 1463, column: 34, scope: !2636)
!2740 = !DILocation(line: 1463, column: 41, scope: !2636, atomGroup: 27, atomRank: 2)
!2741 = !DILocation(line: 1463, column: 22, scope: !2636, atomGroup: 27, atomRank: 1)
!2742 = distinct !DIAssignID()
!2743 = !DILocation(line: 1464, column: 44, scope: !2636, atomGroup: 28, atomRank: 2)
!2744 = !DILocation(line: 1464, column: 22, scope: !2636, atomGroup: 28, atomRank: 1)
!2745 = distinct !DIAssignID()
!2746 = !DILocation(line: 1465, column: 33, scope: !2636, atomGroup: 29, atomRank: 2)
!2747 = !DILocation(line: 1465, column: 22, scope: !2636, atomGroup: 29, atomRank: 1)
!2748 = distinct !DIAssignID()
!2749 = !DILocation(line: 1467, column: 18, scope: !2640, atomGroup: 30, atomRank: 1)
!2750 = !DILocation(line: 1467, column: 28, scope: !2640)
!2751 = !DILocation(line: 1467, column: 34, scope: !2640)
!2752 = !DILocation(line: 1467, column: 34, scope: !2640, atomGroup: 31, atomRank: 2)
!2753 = !DILocation(line: 1467, column: 45, scope: !2640, atomGroup: 31, atomRank: 1)
!2754 = !DILocation(line: 1468, column: 13, scope: !2639)
!2755 = !DILocation(line: 1468, column: 31, scope: !2639, atomGroup: 33, atomRank: 1)
!2756 = distinct !DIAssignID()
!2757 = !DILocation(line: 1468, column: 56, scope: !2639, atomGroup: 34, atomRank: 2)
!2758 = !DILocation(line: 1469, column: 27, scope: !2639)
!2759 = !DILocation(line: 1469, column: 27, scope: !2639, atomGroup: 35, atomRank: 2)
!2760 = !DILocation(line: 1469, column: 27, scope: !2639, atomGroup: 35, atomRank: 1)
!2761 = distinct !DIAssignID()
!2762 = !DILocation(line: 1469, column: 54, scope: !2639, atomGroup: 36, atomRank: 1)
!2763 = distinct !DIAssignID()
!2764 = !DILocation(line: 1469, column: 70, scope: !2639, atomGroup: 37, atomRank: 1)
!2765 = distinct !DIAssignID()
!2766 = !DILocation(line: 1470, column: 13, scope: !2639)
!2767 = !DILocation(line: 1471, column: 34, scope: !2639)
!2768 = !DILocation(line: 1471, column: 56, scope: !2639)
!2769 = !DILocation(line: 1471, column: 68, scope: !2639)
!2770 = !DILocation(line: 1471, column: 80, scope: !2639)
!2771 = !DILocation(line: 1471, column: 70, scope: !2639)
!2772 = !DILocation(line: 1471, column: 92, scope: !2639)
!2773 = !DILocalVariable(name: "q", scope: !2774, file: !2, line: 1302, type: !2616)
!2774 = distinct !DISubprogram(name: "FlashDraw_WideNumber", scope: !2, file: !2, line: 1301, type: !2775, scopeLine: 1301, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !2779, keyInstructions: true)
!2775 = !DISubroutineType(types: !2776)
!2776 = !{null, !2777, !2778, !63, !63, !63, !63}
!2777 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !49, size: 64)
!2778 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !2616, size: 64)
!2779 = !{!2780, !2781, !2782, !2783, !2784, !2785, !2786, !2787, !2788, !2789, !2773, !2790, !2792, !2793, !2794, !2795}
!2780 = !DILocalVariable(name: "tex", arg: 1, scope: !2774, file: !2, line: 1301, type: !2777)
!2781 = !DILocalVariable(name: "base", arg: 2, scope: !2774, file: !2, line: 1301, type: !2778)
!2782 = !DILocalVariable(name: "value", arg: 3, scope: !2774, file: !2, line: 1301, type: !63)
!2783 = !DILocalVariable(name: "w", arg: 4, scope: !2774, file: !2, line: 1301, type: !63)
!2784 = !DILocalVariable(name: "h", arg: 5, scope: !2774, file: !2, line: 1301, type: !63)
!2785 = !DILocalVariable(name: "pitch", arg: 6, scope: !2774, file: !2, line: 1301, type: !63)
!2786 = !DILocalVariable(name: "digits", scope: !2774, file: !2, line: 1302, type: !63)
!2787 = !DILocalVariable(name: "n", scope: !2774, file: !2, line: 1302, type: !63)
!2788 = !DILocalVariable(name: "i", scope: !2774, file: !2, line: 1302, type: !63)
!2789 = !DILocalVariable(name: "j", scope: !2774, file: !2, line: 1302, type: !63)
!2790 = !DILocalVariable(name: "right", scope: !2774, file: !2, line: 1303, type: !2791)
!2791 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 64, elements: !88)
!2792 = !DILocalVariable(name: "edge", scope: !2774, file: !2, line: 1303, type: !2791)
!2793 = !DILocalVariable(name: "fraction", scope: !2774, file: !2, line: 1303, type: !118)
!2794 = !DILocalVariable(name: "advance", scope: !2774, file: !2, line: 1303, type: !118)
!2795 = !DILocalVariable(name: "digit", scope: !2796, file: !2, line: 1310, type: !63)
!2796 = distinct !DILexicalBlock(scope: !2797, file: !2, line: 1309, column: 36)
!2797 = distinct !DILexicalBlock(scope: !2774, file: !2, line: 1309, column: 5)
!2798 = !DILocation(line: 0, scope: !2774, inlinedAt: !2799)
!2799 = distinct !DILocation(line: 1471, column: 13, scope: !2639)
!2800 = !DILocation(line: 1302, column: 31, scope: !2774, inlinedAt: !2799)
!2801 = !DILocation(line: 1304, column: 12, scope: !2774, inlinedAt: !2799, atomGroup: 207, atomRank: 1)
!2802 = !DILocation(line: 1304, column: 5, scope: !2774, inlinedAt: !2799, atomGroup: 208, atomRank: 1)
!2803 = !DILocation(line: 1304, column: 19, scope: !2804, inlinedAt: !2799, atomGroup: 5, atomRank: 2)
!2804 = distinct !DILexicalBlock(scope: !2774, file: !2, line: 1304, column: 17)
!2805 = !DILocation(line: 1304, column: 30, scope: !2804, inlinedAt: !2799, atomGroup: 6, atomRank: 2)
!2806 = !DILocation(line: 1304, column: 12, scope: !2774, inlinedAt: !2799, atomGroup: 3, atomRank: 1)
!2807 = !DILocation(line: 1304, column: 5, scope: !2774, inlinedAt: !2799, atomGroup: 4, atomRank: 1)
!2808 = distinct !{!2808, !2809, !2810}
!2809 = !DILocation(line: 1304, column: 5, scope: !2774, inlinedAt: !2799)
!2810 = !DILocation(line: 1304, column: 33, scope: !2774, inlinedAt: !2799)
!2811 = !DILocation(line: 1308, column: 32, scope: !2812, inlinedAt: !2799, atomGroup: 12, atomRank: 2)
!2812 = distinct !DILexicalBlock(scope: !2813, file: !2, line: 1308, column: 22)
!2813 = distinct !DILexicalBlock(scope: !2774, file: !2, line: 1308, column: 5)
!2814 = !DILocation(line: 1308, column: 70, scope: !2812, inlinedAt: !2799)
!2815 = !DILocation(line: 1308, column: 69, scope: !2812, inlinedAt: !2799, atomGroup: 13, atomRank: 2)
!2816 = !DILocation(line: 1308, column: 32, scope: !2812, inlinedAt: !2799, atomGroup: 215, atomRank: 2)
!2817 = !DILocation(line: 1308, column: 69, scope: !2812, inlinedAt: !2799, atomGroup: 216, atomRank: 2)
!2818 = !DILocation(line: 1306, column: 28, scope: !2774, inlinedAt: !2799)
!2819 = !DILocation(line: 1306, column: 27, scope: !2774, inlinedAt: !2799, atomGroup: 7, atomRank: 2)
!2820 = !DILocation(line: 1307, column: 13, scope: !2774, inlinedAt: !2799)
!2821 = !DILocation(line: 1307, column: 24, scope: !2774, inlinedAt: !2799)
!2822 = !DILocation(line: 1307, column: 23, scope: !2774, inlinedAt: !2799, atomGroup: 8, atomRank: 2)
!2823 = !DILocation(line: 1309, column: 5, scope: !2774, inlinedAt: !2799, atomGroup: 214, atomRank: 1)
!2824 = !DILocation(line: 1310, column: 24, scope: !2796, inlinedAt: !2799, atomGroup: 19, atomRank: 2)
!2825 = !DILocation(line: 0, scope: !2796, inlinedAt: !2799)
!2826 = !DILocation(line: 1310, column: 30, scope: !2796, inlinedAt: !2799, atomGroup: 20, atomRank: 1)
!2827 = distinct !DIAssignID()
!2828 = !DILocation(line: 1311, column: 25, scope: !2796, inlinedAt: !2799)
!2829 = !DILocation(line: 1311, column: 18, scope: !2796, inlinedAt: !2799, atomGroup: 21, atomRank: 2)
!2830 = !DILocation(line: 1311, column: 16, scope: !2796, inlinedAt: !2799, atomGroup: 21, atomRank: 1)
!2831 = distinct !DIAssignID()
!2832 = !DILocation(line: 1311, column: 44, scope: !2796, inlinedAt: !2799, atomGroup: 22, atomRank: 2)
!2833 = !DILocation(line: 1311, column: 36, scope: !2796, inlinedAt: !2799, atomGroup: 22, atomRank: 1)
!2834 = distinct !DIAssignID()
!2835 = !DILocation(line: 1312, column: 25, scope: !2796, inlinedAt: !2799)
!2836 = !DILocation(line: 1312, column: 18, scope: !2796, inlinedAt: !2799, atomGroup: 23, atomRank: 2)
!2837 = !DILocation(line: 1312, column: 16, scope: !2796, inlinedAt: !2799, atomGroup: 23, atomRank: 1)
!2838 = distinct !DIAssignID()
!2839 = !DILocation(line: 1312, column: 44, scope: !2796, inlinedAt: !2799, atomGroup: 24, atomRank: 2)
!2840 = !DILocation(line: 1312, column: 36, scope: !2796, inlinedAt: !2799, atomGroup: 24, atomRank: 1)
!2841 = distinct !DIAssignID()
!2842 = !DILocation(line: 1312, column: 55, scope: !2796, inlinedAt: !2799, atomGroup: 25, atomRank: 1)
!2843 = distinct !DIAssignID()
!2844 = !DILocation(line: 1314, column: 57, scope: !2845, inlinedAt: !2799)
!2845 = distinct !DILexicalBlock(scope: !2846, file: !2, line: 1313, column: 25)
!2846 = distinct !DILexicalBlock(scope: !2796, file: !2, line: 1313, column: 9)
!2847 = !DILocation(line: 1314, column: 32, scope: !2845, inlinedAt: !2799, atomGroup: 29, atomRank: 2)
!2848 = !DILocation(line: 1314, column: 23, scope: !2845, inlinedAt: !2799, atomGroup: 29, atomRank: 1)
!2849 = !DILocation(line: 1315, column: 34, scope: !2845, inlinedAt: !2799, atomGroup: 30, atomRank: 2)
!2850 = !DILocation(line: 1315, column: 23, scope: !2845, inlinedAt: !2799, atomGroup: 30, atomRank: 1)
!2851 = !DILocation(line: 1316, column: 35, scope: !2845, inlinedAt: !2799)
!2852 = !DILocation(line: 1316, column: 34, scope: !2845, inlinedAt: !2799)
!2853 = !DILocation(line: 1316, column: 50, scope: !2845, inlinedAt: !2799)
!2854 = !DILocation(line: 1316, column: 49, scope: !2845, inlinedAt: !2799, atomGroup: 31, atomRank: 2)
!2855 = !DILocation(line: 1316, column: 23, scope: !2845, inlinedAt: !2799, atomGroup: 31, atomRank: 1)
!2856 = !DILocation(line: 1317, column: 35, scope: !2845, inlinedAt: !2799)
!2857 = !DILocation(line: 1317, column: 34, scope: !2845, inlinedAt: !2799)
!2858 = !DILocation(line: 1317, column: 50, scope: !2845, inlinedAt: !2799)
!2859 = !DILocation(line: 1317, column: 49, scope: !2845, inlinedAt: !2799, atomGroup: 32, atomRank: 2)
!2860 = !DILocation(line: 1317, column: 23, scope: !2845, inlinedAt: !2799, atomGroup: 32, atomRank: 1)
!2861 = !DILocation(line: 1314, column: 32, scope: !2845, inlinedAt: !2799, atomGroup: 220, atomRank: 2)
!2862 = !DILocation(line: 1314, column: 23, scope: !2845, inlinedAt: !2799, atomGroup: 220, atomRank: 1)
!2863 = !DILocation(line: 1315, column: 34, scope: !2845, inlinedAt: !2799, atomGroup: 221, atomRank: 2)
!2864 = !DILocation(line: 1315, column: 23, scope: !2845, inlinedAt: !2799, atomGroup: 221, atomRank: 1)
!2865 = !DILocation(line: 1316, column: 49, scope: !2845, inlinedAt: !2799, atomGroup: 222, atomRank: 2)
!2866 = !DILocation(line: 1316, column: 23, scope: !2845, inlinedAt: !2799, atomGroup: 222, atomRank: 1)
!2867 = !DILocation(line: 1317, column: 49, scope: !2845, inlinedAt: !2799, atomGroup: 223, atomRank: 2)
!2868 = !DILocation(line: 1317, column: 23, scope: !2845, inlinedAt: !2799, atomGroup: 223, atomRank: 1)
!2869 = !DILocation(line: 1319, column: 9, scope: !2796, inlinedAt: !2799)
!2870 = !DILocation(line: 1309, column: 23, scope: !2797, inlinedAt: !2799, atomGroup: 35, atomRank: 2)
!2871 = !DILocation(line: 1309, column: 31, scope: !2797, inlinedAt: !2799, atomGroup: 36, atomRank: 2)
!2872 = !DILocation(line: 1309, column: 14, scope: !2797, inlinedAt: !2799, atomGroup: 17, atomRank: 1)
!2873 = !DILocation(line: 1309, column: 5, scope: !2774, inlinedAt: !2799, atomGroup: 18, atomRank: 1)
!2874 = distinct !{!2874, !2875, !2876}
!2875 = !DILocation(line: 1309, column: 5, scope: !2774, inlinedAt: !2799)
!2876 = !DILocation(line: 1320, column: 5, scope: !2774, inlinedAt: !2799)
!2877 = !DILocation(line: 1321, column: 1, scope: !2774, inlinedAt: !2799)
!2878 = !DILocation(line: 1473, column: 9, scope: !2640)
!2879 = !DILocation(line: 1475, column: 9, scope: !2636)
!2880 = !DILocation(line: 1476, column: 24, scope: !2636)
!2881 = !DILocation(line: 1476, column: 9, scope: !2636)
!2882 = !DILocation(line: 1477, column: 5, scope: !2637)
!2883 = !DILocation(line: 1432, column: 29, scope: !2637, atomGroup: 39, atomRank: 2)
!2884 = !DILocation(line: 1432, column: 19, scope: !2637, atomGroup: 3, atomRank: 1)
!2885 = !DILocation(line: 1432, column: 5, scope: !2597, atomGroup: 4, atomRank: 1)
!2886 = distinct !{!2886, !2887, !2888}
!2887 = !DILocation(line: 1432, column: 5, scope: !2597)
!2888 = !DILocation(line: 1477, column: 5, scope: !2597)
!2889 = !DILocation(line: 1478, column: 1, scope: !2597)
!2890 = !DILocation(line: 1478, column: 1, scope: !2597, atomGroup: 41, atomRank: 1)
!2891 = distinct !DISubprogram(name: "FlashDraw_AdjustY", scope: !2, file: !2, line: 665, type: !2892, scopeLine: 665, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !2894, keyInstructions: true)
!2892 = !DISubroutineType(types: !2893)
!2893 = !{!118, !118}
!2894 = !{!2895}
!2895 = !DILocalVariable(name: "y", arg: 1, scope: !2891, file: !2, line: 665, type: !118)
!2896 = !DILocation(line: 0, scope: !2891)
!2897 = !DILocation(line: 666, column: 5, scope: !2891, atomGroup: 1, atomRank: 1)
!2898 = distinct !DISubprogram(name: "FlashDraw_UploadTex", scope: !2, file: !2, line: 672, type: !2899, scopeLine: 672, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !2901, keyInstructions: true)
!2899 = !DISubroutineType(types: !2900)
!2900 = !{!75, !2777, !63, !63}
!2901 = !{!2902, !2903, !2904, !2905, !2915, !2916, !2917, !2918}
!2902 = !DILocalVariable(name: "tex", arg: 1, scope: !2898, file: !2, line: 672, type: !2777)
!2903 = !DILocalVariable(name: "index", arg: 2, scope: !2898, file: !2, line: 672, type: !63)
!2904 = !DILocalVariable(name: "tbp", arg: 3, scope: !2898, file: !2, line: 672, type: !63)
!2905 = !DILocalVariable(name: "pkt", scope: !2898, file: !2, line: 673, type: !2906)
!2906 = !DIDerivedType(tag: DW_TAG_typedef, name: "TexBltPacket", file: !55, line: 60, baseType: !2907)
!2907 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TexBltPacket", file: !55, line: 55, size: 384, elements: !2908)
!2908 = !{!2909, !2911, !2913, !2914}
!2909 = !DIDerivedType(tag: DW_TAG_member, name: "dmaTag", scope: !2907, file: !55, line: 56, baseType: !2910, size: 128)
!2910 = !DICompositeType(tag: DW_TAG_array_type, baseType: !59, size: 128, elements: !5)
!2911 = !DIDerivedType(tag: DW_TAG_member, name: "gifTag", scope: !2907, file: !55, line: 57, baseType: !2912, size: 128, offset: 128)
!2912 = !DICompositeType(tag: DW_TAG_array_type, baseType: !75, size: 128, elements: !88)
!2913 = !DIDerivedType(tag: DW_TAG_member, name: "bitbltbuf", scope: !2907, file: !55, line: 58, baseType: !75, size: 64, offset: 256)
!2914 = !DIDerivedType(tag: DW_TAG_member, name: "reg", scope: !2907, file: !55, line: 59, baseType: !75, size: 64, offset: 320)
!2915 = !DILocalVariable(name: "clut", scope: !2898, file: !2, line: 674, type: !206)
!2916 = !DILocalVariable(name: "pix", scope: !2898, file: !2, line: 675, type: !206)
!2917 = !DILocalVariable(name: "base", scope: !2898, file: !2, line: 676, type: !207)
!2918 = !DILocalVariable(name: "tex0", scope: !2898, file: !2, line: 677, type: !75)
!2919 = distinct !DIAssignID()
!2920 = !DILocation(line: 0, scope: !2898)
!2921 = !DILocation(line: 673, column: 5, scope: !2898)
!2922 = !DILocation(line: 673, column: 18, scope: !2898, atomGroup: 1, atomRank: 1)
!2923 = distinct !DIAssignID()
!2924 = distinct !DIAssignID()
!2925 = distinct !DIAssignID()
!2926 = !DILocation(line: 673, column: 18, scope: !2898)
!2927 = distinct !DIAssignID()
!2928 = distinct !DIAssignID()
!2929 = distinct !DIAssignID()
!2930 = distinct !DIAssignID()
!2931 = !DILocation(line: 674, column: 74, scope: !2898)
!2932 = !DILocation(line: 674, column: 82, scope: !2898)
!2933 = !DILocation(line: 674, column: 80, scope: !2898, atomGroup: 2, atomRank: 3)
!2934 = !DILocation(line: 674, column: 38, scope: !2898, atomGroup: 2, atomRank: 2)
!2935 = !DILocation(line: 679, column: 15, scope: !2936)
!2936 = distinct !DILexicalBlock(scope: !2898, file: !2, line: 679, column: 9)
!2937 = !DILocation(line: 679, column: 23, scope: !2936, atomGroup: 4, atomRank: 2)
!2938 = !DILocation(line: 676, column: 16, scope: !2898, atomGroup: 3, atomRank: 2)
!2939 = !DILocation(line: 679, column: 23, scope: !2936, atomGroup: 4, atomRank: 1)
!2940 = !DILocation(line: 682, column: 53, scope: !2898, atomGroup: 6, atomRank: 3)
!2941 = !DILocation(line: 682, column: 11, scope: !2898, atomGroup: 6, atomRank: 2)
!2942 = !DILocation(line: 683, column: 27, scope: !2898)
!2943 = !DILocation(line: 683, column: 47, scope: !2898)
!2944 = !DILocation(line: 683, column: 37, scope: !2898)
!2945 = !DILocation(line: 683, column: 54, scope: !2898)
!2946 = !DILocation(line: 683, column: 34, scope: !2898, atomGroup: 7, atomRank: 2)
!2947 = !DILocation(line: 683, column: 9, scope: !2898)
!2948 = !DILocation(line: 683, column: 19, scope: !2898, atomGroup: 7, atomRank: 1)
!2949 = distinct !DIAssignID()
!2950 = !DILocation(line: 684, column: 5, scope: !2898)
!2951 = !DILocation(line: 685, column: 21, scope: !2898)
!2952 = !DILocation(line: 685, column: 16, scope: !2898)
!2953 = !DILocation(line: 685, column: 31, scope: !2898)
!2954 = !DILocation(line: 685, column: 5, scope: !2898)
!2955 = !DILocation(line: 686, column: 17, scope: !2898)
!2956 = !DILocation(line: 686, column: 9, scope: !2898, atomGroup: 8, atomRank: 2)
!2957 = !DILocation(line: 687, column: 9, scope: !2898, atomGroup: 9, atomRank: 2)
!2958 = !DILocation(line: 688, column: 22, scope: !2898)
!2959 = !DILocation(line: 688, column: 31, scope: !2898)
!2960 = !DILocation(line: 688, column: 52, scope: !2898)
!2961 = !DILocation(line: 688, column: 41, scope: !2898)
!2962 = !DILocation(line: 688, column: 60, scope: !2898)
!2963 = !DILocation(line: 688, column: 38, scope: !2898, atomGroup: 10, atomRank: 2)
!2964 = !DILocation(line: 688, column: 19, scope: !2898, atomGroup: 10, atomRank: 1)
!2965 = distinct !DIAssignID()
!2966 = !DILocation(line: 689, column: 5, scope: !2898)
!2967 = !DILocation(line: 690, column: 22, scope: !2898)
!2968 = !DILocation(line: 690, column: 16, scope: !2898)
!2969 = !DILocation(line: 690, column: 34, scope: !2898)
!2970 = !DILocation(line: 690, column: 5, scope: !2898)
!2971 = !DILocation(line: 691, column: 17, scope: !2898)
!2972 = !DILocation(line: 691, column: 17, scope: !2898, atomGroup: 11, atomRank: 2)
!2973 = !DILocation(line: 692, column: 22, scope: !2898)
!2974 = !DILocation(line: 694, column: 10, scope: !2898, atomGroup: 14, atomRank: 2)
!2975 = !DILocation(line: 696, column: 1, scope: !2898)
!2976 = !DILocation(line: 695, column: 5, scope: !2898, atomGroup: 16, atomRank: 1)
!2977 = !DISubprogram(name: "Dma_AddData", scope: !2978, file: !2978, line: 120, type: !2979, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2978 = !DIFile(filename: "include/sys/dma.h", directory: "/src")
!2979 = !DISubroutineType(types: !2980)
!2980 = !{null, !169, !63}
!2981 = !DISubprogram(name: "Dma_AddRef", scope: !2978, file: !2978, line: 121, type: !2979, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2982 = distinct !DISubprogram(name: "FlashDraw_PutSprite", scope: !2, file: !2, line: 704, type: !2983, scopeLine: 704, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !2986, keyInstructions: true)
!2983 = !DISubroutineType(types: !2984)
!2984 = !{!2985, !2985, !2778, !75}
!2985 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 64)
!2986 = !{!2987, !2988, !2989, !2990, !2991, !2992, !2993}
!2987 = !DILocalVariable(name: "p", arg: 1, scope: !2982, file: !2, line: 704, type: !2985)
!2988 = !DILocalVariable(name: "q", arg: 2, scope: !2982, file: !2, line: 704, type: !2778)
!2989 = !DILocalVariable(name: "tex0", arg: 3, scope: !2982, file: !2, line: 704, type: !75)
!2990 = !DILocalVariable(name: "uv", scope: !2982, file: !2, line: 705, type: !2625)
!2991 = !DILocalVariable(name: "unused", scope: !2982, file: !2, line: 706, type: !2625)
!2992 = !DILocalVariable(name: "oy", scope: !2982, file: !2, line: 707, type: !63)
!2993 = !DILocalVariable(name: "ox", scope: !2982, file: !2, line: 708, type: !63)
!2994 = !DILocation(line: 0, scope: !2982)
!2995 = !DILocation(line: 710, column: 10, scope: !2982, atomGroup: 1, atomRank: 1)
!2996 = !DILocation(line: 711, column: 5, scope: !2982)
!2997 = !DILocation(line: 711, column: 10, scope: !2982, atomGroup: 2, atomRank: 1)
!2998 = !DILocation(line: 712, column: 7, scope: !2982, atomGroup: 3, atomRank: 2)
!2999 = !DILocation(line: 713, column: 23, scope: !2982)
!3000 = !DILocation(line: 713, column: 18, scope: !2982)
!3001 = !DILocation(line: 713, column: 13, scope: !2982)
!3002 = !DILocation(line: 713, column: 39, scope: !2982)
!3003 = !DILocation(line: 713, column: 34, scope: !2982)
!3004 = !DILocation(line: 713, column: 52, scope: !2982)
!3005 = !DILocation(line: 713, column: 31, scope: !2982)
!3006 = !DILocation(line: 713, column: 66, scope: !2982)
!3007 = !DILocation(line: 713, column: 61, scope: !2982)
!3008 = !DILocation(line: 713, column: 79, scope: !2982)
!3009 = !DILocation(line: 713, column: 58, scope: !2982)
!3010 = !DILocation(line: 713, column: 94, scope: !2982)
!3011 = !DILocation(line: 713, column: 89, scope: !2982)
!3012 = !DILocation(line: 713, column: 107, scope: !2982)
!3013 = !DILocation(line: 713, column: 86, scope: !2982, atomGroup: 4, atomRank: 2)
!3014 = !DILocation(line: 713, column: 10, scope: !2982, atomGroup: 4, atomRank: 1)
!3015 = !DILocation(line: 714, column: 5, scope: !2982)
!3016 = !DILocation(line: 714, column: 10, scope: !2982, atomGroup: 5, atomRank: 1)
!3017 = !DILocation(line: 715, column: 7, scope: !2982, atomGroup: 6, atomRank: 2)
!3018 = !DILocation(line: 716, column: 10, scope: !2982, atomGroup: 7, atomRank: 1)
!3019 = !DILocation(line: 717, column: 5, scope: !2982)
!3020 = !DILocation(line: 717, column: 10, scope: !2982, atomGroup: 8, atomRank: 1)
!3021 = !DILocation(line: 719, column: 16, scope: !2982)
!3022 = !DILocation(line: 719, column: 19, scope: !2982)
!3023 = !DILocation(line: 719, column: 22, scope: !2982, atomGroup: 10, atomRank: 2)
!3024 = !DILocation(line: 720, column: 19, scope: !2982)
!3025 = !DILocation(line: 720, column: 22, scope: !2982, atomGroup: 11, atomRank: 2)
!3026 = !DILocation(line: 721, column: 19, scope: !2982)
!3027 = !DILocation(line: 721, column: 22, scope: !2982, atomGroup: 12, atomRank: 2)
!3028 = !DILocation(line: 722, column: 19, scope: !2982)
!3029 = !DILocation(line: 722, column: 22, scope: !2982, atomGroup: 13, atomRank: 2)
!3030 = !DILocation(line: 723, column: 12, scope: !3031)
!3031 = distinct !DILexicalBlock(scope: !2982, file: !2, line: 723, column: 9)
!3032 = !DILocation(line: 723, column: 18, scope: !3031)
!3033 = !DILocation(line: 723, column: 18, scope: !3031, atomGroup: 14, atomRank: 2)
!3034 = !DILocation(line: 723, column: 18, scope: !3031, atomGroup: 14, atomRank: 1)
!3035 = !DILocation(line: 727, column: 18, scope: !3036)
!3036 = distinct !DILexicalBlock(scope: !2982, file: !2, line: 727, column: 9)
!3037 = !DILocation(line: 727, column: 18, scope: !3036, atomGroup: 17, atomRank: 2)
!3038 = !DILocation(line: 727, column: 18, scope: !3036, atomGroup: 17, atomRank: 1)
!3039 = !DILocation(line: 718, column: 7, scope: !2982, atomGroup: 9, atomRank: 2)
!3040 = !DILocation(line: 733, column: 19, scope: !2982)
!3041 = !DILocation(line: 733, column: 12, scope: !2982)
!3042 = !DILocation(line: 733, column: 40, scope: !2982)
!3043 = !DILocation(line: 733, column: 28, scope: !2982)
!3044 = !DILocation(line: 733, column: 46, scope: !2982)
!3045 = !DILocation(line: 733, column: 25, scope: !2982, atomGroup: 22, atomRank: 2)
!3046 = !DILocation(line: 733, column: 10, scope: !2982, atomGroup: 22, atomRank: 1)
!3047 = !DILocation(line: 734, column: 29, scope: !2982)
!3048 = !DILocation(line: 734, column: 26, scope: !2982)
!3049 = !DILocation(line: 734, column: 39, scope: !2982)
!3050 = !DILocation(line: 734, column: 19, scope: !2982)
!3051 = !DILocation(line: 734, column: 56, scope: !2982)
!3052 = !DILocation(line: 734, column: 13, scope: !2982)
!3053 = !DILocation(line: 734, column: 95, scope: !2982)
!3054 = !DILocation(line: 734, column: 108, scope: !2982)
!3055 = !DILocation(line: 734, column: 71, scope: !2982)
!3056 = !DILocation(line: 734, column: 125, scope: !2982)
!3057 = !DILocation(line: 734, column: 65, scope: !2982)
!3058 = !DILocation(line: 734, column: 131, scope: !2982)
!3059 = !DILocation(line: 734, column: 62, scope: !2982, atomGroup: 23, atomRank: 2)
!3060 = !DILocation(line: 734, column: 5, scope: !2982)
!3061 = !DILocation(line: 734, column: 10, scope: !2982, atomGroup: 23, atomRank: 1)
!3062 = !DILocation(line: 735, column: 7, scope: !2982, atomGroup: 24, atomRank: 2)
!3063 = !DILocation(line: 736, column: 19, scope: !2982)
!3064 = !DILocation(line: 736, column: 12, scope: !2982)
!3065 = !DILocation(line: 736, column: 25, scope: !2982, atomGroup: 25, atomRank: 2)
!3066 = !DILocation(line: 736, column: 10, scope: !2982, atomGroup: 25, atomRank: 1)
!3067 = !DILocation(line: 737, column: 26, scope: !2982)
!3068 = !DILocation(line: 737, column: 39, scope: !2982)
!3069 = !DILocation(line: 737, column: 19, scope: !2982)
!3070 = !DILocation(line: 737, column: 56, scope: !2982)
!3071 = !DILocation(line: 737, column: 13, scope: !2982)
!3072 = !DILocation(line: 737, column: 95, scope: !2982)
!3073 = !DILocation(line: 737, column: 108, scope: !2982)
!3074 = !DILocation(line: 737, column: 71, scope: !2982)
!3075 = !DILocation(line: 737, column: 125, scope: !2982)
!3076 = !DILocation(line: 737, column: 65, scope: !2982)
!3077 = !DILocation(line: 737, column: 131, scope: !2982)
!3078 = !DILocation(line: 737, column: 62, scope: !2982, atomGroup: 26, atomRank: 2)
!3079 = !DILocation(line: 737, column: 5, scope: !2982)
!3080 = !DILocation(line: 737, column: 10, scope: !2982, atomGroup: 26, atomRank: 1)
!3081 = !DILocation(line: 738, column: 7, scope: !2982, atomGroup: 27, atomRank: 2)
!3082 = !DILocation(line: 739, column: 40, scope: !2982)
!3083 = !DILocation(line: 739, column: 28, scope: !2982)
!3084 = !DILocation(line: 739, column: 46, scope: !2982)
!3085 = !DILocation(line: 739, column: 25, scope: !2982, atomGroup: 28, atomRank: 2)
!3086 = !DILocation(line: 739, column: 10, scope: !2982, atomGroup: 28, atomRank: 1)
!3087 = !DILocation(line: 740, column: 26, scope: !2982)
!3088 = !DILocation(line: 740, column: 39, scope: !2982)
!3089 = !DILocation(line: 740, column: 19, scope: !2982)
!3090 = !DILocation(line: 740, column: 56, scope: !2982)
!3091 = !DILocation(line: 740, column: 13, scope: !2982)
!3092 = !DILocation(line: 740, column: 95, scope: !2982)
!3093 = !DILocation(line: 740, column: 108, scope: !2982)
!3094 = !DILocation(line: 740, column: 71, scope: !2982)
!3095 = !DILocation(line: 740, column: 125, scope: !2982)
!3096 = !DILocation(line: 740, column: 65, scope: !2982)
!3097 = !DILocation(line: 740, column: 131, scope: !2982)
!3098 = !DILocation(line: 740, column: 62, scope: !2982, atomGroup: 29, atomRank: 2)
!3099 = !DILocation(line: 740, column: 5, scope: !2982)
!3100 = !DILocation(line: 740, column: 10, scope: !2982, atomGroup: 29, atomRank: 1)
!3101 = !DILocation(line: 741, column: 7, scope: !2982, atomGroup: 30, atomRank: 2)
!3102 = !DILocation(line: 742, column: 25, scope: !2982, atomGroup: 31, atomRank: 2)
!3103 = !DILocation(line: 742, column: 10, scope: !2982, atomGroup: 31, atomRank: 1)
!3104 = !DILocation(line: 743, column: 26, scope: !2982)
!3105 = !DILocation(line: 743, column: 39, scope: !2982)
!3106 = !DILocation(line: 743, column: 19, scope: !2982)
!3107 = !DILocation(line: 743, column: 56, scope: !2982)
!3108 = !DILocation(line: 743, column: 13, scope: !2982)
!3109 = !DILocation(line: 743, column: 95, scope: !2982)
!3110 = !DILocation(line: 743, column: 108, scope: !2982)
!3111 = !DILocation(line: 743, column: 71, scope: !2982)
!3112 = !DILocation(line: 743, column: 125, scope: !2982)
!3113 = !DILocation(line: 743, column: 65, scope: !2982)
!3114 = !DILocation(line: 743, column: 131, scope: !2982)
!3115 = !DILocation(line: 743, column: 62, scope: !2982, atomGroup: 32, atomRank: 2)
!3116 = !DILocation(line: 743, column: 5, scope: !2982)
!3117 = !DILocation(line: 743, column: 10, scope: !2982, atomGroup: 32, atomRank: 1)
!3118 = !DILocation(line: 744, column: 7, scope: !2982, atomGroup: 33, atomRank: 2)
!3119 = !DILocation(line: 745, column: 5, scope: !2982, atomGroup: 35, atomRank: 1)
!3120 = distinct !DISubprogram(name: "FlashDraw_FlatQuad", scope: !2, file: !2, line: 749, type: !3121, scopeLine: 749, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !3123, keyInstructions: true)
!3121 = !DISubroutineType(types: !3122)
!3122 = !{null, !2778}
!3123 = !{!3124, !3125, !3127, !3128}
!3124 = !DILocalVariable(name: "q", arg: 1, scope: !3120, file: !2, line: 749, type: !2778)
!3125 = !DILocalVariable(name: "p", scope: !3120, file: !2, line: 750, type: !3126)
!3126 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 32)
!3127 = !DILocalVariable(name: "oy", scope: !3120, file: !2, line: 751, type: !63)
!3128 = !DILocalVariable(name: "ox", scope: !3120, file: !2, line: 752, type: !63)
!3129 = !DILocation(line: 0, scope: !3120)
!3130 = !DILocation(line: 750, column: 30, scope: !3120, atomGroup: 1, atomRank: 3)
!3131 = !DILocation(line: 750, column: 30, scope: !3120, atomGroup: 1, atomRank: 2)
!3132 = !DILocation(line: 754, column: 10, scope: !3120, atomGroup: 2, atomRank: 1)
!3133 = !DILocation(line: 755, column: 5, scope: !3120)
!3134 = !DILocation(line: 755, column: 10, scope: !3120, atomGroup: 3, atomRank: 1)
!3135 = !DILocation(line: 756, column: 7, scope: !3120, atomGroup: 4, atomRank: 2)
!3136 = !DILocation(line: 757, column: 20, scope: !3120)
!3137 = !DILocation(line: 757, column: 26, scope: !3120)
!3138 = !DILocation(line: 757, column: 13, scope: !3120)
!3139 = !DILocation(line: 757, column: 13, scope: !3120, atomGroup: 5, atomRank: 2)
!3140 = !DILocation(line: 757, column: 10, scope: !3120, atomGroup: 5, atomRank: 1)
!3141 = !DILocation(line: 758, column: 5, scope: !3120)
!3142 = !DILocation(line: 758, column: 10, scope: !3120, atomGroup: 6, atomRank: 1)
!3143 = !DILocation(line: 759, column: 7, scope: !3120, atomGroup: 7, atomRank: 2)
!3144 = !DILocation(line: 760, column: 10, scope: !3120, atomGroup: 8, atomRank: 1)
!3145 = !DILocation(line: 761, column: 5, scope: !3120)
!3146 = !DILocation(line: 761, column: 10, scope: !3120, atomGroup: 9, atomRank: 1)
!3147 = !DILocation(line: 762, column: 7, scope: !3120, atomGroup: 10, atomRank: 2)
!3148 = !DILocation(line: 763, column: 12, scope: !3149)
!3149 = distinct !DILexicalBlock(scope: !3120, file: !2, line: 763, column: 9)
!3150 = !DILocation(line: 763, column: 18, scope: !3149)
!3151 = !DILocation(line: 763, column: 18, scope: !3149, atomGroup: 11, atomRank: 2)
!3152 = !DILocation(line: 763, column: 18, scope: !3149, atomGroup: 11, atomRank: 1)
!3153 = !DILocation(line: 0, scope: !3149)
!3154 = !DILocation(line: 770, column: 5, scope: !3120)
!3155 = !DILocation(line: 770, column: 10, scope: !3120, atomGroup: 16, atomRank: 1)
!3156 = !DILocation(line: 771, column: 7, scope: !3120, atomGroup: 17, atomRank: 2)
!3157 = !DILocation(line: 772, column: 10, scope: !3120, atomGroup: 18, atomRank: 1)
!3158 = !DILocation(line: 773, column: 5, scope: !3120)
!3159 = !DILocation(line: 773, column: 10, scope: !3120, atomGroup: 19, atomRank: 1)
!3160 = !DILocation(line: 774, column: 7, scope: !3120, atomGroup: 20, atomRank: 2)
!3161 = !DILocation(line: 775, column: 10, scope: !3120, atomGroup: 21, atomRank: 1)
!3162 = !DILocation(line: 776, column: 5, scope: !3120)
!3163 = !DILocation(line: 776, column: 10, scope: !3120, atomGroup: 22, atomRank: 1)
!3164 = !DILocation(line: 777, column: 7, scope: !3120, atomGroup: 23, atomRank: 2)
!3165 = !DILocation(line: 778, column: 10, scope: !3120, atomGroup: 24, atomRank: 1)
!3166 = !DILocation(line: 781, column: 23, scope: !3120)
!3167 = !DILocation(line: 781, column: 18, scope: !3120)
!3168 = !DILocation(line: 781, column: 13, scope: !3120)
!3169 = !DILocation(line: 781, column: 39, scope: !3120)
!3170 = !DILocation(line: 781, column: 34, scope: !3120)
!3171 = !DILocation(line: 781, column: 52, scope: !3120)
!3172 = !DILocation(line: 781, column: 31, scope: !3120)
!3173 = !DILocation(line: 781, column: 66, scope: !3120)
!3174 = !DILocation(line: 781, column: 61, scope: !3120)
!3175 = !DILocation(line: 781, column: 79, scope: !3120)
!3176 = !DILocation(line: 781, column: 58, scope: !3120)
!3177 = !DILocation(line: 781, column: 94, scope: !3120)
!3178 = !DILocation(line: 781, column: 89, scope: !3120)
!3179 = !DILocation(line: 781, column: 107, scope: !3120)
!3180 = !DILocation(line: 781, column: 86, scope: !3120, atomGroup: 27, atomRank: 2)
!3181 = !DILocation(line: 781, column: 5, scope: !3120)
!3182 = !DILocation(line: 781, column: 10, scope: !3120, atomGroup: 27, atomRank: 1)
!3183 = !DILocation(line: 782, column: 7, scope: !3120, atomGroup: 28, atomRank: 2)
!3184 = !DILocation(line: 783, column: 29, scope: !3120)
!3185 = !DILocation(line: 783, column: 26, scope: !3120)
!3186 = !DILocation(line: 783, column: 39, scope: !3120)
!3187 = !DILocation(line: 783, column: 19, scope: !3120)
!3188 = !DILocation(line: 783, column: 56, scope: !3120)
!3189 = !DILocation(line: 783, column: 13, scope: !3120)
!3190 = !DILocation(line: 783, column: 95, scope: !3120)
!3191 = !DILocation(line: 783, column: 108, scope: !3120)
!3192 = !DILocation(line: 783, column: 71, scope: !3120)
!3193 = !DILocation(line: 783, column: 125, scope: !3120)
!3194 = !DILocation(line: 783, column: 65, scope: !3120)
!3195 = !DILocation(line: 783, column: 131, scope: !3120)
!3196 = !DILocation(line: 783, column: 62, scope: !3120, atomGroup: 29, atomRank: 2)
!3197 = !DILocation(line: 783, column: 10, scope: !3120, atomGroup: 29, atomRank: 1)
!3198 = !DILocation(line: 784, column: 26, scope: !3120)
!3199 = !DILocation(line: 784, column: 39, scope: !3120)
!3200 = !DILocation(line: 784, column: 19, scope: !3120)
!3201 = !DILocation(line: 784, column: 56, scope: !3120)
!3202 = !DILocation(line: 784, column: 13, scope: !3120)
!3203 = !DILocation(line: 784, column: 95, scope: !3120)
!3204 = !DILocation(line: 784, column: 108, scope: !3120)
!3205 = !DILocation(line: 784, column: 71, scope: !3120)
!3206 = !DILocation(line: 784, column: 125, scope: !3120)
!3207 = !DILocation(line: 784, column: 65, scope: !3120)
!3208 = !DILocation(line: 784, column: 131, scope: !3120)
!3209 = !DILocation(line: 784, column: 62, scope: !3120, atomGroup: 30, atomRank: 2)
!3210 = !DILocation(line: 784, column: 5, scope: !3120)
!3211 = !DILocation(line: 784, column: 10, scope: !3120, atomGroup: 30, atomRank: 1)
!3212 = !DILocation(line: 785, column: 7, scope: !3120, atomGroup: 31, atomRank: 2)
!3213 = !DILocation(line: 786, column: 26, scope: !3120)
!3214 = !DILocation(line: 786, column: 39, scope: !3120)
!3215 = !DILocation(line: 786, column: 19, scope: !3120)
!3216 = !DILocation(line: 786, column: 56, scope: !3120)
!3217 = !DILocation(line: 786, column: 13, scope: !3120)
!3218 = !DILocation(line: 786, column: 95, scope: !3120)
!3219 = !DILocation(line: 786, column: 108, scope: !3120)
!3220 = !DILocation(line: 786, column: 71, scope: !3120)
!3221 = !DILocation(line: 786, column: 125, scope: !3120)
!3222 = !DILocation(line: 786, column: 65, scope: !3120)
!3223 = !DILocation(line: 786, column: 131, scope: !3120)
!3224 = !DILocation(line: 786, column: 62, scope: !3120, atomGroup: 32, atomRank: 2)
!3225 = !DILocation(line: 786, column: 10, scope: !3120, atomGroup: 32, atomRank: 1)
!3226 = !DILocation(line: 787, column: 26, scope: !3120)
!3227 = !DILocation(line: 787, column: 39, scope: !3120)
!3228 = !DILocation(line: 787, column: 19, scope: !3120)
!3229 = !DILocation(line: 787, column: 56, scope: !3120)
!3230 = !DILocation(line: 787, column: 13, scope: !3120)
!3231 = !DILocation(line: 787, column: 95, scope: !3120)
!3232 = !DILocation(line: 787, column: 108, scope: !3120)
!3233 = !DILocation(line: 787, column: 71, scope: !3120)
!3234 = !DILocation(line: 787, column: 125, scope: !3120)
!3235 = !DILocation(line: 787, column: 65, scope: !3120)
!3236 = !DILocation(line: 787, column: 131, scope: !3120)
!3237 = !DILocation(line: 787, column: 62, scope: !3120, atomGroup: 33, atomRank: 2)
!3238 = !DILocation(line: 787, column: 5, scope: !3120)
!3239 = !DILocation(line: 787, column: 10, scope: !3120, atomGroup: 33, atomRank: 1)
!3240 = !DILocation(line: 788, column: 7, scope: !3120, atomGroup: 34, atomRank: 2)
!3241 = !DILocation(line: 789, column: 19, scope: !3120)
!3242 = !DILocation(line: 789, column: 5, scope: !3120)
!3243 = !DILocation(line: 790, column: 1, scope: !3120, atomGroup: 35, atomRank: 1)
!3244 = !DISubprogram(name: "Dma_BeginDirect", scope: !2978, file: !2978, line: 125, type: !3245, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3245 = !DISubroutineType(types: !3246)
!3246 = !{!2985}
!3247 = !DISubprogram(name: "Dma_EndDirect", scope: !2978, file: !2978, line: 126, type: !3248, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3248 = !DISubroutineType(types: !3249)
!3249 = !{null, !2985}
!3250 = distinct !DISubprogram(name: "FlashDraw_MaskQuad", scope: !2, file: !2, line: 794, type: !3251, scopeLine: 794, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !3253, keyInstructions: true)
!3251 = !DISubroutineType(types: !3252)
!3252 = !{null, !2778, !75, !63}
!3253 = !{!3254, !3255, !3256, !3257, !3258, !3259}
!3254 = !DILocalVariable(name: "q", arg: 1, scope: !3250, file: !2, line: 794, type: !2778)
!3255 = !DILocalVariable(name: "tex0", arg: 2, scope: !3250, file: !2, line: 794, type: !75)
!3256 = !DILocalVariable(name: "set", arg: 3, scope: !3250, file: !2, line: 794, type: !63)
!3257 = !DILocalVariable(name: "p", scope: !3250, file: !2, line: 795, type: !3126)
!3258 = !DILocalVariable(name: "frame", scope: !3250, file: !2, line: 796, type: !75)
!3259 = !DILocalVariable(name: "reg", scope: !3250, file: !2, line: 797, type: !75)
!3260 = !DILocation(line: 0, scope: !3250)
!3261 = !DILocation(line: 795, column: 30, scope: !3250, atomGroup: 1, atomRank: 3)
!3262 = !DILocation(line: 795, column: 30, scope: !3250, atomGroup: 1, atomRank: 2)
!3263 = !DILocation(line: 799, column: 10, scope: !3250, atomGroup: 2, atomRank: 1)
!3264 = !DILocation(line: 800, column: 5, scope: !3250)
!3265 = !DILocation(line: 800, column: 10, scope: !3250, atomGroup: 3, atomRank: 1)
!3266 = !DILocation(line: 801, column: 7, scope: !3250, atomGroup: 4, atomRank: 2)
!3267 = !DILocation(line: 802, column: 21, scope: !3250)
!3268 = !DILocation(line: 802, column: 27, scope: !3250)
!3269 = !DILocation(line: 802, column: 14, scope: !3250)
!3270 = !DILocation(line: 802, column: 14, scope: !3250, atomGroup: 5, atomRank: 2)
!3271 = !DILocation(line: 803, column: 9, scope: !3272, atomGroup: 6, atomRank: 2)
!3272 = distinct !DILexicalBlock(scope: !3250, file: !2, line: 803, column: 9)
!3273 = !DILocation(line: 803, column: 9, scope: !3272, atomGroup: 6, atomRank: 1)
!3274 = !DILocation(line: 808, column: 10, scope: !3250, atomGroup: 9, atomRank: 1)
!3275 = !DILocation(line: 809, column: 5, scope: !3250)
!3276 = !DILocation(line: 809, column: 10, scope: !3250, atomGroup: 10, atomRank: 1)
!3277 = !DILocation(line: 810, column: 7, scope: !3250, atomGroup: 11, atomRank: 2)
!3278 = !DILocation(line: 811, column: 10, scope: !3250, atomGroup: 12, atomRank: 1)
!3279 = !DILocation(line: 812, column: 5, scope: !3250)
!3280 = !DILocation(line: 812, column: 10, scope: !3250, atomGroup: 13, atomRank: 1)
!3281 = !DILocation(line: 813, column: 7, scope: !3250, atomGroup: 14, atomRank: 2)
!3282 = !DILocation(line: 814, column: 9, scope: !3283, atomGroup: 15, atomRank: 1)
!3283 = distinct !DILexicalBlock(scope: !3250, file: !2, line: 814, column: 9)
!3284 = !DILocation(line: 0, scope: !3283)
!3285 = !DILocation(line: 819, column: 5, scope: !3250)
!3286 = !DILocation(line: 819, column: 10, scope: !3250, atomGroup: 18, atomRank: 1)
!3287 = !DILocation(line: 821, column: 12, scope: !3288)
!3288 = distinct !DILexicalBlock(scope: !3250, file: !2, line: 821, column: 9)
!3289 = !DILocation(line: 821, column: 18, scope: !3288)
!3290 = !DILocation(line: 821, column: 18, scope: !3288, atomGroup: 20, atomRank: 2)
!3291 = !DILocation(line: 821, column: 18, scope: !3288, atomGroup: 20, atomRank: 1)
!3292 = !DILocation(line: 822, column: 16, scope: !3293, atomGroup: 21, atomRank: 3)
!3293 = distinct !DILexicalBlock(scope: !3288, file: !2, line: 821, column: 26)
!3294 = !DILocation(line: 823, column: 5, scope: !3293)
!3295 = !DILocation(line: 823, column: 25, scope: !3296)
!3296 = distinct !DILexicalBlock(scope: !3288, file: !2, line: 823, column: 16)
!3297 = !DILocation(line: 823, column: 25, scope: !3296, atomGroup: 22, atomRank: 2)
!3298 = !DILocation(line: 823, column: 25, scope: !3296, atomGroup: 22, atomRank: 1)
!3299 = !DILocation(line: 824, column: 16, scope: !3300, atomGroup: 23, atomRank: 3)
!3300 = distinct !DILexicalBlock(scope: !3296, file: !2, line: 823, column: 33)
!3301 = !DILocation(line: 825, column: 5, scope: !3300)
!3302 = !DILocation(line: 826, column: 16, scope: !3303, atomGroup: 24, atomRank: 3)
!3303 = distinct !DILexicalBlock(scope: !3296, file: !2, line: 825, column: 12)
!3304 = !DILocation(line: 820, column: 7, scope: !3250, atomGroup: 19, atomRank: 2)
!3305 = !DILocation(line: 0, scope: !3288)
!3306 = !DILocation(line: 828, column: 5, scope: !3250)
!3307 = !DILocation(line: 828, column: 10, scope: !3250, atomGroup: 25, atomRank: 1)
!3308 = !DILocation(line: 829, column: 7, scope: !3250, atomGroup: 26, atomRank: 2)
!3309 = !DILocation(line: 830, column: 10, scope: !3250, atomGroup: 27, atomRank: 1)
!3310 = !DILocation(line: 831, column: 5, scope: !3250)
!3311 = !DILocation(line: 831, column: 10, scope: !3250, atomGroup: 28, atomRank: 1)
!3312 = !DILocation(line: 832, column: 7, scope: !3250, atomGroup: 29, atomRank: 2)
!3313 = !DILocation(line: 833, column: 10, scope: !3250, atomGroup: 30, atomRank: 1)
!3314 = !DILocation(line: 834, column: 5, scope: !3250)
!3315 = !DILocation(line: 834, column: 10, scope: !3250, atomGroup: 31, atomRank: 1)
!3316 = !DILocation(line: 836, column: 12, scope: !3317)
!3317 = distinct !DILexicalBlock(scope: !3250, file: !2, line: 836, column: 9)
!3318 = !DILocation(line: 836, column: 18, scope: !3317)
!3319 = !DILocation(line: 836, column: 18, scope: !3317, atomGroup: 33, atomRank: 2)
!3320 = !DILocation(line: 835, column: 7, scope: !3250, atomGroup: 32, atomRank: 2)
!3321 = !DILocation(line: 0, scope: !3317)
!3322 = !DILocation(line: 841, column: 5, scope: !3250)
!3323 = !DILocation(line: 841, column: 10, scope: !3250, atomGroup: 36, atomRank: 1)
!3324 = !DILocation(line: 842, column: 7, scope: !3250, atomGroup: 37, atomRank: 2)
!3325 = !DILocation(line: 843, column: 39, scope: !3250)
!3326 = !DILocation(line: 843, column: 19, scope: !3250)
!3327 = !DILocation(line: 843, column: 5, scope: !3250)
!3328 = !DILocation(line: 844, column: 1, scope: !3250, atomGroup: 38, atomRank: 1)
!3329 = distinct !DISubprogram(name: "FlashDraw_Quad", scope: !2, file: !2, line: 848, type: !3330, scopeLine: 848, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !3332, keyInstructions: true)
!3330 = !DISubroutineType(types: !3331)
!3331 = !{null, !2777, !2778}
!3332 = !{!3333, !3334, !3335, !3336}
!3333 = !DILocalVariable(name: "tex", arg: 1, scope: !3329, file: !2, line: 848, type: !2777)
!3334 = !DILocalVariable(name: "q", arg: 2, scope: !3329, file: !2, line: 848, type: !2778)
!3335 = !DILocalVariable(name: "tex0", scope: !3329, file: !2, line: 849, type: !75)
!3336 = !DILocalVariable(name: "p", scope: !3329, file: !2, line: 850, type: !3126)
!3337 = distinct !DIAssignID()
!3338 = !DILocation(line: 0, scope: !3329)
!3339 = !DILocation(line: 852, column: 9, scope: !3340)
!3340 = distinct !DILexicalBlock(scope: !3329, file: !2, line: 852, column: 9)
!3341 = !DILocation(line: 852, column: 20, scope: !3340, atomGroup: 1, atomRank: 2)
!3342 = !DILocation(line: 852, column: 20, scope: !3340, atomGroup: 1, atomRank: 1)
!3343 = !DILocation(line: 855, column: 13, scope: !3344, atomGroup: 3, atomRank: 2)
!3344 = distinct !DILexicalBlock(scope: !3329, file: !2, line: 855, column: 9)
!3345 = !DILocation(line: 855, column: 13, scope: !3344, atomGroup: 3, atomRank: 1)
!3346 = !DILocation(line: 856, column: 47, scope: !3347)
!3347 = distinct !DILexicalBlock(scope: !3344, file: !2, line: 855, column: 19)
!3348 = !DILocation(line: 0, scope: !2898, inlinedAt: !3349)
!3349 = distinct !DILocation(line: 856, column: 16, scope: !3347)
!3350 = !DILocation(line: 673, column: 5, scope: !2898, inlinedAt: !3349)
!3351 = !DILocation(line: 673, column: 18, scope: !2898, inlinedAt: !3349, atomGroup: 1, atomRank: 1)
!3352 = distinct !DIAssignID()
!3353 = distinct !DIAssignID()
!3354 = distinct !DIAssignID()
!3355 = !DILocation(line: 673, column: 18, scope: !2898, inlinedAt: !3349)
!3356 = distinct !DIAssignID()
!3357 = distinct !DIAssignID()
!3358 = distinct !DIAssignID()
!3359 = distinct !DIAssignID()
!3360 = !DILocation(line: 674, column: 74, scope: !2898, inlinedAt: !3349)
!3361 = !DILocation(line: 674, column: 82, scope: !2898, inlinedAt: !3349)
!3362 = !DILocation(line: 674, column: 80, scope: !2898, inlinedAt: !3349, atomGroup: 2, atomRank: 3)
!3363 = !DILocation(line: 674, column: 38, scope: !2898, inlinedAt: !3349, atomGroup: 2, atomRank: 2)
!3364 = !DILocation(line: 679, column: 15, scope: !2936, inlinedAt: !3349)
!3365 = !DILocation(line: 679, column: 23, scope: !2936, inlinedAt: !3349, atomGroup: 4, atomRank: 2)
!3366 = !DILocation(line: 679, column: 23, scope: !2936, inlinedAt: !3349, atomGroup: 4, atomRank: 1)
!3367 = !DILocation(line: 682, column: 53, scope: !2898, inlinedAt: !3349, atomGroup: 6, atomRank: 3)
!3368 = !DILocation(line: 682, column: 11, scope: !2898, inlinedAt: !3349, atomGroup: 6, atomRank: 2)
!3369 = !DILocation(line: 683, column: 47, scope: !2898, inlinedAt: !3349)
!3370 = !DILocation(line: 683, column: 37, scope: !2898, inlinedAt: !3349)
!3371 = !DILocation(line: 683, column: 54, scope: !2898, inlinedAt: !3349)
!3372 = !DILocation(line: 683, column: 34, scope: !2898, inlinedAt: !3349, atomGroup: 7, atomRank: 2)
!3373 = !DILocation(line: 683, column: 9, scope: !2898, inlinedAt: !3349)
!3374 = !DILocation(line: 683, column: 19, scope: !2898, inlinedAt: !3349, atomGroup: 7, atomRank: 1)
!3375 = distinct !DIAssignID()
!3376 = !DILocation(line: 684, column: 5, scope: !2898, inlinedAt: !3349)
!3377 = !DILocation(line: 685, column: 21, scope: !2898, inlinedAt: !3349)
!3378 = !DILocation(line: 685, column: 16, scope: !2898, inlinedAt: !3349)
!3379 = !DILocation(line: 685, column: 31, scope: !2898, inlinedAt: !3349)
!3380 = !DILocation(line: 685, column: 5, scope: !2898, inlinedAt: !3349)
!3381 = !DILocation(line: 686, column: 17, scope: !2898, inlinedAt: !3349)
!3382 = !DILocation(line: 687, column: 9, scope: !2898, inlinedAt: !3349, atomGroup: 9, atomRank: 2)
!3383 = !DILocation(line: 688, column: 22, scope: !2898, inlinedAt: !3349)
!3384 = !DILocation(line: 688, column: 31, scope: !2898, inlinedAt: !3349)
!3385 = !DILocation(line: 688, column: 52, scope: !2898, inlinedAt: !3349)
!3386 = !DILocation(line: 688, column: 41, scope: !2898, inlinedAt: !3349)
!3387 = !DILocation(line: 688, column: 60, scope: !2898, inlinedAt: !3349)
!3388 = !DILocation(line: 688, column: 38, scope: !2898, inlinedAt: !3349, atomGroup: 10, atomRank: 2)
!3389 = !DILocation(line: 688, column: 19, scope: !2898, inlinedAt: !3349, atomGroup: 10, atomRank: 1)
!3390 = distinct !DIAssignID()
!3391 = !DILocation(line: 689, column: 5, scope: !2898, inlinedAt: !3349)
!3392 = !DILocation(line: 690, column: 22, scope: !2898, inlinedAt: !3349)
!3393 = !DILocation(line: 690, column: 16, scope: !2898, inlinedAt: !3349)
!3394 = !DILocation(line: 690, column: 34, scope: !2898, inlinedAt: !3349)
!3395 = !DILocation(line: 690, column: 5, scope: !2898, inlinedAt: !3349)
!3396 = !DILocation(line: 691, column: 17, scope: !2898, inlinedAt: !3349)
!3397 = !DILocation(line: 691, column: 17, scope: !2898, inlinedAt: !3349, atomGroup: 11, atomRank: 2)
!3398 = !DILocation(line: 692, column: 22, scope: !2898, inlinedAt: !3349)
!3399 = !DILocation(line: 694, column: 10, scope: !2898, inlinedAt: !3349, atomGroup: 14, atomRank: 2)
!3400 = !DILocation(line: 696, column: 1, scope: !2898, inlinedAt: !3349)
!3401 = !DILocation(line: 857, column: 9, scope: !3347)
!3402 = !DILocation(line: 862, column: 12, scope: !3403)
!3403 = distinct !DILexicalBlock(scope: !3329, file: !2, line: 862, column: 9)
!3404 = !DILocation(line: 862, column: 18, scope: !3403)
!3405 = !DILocation(line: 862, column: 18, scope: !3403, atomGroup: 6, atomRank: 2)
!3406 = !DILocation(line: 862, column: 18, scope: !3403, atomGroup: 6, atomRank: 1)
!3407 = !DILocation(line: 859, column: 9, scope: !3408)
!3408 = distinct !DILexicalBlock(scope: !3344, file: !2, line: 858, column: 12)
!3409 = !DILocation(line: 860, column: 9, scope: !3408, atomGroup: 5, atomRank: 1)
!3410 = !DILocation(line: 863, column: 9, scope: !3411)
!3411 = distinct !DILexicalBlock(scope: !3403, file: !2, line: 862, column: 26)
!3412 = !DILocation(line: 864, column: 9, scope: !3411)
!3413 = !DILocation(line: 865, column: 9, scope: !3411, atomGroup: 7, atomRank: 1)
!3414 = !DILocation(line: 867, column: 18, scope: !3415)
!3415 = distinct !DILexicalBlock(scope: !3329, file: !2, line: 867, column: 9)
!3416 = !DILocation(line: 867, column: 18, scope: !3415, atomGroup: 8, atomRank: 2)
!3417 = !DILocation(line: 867, column: 18, scope: !3415, atomGroup: 8, atomRank: 1)
!3418 = !DILocation(line: 868, column: 9, scope: !3419)
!3419 = distinct !DILexicalBlock(scope: !3415, file: !2, line: 867, column: 26)
!3420 = !DILocation(line: 869, column: 9, scope: !3419, atomGroup: 9, atomRank: 1)
!3421 = !DILocation(line: 871, column: 9, scope: !3329, atomGroup: 10, atomRank: 3)
!3422 = !DILocation(line: 871, column: 9, scope: !3329, atomGroup: 10, atomRank: 2)
!3423 = !DILocation(line: 872, column: 10, scope: !3329, atomGroup: 11, atomRank: 1)
!3424 = !DILocation(line: 873, column: 5, scope: !3329)
!3425 = !DILocation(line: 873, column: 10, scope: !3329, atomGroup: 12, atomRank: 1)
!3426 = !DILocation(line: 874, column: 7, scope: !3329, atomGroup: 13, atomRank: 2)
!3427 = !DILocation(line: 875, column: 20, scope: !3329)
!3428 = !DILocation(line: 875, column: 26, scope: !3329)
!3429 = !DILocation(line: 875, column: 13, scope: !3329)
!3430 = !DILocation(line: 875, column: 13, scope: !3329, atomGroup: 14, atomRank: 2)
!3431 = !DILocation(line: 875, column: 10, scope: !3329, atomGroup: 14, atomRank: 1)
!3432 = !DILocation(line: 876, column: 5, scope: !3329)
!3433 = !DILocation(line: 876, column: 10, scope: !3329, atomGroup: 15, atomRank: 1)
!3434 = !DILocation(line: 877, column: 7, scope: !3329, atomGroup: 16, atomRank: 2)
!3435 = !DILocation(line: 878, column: 10, scope: !3329, atomGroup: 17, atomRank: 1)
!3436 = !DILocation(line: 879, column: 5, scope: !3329)
!3437 = !DILocation(line: 879, column: 10, scope: !3329, atomGroup: 18, atomRank: 1)
!3438 = !DILocation(line: 880, column: 7, scope: !3329, atomGroup: 19, atomRank: 2)
!3439 = !DILocation(line: 881, column: 12, scope: !3440)
!3440 = distinct !DILexicalBlock(scope: !3329, file: !2, line: 881, column: 9)
!3441 = !DILocation(line: 881, column: 18, scope: !3440)
!3442 = !DILocation(line: 881, column: 18, scope: !3440, atomGroup: 20, atomRank: 2)
!3443 = !DILocation(line: 881, column: 18, scope: !3440, atomGroup: 20, atomRank: 1)
!3444 = !DILocation(line: 0, scope: !3440)
!3445 = !DILocation(line: 888, column: 5, scope: !3329)
!3446 = !DILocation(line: 888, column: 10, scope: !3329, atomGroup: 25, atomRank: 1)
!3447 = !DILocation(line: 889, column: 7, scope: !3329, atomGroup: 26, atomRank: 2)
!3448 = !DILocation(line: 890, column: 10, scope: !3329, atomGroup: 27, atomRank: 1)
!3449 = !DILocation(line: 891, column: 5, scope: !3329)
!3450 = !DILocation(line: 891, column: 10, scope: !3329, atomGroup: 28, atomRank: 1)
!3451 = !DILocation(line: 892, column: 7, scope: !3329, atomGroup: 29, atomRank: 2)
!3452 = !DILocation(line: 893, column: 10, scope: !3329, atomGroup: 30, atomRank: 1)
!3453 = !DILocation(line: 894, column: 5, scope: !3329)
!3454 = !DILocation(line: 894, column: 10, scope: !3329, atomGroup: 31, atomRank: 1)
!3455 = !DILocation(line: 895, column: 7, scope: !3329, atomGroup: 32, atomRank: 2)
!3456 = !DILocation(line: 896, column: 12, scope: !3457)
!3457 = distinct !DILexicalBlock(scope: !3329, file: !2, line: 896, column: 9)
!3458 = !DILocation(line: 896, column: 18, scope: !3457)
!3459 = !DILocation(line: 896, column: 18, scope: !3457, atomGroup: 33, atomRank: 2)
!3460 = !DILocation(line: 0, scope: !3457)
!3461 = !DILocation(line: 901, column: 5, scope: !3329)
!3462 = !DILocation(line: 901, column: 10, scope: !3329, atomGroup: 36, atomRank: 1)
!3463 = !DILocation(line: 902, column: 7, scope: !3329, atomGroup: 37, atomRank: 2)
!3464 = !DILocation(line: 903, column: 39, scope: !3329)
!3465 = !DILocation(line: 903, column: 19, scope: !3329)
!3466 = !DILocation(line: 903, column: 5, scope: !3329)
!3467 = !DILocation(line: 904, column: 1, scope: !3329)
!3468 = !DILocation(line: 904, column: 1, scope: !3329, atomGroup: 38, atomRank: 1)
!3469 = !DISubprogram(name: "Dma_AddTexFlush", scope: !2978, file: !2978, line: 146, type: !3470, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3470 = !DISubroutineType(types: !3471)
!3471 = !{null}
!3472 = !DISubprogram(name: "Gfx_ClearScreen", scope: !3473, file: !3473, line: 120, type: !3474, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3473 = !DIFile(filename: "include/sys/gfx.h", directory: "/src")
!3474 = !DISubroutineType(types: !3475)
!3475 = !{null, !63, !59}
!3476 = distinct !DISubprogram(name: "FlashDraw_TransformQuad", scope: !2, file: !2, line: 909, type: !3477, scopeLine: 909, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !3479, keyInstructions: true)
!3477 = !DISubroutineType(types: !3478)
!3478 = !{null, !2778, !683, !326, !177, !348}
!3479 = !{!3480, !3481, !3482, !3483, !3484, !3485, !3486, !3487, !3488, !3489, !3490, !3495, !3496, !3497, !3498, !3504, !3505, !3506}
!3480 = !DILocalVariable(name: "q", arg: 1, scope: !3476, file: !2, line: 909, type: !2778)
!3481 = !DILocalVariable(name: "mtx", arg: 2, scope: !3476, file: !2, line: 909, type: !683)
!3482 = !DILocalVariable(name: "cx", arg: 3, scope: !3476, file: !2, line: 909, type: !326)
!3483 = !DILocalVariable(name: "prop", arg: 4, scope: !3476, file: !2, line: 909, type: !177)
!3484 = !DILocalVariable(name: "ofs", arg: 5, scope: !3476, file: !2, line: 909, type: !348)
!3485 = !DILocalVariable(name: "i", scope: !3476, file: !2, line: 910, type: !63)
!3486 = !DILocalVariable(name: "x", scope: !3476, file: !2, line: 911, type: !118)
!3487 = !DILocalVariable(name: "y", scope: !3476, file: !2, line: 912, type: !118)
!3488 = !DILocalVariable(name: "sx", scope: !3476, file: !2, line: 913, type: !118)
!3489 = !DILocalVariable(name: "sy", scope: !3476, file: !2, line: 914, type: !118)
!3490 = !DILocalVariable(name: "xs", scope: !3491, file: !2, line: 918, type: !3494)
!3491 = distinct !DILexicalBlock(scope: !3492, file: !2, line: 917, column: 33)
!3492 = distinct !DILexicalBlock(scope: !3493, file: !2, line: 917, column: 9)
!3493 = distinct !DILexicalBlock(scope: !3476, file: !2, line: 916, column: 5)
!3494 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !118, size: 32)
!3495 = !DILocalVariable(name: "ys", scope: !3491, file: !2, line: 919, type: !3494)
!3496 = !DILocalVariable(name: "px", scope: !3491, file: !2, line: 920, type: !3494)
!3497 = !DILocalVariable(name: "py", scope: !3491, file: !2, line: 921, type: !3494)
!3498 = !DILocalVariable(name: "xs", scope: !3499, file: !2, line: 948, type: !3494)
!3499 = distinct !DILexicalBlock(scope: !3500, file: !2, line: 947, column: 37)
!3500 = distinct !DILexicalBlock(scope: !3501, file: !2, line: 947, column: 13)
!3501 = distinct !DILexicalBlock(scope: !3502, file: !2, line: 946, column: 9)
!3502 = distinct !DILexicalBlock(scope: !3503, file: !2, line: 939, column: 20)
!3503 = distinct !DILexicalBlock(scope: !3476, file: !2, line: 939, column: 9)
!3504 = !DILocalVariable(name: "ys", scope: !3499, file: !2, line: 949, type: !3494)
!3505 = !DILocalVariable(name: "px", scope: !3499, file: !2, line: 950, type: !3494)
!3506 = !DILocalVariable(name: "py", scope: !3499, file: !2, line: 951, type: !3494)
!3507 = !DILocation(line: 0, scope: !3476)
!3508 = !DILocation(line: 0, scope: !3491)
!3509 = !DILocation(line: 923, column: 17, scope: !3491, atomGroup: 8, atomRank: 2)
!3510 = !DILocation(line: 924, column: 17, scope: !3491, atomGroup: 9, atomRank: 2)
!3511 = !DILocation(line: 925, column: 23, scope: !3491)
!3512 = !DILocation(line: 925, column: 21, scope: !3491)
!3513 = !DILocation(line: 925, column: 39, scope: !3491)
!3514 = !DILocation(line: 925, column: 37, scope: !3491)
!3515 = !DILocation(line: 925, column: 33, scope: !3491)
!3516 = !DILocation(line: 925, column: 51, scope: !3491)
!3517 = !DILocation(line: 925, column: 49, scope: !3491, atomGroup: 10, atomRank: 2)
!3518 = !DILocation(line: 925, column: 17, scope: !3491, atomGroup: 10, atomRank: 1)
!3519 = !DILocation(line: 926, column: 23, scope: !3491)
!3520 = !DILocation(line: 926, column: 21, scope: !3491)
!3521 = !DILocation(line: 926, column: 39, scope: !3491)
!3522 = !DILocation(line: 926, column: 37, scope: !3491)
!3523 = !DILocation(line: 926, column: 33, scope: !3491)
!3524 = !DILocation(line: 926, column: 51, scope: !3491)
!3525 = !DILocation(line: 926, column: 49, scope: !3491, atomGroup: 11, atomRank: 2)
!3526 = !DILocation(line: 926, column: 17, scope: !3491, atomGroup: 11, atomRank: 1)
!3527 = !DILocation(line: 927, column: 22, scope: !3528, atomGroup: 12, atomRank: 1)
!3528 = distinct !DILexicalBlock(scope: !3491, file: !2, line: 927, column: 17)
!3529 = !DILocation(line: 928, column: 29, scope: !3530)
!3530 = distinct !DILexicalBlock(scope: !3528, file: !2, line: 927, column: 28)
!3531 = !DILocation(line: 928, column: 24, scope: !3530)
!3532 = !DILocation(line: 928, column: 21, scope: !3530, atomGroup: 13, atomRank: 2)
!3533 = !DILocation(line: 928, column: 21, scope: !3530, atomGroup: 13, atomRank: 1)
!3534 = !DILocation(line: 929, column: 29, scope: !3530)
!3535 = !DILocation(line: 929, column: 24, scope: !3530)
!3536 = !DILocation(line: 929, column: 21, scope: !3530, atomGroup: 14, atomRank: 2)
!3537 = !DILocation(line: 929, column: 21, scope: !3530, atomGroup: 14, atomRank: 1)
!3538 = !DILocation(line: 930, column: 13, scope: !3530)
!3539 = !DILocation(line: 920, column: 40, scope: !3491, atomGroup: 153, atomRank: 2)
!3540 = !DILocation(line: 921, column: 40, scope: !3491, atomGroup: 154, atomRank: 2)
!3541 = !DILocation(line: 923, column: 17, scope: !3491, atomGroup: 155, atomRank: 2)
!3542 = !DILocation(line: 924, column: 17, scope: !3491, atomGroup: 156, atomRank: 2)
!3543 = !DILocation(line: 925, column: 49, scope: !3491, atomGroup: 157, atomRank: 2)
!3544 = !DILocation(line: 925, column: 17, scope: !3491, atomGroup: 157, atomRank: 1)
!3545 = !DILocation(line: 926, column: 49, scope: !3491, atomGroup: 158, atomRank: 2)
!3546 = !DILocation(line: 926, column: 17, scope: !3491, atomGroup: 158, atomRank: 1)
!3547 = !DILocation(line: 927, column: 22, scope: !3528, atomGroup: 159, atomRank: 1)
!3548 = !DILocation(line: 928, column: 21, scope: !3530, atomGroup: 160, atomRank: 2)
!3549 = !DILocation(line: 928, column: 21, scope: !3530, atomGroup: 160, atomRank: 1)
!3550 = !DILocation(line: 929, column: 21, scope: !3530, atomGroup: 161, atomRank: 2)
!3551 = !DILocation(line: 929, column: 21, scope: !3530, atomGroup: 161, atomRank: 1)
!3552 = !DILocation(line: 920, column: 40, scope: !3491, atomGroup: 165, atomRank: 2)
!3553 = !DILocation(line: 921, column: 40, scope: !3491, atomGroup: 166, atomRank: 2)
!3554 = !DILocation(line: 923, column: 17, scope: !3491, atomGroup: 167, atomRank: 2)
!3555 = !DILocation(line: 924, column: 17, scope: !3491, atomGroup: 168, atomRank: 2)
!3556 = !DILocation(line: 925, column: 49, scope: !3491, atomGroup: 169, atomRank: 2)
!3557 = !DILocation(line: 925, column: 17, scope: !3491, atomGroup: 169, atomRank: 1)
!3558 = !DILocation(line: 926, column: 49, scope: !3491, atomGroup: 170, atomRank: 2)
!3559 = !DILocation(line: 926, column: 17, scope: !3491, atomGroup: 170, atomRank: 1)
!3560 = !DILocation(line: 927, column: 22, scope: !3528, atomGroup: 171, atomRank: 1)
!3561 = !DILocation(line: 928, column: 21, scope: !3530, atomGroup: 172, atomRank: 2)
!3562 = !DILocation(line: 928, column: 21, scope: !3530, atomGroup: 172, atomRank: 1)
!3563 = !DILocation(line: 929, column: 21, scope: !3530, atomGroup: 173, atomRank: 2)
!3564 = !DILocation(line: 929, column: 21, scope: !3530, atomGroup: 173, atomRank: 1)
!3565 = !DILocation(line: 934, column: 33, scope: !3476)
!3566 = !DILocation(line: 933, column: 19, scope: !3476)
!3567 = !DILocation(line: 933, column: 33, scope: !3476)
!3568 = !DILocation(line: 933, column: 31, scope: !3476)
!3569 = !DILocation(line: 933, column: 47, scope: !3476)
!3570 = !DILocation(line: 933, column: 45, scope: !3476, atomGroup: 17, atomRank: 2)
!3571 = !DILocation(line: 933, column: 5, scope: !3476)
!3572 = !DILocation(line: 933, column: 17, scope: !3476, atomGroup: 17, atomRank: 1)
!3573 = !DILocation(line: 934, column: 19, scope: !3476)
!3574 = !DILocation(line: 934, column: 31, scope: !3476)
!3575 = !DILocation(line: 934, column: 47, scope: !3476)
!3576 = !DILocation(line: 934, column: 45, scope: !3476, atomGroup: 18, atomRank: 2)
!3577 = !DILocation(line: 934, column: 5, scope: !3476)
!3578 = !DILocation(line: 934, column: 17, scope: !3476, atomGroup: 18, atomRank: 1)
!3579 = !DILocation(line: 935, column: 47, scope: !3476)
!3580 = !DILocation(line: 935, column: 44, scope: !3476)
!3581 = !DILocation(line: 935, column: 39, scope: !3476)
!3582 = !DILocation(line: 935, column: 57, scope: !3476)
!3583 = !DILocation(line: 935, column: 55, scope: !3476)
!3584 = !DILocation(line: 935, column: 33, scope: !3476)
!3585 = !DILocation(line: 935, column: 75, scope: !3476)
!3586 = !DILocation(line: 935, column: 71, scope: !3476)
!3587 = !DILocation(line: 935, column: 69, scope: !3476)
!3588 = !DILocalVariable(name: "v", arg: 1, scope: !3589, file: !2, line: 590, type: !63)
!3589 = distinct !DISubprogram(name: "Flash_Clamp255", scope: !2, file: !2, line: 590, type: !3590, scopeLine: 590, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !3592, keyInstructions: true)
!3590 = !DISubroutineType(types: !3591)
!3591 = !{!63, !63}
!3592 = !{!3588}
!3593 = !DILocation(line: 0, scope: !3589, inlinedAt: !3594)
!3594 = distinct !DILocation(line: 935, column: 18, scope: !3476)
!3595 = !DILocation(line: 591, column: 12, scope: !3589, inlinedAt: !3594, atomGroup: 2, atomRank: 1)
!3596 = !DILocation(line: 935, column: 16, scope: !3476, atomGroup: 19, atomRank: 1)
!3597 = !DILocation(line: 936, column: 44, scope: !3476)
!3598 = !DILocation(line: 936, column: 39, scope: !3476)
!3599 = !DILocation(line: 936, column: 57, scope: !3476)
!3600 = !DILocation(line: 936, column: 55, scope: !3476)
!3601 = !DILocation(line: 936, column: 33, scope: !3476)
!3602 = !DILocation(line: 936, column: 71, scope: !3476)
!3603 = !DILocation(line: 936, column: 69, scope: !3476)
!3604 = !DILocation(line: 0, scope: !3589, inlinedAt: !3605)
!3605 = distinct !DILocation(line: 936, column: 18, scope: !3476)
!3606 = !DILocation(line: 591, column: 12, scope: !3589, inlinedAt: !3605, atomGroup: 2, atomRank: 1)
!3607 = !DILocation(line: 936, column: 16, scope: !3476, atomGroup: 20, atomRank: 1)
!3608 = !DILocation(line: 937, column: 44, scope: !3476)
!3609 = !DILocation(line: 937, column: 39, scope: !3476)
!3610 = !DILocation(line: 937, column: 57, scope: !3476)
!3611 = !DILocation(line: 937, column: 55, scope: !3476)
!3612 = !DILocation(line: 937, column: 33, scope: !3476)
!3613 = !DILocation(line: 937, column: 71, scope: !3476)
!3614 = !DILocation(line: 937, column: 69, scope: !3476)
!3615 = !DILocation(line: 0, scope: !3589, inlinedAt: !3616)
!3616 = distinct !DILocation(line: 937, column: 18, scope: !3476)
!3617 = !DILocation(line: 591, column: 12, scope: !3589, inlinedAt: !3616, atomGroup: 2, atomRank: 1)
!3618 = !DILocation(line: 937, column: 16, scope: !3476, atomGroup: 21, atomRank: 1)
!3619 = !DILocation(line: 938, column: 44, scope: !3476)
!3620 = !DILocation(line: 938, column: 39, scope: !3476)
!3621 = !DILocation(line: 938, column: 57, scope: !3476)
!3622 = !DILocation(line: 938, column: 55, scope: !3476)
!3623 = !DILocation(line: 938, column: 33, scope: !3476)
!3624 = !DILocation(line: 938, column: 71, scope: !3476)
!3625 = !DILocation(line: 938, column: 69, scope: !3476)
!3626 = !DILocation(line: 0, scope: !3589, inlinedAt: !3627)
!3627 = distinct !DILocation(line: 938, column: 18, scope: !3476)
!3628 = !DILocation(line: 591, column: 12, scope: !3589, inlinedAt: !3627, atomGroup: 2, atomRank: 1)
!3629 = !DILocation(line: 938, column: 16, scope: !3476, atomGroup: 22, atomRank: 1)
!3630 = !DILocation(line: 939, column: 14, scope: !3503, atomGroup: 23, atomRank: 1)
!3631 = !DILocation(line: 940, column: 20, scope: !3502)
!3632 = !DILocation(line: 940, column: 14, scope: !3502, atomGroup: 24, atomRank: 2)
!3633 = !DILocation(line: 941, column: 14, scope: !3502)
!3634 = !DILocation(line: 941, column: 14, scope: !3502, atomGroup: 25, atomRank: 2)
!3635 = !DILocation(line: 942, column: 19, scope: !3636)
!3636 = distinct !DILexicalBlock(scope: !3502, file: !2, line: 942, column: 13)
!3637 = !DILocation(line: 942, column: 25, scope: !3636)
!3638 = !DILocation(line: 942, column: 25, scope: !3636, atomGroup: 26, atomRank: 2)
!3639 = !DILocation(line: 942, column: 25, scope: !3636, atomGroup: 26, atomRank: 1)
!3640 = !DILocation(line: 943, column: 25, scope: !3641)
!3641 = distinct !DILexicalBlock(scope: !3636, file: !2, line: 942, column: 35)
!3642 = !DILocation(line: 943, column: 16, scope: !3641, atomGroup: 27, atomRank: 2)
!3643 = !DILocation(line: 944, column: 25, scope: !3641)
!3644 = !DILocation(line: 944, column: 16, scope: !3641, atomGroup: 28, atomRank: 2)
!3645 = !DILocation(line: 945, column: 9, scope: !3641)
!3646 = !DILocation(line: 0, scope: !3502)
!3647 = !DILocation(line: 0, scope: !3499)
!3648 = !DILocation(line: 955, column: 25, scope: !3499)
!3649 = !DILocation(line: 955, column: 36, scope: !3499)
!3650 = !DILocation(line: 955, column: 34, scope: !3499)
!3651 = !DILocation(line: 955, column: 30, scope: !3499)
!3652 = !DILocation(line: 955, column: 53, scope: !3499)
!3653 = !DILocation(line: 955, column: 51, scope: !3499, atomGroup: 38, atomRank: 2)
!3654 = !DILocation(line: 955, column: 21, scope: !3499, atomGroup: 38, atomRank: 1)
!3655 = !DILocation(line: 956, column: 27, scope: !3499)
!3656 = !DILocation(line: 956, column: 25, scope: !3499)
!3657 = !DILocation(line: 956, column: 46, scope: !3499)
!3658 = !DILocation(line: 956, column: 42, scope: !3499)
!3659 = !DILocation(line: 956, column: 53, scope: !3499)
!3660 = !DILocation(line: 956, column: 51, scope: !3499, atomGroup: 39, atomRank: 2)
!3661 = !DILocation(line: 956, column: 21, scope: !3499, atomGroup: 39, atomRank: 1)
!3662 = !DILocation(line: 957, column: 27, scope: !3663)
!3663 = distinct !DILexicalBlock(scope: !3499, file: !2, line: 957, column: 21)
!3664 = !DILocation(line: 957, column: 33, scope: !3663)
!3665 = !DILocation(line: 957, column: 33, scope: !3663, atomGroup: 40, atomRank: 2)
!3666 = !DILocation(line: 957, column: 33, scope: !3663, atomGroup: 40, atomRank: 1)
!3667 = !DILocation(line: 958, column: 34, scope: !3668)
!3668 = distinct !DILexicalBlock(scope: !3663, file: !2, line: 957, column: 43)
!3669 = !DILocation(line: 958, column: 25, scope: !3668, atomGroup: 41, atomRank: 2)
!3670 = !DILocation(line: 958, column: 25, scope: !3668, atomGroup: 41, atomRank: 1)
!3671 = !DILocation(line: 959, column: 34, scope: !3668)
!3672 = !DILocation(line: 959, column: 25, scope: !3668, atomGroup: 42, atomRank: 2)
!3673 = !DILocation(line: 959, column: 25, scope: !3668, atomGroup: 42, atomRank: 1)
!3674 = !DILocation(line: 961, column: 29, scope: !3675)
!3675 = distinct !DILexicalBlock(scope: !3499, file: !2, line: 961, column: 21)
!3676 = !DILocation(line: 960, column: 17, scope: !3668)
!3677 = !DILocation(line: 961, column: 35, scope: !3675)
!3678 = !DILocation(line: 961, column: 35, scope: !3675, atomGroup: 43, atomRank: 2)
!3679 = !DILocation(line: 961, column: 21, scope: !3675, atomGroup: 43, atomRank: 1)
!3680 = !DILocation(line: 962, column: 33, scope: !3681)
!3681 = distinct !DILexicalBlock(scope: !3675, file: !2, line: 961, column: 46)
!3682 = !DILocation(line: 962, column: 28, scope: !3681)
!3683 = !DILocation(line: 962, column: 25, scope: !3681, atomGroup: 44, atomRank: 2)
!3684 = !DILocation(line: 962, column: 25, scope: !3681, atomGroup: 44, atomRank: 1)
!3685 = !DILocation(line: 963, column: 33, scope: !3681)
!3686 = !DILocation(line: 963, column: 28, scope: !3681)
!3687 = !DILocation(line: 963, column: 25, scope: !3681, atomGroup: 45, atomRank: 2)
!3688 = !DILocation(line: 963, column: 25, scope: !3681, atomGroup: 45, atomRank: 1)
!3689 = !DILocation(line: 964, column: 17, scope: !3681)
!3690 = !DILocation(line: 953, column: 21, scope: !3499, atomGroup: 179, atomRank: 2)
!3691 = !DILocation(line: 954, column: 21, scope: !3499, atomGroup: 180, atomRank: 2)
!3692 = !DILocation(line: 955, column: 51, scope: !3499, atomGroup: 181, atomRank: 2)
!3693 = !DILocation(line: 955, column: 21, scope: !3499, atomGroup: 181, atomRank: 1)
!3694 = !DILocation(line: 956, column: 51, scope: !3499, atomGroup: 182, atomRank: 2)
!3695 = !DILocation(line: 956, column: 21, scope: !3499, atomGroup: 182, atomRank: 1)
!3696 = !DILocation(line: 957, column: 33, scope: !3663, atomGroup: 183, atomRank: 2)
!3697 = !DILocation(line: 957, column: 33, scope: !3663, atomGroup: 183, atomRank: 1)
!3698 = !DILocation(line: 958, column: 25, scope: !3668, atomGroup: 184, atomRank: 2)
!3699 = !DILocation(line: 958, column: 25, scope: !3668, atomGroup: 184, atomRank: 1)
!3700 = !DILocation(line: 959, column: 25, scope: !3668, atomGroup: 185, atomRank: 2)
!3701 = !DILocation(line: 959, column: 25, scope: !3668, atomGroup: 185, atomRank: 1)
!3702 = !DILocation(line: 961, column: 35, scope: !3675, atomGroup: 186, atomRank: 2)
!3703 = !DILocation(line: 961, column: 21, scope: !3675, atomGroup: 186, atomRank: 1)
!3704 = !DILocation(line: 962, column: 25, scope: !3681, atomGroup: 187, atomRank: 2)
!3705 = !DILocation(line: 962, column: 25, scope: !3681, atomGroup: 187, atomRank: 1)
!3706 = !DILocation(line: 963, column: 25, scope: !3681, atomGroup: 188, atomRank: 2)
!3707 = !DILocation(line: 963, column: 25, scope: !3681, atomGroup: 188, atomRank: 1)
!3708 = !DILocation(line: 953, column: 21, scope: !3499, atomGroup: 194, atomRank: 2)
!3709 = !DILocation(line: 954, column: 21, scope: !3499, atomGroup: 195, atomRank: 2)
!3710 = !DILocation(line: 955, column: 51, scope: !3499, atomGroup: 196, atomRank: 2)
!3711 = !DILocation(line: 955, column: 21, scope: !3499, atomGroup: 196, atomRank: 1)
!3712 = !DILocation(line: 956, column: 51, scope: !3499, atomGroup: 197, atomRank: 2)
!3713 = !DILocation(line: 956, column: 21, scope: !3499, atomGroup: 197, atomRank: 1)
!3714 = !DILocation(line: 957, column: 33, scope: !3663, atomGroup: 198, atomRank: 2)
!3715 = !DILocation(line: 957, column: 33, scope: !3663, atomGroup: 198, atomRank: 1)
!3716 = !DILocation(line: 958, column: 25, scope: !3668, atomGroup: 199, atomRank: 2)
!3717 = !DILocation(line: 958, column: 25, scope: !3668, atomGroup: 199, atomRank: 1)
!3718 = !DILocation(line: 959, column: 25, scope: !3668, atomGroup: 200, atomRank: 2)
!3719 = !DILocation(line: 959, column: 25, scope: !3668, atomGroup: 200, atomRank: 1)
!3720 = !DILocation(line: 961, column: 35, scope: !3675, atomGroup: 201, atomRank: 2)
!3721 = !DILocation(line: 961, column: 21, scope: !3675, atomGroup: 201, atomRank: 1)
!3722 = !DILocation(line: 962, column: 25, scope: !3681, atomGroup: 202, atomRank: 2)
!3723 = !DILocation(line: 962, column: 25, scope: !3681, atomGroup: 202, atomRank: 1)
!3724 = !DILocation(line: 963, column: 25, scope: !3681, atomGroup: 203, atomRank: 2)
!3725 = !DILocation(line: 963, column: 25, scope: !3681, atomGroup: 203, atomRank: 1)
!3726 = !DILocation(line: 968, column: 37, scope: !3502)
!3727 = !DILocation(line: 967, column: 23, scope: !3502)
!3728 = !DILocation(line: 967, column: 37, scope: !3502)
!3729 = !DILocation(line: 967, column: 35, scope: !3502)
!3730 = !DILocation(line: 967, column: 51, scope: !3502)
!3731 = !DILocation(line: 967, column: 49, scope: !3502, atomGroup: 48, atomRank: 2)
!3732 = !DILocation(line: 967, column: 21, scope: !3502, atomGroup: 48, atomRank: 1)
!3733 = !DILocation(line: 968, column: 23, scope: !3502)
!3734 = !DILocation(line: 968, column: 35, scope: !3502)
!3735 = !DILocation(line: 968, column: 51, scope: !3502)
!3736 = !DILocation(line: 968, column: 49, scope: !3502, atomGroup: 49, atomRank: 2)
!3737 = !DILocation(line: 968, column: 21, scope: !3502, atomGroup: 49, atomRank: 1)
!3738 = !DILocation(line: 969, column: 48, scope: !3502)
!3739 = !DILocation(line: 969, column: 43, scope: !3502)
!3740 = !DILocation(line: 969, column: 67, scope: !3502)
!3741 = !DILocation(line: 969, column: 61, scope: !3502)
!3742 = !DILocation(line: 969, column: 59, scope: !3502)
!3743 = !DILocation(line: 969, column: 37, scope: !3502)
!3744 = !DILocation(line: 969, column: 89, scope: !3502)
!3745 = !DILocation(line: 969, column: 80, scope: !3502)
!3746 = !DILocation(line: 969, column: 78, scope: !3502)
!3747 = !DILocation(line: 0, scope: !3589, inlinedAt: !3748)
!3748 = distinct !DILocation(line: 969, column: 22, scope: !3502)
!3749 = !DILocation(line: 591, column: 12, scope: !3589, inlinedAt: !3748, atomGroup: 2, atomRank: 1)
!3750 = !DILocation(line: 969, column: 20, scope: !3502, atomGroup: 50, atomRank: 1)
!3751 = !DILocation(line: 970, column: 48, scope: !3502)
!3752 = !DILocation(line: 970, column: 43, scope: !3502)
!3753 = !DILocation(line: 970, column: 61, scope: !3502)
!3754 = !DILocation(line: 970, column: 59, scope: !3502)
!3755 = !DILocation(line: 970, column: 37, scope: !3502)
!3756 = !DILocation(line: 970, column: 80, scope: !3502)
!3757 = !DILocation(line: 970, column: 78, scope: !3502)
!3758 = !DILocation(line: 0, scope: !3589, inlinedAt: !3759)
!3759 = distinct !DILocation(line: 970, column: 22, scope: !3502)
!3760 = !DILocation(line: 591, column: 12, scope: !3589, inlinedAt: !3759, atomGroup: 2, atomRank: 1)
!3761 = !DILocation(line: 970, column: 20, scope: !3502, atomGroup: 51, atomRank: 1)
!3762 = !DILocation(line: 971, column: 48, scope: !3502)
!3763 = !DILocation(line: 971, column: 43, scope: !3502)
!3764 = !DILocation(line: 971, column: 61, scope: !3502)
!3765 = !DILocation(line: 971, column: 59, scope: !3502)
!3766 = !DILocation(line: 971, column: 37, scope: !3502)
!3767 = !DILocation(line: 971, column: 80, scope: !3502)
!3768 = !DILocation(line: 971, column: 78, scope: !3502)
!3769 = !DILocation(line: 0, scope: !3589, inlinedAt: !3770)
!3770 = distinct !DILocation(line: 971, column: 22, scope: !3502)
!3771 = !DILocation(line: 591, column: 12, scope: !3589, inlinedAt: !3770, atomGroup: 2, atomRank: 1)
!3772 = !DILocation(line: 971, column: 20, scope: !3502, atomGroup: 52, atomRank: 1)
!3773 = !DILocation(line: 972, column: 48, scope: !3502)
!3774 = !DILocation(line: 972, column: 43, scope: !3502)
!3775 = !DILocation(line: 972, column: 61, scope: !3502)
!3776 = !DILocation(line: 972, column: 59, scope: !3502)
!3777 = !DILocation(line: 972, column: 37, scope: !3502)
!3778 = !DILocation(line: 972, column: 80, scope: !3502)
!3779 = !DILocation(line: 972, column: 78, scope: !3502)
!3780 = !DILocation(line: 0, scope: !3589, inlinedAt: !3781)
!3781 = distinct !DILocation(line: 972, column: 22, scope: !3502)
!3782 = !DILocation(line: 591, column: 12, scope: !3589, inlinedAt: !3781, atomGroup: 2, atomRank: 1)
!3783 = !DILocation(line: 972, column: 20, scope: !3502, atomGroup: 53, atomRank: 1)
!3784 = !DILocation(line: 973, column: 19, scope: !3785)
!3785 = distinct !DILexicalBlock(scope: !3502, file: !2, line: 973, column: 13)
!3786 = !DILocation(line: 973, column: 25, scope: !3785)
!3787 = !DILocation(line: 973, column: 25, scope: !3785, atomGroup: 54, atomRank: 2)
!3788 = !DILocation(line: 973, column: 25, scope: !3785, atomGroup: 54, atomRank: 1)
!3789 = !DILocation(line: 974, column: 47, scope: !3790)
!3790 = distinct !DILexicalBlock(scope: !3785, file: !2, line: 973, column: 35)
!3791 = !DILocation(line: 974, column: 71, scope: !3790)
!3792 = !DILocation(line: 974, column: 63, scope: !3790)
!3793 = !DILocation(line: 974, column: 41, scope: !3790)
!3794 = !DILocation(line: 0, scope: !3589, inlinedAt: !3795)
!3795 = distinct !DILocation(line: 974, column: 26, scope: !3790)
!3796 = !DILocation(line: 591, column: 12, scope: !3589, inlinedAt: !3795, atomGroup: 2, atomRank: 1)
!3797 = !DILocation(line: 974, column: 24, scope: !3790, atomGroup: 55, atomRank: 1)
!3798 = !DILocation(line: 975, column: 47, scope: !3790)
!3799 = !DILocation(line: 975, column: 71, scope: !3790)
!3800 = !DILocation(line: 975, column: 63, scope: !3790)
!3801 = !DILocation(line: 975, column: 41, scope: !3790)
!3802 = !DILocation(line: 0, scope: !3589, inlinedAt: !3803)
!3803 = distinct !DILocation(line: 975, column: 26, scope: !3790)
!3804 = !DILocation(line: 591, column: 12, scope: !3589, inlinedAt: !3803, atomGroup: 2, atomRank: 1)
!3805 = !DILocation(line: 975, column: 24, scope: !3790, atomGroup: 56, atomRank: 1)
!3806 = !DILocation(line: 976, column: 47, scope: !3790)
!3807 = !DILocation(line: 976, column: 71, scope: !3790)
!3808 = !DILocation(line: 976, column: 63, scope: !3790)
!3809 = !DILocation(line: 976, column: 41, scope: !3790)
!3810 = !DILocation(line: 0, scope: !3589, inlinedAt: !3811)
!3811 = distinct !DILocation(line: 976, column: 26, scope: !3790)
!3812 = !DILocation(line: 591, column: 12, scope: !3589, inlinedAt: !3811, atomGroup: 2, atomRank: 1)
!3813 = !DILocation(line: 976, column: 24, scope: !3790, atomGroup: 57, atomRank: 1)
!3814 = !DILocation(line: 978, column: 19, scope: !3815)
!3815 = distinct !DILexicalBlock(scope: !3502, file: !2, line: 978, column: 13)
!3816 = !DILocation(line: 977, column: 9, scope: !3790)
!3817 = !DILocation(line: 978, column: 25, scope: !3815)
!3818 = !DILocation(line: 978, column: 25, scope: !3815, atomGroup: 58, atomRank: 2)
!3819 = !DILocation(line: 978, column: 25, scope: !3815, atomGroup: 58, atomRank: 1)
!3820 = !DILocation(line: 979, column: 47, scope: !3821)
!3821 = distinct !DILexicalBlock(scope: !3815, file: !2, line: 978, column: 35)
!3822 = !DILocation(line: 979, column: 71, scope: !3821)
!3823 = !DILocation(line: 979, column: 63, scope: !3821)
!3824 = !DILocation(line: 979, column: 41, scope: !3821)
!3825 = !DILocation(line: 0, scope: !3589, inlinedAt: !3826)
!3826 = distinct !DILocation(line: 979, column: 26, scope: !3821)
!3827 = !DILocation(line: 591, column: 12, scope: !3589, inlinedAt: !3826, atomGroup: 2, atomRank: 1)
!3828 = !DILocation(line: 979, column: 24, scope: !3821, atomGroup: 59, atomRank: 1)
!3829 = !DILocation(line: 981, column: 19, scope: !3830)
!3830 = distinct !DILexicalBlock(scope: !3502, file: !2, line: 981, column: 13)
!3831 = !DILocation(line: 980, column: 9, scope: !3821)
!3832 = !DILocation(line: 981, column: 25, scope: !3830)
!3833 = !DILocation(line: 981, column: 25, scope: !3830, atomGroup: 60, atomRank: 2)
!3834 = !DILocation(line: 981, column: 25, scope: !3830, atomGroup: 60, atomRank: 1)
!3835 = !DILocation(line: 982, column: 16, scope: !3836)
!3836 = distinct !DILexicalBlock(scope: !3830, file: !2, line: 981, column: 35)
!3837 = !DILocation(line: 982, column: 27, scope: !3836)
!3838 = !DILocation(line: 982, column: 27, scope: !3836, atomGroup: 61, atomRank: 1)
!3839 = !DILocation(line: 983, column: 19, scope: !3836)
!3840 = !DILocation(line: 983, column: 23, scope: !3836, atomGroup: 62, atomRank: 1)
!3841 = !DILocation(line: 985, column: 19, scope: !3842)
!3842 = distinct !DILexicalBlock(scope: !3502, file: !2, line: 985, column: 13)
!3843 = !DILocation(line: 984, column: 9, scope: !3836)
!3844 = !DILocation(line: 985, column: 25, scope: !3842)
!3845 = !DILocation(line: 985, column: 25, scope: !3842, atomGroup: 63, atomRank: 2)
!3846 = !DILocation(line: 985, column: 25, scope: !3842, atomGroup: 63, atomRank: 1)
!3847 = !DILocation(line: 986, column: 34, scope: !3848)
!3848 = distinct !DILexicalBlock(scope: !3842, file: !2, line: 985, column: 35)
!3849 = !DILocation(line: 986, column: 34, scope: !3848, atomGroup: 64, atomRank: 2)
!3850 = !DILocation(line: 986, column: 19, scope: !3848)
!3851 = !DILocation(line: 986, column: 23, scope: !3848, atomGroup: 64, atomRank: 1)
!3852 = !DILocation(line: 988, column: 19, scope: !3853)
!3853 = distinct !DILexicalBlock(scope: !3502, file: !2, line: 988, column: 13)
!3854 = !DILocation(line: 987, column: 9, scope: !3848)
!3855 = !DILocation(line: 988, column: 25, scope: !3853)
!3856 = !DILocation(line: 988, column: 25, scope: !3853, atomGroup: 65, atomRank: 2)
!3857 = !DILocation(line: 988, column: 25, scope: !3853, atomGroup: 65, atomRank: 1)
!3858 = !DILocation(line: 989, column: 22, scope: !3859)
!3859 = distinct !DILexicalBlock(scope: !3853, file: !2, line: 988, column: 35)
!3860 = !DILocation(line: 989, column: 22, scope: !3859, atomGroup: 66, atomRank: 2)
!3861 = !DILocation(line: 989, column: 22, scope: !3859, atomGroup: 66, atomRank: 1)
!3862 = !DILocation(line: 991, column: 19, scope: !3863)
!3863 = distinct !DILexicalBlock(scope: !3502, file: !2, line: 991, column: 13)
!3864 = !DILocation(line: 990, column: 9, scope: !3859)
!3865 = !DILocation(line: 991, column: 25, scope: !3863)
!3866 = !DILocation(line: 991, column: 25, scope: !3863, atomGroup: 67, atomRank: 2)
!3867 = !DILocation(line: 991, column: 25, scope: !3863, atomGroup: 67, atomRank: 1)
!3868 = !DILocation(line: 992, column: 22, scope: !3869)
!3869 = distinct !DILexicalBlock(scope: !3863, file: !2, line: 991, column: 35)
!3870 = !DILocation(line: 992, column: 22, scope: !3869, atomGroup: 68, atomRank: 2)
!3871 = !DILocation(line: 992, column: 22, scope: !3869, atomGroup: 68, atomRank: 1)
!3872 = !DILocation(line: 994, column: 19, scope: !3873)
!3873 = distinct !DILexicalBlock(scope: !3502, file: !2, line: 994, column: 13)
!3874 = !DILocation(line: 993, column: 9, scope: !3869)
!3875 = !DILocation(line: 994, column: 25, scope: !3873)
!3876 = !DILocation(line: 994, column: 25, scope: !3873, atomGroup: 69, atomRank: 2)
!3877 = !DILocation(line: 994, column: 25, scope: !3873, atomGroup: 69, atomRank: 1)
!3878 = !DILocation(line: 995, column: 22, scope: !3879)
!3879 = distinct !DILexicalBlock(scope: !3873, file: !2, line: 994, column: 35)
!3880 = !DILocation(line: 995, column: 22, scope: !3879, atomGroup: 70, atomRank: 2)
!3881 = !DILocation(line: 995, column: 22, scope: !3879, atomGroup: 70, atomRank: 1)
!3882 = !DILocation(line: 997, column: 19, scope: !3883)
!3883 = distinct !DILexicalBlock(scope: !3502, file: !2, line: 997, column: 13)
!3884 = !DILocation(line: 996, column: 9, scope: !3879)
!3885 = !DILocation(line: 997, column: 25, scope: !3883)
!3886 = !DILocation(line: 997, column: 25, scope: !3883, atomGroup: 71, atomRank: 2)
!3887 = !DILocation(line: 997, column: 25, scope: !3883, atomGroup: 71, atomRank: 1)
!3888 = !DILocation(line: 998, column: 22, scope: !3889)
!3889 = distinct !DILexicalBlock(scope: !3883, file: !2, line: 997, column: 35)
!3890 = !DILocation(line: 998, column: 22, scope: !3889, atomGroup: 72, atomRank: 2)
!3891 = !DILocation(line: 998, column: 22, scope: !3889, atomGroup: 72, atomRank: 1)
!3892 = !DILocation(line: 1000, column: 19, scope: !3893)
!3893 = distinct !DILexicalBlock(scope: !3502, file: !2, line: 1000, column: 13)
!3894 = !DILocation(line: 999, column: 9, scope: !3889)
!3895 = !DILocation(line: 1000, column: 25, scope: !3893)
!3896 = !DILocation(line: 1000, column: 25, scope: !3893, atomGroup: 73, atomRank: 2)
!3897 = !DILocation(line: 1000, column: 25, scope: !3893, atomGroup: 73, atomRank: 1)
!3898 = !DILocation(line: 1001, column: 22, scope: !3899)
!3899 = distinct !DILexicalBlock(scope: !3893, file: !2, line: 1000, column: 35)
!3900 = !DILocation(line: 1001, column: 22, scope: !3899, atomGroup: 74, atomRank: 2)
!3901 = !DILocation(line: 1001, column: 22, scope: !3899, atomGroup: 74, atomRank: 1)
!3902 = !DILocation(line: 1003, column: 19, scope: !3903)
!3903 = distinct !DILexicalBlock(scope: !3502, file: !2, line: 1003, column: 13)
!3904 = !DILocation(line: 1002, column: 9, scope: !3899)
!3905 = !DILocation(line: 1003, column: 25, scope: !3903)
!3906 = !DILocation(line: 1003, column: 25, scope: !3903, atomGroup: 75, atomRank: 2)
!3907 = !DILocation(line: 1003, column: 25, scope: !3903, atomGroup: 75, atomRank: 1)
!3908 = !DILocation(line: 1004, column: 22, scope: !3909)
!3909 = distinct !DILexicalBlock(scope: !3903, file: !2, line: 1003, column: 35)
!3910 = !DILocation(line: 1004, column: 22, scope: !3909, atomGroup: 76, atomRank: 2)
!3911 = !DILocation(line: 1004, column: 22, scope: !3909, atomGroup: 76, atomRank: 1)
!3912 = !DILocation(line: 1006, column: 19, scope: !3913)
!3913 = distinct !DILexicalBlock(scope: !3502, file: !2, line: 1006, column: 13)
!3914 = !DILocation(line: 1005, column: 9, scope: !3909)
!3915 = !DILocation(line: 1006, column: 25, scope: !3913)
!3916 = !DILocation(line: 1006, column: 25, scope: !3913, atomGroup: 77, atomRank: 2)
!3917 = !DILocation(line: 1006, column: 25, scope: !3913, atomGroup: 77, atomRank: 1)
!3918 = !DILocation(line: 1007, column: 22, scope: !3919)
!3919 = distinct !DILexicalBlock(scope: !3913, file: !2, line: 1006, column: 35)
!3920 = !DILocation(line: 1007, column: 22, scope: !3919, atomGroup: 78, atomRank: 2)
!3921 = !DILocation(line: 1007, column: 22, scope: !3919, atomGroup: 78, atomRank: 1)
!3922 = !DILocation(line: 1008, column: 9, scope: !3919)
!3923 = !DILocation(line: 1010, column: 1, scope: !3476, atomGroup: 79, atomRank: 1)
!3924 = distinct !DISubprogram(name: "Flash_Create", scope: !2, file: !2, line: 1022, type: !3925, scopeLine: 1022, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !3928, keyInstructions: true)
!3925 = !DISubroutineType(types: !3926)
!3926 = !{null, !36, !347, !3927}
!3927 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !48, size: 64)
!3928 = !{!3929, !3930, !3931, !3932, !3934, !3935}
!3929 = !DILocalVariable(name: "flash", arg: 1, scope: !3924, file: !2, line: 1022, type: !36)
!3930 = !DILocalVariable(name: "file", arg: 2, scope: !3924, file: !2, line: 1022, type: !347)
!3931 = !DILocalVariable(name: "tex", arg: 3, scope: !3924, file: !2, line: 1022, type: !3927)
!3932 = !DILocalVariable(name: "__r2l5", scope: !3933, file: !2, line: 1034, type: !36)
!3933 = distinct !DILexicalBlock(scope: !3924, file: !2, line: 1034, column: 6)
!3934 = !DILocalVariable(name: "__r2l6", scope: !3933, file: !2, line: 1034, type: !347)
!3935 = !DILocalVariable(name: "__r2l7", scope: !3933, file: !2, line: 1034, type: !91)
!3936 = !DILocation(line: 0, scope: !3924)
!3937 = !DILocation(line: 1023, column: 5, scope: !3924)
!3938 = !DILocation(line: 1024, column: 5, scope: !3924)
!3939 = !DILocation(line: 1025, column: 18, scope: !3924, atomGroup: 1, atomRank: 2)
!3940 = !DILocation(line: 1025, column: 12, scope: !3924)
!3941 = !DILocation(line: 1025, column: 16, scope: !3924, atomGroup: 1, atomRank: 1)
!3942 = !DILocation(line: 1026, column: 24, scope: !3924, atomGroup: 2, atomRank: 3)
!3943 = !DILocation(line: 1026, column: 19, scope: !3924, atomGroup: 2, atomRank: 2)
!3944 = !DILocation(line: 1026, column: 17, scope: !3924, atomGroup: 2, atomRank: 1)
!3945 = !DILocation(line: 1027, column: 12, scope: !3924)
!3946 = !DILocation(line: 1027, column: 18, scope: !3924, atomGroup: 3, atomRank: 1)
!3947 = !DILocation(line: 1028, column: 12, scope: !3924)
!3948 = !DILocation(line: 1028, column: 19, scope: !3924, atomGroup: 4, atomRank: 1)
!3949 = !DILocation(line: 1029, column: 5, scope: !3924)
!3950 = !DILocation(line: 1029, column: 19, scope: !3924, atomGroup: 5, atomRank: 1)
!3951 = !DILocation(line: 1030, column: 16, scope: !3952)
!3952 = distinct !DILexicalBlock(scope: !3924, file: !2, line: 1030, column: 9)
!3953 = !DILocation(line: 1030, column: 21, scope: !3952, atomGroup: 6, atomRank: 2)
!3954 = !DILocation(line: 1030, column: 21, scope: !3952, atomGroup: 6, atomRank: 1)
!3955 = !DILocation(line: 1031, column: 23, scope: !3956, atomGroup: 7, atomRank: 3)
!3956 = distinct !DILexicalBlock(scope: !3952, file: !2, line: 1030, column: 27)
!3957 = !DILocation(line: 1031, column: 23, scope: !3956, atomGroup: 7, atomRank: 2)
!3958 = !DILocation(line: 1031, column: 21, scope: !3956, atomGroup: 7, atomRank: 1)
!3959 = !DILocation(line: 1032, column: 9, scope: !3956)
!3960 = !DILocation(line: 1034, column: 81, scope: !3933)
!3961 = !DILocation(line: 1034, column: 74, scope: !3933)
!3962 = !DILocation(line: 1033, column: 5, scope: !3956)
!3963 = !DILocation(line: 0, scope: !3933)
!3964 = !DILocation(line: 1034, column: 60, scope: !3933)
!3965 = !DILocation(line: 1034, column: 90, scope: !3933, atomGroup: 9, atomRank: 2)
!3966 = !DILocation(line: 1034, column: 125, scope: !3933, atomGroup: 10, atomRank: 2)
!3967 = !DILocation(line: 1034, column: 145, scope: !3933)
!3968 = !DILocation(line: 1034, column: 132, scope: !3933)
!3969 = !DILocation(line: 1035, column: 12, scope: !3924)
!3970 = !DILocation(line: 1035, column: 18, scope: !3924)
!3971 = !DILocation(line: 1035, column: 24, scope: !3924)
!3972 = !DILocation(line: 1035, column: 24, scope: !3924, atomGroup: 11, atomRank: 3)
!3973 = !DILocation(line: 1035, column: 24, scope: !3924, atomGroup: 11, atomRank: 1)
!3974 = !DILocation(line: 1036, column: 16, scope: !3975)
!3975 = distinct !DILexicalBlock(scope: !3924, file: !2, line: 1036, column: 9)
!3976 = !DILocation(line: 1036, column: 22, scope: !3975, atomGroup: 12, atomRank: 2)
!3977 = !DILocation(line: 1036, column: 22, scope: !3975, atomGroup: 12, atomRank: 1)
!3978 = !DILocation(line: 1037, column: 24, scope: !3979, atomGroup: 13, atomRank: 3)
!3979 = distinct !DILexicalBlock(scope: !3975, file: !2, line: 1036, column: 28)
!3980 = !DILocation(line: 1037, column: 24, scope: !3979, atomGroup: 13, atomRank: 2)
!3981 = !DILocation(line: 1037, column: 22, scope: !3979, atomGroup: 13, atomRank: 1)
!3982 = !DILocation(line: 1038, column: 9, scope: !3979)
!3983 = !DILocation(line: 1040, column: 31, scope: !3924)
!3984 = !DILocation(line: 1039, column: 5, scope: !3979)
!3985 = !DILocation(line: 1040, column: 24, scope: !3924)
!3986 = !DILocation(line: 1040, column: 5, scope: !3924)
!3987 = !DILocation(line: 1041, column: 16, scope: !3988)
!3988 = distinct !DILexicalBlock(scope: !3924, file: !2, line: 1041, column: 9)
!3989 = !DILocation(line: 1041, column: 23, scope: !3988, atomGroup: 14, atomRank: 2)
!3990 = !DILocation(line: 1041, column: 23, scope: !3988, atomGroup: 14, atomRank: 1)
!3991 = !DILocation(line: 1042, column: 25, scope: !3992, atomGroup: 15, atomRank: 3)
!3992 = distinct !DILexicalBlock(scope: !3988, file: !2, line: 1041, column: 29)
!3993 = !DILocation(line: 1042, column: 25, scope: !3992, atomGroup: 15, atomRank: 2)
!3994 = !DILocation(line: 1042, column: 23, scope: !3992, atomGroup: 15, atomRank: 1)
!3995 = !DILocation(line: 1043, column: 9, scope: !3992)
!3996 = !DILocation(line: 1045, column: 32, scope: !3924)
!3997 = !DILocation(line: 1044, column: 5, scope: !3992)
!3998 = !DILocation(line: 1045, column: 25, scope: !3924)
!3999 = !DILocation(line: 1045, column: 47, scope: !3924)
!4000 = !DILocation(line: 1045, column: 53, scope: !3924)
!4001 = !DILocation(line: 1045, column: 40, scope: !3924)
!4002 = !DILocation(line: 1045, column: 69, scope: !3924)
!4003 = !DILocation(line: 1045, column: 76, scope: !3924)
!4004 = !DILocation(line: 1045, column: 60, scope: !3924)
!4005 = !DILocalVariable(name: "pool", arg: 1, scope: !4006, file: !2, line: 1342, type: !708)
!4006 = distinct !DISubprogram(name: "FlashShapePool_Init", scope: !2, file: !2, line: 1342, type: !4007, scopeLine: 1342, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4009, keyInstructions: true)
!4007 = !DISubroutineType(types: !4008)
!4008 = !{null, !708, !59}
!4009 = !{!4005, !4010}
!4010 = !DILocalVariable(name: "count", arg: 2, scope: !4006, file: !2, line: 1342, type: !59)
!4011 = !DILocation(line: 0, scope: !4006, inlinedAt: !4012)
!4012 = distinct !DILocation(line: 1045, column: 5, scope: !3924)
!4013 = !DILocation(line: 1343, column: 11, scope: !4006, inlinedAt: !4012)
!4014 = !DILocation(line: 1343, column: 17, scope: !4006, inlinedAt: !4012, atomGroup: 1, atomRank: 1)
!4015 = !DILocation(line: 1344, column: 15, scope: !4016, inlinedAt: !4012)
!4016 = distinct !DILexicalBlock(scope: !4006, file: !2, line: 1344, column: 9)
!4017 = !DILocation(line: 1344, column: 21, scope: !4016, inlinedAt: !4012, atomGroup: 2, atomRank: 2)
!4018 = !DILocation(line: 1344, column: 21, scope: !4016, inlinedAt: !4012, atomGroup: 2, atomRank: 1)
!4019 = !DILocation(line: 1345, column: 40, scope: !4020, inlinedAt: !4012)
!4020 = distinct !DILexicalBlock(scope: !4016, file: !2, line: 1344, column: 27)
!4021 = !DILocation(line: 1345, column: 23, scope: !4020, inlinedAt: !4012, atomGroup: 3, atomRank: 3)
!4022 = !DILocation(line: 1345, column: 23, scope: !4020, inlinedAt: !4012, atomGroup: 3, atomRank: 2)
!4023 = !DILocation(line: 1345, column: 21, scope: !4020, inlinedAt: !4012, atomGroup: 3, atomRank: 1)
!4024 = !DILocation(line: 1346, column: 38, scope: !4020, inlinedAt: !4012)
!4025 = !DILocation(line: 1346, column: 44, scope: !4020, inlinedAt: !4012)
!4026 = !DILocation(line: 1346, column: 9, scope: !4020, inlinedAt: !4012)
!4027 = !DILocation(line: 1347, column: 5, scope: !4020, inlinedAt: !4012)
!4028 = !DILocation(line: 1046, column: 1, scope: !3924, atomGroup: 16, atomRank: 1)
!4029 = !DISubprogram(name: "Flash_CheckHeader", scope: !113, file: !113, line: 25, type: !4030, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4030 = !DISubroutineType(types: !4031)
!4031 = !{!63, !347}
!4032 = !DISubprogram(name: "Flash_FindTag", scope: !113, file: !113, line: 26, type: !4033, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4033 = !DISubroutineType(types: !4034)
!4034 = !{!347, !347, !43}
!4035 = distinct !DISubprogram(name: "FlashClipList_Init", scope: !2, file: !2, line: 1481, type: !4036, scopeLine: 1481, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4038, keyInstructions: true)
!4036 = !DISubroutineType(types: !4037)
!4037 = !{null, !1351, !36}
!4038 = !{!4039, !4040, !4041, !4042, !4043, !4044, !4045, !4046, !4050, !4051}
!4039 = !DILocalVariable(name: "list", arg: 1, scope: !4035, file: !2, line: 1481, type: !1351)
!4040 = !DILocalVariable(name: "flash", arg: 2, scope: !4035, file: !2, line: 1481, type: !36)
!4041 = !DILocalVariable(name: "hdr", scope: !4035, file: !2, line: 1482, type: !1754)
!4042 = !DILocalVariable(name: "tag", scope: !4035, file: !2, line: 1483, type: !42)
!4043 = !DILocalVariable(name: "rec", scope: !4035, file: !2, line: 1484, type: !42)
!4044 = !DILocalVariable(name: "clip", scope: !4035, file: !2, line: 1485, type: !192)
!4045 = !DILocalVariable(name: "i", scope: !4035, file: !2, line: 1486, type: !63)
!4046 = !DILocalVariable(name: "__r2l8", scope: !4047, file: !2, line: 1509, type: !36)
!4047 = distinct !DILexicalBlock(scope: !4048, file: !2, line: 1509, column: 10)
!4048 = distinct !DILexicalBlock(scope: !4049, file: !2, line: 1499, column: 37)
!4049 = distinct !DILexicalBlock(scope: !4035, file: !2, line: 1499, column: 5)
!4050 = !DILocalVariable(name: "__r2l9", scope: !4047, file: !2, line: 1509, type: !347)
!4051 = !DILocalVariable(name: "__r2l10", scope: !4047, file: !2, line: 1509, type: !91)
!4052 = distinct !DIAssignID()
!4053 = !DILocation(line: 0, scope: !4035)
!4054 = !DILocation(line: 1482, column: 5, scope: !4035)
!4055 = !DILocation(line: 1488, column: 5, scope: !4035)
!4056 = !DILocation(line: 1489, column: 32, scope: !4035)
!4057 = !DILocation(line: 1489, column: 25, scope: !4035)
!4058 = !DILocation(line: 1489, column: 11, scope: !4035, atomGroup: 1, atomRank: 3)
!4059 = !DILocation(line: 1489, column: 11, scope: !4035, atomGroup: 1, atomRank: 2)
!4060 = !DILocation(line: 1490, column: 13, scope: !4061, atomGroup: 2, atomRank: 2)
!4061 = distinct !DILexicalBlock(scope: !4035, file: !2, line: 1490, column: 9)
!4062 = !DILocation(line: 1490, column: 13, scope: !4061, atomGroup: 2, atomRank: 1)
!4063 = !DILocation(line: 1493, column: 5, scope: !4035)
!4064 = !DILocation(line: 1494, column: 15, scope: !4065)
!4065 = distinct !DILexicalBlock(scope: !4035, file: !2, line: 1494, column: 9)
!4066 = !DILocation(line: 1494, column: 21, scope: !4065, atomGroup: 4, atomRank: 2)
!4067 = !DILocation(line: 1494, column: 21, scope: !4065, atomGroup: 4, atomRank: 1)
!4068 = !DILocation(line: 1495, column: 38, scope: !4069)
!4069 = distinct !DILexicalBlock(scope: !4065, file: !2, line: 1494, column: 27)
!4070 = !DILocation(line: 1495, column: 34, scope: !4069)
!4071 = !DILocation(line: 1495, column: 44, scope: !4069)
!4072 = !DILocation(line: 1495, column: 23, scope: !4069, atomGroup: 5, atomRank: 3)
!4073 = !DILocation(line: 1495, column: 23, scope: !4069, atomGroup: 5, atomRank: 2)
!4074 = !DILocation(line: 1495, column: 21, scope: !4069, atomGroup: 5, atomRank: 1)
!4075 = !DILocation(line: 1496, column: 36, scope: !4069)
!4076 = !DILocation(line: 1496, column: 32, scope: !4069)
!4077 = !DILocation(line: 1496, column: 42, scope: !4069)
!4078 = !DILocation(line: 1496, column: 9, scope: !4069)
!4079 = !DILocation(line: 1497, column: 5, scope: !4069)
!4080 = !DILocation(line: 1498, column: 23, scope: !4035)
!4081 = !DILocation(line: 1498, column: 23, scope: !4035, atomGroup: 6, atomRank: 3)
!4082 = !DILocation(line: 1498, column: 19, scope: !4035, atomGroup: 6, atomRank: 2)
!4083 = !DILocation(line: 1498, column: 11, scope: !4035)
!4084 = !DILocation(line: 1498, column: 17, scope: !4035, atomGroup: 6, atomRank: 1)
!4085 = !DILocation(line: 1499, column: 19, scope: !4049, atomGroup: 306, atomRank: 1)
!4086 = !DILocation(line: 1499, column: 5, scope: !4035, atomGroup: 307, atomRank: 1)
!4087 = !DILocation(line: 1500, column: 23, scope: !4048)
!4088 = !DILocation(line: 1500, column: 17, scope: !4048, atomGroup: 10, atomRank: 2)
!4089 = !DILocation(line: 1501, column: 23, scope: !4048, atomGroup: 11, atomRank: 2)
!4090 = !DILocation(line: 1501, column: 15, scope: !4048)
!4091 = !DILocation(line: 1501, column: 21, scope: !4048, atomGroup: 11, atomRank: 1)
!4092 = !DILocation(line: 1502, column: 15, scope: !4048, atomGroup: 12, atomRank: 3)
!4093 = !DILocation(line: 1502, column: 15, scope: !4048, atomGroup: 12, atomRank: 2)
!4094 = !DILocation(line: 1503, column: 23, scope: !4048)
!4095 = !DILocation(line: 1503, column: 16, scope: !4048)
!4096 = !DILocation(line: 1503, column: 31, scope: !4048)
!4097 = !DILocation(line: 1503, column: 27, scope: !4048)
!4098 = !DILocation(line: 1503, column: 9, scope: !4048)
!4099 = !DILocation(line: 1504, column: 15, scope: !4048)
!4100 = !DILocation(line: 1504, column: 21, scope: !4048, atomGroup: 13, atomRank: 1)
!4101 = !DILocation(line: 1505, column: 23, scope: !4048)
!4102 = !DILocation(line: 1505, column: 16, scope: !4048)
!4103 = !DILocation(line: 1505, column: 9, scope: !4048)
!4104 = !DILocation(line: 1506, column: 39, scope: !4048)
!4105 = !DILocation(line: 1506, column: 27, scope: !4048)
!4106 = !DILocation(line: 1506, column: 9, scope: !4048)
!4107 = !DILocation(line: 1507, column: 42, scope: !4048)
!4108 = !DILocation(line: 1507, column: 30, scope: !4048)
!4109 = !DILocation(line: 0, scope: !323, inlinedAt: !4110)
!4110 = distinct !DILocation(line: 1507, column: 9, scope: !4048)
!4111 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !4110, atomGroup: 4, atomRank: 1)
!4112 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !4110, atomGroup: 5, atomRank: 1)
!4113 = !DILocation(line: 36, column: 9, scope: !332, inlinedAt: !4110)
!4114 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !4110, atomGroup: 82, atomRank: 1)
!4115 = !DILocation(line: 37, column: 9, scope: !332, inlinedAt: !4110)
!4116 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !4110, atomGroup: 83, atomRank: 1)
!4117 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !4110, atomGroup: 87, atomRank: 1)
!4118 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !4110, atomGroup: 88, atomRank: 1)
!4119 = !DILocation(line: 36, column: 20, scope: !332, inlinedAt: !4110, atomGroup: 92, atomRank: 1)
!4120 = !DILocation(line: 37, column: 20, scope: !332, inlinedAt: !4110, atomGroup: 93, atomRank: 1)
!4121 = !DILocation(line: 1508, column: 20, scope: !4048)
!4122 = !DILocation(line: 1508, column: 26, scope: !4048, atomGroup: 14, atomRank: 1)
!4123 = !DILocation(line: 0, scope: !4047)
!4124 = !DILocation(line: 1509, column: 87, scope: !4047)
!4125 = !DILocation(line: 1509, column: 80, scope: !4047)
!4126 = !DILocation(line: 1509, column: 102, scope: !4047)
!4127 = !DILocation(line: 1509, column: 64, scope: !4047, atomGroup: 16, atomRank: 2)
!4128 = !DILocation(line: 1509, column: 138, scope: !4047, atomGroup: 17, atomRank: 2)
!4129 = !DILocation(line: 1509, column: 156, scope: !4047)
!4130 = !DILocation(line: 1509, column: 143, scope: !4047)
!4131 = !DILocation(line: 1510, column: 34, scope: !4048)
!4132 = !DILocation(line: 1510, column: 25, scope: !4048)
!4133 = !DILocation(line: 1510, column: 22, scope: !4048)
!4134 = !DILocation(line: 1510, column: 22, scope: !4048, atomGroup: 18, atomRank: 2)
!4135 = !DILocation(line: 1510, column: 22, scope: !4048, atomGroup: 18, atomRank: 1)
!4136 = !DILocation(line: 1499, column: 33, scope: !4049, atomGroup: 19, atomRank: 2)
!4137 = !DILocation(line: 1499, column: 25, scope: !4049)
!4138 = !DILocation(line: 1499, column: 21, scope: !4049)
!4139 = !DILocation(line: 1499, column: 19, scope: !4049, atomGroup: 8, atomRank: 1)
!4140 = !DILocation(line: 1499, column: 5, scope: !4035, atomGroup: 9, atomRank: 1)
!4141 = distinct !{!4141, !4142, !4143}
!4142 = !DILocation(line: 1499, column: 5, scope: !4035)
!4143 = !DILocation(line: 1511, column: 5, scope: !4035)
!4144 = !DILocation(line: 1512, column: 1, scope: !4035)
!4145 = !DILocation(line: 1512, column: 1, scope: !4035, atomGroup: 21, atomRank: 1)
!4146 = !DILocation(line: 0, scope: !4006)
!4147 = !DILocation(line: 1343, column: 11, scope: !4006)
!4148 = !DILocation(line: 1343, column: 17, scope: !4006, atomGroup: 1, atomRank: 1)
!4149 = !DILocation(line: 1344, column: 15, scope: !4016)
!4150 = !DILocation(line: 1344, column: 21, scope: !4016, atomGroup: 2, atomRank: 2)
!4151 = !DILocation(line: 1344, column: 21, scope: !4016, atomGroup: 2, atomRank: 1)
!4152 = !DILocation(line: 1345, column: 40, scope: !4020)
!4153 = !DILocation(line: 1345, column: 23, scope: !4020, atomGroup: 3, atomRank: 3)
!4154 = !DILocation(line: 1345, column: 23, scope: !4020, atomGroup: 3, atomRank: 2)
!4155 = !DILocation(line: 1345, column: 21, scope: !4020, atomGroup: 3, atomRank: 1)
!4156 = !DILocation(line: 1346, column: 38, scope: !4020)
!4157 = !DILocation(line: 1346, column: 44, scope: !4020)
!4158 = !DILocation(line: 1346, column: 9, scope: !4020)
!4159 = !DILocation(line: 1347, column: 5, scope: !4020)
!4160 = !DILocation(line: 1348, column: 1, scope: !4006, atomGroup: 4, atomRank: 1)
!4161 = distinct !DISubprogram(name: "Flash_Destroy", scope: !2, file: !2, line: 1049, type: !34, scopeLine: 1049, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4162, keyInstructions: true)
!4162 = !{!4163}
!4163 = !DILocalVariable(name: "flash", arg: 1, scope: !4161, file: !2, line: 1049, type: !36)
!4164 = !DILocation(line: 0, scope: !4161)
!4165 = !DILocation(line: 1050, column: 16, scope: !4166)
!4166 = distinct !DILexicalBlock(scope: !4161, file: !2, line: 1050, column: 9)
!4167 = !DILocation(line: 1050, column: 23, scope: !4166, atomGroup: 1, atomRank: 2)
!4168 = !DILocation(line: 1050, column: 23, scope: !4166, atomGroup: 1, atomRank: 1)
!4169 = !DILocation(line: 1051, column: 29, scope: !4170)
!4170 = distinct !DILexicalBlock(scope: !4166, file: !2, line: 1050, column: 29)
!4171 = !DILocalVariable(name: "pool", arg: 1, scope: !4172, file: !2, line: 1351, type: !708)
!4172 = distinct !DISubprogram(name: "FlashShapePool_Term", scope: !2, file: !2, line: 1351, type: !4173, scopeLine: 1351, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4175, keyInstructions: true)
!4173 = !DISubroutineType(types: !4174)
!4174 = !{null, !708}
!4175 = !{!4171}
!4176 = !DILocation(line: 0, scope: !4172, inlinedAt: !4177)
!4177 = distinct !DILocation(line: 1051, column: 9, scope: !4170)
!4178 = !DILocation(line: 1352, column: 15, scope: !4179, inlinedAt: !4177)
!4179 = distinct !DILexicalBlock(scope: !4172, file: !2, line: 1352, column: 9)
!4180 = !DILocation(line: 1352, column: 21, scope: !4179, inlinedAt: !4177, atomGroup: 1, atomRank: 2)
!4181 = !DILocation(line: 1352, column: 21, scope: !4179, inlinedAt: !4177, atomGroup: 1, atomRank: 1)
!4182 = !DILocation(line: 1353, column: 19, scope: !4183, inlinedAt: !4177)
!4183 = distinct !DILexicalBlock(scope: !4179, file: !2, line: 1352, column: 27)
!4184 = !DILocation(line: 1353, column: 9, scope: !4183, inlinedAt: !4177)
!4185 = !DILocation(line: 1354, column: 21, scope: !4183, inlinedAt: !4177, atomGroup: 2, atomRank: 1)
!4186 = !DILocation(line: 1052, column: 20, scope: !4187)
!4187 = distinct !DILexicalBlock(scope: !4170, file: !2, line: 1052, column: 13)
!4188 = !DILocation(line: 1052, column: 27, scope: !4187, atomGroup: 2, atomRank: 2)
!4189 = !DILocation(line: 1052, column: 27, scope: !4187, atomGroup: 2, atomRank: 1)
!4190 = !DILocation(line: 1053, column: 23, scope: !4191)
!4191 = distinct !DILexicalBlock(scope: !4187, file: !2, line: 1052, column: 33)
!4192 = !DILocation(line: 1053, column: 13, scope: !4191)
!4193 = !DILocation(line: 1054, column: 27, scope: !4191, atomGroup: 3, atomRank: 1)
!4194 = !DILocation(line: 1055, column: 9, scope: !4191)
!4195 = !DILocation(line: 1057, column: 16, scope: !4196)
!4196 = distinct !DILexicalBlock(scope: !4161, file: !2, line: 1057, column: 9)
!4197 = !DILocation(line: 1057, column: 22, scope: !4196, atomGroup: 4, atomRank: 2)
!4198 = !DILocation(line: 1057, column: 22, scope: !4196, atomGroup: 4, atomRank: 1)
!4199 = !DILocation(line: 1058, column: 28, scope: !4200)
!4200 = distinct !DILexicalBlock(scope: !4196, file: !2, line: 1057, column: 28)
!4201 = !DILocalVariable(name: "list", arg: 1, scope: !4202, file: !2, line: 1515, type: !1351)
!4202 = distinct !DISubprogram(name: "FlashClipList_Term", scope: !2, file: !2, line: 1515, type: !4203, scopeLine: 1515, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4205, keyInstructions: true)
!4203 = !DISubroutineType(types: !4204)
!4204 = !{null, !1351}
!4205 = !{!4201, !4206}
!4206 = !DILocalVariable(name: "i", scope: !4202, file: !2, line: 1516, type: !59)
!4207 = !DILocation(line: 0, scope: !4202, inlinedAt: !4208)
!4208 = distinct !DILocation(line: 1058, column: 9, scope: !4200)
!4209 = !DILocation(line: 1518, column: 27, scope: !4210, inlinedAt: !4208)
!4210 = distinct !DILexicalBlock(scope: !4202, file: !2, line: 1518, column: 5)
!4211 = !DILocation(line: 1518, column: 19, scope: !4210, inlinedAt: !4208, atomGroup: 308, atomRank: 1)
!4212 = !DILocation(line: 1518, column: 5, scope: !4202, inlinedAt: !4208, atomGroup: 309, atomRank: 1)
!4213 = !DILocation(line: 1519, column: 29, scope: !4214, inlinedAt: !4208)
!4214 = distinct !DILexicalBlock(scope: !4210, file: !2, line: 1518, column: 39)
!4215 = !DILocation(line: 1519, column: 23, scope: !4214, inlinedAt: !4208)
!4216 = !DILocation(line: 1519, column: 38, scope: !4214, inlinedAt: !4208)
!4217 = !DILocation(line: 1519, column: 22, scope: !4214, inlinedAt: !4208)
!4218 = !DILocation(line: 0, scope: !1798, inlinedAt: !4219)
!4219 = distinct !DILocation(line: 1519, column: 9, scope: !4214, inlinedAt: !4208)
!4220 = !DILocation(line: 417, column: 13, scope: !1805, inlinedAt: !4219)
!4221 = !DILocation(line: 417, column: 19, scope: !1805, inlinedAt: !4219, atomGroup: 1, atomRank: 2)
!4222 = !DILocation(line: 417, column: 19, scope: !1805, inlinedAt: !4219, atomGroup: 1, atomRank: 1)
!4223 = !DILocation(line: 418, column: 19, scope: !1809, inlinedAt: !4219)
!4224 = !DILocation(line: 418, column: 9, scope: !1809, inlinedAt: !4219)
!4225 = !DILocation(line: 419, column: 19, scope: !1809, inlinedAt: !4219, atomGroup: 2, atomRank: 1)
!4226 = !DILocation(line: 420, column: 5, scope: !1809, inlinedAt: !4219)
!4227 = !DILocation(line: 421, column: 5, scope: !1798, inlinedAt: !4219)
!4228 = !DILocation(line: 1518, column: 35, scope: !4210, inlinedAt: !4208, atomGroup: 4, atomRank: 2)
!4229 = !DILocation(line: 1518, column: 19, scope: !4210, inlinedAt: !4208, atomGroup: 2, atomRank: 1)
!4230 = !DILocation(line: 1518, column: 5, scope: !4202, inlinedAt: !4208, atomGroup: 3, atomRank: 1)
!4231 = distinct !{!4231, !4232, !4233}
!4232 = !DILocation(line: 1518, column: 5, scope: !4202, inlinedAt: !4208)
!4233 = !DILocation(line: 1520, column: 5, scope: !4202, inlinedAt: !4208)
!4234 = !DILocation(line: 1521, column: 15, scope: !4235, inlinedAt: !4208)
!4235 = distinct !DILexicalBlock(scope: !4202, file: !2, line: 1521, column: 9)
!4236 = !DILocation(line: 1521, column: 21, scope: !4235, inlinedAt: !4208, atomGroup: 6, atomRank: 2)
!4237 = !DILocation(line: 1521, column: 21, scope: !4235, inlinedAt: !4208, atomGroup: 6, atomRank: 1)
!4238 = !DILocation(line: 1522, column: 19, scope: !4239, inlinedAt: !4208)
!4239 = distinct !DILexicalBlock(scope: !4235, file: !2, line: 1521, column: 27)
!4240 = !DILocation(line: 1522, column: 9, scope: !4239, inlinedAt: !4208)
!4241 = !DILocation(line: 1523, column: 21, scope: !4239, inlinedAt: !4208, atomGroup: 7, atomRank: 1)
!4242 = !DILocation(line: 1524, column: 5, scope: !4239, inlinedAt: !4208)
!4243 = !DILocation(line: 1059, column: 20, scope: !4244)
!4244 = distinct !DILexicalBlock(scope: !4200, file: !2, line: 1059, column: 13)
!4245 = !DILocation(line: 1059, column: 26, scope: !4244, atomGroup: 5, atomRank: 2)
!4246 = !DILocation(line: 1059, column: 26, scope: !4244, atomGroup: 5, atomRank: 1)
!4247 = !DILocation(line: 1060, column: 23, scope: !4248)
!4248 = distinct !DILexicalBlock(scope: !4244, file: !2, line: 1059, column: 32)
!4249 = !DILocation(line: 1060, column: 13, scope: !4248)
!4250 = !DILocation(line: 1061, column: 26, scope: !4248, atomGroup: 6, atomRank: 1)
!4251 = !DILocation(line: 1062, column: 9, scope: !4248)
!4252 = !DILocation(line: 1064, column: 16, scope: !4253)
!4253 = distinct !DILexicalBlock(scope: !4161, file: !2, line: 1064, column: 9)
!4254 = !DILocation(line: 1064, column: 21, scope: !4253, atomGroup: 7, atomRank: 2)
!4255 = !DILocation(line: 1064, column: 21, scope: !4253, atomGroup: 7, atomRank: 1)
!4256 = !DILocation(line: 1065, column: 22, scope: !4257)
!4257 = distinct !DILexicalBlock(scope: !4253, file: !2, line: 1064, column: 27)
!4258 = !DILocation(line: 0, scope: !1798, inlinedAt: !4259)
!4259 = distinct !DILocation(line: 1065, column: 9, scope: !4257)
!4260 = !DILocation(line: 417, column: 13, scope: !1805, inlinedAt: !4259)
!4261 = !DILocation(line: 417, column: 19, scope: !1805, inlinedAt: !4259, atomGroup: 1, atomRank: 2)
!4262 = !DILocation(line: 417, column: 19, scope: !1805, inlinedAt: !4259, atomGroup: 1, atomRank: 1)
!4263 = !DILocation(line: 418, column: 19, scope: !1809, inlinedAt: !4259)
!4264 = !DILocation(line: 418, column: 9, scope: !1809, inlinedAt: !4259)
!4265 = !DILocation(line: 419, column: 19, scope: !1809, inlinedAt: !4259, atomGroup: 2, atomRank: 1)
!4266 = !DILocation(line: 420, column: 5, scope: !1809, inlinedAt: !4259)
!4267 = !DILocation(line: 421, column: 5, scope: !1798, inlinedAt: !4259)
!4268 = !DILocation(line: 1066, column: 20, scope: !4269)
!4269 = distinct !DILexicalBlock(scope: !4257, file: !2, line: 1066, column: 13)
!4270 = !DILocation(line: 1066, column: 25, scope: !4269, atomGroup: 8, atomRank: 2)
!4271 = !DILocation(line: 1066, column: 25, scope: !4269, atomGroup: 8, atomRank: 1)
!4272 = !DILocation(line: 1067, column: 23, scope: !4273)
!4273 = distinct !DILexicalBlock(scope: !4269, file: !2, line: 1066, column: 31)
!4274 = !DILocation(line: 1067, column: 13, scope: !4273)
!4275 = !DILocation(line: 1068, column: 25, scope: !4273, atomGroup: 9, atomRank: 1)
!4276 = !DILocation(line: 1069, column: 9, scope: !4273)
!4277 = !DILocation(line: 1071, column: 1, scope: !4161, atomGroup: 10, atomRank: 1)
!4278 = !DILocation(line: 0, scope: !4172)
!4279 = !DILocation(line: 1352, column: 15, scope: !4179)
!4280 = !DILocation(line: 1352, column: 21, scope: !4179, atomGroup: 1, atomRank: 2)
!4281 = !DILocation(line: 1352, column: 21, scope: !4179, atomGroup: 1, atomRank: 1)
!4282 = !DILocation(line: 1353, column: 19, scope: !4183)
!4283 = !DILocation(line: 1353, column: 9, scope: !4183)
!4284 = !DILocation(line: 1354, column: 21, scope: !4183, atomGroup: 2, atomRank: 1)
!4285 = !DILocation(line: 1355, column: 5, scope: !4183)
!4286 = !DILocation(line: 1356, column: 1, scope: !4172, atomGroup: 3, atomRank: 1)
!4287 = !DILocation(line: 0, scope: !4202)
!4288 = !DILocation(line: 1518, column: 27, scope: !4210)
!4289 = !DILocation(line: 1518, column: 19, scope: !4210, atomGroup: 308, atomRank: 1)
!4290 = !DILocation(line: 1518, column: 5, scope: !4202, atomGroup: 309, atomRank: 1)
!4291 = !DILocation(line: 1519, column: 29, scope: !4214)
!4292 = !DILocation(line: 1519, column: 23, scope: !4214)
!4293 = !DILocation(line: 1519, column: 38, scope: !4214)
!4294 = !DILocation(line: 1519, column: 22, scope: !4214)
!4295 = !DILocation(line: 0, scope: !1798, inlinedAt: !4296)
!4296 = distinct !DILocation(line: 1519, column: 9, scope: !4214)
!4297 = !DILocation(line: 417, column: 13, scope: !1805, inlinedAt: !4296)
!4298 = !DILocation(line: 417, column: 19, scope: !1805, inlinedAt: !4296, atomGroup: 1, atomRank: 2)
!4299 = !DILocation(line: 417, column: 19, scope: !1805, inlinedAt: !4296, atomGroup: 1, atomRank: 1)
!4300 = !DILocation(line: 418, column: 19, scope: !1809, inlinedAt: !4296)
!4301 = !DILocation(line: 418, column: 9, scope: !1809, inlinedAt: !4296)
!4302 = !DILocation(line: 419, column: 19, scope: !1809, inlinedAt: !4296, atomGroup: 2, atomRank: 1)
!4303 = !DILocation(line: 420, column: 5, scope: !1809, inlinedAt: !4296)
!4304 = !DILocation(line: 421, column: 5, scope: !1798, inlinedAt: !4296)
!4305 = !DILocation(line: 1518, column: 35, scope: !4210, atomGroup: 4, atomRank: 2)
!4306 = !DILocation(line: 1518, column: 19, scope: !4210, atomGroup: 2, atomRank: 1)
!4307 = !DILocation(line: 1518, column: 5, scope: !4202, atomGroup: 3, atomRank: 1)
!4308 = distinct !{!4308, !4309, !4310}
!4309 = !DILocation(line: 1518, column: 5, scope: !4202)
!4310 = !DILocation(line: 1520, column: 5, scope: !4202)
!4311 = !DILocation(line: 1521, column: 15, scope: !4235)
!4312 = !DILocation(line: 1521, column: 21, scope: !4235, atomGroup: 6, atomRank: 2)
!4313 = !DILocation(line: 1521, column: 21, scope: !4235, atomGroup: 6, atomRank: 1)
!4314 = !DILocation(line: 1522, column: 19, scope: !4239)
!4315 = !DILocation(line: 1522, column: 9, scope: !4239)
!4316 = !DILocation(line: 1523, column: 21, scope: !4239, atomGroup: 7, atomRank: 1)
!4317 = !DILocation(line: 1524, column: 5, scope: !4239)
!4318 = !DILocation(line: 1525, column: 1, scope: !4202, atomGroup: 8, atomRank: 1)
!4319 = distinct !DISubprogram(name: "Flash_Advance", scope: !2, file: !2, line: 1080, type: !34, scopeLine: 1080, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4320, keyInstructions: true)
!4320 = !{!4321, !4322, !4324}
!4321 = !DILocalVariable(name: "flash", arg: 1, scope: !4319, file: !2, line: 1080, type: !36)
!4322 = !DILocalVariable(name: "speed", scope: !4319, file: !2, line: 1081, type: !4323)
!4323 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 32)
!4324 = !DILocalVariable(name: "flags", scope: !4319, file: !2, line: 1082, type: !4325)
!4325 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !59, size: 32)
!4326 = !DILocation(line: 0, scope: !4319)
!4327 = !DILocation(line: 1084, column: 12, scope: !4319)
!4328 = !DILocation(line: 1084, column: 17, scope: !4319, atomGroup: 2, atomRank: 1)
!4329 = !DILocation(line: 1085, column: 12, scope: !4319)
!4330 = !DILocation(line: 1085, column: 15, scope: !4319, atomGroup: 3, atomRank: 1)
!4331 = !DILocation(line: 1086, column: 12, scope: !4319)
!4332 = !DILocation(line: 1086, column: 18, scope: !4319)
!4333 = !DILocation(line: 1086, column: 18, scope: !4319, atomGroup: 4, atomRank: 2)
!4334 = !DILocation(line: 1086, column: 18, scope: !4319, atomGroup: 4, atomRank: 1)
!4335 = !DILocation(line: 1088, column: 16, scope: !4336)
!4336 = distinct !DILexicalBlock(scope: !4319, file: !2, line: 1088, column: 9)
!4337 = !DILocation(line: 1088, column: 16, scope: !4336, atomGroup: 6, atomRank: 2)
!4338 = !DILocation(line: 1088, column: 16, scope: !4336, atomGroup: 6, atomRank: 1)
!4339 = !DILocation(line: 1081, column: 42, scope: !4319, atomGroup: 1, atomRank: 3)
!4340 = !DILocation(line: 1081, column: 34, scope: !4319, atomGroup: 1, atomRank: 2)
!4341 = !DILocation(line: 1089, column: 32, scope: !4342)
!4342 = distinct !DILexicalBlock(scope: !4336, file: !2, line: 1088, column: 21)
!4343 = !DILocation(line: 1089, column: 25, scope: !4342)
!4344 = !DILocation(line: 1089, column: 38, scope: !4342)
!4345 = !DILocation(line: 1089, column: 9, scope: !4342)
!4346 = !DILocation(line: 1090, column: 5, scope: !4342)
!4347 = !DILocation(line: 1091, column: 1, scope: !4319, atomGroup: 7, atomRank: 1)
!4348 = distinct !DISubprogram(name: "Flash_Draw", scope: !2, file: !2, line: 1094, type: !34, scopeLine: 1094, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4349, keyInstructions: true)
!4349 = !{!4350}
!4350 = !DILocalVariable(name: "flash", arg: 1, scope: !4348, file: !2, line: 1094, type: !36)
!4351 = !DILocation(line: 0, scope: !4348)
!4352 = !DILocation(line: 1095, column: 5, scope: !4348)
!4353 = !DILocation(line: 1096, column: 18, scope: !4354)
!4354 = distinct !DILexicalBlock(scope: !4348, file: !2, line: 1096, column: 9)
!4355 = !DILocation(line: 1096, column: 24, scope: !4354)
!4356 = !DILocation(line: 1096, column: 24, scope: !4354, atomGroup: 1, atomRank: 2)
!4357 = !DILocation(line: 1096, column: 9, scope: !4354, atomGroup: 1, atomRank: 1)
!4358 = !DILocation(line: 1097, column: 29, scope: !4359)
!4359 = distinct !DILexicalBlock(scope: !4354, file: !2, line: 1096, column: 30)
!4360 = !DILocation(line: 1097, column: 22, scope: !4359)
!4361 = !DILocation(line: 0, scope: !2090, inlinedAt: !4362)
!4362 = distinct !DILocation(line: 1097, column: 9, scope: !4359)
!4363 = !DILocation(line: 498, column: 25, scope: !2099, inlinedAt: !4362)
!4364 = !DILocation(line: 498, column: 19, scope: !2099, inlinedAt: !4362, atomGroup: 304, atomRank: 1)
!4365 = !DILocation(line: 498, column: 5, scope: !2090, inlinedAt: !4362, atomGroup: 305, atomRank: 1)
!4366 = !DILocation(line: 499, column: 29, scope: !2103, inlinedAt: !4362)
!4367 = !DILocation(line: 499, column: 25, scope: !2103, inlinedAt: !4362)
!4368 = !DILocation(line: 499, column: 24, scope: !2103, inlinedAt: !4362)
!4369 = !DILocation(line: 499, column: 49, scope: !2103, inlinedAt: !4362)
!4370 = !DILocation(line: 499, column: 45, scope: !2103, inlinedAt: !4362)
!4371 = !DILocation(line: 499, column: 9, scope: !2103, inlinedAt: !4362)
!4372 = !DILocation(line: 498, column: 34, scope: !2099, inlinedAt: !4362, atomGroup: 4, atomRank: 2)
!4373 = !DILocation(line: 498, column: 21, scope: !2099, inlinedAt: !4362)
!4374 = !DILocation(line: 498, column: 19, scope: !2099, inlinedAt: !4362, atomGroup: 2, atomRank: 1)
!4375 = !DILocation(line: 498, column: 5, scope: !2090, inlinedAt: !4362, atomGroup: 3, atomRank: 1)
!4376 = distinct !{!4376, !4377, !4378}
!4377 = !DILocation(line: 498, column: 5, scope: !2090, inlinedAt: !4362)
!4378 = !DILocation(line: 500, column: 5, scope: !2090, inlinedAt: !4362)
!4379 = !DILocation(line: 1099, column: 1, scope: !4348, atomGroup: 2, atomRank: 1)
!4380 = !DISubprogram(name: "Gfx_AddDefaultEnv", scope: !3473, file: !3473, line: 121, type: !3470, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4381 = distinct !DISubprogram(name: "Flash_Reset", scope: !2, file: !2, line: 1103, type: !4382, scopeLine: 1103, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4384, keyInstructions: true)
!4382 = !DISubroutineType(types: !4383)
!4383 = !{null, !36, !63}
!4384 = !{!4385, !4386}
!4385 = !DILocalVariable(name: "flash", arg: 1, scope: !4381, file: !2, line: 1103, type: !36)
!4386 = !DILocalVariable(name: "keepClips", arg: 2, scope: !4381, file: !2, line: 1103, type: !63)
!4387 = !DILocation(line: 0, scope: !4381)
!4388 = !DILocation(line: 1104, column: 12, scope: !4381)
!4389 = !DILocation(line: 1104, column: 18, scope: !4381, atomGroup: 1, atomRank: 1)
!4390 = !DILocation(line: 1105, column: 27, scope: !4381)
!4391 = !DILocation(line: 1105, column: 20, scope: !4381)
!4392 = !DILocation(line: 0, scope: !1574, inlinedAt: !4393)
!4393 = distinct !DILocation(line: 1105, column: 5, scope: !4381)
!4394 = !DILocation(line: 428, column: 9, scope: !1574, inlinedAt: !4393)
!4395 = !DILocation(line: 428, column: 14, scope: !1574, inlinedAt: !4393, atomGroup: 1, atomRank: 1)
!4396 = !DILocation(line: 429, column: 9, scope: !1574, inlinedAt: !4393)
!4397 = !DILocation(line: 429, column: 15, scope: !1574, inlinedAt: !4393, atomGroup: 2, atomRank: 1)
!4398 = !DILocation(line: 430, column: 9, scope: !1574, inlinedAt: !4393)
!4399 = !DILocation(line: 430, column: 15, scope: !1574, inlinedAt: !4393, atomGroup: 3, atomRank: 1)
!4400 = !DILocation(line: 431, column: 9, scope: !1574, inlinedAt: !4393)
!4401 = !DILocation(line: 431, column: 15, scope: !1574, inlinedAt: !4393, atomGroup: 4, atomRank: 1)
!4402 = !DILocation(line: 432, column: 25, scope: !1591, inlinedAt: !4393)
!4403 = !DILocation(line: 432, column: 19, scope: !1591, inlinedAt: !4393, atomGroup: 133, atomRank: 1)
!4404 = !DILocation(line: 432, column: 5, scope: !1574, inlinedAt: !4393, atomGroup: 134, atomRank: 1)
!4405 = !DILocation(line: 433, column: 30, scope: !1595, inlinedAt: !4393)
!4406 = !DILocation(line: 433, column: 26, scope: !1595, inlinedAt: !4393)
!4407 = !DILocation(line: 433, column: 25, scope: !1595, inlinedAt: !4393)
!4408 = !DILocation(line: 0, scope: !564, inlinedAt: !4409)
!4409 = distinct !DILocation(line: 433, column: 9, scope: !1595, inlinedAt: !4393)
!4410 = !DILocation(line: 555, column: 15, scope: !572, inlinedAt: !4409)
!4411 = !DILocation(line: 555, column: 21, scope: !572, inlinedAt: !4409, atomGroup: 1, atomRank: 2)
!4412 = !DILocation(line: 555, column: 21, scope: !572, inlinedAt: !4409, atomGroup: 1, atomRank: 1)
!4413 = !DILocation(line: 556, column: 25, scope: !576, inlinedAt: !4409)
!4414 = !DILocation(line: 0, scope: !578, inlinedAt: !4415)
!4415 = distinct !DILocation(line: 556, column: 9, scope: !576, inlinedAt: !4409)
!4416 = !DILocation(line: 1403, column: 5, scope: !578, inlinedAt: !4415)
!4417 = !DILocation(line: 557, column: 21, scope: !576, inlinedAt: !4409, atomGroup: 2, atomRank: 1)
!4418 = !DILocation(line: 558, column: 5, scope: !576, inlinedAt: !4409)
!4419 = !DILocation(line: 559, column: 15, scope: !589, inlinedAt: !4409)
!4420 = !DILocation(line: 559, column: 20, scope: !589, inlinedAt: !4409, atomGroup: 3, atomRank: 2)
!4421 = !DILocation(line: 559, column: 20, scope: !589, inlinedAt: !4409, atomGroup: 3, atomRank: 1)
!4422 = !DILocation(line: 560, column: 21, scope: !593, inlinedAt: !4409)
!4423 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !4409)
!4424 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !4409, atomGroup: 4, atomRank: 2)
!4425 = !DILocation(line: 560, column: 27, scope: !593, inlinedAt: !4409, atomGroup: 4, atomRank: 1)
!4426 = !DILocation(line: 561, column: 20, scope: !593, inlinedAt: !4409, atomGroup: 5, atomRank: 1)
!4427 = !DILocation(line: 562, column: 5, scope: !593, inlinedAt: !4409)
!4428 = !DILocation(line: 432, column: 34, scope: !1591, inlinedAt: !4393, atomGroup: 8, atomRank: 2)
!4429 = !DILocation(line: 432, column: 21, scope: !1591, inlinedAt: !4393)
!4430 = !DILocation(line: 432, column: 19, scope: !1591, inlinedAt: !4393, atomGroup: 6, atomRank: 1)
!4431 = !DILocation(line: 432, column: 5, scope: !1574, inlinedAt: !4393, atomGroup: 7, atomRank: 1)
!4432 = distinct !{!4432, !4433, !4434}
!4433 = !DILocation(line: 432, column: 5, scope: !1574, inlinedAt: !4393)
!4434 = !DILocation(line: 434, column: 5, scope: !1574, inlinedAt: !4393)
!4435 = !DILocation(line: 1106, column: 12, scope: !4381)
!4436 = !DILocation(line: 1106, column: 18, scope: !4381)
!4437 = !DILocation(line: 1106, column: 24, scope: !4381)
!4438 = !DILocation(line: 1106, column: 24, scope: !4381, atomGroup: 2, atomRank: 3)
!4439 = !DILocation(line: 1106, column: 24, scope: !4381, atomGroup: 2, atomRank: 1)
!4440 = !DILocation(line: 1107, column: 10, scope: !4441, atomGroup: 3, atomRank: 2)
!4441 = distinct !DILexicalBlock(scope: !4381, file: !2, line: 1107, column: 9)
!4442 = !DILocation(line: 1107, column: 9, scope: !4441, atomGroup: 3, atomRank: 1)
!4443 = !DILocation(line: 1108, column: 36, scope: !4444)
!4444 = distinct !DILexicalBlock(scope: !4441, file: !2, line: 1107, column: 21)
!4445 = !DILocation(line: 1108, column: 29, scope: !4444)
!4446 = !DILocalVariable(name: "list", arg: 1, scope: !4447, file: !2, line: 1541, type: !1351)
!4447 = distinct !DISubprogram(name: "FlashClipList_Reset", scope: !2, file: !2, line: 1541, type: !4203, scopeLine: 1541, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4448, keyInstructions: true)
!4448 = !{!4446, !4449}
!4449 = !DILocalVariable(name: "i", scope: !4447, file: !2, line: 1542, type: !59)
!4450 = !DILocation(line: 0, scope: !4447, inlinedAt: !4451)
!4451 = distinct !DILocation(line: 1108, column: 9, scope: !4444)
!4452 = !DILocation(line: 1544, column: 27, scope: !4453, inlinedAt: !4451)
!4453 = distinct !DILexicalBlock(scope: !4447, file: !2, line: 1544, column: 5)
!4454 = !DILocation(line: 1544, column: 19, scope: !4453, inlinedAt: !4451, atomGroup: 311, atomRank: 1)
!4455 = !DILocation(line: 1544, column: 5, scope: !4447, inlinedAt: !4451, atomGroup: 312, atomRank: 1)
!4456 = !DILocation(line: 1545, column: 32, scope: !4457, inlinedAt: !4451)
!4457 = distinct !DILexicalBlock(scope: !4453, file: !2, line: 1544, column: 39)
!4458 = !DILocation(line: 1545, column: 26, scope: !4457, inlinedAt: !4451)
!4459 = !DILocation(line: 1545, column: 25, scope: !4457, inlinedAt: !4451)
!4460 = !DILocation(line: 1545, column: 9, scope: !4457, inlinedAt: !4451)
!4461 = !DILocation(line: 1544, column: 35, scope: !4453, inlinedAt: !4451, atomGroup: 4, atomRank: 2)
!4462 = !DILocation(line: 1544, column: 19, scope: !4453, inlinedAt: !4451, atomGroup: 2, atomRank: 1)
!4463 = !DILocation(line: 1544, column: 5, scope: !4447, inlinedAt: !4451, atomGroup: 3, atomRank: 1)
!4464 = distinct !{!4464, !4465, !4466}
!4465 = !DILocation(line: 1544, column: 5, scope: !4447, inlinedAt: !4451)
!4466 = !DILocation(line: 1546, column: 5, scope: !4447, inlinedAt: !4451)
!4467 = !DILocation(line: 1109, column: 37, scope: !4444)
!4468 = !DILocation(line: 1109, column: 30, scope: !4444)
!4469 = !DILocalVariable(name: "pool", arg: 1, scope: !4470, file: !2, line: 1359, type: !708)
!4470 = distinct !DISubprogram(name: "FlashShapePool_Clear", scope: !2, file: !2, line: 1359, type: !4173, scopeLine: 1359, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4471, keyInstructions: true)
!4471 = !{!4469}
!4472 = !DILocation(line: 0, scope: !4470, inlinedAt: !4473)
!4473 = distinct !DILocation(line: 1109, column: 9, scope: !4444)
!4474 = !DILocation(line: 1360, column: 15, scope: !4475, inlinedAt: !4473)
!4475 = distinct !DILexicalBlock(scope: !4470, file: !2, line: 1360, column: 9)
!4476 = !DILocation(line: 1360, column: 21, scope: !4475, inlinedAt: !4473, atomGroup: 1, atomRank: 2)
!4477 = !DILocation(line: 1360, column: 21, scope: !4475, inlinedAt: !4473, atomGroup: 1, atomRank: 1)
!4478 = !DILocation(line: 1361, column: 16, scope: !4479, inlinedAt: !4473)
!4479 = distinct !DILexicalBlock(scope: !4475, file: !2, line: 1360, column: 27)
!4480 = !DILocation(line: 1361, column: 38, scope: !4479, inlinedAt: !4473)
!4481 = !DILocation(line: 1361, column: 44, scope: !4479, inlinedAt: !4473)
!4482 = !DILocation(line: 1361, column: 9, scope: !4479, inlinedAt: !4473)
!4483 = !DILocation(line: 1362, column: 5, scope: !4479, inlinedAt: !4473)
!4484 = !DILocation(line: 1111, column: 1, scope: !4381, atomGroup: 4, atomRank: 1)
!4485 = !DILocation(line: 0, scope: !4447)
!4486 = !DILocation(line: 1544, column: 27, scope: !4453)
!4487 = !DILocation(line: 1544, column: 19, scope: !4453, atomGroup: 311, atomRank: 1)
!4488 = !DILocation(line: 1544, column: 5, scope: !4447, atomGroup: 312, atomRank: 1)
!4489 = !DILocation(line: 1545, column: 32, scope: !4457)
!4490 = !DILocation(line: 1545, column: 26, scope: !4457)
!4491 = !DILocation(line: 1545, column: 25, scope: !4457)
!4492 = !DILocation(line: 1545, column: 9, scope: !4457)
!4493 = !DILocation(line: 1544, column: 35, scope: !4453, atomGroup: 4, atomRank: 2)
!4494 = !DILocation(line: 1544, column: 19, scope: !4453, atomGroup: 2, atomRank: 1)
!4495 = !DILocation(line: 1544, column: 5, scope: !4447, atomGroup: 3, atomRank: 1)
!4496 = distinct !{!4496, !4497, !4498}
!4497 = !DILocation(line: 1544, column: 5, scope: !4447)
!4498 = !DILocation(line: 1546, column: 5, scope: !4447)
!4499 = !DILocation(line: 1547, column: 1, scope: !4447, atomGroup: 6, atomRank: 1)
!4500 = !DILocation(line: 0, scope: !4470)
!4501 = !DILocation(line: 1360, column: 15, scope: !4475)
!4502 = !DILocation(line: 1360, column: 21, scope: !4475, atomGroup: 1, atomRank: 2)
!4503 = !DILocation(line: 1360, column: 21, scope: !4475, atomGroup: 1, atomRank: 1)
!4504 = !DILocation(line: 1361, column: 16, scope: !4479)
!4505 = !DILocation(line: 1361, column: 38, scope: !4479)
!4506 = !DILocation(line: 1361, column: 44, scope: !4479)
!4507 = !DILocation(line: 1361, column: 9, scope: !4479)
!4508 = !DILocation(line: 1362, column: 5, scope: !4479)
!4509 = !DILocation(line: 1363, column: 1, scope: !4470, atomGroup: 2, atomRank: 1)
!4510 = distinct !DISubprogram(name: "Flash_Play", scope: !2, file: !2, line: 1114, type: !4382, scopeLine: 1114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4511, keyInstructions: true)
!4511 = !{!4512, !4513}
!4512 = !DILocalVariable(name: "flash", arg: 1, scope: !4510, file: !2, line: 1114, type: !36)
!4513 = !DILocalVariable(name: "speed", arg: 2, scope: !4510, file: !2, line: 1114, type: !63)
!4514 = !DILocation(line: 0, scope: !4510)
!4515 = !DILocation(line: 1115, column: 12, scope: !4510)
!4516 = !DILocation(line: 1115, column: 18, scope: !4510, atomGroup: 1, atomRank: 1)
!4517 = !DILocation(line: 1116, column: 12, scope: !4510)
!4518 = !DILocation(line: 1116, column: 18, scope: !4510)
!4519 = !DILocation(line: 1116, column: 18, scope: !4510, atomGroup: 2, atomRank: 2)
!4520 = !DILocation(line: 1116, column: 18, scope: !4510, atomGroup: 2, atomRank: 1)
!4521 = !DILocation(line: 1117, column: 1, scope: !4510, atomGroup: 3, atomRank: 1)
!4522 = distinct !DISubprogram(name: "Flash_Stop", scope: !2, file: !2, line: 1120, type: !34, scopeLine: 1120, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4523, keyInstructions: true)
!4523 = !{!4524}
!4524 = !DILocalVariable(name: "flash", arg: 1, scope: !4522, file: !2, line: 1120, type: !36)
!4525 = !DILocation(line: 0, scope: !4522)
!4526 = !DILocation(line: 1121, column: 12, scope: !4522)
!4527 = !DILocation(line: 1121, column: 18, scope: !4522)
!4528 = !DILocation(line: 1121, column: 18, scope: !4522, atomGroup: 1, atomRank: 2)
!4529 = !DILocation(line: 1121, column: 18, scope: !4522, atomGroup: 1, atomRank: 1)
!4530 = !DILocation(line: 1122, column: 1, scope: !4522, atomGroup: 2, atomRank: 1)
!4531 = distinct !DISubprogram(name: "Flash_SetOffset", scope: !2, file: !2, line: 1125, type: !4532, scopeLine: 1125, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4534, keyInstructions: true)
!4532 = !DISubroutineType(types: !4533)
!4533 = !{null, !36, !63, !63}
!4534 = !{!4535, !4536, !4537}
!4535 = !DILocalVariable(name: "flash", arg: 1, scope: !4531, file: !2, line: 1125, type: !36)
!4536 = !DILocalVariable(name: "x", arg: 2, scope: !4531, file: !2, line: 1125, type: !63)
!4537 = !DILocalVariable(name: "y", arg: 3, scope: !4531, file: !2, line: 1125, type: !63)
!4538 = !DILocation(line: 0, scope: !4531)
!4539 = !DILocation(line: 1126, column: 12, scope: !4531)
!4540 = !DILocation(line: 1126, column: 19, scope: !4531, atomGroup: 1, atomRank: 1)
!4541 = !DILocation(line: 1127, column: 5, scope: !4531)
!4542 = !DILocation(line: 1127, column: 19, scope: !4531, atomGroup: 2, atomRank: 1)
!4543 = !DILocation(line: 1128, column: 1, scope: !4531, atomGroup: 3, atomRank: 1)
!4544 = distinct !DISubprogram(name: "Flash_SetFlag", scope: !2, file: !2, line: 1131, type: !4545, scopeLine: 1131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4547, keyInstructions: true)
!4545 = !DISubroutineType(types: !4546)
!4546 = !{null, !36, !59, !43}
!4547 = !{!4548, !4549, !4550}
!4548 = !DILocalVariable(name: "flash", arg: 1, scope: !4544, file: !2, line: 1131, type: !36)
!4549 = !DILocalVariable(name: "mask", arg: 2, scope: !4544, file: !2, line: 1131, type: !59)
!4550 = !DILocalVariable(name: "on", arg: 3, scope: !4544, file: !2, line: 1131, type: !43)
!4551 = !DILocation(line: 0, scope: !4544)
!4552 = !DILocation(line: 1132, column: 9, scope: !4553, atomGroup: 1, atomRank: 2)
!4553 = distinct !DILexicalBlock(scope: !4544, file: !2, line: 1132, column: 9)
!4554 = !DILocation(line: 1132, column: 9, scope: !4553, atomGroup: 1, atomRank: 1)
!4555 = !DILocation(line: 1133, column: 16, scope: !4556)
!4556 = distinct !DILexicalBlock(scope: !4553, file: !2, line: 1132, column: 13)
!4557 = !DILocation(line: 1133, column: 22, scope: !4556)
!4558 = !DILocation(line: 1133, column: 22, scope: !4556, atomGroup: 2, atomRank: 2)
!4559 = !DILocation(line: 1133, column: 22, scope: !4556, atomGroup: 2, atomRank: 1)
!4560 = !DILocation(line: 1134, column: 5, scope: !4556)
!4561 = !DILocation(line: 1135, column: 25, scope: !4562)
!4562 = distinct !DILexicalBlock(scope: !4553, file: !2, line: 1134, column: 12)
!4563 = !DILocation(line: 1135, column: 16, scope: !4562)
!4564 = !DILocation(line: 1135, column: 22, scope: !4562)
!4565 = !DILocation(line: 1135, column: 22, scope: !4562, atomGroup: 3, atomRank: 2)
!4566 = !DILocation(line: 1135, column: 22, scope: !4562, atomGroup: 3, atomRank: 1)
!4567 = !DILocation(line: 1137, column: 1, scope: !4544, atomGroup: 4, atomRank: 1)
!4568 = distinct !DISubprogram(name: "Flash_GotoLabel", scope: !2, file: !2, line: 1140, type: !4569, scopeLine: 1140, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4571, keyInstructions: true)
!4569 = !DISubroutineType(types: !4570)
!4570 = !{null, !36, !777, !43}
!4571 = !{!4572, !4573, !4574}
!4572 = !DILocalVariable(name: "flash", arg: 1, scope: !4568, file: !2, line: 1140, type: !36)
!4573 = !DILocalVariable(name: "label", arg: 2, scope: !4568, file: !2, line: 1140, type: !777)
!4574 = !DILocalVariable(name: "restart", arg: 3, scope: !4568, file: !2, line: 1140, type: !43)
!4575 = !DILocation(line: 0, scope: !4568)
!4576 = !DILocation(line: 1141, column: 30, scope: !4568)
!4577 = !DILocation(line: 1141, column: 23, scope: !4568)
!4578 = !DILocation(line: 0, scope: !2338, inlinedAt: !4579)
!4579 = distinct !DILocation(line: 1141, column: 5, scope: !4568)
!4580 = !DILocation(line: 505, column: 36, scope: !2338, inlinedAt: !4579)
!4581 = !DILocation(line: 505, column: 32, scope: !2338, inlinedAt: !4579)
!4582 = !DILocation(line: 505, column: 17, scope: !2338, inlinedAt: !4579, atomGroup: 1, atomRank: 2)
!4583 = !DILocation(line: 507, column: 15, scope: !2351, inlinedAt: !4579, atomGroup: 2, atomRank: 2)
!4584 = !DILocation(line: 507, column: 15, scope: !2351, inlinedAt: !4579, atomGroup: 2, atomRank: 1)
!4585 = !DILocation(line: 508, column: 24, scope: !2354, inlinedAt: !4579)
!4586 = !DILocation(line: 508, column: 24, scope: !2354, inlinedAt: !4579, atomGroup: 3, atomRank: 2)
!4587 = !DILocation(line: 508, column: 13, scope: !2354, inlinedAt: !4579)
!4588 = !DILocation(line: 508, column: 18, scope: !2354, inlinedAt: !4579, atomGroup: 3, atomRank: 1)
!4589 = !DILocation(line: 509, column: 19, scope: !2354, inlinedAt: !4579, atomGroup: 4, atomRank: 1)
!4590 = !DILocation(line: 510, column: 13, scope: !2354, inlinedAt: !4579)
!4591 = !DILocation(line: 510, column: 19, scope: !2354, inlinedAt: !4579)
!4592 = !DILocation(line: 510, column: 19, scope: !2354, inlinedAt: !4579, atomGroup: 5, atomRank: 3)
!4593 = !DILocation(line: 510, column: 19, scope: !2354, inlinedAt: !4579, atomGroup: 5, atomRank: 1)
!4594 = !DILocation(line: 511, column: 14, scope: !2364, inlinedAt: !4579, atomGroup: 6, atomRank: 2)
!4595 = !DILocation(line: 511, column: 13, scope: !2364, inlinedAt: !4579, atomGroup: 6, atomRank: 1)
!4596 = !DILocation(line: 512, column: 23, scope: !2367, inlinedAt: !4579, atomGroup: 7, atomRank: 3)
!4597 = !DILocation(line: 512, column: 23, scope: !2367, inlinedAt: !4579, atomGroup: 7, atomRank: 1)
!4598 = !DILocation(line: 513, column: 9, scope: !2367, inlinedAt: !4579)
!4599 = !DILocation(line: 1142, column: 1, scope: !4568, atomGroup: 1, atomRank: 1)
!4600 = distinct !DISubprogram(name: "Flash_StepFrames", scope: !2, file: !2, line: 1145, type: !4382, scopeLine: 1145, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4601, keyInstructions: true)
!4601 = !{!4602, !4603}
!4602 = !DILocalVariable(name: "flash", arg: 1, scope: !4600, file: !2, line: 1145, type: !36)
!4603 = !DILocalVariable(name: "step", arg: 2, scope: !4600, file: !2, line: 1145, type: !63)
!4604 = !DILocation(line: 0, scope: !4600)
!4605 = !DILocation(line: 1146, column: 31, scope: !4600)
!4606 = !DILocation(line: 1146, column: 24, scope: !4600)
!4607 = !DILocation(line: 0, scope: !2371, inlinedAt: !4608)
!4608 = distinct !DILocation(line: 1146, column: 5, scope: !4600)
!4609 = !DILocation(line: 519, column: 21, scope: !2371, inlinedAt: !4608)
!4610 = !DILocation(line: 519, column: 27, scope: !2371, inlinedAt: !4608, atomGroup: 1, atomRank: 2)
!4611 = !DILocation(line: 521, column: 15, scope: !2380, inlinedAt: !4608, atomGroup: 2, atomRank: 2)
!4612 = !DILocation(line: 521, column: 20, scope: !2380, inlinedAt: !4608, atomGroup: 2, atomRank: 1)
!4613 = !DILocation(line: 521, column: 43, scope: !2380, inlinedAt: !4608)
!4614 = !DILocation(line: 521, column: 39, scope: !2380, inlinedAt: !4608)
!4615 = !DILocation(line: 521, column: 23, scope: !2380, inlinedAt: !4608)
!4616 = !DILocation(line: 521, column: 58, scope: !2380, inlinedAt: !4608, atomGroup: 3, atomRank: 2)
!4617 = !DILocation(line: 521, column: 20, scope: !2380, inlinedAt: !4608, atomGroup: 3, atomRank: 1)
!4618 = !DILocation(line: 522, column: 19, scope: !2388, inlinedAt: !4608, atomGroup: 4, atomRank: 1)
!4619 = !DILocation(line: 523, column: 13, scope: !2388, inlinedAt: !4608)
!4620 = !DILocation(line: 523, column: 19, scope: !2388, inlinedAt: !4608)
!4621 = !DILocation(line: 523, column: 19, scope: !2388, inlinedAt: !4608, atomGroup: 5, atomRank: 3)
!4622 = !DILocation(line: 523, column: 19, scope: !2388, inlinedAt: !4608, atomGroup: 5, atomRank: 1)
!4623 = !DILocation(line: 524, column: 18, scope: !2394, inlinedAt: !4608, atomGroup: 6, atomRank: 2)
!4624 = !DILocation(line: 524, column: 18, scope: !2394, inlinedAt: !4608, atomGroup: 6, atomRank: 1)
!4625 = !DILocation(line: 525, column: 23, scope: !2397, inlinedAt: !4608, atomGroup: 7, atomRank: 3)
!4626 = !DILocation(line: 525, column: 23, scope: !2397, inlinedAt: !4608, atomGroup: 7, atomRank: 1)
!4627 = !DILocation(line: 526, column: 9, scope: !2397, inlinedAt: !4608)
!4628 = !DILocation(line: 1147, column: 1, scope: !4600, atomGroup: 1, atomRank: 1)
!4629 = distinct !DISubprogram(name: "Flash_FindLabel", scope: !2, file: !2, line: 1151, type: !4630, scopeLine: 1151, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4638, keyInstructions: true)
!4630 = !DISubroutineType(types: !4631)
!4631 = !{null, !36, !777, !777, !4632}
!4632 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4633, size: 64)
!4633 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashRef", file: !38, line: 178, baseType: !4634)
!4634 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashRef", file: !38, line: 175, size: 64, elements: !4635)
!4635 = !{!4636, !4637}
!4636 = !DIDerivedType(tag: DW_TAG_member, name: "index", scope: !4634, file: !38, line: 176, baseType: !63, size: 32)
!4637 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !4634, file: !38, line: 177, baseType: !63, size: 32, offset: 32)
!4638 = !{!4639, !4640, !4641, !4642}
!4639 = !DILocalVariable(name: "flash", arg: 1, scope: !4629, file: !2, line: 1151, type: !36)
!4640 = !DILocalVariable(name: "parent", arg: 2, scope: !4629, file: !2, line: 1151, type: !777)
!4641 = !DILocalVariable(name: "name", arg: 3, scope: !4629, file: !2, line: 1151, type: !777)
!4642 = !DILocalVariable(name: "out", arg: 4, scope: !4629, file: !2, line: 1151, type: !4632)
!4643 = !DILocation(line: 0, scope: !4629)
!4644 = !DILocation(line: 1152, column: 5, scope: !4629)
!4645 = !DILocation(line: 1153, column: 34, scope: !4629)
!4646 = !DILocation(line: 1153, column: 27, scope: !4629)
!4647 = !DILocation(line: 1153, column: 5, scope: !4629)
!4648 = !DILocation(line: 1154, column: 1, scope: !4629, atomGroup: 1, atomRank: 1)
!4649 = distinct !DISubprogram(name: "FlashClipList_FindRef", scope: !2, file: !2, line: 1638, type: !4650, scopeLine: 1638, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4652, keyInstructions: true)
!4650 = !DISubroutineType(types: !4651)
!4651 = !{null, !1351, !777, !777, !4632}
!4652 = !{!4653, !4654, !4655, !4656, !4657, !4658, !4659, !4660, !4667, !4668}
!4653 = !DILocalVariable(name: "list", arg: 1, scope: !4649, file: !2, line: 1638, type: !1351)
!4654 = !DILocalVariable(name: "parent", arg: 2, scope: !4649, file: !2, line: 1638, type: !777)
!4655 = !DILocalVariable(name: "name", arg: 3, scope: !4649, file: !2, line: 1638, type: !777)
!4656 = !DILocalVariable(name: "out", arg: 4, scope: !4649, file: !2, line: 1638, type: !4632)
!4657 = !DILocalVariable(name: "found", scope: !4649, file: !2, line: 1639, type: !63)
!4658 = !DILocalVariable(name: "i", scope: !4649, file: !2, line: 1640, type: !59)
!4659 = !DILocalVariable(name: "clip", scope: !4649, file: !2, line: 1641, type: !192)
!4660 = !DILocalVariable(name: "slot", scope: !4661, file: !2, line: 1648, type: !98)
!4661 = distinct !DILexicalBlock(scope: !4662, file: !2, line: 1647, column: 50)
!4662 = distinct !DILexicalBlock(scope: !4663, file: !2, line: 1647, column: 17)
!4663 = distinct !DILexicalBlock(scope: !4664, file: !2, line: 1646, column: 51)
!4664 = distinct !DILexicalBlock(scope: !4665, file: !2, line: 1646, column: 9)
!4665 = distinct !DILexicalBlock(scope: !4666, file: !2, line: 1644, column: 22)
!4666 = distinct !DILexicalBlock(scope: !4649, file: !2, line: 1644, column: 9)
!4667 = !DILocalVariable(name: "j", scope: !4661, file: !2, line: 1649, type: !63)
!4668 = !DILocalVariable(name: "child", scope: !4669, file: !2, line: 1652, type: !192)
!4669 = distinct !DILexicalBlock(scope: !4670, file: !2, line: 1651, column: 55)
!4670 = distinct !DILexicalBlock(scope: !4661, file: !2, line: 1651, column: 17)
!4671 = !DILocation(line: 0, scope: !4649)
!4672 = !DILocation(line: 1643, column: 5, scope: !4649)
!4673 = !DILocation(line: 1644, column: 16, scope: !4666, atomGroup: 2, atomRank: 2)
!4674 = !DILocation(line: 0, scope: !4666)
!4675 = !DILocation(line: 1644, column: 16, scope: !4666, atomGroup: 2, atomRank: 1)
!4676 = !DILocation(line: 1646, column: 9, scope: !4665, atomGroup: 316, atomRank: 1)
!4677 = !DILocation(line: 1645, column: 22, scope: !4665, atomGroup: 3, atomRank: 2)
!4678 = !DILocation(line: 1646, column: 9, scope: !4665)
!4679 = !DILocation(line: 1647, column: 24, scope: !4662)
!4680 = !DILocation(line: 1647, column: 17, scope: !4662)
!4681 = !DILocation(line: 1647, column: 44, scope: !4662, atomGroup: 7, atomRank: 2)
!4682 = !DILocation(line: 1647, column: 44, scope: !4662, atomGroup: 7, atomRank: 1)
!4683 = !DILocation(line: 0, scope: !4661)
!4684 = !DILocation(line: 1651, column: 42, scope: !4670)
!4685 = !DILocation(line: 1651, column: 31, scope: !4670, atomGroup: 317, atomRank: 1)
!4686 = !DILocation(line: 1651, column: 17, scope: !4661, atomGroup: 318, atomRank: 1)
!4687 = !DILocation(line: 1648, column: 60, scope: !4661)
!4688 = !DILocation(line: 1648, column: 60, scope: !4661, atomGroup: 8, atomRank: 2)
!4689 = !DILocation(line: 1651, column: 17, scope: !4661)
!4690 = !DILocation(line: 1652, column: 62, scope: !4669)
!4691 = !DILocation(line: 1652, column: 62, scope: !4669, atomGroup: 12, atomRank: 2)
!4692 = !DILocation(line: 0, scope: !4669)
!4693 = !DILocation(line: 1654, column: 25, scope: !4669, atomGroup: 13, atomRank: 2)
!4694 = !DILocation(line: 1655, column: 31, scope: !4695, atomGroup: 14, atomRank: 2)
!4695 = distinct !DILexicalBlock(scope: !4669, file: !2, line: 1655, column: 25)
!4696 = !DILocation(line: 1655, column: 36, scope: !4695, atomGroup: 14, atomRank: 1)
!4697 = !DILocation(line: 1655, column: 46, scope: !4695)
!4698 = !DILocation(line: 1655, column: 39, scope: !4695)
!4699 = !DILocation(line: 1655, column: 65, scope: !4695, atomGroup: 15, atomRank: 2)
!4700 = !DILocation(line: 1655, column: 36, scope: !4695, atomGroup: 15, atomRank: 1)
!4701 = !DILocation(line: 1657, column: 45, scope: !4702)
!4702 = distinct !DILexicalBlock(scope: !4695, file: !2, line: 1655, column: 71)
!4703 = !DILocation(line: 1657, column: 45, scope: !4702, atomGroup: 17, atomRank: 3)
!4704 = !DILocation(line: 1657, column: 38, scope: !4702, atomGroup: 17, atomRank: 2)
!4705 = !DILocation(line: 1677, column: 9, scope: !4706, atomGroup: 314, atomRank: 1)
!4706 = distinct !DILexicalBlock(scope: !4649, file: !2, line: 1677, column: 9)
!4707 = !DILocation(line: 1651, column: 51, scope: !4670, atomGroup: 19, atomRank: 2)
!4708 = !DILocation(line: 1651, column: 33, scope: !4670)
!4709 = !DILocation(line: 1651, column: 31, scope: !4670, atomGroup: 10, atomRank: 1)
!4710 = !DILocation(line: 1651, column: 17, scope: !4661, atomGroup: 11, atomRank: 1)
!4711 = distinct !{!4711, !4689, !4712}
!4712 = !DILocation(line: 1660, column: 17, scope: !4661)
!4713 = !DILocation(line: 1646, column: 39, scope: !4664, atomGroup: 22, atomRank: 2)
!4714 = !DILocation(line: 1646, column: 47, scope: !4664, atomGroup: 23, atomRank: 2)
!4715 = !DILocation(line: 1646, column: 31, scope: !4664)
!4716 = !DILocation(line: 1646, column: 23, scope: !4664, atomGroup: 5, atomRank: 1)
!4717 = !DILocation(line: 1646, column: 9, scope: !4665, atomGroup: 6, atomRank: 1)
!4718 = distinct !{!4718, !4678, !4719}
!4719 = !DILocation(line: 1663, column: 9, scope: !4665)
!4720 = !DILocation(line: 1666, column: 9, scope: !4721, atomGroup: 320, atomRank: 1)
!4721 = distinct !DILexicalBlock(scope: !4666, file: !2, line: 1664, column: 12)
!4722 = !DILocation(line: 1665, column: 22, scope: !4721, atomGroup: 25, atomRank: 2)
!4723 = !DILocation(line: 1667, column: 24, scope: !4724)
!4724 = distinct !DILexicalBlock(scope: !4725, file: !2, line: 1667, column: 17)
!4725 = distinct !DILexicalBlock(scope: !4726, file: !2, line: 1666, column: 51)
!4726 = distinct !DILexicalBlock(scope: !4721, file: !2, line: 1666, column: 9)
!4727 = !DILocation(line: 1667, column: 17, scope: !4724)
!4728 = !DILocation(line: 1667, column: 42, scope: !4724, atomGroup: 29, atomRank: 2)
!4729 = !DILocation(line: 1667, column: 42, scope: !4724, atomGroup: 29, atomRank: 1)
!4730 = !DILocation(line: 1668, column: 21, scope: !4731, atomGroup: 30, atomRank: 2)
!4731 = distinct !DILexicalBlock(scope: !4732, file: !2, line: 1668, column: 21)
!4732 = distinct !DILexicalBlock(scope: !4724, file: !2, line: 1667, column: 48)
!4733 = !DILocation(line: 1668, column: 21, scope: !4731, atomGroup: 30, atomRank: 1)
!4734 = !DILocation(line: 1669, column: 30, scope: !4735)
!4735 = distinct !DILexicalBlock(scope: !4731, file: !2, line: 1668, column: 28)
!4736 = !DILocation(line: 1669, column: 30, scope: !4735, atomGroup: 31, atomRank: 2)
!4737 = !DILocation(line: 1669, column: 30, scope: !4735, atomGroup: 31, atomRank: 1)
!4738 = !DILocation(line: 1670, column: 17, scope: !4735)
!4739 = !DILocation(line: 1671, column: 32, scope: !4740, atomGroup: 32, atomRank: 1)
!4740 = distinct !DILexicalBlock(scope: !4731, file: !2, line: 1670, column: 24)
!4741 = !DILocation(line: 1666, column: 39, scope: !4726, atomGroup: 34, atomRank: 2)
!4742 = !DILocation(line: 1666, column: 47, scope: !4726, atomGroup: 35, atomRank: 2)
!4743 = !DILocation(line: 1666, column: 31, scope: !4726)
!4744 = !DILocation(line: 1666, column: 23, scope: !4726, atomGroup: 27, atomRank: 1)
!4745 = !DILocation(line: 1666, column: 9, scope: !4721, atomGroup: 28, atomRank: 1)
!4746 = distinct !{!4746, !4747, !4748}
!4747 = !DILocation(line: 1666, column: 9, scope: !4721)
!4748 = !DILocation(line: 1675, column: 9, scope: !4721)
!4749 = !DILocation(line: 1677, column: 10, scope: !4706, atomGroup: 37, atomRank: 2)
!4750 = !DILocation(line: 1677, column: 9, scope: !4706, atomGroup: 37, atomRank: 1)
!4751 = !DILocation(line: 1678, column: 14, scope: !4752)
!4752 = distinct !DILexicalBlock(scope: !4706, file: !2, line: 1677, column: 17)
!4753 = !DILocation(line: 1678, column: 19, scope: !4752, atomGroup: 38, atomRank: 1)
!4754 = !DILocation(line: 1680, column: 5, scope: !4752)
!4755 = !DILocation(line: 1681, column: 1, scope: !4649, atomGroup: 40, atomRank: 1)
!4756 = distinct !DISubprogram(name: "Flash_ClipGotoLabel", scope: !2, file: !2, line: 1175, type: !4757, scopeLine: 1175, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4759, keyInstructions: true)
!4757 = !DISubroutineType(types: !4758)
!4758 = !{null, !36, !4632, !777}
!4759 = !{!4760, !4761, !4762}
!4760 = !DILocalVariable(name: "flash", arg: 1, scope: !4756, file: !2, line: 1175, type: !36)
!4761 = !DILocalVariable(name: "ref", arg: 2, scope: !4756, file: !2, line: 1175, type: !4632)
!4762 = !DILocalVariable(name: "label", arg: 3, scope: !4756, file: !2, line: 1175, type: !777)
!4763 = !DILocation(line: 0, scope: !4756)
!4764 = !DILocation(line: 1176, column: 14, scope: !4765)
!4765 = distinct !DILexicalBlock(scope: !4756, file: !2, line: 1176, column: 9)
!4766 = !DILocation(line: 1176, column: 20, scope: !4765, atomGroup: 1, atomRank: 2)
!4767 = !DILocation(line: 1176, column: 20, scope: !4765, atomGroup: 1, atomRank: 1)
!4768 = !DILocation(line: 1177, column: 40, scope: !4769)
!4769 = distinct !DILexicalBlock(scope: !4765, file: !2, line: 1176, column: 26)
!4770 = !DILocation(line: 1177, column: 33, scope: !4769)
!4771 = !DILocation(line: 1177, column: 9, scope: !4769)
!4772 = !DILocation(line: 1178, column: 5, scope: !4769)
!4773 = !DILocation(line: 1179, column: 1, scope: !4756, atomGroup: 2, atomRank: 1)
!4774 = !DISubprogram(name: "FlashClipList_GotoLabel", scope: !2, file: !2, line: 1157, type: !4775, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4775 = !DISubroutineType(types: !4776)
!4776 = !{null, !1351, !4632, !777}
!4777 = distinct !DISubprogram(name: "Flash_ClipSetCallbackA", scope: !2, file: !2, line: 1182, type: !4778, scopeLine: 1182, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4780, keyInstructions: true)
!4778 = !DISubroutineType(types: !4779)
!4779 = !{null, !36, !4632, !169, !169}
!4780 = !{!4781, !4782, !4783, !4784}
!4781 = !DILocalVariable(name: "flash", arg: 1, scope: !4777, file: !2, line: 1182, type: !36)
!4782 = !DILocalVariable(name: "ref", arg: 2, scope: !4777, file: !2, line: 1182, type: !4632)
!4783 = !DILocalVariable(name: "fn", arg: 3, scope: !4777, file: !2, line: 1182, type: !169)
!4784 = !DILocalVariable(name: "arg", arg: 4, scope: !4777, file: !2, line: 1182, type: !169)
!4785 = !DILocation(line: 0, scope: !4777)
!4786 = !DILocation(line: 1183, column: 14, scope: !4787)
!4787 = distinct !DILexicalBlock(scope: !4777, file: !2, line: 1183, column: 9)
!4788 = !DILocation(line: 1183, column: 20, scope: !4787, atomGroup: 1, atomRank: 2)
!4789 = !DILocation(line: 1183, column: 20, scope: !4787, atomGroup: 1, atomRank: 1)
!4790 = !DILocation(line: 1184, column: 41, scope: !4791)
!4791 = distinct !DILexicalBlock(scope: !4787, file: !2, line: 1183, column: 26)
!4792 = !DILocation(line: 1184, column: 34, scope: !4791)
!4793 = !DILocation(line: 1184, column: 9, scope: !4791)
!4794 = !DILocation(line: 1185, column: 5, scope: !4791)
!4795 = !DILocation(line: 1186, column: 1, scope: !4777, atomGroup: 2, atomRank: 1)
!4796 = !DISubprogram(name: "FlashClipList_SetPreDraw", scope: !2, file: !2, line: 1158, type: !4797, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4797 = !DISubroutineType(types: !4798)
!4798 = !{null, !1351, !4632, !169, !169}
!4799 = distinct !DISubprogram(name: "Flash_ClipSetCallbackB", scope: !2, file: !2, line: 1189, type: !4778, scopeLine: 1189, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4800, keyInstructions: true)
!4800 = !{!4801, !4802, !4803, !4804}
!4801 = !DILocalVariable(name: "flash", arg: 1, scope: !4799, file: !2, line: 1189, type: !36)
!4802 = !DILocalVariable(name: "ref", arg: 2, scope: !4799, file: !2, line: 1189, type: !4632)
!4803 = !DILocalVariable(name: "fn", arg: 3, scope: !4799, file: !2, line: 1189, type: !169)
!4804 = !DILocalVariable(name: "arg", arg: 4, scope: !4799, file: !2, line: 1189, type: !169)
!4805 = !DILocation(line: 0, scope: !4799)
!4806 = !DILocation(line: 1190, column: 14, scope: !4807)
!4807 = distinct !DILexicalBlock(scope: !4799, file: !2, line: 1190, column: 9)
!4808 = !DILocation(line: 1190, column: 20, scope: !4807, atomGroup: 1, atomRank: 2)
!4809 = !DILocation(line: 1190, column: 20, scope: !4807, atomGroup: 1, atomRank: 1)
!4810 = !DILocation(line: 1191, column: 42, scope: !4811)
!4811 = distinct !DILexicalBlock(scope: !4807, file: !2, line: 1190, column: 26)
!4812 = !DILocation(line: 1191, column: 35, scope: !4811)
!4813 = !DILocation(line: 1191, column: 9, scope: !4811)
!4814 = !DILocation(line: 1192, column: 5, scope: !4811)
!4815 = !DILocation(line: 1193, column: 1, scope: !4799, atomGroup: 2, atomRank: 1)
!4816 = !DISubprogram(name: "FlashClipList_SetPostDraw", scope: !2, file: !2, line: 1159, type: !4797, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4817 = distinct !DISubprogram(name: "Flash_ClipSetCallbackC", scope: !2, file: !2, line: 1196, type: !4778, scopeLine: 1196, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4818, keyInstructions: true)
!4818 = !{!4819, !4820, !4821, !4822}
!4819 = !DILocalVariable(name: "flash", arg: 1, scope: !4817, file: !2, line: 1196, type: !36)
!4820 = !DILocalVariable(name: "ref", arg: 2, scope: !4817, file: !2, line: 1196, type: !4632)
!4821 = !DILocalVariable(name: "fn", arg: 3, scope: !4817, file: !2, line: 1196, type: !169)
!4822 = !DILocalVariable(name: "arg", arg: 4, scope: !4817, file: !2, line: 1196, type: !169)
!4823 = !DILocation(line: 0, scope: !4817)
!4824 = !DILocation(line: 1197, column: 14, scope: !4825)
!4825 = distinct !DILexicalBlock(scope: !4817, file: !2, line: 1197, column: 9)
!4826 = !DILocation(line: 1197, column: 20, scope: !4825, atomGroup: 1, atomRank: 2)
!4827 = !DILocation(line: 1197, column: 20, scope: !4825, atomGroup: 1, atomRank: 1)
!4828 = !DILocation(line: 1198, column: 42, scope: !4829)
!4829 = distinct !DILexicalBlock(scope: !4825, file: !2, line: 1197, column: 26)
!4830 = !DILocation(line: 1198, column: 35, scope: !4829)
!4831 = !DILocation(line: 1198, column: 9, scope: !4829)
!4832 = !DILocation(line: 1199, column: 5, scope: !4829)
!4833 = !DILocation(line: 1200, column: 1, scope: !4817, atomGroup: 2, atomRank: 1)
!4834 = !DISubprogram(name: "FlashClipList_SetDrawOver", scope: !2, file: !2, line: 1160, type: !4797, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!4835 = distinct !DISubprogram(name: "Flash_ClipSetFlags", scope: !2, file: !2, line: 1205, type: !4836, scopeLine: 1205, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4838, keyInstructions: true)
!4836 = !DISubroutineType(types: !4837)
!4837 = !{!63, !36, !4632, !63, !43}
!4838 = !{!4839, !4840, !4841, !4842}
!4839 = !DILocalVariable(name: "flash", arg: 1, scope: !4835, file: !2, line: 1205, type: !36)
!4840 = !DILocalVariable(name: "ref", arg: 2, scope: !4835, file: !2, line: 1205, type: !4632)
!4841 = !DILocalVariable(name: "props", arg: 3, scope: !4835, file: !2, line: 1205, type: !63)
!4842 = !DILocalVariable(name: "on", arg: 4, scope: !4835, file: !2, line: 1205, type: !43)
!4843 = !DILocation(line: 0, scope: !4835)
!4844 = !DILocation(line: 1206, column: 14, scope: !4845)
!4845 = distinct !DILexicalBlock(scope: !4835, file: !2, line: 1206, column: 9)
!4846 = !DILocation(line: 1206, column: 20, scope: !4845, atomGroup: 1, atomRank: 2)
!4847 = !DILocation(line: 1206, column: 20, scope: !4845, atomGroup: 1, atomRank: 1)
!4848 = !DILocation(line: 1207, column: 19, scope: !4849)
!4849 = distinct !DILexicalBlock(scope: !4850, file: !2, line: 1207, column: 13)
!4850 = distinct !DILexicalBlock(scope: !4845, file: !2, line: 1206, column: 26)
!4851 = !DILocation(line: 1207, column: 19, scope: !4849, atomGroup: 2, atomRank: 2)
!4852 = !DILocation(line: 1207, column: 19, scope: !4849, atomGroup: 2, atomRank: 1)
!4853 = !DILocation(line: 1208, column: 17, scope: !4854, atomGroup: 3, atomRank: 2)
!4854 = distinct !DILexicalBlock(scope: !4855, file: !2, line: 1208, column: 17)
!4855 = distinct !DILexicalBlock(scope: !4849, file: !2, line: 1207, column: 24)
!4856 = !DILocation(line: 0, scope: !4854)
!4857 = !DILocation(line: 1208, column: 17, scope: !4854, atomGroup: 3, atomRank: 1)
!4858 = !DILocalVariable(name: "list", arg: 1, scope: !4859, file: !2, line: 1684, type: !1351)
!4859 = distinct !DISubprogram(name: "FlashClipList_Play", scope: !2, file: !2, line: 1684, type: !4860, scopeLine: 1684, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4862, keyInstructions: true)
!4860 = !DISubroutineType(types: !4861)
!4861 = !{null, !1351, !4632}
!4862 = !{!4858, !4863, !4864, !4865, !4866}
!4863 = !DILocalVariable(name: "ref", arg: 2, scope: !4859, file: !2, line: 1684, type: !4632)
!4864 = !DILocalVariable(name: "clip", scope: !4859, file: !2, line: 1685, type: !192)
!4865 = !DILocalVariable(name: "n", scope: !4859, file: !2, line: 1686, type: !63)
!4866 = !DILocalVariable(name: "i", scope: !4859, file: !2, line: 1687, type: !59)
!4867 = !DILocation(line: 0, scope: !4859, inlinedAt: !4868)
!4868 = distinct !DILocation(line: 1209, column: 17, scope: !4869)
!4869 = distinct !DILexicalBlock(scope: !4854, file: !2, line: 1208, column: 21)
!4870 = !DILocation(line: 1689, column: 20, scope: !4859, inlinedAt: !4868, atomGroup: 2, atomRank: 3)
!4871 = !DILocation(line: 1689, column: 20, scope: !4859, inlinedAt: !4868, atomGroup: 2, atomRank: 1)
!4872 = !DILocation(line: 1690, column: 14, scope: !4859, inlinedAt: !4868, atomGroup: 3, atomRank: 2)
!4873 = !DILocation(line: 1691, column: 11, scope: !4874, inlinedAt: !4868, atomGroup: 4, atomRank: 2)
!4874 = distinct !DILexicalBlock(scope: !4859, file: !2, line: 1691, column: 9)
!4875 = !DILocation(line: 1691, column: 11, scope: !4874, inlinedAt: !4868, atomGroup: 4, atomRank: 1)
!4876 = !DILocation(line: 1692, column: 31, scope: !4877, inlinedAt: !4868)
!4877 = distinct !DILexicalBlock(scope: !4878, file: !2, line: 1692, column: 9)
!4878 = distinct !DILexicalBlock(scope: !4874, file: !2, line: 1691, column: 17)
!4879 = !DILocation(line: 1692, column: 44, scope: !4877, inlinedAt: !4868)
!4880 = !DILocation(line: 1692, column: 37, scope: !4877, inlinedAt: !4868)
!4881 = !DILocation(line: 1692, column: 23, scope: !4877, inlinedAt: !4868, atomGroup: 322, atomRank: 1)
!4882 = !DILocation(line: 1692, column: 9, scope: !4878, inlinedAt: !4868, atomGroup: 323, atomRank: 1)
!4883 = !DILocation(line: 1693, column: 24, scope: !4884, inlinedAt: !4868)
!4884 = distinct !DILexicalBlock(scope: !4885, file: !2, line: 1693, column: 17)
!4885 = distinct !DILexicalBlock(scope: !4877, file: !2, line: 1692, column: 56)
!4886 = !DILocation(line: 1693, column: 17, scope: !4884, inlinedAt: !4868)
!4887 = !DILocation(line: 1693, column: 50, scope: !4884, inlinedAt: !4868, atomGroup: 8, atomRank: 2)
!4888 = !DILocation(line: 1693, column: 50, scope: !4884, inlinedAt: !4868, atomGroup: 8, atomRank: 1)
!4889 = !DILocation(line: 1694, column: 28, scope: !4890, inlinedAt: !4868)
!4890 = distinct !DILexicalBlock(scope: !4884, file: !2, line: 1693, column: 56)
!4891 = !DILocation(line: 1694, column: 34, scope: !4890, inlinedAt: !4868)
!4892 = !DILocation(line: 1694, column: 34, scope: !4890, inlinedAt: !4868, atomGroup: 9, atomRank: 3)
!4893 = !DILocation(line: 1694, column: 34, scope: !4890, inlinedAt: !4868, atomGroup: 9, atomRank: 1)
!4894 = !DILocation(line: 1695, column: 18, scope: !4890, inlinedAt: !4868, atomGroup: 10, atomRank: 2)
!4895 = !DILocation(line: 1696, column: 23, scope: !4896, inlinedAt: !4868, atomGroup: 11, atomRank: 2)
!4896 = distinct !DILexicalBlock(scope: !4890, file: !2, line: 1696, column: 21)
!4897 = !DILocation(line: 1696, column: 23, scope: !4896, inlinedAt: !4868, atomGroup: 11, atomRank: 1)
!4898 = !DILocation(line: 1692, column: 52, scope: !4877, inlinedAt: !4868, atomGroup: 13, atomRank: 2)
!4899 = !DILocation(line: 1692, column: 23, scope: !4877, inlinedAt: !4868, atomGroup: 6, atomRank: 1)
!4900 = !DILocation(line: 1692, column: 9, scope: !4878, inlinedAt: !4868, atomGroup: 7, atomRank: 1)
!4901 = distinct !{!4901, !4902, !4903}
!4902 = !DILocation(line: 1692, column: 9, scope: !4878, inlinedAt: !4868)
!4903 = !DILocation(line: 1700, column: 9, scope: !4878, inlinedAt: !4868)
!4904 = !DILocalVariable(name: "list", arg: 1, scope: !4905, file: !2, line: 1705, type: !1351)
!4905 = distinct !DISubprogram(name: "FlashClipList_Stop", scope: !2, file: !2, line: 1705, type: !4860, scopeLine: 1705, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !4906, keyInstructions: true)
!4906 = !{!4904, !4907, !4908, !4909, !4910}
!4907 = !DILocalVariable(name: "ref", arg: 2, scope: !4905, file: !2, line: 1705, type: !4632)
!4908 = !DILocalVariable(name: "clip", scope: !4905, file: !2, line: 1706, type: !192)
!4909 = !DILocalVariable(name: "n", scope: !4905, file: !2, line: 1707, type: !63)
!4910 = !DILocalVariable(name: "i", scope: !4905, file: !2, line: 1708, type: !59)
!4911 = !DILocation(line: 0, scope: !4905, inlinedAt: !4912)
!4912 = distinct !DILocation(line: 1211, column: 17, scope: !4913)
!4913 = distinct !DILexicalBlock(scope: !4854, file: !2, line: 1210, column: 20)
!4914 = !DILocation(line: 1710, column: 20, scope: !4905, inlinedAt: !4912, atomGroup: 2, atomRank: 3)
!4915 = !DILocation(line: 1710, column: 20, scope: !4905, inlinedAt: !4912, atomGroup: 2, atomRank: 1)
!4916 = !DILocation(line: 1711, column: 14, scope: !4905, inlinedAt: !4912, atomGroup: 3, atomRank: 2)
!4917 = !DILocation(line: 1712, column: 11, scope: !4918, inlinedAt: !4912, atomGroup: 4, atomRank: 2)
!4918 = distinct !DILexicalBlock(scope: !4905, file: !2, line: 1712, column: 9)
!4919 = !DILocation(line: 1712, column: 11, scope: !4918, inlinedAt: !4912, atomGroup: 4, atomRank: 1)
!4920 = !DILocation(line: 1713, column: 31, scope: !4921, inlinedAt: !4912)
!4921 = distinct !DILexicalBlock(scope: !4922, file: !2, line: 1713, column: 9)
!4922 = distinct !DILexicalBlock(scope: !4918, file: !2, line: 1712, column: 17)
!4923 = !DILocation(line: 1713, column: 44, scope: !4921, inlinedAt: !4912)
!4924 = !DILocation(line: 1713, column: 37, scope: !4921, inlinedAt: !4912)
!4925 = !DILocation(line: 1713, column: 23, scope: !4921, inlinedAt: !4912, atomGroup: 324, atomRank: 1)
!4926 = !DILocation(line: 1713, column: 9, scope: !4922, inlinedAt: !4912, atomGroup: 325, atomRank: 1)
!4927 = !DILocation(line: 1714, column: 24, scope: !4928, inlinedAt: !4912)
!4928 = distinct !DILexicalBlock(scope: !4929, file: !2, line: 1714, column: 17)
!4929 = distinct !DILexicalBlock(scope: !4921, file: !2, line: 1713, column: 56)
!4930 = !DILocation(line: 1714, column: 17, scope: !4928, inlinedAt: !4912)
!4931 = !DILocation(line: 1714, column: 50, scope: !4928, inlinedAt: !4912, atomGroup: 8, atomRank: 2)
!4932 = !DILocation(line: 1714, column: 50, scope: !4928, inlinedAt: !4912, atomGroup: 8, atomRank: 1)
!4933 = !DILocation(line: 1715, column: 28, scope: !4934, inlinedAt: !4912)
!4934 = distinct !DILexicalBlock(scope: !4928, file: !2, line: 1714, column: 56)
!4935 = !DILocation(line: 1715, column: 34, scope: !4934, inlinedAt: !4912)
!4936 = !DILocation(line: 1715, column: 34, scope: !4934, inlinedAt: !4912, atomGroup: 9, atomRank: 3)
!4937 = !DILocation(line: 1715, column: 34, scope: !4934, inlinedAt: !4912, atomGroup: 9, atomRank: 1)
!4938 = !DILocation(line: 1716, column: 18, scope: !4934, inlinedAt: !4912, atomGroup: 10, atomRank: 2)
!4939 = !DILocation(line: 1717, column: 23, scope: !4940, inlinedAt: !4912, atomGroup: 11, atomRank: 2)
!4940 = distinct !DILexicalBlock(scope: !4934, file: !2, line: 1717, column: 21)
!4941 = !DILocation(line: 1717, column: 23, scope: !4940, inlinedAt: !4912, atomGroup: 11, atomRank: 1)
!4942 = !DILocation(line: 1713, column: 52, scope: !4921, inlinedAt: !4912, atomGroup: 13, atomRank: 2)
!4943 = !DILocation(line: 1713, column: 23, scope: !4921, inlinedAt: !4912, atomGroup: 6, atomRank: 1)
!4944 = !DILocation(line: 1713, column: 9, scope: !4922, inlinedAt: !4912, atomGroup: 7, atomRank: 1)
!4945 = distinct !{!4945, !4946, !4947}
!4946 = !DILocation(line: 1713, column: 9, scope: !4922, inlinedAt: !4912)
!4947 = !DILocation(line: 1721, column: 9, scope: !4922, inlinedAt: !4912)
!4948 = !DILocation(line: 1214, column: 19, scope: !4949)
!4949 = distinct !DILexicalBlock(scope: !4850, file: !2, line: 1214, column: 13)
!4950 = !DILocation(line: 1214, column: 19, scope: !4949, atomGroup: 4, atomRank: 2)
!4951 = !DILocation(line: 1214, column: 19, scope: !4949, atomGroup: 4, atomRank: 1)
!4952 = !DILocation(line: 1215, column: 43, scope: !4953)
!4953 = distinct !DILexicalBlock(scope: !4949, file: !2, line: 1214, column: 24)
!4954 = !DILocation(line: 1215, column: 36, scope: !4953)
!4955 = !DILocation(line: 1215, column: 13, scope: !4953)
!4956 = !DILocation(line: 1216, column: 9, scope: !4953)
!4957 = !DILocation(line: 1217, column: 19, scope: !4958)
!4958 = distinct !DILexicalBlock(scope: !4850, file: !2, line: 1217, column: 13)
!4959 = !DILocation(line: 1217, column: 19, scope: !4958, atomGroup: 5, atomRank: 2)
!4960 = !DILocation(line: 1217, column: 19, scope: !4958, atomGroup: 5, atomRank: 1)
!4961 = !DILocation(line: 1218, column: 43, scope: !4962)
!4962 = distinct !DILexicalBlock(scope: !4958, file: !2, line: 1217, column: 28)
!4963 = !DILocation(line: 1218, column: 36, scope: !4962)
!4964 = !DILocation(line: 1218, column: 13, scope: !4962)
!4965 = !DILocation(line: 1219, column: 9, scope: !4962)
!4966 = !DILocation(line: 1220, column: 19, scope: !4967)
!4967 = distinct !DILexicalBlock(scope: !4850, file: !2, line: 1220, column: 13)
!4968 = !DILocation(line: 1220, column: 19, scope: !4967, atomGroup: 6, atomRank: 2)
!4969 = !DILocation(line: 1220, column: 19, scope: !4967, atomGroup: 6, atomRank: 1)
!4970 = !DILocation(line: 1221, column: 46, scope: !4971)
!4971 = distinct !DILexicalBlock(scope: !4967, file: !2, line: 1220, column: 24)
!4972 = !DILocation(line: 1221, column: 39, scope: !4971)
!4973 = !DILocation(line: 1221, column: 13, scope: !4971)
!4974 = !DILocation(line: 1222, column: 9, scope: !4971)
!4975 = !DILocation(line: 1223, column: 19, scope: !4976)
!4976 = distinct !DILexicalBlock(scope: !4850, file: !2, line: 1223, column: 13)
!4977 = !DILocation(line: 1223, column: 19, scope: !4976, atomGroup: 7, atomRank: 2)
!4978 = !DILocation(line: 1223, column: 19, scope: !4976, atomGroup: 7, atomRank: 1)
!4979 = !DILocation(line: 1224, column: 46, scope: !4980)
!4980 = distinct !DILexicalBlock(scope: !4976, file: !2, line: 1223, column: 24)
!4981 = !DILocation(line: 1224, column: 39, scope: !4980)
!4982 = !DILocation(line: 1224, column: 13, scope: !4980)
!4983 = !DILocation(line: 1225, column: 9, scope: !4980)
!4984 = !DILocation(line: 1226, column: 19, scope: !4985)
!4985 = distinct !DILexicalBlock(scope: !4850, file: !2, line: 1226, column: 13)
!4986 = !DILocation(line: 1226, column: 19, scope: !4985, atomGroup: 8, atomRank: 2)
!4987 = !DILocation(line: 1226, column: 19, scope: !4985, atomGroup: 8, atomRank: 1)
!4988 = !DILocation(line: 1227, column: 46, scope: !4989)
!4989 = distinct !DILexicalBlock(scope: !4985, file: !2, line: 1226, column: 27)
!4990 = !DILocation(line: 1227, column: 39, scope: !4989)
!4991 = !DILocation(line: 1227, column: 13, scope: !4989)
!4992 = !DILocation(line: 1228, column: 9, scope: !4989)
!4993 = !DILocation(line: 1229, column: 19, scope: !4994)
!4994 = distinct !DILexicalBlock(scope: !4850, file: !2, line: 1229, column: 13)
!4995 = !DILocation(line: 1229, column: 19, scope: !4994, atomGroup: 9, atomRank: 2)
!4996 = !DILocation(line: 1229, column: 19, scope: !4994, atomGroup: 9, atomRank: 1)
!4997 = !DILocation(line: 1230, column: 46, scope: !4998)
!4998 = distinct !DILexicalBlock(scope: !4994, file: !2, line: 1229, column: 27)
!4999 = !DILocation(line: 1230, column: 39, scope: !4998)
!5000 = !DILocation(line: 1230, column: 13, scope: !4998)
!5001 = !DILocation(line: 1231, column: 9, scope: !4998)
!5002 = !DILocation(line: 1232, column: 19, scope: !5003)
!5003 = distinct !DILexicalBlock(scope: !4850, file: !2, line: 1232, column: 13)
!5004 = !DILocation(line: 1232, column: 19, scope: !5003, atomGroup: 10, atomRank: 2)
!5005 = !DILocation(line: 1232, column: 19, scope: !5003, atomGroup: 10, atomRank: 1)
!5006 = !DILocation(line: 1233, column: 46, scope: !5007)
!5007 = distinct !DILexicalBlock(scope: !5003, file: !2, line: 1232, column: 27)
!5008 = !DILocation(line: 1233, column: 39, scope: !5007)
!5009 = !DILocation(line: 1233, column: 13, scope: !5007)
!5010 = !DILocation(line: 1234, column: 9, scope: !5007)
!5011 = !DILocation(line: 1235, column: 19, scope: !5012)
!5012 = distinct !DILexicalBlock(scope: !4850, file: !2, line: 1235, column: 13)
!5013 = !DILocation(line: 1235, column: 19, scope: !5012, atomGroup: 11, atomRank: 2)
!5014 = !DILocation(line: 1235, column: 19, scope: !5012, atomGroup: 11, atomRank: 1)
!5015 = !DILocation(line: 1236, column: 46, scope: !5016)
!5016 = distinct !DILexicalBlock(scope: !5012, file: !2, line: 1235, column: 27)
!5017 = !DILocation(line: 1236, column: 39, scope: !5016)
!5018 = !DILocation(line: 1236, column: 13, scope: !5016)
!5019 = !DILocation(line: 1237, column: 9, scope: !5016)
!5020 = !DILocation(line: 1238, column: 19, scope: !5021)
!5021 = distinct !DILexicalBlock(scope: !4850, file: !2, line: 1238, column: 13)
!5022 = !DILocation(line: 1238, column: 19, scope: !5021, atomGroup: 12, atomRank: 2)
!5023 = !DILocation(line: 1238, column: 19, scope: !5021, atomGroup: 12, atomRank: 1)
!5024 = !DILocation(line: 1239, column: 46, scope: !5025)
!5025 = distinct !DILexicalBlock(scope: !5021, file: !2, line: 1238, column: 28)
!5026 = !DILocation(line: 1239, column: 39, scope: !5025)
!5027 = !DILocation(line: 1239, column: 13, scope: !5025)
!5028 = !DILocation(line: 1240, column: 9, scope: !5025)
!5029 = !DILocation(line: 1241, column: 19, scope: !5030)
!5030 = distinct !DILexicalBlock(scope: !4850, file: !2, line: 1241, column: 13)
!5031 = !DILocation(line: 1241, column: 19, scope: !5030, atomGroup: 13, atomRank: 2)
!5032 = !DILocation(line: 1241, column: 19, scope: !5030, atomGroup: 13, atomRank: 1)
!5033 = !DILocation(line: 1242, column: 46, scope: !5034)
!5034 = distinct !DILexicalBlock(scope: !5030, file: !2, line: 1241, column: 28)
!5035 = !DILocation(line: 1242, column: 39, scope: !5034)
!5036 = !DILocation(line: 1242, column: 13, scope: !5034)
!5037 = !DILocation(line: 1243, column: 9, scope: !5034)
!5038 = !DILocation(line: 1245, column: 1, scope: !4835, atomGroup: 14, atomRank: 1)
!5039 = !DILocation(line: 0, scope: !4859)
!5040 = !DILocation(line: 1685, column: 46, scope: !4859)
!5041 = !DILocation(line: 1685, column: 57, scope: !4859)
!5042 = !DILocation(line: 1685, column: 40, scope: !4859, atomGroup: 1, atomRank: 2)
!5043 = !DILocation(line: 1689, column: 14, scope: !4859)
!5044 = !DILocation(line: 1689, column: 20, scope: !4859)
!5045 = !DILocation(line: 1689, column: 20, scope: !4859, atomGroup: 2, atomRank: 3)
!5046 = !DILocation(line: 1689, column: 20, scope: !4859, atomGroup: 2, atomRank: 1)
!5047 = !DILocation(line: 1690, column: 14, scope: !4859)
!5048 = !DILocation(line: 1690, column: 14, scope: !4859, atomGroup: 3, atomRank: 2)
!5049 = !DILocation(line: 1691, column: 11, scope: !4874, atomGroup: 4, atomRank: 2)
!5050 = !DILocation(line: 1691, column: 11, scope: !4874, atomGroup: 4, atomRank: 1)
!5051 = !DILocation(line: 1692, column: 31, scope: !4877)
!5052 = !DILocation(line: 1692, column: 44, scope: !4877)
!5053 = !DILocation(line: 1692, column: 37, scope: !4877)
!5054 = !DILocation(line: 1692, column: 23, scope: !4877, atomGroup: 322, atomRank: 1)
!5055 = !DILocation(line: 1692, column: 9, scope: !4878, atomGroup: 323, atomRank: 1)
!5056 = !DILocation(line: 1693, column: 24, scope: !4884)
!5057 = !DILocation(line: 1693, column: 17, scope: !4884)
!5058 = !DILocation(line: 1693, column: 50, scope: !4884, atomGroup: 8, atomRank: 2)
!5059 = !DILocation(line: 1693, column: 50, scope: !4884, atomGroup: 8, atomRank: 1)
!5060 = !DILocation(line: 1694, column: 28, scope: !4890)
!5061 = !DILocation(line: 1694, column: 34, scope: !4890)
!5062 = !DILocation(line: 1694, column: 34, scope: !4890, atomGroup: 9, atomRank: 3)
!5063 = !DILocation(line: 1694, column: 34, scope: !4890, atomGroup: 9, atomRank: 1)
!5064 = !DILocation(line: 1695, column: 18, scope: !4890, atomGroup: 10, atomRank: 2)
!5065 = !DILocation(line: 1696, column: 23, scope: !4896, atomGroup: 11, atomRank: 2)
!5066 = !DILocation(line: 1696, column: 23, scope: !4896, atomGroup: 11, atomRank: 1)
!5067 = !DILocation(line: 1692, column: 52, scope: !4877, atomGroup: 13, atomRank: 2)
!5068 = !DILocation(line: 1692, column: 23, scope: !4877, atomGroup: 6, atomRank: 1)
!5069 = !DILocation(line: 1692, column: 9, scope: !4878, atomGroup: 7, atomRank: 1)
!5070 = distinct !{!5070, !5071, !5072}
!5071 = !DILocation(line: 1692, column: 9, scope: !4878)
!5072 = !DILocation(line: 1700, column: 9, scope: !4878)
!5073 = !DILocation(line: 1702, column: 1, scope: !4859, atomGroup: 15, atomRank: 1)
!5074 = !DILocation(line: 0, scope: !4905)
!5075 = !DILocation(line: 1706, column: 46, scope: !4905)
!5076 = !DILocation(line: 1706, column: 57, scope: !4905)
!5077 = !DILocation(line: 1706, column: 40, scope: !4905, atomGroup: 1, atomRank: 2)
!5078 = !DILocation(line: 1710, column: 14, scope: !4905)
!5079 = !DILocation(line: 1710, column: 20, scope: !4905)
!5080 = !DILocation(line: 1710, column: 20, scope: !4905, atomGroup: 2, atomRank: 3)
!5081 = !DILocation(line: 1710, column: 20, scope: !4905, atomGroup: 2, atomRank: 1)
!5082 = !DILocation(line: 1711, column: 14, scope: !4905)
!5083 = !DILocation(line: 1711, column: 14, scope: !4905, atomGroup: 3, atomRank: 2)
!5084 = !DILocation(line: 1712, column: 11, scope: !4918, atomGroup: 4, atomRank: 2)
!5085 = !DILocation(line: 1712, column: 11, scope: !4918, atomGroup: 4, atomRank: 1)
!5086 = !DILocation(line: 1713, column: 31, scope: !4921)
!5087 = !DILocation(line: 1713, column: 44, scope: !4921)
!5088 = !DILocation(line: 1713, column: 37, scope: !4921)
!5089 = !DILocation(line: 1713, column: 23, scope: !4921, atomGroup: 324, atomRank: 1)
!5090 = !DILocation(line: 1713, column: 9, scope: !4922, atomGroup: 325, atomRank: 1)
!5091 = !DILocation(line: 1714, column: 24, scope: !4928)
!5092 = !DILocation(line: 1714, column: 17, scope: !4928)
!5093 = !DILocation(line: 1714, column: 50, scope: !4928, atomGroup: 8, atomRank: 2)
!5094 = !DILocation(line: 1714, column: 50, scope: !4928, atomGroup: 8, atomRank: 1)
!5095 = !DILocation(line: 1715, column: 28, scope: !4934)
!5096 = !DILocation(line: 1715, column: 34, scope: !4934)
!5097 = !DILocation(line: 1715, column: 34, scope: !4934, atomGroup: 9, atomRank: 3)
!5098 = !DILocation(line: 1715, column: 34, scope: !4934, atomGroup: 9, atomRank: 1)
!5099 = !DILocation(line: 1716, column: 18, scope: !4934, atomGroup: 10, atomRank: 2)
!5100 = !DILocation(line: 1717, column: 23, scope: !4940, atomGroup: 11, atomRank: 2)
!5101 = !DILocation(line: 1717, column: 23, scope: !4940, atomGroup: 11, atomRank: 1)
!5102 = !DILocation(line: 1713, column: 52, scope: !4921, atomGroup: 13, atomRank: 2)
!5103 = !DILocation(line: 1713, column: 23, scope: !4921, atomGroup: 6, atomRank: 1)
!5104 = !DILocation(line: 1713, column: 9, scope: !4922, atomGroup: 7, atomRank: 1)
!5105 = distinct !{!5105, !5106, !5107}
!5106 = !DILocation(line: 1713, column: 9, scope: !4922)
!5107 = !DILocation(line: 1721, column: 9, scope: !4922)
!5108 = !DILocation(line: 1723, column: 1, scope: !4905, atomGroup: 15, atomRank: 1)
!5109 = !DISubprogram(name: "FlashClipList_SetFlags", scope: !2, file: !2, line: 1161, type: !5110, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5110 = !DISubroutineType(types: !5111)
!5111 = !{null, !1351, !4632, !63, !43}
!5112 = !DISubprogram(name: "FlashClipList_SetOverride", scope: !2, file: !2, line: 1162, type: !5110, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5113 = distinct !DISubprogram(name: "Flash_ClipSetOffset", scope: !2, file: !2, line: 1248, type: !5114, scopeLine: 1248, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !5116, keyInstructions: true)
!5114 = !DISubroutineType(types: !5115)
!5115 = !{null, !36, !4632, !63, !63}
!5116 = !{!5117, !5118, !5119, !5120}
!5117 = !DILocalVariable(name: "flash", arg: 1, scope: !5113, file: !2, line: 1248, type: !36)
!5118 = !DILocalVariable(name: "ref", arg: 2, scope: !5113, file: !2, line: 1248, type: !4632)
!5119 = !DILocalVariable(name: "x", arg: 3, scope: !5113, file: !2, line: 1248, type: !63)
!5120 = !DILocalVariable(name: "y", arg: 4, scope: !5113, file: !2, line: 1248, type: !63)
!5121 = !DILocation(line: 0, scope: !5113)
!5122 = !DILocation(line: 1249, column: 14, scope: !5123)
!5123 = distinct !DILexicalBlock(scope: !5113, file: !2, line: 1249, column: 9)
!5124 = !DILocation(line: 1249, column: 20, scope: !5123, atomGroup: 1, atomRank: 2)
!5125 = !DILocation(line: 1249, column: 20, scope: !5123, atomGroup: 1, atomRank: 1)
!5126 = !DILocation(line: 1250, column: 40, scope: !5127)
!5127 = distinct !DILexicalBlock(scope: !5123, file: !2, line: 1249, column: 26)
!5128 = !DILocation(line: 1250, column: 33, scope: !5127)
!5129 = !DILocation(line: 1250, column: 9, scope: !5127)
!5130 = !DILocation(line: 1251, column: 5, scope: !5127)
!5131 = !DILocation(line: 1252, column: 1, scope: !5113, atomGroup: 2, atomRank: 1)
!5132 = !DISubprogram(name: "FlashClipList_SetOffset", scope: !2, file: !2, line: 1163, type: !5133, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5133 = !DISubroutineType(types: !5134)
!5134 = !{null, !1351, !4632, !63, !63}
!5135 = distinct !DISubprogram(name: "Flash_ClipSetScale", scope: !2, file: !2, line: 1255, type: !5136, scopeLine: 1255, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !5138, keyInstructions: true)
!5136 = !DISubroutineType(types: !5137)
!5137 = !{null, !36, !4632, !118, !118}
!5138 = !{!5139, !5140, !5141, !5142}
!5139 = !DILocalVariable(name: "flash", arg: 1, scope: !5135, file: !2, line: 1255, type: !36)
!5140 = !DILocalVariable(name: "ref", arg: 2, scope: !5135, file: !2, line: 1255, type: !4632)
!5141 = !DILocalVariable(name: "x", arg: 3, scope: !5135, file: !2, line: 1255, type: !118)
!5142 = !DILocalVariable(name: "y", arg: 4, scope: !5135, file: !2, line: 1255, type: !118)
!5143 = !DILocation(line: 0, scope: !5135)
!5144 = !DILocation(line: 1256, column: 14, scope: !5145)
!5145 = distinct !DILexicalBlock(scope: !5135, file: !2, line: 1256, column: 9)
!5146 = !DILocation(line: 1256, column: 20, scope: !5145, atomGroup: 1, atomRank: 2)
!5147 = !DILocation(line: 1256, column: 25, scope: !5145, atomGroup: 1, atomRank: 1)
!5148 = !DILocation(line: 1257, column: 39, scope: !5149)
!5149 = distinct !DILexicalBlock(scope: !5145, file: !2, line: 1256, column: 60)
!5150 = !DILocation(line: 1257, column: 32, scope: !5149)
!5151 = !DILocation(line: 1257, column: 9, scope: !5149)
!5152 = !DILocation(line: 1258, column: 5, scope: !5149)
!5153 = !DILocation(line: 1259, column: 1, scope: !5135, atomGroup: 4, atomRank: 1)
!5154 = !DISubprogram(name: "FlashClipList_SetScale", scope: !2, file: !2, line: 1164, type: !5155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5155 = !DISubroutineType(types: !5156)
!5156 = !{null, !1351, !4632, !118, !118}
!5157 = distinct !DISubprogram(name: "Flash_ClipSetAlpha", scope: !2, file: !2, line: 1262, type: !5158, scopeLine: 1262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !5160, keyInstructions: true)
!5158 = !DISubroutineType(types: !5159)
!5159 = !{null, !36, !4632, !118}
!5160 = !{!5161, !5162, !5163}
!5161 = !DILocalVariable(name: "flash", arg: 1, scope: !5157, file: !2, line: 1262, type: !36)
!5162 = !DILocalVariable(name: "ref", arg: 2, scope: !5157, file: !2, line: 1262, type: !4632)
!5163 = !DILocalVariable(name: "alpha", arg: 3, scope: !5157, file: !2, line: 1262, type: !118)
!5164 = !DILocation(line: 0, scope: !5157)
!5165 = !DILocation(line: 1263, column: 14, scope: !5166)
!5166 = distinct !DILexicalBlock(scope: !5157, file: !2, line: 1263, column: 9)
!5167 = !DILocation(line: 1263, column: 20, scope: !5166, atomGroup: 1, atomRank: 2)
!5168 = !DILocation(line: 1263, column: 25, scope: !5166, atomGroup: 1, atomRank: 1)
!5169 = !DILocation(line: 1264, column: 39, scope: !5170)
!5170 = distinct !DILexicalBlock(scope: !5166, file: !2, line: 1263, column: 47)
!5171 = !DILocation(line: 1264, column: 32, scope: !5170)
!5172 = !DILocation(line: 1264, column: 9, scope: !5170)
!5173 = !DILocation(line: 1265, column: 5, scope: !5170)
!5174 = !DILocation(line: 1266, column: 1, scope: !5157, atomGroup: 3, atomRank: 1)
!5175 = !DISubprogram(name: "FlashClipList_SetAlpha", scope: !2, file: !2, line: 1165, type: !5176, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5176 = !DISubroutineType(types: !5177)
!5177 = !{null, !1351, !4632, !118}
!5178 = distinct !DISubprogram(name: "Flash_ClipSetColor", scope: !2, file: !2, line: 1269, type: !5158, scopeLine: 1269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !5179, keyInstructions: true)
!5179 = !{!5180, !5181, !5182}
!5180 = !DILocalVariable(name: "flash", arg: 1, scope: !5178, file: !2, line: 1269, type: !36)
!5181 = !DILocalVariable(name: "ref", arg: 2, scope: !5178, file: !2, line: 1269, type: !4632)
!5182 = !DILocalVariable(name: "color", arg: 3, scope: !5178, file: !2, line: 1269, type: !118)
!5183 = !DILocation(line: 0, scope: !5178)
!5184 = !DILocation(line: 1270, column: 14, scope: !5185)
!5185 = distinct !DILexicalBlock(scope: !5178, file: !2, line: 1270, column: 9)
!5186 = !DILocation(line: 1270, column: 20, scope: !5185, atomGroup: 1, atomRank: 2)
!5187 = !DILocation(line: 1270, column: 25, scope: !5185, atomGroup: 1, atomRank: 1)
!5188 = !DILocation(line: 1271, column: 39, scope: !5189)
!5189 = distinct !DILexicalBlock(scope: !5185, file: !2, line: 1270, column: 47)
!5190 = !DILocation(line: 1271, column: 32, scope: !5189)
!5191 = !DILocation(line: 1271, column: 9, scope: !5189)
!5192 = !DILocation(line: 1272, column: 5, scope: !5189)
!5193 = !DILocation(line: 1273, column: 1, scope: !5178, atomGroup: 3, atomRank: 1)
!5194 = !DISubprogram(name: "FlashClipList_SetColor", scope: !2, file: !2, line: 1166, type: !5176, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5195 = distinct !DISubprogram(name: "Flash_ClipSetTex", scope: !2, file: !2, line: 1276, type: !5196, scopeLine: 1276, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !5198, keyInstructions: true)
!5196 = !DISubroutineType(types: !5197)
!5197 = !{null, !36, !4632, !63}
!5198 = !{!5199, !5200, !5201}
!5199 = !DILocalVariable(name: "flash", arg: 1, scope: !5195, file: !2, line: 1276, type: !36)
!5200 = !DILocalVariable(name: "ref", arg: 2, scope: !5195, file: !2, line: 1276, type: !4632)
!5201 = !DILocalVariable(name: "tex", arg: 3, scope: !5195, file: !2, line: 1276, type: !63)
!5202 = !DILocation(line: 0, scope: !5195)
!5203 = !DILocation(line: 1277, column: 14, scope: !5204)
!5204 = distinct !DILexicalBlock(scope: !5195, file: !2, line: 1277, column: 9)
!5205 = !DILocation(line: 1277, column: 20, scope: !5204, atomGroup: 1, atomRank: 2)
!5206 = !DILocation(line: 1277, column: 20, scope: !5204, atomGroup: 1, atomRank: 1)
!5207 = !DILocation(line: 1278, column: 37, scope: !5208)
!5208 = distinct !DILexicalBlock(scope: !5204, file: !2, line: 1277, column: 26)
!5209 = !DILocation(line: 1278, column: 30, scope: !5208)
!5210 = !DILocation(line: 1278, column: 9, scope: !5208)
!5211 = !DILocation(line: 1279, column: 5, scope: !5208)
!5212 = !DILocation(line: 1280, column: 1, scope: !5195, atomGroup: 2, atomRank: 1)
!5213 = !DISubprogram(name: "FlashClipList_SetTex", scope: !2, file: !2, line: 1167, type: !5214, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5214 = !DISubroutineType(types: !5215)
!5215 = !{null, !1351, !4632, !63}
!5216 = distinct !DISubprogram(name: "Flash_ClipSetUv", scope: !2, file: !2, line: 1283, type: !5217, scopeLine: 1283, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !5219, keyInstructions: true)
!5217 = !DISubroutineType(types: !5218)
!5218 = !{null, !36, !4632, !169}
!5219 = !{!5220, !5221, !5222}
!5220 = !DILocalVariable(name: "flash", arg: 1, scope: !5216, file: !2, line: 1283, type: !36)
!5221 = !DILocalVariable(name: "ref", arg: 2, scope: !5216, file: !2, line: 1283, type: !4632)
!5222 = !DILocalVariable(name: "rect", arg: 3, scope: !5216, file: !2, line: 1283, type: !169)
!5223 = !DILocation(line: 0, scope: !5216)
!5224 = !DILocation(line: 1284, column: 14, scope: !5225)
!5225 = distinct !DILexicalBlock(scope: !5216, file: !2, line: 1284, column: 9)
!5226 = !DILocation(line: 1284, column: 20, scope: !5225, atomGroup: 1, atomRank: 2)
!5227 = !DILocation(line: 1284, column: 20, scope: !5225, atomGroup: 1, atomRank: 1)
!5228 = !DILocation(line: 1285, column: 36, scope: !5229)
!5229 = distinct !DILexicalBlock(scope: !5225, file: !2, line: 1284, column: 26)
!5230 = !DILocation(line: 1285, column: 29, scope: !5229)
!5231 = !DILocation(line: 1285, column: 9, scope: !5229)
!5232 = !DILocation(line: 1286, column: 5, scope: !5229)
!5233 = !DILocation(line: 1287, column: 1, scope: !5216, atomGroup: 2, atomRank: 1)
!5234 = !DISubprogram(name: "FlashClipList_SetUv", scope: !2, file: !2, line: 1168, type: !5235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5235 = !DISubroutineType(types: !5236)
!5236 = !{null, !1351, !4632, !169}
!5237 = distinct !DISubprogram(name: "Flash_ClipSetWideNumber", scope: !2, file: !2, line: 1292, type: !5114, scopeLine: 1292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !5238, keyInstructions: true)
!5238 = !{!5239, !5240, !5241, !5242, !5243}
!5239 = !DILocalVariable(name: "flash", arg: 1, scope: !5237, file: !2, line: 1292, type: !36)
!5240 = !DILocalVariable(name: "ref", arg: 2, scope: !5237, file: !2, line: 1292, type: !4632)
!5241 = !DILocalVariable(name: "value", arg: 3, scope: !5237, file: !2, line: 1292, type: !63)
!5242 = !DILocalVariable(name: "pitch", arg: 4, scope: !5237, file: !2, line: 1292, type: !63)
!5243 = !DILocalVariable(name: "p", scope: !5244, file: !2, line: 1294, type: !5246)
!5244 = distinct !DILexicalBlock(scope: !5245, file: !2, line: 1293, column: 67)
!5245 = distinct !DILexicalBlock(scope: !5237, file: !2, line: 1293, column: 9)
!5246 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !144, size: 32)
!5247 = !DILocation(line: 0, scope: !5237)
!5248 = !DILocation(line: 1293, column: 14, scope: !5245)
!5249 = !DILocation(line: 1293, column: 20, scope: !5245, atomGroup: 1, atomRank: 2)
!5250 = !DILocation(line: 1293, column: 25, scope: !5245, atomGroup: 1, atomRank: 1)
!5251 = !DILocation(line: 1293, column: 53, scope: !5245)
!5252 = !DILocation(line: 1293, column: 60, scope: !5245)
!5253 = !DILocation(line: 1293, column: 44, scope: !5245, atomGroup: 2, atomRank: 2)
!5254 = !DILocation(line: 1293, column: 25, scope: !5245, atomGroup: 2, atomRank: 1)
!5255 = !DILocation(line: 1294, column: 53, scope: !5244)
!5256 = !DILocation(line: 1294, column: 39, scope: !5244)
!5257 = !DILocation(line: 1294, column: 71, scope: !5244, atomGroup: 3, atomRank: 2)
!5258 = !DILocation(line: 0, scope: !5244)
!5259 = !DILocation(line: 1295, column: 18, scope: !5244)
!5260 = !DILocation(line: 1295, column: 18, scope: !5244, atomGroup: 4, atomRank: 2)
!5261 = !DILocation(line: 1295, column: 18, scope: !5244, atomGroup: 4, atomRank: 1)
!5262 = !DILocation(line: 1296, column: 18, scope: !5263, atomGroup: 5, atomRank: 2)
!5263 = distinct !DILexicalBlock(scope: !5244, file: !2, line: 1296, column: 13)
!5264 = !DILocation(line: 1296, column: 18, scope: !5263, atomGroup: 5, atomRank: 1)
!5265 = !DILocation(line: 1296, column: 39, scope: !5266, atomGroup: 6, atomRank: 2)
!5266 = distinct !DILexicalBlock(scope: !5263, file: !2, line: 1296, column: 28)
!5267 = !DILocation(line: 1296, column: 39, scope: !5266, atomGroup: 6, atomRank: 1)
!5268 = !DILocation(line: 1296, column: 54, scope: !5266)
!5269 = !DILocation(line: 1296, column: 57, scope: !5266)
!5270 = !DILocation(line: 1296, column: 60, scope: !5266, atomGroup: 7, atomRank: 1)
!5271 = !DILocation(line: 1296, column: 76, scope: !5266, atomGroup: 8, atomRank: 1)
!5272 = !DILocation(line: 1296, column: 84, scope: !5266)
!5273 = !DILocation(line: 1297, column: 24, scope: !5274)
!5274 = distinct !DILexicalBlock(scope: !5263, file: !2, line: 1297, column: 18)
!5275 = !DILocation(line: 1297, column: 27, scope: !5274, atomGroup: 9, atomRank: 2)
!5276 = !DILocation(line: 1297, column: 27, scope: !5274, atomGroup: 9, atomRank: 1)
!5277 = !DILocation(line: 1297, column: 46, scope: !5274, atomGroup: 10, atomRank: 1)
!5278 = !DILocation(line: 1297, column: 37, scope: !5274)
!5279 = !DILocation(line: 1299, column: 1, scope: !5237, atomGroup: 11, atomRank: 1)
!5280 = distinct !DISubprogram(name: "Flash_ClipGetPos", scope: !2, file: !2, line: 1325, type: !5281, scopeLine: 1325, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !5283, keyInstructions: true)
!5281 = !DISubroutineType(types: !5282)
!5282 = !{null, !36, !4632, !348, !348}
!5283 = !{!5284, !5285, !5286, !5287}
!5284 = !DILocalVariable(name: "flash", arg: 1, scope: !5280, file: !2, line: 1325, type: !36)
!5285 = !DILocalVariable(name: "ref", arg: 2, scope: !5280, file: !2, line: 1325, type: !4632)
!5286 = !DILocalVariable(name: "x", arg: 3, scope: !5280, file: !2, line: 1325, type: !348)
!5287 = !DILocalVariable(name: "y", arg: 4, scope: !5280, file: !2, line: 1325, type: !348)
!5288 = !DILocation(line: 0, scope: !5280)
!5289 = !DILocation(line: 1326, column: 14, scope: !5290)
!5290 = distinct !DILexicalBlock(scope: !5280, file: !2, line: 1326, column: 9)
!5291 = !DILocation(line: 1326, column: 20, scope: !5290, atomGroup: 1, atomRank: 2)
!5292 = !DILocation(line: 1326, column: 20, scope: !5290, atomGroup: 1, atomRank: 1)
!5293 = !DILocation(line: 1327, column: 37, scope: !5294)
!5294 = distinct !DILexicalBlock(scope: !5290, file: !2, line: 1326, column: 26)
!5295 = !DILocation(line: 1327, column: 30, scope: !5294)
!5296 = !DILocation(line: 1327, column: 9, scope: !5294)
!5297 = !DILocation(line: 1328, column: 5, scope: !5294)
!5298 = !DILocation(line: 1329, column: 1, scope: !5280, atomGroup: 2, atomRank: 1)
!5299 = !DISubprogram(name: "FlashClipList_GetPos", scope: !2, file: !2, line: 1169, type: !5300, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5300 = !DISubroutineType(types: !5301)
!5301 = !{null, !1351, !4632, !348, !348}
!5302 = distinct !DISubprogram(name: "Flash_ClipGetAlpha", scope: !2, file: !2, line: 1332, type: !5303, scopeLine: 1332, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !5305, keyInstructions: true)
!5303 = !DISubroutineType(types: !5304)
!5304 = !{!118, !36, !4632}
!5305 = !{!5306, !5307, !5308}
!5306 = !DILocalVariable(name: "flash", arg: 1, scope: !5302, file: !2, line: 1332, type: !36)
!5307 = !DILocalVariable(name: "ref", arg: 2, scope: !5302, file: !2, line: 1332, type: !4632)
!5308 = !DILocalVariable(name: "alpha", scope: !5302, file: !2, line: 1333, type: !118)
!5309 = !DILocation(line: 0, scope: !5302)
!5310 = !DILocation(line: 1335, column: 14, scope: !5311)
!5311 = distinct !DILexicalBlock(scope: !5302, file: !2, line: 1335, column: 9)
!5312 = !DILocation(line: 1335, column: 20, scope: !5311, atomGroup: 2, atomRank: 2)
!5313 = !DILocation(line: 1335, column: 20, scope: !5311, atomGroup: 2, atomRank: 1)
!5314 = !DILocation(line: 1338, column: 42, scope: !5302)
!5315 = !DILocation(line: 1338, column: 35, scope: !5302)
!5316 = !DILocation(line: 1338, column: 12, scope: !5302, atomGroup: 4, atomRank: 2)
!5317 = !DILocation(line: 1338, column: 5, scope: !5302, atomGroup: 4, atomRank: 1)
!5318 = !DILocation(line: 1339, column: 1, scope: !5302, atomGroup: 5, atomRank: 1)
!5319 = !DISubprogram(name: "FlashClipList_GetAlpha", scope: !2, file: !2, line: 1170, type: !5320, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5320 = !DISubroutineType(types: !5321)
!5321 = !{!118, !1351, !4632}
!5322 = !DILocation(line: 0, scope: !717)
!5323 = !DILocation(line: 1370, column: 19, scope: !726, atomGroup: 131, atomRank: 1)
!5324 = !DILocation(line: 1370, column: 5, scope: !717, atomGroup: 132, atomRank: 1)
!5325 = !DILocation(line: 1368, column: 47, scope: !717, atomGroup: 1, atomRank: 2)
!5326 = !DILocation(line: 1370, column: 5, scope: !717)
!5327 = !DILocation(line: 1371, column: 20, scope: !731)
!5328 = !DILocation(line: 1371, column: 25, scope: !731, atomGroup: 5, atomRank: 2)
!5329 = !DILocation(line: 1371, column: 25, scope: !731, atomGroup: 5, atomRank: 1)
!5330 = !DILocation(line: 1372, column: 20, scope: !736)
!5331 = !DILocation(line: 1372, column: 13, scope: !736)
!5332 = !DILocation(line: 1373, column: 13, scope: !736, atomGroup: 6, atomRank: 1)
!5333 = !DILocation(line: 1370, column: 35, scope: !726, atomGroup: 7, atomRank: 2)
!5334 = !DILocation(line: 1370, column: 44, scope: !726, atomGroup: 8, atomRank: 2)
!5335 = !DILocation(line: 1370, column: 19, scope: !726, atomGroup: 3, atomRank: 1)
!5336 = !DILocation(line: 1370, column: 5, scope: !717, atomGroup: 4, atomRank: 1)
!5337 = distinct !{!5337, !5326, !5338}
!5338 = !DILocation(line: 1375, column: 5, scope: !717)
!5339 = !DILocation(line: 1377, column: 1, scope: !717, atomGroup: 11, atomRank: 1)
!5340 = !DISubprogram(name: "Flash_GetRecord", scope: !113, file: !113, line: 28, type: !5341, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5341 = !DISubroutineType(types: !5342)
!5342 = !{!347, !347, !43, !108}
!5343 = !DISubprogram(name: "Flash_SkipRecords", scope: !113, file: !113, line: 27, type: !5344, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5344 = !DISubroutineType(types: !5345)
!5345 = !{!347, !347, !108}
!5346 = distinct !DISubprogram(name: "FlashClipList_Advance", scope: !2, file: !2, line: 1528, type: !5347, scopeLine: 1528, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !5349, keyInstructions: true)
!5347 = !DISubroutineType(types: !5348)
!5348 = !{null, !1351, !59}
!5349 = !{!5350, !5351, !5352}
!5350 = !DILocalVariable(name: "list", arg: 1, scope: !5346, file: !2, line: 1528, type: !1351)
!5351 = !DILocalVariable(name: "count", arg: 2, scope: !5346, file: !2, line: 1528, type: !59)
!5352 = !DILocalVariable(name: "i", scope: !5346, file: !2, line: 1529, type: !59)
!5353 = !DILocation(line: 0, scope: !5346)
!5354 = !DILocation(line: 1531, column: 27, scope: !5355)
!5355 = distinct !DILexicalBlock(scope: !5346, file: !2, line: 1531, column: 5)
!5356 = !DILocation(line: 1531, column: 19, scope: !5355, atomGroup: 326, atomRank: 1)
!5357 = !DILocation(line: 1531, column: 5, scope: !5346, atomGroup: 327, atomRank: 1)
!5358 = !DILocation(line: 1532, column: 19, scope: !5359)
!5359 = distinct !DILexicalBlock(scope: !5360, file: !2, line: 1532, column: 13)
!5360 = distinct !DILexicalBlock(scope: !5355, file: !2, line: 1531, column: 39)
!5361 = !DILocation(line: 1532, column: 13, scope: !5359)
!5362 = !DILocation(line: 1532, column: 28, scope: !5359)
!5363 = !DILocation(line: 0, scope: !5359)
!5364 = !DILocation(line: 1531, column: 35, scope: !5355, atomGroup: 5, atomRank: 2)
!5365 = !DILocation(line: 1531, column: 19, scope: !5355, atomGroup: 2, atomRank: 1)
!5366 = !DILocation(line: 1531, column: 5, scope: !5346, atomGroup: 3, atomRank: 1)
!5367 = distinct !{!5367, !5368, !5369}
!5368 = !DILocation(line: 1531, column: 5, scope: !5346)
!5369 = !DILocation(line: 1537, column: 5, scope: !5346)
!5370 = !DILocation(line: 1538, column: 1, scope: !5346, atomGroup: 7, atomRank: 1)
!5371 = !DILocation(line: 0, scope: !2469)
!5372 = !DILocation(line: 1554, column: 19, scope: !2479, atomGroup: 135, atomRank: 1)
!5373 = !DILocation(line: 1554, column: 5, scope: !2469, atomGroup: 136, atomRank: 1)
!5374 = !DILocation(line: 1552, column: 45, scope: !2469, atomGroup: 1, atomRank: 2)
!5375 = !DILocation(line: 1554, column: 5, scope: !2469)
!5376 = !DILocation(line: 1555, column: 21, scope: !2484)
!5377 = !DILocation(line: 1555, column: 27, scope: !2484)
!5378 = !DILocation(line: 1555, column: 27, scope: !2484, atomGroup: 5, atomRank: 2)
!5379 = !DILocation(line: 1555, column: 32, scope: !2484, atomGroup: 5, atomRank: 1)
!5380 = !DILocation(line: 1555, column: 41, scope: !2484)
!5381 = !DILocation(line: 1555, column: 44, scope: !2484, atomGroup: 6, atomRank: 2)
!5382 = !DILocation(line: 1555, column: 32, scope: !2484, atomGroup: 6, atomRank: 1)
!5383 = !DILocation(line: 1556, column: 20, scope: !2493, atomGroup: 7, atomRank: 2)
!5384 = !DILocation(line: 1556, column: 13, scope: !2493, atomGroup: 7, atomRank: 1)
!5385 = !DILocation(line: 1554, column: 35, scope: !2479, atomGroup: 8, atomRank: 2)
!5386 = !DILocation(line: 1554, column: 43, scope: !2479, atomGroup: 9, atomRank: 2)
!5387 = !DILocation(line: 1554, column: 19, scope: !2479, atomGroup: 3, atomRank: 1)
!5388 = !DILocation(line: 1554, column: 5, scope: !2469, atomGroup: 4, atomRank: 1)
!5389 = distinct !{!5389, !5375, !5390}
!5390 = !DILocation(line: 1558, column: 5, scope: !2469)
!5391 = !DILocation(line: 1560, column: 1, scope: !2469, atomGroup: 12, atomRank: 1)
!5392 = !DISubprogram(name: "strlen", scope: !2, file: !2, line: 16, type: !5393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!5393 = !DISubroutineType(types: !5394)
!5394 = !{!59, !1722}
!5395 = distinct !DIAssignID()
!5396 = !DILocation(line: 0, scope: !33)
!5397 = distinct !DIAssignID()
!5398 = distinct !DIAssignID()
!5399 = !DILocation(line: 0, scope: !300)
!5400 = distinct !DIAssignID()
!5401 = !DILocation(line: 1736, column: 5, scope: !33)
!5402 = !DILocation(line: 1736, column: 43, scope: !33)
!5403 = !DILocation(line: 1737, column: 16, scope: !298)
!5404 = !DILocation(line: 1737, column: 22, scope: !298, atomGroup: 2, atomRank: 2)
!5405 = !DILocation(line: 1737, column: 22, scope: !298, atomGroup: 2, atomRank: 1)
!5406 = !DILocation(line: 1738, column: 40, scope: !296)
!5407 = !DILocation(line: 1738, column: 20, scope: !296, atomGroup: 330, atomRank: 2)
!5408 = !DILocation(line: 1738, column: 9, scope: !297, atomGroup: 331, atomRank: 1)
!5409 = !DILocation(line: 1739, column: 60, scope: !295)
!5410 = !DILocation(line: 1739, column: 46, scope: !295, atomGroup: 6, atomRank: 2)
!5411 = !DILocation(line: 0, scope: !295)
!5412 = !DILocation(line: 1740, column: 13, scope: !295, atomGroup: 329, atomRank: 1)
!5413 = !DILocation(line: 1740, column: 65, scope: !5414, atomGroup: 16, atomRank: 2)
!5414 = distinct !DILexicalBlock(scope: !295, file: !2, line: 1740, column: 13)
!5415 = !DILocation(line: 1740, column: 24, scope: !5414, atomGroup: 8, atomRank: 1)
!5416 = !DILocation(line: 1740, column: 13, scope: !295, atomGroup: 9, atomRank: 1)
!5417 = distinct !{!5417, !5418, !5419}
!5418 = !DILocation(line: 1740, column: 13, scope: !295)
!5419 = !DILocation(line: 1745, column: 13, scope: !295)
!5420 = !DILocation(line: 1741, column: 39, scope: !5421)
!5421 = distinct !DILexicalBlock(scope: !5422, file: !2, line: 1741, column: 21)
!5422 = distinct !DILexicalBlock(scope: !5414, file: !2, line: 1740, column: 69)
!5423 = !DILocation(line: 1741, column: 21, scope: !5421)
!5424 = !DILocation(line: 1741, column: 48, scope: !5421, atomGroup: 10, atomRank: 2)
!5425 = !DILocation(line: 1741, column: 48, scope: !5421, atomGroup: 10, atomRank: 1)
!5426 = !DILocation(line: 1742, column: 21, scope: !5427)
!5427 = distinct !DILexicalBlock(scope: !5421, file: !2, line: 1741, column: 53)
!5428 = !DILocation(line: 1742, column: 29, scope: !5427, atomGroup: 11, atomRank: 1)
!5429 = !DILocation(line: 1742, column: 53, scope: !5427)
!5430 = !DILocation(line: 1742, column: 53, scope: !5427, atomGroup: 12, atomRank: 2)
!5431 = !DILocation(line: 1742, column: 43, scope: !5427, atomGroup: 13, atomRank: 2)
!5432 = !DILocation(line: 1742, column: 36, scope: !5427)
!5433 = !DILocation(line: 1742, column: 46, scope: !5427, atomGroup: 12, atomRank: 1)
!5434 = !DILocation(line: 1743, column: 33, scope: !5427, atomGroup: 14, atomRank: 2)
!5435 = !DILocation(line: 1743, column: 33, scope: !5427, atomGroup: 14, atomRank: 1)
!5436 = !DILocation(line: 1743, column: 40, scope: !5427, atomGroup: 15, atomRank: 1)
!5437 = !DILocation(line: 1738, column: 56, scope: !296, atomGroup: 18, atomRank: 2)
!5438 = !DILocation(line: 1738, column: 33, scope: !296)
!5439 = !DILocation(line: 1738, column: 20, scope: !296, atomGroup: 4, atomRank: 2)
!5440 = !DILocation(line: 1738, column: 46, scope: !296, atomGroup: 4, atomRank: 1)
!5441 = !DILocation(line: 1738, column: 9, scope: !297, atomGroup: 5, atomRank: 1)
!5442 = distinct !{!5442, !5443, !5444}
!5443 = !DILocation(line: 1738, column: 9, scope: !297)
!5444 = !DILocation(line: 1746, column: 9, scope: !297)
!5445 = !DILocation(line: 1736, column: 62, scope: !33, atomGroup: 1, atomRank: 1)
!5446 = !DILocation(line: 1751, column: 9, scope: !300)
!5447 = !DILocation(line: 1751, column: 47, scope: !300)
!5448 = !DILocation(line: 1752, column: 20, scope: !309)
!5449 = !DILocation(line: 1752, column: 25, scope: !309, atomGroup: 21, atomRank: 2)
!5450 = !DILocation(line: 1752, column: 25, scope: !309, atomGroup: 21, atomRank: 1)
!5451 = !DILocation(line: 1753, column: 43, scope: !307)
!5452 = !DILocation(line: 1753, column: 24, scope: !307, atomGroup: 332, atomRank: 1)
!5453 = !DILocation(line: 1753, column: 13, scope: !308, atomGroup: 333, atomRank: 1)
!5454 = !DILocation(line: 1754, column: 63, scope: !306)
!5455 = !DILocation(line: 1754, column: 50, scope: !306, atomGroup: 25, atomRank: 2)
!5456 = !DILocation(line: 0, scope: !306)
!5457 = !DILocation(line: 1755, column: 27, scope: !5458)
!5458 = distinct !DILexicalBlock(scope: !306, file: !2, line: 1755, column: 21)
!5459 = !DILocation(line: 1755, column: 33, scope: !5458, atomGroup: 26, atomRank: 2)
!5460 = !DILocation(line: 1755, column: 38, scope: !5458, atomGroup: 26, atomRank: 1)
!5461 = !DILocation(line: 1756, column: 21, scope: !5462)
!5462 = distinct !DILexicalBlock(scope: !5458, file: !2, line: 1755, column: 51)
!5463 = !DILocation(line: 1756, column: 33, scope: !5462, atomGroup: 28, atomRank: 1)
!5464 = !DILocation(line: 1756, column: 52, scope: !5462, atomGroup: 30, atomRank: 2)
!5465 = !DILocation(line: 1756, column: 40, scope: !5462)
!5466 = !DILocation(line: 1756, column: 55, scope: !5462, atomGroup: 29, atomRank: 1)
!5467 = !DILocation(line: 1756, column: 80, scope: !5462, atomGroup: 31, atomRank: 1)
!5468 = !DILocation(line: 1753, column: 37, scope: !307)
!5469 = !DILocation(line: 1757, column: 17, scope: !5462)
!5470 = !DILocation(line: 1753, column: 52, scope: !307, atomGroup: 32, atomRank: 2)
!5471 = !DILocation(line: 1753, column: 25, scope: !307)
!5472 = !DILocation(line: 1753, column: 24, scope: !307, atomGroup: 23, atomRank: 1)
!5473 = !DILocation(line: 1753, column: 13, scope: !308, atomGroup: 24, atomRank: 1)
!5474 = distinct !{!5474, !5475, !5476}
!5475 = !DILocation(line: 1753, column: 13, scope: !308)
!5476 = !DILocation(line: 1758, column: 13, scope: !308)
!5477 = !DILocation(line: 1751, column: 91, scope: !300, atomGroup: 20, atomRank: 1)
!5478 = !DILocation(line: 0, scope: !4348, inlinedAt: !5479)
!5479 = distinct !DILocation(line: 1760, column: 9, scope: !300)
!5480 = !DILocation(line: 1095, column: 5, scope: !4348, inlinedAt: !5479)
!5481 = !DILocation(line: 1096, column: 18, scope: !4354, inlinedAt: !5479)
!5482 = !DILocation(line: 1096, column: 24, scope: !4354, inlinedAt: !5479)
!5483 = !DILocation(line: 1096, column: 24, scope: !4354, inlinedAt: !5479, atomGroup: 1, atomRank: 2)
!5484 = !DILocation(line: 1096, column: 9, scope: !4354, inlinedAt: !5479, atomGroup: 1, atomRank: 1)
!5485 = !DILocation(line: 1097, column: 29, scope: !4359, inlinedAt: !5479)
!5486 = !DILocation(line: 1097, column: 22, scope: !4359, inlinedAt: !5479)
!5487 = !DILocation(line: 0, scope: !2090, inlinedAt: !5488)
!5488 = distinct !DILocation(line: 1097, column: 9, scope: !4359, inlinedAt: !5479)
!5489 = !DILocation(line: 498, column: 25, scope: !2099, inlinedAt: !5488)
!5490 = !DILocation(line: 498, column: 19, scope: !2099, inlinedAt: !5488, atomGroup: 304, atomRank: 1)
!5491 = !DILocation(line: 498, column: 5, scope: !2090, inlinedAt: !5488, atomGroup: 305, atomRank: 1)
!5492 = !DILocation(line: 499, column: 29, scope: !2103, inlinedAt: !5488)
!5493 = !DILocation(line: 499, column: 25, scope: !2103, inlinedAt: !5488)
!5494 = !DILocation(line: 499, column: 24, scope: !2103, inlinedAt: !5488)
!5495 = !DILocation(line: 499, column: 49, scope: !2103, inlinedAt: !5488)
!5496 = !DILocation(line: 499, column: 45, scope: !2103, inlinedAt: !5488)
!5497 = !DILocation(line: 499, column: 9, scope: !2103, inlinedAt: !5488)
!5498 = !DILocation(line: 498, column: 34, scope: !2099, inlinedAt: !5488, atomGroup: 4, atomRank: 2)
!5499 = !DILocation(line: 498, column: 21, scope: !2099, inlinedAt: !5488)
!5500 = !DILocation(line: 498, column: 19, scope: !2099, inlinedAt: !5488, atomGroup: 2, atomRank: 1)
!5501 = !DILocation(line: 498, column: 5, scope: !2090, inlinedAt: !5488, atomGroup: 3, atomRank: 1)
!5502 = distinct !{!5502, !5503, !5504}
!5503 = !DILocation(line: 498, column: 5, scope: !2090, inlinedAt: !5488)
!5504 = !DILocation(line: 500, column: 5, scope: !2090, inlinedAt: !5488)
!5505 = !DILocation(line: 1761, column: 20, scope: !5506, atomGroup: 334, atomRank: 1)
!5506 = distinct !DILexicalBlock(scope: !300, file: !2, line: 1761, column: 9)
!5507 = !DILocation(line: 1761, column: 9, scope: !300, atomGroup: 335, atomRank: 1)
!5508 = !DILocation(line: 1761, column: 20, scope: !5506, atomGroup: 35, atomRank: 1)
!5509 = !DILocation(line: 1761, column: 9, scope: !300)
!5510 = !DILocation(line: 1761, column: 49, scope: !5506)
!5511 = !DILocation(line: 1761, column: 49, scope: !5506, atomGroup: 37, atomRank: 2)
!5512 = !DILocation(line: 1761, column: 33, scope: !5506)
!5513 = !DILocation(line: 1761, column: 48, scope: !5506, atomGroup: 37, atomRank: 1)
!5514 = !DILocation(line: 1761, column: 29, scope: !5506, atomGroup: 38, atomRank: 2)
!5515 = !DILocation(line: 1761, column: 49, scope: !5506, atomGroup: 348, atomRank: 2)
!5516 = !DILocation(line: 1761, column: 48, scope: !5506, atomGroup: 348, atomRank: 1)
!5517 = !DILocation(line: 1761, column: 29, scope: !5506, atomGroup: 349, atomRank: 2)
!5518 = !DILocation(line: 1761, column: 49, scope: !5506, atomGroup: 352, atomRank: 2)
!5519 = !DILocation(line: 1761, column: 48, scope: !5506, atomGroup: 352, atomRank: 1)
!5520 = !DILocation(line: 1761, column: 29, scope: !5506, atomGroup: 353, atomRank: 2)
!5521 = !DILocation(line: 1761, column: 49, scope: !5506, atomGroup: 356, atomRank: 2)
!5522 = !DILocation(line: 1761, column: 48, scope: !5506, atomGroup: 356, atomRank: 1)
!5523 = !DILocation(line: 1761, column: 29, scope: !5506, atomGroup: 357, atomRank: 2)
!5524 = !DILocation(line: 1761, column: 9, scope: !300, atomGroup: 359, atomRank: 1)
!5525 = distinct !{!5525, !5509, !5526}
!5526 = !DILocation(line: 1761, column: 57, scope: !300)
!5527 = !DILocation(line: 1761, column: 9, scope: !300, atomGroup: 36, atomRank: 1)
!5528 = !DILocation(line: 1761, column: 49, scope: !5506, atomGroup: 344, atomRank: 2)
!5529 = !DILocation(line: 1761, column: 48, scope: !5506, atomGroup: 344, atomRank: 1)
!5530 = !DILocation(line: 1761, column: 29, scope: !5506, atomGroup: 345, atomRank: 2)
!5531 = !DILocation(line: 1761, column: 9, scope: !300, atomGroup: 347, atomRank: 1)
!5532 = distinct !{!5532, !5533}
!5533 = !{!"llvm.loop.unroll.disable"}
!5534 = !DILocation(line: 1762, column: 5, scope: !33)
!5535 = !DILocation(line: 1763, column: 16, scope: !5536, atomGroup: 336, atomRank: 1)
!5536 = distinct !DILexicalBlock(scope: !33, file: !2, line: 1763, column: 5)
!5537 = !DILocation(line: 1763, column: 5, scope: !33, atomGroup: 337, atomRank: 1)
!5538 = !DILocation(line: 1763, column: 16, scope: !5536, atomGroup: 41, atomRank: 1)
!5539 = !DILocation(line: 1763, column: 5, scope: !33)
!5540 = !DILocation(line: 1763, column: 41, scope: !5536)
!5541 = !DILocation(line: 1763, column: 41, scope: !5536, atomGroup: 43, atomRank: 2)
!5542 = !DILocation(line: 1763, column: 25, scope: !5536)
!5543 = !DILocation(line: 1763, column: 35, scope: !5536)
!5544 = !DILocation(line: 1763, column: 40, scope: !5536, atomGroup: 43, atomRank: 1)
!5545 = !DILocation(line: 1763, column: 21, scope: !5536, atomGroup: 44, atomRank: 2)
!5546 = !DILocation(line: 1763, column: 41, scope: !5536, atomGroup: 364, atomRank: 2)
!5547 = !DILocation(line: 1763, column: 40, scope: !5536, atomGroup: 364, atomRank: 1)
!5548 = !DILocation(line: 1763, column: 21, scope: !5536, atomGroup: 365, atomRank: 2)
!5549 = !DILocation(line: 1763, column: 41, scope: !5536, atomGroup: 368, atomRank: 2)
!5550 = !DILocation(line: 1763, column: 40, scope: !5536, atomGroup: 368, atomRank: 1)
!5551 = !DILocation(line: 1763, column: 21, scope: !5536, atomGroup: 369, atomRank: 2)
!5552 = !DILocation(line: 1763, column: 41, scope: !5536, atomGroup: 372, atomRank: 2)
!5553 = !DILocation(line: 1763, column: 40, scope: !5536, atomGroup: 372, atomRank: 1)
!5554 = !DILocation(line: 1763, column: 21, scope: !5536, atomGroup: 373, atomRank: 2)
!5555 = !DILocation(line: 1763, column: 5, scope: !33, atomGroup: 375, atomRank: 1)
!5556 = distinct !{!5556, !5539, !5557}
!5557 = !DILocation(line: 1763, column: 48, scope: !33)
!5558 = !DILocation(line: 1763, column: 5, scope: !33, atomGroup: 42, atomRank: 1)
!5559 = !DILocation(line: 1763, column: 41, scope: !5536, atomGroup: 360, atomRank: 2)
!5560 = !DILocation(line: 1763, column: 40, scope: !5536, atomGroup: 360, atomRank: 1)
!5561 = !DILocation(line: 1763, column: 21, scope: !5536, atomGroup: 361, atomRank: 2)
!5562 = !DILocation(line: 1763, column: 5, scope: !33, atomGroup: 363, atomRank: 1)
!5563 = distinct !{!5563, !5533}
!5564 = !DILocation(line: 1764, column: 1, scope: !33)
!5565 = !DILocation(line: 1764, column: 1, scope: !33, atomGroup: 46, atomRank: 1)
!5566 = distinct !DISubprogram(name: "Port_TournamentDraw", scope: !2, file: !2, line: 1770, type: !5567, scopeLine: 1770, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !203, retainedNodes: !5569, keyInstructions: true)
!5567 = !DISubroutineType(types: !5568)
!5568 = !{null, !36, !1722}
!5569 = !{!5570, !5571, !5572, !5576, !5578, !5579, !5580, !5581, !5585, !5586, !5587, !5588}
!5570 = !DILocalVariable(name: "flash", arg: 1, scope: !5566, file: !2, line: 1770, type: !36)
!5571 = !DILocalVariable(name: "selected", arg: 2, scope: !5566, file: !2, line: 1770, type: !1722)
!5572 = !DILocalVariable(name: "saved", scope: !5566, file: !2, line: 1771, type: !5573)
!5573 = !DICompositeType(tag: DW_TAG_array_type, baseType: !103, size: 4096, elements: !5574)
!5574 = !{!5575}
!5575 = !DISubrange(count: 128)
!5576 = !DILocalVariable(name: "colours", scope: !5566, file: !2, line: 1771, type: !5577)
!5577 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 24576, elements: !5574)
!5578 = !DILocalVariable(name: "n", scope: !5566, file: !2, line: 1771, type: !63)
!5579 = !DILocalVariable(name: "i", scope: !5566, file: !2, line: 1771, type: !63)
!5580 = !DILocalVariable(name: "j", scope: !5566, file: !2, line: 1771, type: !63)
!5581 = !DILocalVariable(name: "clip", scope: !5582, file: !2, line: 1773, type: !192)
!5582 = distinct !DILexicalBlock(scope: !5583, file: !2, line: 1772, column: 69)
!5583 = distinct !DILexicalBlock(scope: !5584, file: !2, line: 1772, column: 28)
!5584 = distinct !DILexicalBlock(scope: !5566, file: !2, line: 1772, column: 9)
!5585 = !DILocalVariable(name: "panel", scope: !5582, file: !2, line: 1774, type: !63)
!5586 = !DILocalVariable(name: "protect", scope: !5582, file: !2, line: 1776, type: !63)
!5587 = !DILocalVariable(name: "on", scope: !5582, file: !2, line: 1778, type: !63)
!5588 = !DILocalVariable(name: "shape", scope: !5589, file: !2, line: 1781, type: !103)
!5589 = distinct !DILexicalBlock(scope: !5590, file: !2, line: 1780, column: 54)
!5590 = distinct !DILexicalBlock(scope: !5582, file: !2, line: 1780, column: 9)
!5591 = distinct !DIAssignID()
!5592 = !DILocation(line: 0, scope: !5566)
!5593 = distinct !DIAssignID()
!5594 = !DILocation(line: 1771, column: 5, scope: !5566)
!5595 = !DILocation(line: 1771, column: 45, scope: !5566)
!5596 = !DILocation(line: 1772, column: 16, scope: !5584)
!5597 = !DILocation(line: 1772, column: 22, scope: !5584, atomGroup: 2, atomRank: 2)
!5598 = !DILocation(line: 1772, column: 22, scope: !5584, atomGroup: 2, atomRank: 1)
!5599 = !DILocation(line: 1772, column: 58, scope: !5583)
!5600 = !DILocation(line: 1772, column: 38, scope: !5583, atomGroup: 340, atomRank: 1)
!5601 = !DILocation(line: 1772, column: 28, scope: !5584, atomGroup: 341, atomRank: 1)
!5602 = !DILocation(line: 1773, column: 56, scope: !5582)
!5603 = !DILocation(line: 1773, column: 42, scope: !5582, atomGroup: 6, atomRank: 2)
!5604 = !DILocation(line: 0, scope: !5582)
!5605 = !DILocation(line: 1774, column: 20, scope: !5582)
!5606 = !DILocation(line: 1774, column: 46, scope: !5582, atomGroup: 8, atomRank: 2)
!5607 = !DILocation(line: 1774, column: 50, scope: !5582, atomGroup: 8, atomRank: 1)
!5608 = !DILocation(line: 1774, column: 53, scope: !5582)
!5609 = !DILocation(line: 1774, column: 80, scope: !5582, atomGroup: 9, atomRank: 2)
!5610 = !DILocation(line: 1774, column: 84, scope: !5582, atomGroup: 9, atomRank: 1)
!5611 = !DILocation(line: 1775, column: 20, scope: !5582)
!5612 = !DILocation(line: 1775, column: 45, scope: !5582, atomGroup: 10, atomRank: 2)
!5613 = !DILocation(line: 1775, column: 49, scope: !5582, atomGroup: 10, atomRank: 1)
!5614 = !DILocation(line: 1775, column: 52, scope: !5582)
!5615 = !DILocation(line: 1775, column: 79, scope: !5582)
!5616 = !DILocation(line: 1775, column: 49, scope: !5582)
!5617 = !DILocation(line: 1776, column: 22, scope: !5582)
!5618 = !DILocation(line: 1776, column: 47, scope: !5582, atomGroup: 12, atomRank: 2)
!5619 = !DILocation(line: 1776, column: 51, scope: !5582, atomGroup: 12, atomRank: 1)
!5620 = !DILocation(line: 1776, column: 54, scope: !5582)
!5621 = !DILocation(line: 1776, column: 79, scope: !5582, atomGroup: 13, atomRank: 2)
!5622 = !DILocation(line: 1776, column: 83, scope: !5582, atomGroup: 13, atomRank: 1)
!5623 = !DILocation(line: 1777, column: 22, scope: !5582)
!5624 = !DILocation(line: 1777, column: 47, scope: !5582, atomGroup: 14, atomRank: 2)
!5625 = !DILocation(line: 1777, column: 51, scope: !5582, atomGroup: 14, atomRank: 1)
!5626 = !DILocation(line: 1777, column: 54, scope: !5582)
!5627 = !DILocation(line: 1777, column: 80, scope: !5582)
!5628 = !DILocation(line: 1777, column: 51, scope: !5582)
!5629 = !DILocation(line: 1778, column: 28, scope: !5582, atomGroup: 16, atomRank: 1)
!5630 = !DILocation(line: 1778, column: 38, scope: !5582)
!5631 = !DILocation(line: 1778, column: 31, scope: !5582)
!5632 = !DILocation(line: 1778, column: 58, scope: !5582)
!5633 = !DILocation(line: 1779, column: 20, scope: !5634, atomGroup: 17, atomRank: 1)
!5634 = distinct !DILexicalBlock(scope: !5582, file: !2, line: 1779, column: 13)
!5635 = !DILocation(line: 1779, column: 43, scope: !5634)
!5636 = !DILocation(line: 1779, column: 48, scope: !5634, atomGroup: 19, atomRank: 2)
!5637 = !DILocation(line: 1779, column: 31, scope: !5634, atomGroup: 19, atomRank: 1)
!5638 = !DILocation(line: 1780, column: 33, scope: !5590)
!5639 = !DILocation(line: 1780, column: 18, scope: !5590, atomGroup: 338, atomRank: 2)
!5640 = !DILocation(line: 1780, column: 40, scope: !5590, atomGroup: 338, atomRank: 1)
!5641 = !DILocation(line: 1780, column: 9, scope: !5582, atomGroup: 339, atomRank: 1)
!5642 = !DILocation(line: 1781, column: 56, scope: !5589)
!5643 = !DILocation(line: 1781, column: 47, scope: !5589)
!5644 = !DILocation(line: 1781, column: 65, scope: !5589, atomGroup: 24, atomRank: 2)
!5645 = !DILocation(line: 0, scope: !5589)
!5646 = !DILocation(line: 1782, column: 21, scope: !5647, atomGroup: 25, atomRank: 2)
!5647 = distinct !DILexicalBlock(scope: !5589, file: !2, line: 1782, column: 16)
!5648 = !DILocation(line: 1782, column: 21, scope: !5647, atomGroup: 25, atomRank: 1)
!5649 = !DILocation(line: 1783, column: 17, scope: !5650)
!5650 = distinct !DILexicalBlock(scope: !5647, file: !2, line: 1782, column: 26)
!5651 = !DILocation(line: 1783, column: 25, scope: !5650, atomGroup: 26, atomRank: 1)
!5652 = !DILocation(line: 1783, column: 41, scope: !5650, atomGroup: 28, atomRank: 2)
!5653 = !DILocation(line: 1783, column: 32, scope: !5650)
!5654 = !DILocation(line: 1783, column: 52, scope: !5650)
!5655 = !DILocation(line: 1783, column: 52, scope: !5650, atomGroup: 27, atomRank: 1)
!5656 = !DILocation(line: 1784, column: 33, scope: !5650)
!5657 = !DILocation(line: 1784, column: 33, scope: !5650, atomGroup: 29, atomRank: 2)
!5658 = !DILocation(line: 1784, column: 33, scope: !5650, atomGroup: 29, atomRank: 1)
!5659 = !DILocation(line: 1785, column: 17, scope: !5650)
!5660 = !DILocation(line: 1785, column: 33, scope: !5650)
!5661 = !DILocation(line: 1785, column: 33, scope: !5650, atomGroup: 30, atomRank: 2)
!5662 = !DILocation(line: 1785, column: 33, scope: !5650, atomGroup: 30, atomRank: 1)
!5663 = !DILocation(line: 1786, column: 17, scope: !5650)
!5664 = !DILocation(line: 1786, column: 33, scope: !5650)
!5665 = !DILocation(line: 1786, column: 33, scope: !5650, atomGroup: 31, atomRank: 2)
!5666 = !DILocation(line: 1786, column: 33, scope: !5650, atomGroup: 31, atomRank: 1)
!5667 = !DILocation(line: 1787, column: 17, scope: !5650)
!5668 = !DILocation(line: 1787, column: 33, scope: !5650)
!5669 = !DILocation(line: 1787, column: 33, scope: !5650, atomGroup: 32, atomRank: 2)
!5670 = !DILocation(line: 1787, column: 33, scope: !5650, atomGroup: 32, atomRank: 1)
!5671 = !DILocation(line: 1788, column: 27, scope: !5650)
!5672 = !DILocation(line: 1788, column: 33, scope: !5650)
!5673 = !DILocation(line: 1788, column: 33, scope: !5650, atomGroup: 33, atomRank: 3)
!5674 = !DILocation(line: 1788, column: 33, scope: !5650, atomGroup: 33, atomRank: 1)
!5675 = !DILocation(line: 1788, column: 44, scope: !5650)
!5676 = !DILocation(line: 1788, column: 60, scope: !5650)
!5677 = !DILocation(line: 1788, column: 60, scope: !5650, atomGroup: 34, atomRank: 3)
!5678 = !DILocation(line: 1788, column: 60, scope: !5650, atomGroup: 34, atomRank: 1)
!5679 = !DILocation(line: 1788, column: 71, scope: !5650)
!5680 = !DILocation(line: 1788, column: 87, scope: !5650)
!5681 = !DILocation(line: 1788, column: 87, scope: !5650, atomGroup: 35, atomRank: 3)
!5682 = !DILocation(line: 1788, column: 87, scope: !5650, atomGroup: 35, atomRank: 1)
!5683 = !DILocation(line: 1789, column: 13, scope: !5650)
!5684 = !DILocation(line: 1780, column: 50, scope: !5590, atomGroup: 36, atomRank: 2)
!5685 = !DILocation(line: 1780, column: 19, scope: !5590)
!5686 = !DILocation(line: 1780, column: 18, scope: !5590, atomGroup: 22, atomRank: 2)
!5687 = !DILocation(line: 1780, column: 40, scope: !5590, atomGroup: 22, atomRank: 1)
!5688 = !DILocation(line: 1780, column: 9, scope: !5582, atomGroup: 23, atomRank: 1)
!5689 = distinct !{!5689, !5690, !5691}
!5690 = !DILocation(line: 1780, column: 9, scope: !5582)
!5691 = !DILocation(line: 1790, column: 9, scope: !5582)
!5692 = !DILocation(line: 1771, column: 75, scope: !5566, atomGroup: 1, atomRank: 1)
!5693 = !DILocation(line: 1772, column: 65, scope: !5583, atomGroup: 38, atomRank: 2)
!5694 = !DILocation(line: 1772, column: 51, scope: !5583)
!5695 = !DILocation(line: 1772, column: 38, scope: !5583, atomGroup: 4, atomRank: 1)
!5696 = !DILocation(line: 1772, column: 28, scope: !5584, atomGroup: 5, atomRank: 1)
!5697 = distinct !{!5697, !5698, !5699}
!5698 = !DILocation(line: 1772, column: 28, scope: !5584)
!5699 = !DILocation(line: 1791, column: 5, scope: !5584)
!5700 = !DILocation(line: 0, scope: !4348, inlinedAt: !5701)
!5701 = distinct !DILocation(line: 1792, column: 5, scope: !5566)
!5702 = !DILocation(line: 1095, column: 5, scope: !4348, inlinedAt: !5701)
!5703 = !DILocation(line: 1096, column: 18, scope: !4354, inlinedAt: !5701)
!5704 = !DILocation(line: 1096, column: 24, scope: !4354, inlinedAt: !5701)
!5705 = !DILocation(line: 1096, column: 24, scope: !4354, inlinedAt: !5701, atomGroup: 1, atomRank: 2)
!5706 = !DILocation(line: 1096, column: 9, scope: !4354, inlinedAt: !5701, atomGroup: 1, atomRank: 1)
!5707 = !DILocation(line: 1097, column: 29, scope: !4359, inlinedAt: !5701)
!5708 = !DILocation(line: 1097, column: 22, scope: !4359, inlinedAt: !5701)
!5709 = !DILocation(line: 0, scope: !2090, inlinedAt: !5710)
!5710 = distinct !DILocation(line: 1097, column: 9, scope: !4359, inlinedAt: !5701)
!5711 = !DILocation(line: 498, column: 25, scope: !2099, inlinedAt: !5710)
!5712 = !DILocation(line: 498, column: 19, scope: !2099, inlinedAt: !5710, atomGroup: 304, atomRank: 1)
!5713 = !DILocation(line: 498, column: 5, scope: !2090, inlinedAt: !5710, atomGroup: 305, atomRank: 1)
!5714 = !DILocation(line: 499, column: 29, scope: !2103, inlinedAt: !5710)
!5715 = !DILocation(line: 499, column: 25, scope: !2103, inlinedAt: !5710)
!5716 = !DILocation(line: 499, column: 24, scope: !2103, inlinedAt: !5710)
!5717 = !DILocation(line: 499, column: 49, scope: !2103, inlinedAt: !5710)
!5718 = !DILocation(line: 499, column: 45, scope: !2103, inlinedAt: !5710)
!5719 = !DILocation(line: 499, column: 9, scope: !2103, inlinedAt: !5710)
!5720 = !DILocation(line: 498, column: 34, scope: !2099, inlinedAt: !5710, atomGroup: 4, atomRank: 2)
!5721 = !DILocation(line: 498, column: 21, scope: !2099, inlinedAt: !5710)
!5722 = !DILocation(line: 498, column: 19, scope: !2099, inlinedAt: !5710, atomGroup: 2, atomRank: 1)
!5723 = !DILocation(line: 498, column: 5, scope: !2090, inlinedAt: !5710, atomGroup: 3, atomRank: 1)
!5724 = distinct !{!5724, !5725, !5726}
!5725 = !DILocation(line: 498, column: 5, scope: !2090, inlinedAt: !5710)
!5726 = !DILocation(line: 500, column: 5, scope: !2090, inlinedAt: !5710)
!5727 = !DILocation(line: 1793, column: 16, scope: !5728, atomGroup: 342, atomRank: 1)
!5728 = distinct !DILexicalBlock(scope: !5566, file: !2, line: 1793, column: 5)
!5729 = !DILocation(line: 1793, column: 5, scope: !5566, atomGroup: 343, atomRank: 1)
!5730 = !DILocation(line: 1793, column: 5, scope: !5566)
!5731 = !DILocation(line: 1793, scope: !5566, atomGroup: 376, atomRank: 2)
!5732 = !DILocation(line: 1793, column: 25, scope: !5728)
!5733 = !DILocation(line: 1793, column: 35, scope: !5728)
!5734 = !DILocation(line: 1793, column: 38, scope: !5728)
!5735 = !DILocation(line: 1793, column: 38, scope: !5728, atomGroup: 377, atomRank: 1)
!5736 = !DILocation(line: 1793, scope: !5566, atomGroup: 40, atomRank: 2)
!5737 = !DILocation(line: 1793, column: 38, scope: !5728, atomGroup: 43, atomRank: 1)
!5738 = !DILocation(line: 1793, scope: !5566, atomGroup: 380, atomRank: 2)
!5739 = !DILocation(line: 1793, column: 38, scope: !5728, atomGroup: 381, atomRank: 1)
!5740 = !DILocation(line: 1793, column: 16, scope: !5728, atomGroup: 382, atomRank: 1)
!5741 = !DILocation(line: 1793, column: 5, scope: !5566, atomGroup: 383, atomRank: 1)
!5742 = distinct !{!5742, !5730, !5743}
!5743 = !DILocation(line: 1793, column: 47, scope: !5566)
!5744 = !DILocation(line: 1794, column: 1, scope: !5566)
!5745 = !DILocation(line: 1794, column: 1, scope: !5566, atomGroup: 46, atomRank: 1)
!5746 = !DISubprogram(name: "strstr", scope: !2, file: !2, line: 1774, type: !5747, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!5747 = !DISubroutineType(types: !5748)
!5748 = !{!64}
