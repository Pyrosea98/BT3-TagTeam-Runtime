; ModuleID = '/tmp/bt3/src/menu/menu_s_b.c'
source_filename = "/tmp/bt3/src/menu/menu_s_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.SurvCourse = type { i32, i32, i32, i32, i32, i32, [50 x i32] }
%struct.SurvOpp = type { i32, i32, i32, i32, [7 x i32] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.MTextBox = type { [140 x i8] }
%struct.SSaveSurv = type { i32, i32, i8, i8, i8, i8 }
%struct.MFlash = type { i32, i32, i32, i32, i32, [6 x i32] }
%struct.Mission100View = type { i32, i32, i32, i32, i32, i32, i32, i32, [5 x i32], [5 x i32], [5 x i32], [5 x i32], i32, i32, [3 x i32], [1800 x i8], [5 x [160 x i8]], [192 x i8], [192 x i8] }

@gSurvSel = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gProgress = external local_unnamed_addr global i32, align 4
@gMenuArc3 = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [14 x i8] c"mc_guide_17go\00", align 1, !dbg !79
@.str.1 = private unnamed_addr constant [18 x i8] c"mc_guide_17go_eye\00", align 1, !dbg !86
@.str.2 = private unnamed_addr constant [20 x i8] c"mc_guide_17go_mouth\00", align 1, !dbg !91
@.str.3 = private unnamed_addr constant [20 x i8] c"mc_window_plate%02d\00", align 1, !dbg !96
@.str.4 = private unnamed_addr constant [18 x i8] c"mc_window_text1_0\00", align 1, !dbg !98
@gSaveData = external local_unnamed_addr global i32, align 4
@.str.5 = private unnamed_addr constant [12 x i8] c"mc_rankmoji\00", align 1, !dbg !100
@.str.6 = private unnamed_addr constant [8 x i8] c"mc_rank\00", align 1, !dbg !105
@.str.7 = private unnamed_addr constant [17 x i8] c"mc_missionkari01\00", align 1, !dbg !110
@.str.8 = private unnamed_addr constant [19 x i8] c"mc_mission_plate01\00", align 1, !dbg !115
@.str.9 = private unnamed_addr constant [21 x i8] c"mc_misson_plate_text\00", align 1, !dbg !120
@.str.10 = private unnamed_addr constant [17 x i8] c"mc_gekiha_text01\00", align 1, !dbg !125
@.str.11 = private unnamed_addr constant [19 x i8] c"mc_gekiha_suji%02d\00", align 1, !dbg !127
@.str.12 = private unnamed_addr constant [17 x i8] c"mc_time_suji%02d\00", align 1, !dbg !129
@.str.13 = private unnamed_addr constant [15 x i8] c"mc_time_text02\00", align 1, !dbg !131
@.str.14 = private unnamed_addr constant [18 x i8] c"mc_score_suji%02d\00", align 1, !dbg !136
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.15 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !138
@.str.16 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !140
@.str.17 = private unnamed_addr constant [12 x i8] c"fl_rank_out\00", align 1, !dbg !145
@.str.18 = private unnamed_addr constant [20 x i8] c"fl_survival_%02d_in\00", align 1, !dbg !147
@.str.19 = private unnamed_addr constant [24 x i8] c"fl_furvival_menu_cancel\00", align 1, !dbg !149
@.str.20 = private unnamed_addr constant [11 x i8] c"fl_rank_in\00", align 1, !dbg !154
@.str.21 = private unnamed_addr constant [24 x i8] c"fl_survival_%02d_cansel\00", align 1, !dbg !159

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvSel_SetupBattle() local_unnamed_addr #0 !dbg !227 {
  %1 = alloca [8 x i16], align 16, !DIAssignID !250
    #dbg_assign(i1 poison, !231, !DIExpression(), !250, ptr %1, !DIExpression(), !251)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !252
  %2 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !253
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 740, !dbg !254
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !254
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 756, !dbg !255
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !256
  %7 = getelementptr inbounds %struct.SurvCourse, ptr addrspace(271) %4, i32 %6, !dbg !257
    #dbg_value(ptr addrspace(271) %7, !233, !DIExpression(), !251)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !258
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !258
  %10 = icmp ne i32 %9, 0, !dbg !259
  %11 = zext i1 %10 to i32, !dbg !260
    #dbg_value(i32 %11, !234, !DIExpression(), !251)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !261
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !261
  %14 = icmp ne i32 %13, 0, !dbg !262
  %15 = zext i1 %14 to i32, !dbg !263
    #dbg_value(i32 %15, !235, !DIExpression(), !251)
  %16 = load i32, ptr addrspace(271) %7, align 4, !dbg !264
    #dbg_value(i32 %16, !236, !DIExpression(), !251)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !265
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !266
    #dbg_value(i32 %18, !237, !DIExpression(), !251)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !267
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !268
    #dbg_value(i32 %20, !238, !DIExpression(), !251)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !269
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !270
    #dbg_value(i32 %22, !239, !DIExpression(), !251)
  %23 = icmp eq i32 %16, 998, !dbg !271
  br i1 %23, label %24, label %26, !dbg !273

24:                                               ; preds = %0
  %25 = tail call i32 @Rand_Range(i32 noundef 8) #5, !dbg !274
    #dbg_value(i32 %25, !236, !DIExpression(), !251)
  br label %26, !dbg !276

26:                                               ; preds = %24, %0
  %27 = phi i32 [ %25, %24 ], [ %16, %0 ], !dbg !251
    #dbg_value(i32 %27, !236, !DIExpression(), !251)
  %28 = icmp eq i32 %20, 998, !dbg !277
  br i1 %28, label %29, label %31, !dbg !279

29:                                               ; preds = %26
  %30 = tail call i32 @Rand_Range(i32 noundef 35) #5, !dbg !280
    #dbg_value(i32 %30, !238, !DIExpression(), !251)
  br label %31, !dbg !282

31:                                               ; preds = %29, %26
  %32 = phi i32 [ %30, %29 ], [ %20, %26 ], !dbg !251
    #dbg_value(i32 %32, !238, !DIExpression(), !251)
  %33 = icmp eq i32 %22, 998, !dbg !283
  %34 = select i1 %33, i32 24, i32 %22, !dbg !285
    #dbg_value(i32 %34, !239, !DIExpression(), !251)
  tail call void @Battle_ClearWork() #5, !dbg !286
  tail call void @BattleSetup_SetRule(i32 noundef 0, i32 noundef 3, i32 noundef %34, i32 noundef %18, i32 noundef %27, i32 noundef %32, i32 noundef %11) #5, !dbg !287
  tail call void @BattleSetup_SetSide(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 1, i32 noundef 1, i32 noundef 1, i32 noundef 0, ptr noundef null) #5, !dbg !288
  tail call void @BattleSetup_SetSide(i32 noundef 1, i32 noundef 2, i32 noundef 1, i32 noundef 1, i32 noundef %15, i32 noundef 1, i32 noundef 0, ptr noundef null) #5, !dbg !289
  tail call void @BattleSetup_SetMember(i32 noundef 1, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 0, float noundef 1.000000e+02, ptr noundef null) #5, !dbg !290
    #dbg_value(i32 0, !240, !DIExpression(), !251)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24
  %36 = getelementptr inbounds nuw i8, ptr %1, i64 14
  br label %37, !dbg !291

37:                                               ; preds = %31, %127
  %38 = phi i32 [ 0, %31 ], [ %138, %127 ]
    #dbg_value(i32 %38, !240, !DIExpression(), !251)
  %39 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !292
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 748, !dbg !293
  %41 = load ptr addrspace(271), ptr addrspace(271) %40, align 4, !dbg !293
  %42 = getelementptr inbounds nuw i32, ptr addrspace(271) %35, i32 %38, !dbg !294
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !294
  %44 = getelementptr inbounds %struct.SurvOpp, ptr addrspace(271) %41, i32 %43, !dbg !295
    #dbg_value(ptr addrspace(271) %44, !241, !DIExpression(), !296)
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !297
    #dbg_value(i32 %45, !244, !DIExpression(), !296)
  %46 = icmp eq i32 %45, 998, !dbg !298
  br i1 %46, label %47, label %53, !dbg !299

47:                                               ; preds = %37
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 744, !dbg !300
  %49 = load ptr addrspace(271), ptr addrspace(271) %48, align 4, !dbg !300
  %50 = call i32 @Rand_Range(i32 noundef 102) #5, !dbg !301
  %51 = getelementptr inbounds nuw i32, ptr addrspace(271) %49, i32 %50, !dbg !302
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !302
  br label %53, !dbg !303

53:                                               ; preds = %37, %47
  %54 = phi i32 [ %52, %47 ], [ %45, %37 ], !dbg !304
    #dbg_value(i32 %54, !244, !DIExpression(), !296)
  %55 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 16) #5, !dbg !305
    #dbg_value(i32 0, !245, !DIExpression(), !296)
    #dbg_value(i32 0, !246, !DIExpression(), !296)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 16
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !306
    #dbg_value(i32 %57, !247, !DIExpression(), !307)
  %58 = icmp eq i32 %57, 999, !dbg !308
  br i1 %58, label %62, label %59, !dbg !310

59:                                               ; preds = %53
  %60 = trunc i32 %57 to i16, !dbg !311
  %61 = add i16 %60, 1, !dbg !311
    #dbg_value(i32 1, !245, !DIExpression(), !296)
  store i16 %61, ptr %1, align 16, !dbg !313
  br label %62, !dbg !314

62:                                               ; preds = %59, %53
  %63 = phi i32 [ 1, %59 ], [ 0, %53 ], !dbg !296
    #dbg_value(i32 %63, !245, !DIExpression(), !296)
    #dbg_value(i32 1, !246, !DIExpression(), !296)
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 20, !dbg !315
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !316
    #dbg_value(i32 %65, !247, !DIExpression(), !307)
  %66 = icmp eq i32 %65, 999, !dbg !317
  br i1 %66, label %73, label %67, !dbg !318

67:                                               ; preds = %62
  %68 = trunc i32 %65 to i16, !dbg !319
  %69 = add i16 %68, 1, !dbg !319
  %70 = add nuw nsw i32 %63, 1, !dbg !320
    #dbg_value(i32 %70, !245, !DIExpression(), !296)
  %71 = zext nneg i32 %63 to i64, !dbg !321
  %72 = getelementptr inbounds nuw i16, ptr %1, i64 %71, !dbg !321
  store i16 %69, ptr %72, align 2, !dbg !322
  br label %73, !dbg !314

73:                                               ; preds = %67, %62
  %74 = phi i32 [ %70, %67 ], [ %63, %62 ], !dbg !296
    #dbg_value(i32 %74, !245, !DIExpression(), !296)
    #dbg_value(i32 2, !246, !DIExpression(), !296)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 24, !dbg !315
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !323
    #dbg_value(i32 %76, !247, !DIExpression(), !307)
  %77 = icmp eq i32 %76, 999, !dbg !324
  br i1 %77, label %84, label %78, !dbg !325

78:                                               ; preds = %73
  %79 = trunc i32 %76 to i16, !dbg !326
  %80 = add i16 %79, 1, !dbg !326
  %81 = add nuw nsw i32 %74, 1, !dbg !327
    #dbg_value(i32 %81, !245, !DIExpression(), !296)
  %82 = zext nneg i32 %74 to i64, !dbg !321
  %83 = getelementptr inbounds nuw i16, ptr %1, i64 %82, !dbg !321
  store i16 %80, ptr %83, align 2, !dbg !328
  br label %84, !dbg !314

84:                                               ; preds = %78, %73
  %85 = phi i32 [ %81, %78 ], [ %74, %73 ], !dbg !296
    #dbg_value(i32 %85, !245, !DIExpression(), !296)
    #dbg_value(i32 3, !246, !DIExpression(), !296)
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 28, !dbg !315
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !329
    #dbg_value(i32 %87, !247, !DIExpression(), !307)
  %88 = icmp eq i32 %87, 999, !dbg !330
  br i1 %88, label %95, label %89, !dbg !331

89:                                               ; preds = %84
  %90 = trunc i32 %87 to i16, !dbg !332
  %91 = add i16 %90, 1, !dbg !332
  %92 = add nuw nsw i32 %85, 1, !dbg !333
    #dbg_value(i32 %92, !245, !DIExpression(), !296)
  %93 = zext nneg i32 %85 to i64, !dbg !321
  %94 = getelementptr inbounds nuw i16, ptr %1, i64 %93, !dbg !321
  store i16 %91, ptr %94, align 2, !dbg !334
  br label %95, !dbg !314

95:                                               ; preds = %89, %84
  %96 = phi i32 [ %92, %89 ], [ %85, %84 ], !dbg !296
    #dbg_value(i32 %96, !245, !DIExpression(), !296)
    #dbg_value(i32 4, !246, !DIExpression(), !296)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 32, !dbg !315
  %98 = load i32, ptr addrspace(271) %97, align 4, !dbg !335
    #dbg_value(i32 %98, !247, !DIExpression(), !307)
  %99 = icmp eq i32 %98, 999, !dbg !336
  br i1 %99, label %106, label %100, !dbg !337

100:                                              ; preds = %95
  %101 = trunc i32 %98 to i16, !dbg !338
  %102 = add i16 %101, 1, !dbg !338
  %103 = add nuw nsw i32 %96, 1, !dbg !339
    #dbg_value(i32 %103, !245, !DIExpression(), !296)
  %104 = zext nneg i32 %96 to i64, !dbg !321
  %105 = getelementptr inbounds nuw i16, ptr %1, i64 %104, !dbg !321
  store i16 %102, ptr %105, align 2, !dbg !340
  br label %106, !dbg !314

106:                                              ; preds = %100, %95
  %107 = phi i32 [ %103, %100 ], [ %96, %95 ], !dbg !296
    #dbg_value(i32 %107, !245, !DIExpression(), !296)
    #dbg_value(i32 5, !246, !DIExpression(), !296)
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 36, !dbg !315
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !341
    #dbg_value(i32 %109, !247, !DIExpression(), !307)
  %110 = icmp eq i32 %109, 999, !dbg !342
  br i1 %110, label %117, label %111, !dbg !343

111:                                              ; preds = %106
  %112 = trunc i32 %109 to i16, !dbg !344
  %113 = add i16 %112, 1, !dbg !344
  %114 = add nuw nsw i32 %107, 1, !dbg !345
    #dbg_value(i32 %114, !245, !DIExpression(), !296)
  %115 = zext nneg i32 %107 to i64, !dbg !321
  %116 = getelementptr inbounds nuw i16, ptr %1, i64 %115, !dbg !321
  store i16 %113, ptr %116, align 2, !dbg !346
  br label %117, !dbg !314

117:                                              ; preds = %111, %106
  %118 = phi i32 [ %114, %111 ], [ %107, %106 ], !dbg !296
    #dbg_value(i32 %118, !245, !DIExpression(), !296)
    #dbg_value(i32 6, !246, !DIExpression(), !296)
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 40, !dbg !315
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !347
    #dbg_value(i32 %120, !247, !DIExpression(), !307)
  %121 = icmp eq i32 %120, 999, !dbg !348
  br i1 %121, label %127, label %122, !dbg !349

122:                                              ; preds = %117
  %123 = trunc i32 %120 to i16, !dbg !350
  %124 = add i16 %123, 1, !dbg !350
    #dbg_value(i32 %118, !245, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !296)
  %125 = zext nneg i32 %118 to i64, !dbg !321
  %126 = getelementptr inbounds nuw i16, ptr %1, i64 %125, !dbg !321
  store i16 %124, ptr %126, align 2, !dbg !351
  br label %127, !dbg !314

127:                                              ; preds = %122, %117
    #dbg_value(i32 poison, !245, !DIExpression(), !296)
    #dbg_value(i32 7, !246, !DIExpression(), !296)
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 12, !dbg !352
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !352
  %130 = icmp eq i32 %129, 999, !dbg !354
  %131 = trunc i32 %129 to i16, !dbg !355
  %132 = add i16 %131, 1, !dbg !355
  %133 = select i1 %130, i16 0, i16 %132, !dbg !355
  store i16 %133, ptr %36, align 2, !dbg !356, !DIAssignID !357
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 4, !dbg !358
  %135 = load i32, ptr addrspace(271) %134, align 4, !dbg !358
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 8, !dbg !359
  %137 = load i32, ptr addrspace(271) %136, align 4, !dbg !359
  call void @BattleSetup_SetPoolMember(i32 noundef 50, i32 noundef %38, i32 noundef %54, i32 noundef %135, i32 noundef 0, i32 noundef %137, float noundef 1.000000e+02, ptr noundef nonnull %1) #5, !dbg !360
  %138 = add nuw nsw i32 %38, 1, !dbg !361
    #dbg_value(i32 %138, !240, !DIExpression(), !251)
  %139 = icmp eq i32 %138, 50, !dbg !362
  br i1 %139, label %140, label %37, !dbg !363, !llvm.loop !364

