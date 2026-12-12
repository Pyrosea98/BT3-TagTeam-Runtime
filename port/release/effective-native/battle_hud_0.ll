; ModuleID = '/tmp/bt3-duelo-narrador-pc-20261209/src/battle/hud_0.c'
source_filename = "/tmp/bt3-duelo-narrador-pc-20261209/src/battle/hud_0.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlMenu = type { i32, i32, float, i16, i16, i32, i32, i32, i32, float, float, float, float, i32 }
%struct.BtlMenuItem = type { [2 x i16], i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.BtlMenuList = type { i32, [10 x i32], i32, [10 x i32], [10 x i32] }

@gBtlGameReplayActive = external local_unnamed_addr global i32, align 4
@PauseMenu_GetMenu.tree = internal global %struct.BtlMenu zeroinitializer, align 4, !dbg !0
@PauseMenu_GetMenu.items = internal global [3 x %struct.BtlMenuItem] zeroinitializer, align 16, !dbg !88
@gPauseMenuMode1 = external global %struct.BtlMenu, align 4
@gPauseMenuVersus = external global %struct.BtlMenu, align 4
@gPauseMenuReplayRec = external global %struct.BtlMenu, align 4
@gPauseMenuReplayPlay = external global %struct.BtlMenu, align 4
@gPauseMenuMode2 = external global %struct.BtlMenu, align 4
@gPauseMenuMode3 = external global %struct.BtlMenu, align 4
@gPauseMenuMode4 = external global %struct.BtlMenu, align 4
@gPauseMenuMode5 = external global %struct.BtlMenu, align 4
@gPauseMenuMode6 = external global %struct.BtlMenu, align 4
@gPauseMenuMode7 = external global %struct.BtlMenu, align 4
@gPauseMenuResultVersus = external global %struct.BtlMenu, align 4
@gPauseMenuResultReplayRec = external global %struct.BtlMenu, align 4
@gPauseMenuResultReplayPlay = external global %struct.BtlMenu, align 4
@gPauseMenuResultMode1 = external global %struct.BtlMenu, align 4
@gPauseMenuWhich = external local_unnamed_addr global i32, align 4
@gPauseMenuConfirmCursor = external local_unnamed_addr global [8 x i32], align 16
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@gPauseMenuCpuLevelCursor = external local_unnamed_addr global [8 x i32], align 16
@.str = private unnamed_addr constant [22 x i8] c"BT3_ESENCIA_INTERFACE\00", align 1, !dbg !93
@PauseMenu_Init.sItems = internal global [5 x %struct.BtlMenuItem] zeroinitializer, align 16, !dbg !99

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlGame_Draw() local_unnamed_addr #0 !dbg !136 {
  tail call void @Hud_Draw() #6, !dbg !137
  tail call void @Port_GsMarker(i32 noundef 19) #6, !dbg !138
  tail call void @BtlScript_UpdateView() #6, !dbg !140
  %1 = tail call i32 @Port_NetActive() #6, !dbg !141
  %2 = icmp ne i32 %1, 0, !dbg !146
  %3 = load i32, ptr @gPauseMenuWhich, align 4
  %4 = icmp eq i32 %3, 0
  %5 = select i1 %2, i1 %4, i1 false, !dbg !147
  br i1 %5, label %6, label %16, !dbg !147

6:                                                ; preds = %0
  %7 = tail call ptr @Battle_GetWork() #6, !dbg !148
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 6640, !dbg !149
  %9 = load i64, ptr %8, align 8, !dbg !149
  %10 = and i64 %9, 16384, !dbg !150
  %11 = icmp eq i64 %10, 0, !dbg !151
  br i1 %11, label %16, label %12, !dbg !152

12:                                               ; preds = %6
  %13 = tail call i32 @BtlPause_GetMenuPad() #6, !dbg !153
  %14 = tail call i32 @Port_NetMe() #6, !dbg !154
  %15 = icmp eq i32 %13, %14, !dbg !155
  br i1 %15, label %16, label %17, !dbg !156

16:                                               ; preds = %12, %6, %0
  tail call void @BtlMenu_DrawAll() #6, !dbg !157
  br label %17, !dbg !158

17:                                               ; preds = %12, %16
  ret void, !dbg !159
}

; Function Attrs: noimplicitfloat
declare !dbg !160 dso_local void @Hud_Draw() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !161 dso_local void @Port_GsMarker(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !164 dso_local void @BtlScript_UpdateView() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PauseMenu_Draw() local_unnamed_addr #0 !dbg !144 {
  %1 = tail call i32 @Port_NetActive() #6, !dbg !165
  %2 = icmp ne i32 %1, 0, !dbg !166
  %3 = load i32, ptr @gPauseMenuWhich, align 4
  %4 = icmp eq i32 %3, 0
  %5 = select i1 %2, i1 %4, i1 false, !dbg !167
  br i1 %5, label %6, label %16, !dbg !167

6:                                                ; preds = %0
  %7 = tail call ptr @Battle_GetWork() #6, !dbg !168
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 6640, !dbg !169
  %9 = load i64, ptr %8, align 8, !dbg !169
  %10 = and i64 %9, 16384, !dbg !170
  %11 = icmp eq i64 %10, 0, !dbg !171
  br i1 %11, label %16, label %12, !dbg !172

12:                                               ; preds = %6
  %13 = tail call i32 @BtlPause_GetMenuPad() #6, !dbg !173
  %14 = tail call i32 @Port_NetMe() #6, !dbg !174
  %15 = icmp eq i32 %13, %14, !dbg !175
  br i1 %15, label %16, label %17, !dbg !176

16:                                               ; preds = %12, %6, %0
  tail call void @BtlMenu_DrawAll() #6, !dbg !177
  br label %17, !dbg !178

17:                                               ; preds = %12, %16
  ret void, !dbg !179
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlGame_IsFighting() local_unnamed_addr #0 !dbg !180 {
  %1 = tail call i32 @BtlSeq_IsFighting() #6, !dbg !183
  ret i32 %1, !dbg !184
}

; Function Attrs: noimplicitfloat
declare !dbg !185 dso_local i32 @BtlSeq_IsFighting() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlGame_IsReplay() local_unnamed_addr #2 !dbg !186 {
  %1 = load i32, ptr @gBtlGameReplayActive, align 4, !dbg !187
  ret i32 %1, !dbg !188
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @PauseMenu_GetMenu(i32 noundef %0) local_unnamed_addr #0 !dbg !2 {
  %2 = alloca { i32, i32, i32, i32 }, align 8, !DIAssignID !189
    #dbg_assign(i1 poison, !123, !DIExpression(DW_OP_LLVM_fragment, 256, 128), !189, ptr %2, !DIExpression(), !190)
    #dbg_value(i32 %0, !114, !DIExpression(), !191)
    #dbg_value(ptr addrspace(271) null, !115, !DIExpression(), !191)
  %3 = tail call i32 @Port_TagTourActive() #6, !dbg !192
  %4 = icmp eq i32 %3, 0, !dbg !193
  br i1 %4, label %5, label %8, !dbg !194

5:                                                ; preds = %1
  %6 = tail call i32 @Battle_GetMode() #6, !dbg !195
  %7 = icmp eq i32 %6, 4, !dbg !196
  br label %8, !dbg !197

8:                                                ; preds = %5, %1
  %9 = phi i1 [ true, %1 ], [ %7, %5 ]
    #dbg_value(i1 %9, !116, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !198)
  %10 = icmp eq i32 %0, 1
  %11 = and i1 %10, %9, !dbg !199
  br i1 %11, label %112, label %12, !dbg !199

12:                                               ; preds = %8
  %13 = tail call i32 @Port_StoryActive() #6, !dbg !201
  %14 = icmp ne i32 %13, 0, !dbg !202
  %15 = or i1 %9, %14, !dbg !203
  %16 = icmp eq i32 %0, 0
  %17 = and i1 %16, %15, !dbg !203
  br i1 %17, label %18, label %82, !dbg !203

18:                                               ; preds = %12
    #dbg_value(i32 0, !119, !DIExpression(), !204)
  %19 = load ptr addrspace(271), ptr @PauseMenu_GetMenu.tree, align 4, !dbg !205
  %20 = icmp eq ptr addrspace(271) %19, null, !dbg !206
  br i1 %20, label %21, label %76, !dbg !207

21:                                               ; preds = %18
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(52) @PauseMenu_GetMenu.tree, ptr noundef nonnull align 4 dereferenceable(52) @gPauseMenuMode1, i64 52, i1 false), !dbg !208
    #dbg_value(i32 0, !122, !DIExpression(), !204)
  %22 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPauseMenuMode1, i64 4), align 4
    #dbg_value(i32 0, !119, !DIExpression(), !204)
  %23 = icmp sgt i32 %22, 0, !dbg !209
  br i1 %23, label %24, label %73, !dbg !210

24:                                               ; preds = %21
  %25 = load ptr addrspace(271), ptr @gPauseMenuMode1, align 4
  br label %26, !dbg !210

26:                                               ; preds = %24, %65
  %27 = phi i32 [ 0, %24 ], [ %66, %65 ]
  %28 = phi i32 [ 0, %24 ], [ %67, %65 ]
    #dbg_value(i32 %27, !119, !DIExpression(), !204)
    #dbg_value(i32 %28, !122, !DIExpression(), !204)
  call void @llvm.lifetime.start.p0(ptr nonnull %2), !dbg !211
  %29 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %25, i32 %28, !dbg !212
  %30 = load i32, ptr addrspace(271) %29, align 4, !dbg !213
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 4, !dbg !213
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !213
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 8, !dbg !213
  %34 = load ptr addrspace(271), ptr addrspace(271) %33, align 4, !dbg !213
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 12, !dbg !213
  %36 = load ptr addrspace(271), ptr addrspace(271) %35, align 4, !dbg !213
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 16, !dbg !213
  %38 = load i32, ptr addrspace(271) %37, align 4, !dbg !213
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 20, !dbg !213
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !213
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 24, !dbg !213
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !213
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 28, !dbg !213
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !213
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %29, i32 32, !dbg !213
  %p32fix.1 = addrspacecast ptr addrspace(271) %45 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(16) %2, ptr noundef nonnull align 4 dereferenceable(16) %p32fix.1, i64 16, i1 false), !dbg !213, !DIAssignID !214
    #dbg_value(i32 %30, !123, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !190)
    #dbg_value(i32 %32, !123, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !190)
    #dbg_value(ptr addrspace(271) %34, !123, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !190)
    #dbg_value(ptr addrspace(271) %36, !123, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !190)
    #dbg_value(i32 %38, !123, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !190)
    #dbg_value(i32 %40, !123, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !190)
    #dbg_value(i32 %42, !123, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !190)
    #dbg_value(i32 %44, !123, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !190)
    #dbg_assign(i1 poison, !123, !DIExpression(DW_OP_LLVM_fragment, 256, 128), !214, ptr %2, !DIExpression(), !190)
  %46 = icmp eq i32 %44, 0, !dbg !215
  br i1 %46, label %47, label %65, !dbg !217

47:                                               ; preds = %26
  %48 = icmp eq i32 %40, 2, !dbg !218
  %49 = icmp eq ptr addrspace(271) %36, addrspacecast (ptr @PauseMenu_SkillListFunc to ptr addrspace(271))
  %50 = select i1 %48, i1 true, i1 %49, !dbg !219
  %51 = icmp eq i32 %32, 20
  %52 = select i1 %50, i1 true, i1 %51, !dbg !219
  br i1 %52, label %53, label %65, !dbg !219

53:                                               ; preds = %47
  %54 = add nsw i32 %27, 1, !dbg !220
    #dbg_value(i32 %54, !119, !DIExpression(), !204)
  %55 = sext i32 %27 to i64, !dbg !221
  %56 = getelementptr inbounds %struct.BtlMenuItem, ptr @PauseMenu_GetMenu.items, i64 %55, !dbg !221
  store i32 %30, ptr %56, align 16, !dbg !222
  %57 = getelementptr inbounds nuw i8, ptr %56, i64 4, !dbg !222
  store i32 %32, ptr %57, align 4, !dbg !222
  %58 = getelementptr inbounds nuw i8, ptr %56, i64 8, !dbg !222
  store ptr addrspace(271) %34, ptr %58, align 8, !dbg !222
  %59 = getelementptr inbounds nuw i8, ptr %56, i64 12, !dbg !222
  store ptr addrspace(271) %36, ptr %59, align 4, !dbg !222
  %60 = getelementptr inbounds nuw i8, ptr %56, i64 16, !dbg !222
  store i32 %38, ptr %60, align 16, !dbg !222
  %61 = getelementptr inbounds nuw i8, ptr %56, i64 20, !dbg !222
  store i32 %40, ptr %61, align 4, !dbg !222
  %62 = getelementptr inbounds nuw i8, ptr %56, i64 24, !dbg !222
  store i32 %42, ptr %62, align 8, !dbg !222
  %63 = getelementptr inbounds nuw i8, ptr %56, i64 28, !dbg !222
  store i32 0, ptr %63, align 4, !dbg !222
  %64 = getelementptr inbounds nuw i8, ptr %56, i64 32, !dbg !222
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %64, ptr noundef nonnull align 8 dereferenceable(16) %2, i64 16, i1 false), !dbg !222
  br label %65, !dbg !221

65:                                               ; preds = %47, %53, %26
  %66 = phi i32 [ %27, %26 ], [ %54, %53 ], [ %27, %47 ], !dbg !204
    #dbg_value(i32 %66, !119, !DIExpression(), !204)
  call void @llvm.lifetime.end.p0(ptr nonnull %2), !dbg !223
  %67 = add nuw nsw i32 %28, 1, !dbg !224
    #dbg_value(i32 %67, !122, !DIExpression(), !204)
  %68 = icmp slt i32 %67, %22, !dbg !225
  %69 = icmp slt i32 %66, 3, !dbg !226
  %70 = select i1 %68, i1 %69, i1 false, !dbg !226
  br i1 %70, label %26, label %71, !dbg !227, !llvm.loop !228

71:                                               ; preds = %65
  %72 = icmp eq i32 %66, 3, !dbg !231
  br i1 %72, label %75, label %73, !dbg !233

73:                                               ; preds = %21, %71
  %74 = load ptr addrspace(271), ptr @PauseMenu_GetMenu.tree, align 4
  br label %76, !dbg !233

75:                                               ; preds = %71
  store ptr addrspace(271) addrspacecast (ptr @PauseMenu_GetMenu.items to ptr addrspace(271)), ptr @PauseMenu_GetMenu.tree, align 4, !dbg !234
  store i32 3, ptr getelementptr inbounds nuw (i8, ptr @PauseMenu_GetMenu.tree, i64 4), align 4, !dbg !236
  store i32 -1, ptr getelementptr inbounds nuw (i8, ptr @PauseMenu_GetMenu.tree, i64 20), align 4, !dbg !237
  br label %76, !dbg !238

76:                                               ; preds = %73, %75, %18
  %77 = phi ptr addrspace(271) [ %74, %73 ], [ addrspacecast (ptr @PauseMenu_GetMenu.items to ptr addrspace(271)), %75 ], [ %19, %18 ]
  %78 = load i32, ptr getelementptr inbounds nuw (i8, ptr @PauseMenu_GetMenu.tree, i64 4), align 4, !dbg !239
  %79 = icmp ne i32 %78, 3, !dbg !241
  %80 = icmp ne ptr addrspace(271) %77, addrspacecast (ptr @PauseMenu_GetMenu.items to ptr addrspace(271))
  %81 = select i1 %79, i1 true, i1 %80, !dbg !242
  br i1 %81, label %82, label %112

82:                                               ; preds = %76, %12
  switch i32 %0, label %109 [
    i32 0, label %83
    i32 1, label %99
  ], !dbg !243

83:                                               ; preds = %82
  %84 = tail call i32 @Battle_GetMode() #6, !dbg !244
  switch i32 %84, label %109 [
    i32 0, label %85
    i32 1, label %92
    i32 2, label %93
    i32 3, label %94
    i32 4, label %95
    i32 5, label %96
    i32 6, label %97
    i32 7, label %98
  ], !dbg !246

85:                                               ; preds = %83
  %86 = tail call i32 @BattleReplay_IsActive() #6, !dbg !247
  %87 = icmp eq i32 %86, 0, !dbg !250
  br i1 %87, label %109, label %88, !dbg !251

88:                                               ; preds = %85
  %89 = tail call i32 @BattleReplay_IsLoaded() #6, !dbg !252
  %90 = icmp eq i32 %89, 0, !dbg !254
  %91 = select i1 %90, ptr addrspace(271) addrspacecast (ptr @gPauseMenuReplayRec to ptr addrspace(271)), ptr addrspace(271) addrspacecast (ptr @gPauseMenuReplayPlay to ptr addrspace(271))
  br label %109

92:                                               ; preds = %83
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPauseMenuMode1 to ptr addrspace(271)), !115, !DIExpression(), !191)
  br label %109, !dbg !255

93:                                               ; preds = %83
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPauseMenuMode2 to ptr addrspace(271)), !115, !DIExpression(), !191)
  br label %109, !dbg !256

94:                                               ; preds = %83
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPauseMenuMode3 to ptr addrspace(271)), !115, !DIExpression(), !191)
  br label %109, !dbg !257

95:                                               ; preds = %83
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPauseMenuMode4 to ptr addrspace(271)), !115, !DIExpression(), !191)
  br label %109, !dbg !258

96:                                               ; preds = %83
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPauseMenuMode5 to ptr addrspace(271)), !115, !DIExpression(), !191)
  br label %109, !dbg !259

97:                                               ; preds = %83
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPauseMenuMode6 to ptr addrspace(271)), !115, !DIExpression(), !191)
  br label %109, !dbg !260

98:                                               ; preds = %83
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPauseMenuMode7 to ptr addrspace(271)), !115, !DIExpression(), !191)
  br label %109, !dbg !261

99:                                               ; preds = %82
  %100 = tail call i32 @Battle_GetMode() #6, !dbg !262
  switch i32 %100, label %109 [
    i32 0, label %101
    i32 1, label %108
  ], !dbg !263

101:                                              ; preds = %99
  %102 = tail call i32 @BattleReplay_IsActive() #6, !dbg !264
  %103 = icmp eq i32 %102, 0, !dbg !267
  br i1 %103, label %109, label %104, !dbg !268

104:                                              ; preds = %101
  %105 = tail call i32 @BattleReplay_IsLoaded() #6, !dbg !269
  %106 = icmp eq i32 %105, 0, !dbg !271
  %107 = select i1 %106, ptr addrspace(271) addrspacecast (ptr @gPauseMenuResultReplayRec to ptr addrspace(271)), ptr addrspace(271) addrspacecast (ptr @gPauseMenuResultReplayPlay to ptr addrspace(271))
  br label %109

