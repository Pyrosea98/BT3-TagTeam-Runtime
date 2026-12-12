; ModuleID = '/tmp/bt3/src/menu/menu_a_b.c'
source_filename = "/tmp/bt3/src/menu/menu_a_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@sMenuChipCount = internal unnamed_addr global i32 0, align 4, !dbg !0
@sMenuChipRaw = internal unnamed_addr global [512 x i32] zeroinitializer, align 16, !dbg !98
@sMenuChipChara = internal unnamed_addr global [512 x i32] zeroinitializer, align 16, !dbg !106
@sMenuChipCostume = internal unnamed_addr global [512 x i32] zeroinitializer, align 16, !dbg !109
@sMenuChipTex = internal unnamed_addr global [512 x i32] zeroinitializer, align 16, !dbg !103
@gMenuArc0 = dso_local local_unnamed_addr global i32 0, align 4, !dbg !30
@gMenuArc1 = dso_local local_unnamed_addr global i32 0, align 4, !dbg !34
@gMenuArc2 = dso_local local_unnamed_addr global i32 0, align 4, !dbg !36
@gMenuArc3 = dso_local local_unnamed_addr global i32 0, align 4, !dbg !38
@gMenuArc4 = dso_local local_unnamed_addr global i32 0, align 4, !dbg !40
@gMenuArc5 = dso_local local_unnamed_addr global i32 0, align 4, !dbg !42
@gMenuArc6 = dso_local local_unnamed_addr global i32 0, align 4, !dbg !44
@gMenuArc7 = dso_local local_unnamed_addr global i32 0, align 4, !dbg !46
@gMenuArc8 = dso_local local_unnamed_addr global i32 0, align 4, !dbg !48
@gMenuArc9 = dso_local local_unnamed_addr global i32 0, align 4, !dbg !50
@gMenuArc10 = dso_local local_unnamed_addr global i32 0, align 4, !dbg !52
@gMenuArc11 = dso_local local_unnamed_addr global i32 0, align 4, !dbg !54
@gMenuArc12 = dso_local local_unnamed_addr global i32 0, align 4, !dbg !56
@Progress_Main.probed = internal unnamed_addr global i1 false, align 4, !dbg !111
@.str = private unnamed_addr constant [16 x i8] c"BT3_STORY_PROBE\00", align 1, !dbg !81
@gProgress = external local_unnamed_addr global i32, align 4
@.str.1 = private unnamed_addr constant [22 x i8] c"BT3_STORY_CHAIN_PROBE\00", align 1, !dbg !86
@Progress_Main.done = internal unnamed_addr global i1 false, align 4, !dbg !112
@.str.2 = private unnamed_addr constant [21 x i8] c"BT3_STORY_WISH_PROBE\00", align 1, !dbg !93
@gPortTboSpar = external local_unnamed_addr global i32, align 4
@gPortScreen = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Port_MenuChip(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !121 {
  %3 = alloca ptr addrspace(271), align 4, !DIAssignID !132
    #dbg_assign(i1 poison, !131, !DIExpression(), !132, ptr %3, !DIExpression(), !133)
    #dbg_value(i32 %0, !126, !DIExpression(), !133)
    #dbg_value(i32 %1, !127, !DIExpression(), !133)
    #dbg_value(i32 -1, !129, !DIExpression(), !133)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !134
  %4 = add i32 %0, -291, !dbg !135
  %5 = icmp ult i32 %4, -130, !dbg !135
  br i1 %5, label %58, label %6, !dbg !135

6:                                                ; preds = %2
  %7 = load i32, ptr @sMenuChipCount, align 4
    #dbg_value(i32 -1, !129, !DIExpression(), !133)
    #dbg_value(i32 0, !128, !DIExpression(), !133)
  %8 = icmp sgt i32 %7, 0, !dbg !137
  br i1 %8, label %9, label %36, !dbg !139

9:                                                ; preds = %6
  %10 = zext nneg i32 %7 to i64, !dbg !140
  br label %11, !dbg !141

11:                                               ; preds = %9, %29
  %12 = phi i64 [ 0, %9 ], [ %34, %29 ]
  %13 = phi i32 [ -1, %9 ], [ %33, %29 ]
    #dbg_value(i32 %13, !129, !DIExpression(), !133)
    #dbg_value(i64 %12, !128, !DIExpression(), !133)
  %14 = getelementptr inbounds nuw ptr addrspace(271), ptr @sMenuChipRaw, i64 %12, !dbg !142
  %15 = load ptr addrspace(271), ptr %14, align 4, !dbg !142
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !145
  br i1 %16, label %29, label %17, !dbg !146

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i32, ptr @sMenuChipChara, i64 %12, !dbg !147
  %19 = load i32, ptr %18, align 4, !dbg !147
  %20 = icmp eq i32 %19, %0, !dbg !148
  br i1 %20, label %21, label %29, !dbg !149

21:                                               ; preds = %17
  %22 = getelementptr inbounds nuw i32, ptr @sMenuChipCostume, i64 %12, !dbg !150
  %23 = load i32, ptr %22, align 4, !dbg !150
  %24 = icmp eq i32 %23, %1, !dbg !151
  br i1 %24, label %25, label %29, !dbg !152

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw ptr addrspace(271), ptr @sMenuChipTex, i64 %12, !dbg !153
  %27 = load ptr addrspace(271), ptr %26, align 4, !dbg !155
  %28 = addrspacecast ptr addrspace(271) %27 to ptr, !dbg !156
  br label %58, !dbg !157

29:                                               ; preds = %21, %17, %11
  %30 = icmp slt i32 %13, 0
  %31 = select i1 %16, i1 %30, i1 false, !dbg !158
  %32 = trunc nuw nsw i64 %12 to i32, !dbg !158
  %33 = select i1 %31, i32 %32, i32 %13, !dbg !158
    #dbg_value(i32 %33, !129, !DIExpression(), !133)
  %34 = add nuw nsw i64 %12, 1, !dbg !160
    #dbg_value(i64 %34, !128, !DIExpression(), !133)
  %35 = icmp eq i64 %34, %10, !dbg !140
  br i1 %35, label %36, label %11, !dbg !161, !llvm.loop !162

36:                                               ; preds = %29, %6
  %37 = phi i32 [ -1, %6 ], [ %33, %29 ], !dbg !133
  %38 = icmp slt i32 %37, 0, !dbg !164
  %39 = icmp slt i32 %7, 512
  %40 = and i1 %38, %39, !dbg !166
  br i1 %40, label %41, label %43, !dbg !166

41:                                               ; preds = %36
  %42 = add nsw i32 %7, 1, !dbg !167
  store i32 %42, ptr @sMenuChipCount, align 4, !dbg !169
    #dbg_value(i32 %7, !129, !DIExpression(), !133)
  br label %43, !dbg !170

43:                                               ; preds = %41, %36
  %44 = phi i32 [ %7, %41 ], [ %37, %36 ], !dbg !133
    #dbg_value(i32 %44, !129, !DIExpression(), !133)
  %45 = icmp slt i32 %44, 0, !dbg !171
  br i1 %45, label %58, label %46, !dbg !173

46:                                               ; preds = %43
  %47 = tail call ptr @Port_Beta8LoadChipBundle(i32 noundef %0) #4, !dbg !174
  %48 = addrspacecast ptr %47 to ptr addrspace(271), !dbg !175
    #dbg_value(ptr addrspace(271) %48, !130, !DIExpression(), !133)
  %49 = icmp eq ptr addrspace(271) %48, null, !dbg !176
  br i1 %49, label %58, label %50, !dbg !177

50:                                               ; preds = %46
  store ptr addrspace(271) %48, ptr %3, align 4, !dbg !178, !DIAssignID !179
    #dbg_assign(ptr addrspace(271) %48, !131, !DIExpression(), !179, ptr %3, !DIExpression(), !133)
  call void @Res_RelocateOffsets(ptr noundef nonnull %3, ptr noundef %47, ptr noundef %47) #4, !dbg !180
  %51 = zext nneg i32 %44 to i64, !dbg !181
  %52 = getelementptr inbounds nuw ptr addrspace(271), ptr @sMenuChipRaw, i64 %51, !dbg !181
  store ptr addrspace(271) %48, ptr %52, align 4, !dbg !182
  %53 = load ptr addrspace(271), ptr %3, align 4, !dbg !183
  %54 = getelementptr inbounds nuw ptr addrspace(271), ptr @sMenuChipTex, i64 %51, !dbg !184
  store ptr addrspace(271) %53, ptr %54, align 4, !dbg !185
  %55 = getelementptr inbounds nuw i32, ptr @sMenuChipChara, i64 %51, !dbg !186
  store i32 %0, ptr %55, align 4, !dbg !187
  %56 = getelementptr inbounds nuw i32, ptr @sMenuChipCostume, i64 %51, !dbg !188
  store i32 %1, ptr %56, align 4, !dbg !189
  %57 = addrspacecast ptr addrspace(271) %53 to ptr, !dbg !190
  br label %58, !dbg !191

58:                                               ; preds = %43, %46, %2, %50, %25
  %59 = phi ptr [ %57, %50 ], [ %28, %25 ], [ null, %2 ], [ null, %46 ], [ null, %43 ], !dbg !133
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !192
  ret ptr %59, !dbg !193
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !194 dso_local ptr @Port_Beta8LoadChipBundle(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !199 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @Progress_Main(i32 noundef %0) local_unnamed_addr #0 !dbg !60 {
    #dbg_value(i32 %0, !64, !DIExpression(), !202)
    #dbg_value(i32 0, !65, !DIExpression(), !202)
  tail call void @Pad_SetRepeat(i32 noundef 40, i32 noundef 3) #4, !dbg !203
  %2 = tail call ptr @getenv(ptr noundef nonnull @.str) #4, !dbg !204
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !205
    #dbg_value(ptr addrspace(271) %3, !69, !DIExpression(), !206)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !207
  %5 = load i1, ptr @Progress_Main.probed, align 4
  %6 = select i1 %4, i1 true, i1 %5, !dbg !209
  br i1 %6, label %26, label %7, !dbg !209

7:                                                ; preds = %1
  store i1 true, ptr @Progress_Main.probed, align 4, !dbg !210
  %8 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !212
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !213
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !214
  %11 = and i32 %10, -65, !dbg !215
  store i32 %11, ptr addrspace(271) %9, align 4, !dbg !216
  %12 = tail call ptr @getenv(ptr noundef nonnull @.str.1) #4, !dbg !217
  %13 = icmp eq ptr %12, null, !dbg !219
  br i1 %13, label %16, label %14, !dbg !220

14:                                               ; preds = %7
  tail call void @Port_StoryChoose(i32 noundef 4) #4, !dbg !221
  tail call void @Port_StoryFightStarted() #4, !dbg !223
  %15 = tail call i32 @Port_StoryResult(i32 noundef 0, i32 noundef 1, i32 noundef 1) #4, !dbg !224
  br label %18, !dbg !225

16:                                               ; preds = %7
  %17 = tail call i32 @atoi(ptr noundef %2) #4, !dbg !226
  tail call void @Port_StoryChoose(i32 noundef %17) #4, !dbg !227
  br label %18

18:                                               ; preds = %16, %14
  %19 = tail call i32 @Port_ModesChoosePlayers(i32 noundef 0, i32 noundef 1) #4, !dbg !228
  %20 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !229
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 24, !dbg !230
  store i32 %19, ptr addrspace(271) %21, align 4, !dbg !231
  %22 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !232
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 1568, !dbg !233
  store i32 0, ptr addrspace(271) %23, align 4, !dbg !234
  %24 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !235
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1572, !dbg !236
  store i32 1, ptr addrspace(271) %25, align 4, !dbg !237
  br label %26, !dbg !238

26:                                               ; preds = %18, %1
  %27 = tail call ptr @getenv(ptr noundef nonnull @.str.2) #4, !dbg !239
  %28 = icmp eq ptr %27, null, !dbg !242
  %29 = load i1, ptr @Progress_Main.done, align 4
  %30 = select i1 %28, i1 true, i1 %29, !dbg !243
  br i1 %30, label %36, label %31, !dbg !243

31:                                               ; preds = %26
  store i1 true, ptr @Progress_Main.done, align 4, !dbg !244
  %32 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !246
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 20, !dbg !247
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !248
  %35 = and i32 %34, -65, !dbg !249
  store i32 %35, ptr addrspace(271) %33, align 4, !dbg !250
  tail call void @Port_StoryWishScene() #4, !dbg !251
  br label %36, !dbg !252

36:                                               ; preds = %31, %26
  %37 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !253
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 20, !dbg !255
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !255
  %40 = and i32 %39, 64, !dbg !256
  %41 = icmp eq i32 %40, 0, !dbg !257
  br i1 %41, label %47, label %42, !dbg !258

42:                                               ; preds = %36
  tail call void @FirstRun_Main() #4, !dbg !259
  %43 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !261
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 20, !dbg !262
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !263
  %46 = and i32 %45, -65, !dbg !264
  store i32 %46, ptr addrspace(271) %44, align 4, !dbg !265
  br label %47, !dbg !266

47:                                               ; preds = %42, %36
  %48 = tail call i32 @BattleResult_GetFlags() #4, !dbg !267
    #dbg_value(i32 %48, !66, !DIExpression(), !202)
  %49 = tail call i32 @BattleResult_GetReason() #4, !dbg !268
    #dbg_value(i32 %49, !67, !DIExpression(), !202)
  br label %50, !dbg !269

50:                                               ; preds = %57, %47
  %51 = tail call i32 @Port_StoryWishPending() #4, !dbg !271
  %52 = icmp eq i32 %51, 0, !dbg !275
  br i1 %52, label %54, label %53, !dbg !276

53:                                               ; preds = %50
  tail call void @Port_StoryWishScene() #4, !dbg !277
  br label %54, !dbg !277

54:                                               ; preds = %53, %50
  %55 = tail call i32 @Port_StoryInterludeAdvance() #4, !dbg !278
  %56 = icmp eq i32 %55, 0, !dbg !280
  br i1 %56, label %67, label %57, !dbg !281

57:                                               ; preds = %54
  %58 = tail call i32 @Port_ModesChoosePlayers(i32 noundef 0, i32 noundef 1) #4, !dbg !282
  %59 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !283
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 24, !dbg !284
  store i32 %58, ptr addrspace(271) %60, align 4, !dbg !285
  %61 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !286
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %61, i32 1568, !dbg !287
  store i32 0, ptr addrspace(271) %62, align 4, !dbg !288
  %63 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !289
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 1572, !dbg !290
  store i32 1, ptr addrspace(271) %64, align 4, !dbg !291
  %65 = tail call i32 @Duel_Main() #4, !dbg !292
  %66 = icmp eq i32 %65, 0, !dbg !294
  br i1 %66, label %50, label %326, !dbg !295

67:                                               ; preds = %54
  %68 = tail call i32 @Port_StoryWishPending() #4, !dbg !296
  %69 = icmp eq i32 %68, 0, !dbg !299
  br i1 %69, label %71, label %70, !dbg !300

70:                                               ; preds = %67
  tail call void @Port_StoryWishScene() #4, !dbg !301
  br label %71, !dbg !301

71:                                               ; preds = %70, %67
  %72 = tail call i32 @Port_StoryTakeReturn() #4, !dbg !302
  %73 = icmp eq i32 %72, 0, !dbg !303
  br i1 %73, label %107, label %74, !dbg !304

74:                                               ; preds = %71
  tail call void @Port_StoryMusicEnd() #4, !dbg !305
  %75 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !307
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 24, !dbg !308
  store i32 4, ptr addrspace(271) %76, align 4, !dbg !309
  tail call void @Port_ModMenuReturnFromStory() #4, !dbg !310
  %77 = load ptr addrspace(271), ptr @gMenuArc2, align 4, !dbg !311
  %78 = icmp eq ptr addrspace(271) %77, null, !dbg !313
  br i1 %78, label %79, label %87, !dbg !314

79:                                               ; preds = %74
  %80 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !315
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %80, i32 4, !dbg !316
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !316
  %83 = add nsw i32 %82, 12, !dbg !317
  %84 = tail call ptr @File_LoadSync(i32 noundef %83, ptr noundef null, i32 noundef 0) #4, !dbg !318
  %85 = addrspacecast ptr %84 to ptr addrspace(271), !dbg !319
  store ptr addrspace(271) %85, ptr @gMenuArc2, align 4, !dbg !320
  %86 = icmp eq ptr addrspace(271) %85, null, !dbg !321
  br i1 %86, label %176, label %87, !dbg !322

87:                                               ; preds = %74, %79
  %88 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !323
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 52, !dbg !324
  %90 = load i32, ptr addrspace(271) %89, align 4, !dbg !325
    #dbg_value(i32 %90, !73, !DIExpression(), !326)
  %91 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 56, !dbg !327
  %92 = load i32, ptr addrspace(271) %91, align 4, !dbg !328
    #dbg_value(i32 %92, !80, !DIExpression(), !326)
  store i32 0, ptr addrspace(271) %89, align 4, !dbg !329
  %93 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !330
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %93, i32 56, !dbg !331
  store i32 0, ptr addrspace(271) %94, align 4, !dbg !332
  %95 = tail call i32 @HistResult_Run(i32 noundef 3) #4, !dbg !333
  %96 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !334
  %97 = getelementptr inbounds nuw i8, ptr addrspace(271) %96, i32 28, !dbg !335
  store i32 8, ptr addrspace(271) %97, align 4, !dbg !336
  %98 = tail call i32 @HistSave_Run(i32 noundef 4) #4, !dbg !337
  %99 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !338
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %99, i32 52, !dbg !339
  store i32 %90, ptr addrspace(271) %100, align 4, !dbg !340
  %101 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !341
  %102 = getelementptr inbounds nuw i8, ptr addrspace(271) %101, i32 56, !dbg !342
  store i32 %92, ptr addrspace(271) %102, align 4, !dbg !343
  %103 = load ptr addrspace(271), ptr @gMenuArc2, align 4, !dbg !344
  %104 = icmp eq ptr addrspace(271) %103, null, !dbg !346
  br i1 %104, label %176, label %105, !dbg !347

105:                                              ; preds = %87
  %106 = addrspacecast ptr addrspace(271) %103 to ptr, !dbg !348
  tail call void @Heap_Free(ptr noundef %106) #4, !dbg !350
  store ptr addrspace(271) null, ptr @gMenuArc2, align 4, !dbg !351
  br label %176, !dbg !352

107:                                              ; preds = %71
    #dbg_value(i32 %48, !66, !DIExpression(), !202)
  %108 = and i32 %48, 8, !dbg !353
  %109 = icmp eq i32 %108, 0, !dbg !355
  br i1 %109, label %176, label %110, !dbg !356

110:                                              ; preds = %107
  %111 = and i32 %49, 8, !dbg !357
  %112 = icmp eq i32 %111, 0, !dbg !360
  br i1 %112, label %126, label %113, !dbg !361

113:                                              ; preds = %110
  %114 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !362
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %114, i32 20, !dbg !364
  %116 = load i32, ptr addrspace(271) %115, align 4, !dbg !365
  %117 = and i32 %116, -17, !dbg !366
  store i32 %117, ptr addrspace(271) %115, align 4, !dbg !367
  %118 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !368
  %119 = getelementptr inbounds nuw i8, ptr addrspace(271) %118, i32 20, !dbg !369
  %120 = load i32, ptr addrspace(271) %119, align 4, !dbg !370
  %121 = and i32 %120, -33, !dbg !371
  store i32 %121, ptr addrspace(271) %119, align 4, !dbg !372
  %122 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !373
  %123 = getelementptr inbounds nuw i8, ptr addrspace(271) %122, i32 24, !dbg !374
  store i32 4, ptr addrspace(271) %123, align 4, !dbg !375
  %124 = and i32 %49, 16
  %125 = icmp eq i32 %124, 0
  br label %167, !dbg !376

126:                                              ; preds = %110
  %127 = and i32 %49, 16, !dbg !377
  %128 = icmp eq i32 %127, 0, !dbg !379
  br i1 %128, label %145, label %129, !dbg !380

129:                                              ; preds = %126
  %130 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !381
  %131 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 24, !dbg !384
  %132 = load i32, ptr addrspace(271) %131, align 4, !dbg !384
  %133 = add i32 %132, -38, !dbg !385
  %134 = icmp ult i32 %133, 4, !dbg !385
  br i1 %134, label %135, label %141, !dbg !385

135:                                              ; preds = %129
  %136 = getelementptr inbounds nuw i8, ptr addrspace(271) %130, i32 1572, !dbg !386
  %137 = load i32, ptr addrspace(271) %136, align 4, !dbg !386
  %138 = icmp eq i32 %137, 0, !dbg !389
  br i1 %138, label %140, label %139, !dbg !390

139:                                              ; preds = %135
  store i32 40, ptr addrspace(271) %131, align 4, !dbg !391
  br label %167, !dbg !393

140:                                              ; preds = %135
  store i32 39, ptr addrspace(271) %131, align 4, !dbg !394
  br label %167

141:                                              ; preds = %129
  %142 = and i32 %132, -2, !dbg !396
  %143 = icmp eq i32 %142, 44, !dbg !396
  br i1 %143, label %144, label %167, !dbg !396

144:                                              ; preds = %141
  store i32 45, ptr addrspace(271) %131, align 4, !dbg !398
  br label %167, !dbg !400

145:                                              ; preds = %126
  %146 = and i32 %49, 128, !dbg !401
  %147 = icmp eq i32 %146, 0, !dbg !403
  br i1 %147, label %151, label %148, !dbg !404

148:                                              ; preds = %145
  %149 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !405
  %150 = getelementptr inbounds nuw i8, ptr addrspace(271) %149, i32 24, !dbg !407
  store i32 38, ptr addrspace(271) %150, align 4, !dbg !408
  br label %175, !dbg !409

151:                                              ; preds = %145
  %152 = and i32 %49, 2048, !dbg !410
  %153 = icmp eq i32 %152, 0, !dbg !412
  br i1 %153, label %157, label %154, !dbg !413

154:                                              ; preds = %151
  %155 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !414
  %156 = getelementptr inbounds nuw i8, ptr addrspace(271) %155, i32 24, !dbg !416
  store i32 6, ptr addrspace(271) %156, align 4, !dbg !417
  br label %175, !dbg !418

157:                                              ; preds = %151
  %158 = and i32 %49, 4096, !dbg !419
  %159 = icmp eq i32 %158, 0, !dbg !421
  br i1 %159, label %175, label %160, !dbg !422

160:                                              ; preds = %157
  %161 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !423
  %162 = getelementptr inbounds nuw i8, ptr addrspace(271) %161, i32 24, !dbg !425
  store i32 56, ptr addrspace(271) %162, align 4, !dbg !426
  %163 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !427
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %163, i32 1676, !dbg !428
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !429
  %166 = or i32 %165, 1, !dbg !430
  store i32 %166, ptr addrspace(271) %164, align 4, !dbg !431
  br label %175, !dbg !432

167:                                              ; preds = %141, %144, %139, %140, %113
  %168 = phi i1 [ false, %141 ], [ false, %144 ], [ false, %139 ], [ false, %140 ], [ %125, %113 ]
  %169 = load i32, ptr @gPortTboSpar, align 4, !dbg !433
  %170 = icmp eq i32 %169, 0, !dbg !436
  %171 = select i1 %170, i1 true, i1 %168, !dbg !437
  br i1 %171, label %175, label %172, !dbg !437

172:                                              ; preds = %167
  store i32 1, ptr @gPortScreen, align 4, !dbg !438
  %173 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !440
  %174 = getelementptr inbounds nuw i8, ptr addrspace(271) %173, i32 24, !dbg !441
  store i32 80, ptr addrspace(271) %174, align 4, !dbg !442
  br label %175, !dbg !443

175:                                              ; preds = %148, %157, %160, %154, %172, %167
  store i32 0, ptr @gPortTboSpar, align 4, !dbg !444
  br label %176, !dbg !445

176:                                              ; preds = %79, %105, %87, %175, %107
  %177 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !446
  %178 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 24, !dbg !448
  %179 = load i32, ptr addrspace(271) %178, align 4, !dbg !448
  %180 = icmp eq i32 %179, 1, !dbg !449
  br i1 %180, label %186, label %181, !dbg !450

181:                                              ; preds = %176
  %182 = icmp eq i32 %179, 4, !dbg !451
  %183 = load ptr addrspace(271), ptr @gMenuArc1, align 4
  %184 = icmp eq ptr addrspace(271) %183, null
  %185 = select i1 %182, i1 %184, i1 false, !dbg !452
  br i1 %185, label %189, label %195, !dbg !452

186:                                              ; preds = %176
  %187 = load ptr addrspace(271), ptr @gMenuArc1, align 4, !dbg !453
  %188 = icmp eq ptr addrspace(271) %187, null, !dbg !456
  br i1 %188, label %189, label %195, !dbg !457

189:                                              ; preds = %181, %186
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %177, i32 4, !dbg !458
  %191 = load i32, ptr addrspace(271) %190, align 4, !dbg !458
  %192 = add nsw i32 %191, 1, !dbg !460
  %193 = tail call ptr @File_LoadSync(i32 noundef %192, ptr noundef null, i32 noundef 0) #4, !dbg !461
  %194 = addrspacecast ptr %193 to ptr addrspace(271), !dbg !462
  store ptr addrspace(271) %194, ptr @gMenuArc1, align 4, !dbg !463
  br label %195, !dbg !464

195:                                              ; preds = %186, %189, %181
  tail call void @Snd_LoadBankFile(i32 noundef 2, i32 noundef 332) #4, !dbg !465
  br label %196, !dbg !466

196:                                              ; preds = %252, %195
    #dbg_value(i32 0, !65, !DIExpression(), !202)
  %197 = tail call i32 @Port_CoopTraining() #4, !dbg !467
  %198 = icmp eq i32 %197, 0, !dbg !470
  %199 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !471
  br i1 %198, label %206, label %200, !dbg !472

200:                                              ; preds = %196
  %201 = getelementptr inbounds nuw i8, ptr addrspace(271) %199, i32 24, !dbg !473
  %202 = load i32, ptr addrspace(271) %201, align 4, !dbg !473
  %203 = icmp eq i32 %202, 45, !dbg !474
  br i1 %203, label %204, label %206, !dbg !475

204:                                              ; preds = %200
  store i32 40, ptr addrspace(271) %201, align 4, !dbg !476
  %205 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !471
  br label %206, !dbg !477

206:                                              ; preds = %204, %200, %196
  %207 = phi ptr addrspace(271) [ %205, %204 ], [ %199, %200 ], [ %199, %196 ], !dbg !471
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %207, i32 24, !dbg !478
  %209 = load i32, ptr addrspace(271) %208, align 4, !dbg !479
  switch i32 %209, label %252 [
    i32 2, label %210
    i32 1, label %213
    i32 4, label %229
    i32 6, label %240
    i32 7, label %240
    i32 8, label %240
    i32 9, label %240
    i32 10, label %240
    i32 13, label %243
    i32 14, label %243
    i32 15, label %243
    i32 16, label %243
    i32 17, label %243
    i32 18, label %243
    i32 19, label %243
    i32 20, label %243
    i32 21, label %243
    i32 22, label %243
    i32 23, label %243
    i32 24, label %243
    i32 25, label %243
    i32 26, label %243
    i32 27, label %243
    i32 28, label %243
    i32 29, label %243
    i32 30, label %243
    i32 33, label %246
    i32 34, label %246
    i32 35, label %246
    i32 38, label %249
    i32 39, label %249
    i32 40, label %249
    i32 41, label %249
    i32 44, label %253
    i32 45, label %253
    i32 48, label %256
    i32 49, label %256
    i32 50, label %256
    i32 53, label %257
    i32 54, label %257
    i32 55, label %257
    i32 56, label %257
    i32 60, label %260
    i32 62, label %261
    i32 70, label %262
    i32 80, label %263
  ], !dbg !480

210:                                              ; preds = %206
  tail call void @PadWatch_SetEnabled(i32 noundef 0) #4, !dbg !481
  tail call void @Movie_PlayOpening() #4, !dbg !483
  tail call void @PadWatch_SetEnabled(i32 noundef 1) #4, !dbg !484
  %211 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !485
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %211, i32 24, !dbg !486
  store i32 1, ptr addrspace(271) %212, align 4, !dbg !487
  br label %252, !dbg !488

213:                                              ; preds = %206
  %214 = tail call i32 @Port_EsenciaTitleMusic() #4, !dbg !489
  %215 = icmp eq i32 %214, 0, !dbg !492
  br i1 %215, label %216, label %217, !dbg !493

216:                                              ; preds = %213
  tail call void @Bgm_Play(i32 noundef 68374) #4, !dbg !494
  br label %217, !dbg !494

217:                                              ; preds = %216, %213
  %218 = tail call i32 @Title_Run(i32 noundef 1) #4, !dbg !495
    #dbg_value(i32 %218, !68, !DIExpression(), !202)
  tail call void @Adx_StopAll() #4, !dbg !496
  switch i32 %218, label %219 [
    i32 1, label %266
    i32 2, label %222
  ], !dbg !497

219:                                              ; preds = %217
  %220 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !498
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %220, i32 24, !dbg !500
  store i32 4, ptr addrspace(271) %221, align 4, !dbg !501
  br label %252, !dbg !502

222:                                              ; preds = %217
  %223 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !503
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %223, i32 24, !dbg !504
  store i32 2, ptr addrspace(271) %224, align 4, !dbg !505
  %225 = load ptr addrspace(271), ptr @gMenuArc1, align 4, !dbg !506
  %226 = icmp eq ptr addrspace(271) %225, null, !dbg !508
  br i1 %226, label %252, label %227, !dbg !509

227:                                              ; preds = %222
  %228 = addrspacecast ptr addrspace(271) %225 to ptr, !dbg !510
  tail call void @Heap_Free(ptr noundef %228) #4, !dbg !512
  store ptr addrspace(271) null, ptr @gMenuArc1, align 4, !dbg !513
  br label %252, !dbg !514

229:                                              ; preds = %206
  tail call void @Bgm_Play(i32 noundef 68374) #4, !dbg !515
  %230 = tail call i32 @MainMenu_Run(i32 noundef 2) #4, !dbg !516
  %231 = icmp eq i32 %230, 0, !dbg !518
  tail call void @Adx_StopAll() #4, !dbg !519
  br i1 %231, label %237, label %232, !dbg !520

232:                                              ; preds = %229
  %233 = load ptr addrspace(271), ptr @gMenuArc1, align 4, !dbg !521
  %234 = icmp eq ptr addrspace(271) %233, null, !dbg !524
  br i1 %234, label %252, label %235, !dbg !525

235:                                              ; preds = %232
  %236 = addrspacecast ptr addrspace(271) %233 to ptr, !dbg !526
  tail call void @Heap_Free(ptr noundef %236) #4, !dbg !528
  store ptr addrspace(271) null, ptr @gMenuArc1, align 4, !dbg !529
  br label %252, !dbg !530

237:                                              ; preds = %229
  %238 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !531
  %239 = getelementptr inbounds nuw i8, ptr addrspace(271) %238, i32 24, !dbg !533
  store i32 1, ptr addrspace(271) %239, align 4, !dbg !534
  br label %252

240:                                              ; preds = %206, %206, %206, %206, %206
  %241 = tail call i32 @Hist_Main() #4, !dbg !535
  %242 = icmp eq i32 %241, 0, !dbg !537
  br i1 %242, label %252, label %266, !dbg !538

243:                                              ; preds = %206, %206, %206, %206, %206, %206, %206, %206, %206, %206, %206, %206, %206, %206, %206, %206, %206, %206
  %244 = tail call i32 @Ub_Main() #4, !dbg !539
  %245 = icmp eq i32 %244, 0, !dbg !541
  br i1 %245, label %252, label %266, !dbg !542

246:                                              ; preds = %206, %206, %206
  %247 = tail call i32 @Tour_Main() #4, !dbg !543
  %248 = icmp eq i32 %247, 0, !dbg !545
  br i1 %248, label %252, label %266, !dbg !546

249:                                              ; preds = %206, %206, %206, %206
  %250 = tail call i32 @Duel_Main() #4, !dbg !547
  %251 = icmp eq i32 %250, 0, !dbg !549
  br i1 %251, label %252, label %266, !dbg !550

252:                                              ; preds = %249, %246, %243, %257, %240, %263, %253, %210, %256, %260, %261, %262, %206, %222, %227, %219, %232, %235, %237
  br label %196, !dbg !467

253:                                              ; preds = %206, %206
  %254 = tail call i32 @TrainMode_Main() #4, !dbg !551
  %255 = icmp eq i32 %254, 0, !dbg !553
  br i1 %255, label %252, label %266, !dbg !554

256:                                              ; preds = %206, %206, %206
  tail call void @EvoMode_Main() #4, !dbg !555
  br label %252, !dbg !556

257:                                              ; preds = %206, %206, %206, %206
  %258 = tail call i32 @Dc_Main() #4, !dbg !557
  %259 = icmp eq i32 %258, 0, !dbg !559
  br i1 %259, label %252, label %266, !dbg !560

260:                                              ; preds = %206
  tail call void @CharRefMode_Main() #4, !dbg !561
  br label %252, !dbg !562

261:                                              ; preds = %206
  tail call void @OptMode_Main() #4, !dbg !563
  br label %252, !dbg !564

262:                                              ; preds = %206
  tail call void @Shen_Main() #4, !dbg !565
  br label %252, !dbg !566

263:                                              ; preds = %206
  %264 = tail call i32 @PortScreen_Main() #4, !dbg !567
  %265 = icmp eq i32 %264, 0, !dbg !569
  br i1 %265, label %252, label %266, !dbg !570

266:                                              ; preds = %253, %217, %263, %240, %257, %243, %246, %249
    #dbg_value(i32 1, !65, !DIExpression(), !202)
  tail call void @Port_ModesFightLog() #4, !dbg !571
  tail call void @Pad_SetRepeat(i32 noundef 20, i32 noundef 1) #4, !dbg !573
  tail call void @Snd_UnloadBank(i32 noundef 2) #4, !dbg !574
  %267 = load ptr addrspace(271), ptr @gMenuArc0, align 4, !dbg !575
  %268 = icmp eq ptr addrspace(271) %267, null, !dbg !577
  br i1 %268, label %271, label %269, !dbg !578

269:                                              ; preds = %266
  %270 = addrspacecast ptr addrspace(271) %267 to ptr, !dbg !579
  tail call void @Heap_Free(ptr noundef %270) #4, !dbg !581
  store ptr addrspace(271) null, ptr @gMenuArc0, align 4, !dbg !582
  br label %271, !dbg !583

271:                                              ; preds = %269, %266
  %272 = load ptr addrspace(271), ptr @gMenuArc1, align 4, !dbg !584
  %273 = icmp eq ptr addrspace(271) %272, null, !dbg !586
  br i1 %273, label %276, label %274, !dbg !587

274:                                              ; preds = %271
  %275 = addrspacecast ptr addrspace(271) %272 to ptr, !dbg !588
  tail call void @Heap_Free(ptr noundef %275) #4, !dbg !590
  store ptr addrspace(271) null, ptr @gMenuArc1, align 4, !dbg !591
  br label %276, !dbg !592

276:                                              ; preds = %274, %271
  %277 = load ptr addrspace(271), ptr @gMenuArc2, align 4, !dbg !593
  %278 = icmp eq ptr addrspace(271) %277, null, !dbg !595
  br i1 %278, label %281, label %279, !dbg !596

279:                                              ; preds = %276
  %280 = addrspacecast ptr addrspace(271) %277 to ptr, !dbg !597
  tail call void @Heap_Free(ptr noundef %280) #4, !dbg !599
  store ptr addrspace(271) null, ptr @gMenuArc2, align 4, !dbg !600
  br label %281, !dbg !601

281:                                              ; preds = %279, %276
  %282 = load ptr addrspace(271), ptr @gMenuArc3, align 4, !dbg !602
  %283 = icmp eq ptr addrspace(271) %282, null, !dbg !604
  br i1 %283, label %286, label %284, !dbg !605

284:                                              ; preds = %281
  %285 = addrspacecast ptr addrspace(271) %282 to ptr, !dbg !606
  tail call void @Heap_Free(ptr noundef %285) #4, !dbg !608
  store ptr addrspace(271) null, ptr @gMenuArc3, align 4, !dbg !609
  br label %286, !dbg !610

286:                                              ; preds = %284, %281
  %287 = load ptr addrspace(271), ptr @gMenuArc4, align 4, !dbg !611
  %288 = icmp eq ptr addrspace(271) %287, null, !dbg !613
  br i1 %288, label %291, label %289, !dbg !614

289:                                              ; preds = %286
  %290 = addrspacecast ptr addrspace(271) %287 to ptr, !dbg !615
  tail call void @Heap_Free(ptr noundef %290) #4, !dbg !617
  store ptr addrspace(271) null, ptr @gMenuArc4, align 4, !dbg !618
  br label %291, !dbg !619

291:                                              ; preds = %289, %286
  %292 = load ptr addrspace(271), ptr @gMenuArc5, align 4, !dbg !620
  %293 = icmp eq ptr addrspace(271) %292, null, !dbg !622
  br i1 %293, label %296, label %294, !dbg !623

294:                                              ; preds = %291
  %295 = addrspacecast ptr addrspace(271) %292 to ptr, !dbg !624
  tail call void @Heap_Free(ptr noundef %295) #4, !dbg !626
  store ptr addrspace(271) null, ptr @gMenuArc5, align 4, !dbg !627
  br label %296, !dbg !628

296:                                              ; preds = %294, %291
  %297 = load ptr addrspace(271), ptr @gMenuArc6, align 4, !dbg !629
  %298 = icmp eq ptr addrspace(271) %297, null, !dbg !631
  br i1 %298, label %301, label %299, !dbg !632

299:                                              ; preds = %296
  %300 = addrspacecast ptr addrspace(271) %297 to ptr, !dbg !633
  tail call void @Heap_Free(ptr noundef %300) #4, !dbg !635
  store ptr addrspace(271) null, ptr @gMenuArc6, align 4, !dbg !636
  br label %301, !dbg !637

301:                                              ; preds = %299, %296
  %302 = load ptr addrspace(271), ptr @gMenuArc7, align 4, !dbg !638
  %303 = icmp eq ptr addrspace(271) %302, null, !dbg !640
  br i1 %303, label %306, label %304, !dbg !641

304:                                              ; preds = %301
  %305 = addrspacecast ptr addrspace(271) %302 to ptr, !dbg !642
  tail call void @Heap_Free(ptr noundef %305) #4, !dbg !644
  store ptr addrspace(271) null, ptr @gMenuArc7, align 4, !dbg !645
  br label %306, !dbg !646

306:                                              ; preds = %304, %301
  %307 = load ptr addrspace(271), ptr @gMenuArc8, align 4, !dbg !647
  %308 = icmp eq ptr addrspace(271) %307, null, !dbg !649
  br i1 %308, label %311, label %309, !dbg !650

309:                                              ; preds = %306
  %310 = addrspacecast ptr addrspace(271) %307 to ptr, !dbg !651
  tail call void @Heap_Free(ptr noundef %310) #4, !dbg !653
  store ptr addrspace(271) null, ptr @gMenuArc8, align 4, !dbg !654
  br label %311, !dbg !655

311:                                              ; preds = %309, %306
  %312 = load ptr addrspace(271), ptr @gMenuArc9, align 4, !dbg !656
  %313 = icmp eq ptr addrspace(271) %312, null, !dbg !658
  br i1 %313, label %316, label %314, !dbg !659

314:                                              ; preds = %311
  %315 = addrspacecast ptr addrspace(271) %312 to ptr, !dbg !660
  tail call void @Heap_Free(ptr noundef %315) #4, !dbg !662
  store ptr addrspace(271) null, ptr @gMenuArc9, align 4, !dbg !663
  br label %316, !dbg !664

316:                                              ; preds = %314, %311
  %317 = load ptr addrspace(271), ptr @gMenuArc10, align 4, !dbg !665
  %318 = icmp eq ptr addrspace(271) %317, null, !dbg !667
  br i1 %318, label %321, label %319, !dbg !668

319:                                              ; preds = %316
  %320 = addrspacecast ptr addrspace(271) %317 to ptr, !dbg !669
  tail call void @Heap_Free(ptr noundef %320) #4, !dbg !671
  store ptr addrspace(271) null, ptr @gMenuArc10, align 4, !dbg !672
  br label %321, !dbg !673

321:                                              ; preds = %319, %316
  %322 = load ptr addrspace(271), ptr @gMenuArc11, align 4, !dbg !674
  %323 = icmp eq ptr addrspace(271) %322, null, !dbg !676
  br i1 %323, label %326, label %324, !dbg !677

324:                                              ; preds = %321
  %325 = addrspacecast ptr addrspace(271) %322 to ptr, !dbg !678
  tail call void @Heap_Free(ptr noundef %325) #4, !dbg !680
  store ptr addrspace(271) null, ptr @gMenuArc11, align 4, !dbg !681
  br label %326, !dbg !682

326:                                              ; preds = %57, %321, %324
  ret i32 0, !dbg !683
}

; Function Attrs: noimplicitfloat
declare !dbg !684 dso_local void @Pad_SetRepeat(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !687 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !693 dso_local void @Port_StoryChoose(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !696 dso_local void @Port_StoryFightStarted() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !699 dso_local i32 @Port_StoryResult(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !702 dso_local i32 @atoi(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !705 dso_local i32 @Port_ModesChoosePlayers(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !708 dso_local void @Port_StoryWishScene() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !709 dso_local void @FirstRun_Main() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !710 dso_local i32 @BattleResult_GetFlags() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !713 dso_local i32 @BattleResult_GetReason() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !714 dso_local i32 @Port_StoryWishPending() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !717 dso_local i32 @Port_StoryInterludeAdvance() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !718 dso_local i32 @Duel_Main() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !719 dso_local i32 @Port_StoryTakeReturn() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !720 dso_local void @Port_StoryMusicEnd() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !721 dso_local void @Port_ModMenuReturnFromStory() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !722 dso_local ptr @File_LoadSync(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !725 dso_local i32 @HistResult_Run(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !726 dso_local i32 @HistSave_Run(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !727 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !730 dso_local void @Snd_LoadBankFile(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !734 dso_local i32 @Port_CoopTraining() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !736 dso_local void @PadWatch_SetEnabled(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !739 dso_local void @Movie_PlayOpening() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !740 dso_local i32 @Port_EsenciaTitleMusic() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !741 dso_local void @Bgm_Play(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !742 dso_local i32 @Title_Run(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !743 dso_local void @Adx_StopAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !744 dso_local i32 @MainMenu_Run(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !745 dso_local i32 @Hist_Main() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !746 dso_local i32 @Ub_Main() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !747 dso_local i32 @Tour_Main() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !748 dso_local i32 @TrainMode_Main() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !749 dso_local void @EvoMode_Main() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !750 dso_local i32 @Dc_Main() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !751 dso_local void @CharRefMode_Main() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !752 dso_local void @OptMode_Main() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !753 dso_local void @Shen_Main() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !754 dso_local i32 @PortScreen_Main() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !755 dso_local void @Port_ModesFightLog() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !756 dso_local void @Snd_UnloadBank(i32 noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!113, !114, !115, !116, !117, !118, !119}
!llvm.ident = !{!120}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sMenuChipCount", scope: !2, file: !32, line: 13, type: !12, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !11, globals: !29, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/menu/menu_a_b.c", directory: "/tmp/bt3")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !6, line: 10, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "include/menu/port_screen.h", directory: "/tmp/bt3")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10}
!9 = !DIEnumerator(name: "PORT_SCREEN_NONE", value: 0)
!10 = !DIEnumerator(name: "PORT_SCREEN_TBO", value: 1)
!11 = !{!12, !15, !28, !25}
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !13, line: 17, baseType: !14)
!13 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3")
!14 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 32)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !17, line: 50, baseType: !18)
!17 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3")
!18 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !17, line: 47, size: 160, elements: !19)
!19 = !{!20, !24}
!20 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !18, file: !17, line: 48, baseType: !21, size: 128)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 128, elements: !22)
!22 = !{!23}
!23 = !DISubrange(count: 4)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !18, file: !17, line: 49, baseType: !25, size: 32, offset: 128)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !13, line: 14, baseType: !27)
!27 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!28 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!29 = !{!30, !34, !36, !38, !40, !42, !44, !46, !48, !50, !52, !54, !56, !58, !81, !86, !91, !93, !98, !103, !106, !109, !0}
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(name: "gMenuArc0", scope: !2, file: !32, line: 48, type: !33, isLocal: false, isDefinition: true)
!32 = !DIFile(filename: "src/menu/menu_a_b.c", directory: "/tmp/bt3")
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "gMenuArc1", scope: !2, file: !32, line: 49, type: !33, isLocal: false, isDefinition: true)
!36 = !DIGlobalVariableExpression(var: !37, expr: !DIExpression())
!37 = distinct !DIGlobalVariable(name: "gMenuArc2", scope: !2, file: !32, line: 50, type: !33, isLocal: false, isDefinition: true)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "gMenuArc3", scope: !2, file: !32, line: 51, type: !33, isLocal: false, isDefinition: true)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "gMenuArc4", scope: !2, file: !32, line: 52, type: !33, isLocal: false, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(name: "gMenuArc5", scope: !2, file: !32, line: 53, type: !33, isLocal: false, isDefinition: true)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(name: "gMenuArc6", scope: !2, file: !32, line: 54, type: !33, isLocal: false, isDefinition: true)
!46 = !DIGlobalVariableExpression(var: !47, expr: !DIExpression())
!47 = distinct !DIGlobalVariable(name: "gMenuArc7", scope: !2, file: !32, line: 55, type: !33, isLocal: false, isDefinition: true)
!48 = !DIGlobalVariableExpression(var: !49, expr: !DIExpression())
!49 = distinct !DIGlobalVariable(name: "gMenuArc8", scope: !2, file: !32, line: 56, type: !33, isLocal: false, isDefinition: true)
!50 = !DIGlobalVariableExpression(var: !51, expr: !DIExpression())
!51 = distinct !DIGlobalVariable(name: "gMenuArc9", scope: !2, file: !32, line: 57, type: !33, isLocal: false, isDefinition: true)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "gMenuArc10", scope: !2, file: !32, line: 58, type: !33, isLocal: false, isDefinition: true)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "gMenuArc11", scope: !2, file: !32, line: 59, type: !33, isLocal: false, isDefinition: true)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(name: "gMenuArc12", scope: !2, file: !32, line: 60, type: !33, isLocal: false, isDefinition: true)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(name: "probed", scope: !60, file: !32, line: 112, type: !14, isLocal: true, isDefinition: true)
!60 = distinct !DISubprogram(name: "Progress_Main", scope: !32, file: !32, line: 104, type: !61, scopeLine: 104, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !63, keyInstructions: true)
!61 = !DISubroutineType(types: !62)
!62 = !{!12, !12}
!63 = !{!64, !65, !66, !67, !68, !69, !73, !80}
!64 = !DILocalVariable(name: "arg", arg: 1, scope: !60, file: !32, line: 104, type: !12)
!65 = !DILocalVariable(name: "done", scope: !60, file: !32, line: 105, type: !12)
!66 = !DILocalVariable(name: "flags", scope: !60, file: !32, line: 106, type: !12)
!67 = !DILocalVariable(name: "reason", scope: !60, file: !32, line: 107, type: !12)
!68 = !DILocalVariable(name: "ret", scope: !60, file: !32, line: 108, type: !12)
!69 = !DILocalVariable(name: "p", scope: !70, file: !32, line: 113, type: !71)
!70 = distinct !DILexicalBlock(scope: !60, file: !32, line: 112, column: 5)
!71 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 32)
!72 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!73 = !DILocalVariable(name: "oldSaga", scope: !74, file: !32, line: 146, type: !12)
!74 = distinct !DILexicalBlock(scope: !75, file: !32, line: 144, column: 29)
!75 = distinct !DILexicalBlock(scope: !76, file: !32, line: 144, column: 16)
!76 = distinct !DILexicalBlock(scope: !77, file: !32, line: 142, column: 11)
!77 = distinct !DILexicalBlock(scope: !78, file: !32, line: 137, column: 33)
!78 = distinct !DILexicalBlock(scope: !79, file: !32, line: 137, column: 10)
!79 = distinct !DILexicalBlock(scope: !60, file: !32, line: 135, column: 5)
!80 = !DILocalVariable(name: "oldEpisode", scope: !74, file: !32, line: 146, type: !12)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(scope: null, file: !32, line: 113, type: !83, isLocal: true, isDefinition: true)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !72, size: 128, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 16)
!86 = !DIGlobalVariableExpression(var: !87, expr: !DIExpression())
!87 = distinct !DIGlobalVariable(scope: null, file: !32, line: 113, type: !88, isLocal: true, isDefinition: true)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !72, size: 176, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 22)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(name: "done", scope: !60, file: !32, line: 116, type: !14, isLocal: true, isDefinition: true)
!93 = !DIGlobalVariableExpression(var: !94, expr: !DIExpression())
!94 = distinct !DIGlobalVariable(scope: null, file: !32, line: 116, type: !95, isLocal: true, isDefinition: true)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !72, size: 168, elements: !96)
!96 = !{!97}
!97 = !DISubrange(count: 21)
!98 = !DIGlobalVariableExpression(var: !99, expr: !DIExpression())
!99 = distinct !DIGlobalVariable(name: "sMenuChipRaw", scope: !2, file: !32, line: 11, type: !100, isLocal: true, isDefinition: true)
!100 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 16384, elements: !101)
!101 = !{!102}
!102 = !DISubrange(count: 512)
!103 = !DIGlobalVariableExpression(var: !104, expr: !DIExpression())
!104 = distinct !DIGlobalVariable(name: "sMenuChipTex", scope: !2, file: !32, line: 12, type: !105, isLocal: true, isDefinition: true)
!105 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 16384, elements: !101)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(name: "sMenuChipChara", scope: !2, file: !32, line: 13, type: !108, isLocal: true, isDefinition: true)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !12, size: 16384, elements: !101)
!109 = !DIGlobalVariableExpression(var: !110, expr: !DIExpression())
!110 = distinct !DIGlobalVariable(name: "sMenuChipCostume", scope: !2, file: !32, line: 13, type: !108, isLocal: true, isDefinition: true)
!111 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!112 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!113 = !{i32 7, !"Dwarf Version", i32 4}
!114 = !{i32 2, !"Debug Info Version", i32 3}
!115 = !{i32 1, !"wchar_size", i32 2}
!116 = !{i32 8, !"PIC Level", i32 2}
!117 = !{i32 7, !"uwtable", i32 2}
!118 = !{i32 1, !"MaxTLSAlign", i32 65536}
!119 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!120 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!121 = distinct !DISubprogram(name: "Port_MenuChip", scope: !32, file: !32, line: 15, type: !122, scopeLine: 15, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !125, keyInstructions: true)
!122 = !DISubroutineType(types: !123)
!123 = !{!124, !12, !12}
!124 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!125 = !{!126, !127, !128, !129, !130, !131}
!126 = !DILocalVariable(name: "chara", arg: 1, scope: !121, file: !32, line: 15, type: !12)
!127 = !DILocalVariable(name: "costume", arg: 2, scope: !121, file: !32, line: 15, type: !12)
!128 = !DILocalVariable(name: "i", scope: !121, file: !32, line: 16, type: !12)
!129 = !DILocalVariable(name: "empty", scope: !121, file: !32, line: 16, type: !12)
!130 = !DILocalVariable(name: "raw", scope: !121, file: !32, line: 17, type: !33)
!131 = !DILocalVariable(name: "res", scope: !121, file: !32, line: 18, type: !15)
!132 = distinct !DIAssignID()
!133 = !DILocation(line: 0, scope: !121)
!134 = !DILocation(line: 18, column: 5, scope: !121)
!135 = !DILocation(line: 20, column: 22, scope: !136, atomGroup: 2, atomRank: 1)
!136 = distinct !DILexicalBlock(scope: !121, file: !32, line: 20, column: 9)
!137 = !DILocation(line: 23, column: 19, scope: !138, atomGroup: 150, atomRank: 1)
!138 = distinct !DILexicalBlock(scope: !121, file: !32, line: 23, column: 5)
!139 = !DILocation(line: 23, column: 5, scope: !121, atomGroup: 151, atomRank: 1)
!140 = !DILocation(line: 23, column: 19, scope: !138, atomGroup: 6, atomRank: 1)
!141 = !DILocation(line: 23, column: 5, scope: !121)
!142 = !DILocation(line: 24, column: 13, scope: !143)
!143 = distinct !DILexicalBlock(scope: !144, file: !32, line: 24, column: 13)
!144 = distinct !DILexicalBlock(scope: !138, file: !32, line: 23, column: 42)
!145 = !DILocation(line: 24, column: 29, scope: !143, atomGroup: 8, atomRank: 2)
!146 = !DILocation(line: 24, column: 34, scope: !143, atomGroup: 8, atomRank: 1)
!147 = !DILocation(line: 24, column: 37, scope: !143)
!148 = !DILocation(line: 24, column: 55, scope: !143, atomGroup: 9, atomRank: 2)
!149 = !DILocation(line: 24, column: 64, scope: !143, atomGroup: 9, atomRank: 1)
!150 = !DILocation(line: 24, column: 67, scope: !143)
!151 = !DILocation(line: 24, column: 87, scope: !143, atomGroup: 10, atomRank: 2)
!152 = !DILocation(line: 24, column: 64, scope: !143, atomGroup: 10, atomRank: 1)
!153 = !DILocation(line: 25, column: 20, scope: !154)
!154 = distinct !DILexicalBlock(scope: !143, file: !32, line: 24, column: 99)
!155 = !DILocation(line: 25, column: 20, scope: !154, atomGroup: 11, atomRank: 3)
!156 = !DILocation(line: 25, column: 20, scope: !154, atomGroup: 11, atomRank: 2)
!157 = !DILocation(line: 25, column: 13, scope: !154, atomGroup: 11, atomRank: 1)
!158 = !DILocation(line: 27, column: 34, scope: !159, atomGroup: 12, atomRank: 1)
!159 = distinct !DILexicalBlock(scope: !144, file: !32, line: 27, column: 13)
!160 = !DILocation(line: 23, column: 38, scope: !138, atomGroup: 15, atomRank: 2)
!161 = !DILocation(line: 23, column: 5, scope: !121, atomGroup: 7, atomRank: 1)
!162 = distinct !{!162, !141, !163}
!163 = !DILocation(line: 30, column: 5, scope: !121)
!164 = !DILocation(line: 31, column: 15, scope: !165, atomGroup: 17, atomRank: 2)
!165 = distinct !DILexicalBlock(scope: !121, file: !32, line: 31, column: 9)
!166 = !DILocation(line: 31, column: 19, scope: !165, atomGroup: 17, atomRank: 1)
!167 = !DILocation(line: 32, column: 31, scope: !168, atomGroup: 20, atomRank: 2)
!168 = distinct !DILexicalBlock(scope: !165, file: !32, line: 31, column: 94)
!169 = !DILocation(line: 32, column: 31, scope: !168, atomGroup: 20, atomRank: 1)
!170 = !DILocation(line: 33, column: 5, scope: !168)
!171 = !DILocation(line: 34, column: 15, scope: !172, atomGroup: 21, atomRank: 2)
!172 = distinct !DILexicalBlock(scope: !121, file: !32, line: 34, column: 9)
!173 = !DILocation(line: 34, column: 19, scope: !172, atomGroup: 21, atomRank: 1)
!174 = !DILocation(line: 34, column: 29, scope: !172, atomGroup: 22, atomRank: 3)
!175 = !DILocation(line: 34, column: 29, scope: !172, atomGroup: 22, atomRank: 2)
!176 = !DILocation(line: 34, column: 62, scope: !172, atomGroup: 23, atomRank: 2)
!177 = !DILocation(line: 34, column: 19, scope: !172, atomGroup: 23, atomRank: 1)
!178 = !DILocation(line: 37, column: 9, scope: !121, atomGroup: 25, atomRank: 1)
!179 = distinct !DIAssignID()
!180 = !DILocation(line: 38, column: 5, scope: !121)
!181 = !DILocation(line: 39, column: 5, scope: !121)
!182 = !DILocation(line: 39, column: 25, scope: !121, atomGroup: 26, atomRank: 1)
!183 = !DILocation(line: 40, column: 27, scope: !121, atomGroup: 27, atomRank: 2)
!184 = !DILocation(line: 40, column: 5, scope: !121)
!185 = !DILocation(line: 40, column: 25, scope: !121, atomGroup: 27, atomRank: 1)
!186 = !DILocation(line: 41, column: 5, scope: !121)
!187 = !DILocation(line: 41, column: 27, scope: !121, atomGroup: 28, atomRank: 1)
!188 = !DILocation(line: 42, column: 5, scope: !121)
!189 = !DILocation(line: 42, column: 29, scope: !121, atomGroup: 29, atomRank: 1)
!190 = !DILocation(line: 43, column: 12, scope: !121, atomGroup: 30, atomRank: 2)
!191 = !DILocation(line: 43, column: 5, scope: !121, atomGroup: 30, atomRank: 1)
!192 = !DILocation(line: 44, column: 1, scope: !121)
!193 = !DILocation(line: 44, column: 1, scope: !121, atomGroup: 31, atomRank: 1)
!194 = !DISubprogram(name: "Port_Beta8LoadChipBundle", scope: !195, file: !195, line: 26, type: !196, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!195 = !DIFile(filename: "port/include/plat_beta8.h", directory: "/tmp/bt3")
!196 = !DISubroutineType(types: !197)
!197 = !{!198, !14}
!198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!199 = !DISubprogram(name: "Res_RelocateOffsets", scope: !17, file: !17, line: 94, type: !200, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!200 = !DISubroutineType(types: !201)
!201 = !{null, !198, !198, !198}
!202 = !DILocation(line: 0, scope: !60)
!203 = !DILocation(line: 110, column: 5, scope: !60)
!204 = !DILocation(line: 113, column: 29, scope: !70, atomGroup: 2, atomRank: 3)
!205 = !DILocation(line: 113, column: 29, scope: !70, atomGroup: 2, atomRank: 2)
!206 = !DILocation(line: 0, scope: !70)
!207 = !DILocation(line: 113, column: 58, scope: !208, atomGroup: 3, atomRank: 2)
!208 = distinct !DILexicalBlock(scope: !70, file: !32, line: 113, column: 58)
!209 = !DILocation(line: 113, column: 59, scope: !208, atomGroup: 3, atomRank: 1)
!210 = !DILocation(line: 113, column: 76, scope: !211, atomGroup: 5, atomRank: 1)
!211 = distinct !DILexicalBlock(scope: !208, file: !32, line: 113, column: 69)
!212 = !DILocation(line: 113, column: 79, scope: !211)
!213 = !DILocation(line: 113, column: 90, scope: !211)
!214 = !DILocation(line: 113, column: 95, scope: !211)
!215 = !DILocation(line: 113, column: 95, scope: !211, atomGroup: 6, atomRank: 2)
!216 = !DILocation(line: 113, column: 95, scope: !211, atomGroup: 6, atomRank: 1)
!217 = !DILocation(line: 113, column: 106, scope: !218)
!218 = distinct !DILexicalBlock(scope: !211, file: !32, line: 113, column: 106)
!219 = !DILocation(line: 113, column: 106, scope: !218, atomGroup: 7, atomRank: 2)
!220 = !DILocation(line: 113, column: 106, scope: !218, atomGroup: 7, atomRank: 1)
!221 = !DILocation(line: 113, column: 226, scope: !222)
!222 = distinct !DILexicalBlock(scope: !218, file: !32, line: 113, column: 138)
!223 = !DILocation(line: 113, column: 246, scope: !222)
!224 = !DILocation(line: 113, column: 271, scope: !222)
!225 = !DILocation(line: 113, column: 295, scope: !222)
!226 = !DILocation(line: 113, column: 318, scope: !218)
!227 = !DILocation(line: 113, column: 301, scope: !218)
!228 = !DILocation(line: 113, column: 343, scope: !211, atomGroup: 8, atomRank: 2)
!229 = !DILocation(line: 113, column: 327, scope: !211)
!230 = !DILocation(line: 113, column: 338, scope: !211)
!231 = !DILocation(line: 113, column: 342, scope: !211, atomGroup: 8, atomRank: 1)
!232 = !DILocation(line: 113, column: 417, scope: !211)
!233 = !DILocation(line: 113, column: 372, scope: !211)
!234 = !DILocation(line: 113, column: 433, scope: !211, atomGroup: 9, atomRank: 1)
!235 = !DILocation(line: 113, column: 481, scope: !211)
!236 = !DILocation(line: 113, column: 436, scope: !211)
!237 = !DILocation(line: 113, column: 497, scope: !211, atomGroup: 10, atomRank: 1)
!238 = !DILocation(line: 113, column: 500, scope: !211)
!239 = !DILocation(line: 116, column: 95, scope: !240)
!240 = distinct !DILexicalBlock(scope: !241, file: !32, line: 116, column: 95)
!241 = distinct !DILexicalBlock(scope: !60, file: !32, line: 116, column: 5)
!242 = !DILocation(line: 116, column: 95, scope: !240, atomGroup: 11, atomRank: 2)
!243 = !DILocation(line: 116, column: 125, scope: !240, atomGroup: 11, atomRank: 1)
!244 = !DILocation(line: 116, column: 138, scope: !245, atomGroup: 13, atomRank: 1)
!245 = distinct !DILexicalBlock(scope: !240, file: !32, line: 116, column: 133)
!246 = !DILocation(line: 116, column: 141, scope: !245)
!247 = !DILocation(line: 116, column: 152, scope: !245)
!248 = !DILocation(line: 116, column: 157, scope: !245)
!249 = !DILocation(line: 116, column: 157, scope: !245, atomGroup: 14, atomRank: 2)
!250 = !DILocation(line: 116, column: 157, scope: !245, atomGroup: 14, atomRank: 1)
!251 = !DILocation(line: 116, column: 165, scope: !245)
!252 = !DILocation(line: 116, column: 187, scope: !245)
!253 = !DILocation(line: 118, column: 9, scope: !254)
!254 = distinct !DILexicalBlock(scope: !60, file: !32, line: 118, column: 9)
!255 = !DILocation(line: 118, column: 20, scope: !254)
!256 = !DILocation(line: 118, column: 26, scope: !254)
!257 = !DILocation(line: 118, column: 26, scope: !254, atomGroup: 15, atomRank: 2)
!258 = !DILocation(line: 118, column: 26, scope: !254, atomGroup: 15, atomRank: 1)
!259 = !DILocation(line: 119, column: 9, scope: !260)
!260 = distinct !DILexicalBlock(scope: !254, file: !32, line: 118, column: 34)
!261 = !DILocation(line: 120, column: 9, scope: !260)
!262 = !DILocation(line: 120, column: 20, scope: !260)
!263 = !DILocation(line: 120, column: 26, scope: !260)
!264 = !DILocation(line: 120, column: 26, scope: !260, atomGroup: 16, atomRank: 2)
!265 = !DILocation(line: 120, column: 26, scope: !260, atomGroup: 16, atomRank: 1)
!266 = !DILocation(line: 121, column: 5, scope: !260)
!267 = !DILocation(line: 122, column: 13, scope: !60, atomGroup: 17, atomRank: 2)
!268 = !DILocation(line: 123, column: 14, scope: !60, atomGroup: 18, atomRank: 2)
!269 = !DILocation(line: 126, column: 7, scope: !270)
!270 = distinct !DILexicalBlock(scope: !60, file: !32, line: 125, column: 5)
!271 = !DILocation(line: 128, column: 12, scope: !272)
!272 = distinct !DILexicalBlock(scope: !273, file: !32, line: 128, column: 12)
!273 = distinct !DILexicalBlock(scope: !274, file: !32, line: 126, column: 14)
!274 = distinct !DILexicalBlock(scope: !270, file: !32, line: 126, column: 7)
!275 = !DILocation(line: 128, column: 12, scope: !272, atomGroup: 19, atomRank: 2)
!276 = !DILocation(line: 128, column: 12, scope: !272, atomGroup: 19, atomRank: 1)
!277 = !DILocation(line: 128, column: 36, scope: !272)
!278 = !DILocation(line: 129, column: 13, scope: !279)
!279 = distinct !DILexicalBlock(scope: !273, file: !32, line: 129, column: 12)
!280 = !DILocation(line: 129, column: 13, scope: !279, atomGroup: 20, atomRank: 2)
!281 = !DILocation(line: 129, column: 12, scope: !279, atomGroup: 20, atomRank: 1)
!282 = !DILocation(line: 130, column: 25, scope: !273, atomGroup: 22, atomRank: 2)
!283 = !DILocation(line: 130, column: 9, scope: !273)
!284 = !DILocation(line: 130, column: 20, scope: !273)
!285 = !DILocation(line: 130, column: 24, scope: !273, atomGroup: 22, atomRank: 1)
!286 = !DILocation(line: 130, column: 99, scope: !273)
!287 = !DILocation(line: 130, column: 54, scope: !273)
!288 = !DILocation(line: 130, column: 115, scope: !273, atomGroup: 23, atomRank: 1)
!289 = !DILocation(line: 130, column: 163, scope: !273)
!290 = !DILocation(line: 130, column: 118, scope: !273)
!291 = !DILocation(line: 130, column: 179, scope: !273, atomGroup: 24, atomRank: 1)
!292 = !DILocation(line: 131, column: 12, scope: !293)
!293 = distinct !DILexicalBlock(scope: !273, file: !32, line: 131, column: 12)
!294 = !DILocation(line: 131, column: 12, scope: !293, atomGroup: 25, atomRank: 2)
!295 = !DILocation(line: 131, column: 12, scope: !293, atomGroup: 25, atomRank: 1)
!296 = !DILocation(line: 134, column: 86, scope: !297)
!297 = distinct !DILexicalBlock(scope: !298, file: !32, line: 134, column: 86)
!298 = distinct !DILexicalBlock(scope: !60, file: !32, line: 134, column: 5)
!299 = !DILocation(line: 134, column: 86, scope: !297, atomGroup: 28, atomRank: 2)
!300 = !DILocation(line: 134, column: 86, scope: !297, atomGroup: 28, atomRank: 1)
!301 = !DILocation(line: 134, column: 110, scope: !297)
!302 = !DILocation(line: 137, column: 10, scope: !78)
!303 = !DILocation(line: 137, column: 10, scope: !78, atomGroup: 29, atomRank: 2)
!304 = !DILocation(line: 137, column: 10, scope: !78, atomGroup: 29, atomRank: 1)
!305 = !DILocation(line: 138, column: 49, scope: !306)
!306 = distinct !DILexicalBlock(scope: !77, file: !32, line: 138, column: 11)
!307 = !DILocation(line: 139, column: 11, scope: !77)
!308 = !DILocation(line: 139, column: 22, scope: !77)
!309 = !DILocation(line: 139, column: 26, scope: !77, atomGroup: 30, atomRank: 1)
!310 = !DILocation(line: 140, column: 11, scope: !77)
!311 = !DILocation(line: 143, column: 16, scope: !312)
!312 = distinct !DILexicalBlock(scope: !76, file: !32, line: 143, column: 16)
!313 = !DILocation(line: 143, column: 25, scope: !312, atomGroup: 31, atomRank: 2)
!314 = !DILocation(line: 143, column: 25, scope: !312, atomGroup: 31, atomRank: 1)
!315 = !DILocation(line: 143, column: 53, scope: !312)
!316 = !DILocation(line: 143, column: 64, scope: !312)
!317 = !DILocation(line: 143, column: 72, scope: !312)
!318 = !DILocation(line: 143, column: 39, scope: !312, atomGroup: 32, atomRank: 3)
!319 = !DILocation(line: 143, column: 39, scope: !312, atomGroup: 32, atomRank: 2)
!320 = !DILocation(line: 143, column: 38, scope: !312, atomGroup: 32, atomRank: 1)
!321 = !DILocation(line: 144, column: 25, scope: !75, atomGroup: 33, atomRank: 2)
!322 = !DILocation(line: 144, column: 25, scope: !75, atomGroup: 33, atomRank: 1)
!323 = !DILocation(line: 146, column: 29, scope: !74)
!324 = !DILocation(line: 146, column: 40, scope: !74)
!325 = !DILocation(line: 146, column: 40, scope: !74, atomGroup: 34, atomRank: 2)
!326 = !DILocation(line: 0, scope: !74)
!327 = !DILocation(line: 146, column: 70, scope: !74)
!328 = !DILocation(line: 146, column: 70, scope: !74, atomGroup: 35, atomRank: 2)
!329 = !DILocation(line: 149, column: 35, scope: !74, atomGroup: 36, atomRank: 1)
!330 = !DILocation(line: 149, column: 38, scope: !74)
!331 = !DILocation(line: 149, column: 49, scope: !74)
!332 = !DILocation(line: 149, column: 60, scope: !74, atomGroup: 37, atomRank: 1)
!333 = !DILocation(line: 150, column: 17, scope: !74)
!334 = !DILocation(line: 151, column: 17, scope: !74)
!335 = !DILocation(line: 151, column: 28, scope: !74)
!336 = !DILocation(line: 151, column: 36, scope: !74, atomGroup: 38, atomRank: 1)
!337 = !DILocation(line: 151, column: 39, scope: !74)
!338 = !DILocation(line: 152, column: 17, scope: !74)
!339 = !DILocation(line: 152, column: 28, scope: !74)
!340 = !DILocation(line: 152, column: 35, scope: !74, atomGroup: 39, atomRank: 1)
!341 = !DILocation(line: 152, column: 44, scope: !74)
!342 = !DILocation(line: 152, column: 55, scope: !74)
!343 = !DILocation(line: 152, column: 66, scope: !74, atomGroup: 40, atomRank: 1)
!344 = !DILocation(line: 153, column: 22, scope: !345)
!345 = distinct !DILexicalBlock(scope: !74, file: !32, line: 153, column: 21)
!346 = !DILocation(line: 153, column: 33, scope: !345, atomGroup: 41, atomRank: 2)
!347 = !DILocation(line: 153, column: 33, scope: !345, atomGroup: 41, atomRank: 1)
!348 = !DILocation(line: 153, column: 51, scope: !349)
!349 = distinct !DILexicalBlock(scope: !345, file: !32, line: 153, column: 39)
!350 = !DILocation(line: 153, column: 41, scope: !349)
!351 = !DILocation(line: 153, column: 75, scope: !349, atomGroup: 42, atomRank: 1)
!352 = !DILocation(line: 153, column: 80, scope: !349)
!353 = !DILocation(line: 160, column: 15, scope: !354)
!354 = distinct !DILexicalBlock(scope: !60, file: !32, line: 160, column: 9)
!355 = !DILocation(line: 160, column: 15, scope: !354, atomGroup: 44, atomRank: 2)
!356 = !DILocation(line: 160, column: 15, scope: !354, atomGroup: 44, atomRank: 1)
!357 = !DILocation(line: 161, column: 20, scope: !358)
!358 = distinct !DILexicalBlock(scope: !359, file: !32, line: 161, column: 13)
!359 = distinct !DILexicalBlock(scope: !354, file: !32, line: 160, column: 20)
!360 = !DILocation(line: 161, column: 20, scope: !358, atomGroup: 45, atomRank: 2)
!361 = !DILocation(line: 161, column: 20, scope: !358, atomGroup: 45, atomRank: 1)
!362 = !DILocation(line: 162, column: 13, scope: !363)
!363 = distinct !DILexicalBlock(scope: !358, file: !32, line: 161, column: 25)
!364 = !DILocation(line: 162, column: 24, scope: !363)
!365 = !DILocation(line: 162, column: 30, scope: !363)
!366 = !DILocation(line: 162, column: 30, scope: !363, atomGroup: 46, atomRank: 2)
!367 = !DILocation(line: 162, column: 30, scope: !363, atomGroup: 46, atomRank: 1)
!368 = !DILocation(line: 163, column: 13, scope: !363)
!369 = !DILocation(line: 163, column: 24, scope: !363)
!370 = !DILocation(line: 163, column: 30, scope: !363)
!371 = !DILocation(line: 163, column: 30, scope: !363, atomGroup: 47, atomRank: 2)
!372 = !DILocation(line: 163, column: 30, scope: !363, atomGroup: 47, atomRank: 1)
!373 = !DILocation(line: 164, column: 13, scope: !363)
!374 = !DILocation(line: 164, column: 24, scope: !363)
!375 = !DILocation(line: 164, column: 29, scope: !363, atomGroup: 48, atomRank: 1)
!376 = !DILocation(line: 165, column: 9, scope: !363)
!377 = !DILocation(line: 165, column: 27, scope: !378)
!378 = distinct !DILexicalBlock(scope: !358, file: !32, line: 165, column: 20)
!379 = !DILocation(line: 165, column: 27, scope: !378, atomGroup: 49, atomRank: 2)
!380 = !DILocation(line: 165, column: 27, scope: !378, atomGroup: 49, atomRank: 1)
!381 = !DILocation(line: 166, column: 17, scope: !382)
!382 = distinct !DILexicalBlock(scope: !383, file: !32, line: 166, column: 17)
!383 = distinct !DILexicalBlock(scope: !378, file: !32, line: 165, column: 35)
!384 = !DILocation(line: 166, column: 28, scope: !382)
!385 = !DILocation(line: 166, column: 39, scope: !382, atomGroup: 50, atomRank: 1)
!386 = !DILocation(line: 167, column: 32, scope: !387)
!387 = distinct !DILexicalBlock(scope: !388, file: !32, line: 167, column: 21)
!388 = distinct !DILexicalBlock(scope: !382, file: !32, line: 166, column: 65)
!389 = !DILocation(line: 167, column: 39, scope: !387, atomGroup: 52, atomRank: 2)
!390 = !DILocation(line: 167, column: 39, scope: !387, atomGroup: 52, atomRank: 1)
!391 = !DILocation(line: 168, column: 37, scope: !392, atomGroup: 53, atomRank: 1)
!392 = distinct !DILexicalBlock(scope: !387, file: !32, line: 167, column: 45)
!393 = !DILocation(line: 169, column: 17, scope: !392)
!394 = !DILocation(line: 170, column: 37, scope: !395, atomGroup: 54, atomRank: 1)
!395 = distinct !DILexicalBlock(scope: !387, file: !32, line: 169, column: 24)
!396 = !DILocation(line: 172, column: 46, scope: !397, atomGroup: 55, atomRank: 1)
!397 = distinct !DILexicalBlock(scope: !382, file: !32, line: 172, column: 24)
!398 = !DILocation(line: 173, column: 33, scope: !399, atomGroup: 57, atomRank: 1)
!399 = distinct !DILexicalBlock(scope: !397, file: !32, line: 172, column: 72)
!400 = !DILocation(line: 174, column: 13, scope: !399)
!401 = !DILocation(line: 175, column: 27, scope: !402)
!402 = distinct !DILexicalBlock(scope: !378, file: !32, line: 175, column: 20)
!403 = !DILocation(line: 175, column: 27, scope: !402, atomGroup: 58, atomRank: 2)
!404 = !DILocation(line: 175, column: 27, scope: !402, atomGroup: 58, atomRank: 1)
!405 = !DILocation(line: 176, column: 13, scope: !406)
!406 = distinct !DILexicalBlock(scope: !402, file: !32, line: 175, column: 35)
!407 = !DILocation(line: 176, column: 24, scope: !406)
!408 = !DILocation(line: 176, column: 29, scope: !406, atomGroup: 59, atomRank: 1)
!409 = !DILocation(line: 177, column: 9, scope: !406)
!410 = !DILocation(line: 177, column: 27, scope: !411)
!411 = distinct !DILexicalBlock(scope: !402, file: !32, line: 177, column: 20)
!412 = !DILocation(line: 177, column: 27, scope: !411, atomGroup: 60, atomRank: 2)
!413 = !DILocation(line: 177, column: 27, scope: !411, atomGroup: 60, atomRank: 1)
!414 = !DILocation(line: 178, column: 13, scope: !415)
!415 = distinct !DILexicalBlock(scope: !411, file: !32, line: 177, column: 36)
!416 = !DILocation(line: 178, column: 24, scope: !415)
!417 = !DILocation(line: 178, column: 29, scope: !415, atomGroup: 61, atomRank: 1)
!418 = !DILocation(line: 179, column: 9, scope: !415)
!419 = !DILocation(line: 179, column: 27, scope: !420)
!420 = distinct !DILexicalBlock(scope: !411, file: !32, line: 179, column: 20)
!421 = !DILocation(line: 179, column: 27, scope: !420, atomGroup: 62, atomRank: 2)
!422 = !DILocation(line: 179, column: 27, scope: !420, atomGroup: 62, atomRank: 1)
!423 = !DILocation(line: 180, column: 13, scope: !424)
!424 = distinct !DILexicalBlock(scope: !420, file: !32, line: 179, column: 37)
!425 = !DILocation(line: 180, column: 24, scope: !424)
!426 = !DILocation(line: 180, column: 29, scope: !424, atomGroup: 63, atomRank: 1)
!427 = !DILocation(line: 181, column: 13, scope: !424)
!428 = !DILocation(line: 181, column: 24, scope: !424)
!429 = !DILocation(line: 181, column: 31, scope: !424)
!430 = !DILocation(line: 181, column: 31, scope: !424, atomGroup: 64, atomRank: 2)
!431 = !DILocation(line: 181, column: 31, scope: !424, atomGroup: 64, atomRank: 1)
!432 = !DILocation(line: 182, column: 9, scope: !424)
!433 = !DILocation(line: 188, column: 17, scope: !434)
!434 = distinct !DILexicalBlock(scope: !435, file: !32, line: 188, column: 17)
!435 = distinct !DILexicalBlock(scope: !359, file: !32, line: 184, column: 9)
!436 = !DILocation(line: 188, column: 17, scope: !434, atomGroup: 65, atomRank: 2)
!437 = !DILocation(line: 188, column: 30, scope: !434, atomGroup: 65, atomRank: 1)
!438 = !DILocation(line: 189, column: 29, scope: !439, atomGroup: 67, atomRank: 1)
!439 = distinct !DILexicalBlock(scope: !434, file: !32, line: 188, column: 50)
!440 = !DILocation(line: 190, column: 17, scope: !439)
!441 = !DILocation(line: 190, column: 28, scope: !439)
!442 = !DILocation(line: 190, column: 33, scope: !439, atomGroup: 68, atomRank: 1)
!443 = !DILocation(line: 191, column: 13, scope: !439)
!444 = !DILocation(line: 192, column: 26, scope: !435, atomGroup: 69, atomRank: 1)
!445 = !DILocation(line: 195, column: 5, scope: !359)
!446 = !DILocation(line: 196, column: 9, scope: !447)
!447 = distinct !DILexicalBlock(scope: !60, file: !32, line: 196, column: 9)
!448 = !DILocation(line: 196, column: 20, scope: !447)
!449 = !DILocation(line: 196, column: 25, scope: !447, atomGroup: 70, atomRank: 2)
!450 = !DILocation(line: 196, column: 30, scope: !447, atomGroup: 70, atomRank: 1)
!451 = !DILocation(line: 196, column: 49, scope: !447, atomGroup: 71, atomRank: 2)
!452 = !DILocation(line: 196, column: 30, scope: !447, atomGroup: 71, atomRank: 1)
!453 = !DILocation(line: 197, column: 13, scope: !454)
!454 = distinct !DILexicalBlock(scope: !455, file: !32, line: 197, column: 13)
!455 = distinct !DILexicalBlock(scope: !447, file: !32, line: 196, column: 55)
!456 = !DILocation(line: 197, column: 23, scope: !454, atomGroup: 72, atomRank: 2)
!457 = !DILocation(line: 197, column: 23, scope: !454, atomGroup: 72, atomRank: 1)
!458 = !DILocation(line: 198, column: 50, scope: !459)
!459 = distinct !DILexicalBlock(scope: !454, file: !32, line: 197, column: 29)
!460 = !DILocation(line: 198, column: 59, scope: !459)
!461 = !DILocation(line: 198, column: 25, scope: !459, atomGroup: 73, atomRank: 3)
!462 = !DILocation(line: 198, column: 25, scope: !459, atomGroup: 73, atomRank: 2)
!463 = !DILocation(line: 198, column: 23, scope: !459, atomGroup: 73, atomRank: 1)
!464 = !DILocation(line: 199, column: 9, scope: !459)
!465 = !DILocation(line: 201, column: 5, scope: !60)
!466 = !DILocation(line: 203, column: 5, scope: !60)
!467 = !DILocation(line: 205, column: 13, scope: !468)
!468 = distinct !DILexicalBlock(scope: !469, file: !32, line: 205, column: 13)
!469 = distinct !DILexicalBlock(scope: !60, file: !32, line: 203, column: 8)
!470 = !DILocation(line: 205, column: 13, scope: !468, atomGroup: 74, atomRank: 2)
!471 = !DILocation(line: 207, column: 17, scope: !469)
!472 = !DILocation(line: 205, column: 33, scope: !468, atomGroup: 74, atomRank: 1)
!473 = !DILocation(line: 205, column: 47, scope: !468)
!474 = !DILocation(line: 205, column: 52, scope: !468, atomGroup: 75, atomRank: 2)
!475 = !DILocation(line: 205, column: 33, scope: !468, atomGroup: 75, atomRank: 1)
!476 = !DILocation(line: 205, column: 75, scope: !468, atomGroup: 76, atomRank: 1)
!477 = !DILocation(line: 205, column: 59, scope: !468)
!478 = !DILocation(line: 207, column: 28, scope: !469)
!479 = !DILocation(line: 207, column: 28, scope: !469, atomGroup: 77, atomRank: 2)
!480 = !DILocation(line: 207, column: 9, scope: !469, atomGroup: 77, atomRank: 1)
!481 = !DILocation(line: 209, column: 13, scope: !482)
!482 = distinct !DILexicalBlock(scope: !469, file: !32, line: 207, column: 34)
!483 = !DILocation(line: 210, column: 13, scope: !482)
!484 = !DILocation(line: 211, column: 13, scope: !482)
!485 = !DILocation(line: 212, column: 13, scope: !482)
!486 = !DILocation(line: 212, column: 24, scope: !482)
!487 = !DILocation(line: 212, column: 29, scope: !482, atomGroup: 78, atomRank: 1)
!488 = !DILocation(line: 213, column: 13, scope: !482, atomGroup: 79, atomRank: 1)
!489 = !DILocation(line: 218, column: 22, scope: !490)
!490 = distinct !DILexicalBlock(scope: !491, file: !32, line: 218, column: 21)
!491 = distinct !DILexicalBlock(scope: !482, file: !32, line: 216, column: 13)
!492 = !DILocation(line: 218, column: 22, scope: !490, atomGroup: 80, atomRank: 2)
!493 = !DILocation(line: 218, column: 21, scope: !490, atomGroup: 80, atomRank: 1)
!494 = !DILocation(line: 218, column: 48, scope: !490)
!495 = !DILocation(line: 223, column: 19, scope: !482, atomGroup: 81, atomRank: 2)
!496 = !DILocation(line: 224, column: 13, scope: !482)
!497 = !DILocation(line: 225, column: 13, scope: !482, atomGroup: 82, atomRank: 1)
!498 = !DILocation(line: 230, column: 17, scope: !499)
!499 = distinct !DILexicalBlock(scope: !482, file: !32, line: 225, column: 26)
!500 = !DILocation(line: 230, column: 28, scope: !499)
!501 = !DILocation(line: 230, column: 33, scope: !499, atomGroup: 85, atomRank: 1)
!502 = !DILocation(line: 231, column: 17, scope: !499, atomGroup: 86, atomRank: 1)
!503 = !DILocation(line: 233, column: 17, scope: !499)
!504 = !DILocation(line: 233, column: 28, scope: !499)
!505 = !DILocation(line: 233, column: 33, scope: !499, atomGroup: 87, atomRank: 1)
!506 = !DILocation(line: 234, column: 22, scope: !507)
!507 = distinct !DILexicalBlock(scope: !499, file: !32, line: 234, column: 21)
!508 = !DILocation(line: 234, column: 33, scope: !507, atomGroup: 88, atomRank: 2)
!509 = !DILocation(line: 234, column: 33, scope: !507, atomGroup: 88, atomRank: 1)
!510 = !DILocation(line: 234, column: 51, scope: !511)
!511 = distinct !DILexicalBlock(scope: !507, file: !32, line: 234, column: 39)
!512 = !DILocation(line: 234, column: 41, scope: !511)
!513 = !DILocation(line: 234, column: 75, scope: !511, atomGroup: 89, atomRank: 1)
!514 = !DILocation(line: 234, column: 80, scope: !511)
!515 = !DILocation(line: 239, column: 13, scope: !482)
!516 = !DILocation(line: 240, column: 17, scope: !517)
!517 = distinct !DILexicalBlock(scope: !482, file: !32, line: 240, column: 17)
!518 = !DILocation(line: 240, column: 17, scope: !517, atomGroup: 92, atomRank: 2)
!519 = !DILocation(line: 0, scope: !517)
!520 = !DILocation(line: 240, column: 17, scope: !517, atomGroup: 92, atomRank: 1)
!521 = !DILocation(line: 242, column: 22, scope: !522)
!522 = distinct !DILexicalBlock(scope: !523, file: !32, line: 242, column: 21)
!523 = distinct !DILexicalBlock(scope: !517, file: !32, line: 240, column: 34)
!524 = !DILocation(line: 242, column: 33, scope: !522, atomGroup: 93, atomRank: 2)
!525 = !DILocation(line: 242, column: 33, scope: !522, atomGroup: 93, atomRank: 1)
!526 = !DILocation(line: 242, column: 51, scope: !527)
!527 = distinct !DILexicalBlock(scope: !522, file: !32, line: 242, column: 39)
!528 = !DILocation(line: 242, column: 41, scope: !527)
!529 = !DILocation(line: 242, column: 75, scope: !527, atomGroup: 94, atomRank: 1)
!530 = !DILocation(line: 242, column: 80, scope: !527)
!531 = !DILocation(line: 245, column: 17, scope: !532)
!532 = distinct !DILexicalBlock(scope: !517, file: !32, line: 243, column: 20)
!533 = !DILocation(line: 245, column: 28, scope: !532)
!534 = !DILocation(line: 245, column: 33, scope: !532, atomGroup: 95, atomRank: 1)
!535 = !DILocation(line: 253, column: 17, scope: !536)
!536 = distinct !DILexicalBlock(scope: !482, file: !32, line: 253, column: 17)
!537 = !DILocation(line: 253, column: 17, scope: !536, atomGroup: 97, atomRank: 2)
!538 = !DILocation(line: 253, column: 17, scope: !536, atomGroup: 97, atomRank: 1)
!539 = !DILocation(line: 275, column: 17, scope: !540)
!540 = distinct !DILexicalBlock(scope: !482, file: !32, line: 275, column: 17)
!541 = !DILocation(line: 275, column: 17, scope: !540, atomGroup: 100, atomRank: 2)
!542 = !DILocation(line: 275, column: 17, scope: !540, atomGroup: 100, atomRank: 1)
!543 = !DILocation(line: 282, column: 17, scope: !544)
!544 = distinct !DILexicalBlock(scope: !482, file: !32, line: 282, column: 17)
!545 = !DILocation(line: 282, column: 17, scope: !544, atomGroup: 103, atomRank: 2)
!546 = !DILocation(line: 282, column: 17, scope: !544, atomGroup: 103, atomRank: 1)
!547 = !DILocation(line: 290, column: 17, scope: !548)
!548 = distinct !DILexicalBlock(scope: !482, file: !32, line: 290, column: 17)
!549 = !DILocation(line: 290, column: 17, scope: !548, atomGroup: 106, atomRank: 2)
!550 = !DILocation(line: 290, column: 17, scope: !548, atomGroup: 106, atomRank: 1)
!551 = !DILocation(line: 296, column: 17, scope: !552)
!552 = distinct !DILexicalBlock(scope: !482, file: !32, line: 296, column: 17)
!553 = !DILocation(line: 296, column: 17, scope: !552, atomGroup: 109, atomRank: 2)
!554 = !DILocation(line: 296, column: 17, scope: !552, atomGroup: 109, atomRank: 1)
!555 = !DILocation(line: 303, column: 13, scope: !482)
!556 = !DILocation(line: 304, column: 13, scope: !482, atomGroup: 112, atomRank: 1)
!557 = !DILocation(line: 309, column: 17, scope: !558)
!558 = distinct !DILexicalBlock(scope: !482, file: !32, line: 309, column: 17)
!559 = !DILocation(line: 309, column: 17, scope: !558, atomGroup: 113, atomRank: 2)
!560 = !DILocation(line: 309, column: 17, scope: !558, atomGroup: 113, atomRank: 1)
!561 = !DILocation(line: 314, column: 13, scope: !482)
!562 = !DILocation(line: 315, column: 13, scope: !482, atomGroup: 116, atomRank: 1)
!563 = !DILocation(line: 317, column: 13, scope: !482)
!564 = !DILocation(line: 318, column: 13, scope: !482, atomGroup: 117, atomRank: 1)
!565 = !DILocation(line: 320, column: 13, scope: !482)
!566 = !DILocation(line: 321, column: 13, scope: !482, atomGroup: 118, atomRank: 1)
!567 = !DILocation(line: 324, column: 17, scope: !568)
!568 = distinct !DILexicalBlock(scope: !482, file: !32, line: 324, column: 17)
!569 = !DILocation(line: 324, column: 17, scope: !568, atomGroup: 119, atomRank: 2)
!570 = !DILocation(line: 324, column: 17, scope: !568, atomGroup: 119, atomRank: 1)
!571 = !DILocation(line: 336, column: 9, scope: !572)
!572 = distinct !DILexicalBlock(scope: !60, file: !32, line: 333, column: 5)
!573 = !DILocation(line: 339, column: 5, scope: !60)
!574 = !DILocation(line: 340, column: 5, scope: !60)
!575 = !DILocation(line: 341, column: 10, scope: !576)
!576 = distinct !DILexicalBlock(scope: !60, file: !32, line: 341, column: 9)
!577 = !DILocation(line: 341, column: 21, scope: !576, atomGroup: 124, atomRank: 2)
!578 = !DILocation(line: 341, column: 21, scope: !576, atomGroup: 124, atomRank: 1)
!579 = !DILocation(line: 341, column: 39, scope: !580)
!580 = distinct !DILexicalBlock(scope: !576, file: !32, line: 341, column: 27)
!581 = !DILocation(line: 341, column: 29, scope: !580)
!582 = !DILocation(line: 341, column: 63, scope: !580, atomGroup: 125, atomRank: 1)
!583 = !DILocation(line: 341, column: 68, scope: !580)
!584 = !DILocation(line: 342, column: 10, scope: !585)
!585 = distinct !DILexicalBlock(scope: !60, file: !32, line: 342, column: 9)
!586 = !DILocation(line: 342, column: 21, scope: !585, atomGroup: 126, atomRank: 2)
!587 = !DILocation(line: 342, column: 21, scope: !585, atomGroup: 126, atomRank: 1)
!588 = !DILocation(line: 342, column: 39, scope: !589)
!589 = distinct !DILexicalBlock(scope: !585, file: !32, line: 342, column: 27)
!590 = !DILocation(line: 342, column: 29, scope: !589)
!591 = !DILocation(line: 342, column: 63, scope: !589, atomGroup: 127, atomRank: 1)
!592 = !DILocation(line: 342, column: 68, scope: !589)
!593 = !DILocation(line: 343, column: 10, scope: !594)
!594 = distinct !DILexicalBlock(scope: !60, file: !32, line: 343, column: 9)
!595 = !DILocation(line: 343, column: 21, scope: !594, atomGroup: 128, atomRank: 2)
!596 = !DILocation(line: 343, column: 21, scope: !594, atomGroup: 128, atomRank: 1)
!597 = !DILocation(line: 343, column: 39, scope: !598)
!598 = distinct !DILexicalBlock(scope: !594, file: !32, line: 343, column: 27)
!599 = !DILocation(line: 343, column: 29, scope: !598)
!600 = !DILocation(line: 343, column: 63, scope: !598, atomGroup: 129, atomRank: 1)
!601 = !DILocation(line: 343, column: 68, scope: !598)
!602 = !DILocation(line: 344, column: 10, scope: !603)
!603 = distinct !DILexicalBlock(scope: !60, file: !32, line: 344, column: 9)
!604 = !DILocation(line: 344, column: 21, scope: !603, atomGroup: 130, atomRank: 2)
!605 = !DILocation(line: 344, column: 21, scope: !603, atomGroup: 130, atomRank: 1)
!606 = !DILocation(line: 344, column: 39, scope: !607)
!607 = distinct !DILexicalBlock(scope: !603, file: !32, line: 344, column: 27)
!608 = !DILocation(line: 344, column: 29, scope: !607)
!609 = !DILocation(line: 344, column: 63, scope: !607, atomGroup: 131, atomRank: 1)
!610 = !DILocation(line: 344, column: 68, scope: !607)
!611 = !DILocation(line: 345, column: 10, scope: !612)
!612 = distinct !DILexicalBlock(scope: !60, file: !32, line: 345, column: 9)
!613 = !DILocation(line: 345, column: 21, scope: !612, atomGroup: 132, atomRank: 2)
!614 = !DILocation(line: 345, column: 21, scope: !612, atomGroup: 132, atomRank: 1)
!615 = !DILocation(line: 345, column: 39, scope: !616)
!616 = distinct !DILexicalBlock(scope: !612, file: !32, line: 345, column: 27)
!617 = !DILocation(line: 345, column: 29, scope: !616)
!618 = !DILocation(line: 345, column: 63, scope: !616, atomGroup: 133, atomRank: 1)
!619 = !DILocation(line: 345, column: 68, scope: !616)
!620 = !DILocation(line: 346, column: 10, scope: !621)
!621 = distinct !DILexicalBlock(scope: !60, file: !32, line: 346, column: 9)
!622 = !DILocation(line: 346, column: 21, scope: !621, atomGroup: 134, atomRank: 2)
!623 = !DILocation(line: 346, column: 21, scope: !621, atomGroup: 134, atomRank: 1)
!624 = !DILocation(line: 346, column: 39, scope: !625)
!625 = distinct !DILexicalBlock(scope: !621, file: !32, line: 346, column: 27)
!626 = !DILocation(line: 346, column: 29, scope: !625)
!627 = !DILocation(line: 346, column: 63, scope: !625, atomGroup: 135, atomRank: 1)
!628 = !DILocation(line: 346, column: 68, scope: !625)
!629 = !DILocation(line: 347, column: 10, scope: !630)
!630 = distinct !DILexicalBlock(scope: !60, file: !32, line: 347, column: 9)
!631 = !DILocation(line: 347, column: 21, scope: !630, atomGroup: 136, atomRank: 2)
!632 = !DILocation(line: 347, column: 21, scope: !630, atomGroup: 136, atomRank: 1)
!633 = !DILocation(line: 347, column: 39, scope: !634)
!634 = distinct !DILexicalBlock(scope: !630, file: !32, line: 347, column: 27)
!635 = !DILocation(line: 347, column: 29, scope: !634)
!636 = !DILocation(line: 347, column: 63, scope: !634, atomGroup: 137, atomRank: 1)
!637 = !DILocation(line: 347, column: 68, scope: !634)
!638 = !DILocation(line: 348, column: 10, scope: !639)
!639 = distinct !DILexicalBlock(scope: !60, file: !32, line: 348, column: 9)
!640 = !DILocation(line: 348, column: 21, scope: !639, atomGroup: 138, atomRank: 2)
!641 = !DILocation(line: 348, column: 21, scope: !639, atomGroup: 138, atomRank: 1)
!642 = !DILocation(line: 348, column: 39, scope: !643)
!643 = distinct !DILexicalBlock(scope: !639, file: !32, line: 348, column: 27)
!644 = !DILocation(line: 348, column: 29, scope: !643)
!645 = !DILocation(line: 348, column: 63, scope: !643, atomGroup: 139, atomRank: 1)
!646 = !DILocation(line: 348, column: 68, scope: !643)
!647 = !DILocation(line: 349, column: 10, scope: !648)
!648 = distinct !DILexicalBlock(scope: !60, file: !32, line: 349, column: 9)
!649 = !DILocation(line: 349, column: 21, scope: !648, atomGroup: 140, atomRank: 2)
!650 = !DILocation(line: 349, column: 21, scope: !648, atomGroup: 140, atomRank: 1)
!651 = !DILocation(line: 349, column: 39, scope: !652)
!652 = distinct !DILexicalBlock(scope: !648, file: !32, line: 349, column: 27)
!653 = !DILocation(line: 349, column: 29, scope: !652)
!654 = !DILocation(line: 349, column: 63, scope: !652, atomGroup: 141, atomRank: 1)
!655 = !DILocation(line: 349, column: 68, scope: !652)
!656 = !DILocation(line: 350, column: 10, scope: !657)
!657 = distinct !DILexicalBlock(scope: !60, file: !32, line: 350, column: 9)
!658 = !DILocation(line: 350, column: 21, scope: !657, atomGroup: 142, atomRank: 2)
!659 = !DILocation(line: 350, column: 21, scope: !657, atomGroup: 142, atomRank: 1)
!660 = !DILocation(line: 350, column: 39, scope: !661)
!661 = distinct !DILexicalBlock(scope: !657, file: !32, line: 350, column: 27)
!662 = !DILocation(line: 350, column: 29, scope: !661)
!663 = !DILocation(line: 350, column: 63, scope: !661, atomGroup: 143, atomRank: 1)
!664 = !DILocation(line: 350, column: 68, scope: !661)
!665 = !DILocation(line: 351, column: 10, scope: !666)
!666 = distinct !DILexicalBlock(scope: !60, file: !32, line: 351, column: 9)
!667 = !DILocation(line: 351, column: 22, scope: !666, atomGroup: 144, atomRank: 2)
!668 = !DILocation(line: 351, column: 22, scope: !666, atomGroup: 144, atomRank: 1)
!669 = !DILocation(line: 351, column: 40, scope: !670)
!670 = distinct !DILexicalBlock(scope: !666, file: !32, line: 351, column: 28)
!671 = !DILocation(line: 351, column: 30, scope: !670)
!672 = !DILocation(line: 351, column: 66, scope: !670, atomGroup: 145, atomRank: 1)
!673 = !DILocation(line: 351, column: 71, scope: !670)
!674 = !DILocation(line: 352, column: 10, scope: !675)
!675 = distinct !DILexicalBlock(scope: !60, file: !32, line: 352, column: 9)
!676 = !DILocation(line: 352, column: 22, scope: !675, atomGroup: 146, atomRank: 2)
!677 = !DILocation(line: 352, column: 22, scope: !675, atomGroup: 146, atomRank: 1)
!678 = !DILocation(line: 352, column: 40, scope: !679)
!679 = distinct !DILexicalBlock(scope: !675, file: !32, line: 352, column: 28)
!680 = !DILocation(line: 352, column: 30, scope: !679)
!681 = !DILocation(line: 352, column: 66, scope: !679, atomGroup: 147, atomRank: 1)
!682 = !DILocation(line: 352, column: 71, scope: !679)
!683 = !DILocation(line: 354, column: 1, scope: !60, atomGroup: 149, atomRank: 1)
!684 = !DISubprogram(name: "Pad_SetRepeat", scope: !17, file: !17, line: 156, type: !685, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!685 = !DISubroutineType(types: !686)
!686 = !{null, !12, !12}
!687 = !DISubprogram(name: "getenv", scope: !32, file: !32, line: 112, type: !688, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!688 = !DISubroutineType(types: !689)
!689 = !{!690, !691}
!690 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !72, size: 64)
!691 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !692, size: 64)
!692 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !72)
!693 = !DISubprogram(name: "Port_StoryChoose", scope: !32, file: !32, line: 112, type: !694, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!694 = !DISubroutineType(types: !695)
!695 = !{null, !14}
!696 = !DISubprogram(name: "Port_StoryFightStarted", scope: !32, file: !32, line: 113, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!697 = !DISubroutineType(types: !698)
!698 = !{null}
!699 = !DISubprogram(name: "Port_StoryResult", scope: !32, file: !32, line: 113, type: !700, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!700 = !DISubroutineType(types: !701)
!701 = !{!7, !14, !14, !14}
!702 = !DISubprogram(name: "atoi", scope: !32, file: !32, line: 112, type: !703, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!703 = !DISubroutineType(types: !704)
!704 = !{!14, !691}
!705 = !DISubprogram(name: "Port_ModesChoosePlayers", scope: !32, file: !32, line: 112, type: !706, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!706 = !DISubroutineType(types: !707)
!707 = !{!14, !14, !14}
!708 = !DISubprogram(name: "Port_StoryWishScene", scope: !32, file: !32, line: 116, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!709 = !DISubprogram(name: "FirstRun_Main", scope: !32, file: !32, line: 84, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!710 = !DISubprogram(name: "BattleResult_GetFlags", scope: !17, file: !17, line: 158, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!711 = !DISubroutineType(types: !712)
!712 = !{!12}
!713 = !DISubprogram(name: "BattleResult_GetReason", scope: !17, file: !17, line: 159, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!714 = !DISubprogram(name: "Port_StoryWishPending", scope: !32, file: !32, line: 127, type: !715, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!715 = !DISubroutineType(types: !716)
!716 = !{!14}
!717 = !DISubprogram(name: "Port_StoryInterludeAdvance", scope: !32, file: !32, line: 125, type: !715, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!718 = !DISubprogram(name: "Duel_Main", scope: !32, file: !32, line: 88, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!719 = !DISubprogram(name: "Port_StoryTakeReturn", scope: !32, file: !32, line: 135, type: !715, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!720 = !DISubprogram(name: "Port_StoryMusicEnd", scope: !32, file: !32, line: 138, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!721 = !DISubprogram(name: "Port_ModMenuReturnFromStory", scope: !32, file: !32, line: 136, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!722 = !DISubprogram(name: "File_LoadSync", scope: !17, file: !17, line: 89, type: !723, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!723 = !DISubroutineType(types: !724)
!724 = !{!198, !12, !198, !12}
!725 = !DISubprogram(name: "HistResult_Run", scope: !32, file: !32, line: 145, type: !61, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!726 = !DISubprogram(name: "HistSave_Run", scope: !32, file: !32, line: 142, type: !61, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!727 = !DISubprogram(name: "Heap_Free", scope: !17, file: !17, line: 91, type: !728, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!728 = !DISubroutineType(types: !729)
!729 = !{null, !198}
!730 = !DISubprogram(name: "Snd_LoadBankFile", scope: !17, file: !17, line: 160, type: !731, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!731 = !DISubroutineType(types: !732)
!732 = !{null, !733, !12}
!733 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !13, line: 18, baseType: !7)
!734 = !DISubprogram(name: "Port_CoopTraining", scope: !735, file: !735, line: 24, type: !715, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!735 = !DIFile(filename: "port/include/coop_selection.h", directory: "/tmp/bt3")
!736 = !DISubprogram(name: "PadWatch_SetEnabled", scope: !17, file: !17, line: 157, type: !737, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!737 = !DISubroutineType(types: !738)
!738 = !{null, !12}
!739 = !DISubprogram(name: "Movie_PlayOpening", scope: !17, file: !17, line: 162, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!740 = !DISubprogram(name: "Port_EsenciaTitleMusic", scope: !32, file: !32, line: 217, type: !715, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!741 = !DISubprogram(name: "Bgm_Play", scope: !17, file: !17, line: 163, type: !737, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!742 = !DISubprogram(name: "Title_Run", scope: !17, file: !17, line: 292, type: !61, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!743 = !DISubprogram(name: "Adx_StopAll", scope: !17, file: !17, line: 164, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!744 = !DISubprogram(name: "MainMenu_Run", scope: !17, file: !17, line: 291, type: !61, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!745 = !DISubprogram(name: "Hist_Main", scope: !32, file: !32, line: 85, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!746 = !DISubprogram(name: "Ub_Main", scope: !32, file: !32, line: 86, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!747 = !DISubprogram(name: "Tour_Main", scope: !32, file: !32, line: 87, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!748 = !DISubprogram(name: "TrainMode_Main", scope: !32, file: !32, line: 89, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!749 = !DISubprogram(name: "EvoMode_Main", scope: !32, file: !32, line: 90, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!750 = !DISubprogram(name: "Dc_Main", scope: !32, file: !32, line: 91, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!751 = !DISubprogram(name: "CharRefMode_Main", scope: !32, file: !32, line: 92, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!752 = !DISubprogram(name: "OptMode_Main", scope: !32, file: !32, line: 93, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!753 = !DISubprogram(name: "Shen_Main", scope: !17, file: !17, line: 170, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!754 = !DISubprogram(name: "PortScreen_Main", scope: !6, file: !6, line: 19, type: !711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!755 = !DISubprogram(name: "Port_ModesFightLog", scope: !32, file: !32, line: 335, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!756 = !DISubprogram(name: "Snd_UnloadBank", scope: !17, file: !17, line: 161, type: !757, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!757 = !DISubroutineType(types: !758)
!758 = !{null, !733}