140:                                              ; preds = %127
  %141 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !367
  %142 = getelementptr inbounds nuw i8, ptr addrspace(271) %141, i32 1604, !dbg !368
  store i32 1, ptr addrspace(271) %142, align 4, !dbg !369
  %143 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !370
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 1608, !dbg !371
  store i32 0, ptr addrspace(271) %144, align 4, !dbg !372
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !373
  ret void, !dbg !374
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !375 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !378 dso_local void @Battle_ClearWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !379 dso_local void @BattleSetup_SetRule(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !382 dso_local void @BattleSetup_SetSide(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !386 dso_local void @BattleSetup_SetMember(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !391 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !394 dso_local void @BattleSetup_SetPoolMember(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvSel_Init(i32 noundef %0) local_unnamed_addr #0 !dbg !395 {
  %2 = alloca ptr addrspace(271), align 4, !DIAssignID !402
    #dbg_assign(i1 poison, !400, !DIExpression(), !402, ptr %2, !DIExpression(), !403)
    #dbg_value(i32 %0, !399, !DIExpression(), !403)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !404
    #dbg_assign(ptr addrspace(271) null, !400, !DIExpression(), !405, ptr %2, !DIExpression(), !403)
  %3 = tail call ptr @Heap_Alloc(i32 noundef 812, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !406
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !407
  store ptr addrspace(271) %4, ptr @gSurvSel, align 4, !dbg !408
  %5 = tail call ptr @memset(ptr noundef %3, i32 noundef 0, i32 noundef 812) #5, !dbg !409
  %6 = load ptr addrspace(271), ptr @gMenuArc3, align 4, !dbg !410
  %7 = getelementptr inbounds i32, ptr addrspace(271) %6, i32 %0, !dbg !411
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !411
  %9 = and i32 %8, -4, !dbg !412
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 %9, !dbg !413
  %11 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !414
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !415
  %12 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !416
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !417
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !416
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #5, !dbg !418
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !419
  %17 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !420
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !421
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !422
  %19 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !423
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !424
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !424
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 48, !dbg !425
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !425
  %24 = and i32 %23, -4, !dbg !426
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !427
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 740, !dbg !428
  store ptr addrspace(271) %25, ptr addrspace(271) %26, align 4, !dbg !429
  %27 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !430
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !431
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !431
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 56, !dbg !432
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !432
  %32 = and i32 %31, -4, !dbg !433
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 %32, !dbg !434
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 744, !dbg !435
  store ptr addrspace(271) %33, ptr addrspace(271) %34, align 4, !dbg !436
  %35 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !437
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !438
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !438
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 52, !dbg !439
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !439
  %40 = and i32 %39, -4, !dbg !440
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 %40, !dbg !441
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 748, !dbg !442
  store ptr addrspace(271) %41, ptr addrspace(271) %42, align 4, !dbg !443
  %43 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !444
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 4, !dbg !445
  %45 = load ptr addrspace(271), ptr addrspace(271) %44, align 4, !dbg !445
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 16, !dbg !446
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !446
  %48 = and i32 %47, -4, !dbg !447
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 %48, !dbg !448
  store ptr addrspace(271) %49, ptr %2, align 4, !dbg !449, !DIAssignID !450
    #dbg_assign(ptr addrspace(271) %49, !400, !DIExpression(), !450, ptr %2, !DIExpression(), !403)
  %50 = addrspacecast ptr addrspace(271) %49 to ptr, !dbg !451
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %50, ptr noundef %50) #5, !dbg !452
  %51 = load ptr addrspace(271), ptr %2, align 4, !dbg !453
  %52 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !454
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 620, !dbg !455
  store ptr addrspace(271) %51, ptr addrspace(271) %53, align 4, !dbg !456
  %54 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !457
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 4, !dbg !458
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !458
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 20, !dbg !459
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !459
  %59 = and i32 %58, -4, !dbg !460
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 %59, !dbg !461
  store ptr addrspace(271) %60, ptr %2, align 4, !dbg !462, !DIAssignID !463
    #dbg_assign(ptr addrspace(271) %60, !400, !DIExpression(), !463, ptr %2, !DIExpression(), !403)
  %61 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !464
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %61, ptr noundef %61) #5, !dbg !465
  %62 = load ptr addrspace(271), ptr %2, align 4, !dbg !466
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %62, i32 16, !dbg !467
  %64 = load ptr addrspace(271), ptr addrspace(271) %63, align 4, !dbg !467
  %65 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !468
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 716, !dbg !468
  store ptr addrspace(271) %64, ptr addrspace(271) %66, align 4, !dbg !469
  %67 = load ptr addrspace(271), ptr %2, align 4, !dbg !470
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 16, !dbg !471
  %69 = load ptr addrspace(271), ptr addrspace(271) %68, align 4, !dbg !471
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 64, !dbg !472
  %71 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !473
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 720, !dbg !473
  store ptr addrspace(271) %70, ptr addrspace(271) %72, align 4, !dbg !474
  %73 = load ptr addrspace(271), ptr %2, align 4, !dbg !475
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 16, !dbg !476
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !476
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 192, !dbg !477
  %77 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !478
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 724, !dbg !478
  store ptr addrspace(271) %76, ptr addrspace(271) %78, align 4, !dbg !479
  %79 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !480
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 4, !dbg !481
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !481
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 12, !dbg !482
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !482
  %84 = and i32 %83, -4, !dbg !483
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 %84, !dbg !484
  store ptr addrspace(271) %85, ptr %2, align 4, !dbg !485, !DIAssignID !486
    #dbg_assign(ptr addrspace(271) %85, !400, !DIExpression(), !486, ptr %2, !DIExpression(), !403)
  %86 = addrspacecast ptr addrspace(271) %85 to ptr, !dbg !487
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %86, ptr noundef %86) #5, !dbg !488
  %87 = load ptr addrspace(271), ptr %2, align 4, !dbg !489
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 16, !dbg !490
  %89 = load ptr addrspace(271), ptr addrspace(271) %88, align 4, !dbg !490
  %90 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !491
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 624, !dbg !492
  store ptr addrspace(271) %89, ptr addrspace(271) %91, align 4, !dbg !493
  %92 = load ptr addrspace(271), ptr %2, align 4, !dbg !494
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 16, !dbg !495
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !495
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 64, !dbg !496
  %96 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !497
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 628, !dbg !497
  store ptr addrspace(271) %95, ptr addrspace(271) %97, align 4, !dbg !498
  %98 = load ptr addrspace(271), ptr %2, align 4, !dbg !499
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 16, !dbg !500
  %100 = load ptr addrspace(271), ptr addrspace(271) %99, align 4, !dbg !500
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 320, !dbg !501
  %102 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !502
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 680, !dbg !502
  store ptr addrspace(271) %101, ptr addrspace(271) %103, align 4, !dbg !503
  %104 = load ptr addrspace(271), ptr %2, align 4, !dbg !504
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 16, !dbg !505
  %106 = load ptr addrspace(271), ptr addrspace(271) %105, align 4, !dbg !505
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 384, !dbg !506
  %108 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !507
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 676, !dbg !507
  store ptr addrspace(271) %107, ptr addrspace(271) %109, align 4, !dbg !508
  %110 = load ptr addrspace(271), ptr %2, align 4, !dbg !509
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 16, !dbg !510
  %112 = load ptr addrspace(271), ptr addrspace(271) %111, align 4, !dbg !510
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 448, !dbg !511
  %114 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !512
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 684, !dbg !512
  store ptr addrspace(271) %113, ptr addrspace(271) %115, align 4, !dbg !513
  %116 = load ptr addrspace(271), ptr %2, align 4, !dbg !514
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 16, !dbg !515
  %118 = load ptr addrspace(271), ptr addrspace(271) %117, align 4, !dbg !515
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 512, !dbg !516
  %120 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !517
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 708, !dbg !517
  store ptr addrspace(271) %119, ptr addrspace(271) %121, align 4, !dbg !518
  %122 = load ptr addrspace(271), ptr %2, align 4, !dbg !519
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 16, !dbg !520
  %124 = load ptr addrspace(271), ptr addrspace(271) %123, align 4, !dbg !520
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 640, !dbg !521
  %126 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !522
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 704, !dbg !522
  store ptr addrspace(271) %125, ptr addrspace(271) %127, align 4, !dbg !523
  %128 = load ptr addrspace(271), ptr %2, align 4, !dbg !524
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 16, !dbg !525
  %130 = load ptr addrspace(271), ptr addrspace(271) %129, align 4, !dbg !525
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 704, !dbg !526
  %132 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !527
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 656, !dbg !527
  store ptr addrspace(271) %131, ptr addrspace(271) %133, align 4, !dbg !528
  %134 = load ptr addrspace(271), ptr %2, align 4, !dbg !529
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 16, !dbg !530
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !530
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 768, !dbg !531
  %138 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !532
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 712, !dbg !532
  store ptr addrspace(271) %137, ptr addrspace(271) %139, align 4, !dbg !533
  %140 = load ptr addrspace(271), ptr %2, align 4, !dbg !534
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 16, !dbg !535
  %142 = load ptr addrspace(271), ptr addrspace(271) %141, align 4, !dbg !535
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 832, !dbg !536
  %144 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !537
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 688, !dbg !537
  store ptr addrspace(271) %143, ptr addrspace(271) %145, align 4, !dbg !538
  %146 = load ptr addrspace(271), ptr %2, align 4, !dbg !539
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 16, !dbg !540
  %148 = load ptr addrspace(271), ptr addrspace(271) %147, align 4, !dbg !540
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 896, !dbg !541
  %150 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !542
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 636, !dbg !542
  store ptr addrspace(271) %149, ptr addrspace(271) %151, align 4, !dbg !543
  %152 = load ptr addrspace(271), ptr %2, align 4, !dbg !544
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 16, !dbg !545
  %154 = load ptr addrspace(271), ptr addrspace(271) %153, align 4, !dbg !545
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 960, !dbg !546
  %156 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !547
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 632, !dbg !547
  store ptr addrspace(271) %155, ptr addrspace(271) %157, align 4, !dbg !548
  %158 = load ptr addrspace(271), ptr %2, align 4, !dbg !549
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 16, !dbg !550
  %160 = load ptr addrspace(271), ptr addrspace(271) %159, align 4, !dbg !550
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 1024, !dbg !551
  %162 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !552
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 700, !dbg !552
  store ptr addrspace(271) %161, ptr addrspace(271) %163, align 4, !dbg !553
  %164 = load ptr addrspace(271), ptr %2, align 4, !dbg !554
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 16, !dbg !555
  %166 = load ptr addrspace(271), ptr addrspace(271) %165, align 4, !dbg !555
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 1088, !dbg !556
  %168 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !557
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 696, !dbg !557
  store ptr addrspace(271) %167, ptr addrspace(271) %169, align 4, !dbg !558
  %170 = load ptr addrspace(271), ptr %2, align 4, !dbg !559
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 16, !dbg !560
  %172 = load ptr addrspace(271), ptr addrspace(271) %171, align 4, !dbg !560
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 1152, !dbg !561
  %174 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !562
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 640, !dbg !562
  store ptr addrspace(271) %173, ptr addrspace(271) %175, align 4, !dbg !563
  %176 = load ptr addrspace(271), ptr %2, align 4, !dbg !564
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 16, !dbg !565
  %178 = load ptr addrspace(271), ptr addrspace(271) %177, align 4, !dbg !565
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 1216, !dbg !566
  %180 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !567
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 644, !dbg !567
  store ptr addrspace(271) %179, ptr addrspace(271) %181, align 4, !dbg !568
  %182 = load ptr addrspace(271), ptr %2, align 4, !dbg !569
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 16, !dbg !570
  %184 = load ptr addrspace(271), ptr addrspace(271) %183, align 4, !dbg !570
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 1280, !dbg !571
  %186 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !572
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 652, !dbg !572
  store ptr addrspace(271) %185, ptr addrspace(271) %187, align 4, !dbg !573
  %188 = load ptr addrspace(271), ptr %2, align 4, !dbg !574
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 16, !dbg !575
  %190 = load ptr addrspace(271), ptr addrspace(271) %189, align 4, !dbg !575
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 1344, !dbg !576
  %192 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !577
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 672, !dbg !577
  store ptr addrspace(271) %191, ptr addrspace(271) %193, align 4, !dbg !578
  %194 = load ptr addrspace(271), ptr %2, align 4, !dbg !579
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 16, !dbg !580
  %196 = load ptr addrspace(271), ptr addrspace(271) %195, align 4, !dbg !580
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 1408, !dbg !581
  %198 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !582
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 668, !dbg !582
  store ptr addrspace(271) %197, ptr addrspace(271) %199, align 4, !dbg !583
  %200 = load ptr addrspace(271), ptr %2, align 4, !dbg !584
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 16, !dbg !585
  %202 = load ptr addrspace(271), ptr addrspace(271) %201, align 4, !dbg !585
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 1472, !dbg !586
  %204 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !587
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 648, !dbg !587
  store ptr addrspace(271) %203, ptr addrspace(271) %205, align 4, !dbg !588
  %206 = load ptr addrspace(271), ptr %2, align 4, !dbg !589
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 16, !dbg !590
  %208 = load ptr addrspace(271), ptr addrspace(271) %207, align 4, !dbg !590
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 1600, !dbg !591
  %210 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !592
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 728, !dbg !592
  store ptr addrspace(271) %209, ptr addrspace(271) %211, align 4, !dbg !593
  %212 = load ptr addrspace(271), ptr %2, align 4, !dbg !594
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 16, !dbg !595
  %214 = load ptr addrspace(271), ptr addrspace(271) %213, align 4, !dbg !595
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 1664, !dbg !596
  %216 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !597
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 732, !dbg !597
  store ptr addrspace(271) %215, ptr addrspace(271) %217, align 4, !dbg !598
  %218 = load ptr addrspace(271), ptr %2, align 4, !dbg !599
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 16, !dbg !600
  %220 = load ptr addrspace(271), ptr addrspace(271) %219, align 4, !dbg !600
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 1728, !dbg !601
  %222 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !602
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 736, !dbg !602
  store ptr addrspace(271) %221, ptr addrspace(271) %223, align 4, !dbg !603
  %224 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !604
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 660, !dbg !604
  store ptr addrspace(271) null, ptr addrspace(271) %225, align 4, !dbg !605
  %226 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !606
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 664, !dbg !606
  store ptr addrspace(271) null, ptr addrspace(271) %227, align 4, !dbg !607
  %228 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !608
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 692, !dbg !608
  store ptr addrspace(271) null, ptr addrspace(271) %229, align 4, !dbg !609
  %230 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !610
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 576, !dbg !611
  %232 = addrspacecast ptr addrspace(271) %231 to ptr, !dbg !612
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 4, !dbg !613
  %234 = load ptr addrspace(271), ptr addrspace(271) %233, align 4, !dbg !613
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 8, !dbg !614
  %236 = load i32, ptr addrspace(271) %235, align 4, !dbg !614
  %237 = and i32 %236, -4, !dbg !615
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 %237, !dbg !616
  %239 = addrspacecast ptr addrspace(271) %238 to ptr, !dbg !617
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 624, !dbg !618
  %241 = addrspacecast ptr addrspace(271) %240 to ptr, !dbg !619
  call void @Flash_Create(ptr noundef %232, ptr noundef %239, ptr noundef %241) #5, !dbg !620
  %242 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !621
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 576, !dbg !622
  %244 = addrspacecast ptr addrspace(271) %243 to ptr, !dbg !623
  call void @Flash_Play(ptr noundef %244, i32 noundef 1) #5, !dbg !624
  %245 = call i32 @Rand_Libc() #5, !dbg !625
  %246 = srem i32 %245, 32, !dbg !626
  %247 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !627
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 800, !dbg !628
  store i32 %246, ptr addrspace(271) %248, align 4, !dbg !629
  %249 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !630
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 4, !dbg !631
  %251 = load ptr addrspace(271), ptr addrspace(271) %250, align 4, !dbg !631
  %252 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 36, !dbg !632
  %253 = load i32, ptr addrspace(271) %252, align 4, !dbg !632
  %254 = and i32 %253, -4, !dbg !633
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %251, i32 %254, !dbg !634
  store ptr addrspace(271) %255, ptr %2, align 4, !dbg !635, !DIAssignID !636
    #dbg_assign(ptr addrspace(271) %255, !400, !DIExpression(), !636, ptr %2, !DIExpression(), !403)
  %256 = addrspacecast ptr addrspace(271) %255 to ptr, !dbg !637
  call void @Res_RelocateOffsets(ptr noundef nonnull %2, ptr noundef %256, ptr noundef %256) #5, !dbg !638
  %257 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !639
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 4, !dbg !640
  %259 = load ptr addrspace(271), ptr addrspace(271) %258, align 4, !dbg !640
  %260 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 28, !dbg !641
  %261 = load i32, ptr addrspace(271) %260, align 4, !dbg !641
  %262 = and i32 %261, -4, !dbg !642
  %263 = getelementptr inbounds nuw i8, ptr addrspace(271) %259, i32 %262, !dbg !643
  %264 = addrspacecast ptr addrspace(271) %263 to ptr, !dbg !644
  %265 = load ptr addrspace(271), ptr %2, align 4, !dbg !645
  %266 = addrspacecast ptr addrspace(271) %265 to ptr, !dbg !645
  call void @IconWin_Init(ptr noundef %264, ptr noundef %266) #5, !dbg !646
  call void @IconWin_Open() #5, !dbg !647
  %267 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !648
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 4, !dbg !649
  %269 = load ptr addrspace(271), ptr addrspace(271) %268, align 4, !dbg !649
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 72, !dbg !650
  %271 = load i32, ptr addrspace(271) %270, align 4, !dbg !650
  %272 = and i32 %271, -4, !dbg !651
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 %272, !dbg !652
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 8, !dbg !653
  store ptr addrspace(271) %273, ptr addrspace(271) %274, align 4, !dbg !654
  %275 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !655
  %276 = getelementptr inbounds nuw i8, ptr addrspace(271) %275, i32 4, !dbg !656
  %277 = load ptr addrspace(271), ptr addrspace(271) %276, align 4, !dbg !656
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 68, !dbg !657
  %279 = load i32, ptr addrspace(271) %278, align 4, !dbg !657
  %280 = and i32 %279, -4, !dbg !658
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %277, i32 %280, !dbg !659
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %275, i32 12, !dbg !660
  store ptr addrspace(271) %281, ptr addrspace(271) %282, align 4, !dbg !661
    #dbg_value(i32 0, !401, !DIExpression(), !403)
    #dbg_value(i32 0, !401, !DIExpression(), !403)
  %283 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !662
  %284 = getelementptr inbounds nuw i8, ptr addrspace(271) %283, i32 16, !dbg !665
  %285 = addrspacecast ptr addrspace(271) %284 to ptr, !dbg !666
  %286 = getelementptr inbounds nuw i8, ptr addrspace(271) %283, i32 8, !dbg !667
  %287 = load ptr addrspace(271), ptr addrspace(271) %286, align 4, !dbg !667
  %288 = addrspacecast ptr addrspace(271) %287 to ptr, !dbg !668
  call void @TextBox_Init(ptr noundef %285, ptr noundef %288, i32 noundef 0) #5, !dbg !669
  %289 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !670
  %290 = getelementptr inbounds nuw i8, ptr addrspace(271) %289, i32 16, !dbg !671
  %291 = addrspacecast ptr addrspace(271) %290 to ptr, !dbg !672
  call void @TextBox_SetUnk50(ptr noundef %291, i32 noundef 0) #5, !dbg !673
    #dbg_value(i32 1, !401, !DIExpression(), !403)
  %292 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !662
  %293 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 156, !dbg !662
  %294 = addrspacecast ptr addrspace(271) %293 to ptr, !dbg !666
  %295 = getelementptr inbounds nuw i8, ptr addrspace(271) %292, i32 8, !dbg !667
  %296 = load ptr addrspace(271), ptr addrspace(271) %295, align 4, !dbg !667
  %297 = addrspacecast ptr addrspace(271) %296 to ptr, !dbg !668
  call void @TextBox_Init(ptr noundef %294, ptr noundef %297, i32 noundef 0) #5, !dbg !669
  %298 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !670
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %298, i32 156, !dbg !670
  %300 = addrspacecast ptr addrspace(271) %299 to ptr, !dbg !672
  call void @TextBox_SetUnk50(ptr noundef %300, i32 noundef 0) #5, !dbg !673
    #dbg_value(i32 2, !401, !DIExpression(), !403)
  %301 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !662
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %301, i32 296, !dbg !662
  %303 = addrspacecast ptr addrspace(271) %302 to ptr, !dbg !666
  %304 = getelementptr inbounds nuw i8, ptr addrspace(271) %301, i32 8, !dbg !667
  %305 = load ptr addrspace(271), ptr addrspace(271) %304, align 4, !dbg !667
  %306 = addrspacecast ptr addrspace(271) %305 to ptr, !dbg !668
  call void @TextBox_Init(ptr noundef %303, ptr noundef %306, i32 noundef 0) #5, !dbg !669
  %307 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !670
  %308 = getelementptr inbounds nuw i8, ptr addrspace(271) %307, i32 296, !dbg !670
  %309 = addrspacecast ptr addrspace(271) %308 to ptr, !dbg !672
  call void @TextBox_SetUnk50(ptr noundef %309, i32 noundef 0) #5, !dbg !673
    #dbg_value(i32 3, !401, !DIExpression(), !403)
  %310 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !662
  %311 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 436, !dbg !662
  %312 = addrspacecast ptr addrspace(271) %311 to ptr, !dbg !666
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %310, i32 8, !dbg !667
  %314 = load ptr addrspace(271), ptr addrspace(271) %313, align 4, !dbg !667
  %315 = addrspacecast ptr addrspace(271) %314 to ptr, !dbg !668
  call void @TextBox_Init(ptr noundef %312, ptr noundef %315, i32 noundef 0) #5, !dbg !669
  %316 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !670
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %316, i32 436, !dbg !670
  %318 = addrspacecast ptr addrspace(271) %317 to ptr, !dbg !672
  call void @TextBox_SetUnk50(ptr noundef %318, i32 noundef 0) #5, !dbg !673
    #dbg_value(i32 4, !401, !DIExpression(), !403)
  %319 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !674
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %319, i32 792, !dbg !675
  store i32 -1, ptr addrspace(271) %320, align 4, !dbg !676
  %321 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !677
  %322 = getelementptr inbounds nuw i8, ptr addrspace(271) %321, i32 788, !dbg !678
  store i32 0, ptr addrspace(271) %322, align 4, !dbg !679
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !680
  ret void, !dbg !681
}

; Function Attrs: noimplicitfloat
declare !dbg !682 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !685 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !689 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !692 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !696 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !699 dso_local i32 @Rand_Libc() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local void @IconWin_Open() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !706 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !710 dso_local void @TextBox_SetUnk50(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvSel_Term() local_unnamed_addr #0 !dbg !713 {
  tail call void @IconWin_Term() #5, !dbg !716
    #dbg_value(i32 0, !715, !DIExpression(), !717)
    #dbg_value(i32 poison, !715, !DIExpression(), !717)
  %1 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !718
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 576, !dbg !721
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !722
  tail call void @Flash_Destroy(ptr noundef %3) #5, !dbg !723
    #dbg_value(i32 poison, !715, !DIExpression(), !717)
  %4 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !724
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !726
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !726
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !727
  br i1 %7, label %13, label %8, !dbg !728

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !729
  tail call void @Heap_Free(ptr noundef %9) #5, !dbg !731
  %10 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !732
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !733
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !734
  %12 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !735
  br label %13, !dbg !737

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !735
  %15 = icmp eq ptr addrspace(271) %14, null, !dbg !738
  br i1 %15, label %18, label %16, !dbg !739

16:                                               ; preds = %13
  %17 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !740
  tail call void @Heap_Free(ptr noundef %17) #5, !dbg !742
  store ptr addrspace(271) null, ptr @gSurvSel, align 4, !dbg !743
  br label %18, !dbg !744

18:                                               ; preds = %16, %13
  ret void, !dbg !745
}

; Function Attrs: noimplicitfloat
declare !dbg !746 dso_local void @IconWin_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !747 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !750 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvSel_Draw() local_unnamed_addr #0 !dbg !753 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !782
    #dbg_assign(i1 poison, !755, !DIExpression(), !782, ptr %1, !DIExpression(), !783)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !784
    #dbg_assign(i1 poison, !761, !DIExpression(), !784, ptr %2, !DIExpression(), !783)
  %3 = alloca [64 x i8], align 16, !DIAssignID !785
    #dbg_assign(i1 poison, !770, !DIExpression(), !785, ptr %3, !DIExpression(), !783)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !786
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !787
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !788
  %4 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !789
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 620, !dbg !790
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !790
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !789
  tail call void @Sprite_DrawPicture(ptr noundef %7, i32 noundef 0, i32 noundef 0, i32 noundef 128) #5, !dbg !791
  %8 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !792
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 576, !dbg !793
    #dbg_value(ptr addrspace(271) %9, !774, !DIExpression(), !783)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !794
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, ptr noundef nonnull %1) #5, !dbg !795
  %11 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !796
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 800, !dbg !797
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !798
  call void @FlashAnim_Blink(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %13, i32 noundef 0) #5, !dbg !799
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #5, !dbg !800
  %14 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !801
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 804, !dbg !802
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !803
  call void @FlashAnim_Talk(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %16, i32 noundef 0) #5, !dbg !804
    #dbg_value(i32 0, !776, !DIExpression(), !783)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 12
  br label %20, !dbg !805

20:                                               ; preds = %0, %49
  %21 = phi i32 [ 0, %0 ], [ %22, %49 ]
    #dbg_value(i32 %21, !776, !DIExpression(), !783)
  %22 = add nuw nsw i32 %21, 1, !dbg !806
  %23 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef %22) #5, !dbg !809
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #5, !dbg !810
  %24 = or disjoint i32 %21, 316, !dbg !811
  %25 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !812
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 16, !dbg !813
  %27 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %26, i32 %21, !dbg !812
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !814
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %24, ptr noundef %28) #5, !dbg !815
  %29 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !816
  %30 = getelementptr inbounds nuw %struct.SSaveSurv, ptr addrspace(271) %29, i32 %21, !dbg !816
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 1860, !dbg !817
  %32 = load i8, ptr addrspace(271) %31, align 4, !dbg !818
  %33 = zext i8 %32 to i32, !dbg !819
    #dbg_value(i32 %33, !781, !DIExpression(), !783)
  %34 = shl nuw nsw i32 %33, 5, !dbg !820
  store i32 %34, ptr %2, align 4, !dbg !821, !DIAssignID !822
    #dbg_assign(i32 %34, !761, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !822, ptr %2, !DIExpression(), !783)
  store i32 0, ptr %17, align 4, !dbg !823, !DIAssignID !824
    #dbg_assign(i32 0, !761, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !824, ptr %17, !DIExpression(), !783)
  %35 = add nuw nsw i32 %34, 32, !dbg !825
  store i32 %35, ptr %18, align 4, !dbg !826, !DIAssignID !827
    #dbg_assign(i32 %35, !761, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !827, ptr %18, !DIExpression(), !783)
  store i32 32, ptr %19, align 4, !dbg !828, !DIAssignID !829
    #dbg_assign(i32 32, !761, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !829, ptr %19, !DIExpression(), !783)
  %36 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef %22) #5, !dbg !830
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.5, ptr noundef nonnull %1) #5, !dbg !831
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !832
  %37 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !833
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 756, !dbg !835
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !833
  %40 = icmp eq i32 %21, %39, !dbg !836
  br i1 %40, label %41, label %49, !dbg !837

41:                                               ; preds = %20
  %42 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !838
  %43 = getelementptr inbounds nuw %struct.SSaveSurv, ptr addrspace(271) %42, i32 %21, !dbg !838
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 1860, !dbg !840
  %45 = load i8, ptr addrspace(271) %44, align 4, !dbg !841
  %46 = zext i8 %45 to i32, !dbg !842
    #dbg_value(i32 %46, !781, !DIExpression(), !783)
  %47 = shl nuw nsw i32 %46, 6, !dbg !843
  store i32 %47, ptr %2, align 4, !dbg !844, !DIAssignID !845
    #dbg_assign(i32 %47, !761, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !845, ptr %2, !DIExpression(), !783)
  store i32 0, ptr %17, align 4, !dbg !846, !DIAssignID !847
    #dbg_assign(i32 0, !761, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !847, ptr %17, !DIExpression(), !783)
  %48 = add nuw nsw i32 %47, 64, !dbg !848
  store i32 %48, ptr %18, align 4, !dbg !849, !DIAssignID !850
    #dbg_assign(i32 %48, !761, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !850, ptr %18, !DIExpression(), !783)
  store i32 64, ptr %19, align 4, !dbg !851, !DIAssignID !852
    #dbg_assign(i32 64, !761, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !852, ptr %19, !DIExpression(), !783)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.6, ptr noundef nonnull %1) #5, !dbg !853
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !854
  br label %49, !dbg !855

49:                                               ; preds = %20, %41
    #dbg_value(i32 %22, !776, !DIExpression(), !783)
  %50 = icmp eq i32 %22, 3, !dbg !856
  br i1 %50, label %51, label %20, !dbg !857, !llvm.loop !858

51:                                               ; preds = %49
    #dbg_value(i32 3, !776, !DIExpression(), !783)
  %52 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 4) #5, !dbg !861
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #5, !dbg !864
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !865
    #dbg_value(i32 4, !776, !DIExpression(), !783)
  %53 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef 5) #5, !dbg !861
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %1) #5, !dbg !864
  call void @Flash_ClipSetFlags(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 2, i32 noundef 0) #5, !dbg !865
    #dbg_value(i32 5, !776, !DIExpression(), !783)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.7, ptr noundef nonnull %1) #5, !dbg !866
  %54 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !867
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 436, !dbg !867
  %56 = addrspacecast ptr addrspace(271) %55 to ptr, !dbg !868
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef 336, ptr noundef %56) #5, !dbg !869
  store i32 0, ptr %2, align 4, !dbg !870, !DIAssignID !871
    #dbg_assign(i32 0, !761, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !871, ptr %2, !DIExpression(), !783)
  store i32 32, ptr %17, align 4, !dbg !872, !DIAssignID !873
    #dbg_assign(i32 32, !761, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !873, ptr %17, !DIExpression(), !783)
  store i32 256, ptr %18, align 4, !dbg !874, !DIAssignID !875
    #dbg_assign(i32 256, !761, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !875, ptr %18, !DIExpression(), !783)
  store i32 64, ptr %19, align 4, !dbg !876, !DIAssignID !877
    #dbg_assign(i32 64, !761, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !877, ptr %19, !DIExpression(), !783)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str.8, ptr noundef nonnull @.str.9, ptr noundef nonnull %1) #5, !dbg !878
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !879
  %57 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !880
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 1852, !dbg !881
  %59 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !882
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 756, !dbg !883
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !882
  %62 = getelementptr inbounds %struct.SSaveSurv, ptr addrspace(271) %58, i32 %61, !dbg !880
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !884
    #dbg_value(i32 %63, !777, !DIExpression(), !783)
  store i32 0, ptr %2, align 4, !dbg !885, !DIAssignID !886
    #dbg_assign(i32 0, !761, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !886, ptr %2, !DIExpression(), !783)
  store i32 96, ptr %17, align 4, !dbg !887, !DIAssignID !888
    #dbg_assign(i32 96, !761, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !888, ptr %17, !DIExpression(), !783)
  store i32 256, ptr %18, align 4, !dbg !889, !DIAssignID !890
    #dbg_assign(i32 256, !761, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !890, ptr %18, !DIExpression(), !783)
  store i32 128, ptr %19, align 4, !dbg !891, !DIAssignID !892
    #dbg_assign(i32 128, !761, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !892, ptr %19, !DIExpression(), !783)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.10, ptr noundef nonnull %1) #5, !dbg !893
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !894
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.11, i32 noundef 0, i32 noundef 3, i32 noundef %63, i32 noundef 32, i32 noundef 32, i32 noundef 0) #5, !dbg !895
  %64 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !896
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 1852, !dbg !897
  %66 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !898
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %66, i32 756, !dbg !899
  %68 = load i32, ptr addrspace(271) %67, align 4, !dbg !898
  %69 = getelementptr inbounds %struct.SSaveSurv, ptr addrspace(271) %65, i32 %68, !dbg !896
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 10, !dbg !900
  %71 = load i8, ptr addrspace(271) %70, align 2, !dbg !901
  %72 = zext i8 %71 to i32, !dbg !902
    #dbg_value(i32 %72, !779, !DIExpression(), !783)
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 9, !dbg !903
  %74 = load i8, ptr addrspace(271) %73, align 1, !dbg !904
  %75 = zext i8 %74 to i32, !dbg !905
    #dbg_value(i32 %75, !778, !DIExpression(), !783)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 11, !dbg !906
  %77 = load i8, ptr addrspace(271) %76, align 1, !dbg !907
  %78 = zext i8 %77 to i32, !dbg !908
    #dbg_value(i32 %78, !780, !DIExpression(), !783)
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.12, i32 noundef 4, i32 noundef 2, i32 noundef %75, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !909
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.12, i32 noundef 2, i32 noundef 2, i32 noundef %72, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !910
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.12, i32 noundef 0, i32 noundef 2, i32 noundef %78, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !911
  %79 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !912
  %80 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !913
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 756, !dbg !914
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !913
  %83 = getelementptr %struct.SSaveSurv, ptr addrspace(271) %79, i32 %82, !dbg !912
  %84 = getelementptr i8, ptr addrspace(271) %83, i32 1856, !dbg !915
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !915
  %86 = mul nsw i32 %85, 100, !dbg !916
    #dbg_value(i32 %86, !777, !DIExpression(), !783)
  store i32 0, ptr %2, align 4, !dbg !917, !DIAssignID !918
    #dbg_assign(i32 0, !761, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !918, ptr %2, !DIExpression(), !783)
  store i32 32, ptr %17, align 4, !dbg !919, !DIAssignID !920
    #dbg_assign(i32 32, !761, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !920, ptr %17, !DIExpression(), !783)
  store i32 256, ptr %18, align 4, !dbg !921, !DIAssignID !922
    #dbg_assign(i32 256, !761, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !922, ptr %18, !DIExpression(), !783)
  store i32 64, ptr %19, align 4, !dbg !923, !DIAssignID !924
    #dbg_assign(i32 64, !761, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !924, ptr %19, !DIExpression(), !783)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.13, ptr noundef nonnull %1) #5, !dbg !925
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !926
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.14, i32 noundef 0, i32 noundef 9, i32 noundef %86, i32 noundef 32, i32 noundef 32, i32 noundef 0) #5, !dbg !927
  %87 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !928
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %87, i32 576, !dbg !929
  %89 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !930
  call void @Flash_Draw(ptr noundef %89) #5, !dbg !931
  call void @IconWin_Draw() #5, !dbg !932
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !933
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !933
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !933
  ret void, !dbg !934
}

; Function Attrs: noimplicitfloat
declare !dbg !935 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !938 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !943 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !946 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !947 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !952 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !955 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !959 dso_local void @Flash_ClipSetFlags(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !962 dso_local void @Num_Draw(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !965 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !966 dso_local void @IconWin_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvSel_Update() local_unnamed_addr #0 !dbg !967 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !970
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !972
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !972
  %4 = and i32 %3, 256, !dbg !973
  %5 = icmp eq i32 %4, 0, !dbg !974
  br i1 %5, label %6, label %18, !dbg !975

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !976
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 764, !dbg !978
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !978
  %10 = icmp sgt i32 %9, 0, !dbg !979
  br i1 %10, label %11, label %14, !dbg !980

11:                                               ; preds = %6
  %12 = add nsw i32 %9, -1, !dbg !981
  store i32 %12, ptr addrspace(271) %8, align 4, !dbg !983
  %13 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !984
  br label %14, !dbg !987

14:                                               ; preds = %6, %11
  %15 = phi ptr addrspace(271) [ %7, %6 ], [ %13, %11 ], !dbg !984
    #dbg_value(i32 0, !969, !DIExpression(), !988)
    #dbg_value(i32 poison, !969, !DIExpression(), !988)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 576, !dbg !989
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !990
  tail call void @Flash_Advance(ptr noundef %17) #5, !dbg !991
    #dbg_value(i32 poison, !969, !DIExpression(), !988)
  br label %18, !dbg !992

18:                                               ; preds = %14, %0
  ret void, !dbg !992
}

; Function Attrs: noimplicitfloat
declare !dbg !993 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvSel_UpdateVoice() local_unnamed_addr #0 !dbg !994 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !995
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !997
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !997
  %4 = and i32 %3, 256, !dbg !998
  %5 = icmp eq i32 %4, 0, !dbg !999
  br i1 %5, label %6, label %60, !dbg !1000

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1001
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 788, !dbg !1003
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1003
  %10 = icmp eq i32 %9, 0, !dbg !1004
  br i1 %10, label %11, label %37, !dbg !1005

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 780, !dbg !1006
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1006
  %14 = icmp eq i32 %13, 0, !dbg !1009
  br i1 %14, label %60, label %15, !dbg !1010

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 792, !dbg !1011
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1011
  %18 = icmp eq i32 %17, -1, !dbg !1013
  br i1 %18, label %39, label %19, !dbg !1014

19:                                               ; preds = %15
  %20 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1015
  %21 = icmp eq i32 %20, 5, !dbg !1016
  %22 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1017
  br i1 %21, label %39, label %23, !dbg !1018

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 780, !dbg !1019
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1019
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 784, !dbg !1020
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1020
  %28 = icmp eq i32 %25, %27, !dbg !1021
  br i1 %28, label %29, label %39, !dbg !1022

29:                                               ; preds = %23
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1023
  %31 = and i32 %30, 512, !dbg !1026
  %32 = icmp eq i32 %31, 0, !dbg !1027
  br i1 %32, label %60, label %33, !dbg !1028

33:                                               ; preds = %29
  %34 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1029
  %35 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1031
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 788, !dbg !1032
  store i32 1, ptr addrspace(271) %36, align 4, !dbg !1033
  br label %60, !dbg !1034

37:                                               ; preds = %6
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !1035
  %38 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1017
  br label %39

39:                                               ; preds = %15, %19, %23, %37
  %40 = phi ptr addrspace(271) [ %7, %15 ], [ %22, %19 ], [ %22, %23 ], [ %38, %37 ], !dbg !1017
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 780, !dbg !1037
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1038
  switch i32 %42, label %47 [
    i32 1, label %44
    i32 2, label %43
  ], !dbg !1039

43:                                               ; preds = %39
  br label %44, !dbg !1040

44:                                               ; preds = %39, %43
  %45 = phi i32 [ 53, %43 ], [ 52, %39 ]
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 792, !dbg !1042
  store i32 %45, ptr addrspace(271) %46, align 4, !dbg !1042
  br label %47, !dbg !1043

47:                                               ; preds = %44, %39
  %48 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1043
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 780, !dbg !1044
  store i32 0, ptr addrspace(271) %49, align 4, !dbg !1045
  %50 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1046
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 12, !dbg !1047
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !1047
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !1046
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 792, !dbg !1048
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1048
  tail call void @Voice_PlayWithSubtitle(ptr noundef %53, i32 noundef 34661, i32 noundef %55) #5, !dbg !1049
  %56 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1050
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 780, !dbg !1051
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !1052
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 784, !dbg !1053
  store i32 %58, ptr addrspace(271) %59, align 4, !dbg !1054
  br label %60, !dbg !1055

60:                                               ; preds = %29, %33, %11, %0, %47
  ret void, !dbg !1056
}

; Function Attrs: noimplicitfloat
declare !dbg !1057 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1060 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1063 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvSel_Input(ptr noundef writeonly captures(none) %0) local_unnamed_addr #0 !dbg !1066 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1076
    #dbg_assign(i1 poison, !1077, !DIExpression(), !1076, ptr %2, !DIExpression(), !1087)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1093
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1094
    #dbg_assign(i1 poison, !1077, !DIExpression(), !1094, ptr %4, !DIExpression(), !1095)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1101
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !1102
    #dbg_assign(i1 poison, !1077, !DIExpression(), !1102, ptr %6, !DIExpression(), !1103)
  %7 = alloca [64 x i8], align 16, !DIAssignID !1106
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !1107
    #dbg_assign(i1 poison, !1077, !DIExpression(), !1107, ptr %8, !DIExpression(), !1108)
  %9 = alloca [64 x i8], align 16, !DIAssignID !1110
  %10 = alloca %struct.MFlashRef, align 4, !DIAssignID !1111
    #dbg_assign(i1 poison, !1077, !DIExpression(), !1111, ptr %10, !DIExpression(), !1112)
  %11 = alloca [64 x i8], align 16, !DIAssignID !1115
  %12 = alloca %struct.MFlashRef, align 4, !DIAssignID !1116
    #dbg_assign(i1 poison, !1077, !DIExpression(), !1116, ptr %12, !DIExpression(), !1117)
  %13 = alloca [64 x i8], align 16, !DIAssignID !1119
  %14 = alloca %struct.MFlashRef, align 4, !DIAssignID !1120
    #dbg_assign(i1 poison, !1077, !DIExpression(), !1120, ptr %14, !DIExpression(), !1121)
  %15 = alloca [64 x i8], align 16, !DIAssignID !1125
  %16 = alloca [64 x i8], align 16, !DIAssignID !1126
    #dbg_assign(i1 poison, !1071, !DIExpression(), !1126, ptr %16, !DIExpression(), !1127)
    #dbg_value(ptr %0, !1070, !DIExpression(), !1127)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #4, !dbg !1128
  %17 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1129
  %18 = and i32 %17, 8, !dbg !1130
    #dbg_value(i32 %18, !1072, !DIExpression(), !1127)
  %19 = and i32 %17, 4, !dbg !1131
    #dbg_value(i32 %19, !1073, !DIExpression(), !1127)
  %20 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1132
  %21 = and i32 %20, 512, !dbg !1133
    #dbg_value(i32 %21, !1074, !DIExpression(), !1127)
  %22 = and i32 %20, 1024, !dbg !1134
    #dbg_value(i32 %22, !1075, !DIExpression(), !1127)
  %23 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1135
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 584, !dbg !1137
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1137
  %26 = and i32 %25, 2, !dbg !1138
  %27 = icmp eq i32 %26, 0, !dbg !1139
  br i1 %27, label %205, label %28, !dbg !1140