108:                                              ; preds = %99
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPauseMenuResultMode1 to ptr addrspace(271)), !115, !DIExpression(), !191)
  br label %109, !dbg !272

109:                                              ; preds = %104, %101, %88, %85, %108, %99, %92, %93, %94, %95, %96, %97, %98, %83, %82
  %110 = phi ptr addrspace(271) [ null, %82 ], [ null, %83 ], [ addrspacecast (ptr @gPauseMenuVersus to ptr addrspace(271)), %85 ], [ %91, %88 ], [ addrspacecast (ptr @gPauseMenuResultMode1 to ptr addrspace(271)), %108 ], [ addrspacecast (ptr @gPauseMenuMode1 to ptr addrspace(271)), %92 ], [ addrspacecast (ptr @gPauseMenuMode2 to ptr addrspace(271)), %93 ], [ addrspacecast (ptr @gPauseMenuMode3 to ptr addrspace(271)), %94 ], [ addrspacecast (ptr @gPauseMenuMode4 to ptr addrspace(271)), %95 ], [ addrspacecast (ptr @gPauseMenuMode5 to ptr addrspace(271)), %96 ], [ addrspacecast (ptr @gPauseMenuMode6 to ptr addrspace(271)), %97 ], [ addrspacecast (ptr @gPauseMenuMode7 to ptr addrspace(271)), %98 ], [ null, %99 ], [ addrspacecast (ptr @gPauseMenuResultVersus to ptr addrspace(271)), %101 ], [ %107, %104 ], !dbg !191
    #dbg_value(ptr addrspace(271) %110, !115, !DIExpression(), !191)
  %111 = addrspacecast ptr addrspace(271) %110 to ptr, !dbg !273
  br label %112, !dbg !274

112:                                              ; preds = %8, %76, %109
  %113 = phi ptr [ %111, %109 ], [ null, %8 ], [ @PauseMenu_GetMenu.tree, %76 ], !dbg !191
  ret ptr %113, !dbg !275
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat
declare !dbg !276 dso_local i32 @Port_TagTourActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !279 dso_local i32 @Battle_GetMode() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !280 dso_local i32 @Port_StoryActive() local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @PauseMenu_SkillListFunc(ptr noundef readonly captures(none) %0) #0 !dbg !281 {
    #dbg_value(ptr %0, !283, !DIExpression(), !356)
  %2 = tail call ptr @BtlMenu_GetWork() #6, !dbg !357
    #dbg_value(ptr addrspace(271) poison, !284, !DIExpression(), !356)
  %3 = load ptr addrspace(271), ptr %0, align 4, !dbg !358
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 28, !dbg !359
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !359
  %6 = icmp eq i32 %5, 4, !dbg !360
  br i1 %6, label %7, label %78, !dbg !361

7:                                                ; preds = %1
  %8 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !362
    #dbg_value(ptr addrspace(271) %8, !284, !DIExpression(), !356)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 32, !dbg !363
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !364
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !364
  %12 = sext i32 %11 to i64, !dbg !365
  %13 = getelementptr inbounds %struct.BtlMenuList, ptr addrspace(271) %9, i32 %11, !dbg !366
    #dbg_value(ptr addrspace(271) %13, !342, !DIExpression(), !367)
  %14 = getelementptr inbounds %struct.Pad, ptr @gPad, i64 %12, !dbg !368
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 400, !dbg !369
  %16 = load i32, ptr %15, align 16, !dbg !370
    #dbg_value(i32 %16, !346, !DIExpression(), !367)
  %17 = load i32, ptr addrspace(271) %13, align 4, !dbg !371
  %18 = icmp sgt i32 %17, 0, !dbg !373
  br i1 %18, label %19, label %78, !dbg !374

19:                                               ; preds = %7
  %20 = add nsw i32 %17, -1, !dbg !375
    #dbg_value(i32 %20, !348, !DIExpression(), !367)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 44, !dbg !376
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !377
    #dbg_value(i32 %22, !349, !DIExpression(), !367)
  %23 = and i32 %16, 2, !dbg !378
  %24 = icmp eq i32 %23, 0, !dbg !380
  br i1 %24, label %28, label %25, !dbg !381

25:                                               ; preds = %19
  %26 = add nsw i32 %22, 1, !dbg !382
    #dbg_value(i32 %26, !349, !DIExpression(), !367)
  %27 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !384
  br label %28, !dbg !385

28:                                               ; preds = %25, %19
  %29 = phi i32 [ %26, %25 ], [ %22, %19 ], !dbg !367
    #dbg_value(i32 %29, !349, !DIExpression(), !367)
  %30 = and i32 %16, 1, !dbg !386
  %31 = icmp eq i32 %30, 0, !dbg !388
  br i1 %31, label %35, label %32, !dbg !389

32:                                               ; preds = %28
  %33 = add nsw i32 %29, -1, !dbg !390
    #dbg_value(i32 %33, !349, !DIExpression(), !367)
  %34 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !392
  br label %35, !dbg !393

35:                                               ; preds = %32, %28
  %36 = phi i32 [ %33, %32 ], [ %29, %28 ], !dbg !367
    #dbg_value(i32 %36, !349, !DIExpression(), !367)
  %37 = icmp slt i32 %36, %17, !dbg !394
  %38 = select i1 %37, i32 %36, i32 0, !dbg !396
    #dbg_value(i32 %38, !349, !DIExpression(), !367)
  %39 = icmp slt i32 %38, 0, !dbg !397
  %40 = select i1 %39, i32 %20, i32 %38, !dbg !399
    #dbg_value(i32 %40, !349, !DIExpression(), !367)
    #dbg_value(i32 0, !350, !DIExpression(), !367)
  %41 = shl i32 %16, 28, !dbg !400
  %42 = ashr i32 %41, 31, !dbg !400
    #dbg_value(i32 %42, !350, !DIExpression(), !367)
  %43 = lshr i32 %16, 2, !dbg !402
  %44 = and i32 %43, 1, !dbg !402
  %45 = add nsw i32 %42, %44, !dbg !402
    #dbg_value(i32 %45, !350, !DIExpression(), !367)
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 48, !dbg !404
  %47 = getelementptr inbounds i32, ptr addrspace(271) %46, i32 %40, !dbg !405
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !406
    #dbg_value(i32 %48, !352, !DIExpression(), !367)
  %49 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 88, !dbg !407
  %50 = getelementptr inbounds i32, ptr addrspace(271) %49, i32 %40, !dbg !408
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !409
    #dbg_value(i32 %51, !353, !DIExpression(), !367)
  %52 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !410
  %53 = getelementptr inbounds i32, ptr addrspace(271) %52, i32 %40, !dbg !411
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !411
  %55 = add nsw i32 %54, -1, !dbg !412
    #dbg_value(i32 %55, !351, !DIExpression(), !367)
  %56 = add nsw i32 %48, 6, !dbg !413
    #dbg_value(i32 %56, !355, !DIExpression(), !367)
    #dbg_value(i32 %51, !354, !DIExpression(), !367)
  %57 = icmp eq i32 %45, 0, !dbg !414
  br i1 %57, label %68, label %58, !dbg !416

58:                                               ; preds = %35
  %59 = icmp slt i32 %45, 0, !dbg !417
  br i1 %59, label %60, label %62, !dbg !420

60:                                               ; preds = %58
  %61 = icmp eq i32 %51, 0, !dbg !421
  br i1 %61, label %66, label %64, !dbg !424

62:                                               ; preds = %58
  %63 = icmp eq i32 %51, %55, !dbg !425
  br i1 %63, label %66, label %64, !dbg !428

64:                                               ; preds = %62, %60
  %65 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 0) #6, !dbg !429
  br label %66, !dbg !430

66:                                               ; preds = %64, %62, %60
  %67 = add nsw i32 %51, %45, !dbg !430
    #dbg_value(i32 %67, !353, !DIExpression(), !367)
  br label %68, !dbg !431

68:                                               ; preds = %66, %35
  %69 = phi i32 [ %67, %66 ], [ %51, %35 ], !dbg !367
    #dbg_value(i32 %69, !353, !DIExpression(), !367)
  %70 = tail call i32 @llvm.smin.i32(i32 %69, i32 %55), !dbg !432
    #dbg_value(i32 %70, !353, !DIExpression(), !367)
  %71 = tail call i32 @llvm.smax.i32(i32 %70, i32 0), !dbg !434
    #dbg_value(i32 %71, !353, !DIExpression(), !367)
  %72 = tail call i32 @llvm.smin.i32(i32 %71, i32 %48), !dbg !436
    #dbg_value(i32 %72, !352, !DIExpression(), !367)
  %73 = icmp sgt i32 %71, %56, !dbg !438
  %74 = add nsw i32 %71, -6, !dbg !440
  %75 = select i1 %73, i32 %74, i32 %72, !dbg !440
    #dbg_value(i32 %75, !352, !DIExpression(), !367)
  store i32 %75, ptr addrspace(271) %47, align 4, !dbg !441
  store i32 %71, ptr addrspace(271) %50, align 4, !dbg !442
  store i32 %40, ptr addrspace(271) %21, align 4, !dbg !443
  %76 = icmp eq i32 %71, %51, !dbg !444
  br i1 %76, label %78, label %77, !dbg !446

77:                                               ; preds = %68
  tail call void @FontIcon_ResetAnim() #6, !dbg !447
  br label %78, !dbg !449

78:                                               ; preds = %77, %68, %7, %1
  ret i32 0, !dbg !450
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #3

