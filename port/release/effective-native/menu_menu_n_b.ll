; ModuleID = '/tmp/bt3/src/menu/menu_n_b.c'
source_filename = "/tmp/bt3/src/menu/menu_n_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.ColorFade = type { i32, i8, i8, i8, i8, i32, i32 }
%struct.NCourse = type { i32, i32, i32, i32, i32, i32, [8 x i32] }
%struct.NFoe = type { i32, i32, i32, i32, [7 x i32] }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }
%struct.MTextBox = type { [140 x i8] }
%struct.NCourseRec = type { i8, i8, [3 x i8], [3 x i8], i32 }
%struct.MFlash = type { i32, i32, i32, i32, i32, [6 x i32] }
%struct.UltimateDeckList = type { i32, i32, [5 x i32], [5 x i32], i32, i32, i32, i32, i32, [3 x i32], i32, i32, [8 x i32], [8 x i32] }

@gUbzSel = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@gProgress = external local_unnamed_addr global i32, align 4
@.str = private unnamed_addr constant [14 x i8] c"mc_guide_17go\00", align 1, !dbg !102
@.str.1 = private unnamed_addr constant [18 x i8] c"mc_guide_17go_eye\00", align 1, !dbg !109
@.str.2 = private unnamed_addr constant [20 x i8] c"mc_guide_17go_mouth\00", align 1, !dbg !114
@.str.3 = private unnamed_addr constant [20 x i8] c"mc_window_plate%02d\00", align 1, !dbg !119
@.str.4 = private unnamed_addr constant [18 x i8] c"mc_window_text1_0\00", align 1, !dbg !121
@gSaveData = external local_unnamed_addr global i32, align 4
@.str.5 = private unnamed_addr constant [12 x i8] c"mc_rankmoji\00", align 1, !dbg !123
@.str.6 = private unnamed_addr constant [19 x i8] c"mc_mission_plate01\00", align 1, !dbg !126
@.str.7 = private unnamed_addr constant [22 x i8] c"mc_mission_plate_text\00", align 1, !dbg !131
@.str.8 = private unnamed_addr constant [8 x i8] c"mc_rank\00", align 1, !dbg !136
@.str.9 = private unnamed_addr constant [17 x i8] c"mc_time_suji%02d\00", align 1, !dbg !139
@.str.10 = private unnamed_addr constant [15 x i8] c"mc_time_text02\00", align 1, !dbg !144
@.str.11 = private unnamed_addr constant [18 x i8] c"mc_score_suji%02d\00", align 1, !dbg !149
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str.12 = private unnamed_addr constant [12 x i8] c"fl_on_start\00", align 1, !dbg !151
@.str.13 = private unnamed_addr constant [13 x i8] c"fl_off_start\00", align 1, !dbg !153
@.str.14 = private unnamed_addr constant [12 x i8] c"fl_rank_out\00", align 1, !dbg !158
@.str.15 = private unnamed_addr constant [13 x i8] c"fl_menu%d_in\00", align 1, !dbg !160
@.str.16 = private unnamed_addr constant [15 x i8] c"fl_menu_cansel\00", align 1, !dbg !162
@.str.17 = private unnamed_addr constant [11 x i8] c"fl_rank_in\00", align 1, !dbg !164
@.str.18 = private unnamed_addr constant [17 x i8] c"fl_menu%d_cansel\00", align 1, !dbg !169
@gColorFade = external local_unnamed_addr global %struct.ColorFade, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbzSel_SetupBattle() local_unnamed_addr #0 !dbg !242 {
  %1 = alloca [8 x i16], align 16, !DIAssignID !265
    #dbg_assign(i1 poison, !246, !DIExpression(), !265, ptr %1, !DIExpression(), !266)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !267
  %2 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !268
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1128, !dbg !269
  %4 = load ptr addrspace(271), ptr addrspace(271) %3, align 4, !dbg !269
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1064, !dbg !270
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !271
  %7 = getelementptr inbounds %struct.NCourse, ptr addrspace(271) %4, i32 %6, !dbg !272
    #dbg_value(ptr addrspace(271) %7, !247, !DIExpression(), !266)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !273
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !273
  %10 = icmp ne i32 %9, 0, !dbg !274
  %11 = zext i1 %10 to i32, !dbg !275
    #dbg_value(i32 %11, !248, !DIExpression(), !266)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 20, !dbg !276
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !276
  %14 = icmp ne i32 %13, 0, !dbg !277
  %15 = zext i1 %14 to i32, !dbg !278
    #dbg_value(i32 %15, !249, !DIExpression(), !266)
  %16 = load i32, ptr addrspace(271) %7, align 4, !dbg !279
    #dbg_value(i32 %16, !250, !DIExpression(), !266)
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !280
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !281
    #dbg_value(i32 %18, !251, !DIExpression(), !266)
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !282
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !283
    #dbg_value(i32 %20, !252, !DIExpression(), !266)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 16, !dbg !284
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !285
    #dbg_value(i32 %22, !253, !DIExpression(), !266)
  %23 = icmp eq i32 %16, 998, !dbg !286
  br i1 %23, label %24, label %26, !dbg !288

24:                                               ; preds = %0
  %25 = tail call i32 @Rand_Range(i32 noundef 8) #5, !dbg !289
    #dbg_value(i32 %25, !250, !DIExpression(), !266)
  br label %26, !dbg !291

26:                                               ; preds = %24, %0
  %27 = phi i32 [ %25, %24 ], [ %16, %0 ], !dbg !266
    #dbg_value(i32 %27, !250, !DIExpression(), !266)
  %28 = icmp eq i32 %20, 998, !dbg !292
  br i1 %28, label %29, label %31, !dbg !294

29:                                               ; preds = %26
  %30 = tail call i32 @Rand_Range(i32 noundef 35) #5, !dbg !295
    #dbg_value(i32 %30, !252, !DIExpression(), !266)
  br label %31, !dbg !297

31:                                               ; preds = %29, %26
  %32 = phi i32 [ %30, %29 ], [ %20, %26 ], !dbg !266
    #dbg_value(i32 %32, !252, !DIExpression(), !266)
  %33 = icmp eq i32 %22, 998, !dbg !298
  %34 = select i1 %33, i32 24, i32 %22, !dbg !300
    #dbg_value(i32 %34, !253, !DIExpression(), !266)
    #dbg_value(i32 0, !254, !DIExpression(), !266)
    #dbg_value(i32 0, !255, !DIExpression(), !266)
  %35 = load ptr addrspace(271), ptr @gUbzSel, align 4
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1132
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !301
  %40 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %37, i32 %39, !dbg !305
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !306
  %42 = icmp eq i32 %41, 999, !dbg !307
  br i1 %42, label %86, label %43, !dbg !308

43:                                               ; preds = %31
    #dbg_value(i32 1, !254, !DIExpression(), !266)
    #dbg_value(i32 1, !255, !DIExpression(), !266)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 28, !dbg !301
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !301
  %46 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %37, i32 %45, !dbg !305
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !306
  %48 = icmp eq i32 %47, 999, !dbg !309
  br i1 %48, label %86, label %49, !dbg !310

49:                                               ; preds = %43
    #dbg_value(i32 2, !254, !DIExpression(), !266)
    #dbg_value(i32 2, !255, !DIExpression(), !266)
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 32, !dbg !301
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !301
  %52 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %37, i32 %51, !dbg !305
  %53 = load i32, ptr addrspace(271) %52, align 4, !dbg !306
  %54 = icmp eq i32 %53, 999, !dbg !311
  br i1 %54, label %86, label %55, !dbg !312

55:                                               ; preds = %49
    #dbg_value(i32 3, !254, !DIExpression(), !266)
    #dbg_value(i32 3, !255, !DIExpression(), !266)
  %56 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !301
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !301
  %58 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %37, i32 %57, !dbg !305
  %59 = load i32, ptr addrspace(271) %58, align 4, !dbg !306
  %60 = icmp eq i32 %59, 999, !dbg !313
  br i1 %60, label %86, label %61, !dbg !314

61:                                               ; preds = %55
    #dbg_value(i32 4, !254, !DIExpression(), !266)
    #dbg_value(i32 4, !255, !DIExpression(), !266)
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 40, !dbg !301
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !301
  %64 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %37, i32 %63, !dbg !305
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !306
  %66 = icmp eq i32 %65, 999, !dbg !315
  br i1 %66, label %86, label %67, !dbg !316

67:                                               ; preds = %61
    #dbg_value(i32 5, !254, !DIExpression(), !266)
    #dbg_value(i32 5, !255, !DIExpression(), !266)
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 44, !dbg !301
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !301
  %70 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %37, i32 %69, !dbg !305
  %71 = load i32, ptr addrspace(271) %70, align 4, !dbg !306
  %72 = icmp eq i32 %71, 999, !dbg !317
  br i1 %72, label %86, label %73, !dbg !318

73:                                               ; preds = %67
    #dbg_value(i32 6, !254, !DIExpression(), !266)
    #dbg_value(i32 6, !255, !DIExpression(), !266)
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 48, !dbg !301
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !301
  %76 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %37, i32 %75, !dbg !305
  %77 = load i32, ptr addrspace(271) %76, align 4, !dbg !306
  %78 = icmp eq i32 %77, 999, !dbg !319
  br i1 %78, label %86, label %79, !dbg !320

79:                                               ; preds = %73
    #dbg_value(i32 7, !254, !DIExpression(), !266)
    #dbg_value(i32 7, !255, !DIExpression(), !266)
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 52, !dbg !301
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !301
  %82 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %37, i32 %81, !dbg !305
  %83 = load i32, ptr addrspace(271) %82, align 4, !dbg !306
  %84 = icmp eq i32 %83, 999, !dbg !321
  %85 = select i1 %84, i32 7, i32 8, !dbg !322
  br label %86, !dbg !322

86:                                               ; preds = %79, %73, %67, %61, %55, %49, %43, %31
  %87 = phi i32 [ 0, %31 ], [ 4, %61 ], [ 1, %43 ], [ %85, %79 ], [ 2, %49 ], [ 5, %67 ], [ 3, %55 ], [ 6, %73 ], !dbg !266
  tail call void @Battle_ClearWork() #5, !dbg !323
  tail call void @BattleSetup_SetRule(i32 noundef 0, i32 noundef 3, i32 noundef %34, i32 noundef %18, i32 noundef %27, i32 noundef %32, i32 noundef %11) #5, !dbg !324
  tail call void @BattleSetup_SetSide(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 1, i32 noundef 1, i32 noundef 1, i32 noundef 0, ptr noundef null) #5, !dbg !325
  tail call void @BattleSetup_SetSide(i32 noundef 1, i32 noundef 2, i32 noundef 1, i32 noundef 1, i32 noundef %15, i32 noundef 1, i32 noundef 0, ptr noundef null) #5, !dbg !326
  %88 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !327
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 1132, !dbg !328
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !328
  %91 = load i32, ptr addrspace(271) %38, align 4, !dbg !329
  %92 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %90, i32 %91, !dbg !327
  %93 = load i32, ptr addrspace(271) %92, align 4, !dbg !330
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 8, !dbg !331
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !331
  tail call void @BattleSetup_SetMember(i32 noundef 1, i32 noundef 0, i32 noundef %93, i32 noundef 0, i32 noundef 0, i32 noundef %95, float noundef 1.000000e+02, ptr noundef null) #5, !dbg !332
    #dbg_value(i32 0, !255, !DIExpression(), !266)
  br i1 %42, label %182, label %96, !dbg !333

96:                                               ; preds = %86
  %97 = addrspacecast ptr %1 to ptr addrspace(271)
  %98 = getelementptr inbounds nuw i8, ptr %1, i64 14
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %97, i32 2
  br label %100, !dbg !333

100:                                              ; preds = %96, %168
  %101 = phi i32 [ 0, %96 ], [ %180, %168 ]
    #dbg_value(i32 %101, !255, !DIExpression(), !266)
  %102 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !334
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 1132, !dbg !335
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !335
  %105 = getelementptr inbounds nuw i32, ptr addrspace(271) %38, i32 %101, !dbg !336
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !336
  %107 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %104, i32 %106, !dbg !337
    #dbg_value(ptr addrspace(271) %107, !256, !DIExpression(), !338)
  %108 = call ptr @memset(ptr noundef nonnull %1, i32 noundef 0, i32 noundef 16) #5, !dbg !339
    #dbg_value(ptr addrspace(271) %97, !259, !DIExpression(), !338)
    #dbg_value(i32 0, !261, !DIExpression(), !338)
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 16
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !340
    #dbg_value(i32 %110, !262, !DIExpression(), !341)
  %111 = icmp eq i32 %110, 999, !dbg !342
  br i1 %111, label %115, label %112, !dbg !344

112:                                              ; preds = %100
  %113 = trunc i32 %110 to i16, !dbg !345
  %114 = add i16 %113, 1, !dbg !345
    #dbg_value(ptr addrspace(271) %99, !259, !DIExpression(), !338)
  store i16 %114, ptr addrspace(271) %97, align 2, !dbg !347
  br label %115, !dbg !348

115:                                              ; preds = %112, %100
  %116 = phi ptr addrspace(271) [ %99, %112 ], [ %97, %100 ], !dbg !338
    #dbg_value(ptr addrspace(271) %116, !259, !DIExpression(), !338)
    #dbg_value(i32 1, !261, !DIExpression(), !338)
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 20, !dbg !349
  %118 = load i32, ptr addrspace(271) %117, align 4, !dbg !350
    #dbg_value(i32 %118, !262, !DIExpression(), !341)
  %119 = icmp eq i32 %118, 999, !dbg !351
  br i1 %119, label %124, label %120, !dbg !352

120:                                              ; preds = %115
  %121 = trunc i32 %118 to i16, !dbg !353
  %122 = add i16 %121, 1, !dbg !353
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 2, !dbg !354
    #dbg_value(ptr addrspace(271) %123, !259, !DIExpression(), !338)
  store i16 %122, ptr addrspace(271) %116, align 2, !dbg !355
  br label %124, !dbg !348

124:                                              ; preds = %120, %115
  %125 = phi ptr addrspace(271) [ %123, %120 ], [ %116, %115 ], !dbg !338
    #dbg_value(ptr addrspace(271) %125, !259, !DIExpression(), !338)
    #dbg_value(i32 2, !261, !DIExpression(), !338)
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 24, !dbg !349
  %127 = load i32, ptr addrspace(271) %126, align 4, !dbg !356
    #dbg_value(i32 %127, !262, !DIExpression(), !341)
  %128 = icmp eq i32 %127, 999, !dbg !357
  br i1 %128, label %133, label %129, !dbg !358

129:                                              ; preds = %124
  %130 = trunc i32 %127 to i16, !dbg !359
  %131 = add i16 %130, 1, !dbg !359
  %132 = getelementptr inbounds nuw i8, ptr addrspace(271) %125, i32 2, !dbg !360
    #dbg_value(ptr addrspace(271) %132, !259, !DIExpression(), !338)
  store i16 %131, ptr addrspace(271) %125, align 2, !dbg !361
  br label %133, !dbg !348

133:                                              ; preds = %129, %124
  %134 = phi ptr addrspace(271) [ %132, %129 ], [ %125, %124 ], !dbg !338
    #dbg_value(ptr addrspace(271) %134, !259, !DIExpression(), !338)
    #dbg_value(i32 3, !261, !DIExpression(), !338)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 28, !dbg !349
  %136 = load i32, ptr addrspace(271) %135, align 4, !dbg !362
    #dbg_value(i32 %136, !262, !DIExpression(), !341)
  %137 = icmp eq i32 %136, 999, !dbg !363
  br i1 %137, label %142, label %138, !dbg !364

138:                                              ; preds = %133
  %139 = trunc i32 %136 to i16, !dbg !365
  %140 = add i16 %139, 1, !dbg !365
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 2, !dbg !366
    #dbg_value(ptr addrspace(271) %141, !259, !DIExpression(), !338)
  store i16 %140, ptr addrspace(271) %134, align 2, !dbg !367
  br label %142, !dbg !348

142:                                              ; preds = %138, %133
  %143 = phi ptr addrspace(271) [ %141, %138 ], [ %134, %133 ], !dbg !338
    #dbg_value(ptr addrspace(271) %143, !259, !DIExpression(), !338)
    #dbg_value(i32 4, !261, !DIExpression(), !338)
  %144 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 32, !dbg !349
  %145 = load i32, ptr addrspace(271) %144, align 4, !dbg !368
    #dbg_value(i32 %145, !262, !DIExpression(), !341)
  %146 = icmp eq i32 %145, 999, !dbg !369
  br i1 %146, label %151, label %147, !dbg !370

147:                                              ; preds = %142
  %148 = trunc i32 %145 to i16, !dbg !371
  %149 = add i16 %148, 1, !dbg !371
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %143, i32 2, !dbg !372
    #dbg_value(ptr addrspace(271) %150, !259, !DIExpression(), !338)
  store i16 %149, ptr addrspace(271) %143, align 2, !dbg !373
  br label %151, !dbg !348

151:                                              ; preds = %147, %142
  %152 = phi ptr addrspace(271) [ %150, %147 ], [ %143, %142 ], !dbg !338
    #dbg_value(ptr addrspace(271) %152, !259, !DIExpression(), !338)
    #dbg_value(i32 5, !261, !DIExpression(), !338)
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 36, !dbg !349
  %154 = load i32, ptr addrspace(271) %153, align 4, !dbg !374
    #dbg_value(i32 %154, !262, !DIExpression(), !341)
  %155 = icmp eq i32 %154, 999, !dbg !375
  br i1 %155, label %160, label %156, !dbg !376

156:                                              ; preds = %151
  %157 = trunc i32 %154 to i16, !dbg !377
  %158 = add i16 %157, 1, !dbg !377
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 2, !dbg !378
    #dbg_value(ptr addrspace(271) %159, !259, !DIExpression(), !338)
  store i16 %158, ptr addrspace(271) %152, align 2, !dbg !379
  br label %160, !dbg !348

160:                                              ; preds = %156, %151
  %161 = phi ptr addrspace(271) [ %159, %156 ], [ %152, %151 ], !dbg !338
    #dbg_value(ptr addrspace(271) %161, !259, !DIExpression(), !338)
    #dbg_value(i32 6, !261, !DIExpression(), !338)
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 40, !dbg !349
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !380
    #dbg_value(i32 %163, !262, !DIExpression(), !341)
  %164 = icmp eq i32 %163, 999, !dbg !381
  br i1 %164, label %168, label %165, !dbg !382

165:                                              ; preds = %160
  %166 = trunc i32 %163 to i16, !dbg !383
  %167 = add i16 %166, 1, !dbg !383
    #dbg_value(ptr addrspace(271) %161, !259, !DIExpression(DW_OP_plus_uconst, 2, DW_OP_stack_value), !338)
  store i16 %167, ptr addrspace(271) %161, align 2, !dbg !384
  br label %168, !dbg !348

168:                                              ; preds = %165, %160
    #dbg_value(ptr addrspace(271) poison, !259, !DIExpression(), !338)
    #dbg_value(i32 7, !261, !DIExpression(), !338)
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 12, !dbg !385
  %170 = load i32, ptr addrspace(271) %169, align 4, !dbg !385
  %171 = icmp eq i32 %170, 999, !dbg !387
  %172 = trunc i32 %170 to i16, !dbg !388
  %173 = add i16 %172, 1, !dbg !388
  %174 = select i1 %171, i16 0, i16 %173, !dbg !388
  store i16 %174, ptr %98, align 2, !dbg !389, !DIAssignID !390
  %175 = load i32, ptr addrspace(271) %107, align 4, !dbg !391
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 4, !dbg !392
  %177 = load i32, ptr addrspace(271) %176, align 4, !dbg !392
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 8, !dbg !393
  %179 = load i32, ptr addrspace(271) %178, align 4, !dbg !393
  call void @BattleSetup_SetPoolMember(i32 noundef %87, i32 noundef %101, i32 noundef %175, i32 noundef %177, i32 noundef 0, i32 noundef %179, float noundef 1.000000e+02, ptr noundef nonnull %1) #5, !dbg !394
  %180 = add nuw nsw i32 %101, 1, !dbg !395
    #dbg_value(i32 %180, !255, !DIExpression(), !266)
  %181 = icmp eq i32 %180, %87, !dbg !396
  br i1 %181, label %182, label %100, !dbg !397, !llvm.loop !398