28:                                               ; preds = %1
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 752, !dbg !1141
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1141
  %31 = and i32 %30, 4, !dbg !1142
  %32 = icmp eq i32 %31, 0, !dbg !1143
  br i1 %32, label %33, label %47, !dbg !1144

33:                                               ; preds = %28
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 780, !dbg !1145
  store i32 1, ptr addrspace(271) %34, align 4, !dbg !1146
    #dbg_assign(i1 poison, !1085, !DIExpression(), !1125, ptr %15, !DIExpression(), !1121)
    #dbg_value(i32 0, !1082, !DIExpression(), !1121)
    #dbg_value(i32 0, !1083, !DIExpression(), !1121)
    #dbg_value(ptr @.str.15, !1084, !DIExpression(), !1121)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #4, !dbg !1147
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #4, !dbg !1148
  %35 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1149
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 576, !dbg !1150
    #dbg_value(ptr addrspace(271) %36, !1086, !DIExpression(), !1121)
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 756, !dbg !1151
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !1152
  %39 = add nsw i32 %38, 1, !dbg !1153
  %40 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %15, ptr noundef nonnull @.str.3, i32 noundef %39) #5, !dbg !1154
  %41 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !1155
  call void @Flash_FindLabel(ptr noundef %41, ptr noundef null, ptr noundef nonnull %15, ptr noundef nonnull %14) #5, !dbg !1156
  call void @Flash_ClipGotoLabel(ptr noundef %41, ptr noundef nonnull %14, ptr noundef nonnull @.str.15) #5, !dbg !1157
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #4, !dbg !1158
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #4, !dbg !1158
  %42 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1159
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 752, !dbg !1160
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1161
  %45 = or i32 %44, 4, !dbg !1162
  store i32 %45, ptr addrspace(271) %43, align 4, !dbg !1163
  %46 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1164
  br label %47, !dbg !1165

47:                                               ; preds = %33, %28
  %48 = phi ptr addrspace(271) [ %46, %33 ], [ %23, %28 ], !dbg !1164
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 776, !dbg !1166
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !1167
  switch i32 %50, label %205 [
    i32 0, label %51
    i32 1, label %165
  ], !dbg !1168

51:                                               ; preds = %47
  %52 = icmp eq i32 %18, 0, !dbg !1169
  br i1 %52, label %85, label %53, !dbg !1170

53:                                               ; preds = %51
    #dbg_assign(i1 poison, !1085, !DIExpression(), !1119, ptr %13, !DIExpression(), !1117)
    #dbg_value(i32 0, !1082, !DIExpression(), !1117)
    #dbg_value(i32 0, !1083, !DIExpression(), !1117)
    #dbg_value(ptr @.str.16, !1084, !DIExpression(), !1117)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #4, !dbg !1171
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #4, !dbg !1172
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 576, !dbg !1173
    #dbg_value(ptr addrspace(271) %54, !1086, !DIExpression(), !1117)
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 756, !dbg !1174
  %56 = load i32, ptr addrspace(271) %55, align 4, !dbg !1175
  %57 = add nsw i32 %56, 1, !dbg !1176
  %58 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.3, i32 noundef %57) #5, !dbg !1177
  %59 = addrspacecast ptr addrspace(271) %54 to ptr, !dbg !1178
  call void @Flash_FindLabel(ptr noundef %59, ptr noundef null, ptr noundef nonnull %13, ptr noundef nonnull %12) #5, !dbg !1179
  call void @Flash_ClipGotoLabel(ptr noundef %59, ptr noundef nonnull %12, ptr noundef nonnull @.str.16) #5, !dbg !1180
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #4, !dbg !1181
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #4, !dbg !1181
  %60 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1182
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 756, !dbg !1184
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 776, !dbg !1185
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1185
  %64 = getelementptr inbounds i32, ptr addrspace(271) %61, i32 %63, !dbg !1182
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1186
  %66 = add nsw i32 %65, -1, !dbg !1187
  store i32 %66, ptr addrspace(271) %64, align 4, !dbg !1188
  %67 = icmp slt i32 %65, 1, !dbg !1189
  br i1 %67, label %68, label %74, !dbg !1190

68:                                               ; preds = %53
  %69 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1191
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 756, !dbg !1193
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 776, !dbg !1194
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !1194
  %73 = getelementptr inbounds i32, ptr addrspace(271) %70, i32 %72, !dbg !1191
  store i32 2, ptr addrspace(271) %73, align 4, !dbg !1195
  br label %74, !dbg !1196

74:                                               ; preds = %68, %53
    #dbg_assign(i1 poison, !1085, !DIExpression(), !1115, ptr %11, !DIExpression(), !1112)
    #dbg_value(i32 0, !1082, !DIExpression(), !1112)
    #dbg_value(i32 0, !1083, !DIExpression(), !1112)
    #dbg_value(ptr @.str.15, !1084, !DIExpression(), !1112)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #4, !dbg !1197
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #4, !dbg !1198
  %75 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1199
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 576, !dbg !1200
    #dbg_value(ptr addrspace(271) %76, !1086, !DIExpression(), !1112)
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 756, !dbg !1201
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !1202
  %79 = add nsw i32 %78, 1, !dbg !1203
  %80 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %11, ptr noundef nonnull @.str.3, i32 noundef %79) #5, !dbg !1204
  %81 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1205
  call void @Flash_FindLabel(ptr noundef %81, ptr noundef null, ptr noundef nonnull %11, ptr noundef nonnull %10) #5, !dbg !1206
  call void @Flash_ClipGotoLabel(ptr noundef %81, ptr noundef nonnull %10, ptr noundef nonnull @.str.15) #5, !dbg !1207
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #4, !dbg !1208
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #4, !dbg !1208
  %82 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1209
  %83 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1210
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 808, !dbg !1211
  store i32 0, ptr addrspace(271) %84, align 4, !dbg !1212
  br label %205, !dbg !1213

85:                                               ; preds = %51
  %86 = icmp eq i32 %19, 0, !dbg !1214
  br i1 %86, label %119, label %87, !dbg !1215

87:                                               ; preds = %85
    #dbg_assign(i1 poison, !1085, !DIExpression(), !1110, ptr %9, !DIExpression(), !1108)
    #dbg_value(i32 0, !1082, !DIExpression(), !1108)
    #dbg_value(i32 0, !1083, !DIExpression(), !1108)
    #dbg_value(ptr @.str.16, !1084, !DIExpression(), !1108)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #4, !dbg !1216
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #4, !dbg !1217
  %88 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 576, !dbg !1218
    #dbg_value(ptr addrspace(271) %88, !1086, !DIExpression(), !1108)
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 756, !dbg !1219
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !1220
  %91 = add nsw i32 %90, 1, !dbg !1221
  %92 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %9, ptr noundef nonnull @.str.3, i32 noundef %91) #5, !dbg !1222
  %93 = addrspacecast ptr addrspace(271) %88 to ptr, !dbg !1223
  call void @Flash_FindLabel(ptr noundef %93, ptr noundef null, ptr noundef nonnull %9, ptr noundef nonnull %8) #5, !dbg !1224
  call void @Flash_ClipGotoLabel(ptr noundef %93, ptr noundef nonnull %8, ptr noundef nonnull @.str.16) #5, !dbg !1225
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #4, !dbg !1226
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #4, !dbg !1226
  %94 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1227
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 756, !dbg !1229
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 776, !dbg !1230
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !1230
  %98 = getelementptr inbounds i32, ptr addrspace(271) %95, i32 %97, !dbg !1227
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !1231
  %100 = add nsw i32 %99, 1, !dbg !1232
  store i32 %100, ptr addrspace(271) %98, align 4, !dbg !1233
  %101 = icmp sgt i32 %99, 1, !dbg !1234
  br i1 %101, label %102, label %108, !dbg !1235

102:                                              ; preds = %87
  %103 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1236
  %104 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 756, !dbg !1238
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %103, i32 776, !dbg !1239
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !1239
  %107 = getelementptr inbounds i32, ptr addrspace(271) %104, i32 %106, !dbg !1236
  store i32 0, ptr addrspace(271) %107, align 4, !dbg !1240
  br label %108, !dbg !1241

108:                                              ; preds = %102, %87
    #dbg_assign(i1 poison, !1085, !DIExpression(), !1106, ptr %7, !DIExpression(), !1103)
    #dbg_value(i32 0, !1082, !DIExpression(), !1103)
    #dbg_value(i32 0, !1083, !DIExpression(), !1103)
    #dbg_value(ptr @.str.15, !1084, !DIExpression(), !1103)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #4, !dbg !1242
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #4, !dbg !1243
  %109 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1244
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 576, !dbg !1245
    #dbg_value(ptr addrspace(271) %110, !1086, !DIExpression(), !1103)
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 756, !dbg !1246
  %112 = load i32, ptr addrspace(271) %111, align 4, !dbg !1247
  %113 = add nsw i32 %112, 1, !dbg !1248
  %114 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.3, i32 noundef %113) #5, !dbg !1249
  %115 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !1250
  call void @Flash_FindLabel(ptr noundef %115, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #5, !dbg !1251
  call void @Flash_ClipGotoLabel(ptr noundef %115, ptr noundef nonnull %6, ptr noundef nonnull @.str.15) #5, !dbg !1252
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #4, !dbg !1253
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #4, !dbg !1253
  %116 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1254
  %117 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1255
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %117, i32 808, !dbg !1256
  store i32 0, ptr addrspace(271) %118, align 4, !dbg !1257
  br label %205, !dbg !1258

119:                                              ; preds = %85
  %120 = icmp eq i32 %21, 0, !dbg !1259
  br i1 %120, label %144, label %121, !dbg !1260

121:                                              ; preds = %119
    #dbg_assign(i1 poison, !1085, !DIExpression(), !1101, ptr %5, !DIExpression(), !1095)
    #dbg_value(i32 0, !1082, !DIExpression(), !1095)
    #dbg_value(i32 0, !1083, !DIExpression(), !1095)
    #dbg_value(ptr @.str.17, !1084, !DIExpression(), !1095)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !1261
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !1262
  %122 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 576, !dbg !1263
    #dbg_value(ptr addrspace(271) %122, !1086, !DIExpression(), !1095)
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 756, !dbg !1264
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !1265
  %125 = add nsw i32 %124, 1, !dbg !1266
  %126 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.3, i32 noundef %125) #5, !dbg !1267
  %127 = addrspacecast ptr addrspace(271) %122 to ptr, !dbg !1268
  call void @Flash_FindLabel(ptr noundef %127, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #5, !dbg !1269
  call void @Flash_ClipGotoLabel(ptr noundef %127, ptr noundef nonnull %4, ptr noundef nonnull @.str.17) #5, !dbg !1270
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !1271
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !1271
  %128 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1272
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 756, !dbg !1273
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 776, !dbg !1274
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !1274
  %132 = getelementptr inbounds i32, ptr addrspace(271) %129, i32 %131, !dbg !1272
  %133 = load i32, ptr addrspace(271) %132, align 4, !dbg !1272
  %134 = add nsw i32 %133, 1, !dbg !1275
  %135 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %16, ptr noundef nonnull @.str.18, i32 noundef %134) #5, !dbg !1276
  %136 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1277
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 576, !dbg !1278
  %138 = addrspacecast ptr addrspace(271) %137 to ptr, !dbg !1279
  call void @Flash_GotoLabel(ptr noundef %138, ptr noundef nonnull %16, i32 noundef 1) #5, !dbg !1280
  %139 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1281
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 776, !dbg !1282
  store i32 1, ptr addrspace(271) %140, align 4, !dbg !1283
  %141 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1284
  %142 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1285
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 808, !dbg !1286
  store i32 0, ptr addrspace(271) %143, align 4, !dbg !1287
  br label %205, !dbg !1288

144:                                              ; preds = %119
  %145 = icmp eq i32 %22, 0, !dbg !1289
  br i1 %145, label %153, label %146, !dbg !1291

146:                                              ; preds = %144
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !1292
  store i32 0, ptr %0, align 4, !dbg !1294
  %147 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1295
  %148 = getelementptr inbounds nuw i8, ptr addrspace(271) %147, i32 576, !dbg !1296
  %149 = addrspacecast ptr addrspace(271) %148 to ptr, !dbg !1297
  call void @Flash_GotoLabel(ptr noundef %149, ptr noundef nonnull @.str.19, i32 noundef 1) #5, !dbg !1298
  %150 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #5, !dbg !1299
  %151 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1300
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %151, i32 808, !dbg !1301
  store i32 0, ptr addrspace(271) %152, align 4, !dbg !1302
  br label %205, !dbg !1303

153:                                              ; preds = %144
  %154 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 808, !dbg !1304
  %155 = load i32, ptr addrspace(271) %154, align 4, !dbg !1306
  %156 = add nsw i32 %155, 1, !dbg !1307
  store i32 %156, ptr addrspace(271) %154, align 4, !dbg !1308
  %157 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1309
  %158 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 808, !dbg !1311
  %159 = load i32, ptr addrspace(271) %158, align 4, !dbg !1311
  %160 = icmp eq i32 %159, 1800, !dbg !1312
  br i1 %160, label %161, label %205, !dbg !1313

161:                                              ; preds = %153
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %157, i32 780, !dbg !1314
  store i32 2, ptr addrspace(271) %162, align 4, !dbg !1316
  %163 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1317
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 808, !dbg !1318
  store i32 0, ptr addrspace(271) %164, align 4, !dbg !1319
  br label %205, !dbg !1320

165:                                              ; preds = %47
  %166 = icmp eq i32 %21, 0, !dbg !1321
  br i1 %166, label %183, label %167, !dbg !1322

167:                                              ; preds = %165
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 752, !dbg !1323
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !1325
  %170 = or i32 %169, 1, !dbg !1326
  store i32 %170, ptr addrspace(271) %168, align 4, !dbg !1327
  %171 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1328
  %172 = getelementptr inbounds nuw i8, ptr addrspace(271) %171, i32 752, !dbg !1329
  %173 = load i32, ptr addrspace(271) %172, align 4, !dbg !1330
  %174 = or i32 %173, 2, !dbg !1331
  store i32 %174, ptr addrspace(271) %172, align 4, !dbg !1332
  %175 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1333
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 764, !dbg !1334
  store i32 15, ptr addrspace(271) %176, align 4, !dbg !1335
  %177 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1336
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 756, !dbg !1337
  %179 = load i32, ptr addrspace(271) %178, align 4, !dbg !1338
  %180 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1339
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 1600, !dbg !1340
  store i32 %179, ptr addrspace(271) %181, align 4, !dbg !1341
  %182 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1342
  br label %205, !dbg !1343

183:                                              ; preds = %165
  %184 = icmp eq i32 %22, 0, !dbg !1344
  br i1 %184, label %205, label %185, !dbg !1345

185:                                              ; preds = %183
  store i32 0, ptr addrspace(271) %49, align 4, !dbg !1346
    #dbg_assign(i1 poison, !1085, !DIExpression(), !1093, ptr %3, !DIExpression(), !1087)
    #dbg_value(i32 0, !1082, !DIExpression(), !1087)
    #dbg_value(i32 0, !1083, !DIExpression(), !1087)
    #dbg_value(ptr @.str.20, !1084, !DIExpression(), !1087)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !1347
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !1348
  %186 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1349
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 576, !dbg !1350
    #dbg_value(ptr addrspace(271) %187, !1086, !DIExpression(), !1087)
  %188 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 756, !dbg !1351
  %189 = load i32, ptr addrspace(271) %188, align 4, !dbg !1352
  %190 = add nsw i32 %189, 1, !dbg !1353
  %191 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef %190) #5, !dbg !1354
  %192 = addrspacecast ptr addrspace(271) %187 to ptr, !dbg !1355
  call void @Flash_FindLabel(ptr noundef %192, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #5, !dbg !1356
  call void @Flash_ClipGotoLabel(ptr noundef %192, ptr noundef nonnull %2, ptr noundef nonnull @.str.20) #5, !dbg !1357
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !1358
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !1358
  %193 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1359
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 756, !dbg !1360
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %193, i32 776, !dbg !1361
  %196 = load i32, ptr addrspace(271) %195, align 4, !dbg !1361
  %197 = getelementptr inbounds i32, ptr addrspace(271) %194, i32 %196, !dbg !1359
  %198 = load i32, ptr addrspace(271) %197, align 4, !dbg !1359
  %199 = add nsw i32 %198, 1, !dbg !1362
  %200 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %16, ptr noundef nonnull @.str.21, i32 noundef %199) #5, !dbg !1363
  %201 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1364
  %202 = getelementptr inbounds nuw i8, ptr addrspace(271) %201, i32 576, !dbg !1365
  %203 = addrspacecast ptr addrspace(271) %202 to ptr, !dbg !1366
  call void @Flash_GotoLabel(ptr noundef %203, ptr noundef nonnull %16, i32 noundef 1) #5, !dbg !1367
  %204 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #5, !dbg !1368
  br label %205, !dbg !1369

205:                                              ; preds = %47, %108, %146, %161, %153, %121, %74, %183, %185, %167, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #4, !dbg !1370
  ret void, !dbg !1371
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SurvSel_ClipGoto(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1078 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1372
    #dbg_assign(i1 poison, !1077, !DIExpression(), !1372, ptr %4, !DIExpression(), !1373)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1374
    #dbg_assign(i1 poison, !1085, !DIExpression(), !1374, ptr %5, !DIExpression(), !1373)
    #dbg_value(i32 %0, !1082, !DIExpression(), !1373)
    #dbg_value(i32 %1, !1083, !DIExpression(), !1373)
    #dbg_value(ptr %2, !1084, !DIExpression(), !1373)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !1375
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !1376
  %6 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1377
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 576, !dbg !1378
  %8 = getelementptr inbounds %struct.MFlash, ptr addrspace(271) %7, i32 %0, !dbg !1379
    #dbg_value(ptr addrspace(271) %8, !1086, !DIExpression(), !1373)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 756, !dbg !1380
  %10 = getelementptr inbounds i32, ptr addrspace(271) %9, i32 %1, !dbg !1381
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1381
  %12 = add nsw i32 %11, 1, !dbg !1382
  %13 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.3, i32 noundef %12) #5, !dbg !1383
  %14 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1384
  call void @Flash_FindLabel(ptr noundef %14, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #5, !dbg !1385
  call void @Flash_ClipGotoLabel(ptr noundef %14, ptr noundef nonnull %4, ptr noundef %2) #5, !dbg !1386
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !1387
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !1387
  ret void, !dbg !1388
}

; Function Attrs: noimplicitfloat
declare !dbg !1389 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1392 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1395 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @SurvSel_Run(i32 noundef %0) local_unnamed_addr #0 !dbg !1398 {
  %2 = alloca i32, align 4, !DIAssignID !1442
    #dbg_assign(i1 poison, !1401, !DIExpression(), !1442, ptr %2, !DIExpression(), !1443)
  %3 = alloca %struct.Mission100View, align 4, !DIAssignID !1444
    #dbg_assign(i1 poison, !1402, !DIExpression(), !1444, ptr %3, !DIExpression(), !1445)
    #dbg_value(i32 %0, !1400, !DIExpression(), !1443)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !1446
  store i32 1, ptr %2, align 4, !dbg !1447, !DIAssignID !1448
    #dbg_assign(i32 1, !1401, !DIExpression(), !1448, ptr %2, !DIExpression(), !1443)
  tail call void @SurvSel_Init(i32 noundef %0) #6, !dbg !1449
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !1450
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %5 = getelementptr inbounds nuw i8, ptr %3, i64 20
  %6 = getelementptr inbounds nuw i8, ptr %3, i64 112
  %7 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %8 = getelementptr inbounds nuw i8, ptr %3, i64 28
  %9 = getelementptr inbounds nuw i8, ptr %3, i64 1932
  %10 = getelementptr inbounds nuw i8, ptr %3, i64 120
  %11 = getelementptr inbounds nuw i8, ptr %3, i64 124
  %12 = getelementptr inbounds nuw i8, ptr %3, i64 128
  %13 = getelementptr inbounds nuw i8, ptr %3, i64 116
  %14 = getelementptr inbounds nuw i8, ptr %3, i64 52
  %15 = getelementptr inbounds nuw i8, ptr %3, i64 56
  br label %16, !dbg !1451

16:                                               ; preds = %144, %1
  call void @Gfx_BeginFrame() #5, !dbg !1452
  call void @Pad_Update() #5, !dbg !1453
  call void @Snd_Update() #5, !dbg !1454
  call void @ColorFade_Update() #5, !dbg !1455
  %17 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1456
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 20, !dbg !1458
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !1458
  %20 = and i32 %19, 256, !dbg !1459
  %21 = icmp eq i32 %20, 0, !dbg !1460
  br i1 %21, label %22, label %34, !dbg !1461

22:                                               ; preds = %16
  %23 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1462
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 764, !dbg !1463
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1463
  %26 = icmp sgt i32 %25, 0, !dbg !1464
  br i1 %26, label %27, label %30, !dbg !1465

27:                                               ; preds = %22
  %28 = add nsw i32 %25, -1, !dbg !1466
  store i32 %28, ptr addrspace(271) %24, align 4, !dbg !1467
  %29 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1468
  br label %30, !dbg !1469

30:                                               ; preds = %27, %22
  %31 = phi ptr addrspace(271) [ %23, %22 ], [ %29, %27 ], !dbg !1468
    #dbg_value(i32 poison, !969, !DIExpression(), !1470)
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 576, !dbg !1471
  %33 = addrspacecast ptr addrspace(271) %32 to ptr, !dbg !1472
  call void @Flash_Advance(ptr noundef %33) #5, !dbg !1473
  br label %34, !dbg !1474

34:                                               ; preds = %16, %30
  call void @SurvSel_UpdateVoice() #6, !dbg !1475
  call void @SurvSel_Draw() #6, !dbg !1476
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !1477
    #dbg_assign(i8 0, !1402, !DIExpression(), !1478, ptr %3, !DIExpression(), !1445)
    #dbg_assign(i32 0, !1402, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1478, ptr %3, !DIExpression(DW_OP_plus_uconst, 4), !1445)
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(3116) %3, i8 0, i64 3116, i1 false), !dbg !1479, !DIAssignID !1478
  %35 = call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1480
  %36 = icmp eq i32 %35, 5, !dbg !1482
  %37 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1483
  br i1 %36, label %42, label %38, !dbg !1484

38:                                               ; preds = %34
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 792, !dbg !1485
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !1485
  %41 = add nsw i32 %40, 1, !dbg !1486
  store i32 %41, ptr %3, align 4, !dbg !1487, !DIAssignID !1488
    #dbg_assign(i32 %41, !1402, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1488, ptr %3, !DIExpression(), !1445)
  br label %42, !dbg !1489

42:                                               ; preds = %34, %38
  store i32 3, ptr %4, align 4, !dbg !1490, !DIAssignID !1491
    #dbg_assign(i32 3, !1402, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1491, ptr %4, !DIExpression(), !1445)
  store i32 1, ptr %5, align 4, !dbg !1492, !DIAssignID !1493
    #dbg_assign(i32 1, !1402, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1493, ptr %5, !DIExpression(), !1445)
  store i32 3, ptr %6, align 4, !dbg !1494, !DIAssignID !1495
    #dbg_assign(i32 3, !1402, !DIExpression(DW_OP_LLVM_fragment, 896, 32), !1495, ptr %6, !DIExpression(), !1445)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 756, !dbg !1496
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !1497
  store i32 %44, ptr %7, align 4, !dbg !1498, !DIAssignID !1499
    #dbg_assign(i32 %44, !1402, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1499, ptr %7, !DIExpression(), !1445)
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 776, !dbg !1500
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !1501
  store i32 %46, ptr %8, align 4, !dbg !1502, !DIAssignID !1503
    #dbg_assign(i32 %46, !1402, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1503, ptr %8, !DIExpression(), !1445)
    #dbg_value(i32 0, !1441, !DIExpression(), !1445)
  br label %47, !dbg !1504

47:                                               ; preds = %42, %75
  %48 = phi i32 [ 3, %42 ], [ %76, %75 ]
  %49 = phi ptr addrspace(271) [ %37, %42 ], [ %77, %75 ], !dbg !1505
  %50 = phi i64 [ 0, %42 ], [ %78, %75 ]
    #dbg_value(i64 %50, !1441, !DIExpression(), !1445)
  %51 = getelementptr inbounds nuw [160 x i8], ptr %9, i64 %50, !dbg !1507
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 8, !dbg !1508
  %53 = load ptr addrspace(271), ptr addrspace(271) %52, align 4, !dbg !1508
  %54 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !1505
    #dbg_value(ptr %51, !1509, !DIExpression(), !1520)
    #dbg_value(i32 160, !1515, !DIExpression(), !1520)
    #dbg_value(ptr %54, !1516, !DIExpression(), !1520)
    #dbg_value(i64 %50, !1517, !DIExpression(DW_OP_plus_uconst, 316, DW_OP_stack_value), !1520)
    #dbg_value(ptr %54, !1518, !DIExpression(), !1520)
  %55 = icmp eq ptr %54, null, !dbg !1522
  br i1 %55, label %75, label %56, !dbg !1524

56:                                               ; preds = %47
    #dbg_value(i64 %50, !1517, !DIExpression(DW_OP_plus_uconst, 316, DW_OP_stack_value), !1520)
  %57 = add nuw nsw i64 %50, 317, !dbg !1525
  %58 = getelementptr inbounds nuw i8, ptr %54, i64 4, !dbg !1526
  %59 = load i32, ptr %58, align 4, !dbg !1526
  %60 = lshr i32 %59, 2, !dbg !1527
  %61 = zext nneg i32 %60 to i64, !dbg !1528
  %62 = icmp samesign ult i64 %57, %61, !dbg !1528
  br i1 %62, label %63, label %75, !dbg !1529

63:                                               ; preds = %56
  %64 = getelementptr inbounds nuw i32, ptr %54, i64 %57, !dbg !1530
  %65 = load i32, ptr %64, align 4, !dbg !1530
  %66 = and i32 %65, -4, !dbg !1531
  %67 = zext i32 %66 to i64, !dbg !1532
  %68 = getelementptr inbounds nuw i8, ptr %54, i64 %67, !dbg !1533
    #dbg_value(ptr %68, !1519, !DIExpression(), !1520)
  %69 = load i16, ptr %68, align 2, !dbg !1534
  %70 = icmp eq i16 %69, -257, !dbg !1536
  br i1 %70, label %71, label %75, !dbg !1537

71:                                               ; preds = %63
  %72 = call i32 @PortA11y_Utf8(ptr noundef nonnull %51, i32 noundef 160, ptr noundef nonnull %68) #5, !dbg !1538
  %73 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1505
  %74 = load i32, ptr %6, align 4, !dbg !1539
  br label %75, !dbg !1538

75:                                               ; preds = %47, %56, %63, %71
  %76 = phi i32 [ %48, %47 ], [ %48, %56 ], [ %48, %63 ], [ %74, %71 ], !dbg !1539
  %77 = phi ptr addrspace(271) [ %49, %47 ], [ %49, %56 ], [ %49, %63 ], [ %73, %71 ]
  %78 = add nuw nsw i64 %50, 1, !dbg !1540
    #dbg_value(i64 %78, !1441, !DIExpression(), !1445)
  %79 = sext i32 %76 to i64, !dbg !1541
  %80 = icmp slt i64 %78, %79, !dbg !1541
  br i1 %80, label %47, label %81, !dbg !1542, !llvm.loop !1543