; Function Attrs: noimplicitfloat
declare !dbg !451 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !452 dso_local i32 @BattleReplay_IsLoaded() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @PauseMenu_ConfirmFunc(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !453 {
    #dbg_value(ptr %0, !455, !DIExpression(), !459)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !460
  %3 = load i32, ptr %2, align 4, !dbg !460
  %4 = icmp eq i32 %3, 0, !dbg !461
  br i1 %4, label %8, label %5, !dbg !462

5:                                                ; preds = %1
  %6 = load i32, ptr @gPauseMenuWhich, align 4, !dbg !463
  %7 = tail call ptr @PauseMenu_GetMenu(i32 noundef %6) #7, !dbg !464
    #dbg_value(ptr addrspace(271) poison, !456, !DIExpression(), !465)
  tail call void @BtlMenu_SetValue(ptr noundef %7, i32 noundef 1, i32 noundef 0) #6, !dbg !466
  tail call void @BtlMenu_SetValue(ptr noundef %7, i32 noundef 0, i32 noundef 0) #6, !dbg !467
  store i32 2, ptr @gPauseMenuConfirmCursor, align 16, !dbg !468
  br label %8, !dbg !469

8:                                                ; preds = %5, %1
  ret i32 0, !dbg !470
}

; Function Attrs: noimplicitfloat
declare !dbg !471 dso_local void @BtlMenu_SetValue(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !474 dso_local ptr @BtlMenu_GetWork() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !478 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !481 dso_local void @FontIcon_ResetAnim() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local noundef i32 @PauseMenu_CpuLevelFunc(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !482 {
    #dbg_value(ptr %0, !484, !DIExpression(), !493)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !494
  %3 = load i32, ptr %2, align 4, !dbg !494
  %4 = icmp eq i32 %3, 0, !dbg !495
  br i1 %4, label %11, label %5, !dbg !496

5:                                                ; preds = %1
  %6 = load i32, ptr @gPauseMenuWhich, align 4, !dbg !497
  %7 = tail call ptr @PauseMenu_GetMenu(i32 noundef %6) #7, !dbg !498
    #dbg_value(ptr addrspace(271) poison, !486, !DIExpression(), !499)
  tail call void @BtlMenu_SetValue(ptr noundef %7, i32 noundef 2, i32 noundef 0) #6, !dbg !500
  tail call void @BtlMenu_SetValue(ptr noundef %7, i32 noundef 3, i32 noundef 0) #6, !dbg !501
  tail call void @BtlMenu_SetValue(ptr noundef %7, i32 noundef 4, i32 noundef 0) #6, !dbg !502
  tail call void @BtlMenu_SetValue(ptr noundef %7, i32 noundef 5, i32 noundef 0) #6, !dbg !503
  tail call void @BtlMenu_SetValue(ptr noundef %7, i32 noundef 6, i32 noundef 0) #6, !dbg !504
  tail call void @BtlMenu_SetValue(ptr noundef %7, i32 noundef 7, i32 noundef 0) #6, !dbg !505
  tail call void @BtlMenu_SetPicked(ptr noundef %7, i32 noundef 2, i32 noundef 0) #6, !dbg !506
  tail call void @BtlMenu_SetPicked(ptr noundef %7, i32 noundef 3, i32 noundef 0) #6, !dbg !507
  tail call void @BtlMenu_SetPicked(ptr noundef %7, i32 noundef 4, i32 noundef 0) #6, !dbg !508
  tail call void @BtlMenu_SetPicked(ptr noundef %7, i32 noundef 5, i32 noundef 0) #6, !dbg !509
  tail call void @BtlMenu_SetPicked(ptr noundef %7, i32 noundef 6, i32 noundef 0) #6, !dbg !510
  tail call void @BtlMenu_SetPicked(ptr noundef %7, i32 noundef 7, i32 noundef 0) #6, !dbg !511
  %8 = tail call i32 @BtlAiMgr_GetLevel(i32 noundef 1) #6, !dbg !512
  %9 = tail call i32 @CpuLevel_ToSetting(i32 noundef %8) #6, !dbg !513
    #dbg_value(i32 %9, !485, !DIExpression(), !493)
  %10 = add i32 %9, 2, !dbg !514
  store i32 %10, ptr @gPauseMenuCpuLevelCursor, align 16, !dbg !516
  br label %11, !dbg !517

11:                                               ; preds = %5, %1
  %12 = load ptr addrspace(271), ptr %0, align 4, !dbg !518
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 28, !dbg !519
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !519
  %15 = icmp eq i32 %14, 4, !dbg !520
  br i1 %15, label %16, label %32, !dbg !521

16:                                               ; preds = %11
  %17 = load i32, ptr @gPauseMenuWhich, align 4, !dbg !522
  %18 = tail call ptr @PauseMenu_GetMenu(i32 noundef %17) #7, !dbg !523
    #dbg_value(ptr addrspace(271) poison, !489, !DIExpression(), !524)
  %19 = tail call i32 @BtlMenu_GetPicked(ptr noundef %18, i32 noundef 2) #6, !dbg !525
  %20 = tail call i32 @BtlMenu_GetPicked(ptr noundef %18, i32 noundef 3) #6, !dbg !526
  %21 = tail call i32 @BtlMenu_GetPicked(ptr noundef %18, i32 noundef 4) #6, !dbg !527
  %22 = tail call i32 @BtlMenu_GetPicked(ptr noundef %18, i32 noundef 5) #6, !dbg !528
  %23 = tail call i32 @BtlMenu_GetPicked(ptr noundef %18, i32 noundef 6) #6, !dbg !529
  %24 = tail call i32 @BtlMenu_GetPicked(ptr noundef %18, i32 noundef 7) #6, !dbg !530
  %25 = load i32, ptr @gPauseMenuCpuLevelCursor, align 16, !dbg !531
    #dbg_value(i32 %25, !492, !DIExpression(), !524)
  %26 = icmp eq i32 %25, 1, !dbg !532
  br i1 %26, label %30, label %27, !dbg !534

27:                                               ; preds = %16
  %28 = add nsw i32 %25, -2, !dbg !535
  %29 = tail call i32 @CpuLevel_FromSetting(i32 noundef %28) #6, !dbg !537
    #dbg_value(i32 %29, !485, !DIExpression(), !493)
  br label %30

30:                                               ; preds = %16, %27
  %31 = phi i32 [ %29, %27 ], [ -1, %16 ], !dbg !538
    #dbg_value(i32 %31, !485, !DIExpression(), !493)
  tail call void @BtlAiMgr_SetLevel(i32 noundef 1, i32 noundef %31) #6, !dbg !539
  br label %32, !dbg !540

32:                                               ; preds = %30, %11
  ret i32 0, !dbg !541
}

; Function Attrs: noimplicitfloat
declare !dbg !542 dso_local void @BtlMenu_SetPicked(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !543 dso_local i32 @CpuLevel_ToSetting(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !546 dso_local i32 @BtlAiMgr_GetLevel(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !547 dso_local i32 @BtlMenu_GetPicked(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !550 dso_local i32 @CpuLevel_FromSetting(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !551 dso_local void @BtlAiMgr_SetLevel(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PauseMenu_Reset() local_unnamed_addr #0 !dbg !552 {
  %1 = tail call ptr @PauseMenu_GetMenu(i32 noundef 0) #7, !dbg !553
  tail call void @BtlMenu_Reset(ptr noundef %1) #6, !dbg !554
  %2 = tail call ptr @PauseMenu_GetMenu(i32 noundef 1) #7, !dbg !555
  tail call void @BtlMenu_Reset(ptr noundef %2) #6, !dbg !556
  store i32 0, ptr @gPauseMenuWhich, align 4, !dbg !557
  tail call void @BtlMenu_SetScript(ptr noundef null) #6, !dbg !558
  ret void, !dbg !559
}

; Function Attrs: noimplicitfloat
declare !dbg !560 dso_local void @BtlMenu_Reset(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !563 dso_local void @BtlMenu_SetScript(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PauseMenu_Init() local_unnamed_addr #0 !dbg !101 {
  %1 = tail call ptr @getenv(ptr noundef nonnull @.str) #6, !dbg !567
  %2 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !568
    #dbg_value(ptr addrspace(271) %2, !105, !DIExpression(), !569)
  %3 = tail call i32 @Port_NetActive() #6, !dbg !570
    #dbg_value(i32 %3, !109, !DIExpression(), !569)
  %4 = icmp ne i32 %3, 0, !dbg !571
  br i1 %4, label %14, label %5, !dbg !573

5:                                                ; preds = %0
  %6 = icmp eq ptr addrspace(271) %2, null, !dbg !574
  br i1 %6, label %99, label %7, !dbg !575

7:                                                ; preds = %5
  %8 = load i8, ptr addrspace(271) %2, align 1, !dbg !576
  %9 = icmp eq i8 %8, 49, !dbg !577
  br i1 %9, label %10, label %99, !dbg !578

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 1, !dbg !579
  %12 = load i8, ptr addrspace(271) %11, align 1, !dbg !579
  %13 = icmp eq i8 %12, 0, !dbg !580
  br i1 %13, label %14, label %99, !dbg !581

14:                                               ; preds = %10, %0
    #dbg_value(ptr @gPauseMenuResultVersus, !582, !DIExpression(), !590)
    #dbg_value(i32 14, !587, !DIExpression(), !590)
    #dbg_value(i32 0, !588, !DIExpression(), !590)
  %15 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPauseMenuResultVersus, i64 4), align 4
  %16 = icmp sgt i32 %15, 0, !dbg !593
  br i1 %16, label %17, label %42, !dbg !595

17:                                               ; preds = %14
  %18 = load ptr addrspace(271), ptr @gPauseMenuResultVersus, align 4
  br label %19, !dbg !595

19:                                               ; preds = %40, %17
  %20 = phi i32 [ 0, %17 ], [ %25, %40 ]
    #dbg_value(i32 %20, !588, !DIExpression(), !590)
  %21 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %18, i32 %20, !dbg !596
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 4, !dbg !599
  %23 = load i32, ptr addrspace(271) %22, align 4, !dbg !599
  %24 = icmp eq i32 %23, 14, !dbg !600
  %25 = add nuw nsw i32 %20, 1, !dbg !601
  br i1 %24, label %26, label %40, !dbg !602

26:                                               ; preds = %19
    #dbg_value(i32 %20, !589, !DIExpression(), !590)
  %27 = icmp slt i32 %25, %15, !dbg !603
  br i1 %27, label %28, label %37, !dbg !606

28:                                               ; preds = %26, %28
  %29 = phi i32 [ %34, %28 ], [ %25, %26 ]
  %30 = phi i32 [ %29, %28 ], [ %20, %26 ]
    #dbg_value(i32 %30, !589, !DIExpression(), !590)
  %31 = load ptr addrspace(271), ptr @gPauseMenuResultVersus, align 4, !dbg !607
  %32 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %31, i32 %30, !dbg !609
  %33 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %31, i32 %29, !dbg !610
  %p32fix.2 = addrspacecast ptr addrspace(271) %32 to ptr
  %p32fix.3 = addrspacecast ptr addrspace(271) %33 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(48) %p32fix.2, ptr noundef nonnull align 4 dereferenceable(48) %p32fix.3, i64 48, i1 false), !dbg !611
    #dbg_value(i32 %29, !589, !DIExpression(), !590)
  %34 = add nuw nsw i32 %29, 1, !dbg !612
  %35 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPauseMenuResultVersus, i64 4), align 4, !dbg !613
  %36 = icmp slt i32 %34, %35, !dbg !614
  br i1 %36, label %28, label %37, !dbg !615, !llvm.loop !616

37:                                               ; preds = %28, %26
  %38 = phi i32 [ %15, %26 ], [ %35, %28 ], !dbg !613
  %39 = add nsw i32 %38, -1, !dbg !619
  store i32 %39, ptr getelementptr inbounds nuw (i8, ptr @gPauseMenuResultVersus, i64 4), align 4, !dbg !620
  br label %42, !dbg !621

40:                                               ; preds = %19
    #dbg_value(i32 %25, !588, !DIExpression(), !590)
  %41 = icmp eq i32 %25, %15, !dbg !622
  br i1 %41, label %42, label %19, !dbg !623, !llvm.loop !624

42:                                               ; preds = %40, %37, %14
  %43 = phi i32 [ %15, %14 ], [ %39, %37 ], [ %15, %40 ]
    #dbg_value(ptr @gPauseMenuResultVersus, !582, !DIExpression(), !627)
    #dbg_value(i32 24, !587, !DIExpression(), !627)
    #dbg_value(i32 0, !588, !DIExpression(), !627)
  %44 = icmp sgt i32 %43, 0
  %45 = select i1 %4, i1 %44, i1 false, !dbg !631
  br i1 %45, label %46, label %99, !dbg !631

46:                                               ; preds = %42
  %47 = load ptr addrspace(271), ptr @gPauseMenuResultVersus, align 4
  br label %48, !dbg !632

48:                                               ; preds = %69, %46
  %49 = phi i32 [ 0, %46 ], [ %54, %69 ]
    #dbg_value(i32 %49, !588, !DIExpression(), !627)
  %50 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %47, i32 %49, !dbg !633
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 4, !dbg !634
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !634
  %53 = icmp eq i32 %52, 24, !dbg !635
  %54 = add nuw nsw i32 %49, 1, !dbg !636
  br i1 %53, label %55, label %69, !dbg !637

55:                                               ; preds = %48
    #dbg_value(i32 %49, !589, !DIExpression(), !627)
  %56 = icmp slt i32 %54, %43, !dbg !638
  br i1 %56, label %57, label %66, !dbg !639

57:                                               ; preds = %55, %57
  %58 = phi i32 [ %63, %57 ], [ %54, %55 ]
  %59 = phi i32 [ %58, %57 ], [ %49, %55 ]
    #dbg_value(i32 %59, !589, !DIExpression(), !627)
  %60 = load ptr addrspace(271), ptr @gPauseMenuResultVersus, align 4, !dbg !640
  %61 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %60, i32 %59, !dbg !641
  %62 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %60, i32 %58, !dbg !642
  %p32fix.4 = addrspacecast ptr addrspace(271) %61 to ptr
  %p32fix.5 = addrspacecast ptr addrspace(271) %62 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(48) %p32fix.4, ptr noundef nonnull align 4 dereferenceable(48) %p32fix.5, i64 48, i1 false), !dbg !643
    #dbg_value(i32 %58, !589, !DIExpression(), !627)
  %63 = add nuw nsw i32 %58, 1, !dbg !644
  %64 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPauseMenuResultVersus, i64 4), align 4, !dbg !645
  %65 = icmp slt i32 %63, %64, !dbg !646
  br i1 %65, label %57, label %66, !dbg !647, !llvm.loop !648

66:                                               ; preds = %57, %55
  %67 = phi i32 [ %43, %55 ], [ %64, %57 ], !dbg !645
  %68 = add nsw i32 %67, -1, !dbg !651
  store i32 %68, ptr getelementptr inbounds nuw (i8, ptr @gPauseMenuResultVersus, i64 4), align 4, !dbg !652
  br label %71, !dbg !653

69:                                               ; preds = %48
    #dbg_value(i32 %54, !588, !DIExpression(), !627)
  %70 = icmp eq i32 %54, %43, !dbg !654
  br i1 %70, label %71, label %48, !dbg !655, !llvm.loop !656

71:                                               ; preds = %69, %66
  %72 = phi i32 [ %68, %66 ], [ %43, %69 ]
    #dbg_value(ptr @gPauseMenuResultVersus, !582, !DIExpression(), !659)
    #dbg_value(i32 23, !587, !DIExpression(), !659)
    #dbg_value(i32 0, !588, !DIExpression(), !659)
  %73 = icmp sgt i32 %72, 0, !dbg !661
  br i1 %73, label %74, label %99, !dbg !662

74:                                               ; preds = %71
  %75 = load ptr addrspace(271), ptr @gPauseMenuResultVersus, align 4
  br label %76, !dbg !662

76:                                               ; preds = %97, %74
  %77 = phi i32 [ 0, %74 ], [ %82, %97 ]
    #dbg_value(i32 %77, !588, !DIExpression(), !659)
  %78 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %75, i32 %77, !dbg !663
  %79 = getelementptr inbounds nuw i8, ptr addrspace(271) %78, i32 4, !dbg !664
  %80 = load i32, ptr addrspace(271) %79, align 4, !dbg !664
  %81 = icmp eq i32 %80, 23, !dbg !665
  %82 = add nuw nsw i32 %77, 1, !dbg !666
  br i1 %81, label %83, label %97, !dbg !667

83:                                               ; preds = %76
    #dbg_value(i32 %77, !589, !DIExpression(), !659)
  %84 = icmp slt i32 %82, %72, !dbg !668
  br i1 %84, label %85, label %94, !dbg !669

85:                                               ; preds = %83, %85
  %86 = phi i32 [ %91, %85 ], [ %82, %83 ]
  %87 = phi i32 [ %86, %85 ], [ %77, %83 ]
    #dbg_value(i32 %87, !589, !DIExpression(), !659)
  %88 = load ptr addrspace(271), ptr @gPauseMenuResultVersus, align 4, !dbg !670
  %89 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %88, i32 %87, !dbg !671
  %90 = getelementptr inbounds nuw %struct.BtlMenuItem, ptr addrspace(271) %88, i32 %86, !dbg !672
  %p32fix.6 = addrspacecast ptr addrspace(271) %89 to ptr
  %p32fix.7 = addrspacecast ptr addrspace(271) %90 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef align 4 dereferenceable(48) %p32fix.6, ptr noundef nonnull align 4 dereferenceable(48) %p32fix.7, i64 48, i1 false), !dbg !673
    #dbg_value(i32 %86, !589, !DIExpression(), !659)
  %91 = add nuw nsw i32 %86, 1, !dbg !674
  %92 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPauseMenuResultVersus, i64 4), align 4, !dbg !675
  %93 = icmp slt i32 %91, %92, !dbg !676
  br i1 %93, label %85, label %94, !dbg !677, !llvm.loop !678

94:                                               ; preds = %85, %83
  %95 = phi i32 [ %72, %83 ], [ %92, %85 ], !dbg !675
  %96 = add nsw i32 %95, -1, !dbg !681
  store i32 %96, ptr getelementptr inbounds nuw (i8, ptr @gPauseMenuResultVersus, i64 4), align 4, !dbg !682
  br label %99, !dbg !683

97:                                               ; preds = %76
    #dbg_value(i32 %82, !588, !DIExpression(), !659)
  %98 = icmp eq i32 %82, %72, !dbg !684
  br i1 %98, label %99, label %76, !dbg !685, !llvm.loop !686

99:                                               ; preds = %97, %5, %7, %10, %94, %71, %42
  %100 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPauseMenuMode1, i64 4), align 4, !dbg !689
  %101 = icmp eq i32 %100, 4, !dbg !692
  %102 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPauseMenuMode6, i64 4), align 4
  %103 = icmp sgt i32 %102, 4
  %104 = select i1 %101, i1 %103, i1 false, !dbg !693
  br i1 %104, label %105, label %116, !dbg !693

105:                                              ; preds = %99
  %106 = load ptr addrspace(271), ptr @gPauseMenuMode6, align 4, !dbg !694
  %107 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 196, !dbg !695
  %108 = load i32, ptr addrspace(271) %107, align 4, !dbg !695
  %109 = icmp eq i32 %108, 12, !dbg !696
  br i1 %109, label %110, label %116, !dbg !697

110:                                              ; preds = %105
  %111 = load ptr addrspace(271), ptr @gPauseMenuMode1, align 4, !dbg !698
  %p32fix.8 = addrspacecast ptr addrspace(271) %111 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) @PauseMenu_Init.sItems, ptr noundef align 4 dereferenceable(48) %p32fix.8, i64 48, i1 false), !dbg !700
  %112 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 48, !dbg !701
  %p32fix.9 = addrspacecast ptr addrspace(271) %112 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) getelementptr inbounds nuw (i8, ptr @PauseMenu_Init.sItems, i64 48), ptr noundef nonnull align 4 dereferenceable(48) %p32fix.9, i64 48, i1 false), !dbg !702
  %113 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 96, !dbg !703
  %p32fix.10 = addrspacecast ptr addrspace(271) %113 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) getelementptr inbounds nuw (i8, ptr @PauseMenu_Init.sItems, i64 96), ptr noundef nonnull align 4 dereferenceable(48) %p32fix.10, i64 48, i1 false), !dbg !704
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %106, i32 192, !dbg !705
  %p32fix.11 = addrspacecast ptr addrspace(271) %114 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) getelementptr inbounds nuw (i8, ptr @PauseMenu_Init.sItems, i64 144), ptr noundef nonnull align 4 dereferenceable(48) %p32fix.11, i64 48, i1 false), !dbg !706
  store i16 3, ptr getelementptr inbounds nuw (i8, ptr @PauseMenu_Init.sItems, i64 146), align 2, !dbg !707
  store i16 3, ptr getelementptr inbounds nuw (i8, ptr @PauseMenu_Init.sItems, i64 144), align 16, !dbg !708
  %115 = getelementptr inbounds nuw i8, ptr addrspace(271) %111, i32 144, !dbg !709
  %p32fix.12 = addrspacecast ptr addrspace(271) %115 to ptr
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 16 dereferenceable(48) getelementptr inbounds nuw (i8, ptr @PauseMenu_Init.sItems, i64 192), ptr noundef nonnull align 4 dereferenceable(48) %p32fix.12, i64 48, i1 false), !dbg !710
  store ptr addrspace(271) addrspacecast (ptr @PauseMenu_Init.sItems to ptr addrspace(271)), ptr @gPauseMenuMode1, align 4, !dbg !711
  store i32 5, ptr getelementptr inbounds nuw (i8, ptr @gPauseMenuMode1, i64 4), align 4, !dbg !712
  br label %116, !dbg !713

116:                                              ; preds = %110, %105, %99
  tail call void @BtlMenu_Init() #6, !dbg !714
  ret void, !dbg !715
}

; Function Attrs: noimplicitfloat
declare !dbg !716 dso_local ptr @getenv(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !721 dso_local i32 @Port_NetActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !722 dso_local void @BtlMenu_Init() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @PauseMenu_Term() local_unnamed_addr #0 !dbg !723 {
  tail call void @BtlMenu_Term() #6, !dbg !724
  ret void, !dbg !725
}

; Function Attrs: noimplicitfloat
declare !dbg !726 dso_local void @BtlMenu_Term() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @PauseMenu_Update(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !727 {
    #dbg_value(i32 %0, !731, !DIExpression(), !748)
    #dbg_value(i32 %1, !732, !DIExpression(), !748)
  store i32 %1, ptr @gPauseMenuWhich, align 4, !dbg !749
  %3 = tail call ptr @PauseMenu_GetMenu(i32 noundef %1) #7, !dbg !750
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !751
    #dbg_value(ptr addrspace(271) %4, !734, !DIExpression(), !748)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !752
  br i1 %5, label %6, label %11, !dbg !754

6:                                                ; preds = %2
  %7 = tail call ptr @Battle_GetWork() #6, !dbg !755
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 6640, !dbg !757
  %9 = load i64, ptr %8, align 8, !dbg !758
  %10 = and i64 %9, -257, !dbg !759
  store i64 %10, ptr %8, align 8, !dbg !760
  tail call void @BtlMenu_ClearActive() #6, !dbg !761
  tail call void @BtlMenu_SetScript(ptr noundef null) #6, !dbg !762
  tail call void @Adx_ResumeSeVoice() #6, !dbg !763
  br label %79, !dbg !764

11:                                               ; preds = %2
  %12 = icmp eq i32 %1, 0, !dbg !765
  br i1 %12, label %13, label %28, !dbg !766

13:                                               ; preds = %11
  %14 = tail call i32 @BattleReplay_IsActive() #6, !dbg !767
  %15 = icmp eq i32 %14, 0, !dbg !768
  br i1 %15, label %18, label %16, !dbg !769

16:                                               ; preds = %13
  %17 = tail call i32 @BattleSide_GetObjId(i32 noundef %0) #6, !dbg !770
    #dbg_value(i32 %17, !736, !DIExpression(), !771)
  br label %20, !dbg !772

18:                                               ; preds = %13
  %19 = tail call i32 @Port_PauseFighterObjId(i32 noundef %0) #6, !dbg !774
    #dbg_value(i32 %19, !736, !DIExpression(), !771)
  br label %20, !dbg !772

20:                                               ; preds = %16, %18
  %21 = phi i32 [ %19, %18 ], [ %17, %16 ]
  %22 = tail call i32 @Port_TagTourObserving() #6, !dbg !775
  %23 = icmp eq i32 %22, 0, !dbg !776
  br i1 %23, label %31, label %24, !dbg !777

24:                                               ; preds = %20
  %25 = tail call i32 @Port_Spectated(i32 noundef 0) #6, !dbg !778
  %26 = tail call i32 @Port_FighterObjId(i32 noundef %25) #6, !dbg !780
    #dbg_value(i32 %26, !736, !DIExpression(), !771)
  %27 = icmp slt i32 %26, 0, !dbg !781
  br i1 %27, label %28, label %34, !dbg !783

28:                                               ; preds = %24, %11
  %29 = phi i32 [ %0, %11 ], [ 0, %24 ]
  %30 = tail call i32 @BattleSide_GetObjId(i32 noundef %29) #6, !dbg !771
  br label %31, !dbg !784

31:                                               ; preds = %28, %20
  %32 = phi i32 [ %21, %20 ], [ %30, %28 ], !dbg !771
    #dbg_value(i32 %32, !736, !DIExpression(), !771)
  %33 = icmp sgt i32 %32, -1, !dbg !784
  br i1 %33, label %34, label %37, !dbg !785

34:                                               ; preds = %24, %31
  %35 = phi i32 [ %32, %31 ], [ %26, %24 ]
  %36 = tail call ptr @BtlObj_Get(i32 noundef %35) #6, !dbg !786
  br label %37, !dbg !787

37:                                               ; preds = %31, %34
  %38 = phi ptr [ %36, %34 ], [ null, %31 ], !dbg !788
  %39 = addrspacecast ptr %38 to ptr addrspace(271), !dbg !789
    #dbg_value(ptr addrspace(271) %39, !738, !DIExpression(), !771)
  %40 = icmp eq ptr addrspace(271) %39, null, !dbg !790
  br i1 %40, label %44, label %41, !dbg !791

41:                                               ; preds = %37
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %39, i32 188, !dbg !792
  %43 = load ptr addrspace(271), ptr addrspace(271) %42, align 4, !dbg !792
  br label %44, !dbg !793

44:                                               ; preds = %37, %41
  %45 = phi ptr addrspace(271) [ %43, %41 ], [ null, %37 ], !dbg !793
  %46 = addrspacecast ptr addrspace(271) %45 to ptr, !dbg !793
  tail call void @BtlMenu_SetScript(ptr noundef %46) #6, !dbg !794
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @BattleResult_Set to ptr addrspace(271)), !733, !DIExpression(), !748)
  %47 = tail call i32 @BtlMenu_Update(i32 noundef %1, ptr noundef null, ptr noundef %3, i32 noundef %0) #6, !dbg !795
  %48 = icmp eq i32 %47, 0, !dbg !797
  br i1 %48, label %54, label %49, !dbg !798

49:                                               ; preds = %44
  %50 = tail call ptr @Battle_GetWork() #6, !dbg !799
  %51 = getelementptr inbounds nuw i8, ptr %50, i64 6640, !dbg !801
  %52 = load i64, ptr %51, align 8, !dbg !802
  %53 = and i64 %52, -257, !dbg !803
  store i64 %53, ptr %51, align 8, !dbg !804
  tail call void @BtlMenu_ClearActive() #6, !dbg !805
  tail call void @BtlMenu_SetScript(ptr noundef null) #6, !dbg !806
  tail call void @Adx_ResumeSeVoice() #6, !dbg !807
  br label %79, !dbg !808