182:                                              ; preds = %168, %86
  %183 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !401
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 1604, !dbg !402
  store i32 1, ptr addrspace(271) %184, align 4, !dbg !403
  %185 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !404
  %186 = getelementptr inbounds nuw i8, ptr addrspace(271) %185, i32 1608, !dbg !405
  store i32 0, ptr addrspace(271) %186, align 4, !dbg !406
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !407
  ret void, !dbg !408
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !409 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !412 dso_local void @Battle_ClearWork() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !413 dso_local void @BattleSetup_SetRule(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !416 dso_local void @BattleSetup_SetSide(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !420 dso_local void @BattleSetup_SetMember(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !426 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !429 dso_local void @BattleSetup_SetPoolMember(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, float noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbzSel_Init() local_unnamed_addr #0 !dbg !430 {
  %1 = alloca ptr addrspace(271), align 4, !DIAssignID !434
    #dbg_assign(i1 poison, !432, !DIExpression(), !434, ptr %1, !DIExpression(), !435)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !436
    #dbg_assign(ptr addrspace(271) null, !432, !DIExpression(), !437, ptr %1, !DIExpression(), !435)
  %2 = tail call ptr @Heap_Alloc(i32 noundef 1136, i32 noundef 32, i32 noundef 0, i32 noundef 2) #5, !dbg !438
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !439
  store ptr addrspace(271) %3, ptr @gUbzSel, align 4, !dbg !440
  %4 = tail call ptr @memset(ptr noundef %2, i32 noundef 0, i32 noundef 1136) #5, !dbg !441
  %5 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !442
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !443
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !443
  %8 = add nsw i32 %7, 28, !dbg !444
  %9 = tail call ptr @File_LoadSync(i32 noundef %8, ptr noundef null, i32 noundef 0) #5, !dbg !445
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !446
  %11 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !447
  store ptr addrspace(271) %10, ptr addrspace(271) %11, align 4, !dbg !448
  %12 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !449
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !450
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !449
  %15 = tail call ptr @Sprite_Unpack(ptr noundef %14, ptr noundef null, ptr noundef null) #5, !dbg !451
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !452
  %17 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !453
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !454
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !455
  %19 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !456
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !457
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !457
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 32, !dbg !458
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !458
  %24 = and i32 %23, -4, !dbg !459
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 %24, !dbg !460
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 1128, !dbg !461
  store ptr addrspace(271) %25, ptr addrspace(271) %26, align 4, !dbg !462
  %27 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !463
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !464
  %29 = load ptr addrspace(271), ptr addrspace(271) %28, align 4, !dbg !464
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 36, !dbg !465
  %31 = load i32, ptr addrspace(271) %30, align 4, !dbg !465
  %32 = and i32 %31, -4, !dbg !466
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 %32, !dbg !467
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 1132, !dbg !468
  store ptr addrspace(271) %33, ptr addrspace(271) %34, align 4, !dbg !469
  %35 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !470
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !471
  %37 = load ptr addrspace(271), ptr addrspace(271) %36, align 4, !dbg !471
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 16, !dbg !472
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !472
  %40 = and i32 %39, -4, !dbg !473
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 %40, !dbg !474
  store ptr addrspace(271) %41, ptr %1, align 4, !dbg !475, !DIAssignID !476
    #dbg_assign(ptr addrspace(271) %41, !432, !DIExpression(), !476, ptr %1, !DIExpression(), !435)
  %42 = addrspacecast ptr addrspace(271) %41 to ptr, !dbg !477
  call void @Res_RelocateOffsets(ptr noundef nonnull %1, ptr noundef %42, ptr noundef %42) #5, !dbg !478
  %43 = load ptr addrspace(271), ptr %1, align 4, !dbg !479
  %44 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !480
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 64, !dbg !481
  store ptr addrspace(271) %43, ptr addrspace(271) %45, align 4, !dbg !482
  %46 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !483
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 4, !dbg !484
  %48 = load ptr addrspace(271), ptr addrspace(271) %47, align 4, !dbg !484
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 20, !dbg !485
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !485
  %51 = and i32 %50, -4, !dbg !486
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 %51, !dbg !487
  store ptr addrspace(271) %52, ptr %1, align 4, !dbg !488, !DIAssignID !489
    #dbg_assign(ptr addrspace(271) %52, !432, !DIExpression(), !489, ptr %1, !DIExpression(), !435)
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !490
  call void @Res_RelocateOffsets(ptr noundef nonnull %1, ptr noundef %53, ptr noundef %53) #5, !dbg !491
  %54 = load ptr addrspace(271), ptr %1, align 4, !dbg !492
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 16, !dbg !493
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !493
  %57 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !494
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %57, i32 196, !dbg !494
  store ptr addrspace(271) %56, ptr addrspace(271) %58, align 4, !dbg !495
  %59 = load ptr addrspace(271), ptr %1, align 4, !dbg !496
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 16, !dbg !497
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !497
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 64, !dbg !498
  %63 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !499
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 200, !dbg !499
  store ptr addrspace(271) %62, ptr addrspace(271) %64, align 4, !dbg !500
  %65 = load ptr addrspace(271), ptr %1, align 4, !dbg !501
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %65, i32 16, !dbg !502
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !502
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 192, !dbg !503
  %69 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !504
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 204, !dbg !504
  store ptr addrspace(271) %68, ptr addrspace(271) %70, align 4, !dbg !505
  %71 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !506
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 4, !dbg !507
  %73 = load ptr addrspace(271), ptr addrspace(271) %72, align 4, !dbg !507
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 12, !dbg !508
  %75 = load i32, ptr addrspace(271) %74, align 4, !dbg !508
  %76 = and i32 %75, -4, !dbg !509
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 %76, !dbg !510
  store ptr addrspace(271) %77, ptr %1, align 4, !dbg !511, !DIAssignID !512
    #dbg_assign(ptr addrspace(271) %77, !432, !DIExpression(), !512, ptr %1, !DIExpression(), !435)
  %78 = addrspacecast ptr addrspace(271) %77 to ptr, !dbg !513
  call void @Res_RelocateOffsets(ptr noundef nonnull %1, ptr noundef %78, ptr noundef %78) #5, !dbg !514
  %79 = load ptr addrspace(271), ptr %1, align 4, !dbg !515
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 16, !dbg !516
  %81 = load ptr addrspace(271), ptr addrspace(271) %80, align 4, !dbg !516
  %82 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !517
  %83 = getelementptr inbounds nuw i8, ptr addrspace(271) %82, i32 68, !dbg !518
  store ptr addrspace(271) %81, ptr addrspace(271) %83, align 4, !dbg !519
  %84 = load ptr addrspace(271), ptr %1, align 4, !dbg !520
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 16, !dbg !521
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !521
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %86, i32 64, !dbg !522
  %88 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !523
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 72, !dbg !523
  store ptr addrspace(271) %87, ptr addrspace(271) %89, align 4, !dbg !524
  %90 = load ptr addrspace(271), ptr %1, align 4, !dbg !525
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 16, !dbg !526
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 4, !dbg !526
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 128, !dbg !527
  %94 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !528
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 132, !dbg !528
  store ptr addrspace(271) %93, ptr addrspace(271) %95, align 4, !dbg !529
  %96 = load ptr addrspace(271), ptr %1, align 4, !dbg !530
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 16, !dbg !531
  %98 = load ptr addrspace(271), ptr addrspace(271) %97, align 4, !dbg !531
  %99 = getelementptr inbounds nuw i8, ptr addrspace(271) %98, i32 192, !dbg !532
  %100 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !533
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %100, i32 136, !dbg !533
  store ptr addrspace(271) %99, ptr addrspace(271) %101, align 4, !dbg !534
  %102 = load ptr addrspace(271), ptr %1, align 4, !dbg !535
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 16, !dbg !536
  %104 = load ptr addrspace(271), ptr addrspace(271) %103, align 4, !dbg !536
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 256, !dbg !537
  %106 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !538
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 120, !dbg !538
  store ptr addrspace(271) %105, ptr addrspace(271) %107, align 4, !dbg !539
  %108 = load ptr addrspace(271), ptr %1, align 4, !dbg !540
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %108, i32 16, !dbg !541
  %110 = load ptr addrspace(271), ptr addrspace(271) %109, align 4, !dbg !541
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %110, i32 320, !dbg !542
  %112 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !543
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %112, i32 116, !dbg !543
  store ptr addrspace(271) %111, ptr addrspace(271) %113, align 4, !dbg !544
  %114 = load ptr addrspace(271), ptr %1, align 4, !dbg !545
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 16, !dbg !546
  %116 = load ptr addrspace(271), ptr addrspace(271) %115, align 4, !dbg !546
  %117 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 384, !dbg !547
  %118 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !548
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 124, !dbg !548
  store ptr addrspace(271) %117, ptr addrspace(271) %119, align 4, !dbg !549
  %120 = load ptr addrspace(271), ptr %1, align 4, !dbg !550
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 16, !dbg !551
  %122 = load ptr addrspace(271), ptr addrspace(271) %121, align 4, !dbg !551
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 448, !dbg !552
  %124 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !553
  %125 = getelementptr inbounds nuw i8, ptr addrspace(271) %124, i32 188, !dbg !553
  store ptr addrspace(271) %123, ptr addrspace(271) %125, align 4, !dbg !554
  %126 = load ptr addrspace(271), ptr %1, align 4, !dbg !555
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 16, !dbg !556
  %128 = load ptr addrspace(271), ptr addrspace(271) %127, align 4, !dbg !556
  %129 = getelementptr inbounds nuw i8, ptr addrspace(271) %128, i32 512, !dbg !557
  %130 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !558
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 184, !dbg !558
  store ptr addrspace(271) %129, ptr addrspace(271) %131, align 4, !dbg !559
  %132 = load ptr addrspace(271), ptr %1, align 4, !dbg !560
  %133 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 16, !dbg !561
  %134 = load ptr addrspace(271), ptr addrspace(271) %133, align 4, !dbg !561
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 576, !dbg !562
  %136 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !563
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 100, !dbg !563
  store ptr addrspace(271) %135, ptr addrspace(271) %137, align 4, !dbg !564
  %138 = load ptr addrspace(271), ptr %1, align 4, !dbg !565
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 16, !dbg !566
  %140 = load ptr addrspace(271), ptr addrspace(271) %139, align 4, !dbg !566
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %140, i32 640, !dbg !567
  %142 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !568
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %142, i32 192, !dbg !568
  store ptr addrspace(271) %141, ptr addrspace(271) %143, align 4, !dbg !569
  %144 = load ptr addrspace(271), ptr %1, align 4, !dbg !570
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 16, !dbg !571
  %146 = load ptr addrspace(271), ptr addrspace(271) %145, align 4, !dbg !571
  %147 = getelementptr inbounds nuw i8, ptr addrspace(271) %146, i32 704, !dbg !572
  %148 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !573
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 168, !dbg !573
  store ptr addrspace(271) %147, ptr addrspace(271) %149, align 4, !dbg !574
  %150 = load ptr addrspace(271), ptr %1, align 4, !dbg !575
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %150, i32 16, !dbg !576
  %152 = load ptr addrspace(271), ptr addrspace(271) %151, align 4, !dbg !576
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 768, !dbg !577
  %154 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !578
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 80, !dbg !578
  store ptr addrspace(271) %153, ptr addrspace(271) %155, align 4, !dbg !579
  %156 = load ptr addrspace(271), ptr %1, align 4, !dbg !580
  %157 = getelementptr inbounds nuw i8, ptr addrspace(271) %156, i32 16, !dbg !581
  %158 = load ptr addrspace(271), ptr addrspace(271) %157, align 4, !dbg !581
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %158, i32 832, !dbg !582
  %160 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !583
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 76, !dbg !583
  store ptr addrspace(271) %159, ptr addrspace(271) %161, align 4, !dbg !584
  %162 = load ptr addrspace(271), ptr %1, align 4, !dbg !585
  %163 = getelementptr inbounds nuw i8, ptr addrspace(271) %162, i32 16, !dbg !586
  %164 = load ptr addrspace(271), ptr addrspace(271) %163, align 4, !dbg !586
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 896, !dbg !587
  %166 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !588
  %167 = getelementptr inbounds nuw i8, ptr addrspace(271) %166, i32 180, !dbg !588
  store ptr addrspace(271) %165, ptr addrspace(271) %167, align 4, !dbg !589
  %168 = load ptr addrspace(271), ptr %1, align 4, !dbg !590
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 16, !dbg !591
  %170 = load ptr addrspace(271), ptr addrspace(271) %169, align 4, !dbg !591
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 960, !dbg !592
  %172 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !593
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 176, !dbg !593
  store ptr addrspace(271) %171, ptr addrspace(271) %173, align 4, !dbg !594
  %174 = load ptr addrspace(271), ptr %1, align 4, !dbg !595
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 16, !dbg !596
  %176 = load ptr addrspace(271), ptr addrspace(271) %175, align 4, !dbg !596
  %177 = getelementptr inbounds nuw i8, ptr addrspace(271) %176, i32 1024, !dbg !597
  %178 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !598
  %179 = getelementptr inbounds nuw i8, ptr addrspace(271) %178, i32 84, !dbg !598
  store ptr addrspace(271) %177, ptr addrspace(271) %179, align 4, !dbg !599
  %180 = load ptr addrspace(271), ptr %1, align 4, !dbg !600
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 16, !dbg !601
  %182 = load ptr addrspace(271), ptr addrspace(271) %181, align 4, !dbg !601
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %182, i32 1088, !dbg !602
  %184 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !603
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 88, !dbg !603
  store ptr addrspace(271) %183, ptr addrspace(271) %185, align 4, !dbg !604
  %186 = load ptr addrspace(271), ptr %1, align 4, !dbg !605
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %186, i32 16, !dbg !606
  %188 = load ptr addrspace(271), ptr addrspace(271) %187, align 4, !dbg !606
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 1152, !dbg !607
  %190 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !608
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 96, !dbg !608
  store ptr addrspace(271) %189, ptr addrspace(271) %191, align 4, !dbg !609
  %192 = load ptr addrspace(271), ptr %1, align 4, !dbg !610
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %192, i32 16, !dbg !611
  %194 = load ptr addrspace(271), ptr addrspace(271) %193, align 4, !dbg !611
  %195 = getelementptr inbounds nuw i8, ptr addrspace(271) %194, i32 1216, !dbg !612
  %196 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !613
  %197 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 112, !dbg !613
  store ptr addrspace(271) %195, ptr addrspace(271) %197, align 4, !dbg !614
  %198 = load ptr addrspace(271), ptr %1, align 4, !dbg !615
  %199 = getelementptr inbounds nuw i8, ptr addrspace(271) %198, i32 16, !dbg !616
  %200 = load ptr addrspace(271), ptr addrspace(271) %199, align 4, !dbg !616
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %200, i32 1280, !dbg !617
  %202 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !618
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 108, !dbg !618
  store ptr addrspace(271) %201, ptr addrspace(271) %203, align 4, !dbg !619
  %204 = load ptr addrspace(271), ptr %1, align 4, !dbg !620
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %204, i32 16, !dbg !621
  %206 = load ptr addrspace(271), ptr addrspace(271) %205, align 4, !dbg !621
  %207 = getelementptr inbounds nuw i8, ptr addrspace(271) %206, i32 1344, !dbg !622
  %208 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !623
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %208, i32 92, !dbg !623
  store ptr addrspace(271) %207, ptr addrspace(271) %209, align 4, !dbg !624
  %210 = load ptr addrspace(271), ptr %1, align 4, !dbg !625
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %210, i32 16, !dbg !626
  %212 = load ptr addrspace(271), ptr addrspace(271) %211, align 4, !dbg !626
  %213 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 1408, !dbg !627
  %214 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !628
  %215 = getelementptr inbounds nuw i8, ptr addrspace(271) %214, i32 208, !dbg !628
  store ptr addrspace(271) %213, ptr addrspace(271) %215, align 4, !dbg !629
  %216 = load ptr addrspace(271), ptr %1, align 4, !dbg !630
  %217 = getelementptr inbounds nuw i8, ptr addrspace(271) %216, i32 16, !dbg !631
  %218 = load ptr addrspace(271), ptr addrspace(271) %217, align 4, !dbg !631
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %218, i32 1472, !dbg !632
  %220 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !633
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 212, !dbg !633
  store ptr addrspace(271) %219, ptr addrspace(271) %221, align 4, !dbg !634
  %222 = load ptr addrspace(271), ptr %1, align 4, !dbg !635
  %223 = getelementptr inbounds nuw i8, ptr addrspace(271) %222, i32 16, !dbg !636
  %224 = load ptr addrspace(271), ptr addrspace(271) %223, align 4, !dbg !636
  %225 = getelementptr inbounds nuw i8, ptr addrspace(271) %224, i32 1536, !dbg !637
  %226 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !638
  %227 = getelementptr inbounds nuw i8, ptr addrspace(271) %226, i32 216, !dbg !638
  store ptr addrspace(271) %225, ptr addrspace(271) %227, align 4, !dbg !639
  %228 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !640
  %229 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 172, !dbg !640
  store ptr addrspace(271) null, ptr addrspace(271) %229, align 4, !dbg !641
  %230 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !642
  %231 = getelementptr inbounds nuw i8, ptr addrspace(271) %230, i32 104, !dbg !642
  store ptr addrspace(271) null, ptr addrspace(271) %231, align 4, !dbg !643
  %232 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !644
  %233 = getelementptr inbounds nuw i8, ptr addrspace(271) %232, i32 128, !dbg !644
  store ptr addrspace(271) null, ptr addrspace(271) %233, align 4, !dbg !645
  %234 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !646
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 140, !dbg !646
  store ptr addrspace(271) null, ptr addrspace(271) %235, align 4, !dbg !647
  %236 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !648
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %236, i32 144, !dbg !648
  store ptr addrspace(271) null, ptr addrspace(271) %237, align 4, !dbg !649
  %238 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !650
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 148, !dbg !650
  store ptr addrspace(271) null, ptr addrspace(271) %239, align 4, !dbg !651
  %240 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !652
  %241 = getelementptr inbounds nuw i8, ptr addrspace(271) %240, i32 152, !dbg !652
  store ptr addrspace(271) null, ptr addrspace(271) %241, align 4, !dbg !653
  %242 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !654
  %243 = getelementptr inbounds nuw i8, ptr addrspace(271) %242, i32 156, !dbg !654
  store ptr addrspace(271) null, ptr addrspace(271) %243, align 4, !dbg !655
  %244 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !656
  %245 = getelementptr inbounds nuw i8, ptr addrspace(271) %244, i32 160, !dbg !656
  store ptr addrspace(271) null, ptr addrspace(271) %245, align 4, !dbg !657
  %246 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !658
  %247 = getelementptr inbounds nuw i8, ptr addrspace(271) %246, i32 164, !dbg !658
  store ptr addrspace(271) null, ptr addrspace(271) %247, align 4, !dbg !659
  %248 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !660
  %249 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 4, !dbg !661
  %250 = load ptr addrspace(271), ptr addrspace(271) %249, align 4, !dbg !661
  %251 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 24, !dbg !662
  %252 = load i32, ptr addrspace(271) %251, align 4, !dbg !662
  %253 = and i32 %252, -4, !dbg !663
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %250, i32 %253, !dbg !664
  %255 = getelementptr inbounds nuw i8, ptr addrspace(271) %248, i32 8, !dbg !665
  store ptr addrspace(271) %254, ptr addrspace(271) %255, align 4, !dbg !666
    #dbg_value(i32 0, !433, !DIExpression(), !435)
  br label %256, !dbg !667

256:                                              ; preds = %0, %256
  %257 = phi i32 [ 0, %0 ], [ %261, %256 ]
    #dbg_value(i32 %257, !433, !DIExpression(), !435)
  %258 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !668
  %259 = getelementptr inbounds nuw i8, ptr addrspace(271) %258, i32 8, !dbg !671
  %260 = load ptr addrspace(271), ptr addrspace(271) %259, align 4, !dbg !671
  %261 = add nuw nsw i32 %257, 1, !dbg !672
  %262 = getelementptr inbounds nuw i32, ptr addrspace(271) %260, i32 %261, !dbg !673
  %263 = load i32, ptr addrspace(271) %262, align 4, !dbg !673
  %264 = and i32 %263, -4, !dbg !674
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %260, i32 %264, !dbg !675
  store ptr addrspace(271) %265, ptr %1, align 4, !dbg !676, !DIAssignID !677
    #dbg_assign(ptr addrspace(271) %265, !432, !DIExpression(), !677, ptr %1, !DIExpression(), !435)
  %266 = addrspacecast ptr addrspace(271) %265 to ptr, !dbg !678
  call void @Res_RelocateOffsets(ptr noundef nonnull %1, ptr noundef %266, ptr noundef %266) #5, !dbg !679
    #dbg_value(i32 %261, !433, !DIExpression(), !435)
  %267 = icmp eq i32 %261, 165, !dbg !680
  br i1 %267, label %268, label %256, !dbg !681, !llvm.loop !682

268:                                              ; preds = %256
  %269 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !685
  %270 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 20, !dbg !686
  %271 = addrspacecast ptr addrspace(271) %270 to ptr, !dbg !687
  %272 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 4, !dbg !688
  %273 = load ptr addrspace(271), ptr addrspace(271) %272, align 4, !dbg !688
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %273, i32 4, !dbg !689
  %275 = load i32, ptr addrspace(271) %274, align 4, !dbg !689
  %276 = and i32 %275, -4, !dbg !690
  %277 = getelementptr inbounds nuw i8, ptr addrspace(271) %273, i32 %276, !dbg !691
  %278 = addrspacecast ptr addrspace(271) %277 to ptr, !dbg !692
  %279 = getelementptr inbounds nuw i8, ptr addrspace(271) %269, i32 68, !dbg !693
  %280 = addrspacecast ptr addrspace(271) %279 to ptr, !dbg !694
  call void @Flash_Create(ptr noundef %271, ptr noundef %278, ptr noundef %280) #5, !dbg !695
  %281 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !696
  %282 = getelementptr inbounds nuw i8, ptr addrspace(271) %281, i32 20, !dbg !697
  %283 = addrspacecast ptr addrspace(271) %282 to ptr, !dbg !698
  call void @Flash_Play(ptr noundef %283, i32 noundef 1) #5, !dbg !699
  %284 = call i32 @Rand_Libc() #5, !dbg !700
  %285 = srem i32 %284, 32, !dbg !701
  %286 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !702
  %287 = getelementptr inbounds nuw i8, ptr addrspace(271) %286, i32 1116, !dbg !703
  store i32 %285, ptr addrspace(271) %287, align 4, !dbg !704
  %288 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !705
  %289 = getelementptr inbounds nuw i8, ptr addrspace(271) %288, i32 4, !dbg !706
  %290 = load ptr addrspace(271), ptr addrspace(271) %289, align 4, !dbg !706
  %291 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 8, !dbg !707
  %292 = load i32, ptr addrspace(271) %291, align 4, !dbg !707
  %293 = and i32 %292, -4, !dbg !708
  %294 = getelementptr inbounds nuw i8, ptr addrspace(271) %290, i32 %293, !dbg !709
  store ptr addrspace(271) %294, ptr %1, align 4, !dbg !710, !DIAssignID !711
    #dbg_assign(ptr addrspace(271) %294, !432, !DIExpression(), !711, ptr %1, !DIExpression(), !435)
  %295 = addrspacecast ptr addrspace(271) %294 to ptr, !dbg !712
  call void @Res_RelocateOffsets(ptr noundef nonnull %1, ptr noundef %295, ptr noundef %295) #5, !dbg !713
  %296 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !714
  %297 = getelementptr inbounds nuw i8, ptr addrspace(271) %296, i32 4, !dbg !715
  %298 = load ptr addrspace(271), ptr addrspace(271) %297, align 4, !dbg !715
  %299 = getelementptr inbounds nuw i8, ptr addrspace(271) %298, i32 28, !dbg !716
  %300 = load i32, ptr addrspace(271) %299, align 4, !dbg !716
  %301 = and i32 %300, -4, !dbg !717
  %302 = getelementptr inbounds nuw i8, ptr addrspace(271) %298, i32 %301, !dbg !718
  %303 = addrspacecast ptr addrspace(271) %302 to ptr, !dbg !719
  %304 = load ptr addrspace(271), ptr %1, align 4, !dbg !720
  %305 = addrspacecast ptr addrspace(271) %304 to ptr, !dbg !720
  call void @IconWin_Init(ptr noundef %303, ptr noundef %305) #5, !dbg !721
  call void @IconWin_Open() #5, !dbg !722
  %306 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !723
  %307 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 4, !dbg !724
  %308 = load ptr addrspace(271), ptr addrspace(271) %307, align 4, !dbg !724
  %309 = getelementptr inbounds nuw i8, ptr addrspace(271) %308, i32 40, !dbg !725
  %310 = load i32, ptr addrspace(271) %309, align 4, !dbg !725
  %311 = and i32 %310, -4, !dbg !726
  %312 = getelementptr inbounds nuw i8, ptr addrspace(271) %308, i32 %311, !dbg !727
  %313 = getelementptr inbounds nuw i8, ptr addrspace(271) %306, i32 12, !dbg !728
  store ptr addrspace(271) %312, ptr addrspace(271) %313, align 4, !dbg !729
    #dbg_value(i32 0, !433, !DIExpression(), !435)
    #dbg_value(i32 0, !433, !DIExpression(), !435)
  %314 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !730
  %315 = getelementptr inbounds nuw i8, ptr addrspace(271) %314, i32 220, !dbg !733
  %316 = addrspacecast ptr addrspace(271) %315 to ptr, !dbg !734
  %317 = getelementptr inbounds nuw i8, ptr addrspace(271) %314, i32 12, !dbg !735
  %318 = load ptr addrspace(271), ptr addrspace(271) %317, align 4, !dbg !735
  %319 = addrspacecast ptr addrspace(271) %318 to ptr, !dbg !736
  call void @TextBox_Init(ptr noundef %316, ptr noundef %319, i32 noundef 0) #5, !dbg !737
  %320 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !738
  %321 = getelementptr inbounds nuw i8, ptr addrspace(271) %320, i32 220, !dbg !739
  %322 = addrspacecast ptr addrspace(271) %321 to ptr, !dbg !740
  call void @TextBox_SetUnk50(ptr noundef %322, i32 noundef 0) #5, !dbg !741
    #dbg_value(i32 1, !433, !DIExpression(), !435)
  %323 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !730
  %324 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 360, !dbg !730
  %325 = addrspacecast ptr addrspace(271) %324 to ptr, !dbg !734
  %326 = getelementptr inbounds nuw i8, ptr addrspace(271) %323, i32 12, !dbg !735
  %327 = load ptr addrspace(271), ptr addrspace(271) %326, align 4, !dbg !735
  %328 = addrspacecast ptr addrspace(271) %327 to ptr, !dbg !736
  call void @TextBox_Init(ptr noundef %325, ptr noundef %328, i32 noundef 0) #5, !dbg !737
  %329 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !738
  %330 = getelementptr inbounds nuw i8, ptr addrspace(271) %329, i32 360, !dbg !738
  %331 = addrspacecast ptr addrspace(271) %330 to ptr, !dbg !740
  call void @TextBox_SetUnk50(ptr noundef %331, i32 noundef 0) #5, !dbg !741
    #dbg_value(i32 2, !433, !DIExpression(), !435)
  %332 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !730
  %333 = getelementptr inbounds nuw i8, ptr addrspace(271) %332, i32 500, !dbg !730
  %334 = addrspacecast ptr addrspace(271) %333 to ptr, !dbg !734
  %335 = getelementptr inbounds nuw i8, ptr addrspace(271) %332, i32 12, !dbg !735
  %336 = load ptr addrspace(271), ptr addrspace(271) %335, align 4, !dbg !735
  %337 = addrspacecast ptr addrspace(271) %336 to ptr, !dbg !736
  call void @TextBox_Init(ptr noundef %334, ptr noundef %337, i32 noundef 0) #5, !dbg !737
  %338 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !738
  %339 = getelementptr inbounds nuw i8, ptr addrspace(271) %338, i32 500, !dbg !738
  %340 = addrspacecast ptr addrspace(271) %339 to ptr, !dbg !740
  call void @TextBox_SetUnk50(ptr noundef %340, i32 noundef 0) #5, !dbg !741
    #dbg_value(i32 3, !433, !DIExpression(), !435)
  %341 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !730
  %342 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 640, !dbg !730
  %343 = addrspacecast ptr addrspace(271) %342 to ptr, !dbg !734
  %344 = getelementptr inbounds nuw i8, ptr addrspace(271) %341, i32 12, !dbg !735
  %345 = load ptr addrspace(271), ptr addrspace(271) %344, align 4, !dbg !735
  %346 = addrspacecast ptr addrspace(271) %345 to ptr, !dbg !736
  call void @TextBox_Init(ptr noundef %343, ptr noundef %346, i32 noundef 0) #5, !dbg !737
  %347 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !738
  %348 = getelementptr inbounds nuw i8, ptr addrspace(271) %347, i32 640, !dbg !738
  %349 = addrspacecast ptr addrspace(271) %348 to ptr, !dbg !740
  call void @TextBox_SetUnk50(ptr noundef %349, i32 noundef 0) #5, !dbg !741
    #dbg_value(i32 4, !433, !DIExpression(), !435)
  %350 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !730
  %351 = getelementptr inbounds nuw i8, ptr addrspace(271) %350, i32 780, !dbg !730
  %352 = addrspacecast ptr addrspace(271) %351 to ptr, !dbg !734
  %353 = getelementptr inbounds nuw i8, ptr addrspace(271) %350, i32 12, !dbg !735
  %354 = load ptr addrspace(271), ptr addrspace(271) %353, align 4, !dbg !735
  %355 = addrspacecast ptr addrspace(271) %354 to ptr, !dbg !736
  call void @TextBox_Init(ptr noundef %352, ptr noundef %355, i32 noundef 0) #5, !dbg !737
  %356 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !738
  %357 = getelementptr inbounds nuw i8, ptr addrspace(271) %356, i32 780, !dbg !738
  %358 = addrspacecast ptr addrspace(271) %357 to ptr, !dbg !740
  call void @TextBox_SetUnk50(ptr noundef %358, i32 noundef 0) #5, !dbg !741
    #dbg_value(i32 5, !433, !DIExpression(), !435)
  %359 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !730
  %360 = getelementptr inbounds nuw i8, ptr addrspace(271) %359, i32 920, !dbg !730
  %361 = addrspacecast ptr addrspace(271) %360 to ptr, !dbg !734
  %362 = getelementptr inbounds nuw i8, ptr addrspace(271) %359, i32 12, !dbg !735
  %363 = load ptr addrspace(271), ptr addrspace(271) %362, align 4, !dbg !735
  %364 = addrspacecast ptr addrspace(271) %363 to ptr, !dbg !736
  call void @TextBox_Init(ptr noundef %361, ptr noundef %364, i32 noundef 0) #5, !dbg !737
  %365 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !738
  %366 = getelementptr inbounds nuw i8, ptr addrspace(271) %365, i32 920, !dbg !738
  %367 = addrspacecast ptr addrspace(271) %366 to ptr, !dbg !740
  call void @TextBox_SetUnk50(ptr noundef %367, i32 noundef 0) #5, !dbg !741
    #dbg_value(i32 6, !433, !DIExpression(), !435)
  %368 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !742
  %369 = getelementptr inbounds nuw i8, ptr addrspace(271) %368, i32 1108, !dbg !743
  store i32 -1, ptr addrspace(271) %369, align 4, !dbg !744
  %370 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !745
  %371 = getelementptr inbounds nuw i8, ptr addrspace(271) %370, i32 1104, !dbg !746
  store i32 0, ptr addrspace(271) %371, align 4, !dbg !747
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !748
  ret void, !dbg !749
}

; Function Attrs: noimplicitfloat
declare !dbg !750 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !753 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !756 dso_local ptr @Sprite_Unpack(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !760 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !763 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !767 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !770 dso_local i32 @Rand_Libc() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !773 dso_local void @IconWin_Init(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !776 dso_local void @IconWin_Open() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !777 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !781 dso_local void @TextBox_SetUnk50(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbzSel_Term() local_unnamed_addr #0 !dbg !784 {
  tail call void @IconWin_Term() #5, !dbg !787
    #dbg_value(i32 0, !786, !DIExpression(), !788)
    #dbg_value(i32 poison, !786, !DIExpression(), !788)
  %1 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !789
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !792
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !793
  tail call void @Flash_Destroy(ptr noundef %3) #5, !dbg !794
    #dbg_value(i32 poison, !786, !DIExpression(), !788)
  %4 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !795
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !797
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !797
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !798
  br i1 %7, label %13, label %8, !dbg !799

8:                                                ; preds = %0
  %9 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !800
  tail call void @Heap_Free(ptr noundef %9) #5, !dbg !802
  %10 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !803
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4, !dbg !804
  store ptr addrspace(271) null, ptr addrspace(271) %11, align 4, !dbg !805
  %12 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !806
  br label %13, !dbg !808

13:                                               ; preds = %8, %0
  %14 = phi ptr addrspace(271) [ %12, %8 ], [ %4, %0 ], !dbg !806
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !809
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !810
  br i1 %16, label %21, label %17, !dbg !811

17:                                               ; preds = %13
  %18 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !812
  tail call void @Heap_Free(ptr noundef %18) #5, !dbg !814
  %19 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !815
  store ptr addrspace(271) null, ptr addrspace(271) %19, align 4, !dbg !816
  %20 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !817
  br label %21, !dbg !819

21:                                               ; preds = %17, %13
  %22 = phi ptr addrspace(271) [ %20, %17 ], [ %14, %13 ], !dbg !817
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !820
  br i1 %23, label %26, label %24, !dbg !821

24:                                               ; preds = %21
  %25 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !822
  tail call void @Heap_Free(ptr noundef %25) #5, !dbg !824
  store ptr addrspace(271) null, ptr @gUbzSel, align 4, !dbg !825
  br label %26, !dbg !826

26:                                               ; preds = %24, %21
  ret void, !dbg !827
}

; Function Attrs: noimplicitfloat
declare !dbg !828 dso_local void @IconWin_Term() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !829 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !832 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbzSel_Draw() local_unnamed_addr #0 !dbg !835 {
  %1 = alloca %struct.MFlashRef, align 4, !DIAssignID !863
    #dbg_assign(i1 poison, !837, !DIExpression(), !863, ptr %1, !DIExpression(), !864)
  %2 = alloca %struct.MFlashUv, align 4, !DIAssignID !865
    #dbg_assign(i1 poison, !843, !DIExpression(), !865, ptr %2, !DIExpression(), !864)
  %3 = alloca [64 x i8], align 16, !DIAssignID !866
    #dbg_assign(i1 poison, !852, !DIExpression(), !866, ptr %3, !DIExpression(), !864)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !867
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !868
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !869
  %4 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !870
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 64, !dbg !871
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !871
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !870
  tail call void @Sprite_DrawPicture(ptr noundef %7, i32 noundef 0, i32 noundef 0, i32 noundef 128) #5, !dbg !872
  %8 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !873
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !874
    #dbg_value(ptr addrspace(271) %9, !856, !DIExpression(), !864)
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !875
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.1, ptr noundef nonnull %1) #5, !dbg !876
  %11 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !877
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 1116, !dbg !878
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !879
  call void @FlashAnim_Blink(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %13, i32 noundef 0) #5, !dbg !880
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str, ptr noundef nonnull @.str.2, ptr noundef nonnull %1) #5, !dbg !881
  %14 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !882
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 1120, !dbg !883
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !884
  call void @FlashAnim_Talk(ptr noundef %10, ptr noundef nonnull %1, ptr noundef %16, i32 noundef 0) #5, !dbg !885
    #dbg_value(i32 0, !858, !DIExpression(), !864)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 12
  br label %20, !dbg !886

20:                                               ; preds = %0, %20
  %21 = phi i32 [ 0, %0 ], [ %22, %20 ]
    #dbg_value(i32 %21, !858, !DIExpression(), !864)
  %22 = add nuw nsw i32 %21, 1, !dbg !887
  %23 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef %22) #5, !dbg !890
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.4, ptr noundef nonnull %1) #5, !dbg !891
  %24 = add nuw nsw i32 %21, 323, !dbg !892
  %25 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !893
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 220, !dbg !894
  %27 = getelementptr inbounds nuw %struct.MTextBox, ptr addrspace(271) %26, i32 %21, !dbg !893
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !895
  call void @TextBox_AttachLine(ptr noundef %10, ptr noundef nonnull %1, i32 noundef 0, i32 noundef 0, i32 noundef %24, ptr noundef %28) #5, !dbg !896
  %29 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !897
  %30 = getelementptr inbounds nuw %struct.NCourseRec, ptr addrspace(271) %29, i32 %21, !dbg !897
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 1921, !dbg !898
  %32 = load i8, ptr addrspace(271) %31, align 1, !dbg !898
  %33 = zext i8 %32 to i32, !dbg !897
  %34 = shl nuw nsw i32 %33, 5, !dbg !899
  store i32 %34, ptr %2, align 4, !dbg !900, !DIAssignID !901
    #dbg_assign(i32 %34, !843, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !901, ptr %2, !DIExpression(), !864)
  store i32 0, ptr %17, align 4, !dbg !902, !DIAssignID !903
    #dbg_assign(i32 0, !843, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !903, ptr %17, !DIExpression(), !864)
  %35 = add nuw nsw i32 %34, 32, !dbg !904
  store i32 %35, ptr %18, align 4, !dbg !905, !DIAssignID !906
    #dbg_assign(i32 %35, !843, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !906, ptr %18, !DIExpression(), !864)
  store i32 32, ptr %19, align 4, !dbg !907, !DIAssignID !908
    #dbg_assign(i32 32, !843, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !908, ptr %19, !DIExpression(), !864)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull %3, ptr noundef nonnull @.str.5, ptr noundef nonnull %1) #5, !dbg !909
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !910
    #dbg_value(i32 %22, !858, !DIExpression(), !864)
  %36 = icmp eq i32 %22, 5, !dbg !911
  br i1 %36, label %37, label %20, !dbg !912, !llvm.loop !913

37:                                               ; preds = %20
  store i32 0, ptr %2, align 4, !dbg !916, !DIAssignID !917
    #dbg_assign(i32 0, !843, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !917, ptr %2, !DIExpression(), !864)
  store i32 32, ptr %17, align 4, !dbg !918, !DIAssignID !919
    #dbg_assign(i32 32, !843, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !919, ptr %17, !DIExpression(), !864)
  store i32 256, ptr %18, align 4, !dbg !920, !DIAssignID !921
    #dbg_assign(i32 256, !843, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !921, ptr %18, !DIExpression(), !864)
  store i32 64, ptr %19, align 4, !dbg !922, !DIAssignID !923
    #dbg_assign(i32 64, !843, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !923, ptr %19, !DIExpression(), !864)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef nonnull @.str.6, ptr noundef nonnull @.str.7, ptr noundef nonnull %1) #5, !dbg !924
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !925
    #dbg_value(i32 0, !858, !DIExpression(), !864)
    #dbg_value(i64 0, !858, !DIExpression(), !864)
  %38 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !926
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 1132, !dbg !927
  %40 = load ptr addrspace(271), ptr addrspace(271) %39, align 4, !dbg !927
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 1128, !dbg !928
  %42 = load ptr addrspace(271), ptr addrspace(271) %41, align 4, !dbg !928
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 1064, !dbg !929
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !930
  %45 = getelementptr inbounds %struct.NCourse, ptr addrspace(271) %42, i32 %44, !dbg !931
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %45, i32 24, !dbg !932
  %47 = load i32, ptr addrspace(271) %46, align 4, !dbg !931
  %48 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %40, i32 %47, !dbg !926
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !933
    #dbg_value(i32 %49, !862, !DIExpression(), !934)
  %50 = icmp eq i32 %49, 999, !dbg !935
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !937
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !937
  %53 = getelementptr i32, ptr addrspace(271) %52, i32 %49, !dbg !938
  %54 = getelementptr i8, ptr addrspace(271) %53, i32 4, !dbg !938
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 660, !dbg !938
  %56 = select i1 %50, ptr addrspace(271) %55, ptr addrspace(271) %54, !dbg !938
  %57 = load i32, ptr addrspace(271) %56, align 4, !dbg !937
  %58 = and i32 %57, -4, !dbg !937
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %52, i32 %58, !dbg !937
    #dbg_value(ptr addrspace(271) %59, !859, !DIExpression(), !934)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 16, !dbg !939
  %61 = load ptr addrspace(271), ptr addrspace(271) %60, align 4, !dbg !939
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 128, !dbg !940
  store ptr addrspace(271) %61, ptr addrspace(271) %62, align 4, !dbg !941
    #dbg_value(i64 1, !858, !DIExpression(), !864)
  %63 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !926
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1132, !dbg !927
  %65 = load ptr addrspace(271), ptr addrspace(271) %64, align 4, !dbg !927
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1128, !dbg !928
  %67 = load ptr addrspace(271), ptr addrspace(271) %66, align 4, !dbg !928
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1064, !dbg !929
  %69 = load i32, ptr addrspace(271) %68, align 4, !dbg !930
  %70 = getelementptr inbounds %struct.NCourse, ptr addrspace(271) %67, i32 %69, !dbg !931
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %70, i32 28, !dbg !931
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !931
  %73 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %65, i32 %72, !dbg !926
  %74 = load i32, ptr addrspace(271) %73, align 4, !dbg !942
    #dbg_value(i32 %74, !862, !DIExpression(), !934)
  %75 = icmp eq i32 %74, 999, !dbg !943
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 8, !dbg !937
  %77 = load ptr addrspace(271), ptr addrspace(271) %76, align 4, !dbg !937
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 660, !dbg !944
  %79 = getelementptr i32, ptr addrspace(271) %77, i32 %74, !dbg !944
  %80 = getelementptr i8, ptr addrspace(271) %79, i32 4, !dbg !944
  %81 = select i1 %75, ptr addrspace(271) %78, ptr addrspace(271) %80, !dbg !944
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !937
  %83 = and i32 %82, -4, !dbg !937
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %77, i32 %83, !dbg !937
    #dbg_value(ptr addrspace(271) %84, !859, !DIExpression(), !934)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %84, i32 16, !dbg !939
  %86 = load ptr addrspace(271), ptr addrspace(271) %85, align 4, !dbg !939
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 140, !dbg !940
  store ptr addrspace(271) %86, ptr addrspace(271) %87, align 4, !dbg !945
    #dbg_value(i64 2, !858, !DIExpression(), !864)
  %88 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !926
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 1132, !dbg !927
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !927
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 1128, !dbg !928
  %92 = load ptr addrspace(271), ptr addrspace(271) %91, align 4, !dbg !928
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 1064, !dbg !929
  %94 = load i32, ptr addrspace(271) %93, align 4, !dbg !930
  %95 = getelementptr inbounds %struct.NCourse, ptr addrspace(271) %92, i32 %94, !dbg !931
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %95, i32 32, !dbg !931
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !931
  %98 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %90, i32 %97, !dbg !926
  %99 = load i32, ptr addrspace(271) %98, align 4, !dbg !946
    #dbg_value(i32 %99, !862, !DIExpression(), !934)
  %100 = icmp eq i32 %99, 999, !dbg !947
  %101 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 8, !dbg !937
  %102 = load ptr addrspace(271), ptr addrspace(271) %101, align 4, !dbg !937
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 660, !dbg !948
  %104 = getelementptr i32, ptr addrspace(271) %102, i32 %99, !dbg !948
  %105 = getelementptr i8, ptr addrspace(271) %104, i32 4, !dbg !948
  %106 = select i1 %100, ptr addrspace(271) %103, ptr addrspace(271) %105, !dbg !948
  %107 = load i32, ptr addrspace(271) %106, align 4, !dbg !937
  %108 = and i32 %107, -4, !dbg !937
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %102, i32 %108, !dbg !937
    #dbg_value(ptr addrspace(271) %109, !859, !DIExpression(), !934)
  %110 = getelementptr inbounds nuw i8, ptr addrspace(271) %109, i32 16, !dbg !939
  %111 = load ptr addrspace(271), ptr addrspace(271) %110, align 4, !dbg !939
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 144, !dbg !940
  store ptr addrspace(271) %111, ptr addrspace(271) %112, align 4, !dbg !949
    #dbg_value(i64 3, !858, !DIExpression(), !864)
  %113 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !926
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 1132, !dbg !927
  %115 = load ptr addrspace(271), ptr addrspace(271) %114, align 4, !dbg !927
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 1128, !dbg !928
  %117 = load ptr addrspace(271), ptr addrspace(271) %116, align 4, !dbg !928
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 1064, !dbg !929
  %119 = load i32, ptr addrspace(271) %118, align 4, !dbg !930
  %120 = getelementptr inbounds %struct.NCourse, ptr addrspace(271) %117, i32 %119, !dbg !931
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %120, i32 36, !dbg !931
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !931
  %123 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %115, i32 %122, !dbg !926
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !950
    #dbg_value(i32 %124, !862, !DIExpression(), !934)
  %125 = icmp eq i32 %124, 999, !dbg !951
  %126 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 8, !dbg !937
  %127 = load ptr addrspace(271), ptr addrspace(271) %126, align 4, !dbg !937
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 660, !dbg !952
  %129 = getelementptr i32, ptr addrspace(271) %127, i32 %124, !dbg !952
  %130 = getelementptr i8, ptr addrspace(271) %129, i32 4, !dbg !952
  %131 = select i1 %125, ptr addrspace(271) %128, ptr addrspace(271) %130, !dbg !952
  %132 = load i32, ptr addrspace(271) %131, align 4, !dbg !937
  %133 = and i32 %132, -4, !dbg !937
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %127, i32 %133, !dbg !937
    #dbg_value(ptr addrspace(271) %134, !859, !DIExpression(), !934)
  %135 = getelementptr inbounds nuw i8, ptr addrspace(271) %134, i32 16, !dbg !939
  %136 = load ptr addrspace(271), ptr addrspace(271) %135, align 4, !dbg !939
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %113, i32 148, !dbg !940
  store ptr addrspace(271) %136, ptr addrspace(271) %137, align 4, !dbg !953
    #dbg_value(i64 4, !858, !DIExpression(), !864)
  %138 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !926
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 1132, !dbg !927
  %140 = load ptr addrspace(271), ptr addrspace(271) %139, align 4, !dbg !927
  %141 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 1128, !dbg !928
  %142 = load ptr addrspace(271), ptr addrspace(271) %141, align 4, !dbg !928
  %143 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 1064, !dbg !929
  %144 = load i32, ptr addrspace(271) %143, align 4, !dbg !930
  %145 = getelementptr inbounds %struct.NCourse, ptr addrspace(271) %142, i32 %144, !dbg !931
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %145, i32 40, !dbg !931
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !931
  %148 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %140, i32 %147, !dbg !926
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !954
    #dbg_value(i32 %149, !862, !DIExpression(), !934)
  %150 = icmp eq i32 %149, 999, !dbg !955
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 8, !dbg !937
  %152 = load ptr addrspace(271), ptr addrspace(271) %151, align 4, !dbg !937
  %153 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 660, !dbg !956
  %154 = getelementptr i32, ptr addrspace(271) %152, i32 %149, !dbg !956
  %155 = getelementptr i8, ptr addrspace(271) %154, i32 4, !dbg !956
  %156 = select i1 %150, ptr addrspace(271) %153, ptr addrspace(271) %155, !dbg !956
  %157 = load i32, ptr addrspace(271) %156, align 4, !dbg !937
  %158 = and i32 %157, -4, !dbg !937
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %152, i32 %158, !dbg !937
    #dbg_value(ptr addrspace(271) %159, !859, !DIExpression(), !934)
  %160 = getelementptr inbounds nuw i8, ptr addrspace(271) %159, i32 16, !dbg !939
  %161 = load ptr addrspace(271), ptr addrspace(271) %160, align 4, !dbg !939
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %138, i32 152, !dbg !940
  store ptr addrspace(271) %161, ptr addrspace(271) %162, align 4, !dbg !957
    #dbg_value(i64 5, !858, !DIExpression(), !864)
  %163 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !926
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 1132, !dbg !927
  %165 = load ptr addrspace(271), ptr addrspace(271) %164, align 4, !dbg !927
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 1128, !dbg !928
  %167 = load ptr addrspace(271), ptr addrspace(271) %166, align 4, !dbg !928
  %168 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 1064, !dbg !929
  %169 = load i32, ptr addrspace(271) %168, align 4, !dbg !930
  %170 = getelementptr inbounds %struct.NCourse, ptr addrspace(271) %167, i32 %169, !dbg !931
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %170, i32 44, !dbg !931
  %172 = load i32, ptr addrspace(271) %171, align 4, !dbg !931
  %173 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %165, i32 %172, !dbg !926
  %174 = load i32, ptr addrspace(271) %173, align 4, !dbg !958
    #dbg_value(i32 %174, !862, !DIExpression(), !934)
  %175 = icmp eq i32 %174, 999, !dbg !959
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 8, !dbg !937
  %177 = load ptr addrspace(271), ptr addrspace(271) %176, align 4, !dbg !937
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 660, !dbg !960
  %179 = getelementptr i32, ptr addrspace(271) %177, i32 %174, !dbg !960
  %180 = getelementptr i8, ptr addrspace(271) %179, i32 4, !dbg !960
  %181 = select i1 %175, ptr addrspace(271) %178, ptr addrspace(271) %180, !dbg !960
  %182 = load i32, ptr addrspace(271) %181, align 4, !dbg !937
  %183 = and i32 %182, -4, !dbg !937
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 %183, !dbg !937
    #dbg_value(ptr addrspace(271) %184, !859, !DIExpression(), !934)
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %184, i32 16, !dbg !939
  %186 = load ptr addrspace(271), ptr addrspace(271) %185, align 4, !dbg !939
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 156, !dbg !940
  store ptr addrspace(271) %186, ptr addrspace(271) %187, align 4, !dbg !961
    #dbg_value(i64 6, !858, !DIExpression(), !864)
  %188 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !926
  %189 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 1132, !dbg !927
  %190 = load ptr addrspace(271), ptr addrspace(271) %189, align 4, !dbg !927
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 1128, !dbg !928
  %192 = load ptr addrspace(271), ptr addrspace(271) %191, align 4, !dbg !928
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 1064, !dbg !929
  %194 = load i32, ptr addrspace(271) %193, align 4, !dbg !930
  %195 = getelementptr inbounds %struct.NCourse, ptr addrspace(271) %192, i32 %194, !dbg !931
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %195, i32 48, !dbg !931
  %197 = load i32, ptr addrspace(271) %196, align 4, !dbg !931
  %198 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %190, i32 %197, !dbg !926
  %199 = load i32, ptr addrspace(271) %198, align 4, !dbg !962
    #dbg_value(i32 %199, !862, !DIExpression(), !934)
  %200 = icmp eq i32 %199, 999, !dbg !963
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 8, !dbg !937
  %202 = load ptr addrspace(271), ptr addrspace(271) %201, align 4, !dbg !937
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 660, !dbg !964
  %204 = getelementptr i32, ptr addrspace(271) %202, i32 %199, !dbg !964
  %205 = getelementptr i8, ptr addrspace(271) %204, i32 4, !dbg !964
  %206 = select i1 %200, ptr addrspace(271) %203, ptr addrspace(271) %205, !dbg !964
  %207 = load i32, ptr addrspace(271) %206, align 4, !dbg !937
  %208 = and i32 %207, -4, !dbg !937
  %209 = getelementptr inbounds nuw i8, ptr addrspace(271) %202, i32 %208, !dbg !937
    #dbg_value(ptr addrspace(271) %209, !859, !DIExpression(), !934)
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %209, i32 16, !dbg !939
  %211 = load ptr addrspace(271), ptr addrspace(271) %210, align 4, !dbg !939
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %188, i32 160, !dbg !940
  store ptr addrspace(271) %211, ptr addrspace(271) %212, align 4, !dbg !965
    #dbg_value(i64 7, !858, !DIExpression(), !864)
  %213 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !926
  %214 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 1132, !dbg !927
  %215 = load ptr addrspace(271), ptr addrspace(271) %214, align 4, !dbg !927
  %216 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 1128, !dbg !928
  %217 = load ptr addrspace(271), ptr addrspace(271) %216, align 4, !dbg !928
  %218 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 1064, !dbg !929
  %219 = load i32, ptr addrspace(271) %218, align 4, !dbg !930
  %220 = getelementptr inbounds %struct.NCourse, ptr addrspace(271) %217, i32 %219, !dbg !931
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 52, !dbg !931
  %222 = load i32, ptr addrspace(271) %221, align 4, !dbg !931
  %223 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %215, i32 %222, !dbg !926
  %224 = load i32, ptr addrspace(271) %223, align 4, !dbg !966
    #dbg_value(i32 %224, !862, !DIExpression(), !934)
  %225 = icmp eq i32 %224, 999, !dbg !967
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 8, !dbg !937
  %227 = load ptr addrspace(271), ptr addrspace(271) %226, align 4, !dbg !937
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 660, !dbg !968
  %229 = getelementptr i32, ptr addrspace(271) %227, i32 %224, !dbg !968
  %230 = getelementptr i8, ptr addrspace(271) %229, i32 4, !dbg !968
  %231 = select i1 %225, ptr addrspace(271) %228, ptr addrspace(271) %230, !dbg !968
  %232 = load i32, ptr addrspace(271) %231, align 4, !dbg !937
  %233 = and i32 %232, -4, !dbg !937
  %234 = getelementptr inbounds nuw i8, ptr addrspace(271) %227, i32 %233, !dbg !937
    #dbg_value(ptr addrspace(271) %234, !859, !DIExpression(), !934)
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %234, i32 16, !dbg !939
  %236 = load ptr addrspace(271), ptr addrspace(271) %235, align 4, !dbg !939
  %237 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 164, !dbg !940
  store ptr addrspace(271) %236, ptr addrspace(271) %237, align 4, !dbg !969
    #dbg_value(i64 8, !858, !DIExpression(), !864)
  %238 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !970
  %239 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !971
  %240 = getelementptr inbounds nuw i8, ptr addrspace(271) %239, i32 1064, !dbg !972
  %241 = load i32, ptr addrspace(271) %240, align 4, !dbg !971
  %242 = getelementptr %struct.NCourseRec, ptr addrspace(271) %238, i32 %241, !dbg !970
  %243 = getelementptr i8, ptr addrspace(271) %242, i32 1921, !dbg !973
  %244 = load i8, ptr addrspace(271) %243, align 1, !dbg !973
  %245 = zext i8 %244 to i32, !dbg !970
  %246 = shl nuw nsw i32 %245, 6, !dbg !974
  store i32 %246, ptr %2, align 4, !dbg !975, !DIAssignID !976
    #dbg_assign(i32 %246, !843, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !976, ptr %2, !DIExpression(), !864)
  store i32 0, ptr %17, align 4, !dbg !977, !DIAssignID !978
    #dbg_assign(i32 0, !843, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !978, ptr %17, !DIExpression(), !864)
  %247 = add nuw nsw i32 %246, 64, !dbg !979
  store i32 %247, ptr %18, align 4, !dbg !980, !DIAssignID !981
    #dbg_assign(i32 %247, !843, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !981, ptr %18, !DIExpression(), !864)
  store i32 64, ptr %19, align 4, !dbg !982, !DIAssignID !983
    #dbg_assign(i32 64, !843, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !983, ptr %19, !DIExpression(), !864)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.8, ptr noundef nonnull %1) #5, !dbg !984
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !985
  %248 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !986
  %249 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !987
  %250 = getelementptr inbounds nuw i8, ptr addrspace(271) %249, i32 1064, !dbg !988
  %251 = load i32, ptr addrspace(271) %250, align 4, !dbg !987
  %252 = getelementptr %struct.NCourseRec, ptr addrspace(271) %248, i32 %251, !dbg !986
  %253 = getelementptr i8, ptr addrspace(271) %252, i32 1922, !dbg !989
  %254 = load i8, ptr addrspace(271) %253, align 2, !dbg !986
  %255 = zext i8 %254 to i32, !dbg !986
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.9, i32 noundef 4, i32 noundef 2, i32 noundef %255, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !990
  %256 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !991
  %257 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !992
  %258 = getelementptr inbounds nuw i8, ptr addrspace(271) %257, i32 1064, !dbg !993
  %259 = load i32, ptr addrspace(271) %258, align 4, !dbg !992
  %260 = getelementptr %struct.NCourseRec, ptr addrspace(271) %256, i32 %259, !dbg !991
  %261 = getelementptr i8, ptr addrspace(271) %260, i32 1923, !dbg !991
  %262 = load i8, ptr addrspace(271) %261, align 1, !dbg !991
  %263 = zext i8 %262 to i32, !dbg !991
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.9, i32 noundef 2, i32 noundef 2, i32 noundef %263, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !994
  %264 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !995
  %265 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !996
  %266 = getelementptr inbounds nuw i8, ptr addrspace(271) %265, i32 1064, !dbg !997
  %267 = load i32, ptr addrspace(271) %266, align 4, !dbg !996
  %268 = getelementptr %struct.NCourseRec, ptr addrspace(271) %264, i32 %267, !dbg !995
  %269 = getelementptr i8, ptr addrspace(271) %268, i32 1924, !dbg !995
  %270 = load i8, ptr addrspace(271) %269, align 2, !dbg !995
  %271 = zext i8 %270 to i32, !dbg !995
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.9, i32 noundef 0, i32 noundef 2, i32 noundef %271, i32 noundef 32, i32 noundef 32, i32 noundef 1) #5, !dbg !998
  store i32 0, ptr %2, align 4, !dbg !999, !DIAssignID !1000
    #dbg_assign(i32 0, !843, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1000, ptr %2, !DIExpression(), !864)
  store i32 32, ptr %17, align 4, !dbg !1001, !DIAssignID !1002
    #dbg_assign(i32 32, !843, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1002, ptr %17, !DIExpression(), !864)
  store i32 256, ptr %18, align 4, !dbg !1003, !DIAssignID !1004
    #dbg_assign(i32 256, !843, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !1004, ptr %18, !DIExpression(), !864)
  store i32 64, ptr %19, align 4, !dbg !1005, !DIAssignID !1006
    #dbg_assign(i32 64, !843, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1006, ptr %19, !DIExpression(), !864)
  call void @Flash_FindLabel(ptr noundef %10, ptr noundef null, ptr noundef nonnull @.str.10, ptr noundef nonnull %1) #5, !dbg !1007
  call void @Flash_ClipSetUv(ptr noundef %10, ptr noundef nonnull %1, ptr noundef nonnull %2) #5, !dbg !1008
  %272 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1009
  %273 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1010
  %274 = getelementptr inbounds nuw i8, ptr addrspace(271) %273, i32 1064, !dbg !1011
  %275 = load i32, ptr addrspace(271) %274, align 4, !dbg !1010
  %276 = getelementptr %struct.NCourseRec, ptr addrspace(271) %272, i32 %275, !dbg !1009
  %277 = getelementptr i8, ptr addrspace(271) %276, i32 1928, !dbg !1012
  %278 = load i32, ptr addrspace(271) %277, align 4, !dbg !1012
  %279 = mul nsw i32 %278, 100, !dbg !1013
  call void @Num_Draw(ptr noundef %10, ptr noundef nonnull @.str.11, i32 noundef 0, i32 noundef 9, i32 noundef %279, i32 noundef 32, i32 noundef 32, i32 noundef 0) #5, !dbg !1014
    #dbg_value(i32 poison, !858, !DIExpression(), !864)
  %280 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1015
  %281 = getelementptr inbounds nuw i8, ptr addrspace(271) %280, i32 20, !dbg !1018
  %282 = addrspacecast ptr addrspace(271) %281 to ptr, !dbg !1019
  call void @Flash_Draw(ptr noundef %282) #5, !dbg !1020
  call void @IconWin_Draw() #5, !dbg !1021
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !1022
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !1022
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !1022
  ret void, !dbg !1023
}