81:                                               ; preds = %75
  %82 = load i32, ptr %7, align 4, !dbg !1545
  %83 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1546
  %84 = getelementptr %struct.SSaveSurv, ptr addrspace(271) %83, i32 %82, !dbg !1546
  %85 = getelementptr i8, ptr addrspace(271) %84, i32 1861, !dbg !1547
  %86 = load i8, ptr addrspace(271) %85, align 1, !dbg !1548
  %87 = zext i8 %86 to i32, !dbg !1549
  store i32 %87, ptr %10, align 4, !dbg !1550, !DIAssignID !1551
    #dbg_assign(i32 %87, !1402, !DIExpression(DW_OP_LLVM_fragment, 960, 32), !1551, ptr %10, !DIExpression(), !1445)
  %88 = getelementptr i8, ptr addrspace(271) %84, i32 1862, !dbg !1552
  %89 = load i8, ptr addrspace(271) %88, align 2, !dbg !1553
  %90 = zext i8 %89 to i32, !dbg !1554
  store i32 %90, ptr %11, align 4, !dbg !1555, !DIAssignID !1556
    #dbg_assign(i32 %90, !1402, !DIExpression(DW_OP_LLVM_fragment, 992, 32), !1556, ptr %11, !DIExpression(), !1445)
  %91 = getelementptr i8, ptr addrspace(271) %84, i32 1863, !dbg !1557
  %92 = load i8, ptr addrspace(271) %91, align 1, !dbg !1558
  %93 = zext i8 %92 to i32, !dbg !1559
  store i32 %93, ptr %12, align 4, !dbg !1560, !DIAssignID !1561
    #dbg_assign(i32 %93, !1402, !DIExpression(DW_OP_LLVM_fragment, 1024, 32), !1561, ptr %12, !DIExpression(), !1445)
  %94 = getelementptr i8, ptr addrspace(271) %84, i32 1856, !dbg !1562
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !1562
  %96 = mul nsw i32 %95, 100, !dbg !1563
  store i32 %96, ptr %13, align 4, !dbg !1564, !DIAssignID !1565
    #dbg_assign(i32 %96, !1402, !DIExpression(DW_OP_LLVM_fragment, 928, 32), !1565, ptr %13, !DIExpression(), !1445)
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 1852, !dbg !1566
  %98 = getelementptr inbounds %struct.SSaveSurv, ptr addrspace(271) %97, i32 %82, !dbg !1567
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !1568
  store i32 %99, ptr %14, align 4, !dbg !1569, !DIAssignID !1570
    #dbg_assign(i32 %99, !1402, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1570, ptr %14, !DIExpression(), !1445)
  %100 = getelementptr i8, ptr addrspace(271) %84, i32 1860, !dbg !1571
  %101 = load i8, ptr addrspace(271) %100, align 4, !dbg !1572
  %102 = zext i8 %101 to i32, !dbg !1573
  store i32 %102, ptr %15, align 4, !dbg !1574, !DIAssignID !1575
    #dbg_assign(i32 %102, !1402, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1575, ptr %15, !DIExpression(), !1445)
  %103 = call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1576
  %104 = icmp eq i32 %103, 5, !dbg !1578
  br i1 %104, label %110, label %105, !dbg !1579

105:                                              ; preds = %81
  %106 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1580
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 792, !dbg !1581
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !1581
  %109 = add nsw i32 %108, 1, !dbg !1582
  store i32 %109, ptr %3, align 4, !dbg !1583, !DIAssignID !1584
    #dbg_assign(i32 %109, !1402, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1584, ptr %3, !DIExpression(), !1445)
  br label %110, !dbg !1585

110:                                              ; preds = %105, %81
  call void @Port_Mission100Publish(ptr noundef nonnull %3) #5, !dbg !1586
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !1587
  call void @ColorFade_Draw() #5, !dbg !1588
  call void @Gfx_EndFrame(i32 noundef 1) #5, !dbg !1589
  call void @Dma_Flush() #5, !dbg !1590
  call void @File_Stub264D90() #5, !dbg !1591
  %111 = call i32 @ColorFade_IsInDone() #5, !dbg !1592
  %112 = icmp eq i32 %111, 0, !dbg !1594
  br i1 %112, label %126, label %113, !dbg !1595

113:                                              ; preds = %110
  %114 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1596
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 752, !dbg !1599
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !1599
  %117 = and i32 %116, 8, !dbg !1600
  %118 = icmp eq i32 %117, 0, !dbg !1601
  br i1 %118, label %119, label %126, !dbg !1602

119:                                              ; preds = %113
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 584, !dbg !1603
  %121 = load i32, ptr addrspace(271) %120, align 4, !dbg !1603
  %122 = and i32 %121, 2, !dbg !1604
  %123 = icmp eq i32 %122, 0, !dbg !1605
  br i1 %123, label %126, label %124, !dbg !1606

124:                                              ; preds = %119
  %125 = or disjoint i32 %116, 8, !dbg !1607
  store i32 %125, ptr addrspace(271) %115, align 4, !dbg !1609
  br label %126, !dbg !1610

126:                                              ; preds = %113, %119, %124, %110
  %127 = call i32 @ColorFade_IsFadingOut() #5, !dbg !1611
  %128 = icmp eq i32 %127, 0, !dbg !1613
  br i1 %128, label %130, label %129, !dbg !1614

129:                                              ; preds = %126
  call void @Bgm_FadeOutStep() #5, !dbg !1615
  call void @Voice_FadeOutStep(i32 noundef 0) #5, !dbg !1617
  br label %144, !dbg !1618

130:                                              ; preds = %126
  %131 = call i32 @ColorFade_IsOutDone() #5, !dbg !1619
  %132 = icmp eq i32 %131, 0, !dbg !1621
  br i1 %132, label %133, label %150, !dbg !1622

133:                                              ; preds = %130
  %134 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1623
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 752, !dbg !1625
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !1625
  %137 = and i32 %136, 2, !dbg !1626
  %138 = icmp eq i32 %137, 0, !dbg !1627
  br i1 %138, label %145, label %139, !dbg !1628

139:                                              ; preds = %133
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 764, !dbg !1629
  %141 = load i32, ptr addrspace(271) %140, align 4, !dbg !1629
  %142 = icmp eq i32 %141, 0, !dbg !1632
  br i1 %142, label %143, label %144, !dbg !1633

143:                                              ; preds = %139
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !1634
  br label %144, !dbg !1636

144:                                              ; preds = %143, %139, %149, %145, %129
  br label %16, !dbg !1452

145:                                              ; preds = %133
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 780, !dbg !1637
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !1637
  %148 = icmp eq i32 %147, 0, !dbg !1639
  br i1 %148, label %149, label %144, !dbg !1640

149:                                              ; preds = %145
  call void @SurvSel_Input(ptr noundef nonnull %2) #6, !dbg !1641
  br label %144, !dbg !1643

150:                                              ; preds = %130
  %151 = load i32, ptr %2, align 4, !dbg !1644
  %152 = icmp eq i32 %151, 0, !dbg !1646
  br i1 %152, label %154, label %153, !dbg !1647

153:                                              ; preds = %150
  call void @SurvSel_SetupBattle() #6, !dbg !1648
  br label %154, !dbg !1650

154:                                              ; preds = %153, %150
  call void @Port_Mission100Publish(ptr noundef null) #5, !dbg !1651
  call void @IconWin_Term() #5, !dbg !1652
    #dbg_value(i32 poison, !715, !DIExpression(), !1654)
  %155 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1655
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 576, !dbg !1656
  %157 = addrspacecast ptr addrspace(271) %156 to ptr, !dbg !1657
  call void @Flash_Destroy(ptr noundef %157) #5, !dbg !1658
  %158 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1659
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 4, !dbg !1660
  %160 = load ptr addrspace(271), ptr addrspace(271) %159, align 4, !dbg !1660
  %161 = icmp eq ptr addrspace(271) %160, null, !dbg !1661
  br i1 %161, label %167, label %162, !dbg !1662

162:                                              ; preds = %154
  %163 = addrspacecast ptr addrspace(271) %160 to ptr, !dbg !1663
  call void @Heap_Free(ptr noundef %163) #5, !dbg !1664
  %164 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1665
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 4, !dbg !1666
  store ptr addrspace(271) null, ptr addrspace(271) %165, align 4, !dbg !1667
  %166 = load ptr addrspace(271), ptr @gSurvSel, align 4, !dbg !1668
  br label %167, !dbg !1669

167:                                              ; preds = %162, %154
  %168 = phi ptr addrspace(271) [ %166, %162 ], [ %158, %154 ], !dbg !1668
  %169 = icmp eq ptr addrspace(271) %168, null, !dbg !1670
  br i1 %169, label %172, label %170, !dbg !1671

170:                                              ; preds = %167
  %171 = addrspacecast ptr addrspace(271) %168 to ptr, !dbg !1672
  call void @Heap_Free(ptr noundef %171) #5, !dbg !1673
  store ptr addrspace(271) null, ptr @gSurvSel, align 4, !dbg !1674
  br label %172, !dbg !1675

172:                                              ; preds = %167, %170
  call void @Dma_ResetBuffers() #5, !dbg !1676
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !1677
  ret i32 %151, !dbg !1678
}