54:                                               ; preds = %44
  tail call void @BtlMenu_SetTop(ptr noundef %3) #6, !dbg !809
  %55 = tail call ptr @BtlMenu_FindResult(ptr noundef null, ptr noundef %3) #6, !dbg !810
  %56 = addrspacecast ptr %55 to ptr addrspace(271), !dbg !811
    #dbg_value(ptr addrspace(271) %56, !735, !DIExpression(), !748)
  %57 = icmp eq ptr addrspace(271) %56, null, !dbg !812
  br i1 %57, label %79, label %58, !dbg !814

58:                                               ; preds = %54
  %59 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #6, !dbg !815
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 4, !dbg !817
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !818
  switch i32 %61, label %79 [
    i32 12, label %62
    i32 19, label %63
    i32 13, label %64
    i32 14, label %65
    i32 15, label %66
    i32 16, label %67
    i32 18, label %68
    i32 17, label %69
    i32 20, label %70
    i32 23, label %74
    i32 24, label %75
    i32 25, label %76
    i32 26, label %77
    i32 21, label %78
  ], !dbg !819

62:                                               ; preds = %58
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 32768) #6, !dbg !820
  br label %79, !dbg !822

63:                                               ; preds = %58
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 32768) #6, !dbg !823
  br label %79, !dbg !824

64:                                               ; preds = %58
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 16) #6, !dbg !825
  br label %79, !dbg !826

65:                                               ; preds = %58
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 128) #6, !dbg !827
  br label %79, !dbg !828

66:                                               ; preds = %58
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 8) #6, !dbg !829
  br label %79, !dbg !830

67:                                               ; preds = %58
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 256) #6, !dbg !831
  br label %79, !dbg !832

68:                                               ; preds = %58
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 512) #6, !dbg !833
  br label %79, !dbg !834

69:                                               ; preds = %58
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 1024) #6, !dbg !835
  br label %79, !dbg !836

70:                                               ; preds = %58
  tail call void @Port_TagTourSurrender() #6, !dbg !837
  %71 = icmp eq i32 %0, 0, !dbg !839
  br i1 %71, label %72, label %73, !dbg !841

72:                                               ; preds = %70
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 32) #6, !dbg !842
  br label %79, !dbg !844

73:                                               ; preds = %70
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 64) #6, !dbg !845
  br label %79

74:                                               ; preds = %58
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 4096) #6, !dbg !847
  br label %79, !dbg !848

75:                                               ; preds = %58
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 65536) #6, !dbg !849
  br label %79, !dbg !850

76:                                               ; preds = %58
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 65536) #6, !dbg !851
  br label %79, !dbg !852

77:                                               ; preds = %58
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 32) #6, !dbg !853
  br label %79, !dbg !854

78:                                               ; preds = %58
  tail call void @BattleResult_Set(i32 noundef 8, i32 noundef 32) #6, !dbg !855
  br label %79, !dbg !856

79:                                               ; preds = %54, %72, %73, %58, %78, %77, %76, %75, %74, %69, %68, %67, %66, %65, %64, %63, %62, %49, %6
  %80 = phi i32 [ 0, %6 ], [ 0, %49 ], [ 1, %62 ], [ 1, %63 ], [ 1, %64 ], [ 1, %65 ], [ 1, %66 ], [ 1, %67 ], [ 1, %68 ], [ 1, %69 ], [ 1, %74 ], [ 1, %75 ], [ 1, %76 ], [ 1, %77 ], [ 1, %78 ], [ 1, %58 ], [ 1, %73 ], [ 1, %72 ], [ 1, %54 ], !dbg !748
  ret i32 %80, !dbg !857
}