; Function Attrs: noimplicitfloat
declare !dbg !1024 dso_local void @Sprite_DrawPicture(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1027 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1032 dso_local void @FlashAnim_Blink(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1035 dso_local void @FlashAnim_Talk(ptr noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1036 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1041 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1044 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1048 dso_local void @Num_Draw(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1051 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1052 dso_local void @IconWin_Draw() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbzSel_Update() local_unnamed_addr #0 !dbg !1053 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1056
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1058
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1058
  %4 = and i32 %3, 256, !dbg !1059
  %5 = icmp eq i32 %4, 0, !dbg !1060
  br i1 %5, label %6, label %18, !dbg !1061

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1062
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1080, !dbg !1064
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1064
  %10 = icmp sgt i32 %9, 0, !dbg !1065
  br i1 %10, label %11, label %14, !dbg !1066

11:                                               ; preds = %6
  %12 = add nsw i32 %9, -1, !dbg !1067
  store i32 %12, ptr addrspace(271) %8, align 4, !dbg !1069
  %13 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1070
  br label %14, !dbg !1073

14:                                               ; preds = %6, %11
  %15 = phi ptr addrspace(271) [ %7, %6 ], [ %13, %11 ], !dbg !1070
    #dbg_value(i32 0, !1055, !DIExpression(), !1074)
    #dbg_value(i32 poison, !1055, !DIExpression(), !1074)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 20, !dbg !1075
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !1076
  tail call void @Flash_Advance(ptr noundef %17) #5, !dbg !1077
    #dbg_value(i32 poison, !1055, !DIExpression(), !1074)
  br label %18, !dbg !1078

18:                                               ; preds = %14, %0
  ret void, !dbg !1078
}

; Function Attrs: noimplicitfloat
declare !dbg !1079 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbzSel_UpdateVoice() local_unnamed_addr #0 !dbg !1080 {
  %1 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1081
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 20, !dbg !1083
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !1083
  %4 = and i32 %3, 256, !dbg !1084
  %5 = icmp eq i32 %4, 0, !dbg !1085
  br i1 %5, label %6, label %60, !dbg !1086

6:                                                ; preds = %0
  %7 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1087
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1104, !dbg !1089
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !1089
  %10 = icmp eq i32 %9, 0, !dbg !1090
  br i1 %10, label %11, label %37, !dbg !1091

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1096, !dbg !1092
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1092
  %14 = icmp eq i32 %13, 0, !dbg !1095
  br i1 %14, label %60, label %15, !dbg !1096

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 1108, !dbg !1097
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !1097
  %18 = icmp eq i32 %17, -1, !dbg !1099
  br i1 %18, label %39, label %19, !dbg !1100

19:                                               ; preds = %15
  %20 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1101
  %21 = icmp eq i32 %20, 5, !dbg !1102
  %22 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1103
  br i1 %21, label %39, label %23, !dbg !1104

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1096, !dbg !1105
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1105
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1100, !dbg !1106
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1106
  %28 = icmp eq i32 %25, %27, !dbg !1107
  br i1 %28, label %29, label %39, !dbg !1108

29:                                               ; preds = %23
  %30 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1109
  %31 = and i32 %30, 512, !dbg !1112
  %32 = icmp eq i32 %31, 0, !dbg !1113
  br i1 %32, label %60, label %33, !dbg !1114

33:                                               ; preds = %29
  %34 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1115
  %35 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1117
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 1104, !dbg !1118
  store i32 1, ptr addrspace(271) %36, align 4, !dbg !1119
  br label %60, !dbg !1120

37:                                               ; preds = %6
  store i32 0, ptr addrspace(271) %8, align 4, !dbg !1121
  %38 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1103
  br label %39

39:                                               ; preds = %15, %19, %23, %37
  %40 = phi ptr addrspace(271) [ %7, %15 ], [ %22, %19 ], [ %22, %23 ], [ %38, %37 ], !dbg !1103
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1096, !dbg !1123
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1124
  switch i32 %42, label %47 [
    i32 1, label %44
    i32 2, label %43
  ], !dbg !1125

43:                                               ; preds = %39
  br label %44, !dbg !1126

44:                                               ; preds = %39, %43
  %45 = phi i32 [ 53, %43 ], [ 51, %39 ]
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1108, !dbg !1128
  store i32 %45, ptr addrspace(271) %46, align 4, !dbg !1128
  br label %47, !dbg !1129

47:                                               ; preds = %44, %39
  %48 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1129
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 1096, !dbg !1130
  store i32 0, ptr addrspace(271) %49, align 4, !dbg !1131
  %50 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1132
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 16, !dbg !1133
  %52 = load ptr addrspace(271), ptr addrspace(271) %51, align 4, !dbg !1133
  %53 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !1132
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1108, !dbg !1134
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1134
  tail call void @Voice_PlayWithSubtitle(ptr noundef %53, i32 noundef 34661, i32 noundef %55) #5, !dbg !1135
  %56 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1136
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 1096, !dbg !1137
  %58 = load i32, ptr addrspace(271) %57, align 4, !dbg !1138
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 1100, !dbg !1139
  store i32 %58, ptr addrspace(271) %59, align 4, !dbg !1140
  br label %60, !dbg !1141

60:                                               ; preds = %29, %33, %11, %0, %47
  ret void, !dbg !1142
}

; Function Attrs: noimplicitfloat
declare !dbg !1143 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1146 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbzSel_Input(ptr noundef writeonly captures(none) %0) local_unnamed_addr #0 !dbg !1149 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !1159
    #dbg_assign(i1 poison, !1160, !DIExpression(), !1159, ptr %2, !DIExpression(), !1170)
  %3 = alloca [64 x i8], align 16, !DIAssignID !1178
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1179
    #dbg_assign(i1 poison, !1160, !DIExpression(), !1179, ptr %4, !DIExpression(), !1180)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1186
  %6 = alloca %struct.MFlashRef, align 4, !DIAssignID !1187
    #dbg_assign(i1 poison, !1160, !DIExpression(), !1187, ptr %6, !DIExpression(), !1188)
  %7 = alloca [64 x i8], align 16, !DIAssignID !1191
  %8 = alloca %struct.MFlashRef, align 4, !DIAssignID !1192
    #dbg_assign(i1 poison, !1160, !DIExpression(), !1192, ptr %8, !DIExpression(), !1193)
  %9 = alloca [64 x i8], align 16, !DIAssignID !1195
  %10 = alloca %struct.MFlashRef, align 4, !DIAssignID !1196
    #dbg_assign(i1 poison, !1160, !DIExpression(), !1196, ptr %10, !DIExpression(), !1197)
  %11 = alloca [64 x i8], align 16, !DIAssignID !1200
  %12 = alloca %struct.MFlashRef, align 4, !DIAssignID !1201
    #dbg_assign(i1 poison, !1160, !DIExpression(), !1201, ptr %12, !DIExpression(), !1202)
  %13 = alloca [64 x i8], align 16, !DIAssignID !1204
  %14 = alloca %struct.MFlashRef, align 4, !DIAssignID !1205
    #dbg_assign(i1 poison, !1160, !DIExpression(), !1205, ptr %14, !DIExpression(), !1206)
  %15 = alloca [64 x i8], align 16, !DIAssignID !1210
  %16 = alloca [64 x i8], align 16, !DIAssignID !1211
    #dbg_assign(i1 poison, !1154, !DIExpression(), !1211, ptr %16, !DIExpression(), !1212)
    #dbg_value(ptr %0, !1153, !DIExpression(), !1212)
  call void @llvm.lifetime.start.p0(ptr nonnull %16) #4, !dbg !1213
  %17 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !1214
  %18 = and i32 %17, 8, !dbg !1215
    #dbg_value(i32 %18, !1155, !DIExpression(), !1212)
  %19 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1216
  %20 = and i32 %19, 512, !dbg !1217
    #dbg_value(i32 %20, !1156, !DIExpression(), !1212)
  %21 = and i32 %19, 1024, !dbg !1218
    #dbg_value(i32 %21, !1157, !DIExpression(), !1212)
  %22 = and i32 %17, 4, !dbg !1219
    #dbg_value(i32 %22, !1158, !DIExpression(), !1212)
  %23 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1220
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 28, !dbg !1221
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !1221
  %26 = and i32 %25, 2, !dbg !1222
  %27 = icmp eq i32 %26, 0, !dbg !1223
  br i1 %27, label %201, label %28, !dbg !1224

28:                                               ; preds = %1
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1060, !dbg !1225
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !1225
  %31 = and i32 %30, 4, !dbg !1226
  %32 = icmp eq i32 %31, 0, !dbg !1227
  br i1 %32, label %33, label %45, !dbg !1228

33:                                               ; preds = %28
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1210, ptr %15, !DIExpression(), !1206)
    #dbg_value(i32 0, !1165, !DIExpression(), !1206)
    #dbg_value(i32 0, !1166, !DIExpression(), !1206)
    #dbg_value(ptr @.str.12, !1167, !DIExpression(), !1206)
  call void @llvm.lifetime.start.p0(ptr nonnull %14) #4, !dbg !1229
  call void @llvm.lifetime.start.p0(ptr nonnull %15) #4, !dbg !1230
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 20, !dbg !1231
    #dbg_value(ptr addrspace(271) %34, !1169, !DIExpression(), !1206)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 1064, !dbg !1232
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !1233
  %37 = add nsw i32 %36, 1, !dbg !1234
  %38 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %15, ptr noundef nonnull @.str.3, i32 noundef %37) #5, !dbg !1235
  %39 = addrspacecast ptr addrspace(271) %34 to ptr, !dbg !1236
  call void @Flash_FindLabel(ptr noundef %39, ptr noundef null, ptr noundef nonnull %15, ptr noundef nonnull %14) #5, !dbg !1237
  call void @Flash_ClipGotoLabel(ptr noundef %39, ptr noundef nonnull %14, ptr noundef nonnull @.str.12) #5, !dbg !1238
  call void @llvm.lifetime.end.p0(ptr nonnull %15) #4, !dbg !1239
  call void @llvm.lifetime.end.p0(ptr nonnull %14) #4, !dbg !1239
  %40 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1240
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 1060, !dbg !1241
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1242
  %43 = or i32 %42, 4, !dbg !1243
  store i32 %43, ptr addrspace(271) %41, align 4, !dbg !1244
  %44 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1245
  br label %45, !dbg !1246

45:                                               ; preds = %33, %28
  %46 = phi ptr addrspace(271) [ %44, %33 ], [ %23, %28 ], !dbg !1245
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 1092, !dbg !1247
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1248
  switch i32 %48, label %201 [
    i32 0, label %49
    i32 1, label %162
  ], !dbg !1249

49:                                               ; preds = %45
  %50 = icmp eq i32 %18, 0, !dbg !1250
  br i1 %50, label %83, label %51, !dbg !1251

51:                                               ; preds = %49
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1204, ptr %13, !DIExpression(), !1202)
    #dbg_value(i32 0, !1165, !DIExpression(), !1202)
    #dbg_value(i32 0, !1166, !DIExpression(), !1202)
    #dbg_value(ptr @.str.13, !1167, !DIExpression(), !1202)
  call void @llvm.lifetime.start.p0(ptr nonnull %12) #4, !dbg !1252
  call void @llvm.lifetime.start.p0(ptr nonnull %13) #4, !dbg !1253
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 20, !dbg !1254
    #dbg_value(ptr addrspace(271) %52, !1169, !DIExpression(), !1202)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 1064, !dbg !1255
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !1256
  %55 = add nsw i32 %54, 1, !dbg !1257
  %56 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %13, ptr noundef nonnull @.str.3, i32 noundef %55) #5, !dbg !1258
  %57 = addrspacecast ptr addrspace(271) %52 to ptr, !dbg !1259
  call void @Flash_FindLabel(ptr noundef %57, ptr noundef null, ptr noundef nonnull %13, ptr noundef nonnull %12) #5, !dbg !1260
  call void @Flash_ClipGotoLabel(ptr noundef %57, ptr noundef nonnull %12, ptr noundef nonnull @.str.13) #5, !dbg !1261
  call void @llvm.lifetime.end.p0(ptr nonnull %13) #4, !dbg !1262
  call void @llvm.lifetime.end.p0(ptr nonnull %12) #4, !dbg !1262
  %58 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1263
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 1064, !dbg !1265
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 1092, !dbg !1266
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1266
  %62 = getelementptr inbounds i32, ptr addrspace(271) %59, i32 %61, !dbg !1263
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !1267
  %64 = add nsw i32 %63, -1, !dbg !1268
  store i32 %64, ptr addrspace(271) %62, align 4, !dbg !1269
  %65 = icmp slt i32 %63, 1, !dbg !1270
  br i1 %65, label %66, label %72, !dbg !1271

66:                                               ; preds = %51
  %67 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1272
  %68 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 1064, !dbg !1274
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %67, i32 1092, !dbg !1275
  %70 = load i32, ptr addrspace(271) %69, align 4, !dbg !1275
  %71 = getelementptr inbounds i32, ptr addrspace(271) %68, i32 %70, !dbg !1272
  store i32 4, ptr addrspace(271) %71, align 4, !dbg !1276
  br label %72, !dbg !1277

72:                                               ; preds = %66, %51
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1200, ptr %11, !DIExpression(), !1197)
    #dbg_value(i32 0, !1165, !DIExpression(), !1197)
    #dbg_value(i32 0, !1166, !DIExpression(), !1197)
    #dbg_value(ptr @.str.12, !1167, !DIExpression(), !1197)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #4, !dbg !1278
  call void @llvm.lifetime.start.p0(ptr nonnull %11) #4, !dbg !1279
  %73 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1280
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 20, !dbg !1281
    #dbg_value(ptr addrspace(271) %74, !1169, !DIExpression(), !1197)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %73, i32 1064, !dbg !1282
  %76 = load i32, ptr addrspace(271) %75, align 4, !dbg !1283
  %77 = add nsw i32 %76, 1, !dbg !1284
  %78 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %11, ptr noundef nonnull @.str.3, i32 noundef %77) #5, !dbg !1285
  %79 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !1286
  call void @Flash_FindLabel(ptr noundef %79, ptr noundef null, ptr noundef nonnull %11, ptr noundef nonnull %10) #5, !dbg !1287
  call void @Flash_ClipGotoLabel(ptr noundef %79, ptr noundef nonnull %10, ptr noundef nonnull @.str.12) #5, !dbg !1288
  call void @llvm.lifetime.end.p0(ptr nonnull %11) #4, !dbg !1289
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #4, !dbg !1289
  %80 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1290
  %81 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1291
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %81, i32 1124, !dbg !1292
  store i32 0, ptr addrspace(271) %82, align 4, !dbg !1293
  br label %201, !dbg !1294

83:                                               ; preds = %49
  %84 = icmp eq i32 %22, 0, !dbg !1295
  br i1 %84, label %117, label %85, !dbg !1296

85:                                               ; preds = %83
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1195, ptr %9, !DIExpression(), !1193)
    #dbg_value(i32 0, !1165, !DIExpression(), !1193)
    #dbg_value(i32 0, !1166, !DIExpression(), !1193)
    #dbg_value(ptr @.str.13, !1167, !DIExpression(), !1193)
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #4, !dbg !1297
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #4, !dbg !1298
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 20, !dbg !1299
    #dbg_value(ptr addrspace(271) %86, !1169, !DIExpression(), !1193)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 1064, !dbg !1300
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !1301
  %89 = add nsw i32 %88, 1, !dbg !1302
  %90 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %9, ptr noundef nonnull @.str.3, i32 noundef %89) #5, !dbg !1303
  %91 = addrspacecast ptr addrspace(271) %86 to ptr, !dbg !1304
  call void @Flash_FindLabel(ptr noundef %91, ptr noundef null, ptr noundef nonnull %9, ptr noundef nonnull %8) #5, !dbg !1305
  call void @Flash_ClipGotoLabel(ptr noundef %91, ptr noundef nonnull %8, ptr noundef nonnull @.str.13) #5, !dbg !1306
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #4, !dbg !1307
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #4, !dbg !1307
  %92 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1308
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 1064, !dbg !1310
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %92, i32 1092, !dbg !1311
  %95 = load i32, ptr addrspace(271) %94, align 4, !dbg !1311
  %96 = getelementptr inbounds i32, ptr addrspace(271) %93, i32 %95, !dbg !1308
  %97 = load i32, ptr addrspace(271) %96, align 4, !dbg !1312
  %98 = add nsw i32 %97, 1, !dbg !1313
  store i32 %98, ptr addrspace(271) %96, align 4, !dbg !1314
  %99 = icmp sgt i32 %97, 3, !dbg !1315
  br i1 %99, label %100, label %106, !dbg !1316

100:                                              ; preds = %85
  %101 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1317
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 1064, !dbg !1319
  %103 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 1092, !dbg !1320
  %104 = load i32, ptr addrspace(271) %103, align 4, !dbg !1320
  %105 = getelementptr inbounds i32, ptr addrspace(271) %102, i32 %104, !dbg !1317
  store i32 0, ptr addrspace(271) %105, align 4, !dbg !1321
  br label %106, !dbg !1322

106:                                              ; preds = %100, %85
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1191, ptr %7, !DIExpression(), !1188)
    #dbg_value(i32 0, !1165, !DIExpression(), !1188)
    #dbg_value(i32 0, !1166, !DIExpression(), !1188)
    #dbg_value(ptr @.str.12, !1167, !DIExpression(), !1188)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #4, !dbg !1323
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #4, !dbg !1324
  %107 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1325
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 20, !dbg !1326
    #dbg_value(ptr addrspace(271) %108, !1169, !DIExpression(), !1188)
  %109 = getelementptr inbounds nuw i8, ptr addrspace(271) %107, i32 1064, !dbg !1327
  %110 = load i32, ptr addrspace(271) %109, align 4, !dbg !1328
  %111 = add nsw i32 %110, 1, !dbg !1329
  %112 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %7, ptr noundef nonnull @.str.3, i32 noundef %111) #5, !dbg !1330
  %113 = addrspacecast ptr addrspace(271) %108 to ptr, !dbg !1331
  call void @Flash_FindLabel(ptr noundef %113, ptr noundef null, ptr noundef nonnull %7, ptr noundef nonnull %6) #5, !dbg !1332
  call void @Flash_ClipGotoLabel(ptr noundef %113, ptr noundef nonnull %6, ptr noundef nonnull @.str.12) #5, !dbg !1333
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #4, !dbg !1334
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #4, !dbg !1334
  %114 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #5, !dbg !1335
  %115 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1336
  %116 = getelementptr inbounds nuw i8, ptr addrspace(271) %115, i32 1124, !dbg !1337
  store i32 0, ptr addrspace(271) %116, align 4, !dbg !1338
  br label %201, !dbg !1339

117:                                              ; preds = %83
  %118 = icmp eq i32 %20, 0, !dbg !1340
  br i1 %118, label %141, label %119, !dbg !1341

119:                                              ; preds = %117
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1186, ptr %5, !DIExpression(), !1180)
    #dbg_value(i32 0, !1165, !DIExpression(), !1180)
    #dbg_value(i32 0, !1166, !DIExpression(), !1180)
    #dbg_value(ptr @.str.14, !1167, !DIExpression(), !1180)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !1342
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !1343
  %120 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 20, !dbg !1344
    #dbg_value(ptr addrspace(271) %120, !1169, !DIExpression(), !1180)
  %121 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 1064, !dbg !1345
  %122 = load i32, ptr addrspace(271) %121, align 4, !dbg !1346
  %123 = add nsw i32 %122, 1, !dbg !1347
  %124 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.3, i32 noundef %123) #5, !dbg !1348
  %125 = addrspacecast ptr addrspace(271) %120 to ptr, !dbg !1349
  call void @Flash_FindLabel(ptr noundef %125, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #5, !dbg !1350
  call void @Flash_ClipGotoLabel(ptr noundef %125, ptr noundef nonnull %4, ptr noundef nonnull @.str.14) #5, !dbg !1351
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !1352
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !1352
  %126 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1353
  %127 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 1064, !dbg !1354
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %126, i32 1092, !dbg !1355
  %129 = load i32, ptr addrspace(271) %128, align 4, !dbg !1355
  %130 = getelementptr inbounds i32, ptr addrspace(271) %127, i32 %129, !dbg !1353
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !1353
  %132 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %16, ptr noundef nonnull @.str.15, i32 noundef %131) #5, !dbg !1356
  %133 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1357
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 20, !dbg !1358
  %135 = addrspacecast ptr addrspace(271) %134 to ptr, !dbg !1359
  call void @Flash_GotoLabel(ptr noundef %135, ptr noundef nonnull %16, i32 noundef 1) #5, !dbg !1360
  %136 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1361
  %137 = getelementptr inbounds nuw i8, ptr addrspace(271) %136, i32 1092, !dbg !1362
  store i32 1, ptr addrspace(271) %137, align 4, !dbg !1363
  %138 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1364
  %139 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1365
  %140 = getelementptr inbounds nuw i8, ptr addrspace(271) %139, i32 1124, !dbg !1366
  store i32 0, ptr addrspace(271) %140, align 4, !dbg !1367
  br label %201, !dbg !1368

141:                                              ; preds = %117
  %142 = icmp eq i32 %21, 0, !dbg !1369
  br i1 %142, label %150, label %143, !dbg !1371

143:                                              ; preds = %141
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !1372
  store i32 0, ptr %0, align 4, !dbg !1374
  %144 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1375
  %145 = getelementptr inbounds nuw i8, ptr addrspace(271) %144, i32 20, !dbg !1376
  %146 = addrspacecast ptr addrspace(271) %145 to ptr, !dbg !1377
  call void @Flash_GotoLabel(ptr noundef %146, ptr noundef nonnull @.str.16, i32 noundef 1) #5, !dbg !1378
  %147 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #5, !dbg !1379
  %148 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1380
  %149 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 1124, !dbg !1381
  store i32 0, ptr addrspace(271) %149, align 4, !dbg !1382
  br label %201, !dbg !1383

150:                                              ; preds = %141
  %151 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 1124, !dbg !1384
  %152 = load i32, ptr addrspace(271) %151, align 4, !dbg !1386
  %153 = add nsw i32 %152, 1, !dbg !1387
  store i32 %153, ptr addrspace(271) %151, align 4, !dbg !1388
  %154 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1389
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1124, !dbg !1391
  %156 = load i32, ptr addrspace(271) %155, align 4, !dbg !1391
  %157 = icmp eq i32 %156, 1800, !dbg !1392
  br i1 %157, label %158, label %201, !dbg !1393

158:                                              ; preds = %150
  %159 = getelementptr inbounds nuw i8, ptr addrspace(271) %154, i32 1096, !dbg !1394
  store i32 2, ptr addrspace(271) %159, align 4, !dbg !1396
  %160 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1397
  %161 = getelementptr inbounds nuw i8, ptr addrspace(271) %160, i32 1124, !dbg !1398
  store i32 0, ptr addrspace(271) %161, align 4, !dbg !1399
  br label %201, !dbg !1400

162:                                              ; preds = %45
  %163 = icmp eq i32 %20, 0, !dbg !1401
  br i1 %163, label %180, label %164, !dbg !1402

164:                                              ; preds = %162
  %165 = getelementptr inbounds nuw i8, ptr addrspace(271) %46, i32 1060, !dbg !1403
  %166 = load i32, ptr addrspace(271) %165, align 4, !dbg !1405
  %167 = or i32 %166, 1, !dbg !1406
  store i32 %167, ptr addrspace(271) %165, align 4, !dbg !1407
  %168 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1408
  %169 = getelementptr inbounds nuw i8, ptr addrspace(271) %168, i32 1060, !dbg !1409
  %170 = load i32, ptr addrspace(271) %169, align 4, !dbg !1410
  %171 = or i32 %170, 2, !dbg !1411
  store i32 %171, ptr addrspace(271) %169, align 4, !dbg !1412
  %172 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1413
  %173 = getelementptr inbounds nuw i8, ptr addrspace(271) %172, i32 1080, !dbg !1414
  store i32 15, ptr addrspace(271) %173, align 4, !dbg !1415
  %174 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1416
  %175 = getelementptr inbounds nuw i8, ptr addrspace(271) %174, i32 1064, !dbg !1417
  %176 = load i32, ptr addrspace(271) %175, align 4, !dbg !1418
  %177 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1419
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 1672, !dbg !1420
  store i32 %176, ptr addrspace(271) %178, align 4, !dbg !1421
  %179 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1422
  br label %201, !dbg !1423

180:                                              ; preds = %162
  %181 = icmp eq i32 %21, 0, !dbg !1424
  br i1 %181, label %201, label %182, !dbg !1425

182:                                              ; preds = %180
  store i32 0, ptr addrspace(271) %47, align 4, !dbg !1426
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1178, ptr %3, !DIExpression(), !1170)
    #dbg_value(i32 0, !1165, !DIExpression(), !1170)
    #dbg_value(i32 0, !1166, !DIExpression(), !1170)
    #dbg_value(ptr @.str.17, !1167, !DIExpression(), !1170)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !1427
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #4, !dbg !1428
  %183 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1429
  %184 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 20, !dbg !1430
    #dbg_value(ptr addrspace(271) %184, !1169, !DIExpression(), !1170)
  %185 = getelementptr inbounds nuw i8, ptr addrspace(271) %183, i32 1064, !dbg !1431
  %186 = load i32, ptr addrspace(271) %185, align 4, !dbg !1432
  %187 = add nsw i32 %186, 1, !dbg !1433
  %188 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @.str.3, i32 noundef %187) #5, !dbg !1434
  %189 = addrspacecast ptr addrspace(271) %184 to ptr, !dbg !1435
  call void @Flash_FindLabel(ptr noundef %189, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #5, !dbg !1436
  call void @Flash_ClipGotoLabel(ptr noundef %189, ptr noundef nonnull %2, ptr noundef nonnull @.str.17) #5, !dbg !1437
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #4, !dbg !1438
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !1438
  %190 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1439
  %191 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 1064, !dbg !1440
  %192 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 1092, !dbg !1441
  %193 = load i32, ptr addrspace(271) %192, align 4, !dbg !1441
  %194 = getelementptr inbounds i32, ptr addrspace(271) %191, i32 %193, !dbg !1439
  %195 = load i32, ptr addrspace(271) %194, align 4, !dbg !1439
  %196 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %16, ptr noundef nonnull @.str.18, i32 noundef %195) #5, !dbg !1442
  %197 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1443
  %198 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 20, !dbg !1444
  %199 = addrspacecast ptr addrspace(271) %198 to ptr, !dbg !1445
  call void @Flash_GotoLabel(ptr noundef %199, ptr noundef nonnull %16, i32 noundef 1) #5, !dbg !1446
  %200 = call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 2) #5, !dbg !1447
  br label %201, !dbg !1448