; Function Attrs: noimplicitfloat
declare !dbg !1679 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1680 dso_local void @Gfx_BeginFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1681 dso_local void @Pad_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1683 dso_local void @Snd_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1684 dso_local void @ColorFade_Update() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !1685 dso_local void @Port_Mission100Publish(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1690 dso_local void @ColorFade_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1691 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1692 dso_local void @Dma_Flush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1693 dso_local void @File_Stub264D90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1694 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1695 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1696 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1697 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1698 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1699 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1700 dso_local i32 @PortA11y_Utf8(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { nounwind }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!219, !220, !221, !222, !223, !224, !225}
!llvm.ident = !{!226}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gSurvSel", scope: !2, file: !81, line: 10, type: !161, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !78, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/menu/menu_s_b.c", directory: "/tmp/bt3")
!4 = !{!5, !31, !34, !35, !49, !50, !62, !72, !33, !73, !77}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !6, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "SProgress", file: !7, line: 72, baseType: !8)
!7 = !DIFile(filename: "include/menu/menu_s.h", directory: "/tmp/bt3")
!8 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SProgress", file: !7, line: 62, size: 12896, elements: !9)
!9 = !{!10, !14, !15, !20, !21, !22, !28, !29, !30}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !8, file: !7, line: 63, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !12, line: 17, baseType: !13)
!12 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!13 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!14 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !8, file: !7, line: 64, baseType: !11, size: 32, offset: 32)
!15 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !8, file: !7, line: 65, baseType: !16, size: 96, offset: 64)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !17, size: 96, elements: !18)
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!18 = !{!19}
!19 = !DISubrange(count: 3)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !8, file: !7, line: 66, baseType: !11, size: 32, offset: 160)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !8, file: !7, line: 67, baseType: !11, size: 32, offset: 192)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !8, file: !7, line: 68, baseType: !23, size: 12576, offset: 224)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 12576, elements: !26)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !12, line: 14, baseType: !25)
!25 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!26 = !{!27}
!27 = !DISubrange(count: 1572)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !8, file: !7, line: 69, baseType: !11, size: 32, offset: 12800)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "teamSize", scope: !8, file: !7, line: 70, baseType: !11, size: 32, offset: 12832)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "dpRule", scope: !8, file: !7, line: 71, baseType: !11, size: 32, offset: 12864)
!31 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 32)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !12, line: 18, baseType: !33)
!33 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 32)
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "SurvCourse", file: !7, line: 163, baseType: !37)
!37 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SurvCourse", file: !7, line: 155, size: 1792, elements: !38)
!38 = !{!39, !40, !41, !42, !43, !44, !45}
!39 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !37, file: !7, line: 156, baseType: !11, size: 32)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !37, file: !7, line: 157, baseType: !11, size: 32, offset: 32)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !37, file: !7, line: 158, baseType: !11, size: 32, offset: 64)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !37, file: !7, line: 159, baseType: !11, size: 32, offset: 96)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !37, file: !7, line: 160, baseType: !11, size: 32, offset: 128)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !37, file: !7, line: 161, baseType: !11, size: 32, offset: 160)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "opp", scope: !37, file: !7, line: 162, baseType: !46, size: 1600, offset: 192)
!46 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 1600, elements: !47)
!47 = !{!48}
!48 = !DISubrange(count: 50)
!49 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!50 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "SurvOpp", file: !7, line: 172, baseType: !52)
!52 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SurvOpp", file: !7, line: 166, size: 352, elements: !53)
!53 = !{!54, !55, !56, !57, !58}
!54 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !52, file: !7, line: 167, baseType: !11, size: 32)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !52, file: !7, line: 168, baseType: !11, size: 32, offset: 32)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !52, file: !7, line: 169, baseType: !11, size: 32, offset: 64)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "item7", scope: !52, file: !7, line: 170, baseType: !11, size: 32, offset: 96)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !52, file: !7, line: 171, baseType: !59, size: 224, offset: 128)
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 224, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 7)
!62 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !63, size: 32)
!63 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !64, line: 50, baseType: !65)
!64 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3")
!65 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !64, line: 47, size: 160, elements: !66)
!66 = !{!67, !71}
!67 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !65, file: !64, line: 48, baseType: !68, size: 128)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 128, elements: !69)
!69 = !{!70}
!70 = !DISubrange(count: 4)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !65, file: !64, line: 49, baseType: !34, size: 32, offset: 128)
!72 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !32, size: 64)
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 64)
!74 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !75)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !12, line: 16, baseType: !76)
!76 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!77 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!78 = !{!0, !79, !86, !91, !96, !98, !100, !105, !110, !115, !120, !125, !127, !129, !131, !136, !138, !140, !145, !147, !149, !154, !159}
!79 = !DIGlobalVariableExpression(var: !80, expr: !DIExpression())
!80 = distinct !DIGlobalVariable(scope: null, file: !81, line: 181, type: !82, isLocal: true, isDefinition: true)
!81 = !DIFile(filename: "src/menu/menu_s_b.c", directory: "/tmp/bt3")
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 112, elements: !84)
!83 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!84 = !{!85}
!85 = !DISubrange(count: 14)
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression())
!87 = distinct !DIGlobalVariable(scope: null, file: !81, line: 181, type: !88, isLocal: true, isDefinition: true)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 144, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 18)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(scope: null, file: !81, line: 183, type: !93, isLocal: true, isDefinition: true)
!93 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 160, elements: !94)
!94 = !{!95}
!95 = !DISubrange(count: 20)
!96 = !DIGlobalVariableExpression(var: !97, expr: !DIExpression())
!97 = distinct !DIGlobalVariable(scope: null, file: !81, line: 186, type: !93, isLocal: true, isDefinition: true)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(scope: null, file: !81, line: 187, type: !88, isLocal: true, isDefinition: true)
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(scope: null, file: !81, line: 195, type: !102, isLocal: true, isDefinition: true)
!102 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 96, elements: !103)
!103 = !{!104}
!104 = !DISubrange(count: 12)
!105 = !DIGlobalVariableExpression(var: !106, expr: !DIExpression())
!106 = distinct !DIGlobalVariable(scope: null, file: !81, line: 203, type: !107, isLocal: true, isDefinition: true)
!107 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 64, elements: !108)
!108 = !{!109}
!109 = !DISubrange(count: 8)
!110 = !DIGlobalVariableExpression(var: !111, expr: !DIExpression())
!111 = distinct !DIGlobalVariable(scope: null, file: !81, line: 212, type: !112, isLocal: true, isDefinition: true)
!112 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 136, elements: !113)
!113 = !{!114}
!114 = !DISubrange(count: 17)
!115 = !DIGlobalVariableExpression(var: !116, expr: !DIExpression())
!116 = distinct !DIGlobalVariable(scope: null, file: !81, line: 218, type: !117, isLocal: true, isDefinition: true)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 152, elements: !118)
!118 = !{!119}
!119 = !DISubrange(count: 19)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !81, line: 218, type: !122, isLocal: true, isDefinition: true)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 168, elements: !123)
!123 = !{!124}
!124 = !DISubrange(count: 21)
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(scope: null, file: !81, line: 225, type: !112, isLocal: true, isDefinition: true)
!127 = !DIGlobalVariableExpression(var: !128, expr: !DIExpression())
!128 = distinct !DIGlobalVariable(scope: null, file: !81, line: 227, type: !117, isLocal: true, isDefinition: true)
!129 = !DIGlobalVariableExpression(var: !130, expr: !DIExpression())
!130 = distinct !DIGlobalVariable(scope: null, file: !81, line: 231, type: !112, isLocal: true, isDefinition: true)
!131 = !DIGlobalVariableExpression(var: !132, expr: !DIExpression())
!132 = distinct !DIGlobalVariable(scope: null, file: !81, line: 239, type: !133, isLocal: true, isDefinition: true)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 120, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 15)
!136 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression())
!137 = distinct !DIGlobalVariable(scope: null, file: !81, line: 241, type: !88, isLocal: true, isDefinition: true)
!138 = !DIGlobalVariableExpression(var: !139, expr: !DIExpression())
!139 = distinct !DIGlobalVariable(scope: null, file: !81, line: 307, type: !102, isLocal: true, isDefinition: true)
!140 = !DIGlobalVariableExpression(var: !141, expr: !DIExpression())
!141 = distinct !DIGlobalVariable(scope: null, file: !81, line: 313, type: !142, isLocal: true, isDefinition: true)
!142 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 104, elements: !143)
!143 = !{!144}
!144 = !DISubrange(count: 13)
!145 = !DIGlobalVariableExpression(var: !146, expr: !DIExpression())
!146 = distinct !DIGlobalVariable(scope: null, file: !81, line: 329, type: !102, isLocal: true, isDefinition: true)
!147 = !DIGlobalVariableExpression(var: !148, expr: !DIExpression())
!148 = distinct !DIGlobalVariable(scope: null, file: !81, line: 330, type: !93, isLocal: true, isDefinition: true)
!149 = !DIGlobalVariableExpression(var: !150, expr: !DIExpression())
!150 = distinct !DIGlobalVariable(scope: null, file: !81, line: 338, type: !151, isLocal: true, isDefinition: true)
!151 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 192, elements: !152)
!152 = !{!153}
!153 = !DISubrange(count: 24)
!154 = !DIGlobalVariableExpression(var: !155, expr: !DIExpression())
!155 = distinct !DIGlobalVariable(scope: null, file: !81, line: 358, type: !156, isLocal: true, isDefinition: true)
!156 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 88, elements: !157)
!157 = !{!158}
!158 = !DISubrange(count: 11)
!159 = !DIGlobalVariableExpression(var: !160, expr: !DIExpression())
!160 = distinct !DIGlobalVariable(scope: null, file: !81, line: 359, type: !151, isLocal: true, isDefinition: true)
!161 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !162, size: 32)
!162 = !DIDerivedType(tag: DW_TAG_typedef, name: "SurvSel", file: !7, line: 199, baseType: !163)
!163 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "SurvSel", file: !7, line: 174, size: 6496, elements: !164)
!164 = !{!165, !166, !167, !168, !169, !178, !195, !196, !200, !201, !202, !203, !204, !208, !209, !210, !211, !212, !213, !214, !215, !216, !217, !218}
!165 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !163, file: !7, line: 175, baseType: !31, size: 32)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !163, file: !7, line: 176, baseType: !31, size: 32, offset: 32)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !163, file: !7, line: 177, baseType: !17, size: 32, offset: 64)
!168 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !163, file: !7, line: 178, baseType: !17, size: 32, offset: 96)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !163, file: !7, line: 179, baseType: !170, size: 4480, offset: 128)
!170 = !DICompositeType(tag: DW_TAG_array_type, baseType: !171, size: 4480, elements: !69)
!171 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !64, line: 270, baseType: !172)
!172 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !64, line: 268, size: 1120, elements: !173)
!173 = !{!174}
!174 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !172, file: !64, line: 269, baseType: !175, size: 1120)
!175 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 1120, elements: !176)
!176 = !{!177}
!177 = !DISubrange(count: 140)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !163, file: !7, line: 180, baseType: !179, size: 352, offset: 4608)
!179 = !DICompositeType(tag: DW_TAG_array_type, baseType: !180, size: 352, elements: !193)
!180 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !64, line: 27, baseType: !181)
!181 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !64, line: 20, size: 352, elements: !182)
!182 = !{!183, !184, !186, !187, !188, !189}
!183 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !181, file: !64, line: 21, baseType: !34, size: 32)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !181, file: !64, line: 22, baseType: !185, size: 32, offset: 32)
!185 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !181, file: !64, line: 23, baseType: !32, size: 32, offset: 64)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !181, file: !64, line: 24, baseType: !32, size: 32, offset: 96)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !181, file: !64, line: 25, baseType: !32, size: 32, offset: 128)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !181, file: !64, line: 26, baseType: !190, size: 192, offset: 160)
!190 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 192, elements: !191)
!191 = !{!192}
!192 = !DISubrange(count: 6)
!193 = !{!194}
!194 = !DISubrange(count: 1)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !163, file: !7, line: 181, baseType: !17, size: 32, offset: 4960)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !163, file: !7, line: 182, baseType: !197, size: 928, offset: 4992)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !34, size: 928, elements: !198)
!198 = !{!199}
!199 = !DISubrange(count: 29)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "courses", scope: !163, file: !7, line: 183, baseType: !35, size: 32, offset: 5920)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "randomChara", scope: !163, file: !7, line: 184, baseType: !49, size: 32, offset: 5952)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "opps", scope: !163, file: !7, line: 185, baseType: !50, size: 32, offset: 5984)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !163, file: !7, line: 186, baseType: !11, size: 32, offset: 6016)
!204 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !163, file: !7, line: 187, baseType: !205, size: 64, offset: 6048)
!205 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 64, elements: !206)
!206 = !{!207}
!207 = !DISubrange(count: 2)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !163, file: !7, line: 188, baseType: !11, size: 32, offset: 6112)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "unk300", scope: !163, file: !7, line: 189, baseType: !205, size: 64, offset: 6144)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !163, file: !7, line: 190, baseType: !11, size: 32, offset: 6208)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "voiceReq", scope: !163, file: !7, line: 191, baseType: !11, size: 32, offset: 6240)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLast", scope: !163, file: !7, line: 192, baseType: !11, size: 32, offset: 6272)
!213 = !DIDerivedType(tag: DW_TAG_member, name: "voiceSkip", scope: !163, file: !7, line: 193, baseType: !11, size: 32, offset: 6304)
!214 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !163, file: !7, line: 194, baseType: !11, size: 32, offset: 6336)
!215 = !DIDerivedType(tag: DW_TAG_member, name: "unk31C", scope: !163, file: !7, line: 195, baseType: !11, size: 32, offset: 6368)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !163, file: !7, line: 196, baseType: !11, size: 32, offset: 6400)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !163, file: !7, line: 197, baseType: !11, size: 32, offset: 6432)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "idle", scope: !163, file: !7, line: 198, baseType: !11, size: 32, offset: 6464)
!219 = !{i32 7, !"Dwarf Version", i32 4}
!220 = !{i32 2, !"Debug Info Version", i32 3}
!221 = !{i32 1, !"wchar_size", i32 2}
!222 = !{i32 8, !"PIC Level", i32 2}
!223 = !{i32 7, !"uwtable", i32 2}
!224 = !{i32 1, !"MaxTLSAlign", i32 65536}
!225 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!226 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!227 = distinct !DISubprogram(name: "SurvSel_SetupBattle", scope: !81, file: !81, line: 27, type: !228, scopeLine: 27, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !230, keyInstructions: true)
!228 = !DISubroutineType(types: !229)
!229 = !{null}
!230 = !{!231, !233, !234, !235, !236, !237, !238, !239, !240, !241, !244, !245, !246, !247}
!231 = !DILocalVariable(name: "items", scope: !227, file: !81, line: 28, type: !232)
!232 = !DICompositeType(tag: DW_TAG_array_type, baseType: !75, size: 128, elements: !108)
!233 = !DILocalVariable(name: "def", scope: !227, file: !81, line: 29, type: !35)
!234 = !DILocalVariable(name: "unk10", scope: !227, file: !81, line: 30, type: !11)
!235 = !DILocalVariable(name: "unk1FC", scope: !227, file: !81, line: 31, type: !11)
!236 = !DILocalVariable(name: "announcer", scope: !227, file: !81, line: 32, type: !11)
!237 = !DILocalVariable(name: "timeLimit", scope: !227, file: !81, line: 33, type: !11)
!238 = !DILocalVariable(name: "stage", scope: !227, file: !81, line: 34, type: !11)
!239 = !DILocalVariable(name: "bgm", scope: !227, file: !81, line: 35, type: !11)
!240 = !DILocalVariable(name: "i", scope: !227, file: !81, line: 36, type: !11)
!241 = !DILocalVariable(name: "opp", scope: !242, file: !81, line: 59, type: !50)
!242 = distinct !DILexicalBlock(scope: !243, file: !81, line: 58, column: 30)
!243 = distinct !DILexicalBlock(scope: !227, file: !81, line: 58, column: 5)
!244 = !DILocalVariable(name: "chara", scope: !242, file: !81, line: 60, type: !11)
!245 = !DILocalVariable(name: "n", scope: !242, file: !81, line: 61, type: !11)
!246 = !DILocalVariable(name: "j", scope: !242, file: !81, line: 62, type: !11)
!247 = !DILocalVariable(name: "id", scope: !248, file: !81, line: 68, type: !11)
!248 = distinct !DILexicalBlock(scope: !249, file: !81, line: 67, column: 33)
!249 = distinct !DILexicalBlock(scope: !242, file: !81, line: 67, column: 9)
!250 = distinct !DIAssignID()
!251 = !DILocation(line: 0, scope: !227)
!252 = !DILocation(line: 28, column: 5, scope: !227)
!253 = !DILocation(line: 29, column: 40, scope: !227)
!254 = !DILocation(line: 29, column: 50, scope: !227)
!255 = !DILocation(line: 29, column: 68, scope: !227)
!256 = !DILocation(line: 29, column: 58, scope: !227)
!257 = !DILocation(line: 29, column: 40, scope: !227, atomGroup: 1, atomRank: 2)
!258 = !DILocation(line: 38, column: 18, scope: !227)
!259 = !DILocation(line: 38, column: 23, scope: !227, atomGroup: 2, atomRank: 3)
!260 = !DILocation(line: 38, column: 23, scope: !227, atomGroup: 2, atomRank: 2)
!261 = !DILocation(line: 39, column: 19, scope: !227)
!262 = !DILocation(line: 39, column: 25, scope: !227, atomGroup: 3, atomRank: 3)
!263 = !DILocation(line: 39, column: 25, scope: !227, atomGroup: 3, atomRank: 2)
!264 = !DILocation(line: 40, column: 22, scope: !227, atomGroup: 4, atomRank: 2)
!265 = !DILocation(line: 41, column: 22, scope: !227)
!266 = !DILocation(line: 41, column: 22, scope: !227, atomGroup: 5, atomRank: 2)
!267 = !DILocation(line: 42, column: 18, scope: !227)
!268 = !DILocation(line: 42, column: 18, scope: !227, atomGroup: 6, atomRank: 2)
!269 = !DILocation(line: 43, column: 16, scope: !227)
!270 = !DILocation(line: 43, column: 16, scope: !227, atomGroup: 7, atomRank: 2)
!271 = !DILocation(line: 44, column: 19, scope: !272, atomGroup: 8, atomRank: 2)
!272 = distinct !DILexicalBlock(scope: !227, file: !81, line: 44, column: 9)
!273 = !DILocation(line: 44, column: 19, scope: !272, atomGroup: 8, atomRank: 1)
!274 = !DILocation(line: 45, column: 21, scope: !275, atomGroup: 9, atomRank: 2)
!275 = distinct !DILexicalBlock(scope: !272, file: !81, line: 44, column: 29)
!276 = !DILocation(line: 46, column: 5, scope: !275)
!277 = !DILocation(line: 47, column: 15, scope: !278, atomGroup: 10, atomRank: 2)
!278 = distinct !DILexicalBlock(scope: !227, file: !81, line: 47, column: 9)
!279 = !DILocation(line: 47, column: 15, scope: !278, atomGroup: 10, atomRank: 1)
!280 = !DILocation(line: 48, column: 17, scope: !281, atomGroup: 11, atomRank: 2)
!281 = distinct !DILexicalBlock(scope: !278, file: !81, line: 47, column: 25)
!282 = !DILocation(line: 49, column: 5, scope: !281)
!283 = !DILocation(line: 50, column: 13, scope: !284, atomGroup: 12, atomRank: 2)
!284 = distinct !DILexicalBlock(scope: !227, file: !81, line: 50, column: 9)
!285 = !DILocation(line: 50, column: 13, scope: !284, atomGroup: 12, atomRank: 1)
!286 = !DILocation(line: 53, column: 5, scope: !227)
!287 = !DILocation(line: 54, column: 5, scope: !227)
!288 = !DILocation(line: 55, column: 5, scope: !227)
!289 = !DILocation(line: 56, column: 5, scope: !227)
!290 = !DILocation(line: 57, column: 5, scope: !227)
!291 = !DILocation(line: 58, column: 5, scope: !227, atomGroup: 56, atomRank: 1)
!292 = !DILocation(line: 59, column: 41, scope: !242)
!293 = !DILocation(line: 59, column: 51, scope: !242)
!294 = !DILocation(line: 59, column: 56, scope: !242)
!295 = !DILocation(line: 59, column: 41, scope: !242, atomGroup: 17, atomRank: 2)
!296 = !DILocation(line: 0, scope: !242)
!297 = !DILocation(line: 60, column: 26, scope: !242, atomGroup: 18, atomRank: 2)
!298 = !DILocation(line: 64, column: 24, scope: !242, atomGroup: 20, atomRank: 2)
!299 = !DILocation(line: 64, column: 17, scope: !242, atomGroup: 20, atomRank: 1)
!300 = !DILocation(line: 64, column: 46, scope: !242)
!301 = !DILocation(line: 64, column: 58, scope: !242)
!302 = !DILocation(line: 64, column: 36, scope: !242)
!303 = !DILocation(line: 64, column: 17, scope: !242)
!304 = !DILocation(line: 64, column: 17, scope: !242, atomGroup: 19, atomRank: 2)
!305 = !DILocation(line: 65, column: 9, scope: !242)
!306 = !DILocation(line: 68, column: 22, scope: !248, atomGroup: 25, atomRank: 2)
!307 = !DILocation(line: 0, scope: !248)
!308 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 26, atomRank: 2)
!309 = distinct !DILexicalBlock(scope: !248, file: !81, line: 70, column: 17)
!310 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 26, atomRank: 1)
!311 = !DILocation(line: 71, column: 30, scope: !312, atomGroup: 27, atomRank: 2)
!312 = distinct !DILexicalBlock(scope: !309, file: !81, line: 70, column: 30)
!313 = !DILocation(line: 71, column: 28, scope: !312, atomGroup: 27, atomRank: 1)
!314 = !DILocation(line: 72, column: 13, scope: !312)
!315 = !DILocation(line: 68, column: 22, scope: !248)
!316 = !DILocation(line: 68, column: 22, scope: !248, atomGroup: 57, atomRank: 2)
!317 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 58, atomRank: 2)
!318 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 58, atomRank: 1)
!319 = !DILocation(line: 71, column: 30, scope: !312, atomGroup: 59, atomRank: 2)
!320 = !DILocation(line: 71, column: 24, scope: !312, atomGroup: 60, atomRank: 2)
!321 = !DILocation(line: 71, column: 17, scope: !312)
!322 = !DILocation(line: 71, column: 28, scope: !312, atomGroup: 59, atomRank: 1)
!323 = !DILocation(line: 68, column: 22, scope: !248, atomGroup: 64, atomRank: 2)
!324 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 65, atomRank: 2)
!325 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 65, atomRank: 1)
!326 = !DILocation(line: 71, column: 30, scope: !312, atomGroup: 66, atomRank: 2)
!327 = !DILocation(line: 71, column: 24, scope: !312, atomGroup: 67, atomRank: 2)
!328 = !DILocation(line: 71, column: 28, scope: !312, atomGroup: 66, atomRank: 1)
!329 = !DILocation(line: 68, column: 22, scope: !248, atomGroup: 71, atomRank: 2)
!330 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 72, atomRank: 2)
!331 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 72, atomRank: 1)
!332 = !DILocation(line: 71, column: 30, scope: !312, atomGroup: 73, atomRank: 2)
!333 = !DILocation(line: 71, column: 24, scope: !312, atomGroup: 74, atomRank: 2)
!334 = !DILocation(line: 71, column: 28, scope: !312, atomGroup: 73, atomRank: 1)
!335 = !DILocation(line: 68, column: 22, scope: !248, atomGroup: 78, atomRank: 2)
!336 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 79, atomRank: 2)
!337 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 79, atomRank: 1)
!338 = !DILocation(line: 71, column: 30, scope: !312, atomGroup: 80, atomRank: 2)
!339 = !DILocation(line: 71, column: 24, scope: !312, atomGroup: 81, atomRank: 2)
!340 = !DILocation(line: 71, column: 28, scope: !312, atomGroup: 80, atomRank: 1)
!341 = !DILocation(line: 68, column: 22, scope: !248, atomGroup: 85, atomRank: 2)
!342 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 86, atomRank: 2)
!343 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 86, atomRank: 1)
!344 = !DILocation(line: 71, column: 30, scope: !312, atomGroup: 87, atomRank: 2)
!345 = !DILocation(line: 71, column: 24, scope: !312, atomGroup: 88, atomRank: 2)
!346 = !DILocation(line: 71, column: 28, scope: !312, atomGroup: 87, atomRank: 1)
!347 = !DILocation(line: 68, column: 22, scope: !248, atomGroup: 92, atomRank: 2)
!348 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 93, atomRank: 2)
!349 = !DILocation(line: 70, column: 20, scope: !309, atomGroup: 93, atomRank: 1)
!350 = !DILocation(line: 71, column: 30, scope: !312, atomGroup: 94, atomRank: 2)
!351 = !DILocation(line: 71, column: 28, scope: !312, atomGroup: 94, atomRank: 1)
!352 = !DILocation(line: 74, column: 18, scope: !353)
!353 = distinct !DILexicalBlock(scope: !242, file: !81, line: 74, column: 13)
!354 = !DILocation(line: 74, column: 24, scope: !353, atomGroup: 31, atomRank: 2)
!355 = !DILocation(line: 74, column: 24, scope: !353, atomGroup: 31, atomRank: 1)
!356 = !DILocation(line: 0, scope: !353)
!357 = distinct !DIAssignID()
!358 = !DILocation(line: 79, column: 54, scope: !242)
!359 = !DILocation(line: 79, column: 71, scope: !242)
!360 = !DILocation(line: 79, column: 9, scope: !242)
!361 = !DILocation(line: 58, column: 26, scope: !243, atomGroup: 34, atomRank: 2)
!362 = !DILocation(line: 58, column: 19, scope: !243, atomGroup: 15, atomRank: 1)
!363 = !DILocation(line: 58, column: 5, scope: !227, atomGroup: 16, atomRank: 1)
!364 = distinct !{!364, !365, !366}
!365 = !DILocation(line: 58, column: 5, scope: !227)
!366 = !DILocation(line: 80, column: 5, scope: !227)
!367 = !DILocation(line: 81, column: 35, scope: !227)
!368 = !DILocation(line: 81, column: 47, scope: !227)
!369 = !DILocation(line: 81, column: 56, scope: !227, atomGroup: 36, atomRank: 1)
!370 = !DILocation(line: 82, column: 35, scope: !227)
!371 = !DILocation(line: 82, column: 47, scope: !227)
!372 = !DILocation(line: 82, column: 54, scope: !227, atomGroup: 37, atomRank: 1)
!373 = !DILocation(line: 83, column: 1, scope: !227)
!374 = !DILocation(line: 83, column: 1, scope: !227, atomGroup: 38, atomRank: 1)
!375 = !DISubprogram(name: "Rand_Range", scope: !64, file: !64, line: 98, type: !376, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!376 = !DISubroutineType(types: !377)
!377 = !{!32, !32}
!378 = !DISubprogram(name: "Battle_ClearWork", scope: !7, file: !7, line: 42, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!379 = !DISubprogram(name: "BattleSetup_SetRule", scope: !7, file: !7, line: 43, type: !380, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!380 = !DISubroutineType(types: !381)
!381 = !{null, !11, !11, !11, !11, !11, !11, !11}
!382 = !DISubprogram(name: "BattleSetup_SetSide", scope: !7, file: !7, line: 45, type: !383, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!383 = !DISubroutineType(types: !384)
!384 = !{null, !11, !11, !11, !11, !11, !11, !11, !385}
!385 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!386 = !DISubprogram(name: "BattleSetup_SetMember", scope: !7, file: !7, line: 47, type: !387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!387 = !DISubroutineType(types: !388)
!388 = !{null, !11, !11, !11, !11, !11, !11, !389, !385}
!389 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !12, line: 21, baseType: !390)
!390 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!391 = !DISubprogram(name: "memset", scope: !64, file: !64, line: 88, type: !392, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!392 = !DISubroutineType(types: !393)
!393 = !{!385, !385, !11, !32}
!394 = !DISubprogram(name: "BattleSetup_SetPoolMember", scope: !7, file: !7, line: 49, type: !387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!395 = distinct !DISubprogram(name: "SurvSel_Init", scope: !81, file: !81, line: 90, type: !396, scopeLine: 90, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !398, keyInstructions: true)
!396 = !DISubroutineType(types: !397)
!397 = !{null, !11}
!398 = !{!399, !400, !401}
!399 = !DILocalVariable(name: "section", arg: 1, scope: !395, file: !81, line: 90, type: !11)
!400 = !DILocalVariable(name: "res", scope: !395, file: !81, line: 91, type: !62)
!401 = !DILocalVariable(name: "i", scope: !395, file: !81, line: 92, type: !11)
!402 = distinct !DIAssignID()
!403 = !DILocation(line: 0, scope: !395)
!404 = !DILocation(line: 91, column: 5, scope: !395)
!405 = distinct !DIAssignID()
!406 = !DILocation(line: 94, column: 16, scope: !395, atomGroup: 2, atomRank: 3)
!407 = !DILocation(line: 94, column: 16, scope: !395, atomGroup: 2, atomRank: 2)
!408 = !DILocation(line: 94, column: 14, scope: !395, atomGroup: 2, atomRank: 1)
!409 = !DILocation(line: 95, column: 5, scope: !395)
!410 = !DILocation(line: 96, column: 69, scope: !395)
!411 = !DILocation(line: 96, column: 84, scope: !395)
!412 = !DILocation(line: 96, column: 136, scope: !395)
!413 = !DILocation(line: 96, column: 80, scope: !395, atomGroup: 3, atomRank: 2)
!414 = !DILocation(line: 96, column: 5, scope: !395)
!415 = !DILocation(line: 96, column: 20, scope: !395, atomGroup: 3, atomRank: 1)
!416 = !DILocation(line: 97, column: 35, scope: !395)
!417 = !DILocation(line: 97, column: 45, scope: !395)
!418 = !DILocation(line: 97, column: 21, scope: !395, atomGroup: 4, atomRank: 3)
!419 = !DILocation(line: 97, column: 21, scope: !395, atomGroup: 4, atomRank: 2)
!420 = !DILocation(line: 97, column: 5, scope: !395)
!421 = !DILocation(line: 97, column: 15, scope: !395)
!422 = !DILocation(line: 97, column: 19, scope: !395, atomGroup: 4, atomRank: 1)
!423 = !DILocation(line: 98, column: 79, scope: !395)
!424 = !DILocation(line: 98, column: 89, scope: !395)
!425 = !DILocation(line: 98, column: 98, scope: !395)
!426 = !DILocation(line: 98, column: 149, scope: !395)
!427 = !DILocation(line: 98, column: 94, scope: !395, atomGroup: 5, atomRank: 2)
!428 = !DILocation(line: 98, column: 15, scope: !395)
!429 = !DILocation(line: 98, column: 23, scope: !395, atomGroup: 5, atomRank: 1)
!430 = !DILocation(line: 99, column: 76, scope: !395)
!431 = !DILocation(line: 99, column: 86, scope: !395)
!432 = !DILocation(line: 99, column: 95, scope: !395)
!433 = !DILocation(line: 99, column: 146, scope: !395)
!434 = !DILocation(line: 99, column: 91, scope: !395, atomGroup: 6, atomRank: 2)
!435 = !DILocation(line: 99, column: 15, scope: !395)
!436 = !DILocation(line: 99, column: 27, scope: !395, atomGroup: 6, atomRank: 1)
!437 = !DILocation(line: 100, column: 73, scope: !395)
!438 = !DILocation(line: 100, column: 83, scope: !395)
!439 = !DILocation(line: 100, column: 92, scope: !395)
!440 = !DILocation(line: 100, column: 143, scope: !395)
!441 = !DILocation(line: 100, column: 88, scope: !395, atomGroup: 7, atomRank: 2)
!442 = !DILocation(line: 100, column: 15, scope: !395)
!443 = !DILocation(line: 100, column: 20, scope: !395, atomGroup: 7, atomRank: 1)
!444 = !DILocation(line: 101, column: 62, scope: !395)
!445 = !DILocation(line: 101, column: 72, scope: !395)
!446 = !DILocation(line: 101, column: 81, scope: !395)
!447 = !DILocation(line: 101, column: 131, scope: !395)
!448 = !DILocation(line: 101, column: 77, scope: !395, atomGroup: 8, atomRank: 2)
!449 = !DILocation(line: 101, column: 9, scope: !395, atomGroup: 8, atomRank: 1)
!450 = distinct !DIAssignID()
!451 = !DILocation(line: 101, column: 165, scope: !395)
!452 = !DILocation(line: 101, column: 139, scope: !395)
!453 = !DILocation(line: 102, column: 20, scope: !395, atomGroup: 9, atomRank: 2)
!454 = !DILocation(line: 102, column: 5, scope: !395)
!455 = !DILocation(line: 102, column: 15, scope: !395)
!456 = !DILocation(line: 102, column: 18, scope: !395, atomGroup: 9, atomRank: 1)
!457 = !DILocation(line: 103, column: 62, scope: !395)
!458 = !DILocation(line: 103, column: 72, scope: !395)
!459 = !DILocation(line: 103, column: 81, scope: !395)
!460 = !DILocation(line: 103, column: 131, scope: !395)
!461 = !DILocation(line: 103, column: 77, scope: !395, atomGroup: 10, atomRank: 2)
!462 = !DILocation(line: 103, column: 9, scope: !395, atomGroup: 10, atomRank: 1)
!463 = distinct !DIAssignID()
!464 = !DILocation(line: 103, column: 165, scope: !395)
!465 = !DILocation(line: 103, column: 139, scope: !395)
!466 = !DILocation(line: 104, column: 27, scope: !395)
!467 = !DILocation(line: 104, column: 33, scope: !395)
!468 = !DILocation(line: 104, column: 5, scope: !395)
!469 = !DILocation(line: 104, column: 23, scope: !395, atomGroup: 11, atomRank: 1)
!470 = !DILocation(line: 105, column: 27, scope: !395)
!471 = !DILocation(line: 105, column: 33, scope: !395)
!472 = !DILocation(line: 105, column: 37, scope: !395, atomGroup: 12, atomRank: 2)
!473 = !DILocation(line: 105, column: 5, scope: !395)
!474 = !DILocation(line: 105, column: 23, scope: !395, atomGroup: 12, atomRank: 1)
!475 = !DILocation(line: 106, column: 27, scope: !395)
!476 = !DILocation(line: 106, column: 33, scope: !395)
!477 = !DILocation(line: 106, column: 37, scope: !395, atomGroup: 13, atomRank: 2)
!478 = !DILocation(line: 106, column: 5, scope: !395)
!479 = !DILocation(line: 106, column: 23, scope: !395, atomGroup: 13, atomRank: 1)
!480 = !DILocation(line: 107, column: 62, scope: !395)
!481 = !DILocation(line: 107, column: 72, scope: !395)
!482 = !DILocation(line: 107, column: 81, scope: !395)
!483 = !DILocation(line: 107, column: 131, scope: !395)
!484 = !DILocation(line: 107, column: 77, scope: !395, atomGroup: 14, atomRank: 2)
!485 = !DILocation(line: 107, column: 9, scope: !395, atomGroup: 14, atomRank: 1)
!486 = distinct !DIAssignID()
!487 = !DILocation(line: 107, column: 165, scope: !395)
!488 = !DILocation(line: 107, column: 139, scope: !395)
!489 = !DILocation(line: 108, column: 26, scope: !395)
!490 = !DILocation(line: 108, column: 32, scope: !395)
!491 = !DILocation(line: 108, column: 5, scope: !395)
!492 = !DILocation(line: 108, column: 15, scope: !395)
!493 = !DILocation(line: 108, column: 22, scope: !395, atomGroup: 15, atomRank: 1)
!494 = !DILocation(line: 109, column: 26, scope: !395)
!495 = !DILocation(line: 109, column: 32, scope: !395)
!496 = !DILocation(line: 109, column: 36, scope: !395, atomGroup: 16, atomRank: 2)
!497 = !DILocation(line: 109, column: 5, scope: !395)
!498 = !DILocation(line: 109, column: 22, scope: !395, atomGroup: 16, atomRank: 1)
!499 = !DILocation(line: 110, column: 27, scope: !395)
!500 = !DILocation(line: 110, column: 33, scope: !395)
!501 = !DILocation(line: 110, column: 37, scope: !395, atomGroup: 17, atomRank: 2)
!502 = !DILocation(line: 110, column: 5, scope: !395)
!503 = !DILocation(line: 110, column: 23, scope: !395, atomGroup: 17, atomRank: 1)
!504 = !DILocation(line: 111, column: 27, scope: !395)
!505 = !DILocation(line: 111, column: 33, scope: !395)
!506 = !DILocation(line: 111, column: 37, scope: !395, atomGroup: 18, atomRank: 2)
!507 = !DILocation(line: 111, column: 5, scope: !395)
!508 = !DILocation(line: 111, column: 23, scope: !395, atomGroup: 18, atomRank: 1)
!509 = !DILocation(line: 112, column: 27, scope: !395)
!510 = !DILocation(line: 112, column: 33, scope: !395)
!511 = !DILocation(line: 112, column: 37, scope: !395, atomGroup: 19, atomRank: 2)
!512 = !DILocation(line: 112, column: 5, scope: !395)
!513 = !DILocation(line: 112, column: 23, scope: !395, atomGroup: 19, atomRank: 1)
!514 = !DILocation(line: 113, column: 27, scope: !395)
!515 = !DILocation(line: 113, column: 33, scope: !395)
!516 = !DILocation(line: 113, column: 37, scope: !395, atomGroup: 20, atomRank: 2)
!517 = !DILocation(line: 113, column: 5, scope: !395)
!518 = !DILocation(line: 113, column: 23, scope: !395, atomGroup: 20, atomRank: 1)
!519 = !DILocation(line: 114, column: 27, scope: !395)
!520 = !DILocation(line: 114, column: 33, scope: !395)
!521 = !DILocation(line: 114, column: 37, scope: !395, atomGroup: 21, atomRank: 2)
!522 = !DILocation(line: 114, column: 5, scope: !395)
!523 = !DILocation(line: 114, column: 23, scope: !395, atomGroup: 21, atomRank: 1)
!524 = !DILocation(line: 115, column: 26, scope: !395)
!525 = !DILocation(line: 115, column: 32, scope: !395)
!526 = !DILocation(line: 115, column: 36, scope: !395, atomGroup: 22, atomRank: 2)
!527 = !DILocation(line: 115, column: 5, scope: !395)
!528 = !DILocation(line: 115, column: 22, scope: !395, atomGroup: 22, atomRank: 1)
!529 = !DILocation(line: 116, column: 27, scope: !395)
!530 = !DILocation(line: 116, column: 33, scope: !395)
!531 = !DILocation(line: 116, column: 37, scope: !395, atomGroup: 23, atomRank: 2)
!532 = !DILocation(line: 116, column: 5, scope: !395)
!533 = !DILocation(line: 116, column: 23, scope: !395, atomGroup: 23, atomRank: 1)
!534 = !DILocation(line: 117, column: 27, scope: !395)
!535 = !DILocation(line: 117, column: 33, scope: !395)
!536 = !DILocation(line: 117, column: 37, scope: !395, atomGroup: 24, atomRank: 2)
!537 = !DILocation(line: 117, column: 5, scope: !395)
!538 = !DILocation(line: 117, column: 23, scope: !395, atomGroup: 24, atomRank: 1)
!539 = !DILocation(line: 118, column: 26, scope: !395)
!540 = !DILocation(line: 118, column: 32, scope: !395)
!541 = !DILocation(line: 118, column: 36, scope: !395, atomGroup: 25, atomRank: 2)
!542 = !DILocation(line: 118, column: 5, scope: !395)
!543 = !DILocation(line: 118, column: 22, scope: !395, atomGroup: 25, atomRank: 1)
!544 = !DILocation(line: 119, column: 26, scope: !395)
!545 = !DILocation(line: 119, column: 32, scope: !395)
!546 = !DILocation(line: 119, column: 36, scope: !395, atomGroup: 26, atomRank: 2)
!547 = !DILocation(line: 119, column: 5, scope: !395)
!548 = !DILocation(line: 119, column: 22, scope: !395, atomGroup: 26, atomRank: 1)
!549 = !DILocation(line: 120, column: 27, scope: !395)
!550 = !DILocation(line: 120, column: 33, scope: !395)
!551 = !DILocation(line: 120, column: 37, scope: !395, atomGroup: 27, atomRank: 2)
!552 = !DILocation(line: 120, column: 5, scope: !395)
!553 = !DILocation(line: 120, column: 23, scope: !395, atomGroup: 27, atomRank: 1)
!554 = !DILocation(line: 121, column: 27, scope: !395)
!555 = !DILocation(line: 121, column: 33, scope: !395)
!556 = !DILocation(line: 121, column: 37, scope: !395, atomGroup: 28, atomRank: 2)
!557 = !DILocation(line: 121, column: 5, scope: !395)
!558 = !DILocation(line: 121, column: 23, scope: !395, atomGroup: 28, atomRank: 1)
!559 = !DILocation(line: 122, column: 26, scope: !395)
!560 = !DILocation(line: 122, column: 32, scope: !395)
!561 = !DILocation(line: 122, column: 36, scope: !395, atomGroup: 29, atomRank: 2)
!562 = !DILocation(line: 122, column: 5, scope: !395)
!563 = !DILocation(line: 122, column: 22, scope: !395, atomGroup: 29, atomRank: 1)
!564 = !DILocation(line: 123, column: 26, scope: !395)
!565 = !DILocation(line: 123, column: 32, scope: !395)
!566 = !DILocation(line: 123, column: 36, scope: !395, atomGroup: 30, atomRank: 2)
!567 = !DILocation(line: 123, column: 5, scope: !395)
!568 = !DILocation(line: 123, column: 22, scope: !395, atomGroup: 30, atomRank: 1)
!569 = !DILocation(line: 124, column: 26, scope: !395)
!570 = !DILocation(line: 124, column: 32, scope: !395)
!571 = !DILocation(line: 124, column: 36, scope: !395, atomGroup: 31, atomRank: 2)
!572 = !DILocation(line: 124, column: 5, scope: !395)
!573 = !DILocation(line: 124, column: 22, scope: !395, atomGroup: 31, atomRank: 1)
!574 = !DILocation(line: 125, column: 27, scope: !395)
!575 = !DILocation(line: 125, column: 33, scope: !395)
!576 = !DILocation(line: 125, column: 37, scope: !395, atomGroup: 32, atomRank: 2)
!577 = !DILocation(line: 125, column: 5, scope: !395)
!578 = !DILocation(line: 125, column: 23, scope: !395, atomGroup: 32, atomRank: 1)
!579 = !DILocation(line: 126, column: 27, scope: !395)
!580 = !DILocation(line: 126, column: 33, scope: !395)
!581 = !DILocation(line: 126, column: 37, scope: !395, atomGroup: 33, atomRank: 2)
!582 = !DILocation(line: 126, column: 5, scope: !395)
!583 = !DILocation(line: 126, column: 23, scope: !395, atomGroup: 33, atomRank: 1)
!584 = !DILocation(line: 127, column: 26, scope: !395)
!585 = !DILocation(line: 127, column: 32, scope: !395)
!586 = !DILocation(line: 127, column: 36, scope: !395, atomGroup: 34, atomRank: 2)
!587 = !DILocation(line: 127, column: 5, scope: !395)
!588 = !DILocation(line: 127, column: 22, scope: !395, atomGroup: 34, atomRank: 1)
!589 = !DILocation(line: 128, column: 27, scope: !395)
!590 = !DILocation(line: 128, column: 33, scope: !395)
!591 = !DILocation(line: 128, column: 37, scope: !395, atomGroup: 35, atomRank: 2)
!592 = !DILocation(line: 128, column: 5, scope: !395)
!593 = !DILocation(line: 128, column: 23, scope: !395, atomGroup: 35, atomRank: 1)
!594 = !DILocation(line: 129, column: 27, scope: !395)
!595 = !DILocation(line: 129, column: 33, scope: !395)
!596 = !DILocation(line: 129, column: 37, scope: !395, atomGroup: 36, atomRank: 2)
!597 = !DILocation(line: 129, column: 5, scope: !395)
!598 = !DILocation(line: 129, column: 23, scope: !395, atomGroup: 36, atomRank: 1)
!599 = !DILocation(line: 130, column: 27, scope: !395)
!600 = !DILocation(line: 130, column: 33, scope: !395)
!601 = !DILocation(line: 130, column: 37, scope: !395, atomGroup: 37, atomRank: 2)
!602 = !DILocation(line: 130, column: 5, scope: !395)
!603 = !DILocation(line: 130, column: 23, scope: !395, atomGroup: 37, atomRank: 1)
!604 = !DILocation(line: 131, column: 5, scope: !395)
!605 = !DILocation(line: 131, column: 22, scope: !395, atomGroup: 38, atomRank: 1)
!606 = !DILocation(line: 132, column: 5, scope: !395)
!607 = !DILocation(line: 132, column: 23, scope: !395, atomGroup: 39, atomRank: 1)
!608 = !DILocation(line: 133, column: 5, scope: !395)
!609 = !DILocation(line: 133, column: 23, scope: !395, atomGroup: 40, atomRank: 1)
!610 = !DILocation(line: 134, column: 19, scope: !395)
!611 = !DILocation(line: 134, column: 29, scope: !395)
!612 = !DILocation(line: 134, column: 18, scope: !395)
!613 = !DILocation(line: 134, column: 73, scope: !395)
!614 = !DILocation(line: 134, column: 82, scope: !395)
!615 = !DILocation(line: 134, column: 132, scope: !395)
!616 = !DILocation(line: 134, column: 78, scope: !395)
!617 = !DILocation(line: 134, column: 39, scope: !395)
!618 = !DILocation(line: 134, column: 150, scope: !395)
!619 = !DILocation(line: 134, column: 140, scope: !395)
!620 = !DILocation(line: 134, column: 5, scope: !395)
!621 = !DILocation(line: 135, column: 17, scope: !395)
!622 = !DILocation(line: 135, column: 27, scope: !395)
!623 = !DILocation(line: 135, column: 16, scope: !395)
!624 = !DILocation(line: 135, column: 5, scope: !395)
!625 = !DILocation(line: 136, column: 23, scope: !395)
!626 = !DILocation(line: 136, column: 35, scope: !395, atomGroup: 41, atomRank: 2)
!627 = !DILocation(line: 136, column: 5, scope: !395)
!628 = !DILocation(line: 136, column: 15, scope: !395)
!629 = !DILocation(line: 136, column: 21, scope: !395, atomGroup: 41, atomRank: 1)
!630 = !DILocation(line: 137, column: 62, scope: !395)
!631 = !DILocation(line: 137, column: 72, scope: !395)
!632 = !DILocation(line: 137, column: 81, scope: !395)
!633 = !DILocation(line: 137, column: 131, scope: !395)
!634 = !DILocation(line: 137, column: 77, scope: !395, atomGroup: 42, atomRank: 2)
!635 = !DILocation(line: 137, column: 9, scope: !395, atomGroup: 42, atomRank: 1)
!636 = distinct !DIAssignID()
!637 = !DILocation(line: 137, column: 165, scope: !395)
!638 = !DILocation(line: 137, column: 139, scope: !395)
!639 = !DILocation(line: 138, column: 42, scope: !395)
!640 = !DILocation(line: 138, column: 52, scope: !395)
!641 = !DILocation(line: 138, column: 61, scope: !395)
!642 = !DILocation(line: 138, column: 111, scope: !395)
!643 = !DILocation(line: 138, column: 57, scope: !395)
!644 = !DILocation(line: 138, column: 18, scope: !395)
!645 = !DILocation(line: 138, column: 119, scope: !395)
!646 = !DILocation(line: 138, column: 5, scope: !395)
!647 = !DILocation(line: 139, column: 5, scope: !395)
!648 = !DILocation(line: 140, column: 46, scope: !395)
!649 = !DILocation(line: 140, column: 56, scope: !395)
!650 = !DILocation(line: 140, column: 65, scope: !395)
!651 = !DILocation(line: 140, column: 116, scope: !395)
!652 = !DILocation(line: 140, column: 61, scope: !395, atomGroup: 43, atomRank: 2)
!653 = !DILocation(line: 140, column: 15, scope: !395)
!654 = !DILocation(line: 140, column: 20, scope: !395, atomGroup: 43, atomRank: 1)
!655 = !DILocation(line: 141, column: 51, scope: !395)
!656 = !DILocation(line: 141, column: 61, scope: !395)
!657 = !DILocation(line: 141, column: 70, scope: !395)
!658 = !DILocation(line: 141, column: 121, scope: !395)
!659 = !DILocation(line: 141, column: 66, scope: !395, atomGroup: 44, atomRank: 2)
!660 = !DILocation(line: 141, column: 15, scope: !395)
!661 = !DILocation(line: 141, column: 25, scope: !395, atomGroup: 44, atomRank: 1)
!662 = !DILocation(line: 143, column: 23, scope: !663)
!663 = distinct !DILexicalBlock(scope: !664, file: !81, line: 142, column: 29)
!664 = distinct !DILexicalBlock(scope: !395, file: !81, line: 142, column: 5)
!665 = !DILocation(line: 143, column: 33, scope: !663)
!666 = !DILocation(line: 143, column: 22, scope: !663)
!667 = !DILocation(line: 143, column: 51, scope: !663)
!668 = !DILocation(line: 143, column: 41, scope: !663)
!669 = !DILocation(line: 143, column: 9, scope: !663)
!670 = !DILocation(line: 144, column: 27, scope: !663)
!671 = !DILocation(line: 144, column: 37, scope: !663)
!672 = !DILocation(line: 144, column: 26, scope: !663)
!673 = !DILocation(line: 144, column: 9, scope: !663)
!674 = !DILocation(line: 146, column: 5, scope: !395)
!675 = !DILocation(line: 146, column: 15, scope: !395)
!676 = !DILocation(line: 146, column: 25, scope: !395, atomGroup: 50, atomRank: 1)
!677 = !DILocation(line: 147, column: 5, scope: !395)
!678 = !DILocation(line: 147, column: 15, scope: !395)
!679 = !DILocation(line: 147, column: 25, scope: !395, atomGroup: 51, atomRank: 1)
!680 = !DILocation(line: 148, column: 1, scope: !395)
!681 = !DILocation(line: 148, column: 1, scope: !395, atomGroup: 52, atomRank: 1)
!682 = !DISubprogram(name: "Heap_Alloc", scope: !64, file: !64, line: 90, type: !683, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!683 = !DISubroutineType(types: !684)
!684 = !{!385, !11, !32, !11, !11}
!685 = !DISubprogram(name: "Sprite_Unpack", scope: !64, file: !64, line: 92, type: !686, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!686 = !DISubroutineType(types: !687)
!687 = !{!385, !385, !385, !688}
!688 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!689 = !DISubprogram(name: "Res_RelocateOffsets", scope: !64, file: !64, line: 94, type: !690, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!690 = !DISubroutineType(types: !691)
!691 = !{null, !385, !385, !385}
!692 = !DISubprogram(name: "Flash_Create", scope: !64, file: !64, line: 99, type: !693, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!693 = !DISubroutineType(types: !694)
!694 = !{null, !695, !385, !385}
!695 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !180, size: 64)
!696 = !DISubprogram(name: "Flash_Play", scope: !64, file: !64, line: 103, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!697 = !DISubroutineType(types: !698)
!698 = !{null, !695, !11}
!699 = !DISubprogram(name: "Rand_Libc", scope: !7, file: !7, line: 31, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!700 = !DISubroutineType(types: !701)
!701 = !{!11}
!702 = !DISubprogram(name: "IconWin_Init", scope: !64, file: !64, line: 121, type: !703, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DISubroutineType(types: !704)
!704 = !{null, !385, !385}
!705 = !DISubprogram(name: "IconWin_Open", scope: !64, file: !64, line: 122, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = !DISubprogram(name: "TextBox_Init", scope: !7, file: !7, line: 32, type: !707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!707 = !DISubroutineType(types: !708)
!708 = !{null, !709, !385, !32}
!709 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !171, size: 64)
!710 = !DISubprogram(name: "TextBox_SetUnk50", scope: !7, file: !7, line: 33, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!711 = !DISubroutineType(types: !712)
!712 = !{null, !709, !11}
!713 = distinct !DISubprogram(name: "SurvSel_Term", scope: !81, file: !81, line: 151, type: !228, scopeLine: 151, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !714, keyInstructions: true)
!714 = !{!715}
!715 = !DILocalVariable(name: "i", scope: !713, file: !81, line: 152, type: !11)
!716 = !DILocation(line: 154, column: 5, scope: !713)
!717 = !DILocation(line: 0, scope: !713)
!718 = !DILocation(line: 156, column: 24, scope: !719)
!719 = distinct !DILexicalBlock(scope: !720, file: !81, line: 155, column: 29)
!720 = distinct !DILexicalBlock(scope: !713, file: !81, line: 155, column: 5)
!721 = !DILocation(line: 156, column: 34, scope: !719)
!722 = !DILocation(line: 156, column: 23, scope: !719)
!723 = !DILocation(line: 156, column: 9, scope: !719)
!724 = !DILocation(line: 158, column: 9, scope: !725)
!725 = distinct !DILexicalBlock(scope: !713, file: !81, line: 158, column: 9)
!726 = !DILocation(line: 158, column: 19, scope: !725)
!727 = !DILocation(line: 158, column: 23, scope: !725, atomGroup: 6, atomRank: 2)
!728 = !DILocation(line: 158, column: 23, scope: !725, atomGroup: 6, atomRank: 1)
!729 = !DILocation(line: 159, column: 19, scope: !730)
!730 = distinct !DILexicalBlock(scope: !725, file: !81, line: 158, column: 29)
!731 = !DILocation(line: 159, column: 9, scope: !730)
!732 = !DILocation(line: 160, column: 9, scope: !730)
!733 = !DILocation(line: 160, column: 19, scope: !730)
!734 = !DILocation(line: 160, column: 23, scope: !730, atomGroup: 7, atomRank: 1)
!735 = !DILocation(line: 162, column: 9, scope: !736)
!736 = distinct !DILexicalBlock(scope: !713, file: !81, line: 162, column: 9)
!737 = !DILocation(line: 161, column: 5, scope: !730)
!738 = !DILocation(line: 162, column: 18, scope: !736, atomGroup: 8, atomRank: 2)
!739 = !DILocation(line: 162, column: 18, scope: !736, atomGroup: 8, atomRank: 1)
!740 = !DILocation(line: 163, column: 19, scope: !741)
!741 = distinct !DILexicalBlock(scope: !736, file: !81, line: 162, column: 24)
!742 = !DILocation(line: 163, column: 9, scope: !741)
!743 = !DILocation(line: 164, column: 18, scope: !741, atomGroup: 9, atomRank: 1)
!744 = !DILocation(line: 165, column: 5, scope: !741)
!745 = !DILocation(line: 166, column: 1, scope: !713, atomGroup: 10, atomRank: 1)
!746 = !DISubprogram(name: "IconWin_Term", scope: !64, file: !64, line: 125, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!747 = !DISubprogram(name: "Flash_Destroy", scope: !64, file: !64, line: 100, type: !748, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!748 = !DISubroutineType(types: !749)
!749 = !{null, !695}
!750 = !DISubprogram(name: "Heap_Free", scope: !64, file: !64, line: 91, type: !751, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!751 = !DISubroutineType(types: !752)
!752 = !{null, !385}
!753 = distinct !DISubprogram(name: "SurvSel_Draw", scope: !81, file: !81, line: 169, type: !228, scopeLine: 169, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !754, keyInstructions: true)
!754 = !{!755, !761, !770, !774, !776, !777, !778, !779, !780, !781}
!755 = !DILocalVariable(name: "ref", scope: !753, file: !81, line: 170, type: !756)
!756 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !64, line: 35, baseType: !757)
!757 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !64, line: 32, size: 64, elements: !758)
!758 = !{!759, !760}
!759 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !757, file: !64, line: 33, baseType: !11, size: 32)
!760 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !757, file: !64, line: 34, baseType: !11, size: 32, offset: 32)
!761 = !DILocalVariable(name: "uv", scope: !753, file: !81, line: 171, type: !762)
!762 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !64, line: 44, baseType: !763)
!763 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !64, line: 38, size: 160, elements: !764)
!764 = !{!765, !766, !767, !768, !769}
!765 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !763, file: !64, line: 39, baseType: !11, size: 32)
!766 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !763, file: !64, line: 40, baseType: !11, size: 32, offset: 32)
!767 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !763, file: !64, line: 41, baseType: !11, size: 32, offset: 64)
!768 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !763, file: !64, line: 42, baseType: !11, size: 32, offset: 96)
!769 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !763, file: !64, line: 43, baseType: !11, size: 32, offset: 128)
!770 = !DILocalVariable(name: "name", scope: !753, file: !81, line: 172, type: !771)
!771 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 512, elements: !772)
!772 = !{!773}
!773 = !DISubrange(count: 64)
!774 = !DILocalVariable(name: "flash", scope: !753, file: !81, line: 173, type: !775)
!775 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !180, size: 32)
!776 = !DILocalVariable(name: "i", scope: !753, file: !81, line: 174, type: !11)
!777 = !DILocalVariable(name: "n", scope: !753, file: !81, line: 175, type: !11)
!778 = !DILocalVariable(name: "t0", scope: !753, file: !81, line: 176, type: !11)
!779 = !DILocalVariable(name: "t1", scope: !753, file: !81, line: 176, type: !11)
!780 = !DILocalVariable(name: "t2", scope: !753, file: !81, line: 176, type: !11)
!781 = !DILocalVariable(name: "rank", scope: !753, file: !81, line: 177, type: !11)
!782 = distinct !DIAssignID()
!783 = !DILocation(line: 0, scope: !753)
!784 = distinct !DIAssignID()
!785 = distinct !DIAssignID()
!786 = !DILocation(line: 170, column: 5, scope: !753)
!787 = !DILocation(line: 171, column: 5, scope: !753)
!788 = !DILocation(line: 172, column: 5, scope: !753)
!789 = !DILocation(line: 179, column: 24, scope: !753)
!790 = !DILocation(line: 179, column: 34, scope: !753)
!791 = !DILocation(line: 179, column: 5, scope: !753)
!792 = !DILocation(line: 180, column: 14, scope: !753)
!793 = !DILocation(line: 180, column: 24, scope: !753)
!794 = !DILocation(line: 181, column: 21, scope: !753)
!795 = !DILocation(line: 181, column: 5, scope: !753)
!796 = !DILocation(line: 182, column: 35, scope: !753)
!797 = !DILocation(line: 182, column: 45, scope: !753)
!798 = !DILocation(line: 182, column: 34, scope: !753)
!799 = !DILocation(line: 182, column: 5, scope: !753)
!800 = !DILocation(line: 183, column: 5, scope: !753)
!801 = !DILocation(line: 184, column: 34, scope: !753)
!802 = !DILocation(line: 184, column: 44, scope: !753)
!803 = !DILocation(line: 184, column: 33, scope: !753)
!804 = !DILocation(line: 184, column: 5, scope: !753)
!805 = !DILocation(line: 185, column: 5, scope: !753, atomGroup: 112, atomRank: 1)
!806 = !DILocation(line: 186, column: 48, scope: !807)
!807 = distinct !DILexicalBlock(scope: !808, file: !81, line: 185, column: 29)
!808 = distinct !DILexicalBlock(scope: !753, file: !81, line: 185, column: 5)
!809 = !DILocation(line: 186, column: 9, scope: !807)
!810 = !DILocation(line: 187, column: 9, scope: !807)
!811 = !DILocation(line: 188, column: 49, scope: !807)
!812 = !DILocation(line: 188, column: 59, scope: !807)
!813 = !DILocation(line: 188, column: 69, scope: !807)
!814 = !DILocation(line: 188, column: 58, scope: !807)
!815 = !DILocation(line: 188, column: 9, scope: !807)
!816 = !DILocation(line: 189, column: 16, scope: !807)
!817 = !DILocation(line: 189, column: 35, scope: !807)
!818 = !DILocation(line: 189, column: 35, scope: !807, atomGroup: 5, atomRank: 3)
!819 = !DILocation(line: 189, column: 16, scope: !807, atomGroup: 5, atomRank: 2)
!820 = !DILocation(line: 190, column: 22, scope: !807, atomGroup: 6, atomRank: 2)
!821 = !DILocation(line: 190, column: 15, scope: !807, atomGroup: 6, atomRank: 1)
!822 = distinct !DIAssignID()
!823 = !DILocation(line: 191, column: 15, scope: !807, atomGroup: 7, atomRank: 1)
!824 = distinct !DIAssignID()
!825 = !DILocation(line: 192, column: 23, scope: !807, atomGroup: 8, atomRank: 2)
!826 = !DILocation(line: 192, column: 15, scope: !807, atomGroup: 8, atomRank: 1)
!827 = distinct !DIAssignID()
!828 = !DILocation(line: 193, column: 15, scope: !807, atomGroup: 9, atomRank: 1)
!829 = distinct !DIAssignID()
!830 = !DILocation(line: 194, column: 9, scope: !807)
!831 = !DILocation(line: 195, column: 9, scope: !807)
!832 = !DILocation(line: 196, column: 9, scope: !807)
!833 = !DILocation(line: 197, column: 18, scope: !834)
!834 = distinct !DILexicalBlock(scope: !807, file: !81, line: 197, column: 13)
!835 = !DILocation(line: 197, column: 28, scope: !834)
!836 = !DILocation(line: 197, column: 15, scope: !834, atomGroup: 10, atomRank: 2)
!837 = !DILocation(line: 197, column: 15, scope: !834, atomGroup: 10, atomRank: 1)
!838 = !DILocation(line: 198, column: 20, scope: !839)
!839 = distinct !DILexicalBlock(scope: !834, file: !81, line: 197, column: 36)
!840 = !DILocation(line: 198, column: 39, scope: !839)
!841 = !DILocation(line: 198, column: 39, scope: !839, atomGroup: 11, atomRank: 3)
!842 = !DILocation(line: 198, column: 20, scope: !839, atomGroup: 11, atomRank: 2)
!843 = !DILocation(line: 199, column: 26, scope: !839, atomGroup: 12, atomRank: 2)
!844 = !DILocation(line: 199, column: 19, scope: !839, atomGroup: 12, atomRank: 1)
!845 = distinct !DIAssignID()
!846 = !DILocation(line: 200, column: 19, scope: !839, atomGroup: 13, atomRank: 1)
!847 = distinct !DIAssignID()
!848 = !DILocation(line: 201, column: 27, scope: !839, atomGroup: 14, atomRank: 2)
!849 = !DILocation(line: 201, column: 19, scope: !839, atomGroup: 14, atomRank: 1)
!850 = distinct !DIAssignID()
!851 = !DILocation(line: 202, column: 19, scope: !839, atomGroup: 15, atomRank: 1)
!852 = distinct !DIAssignID()
!853 = !DILocation(line: 203, column: 13, scope: !839)
!854 = !DILocation(line: 204, column: 13, scope: !839)
!855 = !DILocation(line: 205, column: 9, scope: !839)
!856 = !DILocation(line: 185, column: 19, scope: !808, atomGroup: 3, atomRank: 1)
!857 = !DILocation(line: 185, column: 5, scope: !753, atomGroup: 4, atomRank: 1)
!858 = distinct !{!858, !859, !860}
!859 = !DILocation(line: 185, column: 5, scope: !753)
!860 = !DILocation(line: 206, column: 5, scope: !753)
!861 = !DILocation(line: 208, column: 9, scope: !862)
!862 = distinct !DILexicalBlock(scope: !863, file: !81, line: 207, column: 29)
!863 = distinct !DILexicalBlock(scope: !753, file: !81, line: 207, column: 5)
!864 = !DILocation(line: 209, column: 9, scope: !862)
!865 = !DILocation(line: 210, column: 9, scope: !862)
!866 = !DILocation(line: 212, column: 5, scope: !753)
!867 = !DILocation(line: 213, column: 51, scope: !753)
!868 = !DILocation(line: 213, column: 50, scope: !753)
!869 = !DILocation(line: 213, column: 5, scope: !753)
!870 = !DILocation(line: 214, column: 11, scope: !753, atomGroup: 23, atomRank: 1)
!871 = distinct !DIAssignID()
!872 = !DILocation(line: 215, column: 11, scope: !753, atomGroup: 24, atomRank: 1)
!873 = distinct !DIAssignID()
!874 = !DILocation(line: 216, column: 11, scope: !753, atomGroup: 25, atomRank: 1)
!875 = distinct !DIAssignID()
!876 = !DILocation(line: 217, column: 11, scope: !753, atomGroup: 26, atomRank: 1)
!877 = distinct !DIAssignID()
!878 = !DILocation(line: 218, column: 5, scope: !753)
!879 = !DILocation(line: 219, column: 5, scope: !753)
!880 = !DILocation(line: 220, column: 9, scope: !753)
!881 = !DILocation(line: 220, column: 20, scope: !753)
!882 = !DILocation(line: 220, column: 25, scope: !753)
!883 = !DILocation(line: 220, column: 35, scope: !753)
!884 = !DILocation(line: 220, column: 43, scope: !753, atomGroup: 27, atomRank: 2)
!885 = !DILocation(line: 221, column: 11, scope: !753, atomGroup: 28, atomRank: 1)
!886 = distinct !DIAssignID()
!887 = !DILocation(line: 222, column: 11, scope: !753, atomGroup: 29, atomRank: 1)
!888 = distinct !DIAssignID()
!889 = !DILocation(line: 223, column: 11, scope: !753, atomGroup: 30, atomRank: 1)
!890 = distinct !DIAssignID()
!891 = !DILocation(line: 224, column: 11, scope: !753, atomGroup: 31, atomRank: 1)
!892 = distinct !DIAssignID()
!893 = !DILocation(line: 225, column: 5, scope: !753)
!894 = !DILocation(line: 226, column: 5, scope: !753)
!895 = !DILocation(line: 227, column: 5, scope: !753)
!896 = !DILocation(line: 228, column: 10, scope: !753)
!897 = !DILocation(line: 228, column: 21, scope: !753)
!898 = !DILocation(line: 228, column: 26, scope: !753)
!899 = !DILocation(line: 228, column: 36, scope: !753)
!900 = !DILocation(line: 228, column: 44, scope: !753)
!901 = !DILocation(line: 228, column: 44, scope: !753, atomGroup: 32, atomRank: 3)
!902 = !DILocation(line: 228, column: 10, scope: !753, atomGroup: 32, atomRank: 2)
!903 = !DILocation(line: 229, column: 44, scope: !753)
!904 = !DILocation(line: 229, column: 44, scope: !753, atomGroup: 33, atomRank: 3)
!905 = !DILocation(line: 229, column: 10, scope: !753, atomGroup: 33, atomRank: 2)
!906 = !DILocation(line: 230, column: 44, scope: !753)
!907 = !DILocation(line: 230, column: 44, scope: !753, atomGroup: 34, atomRank: 3)
!908 = !DILocation(line: 230, column: 10, scope: !753, atomGroup: 34, atomRank: 2)
!909 = !DILocation(line: 231, column: 5, scope: !753)
!910 = !DILocation(line: 232, column: 5, scope: !753)
!911 = !DILocation(line: 233, column: 5, scope: !753)
!912 = !DILocation(line: 234, column: 9, scope: !753)
!913 = !DILocation(line: 234, column: 25, scope: !753)
!914 = !DILocation(line: 234, column: 35, scope: !753)
!915 = !DILocation(line: 234, column: 43, scope: !753)
!916 = !DILocation(line: 234, column: 49, scope: !753, atomGroup: 35, atomRank: 2)
!917 = !DILocation(line: 235, column: 11, scope: !753, atomGroup: 36, atomRank: 1)
!918 = distinct !DIAssignID()
!919 = !DILocation(line: 236, column: 11, scope: !753, atomGroup: 37, atomRank: 1)
!920 = distinct !DIAssignID()
!921 = !DILocation(line: 237, column: 11, scope: !753, atomGroup: 38, atomRank: 1)
!922 = distinct !DIAssignID()
!923 = !DILocation(line: 238, column: 11, scope: !753, atomGroup: 39, atomRank: 1)
!924 = distinct !DIAssignID()
!925 = !DILocation(line: 239, column: 5, scope: !753)
!926 = !DILocation(line: 240, column: 5, scope: !753)
!927 = !DILocation(line: 241, column: 5, scope: !753)
!928 = !DILocation(line: 242, column: 17, scope: !753)
!929 = !DILocation(line: 242, column: 27, scope: !753)
!930 = !DILocation(line: 242, column: 16, scope: !753)
!931 = !DILocation(line: 242, column: 5, scope: !753)
!932 = !DILocation(line: 243, column: 5, scope: !753)
!933 = !DILocation(line: 244, column: 1, scope: !753)
!934 = !DILocation(line: 244, column: 1, scope: !753, atomGroup: 40, atomRank: 1)
!935 = !DISubprogram(name: "Sprite_DrawPicture", scope: !64, file: !64, line: 93, type: !936, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!936 = !DISubroutineType(types: !937)
!937 = !{null, !385, !11, !11, !11}
!938 = !DISubprogram(name: "Flash_FindLabel", scope: !64, file: !64, line: 105, type: !939, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!939 = !DISubroutineType(types: !940)
!940 = !{null, !695, !941, !941, !942}
!941 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !83, size: 64)
!942 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !756, size: 64)
!943 = !DISubprogram(name: "FlashAnim_Blink", scope: !64, file: !64, line: 110, type: !944, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!944 = !DISubroutineType(types: !945)
!945 = !{null, !695, !942, !688, !11}
!946 = !DISubprogram(name: "FlashAnim_Talk", scope: !64, file: !64, line: 111, type: !944, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!947 = !DISubprogram(name: "sprintf", scope: !64, file: !64, line: 87, type: !948, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!948 = !DISubroutineType(types: !949)
!949 = !{!11, !941, !950, null}
!950 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !951, size: 64)
!951 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !83)
!952 = !DISubprogram(name: "TextBox_AttachLine", scope: !7, file: !7, line: 35, type: !953, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!953 = !DISubroutineType(types: !954)
!954 = !{null, !695, !942, !11, !11, !11, !709}
!955 = !DISubprogram(name: "Flash_ClipSetUv", scope: !64, file: !64, line: 108, type: !956, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!956 = !DISubroutineType(types: !957)
!957 = !{null, !695, !942, !958}
!958 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !762, size: 64)
!959 = !DISubprogram(name: "Flash_ClipSetFlags", scope: !64, file: !64, line: 107, type: !960, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!960 = !DISubroutineType(types: !961)
!961 = !{null, !695, !942, !11, !11}
!962 = !DISubprogram(name: "Num_Draw", scope: !7, file: !7, line: 36, type: !963, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!963 = !DISubroutineType(types: !964)
!964 = !{null, !695, !941, !11, !11, !11, !11, !11, !11}
!965 = !DISubprogram(name: "Flash_Draw", scope: !64, file: !64, line: 102, type: !748, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!966 = !DISubprogram(name: "IconWin_Draw", scope: !64, file: !64, line: 124, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!967 = distinct !DISubprogram(name: "SurvSel_Update", scope: !81, file: !81, line: 247, type: !228, scopeLine: 247, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !968, keyInstructions: true)
!968 = !{!969}
!969 = !DILocalVariable(name: "i", scope: !967, file: !81, line: 248, type: !11)
!970 = !DILocation(line: 250, column: 9, scope: !971)
!971 = distinct !DILexicalBlock(scope: !967, file: !81, line: 250, column: 9)
!972 = !DILocation(line: 250, column: 20, scope: !971)
!973 = !DILocation(line: 250, column: 26, scope: !971)
!974 = !DILocation(line: 250, column: 26, scope: !971, atomGroup: 1, atomRank: 2)
!975 = !DILocation(line: 250, column: 26, scope: !971, atomGroup: 1, atomRank: 1)
!976 = !DILocation(line: 253, column: 9, scope: !977)
!977 = distinct !DILexicalBlock(scope: !967, file: !81, line: 253, column: 9)
!978 = !DILocation(line: 253, column: 19, scope: !977)
!979 = !DILocation(line: 253, column: 25, scope: !977, atomGroup: 3, atomRank: 2)
!980 = !DILocation(line: 253, column: 25, scope: !977, atomGroup: 3, atomRank: 1)
!981 = !DILocation(line: 254, column: 24, scope: !982, atomGroup: 4, atomRank: 2)
!982 = distinct !DILexicalBlock(scope: !977, file: !81, line: 253, column: 30)
!983 = !DILocation(line: 254, column: 24, scope: !982, atomGroup: 4, atomRank: 1)
!984 = !DILocation(line: 257, column: 24, scope: !985)
!985 = distinct !DILexicalBlock(scope: !986, file: !81, line: 256, column: 29)
!986 = distinct !DILexicalBlock(scope: !967, file: !81, line: 256, column: 5)
!987 = !DILocation(line: 255, column: 5, scope: !982)
!988 = !DILocation(line: 0, scope: !967)
!989 = !DILocation(line: 257, column: 34, scope: !985)
!990 = !DILocation(line: 257, column: 23, scope: !985)
!991 = !DILocation(line: 257, column: 9, scope: !985)
!992 = !DILocation(line: 259, column: 1, scope: !967, atomGroup: 10, atomRank: 1)
!993 = !DISubprogram(name: "Flash_Advance", scope: !64, file: !64, line: 101, type: !748, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!994 = distinct !DISubprogram(name: "SurvSel_UpdateVoice", scope: !81, file: !81, line: 262, type: !228, scopeLine: 262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!995 = !DILocation(line: 263, column: 9, scope: !996)
!996 = distinct !DILexicalBlock(scope: !994, file: !81, line: 263, column: 9)
!997 = !DILocation(line: 263, column: 20, scope: !996)
!998 = !DILocation(line: 263, column: 26, scope: !996)
!999 = !DILocation(line: 263, column: 26, scope: !996, atomGroup: 1, atomRank: 2)
!1000 = !DILocation(line: 263, column: 26, scope: !996, atomGroup: 1, atomRank: 1)
!1001 = !DILocation(line: 266, column: 9, scope: !1002)
!1002 = distinct !DILexicalBlock(scope: !994, file: !81, line: 266, column: 9)
!1003 = !DILocation(line: 266, column: 19, scope: !1002)
!1004 = !DILocation(line: 266, column: 29, scope: !1002, atomGroup: 3, atomRank: 2)
!1005 = !DILocation(line: 266, column: 29, scope: !1002, atomGroup: 3, atomRank: 1)
!1006 = !DILocation(line: 267, column: 23, scope: !1007)
!1007 = distinct !DILexicalBlock(scope: !1008, file: !81, line: 267, column: 13)
!1008 = distinct !DILexicalBlock(scope: !1002, file: !81, line: 266, column: 35)
!1009 = !DILocation(line: 267, column: 32, scope: !1007, atomGroup: 4, atomRank: 2)
!1010 = !DILocation(line: 267, column: 32, scope: !1007, atomGroup: 4, atomRank: 1)
!1011 = !DILocation(line: 270, column: 23, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !1008, file: !81, line: 270, column: 13)
!1013 = !DILocation(line: 270, column: 33, scope: !1012, atomGroup: 6, atomRank: 2)
!1014 = !DILocation(line: 270, column: 39, scope: !1012, atomGroup: 6, atomRank: 1)
!1015 = !DILocation(line: 270, column: 42, scope: !1012)
!1016 = !DILocation(line: 270, column: 59, scope: !1012, atomGroup: 7, atomRank: 2)
!1017 = !DILocation(line: 281, column: 13, scope: !994)
!1018 = !DILocation(line: 270, column: 64, scope: !1012, atomGroup: 7, atomRank: 1)
!1019 = !DILocation(line: 271, column: 23, scope: !1012)
!1020 = !DILocation(line: 271, column: 45, scope: !1012)
!1021 = !DILocation(line: 271, column: 32, scope: !1012, atomGroup: 8, atomRank: 2)
!1022 = !DILocation(line: 270, column: 64, scope: !1012, atomGroup: 8, atomRank: 1)
!1023 = !DILocation(line: 272, column: 25, scope: !1024)
!1024 = distinct !DILexicalBlock(scope: !1025, file: !81, line: 272, column: 17)
!1025 = distinct !DILexicalBlock(scope: !1012, file: !81, line: 271, column: 56)
!1026 = !DILocation(line: 272, column: 37, scope: !1024)
!1027 = !DILocation(line: 272, column: 37, scope: !1024, atomGroup: 9, atomRank: 2)
!1028 = !DILocation(line: 272, column: 37, scope: !1024, atomGroup: 9, atomRank: 1)
!1029 = !DILocation(line: 273, column: 17, scope: !1030)
!1030 = distinct !DILexicalBlock(scope: !1024, file: !81, line: 272, column: 51)
!1031 = !DILocation(line: 274, column: 17, scope: !1030)
!1032 = !DILocation(line: 274, column: 27, scope: !1030)
!1033 = !DILocation(line: 274, column: 37, scope: !1030, atomGroup: 10, atomRank: 1)
!1034 = !DILocation(line: 275, column: 13, scope: !1030)
!1035 = !DILocation(line: 279, column: 29, scope: !1036, atomGroup: 12, atomRank: 1)
!1036 = distinct !DILexicalBlock(scope: !1002, file: !81, line: 278, column: 12)
!1037 = !DILocation(line: 281, column: 23, scope: !994)
!1038 = !DILocation(line: 281, column: 23, scope: !994, atomGroup: 13, atomRank: 2)
!1039 = !DILocation(line: 281, column: 5, scope: !994, atomGroup: 13, atomRank: 1)
!1040 = !DILocation(line: 287, column: 9, scope: !1041, atomGroup: 17, atomRank: 1)
!1041 = distinct !DILexicalBlock(scope: !994, file: !81, line: 281, column: 33)
!1042 = !DILocation(line: 0, scope: !1041)
!1043 = !DILocation(line: 289, column: 5, scope: !994)
!1044 = !DILocation(line: 289, column: 15, scope: !994)
!1045 = !DILocation(line: 289, column: 24, scope: !994, atomGroup: 18, atomRank: 1)
!1046 = !DILocation(line: 290, column: 28, scope: !994)
!1047 = !DILocation(line: 290, column: 38, scope: !994)
!1048 = !DILocation(line: 290, column: 67, scope: !994)
!1049 = !DILocation(line: 290, column: 5, scope: !994)
!1050 = !DILocation(line: 291, column: 27, scope: !994)
!1051 = !DILocation(line: 291, column: 37, scope: !994)
!1052 = !DILocation(line: 291, column: 37, scope: !994, atomGroup: 19, atomRank: 2)
!1053 = !DILocation(line: 291, column: 15, scope: !994)
!1054 = !DILocation(line: 291, column: 25, scope: !994, atomGroup: 19, atomRank: 1)
!1055 = !DILocation(line: 292, column: 1, scope: !994)
!1056 = !DILocation(line: 292, column: 1, scope: !994, atomGroup: 20, atomRank: 1)
!1057 = !DISubprogram(name: "Voice_GetStat", scope: !64, file: !64, line: 126, type: !1058, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1058 = !DISubroutineType(types: !1059)
!1059 = !{!11, !11}
!1060 = !DISubprogram(name: "Snd_PlaySe", scope: !7, file: !7, line: 8, type: !1061, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1061 = !DISubroutineType(types: !1062)
!1062 = !{!11, !32, !11}
!1063 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !64, file: !64, line: 127, type: !1064, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1064 = !DISubroutineType(types: !1065)
!1065 = !{null, !385, !11, !11}
!1066 = distinct !DISubprogram(name: "SurvSel_Input", scope: !81, file: !81, line: 295, type: !1067, scopeLine: 295, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1069, keyInstructions: true)
!1067 = !DISubroutineType(types: !1068)
!1068 = !{null, !688}
!1069 = !{!1070, !1071, !1072, !1073, !1074, !1075}
!1070 = !DILocalVariable(name: "result", arg: 1, scope: !1066, file: !81, line: 295, type: !688)
!1071 = !DILocalVariable(name: "name", scope: !1066, file: !81, line: 296, type: !771)
!1072 = !DILocalVariable(name: "up", scope: !1066, file: !81, line: 297, type: !11)
!1073 = !DILocalVariable(name: "down", scope: !1066, file: !81, line: 298, type: !11)
!1074 = !DILocalVariable(name: "confirm", scope: !1066, file: !81, line: 299, type: !11)
!1075 = !DILocalVariable(name: "cancel", scope: !1066, file: !81, line: 300, type: !11)
!1076 = distinct !DIAssignID()
!1077 = !DILocalVariable(name: "ref", scope: !1078, file: !81, line: 369, type: !756)
!1078 = distinct !DISubprogram(name: "SurvSel_ClipGoto", scope: !81, file: !81, line: 368, type: !1079, scopeLine: 368, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1081, keyInstructions: true)
!1079 = !DISubroutineType(types: !1080)
!1080 = !{null, !11, !11, !941}
!1081 = !{!1082, !1083, !1084, !1077, !1085, !1086}
!1082 = !DILocalVariable(name: "movie", arg: 1, scope: !1078, file: !81, line: 368, type: !11)
!1083 = !DILocalVariable(name: "level", arg: 2, scope: !1078, file: !81, line: 368, type: !11)
!1084 = !DILocalVariable(name: "label", arg: 3, scope: !1078, file: !81, line: 368, type: !941)
!1085 = !DILocalVariable(name: "name", scope: !1078, file: !81, line: 370, type: !771)
!1086 = !DILocalVariable(name: "flash", scope: !1078, file: !81, line: 371, type: !775)
!1087 = !DILocation(line: 0, scope: !1078, inlinedAt: !1088)
!1088 = distinct !DILocation(line: 358, column: 13, scope: !1089)
!1089 = distinct !DILexicalBlock(scope: !1090, file: !81, line: 356, column: 28)
!1090 = distinct !DILexicalBlock(scope: !1091, file: !81, line: 356, column: 20)
!1091 = distinct !DILexicalBlock(scope: !1092, file: !81, line: 350, column: 13)
!1092 = distinct !DILexicalBlock(scope: !1066, file: !81, line: 310, column: 30)
!1093 = distinct !DIAssignID()
!1094 = distinct !DIAssignID()
!1095 = !DILocation(line: 0, scope: !1078, inlinedAt: !1096)
!1096 = distinct !DILocation(line: 329, column: 13, scope: !1097)
!1097 = distinct !DILexicalBlock(scope: !1098, file: !81, line: 328, column: 29)
!1098 = distinct !DILexicalBlock(scope: !1099, file: !81, line: 328, column: 20)
!1099 = distinct !DILexicalBlock(scope: !1100, file: !81, line: 320, column: 20)
!1100 = distinct !DILexicalBlock(scope: !1092, file: !81, line: 312, column: 13)
!1101 = distinct !DIAssignID()
!1102 = distinct !DIAssignID()
!1103 = !DILocation(line: 0, scope: !1078, inlinedAt: !1104)
!1104 = distinct !DILocation(line: 325, column: 13, scope: !1105)
!1105 = distinct !DILexicalBlock(scope: !1099, file: !81, line: 320, column: 26)
!1106 = distinct !DIAssignID()
!1107 = distinct !DIAssignID()
!1108 = !DILocation(line: 0, scope: !1078, inlinedAt: !1109)
!1109 = distinct !DILocation(line: 321, column: 13, scope: !1105)
!1110 = distinct !DIAssignID()
!1111 = distinct !DIAssignID()
!1112 = !DILocation(line: 0, scope: !1078, inlinedAt: !1113)
!1113 = distinct !DILocation(line: 317, column: 13, scope: !1114)
!1114 = distinct !DILexicalBlock(scope: !1100, file: !81, line: 312, column: 17)
!1115 = distinct !DIAssignID()
!1116 = distinct !DIAssignID()
!1117 = !DILocation(line: 0, scope: !1078, inlinedAt: !1118)
!1118 = distinct !DILocation(line: 313, column: 13, scope: !1114)
!1119 = distinct !DIAssignID()
!1120 = distinct !DIAssignID()
!1121 = !DILocation(line: 0, scope: !1078, inlinedAt: !1122)
!1122 = distinct !DILocation(line: 307, column: 9, scope: !1123)
!1123 = distinct !DILexicalBlock(scope: !1124, file: !81, line: 305, column: 33)
!1124 = distinct !DILexicalBlock(scope: !1066, file: !81, line: 305, column: 9)
!1125 = distinct !DIAssignID()
!1126 = distinct !DIAssignID()
!1127 = !DILocation(line: 0, scope: !1066)
!1128 = !DILocation(line: 296, column: 5, scope: !1066)
!1129 = !DILocation(line: 297, column: 22, scope: !1066)
!1130 = !DILocation(line: 297, column: 33, scope: !1066, atomGroup: 1, atomRank: 2)
!1131 = !DILocation(line: 298, column: 35, scope: !1066, atomGroup: 2, atomRank: 2)
!1132 = !DILocation(line: 299, column: 27, scope: !1066)
!1133 = !DILocation(line: 299, column: 39, scope: !1066, atomGroup: 3, atomRank: 2)
!1134 = !DILocation(line: 300, column: 38, scope: !1066, atomGroup: 4, atomRank: 2)
!1135 = !DILocation(line: 302, column: 11, scope: !1136)
!1136 = distinct !DILexicalBlock(scope: !1066, file: !81, line: 302, column: 9)
!1137 = !DILocation(line: 302, column: 30, scope: !1136)
!1138 = !DILocation(line: 302, column: 36, scope: !1136)
!1139 = !DILocation(line: 302, column: 36, scope: !1136, atomGroup: 5, atomRank: 2)
!1140 = !DILocation(line: 302, column: 9, scope: !1136, atomGroup: 5, atomRank: 1)
!1141 = !DILocation(line: 305, column: 21, scope: !1124)
!1142 = !DILocation(line: 305, column: 27, scope: !1124)
!1143 = !DILocation(line: 305, column: 27, scope: !1124, atomGroup: 7, atomRank: 2)
!1144 = !DILocation(line: 305, column: 9, scope: !1124, atomGroup: 7, atomRank: 1)
!1145 = !DILocation(line: 306, column: 19, scope: !1123)
!1146 = !DILocation(line: 306, column: 28, scope: !1123, atomGroup: 8, atomRank: 1)
!1147 = !DILocation(line: 369, column: 5, scope: !1078, inlinedAt: !1122)
!1148 = !DILocation(line: 370, column: 5, scope: !1078, inlinedAt: !1122)
!1149 = !DILocation(line: 371, column: 38, scope: !1078, inlinedAt: !1122)
!1150 = !DILocation(line: 371, column: 48, scope: !1078, inlinedAt: !1122)
!1151 = !DILocation(line: 373, column: 52, scope: !1078, inlinedAt: !1122)
!1152 = !DILocation(line: 373, column: 42, scope: !1078, inlinedAt: !1122)
!1153 = !DILocation(line: 373, column: 63, scope: !1078, inlinedAt: !1122)
!1154 = !DILocation(line: 373, column: 5, scope: !1078, inlinedAt: !1122)
!1155 = !DILocation(line: 374, column: 21, scope: !1078, inlinedAt: !1122)
!1156 = !DILocation(line: 374, column: 5, scope: !1078, inlinedAt: !1122)
!1157 = !DILocation(line: 375, column: 5, scope: !1078, inlinedAt: !1122)
!1158 = !DILocation(line: 376, column: 1, scope: !1078, inlinedAt: !1122)
!1159 = !DILocation(line: 308, column: 9, scope: !1123)
!1160 = !DILocation(line: 308, column: 19, scope: !1123)
!1161 = !DILocation(line: 308, column: 25, scope: !1123)
!1162 = !DILocation(line: 308, column: 25, scope: !1123, atomGroup: 9, atomRank: 2)
!1163 = !DILocation(line: 308, column: 25, scope: !1123, atomGroup: 9, atomRank: 1)
!1164 = !DILocation(line: 310, column: 13, scope: !1066)
!1165 = !DILocation(line: 309, column: 5, scope: !1123)
!1166 = !DILocation(line: 310, column: 23, scope: !1066)
!1167 = !DILocation(line: 310, column: 23, scope: !1066, atomGroup: 10, atomRank: 2)
!1168 = !DILocation(line: 310, column: 5, scope: !1066, atomGroup: 10, atomRank: 1)
!1169 = !DILocation(line: 312, column: 13, scope: !1100, atomGroup: 11, atomRank: 2)
!1170 = !DILocation(line: 312, column: 13, scope: !1100, atomGroup: 11, atomRank: 1)
!1171 = !DILocation(line: 369, column: 5, scope: !1078, inlinedAt: !1118)
!1172 = !DILocation(line: 370, column: 5, scope: !1078, inlinedAt: !1118)
!1173 = !DILocation(line: 371, column: 48, scope: !1078, inlinedAt: !1118)
!1174 = !DILocation(line: 373, column: 52, scope: !1078, inlinedAt: !1118)
!1175 = !DILocation(line: 373, column: 42, scope: !1078, inlinedAt: !1118)
!1176 = !DILocation(line: 373, column: 63, scope: !1078, inlinedAt: !1118)
!1177 = !DILocation(line: 373, column: 5, scope: !1078, inlinedAt: !1118)
!1178 = !DILocation(line: 374, column: 21, scope: !1078, inlinedAt: !1118)
!1179 = !DILocation(line: 374, column: 5, scope: !1078, inlinedAt: !1118)
!1180 = !DILocation(line: 375, column: 5, scope: !1078, inlinedAt: !1118)
!1181 = !DILocation(line: 376, column: 1, scope: !1078, inlinedAt: !1118)
!1182 = !DILocation(line: 314, column: 19, scope: !1183)
!1183 = distinct !DILexicalBlock(scope: !1114, file: !81, line: 314, column: 17)
!1184 = !DILocation(line: 314, column: 29, scope: !1183)
!1185 = !DILocation(line: 314, column: 43, scope: !1183)
!1186 = !DILocation(line: 314, column: 17, scope: !1183)
!1187 = !DILocation(line: 314, column: 17, scope: !1183, atomGroup: 12, atomRank: 2)
!1188 = !DILocation(line: 314, column: 17, scope: !1183, atomGroup: 12, atomRank: 1)
!1189 = !DILocation(line: 314, column: 50, scope: !1183, atomGroup: 13, atomRank: 2)
!1190 = !DILocation(line: 314, column: 50, scope: !1183, atomGroup: 13, atomRank: 1)
!1191 = !DILocation(line: 315, column: 17, scope: !1192)
!1192 = distinct !DILexicalBlock(scope: !1183, file: !81, line: 314, column: 55)
!1193 = !DILocation(line: 315, column: 27, scope: !1192)
!1194 = !DILocation(line: 315, column: 41, scope: !1192)
!1195 = !DILocation(line: 315, column: 48, scope: !1192, atomGroup: 14, atomRank: 1)
!1196 = !DILocation(line: 316, column: 13, scope: !1192)
!1197 = !DILocation(line: 369, column: 5, scope: !1078, inlinedAt: !1113)
!1198 = !DILocation(line: 370, column: 5, scope: !1078, inlinedAt: !1113)
!1199 = !DILocation(line: 371, column: 38, scope: !1078, inlinedAt: !1113)
!1200 = !DILocation(line: 371, column: 48, scope: !1078, inlinedAt: !1113)
!1201 = !DILocation(line: 373, column: 52, scope: !1078, inlinedAt: !1113)
!1202 = !DILocation(line: 373, column: 42, scope: !1078, inlinedAt: !1113)
!1203 = !DILocation(line: 373, column: 63, scope: !1078, inlinedAt: !1113)
!1204 = !DILocation(line: 373, column: 5, scope: !1078, inlinedAt: !1113)
!1205 = !DILocation(line: 374, column: 21, scope: !1078, inlinedAt: !1113)
!1206 = !DILocation(line: 374, column: 5, scope: !1078, inlinedAt: !1113)
!1207 = !DILocation(line: 375, column: 5, scope: !1078, inlinedAt: !1113)
!1208 = !DILocation(line: 376, column: 1, scope: !1078, inlinedAt: !1113)
!1209 = !DILocation(line: 318, column: 13, scope: !1114)
!1210 = !DILocation(line: 319, column: 13, scope: !1114)
!1211 = !DILocation(line: 319, column: 23, scope: !1114)
!1212 = !DILocation(line: 319, column: 28, scope: !1114, atomGroup: 15, atomRank: 1)
!1213 = !DILocation(line: 320, column: 9, scope: !1114)
!1214 = !DILocation(line: 320, column: 20, scope: !1099, atomGroup: 16, atomRank: 2)
!1215 = !DILocation(line: 320, column: 20, scope: !1099, atomGroup: 16, atomRank: 1)
!1216 = !DILocation(line: 369, column: 5, scope: !1078, inlinedAt: !1109)
!1217 = !DILocation(line: 370, column: 5, scope: !1078, inlinedAt: !1109)
!1218 = !DILocation(line: 371, column: 48, scope: !1078, inlinedAt: !1109)
!1219 = !DILocation(line: 373, column: 52, scope: !1078, inlinedAt: !1109)
!1220 = !DILocation(line: 373, column: 42, scope: !1078, inlinedAt: !1109)
!1221 = !DILocation(line: 373, column: 63, scope: !1078, inlinedAt: !1109)
!1222 = !DILocation(line: 373, column: 5, scope: !1078, inlinedAt: !1109)
!1223 = !DILocation(line: 374, column: 21, scope: !1078, inlinedAt: !1109)
!1224 = !DILocation(line: 374, column: 5, scope: !1078, inlinedAt: !1109)
!1225 = !DILocation(line: 375, column: 5, scope: !1078, inlinedAt: !1109)
!1226 = !DILocation(line: 376, column: 1, scope: !1078, inlinedAt: !1109)
!1227 = !DILocation(line: 322, column: 19, scope: !1228)
!1228 = distinct !DILexicalBlock(scope: !1105, file: !81, line: 322, column: 17)
!1229 = !DILocation(line: 322, column: 29, scope: !1228)
!1230 = !DILocation(line: 322, column: 43, scope: !1228)
!1231 = !DILocation(line: 322, column: 17, scope: !1228)
!1232 = !DILocation(line: 322, column: 17, scope: !1228, atomGroup: 17, atomRank: 2)
!1233 = !DILocation(line: 322, column: 17, scope: !1228, atomGroup: 17, atomRank: 1)
!1234 = !DILocation(line: 322, column: 50, scope: !1228, atomGroup: 18, atomRank: 2)
!1235 = !DILocation(line: 322, column: 50, scope: !1228, atomGroup: 18, atomRank: 1)
!1236 = !DILocation(line: 323, column: 17, scope: !1237)
!1237 = distinct !DILexicalBlock(scope: !1228, file: !81, line: 322, column: 56)
!1238 = !DILocation(line: 323, column: 27, scope: !1237)
!1239 = !DILocation(line: 323, column: 41, scope: !1237)
!1240 = !DILocation(line: 323, column: 48, scope: !1237, atomGroup: 19, atomRank: 1)
!1241 = !DILocation(line: 324, column: 13, scope: !1237)
!1242 = !DILocation(line: 369, column: 5, scope: !1078, inlinedAt: !1104)
!1243 = !DILocation(line: 370, column: 5, scope: !1078, inlinedAt: !1104)
!1244 = !DILocation(line: 371, column: 38, scope: !1078, inlinedAt: !1104)
!1245 = !DILocation(line: 371, column: 48, scope: !1078, inlinedAt: !1104)
!1246 = !DILocation(line: 373, column: 52, scope: !1078, inlinedAt: !1104)
!1247 = !DILocation(line: 373, column: 42, scope: !1078, inlinedAt: !1104)
!1248 = !DILocation(line: 373, column: 63, scope: !1078, inlinedAt: !1104)
!1249 = !DILocation(line: 373, column: 5, scope: !1078, inlinedAt: !1104)
!1250 = !DILocation(line: 374, column: 21, scope: !1078, inlinedAt: !1104)
!1251 = !DILocation(line: 374, column: 5, scope: !1078, inlinedAt: !1104)
!1252 = !DILocation(line: 375, column: 5, scope: !1078, inlinedAt: !1104)
!1253 = !DILocation(line: 376, column: 1, scope: !1078, inlinedAt: !1104)
!1254 = !DILocation(line: 326, column: 13, scope: !1105)
!1255 = !DILocation(line: 327, column: 13, scope: !1105)
!1256 = !DILocation(line: 327, column: 23, scope: !1105)
!1257 = !DILocation(line: 327, column: 28, scope: !1105, atomGroup: 20, atomRank: 1)
!1258 = !DILocation(line: 328, column: 9, scope: !1105)
!1259 = !DILocation(line: 328, column: 20, scope: !1098, atomGroup: 21, atomRank: 2)
!1260 = !DILocation(line: 328, column: 20, scope: !1098, atomGroup: 21, atomRank: 1)
!1261 = !DILocation(line: 369, column: 5, scope: !1078, inlinedAt: !1096)
!1262 = !DILocation(line: 370, column: 5, scope: !1078, inlinedAt: !1096)
!1263 = !DILocation(line: 371, column: 48, scope: !1078, inlinedAt: !1096)
!1264 = !DILocation(line: 373, column: 52, scope: !1078, inlinedAt: !1096)
!1265 = !DILocation(line: 373, column: 42, scope: !1078, inlinedAt: !1096)
!1266 = !DILocation(line: 373, column: 63, scope: !1078, inlinedAt: !1096)
!1267 = !DILocation(line: 373, column: 5, scope: !1078, inlinedAt: !1096)
!1268 = !DILocation(line: 374, column: 21, scope: !1078, inlinedAt: !1096)
!1269 = !DILocation(line: 374, column: 5, scope: !1078, inlinedAt: !1096)
!1270 = !DILocation(line: 375, column: 5, scope: !1078, inlinedAt: !1096)
!1271 = !DILocation(line: 376, column: 1, scope: !1078, inlinedAt: !1096)
!1272 = !DILocation(line: 330, column: 50, scope: !1097)
!1273 = !DILocation(line: 330, column: 60, scope: !1097)
!1274 = !DILocation(line: 330, column: 74, scope: !1097)
!1275 = !DILocation(line: 330, column: 81, scope: !1097)
!1276 = !DILocation(line: 330, column: 13, scope: !1097)
!1277 = !DILocation(line: 331, column: 30, scope: !1097)
!1278 = !DILocation(line: 331, column: 40, scope: !1097)
!1279 = !DILocation(line: 331, column: 29, scope: !1097)
!1280 = !DILocation(line: 331, column: 13, scope: !1097)
!1281 = !DILocation(line: 332, column: 13, scope: !1097)
!1282 = !DILocation(line: 332, column: 23, scope: !1097)
!1283 = !DILocation(line: 332, column: 29, scope: !1097, atomGroup: 22, atomRank: 1)
!1284 = !DILocation(line: 333, column: 13, scope: !1097)
!1285 = !DILocation(line: 334, column: 13, scope: !1097)
!1286 = !DILocation(line: 334, column: 23, scope: !1097)
!1287 = !DILocation(line: 334, column: 28, scope: !1097, atomGroup: 23, atomRank: 1)
!1288 = !DILocation(line: 335, column: 9, scope: !1097)
!1289 = !DILocation(line: 335, column: 20, scope: !1290, atomGroup: 24, atomRank: 2)
!1290 = distinct !DILexicalBlock(scope: !1098, file: !81, line: 335, column: 20)
!1291 = !DILocation(line: 335, column: 20, scope: !1290, atomGroup: 24, atomRank: 1)
!1292 = !DILocation(line: 336, column: 13, scope: !1293)
!1293 = distinct !DILexicalBlock(scope: !1290, file: !81, line: 335, column: 28)
!1294 = !DILocation(line: 337, column: 21, scope: !1293, atomGroup: 25, atomRank: 1)
!1295 = !DILocation(line: 338, column: 30, scope: !1293)
!1296 = !DILocation(line: 338, column: 40, scope: !1293)
!1297 = !DILocation(line: 338, column: 29, scope: !1293)
!1298 = !DILocation(line: 338, column: 13, scope: !1293)
!1299 = !DILocation(line: 339, column: 13, scope: !1293)
!1300 = !DILocation(line: 340, column: 13, scope: !1293)
!1301 = !DILocation(line: 340, column: 23, scope: !1293)
!1302 = !DILocation(line: 340, column: 28, scope: !1293, atomGroup: 26, atomRank: 1)
!1303 = !DILocation(line: 341, column: 9, scope: !1293)
!1304 = !DILocation(line: 342, column: 23, scope: !1305)
!1305 = distinct !DILexicalBlock(scope: !1290, file: !81, line: 341, column: 16)
!1306 = !DILocation(line: 342, column: 27, scope: !1305)
!1307 = !DILocation(line: 342, column: 27, scope: !1305, atomGroup: 27, atomRank: 2)
!1308 = !DILocation(line: 342, column: 27, scope: !1305, atomGroup: 27, atomRank: 1)
!1309 = !DILocation(line: 343, column: 17, scope: !1310)
!1310 = distinct !DILexicalBlock(scope: !1305, file: !81, line: 343, column: 17)
!1311 = !DILocation(line: 343, column: 27, scope: !1310)
!1312 = !DILocation(line: 343, column: 32, scope: !1310, atomGroup: 28, atomRank: 2)
!1313 = !DILocation(line: 343, column: 32, scope: !1310, atomGroup: 28, atomRank: 1)
!1314 = !DILocation(line: 344, column: 27, scope: !1315)
!1315 = distinct !DILexicalBlock(scope: !1310, file: !81, line: 343, column: 42)
!1316 = !DILocation(line: 344, column: 36, scope: !1315, atomGroup: 29, atomRank: 1)
!1317 = !DILocation(line: 345, column: 17, scope: !1315)
!1318 = !DILocation(line: 345, column: 27, scope: !1315)
!1319 = !DILocation(line: 345, column: 32, scope: !1315, atomGroup: 30, atomRank: 1)
!1320 = !DILocation(line: 346, column: 13, scope: !1315)
!1321 = !DILocation(line: 350, column: 13, scope: !1091, atomGroup: 32, atomRank: 2)
!1322 = !DILocation(line: 350, column: 13, scope: !1091, atomGroup: 32, atomRank: 1)
!1323 = !DILocation(line: 351, column: 23, scope: !1324)
!1324 = distinct !DILexicalBlock(scope: !1091, file: !81, line: 350, column: 22)
!1325 = !DILocation(line: 351, column: 29, scope: !1324)
!1326 = !DILocation(line: 351, column: 29, scope: !1324, atomGroup: 33, atomRank: 2)
!1327 = !DILocation(line: 351, column: 29, scope: !1324, atomGroup: 33, atomRank: 1)
!1328 = !DILocation(line: 352, column: 13, scope: !1324)
!1329 = !DILocation(line: 352, column: 23, scope: !1324)
!1330 = !DILocation(line: 352, column: 29, scope: !1324)
!1331 = !DILocation(line: 352, column: 29, scope: !1324, atomGroup: 34, atomRank: 2)
!1332 = !DILocation(line: 352, column: 29, scope: !1324, atomGroup: 34, atomRank: 1)
!1333 = !DILocation(line: 353, column: 13, scope: !1324)
!1334 = !DILocation(line: 353, column: 23, scope: !1324)
!1335 = !DILocation(line: 353, column: 29, scope: !1324, atomGroup: 35, atomRank: 1)
!1336 = !DILocation(line: 354, column: 64, scope: !1324)
!1337 = !DILocation(line: 354, column: 74, scope: !1324)
!1338 = !DILocation(line: 354, column: 64, scope: !1324, atomGroup: 36, atomRank: 2)
!1339 = !DILocation(line: 354, column: 43, scope: !1324)
!1340 = !DILocation(line: 354, column: 55, scope: !1324)
!1341 = !DILocation(line: 354, column: 62, scope: !1324, atomGroup: 36, atomRank: 1)
!1342 = !DILocation(line: 355, column: 13, scope: !1324)
!1343 = !DILocation(line: 356, column: 9, scope: !1324)
!1344 = !DILocation(line: 356, column: 20, scope: !1090, atomGroup: 37, atomRank: 2)
!1345 = !DILocation(line: 356, column: 20, scope: !1090, atomGroup: 37, atomRank: 1)
!1346 = !DILocation(line: 357, column: 29, scope: !1089, atomGroup: 38, atomRank: 1)
!1347 = !DILocation(line: 369, column: 5, scope: !1078, inlinedAt: !1088)
!1348 = !DILocation(line: 370, column: 5, scope: !1078, inlinedAt: !1088)
!1349 = !DILocation(line: 371, column: 38, scope: !1078, inlinedAt: !1088)
!1350 = !DILocation(line: 371, column: 48, scope: !1078, inlinedAt: !1088)
!1351 = !DILocation(line: 373, column: 52, scope: !1078, inlinedAt: !1088)
!1352 = !DILocation(line: 373, column: 42, scope: !1078, inlinedAt: !1088)
!1353 = !DILocation(line: 373, column: 63, scope: !1078, inlinedAt: !1088)
!1354 = !DILocation(line: 373, column: 5, scope: !1078, inlinedAt: !1088)
!1355 = !DILocation(line: 374, column: 21, scope: !1078, inlinedAt: !1088)
!1356 = !DILocation(line: 374, column: 5, scope: !1078, inlinedAt: !1088)
!1357 = !DILocation(line: 375, column: 5, scope: !1078, inlinedAt: !1088)
!1358 = !DILocation(line: 376, column: 1, scope: !1078, inlinedAt: !1088)
!1359 = !DILocation(line: 359, column: 54, scope: !1089)
!1360 = !DILocation(line: 359, column: 64, scope: !1089)
!1361 = !DILocation(line: 359, column: 78, scope: !1089)
!1362 = !DILocation(line: 359, column: 85, scope: !1089)
!1363 = !DILocation(line: 359, column: 13, scope: !1089)
!1364 = !DILocation(line: 360, column: 30, scope: !1089)
!1365 = !DILocation(line: 360, column: 40, scope: !1089)
!1366 = !DILocation(line: 360, column: 29, scope: !1089)
!1367 = !DILocation(line: 360, column: 13, scope: !1089)
!1368 = !DILocation(line: 361, column: 13, scope: !1089)
!1369 = !DILocation(line: 362, column: 9, scope: !1089)
!1370 = !DILocation(line: 365, column: 1, scope: !1066)
!1371 = !DILocation(line: 365, column: 1, scope: !1066, atomGroup: 40, atomRank: 1)
!1372 = distinct !DIAssignID()
!1373 = !DILocation(line: 0, scope: !1078)
!1374 = distinct !DIAssignID()
!1375 = !DILocation(line: 369, column: 5, scope: !1078)
!1376 = !DILocation(line: 370, column: 5, scope: !1078)
!1377 = !DILocation(line: 371, column: 38, scope: !1078)
!1378 = !DILocation(line: 371, column: 48, scope: !1078)
!1379 = !DILocation(line: 371, column: 38, scope: !1078, atomGroup: 1, atomRank: 2)
!1380 = !DILocation(line: 373, column: 52, scope: !1078)
!1381 = !DILocation(line: 373, column: 42, scope: !1078)
!1382 = !DILocation(line: 373, column: 63, scope: !1078)
!1383 = !DILocation(line: 373, column: 5, scope: !1078)
!1384 = !DILocation(line: 374, column: 21, scope: !1078)
!1385 = !DILocation(line: 374, column: 5, scope: !1078)
!1386 = !DILocation(line: 375, column: 5, scope: !1078)
!1387 = !DILocation(line: 376, column: 1, scope: !1078)
!1388 = !DILocation(line: 376, column: 1, scope: !1078, atomGroup: 2, atomRank: 1)
!1389 = !DISubprogram(name: "Flash_GotoLabel", scope: !64, file: !64, line: 104, type: !1390, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1390 = !DISubroutineType(types: !1391)
!1391 = !{null, !695, !941, !11}
!1392 = !DISubprogram(name: "ColorFade_StartOut", scope: !64, file: !64, line: 140, type: !1393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1393 = !DISubroutineType(types: !1394)
!1394 = !{null, !11, !11, !11, !11}
!1395 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !64, file: !64, line: 106, type: !1396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1396 = !DISubroutineType(types: !1397)
!1397 = !{null, !695, !942, !941}
!1398 = distinct !DISubprogram(name: "SurvSel_Run", scope: !81, file: !81, line: 382, type: !1058, scopeLine: 382, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1399, keyInstructions: true)
!1399 = !{!1400, !1401, !1402, !1441}
!1400 = !DILocalVariable(name: "section", arg: 1, scope: !1398, file: !81, line: 382, type: !11)
!1401 = !DILocalVariable(name: "result", scope: !1398, file: !81, line: 383, type: !11)
!1402 = !DILocalVariable(name: "v", scope: !1403, file: !81, line: 397, type: !1405)
!1403 = distinct !DILexicalBlock(scope: !1404, file: !81, line: 396, column: 9)
!1404 = distinct !DILexicalBlock(scope: !1398, file: !81, line: 387, column: 15)
!1405 = !DIDerivedType(tag: DW_TAG_typedef, name: "Mission100View", file: !1406, line: 8, baseType: !1407)
!1406 = !DIFile(filename: "port/include/mission100_view.h", directory: "/tmp/bt3")
!1407 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1406, line: 3, size: 24928, elements: !1408)
!1408 = !{!1409, !1410, !1411, !1412, !1413, !1414, !1415, !1416, !1417, !1421, !1422, !1423, !1424, !1425, !1426, !1428, !1432, !1436, !1440}
!1409 = !DIDerivedType(tag: DW_TAG_member, name: "speech", scope: !1407, file: !1406, line: 4, baseType: !13, size: 32)
!1410 = !DIDerivedType(tag: DW_TAG_member, name: "speaker", scope: !1407, file: !1406, line: 5, baseType: !13, size: 32, offset: 32)
!1411 = !DIDerivedType(tag: DW_TAG_member, name: "screen", scope: !1407, file: !1406, line: 5, baseType: !13, size: 32, offset: 64)
!1412 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !1407, file: !1406, line: 5, baseType: !13, size: 32, offset: 96)
!1413 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !1407, file: !1406, line: 5, baseType: !13, size: 32, offset: 128)
!1414 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !1407, file: !1406, line: 5, baseType: !13, size: 32, offset: 160)
!1415 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !1407, file: !1406, line: 5, baseType: !13, size: 32, offset: 192)
!1416 = !DIDerivedType(tag: DW_TAG_member, name: "detail", scope: !1407, file: !1406, line: 5, baseType: !13, size: 32, offset: 224)
!1417 = !DIDerivedType(tag: DW_TAG_member, name: "cleared", scope: !1407, file: !1406, line: 5, baseType: !1418, size: 160, offset: 256)
!1418 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 160, elements: !1419)
!1419 = !{!1420}
!1420 = !DISubrange(count: 5)
!1421 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !1407, file: !1406, line: 5, baseType: !1418, size: 160, offset: 416)
!1422 = !DIDerivedType(tag: DW_TAG_member, name: "opponents", scope: !1407, file: !1406, line: 5, baseType: !1418, size: 160, offset: 576)
!1423 = !DIDerivedType(tag: DW_TAG_member, name: "costumes", scope: !1407, file: !1406, line: 5, baseType: !1418, size: 160, offset: 736)
!1424 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !1407, file: !1406, line: 5, baseType: !13, size: 32, offset: 896)
!1425 = !DIDerivedType(tag: DW_TAG_member, name: "score", scope: !1407, file: !1406, line: 6, baseType: !13, size: 32, offset: 928)
!1426 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1407, file: !1406, line: 6, baseType: !1427, size: 96, offset: 960)
!1427 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 96, elements: !18)
!1428 = !DIDerivedType(tag: DW_TAG_member, name: "help", scope: !1407, file: !1406, line: 7, baseType: !1429, size: 14400, offset: 1056)
!1429 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 14400, elements: !1430)
!1430 = !{!1431}
!1431 = !DISubrange(count: 1800)
!1432 = !DIDerivedType(tag: DW_TAG_member, name: "names", scope: !1407, file: !1406, line: 7, baseType: !1433, size: 6400, offset: 15456)
!1433 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 6400, elements: !1434)
!1434 = !{!1420, !1435}
!1435 = !DISubrange(count: 160)
!1436 = !DIDerivedType(tag: DW_TAG_member, name: "team", scope: !1407, file: !1406, line: 7, baseType: !1437, size: 1536, offset: 21856)
!1437 = !DICompositeType(tag: DW_TAG_array_type, baseType: !83, size: 1536, elements: !1438)
!1438 = !{!1439}
!1439 = !DISubrange(count: 192)
!1440 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !1407, file: !1406, line: 7, baseType: !1437, size: 1536, offset: 23392)
!1441 = !DILocalVariable(name: "i", scope: !1403, file: !81, line: 401, type: !13)
!1442 = distinct !DIAssignID()
!1443 = !DILocation(line: 0, scope: !1398)
!1444 = distinct !DIAssignID()
!1445 = !DILocation(line: 0, scope: !1403)
!1446 = !DILocation(line: 383, column: 5, scope: !1398)
!1447 = !DILocation(line: 383, column: 9, scope: !1398, atomGroup: 1, atomRank: 1)
!1448 = distinct !DIAssignID()
!1449 = !DILocation(line: 385, column: 5, scope: !1398)
!1450 = !DILocation(line: 386, column: 5, scope: !1398)
!1451 = !DILocation(line: 387, column: 5, scope: !1398)
!1452 = !DILocation(line: 388, column: 9, scope: !1404)
!1453 = !DILocation(line: 389, column: 9, scope: !1404)
!1454 = !DILocation(line: 390, column: 9, scope: !1404)
!1455 = !DILocation(line: 391, column: 9, scope: !1404)
!1456 = !DILocation(line: 250, column: 9, scope: !971, inlinedAt: !1457)
!1457 = distinct !DILocation(line: 392, column: 9, scope: !1404)
!1458 = !DILocation(line: 250, column: 20, scope: !971, inlinedAt: !1457)
!1459 = !DILocation(line: 250, column: 26, scope: !971, inlinedAt: !1457)
!1460 = !DILocation(line: 250, column: 26, scope: !971, inlinedAt: !1457, atomGroup: 1, atomRank: 2)
!1461 = !DILocation(line: 250, column: 26, scope: !971, inlinedAt: !1457, atomGroup: 1, atomRank: 1)
!1462 = !DILocation(line: 253, column: 9, scope: !977, inlinedAt: !1457)
!1463 = !DILocation(line: 253, column: 19, scope: !977, inlinedAt: !1457)
!1464 = !DILocation(line: 253, column: 25, scope: !977, inlinedAt: !1457, atomGroup: 3, atomRank: 2)
!1465 = !DILocation(line: 253, column: 25, scope: !977, inlinedAt: !1457, atomGroup: 3, atomRank: 1)
!1466 = !DILocation(line: 254, column: 24, scope: !982, inlinedAt: !1457, atomGroup: 4, atomRank: 2)
!1467 = !DILocation(line: 254, column: 24, scope: !982, inlinedAt: !1457, atomGroup: 4, atomRank: 1)
!1468 = !DILocation(line: 257, column: 24, scope: !985, inlinedAt: !1457)
!1469 = !DILocation(line: 255, column: 5, scope: !982, inlinedAt: !1457)
!1470 = !DILocation(line: 0, scope: !967, inlinedAt: !1457)
!1471 = !DILocation(line: 257, column: 34, scope: !985, inlinedAt: !1457)
!1472 = !DILocation(line: 257, column: 23, scope: !985, inlinedAt: !1457)
!1473 = !DILocation(line: 257, column: 9, scope: !985, inlinedAt: !1457)
!1474 = !DILocation(line: 259, column: 1, scope: !967, inlinedAt: !1457, atomGroup: 10, atomRank: 1)
!1475 = !DILocation(line: 393, column: 9, scope: !1404)
!1476 = !DILocation(line: 394, column: 9, scope: !1404)
!1477 = !DILocation(line: 397, column: 13, scope: !1403)
!1478 = distinct !DIAssignID()
!1479 = !DILocation(line: 398, column: 22, scope: !1403, atomGroup: 3, atomRank: 1)
!1480 = !DILocation(line: 399, column: 16, scope: !1481)
!1481 = distinct !DILexicalBlock(scope: !1403, file: !81, line: 399, column: 16)
!1482 = !DILocation(line: 399, column: 32, scope: !1481, atomGroup: 4, atomRank: 2)
!1483 = !DILocation(line: 400, column: 50, scope: !1403)
!1484 = !DILocation(line: 399, column: 32, scope: !1481, atomGroup: 4, atomRank: 1)
!1485 = !DILocation(line: 399, column: 57, scope: !1481)
!1486 = !DILocation(line: 399, column: 46, scope: !1481, atomGroup: 5, atomRank: 2)
!1487 = !DILocation(line: 399, column: 44, scope: !1481, atomGroup: 5, atomRank: 1)
!1488 = distinct !DIAssignID()
!1489 = !DILocation(line: 399, column: 36, scope: !1481)
!1490 = !DILocation(line: 400, column: 21, scope: !1403, atomGroup: 6, atomRank: 1)
!1491 = distinct !DIAssignID()
!1492 = !DILocation(line: 400, column: 31, scope: !1403, atomGroup: 7, atomRank: 1)
!1493 = distinct !DIAssignID()
!1494 = !DILocation(line: 400, column: 41, scope: !1403, atomGroup: 8, atomRank: 1)
!1495 = distinct !DIAssignID()
!1496 = !DILocation(line: 400, column: 60, scope: !1403)
!1497 = !DILocation(line: 400, column: 50, scope: !1403, atomGroup: 9, atomRank: 2)
!1498 = !DILocation(line: 400, column: 49, scope: !1403, atomGroup: 9, atomRank: 1)
!1499 = distinct !DIAssignID()
!1500 = !DILocation(line: 400, column: 86, scope: !1403)
!1501 = !DILocation(line: 400, column: 86, scope: !1403, atomGroup: 10, atomRank: 2)
!1502 = !DILocation(line: 400, column: 75, scope: !1403, atomGroup: 10, atomRank: 1)
!1503 = distinct !DIAssignID()
!1504 = !DILocation(line: 401, column: 13, scope: !1403)
!1505 = !DILocation(line: 401, column: 84, scope: !1506)
!1506 = distinct !DILexicalBlock(scope: !1403, file: !81, line: 401, column: 13)
!1507 = !DILocation(line: 401, column: 55, scope: !1506)
!1508 = !DILocation(line: 401, column: 94, scope: !1506)
!1509 = !DILocalVariable(name: "out", arg: 1, scope: !1510, file: !1511, line: 3, type: !941)
!1510 = distinct !DISubprogram(name: "mission100_line", scope: !1511, file: !1511, line: 3, type: !1512, scopeLine: 3, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1514, keyInstructions: true)
!1511 = !DIFile(filename: "port/include/ultimate_text.inc", directory: "/tmp/bt3")
!1512 = !DISubroutineType(types: !1513)
!1513 = !{null, !941, !13, !385, !13}
!1514 = !{!1509, !1515, !1516, !1517, !1518, !1519}
!1515 = !DILocalVariable(name: "capacity", arg: 2, scope: !1510, file: !1511, line: 3, type: !13)
!1516 = !DILocalVariable(name: "table", arg: 3, scope: !1510, file: !1511, line: 3, type: !385)
!1517 = !DILocalVariable(name: "line", arg: 4, scope: !1510, file: !1511, line: 3, type: !13)
!1518 = !DILocalVariable(name: "entries", scope: !1510, file: !1511, line: 4, type: !72)
!1519 = !DILocalVariable(name: "source", scope: !1510, file: !1511, line: 6, type: !73)
!1520 = !DILocation(line: 0, scope: !1510, inlinedAt: !1521)
!1521 = distinct !DILocation(line: 401, column: 39, scope: !1506)
!1522 = !DILocation(line: 5, column: 9, scope: !1523, inlinedAt: !1521, atomGroup: 2, atomRank: 2)
!1523 = distinct !DILexicalBlock(scope: !1510, file: !1511, line: 5, column: 8)
!1524 = !DILocation(line: 5, column: 14, scope: !1523, inlinedAt: !1521, atomGroup: 2, atomRank: 1)
!1525 = !DILocation(line: 5, column: 39, scope: !1523, inlinedAt: !1521)
!1526 = !DILocation(line: 5, column: 44, scope: !1523, inlinedAt: !1521)
!1527 = !DILocation(line: 5, column: 54, scope: !1523, inlinedAt: !1521)
!1528 = !DILocation(line: 5, column: 42, scope: !1523, inlinedAt: !1521, atomGroup: 4, atomRank: 2)
!1529 = !DILocation(line: 5, column: 22, scope: !1523, inlinedAt: !1521, atomGroup: 4, atomRank: 1)
!1530 = !DILocation(line: 6, column: 56, scope: !1510, inlinedAt: !1521)
!1531 = !DILocation(line: 6, column: 89, scope: !1510, inlinedAt: !1521)
!1532 = !DILocation(line: 6, column: 52, scope: !1510, inlinedAt: !1521)
!1533 = !DILocation(line: 6, column: 52, scope: !1510, inlinedAt: !1521, atomGroup: 6, atomRank: 2)
!1534 = !DILocation(line: 7, column: 8, scope: !1535, inlinedAt: !1521)
!1535 = distinct !DILexicalBlock(scope: !1510, file: !1511, line: 7, column: 8)
!1536 = !DILocation(line: 7, column: 15, scope: !1535, inlinedAt: !1521, atomGroup: 7, atomRank: 2)
!1537 = !DILocation(line: 7, column: 15, scope: !1535, inlinedAt: !1521, atomGroup: 7, atomRank: 1)
!1538 = !DILocation(line: 7, column: 24, scope: !1535, inlinedAt: !1521)
!1539 = !DILocation(line: 401, column: 29, scope: !1506)
!1540 = !DILocation(line: 401, column: 36, scope: !1506, atomGroup: 14, atomRank: 2)
!1541 = !DILocation(line: 401, column: 26, scope: !1506, atomGroup: 12, atomRank: 1)
!1542 = !DILocation(line: 401, column: 13, scope: !1403, atomGroup: 13, atomRank: 1)
!1543 = distinct !{!1543, !1504, !1544}
!1544 = !DILocation(line: 401, column: 106, scope: !1403)
!1545 = !DILocation(line: 402, column: 41, scope: !1403)
!1546 = !DILocation(line: 402, column: 23, scope: !1403)
!1547 = !DILocation(line: 402, column: 46, scope: !1403)
!1548 = !DILocation(line: 402, column: 46, scope: !1403, atomGroup: 16, atomRank: 3)
!1549 = !DILocation(line: 402, column: 23, scope: !1403, atomGroup: 16, atomRank: 2)
!1550 = !DILocation(line: 402, column: 22, scope: !1403, atomGroup: 16, atomRank: 1)
!1551 = distinct !DIAssignID()
!1552 = !DILocation(line: 402, column: 85, scope: !1403)
!1553 = !DILocation(line: 402, column: 85, scope: !1403, atomGroup: 17, atomRank: 3)
!1554 = !DILocation(line: 402, column: 62, scope: !1403, atomGroup: 17, atomRank: 2)
!1555 = !DILocation(line: 402, column: 61, scope: !1403, atomGroup: 17, atomRank: 1)
!1556 = distinct !DIAssignID()
!1557 = !DILocation(line: 402, column: 126, scope: !1403)
!1558 = !DILocation(line: 402, column: 126, scope: !1403, atomGroup: 18, atomRank: 3)
!1559 = !DILocation(line: 402, column: 103, scope: !1403, atomGroup: 18, atomRank: 2)
!1560 = !DILocation(line: 402, column: 102, scope: !1403, atomGroup: 18, atomRank: 1)
!1561 = distinct !DIAssignID()
!1562 = !DILocation(line: 403, column: 44, scope: !1403)
!1563 = !DILocation(line: 403, column: 49, scope: !1403, atomGroup: 19, atomRank: 2)
!1564 = !DILocation(line: 403, column: 20, scope: !1403, atomGroup: 19, atomRank: 1)
!1565 = distinct !DIAssignID()
!1566 = !DILocation(line: 403, column: 75, scope: !1403)
!1567 = !DILocation(line: 403, column: 64, scope: !1403)
!1568 = !DILocation(line: 403, column: 87, scope: !1403, atomGroup: 20, atomRank: 2)
!1569 = !DILocation(line: 403, column: 63, scope: !1403, atomGroup: 20, atomRank: 1)
!1570 = distinct !DIAssignID()
!1571 = !DILocation(line: 404, column: 46, scope: !1403)
!1572 = !DILocation(line: 404, column: 46, scope: !1403, atomGroup: 21, atomRank: 3)
!1573 = !DILocation(line: 404, column: 23, scope: !1403, atomGroup: 21, atomRank: 2)
!1574 = !DILocation(line: 404, column: 22, scope: !1403, atomGroup: 21, atomRank: 1)
!1575 = distinct !DIAssignID()
!1576 = !DILocation(line: 405, column: 16, scope: !1577)
!1577 = distinct !DILexicalBlock(scope: !1403, file: !81, line: 405, column: 16)
!1578 = !DILocation(line: 405, column: 32, scope: !1577, atomGroup: 22, atomRank: 2)
!1579 = !DILocation(line: 405, column: 32, scope: !1577, atomGroup: 22, atomRank: 1)
!1580 = !DILocation(line: 405, column: 47, scope: !1577)
!1581 = !DILocation(line: 405, column: 57, scope: !1577)
!1582 = !DILocation(line: 405, column: 46, scope: !1577, atomGroup: 23, atomRank: 2)
!1583 = !DILocation(line: 405, column: 44, scope: !1577, atomGroup: 23, atomRank: 1)
!1584 = distinct !DIAssignID()
!1585 = !DILocation(line: 405, column: 36, scope: !1577)
!1586 = !DILocation(line: 406, column: 13, scope: !1403)
!1587 = !DILocation(line: 407, column: 9, scope: !1404)
!1588 = !DILocation(line: 409, column: 9, scope: !1404)
!1589 = !DILocation(line: 410, column: 9, scope: !1404)
!1590 = !DILocation(line: 411, column: 9, scope: !1404)
!1591 = !DILocation(line: 412, column: 9, scope: !1404)
!1592 = !DILocation(line: 413, column: 13, scope: !1593)
!1593 = distinct !DILexicalBlock(scope: !1404, file: !81, line: 413, column: 13)
!1594 = !DILocation(line: 413, column: 13, scope: !1593, atomGroup: 24, atomRank: 2)
!1595 = !DILocation(line: 413, column: 13, scope: !1593, atomGroup: 24, atomRank: 1)
!1596 = !DILocation(line: 414, column: 19, scope: !1597)
!1597 = distinct !DILexicalBlock(scope: !1598, file: !81, line: 414, column: 17)
!1598 = distinct !DILexicalBlock(scope: !1593, file: !81, line: 413, column: 35)
!1599 = !DILocation(line: 414, column: 29, scope: !1597)
!1600 = !DILocation(line: 414, column: 35, scope: !1597)
!1601 = !DILocation(line: 414, column: 35, scope: !1597, atomGroup: 25, atomRank: 2)
!1602 = !DILocation(line: 414, column: 40, scope: !1597, atomGroup: 25, atomRank: 1)
!1603 = !DILocation(line: 414, column: 63, scope: !1597)
!1604 = !DILocation(line: 414, column: 69, scope: !1597)
!1605 = !DILocation(line: 414, column: 69, scope: !1597, atomGroup: 26, atomRank: 2)
!1606 = !DILocation(line: 414, column: 40, scope: !1597, atomGroup: 26, atomRank: 1)
!1607 = !DILocation(line: 415, column: 33, scope: !1608, atomGroup: 27, atomRank: 2)
!1608 = distinct !DILexicalBlock(scope: !1597, file: !81, line: 414, column: 75)
!1609 = !DILocation(line: 415, column: 33, scope: !1608, atomGroup: 27, atomRank: 1)
!1610 = !DILocation(line: 416, column: 13, scope: !1608)
!1611 = !DILocation(line: 418, column: 13, scope: !1612)
!1612 = distinct !DILexicalBlock(scope: !1404, file: !81, line: 418, column: 13)
!1613 = !DILocation(line: 418, column: 13, scope: !1612, atomGroup: 28, atomRank: 2)
!1614 = !DILocation(line: 418, column: 13, scope: !1612, atomGroup: 28, atomRank: 1)
!1615 = !DILocation(line: 419, column: 13, scope: !1616)
!1616 = distinct !DILexicalBlock(scope: !1612, file: !81, line: 418, column: 38)
!1617 = !DILocation(line: 420, column: 13, scope: !1616)
!1618 = !DILocation(line: 421, column: 13, scope: !1616, atomGroup: 29, atomRank: 1)
!1619 = !DILocation(line: 423, column: 13, scope: !1620)
!1620 = distinct !DILexicalBlock(scope: !1404, file: !81, line: 423, column: 13)
!1621 = !DILocation(line: 423, column: 13, scope: !1620, atomGroup: 30, atomRank: 2)
!1622 = !DILocation(line: 423, column: 13, scope: !1620, atomGroup: 30, atomRank: 1)
!1623 = !DILocation(line: 426, column: 13, scope: !1624)
!1624 = distinct !DILexicalBlock(scope: !1404, file: !81, line: 426, column: 13)
!1625 = !DILocation(line: 426, column: 23, scope: !1624)
!1626 = !DILocation(line: 426, column: 29, scope: !1624)
!1627 = !DILocation(line: 426, column: 29, scope: !1624, atomGroup: 32, atomRank: 2)
!1628 = !DILocation(line: 426, column: 29, scope: !1624, atomGroup: 32, atomRank: 1)
!1629 = !DILocation(line: 427, column: 27, scope: !1630)
!1630 = distinct !DILexicalBlock(scope: !1631, file: !81, line: 427, column: 17)
!1631 = distinct !DILexicalBlock(scope: !1624, file: !81, line: 426, column: 34)
!1632 = !DILocation(line: 427, column: 33, scope: !1630, atomGroup: 33, atomRank: 2)
!1633 = !DILocation(line: 427, column: 33, scope: !1630, atomGroup: 33, atomRank: 1)
!1634 = !DILocation(line: 428, column: 17, scope: !1635)
!1635 = distinct !DILexicalBlock(scope: !1630, file: !81, line: 427, column: 39)
!1636 = !DILocation(line: 429, column: 13, scope: !1635)
!1637 = !DILocation(line: 430, column: 30, scope: !1638)
!1638 = distinct !DILexicalBlock(scope: !1624, file: !81, line: 430, column: 20)
!1639 = !DILocation(line: 430, column: 39, scope: !1638, atomGroup: 34, atomRank: 2)
!1640 = !DILocation(line: 430, column: 39, scope: !1638, atomGroup: 34, atomRank: 1)
!1641 = !DILocation(line: 431, column: 13, scope: !1642)
!1642 = distinct !DILexicalBlock(scope: !1638, file: !81, line: 430, column: 45)
!1643 = !DILocation(line: 432, column: 9, scope: !1642)
!1644 = !DILocation(line: 434, column: 9, scope: !1645)
!1645 = distinct !DILexicalBlock(scope: !1398, file: !81, line: 434, column: 9)
!1646 = !DILocation(line: 434, column: 9, scope: !1645, atomGroup: 35, atomRank: 2)
!1647 = !DILocation(line: 434, column: 9, scope: !1645, atomGroup: 35, atomRank: 1)
!1648 = !DILocation(line: 435, column: 9, scope: !1649)
!1649 = distinct !DILexicalBlock(scope: !1645, file: !81, line: 434, column: 17)
!1650 = !DILocation(line: 436, column: 5, scope: !1649)
!1651 = !DILocation(line: 438, column: 5, scope: !1398)
!1652 = !DILocation(line: 154, column: 5, scope: !713, inlinedAt: !1653)
!1653 = distinct !DILocation(line: 440, column: 5, scope: !1398)
!1654 = !DILocation(line: 0, scope: !713, inlinedAt: !1653)
!1655 = !DILocation(line: 156, column: 24, scope: !719, inlinedAt: !1653)
!1656 = !DILocation(line: 156, column: 34, scope: !719, inlinedAt: !1653)
!1657 = !DILocation(line: 156, column: 23, scope: !719, inlinedAt: !1653)
!1658 = !DILocation(line: 156, column: 9, scope: !719, inlinedAt: !1653)
!1659 = !DILocation(line: 158, column: 9, scope: !725, inlinedAt: !1653)
!1660 = !DILocation(line: 158, column: 19, scope: !725, inlinedAt: !1653)
!1661 = !DILocation(line: 158, column: 23, scope: !725, inlinedAt: !1653, atomGroup: 6, atomRank: 2)
!1662 = !DILocation(line: 158, column: 23, scope: !725, inlinedAt: !1653, atomGroup: 6, atomRank: 1)
!1663 = !DILocation(line: 159, column: 19, scope: !730, inlinedAt: !1653)
!1664 = !DILocation(line: 159, column: 9, scope: !730, inlinedAt: !1653)
!1665 = !DILocation(line: 160, column: 9, scope: !730, inlinedAt: !1653)
!1666 = !DILocation(line: 160, column: 19, scope: !730, inlinedAt: !1653)
!1667 = !DILocation(line: 160, column: 23, scope: !730, inlinedAt: !1653, atomGroup: 7, atomRank: 1)
!1668 = !DILocation(line: 162, column: 9, scope: !736, inlinedAt: !1653)
!1669 = !DILocation(line: 161, column: 5, scope: !730, inlinedAt: !1653)
!1670 = !DILocation(line: 162, column: 18, scope: !736, inlinedAt: !1653, atomGroup: 8, atomRank: 2)
!1671 = !DILocation(line: 162, column: 18, scope: !736, inlinedAt: !1653, atomGroup: 8, atomRank: 1)
!1672 = !DILocation(line: 163, column: 19, scope: !741, inlinedAt: !1653)
!1673 = !DILocation(line: 163, column: 9, scope: !741, inlinedAt: !1653)
!1674 = !DILocation(line: 164, column: 18, scope: !741, inlinedAt: !1653, atomGroup: 9, atomRank: 1)
!1675 = !DILocation(line: 165, column: 5, scope: !741, inlinedAt: !1653)
!1676 = !DILocation(line: 441, column: 5, scope: !1398)
!1677 = !DILocation(line: 443, column: 1, scope: !1398)
!1678 = !DILocation(line: 442, column: 5, scope: !1398, atomGroup: 37, atomRank: 1)
!1679 = !DISubprogram(name: "ColorFade_StartIn", scope: !64, file: !64, line: 139, type: !1393, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1680 = !DISubprogram(name: "Gfx_BeginFrame", scope: !64, file: !64, line: 133, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1681 = !DISubprogram(name: "Pad_Update", scope: !1682, file: !1682, line: 145, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1682 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3")
!1683 = !DISubprogram(name: "Snd_Update", scope: !64, file: !64, line: 131, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1684 = !DISubprogram(name: "ColorFade_Update", scope: !64, file: !64, line: 141, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1685 = !DISubprogram(name: "Port_Mission100Publish", scope: !1406, file: !1406, line: 12, type: !1686, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1686 = !DISubroutineType(types: !1687)
!1687 = !{null, !1688}
!1688 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1689, size: 64)
!1689 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1405)
!1690 = !DISubprogram(name: "ColorFade_Draw", scope: !64, file: !64, line: 142, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1691 = !DISubprogram(name: "Gfx_EndFrame", scope: !64, file: !64, line: 134, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1692 = !DISubprogram(name: "Dma_Flush", scope: !64, file: !64, line: 135, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1693 = !DISubprogram(name: "File_Stub264D90", scope: !64, file: !64, line: 137, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1694 = !DISubprogram(name: "ColorFade_IsInDone", scope: !64, file: !64, line: 143, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1695 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !64, file: !64, line: 145, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1696 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !64, file: !64, line: 129, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1697 = !DISubprogram(name: "Voice_FadeOutStep", scope: !64, file: !64, line: 128, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1698 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !64, file: !64, line: 144, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1699 = !DISubprogram(name: "Dma_ResetBuffers", scope: !64, file: !64, line: 136, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1700 = !DISubprogram(name: "PortA11y_Utf8", scope: !1511, file: !1511, line: 2, type: !1701, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1701 = !DISubroutineType(types: !1702)
!1702 = !{!13, !941, !13, !73}