; Function Attrs: noimplicitfloat
declare !dbg !858 dso_local ptr @Battle_GetWork() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1013 dso_local void @BtlMenu_ClearActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1014 dso_local void @Adx_ResumeSeVoice() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1015 dso_local i32 @Port_PauseFighterObjId(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1016 dso_local i32 @BattleSide_GetObjId(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1017 dso_local i32 @Port_TagTourObserving() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1018 dso_local i32 @Port_FighterObjId(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1021 dso_local i32 @Port_Spectated(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1022 dso_local ptr @BtlObj_Get(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare dso_local void @BattleResult_Set(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1026 dso_local i32 @BtlMenu_Update(i32 noundef, ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1029 dso_local void @BtlMenu_SetTop(ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1030 dso_local ptr @BtlMenu_FindResult(ptr noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1034 dso_local void @Port_TagTourSurrender() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1035 dso_local i32 @BtlPause_GetMenuPad() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1036 dso_local i32 @Port_NetMe() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1037 dso_local void @BtlMenu_DrawAll() local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p271.p271.i64(ptr addrspace(271) noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #4

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #5

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #5

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #4 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #5 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!65}
!llvm.module.flags = !{!128, !129, !130, !131, !132, !133, !134}
!llvm.ident = !{!135}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "tree", scope: !2, file: !3, line: 103, type: !7, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "PauseMenu_GetMenu", scope: !3, file: !3, line: 94, type: !4, scopeLine: 94, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !65, retainedNodes: !113, keyInstructions: true)
!3 = !DIFile(filename: "src/battle/hud_0.c", directory: "/tmp/bt3-duelo-narrador-pc-20261209")
!4 = !DISubroutineType(types: !5)
!5 = !{!6, !24}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenu", file: !8, line: 21, baseType: !9)
!8 = !DIFile(filename: "include/battle/hud_0.h", directory: "/tmp/bt3-duelo-narrador-pc-20261209")
!9 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenu", file: !8, line: 74, size: 416, elements: !10)
!10 = !{!11, !50, !51, !54, !55, !56, !57, !58, !59, !60, !61, !62, !63, !64}
!11 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !9, file: !8, line: 75, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuItem", file: !8, line: 72, baseType: !14)
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuItem", file: !8, line: 59, size: 384, elements: !15)
!15 = !{!16, !23, !26, !28, !42, !43, !44, !45, !46, !47, !48, !49}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !14, file: !8, line: 60, baseType: !17, size: 32)
!17 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 32, elements: !21)
!18 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !19, line: 15, baseType: !20)
!19 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-duelo-narrador-pc-20261209")
!20 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!21 = !{!22}
!22 = !DISubrange(count: 2)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !14, file: !8, line: 61, baseType: !24, size: 32, offset: 32)
!24 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !19, line: 17, baseType: !25)
!25 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!26 = !DIDerivedType(tag: DW_TAG_member, name: "sub", scope: !14, file: !8, line: 62, baseType: !27, size: 32, offset: 64)
!27 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "func", scope: !14, file: !8, line: 63, baseType: !29, size: 32, offset: 96)
!29 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuFunc", file: !8, line: 32, baseType: !30)
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 32)
!31 = !DISubroutineType(types: !32)
!32 = !{!24, !33}
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !34, size: 64)
!34 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuEvent", file: !8, line: 30, baseType: !35)
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuEvent", file: !8, line: 24, size: 160, elements: !36)
!36 = !{!37, !38, !39, !40, !41}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "menu", scope: !35, file: !8, line: 25, baseType: !27, size: 32)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !35, file: !8, line: 26, baseType: !24, size: 32, offset: 32)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !35, file: !8, line: 27, baseType: !24, size: 32, offset: 64)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !35, file: !8, line: 28, baseType: !24, size: 32, offset: 96)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "selected", scope: !35, file: !8, line: 29, baseType: !24, size: 32, offset: 128)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "arg", scope: !14, file: !8, line: 64, baseType: !24, size: 32, offset: 128)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "type", scope: !14, file: !8, line: 65, baseType: !24, size: 32, offset: 160)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !14, file: !8, line: 66, baseType: !24, size: 32, offset: 192)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "disabled", scope: !14, file: !8, line: 67, baseType: !24, size: 32, offset: 224)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !14, file: !8, line: 68, baseType: !24, size: 32, offset: 256)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "called", scope: !14, file: !8, line: 69, baseType: !24, size: 32, offset: 288)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "selected", scope: !14, file: !8, line: 70, baseType: !24, size: 32, offset: 320)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "picked", scope: !14, file: !8, line: 71, baseType: !24, size: 32, offset: 352)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !9, file: !8, line: 76, baseType: !24, size: 32, offset: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "scale", scope: !9, file: !8, line: 77, baseType: !52, size: 32, offset: 64)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !19, line: 21, baseType: !53)
!53 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "padX", scope: !9, file: !8, line: 78, baseType: !18, size: 16, offset: 96)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "padY", scope: !9, file: !8, line: 79, baseType: !18, size: 16, offset: 112)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !9, file: !8, line: 80, baseType: !24, size: 32, offset: 128)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "open", scope: !9, file: !8, line: 81, baseType: !24, size: 32, offset: 160)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !9, file: !8, line: 82, baseType: !24, size: 32, offset: 192)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !9, file: !8, line: 83, baseType: !24, size: 32, offset: 224)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !9, file: !8, line: 84, baseType: !52, size: 32, offset: 256)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "h", scope: !9, file: !8, line: 85, baseType: !52, size: 32, offset: 288)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "dw", scope: !9, file: !8, line: 86, baseType: !52, size: 32, offset: 320)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "dh", scope: !9, file: !8, line: 87, baseType: !52, size: 32, offset: 352)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !9, file: !8, line: 88, baseType: !24, size: 32, offset: 384)
!65 = distinct !DICompileUnit(language: DW_LANG_C89, file: !66, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !67, retainedTypes: !83, globals: !87, splitDebugInlining: false, nameTableKind: None)
!66 = !DIFile(filename: "/tmp/bt3-duelo-narrador-pc-20261209/src/battle/hud_0.c", directory: "/tmp/bt3-duelo-narrador-pc-20261209")
!67 = !{!68, !76}
!68 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !8, line: 35, baseType: !69, size: 32, elements: !70)
!69 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!70 = !{!71, !72, !73, !74, !75}
!71 = !DIEnumerator(name: "BTL_MENU_ITEM_VALUE", value: 0)
!72 = !DIEnumerator(name: "BTL_MENU_ITEM_RESULT", value: 1)
!73 = !DIEnumerator(name: "BTL_MENU_ITEM_BACK", value: 2)
!74 = !DIEnumerator(name: "BTL_MENU_ITEM_SKILLS", value: 3)
!75 = !DIEnumerator(name: "BTL_MENU_ITEM_CONTROLS", value: 4)
!76 = !DICompositeType(tag: DW_TAG_enumeration_type, file: !8, line: 51, baseType: !69, size: 32, elements: !77)
!77 = !{!78, !79, !80, !81, !82}
!78 = !DIEnumerator(name: "BTL_MENU_STATE_OPEN", value: 0)
!79 = !DIEnumerator(name: "BTL_MENU_STATE_OPENING", value: 1)
!80 = !DIEnumerator(name: "BTL_MENU_STATE_CLOSE", value: 2)
!81 = !DIEnumerator(name: "BTL_MENU_STATE_CLOSING", value: 3)
!82 = !DIEnumerator(name: "BTL_MENU_STATE_ACTIVE", value: 4)
!83 = !{!84}
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !85, size: 32)
!85 = !DISubroutineType(types: !86)
!86 = !{null, !24, !24}
!87 = !{!0, !88, !93, !99}
!88 = !DIGlobalVariableExpression(var: !89, expr: !DIExpression())
!89 = distinct !DIGlobalVariable(name: "items", scope: !2, file: !3, line: 103, type: !90, isLocal: true, isDefinition: true)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 1152, elements: !91)
!91 = !{!92}
!92 = !DISubrange(count: 3)
!93 = !DIGlobalVariableExpression(var: !94, expr: !DIExpression())
!94 = distinct !DIGlobalVariable(scope: null, file: !3, line: 348, type: !95, isLocal: true, isDefinition: true)
!95 = !DICompositeType(tag: DW_TAG_array_type, baseType: !96, size: 176, elements: !97)
!96 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!97 = !{!98}
!98 = !DISubrange(count: 22)
!99 = !DIGlobalVariableExpression(var: !100, expr: !DIExpression())
!100 = distinct !DIGlobalVariable(name: "sItems", scope: !101, file: !3, line: 362, type: !110, isLocal: true, isDefinition: true)
!101 = distinct !DISubprogram(name: "PauseMenu_Init", scope: !3, file: !3, line: 339, type: !102, scopeLine: 339, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !65, retainedNodes: !104, keyInstructions: true)
!102 = !DISubroutineType(types: !103)
!103 = !{null}
!104 = !{!105, !109}
!105 = !DILocalVariable(name: "skin", scope: !106, file: !3, line: 348, type: !107)
!106 = distinct !DILexicalBlock(scope: !101, file: !3, line: 341, column: 5)
!107 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 32)
!108 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !96)
!109 = !DILocalVariable(name: "online", scope: !106, file: !3, line: 349, type: !25)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !13, size: 1920, elements: !111)
!111 = !{!112}
!112 = !DISubrange(count: 5)
!113 = !{!114, !115, !116, !119, !122, !123}
!114 = !DILocalVariable(name: "which", arg: 1, scope: !2, file: !3, line: 94, type: !24)
!115 = !DILocalVariable(name: "menu", scope: !2, file: !3, line: 95, type: !27)
!116 = !DILocalVariable(name: "tournament", scope: !117, file: !3, line: 100, type: !118)
!117 = distinct !DILexicalBlock(scope: !2, file: !3, line: 98, column: 5)
!118 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !25)
!119 = !DILocalVariable(name: "n", scope: !120, file: !3, line: 103, type: !25)
!120 = distinct !DILexicalBlock(scope: !121, file: !3, line: 102, column: 56)
!121 = distinct !DILexicalBlock(scope: !117, file: !3, line: 102, column: 9)
!122 = !DILocalVariable(name: "i", scope: !120, file: !3, line: 103, type: !25)
!123 = !DILocalVariable(name: "it", scope: !124, file: !3, line: 105, type: !13)
!124 = distinct !DILexicalBlock(scope: !125, file: !3, line: 105, column: 49)
!125 = distinct !DILexicalBlock(scope: !126, file: !3, line: 105, column: 8)
!126 = distinct !DILexicalBlock(scope: !127, file: !3, line: 104, column: 24)
!127 = distinct !DILexicalBlock(scope: !120, file: !3, line: 104, column: 10)
!128 = !{i32 7, !"Dwarf Version", i32 4}
!129 = !{i32 2, !"Debug Info Version", i32 3}
!130 = !{i32 1, !"wchar_size", i32 2}
!131 = !{i32 8, !"PIC Level", i32 2}
!132 = !{i32 7, !"uwtable", i32 2}
!133 = !{i32 1, !"MaxTLSAlign", i32 65536}
!134 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!135 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!136 = distinct !DISubprogram(name: "BtlGame_Draw", scope: !3, file: !3, line: 71, type: !102, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !65, keyInstructions: true)
!137 = !DILocation(line: 72, column: 5, scope: !136)
!138 = !DILocation(line: 76, column: 9, scope: !139)
!139 = distinct !DILexicalBlock(scope: !136, file: !3, line: 74, column: 5)
!140 = !DILocation(line: 79, column: 5, scope: !136)
!141 = !DILocation(line: 496, column: 13, scope: !142, inlinedAt: !145)
!142 = distinct !DILexicalBlock(scope: !143, file: !3, line: 496, column: 13)
!143 = distinct !DILexicalBlock(scope: !144, file: !3, line: 490, column: 5)
!144 = distinct !DISubprogram(name: "PauseMenu_Draw", scope: !3, file: !3, line: 488, type: !102, scopeLine: 488, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !65, keyInstructions: true)
!145 = distinct !DILocation(line: 80, column: 5, scope: !136)
!146 = !DILocation(line: 496, column: 13, scope: !142, inlinedAt: !145, atomGroup: 1, atomRank: 2)
!147 = !DILocation(line: 496, column: 30, scope: !142, inlinedAt: !145, atomGroup: 1, atomRank: 1)
!148 = !DILocation(line: 496, column: 58, scope: !142, inlinedAt: !145)
!149 = !DILocation(line: 496, column: 76, scope: !142, inlinedAt: !145)
!150 = !DILocation(line: 496, column: 82, scope: !142, inlinedAt: !145)
!151 = !DILocation(line: 496, column: 82, scope: !142, inlinedAt: !145, atomGroup: 3, atomRank: 2)
!152 = !DILocation(line: 496, column: 92, scope: !142, inlinedAt: !145, atomGroup: 3, atomRank: 1)
!153 = !DILocation(line: 497, column: 13, scope: !142, inlinedAt: !145)
!154 = !DILocation(line: 497, column: 38, scope: !142, inlinedAt: !145)
!155 = !DILocation(line: 497, column: 35, scope: !142, inlinedAt: !145, atomGroup: 4, atomRank: 2)
!156 = !DILocation(line: 496, column: 92, scope: !142, inlinedAt: !145, atomGroup: 4, atomRank: 1)
!157 = !DILocation(line: 502, column: 5, scope: !144, inlinedAt: !145)
!158 = !DILocation(line: 503, column: 1, scope: !144, inlinedAt: !145)
!159 = !DILocation(line: 81, column: 1, scope: !136, atomGroup: 1, atomRank: 1)
!160 = !DISubprogram(name: "Hud_Draw", scope: !3, file: !3, line: 53, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!161 = !DISubprogram(name: "Port_GsMarker", scope: !3, file: !3, line: 75, type: !162, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!162 = !DISubroutineType(types: !163)
!163 = !{null, !24}
!164 = !DISubprogram(name: "BtlScript_UpdateView", scope: !3, file: !3, line: 54, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!165 = !DILocation(line: 496, column: 13, scope: !142)
!166 = !DILocation(line: 496, column: 13, scope: !142, atomGroup: 1, atomRank: 2)
!167 = !DILocation(line: 496, column: 30, scope: !142, atomGroup: 1, atomRank: 1)
!168 = !DILocation(line: 496, column: 58, scope: !142)
!169 = !DILocation(line: 496, column: 76, scope: !142)
!170 = !DILocation(line: 496, column: 82, scope: !142)
!171 = !DILocation(line: 496, column: 82, scope: !142, atomGroup: 3, atomRank: 2)
!172 = !DILocation(line: 496, column: 92, scope: !142, atomGroup: 3, atomRank: 1)
!173 = !DILocation(line: 497, column: 13, scope: !142)
!174 = !DILocation(line: 497, column: 38, scope: !142)
!175 = !DILocation(line: 497, column: 35, scope: !142, atomGroup: 4, atomRank: 2)
!176 = !DILocation(line: 496, column: 92, scope: !142, atomGroup: 4, atomRank: 1)
!177 = !DILocation(line: 502, column: 5, scope: !144)
!178 = !DILocation(line: 503, column: 1, scope: !144)
!179 = !DILocation(line: 503, column: 1, scope: !144, atomGroup: 6, atomRank: 1)
!180 = distinct !DISubprogram(name: "BtlGame_IsFighting", scope: !3, file: !3, line: 84, type: !181, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !65, keyInstructions: true)
!181 = !DISubroutineType(types: !182)
!182 = !{!24}
!183 = !DILocation(line: 85, column: 12, scope: !180, atomGroup: 1, atomRank: 2)
!184 = !DILocation(line: 85, column: 5, scope: !180, atomGroup: 1, atomRank: 1)
!185 = !DISubprogram(name: "BtlSeq_IsFighting", scope: !3, file: !3, line: 55, type: !181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!186 = distinct !DISubprogram(name: "BtlGame_IsReplay", scope: !3, file: !3, line: 89, type: !181, scopeLine: 89, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !65, keyInstructions: true)
!187 = !DILocation(line: 90, column: 12, scope: !186, atomGroup: 1, atomRank: 2)
!188 = !DILocation(line: 90, column: 5, scope: !186, atomGroup: 1, atomRank: 1)
!189 = distinct !DIAssignID()
!190 = !DILocation(line: 0, scope: !124)
!191 = !DILocation(line: 0, scope: !2)
!192 = !DILocation(line: 100, column: 27, scope: !117)
!193 = !DILocation(line: 100, column: 27, scope: !117, atomGroup: 3, atomRank: 2)
!194 = !DILocation(line: 100, column: 48, scope: !117, atomGroup: 3, atomRank: 1)
!195 = !DILocation(line: 100, column: 51, scope: !117)
!196 = !DILocation(line: 100, column: 67, scope: !117)
!197 = !DILocation(line: 100, column: 48, scope: !117)
!198 = !DILocation(line: 0, scope: !117)
!199 = !DILocation(line: 101, column: 20, scope: !200, atomGroup: 4, atomRank: 1)
!200 = distinct !DILexicalBlock(scope: !117, file: !3, line: 101, column: 9)
!201 = !DILocation(line: 102, column: 10, scope: !121)
!202 = !DILocation(line: 102, column: 10, scope: !121, atomGroup: 7, atomRank: 2)
!203 = !DILocation(line: 102, column: 29, scope: !121, atomGroup: 7, atomRank: 1)
!204 = !DILocation(line: 0, scope: !120)
!205 = !DILocation(line: 104, column: 15, scope: !127)
!206 = !DILocation(line: 104, column: 20, scope: !127, atomGroup: 11, atomRank: 2)
!207 = !DILocation(line: 104, column: 20, scope: !127, atomGroup: 11, atomRank: 1)
!208 = !DILocation(line: 104, column: 30, scope: !126, atomGroup: 12, atomRank: 1)
!209 = !DILocation(line: 105, column: 17, scope: !125, atomGroup: 67, atomRank: 2)
!210 = !DILocation(line: 105, column: 8, scope: !126, atomGroup: 68, atomRank: 1)
!211 = !DILocation(line: 105, column: 50, scope: !124)
!212 = !DILocation(line: 105, column: 65, scope: !124)
!213 = !DILocation(line: 105, column: 65, scope: !124, atomGroup: 16, atomRank: 1)
!214 = distinct !DIAssignID()
!215 = !DILocation(line: 106, column: 13, scope: !216, atomGroup: 17, atomRank: 2)
!216 = distinct !DILexicalBlock(scope: !124, file: !3, line: 106, column: 12)
!217 = !DILocation(line: 106, column: 24, scope: !216, atomGroup: 17, atomRank: 1)
!218 = !DILocation(line: 106, column: 34, scope: !216, atomGroup: 18, atomRank: 2)
!219 = !DILocation(line: 106, column: 54, scope: !216, atomGroup: 18, atomRank: 1)
!220 = !DILocation(line: 106, column: 110, scope: !216, atomGroup: 22, atomRank: 2)
!221 = !DILocation(line: 106, column: 103, scope: !216)
!222 = !DILocation(line: 106, column: 114, scope: !216, atomGroup: 21, atomRank: 1)
!223 = !DILocation(line: 106, column: 117, scope: !125)
!224 = !DILocation(line: 105, column: 46, scope: !125, atomGroup: 23, atomRank: 2)
!225 = !DILocation(line: 105, column: 17, scope: !125, atomGroup: 14, atomRank: 2)
!226 = !DILocation(line: 105, column: 39, scope: !125, atomGroup: 14, atomRank: 1)
!227 = !DILocation(line: 105, column: 8, scope: !126, atomGroup: 15, atomRank: 1)
!228 = distinct !{!228, !229, !230}
!229 = !DILocation(line: 105, column: 8, scope: !126)
!230 = !DILocation(line: 106, column: 117, scope: !126)
!231 = !DILocation(line: 107, column: 12, scope: !232, atomGroup: 25, atomRank: 2)
!232 = distinct !DILexicalBlock(scope: !126, file: !3, line: 107, column: 11)
!233 = !DILocation(line: 107, column: 12, scope: !232, atomGroup: 25, atomRank: 1)
!234 = !DILocation(line: 107, column: 27, scope: !235, atomGroup: 26, atomRank: 1)
!235 = distinct !DILexicalBlock(scope: !232, file: !3, line: 107, column: 16)
!236 = !DILocation(line: 107, column: 44, scope: !235, atomGroup: 27, atomRank: 1)
!237 = !DILocation(line: 107, column: 56, scope: !235, atomGroup: 28, atomRank: 1)
!238 = !DILocation(line: 107, column: 60, scope: !235)
!239 = !DILocation(line: 108, column: 15, scope: !240)
!240 = distinct !DILexicalBlock(scope: !120, file: !3, line: 108, column: 10)
!241 = !DILocation(line: 108, column: 20, scope: !240, atomGroup: 29, atomRank: 2)
!242 = !DILocation(line: 108, column: 23, scope: !240, atomGroup: 29, atomRank: 1)
!243 = !DILocation(line: 111, column: 5, scope: !2, atomGroup: 32, atomRank: 1)
!244 = !DILocation(line: 113, column: 17, scope: !245, atomGroup: 33, atomRank: 2)
!245 = distinct !DILexicalBlock(scope: !2, file: !3, line: 111, column: 20)
!246 = !DILocation(line: 113, column: 9, scope: !245, atomGroup: 33, atomRank: 1)
!247 = !DILocation(line: 115, column: 18, scope: !248)
!248 = distinct !DILexicalBlock(scope: !249, file: !3, line: 115, column: 17)
!249 = distinct !DILexicalBlock(scope: !245, file: !3, line: 113, column: 35)
!250 = !DILocation(line: 115, column: 18, scope: !248, atomGroup: 34, atomRank: 2)
!251 = !DILocation(line: 115, column: 17, scope: !248, atomGroup: 34, atomRank: 1)
!252 = !DILocation(line: 117, column: 25, scope: !253)
!253 = distinct !DILexicalBlock(scope: !248, file: !3, line: 117, column: 24)
!254 = !DILocation(line: 117, column: 25, scope: !253, atomGroup: 36, atomRank: 2)
!255 = !DILocation(line: 125, column: 13, scope: !249, atomGroup: 41, atomRank: 1)
!256 = !DILocation(line: 128, column: 13, scope: !249, atomGroup: 43, atomRank: 1)
!257 = !DILocation(line: 131, column: 13, scope: !249, atomGroup: 45, atomRank: 1)
!258 = !DILocation(line: 134, column: 13, scope: !249, atomGroup: 47, atomRank: 1)
!259 = !DILocation(line: 137, column: 13, scope: !249, atomGroup: 49, atomRank: 1)
!260 = !DILocation(line: 140, column: 13, scope: !249, atomGroup: 51, atomRank: 1)
!261 = !DILocation(line: 143, column: 13, scope: !249, atomGroup: 53, atomRank: 1)
!262 = !DILocation(line: 147, column: 17, scope: !245, atomGroup: 55, atomRank: 2)
!263 = !DILocation(line: 147, column: 9, scope: !245, atomGroup: 55, atomRank: 1)
!264 = !DILocation(line: 149, column: 18, scope: !265)
!265 = distinct !DILexicalBlock(scope: !266, file: !3, line: 149, column: 17)
!266 = distinct !DILexicalBlock(scope: !245, file: !3, line: 147, column: 35)
!267 = !DILocation(line: 149, column: 18, scope: !265, atomGroup: 56, atomRank: 2)
!268 = !DILocation(line: 149, column: 17, scope: !265, atomGroup: 56, atomRank: 1)
!269 = !DILocation(line: 151, column: 25, scope: !270)
!270 = distinct !DILexicalBlock(scope: !265, file: !3, line: 151, column: 24)
!271 = !DILocation(line: 151, column: 25, scope: !270, atomGroup: 58, atomRank: 2)
!272 = !DILocation(line: 159, column: 13, scope: !266, atomGroup: 63, atomRank: 1)
!273 = !DILocation(line: 163, column: 12, scope: !2, atomGroup: 65, atomRank: 2)
!274 = !DILocation(line: 163, column: 5, scope: !2, atomGroup: 65, atomRank: 1)
!275 = !DILocation(line: 164, column: 1, scope: !2, atomGroup: 66, atomRank: 1)
!276 = !DISubprogram(name: "Port_TagTourActive", scope: !3, file: !3, line: 99, type: !277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!277 = !DISubroutineType(types: !278)
!278 = !{!25}
!279 = !DISubprogram(name: "Battle_GetMode", scope: !3, file: !3, line: 56, type: !181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!280 = !DISubprogram(name: "Port_StoryActive", scope: !3, file: !3, line: 98, type: !277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!281 = distinct !DISubprogram(name: "PauseMenu_SkillListFunc", scope: !3, file: !3, line: 181, type: !31, scopeLine: 181, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !65, retainedNodes: !282, keyInstructions: true)
!282 = !{!283, !284, !342, !346, !348, !349, !350, !351, !352, !353, !354, !355}
!283 = !DILocalVariable(name: "ev", arg: 1, scope: !281, file: !3, line: 181, type: !33)
!284 = !DILocalVariable(name: "work", scope: !281, file: !3, line: 182, type: !285)
!285 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !286, size: 32)
!286 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuWork", file: !8, line: 127, baseType: !287)
!287 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuWork", file: !8, line: 117, size: 2304, elements: !288)
!288 = !{!289, !319, !320, !321, !322, !323, !324, !328, !329}
!289 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !287, file: !8, line: 118, baseType: !290, size: 32)
!290 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !291, size: 32)
!291 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuTexFile", file: !8, line: 105, baseType: !292)
!292 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuTexFile", file: !8, line: 102, size: 160, elements: !293)
!293 = !{!294, !300}
!294 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !292, file: !8, line: 103, baseType: !295, size: 128)
!295 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 128, elements: !298)
!296 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !19, line: 14, baseType: !297)
!297 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!298 = !{!299}
!299 = !DISubrange(count: 16)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "ent", scope: !292, file: !8, line: 104, baseType: !301, size: 32, offset: 128)
!301 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !302, size: 32)
!302 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuTex", file: !8, line: 99, baseType: !303)
!303 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuTex", file: !8, line: 92, size: 512, elements: !304)
!304 = !{!305, !309, !310, !311, !315, !318}
!305 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !303, file: !8, line: 93, baseType: !306, size: 256)
!306 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 256, elements: !307)
!307 = !{!308}
!308 = !DISubrange(count: 32)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "tbpOfs", scope: !303, file: !8, line: 94, baseType: !24, size: 32, offset: 256)
!310 = !DIDerivedType(tag: DW_TAG_member, name: "cbpOfs", scope: !303, file: !8, line: 95, baseType: !24, size: 32, offset: 288)
!311 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !303, file: !8, line: 96, baseType: !312, size: 64, offset: 320)
!312 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 64, elements: !313)
!313 = !{!314}
!314 = !DISubrange(count: 8)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "tex0", scope: !303, file: !8, line: 97, baseType: !316, size: 64, offset: 384)
!316 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !19, line: 20, baseType: !317)
!317 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "unk38", scope: !303, file: !8, line: 98, baseType: !312, size: 64, offset: 448)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "skillList", scope: !287, file: !8, line: 119, baseType: !24, size: 32, offset: 32)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !287, file: !8, line: 120, baseType: !24, size: 32, offset: 64)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !287, file: !8, line: 121, baseType: !24, size: 32, offset: 96)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "padType", scope: !287, file: !8, line: 122, baseType: !24, size: 32, offset: 128)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "top", scope: !287, file: !8, line: 123, baseType: !27, size: 32, offset: 160)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !287, file: !8, line: 124, baseType: !325, size: 32, offset: 192)
!325 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !326, size: 32)
!326 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !19, line: 16, baseType: !327)
!327 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!328 = !DIDerivedType(tag: DW_TAG_member, name: "text2", scope: !287, file: !8, line: 125, baseType: !325, size: 32, offset: 224)
!329 = !DIDerivedType(tag: DW_TAG_member, name: "list", scope: !287, file: !8, line: 126, baseType: !330, size: 2048, offset: 256)
!330 = !DICompositeType(tag: DW_TAG_array_type, baseType: !331, size: 2048, elements: !21)
!331 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlMenuList", file: !8, line: 114, baseType: !332)
!332 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlMenuList", file: !8, line: 108, size: 1024, elements: !333)
!333 = !{!334, !335, !339, !340, !341}
!334 = !DIDerivedType(tag: DW_TAG_member, name: "pages", scope: !332, file: !8, line: 109, baseType: !24, size: 32)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !332, file: !8, line: 110, baseType: !336, size: 320, offset: 32)
!336 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 320, elements: !337)
!337 = !{!338}
!338 = !DISubrange(count: 10)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "page", scope: !332, file: !8, line: 111, baseType: !24, size: 32, offset: 352)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !332, file: !8, line: 112, baseType: !336, size: 320, offset: 384)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "cursor", scope: !332, file: !8, line: 113, baseType: !336, size: 320, offset: 704)
!342 = !DILocalVariable(name: "list", scope: !343, file: !3, line: 185, type: !345)
!343 = distinct !DILexicalBlock(scope: !344, file: !3, line: 184, column: 51)
!344 = distinct !DILexicalBlock(scope: !281, file: !3, line: 184, column: 9)
!345 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !331, size: 32)
!346 = !DILocalVariable(name: "pad", scope: !343, file: !3, line: 186, type: !347)
!347 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !19, line: 18, baseType: !69)
!348 = !DILocalVariable(name: "last", scope: !343, file: !3, line: 192, type: !24)
!349 = !DILocalVariable(name: "page", scope: !343, file: !3, line: 193, type: !24)
!350 = !DILocalVariable(name: "move", scope: !343, file: !3, line: 194, type: !24)
!351 = !DILocalVariable(name: "max", scope: !343, file: !3, line: 195, type: !24)
!352 = !DILocalVariable(name: "scroll", scope: !343, file: !3, line: 196, type: !24)
!353 = !DILocalVariable(name: "cursor", scope: !343, file: !3, line: 197, type: !24)
!354 = !DILocalVariable(name: "old", scope: !343, file: !3, line: 198, type: !24)
!355 = !DILocalVariable(name: "lim", scope: !343, file: !3, line: 199, type: !24)
!356 = !DILocation(line: 0, scope: !281)
!357 = !DILocation(line: 182, column: 41, scope: !281, atomGroup: 1, atomRank: 3)
!358 = !DILocation(line: 184, column: 13, scope: !344)
!359 = !DILocation(line: 184, column: 19, scope: !344)
!360 = !DILocation(line: 184, column: 25, scope: !344, atomGroup: 2, atomRank: 2)
!361 = !DILocation(line: 184, column: 25, scope: !344, atomGroup: 2, atomRank: 1)
!362 = !DILocation(line: 182, column: 41, scope: !281, atomGroup: 1, atomRank: 2)
!363 = !DILocation(line: 185, column: 52, scope: !343)
!364 = !DILocation(line: 185, column: 63, scope: !343)
!365 = !DILocation(line: 185, column: 46, scope: !343)
!366 = !DILocation(line: 185, column: 46, scope: !343, atomGroup: 3, atomRank: 2)
!367 = !DILocation(line: 0, scope: !343)
!368 = !DILocation(line: 186, column: 19, scope: !343)
!369 = !DILocation(line: 186, column: 35, scope: !343)
!370 = !DILocation(line: 186, column: 35, scope: !343, atomGroup: 4, atomRank: 2)
!371 = !DILocation(line: 188, column: 19, scope: !372)
!372 = distinct !DILexicalBlock(scope: !343, file: !3, line: 188, column: 13)
!373 = !DILocation(line: 188, column: 25, scope: !372, atomGroup: 5, atomRank: 2)
!374 = !DILocation(line: 188, column: 25, scope: !372, atomGroup: 5, atomRank: 1)
!375 = !DILocation(line: 192, column: 32, scope: !343, atomGroup: 7, atomRank: 2)
!376 = !DILocation(line: 193, column: 26, scope: !343)
!377 = !DILocation(line: 193, column: 26, scope: !343, atomGroup: 8, atomRank: 2)
!378 = !DILocation(line: 201, column: 17, scope: !379)
!379 = distinct !DILexicalBlock(scope: !343, file: !3, line: 201, column: 13)
!380 = !DILocation(line: 201, column: 17, scope: !379, atomGroup: 9, atomRank: 2)
!381 = !DILocation(line: 201, column: 17, scope: !379, atomGroup: 9, atomRank: 1)
!382 = !DILocation(line: 202, column: 17, scope: !383, atomGroup: 10, atomRank: 2)
!383 = distinct !DILexicalBlock(scope: !379, file: !3, line: 201, column: 31)
!384 = !DILocation(line: 203, column: 13, scope: !383)
!385 = !DILocation(line: 204, column: 9, scope: !383)
!386 = !DILocation(line: 205, column: 17, scope: !387)
!387 = distinct !DILexicalBlock(scope: !343, file: !3, line: 205, column: 13)
!388 = !DILocation(line: 205, column: 17, scope: !387, atomGroup: 11, atomRank: 2)
!389 = !DILocation(line: 205, column: 17, scope: !387, atomGroup: 11, atomRank: 1)
!390 = !DILocation(line: 206, column: 17, scope: !391, atomGroup: 12, atomRank: 2)
!391 = distinct !DILexicalBlock(scope: !387, file: !3, line: 205, column: 31)
!392 = !DILocation(line: 207, column: 13, scope: !391)
!393 = !DILocation(line: 208, column: 9, scope: !391)
!394 = !DILocation(line: 209, column: 18, scope: !395, atomGroup: 13, atomRank: 2)
!395 = distinct !DILexicalBlock(scope: !343, file: !3, line: 209, column: 13)
!396 = !DILocation(line: 209, column: 18, scope: !395, atomGroup: 13, atomRank: 1)
!397 = !DILocation(line: 212, column: 18, scope: !398, atomGroup: 15, atomRank: 2)
!398 = distinct !DILexicalBlock(scope: !343, file: !3, line: 212, column: 13)
!399 = !DILocation(line: 212, column: 18, scope: !398, atomGroup: 15, atomRank: 1)
!400 = !DILocation(line: 216, column: 17, scope: !401, atomGroup: 18, atomRank: 1)
!401 = distinct !DILexicalBlock(scope: !343, file: !3, line: 216, column: 13)
!402 = !DILocation(line: 219, column: 17, scope: !403, atomGroup: 20, atomRank: 1)
!403 = distinct !DILexicalBlock(scope: !343, file: !3, line: 219, column: 13)
!404 = !DILocation(line: 222, column: 24, scope: !343)
!405 = !DILocation(line: 222, column: 18, scope: !343)
!406 = !DILocation(line: 222, column: 18, scope: !343, atomGroup: 22, atomRank: 2)
!407 = !DILocation(line: 223, column: 24, scope: !343)
!408 = !DILocation(line: 223, column: 18, scope: !343)
!409 = !DILocation(line: 223, column: 18, scope: !343, atomGroup: 23, atomRank: 2)
!410 = !DILocation(line: 224, column: 21, scope: !343)
!411 = !DILocation(line: 224, column: 15, scope: !343)
!412 = !DILocation(line: 224, column: 33, scope: !343, atomGroup: 24, atomRank: 2)
!413 = !DILocation(line: 225, column: 22, scope: !343, atomGroup: 25, atomRank: 2)
!414 = !DILocation(line: 227, column: 18, scope: !415, atomGroup: 27, atomRank: 2)
!415 = distinct !DILexicalBlock(scope: !343, file: !3, line: 227, column: 13)
!416 = !DILocation(line: 227, column: 18, scope: !415, atomGroup: 27, atomRank: 1)
!417 = !DILocation(line: 228, column: 22, scope: !418, atomGroup: 28, atomRank: 2)
!418 = distinct !DILexicalBlock(scope: !419, file: !3, line: 228, column: 17)
!419 = distinct !DILexicalBlock(scope: !415, file: !3, line: 227, column: 24)
!420 = !DILocation(line: 228, column: 22, scope: !418, atomGroup: 28, atomRank: 1)
!421 = !DILocation(line: 229, column: 28, scope: !422, atomGroup: 29, atomRank: 2)
!422 = distinct !DILexicalBlock(scope: !423, file: !3, line: 229, column: 21)
!423 = distinct !DILexicalBlock(scope: !418, file: !3, line: 228, column: 27)
!424 = !DILocation(line: 229, column: 28, scope: !422, atomGroup: 29, atomRank: 1)
!425 = !DILocation(line: 233, column: 28, scope: !426, atomGroup: 30, atomRank: 2)
!426 = distinct !DILexicalBlock(scope: !427, file: !3, line: 233, column: 21)
!427 = distinct !DILexicalBlock(scope: !418, file: !3, line: 232, column: 20)
!428 = !DILocation(line: 233, column: 28, scope: !426, atomGroup: 30, atomRank: 1)
!429 = !DILocation(line: 0, scope: !418)
!430 = !DILocation(line: 237, column: 20, scope: !419, atomGroup: 31, atomRank: 2)
!431 = !DILocation(line: 238, column: 9, scope: !419)
!432 = !DILocation(line: 239, column: 20, scope: !433, atomGroup: 32, atomRank: 1)
!433 = distinct !DILexicalBlock(scope: !343, file: !3, line: 239, column: 13)
!434 = !DILocation(line: 242, column: 20, scope: !435, atomGroup: 34, atomRank: 1)
!435 = distinct !DILexicalBlock(scope: !343, file: !3, line: 242, column: 13)
!436 = !DILocation(line: 245, column: 20, scope: !437, atomGroup: 36, atomRank: 1)
!437 = distinct !DILexicalBlock(scope: !343, file: !3, line: 245, column: 13)
!438 = !DILocation(line: 248, column: 20, scope: !439, atomGroup: 38, atomRank: 2)
!439 = distinct !DILexicalBlock(scope: !343, file: !3, line: 248, column: 13)
!440 = !DILocation(line: 248, column: 20, scope: !439, atomGroup: 38, atomRank: 1)
!441 = !DILocation(line: 251, column: 28, scope: !343, atomGroup: 40, atomRank: 1)
!442 = !DILocation(line: 252, column: 28, scope: !343, atomGroup: 41, atomRank: 1)
!443 = !DILocation(line: 253, column: 20, scope: !343, atomGroup: 42, atomRank: 1)
!444 = !DILocation(line: 254, column: 20, scope: !445, atomGroup: 43, atomRank: 2)
!445 = distinct !DILexicalBlock(scope: !343, file: !3, line: 254, column: 13)
!446 = !DILocation(line: 254, column: 20, scope: !445, atomGroup: 43, atomRank: 1)
!447 = !DILocation(line: 255, column: 13, scope: !448)
!448 = distinct !DILexicalBlock(scope: !445, file: !3, line: 254, column: 28)
!449 = !DILocation(line: 256, column: 9, scope: !448)
!450 = !DILocation(line: 259, column: 1, scope: !281, atomGroup: 45, atomRank: 1)
!451 = !DISubprogram(name: "BattleReplay_IsActive", scope: !3, file: !3, line: 57, type: !181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!452 = !DISubprogram(name: "BattleReplay_IsLoaded", scope: !3, file: !3, line: 58, type: !181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!453 = distinct !DISubprogram(name: "PauseMenu_ConfirmFunc", scope: !3, file: !3, line: 168, type: !31, scopeLine: 168, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !65, retainedNodes: !454, keyInstructions: true)
!454 = !{!455, !456}
!455 = !DILocalVariable(name: "ev", arg: 1, scope: !453, file: !3, line: 168, type: !33)
!456 = !DILocalVariable(name: "menu", scope: !457, file: !3, line: 170, type: !27)
!457 = distinct !DILexicalBlock(scope: !458, file: !3, line: 169, column: 23)
!458 = distinct !DILexicalBlock(scope: !453, file: !3, line: 169, column: 9)
!459 = !DILocation(line: 0, scope: !453)
!460 = !DILocation(line: 169, column: 13, scope: !458)
!461 = !DILocation(line: 169, column: 9, scope: !458, atomGroup: 1, atomRank: 2)
!462 = !DILocation(line: 169, column: 9, scope: !458, atomGroup: 1, atomRank: 1)
!463 = !DILocation(line: 170, column: 59, scope: !457)
!464 = !DILocation(line: 170, column: 41, scope: !457, atomGroup: 2, atomRank: 3)
!465 = !DILocation(line: 0, scope: !457)
!466 = !DILocation(line: 172, column: 9, scope: !457)
!467 = !DILocation(line: 173, column: 9, scope: !457)
!468 = !DILocation(line: 174, column: 36, scope: !457, atomGroup: 3, atomRank: 1)
!469 = !DILocation(line: 175, column: 5, scope: !457)
!470 = !DILocation(line: 176, column: 5, scope: !453, atomGroup: 4, atomRank: 1)
!471 = !DISubprogram(name: "BtlMenu_SetValue", scope: !8, file: !8, line: 178, type: !472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!472 = !DISubroutineType(types: !473)
!473 = !{null, !6, !24, !24}
!474 = !DISubprogram(name: "BtlMenu_GetWork", scope: !8, file: !8, line: 174, type: !475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!475 = !DISubroutineType(types: !476)
!476 = !{!477}
!477 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !286, size: 64)
!478 = !DISubprogram(name: "Snd_PlaySe", scope: !3, file: !3, line: 62, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!479 = !DISubroutineType(types: !480)
!480 = !{!24, !347, !24}
!481 = !DISubprogram(name: "FontIcon_ResetAnim", scope: !3, file: !3, line: 64, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!482 = distinct !DISubprogram(name: "PauseMenu_CpuLevelFunc", scope: !3, file: !3, line: 263, type: !31, scopeLine: 263, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !65, retainedNodes: !483, keyInstructions: true)
!483 = !{!484, !485, !486, !489, !492}
!484 = !DILocalVariable(name: "ev", arg: 1, scope: !482, file: !3, line: 263, type: !33)
!485 = !DILocalVariable(name: "level", scope: !482, file: !3, line: 264, type: !24)
!486 = !DILocalVariable(name: "menu", scope: !487, file: !3, line: 267, type: !27)
!487 = distinct !DILexicalBlock(scope: !488, file: !3, line: 266, column: 23)
!488 = distinct !DILexicalBlock(scope: !482, file: !3, line: 266, column: 9)
!489 = !DILocalVariable(name: "menu", scope: !490, file: !3, line: 289, type: !27)
!490 = distinct !DILexicalBlock(scope: !491, file: !3, line: 288, column: 51)
!491 = distinct !DILexicalBlock(scope: !482, file: !3, line: 288, column: 9)
!492 = !DILocalVariable(name: "cursor", scope: !490, file: !3, line: 290, type: !24)
!493 = !DILocation(line: 0, scope: !482)
!494 = !DILocation(line: 266, column: 13, scope: !488)
!495 = !DILocation(line: 266, column: 9, scope: !488, atomGroup: 1, atomRank: 2)
!496 = !DILocation(line: 266, column: 9, scope: !488, atomGroup: 1, atomRank: 1)
!497 = !DILocation(line: 267, column: 59, scope: !487)
!498 = !DILocation(line: 267, column: 41, scope: !487, atomGroup: 2, atomRank: 3)
!499 = !DILocation(line: 0, scope: !487)
!500 = !DILocation(line: 269, column: 9, scope: !487)
!501 = !DILocation(line: 270, column: 9, scope: !487)
!502 = !DILocation(line: 271, column: 9, scope: !487)
!503 = !DILocation(line: 272, column: 9, scope: !487)
!504 = !DILocation(line: 273, column: 9, scope: !487)
!505 = !DILocation(line: 274, column: 9, scope: !487)
!506 = !DILocation(line: 275, column: 9, scope: !487)
!507 = !DILocation(line: 276, column: 9, scope: !487)
!508 = !DILocation(line: 277, column: 9, scope: !487)
!509 = !DILocation(line: 278, column: 9, scope: !487)
!510 = !DILocation(line: 279, column: 9, scope: !487)
!511 = !DILocation(line: 280, column: 9, scope: !487)
!512 = !DILocation(line: 281, column: 36, scope: !487)
!513 = !DILocation(line: 281, column: 17, scope: !487, atomGroup: 3, atomRank: 2)
!514 = !DILocation(line: 282, column: 19, scope: !515, atomGroup: 4, atomRank: 1)
!515 = distinct !DILexicalBlock(scope: !487, file: !3, line: 282, column: 13)
!516 = !DILocation(line: 0, scope: !515)
!517 = !DILocation(line: 287, column: 5, scope: !487)
!518 = !DILocation(line: 288, column: 13, scope: !491)
!519 = !DILocation(line: 288, column: 19, scope: !491)
!520 = !DILocation(line: 288, column: 25, scope: !491, atomGroup: 7, atomRank: 2)
!521 = !DILocation(line: 288, column: 25, scope: !491, atomGroup: 7, atomRank: 1)
!522 = !DILocation(line: 289, column: 59, scope: !490)
!523 = !DILocation(line: 289, column: 41, scope: !490, atomGroup: 8, atomRank: 3)
!524 = !DILocation(line: 0, scope: !490)
!525 = !DILocation(line: 292, column: 9, scope: !490)
!526 = !DILocation(line: 293, column: 9, scope: !490)
!527 = !DILocation(line: 294, column: 9, scope: !490)
!528 = !DILocation(line: 295, column: 9, scope: !490)
!529 = !DILocation(line: 296, column: 9, scope: !490)
!530 = !DILocation(line: 297, column: 9, scope: !490)
!531 = !DILocation(line: 298, column: 18, scope: !490, atomGroup: 9, atomRank: 2)
!532 = !DILocation(line: 299, column: 20, scope: !533, atomGroup: 10, atomRank: 2)
!533 = distinct !DILexicalBlock(scope: !490, file: !3, line: 299, column: 13)
!534 = !DILocation(line: 299, column: 20, scope: !533, atomGroup: 10, atomRank: 1)
!535 = !DILocation(line: 302, column: 49, scope: !536)
!536 = distinct !DILexicalBlock(scope: !533, file: !3, line: 301, column: 16)
!537 = !DILocation(line: 302, column: 21, scope: !536, atomGroup: 12, atomRank: 2)
!538 = !DILocation(line: 0, scope: !533)
!539 = !DILocation(line: 304, column: 9, scope: !490)
!540 = !DILocation(line: 305, column: 5, scope: !490)
!541 = !DILocation(line: 306, column: 5, scope: !482, atomGroup: 14, atomRank: 1)
!542 = !DISubprogram(name: "BtlMenu_SetPicked", scope: !8, file: !8, line: 180, type: !472, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!543 = !DISubprogram(name: "CpuLevel_ToSetting", scope: !3, file: !3, line: 67, type: !544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!544 = !DISubroutineType(types: !545)
!545 = !{!24, !24}
!546 = !DISubprogram(name: "BtlAiMgr_GetLevel", scope: !3, file: !3, line: 65, type: !544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!547 = !DISubprogram(name: "BtlMenu_GetPicked", scope: !8, file: !8, line: 179, type: !548, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!548 = !DISubroutineType(types: !549)
!549 = !{!24, !6, !24}
!550 = !DISubprogram(name: "CpuLevel_FromSetting", scope: !3, file: !3, line: 68, type: !544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!551 = !DISubprogram(name: "BtlAiMgr_SetLevel", scope: !3, file: !3, line: 66, type: !85, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!552 = distinct !DISubprogram(name: "PauseMenu_Reset", scope: !3, file: !3, line: 310, type: !102, scopeLine: 310, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !65, keyInstructions: true)
!553 = !DILocation(line: 311, column: 19, scope: !552)
!554 = !DILocation(line: 311, column: 5, scope: !552)
!555 = !DILocation(line: 312, column: 19, scope: !552)
!556 = !DILocation(line: 312, column: 5, scope: !552)
!557 = !DILocation(line: 313, column: 21, scope: !552, atomGroup: 1, atomRank: 1)
!558 = !DILocation(line: 315, column: 5, scope: !552)
!559 = !DILocation(line: 317, column: 1, scope: !552, atomGroup: 2, atomRank: 1)
!560 = !DISubprogram(name: "BtlMenu_Reset", scope: !8, file: !8, line: 182, type: !561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!561 = !DISubroutineType(types: !562)
!562 = !{null, !6}
!563 = !DISubprogram(name: "BtlMenu_SetScript", scope: !8, file: !8, line: 185, type: !564, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!564 = !DISubroutineType(types: !565)
!565 = !{null, !566}
!566 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !326, size: 64)
!567 = !DILocation(line: 348, column: 44, scope: !106, atomGroup: 1, atomRank: 3)
!568 = !DILocation(line: 348, column: 44, scope: !106, atomGroup: 1, atomRank: 2)
!569 = !DILocation(line: 0, scope: !106)
!570 = !DILocation(line: 349, column: 22, scope: !106, atomGroup: 2, atomRank: 2)
!571 = !DILocation(line: 350, column: 13, scope: !572, atomGroup: 3, atomRank: 2)
!572 = distinct !DILexicalBlock(scope: !106, file: !3, line: 350, column: 13)
!573 = !DILocation(line: 350, column: 20, scope: !572, atomGroup: 3, atomRank: 1)
!574 = !DILocation(line: 350, column: 24, scope: !572, atomGroup: 4, atomRank: 2)
!575 = !DILocation(line: 350, column: 29, scope: !572, atomGroup: 4, atomRank: 1)
!576 = !DILocation(line: 350, column: 32, scope: !572)
!577 = !DILocation(line: 350, column: 40, scope: !572, atomGroup: 5, atomRank: 2)
!578 = !DILocation(line: 350, column: 47, scope: !572, atomGroup: 5, atomRank: 1)
!579 = !DILocation(line: 350, column: 51, scope: !572)
!580 = !DILocation(line: 350, column: 51, scope: !572, atomGroup: 6, atomRank: 2)
!581 = !DILocation(line: 350, column: 20, scope: !572, atomGroup: 6, atomRank: 1)
!582 = !DILocalVariable(name: "menu", arg: 1, scope: !583, file: !3, line: 322, type: !6)
!583 = distinct !DISubprogram(name: "PauseMenu_PortRemove", scope: !3, file: !3, line: 322, type: !584, scopeLine: 322, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !65, retainedNodes: !586, keyInstructions: true)
!584 = !DISubroutineType(types: !585)
!585 = !{null, !6, !24}
!586 = !{!582, !587, !588, !589}
!587 = !DILocalVariable(name: "id", arg: 2, scope: !583, file: !3, line: 322, type: !24)
!588 = !DILocalVariable(name: "i", scope: !583, file: !3, line: 323, type: !24)
!589 = !DILocalVariable(name: "k", scope: !583, file: !3, line: 324, type: !24)
!590 = !DILocation(line: 0, scope: !583, inlinedAt: !591)
!591 = distinct !DILocation(line: 351, column: 13, scope: !592)
!592 = distinct !DILexicalBlock(scope: !572, file: !3, line: 350, column: 61)
!593 = !DILocation(line: 326, column: 19, scope: !594, inlinedAt: !591, atomGroup: 70, atomRank: 1)
!594 = distinct !DILexicalBlock(scope: !583, file: !3, line: 326, column: 5)
!595 = !DILocation(line: 326, column: 5, scope: !583, inlinedAt: !591, atomGroup: 71, atomRank: 1)
!596 = !DILocation(line: 327, column: 13, scope: !597, inlinedAt: !591)
!597 = distinct !DILexicalBlock(scope: !598, file: !3, line: 327, column: 13)
!598 = distinct !DILexicalBlock(scope: !594, file: !3, line: 326, column: 39)
!599 = !DILocation(line: 327, column: 28, scope: !597, inlinedAt: !591)
!600 = !DILocation(line: 327, column: 31, scope: !597, inlinedAt: !591, atomGroup: 4, atomRank: 2)
!601 = !DILocation(line: 0, scope: !594, inlinedAt: !591)
!602 = !DILocation(line: 327, column: 31, scope: !597, inlinedAt: !591, atomGroup: 4, atomRank: 1)
!603 = !DILocation(line: 328, column: 31, scope: !604, inlinedAt: !591, atomGroup: 72, atomRank: 1)
!604 = distinct !DILexicalBlock(scope: !605, file: !3, line: 328, column: 13)
!605 = distinct !DILexicalBlock(scope: !597, file: !3, line: 327, column: 38)
!606 = !DILocation(line: 328, column: 13, scope: !605, inlinedAt: !591, atomGroup: 73, atomRank: 1)
!607 = !DILocation(line: 329, column: 23, scope: !608, inlinedAt: !591)
!608 = distinct !DILexicalBlock(scope: !604, file: !3, line: 328, column: 51)
!609 = !DILocation(line: 329, column: 17, scope: !608, inlinedAt: !591)
!610 = !DILocation(line: 329, column: 34, scope: !608, inlinedAt: !591)
!611 = !DILocation(line: 329, column: 34, scope: !608, inlinedAt: !591, atomGroup: 8, atomRank: 1)
!612 = !DILocation(line: 328, column: 27, scope: !604, inlinedAt: !591)
!613 = !DILocation(line: 328, column: 39, scope: !604, inlinedAt: !591)
!614 = !DILocation(line: 328, column: 31, scope: !604, inlinedAt: !591, atomGroup: 6, atomRank: 1)
!615 = !DILocation(line: 328, column: 13, scope: !605, inlinedAt: !591, atomGroup: 7, atomRank: 1)
!616 = distinct !{!616, !617, !618}
!617 = !DILocation(line: 328, column: 13, scope: !605, inlinedAt: !591)
!618 = !DILocation(line: 330, column: 13, scope: !605, inlinedAt: !591)
!619 = !DILocation(line: 331, column: 24, scope: !605, inlinedAt: !591, atomGroup: 11, atomRank: 2)
!620 = !DILocation(line: 331, column: 24, scope: !605, inlinedAt: !591, atomGroup: 11, atomRank: 1)
!621 = !DILocation(line: 332, column: 13, scope: !605, inlinedAt: !591, atomGroup: 12, atomRank: 1)
!622 = !DILocation(line: 326, column: 19, scope: !594, inlinedAt: !591, atomGroup: 2, atomRank: 1)
!623 = !DILocation(line: 326, column: 5, scope: !583, inlinedAt: !591, atomGroup: 3, atomRank: 1)
!624 = distinct !{!624, !625, !626}
!625 = !DILocation(line: 326, column: 5, scope: !583, inlinedAt: !591)
!626 = !DILocation(line: 334, column: 5, scope: !583, inlinedAt: !591)
!627 = !DILocation(line: 0, scope: !583, inlinedAt: !628)
!628 = distinct !DILocation(line: 354, column: 13, scope: !629)
!629 = distinct !DILexicalBlock(scope: !630, file: !3, line: 353, column: 21)
!630 = distinct !DILexicalBlock(scope: !106, file: !3, line: 353, column: 13)
!631 = !DILocation(line: 353, column: 13, scope: !630, atomGroup: 7, atomRank: 1)
!632 = !DILocation(line: 326, column: 5, scope: !583, inlinedAt: !628, atomGroup: 71, atomRank: 1)
!633 = !DILocation(line: 327, column: 13, scope: !597, inlinedAt: !628)
!634 = !DILocation(line: 327, column: 28, scope: !597, inlinedAt: !628)
!635 = !DILocation(line: 327, column: 31, scope: !597, inlinedAt: !628, atomGroup: 4, atomRank: 2)
!636 = !DILocation(line: 0, scope: !594, inlinedAt: !628)
!637 = !DILocation(line: 327, column: 31, scope: !597, inlinedAt: !628, atomGroup: 4, atomRank: 1)
!638 = !DILocation(line: 328, column: 31, scope: !604, inlinedAt: !628, atomGroup: 72, atomRank: 1)
!639 = !DILocation(line: 328, column: 13, scope: !605, inlinedAt: !628, atomGroup: 73, atomRank: 1)
!640 = !DILocation(line: 329, column: 23, scope: !608, inlinedAt: !628)
!641 = !DILocation(line: 329, column: 17, scope: !608, inlinedAt: !628)
!642 = !DILocation(line: 329, column: 34, scope: !608, inlinedAt: !628)
!643 = !DILocation(line: 329, column: 34, scope: !608, inlinedAt: !628, atomGroup: 8, atomRank: 1)
!644 = !DILocation(line: 328, column: 27, scope: !604, inlinedAt: !628)
!645 = !DILocation(line: 328, column: 39, scope: !604, inlinedAt: !628)
!646 = !DILocation(line: 328, column: 31, scope: !604, inlinedAt: !628, atomGroup: 6, atomRank: 1)
!647 = !DILocation(line: 328, column: 13, scope: !605, inlinedAt: !628, atomGroup: 7, atomRank: 1)
!648 = distinct !{!648, !649, !650}
!649 = !DILocation(line: 328, column: 13, scope: !605, inlinedAt: !628)
!650 = !DILocation(line: 330, column: 13, scope: !605, inlinedAt: !628)
!651 = !DILocation(line: 331, column: 24, scope: !605, inlinedAt: !628, atomGroup: 11, atomRank: 2)
!652 = !DILocation(line: 331, column: 24, scope: !605, inlinedAt: !628, atomGroup: 11, atomRank: 1)
!653 = !DILocation(line: 332, column: 13, scope: !605, inlinedAt: !628, atomGroup: 12, atomRank: 1)
!654 = !DILocation(line: 326, column: 19, scope: !594, inlinedAt: !628, atomGroup: 2, atomRank: 1)
!655 = !DILocation(line: 326, column: 5, scope: !583, inlinedAt: !628, atomGroup: 3, atomRank: 1)
!656 = distinct !{!656, !657, !658}
!657 = !DILocation(line: 326, column: 5, scope: !583, inlinedAt: !628)
!658 = !DILocation(line: 334, column: 5, scope: !583, inlinedAt: !628)
!659 = !DILocation(line: 0, scope: !583, inlinedAt: !660)
!660 = distinct !DILocation(line: 355, column: 13, scope: !629)
!661 = !DILocation(line: 326, column: 19, scope: !594, inlinedAt: !660, atomGroup: 70, atomRank: 1)
!662 = !DILocation(line: 326, column: 5, scope: !583, inlinedAt: !660, atomGroup: 71, atomRank: 1)
!663 = !DILocation(line: 327, column: 13, scope: !597, inlinedAt: !660)
!664 = !DILocation(line: 327, column: 28, scope: !597, inlinedAt: !660)
!665 = !DILocation(line: 327, column: 31, scope: !597, inlinedAt: !660, atomGroup: 4, atomRank: 2)
!666 = !DILocation(line: 0, scope: !594, inlinedAt: !660)
!667 = !DILocation(line: 327, column: 31, scope: !597, inlinedAt: !660, atomGroup: 4, atomRank: 1)
!668 = !DILocation(line: 328, column: 31, scope: !604, inlinedAt: !660, atomGroup: 72, atomRank: 1)
!669 = !DILocation(line: 328, column: 13, scope: !605, inlinedAt: !660, atomGroup: 73, atomRank: 1)
!670 = !DILocation(line: 329, column: 23, scope: !608, inlinedAt: !660)
!671 = !DILocation(line: 329, column: 17, scope: !608, inlinedAt: !660)
!672 = !DILocation(line: 329, column: 34, scope: !608, inlinedAt: !660)
!673 = !DILocation(line: 329, column: 34, scope: !608, inlinedAt: !660, atomGroup: 8, atomRank: 1)
!674 = !DILocation(line: 328, column: 27, scope: !604, inlinedAt: !660)
!675 = !DILocation(line: 328, column: 39, scope: !604, inlinedAt: !660)
!676 = !DILocation(line: 328, column: 31, scope: !604, inlinedAt: !660, atomGroup: 6, atomRank: 1)
!677 = !DILocation(line: 328, column: 13, scope: !605, inlinedAt: !660, atomGroup: 7, atomRank: 1)
!678 = distinct !{!678, !679, !680}
!679 = !DILocation(line: 328, column: 13, scope: !605, inlinedAt: !660)
!680 = !DILocation(line: 330, column: 13, scope: !605, inlinedAt: !660)
!681 = !DILocation(line: 331, column: 24, scope: !605, inlinedAt: !660, atomGroup: 11, atomRank: 2)
!682 = !DILocation(line: 331, column: 24, scope: !605, inlinedAt: !660, atomGroup: 11, atomRank: 1)
!683 = !DILocation(line: 332, column: 13, scope: !605, inlinedAt: !660, atomGroup: 12, atomRank: 1)
!684 = !DILocation(line: 326, column: 19, scope: !594, inlinedAt: !660, atomGroup: 2, atomRank: 1)
!685 = !DILocation(line: 326, column: 5, scope: !583, inlinedAt: !660, atomGroup: 3, atomRank: 1)
!686 = distinct !{!686, !687, !688}
!687 = !DILocation(line: 326, column: 5, scope: !583, inlinedAt: !660)
!688 = !DILocation(line: 334, column: 5, scope: !583, inlinedAt: !660)
!689 = !DILocation(line: 364, column: 29, scope: !690)
!690 = distinct !DILexicalBlock(scope: !691, file: !3, line: 364, column: 13)
!691 = distinct !DILexicalBlock(scope: !101, file: !3, line: 358, column: 5)
!692 = !DILocation(line: 364, column: 35, scope: !690, atomGroup: 8, atomRank: 2)
!693 = !DILocation(line: 364, column: 40, scope: !690, atomGroup: 8, atomRank: 1)
!694 = !DILocation(line: 364, column: 88, scope: !690)
!695 = !DILocation(line: 364, column: 97, scope: !690)
!696 = !DILocation(line: 364, column: 100, scope: !690, atomGroup: 10, atomRank: 2)
!697 = !DILocation(line: 364, column: 69, scope: !690, atomGroup: 10, atomRank: 1)
!698 = !DILocation(line: 365, column: 41, scope: !699)
!699 = distinct !DILexicalBlock(scope: !690, file: !3, line: 364, column: 108)
!700 = !DILocation(line: 365, column: 25, scope: !699, atomGroup: 11, atomRank: 1)
!701 = !DILocation(line: 366, column: 25, scope: !699)
!702 = !DILocation(line: 366, column: 25, scope: !699, atomGroup: 12, atomRank: 1)
!703 = !DILocation(line: 367, column: 25, scope: !699)
!704 = !DILocation(line: 367, column: 25, scope: !699, atomGroup: 13, atomRank: 1)
!705 = !DILocation(line: 368, column: 25, scope: !699)
!706 = !DILocation(line: 368, column: 25, scope: !699, atomGroup: 14, atomRank: 1)
!707 = !DILocation(line: 369, column: 51, scope: !699, atomGroup: 16, atomRank: 1)
!708 = !DILocation(line: 369, column: 31, scope: !699, atomGroup: 15, atomRank: 1)
!709 = !DILocation(line: 370, column: 25, scope: !699)
!710 = !DILocation(line: 370, column: 25, scope: !699, atomGroup: 17, atomRank: 1)
!711 = !DILocation(line: 371, column: 35, scope: !699, atomGroup: 18, atomRank: 1)
!712 = !DILocation(line: 372, column: 35, scope: !699, atomGroup: 19, atomRank: 1)
!713 = !DILocation(line: 373, column: 9, scope: !699)
!714 = !DILocation(line: 376, column: 5, scope: !101)
!715 = !DILocation(line: 377, column: 1, scope: !101, atomGroup: 20, atomRank: 1)
!716 = !DISubprogram(name: "getenv", scope: !3, file: !3, line: 347, type: !717, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!717 = !DISubroutineType(types: !718)
!718 = !{!719, !720}
!719 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 64)
!720 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 64)
!721 = !DISubprogram(name: "Port_NetActive", scope: !3, file: !3, line: 346, type: !277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!722 = !DISubprogram(name: "BtlMenu_Init", scope: !8, file: !8, line: 171, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!723 = distinct !DISubprogram(name: "PauseMenu_Term", scope: !3, file: !3, line: 380, type: !102, scopeLine: 380, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !65, keyInstructions: true)
!724 = !DILocation(line: 381, column: 5, scope: !723)
!725 = !DILocation(line: 382, column: 1, scope: !723, atomGroup: 1, atomRank: 1)
!726 = !DISubprogram(name: "BtlMenu_Term", scope: !8, file: !8, line: 172, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!727 = distinct !DISubprogram(name: "PauseMenu_Update", scope: !3, file: !3, line: 386, type: !728, scopeLine: 386, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !65, retainedNodes: !730, keyInstructions: true)
!728 = !DISubroutineType(types: !729)
!729 = !{!24, !24, !24}
!730 = !{!731, !732, !733, !734, !735, !736, !738}
!731 = !DILocalVariable(name: "pad", arg: 1, scope: !727, file: !3, line: 386, type: !24)
!732 = !DILocalVariable(name: "which", arg: 2, scope: !727, file: !3, line: 386, type: !24)
!733 = !DILocalVariable(name: "set", scope: !727, file: !3, line: 387, type: !84)
!734 = !DILocalVariable(name: "menu", scope: !727, file: !3, line: 388, type: !27)
!735 = !DILocalVariable(name: "item", scope: !727, file: !3, line: 389, type: !12)
!736 = !DILocalVariable(name: "id", scope: !737, file: !3, line: 403, type: !24)
!737 = distinct !DILexicalBlock(scope: !727, file: !3, line: 401, column: 5)
!738 = !DILocalVariable(name: "obj", scope: !737, file: !3, line: 410, type: !739)
!739 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !740, size: 32)
!740 = !DIDerivedType(tag: DW_TAG_typedef, name: "PauseMenuObj", file: !3, line: 51, baseType: !741)
!741 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "PauseMenuObj", file: !3, line: 48, size: 1536, elements: !742)
!742 = !{!743, !747}
!743 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !741, file: !3, line: 49, baseType: !744, size: 1504)
!744 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 1504, elements: !745)
!745 = !{!746}
!746 = !DISubrange(count: 188)
!747 = !DIDerivedType(tag: DW_TAG_member, name: "skillText", scope: !741, file: !3, line: 50, baseType: !325, size: 32, offset: 1504)
!748 = !DILocation(line: 0, scope: !727)
!749 = !DILocation(line: 391, column: 21, scope: !727, atomGroup: 1, atomRank: 1)
!750 = !DILocation(line: 392, column: 12, scope: !727, atomGroup: 2, atomRank: 3)
!751 = !DILocation(line: 392, column: 12, scope: !727, atomGroup: 2, atomRank: 2)
!752 = !DILocation(line: 394, column: 12, scope: !753, atomGroup: 3, atomRank: 2)
!753 = distinct !DILexicalBlock(scope: !727, file: !3, line: 394, column: 8)
!754 = !DILocation(line: 394, column: 12, scope: !753, atomGroup: 3, atomRank: 1)
!755 = !DILocation(line: 395, column: 9, scope: !756)
!756 = distinct !DILexicalBlock(scope: !753, file: !3, line: 394, column: 16)
!757 = !DILocation(line: 395, column: 27, scope: !756)
!758 = !DILocation(line: 395, column: 33, scope: !756)
!759 = !DILocation(line: 395, column: 33, scope: !756, atomGroup: 4, atomRank: 2)
!760 = !DILocation(line: 395, column: 33, scope: !756, atomGroup: 4, atomRank: 1)
!761 = !DILocation(line: 396, column: 9, scope: !756)
!762 = !DILocation(line: 397, column: 9, scope: !756)
!763 = !DILocation(line: 398, column: 9, scope: !756)
!764 = !DILocation(line: 399, column: 9, scope: !756, atomGroup: 5, atomRank: 1)
!765 = !DILocation(line: 403, column: 24, scope: !737, atomGroup: 7, atomRank: 2)
!766 = !DILocation(line: 403, column: 29, scope: !737, atomGroup: 7, atomRank: 1)
!767 = !DILocation(line: 403, column: 33, scope: !737)
!768 = !DILocation(line: 403, column: 33, scope: !737, atomGroup: 8, atomRank: 2)
!769 = !DILocation(line: 403, column: 18, scope: !737, atomGroup: 8, atomRank: 1)
!770 = !DILocation(line: 404, column: 45, scope: !737)
!771 = !DILocation(line: 0, scope: !737)
!772 = !DILocation(line: 406, column: 21, scope: !773, atomGroup: 9, atomRank: 1)
!773 = distinct !DILexicalBlock(scope: !737, file: !3, line: 406, column: 12)
!774 = !DILocation(line: 404, column: 15, scope: !737)
!775 = !DILocation(line: 406, column: 24, scope: !773)
!776 = !DILocation(line: 406, column: 24, scope: !773, atomGroup: 10, atomRank: 2)
!777 = !DILocation(line: 406, column: 21, scope: !773, atomGroup: 10, atomRank: 1)
!778 = !DILocation(line: 407, column: 34, scope: !779)
!779 = distinct !DILexicalBlock(scope: !773, file: !3, line: 406, column: 48)
!780 = !DILocation(line: 407, column: 16, scope: !779, atomGroup: 11, atomRank: 2)
!781 = !DILocation(line: 408, column: 18, scope: !782, atomGroup: 12, atomRank: 2)
!782 = distinct !DILexicalBlock(scope: !779, file: !3, line: 408, column: 16)
!783 = !DILocation(line: 408, column: 18, scope: !782, atomGroup: 12, atomRank: 1)
!784 = !DILocation(line: 410, column: 48, scope: !737, atomGroup: 15, atomRank: 2)
!785 = !DILocation(line: 410, column: 45, scope: !737, atomGroup: 15, atomRank: 1)
!786 = !DILocation(line: 410, column: 55, scope: !737)
!787 = !DILocation(line: 410, column: 45, scope: !737)
!788 = !DILocation(line: 410, column: 45, scope: !737, atomGroup: 14, atomRank: 3)
!789 = !DILocation(line: 410, column: 45, scope: !737, atomGroup: 14, atomRank: 2)
!790 = !DILocation(line: 411, column: 27, scope: !737, atomGroup: 16, atomRank: 2)
!791 = !DILocation(line: 411, column: 27, scope: !737, atomGroup: 16, atomRank: 1)
!792 = !DILocation(line: 411, column: 38, scope: !737)
!793 = !DILocation(line: 411, column: 27, scope: !737)
!794 = !DILocation(line: 411, column: 9, scope: !737)
!795 = !DILocation(line: 417, column: 9, scope: !796)
!796 = distinct !DILexicalBlock(scope: !727, file: !3, line: 417, column: 9)
!797 = !DILocation(line: 417, column: 9, scope: !796, atomGroup: 18, atomRank: 2)
!798 = !DILocation(line: 417, column: 9, scope: !796, atomGroup: 18, atomRank: 1)
!799 = !DILocation(line: 418, column: 9, scope: !800)
!800 = distinct !DILexicalBlock(scope: !796, file: !3, line: 417, column: 46)
!801 = !DILocation(line: 418, column: 27, scope: !800)
!802 = !DILocation(line: 418, column: 33, scope: !800)
!803 = !DILocation(line: 418, column: 33, scope: !800, atomGroup: 19, atomRank: 2)
!804 = !DILocation(line: 418, column: 33, scope: !800, atomGroup: 19, atomRank: 1)
!805 = !DILocation(line: 419, column: 9, scope: !800)
!806 = !DILocation(line: 421, column: 9, scope: !800)
!807 = !DILocation(line: 423, column: 9, scope: !800)
!808 = !DILocation(line: 424, column: 9, scope: !800, atomGroup: 20, atomRank: 1)
!809 = !DILocation(line: 426, column: 5, scope: !727)
!810 = !DILocation(line: 427, column: 12, scope: !727, atomGroup: 21, atomRank: 3)
!811 = !DILocation(line: 427, column: 12, scope: !727, atomGroup: 21, atomRank: 2)
!812 = !DILocation(line: 428, column: 14, scope: !813, atomGroup: 22, atomRank: 2)
!813 = distinct !DILexicalBlock(scope: !727, file: !3, line: 428, column: 9)
!814 = !DILocation(line: 428, column: 14, scope: !813, atomGroup: 22, atomRank: 1)
!815 = !DILocation(line: 429, column: 9, scope: !816)
!816 = distinct !DILexicalBlock(scope: !813, file: !3, line: 428, column: 20)
!817 = !DILocation(line: 430, column: 23, scope: !816)
!818 = !DILocation(line: 430, column: 23, scope: !816, atomGroup: 23, atomRank: 2)
!819 = !DILocation(line: 430, column: 9, scope: !816, atomGroup: 23, atomRank: 1)
!820 = !DILocation(line: 432, column: 13, scope: !821)
!821 = distinct !DILexicalBlock(scope: !816, file: !3, line: 430, column: 27)
!822 = !DILocation(line: 433, column: 13, scope: !821, atomGroup: 24, atomRank: 1)
!823 = !DILocation(line: 435, column: 13, scope: !821)
!824 = !DILocation(line: 436, column: 13, scope: !821, atomGroup: 25, atomRank: 1)
!825 = !DILocation(line: 438, column: 13, scope: !821)
!826 = !DILocation(line: 439, column: 13, scope: !821, atomGroup: 26, atomRank: 1)
!827 = !DILocation(line: 441, column: 13, scope: !821)
!828 = !DILocation(line: 442, column: 13, scope: !821, atomGroup: 27, atomRank: 1)
!829 = !DILocation(line: 444, column: 13, scope: !821)
!830 = !DILocation(line: 445, column: 13, scope: !821, atomGroup: 28, atomRank: 1)
!831 = !DILocation(line: 447, column: 13, scope: !821)
!832 = !DILocation(line: 448, column: 13, scope: !821, atomGroup: 29, atomRank: 1)
!833 = !DILocation(line: 450, column: 13, scope: !821)
!834 = !DILocation(line: 451, column: 13, scope: !821, atomGroup: 30, atomRank: 1)
!835 = !DILocation(line: 453, column: 13, scope: !821)
!836 = !DILocation(line: 454, column: 13, scope: !821, atomGroup: 31, atomRank: 1)
!837 = !DILocation(line: 457, column: 54, scope: !838)
!838 = distinct !DILexicalBlock(scope: !821, file: !3, line: 457, column: 13)
!839 = !DILocation(line: 459, column: 21, scope: !840, atomGroup: 32, atomRank: 2)
!840 = distinct !DILexicalBlock(scope: !821, file: !3, line: 459, column: 17)
!841 = !DILocation(line: 459, column: 21, scope: !840, atomGroup: 32, atomRank: 1)
!842 = !DILocation(line: 460, column: 17, scope: !843)
!843 = distinct !DILexicalBlock(scope: !840, file: !3, line: 459, column: 27)
!844 = !DILocation(line: 461, column: 13, scope: !843)
!845 = !DILocation(line: 462, column: 17, scope: !846)
!846 = distinct !DILexicalBlock(scope: !840, file: !3, line: 461, column: 20)
!847 = !DILocation(line: 466, column: 13, scope: !821)
!848 = !DILocation(line: 467, column: 13, scope: !821, atomGroup: 34, atomRank: 1)
!849 = !DILocation(line: 469, column: 13, scope: !821)
!850 = !DILocation(line: 470, column: 13, scope: !821, atomGroup: 35, atomRank: 1)
!851 = !DILocation(line: 472, column: 13, scope: !821)
!852 = !DILocation(line: 473, column: 13, scope: !821, atomGroup: 36, atomRank: 1)
!853 = !DILocation(line: 475, column: 13, scope: !821)
!854 = !DILocation(line: 476, column: 13, scope: !821, atomGroup: 37, atomRank: 1)
!855 = !DILocation(line: 478, column: 13, scope: !821)
!856 = !DILocation(line: 479, column: 13, scope: !821, atomGroup: 38, atomRank: 1)
!857 = !DILocation(line: 485, column: 1, scope: !727, atomGroup: 40, atomRank: 1)
!858 = !DISubprogram(name: "Battle_GetWork", scope: !859, file: !859, line: 263, type: !860, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!859 = !DIFile(filename: "include/battle/battle.h", directory: "/tmp/bt3-duelo-narrador-pc-20261209")
!860 = !DISubroutineType(types: !861)
!861 = !{!862}
!862 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !863, size: 64)
!863 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !859, line: 260, baseType: !864)
!864 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !859, line: 252, size: 53248, elements: !865)
!865 = !{!866, !957, !967, !993, !1010, !1011, !1012}
!866 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !864, file: !859, line: 253, baseType: !867, size: 11584)
!867 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !859, line: 210, baseType: !868)
!868 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !859, line: 201, size: 11584, elements: !869)
!869 = !{!870, !874, !875, !888, !901, !902, !955, !956}
!870 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !868, file: !859, line: 202, baseType: !871, size: 32)
!871 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 32, elements: !872)
!872 = !{!873}
!873 = !DISubrange(count: 4)
!874 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !868, file: !859, line: 203, baseType: !24, size: 32, offset: 32)
!875 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !868, file: !859, line: 204, baseType: !876, size: 288, offset: 64)
!876 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !859, line: 189, baseType: !877)
!877 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !859, line: 179, size: 288, elements: !878)
!878 = !{!879, !880, !881, !882, !883, !884, !885, !886, !887}
!879 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !877, file: !859, line: 180, baseType: !24, size: 32)
!880 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !877, file: !859, line: 181, baseType: !24, size: 32, offset: 32)
!881 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !877, file: !859, line: 182, baseType: !24, size: 32, offset: 64)
!882 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !877, file: !859, line: 183, baseType: !24, size: 32, offset: 96)
!883 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !877, file: !859, line: 184, baseType: !24, size: 32, offset: 128)
!884 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !877, file: !859, line: 185, baseType: !24, size: 32, offset: 160)
!885 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !877, file: !859, line: 186, baseType: !24, size: 32, offset: 192)
!886 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !877, file: !859, line: 187, baseType: !24, size: 32, offset: 224)
!887 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !877, file: !859, line: 188, baseType: !24, size: 32, offset: 256)
!888 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !868, file: !859, line: 205, baseType: !889, size: 1152, offset: 352)
!889 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !859, line: 198, baseType: !890)
!890 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !859, line: 192, size: 1152, elements: !891)
!891 = !{!892, !893, !895, !896, !897}
!892 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !890, file: !859, line: 193, baseType: !24, size: 32)
!893 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !890, file: !859, line: 194, baseType: !894, size: 64, offset: 32)
!894 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 64, elements: !21)
!895 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !890, file: !859, line: 195, baseType: !894, size: 64, offset: 96)
!896 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !890, file: !859, line: 196, baseType: !24, size: 32, offset: 160)
!897 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !890, file: !859, line: 197, baseType: !898, size: 960, offset: 192)
!898 = !DICompositeType(tag: DW_TAG_array_type, baseType: !296, size: 960, elements: !899)
!899 = !{!900}
!900 = !DISubrange(count: 120)
!901 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !868, file: !859, line: 206, baseType: !24, size: 32, offset: 1504)
!902 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !868, file: !859, line: 207, baseType: !903, size: 9984, offset: 1536)
!903 = !DICompositeType(tag: DW_TAG_array_type, baseType: !904, size: 9984, elements: !21)
!904 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !859, line: 176, baseType: !905)
!905 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !859, line: 162, size: 4992, elements: !906)
!906 = !{!907, !908, !933, !934, !935, !936, !937, !938, !939, !945, !952, !953, !954}
!907 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !905, file: !859, line: 163, baseType: !24, size: 32)
!908 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !905, file: !859, line: 164, baseType: !909, size: 4000, offset: 32)
!909 = !DICompositeType(tag: DW_TAG_array_type, baseType: !910, size: 4000, elements: !111)
!910 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !859, line: 147, baseType: !911)
!911 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !859, line: 132, size: 800, elements: !912)
!912 = !{!913, !914, !915, !916, !917, !918, !924, !926, !927, !929, !931}
!913 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !911, file: !859, line: 133, baseType: !24, size: 32)
!914 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !911, file: !859, line: 134, baseType: !24, size: 32, offset: 32)
!915 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !911, file: !859, line: 135, baseType: !24, size: 32, offset: 64)
!916 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !911, file: !859, line: 136, baseType: !24, size: 32, offset: 96)
!917 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !911, file: !859, line: 137, baseType: !52, size: 32, offset: 128)
!918 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !911, file: !859, line: 138, baseType: !919, size: 128, offset: 160)
!919 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !859, line: 129, baseType: !920)
!920 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !859, line: 127, size: 128, elements: !921)
!921 = !{!922}
!922 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !920, file: !859, line: 128, baseType: !923, size: 128)
!923 = !DICompositeType(tag: DW_TAG_array_type, baseType: !326, size: 128, elements: !313)
!924 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !911, file: !859, line: 139, baseType: !925, size: 256, offset: 288)
!925 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 256, elements: !313)
!926 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !911, file: !859, line: 141, baseType: !24, size: 32, offset: 544)
!927 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !911, file: !859, line: 143, baseType: !928, size: 128, offset: 576)
!928 = !DICompositeType(tag: DW_TAG_array_type, baseType: !24, size: 128, elements: !872)
!929 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !911, file: !859, line: 144, baseType: !930, size: 32, offset: 704)
!930 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!931 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !911, file: !859, line: 146, baseType: !932, size: 64, offset: 736)
!932 = !DICompositeType(tag: DW_TAG_array_type, baseType: !930, size: 64, elements: !21)
!933 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !905, file: !859, line: 165, baseType: !24, size: 32, offset: 4032)
!934 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !905, file: !859, line: 166, baseType: !24, size: 32, offset: 4064)
!935 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !905, file: !859, line: 167, baseType: !24, size: 32, offset: 4096)
!936 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !905, file: !859, line: 168, baseType: !24, size: 32, offset: 4128)
!937 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !905, file: !859, line: 169, baseType: !24, size: 32, offset: 4160)
!938 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !905, file: !859, line: 170, baseType: !24, size: 32, offset: 4192)
!939 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !905, file: !859, line: 171, baseType: !940, size: 512, offset: 4224)
!940 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !859, line: 159, baseType: !941)
!941 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !859, line: 157, size: 512, elements: !942)
!942 = !{!943}
!943 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !941, file: !859, line: 158, baseType: !944, size: 512)
!944 = !DICompositeType(tag: DW_TAG_array_type, baseType: !316, size: 512, elements: !313)
!945 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !905, file: !859, line: 172, baseType: !946, size: 96, offset: 4736)
!946 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !859, line: 154, baseType: !947)
!947 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !859, line: 150, size: 96, elements: !948)
!948 = !{!949, !950, !951}
!949 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !947, file: !859, line: 151, baseType: !24, size: 32)
!950 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !947, file: !859, line: 152, baseType: !24, size: 32, offset: 32)
!951 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !947, file: !859, line: 153, baseType: !24, size: 32, offset: 64)
!952 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !905, file: !859, line: 173, baseType: !946, size: 96, offset: 4832)
!953 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !905, file: !859, line: 174, baseType: !24, size: 32, offset: 4928)
!954 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !905, file: !859, line: 175, baseType: !24, size: 32, offset: 4960)
!955 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !868, file: !859, line: 208, baseType: !24, size: 32, offset: 11520)
!956 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !868, file: !859, line: 209, baseType: !24, size: 32, offset: 11552)
!957 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !864, file: !859, line: 254, baseType: !958, size: 40064, offset: 11584)
!958 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !859, line: 217, baseType: !959)
!959 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !859, line: 213, size: 40064, elements: !960)
!960 = !{!961, !962, !963}
!961 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !959, file: !859, line: 214, baseType: !24, size: 32)
!962 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !959, file: !859, line: 215, baseType: !24, size: 32, offset: 32)
!963 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !959, file: !859, line: 216, baseType: !964, size: 40000, offset: 64)
!964 = !DICompositeType(tag: DW_TAG_array_type, baseType: !910, size: 40000, elements: !965)
!965 = !{!966}
!966 = !DISubrange(count: 50)
!967 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !864, file: !859, line: 255, baseType: !968, size: 576, offset: 51648)
!968 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !859, line: 233, baseType: !969)
!969 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !859, line: 221, size: 576, elements: !970)
!970 = !{!971, !972, !973, !974, !975, !976, !977, !978, !979, !981, !992}
!971 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !969, file: !859, line: 222, baseType: !24, size: 32)
!972 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !969, file: !859, line: 223, baseType: !24, size: 32, offset: 32)
!973 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !969, file: !859, line: 224, baseType: !24, size: 32, offset: 64)
!974 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !969, file: !859, line: 225, baseType: !24, size: 32, offset: 96)
!975 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !969, file: !859, line: 226, baseType: !316, size: 64, offset: 128)
!976 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !969, file: !859, line: 227, baseType: !24, size: 32, offset: 192)
!977 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !969, file: !859, line: 228, baseType: !894, size: 64, offset: 224)
!978 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !969, file: !859, line: 229, baseType: !894, size: 64, offset: 288)
!979 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !969, file: !859, line: 230, baseType: !980, size: 64, offset: 352)
!980 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 64, elements: !21)
!981 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !969, file: !859, line: 231, baseType: !982, size: 128, offset: 416)
!982 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !859, line: 124, baseType: !983)
!983 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !859, line: 116, size: 128, elements: !984)
!984 = !{!985, !986, !987, !988, !989, !990, !991}
!985 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !983, file: !859, line: 117, baseType: !347, size: 32)
!986 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !983, file: !859, line: 118, baseType: !18, size: 16, offset: 32)
!987 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !983, file: !859, line: 119, baseType: !18, size: 16, offset: 48)
!988 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !983, file: !859, line: 120, baseType: !18, size: 16, offset: 64)
!989 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !983, file: !859, line: 121, baseType: !18, size: 16, offset: 80)
!990 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !983, file: !859, line: 122, baseType: !18, size: 16, offset: 96)
!991 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !983, file: !859, line: 123, baseType: !18, size: 16, offset: 112)
!992 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !969, file: !859, line: 232, baseType: !24, size: 32, offset: 544)
!993 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !864, file: !859, line: 256, baseType: !994, size: 896, offset: 52224)
!994 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !859, line: 249, baseType: !995)
!995 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !859, line: 243, size: 896, elements: !996)
!996 = !{!997, !998, !999, !1008, !1009}
!997 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !995, file: !859, line: 244, baseType: !24, size: 32)
!998 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !995, file: !859, line: 245, baseType: !24, size: 32, offset: 32)
!999 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !995, file: !859, line: 246, baseType: !1000, size: 768, offset: 64)
!1000 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1001, size: 768, elements: !21)
!1001 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !859, line: 240, baseType: !1002)
!1002 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !859, line: 236, size: 384, elements: !1003)
!1003 = !{!1004, !1006, !1007}
!1004 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !1002, file: !859, line: 237, baseType: !1005, size: 128)
!1005 = !DICompositeType(tag: DW_TAG_array_type, baseType: !316, size: 128, elements: !21)
!1006 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !1002, file: !859, line: 238, baseType: !1005, size: 128, offset: 128)
!1007 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !1002, file: !859, line: 239, baseType: !1005, size: 128, offset: 256)
!1008 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !995, file: !859, line: 247, baseType: !24, size: 32, offset: 832)
!1009 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !995, file: !859, line: 248, baseType: !24, size: 32, offset: 864)
!1010 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !864, file: !859, line: 257, baseType: !316, size: 64, offset: 53120)
!1011 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !864, file: !859, line: 258, baseType: !24, size: 32, offset: 53184)
!1012 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !864, file: !859, line: 259, baseType: !24, size: 32, offset: 53216)
!1013 = !DISubprogram(name: "BtlMenu_ClearActive", scope: !8, file: !8, line: 170, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1014 = !DISubprogram(name: "Adx_ResumeSeVoice", scope: !3, file: !3, line: 63, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1015 = !DISubprogram(name: "Port_PauseFighterObjId", scope: !3, file: !3, line: 402, type: !544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1016 = !DISubprogram(name: "BattleSide_GetObjId", scope: !3, file: !3, line: 59, type: !544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1017 = !DISubprogram(name: "Port_TagTourObserving", scope: !3, file: !3, line: 405, type: !277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1018 = !DISubprogram(name: "Port_FighterObjId", scope: !3, file: !3, line: 405, type: !1019, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1019 = !DISubroutineType(types: !1020)
!1020 = !{!25, !25}
!1021 = !DISubprogram(name: "Port_Spectated", scope: !3, file: !3, line: 405, type: !1019, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1022 = !DISubprogram(name: "BtlObj_Get", scope: !3, file: !3, line: 60, type: !1023, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1023 = !DISubroutineType(types: !1024)
!1024 = !{!1025, !24}
!1025 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !740, size: 64)
!1026 = !DISubprogram(name: "BtlMenu_Update", scope: !8, file: !8, line: 176, type: !1027, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1027 = !DISubroutineType(types: !1028)
!1028 = !{!24, !24, !6, !6, !24}
!1029 = !DISubprogram(name: "BtlMenu_SetTop", scope: !8, file: !8, line: 175, type: !561, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1030 = !DISubprogram(name: "BtlMenu_FindResult", scope: !8, file: !8, line: 183, type: !1031, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1031 = !DISubroutineType(types: !1032)
!1032 = !{!1033, !6, !6}
!1033 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!1034 = !DISubprogram(name: "Port_TagTourSurrender", scope: !3, file: !3, line: 457, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1035 = !DISubprogram(name: "BtlPause_GetMenuPad", scope: !3, file: !3, line: 495, type: !181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1036 = !DISubprogram(name: "Port_NetMe", scope: !3, file: !3, line: 494, type: !277, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1037 = !DISubprogram(name: "BtlMenu_DrawAll", scope: !8, file: !8, line: 173, type: !102, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