201:                                              ; preds = %45, %106, %143, %158, %150, %119, %72, %180, %182, %164, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %16) #4, !dbg !1449
  ret void, !dbg !1450
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @UbzSel_ClipGoto(i32 noundef %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1161 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !1451
    #dbg_assign(i1 poison, !1160, !DIExpression(), !1451, ptr %4, !DIExpression(), !1452)
  %5 = alloca [64 x i8], align 16, !DIAssignID !1453
    #dbg_assign(i1 poison, !1168, !DIExpression(), !1453, ptr %5, !DIExpression(), !1452)
    #dbg_value(i32 %0, !1165, !DIExpression(), !1452)
    #dbg_value(i32 %1, !1166, !DIExpression(), !1452)
    #dbg_value(ptr %2, !1167, !DIExpression(), !1452)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #4, !dbg !1454
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #4, !dbg !1455
  %6 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1456
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 20, !dbg !1457
  %8 = getelementptr inbounds %struct.MFlash, ptr addrspace(271) %7, i32 %0, !dbg !1458
    #dbg_value(ptr addrspace(271) %8, !1169, !DIExpression(), !1452)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 1064, !dbg !1459
  %10 = getelementptr inbounds i32, ptr addrspace(271) %9, i32 %1, !dbg !1460
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1460
  %12 = add nsw i32 %11, 1, !dbg !1461
  %13 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @.str.3, i32 noundef %12) #5, !dbg !1462
  %14 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1463
  call void @Flash_FindLabel(ptr noundef %14, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #5, !dbg !1464
  call void @Flash_ClipGotoLabel(ptr noundef %14, ptr noundef nonnull %4, ptr noundef %2) #5, !dbg !1465
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #4, !dbg !1466
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #4, !dbg !1466
  ret void, !dbg !1467
}

; Function Attrs: noimplicitfloat
declare !dbg !1468 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1471 dso_local void @ColorFade_StartOut(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1474 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @UbzSel_Run() local_unnamed_addr #0 !dbg !1477 {
  %1 = alloca i32, align 4, !DIAssignID !1513
    #dbg_assign(i1 poison, !1479, !DIExpression(), !1513, ptr %1, !DIExpression(), !1514)
  %2 = alloca %struct.UltimateDeckList, align 4, !DIAssignID !1515
    #dbg_assign(i1 poison, !1480, !DIExpression(), !1515, ptr %2, !DIExpression(), !1516)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #4, !dbg !1517
  store i32 1, ptr %1, align 4, !dbg !1518, !DIAssignID !1519
    #dbg_assign(i32 1, !1479, !DIExpression(), !1519, ptr %1, !DIExpression(), !1514)
  tail call void @UbzSel_Init() #6, !dbg !1520
  tail call void @ColorFade_StartIn(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !1521
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %4 = getelementptr inbounds nuw i8, ptr %2, i64 48
  %5 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 28
  %7 = getelementptr inbounds nuw i8, ptr %2, i64 52
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 56
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 80
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 68
  %11 = getelementptr inbounds nuw i8, ptr %2, i64 88
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 84
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 120
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 32
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 16
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 36
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 20
  %19 = getelementptr inbounds nuw i8, ptr %2, i64 40
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 24
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 44
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 72
  %23 = getelementptr inbounds nuw i8, ptr %2, i64 76
  br label %24, !dbg !1522

24:                                               ; preds = %282, %0
  call void @Gfx_BeginFrame() #5, !dbg !1523
  call void @Pad_Update() #5, !dbg !1524
  call void @Snd_Update() #5, !dbg !1525
  call void @ColorFade_Update() #5, !dbg !1526
  %25 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1527
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 20, !dbg !1529
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1529
  %28 = and i32 %27, 256, !dbg !1530
  %29 = icmp eq i32 %28, 0, !dbg !1531
  br i1 %29, label %30, label %42, !dbg !1532

30:                                               ; preds = %24
  %31 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1533
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %31, i32 1080, !dbg !1534
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !1534
  %34 = icmp sgt i32 %33, 0, !dbg !1535
  br i1 %34, label %35, label %38, !dbg !1536

35:                                               ; preds = %30
  %36 = add nsw i32 %33, -1, !dbg !1537
  store i32 %36, ptr addrspace(271) %32, align 4, !dbg !1538
  %37 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1539
  br label %38, !dbg !1540

38:                                               ; preds = %35, %30
  %39 = phi ptr addrspace(271) [ %31, %30 ], [ %37, %35 ], !dbg !1539
    #dbg_value(i32 poison, !1055, !DIExpression(), !1541)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 20, !dbg !1542
  %41 = addrspacecast ptr addrspace(271) %40 to ptr, !dbg !1543
  call void @Flash_Advance(ptr noundef %41) #5, !dbg !1544
  br label %42, !dbg !1545

42:                                               ; preds = %24, %38
  call void @UbzSel_UpdateVoice() #6, !dbg !1546
  call void @UbzSel_Draw() #6, !dbg !1547
  call void @ColorFade_Draw() #5, !dbg !1548
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #4, !dbg !1549
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 4 dereferenceable(152) %2, i8 0, i64 152, i1 false), !dbg !1550, !DIAssignID !1551
    #dbg_assign(i8 0, !1480, !DIExpression(), !1551, ptr %2, !DIExpression(), !1516)
  %43 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1552
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 1092, !dbg !1553
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !1553
  %46 = icmp eq i32 %45, 0, !dbg !1554
  %47 = zext i1 %46 to i32, !dbg !1555
  store i32 %47, ptr %2, align 4, !dbg !1556, !DIAssignID !1557
    #dbg_assign(i32 %47, !1480, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1557, ptr %2, !DIExpression(), !1516)
  %48 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 1064, !dbg !1558
  %49 = load i32, ptr addrspace(271) %48, align 4, !dbg !1559
  store i32 %49, ptr %3, align 4, !dbg !1560, !DIAssignID !1561
    #dbg_assign(i32 %49, !1480, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !1561, ptr %3, !DIExpression(), !1516)
  store i32 0, ptr %4, align 4, !dbg !1562, !DIAssignID !1563
    #dbg_assign(i32 0, !1480, !DIExpression(DW_OP_LLVM_fragment, 384, 32), !1563, ptr %4, !DIExpression(), !1516)
    #dbg_value(i32 0, !1506, !DIExpression(), !1516)
  %50 = load ptr addrspace(271), ptr @gSaveData, align 4
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1920
    #dbg_value(i64 0, !1506, !DIExpression(), !1516)
  %52 = load i8, ptr addrspace(271) %51, align 4, !dbg !1564
  %53 = zext i8 %52 to i32, !dbg !1567
  store i32 %53, ptr %5, align 4, !dbg !1568
  %54 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1928, !dbg !1569
  %55 = load i32, ptr addrspace(271) %54, align 4, !dbg !1569
  %56 = mul nsw i32 %55, 100, !dbg !1570
  store i32 %56, ptr %6, align 4, !dbg !1571
    #dbg_value(i64 1, !1506, !DIExpression(), !1516)
  %57 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1932, !dbg !1572
  %58 = load i8, ptr addrspace(271) %57, align 4, !dbg !1573
  %59 = zext i8 %58 to i32, !dbg !1574
  store i32 %59, ptr %14, align 4, !dbg !1575
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1940, !dbg !1569
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !1569
  %62 = mul nsw i32 %61, 100, !dbg !1576
  store i32 %62, ptr %15, align 4, !dbg !1577
    #dbg_value(i64 2, !1506, !DIExpression(), !1516)
  %63 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1944, !dbg !1572
  %64 = load i8, ptr addrspace(271) %63, align 4, !dbg !1578
  %65 = zext i8 %64 to i32, !dbg !1579
  store i32 %65, ptr %16, align 4, !dbg !1580
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1952, !dbg !1569
  %67 = load i32, ptr addrspace(271) %66, align 4, !dbg !1569
  %68 = mul nsw i32 %67, 100, !dbg !1581
  store i32 %68, ptr %17, align 4, !dbg !1582
    #dbg_value(i64 3, !1506, !DIExpression(), !1516)
  %69 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1956, !dbg !1572
  %70 = load i8, ptr addrspace(271) %69, align 4, !dbg !1583
  %71 = zext i8 %70 to i32, !dbg !1584
  store i32 %71, ptr %18, align 4, !dbg !1585
  %72 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1964, !dbg !1569
  %73 = load i32, ptr addrspace(271) %72, align 4, !dbg !1569
  %74 = mul nsw i32 %73, 100, !dbg !1586
  store i32 %74, ptr %19, align 4, !dbg !1587
    #dbg_value(i64 4, !1506, !DIExpression(), !1516)
  %75 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1968, !dbg !1572
  %76 = load i8, ptr addrspace(271) %75, align 4, !dbg !1588
  %77 = zext i8 %76 to i32, !dbg !1589
  store i32 %77, ptr %20, align 4, !dbg !1590
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 1976, !dbg !1569
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1569
  %80 = mul nsw i32 %79, 100, !dbg !1591
  store i32 %80, ptr %21, align 4, !dbg !1592
    #dbg_value(i64 5, !1506, !DIExpression(), !1516)
  %81 = load i32, ptr addrspace(271) %44, align 4, !dbg !1593
  store i32 %81, ptr %7, align 4, !dbg !1594, !DIAssignID !1595
    #dbg_assign(i32 %81, !1480, !DIExpression(DW_OP_LLVM_fragment, 416, 32), !1595, ptr %7, !DIExpression(), !1516)
  %82 = call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1596
  %83 = icmp eq i32 %82, 5, !dbg !1598
  br i1 %83, label %89, label %84, !dbg !1599

84:                                               ; preds = %42
  %85 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1600
  %86 = getelementptr inbounds nuw i8, ptr addrspace(271) %85, i32 1108, !dbg !1601
  %87 = load i32, ptr addrspace(271) %86, align 4, !dbg !1601
  %88 = add nsw i32 %87, 1, !dbg !1602
  store i32 %88, ptr %8, align 4, !dbg !1603, !DIAssignID !1604
    #dbg_assign(i32 %88, !1480, !DIExpression(DW_OP_LLVM_fragment, 448, 32), !1604, ptr %8, !DIExpression(), !1516)
  br label %89, !dbg !1605

89:                                               ; preds = %84, %42
  %90 = load i32, ptr %2, align 4, !dbg !1606
  %91 = icmp eq i32 %90, 0, !dbg !1607
  br i1 %91, label %92, label %241, !dbg !1608

92:                                               ; preds = %89
  %93 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1609
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 1128, !dbg !1610
  %95 = load ptr addrspace(271), ptr addrspace(271) %94, align 4, !dbg !1610
  %96 = load i32, ptr %3, align 4, !dbg !1611
    #dbg_value(ptr addrspace(271) %111, !1507, !DIExpression(), !1612)
  %97 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1613
  %98 = getelementptr %struct.NCourseRec, ptr addrspace(271) %97, i32 %96, !dbg !1613
  %99 = getelementptr i8, ptr addrspace(271) %98, i32 1921, !dbg !1614
  %100 = load i8, ptr addrspace(271) %99, align 1, !dbg !1615
  %101 = zext i8 %100 to i32, !dbg !1616
  store i32 %101, ptr %9, align 4, !dbg !1617, !DIAssignID !1618
    #dbg_assign(i32 %101, !1480, !DIExpression(DW_OP_LLVM_fragment, 640, 32), !1618, ptr %9, !DIExpression(), !1516)
    #dbg_value(i32 0, !1506, !DIExpression(), !1516)
  %102 = getelementptr i8, ptr addrspace(271) %98, i32 1922
    #dbg_value(i64 0, !1506, !DIExpression(), !1516)
  %103 = load i8, ptr addrspace(271) %102, align 1, !dbg !1619
  %104 = zext i8 %103 to i32, !dbg !1621
  store i32 %104, ptr %10, align 4, !dbg !1622
    #dbg_value(i64 1, !1506, !DIExpression(), !1516)
  %105 = getelementptr i8, ptr addrspace(271) %98, i32 1923, !dbg !1623
  %106 = load i8, ptr addrspace(271) %105, align 1, !dbg !1624
  %107 = zext i8 %106 to i32, !dbg !1625
  store i32 %107, ptr %22, align 4, !dbg !1626
    #dbg_value(i64 2, !1506, !DIExpression(), !1516)
  %108 = getelementptr i8, ptr addrspace(271) %98, i32 1924, !dbg !1623
  %109 = load i8, ptr addrspace(271) %108, align 1, !dbg !1627
  %110 = zext i8 %109 to i32, !dbg !1628
  store i32 %110, ptr %23, align 4, !dbg !1629
    #dbg_value(i64 3, !1506, !DIExpression(), !1516)
  %111 = getelementptr inbounds %struct.NCourse, ptr addrspace(271) %95, i32 %96, !dbg !1630
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 1132, !dbg !1631
    #dbg_value(i32 0, !1506, !DIExpression(), !1516)
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 24
  %114 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !1631
  %115 = load i32, ptr addrspace(271) %113, align 4, !dbg !1632
  %116 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %114, i32 %115, !dbg !1633
    #dbg_value(ptr addrspace(271) %116, !1510, !DIExpression(), !1634)
  %117 = load i32, ptr addrspace(271) %116, align 4, !dbg !1635
  %118 = icmp eq i32 %117, 999, !dbg !1637
  br i1 %118, label %241, label %119, !dbg !1638

119:                                              ; preds = %92
  %120 = load i32, ptr %12, align 4, !dbg !1639
  %121 = sext i32 %120 to i64, !dbg !1640
  %122 = getelementptr inbounds i32, ptr %11, i64 %121, !dbg !1640
  store i32 %117, ptr %122, align 4, !dbg !1641
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %116, i32 4, !dbg !1642
  %124 = load i32, ptr addrspace(271) %123, align 4, !dbg !1643
  %125 = load i32, ptr %12, align 4, !dbg !1644
  %126 = add nsw i32 %125, 1, !dbg !1645
  store i32 %126, ptr %12, align 4, !dbg !1646, !DIAssignID !1647
    #dbg_assign(i32 %126, !1480, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1647, ptr %12, !DIExpression(), !1516)
  %127 = sext i32 %125 to i64, !dbg !1648
  %128 = getelementptr inbounds i32, ptr %13, i64 %127, !dbg !1648
  store i32 %124, ptr %128, align 4, !dbg !1649
    #dbg_value(i32 1, !1506, !DIExpression(), !1516)
  %129 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !1631
  %130 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 28, !dbg !1632
  %131 = load i32, ptr addrspace(271) %130, align 4, !dbg !1632
  %132 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %129, i32 %131, !dbg !1650
    #dbg_value(ptr addrspace(271) %132, !1510, !DIExpression(), !1634)
  %133 = load i32, ptr addrspace(271) %132, align 4, !dbg !1635
  %134 = icmp eq i32 %133, 999, !dbg !1651
  br i1 %134, label %241, label %135, !dbg !1652

135:                                              ; preds = %119
  %136 = load i32, ptr %12, align 4, !dbg !1639
  %137 = sext i32 %136 to i64, !dbg !1640
  %138 = getelementptr inbounds i32, ptr %11, i64 %137, !dbg !1640
  store i32 %133, ptr %138, align 4, !dbg !1653
  %139 = getelementptr inbounds nuw i8, ptr addrspace(271) %132, i32 4, !dbg !1642
  %140 = load i32, ptr addrspace(271) %139, align 4, !dbg !1654
  %141 = load i32, ptr %12, align 4, !dbg !1644
  %142 = add nsw i32 %141, 1, !dbg !1655
  store i32 %142, ptr %12, align 4, !dbg !1656, !DIAssignID !1647
    #dbg_assign(i32 %142, !1480, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1647, ptr %12, !DIExpression(), !1516)
  %143 = sext i32 %141 to i64, !dbg !1648
  %144 = getelementptr inbounds i32, ptr %13, i64 %143, !dbg !1648
  store i32 %140, ptr %144, align 4, !dbg !1657
    #dbg_value(i32 2, !1506, !DIExpression(), !1516)
  %145 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !1631
  %146 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 32, !dbg !1632
  %147 = load i32, ptr addrspace(271) %146, align 4, !dbg !1632
  %148 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %145, i32 %147, !dbg !1658
    #dbg_value(ptr addrspace(271) %148, !1510, !DIExpression(), !1634)
  %149 = load i32, ptr addrspace(271) %148, align 4, !dbg !1635
  %150 = icmp eq i32 %149, 999, !dbg !1659
  br i1 %150, label %241, label %151, !dbg !1660

151:                                              ; preds = %135
  %152 = load i32, ptr %12, align 4, !dbg !1639
  %153 = sext i32 %152 to i64, !dbg !1640
  %154 = getelementptr inbounds i32, ptr %11, i64 %153, !dbg !1640
  store i32 %149, ptr %154, align 4, !dbg !1661
  %155 = getelementptr inbounds nuw i8, ptr addrspace(271) %148, i32 4, !dbg !1642
  %156 = load i32, ptr addrspace(271) %155, align 4, !dbg !1662
  %157 = load i32, ptr %12, align 4, !dbg !1644
  %158 = add nsw i32 %157, 1, !dbg !1663
  store i32 %158, ptr %12, align 4, !dbg !1664, !DIAssignID !1647
    #dbg_assign(i32 %158, !1480, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1647, ptr %12, !DIExpression(), !1516)
  %159 = sext i32 %157 to i64, !dbg !1648
  %160 = getelementptr inbounds i32, ptr %13, i64 %159, !dbg !1648
  store i32 %156, ptr %160, align 4, !dbg !1665
    #dbg_value(i32 3, !1506, !DIExpression(), !1516)
  %161 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !1631
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 36, !dbg !1632
  %163 = load i32, ptr addrspace(271) %162, align 4, !dbg !1632
  %164 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %161, i32 %163, !dbg !1666
    #dbg_value(ptr addrspace(271) %164, !1510, !DIExpression(), !1634)
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !1635
  %166 = icmp eq i32 %165, 999, !dbg !1667
  br i1 %166, label %241, label %167, !dbg !1668

167:                                              ; preds = %151
  %168 = load i32, ptr %12, align 4, !dbg !1639
  %169 = sext i32 %168 to i64, !dbg !1640
  %170 = getelementptr inbounds i32, ptr %11, i64 %169, !dbg !1640
  store i32 %165, ptr %170, align 4, !dbg !1669
  %171 = getelementptr inbounds nuw i8, ptr addrspace(271) %164, i32 4, !dbg !1642
  %172 = load i32, ptr addrspace(271) %171, align 4, !dbg !1670
  %173 = load i32, ptr %12, align 4, !dbg !1644
  %174 = add nsw i32 %173, 1, !dbg !1671
  store i32 %174, ptr %12, align 4, !dbg !1672, !DIAssignID !1647
    #dbg_assign(i32 %174, !1480, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1647, ptr %12, !DIExpression(), !1516)
  %175 = sext i32 %173 to i64, !dbg !1648
  %176 = getelementptr inbounds i32, ptr %13, i64 %175, !dbg !1648
  store i32 %172, ptr %176, align 4, !dbg !1673
    #dbg_value(i32 4, !1506, !DIExpression(), !1516)
  %177 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !1631
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 40, !dbg !1632
  %179 = load i32, ptr addrspace(271) %178, align 4, !dbg !1632
  %180 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %177, i32 %179, !dbg !1674
    #dbg_value(ptr addrspace(271) %180, !1510, !DIExpression(), !1634)
  %181 = load i32, ptr addrspace(271) %180, align 4, !dbg !1635
  %182 = icmp eq i32 %181, 999, !dbg !1675
  br i1 %182, label %241, label %183, !dbg !1676

183:                                              ; preds = %167
  %184 = load i32, ptr %12, align 4, !dbg !1639
  %185 = sext i32 %184 to i64, !dbg !1640
  %186 = getelementptr inbounds i32, ptr %11, i64 %185, !dbg !1640
  store i32 %181, ptr %186, align 4, !dbg !1677
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %180, i32 4, !dbg !1642
  %188 = load i32, ptr addrspace(271) %187, align 4, !dbg !1678
  %189 = load i32, ptr %12, align 4, !dbg !1644
  %190 = add nsw i32 %189, 1, !dbg !1679
  store i32 %190, ptr %12, align 4, !dbg !1680, !DIAssignID !1647
    #dbg_assign(i32 %190, !1480, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1647, ptr %12, !DIExpression(), !1516)
  %191 = sext i32 %189 to i64, !dbg !1648
  %192 = getelementptr inbounds i32, ptr %13, i64 %191, !dbg !1648
  store i32 %188, ptr %192, align 4, !dbg !1681
    #dbg_value(i32 5, !1506, !DIExpression(), !1516)
  %193 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !1631
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 44, !dbg !1632
  %195 = load i32, ptr addrspace(271) %194, align 4, !dbg !1632
  %196 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %193, i32 %195, !dbg !1682
    #dbg_value(ptr addrspace(271) %196, !1510, !DIExpression(), !1634)
  %197 = load i32, ptr addrspace(271) %196, align 4, !dbg !1635
  %198 = icmp eq i32 %197, 999, !dbg !1683
  br i1 %198, label %241, label %199, !dbg !1684

199:                                              ; preds = %183
  %200 = load i32, ptr %12, align 4, !dbg !1639
  %201 = sext i32 %200 to i64, !dbg !1640
  %202 = getelementptr inbounds i32, ptr %11, i64 %201, !dbg !1640
  store i32 %197, ptr %202, align 4, !dbg !1685
  %203 = getelementptr inbounds nuw i8, ptr addrspace(271) %196, i32 4, !dbg !1642
  %204 = load i32, ptr addrspace(271) %203, align 4, !dbg !1686
  %205 = load i32, ptr %12, align 4, !dbg !1644
  %206 = add nsw i32 %205, 1, !dbg !1687
  store i32 %206, ptr %12, align 4, !dbg !1688, !DIAssignID !1647
    #dbg_assign(i32 %206, !1480, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1647, ptr %12, !DIExpression(), !1516)
  %207 = sext i32 %205 to i64, !dbg !1648
  %208 = getelementptr inbounds i32, ptr %13, i64 %207, !dbg !1648
  store i32 %204, ptr %208, align 4, !dbg !1689
    #dbg_value(i32 6, !1506, !DIExpression(), !1516)
  %209 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !1631
  %210 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 48, !dbg !1632
  %211 = load i32, ptr addrspace(271) %210, align 4, !dbg !1632
  %212 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %209, i32 %211, !dbg !1690
    #dbg_value(ptr addrspace(271) %212, !1510, !DIExpression(), !1634)
  %213 = load i32, ptr addrspace(271) %212, align 4, !dbg !1635
  %214 = icmp eq i32 %213, 999, !dbg !1691
  br i1 %214, label %241, label %215, !dbg !1692

215:                                              ; preds = %199
  %216 = load i32, ptr %12, align 4, !dbg !1639
  %217 = sext i32 %216 to i64, !dbg !1640
  %218 = getelementptr inbounds i32, ptr %11, i64 %217, !dbg !1640
  store i32 %213, ptr %218, align 4, !dbg !1693
  %219 = getelementptr inbounds nuw i8, ptr addrspace(271) %212, i32 4, !dbg !1642
  %220 = load i32, ptr addrspace(271) %219, align 4, !dbg !1694
  %221 = load i32, ptr %12, align 4, !dbg !1644
  %222 = add nsw i32 %221, 1, !dbg !1695
  store i32 %222, ptr %12, align 4, !dbg !1696, !DIAssignID !1647
    #dbg_assign(i32 %222, !1480, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1647, ptr %12, !DIExpression(), !1516)
  %223 = sext i32 %221 to i64, !dbg !1648
  %224 = getelementptr inbounds i32, ptr %13, i64 %223, !dbg !1648
  store i32 %220, ptr %224, align 4, !dbg !1697
    #dbg_value(i32 7, !1506, !DIExpression(), !1516)
  %225 = load ptr addrspace(271), ptr addrspace(271) %112, align 4, !dbg !1631
  %226 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 52, !dbg !1632
  %227 = load i32, ptr addrspace(271) %226, align 4, !dbg !1632
  %228 = getelementptr inbounds %struct.NFoe, ptr addrspace(271) %225, i32 %227, !dbg !1698
    #dbg_value(ptr addrspace(271) %228, !1510, !DIExpression(), !1634)
  %229 = load i32, ptr addrspace(271) %228, align 4, !dbg !1635
  %230 = icmp eq i32 %229, 999, !dbg !1699
  br i1 %230, label %241, label %231, !dbg !1700

231:                                              ; preds = %215
  %232 = load i32, ptr %12, align 4, !dbg !1639
  %233 = sext i32 %232 to i64, !dbg !1640
  %234 = getelementptr inbounds i32, ptr %11, i64 %233, !dbg !1640
  store i32 %229, ptr %234, align 4, !dbg !1701
  %235 = getelementptr inbounds nuw i8, ptr addrspace(271) %228, i32 4, !dbg !1642
  %236 = load i32, ptr addrspace(271) %235, align 4, !dbg !1702
  %237 = load i32, ptr %12, align 4, !dbg !1644
  %238 = add nsw i32 %237, 1, !dbg !1703
  store i32 %238, ptr %12, align 4, !dbg !1704, !DIAssignID !1647
    #dbg_assign(i32 %238, !1480, !DIExpression(DW_OP_LLVM_fragment, 672, 32), !1647, ptr %12, !DIExpression(), !1516)
  %239 = sext i32 %237 to i64, !dbg !1648
  %240 = getelementptr inbounds i32, ptr %13, i64 %239, !dbg !1648
  store i32 %236, ptr %240, align 4, !dbg !1705
    #dbg_value(i32 8, !1506, !DIExpression(), !1516)
  br label %241, !dbg !1706

241:                                              ; preds = %92, %119, %135, %151, %167, %183, %199, %215, %231, %89
  call void @Port_UltimateDeckList(ptr noundef nonnull %2) #5, !dbg !1707
  %242 = load i8, ptr getelementptr inbounds nuw (i8, ptr @gColorFade, i64 7), align 1, !dbg !1708
  %243 = zext i8 %242 to i32, !dbg !1709
  call void @Port_UltimateDeckPublish(i32 noundef 7, i32 noundef %243) #5, !dbg !1710
  call void @Gfx_EndFrame(i32 noundef 1) #5, !dbg !1711
  call void @Dma_Flush() #5, !dbg !1712
  call void @File_Stub264D90() #5, !dbg !1713
  %244 = call i32 @ColorFade_IsInDone() #5, !dbg !1714
  %245 = icmp eq i32 %244, 0, !dbg !1716
  br i1 %245, label %259, label %246, !dbg !1717

246:                                              ; preds = %241
  %247 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1718
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 1060, !dbg !1721
  %249 = load i32, ptr addrspace(271) %248, align 4, !dbg !1721
  %250 = and i32 %249, 8, !dbg !1722
  %251 = icmp eq i32 %250, 0, !dbg !1723
  br i1 %251, label %252, label %259, !dbg !1724

252:                                              ; preds = %246
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %247, i32 28, !dbg !1725
  %254 = load i32, ptr addrspace(271) %253, align 4, !dbg !1725
  %255 = and i32 %254, 2, !dbg !1726
  %256 = icmp eq i32 %255, 0, !dbg !1727
  br i1 %256, label %259, label %257, !dbg !1728

257:                                              ; preds = %252
  %258 = or disjoint i32 %249, 8, !dbg !1729
  store i32 %258, ptr addrspace(271) %248, align 4, !dbg !1731
  br label %259, !dbg !1732

259:                                              ; preds = %246, %252, %257, %241
  %260 = call i32 @ColorFade_IsFadingOut() #5, !dbg !1733
  %261 = icmp eq i32 %260, 0, !dbg !1735
  br i1 %261, label %263, label %262, !dbg !1736

262:                                              ; preds = %259
  call void @Bgm_FadeOutStep() #5, !dbg !1737
  call void @Voice_FadeOutStep(i32 noundef 0) #5, !dbg !1739
  br label %282, !dbg !1740, !llvm.loop !1741

263:                                              ; preds = %259
  %264 = call i32 @ColorFade_IsOutDone() #5, !dbg !1743
  %265 = icmp eq i32 %264, 0, !dbg !1745
  br i1 %265, label %266, label %283, !dbg !1746

266:                                              ; preds = %263
  %267 = load ptr addrspace(271), ptr @gUbzSel, align 4, !dbg !1747
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 1060, !dbg !1749
  %269 = load i32, ptr addrspace(271) %268, align 4, !dbg !1749
  %270 = and i32 %269, 2, !dbg !1750
  %271 = icmp eq i32 %270, 0, !dbg !1751
  br i1 %271, label %277, label %272, !dbg !1752

272:                                              ; preds = %266
  %273 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 1080, !dbg !1753
  %274 = load i32, ptr addrspace(271) %273, align 4, !dbg !1753
  %275 = icmp eq i32 %274, 0, !dbg !1756
  br i1 %275, label %276, label %282, !dbg !1757

276:                                              ; preds = %272
  call void @ColorFade_StartOut(i32 noundef 0, i32 noundef 0, i32 noundef 0, i32 noundef 20) #5, !dbg !1758
  br label %282, !dbg !1760

277:                                              ; preds = %266
  %278 = getelementptr inbounds nuw i8, ptr addrspace(271) %267, i32 1096, !dbg !1761
  %279 = load i32, ptr addrspace(271) %278, align 4, !dbg !1761
  %280 = icmp eq i32 %279, 0, !dbg !1763
  br i1 %280, label %281, label %282, !dbg !1764

281:                                              ; preds = %277
  call void @UbzSel_Input(ptr noundef nonnull %1) #6, !dbg !1765
  br label %282, !dbg !1767

282:                                              ; preds = %276, %272, %281, %277, %262
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !1742
  br label %24

283:                                              ; preds = %263
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #4, !dbg !1742
  %284 = load i32, ptr %1, align 4, !dbg !1768
  %285 = icmp eq i32 %284, 0, !dbg !1770
  br i1 %285, label %287, label %286, !dbg !1771

286:                                              ; preds = %283
  call void @UbzSel_SetupBattle() #6, !dbg !1772
  br label %287, !dbg !1774

287:                                              ; preds = %286, %283
  call void @Port_UltimateDeckPublish(i32 noundef 0, i32 noundef 0) #5, !dbg !1775
  call void @Port_UltimateDeckList(ptr noundef null) #5, !dbg !1776
  call void @UbzSel_Term() #6, !dbg !1777
  call void @Dma_ResetBuffers() #5, !dbg !1778
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #4, !dbg !1779
  ret i32 %284, !dbg !1780
}

; Function Attrs: noimplicitfloat
declare !dbg !1781 dso_local void @ColorFade_StartIn(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1782 dso_local void @Gfx_BeginFrame() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1783 dso_local void @Pad_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1785 dso_local void @Snd_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1786 dso_local void @ColorFade_Update() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1787 dso_local void @ColorFade_Draw() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !1788 dso_local void @Port_UltimateDeckList(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1793 dso_local void @Port_UltimateDeckPublish(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1796 dso_local void @Gfx_EndFrame(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1799 dso_local void @Dma_Flush() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1800 dso_local void @File_Stub264D90() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1801 dso_local i32 @ColorFade_IsInDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1802 dso_local i32 @ColorFade_IsFadingOut() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1803 dso_local void @Bgm_FadeOutStep() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1804 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1805 dso_local i32 @ColorFade_IsOutDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1806 dso_local void @Dma_ResetBuffers() local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { nounwind }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!234, !235, !236, !237, !238, !239, !240}
!llvm.ident = !{!241}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gUbzSel", scope: !2, file: !104, line: 15, type: !175, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !17, globals: !101, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/menu/menu_n_b.c", directory: "/tmp/bt3")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "UltimateDeckScreen", file: !6, line: 4, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "port/include/ultimate_deck.h", directory: "/tmp/bt3")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11, !12, !13, !14, !15, !16}
!9 = !DIEnumerator(name: "ULTIMATE_DECK_NONE", value: 0)
!10 = !DIEnumerator(name: "ULTIMATE_MISSION", value: 1)
!11 = !DIEnumerator(name: "ULTIMATE_SURVIVAL", value: 2)
!12 = !DIEnumerator(name: "ULTIMATE_SIM", value: 3)
!13 = !DIEnumerator(name: "ULTIMATE_DISC_RANK_RESULT", value: 4)
!14 = !DIEnumerator(name: "ULTIMATE_DISC_COURSE_RESULT", value: 5)
!15 = !DIEnumerator(name: "ULTIMATE_DISC_RANK", value: 6)
!16 = !DIEnumerator(name: "ULTIMATE_DISC_COURSES", value: 7)
!17 = !{!18, !61, !73, !74, !76, !88, !98}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "NProgress", file: !20, line: 77, baseType: !21)
!20 = !DIFile(filename: "include/menu/menu_n.h", directory: "/tmp/bt3")
!21 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NProgress", file: !20, line: 60, size: 13408, elements: !22)
!22 = !{!23, !27, !28, !34, !35, !36, !40, !41, !42, !48, !52, !53, !54, !55, !59, !60}
!23 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !21, file: !20, line: 61, baseType: !24, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !25, line: 17, baseType: !26)
!25 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!26 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !21, file: !20, line: 62, baseType: !24, size: 32, offset: 32)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !21, file: !20, line: 63, baseType: !29, size: 96, offset: 64)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 96, elements: !32)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !25, line: 14, baseType: !31)
!31 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!32 = !{!33}
!33 = !DISubrange(count: 12)
!34 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !21, file: !20, line: 64, baseType: !24, size: 32, offset: 160)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !21, file: !20, line: 65, baseType: !24, size: 32, offset: 192)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !21, file: !20, line: 66, baseType: !37, size: 8672, offset: 224)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 8672, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 1084)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !21, file: !20, line: 67, baseType: !24, size: 32, offset: 8896)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !21, file: !20, line: 68, baseType: !24, size: 32, offset: 8928)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !21, file: !20, line: 69, baseType: !43, size: 128, offset: 8960)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 128, elements: !46)
!44 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !25, line: 16, baseType: !45)
!45 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!46 = !{!47}
!47 = !DISubrange(count: 8)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unk470", scope: !21, file: !20, line: 70, baseType: !49, size: 3712, offset: 9088)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 3712, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 464)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "ubKind", scope: !21, file: !20, line: 71, baseType: !24, size: 32, offset: 12800)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "teamSize", scope: !21, file: !20, line: 72, baseType: !24, size: 32, offset: 12832)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "dpRule", scope: !21, file: !20, line: 73, baseType: !24, size: 32, offset: 12864)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "unk64C", scope: !21, file: !20, line: 74, baseType: !56, size: 448, offset: 12896)
!56 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 448, elements: !57)
!57 = !{!58}
!58 = !DISubrange(count: 56)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "ubFlags", scope: !21, file: !20, line: 75, baseType: !24, size: 32, offset: 13344)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "ubChoice", scope: !21, file: !20, line: 76, baseType: !24, size: 32, offset: 13376)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "NCourse", file: !20, line: 128, baseType: !63)
!63 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NCourse", file: !20, line: 120, size: 448, elements: !64)
!64 = !{!65, !66, !67, !68, !69, !70, !71}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !63, file: !20, line: 121, baseType: !24, size: 32)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !63, file: !20, line: 122, baseType: !24, size: 32, offset: 32)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !63, file: !20, line: 123, baseType: !24, size: 32, offset: 64)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !63, file: !20, line: 124, baseType: !24, size: 32, offset: 96)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !63, file: !20, line: 125, baseType: !24, size: 32, offset: 128)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !63, file: !20, line: 126, baseType: !24, size: 32, offset: 160)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "foe", scope: !63, file: !20, line: 127, baseType: !72, size: 256, offset: 192)
!72 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 256, elements: !46)
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !30, size: 32)
!74 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !75, size: 32)
!75 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !25, line: 18, baseType: !7)
!76 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !77, size: 32)
!77 = !DIDerivedType(tag: DW_TAG_typedef, name: "NFoe", file: !20, line: 117, baseType: !78)
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "NFoe", file: !20, line: 111, size: 352, elements: !79)
!79 = !{!80, !81, !82, !83, !84}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !78, file: !20, line: 112, baseType: !24, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !78, file: !20, line: 113, baseType: !24, size: 32, offset: 32)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !78, file: !20, line: 114, baseType: !24, size: 32, offset: 64)
!83 = !DIDerivedType(tag: DW_TAG_member, name: "lastItem", scope: !78, file: !20, line: 115, baseType: !24, size: 32, offset: 96)
!84 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !78, file: !20, line: 116, baseType: !85, size: 224, offset: 128)
!85 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 224, elements: !86)
!86 = !{!87}
!87 = !DISubrange(count: 7)
!88 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !89, size: 32)
!89 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !90, line: 50, baseType: !91)
!90 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3")
!91 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !90, line: 47, size: 160, elements: !92)
!92 = !{!93, !97}
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !91, file: !90, line: 48, baseType: !94, size: 128)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 128, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 4)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !91, file: !90, line: 49, baseType: !73, size: 32, offset: 128)
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 32)
!99 = !DISubroutineType(types: !100)
!100 = !{!24, !75, !24}
!101 = !{!0, !102, !109, !114, !119, !121, !123, !126, !131, !136, !139, !144, !149, !151, !153, !158, !160, !162, !164, !169, !171}
!102 = !DIGlobalVariableExpression(var: !103, expr: !DIExpression())
!103 = distinct !DIGlobalVariable(scope: null, file: !104, line: 199, type: !105, isLocal: true, isDefinition: true)
!104 = !DIFile(filename: "src/menu/menu_n_b.c", directory: "/tmp/bt3")
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 112, elements: !107)
!106 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!107 = !{!108}
!108 = !DISubrange(count: 14)
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(scope: null, file: !104, line: 199, type: !111, isLocal: true, isDefinition: true)
!111 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 144, elements: !112)
!112 = !{!113}
!113 = !DISubrange(count: 18)
!114 = !DIGlobalVariableExpression(var: !115, expr: !DIExpression())
!115 = distinct !DIGlobalVariable(scope: null, file: !104, line: 201, type: !116, isLocal: true, isDefinition: true)
!116 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 160, elements: !117)
!117 = !{!118}
!118 = !DISubrange(count: 20)
!119 = !DIGlobalVariableExpression(var: !120, expr: !DIExpression())
!120 = distinct !DIGlobalVariable(scope: null, file: !104, line: 204, type: !116, isLocal: true, isDefinition: true)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(scope: null, file: !104, line: 205, type: !111, isLocal: true, isDefinition: true)
!123 = !DIGlobalVariableExpression(var: !124, expr: !DIExpression())
!124 = distinct !DIGlobalVariable(scope: null, file: !104, line: 211, type: !125, isLocal: true, isDefinition: true)
!125 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 96, elements: !32)
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(scope: null, file: !104, line: 218, type: !128, isLocal: true, isDefinition: true)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 152, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 19)
!131 = !DIGlobalVariableExpression(var: !132, expr: !DIExpression())
!132 = distinct !DIGlobalVariable(scope: null, file: !104, line: 218, type: !133, isLocal: true, isDefinition: true)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 176, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 22)
!136 = !DIGlobalVariableExpression(var: !137, expr: !DIExpression())
!137 = distinct !DIGlobalVariable(scope: null, file: !104, line: 235, type: !138, isLocal: true, isDefinition: true)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 64, elements: !46)
!139 = !DIGlobalVariableExpression(var: !140, expr: !DIExpression())
!140 = distinct !DIGlobalVariable(scope: null, file: !104, line: 237, type: !141, isLocal: true, isDefinition: true)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 136, elements: !142)
!142 = !{!143}
!143 = !DISubrange(count: 17)
!144 = !DIGlobalVariableExpression(var: !145, expr: !DIExpression())
!145 = distinct !DIGlobalVariable(scope: null, file: !104, line: 244, type: !146, isLocal: true, isDefinition: true)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 120, elements: !147)
!147 = !{!148}
!148 = !DISubrange(count: 15)
!149 = !DIGlobalVariableExpression(var: !150, expr: !DIExpression())
!150 = distinct !DIGlobalVariable(scope: null, file: !104, line: 246, type: !111, isLocal: true, isDefinition: true)
!151 = !DIGlobalVariableExpression(var: !152, expr: !DIExpression())
!152 = distinct !DIGlobalVariable(scope: null, file: !104, line: 310, type: !125, isLocal: true, isDefinition: true)
!153 = !DIGlobalVariableExpression(var: !154, expr: !DIExpression())
!154 = distinct !DIGlobalVariable(scope: null, file: !104, line: 316, type: !155, isLocal: true, isDefinition: true)
!155 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 104, elements: !156)
!156 = !{!157}
!157 = !DISubrange(count: 13)
!158 = !DIGlobalVariableExpression(var: !159, expr: !DIExpression())
!159 = distinct !DIGlobalVariable(scope: null, file: !104, line: 332, type: !125, isLocal: true, isDefinition: true)
!160 = !DIGlobalVariableExpression(var: !161, expr: !DIExpression())
!161 = distinct !DIGlobalVariable(scope: null, file: !104, line: 333, type: !155, isLocal: true, isDefinition: true)
!162 = !DIGlobalVariableExpression(var: !163, expr: !DIExpression())
!163 = distinct !DIGlobalVariable(scope: null, file: !104, line: 341, type: !146, isLocal: true, isDefinition: true)
!164 = !DIGlobalVariableExpression(var: !165, expr: !DIExpression())
!165 = distinct !DIGlobalVariable(scope: null, file: !104, line: 361, type: !166, isLocal: true, isDefinition: true)
!166 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 88, elements: !167)
!167 = !{!168}
!168 = !DISubrange(count: 11)
!169 = !DIGlobalVariableExpression(var: !170, expr: !DIExpression())
!170 = distinct !DIGlobalVariable(scope: null, file: !104, line: 362, type: !141, isLocal: true, isDefinition: true)
!171 = !DIGlobalVariableExpression(var: !172, expr: !DIExpression())
!172 = distinct !DIGlobalVariable(name: "sUbzFoeTex", scope: !2, file: !104, line: 24, type: !173, isLocal: true, isDefinition: true)
!173 = !DICompositeType(tag: DW_TAG_array_type, baseType: !174, size: 256, elements: !46)
!174 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !24)
!175 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !176, size: 32)
!176 = !DIDerivedType(tag: DW_TAG_typedef, name: "UbzSel", file: !20, line: 171, baseType: !177)
!177 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UbzSel", file: !20, line: 146, size: 9088, elements: !178)
!178 = !{!179, !181, !182, !183, !184, !185, !202, !203, !207, !216, !217, !218, !219, !223, !224, !225, !226, !227, !228, !229, !230, !231, !232, !233}
!179 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !177, file: !20, line: 147, baseType: !180, size: 32)
!180 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!181 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !177, file: !20, line: 148, baseType: !74, size: 32, offset: 32)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "chips", scope: !177, file: !20, line: 149, baseType: !74, size: 32, offset: 64)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !177, file: !20, line: 150, baseType: !180, size: 32, offset: 96)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !177, file: !20, line: 151, baseType: !180, size: 32, offset: 128)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !177, file: !20, line: 152, baseType: !186, size: 352, offset: 160)
!186 = !DICompositeType(tag: DW_TAG_array_type, baseType: !187, size: 352, elements: !200)
!187 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !90, line: 27, baseType: !188)
!188 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !90, line: 20, size: 352, elements: !189)
!189 = !{!190, !191, !193, !194, !195, !196}
!190 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !188, file: !90, line: 21, baseType: !73, size: 32)
!191 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !188, file: !90, line: 22, baseType: !192, size: 32, offset: 32)
!192 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !180, size: 32)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !188, file: !90, line: 23, baseType: !75, size: 32, offset: 64)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !188, file: !90, line: 24, baseType: !75, size: 32, offset: 96)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !188, file: !90, line: 25, baseType: !75, size: 32, offset: 128)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !188, file: !90, line: 26, baseType: !197, size: 192, offset: 160)
!197 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 192, elements: !198)
!198 = !{!199}
!199 = !DISubrange(count: 6)
!200 = !{!201}
!201 = !DISubrange(count: 1)
!202 = !DIDerivedType(tag: DW_TAG_member, name: "bg", scope: !177, file: !20, line: 153, baseType: !180, size: 32, offset: 512)
!203 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !177, file: !20, line: 154, baseType: !204, size: 1216, offset: 544)
!204 = !DICompositeType(tag: DW_TAG_array_type, baseType: !73, size: 1216, elements: !205)
!205 = !{!206}
!206 = !DISubrange(count: 38)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !177, file: !20, line: 155, baseType: !208, size: 6720, offset: 1760)
!208 = !DICompositeType(tag: DW_TAG_array_type, baseType: !209, size: 6720, elements: !198)
!209 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !90, line: 270, baseType: !210)
!210 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !90, line: 268, size: 1120, elements: !211)
!211 = !{!212}
!212 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !210, file: !90, line: 269, baseType: !213, size: 1120)
!213 = !DICompositeType(tag: DW_TAG_array_type, baseType: !30, size: 1120, elements: !214)
!214 = !{!215}
!215 = !DISubrange(count: 140)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !177, file: !20, line: 156, baseType: !24, size: 32, offset: 8480)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !177, file: !20, line: 157, baseType: !94, size: 128, offset: 8512)
!218 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !177, file: !20, line: 158, baseType: !24, size: 32, offset: 8640)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "unk43C", scope: !177, file: !20, line: 159, baseType: !220, size: 64, offset: 8672)
!220 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 64, elements: !221)
!221 = !{!222}
!222 = !DISubrange(count: 2)
!223 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !177, file: !20, line: 160, baseType: !24, size: 32, offset: 8736)
!224 = !DIDerivedType(tag: DW_TAG_member, name: "voiceReq", scope: !177, file: !20, line: 161, baseType: !24, size: 32, offset: 8768)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "voicePrev", scope: !177, file: !20, line: 162, baseType: !24, size: 32, offset: 8800)
!226 = !DIDerivedType(tag: DW_TAG_member, name: "voiceSkip", scope: !177, file: !20, line: 163, baseType: !24, size: 32, offset: 8832)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !177, file: !20, line: 164, baseType: !24, size: 32, offset: 8864)
!228 = !DIDerivedType(tag: DW_TAG_member, name: "unk458", scope: !177, file: !20, line: 165, baseType: !24, size: 32, offset: 8896)
!229 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !177, file: !20, line: 166, baseType: !24, size: 32, offset: 8928)
!230 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !177, file: !20, line: 167, baseType: !24, size: 32, offset: 8960)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "idle", scope: !177, file: !20, line: 168, baseType: !24, size: 32, offset: 8992)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "course", scope: !177, file: !20, line: 169, baseType: !61, size: 32, offset: 9024)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "foe", scope: !177, file: !20, line: 170, baseType: !76, size: 32, offset: 9056)
!234 = !{i32 7, !"Dwarf Version", i32 4}
!235 = !{i32 2, !"Debug Info Version", i32 3}
!236 = !{i32 1, !"wchar_size", i32 2}
!237 = !{i32 8, !"PIC Level", i32 2}
!238 = !{i32 7, !"uwtable", i32 2}
!239 = !{i32 1, !"MaxTLSAlign", i32 65536}
!240 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!241 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!242 = distinct !DISubprogram(name: "UbzSel_SetupBattle", scope: !104, file: !104, line: 34, type: !243, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !245, keyInstructions: true)
!243 = !DISubroutineType(types: !244)
!244 = !{null}
!245 = !{!246, !247, !248, !249, !250, !251, !252, !253, !254, !255, !256, !259, !261, !262}
!246 = !DILocalVariable(name: "items", scope: !242, file: !104, line: 35, type: !43)
!247 = !DILocalVariable(name: "course", scope: !242, file: !104, line: 36, type: !61)
!248 = !DILocalVariable(name: "unk4", scope: !242, file: !104, line: 37, type: !24)
!249 = !DILocalVariable(name: "unk14", scope: !242, file: !104, line: 38, type: !24)
!250 = !DILocalVariable(name: "announcer", scope: !242, file: !104, line: 39, type: !24)
!251 = !DILocalVariable(name: "timeLimit", scope: !242, file: !104, line: 40, type: !24)
!252 = !DILocalVariable(name: "stage", scope: !242, file: !104, line: 41, type: !24)
!253 = !DILocalVariable(name: "bgm", scope: !242, file: !104, line: 42, type: !24)
!254 = !DILocalVariable(name: "count", scope: !242, file: !104, line: 43, type: !24)
!255 = !DILocalVariable(name: "i", scope: !242, file: !104, line: 44, type: !24)
!256 = !DILocalVariable(name: "foe", scope: !257, file: !104, line: 70, type: !76)
!257 = distinct !DILexicalBlock(scope: !258, file: !104, line: 69, column: 33)
!258 = distinct !DILexicalBlock(scope: !242, file: !104, line: 69, column: 5)
!259 = !DILocalVariable(name: "dst", scope: !257, file: !104, line: 71, type: !260)
!260 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 32)
!261 = !DILocalVariable(name: "j", scope: !257, file: !104, line: 72, type: !24)
!262 = !DILocalVariable(name: "item", scope: !263, file: !104, line: 77, type: !24)
!263 = distinct !DILexicalBlock(scope: !264, file: !104, line: 76, column: 33)
!264 = distinct !DILexicalBlock(scope: !257, file: !104, line: 76, column: 9)
!265 = distinct !DIAssignID()
!266 = !DILocation(line: 0, scope: !242)
!267 = !DILocation(line: 35, column: 5, scope: !242)
!268 = !DILocation(line: 36, column: 40, scope: !242)
!269 = !DILocation(line: 36, column: 49, scope: !242)
!270 = !DILocation(line: 36, column: 65, scope: !242)
!271 = !DILocation(line: 36, column: 56, scope: !242)
!272 = !DILocation(line: 36, column: 40, scope: !242, atomGroup: 1, atomRank: 2)
!273 = !DILocation(line: 37, column: 24, scope: !242)
!274 = !DILocation(line: 37, column: 29, scope: !242, atomGroup: 2, atomRank: 3)
!275 = !DILocation(line: 37, column: 29, scope: !242, atomGroup: 2, atomRank: 2)
!276 = !DILocation(line: 38, column: 25, scope: !242)
!277 = !DILocation(line: 38, column: 31, scope: !242, atomGroup: 3, atomRank: 3)
!278 = !DILocation(line: 38, column: 31, scope: !242, atomGroup: 3, atomRank: 2)
!279 = !DILocation(line: 39, column: 29, scope: !242, atomGroup: 4, atomRank: 2)
!280 = !DILocation(line: 40, column: 29, scope: !242)
!281 = !DILocation(line: 40, column: 29, scope: !242, atomGroup: 5, atomRank: 2)
!282 = !DILocation(line: 41, column: 25, scope: !242)
!283 = !DILocation(line: 41, column: 25, scope: !242, atomGroup: 6, atomRank: 2)
!284 = !DILocation(line: 42, column: 23, scope: !242)
!285 = !DILocation(line: 42, column: 23, scope: !242, atomGroup: 7, atomRank: 2)
!286 = !DILocation(line: 46, column: 19, scope: !287, atomGroup: 8, atomRank: 2)
!287 = distinct !DILexicalBlock(scope: !242, file: !104, line: 46, column: 9)
!288 = !DILocation(line: 46, column: 19, scope: !287, atomGroup: 8, atomRank: 1)
!289 = !DILocation(line: 47, column: 21, scope: !290, atomGroup: 9, atomRank: 2)
!290 = distinct !DILexicalBlock(scope: !287, file: !104, line: 46, column: 27)
!291 = !DILocation(line: 48, column: 5, scope: !290)
!292 = !DILocation(line: 49, column: 15, scope: !293, atomGroup: 10, atomRank: 2)
!293 = distinct !DILexicalBlock(scope: !242, file: !104, line: 49, column: 9)
!294 = !DILocation(line: 49, column: 15, scope: !293, atomGroup: 10, atomRank: 1)
!295 = !DILocation(line: 50, column: 17, scope: !296, atomGroup: 11, atomRank: 2)
!296 = distinct !DILexicalBlock(scope: !293, file: !104, line: 49, column: 23)
!297 = !DILocation(line: 51, column: 5, scope: !296)
!298 = !DILocation(line: 52, column: 13, scope: !299, atomGroup: 12, atomRank: 2)
!299 = distinct !DILexicalBlock(scope: !242, file: !104, line: 52, column: 9)
!300 = !DILocation(line: 52, column: 13, scope: !299, atomGroup: 12, atomRank: 1)
!301 = !DILocation(line: 57, column: 26, scope: !302)
!302 = distinct !DILexicalBlock(scope: !303, file: !104, line: 57, column: 13)
!303 = distinct !DILexicalBlock(scope: !304, file: !104, line: 56, column: 29)
!304 = distinct !DILexicalBlock(scope: !242, file: !104, line: 56, column: 5)
!305 = !DILocation(line: 57, column: 13, scope: !302)
!306 = !DILocation(line: 57, column: 42, scope: !302)
!307 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 18, atomRank: 2)
!308 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 18, atomRank: 1)
!309 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 73, atomRank: 2)
!310 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 73, atomRank: 1)
!311 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 77, atomRank: 2)
!312 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 77, atomRank: 1)
!313 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 81, atomRank: 2)
!314 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 81, atomRank: 1)
!315 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 85, atomRank: 2)
!316 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 85, atomRank: 1)
!317 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 89, atomRank: 2)
!318 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 89, atomRank: 1)
!319 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 93, atomRank: 2)
!320 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 93, atomRank: 1)
!321 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 97, atomRank: 2)
!322 = !DILocation(line: 57, column: 48, scope: !302, atomGroup: 97, atomRank: 1)
!323 = !DILocation(line: 63, column: 5, scope: !242)
!324 = !DILocation(line: 64, column: 5, scope: !242)
!325 = !DILocation(line: 65, column: 5, scope: !242)
!326 = !DILocation(line: 66, column: 5, scope: !242)
!327 = !DILocation(line: 67, column: 33, scope: !242)
!328 = !DILocation(line: 67, column: 42, scope: !242)
!329 = !DILocation(line: 67, column: 46, scope: !242)
!330 = !DILocation(line: 67, column: 62, scope: !242)
!331 = !DILocation(line: 67, column: 104, scope: !242)
!332 = !DILocation(line: 67, column: 5, scope: !242)
!333 = !DILocation(line: 69, column: 5, scope: !242, atomGroup: 72, atomRank: 1)
!334 = !DILocation(line: 70, column: 38, scope: !257)
!335 = !DILocation(line: 70, column: 47, scope: !257)
!336 = !DILocation(line: 70, column: 51, scope: !257)
!337 = !DILocation(line: 70, column: 38, scope: !257, atomGroup: 26, atomRank: 2)
!338 = !DILocation(line: 0, scope: !257)
!339 = !DILocation(line: 74, column: 9, scope: !257)
!340 = !DILocation(line: 77, column: 24, scope: !263, atomGroup: 31, atomRank: 2)
!341 = !DILocation(line: 0, scope: !263)
!342 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 32, atomRank: 2)
!343 = distinct !DILexicalBlock(scope: !263, file: !104, line: 79, column: 17)
!344 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 32, atomRank: 1)
!345 = !DILocation(line: 80, column: 26, scope: !346, atomGroup: 33, atomRank: 2)
!346 = distinct !DILexicalBlock(scope: !343, file: !104, line: 79, column: 30)
!347 = !DILocation(line: 80, column: 24, scope: !346, atomGroup: 33, atomRank: 1)
!348 = !DILocation(line: 81, column: 13, scope: !346)
!349 = !DILocation(line: 77, column: 24, scope: !263)
!350 = !DILocation(line: 77, column: 24, scope: !263, atomGroup: 101, atomRank: 2)
!351 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 102, atomRank: 2)
!352 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 102, atomRank: 1)
!353 = !DILocation(line: 80, column: 26, scope: !346, atomGroup: 103, atomRank: 2)
!354 = !DILocation(line: 80, column: 21, scope: !346, atomGroup: 104, atomRank: 2)
!355 = !DILocation(line: 80, column: 24, scope: !346, atomGroup: 103, atomRank: 1)
!356 = !DILocation(line: 77, column: 24, scope: !263, atomGroup: 108, atomRank: 2)
!357 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 109, atomRank: 2)
!358 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 109, atomRank: 1)
!359 = !DILocation(line: 80, column: 26, scope: !346, atomGroup: 110, atomRank: 2)
!360 = !DILocation(line: 80, column: 21, scope: !346, atomGroup: 111, atomRank: 2)
!361 = !DILocation(line: 80, column: 24, scope: !346, atomGroup: 110, atomRank: 1)
!362 = !DILocation(line: 77, column: 24, scope: !263, atomGroup: 115, atomRank: 2)
!363 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 116, atomRank: 2)
!364 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 116, atomRank: 1)
!365 = !DILocation(line: 80, column: 26, scope: !346, atomGroup: 117, atomRank: 2)
!366 = !DILocation(line: 80, column: 21, scope: !346, atomGroup: 118, atomRank: 2)
!367 = !DILocation(line: 80, column: 24, scope: !346, atomGroup: 117, atomRank: 1)
!368 = !DILocation(line: 77, column: 24, scope: !263, atomGroup: 122, atomRank: 2)
!369 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 123, atomRank: 2)
!370 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 123, atomRank: 1)
!371 = !DILocation(line: 80, column: 26, scope: !346, atomGroup: 124, atomRank: 2)
!372 = !DILocation(line: 80, column: 21, scope: !346, atomGroup: 125, atomRank: 2)
!373 = !DILocation(line: 80, column: 24, scope: !346, atomGroup: 124, atomRank: 1)
!374 = !DILocation(line: 77, column: 24, scope: !263, atomGroup: 129, atomRank: 2)
!375 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 130, atomRank: 2)
!376 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 130, atomRank: 1)
!377 = !DILocation(line: 80, column: 26, scope: !346, atomGroup: 131, atomRank: 2)
!378 = !DILocation(line: 80, column: 21, scope: !346, atomGroup: 132, atomRank: 2)
!379 = !DILocation(line: 80, column: 24, scope: !346, atomGroup: 131, atomRank: 1)
!380 = !DILocation(line: 77, column: 24, scope: !263, atomGroup: 136, atomRank: 2)
!381 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 137, atomRank: 2)
!382 = !DILocation(line: 79, column: 22, scope: !343, atomGroup: 137, atomRank: 1)
!383 = !DILocation(line: 80, column: 26, scope: !346, atomGroup: 138, atomRank: 2)
!384 = !DILocation(line: 80, column: 24, scope: !346, atomGroup: 138, atomRank: 1)
!385 = !DILocation(line: 83, column: 18, scope: !386)
!386 = distinct !DILexicalBlock(scope: !257, file: !104, line: 83, column: 13)
!387 = !DILocation(line: 83, column: 27, scope: !386, atomGroup: 37, atomRank: 2)
!388 = !DILocation(line: 83, column: 27, scope: !386, atomGroup: 37, atomRank: 1)
!389 = !DILocation(line: 0, scope: !386)
!390 = distinct !DIAssignID()
!391 = !DILocation(line: 88, column: 50, scope: !257)
!392 = !DILocation(line: 88, column: 62, scope: !257)
!393 = !DILocation(line: 88, column: 77, scope: !257)
!394 = !DILocation(line: 88, column: 9, scope: !257)
!395 = !DILocation(line: 69, column: 29, scope: !258, atomGroup: 40, atomRank: 2)
!396 = !DILocation(line: 69, column: 19, scope: !258, atomGroup: 24, atomRank: 1)
!397 = !DILocation(line: 69, column: 5, scope: !242, atomGroup: 25, atomRank: 1)
!398 = distinct !{!398, !399, !400}
!399 = !DILocation(line: 69, column: 5, scope: !242)
!400 = !DILocation(line: 89, column: 5, scope: !242)
!401 = !DILocation(line: 90, column: 35, scope: !242)
!402 = !DILocation(line: 90, column: 47, scope: !242)
!403 = !DILocation(line: 90, column: 56, scope: !242, atomGroup: 42, atomRank: 1)
!404 = !DILocation(line: 91, column: 35, scope: !242)
!405 = !DILocation(line: 91, column: 47, scope: !242)
!406 = !DILocation(line: 91, column: 54, scope: !242, atomGroup: 43, atomRank: 1)
!407 = !DILocation(line: 92, column: 1, scope: !242)
!408 = !DILocation(line: 92, column: 1, scope: !242, atomGroup: 44, atomRank: 1)
!409 = !DISubprogram(name: "Rand_Range", scope: !90, file: !90, line: 98, type: !410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!410 = !DISubroutineType(types: !411)
!411 = !{!75, !75}
!412 = !DISubprogram(name: "Battle_ClearWork", scope: !20, file: !20, line: 39, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!413 = !DISubprogram(name: "BattleSetup_SetRule", scope: !20, file: !20, line: 40, type: !414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!414 = !DISubroutineType(types: !415)
!415 = !{null, !24, !24, !24, !24, !24, !24, !24}
!416 = !DISubprogram(name: "BattleSetup_SetSide", scope: !20, file: !20, line: 41, type: !417, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!417 = !DISubroutineType(types: !418)
!418 = !{null, !24, !24, !24, !24, !24, !24, !24, !419}
!419 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!420 = !DISubprogram(name: "BattleSetup_SetMember", scope: !20, file: !20, line: 43, type: !421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!421 = !DISubroutineType(types: !422)
!422 = !{null, !24, !24, !24, !24, !24, !24, !423, !425}
!423 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !25, line: 21, baseType: !424)
!424 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!425 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !44, size: 64)
!426 = !DISubprogram(name: "memset", scope: !90, file: !90, line: 88, type: !427, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!427 = !DISubroutineType(types: !428)
!428 = !{!419, !419, !24, !75}
!429 = !DISubprogram(name: "BattleSetup_SetPoolMember", scope: !20, file: !20, line: 45, type: !421, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!430 = distinct !DISubprogram(name: "UbzSel_Init", scope: !104, file: !104, line: 95, type: !243, scopeLine: 95, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !431, keyInstructions: true)
!431 = !{!432, !433}
!432 = !DILocalVariable(name: "res", scope: !430, file: !104, line: 96, type: !88)
!433 = !DILocalVariable(name: "i", scope: !430, file: !104, line: 97, type: !24)
!434 = distinct !DIAssignID()
!435 = !DILocation(line: 0, scope: !430)
!436 = !DILocation(line: 96, column: 5, scope: !430)
!437 = distinct !DIAssignID()
!438 = !DILocation(line: 99, column: 15, scope: !430, atomGroup: 2, atomRank: 3)
!439 = !DILocation(line: 99, column: 15, scope: !430, atomGroup: 2, atomRank: 2)
!440 = !DILocation(line: 99, column: 13, scope: !430, atomGroup: 2, atomRank: 1)
!441 = !DILocation(line: 100, column: 5, scope: !430)
!442 = !DILocation(line: 101, column: 35, scope: !430)
!443 = !DILocation(line: 101, column: 46, scope: !430)
!444 = !DILocation(line: 101, column: 55, scope: !430)
!445 = !DILocation(line: 101, column: 21, scope: !430, atomGroup: 3, atomRank: 3)
!446 = !DILocation(line: 101, column: 21, scope: !430, atomGroup: 3, atomRank: 2)
!447 = !DILocation(line: 101, column: 5, scope: !430)
!448 = !DILocation(line: 101, column: 19, scope: !430, atomGroup: 3, atomRank: 1)
!449 = !DILocation(line: 102, column: 34, scope: !430)
!450 = !DILocation(line: 102, column: 43, scope: !430)
!451 = !DILocation(line: 102, column: 20, scope: !430, atomGroup: 4, atomRank: 3)
!452 = !DILocation(line: 102, column: 20, scope: !430, atomGroup: 4, atomRank: 2)
!453 = !DILocation(line: 102, column: 5, scope: !430)
!454 = !DILocation(line: 102, column: 14, scope: !430)
!455 = !DILocation(line: 102, column: 18, scope: !430, atomGroup: 4, atomRank: 1)
!456 = !DILocation(line: 103, column: 74, scope: !430)
!457 = !DILocation(line: 103, column: 83, scope: !430)
!458 = !DILocation(line: 103, column: 92, scope: !430)
!459 = !DILocation(line: 103, column: 141, scope: !430)
!460 = !DILocation(line: 103, column: 88, scope: !430, atomGroup: 5, atomRank: 2)
!461 = !DILocation(line: 103, column: 14, scope: !430)
!462 = !DILocation(line: 103, column: 21, scope: !430, atomGroup: 5, atomRank: 1)
!463 = !DILocation(line: 104, column: 68, scope: !430)
!464 = !DILocation(line: 104, column: 77, scope: !430)
!465 = !DILocation(line: 104, column: 86, scope: !430)
!466 = !DILocation(line: 104, column: 135, scope: !430)
!467 = !DILocation(line: 104, column: 82, scope: !430, atomGroup: 6, atomRank: 2)
!468 = !DILocation(line: 104, column: 14, scope: !430)
!469 = !DILocation(line: 104, column: 18, scope: !430, atomGroup: 6, atomRank: 1)
!470 = !DILocation(line: 105, column: 62, scope: !430)
!471 = !DILocation(line: 105, column: 71, scope: !430)
!472 = !DILocation(line: 105, column: 80, scope: !430)
!473 = !DILocation(line: 105, column: 129, scope: !430)
!474 = !DILocation(line: 105, column: 76, scope: !430, atomGroup: 7, atomRank: 2)
!475 = !DILocation(line: 105, column: 9, scope: !430, atomGroup: 7, atomRank: 1)
!476 = distinct !DIAssignID()
!477 = !DILocation(line: 105, column: 163, scope: !430)
!478 = !DILocation(line: 105, column: 137, scope: !430)
!479 = !DILocation(line: 106, column: 19, scope: !430, atomGroup: 8, atomRank: 2)
!480 = !DILocation(line: 106, column: 5, scope: !430)
!481 = !DILocation(line: 106, column: 14, scope: !430)
!482 = !DILocation(line: 106, column: 17, scope: !430, atomGroup: 8, atomRank: 1)
!483 = !DILocation(line: 107, column: 62, scope: !430)
!484 = !DILocation(line: 107, column: 71, scope: !430)
!485 = !DILocation(line: 107, column: 80, scope: !430)
!486 = !DILocation(line: 107, column: 129, scope: !430)
!487 = !DILocation(line: 107, column: 76, scope: !430, atomGroup: 9, atomRank: 2)
!488 = !DILocation(line: 107, column: 9, scope: !430, atomGroup: 9, atomRank: 1)
!489 = distinct !DIAssignID()
!490 = !DILocation(line: 107, column: 163, scope: !430)
!491 = !DILocation(line: 107, column: 137, scope: !430)
!492 = !DILocation(line: 108, column: 26, scope: !430)
!493 = !DILocation(line: 108, column: 32, scope: !430)
!494 = !DILocation(line: 108, column: 5, scope: !430)
!495 = !DILocation(line: 108, column: 22, scope: !430, atomGroup: 10, atomRank: 1)
!496 = !DILocation(line: 109, column: 26, scope: !430)
!497 = !DILocation(line: 109, column: 32, scope: !430)
!498 = !DILocation(line: 109, column: 36, scope: !430, atomGroup: 11, atomRank: 2)
!499 = !DILocation(line: 109, column: 5, scope: !430)
!500 = !DILocation(line: 109, column: 22, scope: !430, atomGroup: 11, atomRank: 1)
!501 = !DILocation(line: 110, column: 26, scope: !430)
!502 = !DILocation(line: 110, column: 32, scope: !430)
!503 = !DILocation(line: 110, column: 36, scope: !430, atomGroup: 12, atomRank: 2)
!504 = !DILocation(line: 110, column: 5, scope: !430)
!505 = !DILocation(line: 110, column: 22, scope: !430, atomGroup: 12, atomRank: 1)
!506 = !DILocation(line: 111, column: 62, scope: !430)
!507 = !DILocation(line: 111, column: 71, scope: !430)
!508 = !DILocation(line: 111, column: 80, scope: !430)
!509 = !DILocation(line: 111, column: 129, scope: !430)
!510 = !DILocation(line: 111, column: 76, scope: !430, atomGroup: 13, atomRank: 2)
!511 = !DILocation(line: 111, column: 9, scope: !430, atomGroup: 13, atomRank: 1)
!512 = distinct !DIAssignID()
!513 = !DILocation(line: 111, column: 163, scope: !430)
!514 = !DILocation(line: 111, column: 137, scope: !430)
!515 = !DILocation(line: 112, column: 25, scope: !430)
!516 = !DILocation(line: 112, column: 31, scope: !430)
!517 = !DILocation(line: 112, column: 5, scope: !430)
!518 = !DILocation(line: 112, column: 14, scope: !430)
!519 = !DILocation(line: 112, column: 21, scope: !430, atomGroup: 14, atomRank: 1)
!520 = !DILocation(line: 113, column: 25, scope: !430)
!521 = !DILocation(line: 113, column: 31, scope: !430)
!522 = !DILocation(line: 113, column: 35, scope: !430, atomGroup: 15, atomRank: 2)
!523 = !DILocation(line: 113, column: 5, scope: !430)
!524 = !DILocation(line: 113, column: 21, scope: !430, atomGroup: 15, atomRank: 1)
!525 = !DILocation(line: 114, column: 26, scope: !430)
!526 = !DILocation(line: 114, column: 32, scope: !430)
!527 = !DILocation(line: 114, column: 36, scope: !430, atomGroup: 16, atomRank: 2)
!528 = !DILocation(line: 114, column: 5, scope: !430)
!529 = !DILocation(line: 114, column: 22, scope: !430, atomGroup: 16, atomRank: 1)
!530 = !DILocation(line: 115, column: 26, scope: !430)
!531 = !DILocation(line: 115, column: 32, scope: !430)
!532 = !DILocation(line: 115, column: 36, scope: !430, atomGroup: 17, atomRank: 2)
!533 = !DILocation(line: 115, column: 5, scope: !430)
!534 = !DILocation(line: 115, column: 22, scope: !430, atomGroup: 17, atomRank: 1)
!535 = !DILocation(line: 116, column: 26, scope: !430)
!536 = !DILocation(line: 116, column: 32, scope: !430)
!537 = !DILocation(line: 116, column: 36, scope: !430, atomGroup: 18, atomRank: 2)
!538 = !DILocation(line: 116, column: 5, scope: !430)
!539 = !DILocation(line: 116, column: 22, scope: !430, atomGroup: 18, atomRank: 1)
!540 = !DILocation(line: 117, column: 26, scope: !430)
!541 = !DILocation(line: 117, column: 32, scope: !430)
!542 = !DILocation(line: 117, column: 36, scope: !430, atomGroup: 19, atomRank: 2)
!543 = !DILocation(line: 117, column: 5, scope: !430)
!544 = !DILocation(line: 117, column: 22, scope: !430, atomGroup: 19, atomRank: 1)
!545 = !DILocation(line: 118, column: 26, scope: !430)
!546 = !DILocation(line: 118, column: 32, scope: !430)
!547 = !DILocation(line: 118, column: 36, scope: !430, atomGroup: 20, atomRank: 2)
!548 = !DILocation(line: 118, column: 5, scope: !430)
!549 = !DILocation(line: 118, column: 22, scope: !430, atomGroup: 20, atomRank: 1)
!550 = !DILocation(line: 119, column: 26, scope: !430)
!551 = !DILocation(line: 119, column: 32, scope: !430)
!552 = !DILocation(line: 119, column: 36, scope: !430, atomGroup: 21, atomRank: 2)
!553 = !DILocation(line: 119, column: 5, scope: !430)
!554 = !DILocation(line: 119, column: 22, scope: !430, atomGroup: 21, atomRank: 1)
!555 = !DILocation(line: 120, column: 26, scope: !430)
!556 = !DILocation(line: 120, column: 32, scope: !430)
!557 = !DILocation(line: 120, column: 36, scope: !430, atomGroup: 22, atomRank: 2)
!558 = !DILocation(line: 120, column: 5, scope: !430)
!559 = !DILocation(line: 120, column: 22, scope: !430, atomGroup: 22, atomRank: 1)
!560 = !DILocation(line: 121, column: 25, scope: !430)
!561 = !DILocation(line: 121, column: 31, scope: !430)
!562 = !DILocation(line: 121, column: 35, scope: !430, atomGroup: 23, atomRank: 2)
!563 = !DILocation(line: 121, column: 5, scope: !430)
!564 = !DILocation(line: 121, column: 21, scope: !430, atomGroup: 23, atomRank: 1)
!565 = !DILocation(line: 122, column: 26, scope: !430)
!566 = !DILocation(line: 122, column: 32, scope: !430)
!567 = !DILocation(line: 122, column: 36, scope: !430, atomGroup: 24, atomRank: 2)
!568 = !DILocation(line: 122, column: 5, scope: !430)
!569 = !DILocation(line: 122, column: 22, scope: !430, atomGroup: 24, atomRank: 1)
!570 = !DILocation(line: 123, column: 26, scope: !430)
!571 = !DILocation(line: 123, column: 32, scope: !430)
!572 = !DILocation(line: 123, column: 36, scope: !430, atomGroup: 25, atomRank: 2)
!573 = !DILocation(line: 123, column: 5, scope: !430)
!574 = !DILocation(line: 123, column: 22, scope: !430, atomGroup: 25, atomRank: 1)
!575 = !DILocation(line: 124, column: 25, scope: !430)
!576 = !DILocation(line: 124, column: 31, scope: !430)
!577 = !DILocation(line: 124, column: 35, scope: !430, atomGroup: 26, atomRank: 2)
!578 = !DILocation(line: 124, column: 5, scope: !430)
!579 = !DILocation(line: 124, column: 21, scope: !430, atomGroup: 26, atomRank: 1)
!580 = !DILocation(line: 125, column: 25, scope: !430)
!581 = !DILocation(line: 125, column: 31, scope: !430)
!582 = !DILocation(line: 125, column: 35, scope: !430, atomGroup: 27, atomRank: 2)
!583 = !DILocation(line: 125, column: 5, scope: !430)
!584 = !DILocation(line: 125, column: 21, scope: !430, atomGroup: 27, atomRank: 1)
!585 = !DILocation(line: 126, column: 26, scope: !430)
!586 = !DILocation(line: 126, column: 32, scope: !430)
!587 = !DILocation(line: 126, column: 36, scope: !430, atomGroup: 28, atomRank: 2)
!588 = !DILocation(line: 126, column: 5, scope: !430)
!589 = !DILocation(line: 126, column: 22, scope: !430, atomGroup: 28, atomRank: 1)
!590 = !DILocation(line: 127, column: 26, scope: !430)
!591 = !DILocation(line: 127, column: 32, scope: !430)
!592 = !DILocation(line: 127, column: 36, scope: !430, atomGroup: 29, atomRank: 2)
!593 = !DILocation(line: 127, column: 5, scope: !430)
!594 = !DILocation(line: 127, column: 22, scope: !430, atomGroup: 29, atomRank: 1)
!595 = !DILocation(line: 128, column: 25, scope: !430)
!596 = !DILocation(line: 128, column: 31, scope: !430)
!597 = !DILocation(line: 128, column: 35, scope: !430, atomGroup: 30, atomRank: 2)
!598 = !DILocation(line: 128, column: 5, scope: !430)
!599 = !DILocation(line: 128, column: 21, scope: !430, atomGroup: 30, atomRank: 1)
!600 = !DILocation(line: 129, column: 25, scope: !430)
!601 = !DILocation(line: 129, column: 31, scope: !430)
!602 = !DILocation(line: 129, column: 35, scope: !430, atomGroup: 31, atomRank: 2)
!603 = !DILocation(line: 129, column: 5, scope: !430)
!604 = !DILocation(line: 129, column: 21, scope: !430, atomGroup: 31, atomRank: 1)
!605 = !DILocation(line: 130, column: 25, scope: !430)
!606 = !DILocation(line: 130, column: 31, scope: !430)
!607 = !DILocation(line: 130, column: 35, scope: !430, atomGroup: 32, atomRank: 2)
!608 = !DILocation(line: 130, column: 5, scope: !430)
!609 = !DILocation(line: 130, column: 21, scope: !430, atomGroup: 32, atomRank: 1)
!610 = !DILocation(line: 131, column: 26, scope: !430)
!611 = !DILocation(line: 131, column: 32, scope: !430)
!612 = !DILocation(line: 131, column: 36, scope: !430, atomGroup: 33, atomRank: 2)
!613 = !DILocation(line: 131, column: 5, scope: !430)
!614 = !DILocation(line: 131, column: 22, scope: !430, atomGroup: 33, atomRank: 1)
!615 = !DILocation(line: 132, column: 26, scope: !430)
!616 = !DILocation(line: 132, column: 32, scope: !430)
!617 = !DILocation(line: 132, column: 36, scope: !430, atomGroup: 34, atomRank: 2)
!618 = !DILocation(line: 132, column: 5, scope: !430)
!619 = !DILocation(line: 132, column: 22, scope: !430, atomGroup: 34, atomRank: 1)
!620 = !DILocation(line: 133, column: 25, scope: !430)
!621 = !DILocation(line: 133, column: 31, scope: !430)
!622 = !DILocation(line: 133, column: 35, scope: !430, atomGroup: 35, atomRank: 2)
!623 = !DILocation(line: 133, column: 5, scope: !430)
!624 = !DILocation(line: 133, column: 21, scope: !430, atomGroup: 35, atomRank: 1)
!625 = !DILocation(line: 134, column: 26, scope: !430)
!626 = !DILocation(line: 134, column: 32, scope: !430)
!627 = !DILocation(line: 134, column: 36, scope: !430, atomGroup: 36, atomRank: 2)
!628 = !DILocation(line: 134, column: 5, scope: !430)
!629 = !DILocation(line: 134, column: 22, scope: !430, atomGroup: 36, atomRank: 1)
!630 = !DILocation(line: 135, column: 26, scope: !430)
!631 = !DILocation(line: 135, column: 32, scope: !430)
!632 = !DILocation(line: 135, column: 36, scope: !430, atomGroup: 37, atomRank: 2)
!633 = !DILocation(line: 135, column: 5, scope: !430)
!634 = !DILocation(line: 135, column: 22, scope: !430, atomGroup: 37, atomRank: 1)
!635 = !DILocation(line: 136, column: 26, scope: !430)
!636 = !DILocation(line: 136, column: 32, scope: !430)
!637 = !DILocation(line: 136, column: 36, scope: !430, atomGroup: 38, atomRank: 2)
!638 = !DILocation(line: 136, column: 5, scope: !430)
!639 = !DILocation(line: 136, column: 22, scope: !430, atomGroup: 38, atomRank: 1)
!640 = !DILocation(line: 137, column: 5, scope: !430)
!641 = !DILocation(line: 137, column: 22, scope: !430, atomGroup: 39, atomRank: 1)
!642 = !DILocation(line: 138, column: 5, scope: !430)
!643 = !DILocation(line: 138, column: 21, scope: !430, atomGroup: 40, atomRank: 1)
!644 = !DILocation(line: 139, column: 5, scope: !430)
!645 = !DILocation(line: 139, column: 22, scope: !430, atomGroup: 41, atomRank: 1)
!646 = !DILocation(line: 140, column: 5, scope: !430)
!647 = !DILocation(line: 140, column: 22, scope: !430, atomGroup: 42, atomRank: 1)
!648 = !DILocation(line: 141, column: 5, scope: !430)
!649 = !DILocation(line: 141, column: 22, scope: !430, atomGroup: 43, atomRank: 1)
!650 = !DILocation(line: 142, column: 5, scope: !430)
!651 = !DILocation(line: 142, column: 22, scope: !430, atomGroup: 44, atomRank: 1)
!652 = !DILocation(line: 143, column: 5, scope: !430)
!653 = !DILocation(line: 143, column: 22, scope: !430, atomGroup: 45, atomRank: 1)
!654 = !DILocation(line: 144, column: 5, scope: !430)
!655 = !DILocation(line: 144, column: 22, scope: !430, atomGroup: 46, atomRank: 1)
!656 = !DILocation(line: 145, column: 5, scope: !430)
!657 = !DILocation(line: 145, column: 22, scope: !430, atomGroup: 47, atomRank: 1)
!658 = !DILocation(line: 146, column: 5, scope: !430)
!659 = !DILocation(line: 146, column: 22, scope: !430, atomGroup: 48, atomRank: 1)
!660 = !DILocation(line: 147, column: 69, scope: !430)
!661 = !DILocation(line: 147, column: 78, scope: !430)
!662 = !DILocation(line: 147, column: 87, scope: !430)
!663 = !DILocation(line: 147, column: 136, scope: !430)
!664 = !DILocation(line: 147, column: 83, scope: !430, atomGroup: 49, atomRank: 2)
!665 = !DILocation(line: 147, column: 14, scope: !430)
!666 = !DILocation(line: 147, column: 20, scope: !430, atomGroup: 49, atomRank: 1)
!667 = !DILocation(line: 148, column: 5, scope: !430, atomGroup: 144, atomRank: 1)
!668 = !DILocation(line: 149, column: 66, scope: !669)
!669 = distinct !DILexicalBlock(scope: !670, file: !104, line: 148, column: 31)
!670 = distinct !DILexicalBlock(scope: !430, file: !104, line: 148, column: 5)
!671 = !DILocation(line: 149, column: 75, scope: !669)
!672 = !DILocation(line: 149, column: 130, scope: !669)
!673 = !DILocation(line: 149, column: 86, scope: !669)
!674 = !DILocation(line: 149, column: 141, scope: !669)
!675 = !DILocation(line: 149, column: 82, scope: !669, atomGroup: 53, atomRank: 2)
!676 = !DILocation(line: 149, column: 13, scope: !669, atomGroup: 53, atomRank: 1)
!677 = distinct !DIAssignID()
!678 = !DILocation(line: 150, column: 35, scope: !669)
!679 = !DILocation(line: 150, column: 9, scope: !669)
!680 = !DILocation(line: 148, column: 19, scope: !670, atomGroup: 51, atomRank: 1)
!681 = !DILocation(line: 148, column: 5, scope: !430, atomGroup: 52, atomRank: 1)
!682 = distinct !{!682, !683, !684}
!683 = !DILocation(line: 148, column: 5, scope: !430)
!684 = !DILocation(line: 151, column: 5, scope: !430)
!685 = !DILocation(line: 152, column: 19, scope: !430)
!686 = !DILocation(line: 152, column: 28, scope: !430)
!687 = !DILocation(line: 152, column: 18, scope: !430)
!688 = !DILocation(line: 152, column: 71, scope: !430)
!689 = !DILocation(line: 152, column: 80, scope: !430)
!690 = !DILocation(line: 152, column: 129, scope: !430)
!691 = !DILocation(line: 152, column: 76, scope: !430)
!692 = !DILocation(line: 152, column: 38, scope: !430)
!693 = !DILocation(line: 152, column: 146, scope: !430)
!694 = !DILocation(line: 152, column: 137, scope: !430)
!695 = !DILocation(line: 152, column: 5, scope: !430)
!696 = !DILocation(line: 153, column: 17, scope: !430)
!697 = !DILocation(line: 153, column: 26, scope: !430)
!698 = !DILocation(line: 153, column: 16, scope: !430)
!699 = !DILocation(line: 153, column: 5, scope: !430)
!700 = !DILocation(line: 154, column: 22, scope: !430)
!701 = !DILocation(line: 154, column: 34, scope: !430, atomGroup: 56, atomRank: 2)
!702 = !DILocation(line: 154, column: 5, scope: !430)
!703 = !DILocation(line: 154, column: 14, scope: !430)
!704 = !DILocation(line: 154, column: 20, scope: !430, atomGroup: 56, atomRank: 1)
!705 = !DILocation(line: 155, column: 62, scope: !430)
!706 = !DILocation(line: 155, column: 71, scope: !430)
!707 = !DILocation(line: 155, column: 80, scope: !430)
!708 = !DILocation(line: 155, column: 129, scope: !430)
!709 = !DILocation(line: 155, column: 76, scope: !430, atomGroup: 57, atomRank: 2)
!710 = !DILocation(line: 155, column: 9, scope: !430, atomGroup: 57, atomRank: 1)
!711 = distinct !DIAssignID()
!712 = !DILocation(line: 155, column: 163, scope: !430)
!713 = !DILocation(line: 155, column: 137, scope: !430)
!714 = !DILocation(line: 156, column: 42, scope: !430)
!715 = !DILocation(line: 156, column: 51, scope: !430)
!716 = !DILocation(line: 156, column: 60, scope: !430)
!717 = !DILocation(line: 156, column: 109, scope: !430)
!718 = !DILocation(line: 156, column: 56, scope: !430)
!719 = !DILocation(line: 156, column: 18, scope: !430)
!720 = !DILocation(line: 156, column: 117, scope: !430)
!721 = !DILocation(line: 156, column: 5, scope: !430)
!722 = !DILocation(line: 157, column: 5, scope: !430)
!723 = !DILocation(line: 158, column: 45, scope: !430)
!724 = !DILocation(line: 158, column: 54, scope: !430)
!725 = !DILocation(line: 158, column: 63, scope: !430)
!726 = !DILocation(line: 158, column: 113, scope: !430)
!727 = !DILocation(line: 158, column: 59, scope: !430, atomGroup: 58, atomRank: 2)
!728 = !DILocation(line: 158, column: 14, scope: !430)
!729 = !DILocation(line: 158, column: 19, scope: !430, atomGroup: 58, atomRank: 1)
!730 = !DILocation(line: 160, column: 23, scope: !731)
!731 = distinct !DILexicalBlock(scope: !732, file: !104, line: 159, column: 29)
!732 = distinct !DILexicalBlock(scope: !430, file: !104, line: 159, column: 5)
!733 = !DILocation(line: 160, column: 32, scope: !731)
!734 = !DILocation(line: 160, column: 22, scope: !731)
!735 = !DILocation(line: 160, column: 49, scope: !731)
!736 = !DILocation(line: 160, column: 40, scope: !731)
!737 = !DILocation(line: 160, column: 9, scope: !731)
!738 = !DILocation(line: 161, column: 27, scope: !731)
!739 = !DILocation(line: 161, column: 36, scope: !731)
!740 = !DILocation(line: 161, column: 26, scope: !731)
!741 = !DILocation(line: 161, column: 9, scope: !731)
!742 = !DILocation(line: 163, column: 5, scope: !430)
!743 = !DILocation(line: 163, column: 14, scope: !430)
!744 = !DILocation(line: 163, column: 24, scope: !430, atomGroup: 64, atomRank: 1)
!745 = !DILocation(line: 164, column: 5, scope: !430)
!746 = !DILocation(line: 164, column: 14, scope: !430)
!747 = !DILocation(line: 164, column: 24, scope: !430, atomGroup: 65, atomRank: 1)
!748 = !DILocation(line: 165, column: 1, scope: !430)
!749 = !DILocation(line: 165, column: 1, scope: !430, atomGroup: 66, atomRank: 1)
!750 = !DISubprogram(name: "Heap_Alloc", scope: !90, file: !90, line: 90, type: !751, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!751 = !DISubroutineType(types: !752)
!752 = !{!419, !24, !75, !24, !24}
!753 = !DISubprogram(name: "File_LoadSync", scope: !90, file: !90, line: 89, type: !754, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!754 = !DISubroutineType(types: !755)
!755 = !{!419, !24, !419, !24}
!756 = !DISubprogram(name: "Sprite_Unpack", scope: !90, file: !90, line: 92, type: !757, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!757 = !DISubroutineType(types: !758)
!758 = !{!419, !419, !419, !759}
!759 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !24, size: 64)
!760 = !DISubprogram(name: "Res_RelocateOffsets", scope: !90, file: !90, line: 94, type: !761, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!761 = !DISubroutineType(types: !762)
!762 = !{null, !419, !419, !419}
!763 = !DISubprogram(name: "Flash_Create", scope: !90, file: !90, line: 99, type: !764, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!764 = !DISubroutineType(types: !765)
!765 = !{null, !766, !419, !419}
!766 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 64)
!767 = !DISubprogram(name: "Flash_Play", scope: !90, file: !90, line: 103, type: !768, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!768 = !DISubroutineType(types: !769)
!769 = !{null, !766, !24}
!770 = !DISubprogram(name: "Rand_Libc", scope: !20, file: !20, line: 27, type: !771, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!771 = !DISubroutineType(types: !772)
!772 = !{!24}
!773 = !DISubprogram(name: "IconWin_Init", scope: !90, file: !90, line: 121, type: !774, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!774 = !DISubroutineType(types: !775)
!775 = !{null, !419, !419}
!776 = !DISubprogram(name: "IconWin_Open", scope: !90, file: !90, line: 122, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!777 = !DISubprogram(name: "TextBox_Init", scope: !20, file: !20, line: 28, type: !778, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!778 = !DISubroutineType(types: !779)
!779 = !{null, !780, !419, !75}
!780 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !209, size: 64)
!781 = !DISubprogram(name: "TextBox_SetUnk50", scope: !20, file: !20, line: 29, type: !782, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!782 = !DISubroutineType(types: !783)
!783 = !{null, !780, !24}
!784 = distinct !DISubprogram(name: "UbzSel_Term", scope: !104, file: !104, line: 168, type: !243, scopeLine: 168, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !785, keyInstructions: true)
!785 = !{!786}
!786 = !DILocalVariable(name: "i", scope: !784, file: !104, line: 169, type: !24)
!787 = !DILocation(line: 171, column: 5, scope: !784)
!788 = !DILocation(line: 0, scope: !784)
!789 = !DILocation(line: 173, column: 24, scope: !790)
!790 = distinct !DILexicalBlock(scope: !791, file: !104, line: 172, column: 29)
!791 = distinct !DILexicalBlock(scope: !784, file: !104, line: 172, column: 5)
!792 = !DILocation(line: 173, column: 33, scope: !790)
!793 = !DILocation(line: 173, column: 23, scope: !790)
!794 = !DILocation(line: 173, column: 9, scope: !790)
!795 = !DILocation(line: 175, column: 9, scope: !796)
!796 = distinct !DILexicalBlock(scope: !784, file: !104, line: 175, column: 9)
!797 = !DILocation(line: 175, column: 18, scope: !796)
!798 = !DILocation(line: 175, column: 22, scope: !796, atomGroup: 6, atomRank: 2)
!799 = !DILocation(line: 175, column: 22, scope: !796, atomGroup: 6, atomRank: 1)
!800 = !DILocation(line: 176, column: 19, scope: !801)
!801 = distinct !DILexicalBlock(scope: !796, file: !104, line: 175, column: 28)
!802 = !DILocation(line: 176, column: 9, scope: !801)
!803 = !DILocation(line: 177, column: 9, scope: !801)
!804 = !DILocation(line: 177, column: 18, scope: !801)
!805 = !DILocation(line: 177, column: 22, scope: !801, atomGroup: 7, atomRank: 1)
!806 = !DILocation(line: 179, column: 9, scope: !807)
!807 = distinct !DILexicalBlock(scope: !784, file: !104, line: 179, column: 9)
!808 = !DILocation(line: 178, column: 5, scope: !801)
!809 = !DILocation(line: 179, column: 18, scope: !807)
!810 = !DILocation(line: 179, column: 23, scope: !807, atomGroup: 8, atomRank: 2)
!811 = !DILocation(line: 179, column: 23, scope: !807, atomGroup: 8, atomRank: 1)
!812 = !DILocation(line: 180, column: 19, scope: !813)
!813 = distinct !DILexicalBlock(scope: !807, file: !104, line: 179, column: 29)
!814 = !DILocation(line: 180, column: 9, scope: !813)
!815 = !DILocation(line: 181, column: 9, scope: !813)
!816 = !DILocation(line: 181, column: 23, scope: !813, atomGroup: 9, atomRank: 1)
!817 = !DILocation(line: 183, column: 9, scope: !818)
!818 = distinct !DILexicalBlock(scope: !784, file: !104, line: 183, column: 9)
!819 = !DILocation(line: 182, column: 5, scope: !813)
!820 = !DILocation(line: 183, column: 17, scope: !818, atomGroup: 10, atomRank: 2)
!821 = !DILocation(line: 183, column: 17, scope: !818, atomGroup: 10, atomRank: 1)
!822 = !DILocation(line: 184, column: 19, scope: !823)
!823 = distinct !DILexicalBlock(scope: !818, file: !104, line: 183, column: 23)
!824 = !DILocation(line: 184, column: 9, scope: !823)
!825 = !DILocation(line: 185, column: 17, scope: !823, atomGroup: 11, atomRank: 1)
!826 = !DILocation(line: 186, column: 5, scope: !823)
!827 = !DILocation(line: 187, column: 1, scope: !784, atomGroup: 12, atomRank: 1)
!828 = !DISubprogram(name: "IconWin_Term", scope: !90, file: !90, line: 125, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!829 = !DISubprogram(name: "Flash_Destroy", scope: !90, file: !90, line: 100, type: !830, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!830 = !DISubroutineType(types: !831)
!831 = !{null, !766}
!832 = !DISubprogram(name: "Heap_Free", scope: !90, file: !90, line: 91, type: !833, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!833 = !DISubroutineType(types: !834)
!834 = !{null, !419}
!835 = distinct !DISubprogram(name: "UbzSel_Draw", scope: !104, file: !104, line: 190, type: !243, scopeLine: 190, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !836, keyInstructions: true)
!836 = !{!837, !843, !852, !856, !858, !859, !862}
!837 = !DILocalVariable(name: "ref", scope: !835, file: !104, line: 191, type: !838)
!838 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !90, line: 35, baseType: !839)
!839 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !90, line: 32, size: 64, elements: !840)
!840 = !{!841, !842}
!841 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !839, file: !90, line: 33, baseType: !24, size: 32)
!842 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !839, file: !90, line: 34, baseType: !24, size: 32, offset: 32)
!843 = !DILocalVariable(name: "uv", scope: !835, file: !104, line: 192, type: !844)
!844 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !90, line: 44, baseType: !845)
!845 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !90, line: 38, size: 160, elements: !846)
!846 = !{!847, !848, !849, !850, !851}
!847 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !845, file: !90, line: 39, baseType: !24, size: 32)
!848 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !845, file: !90, line: 40, baseType: !24, size: 32, offset: 32)
!849 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !845, file: !90, line: 41, baseType: !24, size: 32, offset: 64)
!850 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !845, file: !90, line: 42, baseType: !24, size: 32, offset: 96)
!851 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !845, file: !90, line: 43, baseType: !24, size: 32, offset: 128)
!852 = !DILocalVariable(name: "name", scope: !835, file: !104, line: 193, type: !853)
!853 = !DICompositeType(tag: DW_TAG_array_type, baseType: !106, size: 512, elements: !854)
!854 = !{!855}
!855 = !DISubrange(count: 64)
!856 = !DILocalVariable(name: "flash", scope: !835, file: !104, line: 194, type: !857)
!857 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 32)
!858 = !DILocalVariable(name: "i", scope: !835, file: !104, line: 195, type: !24)
!859 = !DILocalVariable(name: "res", scope: !860, file: !104, line: 221, type: !88)
!860 = distinct !DILexicalBlock(scope: !861, file: !104, line: 220, column: 29)
!861 = distinct !DILexicalBlock(scope: !835, file: !104, line: 220, column: 5)
!862 = !DILocalVariable(name: "chara", scope: !860, file: !104, line: 222, type: !24)
!863 = distinct !DIAssignID()
!864 = !DILocation(line: 0, scope: !835)
!865 = distinct !DIAssignID()
!866 = distinct !DIAssignID()
!867 = !DILocation(line: 191, column: 5, scope: !835)
!868 = !DILocation(line: 192, column: 5, scope: !835)
!869 = !DILocation(line: 193, column: 5, scope: !835)
!870 = !DILocation(line: 197, column: 24, scope: !835)
!871 = !DILocation(line: 197, column: 33, scope: !835)
!872 = !DILocation(line: 197, column: 5, scope: !835)
!873 = !DILocation(line: 198, column: 14, scope: !835)
!874 = !DILocation(line: 198, column: 23, scope: !835)
!875 = !DILocation(line: 199, column: 21, scope: !835)
!876 = !DILocation(line: 199, column: 5, scope: !835)
!877 = !DILocation(line: 200, column: 35, scope: !835)
!878 = !DILocation(line: 200, column: 44, scope: !835)
!879 = !DILocation(line: 200, column: 34, scope: !835)
!880 = !DILocation(line: 200, column: 5, scope: !835)
!881 = !DILocation(line: 201, column: 5, scope: !835)
!882 = !DILocation(line: 202, column: 34, scope: !835)
!883 = !DILocation(line: 202, column: 43, scope: !835)
!884 = !DILocation(line: 202, column: 33, scope: !835)
!885 = !DILocation(line: 202, column: 5, scope: !835)
!886 = !DILocation(line: 203, column: 5, scope: !835, atomGroup: 164, atomRank: 1)
!887 = !DILocation(line: 204, column: 48, scope: !888)
!888 = distinct !DILexicalBlock(scope: !889, file: !104, line: 203, column: 29)
!889 = distinct !DILexicalBlock(scope: !835, file: !104, line: 203, column: 5)
!890 = !DILocation(line: 204, column: 9, scope: !888)
!891 = !DILocation(line: 205, column: 9, scope: !888)
!892 = !DILocation(line: 206, column: 49, scope: !888)
!893 = !DILocation(line: 206, column: 59, scope: !888)
!894 = !DILocation(line: 206, column: 68, scope: !888)
!895 = !DILocation(line: 206, column: 58, scope: !888)
!896 = !DILocation(line: 206, column: 9, scope: !888)
!897 = !DILocation(line: 207, column: 17, scope: !888)
!898 = !DILocation(line: 207, column: 38, scope: !888)
!899 = !DILocation(line: 207, column: 43, scope: !888, atomGroup: 5, atomRank: 2)
!900 = !DILocation(line: 207, column: 15, scope: !888, atomGroup: 5, atomRank: 1)
!901 = distinct !DIAssignID()
!902 = !DILocation(line: 208, column: 15, scope: !888, atomGroup: 6, atomRank: 1)
!903 = distinct !DIAssignID()
!904 = !DILocation(line: 209, column: 23, scope: !888, atomGroup: 7, atomRank: 2)
!905 = !DILocation(line: 209, column: 15, scope: !888, atomGroup: 7, atomRank: 1)
!906 = distinct !DIAssignID()
!907 = !DILocation(line: 210, column: 15, scope: !888, atomGroup: 8, atomRank: 1)
!908 = distinct !DIAssignID()
!909 = !DILocation(line: 211, column: 9, scope: !888)
!910 = !DILocation(line: 212, column: 9, scope: !888)
!911 = !DILocation(line: 203, column: 19, scope: !889, atomGroup: 3, atomRank: 1)
!912 = !DILocation(line: 203, column: 5, scope: !835, atomGroup: 4, atomRank: 1)
!913 = distinct !{!913, !914, !915}
!914 = !DILocation(line: 203, column: 5, scope: !835)
!915 = !DILocation(line: 213, column: 5, scope: !835)
!916 = !DILocation(line: 214, column: 11, scope: !835, atomGroup: 11, atomRank: 1)
!917 = distinct !DIAssignID()
!918 = !DILocation(line: 215, column: 11, scope: !835, atomGroup: 12, atomRank: 1)
!919 = distinct !DIAssignID()
!920 = !DILocation(line: 216, column: 11, scope: !835, atomGroup: 13, atomRank: 1)
!921 = distinct !DIAssignID()
!922 = !DILocation(line: 217, column: 11, scope: !835, atomGroup: 14, atomRank: 1)
!923 = distinct !DIAssignID()
!924 = !DILocation(line: 218, column: 5, scope: !835)
!925 = !DILocation(line: 219, column: 5, scope: !835)
!926 = !DILocation(line: 222, column: 21, scope: !860)
!927 = !DILocation(line: 222, column: 30, scope: !860)
!928 = !DILocation(line: 222, column: 43, scope: !860)
!929 = !DILocation(line: 222, column: 59, scope: !860)
!930 = !DILocation(line: 222, column: 50, scope: !860)
!931 = !DILocation(line: 222, column: 34, scope: !860)
!932 = !DILocation(line: 222, column: 70, scope: !860)
!933 = !DILocation(line: 222, column: 78, scope: !860, atomGroup: 18, atomRank: 2)
!934 = !DILocation(line: 0, scope: !860)
!935 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 19, atomRank: 2)
!936 = distinct !DILexicalBlock(scope: !860, file: !104, line: 224, column: 13)
!937 = !DILocation(line: 0, scope: !936)
!938 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 19, atomRank: 1)
!939 = !DILocation(line: 229, column: 47, scope: !860)
!940 = !DILocation(line: 229, column: 9, scope: !860)
!941 = !DILocation(line: 229, column: 37, scope: !860, atomGroup: 22, atomRank: 1)
!942 = !DILocation(line: 222, column: 78, scope: !860, atomGroup: 168, atomRank: 2)
!943 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 169, atomRank: 2)
!944 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 169, atomRank: 1)
!945 = !DILocation(line: 229, column: 37, scope: !860, atomGroup: 172, atomRank: 1)
!946 = !DILocation(line: 222, column: 78, scope: !860, atomGroup: 176, atomRank: 2)
!947 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 177, atomRank: 2)
!948 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 177, atomRank: 1)
!949 = !DILocation(line: 229, column: 37, scope: !860, atomGroup: 180, atomRank: 1)
!950 = !DILocation(line: 222, column: 78, scope: !860, atomGroup: 184, atomRank: 2)
!951 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 185, atomRank: 2)
!952 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 185, atomRank: 1)
!953 = !DILocation(line: 229, column: 37, scope: !860, atomGroup: 188, atomRank: 1)
!954 = !DILocation(line: 222, column: 78, scope: !860, atomGroup: 192, atomRank: 2)
!955 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 193, atomRank: 2)
!956 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 193, atomRank: 1)
!957 = !DILocation(line: 229, column: 37, scope: !860, atomGroup: 196, atomRank: 1)
!958 = !DILocation(line: 222, column: 78, scope: !860, atomGroup: 200, atomRank: 2)
!959 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 201, atomRank: 2)
!960 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 201, atomRank: 1)
!961 = !DILocation(line: 229, column: 37, scope: !860, atomGroup: 204, atomRank: 1)
!962 = !DILocation(line: 222, column: 78, scope: !860, atomGroup: 208, atomRank: 2)
!963 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 209, atomRank: 2)
!964 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 209, atomRank: 1)
!965 = !DILocation(line: 229, column: 37, scope: !860, atomGroup: 212, atomRank: 1)
!966 = !DILocation(line: 222, column: 78, scope: !860, atomGroup: 216, atomRank: 2)
!967 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 217, atomRank: 2)
!968 = !DILocation(line: 224, column: 19, scope: !936, atomGroup: 217, atomRank: 1)
!969 = !DILocation(line: 229, column: 37, scope: !860, atomGroup: 220, atomRank: 1)
!970 = !DILocation(line: 231, column: 13, scope: !835)
!971 = !DILocation(line: 231, column: 31, scope: !835)
!972 = !DILocation(line: 231, column: 40, scope: !835)
!973 = !DILocation(line: 231, column: 51, scope: !835)
!974 = !DILocation(line: 231, column: 56, scope: !835, atomGroup: 25, atomRank: 2)
!975 = !DILocation(line: 231, column: 11, scope: !835, atomGroup: 25, atomRank: 1)
!976 = distinct !DIAssignID()
!977 = !DILocation(line: 232, column: 11, scope: !835, atomGroup: 26, atomRank: 1)
!978 = distinct !DIAssignID()
!979 = !DILocation(line: 233, column: 19, scope: !835, atomGroup: 27, atomRank: 2)
!980 = !DILocation(line: 233, column: 11, scope: !835, atomGroup: 27, atomRank: 1)
!981 = distinct !DIAssignID()
!982 = !DILocation(line: 234, column: 11, scope: !835, atomGroup: 28, atomRank: 1)
!983 = distinct !DIAssignID()
!984 = !DILocation(line: 235, column: 5, scope: !835)
!985 = !DILocation(line: 236, column: 5, scope: !835)
!986 = !DILocation(line: 237, column: 47, scope: !835)
!987 = !DILocation(line: 237, column: 65, scope: !835)
!988 = !DILocation(line: 237, column: 74, scope: !835)
!989 = !DILocation(line: 237, column: 85, scope: !835)
!990 = !DILocation(line: 237, column: 5, scope: !835)
!991 = !DILocation(line: 238, column: 47, scope: !835)
!992 = !DILocation(line: 238, column: 65, scope: !835)
!993 = !DILocation(line: 238, column: 74, scope: !835)
!994 = !DILocation(line: 238, column: 5, scope: !835)
!995 = !DILocation(line: 239, column: 47, scope: !835)
!996 = !DILocation(line: 239, column: 65, scope: !835)
!997 = !DILocation(line: 239, column: 74, scope: !835)
!998 = !DILocation(line: 239, column: 5, scope: !835)
!999 = !DILocation(line: 240, column: 11, scope: !835, atomGroup: 29, atomRank: 1)
!1000 = distinct !DIAssignID()
!1001 = !DILocation(line: 241, column: 11, scope: !835, atomGroup: 30, atomRank: 1)
!1002 = distinct !DIAssignID()
!1003 = !DILocation(line: 242, column: 11, scope: !835, atomGroup: 31, atomRank: 1)
!1004 = distinct !DIAssignID()
!1005 = !DILocation(line: 243, column: 11, scope: !835, atomGroup: 32, atomRank: 1)
!1006 = distinct !DIAssignID()
!1007 = !DILocation(line: 244, column: 5, scope: !835)
!1008 = !DILocation(line: 245, column: 5, scope: !835)
!1009 = !DILocation(line: 246, column: 48, scope: !835)
!1010 = !DILocation(line: 246, column: 66, scope: !835)
!1011 = !DILocation(line: 246, column: 75, scope: !835)
!1012 = !DILocation(line: 246, column: 86, scope: !835)
!1013 = !DILocation(line: 246, column: 92, scope: !835)
!1014 = !DILocation(line: 246, column: 5, scope: !835)
!1015 = !DILocation(line: 248, column: 21, scope: !1016)
!1016 = distinct !DILexicalBlock(scope: !1017, file: !104, line: 247, column: 29)
!1017 = distinct !DILexicalBlock(scope: !835, file: !104, line: 247, column: 5)
!1018 = !DILocation(line: 248, column: 30, scope: !1016)
!1019 = !DILocation(line: 248, column: 20, scope: !1016)
!1020 = !DILocation(line: 248, column: 9, scope: !1016)
!1021 = !DILocation(line: 250, column: 5, scope: !835)
!1022 = !DILocation(line: 251, column: 1, scope: !835)
!1023 = !DILocation(line: 251, column: 1, scope: !835, atomGroup: 38, atomRank: 1)
!1024 = !DISubprogram(name: "Sprite_DrawPicture", scope: !90, file: !90, line: 93, type: !1025, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1025 = !DISubroutineType(types: !1026)
!1026 = !{null, !419, !24, !24, !24}
!1027 = !DISubprogram(name: "Flash_FindLabel", scope: !90, file: !90, line: 105, type: !1028, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1028 = !DISubroutineType(types: !1029)
!1029 = !{null, !766, !1030, !1030, !1031}
!1030 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 64)
!1031 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !838, size: 64)
!1032 = !DISubprogram(name: "FlashAnim_Blink", scope: !90, file: !90, line: 110, type: !1033, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1033 = !DISubroutineType(types: !1034)
!1034 = !{null, !766, !1031, !759, !24}
!1035 = !DISubprogram(name: "FlashAnim_Talk", scope: !90, file: !90, line: 111, type: !1033, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1036 = !DISubprogram(name: "sprintf", scope: !90, file: !90, line: 87, type: !1037, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1037 = !DISubroutineType(types: !1038)
!1038 = !{!24, !1030, !1039, null}
!1039 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1040, size: 64)
!1040 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !106)
!1041 = !DISubprogram(name: "TextBox_AttachLine", scope: !20, file: !20, line: 31, type: !1042, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1042 = !DISubroutineType(types: !1043)
!1043 = !{null, !766, !1031, !24, !24, !24, !780}
!1044 = !DISubprogram(name: "Flash_ClipSetUv", scope: !90, file: !90, line: 108, type: !1045, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1045 = !DISubroutineType(types: !1046)
!1046 = !{null, !766, !1031, !1047}
!1047 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !844, size: 64)
!1048 = !DISubprogram(name: "Num_Draw", scope: !20, file: !20, line: 32, type: !1049, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1049 = !DISubroutineType(types: !1050)
!1050 = !{null, !766, !1030, !24, !24, !24, !24, !24, !24}
!1051 = !DISubprogram(name: "Flash_Draw", scope: !90, file: !90, line: 102, type: !830, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1052 = !DISubprogram(name: "IconWin_Draw", scope: !90, file: !90, line: 124, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1053 = distinct !DISubprogram(name: "UbzSel_Update", scope: !104, file: !104, line: 254, type: !243, scopeLine: 254, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1054, keyInstructions: true)
!1054 = !{!1055}
!1055 = !DILocalVariable(name: "i", scope: !1053, file: !104, line: 255, type: !24)
!1056 = !DILocation(line: 257, column: 9, scope: !1057)
!1057 = distinct !DILexicalBlock(scope: !1053, file: !104, line: 257, column: 9)
!1058 = !DILocation(line: 257, column: 20, scope: !1057)
!1059 = !DILocation(line: 257, column: 26, scope: !1057)
!1060 = !DILocation(line: 257, column: 26, scope: !1057, atomGroup: 1, atomRank: 2)
!1061 = !DILocation(line: 257, column: 26, scope: !1057, atomGroup: 1, atomRank: 1)
!1062 = !DILocation(line: 260, column: 9, scope: !1063)
!1063 = distinct !DILexicalBlock(scope: !1053, file: !104, line: 260, column: 9)
!1064 = !DILocation(line: 260, column: 18, scope: !1063)
!1065 = !DILocation(line: 260, column: 24, scope: !1063, atomGroup: 3, atomRank: 2)
!1066 = !DILocation(line: 260, column: 24, scope: !1063, atomGroup: 3, atomRank: 1)
!1067 = !DILocation(line: 261, column: 23, scope: !1068, atomGroup: 4, atomRank: 2)
!1068 = distinct !DILexicalBlock(scope: !1063, file: !104, line: 260, column: 29)
!1069 = !DILocation(line: 261, column: 23, scope: !1068, atomGroup: 4, atomRank: 1)
!1070 = !DILocation(line: 264, column: 24, scope: !1071)
!1071 = distinct !DILexicalBlock(scope: !1072, file: !104, line: 263, column: 29)
!1072 = distinct !DILexicalBlock(scope: !1053, file: !104, line: 263, column: 5)
!1073 = !DILocation(line: 262, column: 5, scope: !1068)
!1074 = !DILocation(line: 0, scope: !1053)
!1075 = !DILocation(line: 264, column: 33, scope: !1071)
!1076 = !DILocation(line: 264, column: 23, scope: !1071)
!1077 = !DILocation(line: 264, column: 9, scope: !1071)
!1078 = !DILocation(line: 266, column: 1, scope: !1053, atomGroup: 10, atomRank: 1)
!1079 = !DISubprogram(name: "Flash_Advance", scope: !90, file: !90, line: 101, type: !830, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1080 = distinct !DISubprogram(name: "UbzSel_UpdateVoice", scope: !104, file: !104, line: 269, type: !243, scopeLine: 269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1081 = !DILocation(line: 270, column: 9, scope: !1082)
!1082 = distinct !DILexicalBlock(scope: !1080, file: !104, line: 270, column: 9)
!1083 = !DILocation(line: 270, column: 20, scope: !1082)
!1084 = !DILocation(line: 270, column: 26, scope: !1082)
!1085 = !DILocation(line: 270, column: 26, scope: !1082, atomGroup: 1, atomRank: 2)
!1086 = !DILocation(line: 270, column: 26, scope: !1082, atomGroup: 1, atomRank: 1)
!1087 = !DILocation(line: 273, column: 10, scope: !1088)
!1088 = distinct !DILexicalBlock(scope: !1080, file: !104, line: 273, column: 9)
!1089 = !DILocation(line: 273, column: 19, scope: !1088)
!1090 = !DILocation(line: 273, column: 10, scope: !1088, atomGroup: 3, atomRank: 2)
!1091 = !DILocation(line: 273, column: 9, scope: !1088, atomGroup: 3, atomRank: 1)
!1092 = !DILocation(line: 274, column: 22, scope: !1093)
!1093 = distinct !DILexicalBlock(scope: !1094, file: !104, line: 274, column: 13)
!1094 = distinct !DILexicalBlock(scope: !1088, file: !104, line: 273, column: 30)
!1095 = !DILocation(line: 274, column: 31, scope: !1093, atomGroup: 4, atomRank: 2)
!1096 = !DILocation(line: 274, column: 31, scope: !1093, atomGroup: 4, atomRank: 1)
!1097 = !DILocation(line: 277, column: 22, scope: !1098)
!1098 = distinct !DILexicalBlock(scope: !1094, file: !104, line: 277, column: 13)
!1099 = !DILocation(line: 277, column: 32, scope: !1098, atomGroup: 6, atomRank: 2)
!1100 = !DILocation(line: 277, column: 38, scope: !1098, atomGroup: 6, atomRank: 1)
!1101 = !DILocation(line: 277, column: 41, scope: !1098)
!1102 = !DILocation(line: 277, column: 58, scope: !1098, atomGroup: 7, atomRank: 2)
!1103 = !DILocation(line: 287, column: 13, scope: !1080)
!1104 = !DILocation(line: 277, column: 63, scope: !1098, atomGroup: 7, atomRank: 1)
!1105 = !DILocation(line: 277, column: 75, scope: !1098)
!1106 = !DILocation(line: 277, column: 96, scope: !1098)
!1107 = !DILocation(line: 277, column: 84, scope: !1098, atomGroup: 8, atomRank: 2)
!1108 = !DILocation(line: 277, column: 63, scope: !1098, atomGroup: 8, atomRank: 1)
!1109 = !DILocation(line: 278, column: 25, scope: !1110)
!1110 = distinct !DILexicalBlock(scope: !1111, file: !104, line: 278, column: 17)
!1111 = distinct !DILexicalBlock(scope: !1098, file: !104, line: 277, column: 107)
!1112 = !DILocation(line: 278, column: 37, scope: !1110)
!1113 = !DILocation(line: 278, column: 37, scope: !1110, atomGroup: 9, atomRank: 2)
!1114 = !DILocation(line: 278, column: 37, scope: !1110, atomGroup: 9, atomRank: 1)
!1115 = !DILocation(line: 279, column: 17, scope: !1116)
!1116 = distinct !DILexicalBlock(scope: !1110, file: !104, line: 278, column: 46)
!1117 = !DILocation(line: 280, column: 17, scope: !1116)
!1118 = !DILocation(line: 280, column: 26, scope: !1116)
!1119 = !DILocation(line: 280, column: 36, scope: !1116, atomGroup: 10, atomRank: 1)
!1120 = !DILocation(line: 281, column: 13, scope: !1116)
!1121 = !DILocation(line: 285, column: 28, scope: !1122, atomGroup: 12, atomRank: 1)
!1122 = distinct !DILexicalBlock(scope: !1088, file: !104, line: 284, column: 12)
!1123 = !DILocation(line: 287, column: 22, scope: !1080)
!1124 = !DILocation(line: 287, column: 22, scope: !1080, atomGroup: 13, atomRank: 2)
!1125 = !DILocation(line: 287, column: 5, scope: !1080, atomGroup: 13, atomRank: 1)
!1126 = !DILocation(line: 293, column: 9, scope: !1127, atomGroup: 17, atomRank: 1)
!1127 = distinct !DILexicalBlock(scope: !1080, file: !104, line: 287, column: 32)
!1128 = !DILocation(line: 0, scope: !1127)
!1129 = !DILocation(line: 295, column: 5, scope: !1080)
!1130 = !DILocation(line: 295, column: 14, scope: !1080)
!1131 = !DILocation(line: 295, column: 23, scope: !1080, atomGroup: 18, atomRank: 1)
!1132 = !DILocation(line: 296, column: 28, scope: !1080)
!1133 = !DILocation(line: 296, column: 37, scope: !1080)
!1134 = !DILocation(line: 296, column: 65, scope: !1080)
!1135 = !DILocation(line: 296, column: 5, scope: !1080)
!1136 = !DILocation(line: 297, column: 26, scope: !1080)
!1137 = !DILocation(line: 297, column: 35, scope: !1080)
!1138 = !DILocation(line: 297, column: 35, scope: !1080, atomGroup: 19, atomRank: 2)
!1139 = !DILocation(line: 297, column: 14, scope: !1080)
!1140 = !DILocation(line: 297, column: 24, scope: !1080, atomGroup: 19, atomRank: 1)
!1141 = !DILocation(line: 298, column: 1, scope: !1080)
!1142 = !DILocation(line: 298, column: 1, scope: !1080, atomGroup: 20, atomRank: 1)
!1143 = !DISubprogram(name: "Voice_GetStat", scope: !90, file: !90, line: 126, type: !1144, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1144 = !DISubroutineType(types: !1145)
!1145 = !{!24, !24}
!1146 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !90, file: !90, line: 127, type: !1147, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1147 = !DISubroutineType(types: !1148)
!1148 = !{null, !419, !24, !24}
!1149 = distinct !DISubprogram(name: "UbzSel_Input", scope: !104, file: !104, line: 301, type: !1150, scopeLine: 301, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1152, keyInstructions: true)
!1150 = !DISubroutineType(types: !1151)
!1151 = !{null, !759}
!1152 = !{!1153, !1154, !1155, !1156, !1157, !1158}
!1153 = !DILocalVariable(name: "result", arg: 1, scope: !1149, file: !104, line: 301, type: !759)
!1154 = !DILocalVariable(name: "name", scope: !1149, file: !104, line: 302, type: !853)
!1155 = !DILocalVariable(name: "up", scope: !1149, file: !104, line: 303, type: !24)
!1156 = !DILocalVariable(name: "ok", scope: !1149, file: !104, line: 304, type: !24)
!1157 = !DILocalVariable(name: "cancel", scope: !1149, file: !104, line: 305, type: !24)
!1158 = !DILocalVariable(name: "down", scope: !1149, file: !104, line: 306, type: !24)
!1159 = distinct !DIAssignID()
!1160 = !DILocalVariable(name: "ref", scope: !1161, file: !104, line: 373, type: !838)
!1161 = distinct !DISubprogram(name: "UbzSel_ClipGoto", scope: !104, file: !104, line: 372, type: !1162, scopeLine: 372, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1164, keyInstructions: true)
!1162 = !DISubroutineType(types: !1163)
!1163 = !{null, !24, !24, !1030}
!1164 = !{!1165, !1166, !1167, !1160, !1168, !1169}
!1165 = !DILocalVariable(name: "movie", arg: 1, scope: !1161, file: !104, line: 372, type: !24)
!1166 = !DILocalVariable(name: "step", arg: 2, scope: !1161, file: !104, line: 372, type: !24)
!1167 = !DILocalVariable(name: "label", arg: 3, scope: !1161, file: !104, line: 372, type: !1030)
!1168 = !DILocalVariable(name: "name", scope: !1161, file: !104, line: 374, type: !853)
!1169 = !DILocalVariable(name: "flash", scope: !1161, file: !104, line: 375, type: !857)
!1170 = !DILocation(line: 0, scope: !1161, inlinedAt: !1171)
!1171 = distinct !DILocation(line: 361, column: 17, scope: !1172)
!1172 = distinct !DILexicalBlock(scope: !1173, file: !104, line: 359, column: 32)
!1173 = distinct !DILexicalBlock(scope: !1174, file: !104, line: 359, column: 24)
!1174 = distinct !DILexicalBlock(scope: !1175, file: !104, line: 353, column: 17)
!1175 = distinct !DILexicalBlock(scope: !1176, file: !104, line: 313, column: 32)
!1176 = distinct !DILexicalBlock(scope: !1177, file: !104, line: 308, column: 38)
!1177 = distinct !DILexicalBlock(scope: !1149, file: !104, line: 308, column: 9)
!1178 = distinct !DIAssignID()
!1179 = distinct !DIAssignID()
!1180 = !DILocation(line: 0, scope: !1161, inlinedAt: !1181)
!1181 = distinct !DILocation(line: 332, column: 17, scope: !1182)
!1182 = distinct !DILexicalBlock(scope: !1183, file: !104, line: 331, column: 28)
!1183 = distinct !DILexicalBlock(scope: !1184, file: !104, line: 331, column: 24)
!1184 = distinct !DILexicalBlock(scope: !1185, file: !104, line: 323, column: 24)
!1185 = distinct !DILexicalBlock(scope: !1175, file: !104, line: 315, column: 17)
!1186 = distinct !DIAssignID()
!1187 = distinct !DIAssignID()
!1188 = !DILocation(line: 0, scope: !1161, inlinedAt: !1189)
!1189 = distinct !DILocation(line: 328, column: 17, scope: !1190)
!1190 = distinct !DILexicalBlock(scope: !1184, file: !104, line: 323, column: 30)
!1191 = distinct !DIAssignID()
!1192 = distinct !DIAssignID()
!1193 = !DILocation(line: 0, scope: !1161, inlinedAt: !1194)
!1194 = distinct !DILocation(line: 324, column: 17, scope: !1190)
!1195 = distinct !DIAssignID()
!1196 = distinct !DIAssignID()
!1197 = !DILocation(line: 0, scope: !1161, inlinedAt: !1198)
!1198 = distinct !DILocation(line: 320, column: 17, scope: !1199)
!1199 = distinct !DILexicalBlock(scope: !1185, file: !104, line: 315, column: 21)
!1200 = distinct !DIAssignID()
!1201 = distinct !DIAssignID()
!1202 = !DILocation(line: 0, scope: !1161, inlinedAt: !1203)
!1203 = distinct !DILocation(line: 316, column: 17, scope: !1199)
!1204 = distinct !DIAssignID()
!1205 = distinct !DIAssignID()
!1206 = !DILocation(line: 0, scope: !1161, inlinedAt: !1207)
!1207 = distinct !DILocation(line: 310, column: 13, scope: !1208)
!1208 = distinct !DILexicalBlock(scope: !1209, file: !104, line: 309, column: 36)
!1209 = distinct !DILexicalBlock(scope: !1176, file: !104, line: 309, column: 13)
!1210 = distinct !DIAssignID()
!1211 = distinct !DIAssignID()
!1212 = !DILocation(line: 0, scope: !1149)
!1213 = !DILocation(line: 302, column: 5, scope: !1149)
!1214 = !DILocation(line: 303, column: 22, scope: !1149)
!1215 = !DILocation(line: 303, column: 33, scope: !1149, atomGroup: 1, atomRank: 2)
!1216 = !DILocation(line: 304, column: 22, scope: !1149)
!1217 = !DILocation(line: 304, column: 34, scope: !1149, atomGroup: 2, atomRank: 2)
!1218 = !DILocation(line: 305, column: 38, scope: !1149, atomGroup: 3, atomRank: 2)
!1219 = !DILocation(line: 306, column: 35, scope: !1149, atomGroup: 4, atomRank: 2)
!1220 = !DILocation(line: 308, column: 9, scope: !1177)
!1221 = !DILocation(line: 308, column: 27, scope: !1177)
!1222 = !DILocation(line: 308, column: 33, scope: !1177)
!1223 = !DILocation(line: 308, column: 33, scope: !1177, atomGroup: 5, atomRank: 2)
!1224 = !DILocation(line: 308, column: 33, scope: !1177, atomGroup: 5, atomRank: 1)
!1225 = !DILocation(line: 309, column: 24, scope: !1209)
!1226 = !DILocation(line: 309, column: 30, scope: !1209)
!1227 = !DILocation(line: 309, column: 30, scope: !1209, atomGroup: 6, atomRank: 2)
!1228 = !DILocation(line: 309, column: 13, scope: !1209, atomGroup: 6, atomRank: 1)
!1229 = !DILocation(line: 373, column: 5, scope: !1161, inlinedAt: !1207)
!1230 = !DILocation(line: 374, column: 5, scope: !1161, inlinedAt: !1207)
!1231 = !DILocation(line: 375, column: 47, scope: !1161, inlinedAt: !1207)
!1232 = !DILocation(line: 377, column: 51, scope: !1161, inlinedAt: !1207)
!1233 = !DILocation(line: 377, column: 42, scope: !1161, inlinedAt: !1207)
!1234 = !DILocation(line: 377, column: 64, scope: !1161, inlinedAt: !1207)
!1235 = !DILocation(line: 377, column: 5, scope: !1161, inlinedAt: !1207)
!1236 = !DILocation(line: 378, column: 21, scope: !1161, inlinedAt: !1207)
!1237 = !DILocation(line: 378, column: 5, scope: !1161, inlinedAt: !1207)
!1238 = !DILocation(line: 379, column: 5, scope: !1161, inlinedAt: !1207)
!1239 = !DILocation(line: 380, column: 1, scope: !1161, inlinedAt: !1207)
!1240 = !DILocation(line: 311, column: 13, scope: !1208)
!1241 = !DILocation(line: 311, column: 22, scope: !1208)
!1242 = !DILocation(line: 311, column: 28, scope: !1208)
!1243 = !DILocation(line: 311, column: 28, scope: !1208, atomGroup: 7, atomRank: 2)
!1244 = !DILocation(line: 311, column: 28, scope: !1208, atomGroup: 7, atomRank: 1)
!1245 = !DILocation(line: 313, column: 17, scope: !1176)
!1246 = !DILocation(line: 312, column: 9, scope: !1208)
!1247 = !DILocation(line: 313, column: 26, scope: !1176)
!1248 = !DILocation(line: 313, column: 26, scope: !1176, atomGroup: 8, atomRank: 2)
!1249 = !DILocation(line: 313, column: 9, scope: !1176, atomGroup: 8, atomRank: 1)
!1250 = !DILocation(line: 315, column: 17, scope: !1185, atomGroup: 9, atomRank: 2)
!1251 = !DILocation(line: 315, column: 17, scope: !1185, atomGroup: 9, atomRank: 1)
!1252 = !DILocation(line: 373, column: 5, scope: !1161, inlinedAt: !1203)
!1253 = !DILocation(line: 374, column: 5, scope: !1161, inlinedAt: !1203)
!1254 = !DILocation(line: 375, column: 47, scope: !1161, inlinedAt: !1203)
!1255 = !DILocation(line: 377, column: 51, scope: !1161, inlinedAt: !1203)
!1256 = !DILocation(line: 377, column: 42, scope: !1161, inlinedAt: !1203)
!1257 = !DILocation(line: 377, column: 64, scope: !1161, inlinedAt: !1203)
!1258 = !DILocation(line: 377, column: 5, scope: !1161, inlinedAt: !1203)
!1259 = !DILocation(line: 378, column: 21, scope: !1161, inlinedAt: !1203)
!1260 = !DILocation(line: 378, column: 5, scope: !1161, inlinedAt: !1203)
!1261 = !DILocation(line: 379, column: 5, scope: !1161, inlinedAt: !1203)
!1262 = !DILocation(line: 380, column: 1, scope: !1161, inlinedAt: !1203)
!1263 = !DILocation(line: 317, column: 23, scope: !1264)
!1264 = distinct !DILexicalBlock(scope: !1199, file: !104, line: 317, column: 21)
!1265 = !DILocation(line: 317, column: 32, scope: !1264)
!1266 = !DILocation(line: 317, column: 48, scope: !1264)
!1267 = !DILocation(line: 317, column: 21, scope: !1264)
!1268 = !DILocation(line: 317, column: 21, scope: !1264, atomGroup: 10, atomRank: 2)
!1269 = !DILocation(line: 317, column: 21, scope: !1264, atomGroup: 10, atomRank: 1)
!1270 = !DILocation(line: 317, column: 54, scope: !1264, atomGroup: 11, atomRank: 2)
!1271 = !DILocation(line: 317, column: 54, scope: !1264, atomGroup: 11, atomRank: 1)
!1272 = !DILocation(line: 318, column: 21, scope: !1273)
!1273 = distinct !DILexicalBlock(scope: !1264, file: !104, line: 317, column: 59)
!1274 = !DILocation(line: 318, column: 30, scope: !1273)
!1275 = !DILocation(line: 318, column: 46, scope: !1273)
!1276 = !DILocation(line: 318, column: 52, scope: !1273, atomGroup: 12, atomRank: 1)
!1277 = !DILocation(line: 319, column: 17, scope: !1273)
!1278 = !DILocation(line: 373, column: 5, scope: !1161, inlinedAt: !1198)
!1279 = !DILocation(line: 374, column: 5, scope: !1161, inlinedAt: !1198)
!1280 = !DILocation(line: 375, column: 38, scope: !1161, inlinedAt: !1198)
!1281 = !DILocation(line: 375, column: 47, scope: !1161, inlinedAt: !1198)
!1282 = !DILocation(line: 377, column: 51, scope: !1161, inlinedAt: !1198)
!1283 = !DILocation(line: 377, column: 42, scope: !1161, inlinedAt: !1198)
!1284 = !DILocation(line: 377, column: 64, scope: !1161, inlinedAt: !1198)
!1285 = !DILocation(line: 377, column: 5, scope: !1161, inlinedAt: !1198)
!1286 = !DILocation(line: 378, column: 21, scope: !1161, inlinedAt: !1198)
!1287 = !DILocation(line: 378, column: 5, scope: !1161, inlinedAt: !1198)
!1288 = !DILocation(line: 379, column: 5, scope: !1161, inlinedAt: !1198)
!1289 = !DILocation(line: 380, column: 1, scope: !1161, inlinedAt: !1198)
!1290 = !DILocation(line: 321, column: 17, scope: !1199)
!1291 = !DILocation(line: 322, column: 17, scope: !1199)
!1292 = !DILocation(line: 322, column: 26, scope: !1199)
!1293 = !DILocation(line: 322, column: 31, scope: !1199, atomGroup: 13, atomRank: 1)
!1294 = !DILocation(line: 323, column: 13, scope: !1199)
!1295 = !DILocation(line: 323, column: 24, scope: !1184, atomGroup: 14, atomRank: 2)
!1296 = !DILocation(line: 323, column: 24, scope: !1184, atomGroup: 14, atomRank: 1)
!1297 = !DILocation(line: 373, column: 5, scope: !1161, inlinedAt: !1194)
!1298 = !DILocation(line: 374, column: 5, scope: !1161, inlinedAt: !1194)
!1299 = !DILocation(line: 375, column: 47, scope: !1161, inlinedAt: !1194)
!1300 = !DILocation(line: 377, column: 51, scope: !1161, inlinedAt: !1194)
!1301 = !DILocation(line: 377, column: 42, scope: !1161, inlinedAt: !1194)
!1302 = !DILocation(line: 377, column: 64, scope: !1161, inlinedAt: !1194)
!1303 = !DILocation(line: 377, column: 5, scope: !1161, inlinedAt: !1194)
!1304 = !DILocation(line: 378, column: 21, scope: !1161, inlinedAt: !1194)
!1305 = !DILocation(line: 378, column: 5, scope: !1161, inlinedAt: !1194)
!1306 = !DILocation(line: 379, column: 5, scope: !1161, inlinedAt: !1194)
!1307 = !DILocation(line: 380, column: 1, scope: !1161, inlinedAt: !1194)
!1308 = !DILocation(line: 325, column: 23, scope: !1309)
!1309 = distinct !DILexicalBlock(scope: !1190, file: !104, line: 325, column: 21)
!1310 = !DILocation(line: 325, column: 32, scope: !1309)
!1311 = !DILocation(line: 325, column: 48, scope: !1309)
!1312 = !DILocation(line: 325, column: 21, scope: !1309)
!1313 = !DILocation(line: 325, column: 21, scope: !1309, atomGroup: 15, atomRank: 2)
!1314 = !DILocation(line: 325, column: 21, scope: !1309, atomGroup: 15, atomRank: 1)
!1315 = !DILocation(line: 325, column: 54, scope: !1309, atomGroup: 16, atomRank: 2)
!1316 = !DILocation(line: 325, column: 54, scope: !1309, atomGroup: 16, atomRank: 1)
!1317 = !DILocation(line: 326, column: 21, scope: !1318)
!1318 = distinct !DILexicalBlock(scope: !1309, file: !104, line: 325, column: 60)
!1319 = !DILocation(line: 326, column: 30, scope: !1318)
!1320 = !DILocation(line: 326, column: 46, scope: !1318)
!1321 = !DILocation(line: 326, column: 52, scope: !1318, atomGroup: 17, atomRank: 1)
!1322 = !DILocation(line: 327, column: 17, scope: !1318)
!1323 = !DILocation(line: 373, column: 5, scope: !1161, inlinedAt: !1189)
!1324 = !DILocation(line: 374, column: 5, scope: !1161, inlinedAt: !1189)
!1325 = !DILocation(line: 375, column: 38, scope: !1161, inlinedAt: !1189)
!1326 = !DILocation(line: 375, column: 47, scope: !1161, inlinedAt: !1189)
!1327 = !DILocation(line: 377, column: 51, scope: !1161, inlinedAt: !1189)
!1328 = !DILocation(line: 377, column: 42, scope: !1161, inlinedAt: !1189)
!1329 = !DILocation(line: 377, column: 64, scope: !1161, inlinedAt: !1189)
!1330 = !DILocation(line: 377, column: 5, scope: !1161, inlinedAt: !1189)
!1331 = !DILocation(line: 378, column: 21, scope: !1161, inlinedAt: !1189)
!1332 = !DILocation(line: 378, column: 5, scope: !1161, inlinedAt: !1189)
!1333 = !DILocation(line: 379, column: 5, scope: !1161, inlinedAt: !1189)
!1334 = !DILocation(line: 380, column: 1, scope: !1161, inlinedAt: !1189)
!1335 = !DILocation(line: 329, column: 17, scope: !1190)
!1336 = !DILocation(line: 330, column: 17, scope: !1190)
!1337 = !DILocation(line: 330, column: 26, scope: !1190)
!1338 = !DILocation(line: 330, column: 31, scope: !1190, atomGroup: 18, atomRank: 1)
!1339 = !DILocation(line: 331, column: 13, scope: !1190)
!1340 = !DILocation(line: 331, column: 24, scope: !1183, atomGroup: 19, atomRank: 2)
!1341 = !DILocation(line: 331, column: 24, scope: !1183, atomGroup: 19, atomRank: 1)
!1342 = !DILocation(line: 373, column: 5, scope: !1161, inlinedAt: !1181)
!1343 = !DILocation(line: 374, column: 5, scope: !1161, inlinedAt: !1181)
!1344 = !DILocation(line: 375, column: 47, scope: !1161, inlinedAt: !1181)
!1345 = !DILocation(line: 377, column: 51, scope: !1161, inlinedAt: !1181)
!1346 = !DILocation(line: 377, column: 42, scope: !1161, inlinedAt: !1181)
!1347 = !DILocation(line: 377, column: 64, scope: !1161, inlinedAt: !1181)
!1348 = !DILocation(line: 377, column: 5, scope: !1161, inlinedAt: !1181)
!1349 = !DILocation(line: 378, column: 21, scope: !1161, inlinedAt: !1181)
!1350 = !DILocation(line: 378, column: 5, scope: !1161, inlinedAt: !1181)
!1351 = !DILocation(line: 379, column: 5, scope: !1161, inlinedAt: !1181)
!1352 = !DILocation(line: 380, column: 1, scope: !1161, inlinedAt: !1181)
!1353 = !DILocation(line: 333, column: 47, scope: !1182)
!1354 = !DILocation(line: 333, column: 56, scope: !1182)
!1355 = !DILocation(line: 333, column: 72, scope: !1182)
!1356 = !DILocation(line: 333, column: 17, scope: !1182)
!1357 = !DILocation(line: 334, column: 34, scope: !1182)
!1358 = !DILocation(line: 334, column: 43, scope: !1182)
!1359 = !DILocation(line: 334, column: 33, scope: !1182)
!1360 = !DILocation(line: 334, column: 17, scope: !1182)
!1361 = !DILocation(line: 335, column: 17, scope: !1182)
!1362 = !DILocation(line: 335, column: 26, scope: !1182)
!1363 = !DILocation(line: 335, column: 31, scope: !1182, atomGroup: 20, atomRank: 1)
!1364 = !DILocation(line: 336, column: 17, scope: !1182)
!1365 = !DILocation(line: 337, column: 17, scope: !1182)
!1366 = !DILocation(line: 337, column: 26, scope: !1182)
!1367 = !DILocation(line: 337, column: 31, scope: !1182, atomGroup: 21, atomRank: 1)
!1368 = !DILocation(line: 338, column: 13, scope: !1182)
!1369 = !DILocation(line: 338, column: 24, scope: !1370, atomGroup: 22, atomRank: 2)
!1370 = distinct !DILexicalBlock(scope: !1183, file: !104, line: 338, column: 24)
!1371 = !DILocation(line: 338, column: 24, scope: !1370, atomGroup: 22, atomRank: 1)
!1372 = !DILocation(line: 339, column: 17, scope: !1373)
!1373 = distinct !DILexicalBlock(scope: !1370, file: !104, line: 338, column: 32)
!1374 = !DILocation(line: 340, column: 25, scope: !1373, atomGroup: 23, atomRank: 1)
!1375 = !DILocation(line: 341, column: 34, scope: !1373)
!1376 = !DILocation(line: 341, column: 43, scope: !1373)
!1377 = !DILocation(line: 341, column: 33, scope: !1373)
!1378 = !DILocation(line: 341, column: 17, scope: !1373)
!1379 = !DILocation(line: 342, column: 17, scope: !1373)
!1380 = !DILocation(line: 343, column: 17, scope: !1373)
!1381 = !DILocation(line: 343, column: 26, scope: !1373)
!1382 = !DILocation(line: 343, column: 31, scope: !1373, atomGroup: 24, atomRank: 1)
!1383 = !DILocation(line: 344, column: 13, scope: !1373)
!1384 = !DILocation(line: 345, column: 26, scope: !1385)
!1385 = distinct !DILexicalBlock(scope: !1370, file: !104, line: 344, column: 20)
!1386 = !DILocation(line: 345, column: 30, scope: !1385)
!1387 = !DILocation(line: 345, column: 30, scope: !1385, atomGroup: 25, atomRank: 2)
!1388 = !DILocation(line: 345, column: 30, scope: !1385, atomGroup: 25, atomRank: 1)
!1389 = !DILocation(line: 346, column: 21, scope: !1390)
!1390 = distinct !DILexicalBlock(scope: !1385, file: !104, line: 346, column: 21)
!1391 = !DILocation(line: 346, column: 30, scope: !1390)
!1392 = !DILocation(line: 346, column: 35, scope: !1390, atomGroup: 26, atomRank: 2)
!1393 = !DILocation(line: 346, column: 35, scope: !1390, atomGroup: 26, atomRank: 1)
!1394 = !DILocation(line: 347, column: 30, scope: !1395)
!1395 = distinct !DILexicalBlock(scope: !1390, file: !104, line: 346, column: 45)
!1396 = !DILocation(line: 347, column: 39, scope: !1395, atomGroup: 27, atomRank: 1)
!1397 = !DILocation(line: 348, column: 21, scope: !1395)
!1398 = !DILocation(line: 348, column: 30, scope: !1395)
!1399 = !DILocation(line: 348, column: 35, scope: !1395, atomGroup: 28, atomRank: 1)
!1400 = !DILocation(line: 349, column: 17, scope: !1395)
!1401 = !DILocation(line: 353, column: 17, scope: !1174, atomGroup: 30, atomRank: 2)
!1402 = !DILocation(line: 353, column: 17, scope: !1174, atomGroup: 30, atomRank: 1)
!1403 = !DILocation(line: 354, column: 26, scope: !1404)
!1404 = distinct !DILexicalBlock(scope: !1174, file: !104, line: 353, column: 21)
!1405 = !DILocation(line: 354, column: 32, scope: !1404)
!1406 = !DILocation(line: 354, column: 32, scope: !1404, atomGroup: 31, atomRank: 2)
!1407 = !DILocation(line: 354, column: 32, scope: !1404, atomGroup: 31, atomRank: 1)
!1408 = !DILocation(line: 355, column: 17, scope: !1404)
!1409 = !DILocation(line: 355, column: 26, scope: !1404)
!1410 = !DILocation(line: 355, column: 32, scope: !1404)
!1411 = !DILocation(line: 355, column: 32, scope: !1404, atomGroup: 32, atomRank: 2)
!1412 = !DILocation(line: 355, column: 32, scope: !1404, atomGroup: 32, atomRank: 1)
!1413 = !DILocation(line: 356, column: 17, scope: !1404)
!1414 = !DILocation(line: 356, column: 26, scope: !1404)
!1415 = !DILocation(line: 356, column: 32, scope: !1404, atomGroup: 33, atomRank: 1)
!1416 = !DILocation(line: 357, column: 70, scope: !1404)
!1417 = !DILocation(line: 357, column: 79, scope: !1404)
!1418 = !DILocation(line: 357, column: 70, scope: !1404, atomGroup: 34, atomRank: 2)
!1419 = !DILocation(line: 357, column: 47, scope: !1404)
!1420 = !DILocation(line: 357, column: 59, scope: !1404)
!1421 = !DILocation(line: 357, column: 68, scope: !1404, atomGroup: 34, atomRank: 1)
!1422 = !DILocation(line: 358, column: 17, scope: !1404)
!1423 = !DILocation(line: 359, column: 13, scope: !1404)
!1424 = !DILocation(line: 359, column: 24, scope: !1173, atomGroup: 35, atomRank: 2)
!1425 = !DILocation(line: 359, column: 24, scope: !1173, atomGroup: 35, atomRank: 1)
!1426 = !DILocation(line: 360, column: 31, scope: !1172, atomGroup: 36, atomRank: 1)
!1427 = !DILocation(line: 373, column: 5, scope: !1161, inlinedAt: !1171)
!1428 = !DILocation(line: 374, column: 5, scope: !1161, inlinedAt: !1171)
!1429 = !DILocation(line: 375, column: 38, scope: !1161, inlinedAt: !1171)
!1430 = !DILocation(line: 375, column: 47, scope: !1161, inlinedAt: !1171)
!1431 = !DILocation(line: 377, column: 51, scope: !1161, inlinedAt: !1171)
!1432 = !DILocation(line: 377, column: 42, scope: !1161, inlinedAt: !1171)
!1433 = !DILocation(line: 377, column: 64, scope: !1161, inlinedAt: !1171)
!1434 = !DILocation(line: 377, column: 5, scope: !1161, inlinedAt: !1171)
!1435 = !DILocation(line: 378, column: 21, scope: !1161, inlinedAt: !1171)
!1436 = !DILocation(line: 378, column: 5, scope: !1161, inlinedAt: !1171)
!1437 = !DILocation(line: 379, column: 5, scope: !1161, inlinedAt: !1171)
!1438 = !DILocation(line: 380, column: 1, scope: !1161, inlinedAt: !1171)
!1439 = !DILocation(line: 362, column: 51, scope: !1172)
!1440 = !DILocation(line: 362, column: 60, scope: !1172)
!1441 = !DILocation(line: 362, column: 76, scope: !1172)
!1442 = !DILocation(line: 362, column: 17, scope: !1172)
!1443 = !DILocation(line: 363, column: 34, scope: !1172)
!1444 = !DILocation(line: 363, column: 43, scope: !1172)
!1445 = !DILocation(line: 363, column: 33, scope: !1172)
!1446 = !DILocation(line: 363, column: 17, scope: !1172)
!1447 = !DILocation(line: 364, column: 17, scope: !1172)
!1448 = !DILocation(line: 365, column: 13, scope: !1172)
!1449 = !DILocation(line: 369, column: 1, scope: !1149)
!1450 = !DILocation(line: 369, column: 1, scope: !1149, atomGroup: 38, atomRank: 1)
!1451 = distinct !DIAssignID()
!1452 = !DILocation(line: 0, scope: !1161)
!1453 = distinct !DIAssignID()
!1454 = !DILocation(line: 373, column: 5, scope: !1161)
!1455 = !DILocation(line: 374, column: 5, scope: !1161)
!1456 = !DILocation(line: 375, column: 38, scope: !1161)
!1457 = !DILocation(line: 375, column: 47, scope: !1161)
!1458 = !DILocation(line: 375, column: 38, scope: !1161, atomGroup: 1, atomRank: 2)
!1459 = !DILocation(line: 377, column: 51, scope: !1161)
!1460 = !DILocation(line: 377, column: 42, scope: !1161)
!1461 = !DILocation(line: 377, column: 64, scope: !1161)
!1462 = !DILocation(line: 377, column: 5, scope: !1161)
!1463 = !DILocation(line: 378, column: 21, scope: !1161)
!1464 = !DILocation(line: 378, column: 5, scope: !1161)
!1465 = !DILocation(line: 379, column: 5, scope: !1161)
!1466 = !DILocation(line: 380, column: 1, scope: !1161)
!1467 = !DILocation(line: 380, column: 1, scope: !1161, atomGroup: 2, atomRank: 1)
!1468 = !DISubprogram(name: "Flash_GotoLabel", scope: !90, file: !90, line: 104, type: !1469, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1469 = !DISubroutineType(types: !1470)
!1470 = !{null, !766, !1030, !24}
!1471 = !DISubprogram(name: "ColorFade_StartOut", scope: !90, file: !90, line: 140, type: !1472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1472 = !DISubroutineType(types: !1473)
!1473 = !{null, !24, !24, !24, !24}
!1474 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !90, file: !90, line: 106, type: !1475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1475 = !DISubroutineType(types: !1476)
!1476 = !{null, !766, !1031, !1030}
!1477 = distinct !DISubprogram(name: "UbzSel_Run", scope: !104, file: !104, line: 386, type: !771, scopeLine: 386, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1478, keyInstructions: true)
!1478 = !{!1479, !1480, !1506, !1507, !1510}
!1479 = !DILocalVariable(name: "result", scope: !1477, file: !104, line: 387, type: !24)
!1480 = !DILocalVariable(name: "list", scope: !1481, file: !104, line: 401, type: !1482)
!1481 = distinct !DILexicalBlock(scope: !1477, file: !104, line: 391, column: 15)
!1482 = !DIDerivedType(tag: DW_TAG_typedef, name: "UltimateDeckList", file: !6, line: 24, baseType: !1483)
!1483 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "UltimateDeckList", file: !6, line: 17, size: 1216, elements: !1484)
!1484 = !{!1485, !1486, !1487, !1491, !1492, !1493, !1494, !1495, !1496, !1497, !1501, !1502, !1503, !1505}
!1485 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !1483, file: !6, line: 18, baseType: !26, size: 32)
!1486 = !DIDerivedType(tag: DW_TAG_member, name: "selection", scope: !1483, file: !6, line: 19, baseType: !26, size: 32, offset: 32)
!1487 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !1483, file: !6, line: 20, baseType: !1488, size: 160, offset: 64)
!1488 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 160, elements: !1489)
!1489 = !{!1490}
!1490 = !DISubrange(count: 5)
!1491 = !DIDerivedType(tag: DW_TAG_member, name: "detail", scope: !1483, file: !6, line: 21, baseType: !1488, size: 160, offset: 224)
!1492 = !DIDerivedType(tag: DW_TAG_member, name: "playerPlace", scope: !1483, file: !6, line: 22, baseType: !26, size: 32, offset: 384)
!1493 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !1483, file: !6, line: 23, baseType: !26, size: 32, offset: 416)
!1494 = !DIDerivedType(tag: DW_TAG_member, name: "speech", scope: !1483, file: !6, line: 23, baseType: !26, size: 32, offset: 448)
!1495 = !DIDerivedType(tag: DW_TAG_member, name: "rivalPlace", scope: !1483, file: !6, line: 23, baseType: !26, size: 32, offset: 480)
!1496 = !DIDerivedType(tag: DW_TAG_member, name: "won", scope: !1483, file: !6, line: 23, baseType: !26, size: 32, offset: 512)
!1497 = !DIDerivedType(tag: DW_TAG_member, name: "time", scope: !1483, file: !6, line: 23, baseType: !1498, size: 96, offset: 544)
!1498 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 96, elements: !1499)
!1499 = !{!1500}
!1500 = !DISubrange(count: 3)
!1501 = !DIDerivedType(tag: DW_TAG_member, name: "bestRank", scope: !1483, file: !6, line: 23, baseType: !26, size: 32, offset: 640)
!1502 = !DIDerivedType(tag: DW_TAG_member, name: "foeCount", scope: !1483, file: !6, line: 23, baseType: !26, size: 32, offset: 672)
!1503 = !DIDerivedType(tag: DW_TAG_member, name: "foes", scope: !1483, file: !6, line: 23, baseType: !1504, size: 256, offset: 704)
!1504 = !DICompositeType(tag: DW_TAG_array_type, baseType: !26, size: 256, elements: !46)
!1505 = !DIDerivedType(tag: DW_TAG_member, name: "foeCostumes", scope: !1483, file: !6, line: 23, baseType: !1504, size: 256, offset: 960)
!1506 = !DILocalVariable(name: "row", scope: !1481, file: !104, line: 402, type: !24)
!1507 = !DILocalVariable(name: "course", scope: !1508, file: !104, line: 414, type: !61)
!1508 = distinct !DILexicalBlock(scope: !1509, file: !104, line: 413, column: 27)
!1509 = distinct !DILexicalBlock(scope: !1481, file: !104, line: 413, column: 13)
!1510 = !DILocalVariable(name: "foe", scope: !1511, file: !104, line: 418, type: !76)
!1511 = distinct !DILexicalBlock(scope: !1512, file: !104, line: 417, column: 43)
!1512 = distinct !DILexicalBlock(scope: !1508, file: !104, line: 417, column: 13)
!1513 = distinct !DIAssignID()
!1514 = !DILocation(line: 0, scope: !1477)
!1515 = distinct !DIAssignID()
!1516 = !DILocation(line: 0, scope: !1481)
!1517 = !DILocation(line: 387, column: 5, scope: !1477)
!1518 = !DILocation(line: 387, column: 9, scope: !1477, atomGroup: 1, atomRank: 1)
!1519 = distinct !DIAssignID()
!1520 = !DILocation(line: 389, column: 5, scope: !1477)
!1521 = !DILocation(line: 390, column: 5, scope: !1477)
!1522 = !DILocation(line: 391, column: 5, scope: !1477)
!1523 = !DILocation(line: 392, column: 9, scope: !1481)
!1524 = !DILocation(line: 393, column: 9, scope: !1481)
!1525 = !DILocation(line: 394, column: 9, scope: !1481)
!1526 = !DILocation(line: 395, column: 9, scope: !1481)
!1527 = !DILocation(line: 257, column: 9, scope: !1057, inlinedAt: !1528)
!1528 = distinct !DILocation(line: 396, column: 9, scope: !1481)
!1529 = !DILocation(line: 257, column: 20, scope: !1057, inlinedAt: !1528)
!1530 = !DILocation(line: 257, column: 26, scope: !1057, inlinedAt: !1528)
!1531 = !DILocation(line: 257, column: 26, scope: !1057, inlinedAt: !1528, atomGroup: 1, atomRank: 2)
!1532 = !DILocation(line: 257, column: 26, scope: !1057, inlinedAt: !1528, atomGroup: 1, atomRank: 1)
!1533 = !DILocation(line: 260, column: 9, scope: !1063, inlinedAt: !1528)
!1534 = !DILocation(line: 260, column: 18, scope: !1063, inlinedAt: !1528)
!1535 = !DILocation(line: 260, column: 24, scope: !1063, inlinedAt: !1528, atomGroup: 3, atomRank: 2)
!1536 = !DILocation(line: 260, column: 24, scope: !1063, inlinedAt: !1528, atomGroup: 3, atomRank: 1)
!1537 = !DILocation(line: 261, column: 23, scope: !1068, inlinedAt: !1528, atomGroup: 4, atomRank: 2)
!1538 = !DILocation(line: 261, column: 23, scope: !1068, inlinedAt: !1528, atomGroup: 4, atomRank: 1)
!1539 = !DILocation(line: 264, column: 24, scope: !1071, inlinedAt: !1528)
!1540 = !DILocation(line: 262, column: 5, scope: !1068, inlinedAt: !1528)
!1541 = !DILocation(line: 0, scope: !1053, inlinedAt: !1528)
!1542 = !DILocation(line: 264, column: 33, scope: !1071, inlinedAt: !1528)
!1543 = !DILocation(line: 264, column: 23, scope: !1071, inlinedAt: !1528)
!1544 = !DILocation(line: 264, column: 9, scope: !1071, inlinedAt: !1528)
!1545 = !DILocation(line: 266, column: 1, scope: !1053, inlinedAt: !1528, atomGroup: 10, atomRank: 1)
!1546 = !DILocation(line: 397, column: 9, scope: !1481)
!1547 = !DILocation(line: 398, column: 9, scope: !1481)
!1548 = !DILocation(line: 399, column: 9, scope: !1481)
!1549 = !DILocation(line: 401, column: 9, scope: !1481)
!1550 = !DILocation(line: 401, column: 26, scope: !1481, atomGroup: 2, atomRank: 1)
!1551 = distinct !DIAssignID()
!1552 = !DILocation(line: 404, column: 23, scope: !1481)
!1553 = !DILocation(line: 404, column: 32, scope: !1481)
!1554 = !DILocation(line: 404, column: 37, scope: !1481, atomGroup: 3, atomRank: 3)
!1555 = !DILocation(line: 404, column: 37, scope: !1481, atomGroup: 3, atomRank: 2)
!1556 = !DILocation(line: 404, column: 21, scope: !1481, atomGroup: 3, atomRank: 1)
!1557 = distinct !DIAssignID()
!1558 = !DILocation(line: 405, column: 35, scope: !1481)
!1559 = !DILocation(line: 405, column: 26, scope: !1481, atomGroup: 4, atomRank: 2)
!1560 = !DILocation(line: 405, column: 24, scope: !1481, atomGroup: 4, atomRank: 1)
!1561 = distinct !DIAssignID()
!1562 = !DILocation(line: 406, column: 26, scope: !1481, atomGroup: 5, atomRank: 1)
!1563 = distinct !DIAssignID()
!1564 = !DILocation(line: 408, column: 53, scope: !1565, atomGroup: 9, atomRank: 3)
!1565 = distinct !DILexicalBlock(scope: !1566, file: !104, line: 407, column: 39)
!1566 = distinct !DILexicalBlock(scope: !1481, file: !104, line: 407, column: 9)
!1567 = !DILocation(line: 408, column: 30, scope: !1565, atomGroup: 9, atomRank: 2)
!1568 = !DILocation(line: 408, column: 28, scope: !1565, atomGroup: 9, atomRank: 1)
!1569 = !DILocation(line: 409, column: 55, scope: !1565)
!1570 = !DILocation(line: 409, column: 61, scope: !1565, atomGroup: 10, atomRank: 2)
!1571 = !DILocation(line: 409, column: 30, scope: !1565, atomGroup: 10, atomRank: 1)
!1572 = !DILocation(line: 408, column: 30, scope: !1565)
!1573 = !DILocation(line: 408, column: 53, scope: !1565, atomGroup: 231, atomRank: 3)
!1574 = !DILocation(line: 408, column: 30, scope: !1565, atomGroup: 231, atomRank: 2)
!1575 = !DILocation(line: 408, column: 28, scope: !1565, atomGroup: 231, atomRank: 1)
!1576 = !DILocation(line: 409, column: 61, scope: !1565, atomGroup: 232, atomRank: 2)
!1577 = !DILocation(line: 409, column: 30, scope: !1565, atomGroup: 232, atomRank: 1)
!1578 = !DILocation(line: 408, column: 53, scope: !1565, atomGroup: 236, atomRank: 3)
!1579 = !DILocation(line: 408, column: 30, scope: !1565, atomGroup: 236, atomRank: 2)
!1580 = !DILocation(line: 408, column: 28, scope: !1565, atomGroup: 236, atomRank: 1)
!1581 = !DILocation(line: 409, column: 61, scope: !1565, atomGroup: 237, atomRank: 2)
!1582 = !DILocation(line: 409, column: 30, scope: !1565, atomGroup: 237, atomRank: 1)
!1583 = !DILocation(line: 408, column: 53, scope: !1565, atomGroup: 241, atomRank: 3)
!1584 = !DILocation(line: 408, column: 30, scope: !1565, atomGroup: 241, atomRank: 2)
!1585 = !DILocation(line: 408, column: 28, scope: !1565, atomGroup: 241, atomRank: 1)
!1586 = !DILocation(line: 409, column: 61, scope: !1565, atomGroup: 242, atomRank: 2)
!1587 = !DILocation(line: 409, column: 30, scope: !1565, atomGroup: 242, atomRank: 1)
!1588 = !DILocation(line: 408, column: 53, scope: !1565, atomGroup: 246, atomRank: 3)
!1589 = !DILocation(line: 408, column: 30, scope: !1565, atomGroup: 246, atomRank: 2)
!1590 = !DILocation(line: 408, column: 28, scope: !1565, atomGroup: 246, atomRank: 1)
!1591 = !DILocation(line: 409, column: 61, scope: !1565, atomGroup: 247, atomRank: 2)
!1592 = !DILocation(line: 409, column: 30, scope: !1565, atomGroup: 247, atomRank: 1)
!1593 = !DILocation(line: 411, column: 31, scope: !1481, atomGroup: 13, atomRank: 2)
!1594 = !DILocation(line: 411, column: 20, scope: !1481, atomGroup: 13, atomRank: 1)
!1595 = distinct !DIAssignID()
!1596 = !DILocation(line: 412, column: 13, scope: !1597)
!1597 = distinct !DILexicalBlock(scope: !1481, file: !104, line: 412, column: 13)
!1598 = !DILocation(line: 412, column: 30, scope: !1597, atomGroup: 14, atomRank: 2)
!1599 = !DILocation(line: 412, column: 30, scope: !1597, atomGroup: 14, atomRank: 1)
!1600 = !DILocation(line: 412, column: 54, scope: !1597)
!1601 = !DILocation(line: 412, column: 63, scope: !1597)
!1602 = !DILocation(line: 412, column: 52, scope: !1597, atomGroup: 15, atomRank: 2)
!1603 = !DILocation(line: 412, column: 48, scope: !1597, atomGroup: 15, atomRank: 1)
!1604 = distinct !DIAssignID()
!1605 = !DILocation(line: 412, column: 36, scope: !1597)
!1606 = !DILocation(line: 413, column: 19, scope: !1509)
!1607 = !DILocation(line: 413, column: 14, scope: !1509, atomGroup: 16, atomRank: 2)
!1608 = !DILocation(line: 413, column: 13, scope: !1509, atomGroup: 16, atomRank: 1)
!1609 = !DILocation(line: 414, column: 48, scope: !1508)
!1610 = !DILocation(line: 414, column: 57, scope: !1508)
!1611 = !DILocation(line: 414, column: 69, scope: !1508)
!1612 = !DILocation(line: 0, scope: !1508)
!1613 = !DILocation(line: 415, column: 29, scope: !1508)
!1614 = !DILocation(line: 415, column: 63, scope: !1508)
!1615 = !DILocation(line: 415, column: 63, scope: !1508, atomGroup: 18, atomRank: 3)
!1616 = !DILocation(line: 415, column: 29, scope: !1508, atomGroup: 18, atomRank: 2)
!1617 = !DILocation(line: 415, column: 27, scope: !1508, atomGroup: 18, atomRank: 1)
!1618 = distinct !DIAssignID()
!1619 = !DILocation(line: 416, column: 60, scope: !1620, atomGroup: 22, atomRank: 3)
!1620 = distinct !DILexicalBlock(scope: !1508, file: !104, line: 416, column: 13)
!1621 = !DILocation(line: 416, column: 60, scope: !1620, atomGroup: 22, atomRank: 2)
!1622 = !DILocation(line: 416, column: 58, scope: !1620, atomGroup: 22, atomRank: 1)
!1623 = !DILocation(line: 416, column: 60, scope: !1620)
!1624 = !DILocation(line: 416, column: 60, scope: !1620, atomGroup: 251, atomRank: 3)
!1625 = !DILocation(line: 416, column: 60, scope: !1620, atomGroup: 251, atomRank: 2)
!1626 = !DILocation(line: 416, column: 58, scope: !1620, atomGroup: 251, atomRank: 1)
!1627 = !DILocation(line: 416, column: 60, scope: !1620, atomGroup: 255, atomRank: 3)
!1628 = !DILocation(line: 416, column: 60, scope: !1620, atomGroup: 255, atomRank: 2)
!1629 = !DILocation(line: 416, column: 58, scope: !1620, atomGroup: 255, atomRank: 1)
!1630 = !DILocation(line: 414, column: 48, scope: !1508, atomGroup: 17, atomRank: 2)
!1631 = !DILocation(line: 418, column: 55, scope: !1511)
!1632 = !DILocation(line: 418, column: 59, scope: !1511)
!1633 = !DILocation(line: 418, column: 46, scope: !1511, atomGroup: 28, atomRank: 2)
!1634 = !DILocation(line: 0, scope: !1511)
!1635 = !DILocation(line: 419, column: 26, scope: !1636)
!1636 = distinct !DILexicalBlock(scope: !1511, file: !104, line: 419, column: 21)
!1637 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 29, atomRank: 2)
!1638 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 29, atomRank: 1)
!1639 = !DILocation(line: 420, column: 32, scope: !1511)
!1640 = !DILocation(line: 420, column: 17, scope: !1511)
!1641 = !DILocation(line: 420, column: 42, scope: !1511, atomGroup: 31, atomRank: 1)
!1642 = !DILocation(line: 421, column: 58, scope: !1511)
!1643 = !DILocation(line: 421, column: 58, scope: !1511, atomGroup: 32, atomRank: 2)
!1644 = !DILocation(line: 421, column: 47, scope: !1511)
!1645 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 33, atomRank: 2)
!1646 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 33, atomRank: 1)
!1647 = distinct !DIAssignID()
!1648 = !DILocation(line: 421, column: 17, scope: !1511)
!1649 = !DILocation(line: 421, column: 51, scope: !1511, atomGroup: 32, atomRank: 1)
!1650 = !DILocation(line: 418, column: 46, scope: !1511, atomGroup: 259, atomRank: 2)
!1651 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 260, atomRank: 2)
!1652 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 260, atomRank: 1)
!1653 = !DILocation(line: 420, column: 42, scope: !1511, atomGroup: 261, atomRank: 1)
!1654 = !DILocation(line: 421, column: 58, scope: !1511, atomGroup: 262, atomRank: 2)
!1655 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 263, atomRank: 2)
!1656 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 263, atomRank: 1)
!1657 = !DILocation(line: 421, column: 51, scope: !1511, atomGroup: 262, atomRank: 1)
!1658 = !DILocation(line: 418, column: 46, scope: !1511, atomGroup: 267, atomRank: 2)
!1659 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 268, atomRank: 2)
!1660 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 268, atomRank: 1)
!1661 = !DILocation(line: 420, column: 42, scope: !1511, atomGroup: 269, atomRank: 1)
!1662 = !DILocation(line: 421, column: 58, scope: !1511, atomGroup: 270, atomRank: 2)
!1663 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 271, atomRank: 2)
!1664 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 271, atomRank: 1)
!1665 = !DILocation(line: 421, column: 51, scope: !1511, atomGroup: 270, atomRank: 1)
!1666 = !DILocation(line: 418, column: 46, scope: !1511, atomGroup: 275, atomRank: 2)
!1667 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 276, atomRank: 2)
!1668 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 276, atomRank: 1)
!1669 = !DILocation(line: 420, column: 42, scope: !1511, atomGroup: 277, atomRank: 1)
!1670 = !DILocation(line: 421, column: 58, scope: !1511, atomGroup: 278, atomRank: 2)
!1671 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 279, atomRank: 2)
!1672 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 279, atomRank: 1)
!1673 = !DILocation(line: 421, column: 51, scope: !1511, atomGroup: 278, atomRank: 1)
!1674 = !DILocation(line: 418, column: 46, scope: !1511, atomGroup: 283, atomRank: 2)
!1675 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 284, atomRank: 2)
!1676 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 284, atomRank: 1)
!1677 = !DILocation(line: 420, column: 42, scope: !1511, atomGroup: 285, atomRank: 1)
!1678 = !DILocation(line: 421, column: 58, scope: !1511, atomGroup: 286, atomRank: 2)
!1679 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 287, atomRank: 2)
!1680 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 287, atomRank: 1)
!1681 = !DILocation(line: 421, column: 51, scope: !1511, atomGroup: 286, atomRank: 1)
!1682 = !DILocation(line: 418, column: 46, scope: !1511, atomGroup: 291, atomRank: 2)
!1683 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 292, atomRank: 2)
!1684 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 292, atomRank: 1)
!1685 = !DILocation(line: 420, column: 42, scope: !1511, atomGroup: 293, atomRank: 1)
!1686 = !DILocation(line: 421, column: 58, scope: !1511, atomGroup: 294, atomRank: 2)
!1687 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 295, atomRank: 2)
!1688 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 295, atomRank: 1)
!1689 = !DILocation(line: 421, column: 51, scope: !1511, atomGroup: 294, atomRank: 1)
!1690 = !DILocation(line: 418, column: 46, scope: !1511, atomGroup: 299, atomRank: 2)
!1691 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 300, atomRank: 2)
!1692 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 300, atomRank: 1)
!1693 = !DILocation(line: 420, column: 42, scope: !1511, atomGroup: 301, atomRank: 1)
!1694 = !DILocation(line: 421, column: 58, scope: !1511, atomGroup: 302, atomRank: 2)
!1695 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 303, atomRank: 2)
!1696 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 303, atomRank: 1)
!1697 = !DILocation(line: 421, column: 51, scope: !1511, atomGroup: 302, atomRank: 1)
!1698 = !DILocation(line: 418, column: 46, scope: !1511, atomGroup: 307, atomRank: 2)
!1699 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 308, atomRank: 2)
!1700 = !DILocation(line: 419, column: 32, scope: !1636, atomGroup: 308, atomRank: 1)
!1701 = !DILocation(line: 420, column: 42, scope: !1511, atomGroup: 309, atomRank: 1)
!1702 = !DILocation(line: 421, column: 58, scope: !1511, atomGroup: 310, atomRank: 2)
!1703 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 311, atomRank: 2)
!1704 = !DILocation(line: 421, column: 47, scope: !1511, atomGroup: 311, atomRank: 1)
!1705 = !DILocation(line: 421, column: 51, scope: !1511, atomGroup: 310, atomRank: 1)
!1706 = !DILocation(line: 417, column: 13, scope: !1508, atomGroup: 314, atomRank: 1)
!1707 = !DILocation(line: 424, column: 9, scope: !1481)
!1708 = !DILocation(line: 425, column: 68, scope: !1481)
!1709 = !DILocation(line: 425, column: 57, scope: !1481)
!1710 = !DILocation(line: 425, column: 9, scope: !1481)
!1711 = !DILocation(line: 427, column: 9, scope: !1481)
!1712 = !DILocation(line: 428, column: 9, scope: !1481)
!1713 = !DILocation(line: 429, column: 9, scope: !1481)
!1714 = !DILocation(line: 430, column: 13, scope: !1715)
!1715 = distinct !DILexicalBlock(scope: !1481, file: !104, line: 430, column: 13)
!1716 = !DILocation(line: 430, column: 13, scope: !1715, atomGroup: 36, atomRank: 2)
!1717 = !DILocation(line: 430, column: 13, scope: !1715, atomGroup: 36, atomRank: 1)
!1718 = !DILocation(line: 431, column: 19, scope: !1719)
!1719 = distinct !DILexicalBlock(scope: !1720, file: !104, line: 431, column: 17)
!1720 = distinct !DILexicalBlock(scope: !1715, file: !104, line: 430, column: 35)
!1721 = !DILocation(line: 431, column: 28, scope: !1719)
!1722 = !DILocation(line: 431, column: 34, scope: !1719)
!1723 = !DILocation(line: 431, column: 34, scope: !1719, atomGroup: 37, atomRank: 2)
!1724 = !DILocation(line: 431, column: 39, scope: !1719, atomGroup: 37, atomRank: 1)
!1725 = !DILocation(line: 431, column: 61, scope: !1719)
!1726 = !DILocation(line: 431, column: 67, scope: !1719)
!1727 = !DILocation(line: 431, column: 67, scope: !1719, atomGroup: 38, atomRank: 2)
!1728 = !DILocation(line: 431, column: 39, scope: !1719, atomGroup: 38, atomRank: 1)
!1729 = !DILocation(line: 432, column: 32, scope: !1730, atomGroup: 39, atomRank: 2)
!1730 = distinct !DILexicalBlock(scope: !1719, file: !104, line: 431, column: 73)
!1731 = !DILocation(line: 432, column: 32, scope: !1730, atomGroup: 39, atomRank: 1)
!1732 = !DILocation(line: 433, column: 13, scope: !1730)
!1733 = !DILocation(line: 435, column: 13, scope: !1734)
!1734 = distinct !DILexicalBlock(scope: !1481, file: !104, line: 435, column: 13)
!1735 = !DILocation(line: 435, column: 13, scope: !1734, atomGroup: 40, atomRank: 2)
!1736 = !DILocation(line: 435, column: 13, scope: !1734, atomGroup: 40, atomRank: 1)
!1737 = !DILocation(line: 436, column: 13, scope: !1738)
!1738 = distinct !DILexicalBlock(scope: !1734, file: !104, line: 435, column: 38)
!1739 = !DILocation(line: 437, column: 13, scope: !1738)
!1740 = !DILocation(line: 438, column: 13, scope: !1738, atomGroup: 41, atomRank: 1)
!1741 = distinct !{!1741, !1522, !1742}
!1742 = !DILocation(line: 450, column: 5, scope: !1477)
!1743 = !DILocation(line: 440, column: 13, scope: !1744)
!1744 = distinct !DILexicalBlock(scope: !1481, file: !104, line: 440, column: 13)
!1745 = !DILocation(line: 440, column: 13, scope: !1744, atomGroup: 42, atomRank: 2)
!1746 = !DILocation(line: 440, column: 13, scope: !1744, atomGroup: 42, atomRank: 1)
!1747 = !DILocation(line: 443, column: 13, scope: !1748)
!1748 = distinct !DILexicalBlock(scope: !1481, file: !104, line: 443, column: 13)
!1749 = !DILocation(line: 443, column: 22, scope: !1748)
!1750 = !DILocation(line: 443, column: 28, scope: !1748)
!1751 = !DILocation(line: 443, column: 28, scope: !1748, atomGroup: 44, atomRank: 2)
!1752 = !DILocation(line: 443, column: 28, scope: !1748, atomGroup: 44, atomRank: 1)
!1753 = !DILocation(line: 444, column: 26, scope: !1754)
!1754 = distinct !DILexicalBlock(scope: !1755, file: !104, line: 444, column: 17)
!1755 = distinct !DILexicalBlock(scope: !1748, file: !104, line: 443, column: 33)
!1756 = !DILocation(line: 444, column: 32, scope: !1754, atomGroup: 45, atomRank: 2)
!1757 = !DILocation(line: 444, column: 32, scope: !1754, atomGroup: 45, atomRank: 1)
!1758 = !DILocation(line: 445, column: 17, scope: !1759)
!1759 = distinct !DILexicalBlock(scope: !1754, file: !104, line: 444, column: 38)
!1760 = !DILocation(line: 446, column: 13, scope: !1759)
!1761 = !DILocation(line: 447, column: 29, scope: !1762)
!1762 = distinct !DILexicalBlock(scope: !1748, file: !104, line: 447, column: 20)
!1763 = !DILocation(line: 447, column: 38, scope: !1762, atomGroup: 46, atomRank: 2)
!1764 = !DILocation(line: 447, column: 38, scope: !1762, atomGroup: 46, atomRank: 1)
!1765 = !DILocation(line: 448, column: 13, scope: !1766)
!1766 = distinct !DILexicalBlock(scope: !1762, file: !104, line: 447, column: 44)
!1767 = !DILocation(line: 449, column: 9, scope: !1766)
!1768 = !DILocation(line: 451, column: 9, scope: !1769)
!1769 = distinct !DILexicalBlock(scope: !1477, file: !104, line: 451, column: 9)
!1770 = !DILocation(line: 451, column: 9, scope: !1769, atomGroup: 47, atomRank: 2)
!1771 = !DILocation(line: 451, column: 9, scope: !1769, atomGroup: 47, atomRank: 1)
!1772 = !DILocation(line: 452, column: 9, scope: !1773)
!1773 = distinct !DILexicalBlock(scope: !1769, file: !104, line: 451, column: 17)
!1774 = !DILocation(line: 453, column: 5, scope: !1773)
!1775 = !DILocation(line: 455, column: 5, scope: !1477)
!1776 = !DILocation(line: 456, column: 5, scope: !1477)
!1777 = !DILocation(line: 458, column: 5, scope: !1477)
!1778 = !DILocation(line: 459, column: 5, scope: !1477)
!1779 = !DILocation(line: 461, column: 1, scope: !1477)
!1780 = !DILocation(line: 460, column: 5, scope: !1477, atomGroup: 49, atomRank: 1)
!1781 = !DISubprogram(name: "ColorFade_StartIn", scope: !90, file: !90, line: 139, type: !1472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1782 = !DISubprogram(name: "Gfx_BeginFrame", scope: !90, file: !90, line: 133, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1783 = !DISubprogram(name: "Pad_Update", scope: !1784, file: !1784, line: 145, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1784 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3")
!1785 = !DISubprogram(name: "Snd_Update", scope: !90, file: !90, line: 131, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1786 = !DISubprogram(name: "ColorFade_Update", scope: !90, file: !90, line: 141, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1787 = !DISubprogram(name: "ColorFade_Draw", scope: !90, file: !90, line: 142, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1788 = !DISubprogram(name: "Port_UltimateDeckList", scope: !6, file: !6, line: 49, type: !1789, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1789 = !DISubroutineType(types: !1790)
!1790 = !{null, !1791}
!1791 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1792, size: 64)
!1792 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1482)
!1793 = !DISubprogram(name: "Port_UltimateDeckPublish", scope: !6, file: !6, line: 50, type: !1794, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1794 = !DISubroutineType(types: !1795)
!1795 = !{null, !5, !26}
!1796 = !DISubprogram(name: "Gfx_EndFrame", scope: !90, file: !90, line: 134, type: !1797, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1797 = !DISubroutineType(types: !1798)
!1798 = !{null, !24}
!1799 = !DISubprogram(name: "Dma_Flush", scope: !90, file: !90, line: 135, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1800 = !DISubprogram(name: "File_Stub264D90", scope: !90, file: !90, line: 137, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1801 = !DISubprogram(name: "ColorFade_IsInDone", scope: !90, file: !90, line: 143, type: !771, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1802 = !DISubprogram(name: "ColorFade_IsFadingOut", scope: !90, file: !90, line: 145, type: !771, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1803 = !DISubprogram(name: "Bgm_FadeOutStep", scope: !90, file: !90, line: 129, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1804 = !DISubprogram(name: "Voice_FadeOutStep", scope: !90, file: !90, line: 128, type: !1797, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1805 = !DISubprogram(name: "ColorFade_IsOutDone", scope: !90, file: !90, line: 144, type: !771, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1806 = !DISubprogram(name: "Dma_ResetBuffers", scope: !90, file: !90, line: 136, type: !243, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
