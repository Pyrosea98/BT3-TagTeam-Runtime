; ModuleID = '/src/src/battle/btl_char_flag_opp.c'
source_filename = "/src/src/battle/btl_char_flag_opp.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }

@gPortTarget = dso_local local_unnamed_addr global <{ i32, [15 x i32] }> <{ i32 1, [15 x i32] zeroinitializer }>, align 16, !dbg !0
@sPortTargetHold = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !40
@sControlNotice = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !58
@sControlTarget = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !56
@sControlOwner = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !53
@sPortWatch = internal unnamed_addr global [16 x i32] [i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1, i32 -1], align 16, !dbg !60
@sPortWatchWait = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !51
@gBtlChars = external local_unnamed_addr global i32, align 4
@sPortLock = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !45
@gPortCamOf = dso_local local_unnamed_addr global i32 -1, align 4, !dbg !25
@sPortLockAuto = internal unnamed_addr global [16 x i32] zeroinitializer, align 16, !dbg !47
@.str = private unnamed_addr constant [27 x i8] c"show_takeover_confirmation\00", align 1, !dbg !29
@.str.1 = private unnamed_addr constant [20 x i8] c"show_takeover_hints\00", align 1, !dbg !35
@.str.2 = private unnamed_addr constant [27 x i8] c"spectator_takeover_enabled\00", align 1, !dbg !62
@.str.3 = private unnamed_addr constant [25 x i8] c"spectate_fallen_fighters\00", align 1, !dbg !64
@.str.4 = private unnamed_addr constant [30 x i8] c"takeover_confirmation_seconds\00", align 1, !dbg !69
@Port_CamTargetLog.lastCam.0 = internal unnamed_addr global i32 -1, align 4, !dbg !93
@Port_CamTargetLog.lastCam.1 = internal unnamed_addr global i32 -1, align 4, !dbg !94
@Port_CamTargetLog.lastGame.0 = internal unnamed_addr global i32 -1, align 4, !dbg !95
@Port_CamTargetLog.lastGame.1 = internal unnamed_addr global i32 -1, align 4, !dbg !96

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_Team(i32 noundef %0) local_unnamed_addr #0 !dbg !105 {
    #dbg_value(i32 %0, !109, !DIExpression(), !113)
  %2 = icmp slt i32 %0, 2, !dbg !114
  br i1 %2, label %6, label %3, !dbg !115

3:                                                ; preds = %1
  %4 = add nsw i32 %0, -2, !dbg !116
  %5 = tail call i32 @Port_FightTeam(i32 noundef %4) #12, !dbg !117
  br label %6, !dbg !118

6:                                                ; preds = %1, %3
  %7 = phi i32 [ %5, %3 ], [ %0, %1 ], !dbg !119
    #dbg_value(i32 %7, !110, !DIExpression(), !120)
    #dbg_value(i32 %0, !112, !DIExpression(), !120)
  %8 = tail call i32 @Port_StoryTeam(i32 noundef %0, i32 noundef %7) #12, !dbg !121
  ret i32 %8, !dbg !122
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !123 dso_local i32 @Port_FightTeam(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !126 dso_local i32 @Port_StoryTeam(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_IsEnemy(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !129 {
    #dbg_value(i32 %0, !131, !DIExpression(), !133)
    #dbg_value(i32 %1, !132, !DIExpression(), !133)
  %3 = tail call i32 @BulmaGuest(i32 noundef %0) #12, !dbg !134
  %4 = icmp eq i32 %3, 0, !dbg !136
  br i1 %4, label %5, label %8, !dbg !137

5:                                                ; preds = %2
  %6 = tail call i32 @BulmaGuest(i32 noundef %1) #12, !dbg !138
  %7 = icmp eq i32 %6, 0, !dbg !139
  br i1 %7, label %10, label %8, !dbg !140

8:                                                ; preds = %5, %2
  %9 = tail call i32 @BulmaGuestOpponent(i32 noundef %0, i32 noundef %1) #12, !dbg !141
  br label %29, !dbg !142

10:                                               ; preds = %5
  %11 = icmp eq i32 %0, %1, !dbg !143
  br i1 %11, label %29, label %12, !dbg !144

12:                                               ; preds = %10
    #dbg_value(i32 %0, !109, !DIExpression(), !145)
  %13 = icmp slt i32 %0, 2, !dbg !147
  br i1 %13, label %17, label %14, !dbg !148

14:                                               ; preds = %12
  %15 = add nsw i32 %0, -2, !dbg !149
  %16 = tail call i32 @Port_FightTeam(i32 noundef %15) #12, !dbg !150
  br label %17, !dbg !151

17:                                               ; preds = %12, %14
  %18 = phi i32 [ %16, %14 ], [ %0, %12 ], !dbg !152
    #dbg_value(i32 %18, !110, !DIExpression(), !153)
    #dbg_value(i32 %0, !112, !DIExpression(), !153)
  %19 = tail call i32 @Port_StoryTeam(i32 noundef %0, i32 noundef %18) #12, !dbg !154
    #dbg_value(i32 %1, !109, !DIExpression(), !155)
  %20 = icmp slt i32 %1, 2, !dbg !157
  br i1 %20, label %24, label %21, !dbg !158

21:                                               ; preds = %17
  %22 = add nsw i32 %1, -2, !dbg !159
  %23 = tail call i32 @Port_FightTeam(i32 noundef %22) #12, !dbg !160
  br label %24, !dbg !161

24:                                               ; preds = %17, %21
  %25 = phi i32 [ %23, %21 ], [ %1, %17 ], !dbg !162
    #dbg_value(i32 %25, !110, !DIExpression(), !163)
    #dbg_value(i32 %1, !112, !DIExpression(), !163)
  %26 = tail call i32 @Port_StoryTeam(i32 noundef %1, i32 noundef %25) #12, !dbg !164
  %27 = icmp ne i32 %19, %26, !dbg !165
  %28 = zext i1 %27 to i32, !dbg !166
  br label %29

29:                                               ; preds = %10, %24, %8
  %30 = phi i32 [ %9, %8 ], [ 0, %10 ], [ %28, %24 ], !dbg !167
  ret i32 %30, !dbg !168
}

; Function Attrs: noimplicitfloat
declare !dbg !169 dso_local i32 @BulmaGuest(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !170 dso_local i32 @BulmaGuestOpponent(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_TargetHit(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !173 {
    #dbg_value(i32 %0, !177, !DIExpression(), !179)
    #dbg_value(i32 %1, !178, !DIExpression(), !179)
  %3 = tail call i32 @BtlChar_GetCount() #12, !dbg !180
  %4 = icmp ult i32 %0, %3, !dbg !182
  br i1 %4, label %5, label %63, !dbg !183

5:                                                ; preds = %2
  %6 = tail call i32 @BtlChar_GetCount() #12, !dbg !184
  %7 = icmp ult i32 %1, %6, !dbg !185
  br i1 %7, label %8, label %63, !dbg !186

8:                                                ; preds = %5
  %9 = tail call i32 @Port_IsEnemy(i32 noundef %0, i32 noundef %1) #13, !dbg !187
  %10 = icmp eq i32 %9, 0, !dbg !188
  br i1 %10, label %63, label %11, !dbg !189

11:                                               ; preds = %8
  %12 = tail call i32 @Port_ClashPartner(i32 noundef %0) #12, !dbg !190
  %13 = icmp sgt i32 %12, -1, !dbg !193
  br i1 %13, label %14, label %17, !dbg !194

14:                                               ; preds = %11
  %15 = tail call i32 @Port_ClashPartner(i32 noundef %0) #12, !dbg !195
  %16 = icmp eq i32 %15, %1, !dbg !196
  br i1 %16, label %17, label %63, !dbg !197

17:                                               ; preds = %14, %11
  %18 = tail call i32 @Port_ClashPartner(i32 noundef %1) #12, !dbg !198
  %19 = icmp sgt i32 %18, -1, !dbg !199
  br i1 %19, label %20, label %23, !dbg !200

20:                                               ; preds = %17
  %21 = tail call i32 @Port_ClashPartner(i32 noundef %1) #12, !dbg !201
  %22 = icmp eq i32 %21, %0, !dbg !202
  br i1 %22, label %23, label %63, !dbg !203

23:                                               ; preds = %20, %17
    #dbg_value(i32 %0, !204, !DIExpression(), !209)
  %24 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !212
  %25 = tail call i32 @BtlAct_GetCurrent(ptr noundef %24) #12, !dbg !213
    #dbg_value(i32 %25, !207, !DIExpression(), !209)
  %26 = sext i32 %0 to i64, !dbg !214
  %27 = getelementptr inbounds i32, ptr @gPortTarget, i64 %26, !dbg !214
  %28 = load i32, ptr %27, align 4, !dbg !215
    #dbg_value(i32 %28, !208, !DIExpression(), !209)
  %29 = tail call i32 @Port_SequencePartner(i32 noundef %0) #12, !dbg !216
  %30 = icmp sgt i32 %29, -1, !dbg !218
  br i1 %30, label %43, label %31, !dbg !219

31:                                               ; preds = %23
  %32 = add i32 %25, -301, !dbg !220
  %33 = icmp ult i32 %32, 3, !dbg !220
  %34 = icmp sgt i32 %25, 306
  %35 = or i1 %34, %33, !dbg !220
  br i1 %35, label %36, label %41, !dbg !220

36:                                               ; preds = %31
  %37 = tail call i32 @BtlChar_GetCount() #12, !dbg !222
  %38 = icmp uge i32 %28, %37, !dbg !223
  %39 = icmp eq i32 %28, %0, !dbg !224
  %40 = or i1 %39, %38, !dbg !225
  br i1 %40, label %41, label %43, !dbg !226

41:                                               ; preds = %31, %36
  store i32 %1, ptr %27, align 4, !dbg !227
  %42 = getelementptr inbounds i32, ptr @sPortTargetHold, i64 %26, !dbg !229
  store i32 120, ptr %42, align 4, !dbg !230
  br label %43, !dbg !231

43:                                               ; preds = %23, %41, %36
    #dbg_value(i32 %1, !204, !DIExpression(), !232)
  %44 = tail call ptr @BtlChar_Get(i32 noundef %1) #12, !dbg !235
  %45 = tail call i32 @BtlAct_GetCurrent(ptr noundef %44) #12, !dbg !236
    #dbg_value(i32 %45, !207, !DIExpression(), !232)
  %46 = sext i32 %1 to i64, !dbg !237
  %47 = getelementptr inbounds i32, ptr @gPortTarget, i64 %46, !dbg !237
  %48 = load i32, ptr %47, align 4, !dbg !238
    #dbg_value(i32 %48, !208, !DIExpression(), !232)
  %49 = tail call i32 @Port_SequencePartner(i32 noundef %1) #12, !dbg !239
  %50 = icmp sgt i32 %49, -1, !dbg !240
  br i1 %50, label %63, label %51, !dbg !241

51:                                               ; preds = %43
  %52 = add i32 %45, -301, !dbg !242
  %53 = icmp ult i32 %52, 3, !dbg !242
  %54 = icmp sgt i32 %45, 306
  %55 = or i1 %54, %53, !dbg !242
  br i1 %55, label %56, label %61, !dbg !242

56:                                               ; preds = %51
  %57 = tail call i32 @BtlChar_GetCount() #12, !dbg !243
  %58 = icmp uge i32 %48, %57, !dbg !244
  %59 = icmp eq i32 %48, %1, !dbg !245
  %60 = or i1 %59, %58, !dbg !246
  br i1 %60, label %61, label %63, !dbg !247

61:                                               ; preds = %51, %56
  store i32 %0, ptr %47, align 4, !dbg !248
  %62 = getelementptr inbounds i32, ptr @sPortTargetHold, i64 %46, !dbg !249
  store i32 60, ptr %62, align 4, !dbg !250
  br label %63, !dbg !251

63:                                               ; preds = %43, %56, %14, %20, %61, %8, %5, %2
  ret void, !dbg !252
}

; Function Attrs: noimplicitfloat
declare !dbg !253 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !256 dso_local i32 @Port_ClashPartner(i32 noundef) local_unnamed_addr #2

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_TakeoverReset() local_unnamed_addr #3 !dbg !257 {
    #dbg_value(i32 0, !261, !DIExpression(), !262)
  br label %1, !dbg !263

1:                                                ; preds = %1, %0
  %2 = phi i64 [ 0, %0 ], [ %10, %1 ]
    #dbg_value(i64 %2, !261, !DIExpression(), !262)
  %3 = getelementptr inbounds nuw i32, ptr @sControlNotice, i64 %2, !dbg !264
  store i32 0, ptr %3, align 8, !dbg !266
  %4 = getelementptr inbounds nuw i32, ptr @sControlTarget, i64 %2, !dbg !267
  store i32 0, ptr %4, align 8, !dbg !268
  %5 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %2, !dbg !269
  store i32 0, ptr %5, align 8, !dbg !270
  %6 = or disjoint i64 %2, 1, !dbg !271
    #dbg_value(i64 %6, !261, !DIExpression(), !262)
  %7 = getelementptr inbounds nuw i32, ptr @sControlNotice, i64 %6, !dbg !264
  store i32 0, ptr %7, align 4, !dbg !272
  %8 = getelementptr inbounds nuw i32, ptr @sControlTarget, i64 %6, !dbg !267
  store i32 0, ptr %8, align 4, !dbg !273
  %9 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %6, !dbg !269
  store i32 0, ptr %9, align 4, !dbg !274
  %10 = add nuw nsw i64 %2, 2, !dbg !275
    #dbg_value(i64 %10, !261, !DIExpression(), !262)
  %11 = icmp eq i64 %10, 16, !dbg !276
  br i1 %11, label %12, label %1, !dbg !277, !llvm.loop !278

12:                                               ; preds = %1
  ret void, !dbg !281
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 16) i32 @Port_StoryHumanActor() local_unnamed_addr #0 !dbg !282 {
    #dbg_value(i32 0, !286, !DIExpression(), !287)
  %1 = tail call i32 @BtlChar_GetCount() #12, !dbg !288
  %2 = icmp sgt i32 %1, 0, !dbg !290
  br i1 %2, label %3, label %55, !dbg !291

3:                                                ; preds = %0
    #dbg_value(i64 0, !286, !DIExpression(), !287)
    #dbg_value(i64 0, !292, !DIExpression(), !295)
  %4 = load i32, ptr @sControlOwner, align 16, !dbg !298
  %5 = icmp eq i32 %4, 0, !dbg !300
  br i1 %5, label %8, label %6, !dbg !301

6:                                                ; preds = %3
  %7 = icmp sgt i32 %4, 1, !dbg !302
  br i1 %7, label %55, label %14, !dbg !303

8:                                                ; preds = %3
  %9 = tail call i32 @BattleSide_IsCpu(i32 noundef 0) #12, !dbg !304
  %10 = icmp eq i32 %9, 0, !dbg !307
  br i1 %10, label %55, label %11, !dbg !308

11:                                               ; preds = %8
  %12 = tail call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !309
  %13 = icmp eq i32 %12, 0, !dbg !310
  br i1 %13, label %14, label %55, !dbg !311

14:                                               ; preds = %6, %11
    #dbg_value(i64 1, !286, !DIExpression(), !287)
  %15 = tail call i32 @BtlChar_GetCount() #12, !dbg !288
  %16 = icmp sgt i32 %15, 1, !dbg !312
  br i1 %16, label %17, label %55, !dbg !313

17:                                               ; preds = %14
    #dbg_value(i64 1, !286, !DIExpression(), !287)
    #dbg_value(i64 1, !292, !DIExpression(), !295)
  %18 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlOwner, i64 4), align 4, !dbg !298
  %19 = icmp eq i32 %18, 0, !dbg !300
  br i1 %19, label %22, label %20, !dbg !301

20:                                               ; preds = %17
  %21 = icmp sgt i32 %18, 1, !dbg !302
  br i1 %21, label %55, label %25, !dbg !314

22:                                               ; preds = %17
  %23 = tail call i32 @BattleSide_IsCpu(i32 noundef 1) #12, !dbg !304
  %24 = icmp eq i32 %23, 0, !dbg !307
  br i1 %24, label %55, label %25, !dbg !311

25:                                               ; preds = %20, %22
    #dbg_value(i64 2, !286, !DIExpression(), !287)
  %26 = tail call i32 @BtlChar_GetCount() #12, !dbg !288
  %27 = icmp sgt i32 %26, 2, !dbg !312
  br i1 %27, label %28, label %55, !dbg !313

28:                                               ; preds = %25, %44
  %29 = phi i64 [ %45, %44 ], [ 2, %25 ]
    #dbg_value(i64 %29, !286, !DIExpression(), !287)
    #dbg_value(i64 %29, !292, !DIExpression(), !295)
  %30 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %29, !dbg !298
  %31 = load i32, ptr %30, align 4, !dbg !298
  %32 = icmp eq i32 %31, 0, !dbg !315
  br i1 %32, label %35, label %33, !dbg !316

33:                                               ; preds = %28
  %34 = icmp sgt i32 %31, 1, !dbg !317
  br i1 %34, label %53, label %44, !dbg !318

35:                                               ; preds = %28
  %36 = tail call i32 @BtlChar_GetCount() #12, !dbg !319
  %37 = sext i32 %36 to i64, !dbg !320
  %38 = icmp slt i64 %29, %37, !dbg !320
  br i1 %38, label %39, label %44, !dbg !321

39:                                               ; preds = %35
  %40 = trunc nuw nsw i64 %29 to i32, !dbg !322
  %41 = add nsw i32 %40, -2, !dbg !322
  %42 = tail call i32 @Port_FightPad(i32 noundef %41) #12, !dbg !322
  %43 = icmp sgt i32 %42, -1, !dbg !323
  br i1 %43, label %51, label %44, !dbg !324

44:                                               ; preds = %33, %35, %39
  %45 = add nuw nsw i64 %29, 1, !dbg !325
    #dbg_value(i64 %45, !286, !DIExpression(), !287)
  %46 = tail call i32 @BtlChar_GetCount() #12, !dbg !288
  %47 = sext i32 %46 to i64, !dbg !326
  %48 = icmp slt i64 %45, %47, !dbg !326
  %49 = icmp samesign ult i64 %29, 15, !dbg !327
  %50 = select i1 %48, i1 %49, i1 false, !dbg !327
  br i1 %50, label %28, label %55, !dbg !328, !llvm.loop !329

51:                                               ; preds = %39
  %52 = trunc nuw nsw i64 %29 to i32
  br label %55, !dbg !333

53:                                               ; preds = %33
  %54 = trunc nuw nsw i64 %29 to i32
  br label %55, !dbg !333

55:                                               ; preds = %44, %51, %53, %8, %11, %14, %22, %25, %6, %20, %0
  %56 = phi i32 [ -1, %0 ], [ 1, %22 ], [ -1, %25 ], [ 0, %11 ], [ -1, %14 ], [ 1, %20 ], [ 0, %8 ], [ 0, %6 ], [ %54, %53 ], [ %52, %51 ], [ -1, %44 ], !dbg !334
  ret i32 %56, !dbg !333
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StoryHandControl(i32 noundef %0) local_unnamed_addr #0 !dbg !335 {
    #dbg_value(i32 %0, !339, !DIExpression(), !427)
  %2 = icmp ugt i32 %0, 15, !dbg !428
  br i1 %2, label %218, label %3, !dbg !430

3:                                                ; preds = %1
  %4 = tail call i32 @BtlChar_GetCount() #12, !dbg !431
  %5 = icmp slt i32 %0, %4, !dbg !432
  br i1 %5, label %6, label %218, !dbg !433

6:                                                ; preds = %3
    #dbg_value(i32 0, !341, !DIExpression(), !427)
  %7 = tail call i32 @BtlChar_GetCount() #12, !dbg !434
  %8 = icmp sgt i32 %7, 0, !dbg !436
  br i1 %8, label %9, label %218, !dbg !437

9:                                                ; preds = %6
  %10 = icmp samesign ult i32 %0, 2
  %11 = add nsw i32 %0, -2
  %12 = zext nneg i32 %0 to i64, !dbg !437
    #dbg_value(i64 0, !341, !DIExpression(), !427)
  %13 = icmp eq i32 %0, 0, !dbg !438
  br i1 %13, label %33, label %14, !dbg !440

14:                                               ; preds = %9
    #dbg_value(i64 0, !292, !DIExpression(), !441)
  %15 = load i32, ptr @sControlOwner, align 16, !dbg !443
  %16 = icmp eq i32 %15, 0, !dbg !444
  br i1 %16, label %17, label %23, !dbg !445

17:                                               ; preds = %14
  %18 = tail call i32 @BattleSide_IsCpu(i32 noundef 0) #12, !dbg !446
  %19 = icmp eq i32 %18, 0, !dbg !447
  br i1 %19, label %25, label %20, !dbg !448

20:                                               ; preds = %17
  %21 = tail call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !449
  %22 = icmp eq i32 %21, 0, !dbg !450
  br i1 %22, label %33, label %25, !dbg !451

23:                                               ; preds = %14
  %24 = icmp sgt i32 %15, 1, !dbg !452
  br i1 %24, label %25, label %33, !dbg !453

25:                                               ; preds = %17, %23, %20
    #dbg_value(i32 0, !110, !DIExpression(), !454)
    #dbg_value(i64 0, !112, !DIExpression(), !454)
  %26 = tail call i32 @Port_StoryTeam(i32 noundef 0, i32 noundef 0) #12, !dbg !456
    #dbg_value(i32 %0, !109, !DIExpression(), !457)
  br i1 %10, label %29, label %27, !dbg !459

27:                                               ; preds = %25
  %28 = tail call i32 @Port_FightTeam(i32 noundef %11) #12, !dbg !460
  br label %29, !dbg !461

29:                                               ; preds = %27, %25
  %30 = phi i32 [ %28, %27 ], [ 1, %25 ], !dbg !462
    #dbg_value(i32 %30, !110, !DIExpression(), !463)
    #dbg_value(i32 %0, !112, !DIExpression(), !463)
  %31 = tail call i32 @Port_StoryTeam(i32 noundef %0, i32 noundef %30) #12, !dbg !464
  %32 = icmp eq i32 %26, %31, !dbg !465
  br i1 %32, label %96, label %33, !dbg !466

33:                                               ; preds = %29, %23, %20, %9
    #dbg_value(i64 1, !341, !DIExpression(), !427)
  %34 = tail call i32 @BtlChar_GetCount() #12, !dbg !434
  %35 = icmp sgt i32 %34, 1, !dbg !467
  br i1 %35, label %36, label %218, !dbg !468

36:                                               ; preds = %33
    #dbg_value(i64 1, !341, !DIExpression(), !427)
  %37 = icmp eq i32 %0, 1, !dbg !469
  br i1 %37, label %54, label %38, !dbg !470

38:                                               ; preds = %36
    #dbg_value(i64 1, !292, !DIExpression(), !441)
  %39 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlOwner, i64 4), align 4, !dbg !443
  %40 = icmp eq i32 %39, 0, !dbg !471
  br i1 %40, label %43, label %41, !dbg !472

41:                                               ; preds = %38
  %42 = icmp sgt i32 %39, 1, !dbg !473
  br i1 %42, label %46, label %54, !dbg !474

43:                                               ; preds = %38
  %44 = tail call i32 @BattleSide_IsCpu(i32 noundef 1) #12, !dbg !446
  %45 = icmp eq i32 %44, 0, !dbg !475
  br i1 %45, label %46, label %54, !dbg !476

46:                                               ; preds = %43, %41
    #dbg_value(i32 1, !110, !DIExpression(), !454)
    #dbg_value(i64 1, !112, !DIExpression(), !454)
  %47 = tail call i32 @Port_StoryTeam(i32 noundef 1, i32 noundef 1) #12, !dbg !477
    #dbg_value(i32 %0, !109, !DIExpression(), !457)
  br i1 %10, label %50, label %48, !dbg !478

48:                                               ; preds = %46
  %49 = tail call i32 @Port_FightTeam(i32 noundef %11) #12, !dbg !460
  br label %50, !dbg !461

50:                                               ; preds = %48, %46
  %51 = phi i32 [ %49, %48 ], [ %0, %46 ], !dbg !479
    #dbg_value(i32 %51, !110, !DIExpression(), !463)
    #dbg_value(i32 %0, !112, !DIExpression(), !463)
  %52 = tail call i32 @Port_StoryTeam(i32 noundef %0, i32 noundef %51) #12, !dbg !480
  %53 = icmp eq i32 %47, %52, !dbg !481
  br i1 %53, label %96, label %54, !dbg !482

54:                                               ; preds = %50, %43, %41, %36
    #dbg_value(i64 2, !341, !DIExpression(), !427)
  %55 = tail call i32 @BtlChar_GetCount() #12, !dbg !434
  %56 = icmp sgt i32 %55, 2, !dbg !483
  br i1 %56, label %57, label %218, !dbg !484

57:                                               ; preds = %54, %87
  %58 = phi i64 [ %88, %87 ], [ 2, %54 ]
    #dbg_value(i64 %58, !341, !DIExpression(), !427)
  %59 = icmp eq i64 %58, %12, !dbg !485
  br i1 %59, label %87, label %60, !dbg !486

60:                                               ; preds = %57
    #dbg_value(i64 %58, !292, !DIExpression(), !441)
  %61 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %58, !dbg !443
  %62 = load i32, ptr %61, align 4, !dbg !443
  %63 = icmp eq i32 %62, 0, !dbg !487
  br i1 %63, label %66, label %64, !dbg !488

64:                                               ; preds = %60
  %65 = icmp sgt i32 %62, 1, !dbg !489
  br i1 %65, label %75, label %87, !dbg !490

66:                                               ; preds = %60
  %67 = tail call i32 @BtlChar_GetCount() #12, !dbg !491
  %68 = sext i32 %67 to i64, !dbg !492
  %69 = icmp slt i64 %58, %68, !dbg !492
  br i1 %69, label %70, label %87, !dbg !493

70:                                               ; preds = %66
  %71 = trunc i64 %58 to i32, !dbg !494
  %72 = add nsw i32 %71, -2, !dbg !494
  %73 = tail call i32 @Port_FightPad(i32 noundef %72) #12, !dbg !494
  %74 = icmp sgt i32 %73, -1, !dbg !495
  br i1 %74, label %75, label %87, !dbg !496

75:                                               ; preds = %70, %64
    #dbg_value(i64 %58, !109, !DIExpression(), !497)
  %76 = trunc nuw nsw i64 %58 to i32, !dbg !498
  %77 = trunc i64 %58 to i32, !dbg !499
  %78 = add nsw i32 %77, -2, !dbg !499
  %79 = tail call i32 @Port_FightTeam(i32 noundef %78) #12, !dbg !499
    #dbg_value(i32 %79, !110, !DIExpression(), !454)
    #dbg_value(i64 %58, !112, !DIExpression(), !454)
  %80 = tail call i32 @Port_StoryTeam(i32 noundef %76, i32 noundef %79) #12, !dbg !500
    #dbg_value(i32 %0, !109, !DIExpression(), !457)
  br i1 %10, label %83, label %81, !dbg !501

81:                                               ; preds = %75
  %82 = tail call i32 @Port_FightTeam(i32 noundef %11) #12, !dbg !460
  br label %83, !dbg !461

83:                                               ; preds = %75, %81
  %84 = phi i32 [ %82, %81 ], [ %0, %75 ], !dbg !502
    #dbg_value(i32 %84, !110, !DIExpression(), !463)
    #dbg_value(i32 %0, !112, !DIExpression(), !463)
  %85 = tail call i32 @Port_StoryTeam(i32 noundef %0, i32 noundef %84) #12, !dbg !503
  %86 = icmp eq i32 %80, %85, !dbg !504
  br i1 %86, label %94, label %87, !dbg !505

87:                                               ; preds = %64, %66, %57, %70, %83
  %88 = add nuw nsw i64 %58, 1, !dbg !506
    #dbg_value(i64 %88, !341, !DIExpression(), !427)
  %89 = tail call i32 @BtlChar_GetCount() #12, !dbg !434
  %90 = sext i32 %89 to i64, !dbg !507
  %91 = icmp slt i64 %88, %90, !dbg !507
  %92 = icmp samesign ult i64 %58, 15, !dbg !508
  %93 = select i1 %91, i1 %92, i1 false, !dbg !508
  br i1 %93, label %57, label %218, !dbg !509, !llvm.loop !510

94:                                               ; preds = %83
  %95 = trunc nuw nsw i64 %58 to i32, !dbg !513
  br label %96, !dbg !513

96:                                               ; preds = %50, %94, %29
  %97 = phi i32 [ 0, %29 ], [ 1, %50 ], [ %95, %94 ]
    #dbg_value(i32 %97, !340, !DIExpression(), !427)
  %98 = tail call ptr @BtlChar_Get(i32 noundef %97) #12, !dbg !513
  %99 = getelementptr inbounds nuw i8, ptr %98, i64 4, !dbg !514
  %100 = load i32, ptr %99, align 4, !dbg !515
    #dbg_value(i32 %100, !342, !DIExpression(), !427)
  %101 = icmp ugt i32 %100, 3, !dbg !516
  br i1 %101, label %218, label %102, !dbg !518

102:                                              ; preds = %96
  %103 = zext nneg i32 %97 to i64, !dbg !519
  %104 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %103, !dbg !519
  store i32 1, ptr %104, align 4, !dbg !520
  %105 = add nuw nsw i32 %100, 2, !dbg !521
  %106 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %12, !dbg !522
  store i32 %105, ptr %106, align 4, !dbg !523
    #dbg_value(i32 0, !341, !DIExpression(), !427)
  %107 = add nuw nsw i32 %97, 1
  %108 = add nuw nsw i32 %0, 1
    #dbg_value(i64 0, !341, !DIExpression(), !427)
  %109 = load i32, ptr @sControlTarget, align 16, !dbg !524
  %110 = icmp eq i32 %109, %107, !dbg !527
  br i1 %110, label %111, label %112, !dbg !528

111:                                              ; preds = %102
  store i32 %108, ptr @sControlTarget, align 16, !dbg !529
  br label %112, !dbg !530

112:                                              ; preds = %102, %111
    #dbg_value(i64 1, !341, !DIExpression(), !427)
  %113 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 4), align 4, !dbg !524
  %114 = icmp eq i32 %113, %107, !dbg !531
  br i1 %114, label %115, label %116, !dbg !532

115:                                              ; preds = %112
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 4), align 4, !dbg !533
  br label %116, !dbg !530

116:                                              ; preds = %115, %112
    #dbg_value(i64 2, !341, !DIExpression(), !427)
  %117 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 8), align 8, !dbg !524
  %118 = icmp eq i32 %117, %107, !dbg !534
  br i1 %118, label %119, label %120, !dbg !535

119:                                              ; preds = %116
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 8), align 8, !dbg !536
  br label %120, !dbg !530

120:                                              ; preds = %119, %116
    #dbg_value(i64 3, !341, !DIExpression(), !427)
  %121 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 12), align 4, !dbg !524
  %122 = icmp eq i32 %121, %107, !dbg !537
  br i1 %122, label %123, label %124, !dbg !538

123:                                              ; preds = %120
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 12), align 4, !dbg !539
  br label %124, !dbg !530

124:                                              ; preds = %123, %120
    #dbg_value(i64 4, !341, !DIExpression(), !427)
  %125 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 16), align 16, !dbg !524
  %126 = icmp eq i32 %125, %107, !dbg !540
  br i1 %126, label %127, label %128, !dbg !541

127:                                              ; preds = %124
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 16), align 16, !dbg !542
  br label %128, !dbg !530

128:                                              ; preds = %127, %124
    #dbg_value(i64 5, !341, !DIExpression(), !427)
  %129 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 20), align 4, !dbg !524
  %130 = icmp eq i32 %129, %107, !dbg !543
  br i1 %130, label %131, label %132, !dbg !544

131:                                              ; preds = %128
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 20), align 4, !dbg !545
  br label %132, !dbg !530

132:                                              ; preds = %131, %128
    #dbg_value(i64 6, !341, !DIExpression(), !427)
  %133 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 24), align 8, !dbg !524
  %134 = icmp eq i32 %133, %107, !dbg !546
  br i1 %134, label %135, label %136, !dbg !547

135:                                              ; preds = %132
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 24), align 8, !dbg !548
  br label %136, !dbg !530

136:                                              ; preds = %135, %132
    #dbg_value(i64 7, !341, !DIExpression(), !427)
  %137 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 28), align 4, !dbg !524
  %138 = icmp eq i32 %137, %107, !dbg !549
  br i1 %138, label %139, label %140, !dbg !550

139:                                              ; preds = %136
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 28), align 4, !dbg !551
  br label %140, !dbg !530

140:                                              ; preds = %139, %136
    #dbg_value(i64 8, !341, !DIExpression(), !427)
  %141 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 32), align 16, !dbg !524
  %142 = icmp eq i32 %141, %107, !dbg !552
  br i1 %142, label %143, label %144, !dbg !553

143:                                              ; preds = %140
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 32), align 16, !dbg !554
  br label %144, !dbg !530

144:                                              ; preds = %143, %140
    #dbg_value(i64 9, !341, !DIExpression(), !427)
  %145 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 36), align 4, !dbg !524
  %146 = icmp eq i32 %145, %107, !dbg !555
  br i1 %146, label %147, label %148, !dbg !556

147:                                              ; preds = %144
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 36), align 4, !dbg !557
  br label %148, !dbg !530

148:                                              ; preds = %147, %144
    #dbg_value(i64 10, !341, !DIExpression(), !427)
  %149 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 40), align 8, !dbg !524
  %150 = icmp eq i32 %149, %107, !dbg !558
  br i1 %150, label %151, label %152, !dbg !559

151:                                              ; preds = %148
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 40), align 8, !dbg !560
  br label %152, !dbg !530

152:                                              ; preds = %151, %148
    #dbg_value(i64 11, !341, !DIExpression(), !427)
  %153 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 44), align 4, !dbg !524
  %154 = icmp eq i32 %153, %107, !dbg !561
  br i1 %154, label %155, label %156, !dbg !562

155:                                              ; preds = %152
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 44), align 4, !dbg !563
  br label %156, !dbg !530

156:                                              ; preds = %155, %152
    #dbg_value(i64 12, !341, !DIExpression(), !427)
  %157 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 48), align 16, !dbg !524
  %158 = icmp eq i32 %157, %107, !dbg !564
  br i1 %158, label %159, label %160, !dbg !565

159:                                              ; preds = %156
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 48), align 16, !dbg !566
  br label %160, !dbg !530

160:                                              ; preds = %159, %156
    #dbg_value(i64 13, !341, !DIExpression(), !427)
  %161 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 52), align 4, !dbg !524
  %162 = icmp eq i32 %161, %107, !dbg !567
  br i1 %162, label %163, label %164, !dbg !568

163:                                              ; preds = %160
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 52), align 4, !dbg !569
  br label %164, !dbg !530

164:                                              ; preds = %163, %160
    #dbg_value(i64 14, !341, !DIExpression(), !427)
  %165 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 56), align 8, !dbg !524
  %166 = icmp eq i32 %165, %107, !dbg !570
  br i1 %166, label %167, label %168, !dbg !571

167:                                              ; preds = %164
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 56), align 8, !dbg !572
  br label %168, !dbg !530

168:                                              ; preds = %167, %164
    #dbg_value(i64 15, !341, !DIExpression(), !427)
  %169 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 60), align 4, !dbg !524
  %170 = icmp eq i32 %169, %107, !dbg !573
  br i1 %170, label %171, label %172, !dbg !574

171:                                              ; preds = %168
  store i32 %108, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 60), align 4, !dbg !575
  br label %172, !dbg !530

172:                                              ; preds = %171, %168
    #dbg_value(i64 16, !341, !DIExpression(), !427)
  %173 = getelementptr inbounds nuw i32, ptr @sControlTarget, i64 %103, !dbg !576
  store i32 %108, ptr %173, align 4, !dbg !577
  %174 = getelementptr inbounds nuw i32, ptr @sControlTarget, i64 %12, !dbg !578
  store i32 0, ptr %174, align 4, !dbg !579
  %175 = getelementptr inbounds nuw i32, ptr @sPortWatch, i64 %12, !dbg !580
  store i32 -1, ptr %175, align 4, !dbg !581
  %176 = getelementptr inbounds nuw i32, ptr @sPortWatchWait, i64 %12, !dbg !582
  store i32 0, ptr %176, align 4, !dbg !583
  %177 = getelementptr inbounds nuw i32, ptr @sControlNotice, i64 %12, !dbg !584
  store i32 90, ptr %177, align 4, !dbg !585
  %178 = tail call ptr @BtlChar_Get(i32 noundef %97) #12, !dbg !586
    #dbg_value(ptr %178, !587, !DIExpression(), !594)
  %179 = addrspacecast ptr %178 to ptr addrspace(271), !dbg !596
  %180 = load i32, ptr addrspace(271) %179, align 4, !dbg !597
    #dbg_value(i32 %180, !593, !DIExpression(), !594)
  %181 = icmp ugt i32 %180, 15, !dbg !598
  br i1 %181, label %195, label %182, !dbg !600

182:                                              ; preds = %172
  %183 = zext nneg i32 %180 to i64, !dbg !601
  %184 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %183, !dbg !601
  %185 = load i32, ptr %184, align 4, !dbg !601
  %186 = icmp eq i32 %185, 0, !dbg !603
  br i1 %186, label %195, label %187, !dbg !604

187:                                              ; preds = %182
  %188 = icmp eq i32 %185, 1, !dbg !605
  %189 = zext i1 %188 to i32, !dbg !607
  %190 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 4728, !dbg !608
  store i32 %189, ptr addrspace(271) %190, align 4, !dbg !609
  %191 = icmp sgt i32 %185, 1, !dbg !610
  br i1 %191, label %192, label %195, !dbg !612

192:                                              ; preds = %187
  %193 = add nsw i32 %185, -2, !dbg !613
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %179, i32 4, !dbg !614
  store i32 %193, ptr addrspace(271) %194, align 4, !dbg !615
  br label %195, !dbg !614

195:                                              ; preds = %172, %182, %187, %192
  %196 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !616
    #dbg_value(ptr %196, !587, !DIExpression(), !617)
  %197 = addrspacecast ptr %196 to ptr addrspace(271), !dbg !619
  %198 = load i32, ptr addrspace(271) %197, align 4, !dbg !620
    #dbg_value(i32 %198, !593, !DIExpression(), !617)
  %199 = icmp ugt i32 %198, 15, !dbg !621
  br i1 %199, label %213, label %200, !dbg !622

200:                                              ; preds = %195
  %201 = zext nneg i32 %198 to i64, !dbg !623
  %202 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %201, !dbg !623
  %203 = load i32, ptr %202, align 4, !dbg !623
  %204 = icmp eq i32 %203, 0, !dbg !624
  br i1 %204, label %213, label %205, !dbg !625

205:                                              ; preds = %200
  %206 = icmp eq i32 %203, 1, !dbg !626
  %207 = zext i1 %206 to i32, !dbg !627
  %208 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 4728, !dbg !628
  store i32 %207, ptr addrspace(271) %208, align 4, !dbg !629
  %209 = icmp sgt i32 %203, 1, !dbg !630
  br i1 %209, label %210, label %213, !dbg !631

210:                                              ; preds = %205
  %211 = add nsw i32 %203, -2, !dbg !632
  %212 = getelementptr inbounds nuw i8, ptr addrspace(271) %197, i32 4, !dbg !633
  store i32 %211, ptr addrspace(271) %212, align 4, !dbg !634
  br label %213, !dbg !633

213:                                              ; preds = %195, %200, %205, %210
  %214 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !635
  tail call void @BtlInput_Init(ptr noundef %214) #12, !dbg !637
  %215 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !638
  tail call void @BtlAct_ClearQueue(ptr noundef %215) #12, !dbg !639
    #dbg_value(i32 0, !343, !DIExpression(), !640)
  %216 = tail call ptr @BtlChar_Get(i32 noundef %97) #12, !dbg !641
    #dbg_value(ptr addrspace(271) poison, !345, !DIExpression(), !642)
  tail call void @ChrCam_EndCut(ptr noundef %216) #12, !dbg !643
  tail call void @BtlChar_ClearFlag(ptr noundef %216, i32 noundef 204) #12, !dbg !644
  tail call void @BtlChar_ClearFlag(ptr noundef %216, i32 noundef 220) #12, !dbg !645
  tail call void @BtlChar_ClearFlag(ptr noundef %216, i32 noundef 211) #12, !dbg !646
    #dbg_value(i32 1, !343, !DIExpression(), !640)
  %217 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !647
  tail call void @ChrCam_EndCut(ptr noundef %217) #12, !dbg !643
  tail call void @BtlChar_ClearFlag(ptr noundef %217, i32 noundef 204) #12, !dbg !644
  tail call void @BtlChar_ClearFlag(ptr noundef %217, i32 noundef 220) #12, !dbg !645
  tail call void @BtlChar_ClearFlag(ptr noundef %217, i32 noundef 211) #12, !dbg !646
    #dbg_value(i32 2, !343, !DIExpression(), !640)
  tail call void @Port_SpectateLog(i32 noundef %97, i32 noundef %0, i32 noundef 3) #12, !dbg !648
  br label %218, !dbg !649

218:                                              ; preds = %54, %87, %33, %6, %96, %1, %3, %213
  ret void, !dbg !650
}

; Function Attrs: noimplicitfloat
declare !dbg !651 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_TakeoverApply(ptr noundef captures(none) %0) local_unnamed_addr #4 !dbg !588 {
    #dbg_value(ptr %0, !587, !DIExpression(), !655)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !656
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !657
    #dbg_value(i32 %3, !593, !DIExpression(), !655)
  %4 = icmp ugt i32 %3, 15, !dbg !658
  br i1 %4, label %18, label %5, !dbg !659

5:                                                ; preds = %1
  %6 = zext nneg i32 %3 to i64, !dbg !660
  %7 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %6, !dbg !660
  %8 = load i32, ptr %7, align 4, !dbg !660
  %9 = icmp eq i32 %8, 0, !dbg !661
  br i1 %9, label %18, label %10, !dbg !662

10:                                               ; preds = %5
  %11 = icmp eq i32 %8, 1, !dbg !663
  %12 = zext i1 %11 to i32, !dbg !664
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4728, !dbg !665
  store i32 %12, ptr addrspace(271) %13, align 4, !dbg !666
  %14 = icmp sgt i32 %8, 1, !dbg !667
  br i1 %14, label %15, label %18, !dbg !668

15:                                               ; preds = %10
  %16 = add nsw i32 %8, -2, !dbg !669
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 4, !dbg !670
  store i32 %16, ptr addrspace(271) %17, align 4, !dbg !671
  br label %18, !dbg !670

18:                                               ; preds = %5, %15, %10, %1
  ret void, !dbg !672
}

; Function Attrs: noimplicitfloat
declare !dbg !673 dso_local void @BtlInput_Init(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !674 dso_local void @BtlAct_ClearQueue(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !675 dso_local void @ChrCam_EndCut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !678 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !681 dso_local void @Port_SpectateLog(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryR3Pressed() local_unnamed_addr #0 !dbg !684 {
    #dbg_value(i32 0, !686, !DIExpression(), !691)
  %1 = tail call i32 @BtlChar_GetCount() #12, !dbg !692
  %2 = icmp sgt i32 %1, 0, !dbg !693
  br i1 %2, label %3, label %79, !dbg !694

3:                                                ; preds = %0
    #dbg_value(i64 0, !686, !DIExpression(), !691)
    #dbg_value(i64 0, !292, !DIExpression(), !695)
  %4 = load i32, ptr @sControlOwner, align 16, !dbg !697
  %5 = icmp eq i32 %4, 0, !dbg !698
  br i1 %5, label %8, label %6, !dbg !699

6:                                                ; preds = %3
  %7 = icmp sgt i32 %4, 1, !dbg !700
  br i1 %7, label %14, label %23, !dbg !701

8:                                                ; preds = %3
  %9 = tail call i32 @BattleSide_IsCpu(i32 noundef 0) #12, !dbg !702
  %10 = icmp eq i32 %9, 0, !dbg !703
  br i1 %10, label %14, label %11, !dbg !704

11:                                               ; preds = %8
  %12 = tail call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !705
  %13 = icmp eq i32 %12, 0, !dbg !706
  br i1 %13, label %23, label %14, !dbg !707

14:                                               ; preds = %8, %6, %11
  %15 = tail call ptr @BtlChar_Get(i32 noundef 0) #12, !dbg !708
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !709
  %17 = load i32, ptr %16, align 4, !dbg !710
    #dbg_value(i32 %17, !687, !DIExpression(), !711)
  %18 = icmp ult i32 %17, 4, !dbg !712
  br i1 %18, label %19, label %23, !dbg !714

19:                                               ; preds = %14
  %20 = tail call i32 @Port_PadPressed(i32 noundef %17) #12, !dbg !715
  %21 = and i32 %20, 4, !dbg !716
  %22 = icmp eq i32 %21, 0, !dbg !717
  br i1 %22, label %23, label %79, !dbg !718

23:                                               ; preds = %6, %19, %14, %11
    #dbg_value(i64 1, !686, !DIExpression(), !691)
  %24 = tail call i32 @BtlChar_GetCount() #12, !dbg !692
  %25 = icmp sgt i32 %24, 1, !dbg !719
  br i1 %25, label %26, label %79, !dbg !720

26:                                               ; preds = %23
    #dbg_value(i64 1, !686, !DIExpression(), !691)
    #dbg_value(i64 1, !292, !DIExpression(), !695)
  %27 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlOwner, i64 4), align 4, !dbg !697
  %28 = icmp eq i32 %27, 0, !dbg !698
  br i1 %28, label %31, label %29, !dbg !699

29:                                               ; preds = %26
  %30 = icmp sgt i32 %27, 1, !dbg !700
  br i1 %30, label %34, label %43, !dbg !721

31:                                               ; preds = %26
  %32 = tail call i32 @BattleSide_IsCpu(i32 noundef 1) #12, !dbg !702
  %33 = icmp eq i32 %32, 0, !dbg !703
  br i1 %33, label %34, label %43, !dbg !707

34:                                               ; preds = %29, %31
  %35 = tail call ptr @BtlChar_Get(i32 noundef 1) #12, !dbg !708
  %36 = getelementptr inbounds nuw i8, ptr %35, i64 4, !dbg !709
  %37 = load i32, ptr %36, align 4, !dbg !710
    #dbg_value(i32 %37, !687, !DIExpression(), !711)
  %38 = icmp ult i32 %37, 4, !dbg !712
  br i1 %38, label %39, label %43, !dbg !714

39:                                               ; preds = %34
  %40 = tail call i32 @Port_PadPressed(i32 noundef %37) #12, !dbg !715
  %41 = and i32 %40, 4, !dbg !716
  %42 = icmp eq i32 %41, 0, !dbg !717
  br i1 %42, label %43, label %79, !dbg !718

43:                                               ; preds = %29, %39, %34, %31
    #dbg_value(i64 2, !686, !DIExpression(), !691)
  %44 = tail call i32 @BtlChar_GetCount() #12, !dbg !692
  %45 = icmp sgt i32 %44, 2, !dbg !719
  br i1 %45, label %46, label %79, !dbg !720

46:                                               ; preds = %43, %72
  %47 = phi i64 [ %73, %72 ], [ 2, %43 ]
    #dbg_value(i64 %47, !686, !DIExpression(), !691)
    #dbg_value(i64 %47, !292, !DIExpression(), !695)
  %48 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %47, !dbg !697
  %49 = load i32, ptr %48, align 4, !dbg !697
  %50 = icmp eq i32 %49, 0, !dbg !722
  br i1 %50, label %53, label %51, !dbg !723

51:                                               ; preds = %46
  %52 = icmp sgt i32 %49, 1, !dbg !724
  br i1 %52, label %62, label %72, !dbg !725

53:                                               ; preds = %46
  %54 = tail call i32 @BtlChar_GetCount() #12, !dbg !726
  %55 = sext i32 %54 to i64, !dbg !727
  %56 = icmp slt i64 %47, %55, !dbg !727
  br i1 %56, label %57, label %72, !dbg !728

57:                                               ; preds = %53
  %58 = trunc nuw nsw i64 %47 to i32, !dbg !729
  %59 = add nsw i32 %58, -2, !dbg !729
  %60 = tail call i32 @Port_FightPad(i32 noundef %59) #12, !dbg !729
  %61 = icmp sgt i32 %60, -1, !dbg !730
  br i1 %61, label %62, label %72, !dbg !731

62:                                               ; preds = %51, %57
  %63 = trunc nuw nsw i64 %47 to i32, !dbg !708
  %64 = tail call ptr @BtlChar_Get(i32 noundef %63) #12, !dbg !708
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 4, !dbg !709
  %66 = load i32, ptr %65, align 4, !dbg !732
    #dbg_value(i32 %66, !687, !DIExpression(), !711)
  %67 = icmp ult i32 %66, 4, !dbg !733
  br i1 %67, label %68, label %72, !dbg !734

68:                                               ; preds = %62
  %69 = tail call i32 @Port_PadPressed(i32 noundef %66) #12, !dbg !715
  %70 = and i32 %69, 4, !dbg !716
  %71 = icmp eq i32 %70, 0, !dbg !735
  br i1 %71, label %72, label %79, !dbg !736

72:                                               ; preds = %51, %53, %62, %68, %57
  %73 = add nuw nsw i64 %47, 1, !dbg !737
    #dbg_value(i64 %73, !686, !DIExpression(), !691)
  %74 = tail call i32 @BtlChar_GetCount() #12, !dbg !692
  %75 = sext i32 %74 to i64, !dbg !738
  %76 = icmp slt i64 %73, %75, !dbg !738
  %77 = icmp samesign ult i64 %47, 15, !dbg !739
  %78 = select i1 %76, i1 %77, i1 false, !dbg !739
  br i1 %78, label %46, label %79, !dbg !740, !llvm.loop !741

79:                                               ; preds = %68, %72, %19, %23, %39, %43, %0
  %80 = phi i32 [ 0, %0 ], [ 1, %39 ], [ 0, %43 ], [ 1, %19 ], [ 0, %23 ], [ 1, %68 ], [ 0, %72 ], !dbg !691
  ret i32 %80, !dbg !744
}

; Function Attrs: noimplicitfloat
declare !dbg !745 dso_local i32 @Port_PadPressed(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_TargetHuman(i32 noundef %0) local_unnamed_addr #0 !dbg !293 {
    #dbg_value(i32 %0, !292, !DIExpression(), !748)
  %2 = icmp ult i32 %0, 16, !dbg !749
  br i1 %2, label %3, label %20, !dbg !750

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !751
  %5 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %4, !dbg !751
  %6 = load i32, ptr %5, align 4, !dbg !751
  %7 = icmp eq i32 %6, 0, !dbg !752
  br i1 %7, label %10, label %8, !dbg !753

8:                                                ; preds = %3
  %9 = icmp sgt i32 %6, 1, !dbg !754
  br label %29, !dbg !755

10:                                               ; preds = %3
  %11 = icmp samesign ult i32 %0, 2, !dbg !756
  br i1 %11, label %12, label %22, !dbg !756

12:                                               ; preds = %10
  %13 = icmp ne i32 %0, 0, !dbg !757
  %14 = tail call i32 @BattleSide_IsCpu(i32 noundef %0) #12, !dbg !758
  %15 = icmp eq i32 %14, 0, !dbg !759
  %16 = or i1 %13, %15, !dbg !760
  br i1 %16, label %29, label %17, !dbg !760

17:                                               ; preds = %12
  %18 = tail call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !761
  %19 = icmp ne i32 %18, 0, !dbg !762
  br label %29

20:                                               ; preds = %1
  %21 = icmp sgt i32 %0, 1, !dbg !763
  br i1 %21, label %22, label %29, !dbg !764

22:                                               ; preds = %10, %20
  %23 = tail call i32 @BtlChar_GetCount() #12, !dbg !765
  %24 = icmp slt i32 %0, %23, !dbg !766
  br i1 %24, label %25, label %29, !dbg !767

25:                                               ; preds = %22
  %26 = add nsw i32 %0, -2, !dbg !768
  %27 = tail call i32 @Port_FightPad(i32 noundef %26) #12, !dbg !769
  %28 = icmp sgt i32 %27, -1, !dbg !770
  br label %29

29:                                               ; preds = %20, %22, %25, %17, %12, %8
  %30 = phi i1 [ %9, %8 ], [ %19, %17 ], [ %15, %12 ], [ false, %22 ], [ false, %20 ], [ %28, %25 ]
  %31 = zext i1 %30 to i32, !dbg !748
  ret i32 %31, !dbg !771
}

; Function Attrs: noimplicitfloat
declare !dbg !772 dso_local i32 @BattleSide_IsCpu(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !773 dso_local i32 @Port_TargetTestFlick(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !774 dso_local i32 @Port_FightPad(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 -1, 307) i32 @Port_ModClashActionForPad(i32 noundef %0) local_unnamed_addr #0 !dbg !775 {
  %2 = alloca i32, align 4, !DIAssignID !785
    #dbg_assign(i1 poison, !782, !DIExpression(), !785, ptr %2, !DIExpression(), !786)
  %3 = alloca i32, align 4, !DIAssignID !787
    #dbg_assign(i1 poison, !783, !DIExpression(), !787, ptr %3, !DIExpression(), !786)
    #dbg_value(i32 %0, !777, !DIExpression(), !788)
  %4 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !789
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !791
  %6 = icmp ugt i32 %0, 3
  %7 = or i1 %6, %5, !dbg !792
  br i1 %7, label %110, label %8, !dbg !792

8:                                                ; preds = %1
    #dbg_value(i32 0, !778, !DIExpression(), !788)
  %9 = tail call i32 @BtlChar_GetCount() #12, !dbg !793
  %10 = icmp sgt i32 %9, 0, !dbg !794
  br i1 %10, label %11, label %110, !dbg !795

11:                                               ; preds = %8
    #dbg_value(i64 0, !778, !DIExpression(), !788)
  %12 = tail call ptr @BtlChar_Get(i32 noundef 0) #12, !dbg !796
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !797
    #dbg_value(ptr addrspace(271) %13, !779, !DIExpression(), !786)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !798
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !798
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !799
  br i1 %14, label %38, label %15, !dbg !801

15:                                               ; preds = %11
    #dbg_value(i64 0, !292, !DIExpression(), !802)
  %16 = load i32, ptr @sControlOwner, align 16, !dbg !804
  %17 = icmp eq i32 %16, 0, !dbg !805
  br i1 %17, label %20, label %18, !dbg !806

18:                                               ; preds = %15
  %19 = icmp sgt i32 %16, 1, !dbg !807
  br i1 %19, label %26, label %38, !dbg !808

20:                                               ; preds = %15
  %21 = tail call i32 @BattleSide_IsCpu(i32 noundef 0) #12, !dbg !809
  %22 = icmp eq i32 %21, 0, !dbg !810
  br i1 %22, label %26, label %23, !dbg !811

23:                                               ; preds = %20
  %24 = tail call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !812
  %25 = icmp eq i32 %24, 0, !dbg !813
  br i1 %25, label %38, label %26, !dbg !814

26:                                               ; preds = %20, %18, %23
  %27 = tail call i32 @BtlAct_GetCurrent(ptr noundef %12) #12, !dbg !815
    #dbg_value(i32 %27, !784, !DIExpression(), !786)
  switch i32 %27, label %38 [
    i32 306, label %28
    i32 305, label %28
    i32 304, label %28
    i32 250, label %28
  ], !dbg !816

28:                                               ; preds = %26, %26, %26, %26
  %29 = call i32 @Port_FusionControlPads(i32 noundef 0, ptr noundef nonnull %2, ptr noundef nonnull %3) #12, !dbg !818
  %30 = icmp eq i32 %29, 0, !dbg !820
  br i1 %30, label %34, label %31, !dbg !821

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !822
  %33 = icmp eq i32 %32, %0, !dbg !825
  br i1 %33, label %103, label %38, !dbg !826

34:                                               ; preds = %28
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4, !dbg !827
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !827
  %37 = icmp eq i32 %36, %0, !dbg !829
  br i1 %37, label %103, label %38, !dbg !830

38:                                               ; preds = %18, %34, %31, %26, %23, %11
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !831
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !831
    #dbg_value(i64 1, !778, !DIExpression(), !788)
  %39 = call i32 @BtlChar_GetCount() #12, !dbg !793
  %40 = icmp sgt i32 %39, 1, !dbg !832
  br i1 %40, label %41, label %110, !dbg !833

41:                                               ; preds = %38
    #dbg_value(i64 1, !778, !DIExpression(), !788)
  %42 = call ptr @BtlChar_Get(i32 noundef 1) #12, !dbg !834
  %43 = addrspacecast ptr %42 to ptr addrspace(271), !dbg !835
    #dbg_value(ptr addrspace(271) %43, !779, !DIExpression(), !786)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !798
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !798
  %44 = icmp eq ptr addrspace(271) %43, null, !dbg !836
  br i1 %44, label %65, label %45, !dbg !837

45:                                               ; preds = %41
    #dbg_value(i64 1, !292, !DIExpression(), !802)
  %46 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlOwner, i64 4), align 4, !dbg !804
  %47 = icmp eq i32 %46, 0, !dbg !838
  br i1 %47, label %50, label %48, !dbg !839

48:                                               ; preds = %45
  %49 = icmp sgt i32 %46, 1, !dbg !840
  br i1 %49, label %53, label %65, !dbg !841

50:                                               ; preds = %45
  %51 = call i32 @BattleSide_IsCpu(i32 noundef 1) #12, !dbg !809
  %52 = icmp eq i32 %51, 0, !dbg !842
  br i1 %52, label %53, label %65, !dbg !843

53:                                               ; preds = %50, %48
  %54 = call i32 @BtlAct_GetCurrent(ptr noundef %42) #12, !dbg !844
    #dbg_value(i32 %54, !784, !DIExpression(), !786)
  switch i32 %54, label %65 [
    i32 306, label %55
    i32 305, label %55
    i32 304, label %55
    i32 250, label %55
  ], !dbg !845

55:                                               ; preds = %53, %53, %53, %53
  %56 = call i32 @Port_FusionControlPads(i32 noundef 1, ptr noundef nonnull %2, ptr noundef nonnull %3) #12, !dbg !818
  %57 = icmp eq i32 %56, 0, !dbg !846
  br i1 %57, label %61, label %58, !dbg !847

58:                                               ; preds = %55
  %59 = load i32, ptr %3, align 4, !dbg !822
  %60 = icmp eq i32 %59, %0, !dbg !848
  br i1 %60, label %103, label %65, !dbg !849

61:                                               ; preds = %55
  %62 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 4, !dbg !827
  %63 = load i32, ptr addrspace(271) %62, align 4, !dbg !827
  %64 = icmp eq i32 %63, %0, !dbg !850
  br i1 %64, label %103, label %65, !dbg !851

65:                                               ; preds = %61, %58, %53, %50, %48, %41
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !831
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !831
    #dbg_value(i64 2, !778, !DIExpression(), !788)
  %66 = call i32 @BtlChar_GetCount() #12, !dbg !793
  %67 = icmp sgt i32 %66, 2, !dbg !852
  br i1 %67, label %68, label %110, !dbg !853

68:                                               ; preds = %65, %105
  %69 = phi i64 [ %106, %105 ], [ 2, %65 ]
    #dbg_value(i64 %69, !778, !DIExpression(), !788)
  %70 = trunc nuw nsw i64 %69 to i32, !dbg !854
  %71 = call ptr @BtlChar_Get(i32 noundef %70) #12, !dbg !854
  %72 = addrspacecast ptr %71 to ptr addrspace(271), !dbg !855
    #dbg_value(ptr addrspace(271) %72, !779, !DIExpression(), !786)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !798
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !798
  %73 = icmp eq ptr addrspace(271) %72, null, !dbg !856
  br i1 %73, label %105, label %74, !dbg !857

74:                                               ; preds = %68
    #dbg_value(i64 %69, !292, !DIExpression(), !802)
  %75 = icmp samesign ult i64 %69, 16, !dbg !858
  br i1 %75, label %76, label %82, !dbg !859

76:                                               ; preds = %74
  %77 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %69, !dbg !804
  %78 = load i32, ptr %77, align 4, !dbg !804
  %79 = icmp eq i32 %78, 0, !dbg !860
  br i1 %79, label %82, label %80, !dbg !861

80:                                               ; preds = %76
  %81 = icmp sgt i32 %78, 1, !dbg !862
  br i1 %81, label %91, label %105, !dbg !863

82:                                               ; preds = %76, %74
  %83 = call i32 @BtlChar_GetCount() #12, !dbg !864
  %84 = sext i32 %83 to i64, !dbg !865
  %85 = icmp slt i64 %69, %84, !dbg !865
  br i1 %85, label %86, label %105, !dbg !866

86:                                               ; preds = %82
  %87 = trunc i64 %69 to i32, !dbg !867
  %88 = add nsw i32 %87, -2, !dbg !867
  %89 = call i32 @Port_FightPad(i32 noundef %88) #12, !dbg !867
  %90 = icmp sgt i32 %89, -1, !dbg !868
  br i1 %90, label %91, label %105, !dbg !869

91:                                               ; preds = %80, %86
  %92 = call i32 @BtlAct_GetCurrent(ptr noundef %71) #12, !dbg !870
    #dbg_value(i32 %92, !784, !DIExpression(), !786)
  switch i32 %92, label %105 [
    i32 306, label %93
    i32 305, label %93
    i32 304, label %93
    i32 250, label %93
  ], !dbg !871

93:                                               ; preds = %91, %91, %91, %91
  %94 = call i32 @Port_FusionControlPads(i32 noundef %70, ptr noundef nonnull %2, ptr noundef nonnull %3) #12, !dbg !818
  %95 = icmp eq i32 %94, 0, !dbg !872
  br i1 %95, label %99, label %96, !dbg !873

96:                                               ; preds = %93
  %97 = load i32, ptr %3, align 4, !dbg !822
  %98 = icmp eq i32 %97, %0, !dbg !874
  br i1 %98, label %103, label %105, !dbg !875

99:                                               ; preds = %93
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %72, i32 4, !dbg !827
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !827
  %102 = icmp eq i32 %101, %0, !dbg !876
  br i1 %102, label %103, label %105, !dbg !877

103:                                              ; preds = %58, %61, %99, %96, %34, %31
  %104 = phi i32 [ %27, %31 ], [ %27, %34 ], [ %54, %58 ], [ %54, %61 ], [ %92, %99 ], [ %92, %96 ], !dbg !870
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !831
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !831
  br label %110

105:                                              ; preds = %80, %96, %99, %82, %91, %68, %86
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !831
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !831
  %106 = add nuw nsw i64 %69, 1, !dbg !878
    #dbg_value(i64 %106, !778, !DIExpression(), !788)
  %107 = call i32 @BtlChar_GetCount() #12, !dbg !793
  %108 = sext i32 %107 to i64, !dbg !879
  %109 = icmp slt i64 %106, %108, !dbg !879
  br i1 %109, label %68, label %110, !dbg !880, !llvm.loop !881

110:                                              ; preds = %65, %105, %38, %8, %103, %1
  %111 = phi i32 [ -1, %1 ], [ %104, %103 ], [ -1, %8 ], [ -1, %38 ], [ -1, %105 ], [ -1, %65 ], !dbg !788
  ret i32 %111, !dbg !884
}

; Function Attrs: noimplicitfloat
declare !dbg !885 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !888 dso_local i32 @Port_FusionControlPads(...) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_TargetLocked(i32 noundef %0) local_unnamed_addr #5 !dbg !889 {
    #dbg_value(i32 %0, !891, !DIExpression(), !892)
  %2 = icmp ult i32 %0, 16, !dbg !893
  br i1 %2, label %3, label %9, !dbg !894

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !895
  %5 = getelementptr inbounds nuw i32, ptr @sPortLock, i64 %4, !dbg !895
  %6 = load i32, ptr %5, align 4, !dbg !895
  %7 = icmp ne i32 %6, 0, !dbg !896
  %8 = zext i1 %7 to i32, !dbg !897
  br label %9

9:                                                ; preds = %3, %1
  %10 = phi i32 [ 0, %1 ], [ %8, %3 ], !dbg !892
  ret i32 %10, !dbg !898
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_CamTarget(i32 noundef %0) local_unnamed_addr #0 !dbg !899 {
    #dbg_value(i32 %0, !901, !DIExpression(), !902)
  %2 = tail call i32 @BtlChar_GetCount() #12, !dbg !903
  %3 = icmp slt i32 %2, 3, !dbg !905
  br i1 %3, label %74, label %4, !dbg !906

4:                                                ; preds = %1
    #dbg_value(i32 %0, !292, !DIExpression(), !907)
  %5 = icmp ult i32 %0, 16, !dbg !909
  br i1 %5, label %6, label %23, !dbg !910

6:                                                ; preds = %4
  %7 = zext nneg i32 %0 to i64, !dbg !911
  %8 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %7, !dbg !911
  %9 = load i32, ptr %8, align 4, !dbg !911
  %10 = icmp eq i32 %9, 0, !dbg !912
  br i1 %10, label %13, label %11, !dbg !913

11:                                               ; preds = %6
  %12 = icmp sgt i32 %9, 1, !dbg !914
  br i1 %12, label %33, label %74, !dbg !915

13:                                               ; preds = %6
  %14 = icmp samesign ult i32 %0, 2, !dbg !916
  br i1 %14, label %15, label %25, !dbg !916

15:                                               ; preds = %13
  %16 = icmp ne i32 %0, 0, !dbg !917
  %17 = tail call i32 @BattleSide_IsCpu(i32 noundef %0) #12, !dbg !918
  %18 = icmp eq i32 %17, 0, !dbg !919
  %19 = or i1 %16, %18, !dbg !920
  br i1 %19, label %32, label %20, !dbg !920

20:                                               ; preds = %15
  %21 = tail call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !921
  %22 = icmp eq i32 %21, 0, !dbg !922
  br i1 %22, label %74, label %33, !dbg !923

23:                                               ; preds = %4
  %24 = icmp sgt i32 %0, 1, !dbg !924
  br i1 %24, label %25, label %74, !dbg !925

25:                                               ; preds = %23, %13
  %26 = tail call i32 @BtlChar_GetCount() #12, !dbg !926
  %27 = icmp slt i32 %0, %26, !dbg !927
  br i1 %27, label %28, label %74, !dbg !928

28:                                               ; preds = %25
  %29 = add nsw i32 %0, -2, !dbg !929
  %30 = tail call i32 @Port_FightPad(i32 noundef %29) #12, !dbg !930
  %31 = icmp sgt i32 %30, -1, !dbg !931
  br i1 %31, label %33, label %74, !dbg !932

32:                                               ; preds = %15
  br i1 %18, label %33, label %74, !dbg !933

33:                                               ; preds = %20, %28, %11, %32
    #dbg_value(i32 %0, !934, !DIExpression(), !938)
  %34 = zext nneg i32 %0 to i64, !dbg !940
  %35 = getelementptr inbounds nuw i32, ptr @sPortLock, i64 %34, !dbg !940
  %36 = load i32, ptr %35, align 4, !dbg !940
  %37 = add nsw i32 %36, -1, !dbg !941
    #dbg_value(i32 %37, !937, !DIExpression(), !938)
  %38 = icmp sgt i32 %36, 0, !dbg !942
  br i1 %38, label %39, label %74, !dbg !943

39:                                               ; preds = %33
  %40 = tail call i32 @BtlChar_GetCount() #12, !dbg !944
  %41 = icmp sgt i32 %36, %40, !dbg !945
  br i1 %41, label %74, label %42, !dbg !946

42:                                               ; preds = %39
  %43 = tail call i32 @Port_IsEnemy(i32 noundef %0, i32 noundef %37) #13, !dbg !947
  %44 = icmp eq i32 %43, 0, !dbg !948
  br i1 %44, label %74, label %45, !dbg !949

45:                                               ; preds = %42
  %46 = tail call ptr @BtlChar_Get(i32 noundef %37) #12, !dbg !950
  %47 = tail call i32 @BtlChar_IsDead(ptr noundef %46) #12, !dbg !951
  %48 = icmp eq i32 %47, 0, !dbg !952
  br i1 %48, label %49, label %74, !dbg !953

49:                                               ; preds = %45
    #dbg_value(i32 %0, !204, !DIExpression(), !954)
  %50 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !956
  %51 = tail call i32 @BtlAct_GetCurrent(ptr noundef %50) #12, !dbg !957
    #dbg_value(i32 %51, !207, !DIExpression(), !954)
  %52 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %34, !dbg !958
  %53 = load i32, ptr %52, align 4, !dbg !959
    #dbg_value(i32 %53, !208, !DIExpression(), !954)
  %54 = tail call i32 @Port_SequencePartner(i32 noundef %0) #12, !dbg !960
  %55 = icmp sgt i32 %54, -1, !dbg !961
  br i1 %55, label %74, label %56, !dbg !962

56:                                               ; preds = %49
  %57 = add i32 %51, -301, !dbg !963
  %58 = icmp ult i32 %57, 3, !dbg !963
  %59 = icmp sgt i32 %51, 306
  %60 = or i1 %59, %58, !dbg !963
  br i1 %60, label %61, label %66, !dbg !963

61:                                               ; preds = %56
  %62 = tail call i32 @BtlChar_GetCount() #12, !dbg !964
  %63 = icmp uge i32 %53, %62, !dbg !965
  %64 = icmp eq i32 %53, %0, !dbg !966
  %65 = or i1 %64, %63, !dbg !967
  br i1 %65, label %66, label %74, !dbg !968

66:                                               ; preds = %56, %61
  %67 = tail call i32 @Port_ClashPartner(i32 noundef %0) #12, !dbg !969
  %68 = icmp sgt i32 %67, -1, !dbg !970
  br i1 %68, label %74, label %69, !dbg !971

69:                                               ; preds = %66
  %70 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !972
  %71 = tail call i32 @BtlAct_GetCurrent(ptr noundef %70) #12, !dbg !973
  %72 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %71) #12, !dbg !974
  %73 = icmp eq i32 %72, 0, !dbg !975
  br i1 %73, label %78, label %74, !dbg !976

74:                                               ; preds = %20, %28, %11, %49, %33, %39, %42, %23, %25, %69, %66, %61, %45, %32, %1
  %75 = sext i32 %0 to i64, !dbg !977
  %76 = getelementptr inbounds i32, ptr @gPortTarget, i64 %75, !dbg !977
  %77 = load i32, ptr %76, align 4, !dbg !979
  br label %81, !dbg !980

78:                                               ; preds = %69
  %79 = load i32, ptr %35, align 4, !dbg !981
  %80 = add nsw i32 %79, -1, !dbg !982
  br label %81, !dbg !983

81:                                               ; preds = %78, %74
  %82 = phi i32 [ %77, %74 ], [ %80, %78 ], !dbg !902
  ret i32 %82, !dbg !984
}

; Function Attrs: noimplicitfloat
declare !dbg !985 dso_local i32 @BtlAct_IsTechniqueId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_TargetMark(i32 noundef %0, ptr noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #0 !dbg !986 {
    #dbg_value(i32 %0, !992, !DIExpression(), !1000)
    #dbg_value(ptr %1, !993, !DIExpression(), !1000)
    #dbg_value(ptr %2, !994, !DIExpression(), !1000)
    #dbg_value(ptr %3, !995, !DIExpression(), !1000)
  %5 = tail call i32 @Port_CamTarget(i32 noundef %0) #13, !dbg !1001
    #dbg_value(i32 %5, !996, !DIExpression(), !1000)
  %6 = tail call i32 @BtlChar_GetCount() #12, !dbg !1002
  %7 = icmp slt i32 %6, 3, !dbg !1004
  br i1 %7, label %65, label %8, !dbg !1005

8:                                                ; preds = %4
    #dbg_value(i32 %0, !292, !DIExpression(), !1006)
  %9 = icmp ult i32 %0, 16, !dbg !1008
  br i1 %9, label %10, label %27, !dbg !1009

10:                                               ; preds = %8
  %11 = zext nneg i32 %0 to i64, !dbg !1010
  %12 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %11, !dbg !1010
  %13 = load i32, ptr %12, align 4, !dbg !1010
  %14 = icmp eq i32 %13, 0, !dbg !1011
  br i1 %14, label %17, label %15, !dbg !1012

15:                                               ; preds = %10
  %16 = icmp sgt i32 %13, 1, !dbg !1013
  br i1 %16, label %37, label %65, !dbg !1014

17:                                               ; preds = %10
  %18 = icmp samesign ult i32 %0, 2, !dbg !1015
  br i1 %18, label %19, label %29, !dbg !1015

19:                                               ; preds = %17
  %20 = icmp ne i32 %0, 0, !dbg !1016
  %21 = tail call i32 @BattleSide_IsCpu(i32 noundef %0) #12, !dbg !1017
  %22 = icmp eq i32 %21, 0, !dbg !1018
  %23 = or i1 %20, %22, !dbg !1019
  br i1 %23, label %36, label %24, !dbg !1019

24:                                               ; preds = %19
  %25 = tail call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !1020
  %26 = icmp eq i32 %25, 0, !dbg !1021
  br i1 %26, label %65, label %37, !dbg !1022

27:                                               ; preds = %8
  %28 = icmp sgt i32 %0, 1, !dbg !1023
  br i1 %28, label %29, label %65, !dbg !1024

29:                                               ; preds = %27, %17
  %30 = tail call i32 @BtlChar_GetCount() #12, !dbg !1025
  %31 = icmp slt i32 %0, %30, !dbg !1026
  br i1 %31, label %32, label %65, !dbg !1027

32:                                               ; preds = %29
  %33 = add nsw i32 %0, -2, !dbg !1028
  %34 = tail call i32 @Port_FightPad(i32 noundef %33) #12, !dbg !1029
  %35 = icmp sgt i32 %34, -1, !dbg !1030
  br i1 %35, label %37, label %65, !dbg !1031

36:                                               ; preds = %19
  br i1 %22, label %37, label %65, !dbg !1032

37:                                               ; preds = %24, %32, %15, %36
  %38 = tail call i32 @BtlChar_GetCount() #12, !dbg !1033
  %39 = icmp ult i32 %5, %38, !dbg !1034
  br i1 %39, label %40, label %65, !dbg !1035

40:                                               ; preds = %37
  %41 = tail call i32 @Port_IsEnemy(i32 noundef %0, i32 noundef %5) #13, !dbg !1036
  %42 = icmp eq i32 %41, 0, !dbg !1037
  br i1 %42, label %65, label %43, !dbg !1038

43:                                               ; preds = %40
  %44 = tail call ptr @BtlChar_Get(i32 noundef %5) #12, !dbg !1039
  %45 = tail call i32 @BtlChar_IsDead(ptr noundef %44) #12, !dbg !1040
  %46 = icmp eq i32 %45, 0, !dbg !1041
  br i1 %46, label %47, label %65, !dbg !1042

47:                                               ; preds = %43
    #dbg_value(ptr %1, !997, !DIExpression(), !1043)
  %48 = tail call ptr @BtlChar_Get(i32 noundef %5) #12, !dbg !1044
  %49 = getelementptr inbounds nuw i8, ptr %48, i64 12, !dbg !1045
  %50 = load i32, ptr %49, align 4, !dbg !1046
    #dbg_value(i32 %50, !999, !DIExpression(), !1043)
  tail call void @BtlCharApi_GetNodePos(i32 noundef %50, i32 noundef 48, ptr noundef %1) #12, !dbg !1047
  %51 = tail call ptr @BtlChar_Get(i32 noundef %5) #12, !dbg !1048
  %52 = tail call ptr @BtlChar_GetPos(ptr noundef %51) #12, !dbg !1049
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %2, ptr noundef nonnull align 4 dereferenceable(16) %52, i64 16, i1 false), !dbg !1050
  %53 = zext nneg i32 %0 to i64, !dbg !1051
  %54 = getelementptr inbounds nuw i32, ptr @sPortLock, i64 %53, !dbg !1051
  %55 = load i32, ptr %54, align 4, !dbg !1051
  %56 = add nuw nsw i32 %5, 1, !dbg !1052
  %57 = icmp eq i32 %55, %56, !dbg !1053
  br i1 %57, label %58, label %63, !dbg !1054

58:                                               ; preds = %47
  %59 = getelementptr inbounds nuw i32, ptr @sPortLockAuto, i64 %53, !dbg !1055
  %60 = load i32, ptr %59, align 4, !dbg !1055
  %61 = icmp eq i32 %60, 0, !dbg !1056
  %62 = zext i1 %61 to i32, !dbg !1057
  br label %63

63:                                               ; preds = %58, %47
  %64 = phi i32 [ 0, %47 ], [ %62, %58 ], !dbg !1000
  store i32 %64, ptr %3, align 4, !dbg !1058
  br label %65, !dbg !1059

65:                                               ; preds = %24, %32, %15, %27, %29, %4, %36, %37, %40, %43, %63
  %66 = phi i32 [ 1, %63 ], [ 0, %43 ], [ 0, %40 ], [ 0, %37 ], [ 0, %36 ], [ 0, %4 ], [ 0, %29 ], [ 0, %27 ], [ 0, %15 ], [ 0, %32 ], [ 0, %24 ], !dbg !1000
  ret i32 %66, !dbg !1060
}

; Function Attrs: noimplicitfloat
declare !dbg !1061 dso_local i32 @BtlChar_IsDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1062 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1065 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: nofree noimplicitfloat norecurse nosync nounwind memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_TargetReset() local_unnamed_addr #3 !dbg !1086 {
    #dbg_value(i32 0, !1088, !DIExpression(), !1089)
  br label %1, !dbg !1090

1:                                                ; preds = %0, %1
  %2 = phi i64 [ 0, %0 ], [ %11, %1 ]
    #dbg_value(i64 %2, !1088, !DIExpression(), !1089)
  %3 = icmp eq i64 %2, 0, !dbg !1091
  %4 = zext i1 %3 to i32, !dbg !1094
  %5 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %2, !dbg !1095
  store i32 %4, ptr %5, align 4, !dbg !1096
  %6 = getelementptr inbounds nuw i32, ptr @sPortWatch, i64 %2, !dbg !1097
  store i32 -1, ptr %6, align 4, !dbg !1098
  %7 = getelementptr inbounds nuw i32, ptr @sPortWatchWait, i64 %2, !dbg !1099
  store i32 0, ptr %7, align 4, !dbg !1100
  %8 = getelementptr inbounds nuw i32, ptr @sPortTargetHold, i64 %2, !dbg !1101
  store i32 0, ptr %8, align 4, !dbg !1102
  %9 = getelementptr inbounds nuw i32, ptr @sPortLock, i64 %2, !dbg !1103
  store i32 0, ptr %9, align 4, !dbg !1104
  %10 = getelementptr inbounds nuw i32, ptr @sPortLockAuto, i64 %2, !dbg !1105
  store i32 0, ptr %10, align 4, !dbg !1106
  %11 = add nuw nsw i64 %2, 1, !dbg !1107
    #dbg_value(i64 %11, !1088, !DIExpression(), !1089)
  %12 = icmp eq i64 %11, 16, !dbg !1108
  br i1 %12, label %13, label %1, !dbg !1109, !llvm.loop !1110

13:                                               ; preds = %1
  store i32 -1, ptr @gPortCamOf, align 4, !dbg !1113
  ret void, !dbg !1114
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 3) i32 @Port_TakeoverHud(i32 noundef %0) local_unnamed_addr #0 !dbg !1115 {
    #dbg_value(i32 %0, !1117, !DIExpression(), !1119)
  %2 = tail call i32 @Port_NetActive() #12, !dbg !1120
  %3 = icmp eq i32 %2, 0, !dbg !1122
  br i1 %3, label %4, label %39, !dbg !1123

4:                                                ; preds = %1
  %5 = tail call i32 @BattleReplay_IsActive() #12, !dbg !1124
  %6 = icmp eq i32 %5, 0, !dbg !1125
  br i1 %6, label %7, label %39, !dbg !1126

7:                                                ; preds = %4
  %8 = icmp ult i32 %0, 16, !dbg !1127
  br i1 %8, label %9, label %17, !dbg !1129

9:                                                ; preds = %7
  %10 = zext nneg i32 %0 to i64, !dbg !1130
  %11 = getelementptr inbounds nuw i32, ptr @sControlNotice, i64 %10, !dbg !1130
  %12 = load i32, ptr %11, align 4, !dbg !1130
  %13 = icmp sgt i32 %12, 0, !dbg !1131
  br i1 %13, label %14, label %17, !dbg !1132

14:                                               ; preds = %9
  %15 = tail call i32 @Port_Setting(ptr noundef nonnull @.str, i32 noundef 1) #12, !dbg !1133
  %16 = icmp eq i32 %15, 0, !dbg !1134
  br i1 %16, label %17, label %39, !dbg !1135

17:                                               ; preds = %14, %9, %7
  %18 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.1, i32 noundef 1) #12, !dbg !1136
  %19 = icmp eq i32 %18, 0, !dbg !1138
  br i1 %19, label %39, label %20, !dbg !1139

20:                                               ; preds = %17
    #dbg_value(i32 0, !1118, !DIExpression(), !1119)
  %21 = tail call i32 @BtlChar_GetCount() #12, !dbg !1140
  %22 = icmp sgt i32 %21, 0, !dbg !1142
  br i1 %22, label %23, label %39, !dbg !1143

23:                                               ; preds = %20, %32
  %24 = phi i64 [ %33, %32 ], [ 0, %20 ]
    #dbg_value(i64 %24, !1118, !DIExpression(), !1119)
  %25 = getelementptr inbounds nuw i32, ptr @sPortWatch, i64 %24, !dbg !1144
  %26 = load i32, ptr %25, align 4, !dbg !1144
  %27 = icmp eq i32 %26, %0, !dbg !1146
  br i1 %27, label %28, label %32, !dbg !1147

28:                                               ; preds = %23
  %29 = trunc nuw nsw i64 %24 to i32, !dbg !1148
  %30 = tail call fastcc i32 @Port_TakeoverCandidate(i32 noundef %29) #13, !dbg !1148
  %31 = icmp eq i32 %30, %0, !dbg !1149
  br i1 %31, label %39, label %32, !dbg !1150

32:                                               ; preds = %23, %28
  %33 = add nuw nsw i64 %24, 1, !dbg !1151
    #dbg_value(i64 %33, !1118, !DIExpression(), !1119)
  %34 = tail call i32 @BtlChar_GetCount() #12, !dbg !1140
  %35 = sext i32 %34 to i64, !dbg !1152
  %36 = icmp slt i64 %33, %35, !dbg !1152
  %37 = icmp samesign ult i64 %24, 15, !dbg !1153
  %38 = select i1 %36, i1 %37, i1 false, !dbg !1153
  br i1 %38, label %23, label %39, !dbg !1154, !llvm.loop !1155

39:                                               ; preds = %28, %32, %20, %17, %14, %1, %4
  %40 = phi i32 [ 2, %14 ], [ 0, %1 ], [ 0, %17 ], [ 0, %4 ], [ 0, %20 ], [ 1, %28 ], [ 0, %32 ], !dbg !1119
  ret i32 %40, !dbg !1158
}

; Function Attrs: noimplicitfloat
declare !dbg !1159 dso_local i32 @Port_NetActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1160 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1161 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 -1, 2147483647) i32 @Port_TakeoverCandidate(i32 noundef range(i32 -2147483648, 16) %0) unnamed_addr #0 !dbg !1166 {
    #dbg_value(i32 %0, !1168, !DIExpression(), !1171)
  %2 = tail call i32 @Port_NetActive() #12, !dbg !1172
  %3 = icmp eq i32 %2, 0, !dbg !1174
  br i1 %3, label %4, label %75, !dbg !1175

4:                                                ; preds = %1
  %5 = tail call i32 @BattleReplay_IsActive() #12, !dbg !1176
  %6 = icmp eq i32 %5, 0, !dbg !1177
  br i1 %6, label %7, label %75, !dbg !1178

7:                                                ; preds = %4
  %8 = tail call i32 @BtlSeq_GetState() #12, !dbg !1179
  %9 = icmp eq i32 %8, 3, !dbg !1180
  br i1 %9, label %10, label %75, !dbg !1181

10:                                               ; preds = %7
  %11 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.2, i32 noundef 1) #12, !dbg !1182
  %12 = icmp eq i32 %11, 0, !dbg !1183
  %13 = icmp ugt i32 %0, 15
  %14 = or i1 %13, %12, !dbg !1184
  br i1 %14, label %75, label %15, !dbg !1184

15:                                               ; preds = %10
    #dbg_value(i32 %0, !292, !DIExpression(), !1185)
  %16 = zext nneg i32 %0 to i64, !dbg !1187
  %17 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %16, !dbg !1187
  %18 = load i32, ptr %17, align 4, !dbg !1187
  %19 = icmp eq i32 %18, 0, !dbg !1188
  br i1 %19, label %22, label %20, !dbg !1189

20:                                               ; preds = %15
  %21 = icmp sgt i32 %18, 1, !dbg !1190
  br i1 %21, label %40, label %75, !dbg !1191

22:                                               ; preds = %15
  %23 = icmp samesign ult i32 %0, 2, !dbg !1192
  br i1 %23, label %24, label %32, !dbg !1192

24:                                               ; preds = %22
  %25 = icmp ne i32 %0, 0, !dbg !1193
  %26 = tail call i32 @BattleSide_IsCpu(i32 noundef %0) #12, !dbg !1194
  %27 = icmp eq i32 %26, 0, !dbg !1195
  %28 = or i1 %25, %27, !dbg !1196
  br i1 %28, label %39, label %29, !dbg !1196

29:                                               ; preds = %24
  %30 = tail call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !1197
  %31 = icmp eq i32 %30, 0, !dbg !1198
  br i1 %31, label %75, label %40, !dbg !1199

32:                                               ; preds = %22
  %33 = tail call i32 @BtlChar_GetCount() #12, !dbg !1200
  %34 = icmp slt i32 %0, %33, !dbg !1201
  br i1 %34, label %35, label %75, !dbg !1202

35:                                               ; preds = %32
  %36 = add nsw i32 %0, -2, !dbg !1203
  %37 = tail call i32 @Port_FightPad(i32 noundef %36) #12, !dbg !1204
  %38 = icmp sgt i32 %37, -1, !dbg !1205
  br i1 %38, label %40, label %75, !dbg !1206

39:                                               ; preds = %24
  br i1 %27, label %40, label %75, !dbg !1207

40:                                               ; preds = %29, %35, %20, %39
  %41 = tail call ptr @BtlChar_Get(i32 noundef %0) #12, !dbg !1208
  %42 = tail call i32 @BtlChar_IsDead(ptr noundef %41) #12, !dbg !1209
  %43 = icmp eq i32 %42, 0, !dbg !1210
  br i1 %43, label %75, label %44, !dbg !1211

44:                                               ; preds = %40
  %45 = getelementptr inbounds nuw i32, ptr @sPortWatch, i64 %16, !dbg !1212
  %46 = load i32, ptr %45, align 4, !dbg !1213
    #dbg_value(i32 %46, !1169, !DIExpression(), !1171)
  %47 = icmp slt i32 %46, 0, !dbg !1214
  br i1 %47, label %75, label %48, !dbg !1216

48:                                               ; preds = %44
  %49 = tail call i32 @BtlChar_GetCount() #12, !dbg !1217
  %50 = icmp slt i32 %46, %49, !dbg !1218
  br i1 %50, label %51, label %75, !dbg !1219

51:                                               ; preds = %48
  %52 = tail call i32 @Port_TargetHuman(i32 noundef %46) #13, !dbg !1220
  %53 = icmp eq i32 %52, 0, !dbg !1221
  br i1 %53, label %54, label %75, !dbg !1222

54:                                               ; preds = %51
  %55 = tail call i32 @Port_IsEnemy(i32 noundef %0, i32 noundef %46) #13, !dbg !1223
  %56 = icmp eq i32 %55, 0, !dbg !1224
  br i1 %56, label %57, label %75, !dbg !1225

57:                                               ; preds = %54
  %58 = tail call ptr @BtlChar_Get(i32 noundef %46) #12, !dbg !1226
  %59 = tail call i32 @BtlChar_IsDead(ptr noundef %58) #12, !dbg !1227
  %60 = icmp eq i32 %59, 0, !dbg !1228
  br i1 %60, label %61, label %75, !dbg !1229

61:                                               ; preds = %57
  %62 = tail call ptr @BtlChar_Get(i32 noundef %46) #12, !dbg !1230
    #dbg_value(ptr addrspace(271) poison, !1170, !DIExpression(), !1171)
  %63 = tail call i32 @Port_StoryActive() #12, !dbg !1231
  %64 = icmp eq i32 %63, 0, !dbg !1234
  br i1 %64, label %68, label %65, !dbg !1235

65:                                               ; preds = %61
  %66 = tail call i32 @Port_StorySceneParked(i32 noundef %46) #12, !dbg !1236
  %67 = icmp eq i32 %66, 0, !dbg !1237
  br i1 %67, label %68, label %75, !dbg !1238

68:                                               ; preds = %65, %61
  %69 = tail call i32 @BtlChar_IsFrozen(ptr noundef %62) #12, !dbg !1239
  %70 = icmp eq i32 %69, 0, !dbg !1242
  br i1 %70, label %71, label %75, !dbg !1243

71:                                               ; preds = %68
  %72 = tail call i32 @ChrCam_IsCutActive(ptr noundef %62) #12, !dbg !1244
  %73 = icmp eq i32 %72, 0, !dbg !1245
  %74 = select i1 %73, i32 %46, i32 -1, !dbg !1246
  br label %75, !dbg !1246

75:                                               ; preds = %29, %35, %20, %32, %71, %68, %65, %44, %48, %51, %54, %57, %1, %4, %7, %10, %39, %40
  %76 = phi i32 [ -1, %68 ], [ -1, %1 ], [ -1, %44 ], [ -1, %65 ], [ -1, %40 ], [ -1, %39 ], [ -1, %10 ], [ -1, %7 ], [ -1, %4 ], [ -1, %57 ], [ -1, %54 ], [ -1, %51 ], [ -1, %48 ], [ %74, %71 ], [ -1, %32 ], [ -1, %20 ], [ -1, %35 ], [ -1, %29 ], !dbg !1171
  ret i32 %76, !dbg !1247
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_Spectated(i32 noundef %0) local_unnamed_addr #0 !dbg !1248 {
    #dbg_value(i32 %0, !1250, !DIExpression(), !1253)
  %2 = tail call i32 @Port_FusionViewOwner(i32 noundef %0) #12, !dbg !1254
    #dbg_value(i32 %2, !1250, !DIExpression(), !1253)
    #dbg_value(i32 %2, !1251, !DIExpression(), !1253)
  %3 = icmp ult i32 %2, 16, !dbg !1256
  br i1 %3, label %4, label %29, !dbg !1258

4:                                                ; preds = %1
  %5 = zext nneg i32 %2 to i64, !dbg !1259
  %6 = getelementptr inbounds nuw i32, ptr @sControlTarget, i64 %5, !dbg !1259
  %7 = load i32, ptr %6, align 4, !dbg !1259
  %8 = icmp sgt i32 %7, 0, !dbg !1260
  br i1 %8, label %9, label %18, !dbg !1261

9:                                                ; preds = %4
  %10 = tail call i32 @BtlChar_GetCount() #12, !dbg !1262
  %11 = icmp sgt i32 %7, %10, !dbg !1263
  br i1 %11, label %18, label %12, !dbg !1264

12:                                               ; preds = %9
  %13 = load i32, ptr %6, align 4, !dbg !1265
  %14 = add nsw i32 %13, -1, !dbg !1266
    #dbg_value(i32 %14, !1251, !DIExpression(), !1253)
  %15 = icmp ult i32 %14, 16, !dbg !1267
  br i1 %15, label %16, label %29, !dbg !1269

16:                                               ; preds = %12
  %17 = zext nneg i32 %14 to i64, !dbg !1270
  br label %18, !dbg !1269

18:                                               ; preds = %16, %4, %9
  %19 = phi i64 [ %17, %16 ], [ %5, %4 ], [ %5, %9 ], !dbg !1270
  %20 = phi i32 [ %14, %16 ], [ %2, %4 ], [ %2, %9 ]
  %21 = getelementptr inbounds nuw i32, ptr @sPortWatch, i64 %19, !dbg !1270
  %22 = load i32, ptr %21, align 4, !dbg !1270
  %23 = icmp sgt i32 %22, -1, !dbg !1271
  br i1 %23, label %24, label %29, !dbg !1272

24:                                               ; preds = %18
  %25 = tail call i32 @BtlChar_GetCount() #12, !dbg !1273
  %26 = icmp slt i32 %22, %25, !dbg !1274
  br i1 %26, label %27, label %29, !dbg !1275

27:                                               ; preds = %24
  %28 = load i32, ptr %21, align 4, !dbg !1276
    #dbg_value(i32 %28, !1251, !DIExpression(), !1253)
  br label %29, !dbg !1277

29:                                               ; preds = %1, %27, %24, %18, %12
  %30 = phi i32 [ %28, %27 ], [ %20, %24 ], [ %20, %18 ], [ %14, %12 ], [ %2, %1 ], !dbg !1253
    #dbg_value(i32 %30, !1251, !DIExpression(), !1253)
  %31 = tail call i32 @Port_AssistView(i32 noundef %30) #12, !dbg !1278
    #dbg_value(i32 %31, !1252, !DIExpression(), !1253)
  %32 = icmp slt i32 %31, 0, !dbg !1279
  %33 = select i1 %32, i32 %30, i32 %31, !dbg !1279
  ret i32 %33, !dbg !1280
}

; Function Attrs: noimplicitfloat
declare !dbg !1281 dso_local i32 @Port_FusionViewOwner(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1282 dso_local i32 @Port_AssistView(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_HudFighter(i32 noundef %0) local_unnamed_addr #0 !dbg !1283 {
    #dbg_value(i32 %0, !1285, !DIExpression(), !1294)
  %2 = tail call i32 @Port_FusionViews(i32 noundef -1) #12, !dbg !1295
    #dbg_value(i32 %2, !1286, !DIExpression(), !1296)
  %3 = icmp sgt i32 %2, 0, !dbg !1297
  br i1 %3, label %4, label %11, !dbg !1298

4:                                                ; preds = %1
  %5 = tail call i32 @Port_FusionViews(i32 noundef %0) #12, !dbg !1299
    #dbg_value(i32 %5, !1288, !DIExpression(), !1300)
  %6 = icmp eq i32 %2, 1, !dbg !1301
  %7 = icmp eq i32 %0, 1
  %8 = and i1 %7, %6, !dbg !1302
  br i1 %8, label %9, label %150, !dbg !1302

9:                                                ; preds = %4
  %10 = tail call i32 @Port_CamTarget(i32 noundef %5) #13, !dbg !1303
  br label %150, !dbg !1304

11:                                               ; preds = %1
  %12 = tail call i32 @Port_TagTourActive() #12, !dbg !1305
  %13 = icmp eq i32 %12, 0, !dbg !1307
  br i1 %13, label %17, label %14, !dbg !1308

14:                                               ; preds = %11
  %15 = tail call i32 @Port_TagTourViews() #12, !dbg !1309
  %16 = icmp eq i32 %15, 2, !dbg !1310
  br i1 %16, label %20, label %17, !dbg !1311

17:                                               ; preds = %14, %11
  %18 = tail call i32 @Port_CoopPlayerViews() #12, !dbg !1312
  %19 = icmp eq i32 %18, 2, !dbg !1313
  br i1 %19, label %20, label %54, !dbg !1314

20:                                               ; preds = %17, %14
  %21 = tail call i32 @Port_QuarterFighter(i32 noundef %0) #13, !dbg !1315
    #dbg_value(i32 %21, !1250, !DIExpression(), !1317)
  %22 = tail call i32 @Port_FusionViewOwner(i32 noundef %21) #12, !dbg !1319
    #dbg_value(i32 %22, !1250, !DIExpression(), !1317)
    #dbg_value(i32 %22, !1251, !DIExpression(), !1317)
  %23 = icmp ult i32 %22, 16, !dbg !1320
  br i1 %23, label %24, label %49, !dbg !1321

24:                                               ; preds = %20
  %25 = zext nneg i32 %22 to i64, !dbg !1322
  %26 = getelementptr inbounds nuw i32, ptr @sControlTarget, i64 %25, !dbg !1322
  %27 = load i32, ptr %26, align 4, !dbg !1322
  %28 = icmp sgt i32 %27, 0, !dbg !1323
  br i1 %28, label %29, label %38, !dbg !1324

29:                                               ; preds = %24
  %30 = tail call i32 @BtlChar_GetCount() #12, !dbg !1325
  %31 = icmp sgt i32 %27, %30, !dbg !1326
  br i1 %31, label %38, label %32, !dbg !1327

32:                                               ; preds = %29
  %33 = load i32, ptr %26, align 4, !dbg !1328
  %34 = add nsw i32 %33, -1, !dbg !1329
    #dbg_value(i32 %34, !1251, !DIExpression(), !1317)
  %35 = icmp ult i32 %34, 16, !dbg !1330
  br i1 %35, label %36, label %49, !dbg !1331

36:                                               ; preds = %32
  %37 = zext nneg i32 %34 to i64, !dbg !1332
  br label %38, !dbg !1331

38:                                               ; preds = %36, %29, %24
  %39 = phi i64 [ %37, %36 ], [ %25, %24 ], [ %25, %29 ], !dbg !1332
  %40 = phi i32 [ %34, %36 ], [ %22, %24 ], [ %22, %29 ]
  %41 = getelementptr inbounds nuw i32, ptr @sPortWatch, i64 %39, !dbg !1332
  %42 = load i32, ptr %41, align 4, !dbg !1332
  %43 = icmp sgt i32 %42, -1, !dbg !1333
  br i1 %43, label %44, label %49, !dbg !1334

44:                                               ; preds = %38
  %45 = tail call i32 @BtlChar_GetCount() #12, !dbg !1335
  %46 = icmp slt i32 %42, %45, !dbg !1336
  br i1 %46, label %47, label %49, !dbg !1337

47:                                               ; preds = %44
  %48 = load i32, ptr %41, align 4, !dbg !1338
    #dbg_value(i32 %48, !1251, !DIExpression(), !1317)
  br label %49, !dbg !1339

49:                                               ; preds = %20, %32, %38, %44, %47
  %50 = phi i32 [ %48, %47 ], [ %40, %44 ], [ %40, %38 ], [ %34, %32 ], [ %22, %20 ], !dbg !1317
    #dbg_value(i32 %50, !1251, !DIExpression(), !1317)
  %51 = tail call i32 @Port_AssistView(i32 noundef %50) #12, !dbg !1340
    #dbg_value(i32 %51, !1252, !DIExpression(), !1317)
  %52 = icmp slt i32 %51, 0, !dbg !1341
  %53 = select i1 %52, i32 %50, i32 %51, !dbg !1341
  br label %150, !dbg !1342

54:                                               ; preds = %17
  %55 = tail call i32 @BtlChar_GetCount() #12, !dbg !1343
  %56 = icmp slt i32 %55, 3, !dbg !1345
  %57 = icmp ugt i32 %0, 1
  %58 = or i1 %57, %56, !dbg !1346
  br i1 %58, label %150, label %59, !dbg !1346

59:                                               ; preds = %54
  %60 = tail call i32 @Port_QuadMode() #13, !dbg !1347
  %61 = icmp eq i32 %60, 0, !dbg !1350
  br i1 %61, label %96, label %62, !dbg !1351

62:                                               ; preds = %59
  %63 = tail call i32 @Port_QuarterFighter(i32 noundef %0) #13, !dbg !1352
    #dbg_value(i32 %63, !1250, !DIExpression(), !1354)
  %64 = tail call i32 @Port_FusionViewOwner(i32 noundef %63) #12, !dbg !1356
    #dbg_value(i32 %64, !1250, !DIExpression(), !1354)
    #dbg_value(i32 %64, !1251, !DIExpression(), !1354)
  %65 = icmp ult i32 %64, 16, !dbg !1357
  br i1 %65, label %66, label %91, !dbg !1358

66:                                               ; preds = %62
  %67 = zext nneg i32 %64 to i64, !dbg !1359
  %68 = getelementptr inbounds nuw i32, ptr @sControlTarget, i64 %67, !dbg !1359
  %69 = load i32, ptr %68, align 4, !dbg !1359
  %70 = icmp sgt i32 %69, 0, !dbg !1360
  br i1 %70, label %71, label %80, !dbg !1361

71:                                               ; preds = %66
  %72 = tail call i32 @BtlChar_GetCount() #12, !dbg !1362
  %73 = icmp sgt i32 %69, %72, !dbg !1363
  br i1 %73, label %80, label %74, !dbg !1364

74:                                               ; preds = %71
  %75 = load i32, ptr %68, align 4, !dbg !1365
  %76 = add nsw i32 %75, -1, !dbg !1366
    #dbg_value(i32 %76, !1251, !DIExpression(), !1354)
  %77 = icmp ult i32 %76, 16, !dbg !1367
  br i1 %77, label %78, label %91, !dbg !1368

78:                                               ; preds = %74
  %79 = zext nneg i32 %76 to i64, !dbg !1369
  br label %80, !dbg !1368

80:                                               ; preds = %78, %71, %66
  %81 = phi i64 [ %79, %78 ], [ %67, %66 ], [ %67, %71 ], !dbg !1369
  %82 = phi i32 [ %76, %78 ], [ %64, %66 ], [ %64, %71 ]
  %83 = getelementptr inbounds nuw i32, ptr @sPortWatch, i64 %81, !dbg !1369
  %84 = load i32, ptr %83, align 4, !dbg !1369
  %85 = icmp sgt i32 %84, -1, !dbg !1370
  br i1 %85, label %86, label %91, !dbg !1371

86:                                               ; preds = %80
  %87 = tail call i32 @BtlChar_GetCount() #12, !dbg !1372
  %88 = icmp slt i32 %84, %87, !dbg !1373
  br i1 %88, label %89, label %91, !dbg !1374

89:                                               ; preds = %86
  %90 = load i32, ptr %83, align 4, !dbg !1375
    #dbg_value(i32 %90, !1251, !DIExpression(), !1354)
  br label %91, !dbg !1376

91:                                               ; preds = %62, %74, %80, %86, %89
  %92 = phi i32 [ %90, %89 ], [ %82, %86 ], [ %82, %80 ], [ %76, %74 ], [ %64, %62 ], !dbg !1354
    #dbg_value(i32 %92, !1251, !DIExpression(), !1354)
  %93 = tail call i32 @Port_AssistView(i32 noundef %92) #12, !dbg !1377
    #dbg_value(i32 %93, !1252, !DIExpression(), !1354)
  %94 = icmp slt i32 %93, 0, !dbg !1378
  %95 = select i1 %94, i32 %92, i32 %93, !dbg !1378
  br label %150, !dbg !1379

96:                                               ; preds = %59
    #dbg_value(i32 0, !292, !DIExpression(), !1380)
  %97 = load i32, ptr @sControlOwner, align 16, !dbg !1383
  %98 = icmp eq i32 %97, 0, !dbg !1384
  br i1 %98, label %101, label %99, !dbg !1385

99:                                               ; preds = %96
  %100 = icmp sgt i32 %97, 1, !dbg !1386
  br i1 %100, label %107, label %117, !dbg !1387

101:                                              ; preds = %96
  %102 = tail call i32 @BattleSide_IsCpu(i32 noundef 0) #12, !dbg !1388
  %103 = icmp eq i32 %102, 0, !dbg !1389
  br i1 %103, label %107, label %104, !dbg !1390

104:                                              ; preds = %101
  %105 = tail call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !1391
  %106 = icmp eq i32 %105, 0, !dbg !1392
  br i1 %106, label %117, label %107, !dbg !1393

107:                                              ; preds = %99, %101, %104
    #dbg_value(i32 1, !292, !DIExpression(), !1394)
  %108 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlOwner, i64 4), align 4, !dbg !1396
  %109 = icmp eq i32 %108, 0, !dbg !1397
  br i1 %109, label %112, label %110, !dbg !1398

110:                                              ; preds = %107
  %111 = icmp sgt i32 %108, 1, !dbg !1399
  br i1 %111, label %115, label %117, !dbg !1400

112:                                              ; preds = %107
  %113 = tail call i32 @BattleSide_IsCpu(i32 noundef 1) #12, !dbg !1401
  %114 = icmp eq i32 %113, 0, !dbg !1402
  br i1 %114, label %115, label %117, !dbg !1403

115:                                              ; preds = %110, %112
  %116 = tail call i32 @Port_Spectated(i32 noundef %0) #13, !dbg !1404
  br label %150, !dbg !1406

117:                                              ; preds = %110, %99, %112, %104
  %118 = tail call i32 @Port_TargetHuman(i32 noundef 0) #13, !dbg !1407
  %119 = icmp eq i32 %118, 0, !dbg !1408
  br i1 %119, label %120, label %131, !dbg !1409

120:                                              ; preds = %117
    #dbg_value(i32 1, !292, !DIExpression(), !1410)
  %121 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlOwner, i64 4), align 4, !dbg !1412
  %122 = icmp eq i32 %121, 0, !dbg !1413
  br i1 %122, label %125, label %123, !dbg !1414

123:                                              ; preds = %120
  %124 = icmp sgt i32 %121, 1, !dbg !1415
  br label %128, !dbg !1416

125:                                              ; preds = %120
  %126 = tail call i32 @BattleSide_IsCpu(i32 noundef 1) #12, !dbg !1417
  %127 = icmp eq i32 %126, 0, !dbg !1418
  br label %128, !dbg !1419

128:                                              ; preds = %123, %125
  %129 = phi i1 [ %124, %123 ], [ %127, %125 ]
  %130 = zext i1 %129 to i32, !dbg !1410
  br label %131

131:                                              ; preds = %128, %117
  %132 = phi i32 [ 0, %117 ], [ %130, %128 ], !dbg !1294
    #dbg_value(i32 %132, !1291, !DIExpression(), !1294)
  %133 = tail call i32 @Port_Spectated(i32 noundef %132) #13, !dbg !1420
    #dbg_value(i32 %133, !1292, !DIExpression(), !1294)
  %134 = icmp eq i32 %0, %132, !dbg !1421
  br i1 %134, label %150, label %135, !dbg !1423

135:                                              ; preds = %131
  %136 = icmp eq i32 %133, %132, !dbg !1424
  br i1 %136, label %137, label %139, !dbg !1425

137:                                              ; preds = %135
  %138 = tail call i32 @Port_CamTarget(i32 noundef %132) #13, !dbg !1426
  br label %143, !dbg !1427

139:                                              ; preds = %135
  %140 = sext i32 %133 to i64, !dbg !1428
  %141 = getelementptr inbounds i32, ptr @gPortTarget, i64 %140, !dbg !1428
  %142 = load i32, ptr %141, align 4, !dbg !1428
  br label %143, !dbg !1427

143:                                              ; preds = %139, %137
  %144 = phi i32 [ %138, %137 ], [ %142, %139 ], !dbg !1429
    #dbg_value(i32 %144, !1293, !DIExpression(), !1294)
  %145 = tail call i32 @BtlChar_GetCount() #12, !dbg !1430
  %146 = icmp uge i32 %144, %145, !dbg !1431
  %147 = icmp eq i32 %144, %133
  %148 = select i1 %146, i1 true, i1 %147, !dbg !1432
  %149 = select i1 %148, i32 %0, i32 %144, !dbg !1432
  br label %150, !dbg !1433

150:                                              ; preds = %4, %9, %49, %91, %115, %143, %54, %131
  %151 = phi i32 [ %133, %131 ], [ %53, %49 ], [ %149, %143 ], [ %95, %91 ], [ %116, %115 ], [ %0, %54 ], [ %10, %9 ], [ %5, %4 ], !dbg !1294
  ret i32 %151, !dbg !1434
}

; Function Attrs: noimplicitfloat
declare !dbg !1435 dso_local i32 @Port_FusionViews(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1436 dso_local i32 @Port_TagTourActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1438 dso_local i32 @Port_TagTourViews() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1439 dso_local i32 @Port_CoopPlayerViews() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_QuarterFighter(i32 noundef %0) local_unnamed_addr #0 !dbg !1441 {
  %2 = alloca [4 x i32], align 16, !DIAssignID !1451
    #dbg_assign(i1 poison, !1444, !DIExpression(), !1451, ptr %2, !DIExpression(), !1452)
    #dbg_value(i32 %0, !1443, !DIExpression(), !1452)
  %3 = tail call i32 @Port_FusionViews(i32 noundef -1) #12, !dbg !1453
  %4 = icmp sgt i32 %3, 0, !dbg !1456
  br i1 %4, label %5, label %7, !dbg !1457

5:                                                ; preds = %1
  %6 = tail call i32 @Port_FusionViews(i32 noundef %0) #12, !dbg !1458
  br label %163, !dbg !1459

7:                                                ; preds = %1
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !1460
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(16) %2, i8 -1, i64 16, i1 false), !dbg !1461
    #dbg_assign(i1 poison, !1444, !DIExpression(), !1462, ptr %2, !DIExpression(), !1452)
    #dbg_value(i32 0, !1446, !DIExpression(), !1452)
  %8 = tail call i32 @BtlChar_GetCount() #12, !dbg !1463
  %9 = icmp sgt i32 %8, 0, !dbg !1464
  br i1 %9, label %10, label %60, !dbg !1465

10:                                               ; preds = %7
    #dbg_value(i64 0, !1446, !DIExpression(), !1452)
  %11 = tail call ptr @BtlChar_Get(i32 noundef 0) #12, !dbg !1466
  %12 = getelementptr inbounds nuw i8, ptr %11, i64 4, !dbg !1467
  %13 = load i32, ptr %12, align 4, !dbg !1468
    #dbg_value(i32 %13, !1448, !DIExpression(), !1469)
    #dbg_value(i64 0, !292, !DIExpression(), !1470)
  %14 = load i32, ptr @sControlOwner, align 16, !dbg !1473
  %15 = icmp eq i32 %14, 0, !dbg !1474
  br i1 %15, label %18, label %16, !dbg !1475

16:                                               ; preds = %10
  %17 = icmp sgt i32 %14, 1, !dbg !1476
  br label %24, !dbg !1477

18:                                               ; preds = %10
  %19 = tail call i32 @BattleSide_IsCpu(i32 noundef 0) #12, !dbg !1478
  %20 = icmp eq i32 %19, 0, !dbg !1479
  br i1 %20, label %24, label %21, !dbg !1480

21:                                               ; preds = %18
  %22 = tail call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !1481
  %23 = icmp ne i32 %22, 0, !dbg !1482
  br label %24

24:                                               ; preds = %21, %18, %16
  %25 = phi i1 [ %17, %16 ], [ %23, %21 ], [ true, %18 ]
  %26 = icmp ult i32 %13, 4
  %27 = select i1 %25, i1 %26, i1 false, !dbg !1483
  br i1 %27, label %28, label %33, !dbg !1483

28:                                               ; preds = %24
  %29 = zext nneg i32 %13 to i64, !dbg !1484
  %30 = getelementptr inbounds nuw i32, ptr %2, i64 %29, !dbg !1484
  %31 = load i32, ptr %30, align 4, !dbg !1484
  %32 = tail call i32 @llvm.smax.i32(i32 %31, i32 0), !dbg !1485
  store i32 %32, ptr %30, align 4, !dbg !1486
  br label %33, !dbg !1485

33:                                               ; preds = %28, %24
    #dbg_value(i64 1, !1446, !DIExpression(), !1452)
  %34 = tail call i32 @BtlChar_GetCount() #12, !dbg !1463
  %35 = icmp sgt i32 %34, 1, !dbg !1487
  br i1 %35, label %36, label %60, !dbg !1488

36:                                               ; preds = %33
    #dbg_value(i64 1, !1446, !DIExpression(), !1452)
  %37 = tail call ptr @BtlChar_Get(i32 noundef 1) #12, !dbg !1466
  %38 = getelementptr inbounds nuw i8, ptr %37, i64 4, !dbg !1467
  %39 = load i32, ptr %38, align 4, !dbg !1468
    #dbg_value(i32 %39, !1448, !DIExpression(), !1469)
    #dbg_value(i64 1, !292, !DIExpression(), !1470)
  %40 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlOwner, i64 4), align 4, !dbg !1473
  %41 = icmp eq i32 %40, 0, !dbg !1474
  br i1 %41, label %44, label %42, !dbg !1475

42:                                               ; preds = %36
  %43 = icmp sgt i32 %40, 1, !dbg !1476
  br label %47, !dbg !1477

44:                                               ; preds = %36
  %45 = tail call i32 @BattleSide_IsCpu(i32 noundef 1) #12, !dbg !1478
  %46 = icmp eq i32 %45, 0, !dbg !1479
  br label %47, !dbg !1480

47:                                               ; preds = %44, %42
  %48 = phi i1 [ %43, %42 ], [ %46, %44 ]
  %49 = icmp ult i32 %39, 4
  %50 = select i1 %48, i1 %49, i1 false, !dbg !1483
  br i1 %50, label %51, label %57, !dbg !1483

51:                                               ; preds = %47
  %52 = zext nneg i32 %39 to i64, !dbg !1484
  %53 = getelementptr inbounds nuw i32, ptr %2, i64 %52, !dbg !1484
  %54 = load i32, ptr %53, align 4, !dbg !1484
  %55 = icmp slt i32 %54, 0, !dbg !1489
  %56 = select i1 %55, i32 1, i32 %54, !dbg !1485
  store i32 %56, ptr %53, align 4, !dbg !1486
  br label %57, !dbg !1485

57:                                               ; preds = %51, %47
    #dbg_value(i64 2, !1446, !DIExpression(), !1452)
  %58 = tail call i32 @BtlChar_GetCount() #12, !dbg !1463
  %59 = icmp sgt i32 %58, 2, !dbg !1487
  br i1 %59, label %64, label %60, !dbg !1488

60:                                               ; preds = %96, %33, %57, %7
    #dbg_value(i32 0, !1447, !DIExpression(), !1452)
  %61 = getelementptr inbounds nuw i8, ptr %2, i64 4
  %62 = getelementptr inbounds nuw i8, ptr %2, i64 8
  %63 = getelementptr inbounds nuw i8, ptr %2, i64 12
  br label %101, !dbg !1490

64:                                               ; preds = %57, %96
  %65 = phi i64 [ %97, %96 ], [ 2, %57 ]
    #dbg_value(i64 %65, !1446, !DIExpression(), !1452)
  %66 = trunc nuw nsw i64 %65 to i32, !dbg !1466
  %67 = tail call ptr @BtlChar_Get(i32 noundef %66) #12, !dbg !1466
  %68 = getelementptr inbounds nuw i8, ptr %67, i64 4, !dbg !1467
  %69 = load i32, ptr %68, align 4, !dbg !1491
    #dbg_value(i32 %69, !1448, !DIExpression(), !1469)
    #dbg_value(i64 %65, !292, !DIExpression(), !1470)
  %70 = icmp samesign ult i64 %65, 16, !dbg !1492
  br i1 %70, label %71, label %77, !dbg !1493

71:                                               ; preds = %64
  %72 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %65, !dbg !1473
  %73 = load i32, ptr %72, align 4, !dbg !1473
  %74 = icmp eq i32 %73, 0, !dbg !1494
  br i1 %74, label %77, label %75, !dbg !1495

75:                                               ; preds = %71
  %76 = icmp sgt i32 %73, 1, !dbg !1496
  br label %86, !dbg !1497

77:                                               ; preds = %71, %64
  %78 = tail call i32 @BtlChar_GetCount() #12, !dbg !1498
  %79 = sext i32 %78 to i64, !dbg !1499
  %80 = icmp slt i64 %65, %79, !dbg !1499
  br i1 %80, label %81, label %96, !dbg !1500

81:                                               ; preds = %77
  %82 = trunc i64 %65 to i32, !dbg !1501
  %83 = add i32 %82, -2, !dbg !1501
  %84 = tail call i32 @Port_FightPad(i32 noundef %83) #12, !dbg !1501
  %85 = icmp sgt i32 %84, -1, !dbg !1502
  br label %86

86:                                               ; preds = %75, %81
  %87 = phi i1 [ %76, %75 ], [ %85, %81 ]
  %88 = icmp ult i32 %69, 4
  %89 = select i1 %87, i1 %88, i1 false, !dbg !1503
  br i1 %89, label %90, label %96, !dbg !1503

90:                                               ; preds = %86
  %91 = zext nneg i32 %69 to i64, !dbg !1484
  %92 = getelementptr inbounds nuw i32, ptr %2, i64 %91, !dbg !1484
  %93 = load i32, ptr %92, align 4, !dbg !1484
  %94 = icmp slt i32 %93, 0, !dbg !1504
  %95 = select i1 %94, i32 %66, i32 %93, !dbg !1505
  store i32 %95, ptr %92, align 4, !dbg !1486
  br label %96, !dbg !1505

96:                                               ; preds = %77, %90, %86
  %97 = add nuw nsw i64 %65, 1, !dbg !1506
    #dbg_value(i64 %97, !1446, !DIExpression(), !1452)
  %98 = tail call i32 @BtlChar_GetCount() #12, !dbg !1463
  %99 = sext i32 %98 to i64, !dbg !1507
  %100 = icmp slt i64 %97, %99, !dbg !1507
  br i1 %100, label %64, label %60, !dbg !1508, !llvm.loop !1509

101:                                              ; preds = %60, %151
  %102 = phi i64 [ 0, %60 ], [ %152, %151 ]
    #dbg_value(i64 %102, !1447, !DIExpression(), !1452)
  %103 = getelementptr inbounds nuw i32, ptr %2, i64 %102, !dbg !1512
  %104 = load i32, ptr %103, align 4, !dbg !1512
  %105 = icmp sgt i32 %104, -1, !dbg !1516
  br i1 %105, label %151, label %106, !dbg !1517

106:                                              ; preds = %101
  %107 = icmp samesign ugt i64 %102, 1, !dbg !1518
  %108 = load i32, ptr %2, align 16
  %109 = zext i32 %108 to i64
  %110 = icmp eq i64 %102, %109
  %111 = select i1 %107, i1 true, i1 %110, !dbg !1520
  %112 = load i32, ptr %61, align 4
  %113 = zext i32 %112 to i64
  %114 = icmp eq i64 %102, %113
  %115 = select i1 %111, i1 true, i1 %114, !dbg !1520
  %116 = load i32, ptr %62, align 8
  %117 = zext i32 %116 to i64
  %118 = icmp eq i64 %102, %117
  %119 = select i1 %115, i1 true, i1 %118, !dbg !1520
  %120 = load i32, ptr %63, align 4
  %121 = zext i32 %120 to i64
  %122 = icmp eq i64 %102, %121
  %123 = select i1 %119, i1 true, i1 %122, !dbg !1520
  br i1 %123, label %124, label %127, !dbg !1520

124:                                              ; preds = %106
    #dbg_value(i32 0, !1446, !DIExpression(), !1452)
  %125 = tail call i32 @BtlChar_GetCount() #12, !dbg !1521
  %126 = icmp sgt i32 %125, 0, !dbg !1523
  br i1 %126, label %129, label %151, !dbg !1524

127:                                              ; preds = %106
  %128 = trunc nuw nsw i64 %102 to i32, !dbg !1525
  store i32 %128, ptr %103, align 4, !dbg !1525
  br label %151, !dbg !1527

129:                                              ; preds = %124, %146
  %130 = phi i32 [ %147, %146 ], [ %104, %124 ], !dbg !1528
  %131 = phi i32 [ %148, %146 ], [ 0, %124 ]
    #dbg_value(i32 %131, !1446, !DIExpression(), !1452)
  %132 = icmp slt i32 %130, 0, !dbg !1529
  br i1 %132, label %133, label %151, !dbg !1530

133:                                              ; preds = %129
  %134 = load i32, ptr %2, align 16, !dbg !1531
  %135 = icmp eq i32 %134, %131, !dbg !1534
  %136 = load i32, ptr %61, align 4
  %137 = icmp eq i32 %136, %131
  %138 = select i1 %135, i1 true, i1 %137, !dbg !1535
  %139 = load i32, ptr %62, align 8
  %140 = icmp eq i32 %139, %131
  %141 = select i1 %138, i1 true, i1 %140, !dbg !1535
  %142 = load i32, ptr %63, align 4
  %143 = icmp eq i32 %142, %131
  %144 = select i1 %141, i1 true, i1 %143, !dbg !1535
  br i1 %144, label %146, label %145, !dbg !1535

145:                                              ; preds = %133
  store i32 %131, ptr %103, align 4, !dbg !1536
  br label %146, !dbg !1538

146:                                              ; preds = %133, %145
  %147 = phi i32 [ %130, %133 ], [ %131, %145 ]
  %148 = add nuw nsw i32 %131, 1, !dbg !1539
    #dbg_value(i32 %148, !1446, !DIExpression(), !1452)
  %149 = tail call i32 @BtlChar_GetCount() #12, !dbg !1521
  %150 = icmp slt i32 %148, %149, !dbg !1540
  br i1 %150, label %129, label %151, !dbg !1541, !llvm.loop !1542

151:                                              ; preds = %146, %129, %124, %101, %127
  %152 = add nuw nsw i64 %102, 1, !dbg !1545
    #dbg_value(i64 %152, !1447, !DIExpression(), !1452)
  %153 = icmp eq i64 %152, 4, !dbg !1546
  br i1 %153, label %154, label %101, !dbg !1547, !llvm.loop !1548

154:                                              ; preds = %151
  %155 = icmp ult i32 %0, 4, !dbg !1551
  br i1 %155, label %156, label %161, !dbg !1552

156:                                              ; preds = %154
  %157 = zext nneg i32 %0 to i64, !dbg !1553
  %158 = getelementptr inbounds nuw i32, ptr %2, i64 %157, !dbg !1553
  %159 = load i32, ptr %158, align 4, !dbg !1553
  %160 = tail call i32 @llvm.smax.i32(i32 %159, i32 0), !dbg !1554
  br label %161, !dbg !1554

161:                                              ; preds = %156, %154
  %162 = phi i32 [ 0, %154 ], [ %160, %156 ], !dbg !1555
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !1556
  br label %163

163:                                              ; preds = %161, %5
  %164 = phi i32 [ %6, %5 ], [ %162, %161 ], !dbg !1452
  ret i32 %164, !dbg !1557
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_QuadMode() local_unnamed_addr #0 !dbg !1558 {
  %1 = tail call i32 @Port_FusionViews(i32 noundef -1) #12, !dbg !1563
    #dbg_value(i32 %1, !1560, !DIExpression(), !1564)
  %2 = icmp slt i32 %1, 1, !dbg !1565
  %3 = icmp samesign ugt i32 %1, 2, !dbg !1567
  %4 = zext i1 %3 to i32, !dbg !1567
  br i1 %2, label %5, label %32

5:                                                ; preds = %0
  %6 = tail call i32 @BtlChar_GetCount() #12, !dbg !1568
  %7 = icmp slt i32 %6, 3, !dbg !1570
  br i1 %7, label %32, label %8, !dbg !1571

8:                                                ; preds = %5
  %9 = tail call i32 @Battle_IsSplitScreen() #12, !dbg !1572
  %10 = icmp eq i32 %9, 0, !dbg !1573
  br i1 %10, label %32, label %11, !dbg !1574

11:                                               ; preds = %8
  %12 = tail call i32 @Port_CoopPlayerViews() #12, !dbg !1575
  %13 = icmp eq i32 %12, 2, !dbg !1576
  br i1 %13, label %32, label %14, !dbg !1577

14:                                               ; preds = %11
  %15 = tail call i32 @Port_TagTourActive() #12, !dbg !1578
  %16 = icmp eq i32 %15, 0, !dbg !1579
  br i1 %16, label %20, label %17, !dbg !1580

17:                                               ; preds = %14
  %18 = tail call i32 @Port_TagTourViews() #12, !dbg !1581
  %19 = icmp slt i32 %18, 3, !dbg !1582
  br i1 %19, label %32, label %20, !dbg !1583

20:                                               ; preds = %17, %14
    #dbg_value(i32 2, !1562, !DIExpression(), !1584)
  %21 = tail call i32 @BtlChar_GetCount() #12, !dbg !1585
  %22 = icmp sgt i32 %21, 2, !dbg !1587
  br i1 %22, label %27, label %32, !dbg !1588

23:                                               ; preds = %27
  %24 = add nuw nsw i32 %28, 1, !dbg !1589
    #dbg_value(i32 %24, !1562, !DIExpression(), !1584)
  %25 = tail call i32 @BtlChar_GetCount() #12, !dbg !1585
  %26 = icmp slt i32 %24, %25, !dbg !1590
  br i1 %26, label %27, label %32, !dbg !1591, !llvm.loop !1592

27:                                               ; preds = %20, %23
  %28 = phi i32 [ %24, %23 ], [ 2, %20 ]
    #dbg_value(i32 %28, !1562, !DIExpression(), !1584)
  %29 = add nsw i32 %28, -2, !dbg !1595
  %30 = tail call i32 @Port_FightPad(i32 noundef %29) #12, !dbg !1598
  %31 = icmp sgt i32 %30, -1, !dbg !1599
    #dbg_value(i32 %28, !1562, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1584)
  br i1 %31, label %32, label %23, !dbg !1600

32:                                               ; preds = %23, %27, %20, %0, %17, %11, %8, %5
  %33 = phi i32 [ %4, %0 ], [ 0, %8 ], [ 0, %5 ], [ 0, %17 ], [ 0, %11 ], [ 0, %20 ], [ 0, %23 ], [ 1, %27 ], !dbg !1584
  ret i32 %33, !dbg !1601
}

; Function Attrs: noimplicitfloat
declare !dbg !1602 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_QuadThree() local_unnamed_addr #0 !dbg !1603 {
  %1 = tail call i32 @Port_FusionViews(i32 noundef -1) #12, !dbg !1608
    #dbg_value(i32 %1, !1605, !DIExpression(), !1609)
  %2 = icmp slt i32 %1, 1, !dbg !1610
  %3 = icmp eq i32 %1, 3, !dbg !1612
  %4 = zext i1 %3 to i32, !dbg !1612
  br i1 %2, label %5, label %75

5:                                                ; preds = %0
  %6 = tail call i32 @Port_QuadMode() #13, !dbg !1613
  %7 = icmp eq i32 %6, 0, !dbg !1615
  br i1 %7, label %75, label %8, !dbg !1616

8:                                                ; preds = %5
    #dbg_value(i32 0, !1607, !DIExpression(), !1617)
  %9 = tail call i32 @BtlChar_GetCount() #12, !dbg !1618
  %10 = icmp sgt i32 %9, 0, !dbg !1620
  br i1 %10, label %11, label %75, !dbg !1621

11:                                               ; preds = %8
    #dbg_value(i64 0, !1607, !DIExpression(), !1617)
    #dbg_value(i64 0, !292, !DIExpression(), !1622)
  %12 = load i32, ptr @sControlOwner, align 16, !dbg !1626
  %13 = icmp eq i32 %12, 0, !dbg !1627
  br i1 %13, label %16, label %14, !dbg !1628

14:                                               ; preds = %11
  %15 = icmp sgt i32 %12, 1, !dbg !1629
  br i1 %15, label %22, label %27, !dbg !1630

16:                                               ; preds = %11
  %17 = tail call i32 @BattleSide_IsCpu(i32 noundef 0) #12, !dbg !1631
  %18 = icmp eq i32 %17, 0, !dbg !1632
  br i1 %18, label %22, label %19, !dbg !1633

19:                                               ; preds = %16
  %20 = tail call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !1634
  %21 = icmp eq i32 %20, 0, !dbg !1635
  br i1 %21, label %27, label %22, !dbg !1636

22:                                               ; preds = %16, %14, %19
  %23 = tail call ptr @BtlChar_Get(i32 noundef 0) #12, !dbg !1637
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 4, !dbg !1638
  %25 = load i32, ptr %24, align 4, !dbg !1638
  %26 = icmp eq i32 %25, 3, !dbg !1639
  br i1 %26, label %75, label %27, !dbg !1640

27:                                               ; preds = %14, %22, %19
    #dbg_value(i64 1, !1607, !DIExpression(), !1617)
  %28 = tail call i32 @BtlChar_GetCount() #12, !dbg !1618
  %29 = icmp sgt i32 %28, 1, !dbg !1641
  br i1 %29, label %30, label %75, !dbg !1642

30:                                               ; preds = %27
    #dbg_value(i64 1, !1607, !DIExpression(), !1617)
    #dbg_value(i64 1, !292, !DIExpression(), !1622)
  %31 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlOwner, i64 4), align 4, !dbg !1626
  %32 = icmp eq i32 %31, 0, !dbg !1627
  br i1 %32, label %35, label %33, !dbg !1628

33:                                               ; preds = %30
  %34 = icmp sgt i32 %31, 1, !dbg !1629
  br i1 %34, label %38, label %43, !dbg !1643

35:                                               ; preds = %30
  %36 = tail call i32 @BattleSide_IsCpu(i32 noundef 1) #12, !dbg !1631
  %37 = icmp eq i32 %36, 0, !dbg !1632
  br i1 %37, label %38, label %43, !dbg !1636

38:                                               ; preds = %33, %35
  %39 = tail call ptr @BtlChar_Get(i32 noundef 1) #12, !dbg !1637
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 4, !dbg !1638
  %41 = load i32, ptr %40, align 4, !dbg !1638
  %42 = icmp eq i32 %41, 3, !dbg !1639
  br i1 %42, label %75, label %43, !dbg !1640

43:                                               ; preds = %33, %38, %35
    #dbg_value(i64 2, !1607, !DIExpression(), !1617)
  %44 = tail call i32 @BtlChar_GetCount() #12, !dbg !1618
  %45 = icmp sgt i32 %44, 2, !dbg !1641
  br i1 %45, label %46, label %75, !dbg !1642

46:                                               ; preds = %43, %70
  %47 = phi i64 [ %71, %70 ], [ 2, %43 ]
    #dbg_value(i64 %47, !1607, !DIExpression(), !1617)
    #dbg_value(i64 %47, !292, !DIExpression(), !1622)
  %48 = icmp samesign ult i64 %47, 16, !dbg !1644
  br i1 %48, label %49, label %55, !dbg !1645

49:                                               ; preds = %46
  %50 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %47, !dbg !1626
  %51 = load i32, ptr %50, align 4, !dbg !1626
  %52 = icmp eq i32 %51, 0, !dbg !1646
  br i1 %52, label %55, label %53, !dbg !1647

53:                                               ; preds = %49
  %54 = icmp sgt i32 %51, 1, !dbg !1648
  br i1 %54, label %64, label %70, !dbg !1649

55:                                               ; preds = %49, %46
  %56 = tail call i32 @BtlChar_GetCount() #12, !dbg !1650
  %57 = sext i32 %56 to i64, !dbg !1651
  %58 = icmp slt i64 %47, %57, !dbg !1651
  br i1 %58, label %59, label %70, !dbg !1652

59:                                               ; preds = %55
  %60 = trunc i64 %47 to i32, !dbg !1653
  %61 = add i32 %60, -2, !dbg !1653
  %62 = tail call i32 @Port_FightPad(i32 noundef %61) #12, !dbg !1653
  %63 = icmp sgt i32 %62, -1, !dbg !1654
  br i1 %63, label %64, label %70, !dbg !1655

64:                                               ; preds = %53, %59
  %65 = trunc nuw nsw i64 %47 to i32, !dbg !1637
  %66 = tail call ptr @BtlChar_Get(i32 noundef %65) #12, !dbg !1637
  %67 = getelementptr inbounds nuw i8, ptr %66, i64 4, !dbg !1638
  %68 = load i32, ptr %67, align 4, !dbg !1638
  %69 = icmp eq i32 %68, 3, !dbg !1656
  br i1 %69, label %75, label %70, !dbg !1657

70:                                               ; preds = %53, %55, %59, %64
  %71 = add nuw nsw i64 %47, 1, !dbg !1658
    #dbg_value(i64 %71, !1607, !DIExpression(), !1617)
  %72 = tail call i32 @BtlChar_GetCount() #12, !dbg !1618
  %73 = sext i32 %72 to i64, !dbg !1659
  %74 = icmp slt i64 %71, %73, !dbg !1659
  br i1 %74, label %46, label %75, !dbg !1660, !llvm.loop !1661

75:                                               ; preds = %70, %64, %22, %27, %38, %43, %8, %0, %5
  %76 = phi i32 [ %4, %0 ], [ 0, %5 ], [ 1, %8 ], [ 0, %38 ], [ 1, %43 ], [ 0, %22 ], [ 1, %27 ], [ 0, %64 ], [ 1, %70 ], !dbg !1617
  ret i32 %76, !dbg !1664
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_SpectateOf(i32 noundef %0) local_unnamed_addr #0 !dbg !1665 {
    #dbg_value(i32 %0, !1667, !DIExpression(), !1669)
    #dbg_value(i32 0, !1668, !DIExpression(), !1669)
  %2 = icmp sgt i32 %0, -1
  br i1 %2, label %3, label %18, !dbg !1670

3:                                                ; preds = %1
    #dbg_value(i64 0, !1668, !DIExpression(), !1669)
  %4 = tail call i32 @BtlChar_GetCount() #12, !dbg !1672
  %5 = icmp sgt i32 %4, 0, !dbg !1673
  br i1 %5, label %13, label %18, !dbg !1674

6:                                                ; preds = %13
  %7 = add nuw nsw i64 %14, 1, !dbg !1675
    #dbg_value(i64 %7, !1668, !DIExpression(), !1669)
    #dbg_value(i64 %7, !1668, !DIExpression(), !1669)
  %8 = tail call i32 @BtlChar_GetCount() #12, !dbg !1672
  %9 = sext i32 %8 to i64, !dbg !1676
  %10 = icmp slt i64 %7, %9, !dbg !1676
  %11 = icmp samesign ult i64 %14, 15
  %12 = select i1 %10, i1 %11, i1 false, !dbg !1677
  br i1 %12, label %13, label %18, !dbg !1677

13:                                               ; preds = %3, %6
  %14 = phi i64 [ %7, %6 ], [ 0, %3 ]
    #dbg_value(i64 %14, !1668, !DIExpression(), !1669)
  %15 = getelementptr inbounds nuw i32, ptr @sPortWatch, i64 %14, !dbg !1678
  %16 = load i32, ptr %15, align 4, !dbg !1678
  %17 = icmp eq i32 %16, %0, !dbg !1681
    #dbg_value(i64 %14, !1668, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1669)
    #dbg_value(i64 %14, !1668, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !1669)
  br i1 %17, label %18, label %6, !dbg !1682

18:                                               ; preds = %6, %13, %3, %1
  %19 = phi i32 [ 0, %1 ], [ 0, %3 ], [ 1, %13 ], [ 0, %6 ], !dbg !1669
  ret i32 %19, !dbg !1683
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_UpdateTarget() local_unnamed_addr #0 !dbg !1684 {
  %1 = alloca i32, align 4, !DIAssignID !1704
    #dbg_assign(i1 poison, !1705, !DIExpression(), !1704, ptr %1, !DIExpression(), !1732)
  %2 = alloca i32, align 4, !DIAssignID !1765
    #dbg_assign(i1 poison, !1714, !DIExpression(), !1765, ptr %2, !DIExpression(), !1732)
  %3 = alloca i32, align 4, !DIAssignID !1766
    #dbg_assign(i1 poison, !1715, !DIExpression(), !1766, ptr %3, !DIExpression(), !1732)
  %4 = alloca i32, align 4, !DIAssignID !1767
    #dbg_assign(i1 poison, !1716, !DIExpression(), !1767, ptr %4, !DIExpression(), !1732)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !1768
  %6 = alloca i32, align 4, !DIAssignID !1769
    #dbg_assign(i1 poison, !1742, !DIExpression(), !1769, ptr %6, !DIExpression(), !1770)
  %7 = alloca i32, align 4, !DIAssignID !1771
    #dbg_assign(i1 poison, !1743, !DIExpression(), !1771, ptr %7, !DIExpression(), !1770)
  %8 = alloca %struct.Vec4, align 4, !DIAssignID !1772
    #dbg_assign(i1 poison, !1744, !DIExpression(), !1772, ptr %8, !DIExpression(), !1770)
  %9 = alloca %struct.Vec4, align 4, !DIAssignID !1773
  %10 = alloca %struct.Vec4, align 4, !DIAssignID !1774
    #dbg_assign(i1 poison, !1696, !DIExpression(), !1774, ptr %10, !DIExpression(), !1775)
  %11 = tail call i32 @BtlChar_GetCount() #12, !dbg !1776
    #dbg_value(i32 %11, !1686, !DIExpression(), !1777)
    #dbg_value(i32 0, !1778, !DIExpression(), !1793)
  %12 = tail call i32 @BtlChar_GetCount() #12, !dbg !1795
  %13 = icmp sgt i32 %12, 0, !dbg !1796
  br i1 %13, label %14, label %264, !dbg !1797

14:                                               ; preds = %0, %257
  %15 = phi i64 [ %258, %257 ], [ 0, %0 ]
    #dbg_value(i64 %15, !1778, !DIExpression(), !1793)
  %16 = getelementptr inbounds nuw i32, ptr @sPortWatch, i64 %15, !dbg !1798
  %17 = load i32, ptr %16, align 4, !dbg !1799
    #dbg_value(i32 %17, !1781, !DIExpression(), !1800)
  %18 = getelementptr inbounds nuw i32, ptr @sControlNotice, i64 %15, !dbg !1801
  %19 = load i32, ptr %18, align 4, !dbg !1801
  %20 = icmp sgt i32 %19, 0, !dbg !1803
  br i1 %20, label %21, label %23, !dbg !1804

21:                                               ; preds = %14
  %22 = add nsw i32 %19, -1, !dbg !1805
  store i32 %22, ptr %18, align 4, !dbg !1806
  br label %23, !dbg !1807

23:                                               ; preds = %21, %14
  %24 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.3, i32 noundef 1) #12, !dbg !1808
  %25 = icmp eq i32 %24, 0, !dbg !1810
  br i1 %25, label %26, label %28, !dbg !1811

26:                                               ; preds = %23
  store i32 -1, ptr %16, align 4, !dbg !1812
  %27 = getelementptr inbounds nuw i32, ptr @sPortWatchWait, i64 %15, !dbg !1814
  store i32 0, ptr %27, align 4, !dbg !1815
  br label %257, !dbg !1816

28:                                               ; preds = %23
  %29 = tail call i32 @BtlChar_GetCount() #12, !dbg !1817
  %30 = icmp slt i32 %29, 3, !dbg !1819
  br i1 %30, label %65, label %31, !dbg !1820

31:                                               ; preds = %28
    #dbg_value(i64 %15, !292, !DIExpression(), !1821)
  %32 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %15, !dbg !1823
  %33 = load i32, ptr %32, align 4, !dbg !1823
  %34 = icmp eq i32 %33, 0, !dbg !1824
  br i1 %34, label %39, label %35, !dbg !1825

35:                                               ; preds = %31
  %36 = icmp sgt i32 %33, 1, !dbg !1826
  br i1 %36, label %37, label %65, !dbg !1827

37:                                               ; preds = %35
  %38 = trunc nuw nsw i64 %15 to i32, !dbg !1828
  br label %60, !dbg !1827

39:                                               ; preds = %31
  %40 = icmp samesign ult i64 %15, 2, !dbg !1829
  br i1 %40, label %41, label %50, !dbg !1829

41:                                               ; preds = %39
  %42 = icmp ne i64 %15, 0, !dbg !1830
  %43 = trunc nuw nsw i64 %15 to i32, !dbg !1831
  %44 = tail call i32 @BattleSide_IsCpu(i32 noundef %43) #12, !dbg !1831
  %45 = icmp eq i32 %44, 0, !dbg !1832
  %46 = or i1 %42, %45, !dbg !1833
  br i1 %46, label %59, label %47, !dbg !1833

47:                                               ; preds = %41
  %48 = tail call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !1834
  %49 = icmp eq i32 %48, 0, !dbg !1835
  br i1 %49, label %65, label %60, !dbg !1836

50:                                               ; preds = %39
  %51 = tail call i32 @BtlChar_GetCount() #12, !dbg !1837
  %52 = sext i32 %51 to i64, !dbg !1838
  %53 = icmp slt i64 %15, %52, !dbg !1838
  br i1 %53, label %54, label %65, !dbg !1839

54:                                               ; preds = %50
  %55 = trunc nuw nsw i64 %15 to i32, !dbg !1840
  %56 = add nsw i32 %55, -2, !dbg !1840
  %57 = tail call i32 @Port_FightPad(i32 noundef %56) #12, !dbg !1840
  %58 = icmp sgt i32 %57, -1, !dbg !1841
  br i1 %58, label %60, label %65, !dbg !1842

59:                                               ; preds = %41
  br i1 %45, label %60, label %65, !dbg !1843

60:                                               ; preds = %37, %59, %54, %47
  %61 = phi i32 [ %38, %37 ], [ %43, %59 ], [ %55, %54 ], [ 0, %47 ], !dbg !1828
  %62 = tail call ptr @BtlChar_Get(i32 noundef %61) #12, !dbg !1828
  %63 = tail call i32 @BtlChar_IsDead(ptr noundef %62) #12, !dbg !1844
  %64 = icmp eq i32 %63, 0, !dbg !1845
  br i1 %64, label %65, label %67, !dbg !1846

65:                                               ; preds = %60, %59, %54, %50, %47, %35, %28
  store i32 -1, ptr %16, align 4, !dbg !1847
  %66 = getelementptr inbounds nuw i32, ptr @sPortWatchWait, i64 %15, !dbg !1849
  store i32 0, ptr %66, align 4, !dbg !1850
  br label %257, !dbg !1851

67:                                               ; preds = %60
  %68 = getelementptr inbounds nuw i32, ptr @sPortWatchWait, i64 %15, !dbg !1852
  %69 = load i32, ptr %68, align 4, !dbg !1852
  %70 = icmp slt i32 %69, 60, !dbg !1854
  br i1 %70, label %71, label %73, !dbg !1855

71:                                               ; preds = %67
  %72 = add nsw i32 %69, 1, !dbg !1856
  store i32 %72, ptr %68, align 4, !dbg !1858
  br label %257, !dbg !1859

73:                                               ; preds = %67
  %74 = load i32, ptr %16, align 4, !dbg !1860
  %75 = icmp slt i32 %74, 0, !dbg !1861
    #dbg_value(i64 %15, !1862, !DIExpression(), !1866)
    #dbg_value(i32 %74, !1865, !DIExpression(), !1866)
  %76 = zext i32 %74 to i64
  %77 = icmp eq i64 %15, %76
  %78 = or i1 %75, %77, !dbg !1868
  br i1 %78, label %86, label %79, !dbg !1868

79:                                               ; preds = %73
  %80 = tail call i32 @BtlChar_GetCount() #12, !dbg !1869
  %81 = icmp ult i32 %74, %80, !dbg !1870
  br i1 %81, label %82, label %86, !dbg !1871

82:                                               ; preds = %79
  %83 = tail call ptr @BtlChar_Get(i32 noundef %74) #12, !dbg !1872
  %84 = tail call i32 @BtlChar_IsDead(ptr noundef %83) #12, !dbg !1873
  %85 = icmp eq i32 %84, 0, !dbg !1874
  br i1 %85, label %93, label %86, !dbg !1875

86:                                               ; preds = %82, %79, %73
  %87 = load i32, ptr %16, align 4, !dbg !1876
  %88 = tail call fastcc i32 @Port_WatchNext(i32 noundef %61, i32 noundef %87) #13, !dbg !1878
  store i32 %88, ptr %16, align 4, !dbg !1879
  %89 = icmp eq i32 %88, %17, !dbg !1880
  br i1 %89, label %257, label %90, !dbg !1882

90:                                               ; preds = %86
  %91 = icmp sgt i32 %17, -1, !dbg !1883
  %92 = zext i1 %91 to i32, !dbg !1885
  tail call void @Port_SpectateLog(i32 noundef %61, i32 noundef %88, i32 noundef %92) #12, !dbg !1886
  br label %257, !dbg !1887

93:                                               ; preds = %82
  %94 = tail call ptr @BtlChar_Get(i32 noundef %61) #12, !dbg !1888
  %95 = getelementptr inbounds nuw i8, ptr %94, i64 4, !dbg !1889
  %96 = load i32, ptr %95, align 4, !dbg !1890
    #dbg_value(i32 %96, !1784, !DIExpression(), !1891)
  %97 = tail call fastcc i32 @Port_TakeoverCandidate(i32 noundef %61) #13, !dbg !1892
    #dbg_value(i32 %97, !1787, !DIExpression(), !1891)
  %98 = icmp sgt i32 %97, -1, !dbg !1893
  br i1 %98, label %101, label %99, !dbg !1896

99:                                               ; preds = %93
  %100 = icmp ult i32 %96, 4
  br i1 %100, label %250, label %257, !dbg !1897

101:                                              ; preds = %93
  %102 = tail call i32 @Port_StoryActive() #12, !dbg !1899
  %103 = icmp eq i32 %102, 0, !dbg !1900
  br i1 %103, label %105, label %104, !dbg !1901

104:                                              ; preds = %101
  tail call void @Port_StoryHandControl(i32 noundef %97) #13, !dbg !1902
  br label %257, !dbg !1904

105:                                              ; preds = %101
  %106 = icmp ult i32 %96, 4
  br i1 %106, label %107, label %257, !dbg !1905

107:                                              ; preds = %105
  %108 = tail call ptr @Port_Pad(i32 noundef %96) #12, !dbg !1906
  %109 = getelementptr inbounds nuw i8, ptr %108, i64 328, !dbg !1907
  %110 = load i32, ptr %109, align 8, !dbg !1907
  %111 = and i32 %110, 256, !dbg !1908
  %112 = icmp eq i32 %111, 0, !dbg !1909
  br i1 %112, label %250, label %113, !dbg !1910

113:                                              ; preds = %107
  %114 = tail call i32 @Port_PadPressed(i32 noundef %96) #12, !dbg !1911
  %115 = and i32 %114, 32768, !dbg !1912
  %116 = icmp eq i32 %115, 0, !dbg !1913
  br i1 %116, label %250, label %117, !dbg !1914

117:                                              ; preds = %113
  %118 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.4, i32 noundef 3) #12, !dbg !1915
    #dbg_value(i32 %205, !1788, !DIExpression(), !1916)
  store i32 1, ptr %32, align 4, !dbg !1917
  %119 = add nuw nsw i32 %96, 2, !dbg !1918
  %120 = zext nneg i32 %97 to i64, !dbg !1919
  %121 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %120, !dbg !1919
  store i32 %119, ptr %121, align 4, !dbg !1920
    #dbg_value(i32 0, !1791, !DIExpression(), !1921)
  %122 = add nuw nsw i64 %15, 1
  %123 = add nuw nsw i32 %97, 1
    #dbg_value(i64 0, !1791, !DIExpression(), !1921)
  %124 = load i32, ptr @sControlTarget, align 16, !dbg !1922
  %125 = zext i32 %124 to i64, !dbg !1925
  %126 = icmp eq i64 %122, %125, !dbg !1925
  br i1 %126, label %127, label %128, !dbg !1926

127:                                              ; preds = %117
  store i32 %123, ptr @sControlTarget, align 16, !dbg !1927
  br label %128, !dbg !1928

128:                                              ; preds = %127, %117
    #dbg_value(i64 1, !1791, !DIExpression(), !1921)
  %129 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 4), align 4, !dbg !1922
  %130 = zext i32 %129 to i64, !dbg !1929
  %131 = icmp eq i64 %122, %130, !dbg !1929
  br i1 %131, label %132, label %133, !dbg !1930

132:                                              ; preds = %128
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 4), align 4, !dbg !1931
  br label %133, !dbg !1928

133:                                              ; preds = %132, %128
    #dbg_value(i64 2, !1791, !DIExpression(), !1921)
  %134 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 8), align 8, !dbg !1922
  %135 = zext i32 %134 to i64, !dbg !1932
  %136 = icmp eq i64 %122, %135, !dbg !1932
  br i1 %136, label %137, label %138, !dbg !1933

137:                                              ; preds = %133
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 8), align 8, !dbg !1934
  br label %138, !dbg !1928

138:                                              ; preds = %137, %133
    #dbg_value(i64 3, !1791, !DIExpression(), !1921)
  %139 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 12), align 4, !dbg !1922
  %140 = zext i32 %139 to i64, !dbg !1935
  %141 = icmp eq i64 %122, %140, !dbg !1935
  br i1 %141, label %142, label %143, !dbg !1936

142:                                              ; preds = %138
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 12), align 4, !dbg !1937
  br label %143, !dbg !1928

143:                                              ; preds = %142, %138
    #dbg_value(i64 4, !1791, !DIExpression(), !1921)
  %144 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 16), align 16, !dbg !1922
  %145 = zext i32 %144 to i64, !dbg !1938
  %146 = icmp eq i64 %122, %145, !dbg !1938
  br i1 %146, label %147, label %148, !dbg !1939

147:                                              ; preds = %143
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 16), align 16, !dbg !1940
  br label %148, !dbg !1928

148:                                              ; preds = %147, %143
    #dbg_value(i64 5, !1791, !DIExpression(), !1921)
  %149 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 20), align 4, !dbg !1922
  %150 = zext i32 %149 to i64, !dbg !1941
  %151 = icmp eq i64 %122, %150, !dbg !1941
  br i1 %151, label %152, label %153, !dbg !1942

152:                                              ; preds = %148
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 20), align 4, !dbg !1943
  br label %153, !dbg !1928

153:                                              ; preds = %152, %148
    #dbg_value(i64 6, !1791, !DIExpression(), !1921)
  %154 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 24), align 8, !dbg !1922
  %155 = zext i32 %154 to i64, !dbg !1944
  %156 = icmp eq i64 %122, %155, !dbg !1944
  br i1 %156, label %157, label %158, !dbg !1945

157:                                              ; preds = %153
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 24), align 8, !dbg !1946
  br label %158, !dbg !1928

158:                                              ; preds = %157, %153
    #dbg_value(i64 7, !1791, !DIExpression(), !1921)
  %159 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 28), align 4, !dbg !1922
  %160 = zext i32 %159 to i64, !dbg !1947
  %161 = icmp eq i64 %122, %160, !dbg !1947
  br i1 %161, label %162, label %163, !dbg !1948

162:                                              ; preds = %158
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 28), align 4, !dbg !1949
  br label %163, !dbg !1928

163:                                              ; preds = %162, %158
    #dbg_value(i64 8, !1791, !DIExpression(), !1921)
  %164 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 32), align 16, !dbg !1922
  %165 = zext i32 %164 to i64, !dbg !1950
  %166 = icmp eq i64 %122, %165, !dbg !1950
  br i1 %166, label %167, label %168, !dbg !1951

167:                                              ; preds = %163
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 32), align 16, !dbg !1952
  br label %168, !dbg !1928

168:                                              ; preds = %167, %163
    #dbg_value(i64 9, !1791, !DIExpression(), !1921)
  %169 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 36), align 4, !dbg !1922
  %170 = zext i32 %169 to i64, !dbg !1953
  %171 = icmp eq i64 %122, %170, !dbg !1953
  br i1 %171, label %172, label %173, !dbg !1954

172:                                              ; preds = %168
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 36), align 4, !dbg !1955
  br label %173, !dbg !1928

173:                                              ; preds = %172, %168
    #dbg_value(i64 10, !1791, !DIExpression(), !1921)
  %174 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 40), align 8, !dbg !1922
  %175 = zext i32 %174 to i64, !dbg !1956
  %176 = icmp eq i64 %122, %175, !dbg !1956
  br i1 %176, label %177, label %178, !dbg !1957

177:                                              ; preds = %173
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 40), align 8, !dbg !1958
  br label %178, !dbg !1928

178:                                              ; preds = %177, %173
    #dbg_value(i64 11, !1791, !DIExpression(), !1921)
  %179 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 44), align 4, !dbg !1922
  %180 = zext i32 %179 to i64, !dbg !1959
  %181 = icmp eq i64 %122, %180, !dbg !1959
  br i1 %181, label %182, label %183, !dbg !1960

182:                                              ; preds = %178
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 44), align 4, !dbg !1961
  br label %183, !dbg !1928

183:                                              ; preds = %182, %178
    #dbg_value(i64 12, !1791, !DIExpression(), !1921)
  %184 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 48), align 16, !dbg !1922
  %185 = zext i32 %184 to i64, !dbg !1962
  %186 = icmp eq i64 %122, %185, !dbg !1962
  br i1 %186, label %187, label %188, !dbg !1963

187:                                              ; preds = %183
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 48), align 16, !dbg !1964
  br label %188, !dbg !1928

188:                                              ; preds = %187, %183
    #dbg_value(i64 13, !1791, !DIExpression(), !1921)
  %189 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 52), align 4, !dbg !1922
  %190 = zext i32 %189 to i64, !dbg !1965
  %191 = icmp eq i64 %122, %190, !dbg !1965
  br i1 %191, label %192, label %193, !dbg !1966

192:                                              ; preds = %188
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 52), align 4, !dbg !1967
  br label %193, !dbg !1928

193:                                              ; preds = %192, %188
    #dbg_value(i64 14, !1791, !DIExpression(), !1921)
  %194 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 56), align 8, !dbg !1922
  %195 = zext i32 %194 to i64, !dbg !1968
  %196 = icmp eq i64 %122, %195, !dbg !1968
  br i1 %196, label %197, label %198, !dbg !1969

197:                                              ; preds = %193
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 56), align 8, !dbg !1970
  br label %198, !dbg !1928

198:                                              ; preds = %197, %193
    #dbg_value(i64 15, !1791, !DIExpression(), !1921)
  %199 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 60), align 4, !dbg !1922
  %200 = zext i32 %199 to i64, !dbg !1971
  %201 = icmp eq i64 %122, %200, !dbg !1971
  br i1 %201, label %202, label %203, !dbg !1972

202:                                              ; preds = %198
  store i32 %123, ptr getelementptr inbounds nuw (i8, ptr @sControlTarget, i64 60), align 4, !dbg !1973
  br label %203, !dbg !1928

203:                                              ; preds = %202, %198
    #dbg_value(i64 16, !1791, !DIExpression(), !1921)
  %204 = tail call i32 @llvm.smax.i32(i32 %118, i32 1), !dbg !1974
  %205 = tail call i32 @llvm.umin.i32(i32 %204, i32 10), !dbg !1976
  %206 = getelementptr inbounds nuw i32, ptr @sControlTarget, i64 %15, !dbg !1978
  store i32 %123, ptr %206, align 4, !dbg !1979
  %207 = getelementptr inbounds nuw i32, ptr @sControlTarget, i64 %120, !dbg !1980
  store i32 0, ptr %207, align 4, !dbg !1981
  %208 = getelementptr inbounds nuw i32, ptr @sPortWatch, i64 %120, !dbg !1982
  store i32 -1, ptr %208, align 4, !dbg !1983
  %209 = getelementptr inbounds nuw i32, ptr @sPortWatchWait, i64 %120, !dbg !1984
  store i32 0, ptr %209, align 4, !dbg !1985
  store i32 0, ptr %18, align 4, !dbg !1986
  %210 = mul nuw nsw i32 %205, 30, !dbg !1987
  %211 = getelementptr inbounds nuw i32, ptr @sControlNotice, i64 %120, !dbg !1988
  store i32 %210, ptr %211, align 4, !dbg !1989
  %212 = tail call ptr @BtlChar_Get(i32 noundef %61) #12, !dbg !1990
    #dbg_value(ptr %212, !587, !DIExpression(), !1991)
  %213 = addrspacecast ptr %212 to ptr addrspace(271), !dbg !1993
  %214 = load i32, ptr addrspace(271) %213, align 4, !dbg !1994
    #dbg_value(i32 %214, !593, !DIExpression(), !1991)
  %215 = icmp ugt i32 %214, 15, !dbg !1995
  br i1 %215, label %229, label %216, !dbg !1996

216:                                              ; preds = %203
  %217 = zext nneg i32 %214 to i64, !dbg !1997
  %218 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %217, !dbg !1997
  %219 = load i32, ptr %218, align 4, !dbg !1997
  %220 = icmp eq i32 %219, 0, !dbg !1998
  br i1 %220, label %229, label %221, !dbg !1999

221:                                              ; preds = %216
  %222 = icmp eq i32 %219, 1, !dbg !2000
  %223 = zext i1 %222 to i32, !dbg !2001
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 4728, !dbg !2002
  store i32 %223, ptr addrspace(271) %224, align 4, !dbg !2003
  %225 = icmp sgt i32 %219, 1, !dbg !2004
  br i1 %225, label %226, label %229, !dbg !2005

226:                                              ; preds = %221
  %227 = add nsw i32 %219, -2, !dbg !2006
  %228 = getelementptr inbounds nuw i8, ptr addrspace(271) %213, i32 4, !dbg !2007
  store i32 %227, ptr addrspace(271) %228, align 4, !dbg !2008
  br label %229, !dbg !2007

229:                                              ; preds = %226, %221, %216, %203
  %230 = tail call ptr @BtlChar_Get(i32 noundef %97) #12, !dbg !2009
    #dbg_value(ptr %230, !587, !DIExpression(), !2010)
  %231 = addrspacecast ptr %230 to ptr addrspace(271), !dbg !2012
  %232 = load i32, ptr addrspace(271) %231, align 4, !dbg !2013
    #dbg_value(i32 %232, !593, !DIExpression(), !2010)
  %233 = icmp ugt i32 %232, 15, !dbg !2014
  br i1 %233, label %247, label %234, !dbg !2015

234:                                              ; preds = %229
  %235 = zext nneg i32 %232 to i64, !dbg !2016
  %236 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %235, !dbg !2016
  %237 = load i32, ptr %236, align 4, !dbg !2016
  %238 = icmp eq i32 %237, 0, !dbg !2017
  br i1 %238, label %247, label %239, !dbg !2018

239:                                              ; preds = %234
  %240 = icmp eq i32 %237, 1, !dbg !2019
  %241 = zext i1 %240 to i32, !dbg !2020
  %242 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 4728, !dbg !2021
  store i32 %241, ptr addrspace(271) %242, align 4, !dbg !2022
  %243 = icmp sgt i32 %237, 1, !dbg !2023
  br i1 %243, label %244, label %247, !dbg !2024

244:                                              ; preds = %239
  %245 = add nsw i32 %237, -2, !dbg !2025
  %246 = getelementptr inbounds nuw i8, ptr addrspace(271) %231, i32 4, !dbg !2026
  store i32 %245, ptr addrspace(271) %246, align 4, !dbg !2027
  br label %247, !dbg !2026

247:                                              ; preds = %244, %239, %234, %229
  %248 = tail call ptr @BtlChar_Get(i32 noundef %97) #12, !dbg !2028
  tail call void @BtlInput_Init(ptr noundef %248) #12, !dbg !2030
  %249 = tail call ptr @BtlChar_Get(i32 noundef %97) #12, !dbg !2031
  tail call void @BtlAct_ClearQueue(ptr noundef %249) #12, !dbg !2032
  tail call void @Port_SpectateLog(i32 noundef %61, i32 noundef %97, i32 noundef 3) #12, !dbg !2033
  br label %257

250:                                              ; preds = %113, %107, %99
  %251 = tail call i32 @Port_PadPressed(i32 noundef %96) #12, !dbg !2034
  %252 = and i32 %251, 4, !dbg !2035
  %253 = icmp eq i32 %252, 0, !dbg !2036
  br i1 %253, label %257, label %254, !dbg !2037

254:                                              ; preds = %250
  %255 = load i32, ptr %16, align 4, !dbg !2038
  %256 = tail call fastcc i32 @Port_WatchNext(i32 noundef %61, i32 noundef %255) #13, !dbg !2040
  store i32 %256, ptr %16, align 4, !dbg !2041
  tail call void @Port_SpectateLog(i32 noundef %61, i32 noundef %256, i32 noundef 2) #12, !dbg !2042
  br label %257, !dbg !2043

257:                                              ; preds = %254, %250, %247, %105, %104, %99, %90, %86, %71, %65, %26
  %258 = add nuw nsw i64 %15, 1, !dbg !2044
    #dbg_value(i64 %258, !1778, !DIExpression(), !1793)
  %259 = tail call i32 @BtlChar_GetCount() #12, !dbg !1795
  %260 = sext i32 %259 to i64, !dbg !2045
  %261 = icmp slt i64 %258, %260, !dbg !2045
  %262 = icmp samesign ult i64 %15, 15, !dbg !2046
  %263 = select i1 %261, i1 %262, i1 false, !dbg !2046
  br i1 %263, label %14, label %264, !dbg !2047, !llvm.loop !2048

264:                                              ; preds = %257, %0
  %265 = icmp slt i32 %11, 3, !dbg !2051
  br i1 %265, label %269, label %266, !dbg !2053

266:                                              ; preds = %264
    #dbg_value(i32 0, !1687, !DIExpression(), !1777)
  %267 = tail call i32 @llvm.umin.i32(i32 %11, i32 16), !dbg !2054
  %268 = zext nneg i32 %267 to i64, !dbg !2055
  br label %273, !dbg !2056

269:                                              ; preds = %264
  store i32 1, ptr @gPortTarget, align 16, !dbg !2057
  store i32 0, ptr getelementptr inbounds nuw (i8, ptr @gPortTarget, i64 4), align 4, !dbg !2059
  br label %632, !dbg !2060

270:                                              ; preds = %583
    #dbg_value(i64 0, !1687, !DIExpression(), !1777)
    #dbg_value(i64 0, !80, !DIExpression(), !2061)
    #dbg_value(i64 0, !292, !DIExpression(), !2065)
  %271 = load i32, ptr @sControlOwner, align 16, !dbg !2067
  %272 = icmp eq i32 %271, 0, !dbg !2068
  br i1 %272, label %588, label %586, !dbg !2069

273:                                              ; preds = %266, %583
  %274 = phi i64 [ 0, %266 ], [ %584, %583 ]
    #dbg_value(i64 %274, !1687, !DIExpression(), !1777)
  %275 = trunc nuw nsw i64 %274 to i32, !dbg !2070
  %276 = call ptr @BtlChar_Get(i32 noundef %275) #12, !dbg !2070
    #dbg_value(ptr addrspace(271) poison, !1689, !DIExpression(), !1775)
  %277 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %274, !dbg !2071
  %278 = load i32, ptr %277, align 4, !dbg !2072
    #dbg_value(i32 %278, !1692, !DIExpression(), !1775)
    #dbg_value(i32 -1, !1693, !DIExpression(), !1775)
    #dbg_value(float 0.000000e+00, !1694, !DIExpression(), !1775)
    #dbg_value(float -1.000000e+00, !1695, !DIExpression(), !1775)
  call void @llvm.lifetime.start.p0(ptr nonnull %10) #14, !dbg !2073
  %279 = icmp slt i32 %278, %11, !dbg !2074
  br i1 %279, label %280, label %289, !dbg !2076

280:                                              ; preds = %273
  %281 = call i32 @Port_IsEnemy(i32 noundef %275, i32 noundef %278) #13, !dbg !2077
  %282 = icmp eq i32 %281, 0, !dbg !2078
  br i1 %282, label %289, label %283, !dbg !2079

283:                                              ; preds = %280
  %284 = icmp sgt i32 %278, -1, !dbg !2080
  br i1 %284, label %285, label %290, !dbg !2081

285:                                              ; preds = %283
  %286 = call ptr @BtlChar_Get(i32 noundef %278) #12, !dbg !2082
  %287 = call i32 @BtlChar_IsDead(ptr noundef %286) #12, !dbg !2083
  %288 = icmp eq i32 %287, 0, !dbg !2084
  br i1 %288, label %290, label %289, !dbg !2085

289:                                              ; preds = %285, %280, %273
    #dbg_value(i32 -1, !1692, !DIExpression(), !1775)
  br label %290, !dbg !2086

290:                                              ; preds = %283, %285, %289
  %291 = phi i32 [ -1, %289 ], [ %278, %285 ], [ %278, %283 ], !dbg !1775
    #dbg_value(i32 %291, !1692, !DIExpression(), !1775)
    #dbg_assign(i1 poison, !1757, !DIExpression(), !1773, ptr %9, !DIExpression(), !2088)
    #dbg_value(i64 %274, !1738, !DIExpression(), !1770)
  %292 = call ptr @BtlChar_Get(i32 noundef range(i32 -2147483648, 16) %275) #12, !dbg !2089
    #dbg_value(ptr addrspace(271) poison, !1739, !DIExpression(), !1770)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #14, !dbg !2090
  store i32 0, ptr %6, align 4, !dbg !2091, !DIAssignID !2092
    #dbg_assign(i32 0, !1742, !DIExpression(), !2092, ptr %6, !DIExpression(), !1770)
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #14, !dbg !2090
  call void @llvm.lifetime.start.p0(ptr nonnull %8) #14, !dbg !2093
    #dbg_value(i64 %274, !292, !DIExpression(), !2094)
  %293 = getelementptr inbounds nuw i32, ptr @sControlOwner, i64 %274, !dbg !2097
  %294 = load i32, ptr %293, align 4, !dbg !2097
  %295 = icmp eq i32 %294, 0, !dbg !2098
  br i1 %295, label %298, label %296, !dbg !2099

296:                                              ; preds = %290
  %297 = icmp sgt i32 %294, 1, !dbg !2100
  br i1 %297, label %318, label %481, !dbg !2101

298:                                              ; preds = %290
  %299 = icmp samesign ult i64 %274, 2, !dbg !2102
  br i1 %299, label %300, label %308, !dbg !2102

300:                                              ; preds = %298
  %301 = icmp ne i64 %274, 0, !dbg !2103
  %302 = call i32 @BattleSide_IsCpu(i32 noundef range(i32 -2147483648, 16) %275) #12, !dbg !2104
  %303 = icmp eq i32 %302, 0, !dbg !2105
  %304 = or i1 %301, %303, !dbg !2106
  br i1 %304, label %317, label %305, !dbg !2106

305:                                              ; preds = %300
  %306 = call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !2107
  %307 = icmp eq i32 %306, 0, !dbg !2108
  br i1 %307, label %481, label %318, !dbg !2109

308:                                              ; preds = %298
  %309 = call i32 @BtlChar_GetCount() #12, !dbg !2110
  %310 = sext i32 %309 to i64, !dbg !2111
  %311 = icmp slt i64 %274, %310, !dbg !2111
  br i1 %311, label %312, label %481, !dbg !2112

312:                                              ; preds = %308
  %313 = trunc i64 %274 to i32, !dbg !2113
  %314 = add i32 %313, -2, !dbg !2113
  %315 = call i32 @Port_FightPad(i32 noundef %314) #12, !dbg !2113
  %316 = icmp sgt i32 %315, -1, !dbg !2114
  br i1 %316, label %318, label %481, !dbg !2115

317:                                              ; preds = %300
  br i1 %303, label %318, label %481, !dbg !2116

318:                                              ; preds = %317, %312, %305, %296
  %319 = call i32 @BtlInput_IsPressed(ptr noundef %292, i32 noundef 1024) #12, !dbg !2117
  %320 = icmp eq i32 %319, 0, !dbg !2118
  br i1 %320, label %321, label %327, !dbg !2119

321:                                              ; preds = %318
  %322 = call i32 @BtlInput_IsPressed(ptr noundef %292, i32 noundef 256) #12, !dbg !2120
  %323 = icmp eq i32 %322, 0, !dbg !2121
  br i1 %323, label %324, label %327, !dbg !2122

324:                                              ; preds = %321
  %325 = call i32 @Port_TargetTestFlick(i32 noundef range(i32 -2147483648, 16) %275) #12, !dbg !2123
    #dbg_value(i32 %325, !1740, !DIExpression(), !1770)
  %326 = icmp eq i32 %325, 0, !dbg !2124
  br i1 %326, label %424, label %327, !dbg !2125

327:                                              ; preds = %324, %321, %318
  %328 = phi i32 [ %325, %324 ], [ -1, %321 ], [ 1, %318 ]
    #dbg_assign(i1 poison, !1721, !DIExpression(), !1768, ptr %5, !DIExpression(), !1732)
    #dbg_value(i64 %274, !1708, !DIExpression(), !1732)
    #dbg_value(i32 %328, !1709, !DIExpression(), !1732)
  %329 = call i32 @BtlChar_GetCount() #12, !dbg !2126
    #dbg_value(i32 %329, !1710, !DIExpression(), !1732)
    #dbg_value(i32 -1, !1712, !DIExpression(), !1732)
    #dbg_value(i32 -1, !1713, !DIExpression(), !1732)
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #14, !dbg !2127
  store i32 32768, ptr %1, align 4, !dbg !2128, !DIAssignID !2129
    #dbg_assign(i32 32768, !1705, !DIExpression(), !2129, ptr %1, !DIExpression(), !1732)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !2127
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !2127
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #14, !dbg !2127
    #dbg_value(i64 %274, !934, !DIExpression(), !2130)
  %330 = getelementptr inbounds nuw i32, ptr @sPortLock, i64 %274, !dbg !2132
  %331 = load i32, ptr %330, align 4, !dbg !2132
  %332 = add nsw i32 %331, -1, !dbg !2133
    #dbg_value(i32 %332, !937, !DIExpression(), !2130)
  %333 = icmp sgt i32 %331, 0, !dbg !2134
  br i1 %333, label %334, label %347, !dbg !2135

334:                                              ; preds = %327
  %335 = call i32 @BtlChar_GetCount() #12, !dbg !2136
  %336 = icmp sgt i32 %331, %335, !dbg !2137
  br i1 %336, label %347, label %337, !dbg !2138

337:                                              ; preds = %334
  %338 = call i32 @Port_IsEnemy(i32 noundef range(i32 -2147483648, 16) %275, i32 noundef %332) #13, !dbg !2139
  %339 = icmp eq i32 %338, 0, !dbg !2140
  br i1 %339, label %347, label %340, !dbg !2141

340:                                              ; preds = %337
  %341 = call ptr @BtlChar_Get(i32 noundef %332) #12, !dbg !2142
  %342 = call i32 @BtlChar_IsDead(ptr noundef %341) #12, !dbg !2143
  %343 = icmp eq i32 %342, 0, !dbg !2144
  br i1 %343, label %344, label %347, !dbg !2145

344:                                              ; preds = %340
  %345 = load i32, ptr %330, align 4, !dbg !2146
  %346 = add nsw i32 %345, -1, !dbg !2147
  br label %349, !dbg !2148

347:                                              ; preds = %340, %337, %334, %327
  %348 = load i32, ptr %277, align 4, !dbg !2149
  br label %349, !dbg !2148

349:                                              ; preds = %347, %344
  %350 = phi i32 [ %346, %344 ], [ %348, %347 ], !dbg !2150
    #dbg_value(i32 %350, !1717, !DIExpression(), !1732)
    #dbg_value(i32 0, !1718, !DIExpression(), !1732)
    #dbg_value(i32 0, !1719, !DIExpression(), !1732)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #14, !dbg !2151
  %351 = icmp ult i32 %350, %329, !dbg !2152
  br i1 %351, label %352, label %357, !dbg !2153

352:                                              ; preds = %349
    #dbg_value(ptr %5, !1722, !DIExpression(), !2154)
  %353 = call ptr @BtlChar_Get(i32 noundef %350) #12, !dbg !2155
    #dbg_value(ptr %353, !1726, !DIExpression(), !2154)
  call void @BtlChar_GetSnapPos(ptr noundef %353, ptr noundef nonnull %5, i32 noundef 6) #12, !dbg !2156
  %354 = call i32 @Port_ProjectPoint(ptr noundef nonnull %5, ptr noundef nonnull %1, ptr noundef nonnull %2) #12, !dbg !2157
  %355 = icmp eq i32 %354, 0, !dbg !2159
  br i1 %355, label %356, label %357, !dbg !2160

356:                                              ; preds = %352
  store i32 32768, ptr %1, align 4, !dbg !2161, !DIAssignID !2163
    #dbg_assign(i32 32768, !1705, !DIExpression(), !2163, ptr %1, !DIExpression(), !1732)
  br label %357, !dbg !2164

357:                                              ; preds = %356, %352, %349
    #dbg_value(i32 0, !1711, !DIExpression(), !1732)
    #dbg_value(i32 -1, !1712, !DIExpression(), !1732)
    #dbg_value(i32 -1, !1713, !DIExpression(), !1732)
    #dbg_value(i32 0, !1718, !DIExpression(), !1732)
    #dbg_value(i32 0, !1719, !DIExpression(), !1732)
  %358 = icmp sgt i32 %329, 0, !dbg !2165
  br i1 %358, label %360, label %359, !dbg !2166

359:                                              ; preds = %357
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #14, !dbg !2167
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #14, !dbg !2167
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !2167
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !2167
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #14, !dbg !2167
    #dbg_value(i32 -1, !1741, !DIExpression(), !1770)
  br label %424, !dbg !2168

360:                                              ; preds = %357
  %361 = shl nsw i32 %328, 20
  br label %362, !dbg !2166

362:                                              ; preds = %407, %360
  %363 = phi i32 [ 0, %360 ], [ %412, %407 ]
  %364 = phi i32 [ -1, %360 ], [ %411, %407 ]
  %365 = phi i32 [ -1, %360 ], [ %410, %407 ]
  %366 = phi i32 [ 0, %360 ], [ %409, %407 ]
  %367 = phi i32 [ 0, %360 ], [ %408, %407 ]
    #dbg_value(i32 %363, !1711, !DIExpression(), !1732)
    #dbg_value(i32 %364, !1712, !DIExpression(), !1732)
    #dbg_value(i32 %365, !1713, !DIExpression(), !1732)
    #dbg_value(i32 %366, !1718, !DIExpression(), !1732)
    #dbg_value(i32 %367, !1719, !DIExpression(), !1732)
  %368 = icmp eq i32 %363, %350, !dbg !2169
  br i1 %368, label %407, label %369, !dbg !2171

369:                                              ; preds = %362
  %370 = call i32 @Port_IsEnemy(i32 noundef range(i32 -2147483648, 16) %275, i32 noundef %363) #13, !dbg !2172
  %371 = icmp eq i32 %370, 0, !dbg !2173
  br i1 %371, label %407, label %372, !dbg !2174

372:                                              ; preds = %369
  %373 = call ptr @BtlChar_Get(i32 noundef %363) #12, !dbg !2175
  %374 = call i32 @BtlChar_IsDead(ptr noundef %373) #12, !dbg !2176
  %375 = icmp eq i32 %374, 0, !dbg !2177
  br i1 %375, label %376, label %407, !dbg !2178

376:                                              ; preds = %372
    #dbg_value(ptr %5, !1727, !DIExpression(), !2179)
  %377 = call ptr @BtlChar_Get(i32 noundef %363) #12, !dbg !2180
    #dbg_value(ptr %377, !1731, !DIExpression(), !2179)
  call void @BtlChar_GetSnapPos(ptr noundef %377, ptr noundef nonnull %5, i32 noundef 6) #12, !dbg !2181
  %378 = call i32 @Port_ProjectPoint(ptr noundef nonnull %5, ptr noundef nonnull %3, ptr noundef nonnull %4) #12, !dbg !2182
  %379 = icmp eq i32 %378, 0, !dbg !2184
  br i1 %379, label %383, label %380, !dbg !2185

380:                                              ; preds = %376
  %381 = load i32, ptr %3, align 4, !dbg !2186
  %382 = load i32, ptr %1, align 4, !dbg !2187
  br label %386, !dbg !2185

383:                                              ; preds = %376
  %384 = load i32, ptr %1, align 4, !dbg !2188
  %385 = add nsw i32 %384, %361, !dbg !2190
  store i32 %385, ptr %3, align 4, !dbg !2191, !DIAssignID !2192
    #dbg_assign(i32 %385, !1715, !DIExpression(), !2192, ptr %3, !DIExpression(), !1732)
  br label %386, !dbg !2193

386:                                              ; preds = %383, %380
  %387 = phi i32 [ %382, %380 ], [ %384, %383 ], !dbg !2187
  %388 = phi i32 [ %381, %380 ], [ %385, %383 ], !dbg !2186
  %389 = sub nsw i32 %388, %387, !dbg !2194
  %390 = mul nsw i32 %389, %328, !dbg !2195
    #dbg_value(i32 %390, !1720, !DIExpression(), !1732)
  %391 = icmp sgt i32 %390, -1, !dbg !2196
  br i1 %391, label %392, label %398, !dbg !2198

392:                                              ; preds = %386
  %393 = icmp slt i32 %364, 0, !dbg !2199
  %394 = icmp slt i32 %390, %366
  %395 = select i1 %393, i1 true, i1 %394, !dbg !2200
  %396 = select i1 %395, i32 %390, i32 %366, !dbg !2200
  %397 = select i1 %395, i32 %363, i32 %364, !dbg !2200
  br label %398, !dbg !2200

398:                                              ; preds = %392, %386
  %399 = phi i32 [ %366, %386 ], [ %396, %392 ], !dbg !1732
  %400 = phi i32 [ %364, %386 ], [ %397, %392 ], !dbg !1732
    #dbg_value(i32 %400, !1712, !DIExpression(), !1732)
    #dbg_value(i32 %399, !1718, !DIExpression(), !1732)
  %401 = icmp slt i32 %365, 0, !dbg !2201
  %402 = icmp slt i32 %390, %367
  %403 = select i1 %401, i1 true, i1 %402, !dbg !2203
  %404 = select i1 %403, i32 %390, i32 %367, !dbg !2203
  %405 = select i1 %403, i32 %363, i32 %365, !dbg !2203
  %406 = freeze i32 %400, !dbg !2204
  br label %407, !dbg !2203

407:                                              ; preds = %398, %372, %369, %362
  %408 = phi i32 [ %367, %362 ], [ %367, %372 ], [ %367, %369 ], [ %404, %398 ], !dbg !1732
  %409 = phi i32 [ %366, %362 ], [ %366, %372 ], [ %366, %369 ], [ %399, %398 ], !dbg !1732
  %410 = phi i32 [ %365, %362 ], [ %365, %372 ], [ %365, %369 ], [ %405, %398 ], !dbg !1732
  %411 = phi i32 [ %364, %362 ], [ %364, %372 ], [ %364, %369 ], [ %406, %398 ], !dbg !1732
    #dbg_value(i32 %411, !1712, !DIExpression(), !1732)
    #dbg_value(i32 %410, !1713, !DIExpression(), !1732)
    #dbg_value(i32 %409, !1718, !DIExpression(), !1732)
    #dbg_value(i32 %408, !1719, !DIExpression(), !1732)
  %412 = add nuw nsw i32 %363, 1, !dbg !2205
    #dbg_value(i32 %412, !1711, !DIExpression(), !1732)
  %413 = icmp eq i32 %412, %329, !dbg !2206
  br i1 %413, label %414, label %362, !dbg !2207, !llvm.loop !2208

414:                                              ; preds = %407
  %415 = icmp slt i32 %411, 0, !dbg !2204
  %416 = select i1 %415, i32 %410, i32 %411, !dbg !2211
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #14, !dbg !2167
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #14, !dbg !2167
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !2167
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !2167
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #14, !dbg !2167
    #dbg_value(i32 %416, !1741, !DIExpression(), !1770)
  %417 = icmp sgt i32 %416, -1, !dbg !2212
  br i1 %417, label %418, label %424, !dbg !2213

418:                                              ; preds = %414
  %419 = add nuw nsw i32 %416, 1, !dbg !2214
  store i32 %419, ptr %330, align 4, !dbg !2215
  %420 = getelementptr inbounds nuw i32, ptr @sPortLockAuto, i64 %274, !dbg !2216
  store i32 0, ptr %420, align 4, !dbg !2217
    #dbg_value(ptr %8, !1745, !DIExpression(), !2218)
  %421 = call ptr @BtlChar_Get(i32 noundef %416) #12, !dbg !2219
    #dbg_value(ptr %421, !1749, !DIExpression(), !2218)
  call void @BtlChar_GetSnapPos(ptr noundef %421, ptr noundef nonnull %8, i32 noundef 6) #12, !dbg !2220
  %422 = call i32 @Port_ProjectPoint(ptr noundef nonnull %8, ptr noundef nonnull %6, ptr noundef nonnull %7) #12, !dbg !2221
  %423 = load i32, ptr %6, align 4, !dbg !2222
  call void @Port_TargetLog(i32 noundef range(i32 -2147483648, 16) %275, i32 noundef %416, i32 noundef %423, i32 noundef 1) #12, !dbg !2223
  br label %424, !dbg !2224

424:                                              ; preds = %418, %414, %359, %324
  %425 = getelementptr inbounds nuw i32, ptr @sPortLock, i64 %274, !dbg !2225
  %426 = load i32, ptr %425, align 4, !dbg !2225
  %427 = icmp eq i32 %426, 0, !dbg !2227
  br i1 %427, label %447, label %428, !dbg !2228

428:                                              ; preds = %424
    #dbg_value(i64 %274, !934, !DIExpression(), !2229)
  %429 = add nsw i32 %426, -1, !dbg !2231
    #dbg_value(i32 %429, !937, !DIExpression(), !2229)
  %430 = icmp sgt i32 %426, 0, !dbg !2232
  br i1 %430, label %431, label %441, !dbg !2233

431:                                              ; preds = %428
  %432 = call i32 @BtlChar_GetCount() #12, !dbg !2234
  %433 = icmp sgt i32 %426, %432, !dbg !2235
  br i1 %433, label %441, label %434, !dbg !2236

434:                                              ; preds = %431
  %435 = call i32 @Port_IsEnemy(i32 noundef range(i32 -2147483648, 16) %275, i32 noundef %429) #13, !dbg !2237
  %436 = icmp eq i32 %435, 0, !dbg !2238
  br i1 %436, label %441, label %437, !dbg !2239

437:                                              ; preds = %434
  %438 = call ptr @BtlChar_Get(i32 noundef %429) #12, !dbg !2240
  %439 = call i32 @BtlChar_IsDead(ptr noundef %438) #12, !dbg !2241
  %440 = icmp eq i32 %439, 0, !dbg !2242
  br i1 %440, label %444, label %441, !dbg !2243

441:                                              ; preds = %437, %434, %431, %428
  %442 = load i32, ptr %425, align 4, !dbg !2244
  %443 = add nsw i32 %442, -1, !dbg !2246
  call void @Port_TargetLog(i32 noundef range(i32 -2147483648, 16) %275, i32 noundef %443, i32 noundef 0, i32 noundef 0) #12, !dbg !2247
  store i32 0, ptr %425, align 4, !dbg !2248
  br label %447, !dbg !2249

444:                                              ; preds = %437
  %445 = load i32, ptr %425, align 4, !dbg !2250
  %446 = icmp eq i32 %445, 0, !dbg !2251
  br i1 %446, label %447, label %481, !dbg !2252

447:                                              ; preds = %444, %441, %424
  %448 = call i32 @BtlChar_GetCount() #12, !dbg !2253
    #dbg_value(i32 %448, !1750, !DIExpression(), !2088)
    #dbg_value(i32 -1, !1754, !DIExpression(), !2088)
    #dbg_value(float 0.000000e+00, !1755, !DIExpression(), !2088)
  call void @llvm.lifetime.start.p0(ptr nonnull %9) #14, !dbg !2254
    #dbg_value(i32 0, !1753, !DIExpression(), !2088)
  %449 = icmp sgt i32 %448, 0, !dbg !2255
  br i1 %449, label %450, label %480, !dbg !2256

450:                                              ; preds = %447, %470
  %451 = phi i32 [ %473, %470 ], [ 0, %447 ]
  %452 = phi i32 [ %472, %470 ], [ -1, %447 ]
  %453 = phi float [ %471, %470 ], [ 0.000000e+00, %447 ]
    #dbg_value(i32 %451, !1753, !DIExpression(), !2088)
    #dbg_value(i32 %452, !1754, !DIExpression(), !2088)
    #dbg_value(float %453, !1755, !DIExpression(), !2088)
  %454 = call i32 @Port_IsEnemy(i32 noundef range(i32 -2147483648, 16) %275, i32 noundef %451) #13, !dbg !2257
  %455 = icmp eq i32 %454, 0, !dbg !2259
  br i1 %455, label %470, label %456, !dbg !2260

456:                                              ; preds = %450
  %457 = call ptr @BtlChar_Get(i32 noundef %451) #12, !dbg !2261
  %458 = call i32 @BtlChar_IsDead(ptr noundef %457) #12, !dbg !2262
  %459 = icmp eq i32 %458, 0, !dbg !2263
  br i1 %459, label %460, label %470, !dbg !2264

460:                                              ; preds = %456
  %461 = call ptr @BtlChar_GetPos(ptr noundef %292) #12, !dbg !2265
    #dbg_value(ptr %461, !1758, !DIExpression(), !2266)
  %462 = call ptr @BtlChar_Get(i32 noundef %451) #12, !dbg !2267
  %463 = call ptr @BtlChar_GetPos(ptr noundef %462) #12, !dbg !2268
    #dbg_value(ptr %463, !1762, !DIExpression(), !2266)
    #dbg_value(ptr %9, !1763, !DIExpression(), !2266)
  call void @Vec4_Sub(ptr noundef nonnull %9, ptr noundef %463, ptr noundef %461) #12, !dbg !2269
  %464 = call float @Vec3_Length(ptr noundef nonnull %9) #12, !dbg !2270
    #dbg_value(float %464, !1756, !DIExpression(), !2088)
  %465 = icmp slt i32 %452, 0, !dbg !2271
  %466 = fcmp olt float %464, %453
  %467 = select i1 %465, i1 true, i1 %466, !dbg !2273
  %468 = select i1 %467, float %464, float %453, !dbg !2273
  %469 = select i1 %467, i32 %451, i32 %452, !dbg !2273
  br label %470, !dbg !2273

470:                                              ; preds = %460, %456, %450
  %471 = phi float [ %453, %456 ], [ %453, %450 ], [ %468, %460 ], !dbg !2088
  %472 = phi i32 [ %452, %456 ], [ %452, %450 ], [ %469, %460 ], !dbg !2088
    #dbg_value(i32 %472, !1754, !DIExpression(), !2088)
    #dbg_value(float %471, !1755, !DIExpression(), !2088)
  %473 = add nuw nsw i32 %451, 1, !dbg !2274
    #dbg_value(i32 %473, !1753, !DIExpression(), !2088)
  %474 = icmp eq i32 %473, %448, !dbg !2275
  br i1 %474, label %475, label %450, !dbg !2276, !llvm.loop !2277

475:                                              ; preds = %470
  %476 = icmp sgt i32 %472, -1, !dbg !2280
  br i1 %476, label %477, label %480, !dbg !2282

477:                                              ; preds = %475
  %478 = add nuw nsw i32 %472, 1, !dbg !2283
  store i32 %478, ptr %425, align 4, !dbg !2285
  %479 = getelementptr inbounds nuw i32, ptr @sPortLockAuto, i64 %274, !dbg !2286
  store i32 1, ptr %479, align 4, !dbg !2287
  br label %480, !dbg !2288

480:                                              ; preds = %477, %475, %447
  call void @llvm.lifetime.end.p0(ptr nonnull %9) #14, !dbg !2289
  br label %481, !dbg !2290

481:                                              ; preds = %296, %305, %308, %312, %317, %444, %480
  call void @llvm.lifetime.end.p0(ptr nonnull %8) #14, !dbg !2291
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #14, !dbg !2291
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #14, !dbg !2291
  %482 = call i32 @Port_SequencePartner(i32 noundef %275) #12, !dbg !2292
  %483 = icmp sgt i32 %482, -1, !dbg !2294
  br i1 %483, label %484, label %487, !dbg !2295

484:                                              ; preds = %481
  %485 = call i32 @Port_SequencePartner(i32 noundef %275) #12, !dbg !2296
  store i32 %485, ptr %277, align 4, !dbg !2298
  %486 = getelementptr inbounds nuw i32, ptr @sPortTargetHold, i64 %274, !dbg !2299
  store i32 120, ptr %486, align 4, !dbg !2300
  br label %583, !dbg !2301

487:                                              ; preds = %481
  %488 = call i32 @Port_ClashPartner(i32 noundef %275) #12, !dbg !2302
  %489 = icmp sgt i32 %488, -1, !dbg !2304
  br i1 %489, label %490, label %493, !dbg !2305

490:                                              ; preds = %487
  %491 = call i32 @Port_ClashPartner(i32 noundef %275) #12, !dbg !2306
  store i32 %491, ptr %277, align 4, !dbg !2308
  %492 = getelementptr inbounds nuw i32, ptr @sPortTargetHold, i64 %274, !dbg !2309
  store i32 120, ptr %492, align 4, !dbg !2310
  br label %583, !dbg !2311

493:                                              ; preds = %487
  %494 = icmp sgt i32 %291, -1, !dbg !2312
  br i1 %494, label %495, label %504, !dbg !2314

495:                                              ; preds = %493
  %496 = call i32 @BtlAct_GetCurrent(ptr noundef %276) #12, !dbg !2315
  %497 = call i32 @BtlAct_IsTechniqueId(i32 noundef %496) #12, !dbg !2316
  %498 = icmp eq i32 %497, 0, !dbg !2317
  br i1 %498, label %499, label %502, !dbg !2318

499:                                              ; preds = %495
  %500 = call i32 @BtlAct_GetCurrent(ptr noundef %276) #12, !dbg !2319
  %501 = icmp sgt i32 %500, 306, !dbg !2320
  br i1 %501, label %502, label %504, !dbg !2321

502:                                              ; preds = %499, %495
  %503 = getelementptr inbounds nuw i32, ptr @sPortTargetHold, i64 %274, !dbg !2322
  store i32 120, ptr %503, align 4, !dbg !2324
  br label %583, !dbg !2325

504:                                              ; preds = %499, %493
    #dbg_value(i64 %274, !934, !DIExpression(), !2326)
  %505 = getelementptr inbounds nuw i32, ptr @sPortLock, i64 %274, !dbg !2329
  %506 = load i32, ptr %505, align 4, !dbg !2329
  %507 = add nsw i32 %506, -1, !dbg !2330
    #dbg_value(i32 %507, !937, !DIExpression(), !2326)
  %508 = icmp sgt i32 %506, 0, !dbg !2331
  br i1 %508, label %509, label %523, !dbg !2332

509:                                              ; preds = %504
  %510 = call i32 @BtlChar_GetCount() #12, !dbg !2333
  %511 = icmp sgt i32 %506, %510, !dbg !2334
  br i1 %511, label %523, label %512, !dbg !2335

512:                                              ; preds = %509
  %513 = call i32 @Port_IsEnemy(i32 noundef %275, i32 noundef %507) #13, !dbg !2336
  %514 = icmp eq i32 %513, 0, !dbg !2337
  br i1 %514, label %523, label %515, !dbg !2338

515:                                              ; preds = %512
  %516 = call ptr @BtlChar_Get(i32 noundef %507) #12, !dbg !2339
  %517 = call i32 @BtlChar_IsDead(ptr noundef %516) #12, !dbg !2340
  %518 = icmp eq i32 %517, 0, !dbg !2341
  br i1 %518, label %519, label %523, !dbg !2342

519:                                              ; preds = %515
  %520 = load i32, ptr %505, align 4, !dbg !2343
  %521 = add nsw i32 %520, -1, !dbg !2345
  store i32 %521, ptr %277, align 4, !dbg !2346
  %522 = getelementptr inbounds nuw i32, ptr @sPortTargetHold, i64 %274, !dbg !2347
  store i32 0, ptr %522, align 4, !dbg !2348
  br label %583, !dbg !2349

523:                                              ; preds = %504, %509, %512, %515
  br i1 %494, label %524, label %528, !dbg !2350

524:                                              ; preds = %523
  %525 = getelementptr inbounds nuw i32, ptr @sPortTargetHold, i64 %274, !dbg !2352
  %526 = load i32, ptr %525, align 4, !dbg !2352
  %527 = icmp sgt i32 %526, 0, !dbg !2353
  br i1 %527, label %529, label %528, !dbg !2354

528:                                              ; preds = %523, %524
  br label %531, !dbg !2355

529:                                              ; preds = %524
  %530 = add nsw i32 %526, -1, !dbg !2356
  store i32 %530, ptr %525, align 4, !dbg !2358
  br label %583, !dbg !2359

531:                                              ; preds = %528, %554
  %532 = phi i32 [ %558, %554 ], [ 0, %528 ]
  %533 = phi float [ %557, %554 ], [ -1.000000e+00, %528 ]
  %534 = phi float [ %556, %554 ], [ 0.000000e+00, %528 ]
  %535 = phi i32 [ %555, %554 ], [ -1, %528 ]
    #dbg_value(i32 %532, !1688, !DIExpression(), !1777)
    #dbg_value(float %533, !1695, !DIExpression(), !1775)
    #dbg_value(float %534, !1694, !DIExpression(), !1775)
    #dbg_value(i32 %535, !1693, !DIExpression(), !1775)
  %536 = call i32 @Port_IsEnemy(i32 noundef %275, i32 noundef %532) #13, !dbg !2360
  %537 = icmp eq i32 %536, 0, !dbg !2362
  br i1 %537, label %554, label %538, !dbg !2363

538:                                              ; preds = %531
  %539 = call ptr @BtlChar_Get(i32 noundef %532) #12, !dbg !2364
  %540 = call i32 @BtlChar_IsDead(ptr noundef %539) #12, !dbg !2365
  %541 = icmp eq i32 %540, 0, !dbg !2366
  br i1 %541, label %542, label %554, !dbg !2367

542:                                              ; preds = %538
  %543 = call ptr @BtlChar_GetPos(ptr noundef %276) #12, !dbg !2368
    #dbg_value(ptr %543, !1700, !DIExpression(), !2369)
  %544 = call ptr @BtlChar_Get(i32 noundef %532) #12, !dbg !2370
  %545 = call ptr @BtlChar_GetPos(ptr noundef %544) #12, !dbg !2371
    #dbg_value(ptr %545, !1702, !DIExpression(), !2369)
    #dbg_value(ptr %10, !1703, !DIExpression(), !2369)
  call void @Vec4_Sub(ptr noundef nonnull %10, ptr noundef %545, ptr noundef %543) #12, !dbg !2372
  %546 = call float @Vec3_Length(ptr noundef nonnull %10) #12, !dbg !2373
    #dbg_value(float %546, !1697, !DIExpression(), !2374)
  %547 = icmp eq i32 %532, %291, !dbg !2375
  %548 = select i1 %547, float %546, float %533, !dbg !2377
    #dbg_value(float %548, !1695, !DIExpression(), !1775)
  %549 = icmp slt i32 %535, 0, !dbg !2378
  %550 = fcmp olt float %546, %534
  %551 = select i1 %549, i1 true, i1 %550, !dbg !2380
  %552 = select i1 %551, i32 %532, i32 %535, !dbg !2380
  %553 = select i1 %551, float %546, float %534, !dbg !2380
    #dbg_value(float %553, !1694, !DIExpression(), !1775)
    #dbg_value(i32 %552, !1693, !DIExpression(), !1775)
  br label %554, !dbg !2381

554:                                              ; preds = %531, %538, %542
  %555 = phi i32 [ %552, %542 ], [ %535, %538 ], [ %535, %531 ], !dbg !1775
  %556 = phi float [ %553, %542 ], [ %534, %538 ], [ %534, %531 ], !dbg !1775
  %557 = phi float [ %548, %542 ], [ %533, %538 ], [ %533, %531 ], !dbg !1775
    #dbg_value(float %557, !1695, !DIExpression(), !1775)
    #dbg_value(float %556, !1694, !DIExpression(), !1775)
    #dbg_value(i32 %555, !1693, !DIExpression(), !1775)
  %558 = add nuw nsw i32 %532, 1, !dbg !2382
    #dbg_value(i32 %558, !1688, !DIExpression(), !1777)
  %559 = icmp eq i32 %558, %11, !dbg !2383
  br i1 %559, label %560, label %531, !dbg !2384, !llvm.loop !2385

560:                                              ; preds = %554
  %561 = icmp slt i32 %555, 0, !dbg !2387
  br i1 %561, label %562, label %577, !dbg !2389

562:                                              ; preds = %560
  %563 = icmp slt i32 %291, 0, !dbg !2390
  br i1 %563, label %564, label %583, !dbg !2393

564:                                              ; preds = %562, %568
  %565 = phi i32 [ %569, %568 ], [ 0, %562 ]
    #dbg_value(i32 %565, !1688, !DIExpression(), !1777)
  %566 = call i32 @Port_IsEnemy(i32 noundef %275, i32 noundef %565) #13, !dbg !2394
  %567 = icmp eq i32 %566, 0, !dbg !2399
  br i1 %567, label %568, label %571, !dbg !2400

568:                                              ; preds = %564
  %569 = add nuw nsw i32 %565, 1, !dbg !2401
    #dbg_value(i32 %569, !1688, !DIExpression(), !1777)
  %570 = icmp eq i32 %569, %11, !dbg !2402
  br i1 %570, label %571, label %564, !dbg !2403, !llvm.loop !2404

571:                                              ; preds = %568, %564
  %572 = phi i32 [ %291, %568 ], [ %565, %564 ]
    #dbg_value(i32 %572, !1692, !DIExpression(), !1775)
  %573 = icmp eq i64 %274, 0, !dbg !2407
  %574 = zext i1 %573 to i32, !dbg !2407
  %575 = icmp slt i32 %572, 0, !dbg !2407
  %576 = select i1 %575, i32 %574, i32 %572, !dbg !2407
  store i32 %576, ptr %277, align 4, !dbg !2408
  br label %583, !dbg !2409

577:                                              ; preds = %560
  %578 = fcmp olt float %557, 0.000000e+00, !dbg !2410
  %579 = fmul float %557, 7.500000e-01
  %580 = fcmp olt float %556, %579
  %581 = select i1 %578, i1 true, i1 %580, !dbg !2412
  br i1 %581, label %582, label %583, !dbg !2412

582:                                              ; preds = %577
  store i32 %555, ptr %277, align 4, !dbg !2413
  br label %583, !dbg !2415

583:                                              ; preds = %582, %577, %562, %571, %529, %519, %502, %490, %484
  call void @llvm.lifetime.end.p0(ptr nonnull %10) #14, !dbg !2416
  %584 = add nuw nsw i64 %274, 1, !dbg !2417
    #dbg_value(i64 %584, !1687, !DIExpression(), !1777)
  %585 = icmp eq i64 %584, %268, !dbg !2055
  br i1 %585, label %270, label %273, !dbg !2418, !llvm.loop !2419

586:                                              ; preds = %270
  %587 = icmp sgt i32 %271, 1, !dbg !2421
  br i1 %587, label %594, label %609, !dbg !2422

588:                                              ; preds = %270
  %589 = call i32 @BattleSide_IsCpu(i32 noundef range(i32 0, 2) 0) #12, !dbg !2423
  %590 = icmp eq i32 %589, 0, !dbg !2424
  br i1 %590, label %594, label %591, !dbg !2425

591:                                              ; preds = %588
  %592 = call i32 @Port_TargetTestFlick(i32 noundef -1) #12, !dbg !2426
  %593 = icmp eq i32 %592, 0, !dbg !2427
  br i1 %593, label %609, label %594, !dbg !2428

594:                                              ; preds = %588, %591, %586
  %595 = call i32 @Port_CamTarget(i32 noundef range(i32 0, 2) 0) #13, !dbg !2429
  %596 = load i32, ptr @Port_CamTargetLog.lastCam.0, align 4, !dbg !2430
  %597 = icmp eq i32 %595, %596, !dbg !2431
  br i1 %597, label %598, label %602, !dbg !2432

598:                                              ; preds = %594
  %599 = load i32, ptr @gPortTarget, align 16, !dbg !2433
  %600 = load i32, ptr @Port_CamTargetLog.lastGame.0, align 4, !dbg !2434
  %601 = icmp eq i32 %599, %600, !dbg !2435
  br i1 %601, label %609, label %602, !dbg !2436

602:                                              ; preds = %598, %594
  %603 = call i32 @Port_CamTarget(i32 noundef range(i32 0, 2) 0) #13, !dbg !2437
  store i32 %603, ptr @Port_CamTargetLog.lastCam.0, align 4, !dbg !2438
  %604 = load i32, ptr @gPortTarget, align 16, !dbg !2439
  store i32 %604, ptr @Port_CamTargetLog.lastGame.0, align 4, !dbg !2440
  %605 = call ptr @BtlChar_Get(i32 noundef range(i32 0, 2) 0) #12, !dbg !2441
  %606 = call i32 @BtlAct_GetCurrent(ptr noundef %605) #12, !dbg !2442
    #dbg_value(i32 %606, !81, !DIExpression(), !2443)
  %607 = load i32, ptr @Port_CamTargetLog.lastGame.0, align 4, !dbg !2444
    #dbg_value(i32 %607, !85, !DIExpression(), !2443)
  %608 = load i32, ptr @Port_CamTargetLog.lastCam.0, align 4, !dbg !2445
    #dbg_value(i32 %608, !86, !DIExpression(), !2443)
    #dbg_value(i64 0, !87, !DIExpression(), !2443)
  call void @Port_CamFollowLog(i32 noundef range(i32 0, 2) 0, i32 noundef %608, i32 noundef %607, i32 noundef %606) #12, !dbg !2446
  br label %609, !dbg !2447

609:                                              ; preds = %586, %591, %598, %602
    #dbg_value(i64 1, !1687, !DIExpression(), !1777)
    #dbg_value(i64 1, !80, !DIExpression(), !2061)
    #dbg_value(i64 1, !292, !DIExpression(), !2065)
  %610 = load i32, ptr getelementptr inbounds nuw (i8, ptr @sControlOwner, i64 4), align 4, !dbg !2067
  %611 = icmp eq i32 %610, 0, !dbg !2448
  br i1 %611, label %614, label %612, !dbg !2449

612:                                              ; preds = %609
  %613 = icmp sgt i32 %610, 1, !dbg !2450
  br i1 %613, label %617, label %632, !dbg !2451

614:                                              ; preds = %609
  %615 = call i32 @BattleSide_IsCpu(i32 noundef range(i32 0, 2) 1) #12, !dbg !2423
  %616 = icmp eq i32 %615, 0, !dbg !2452
  br i1 %616, label %617, label %632, !dbg !2453

617:                                              ; preds = %614, %612
  %618 = call i32 @Port_CamTarget(i32 noundef range(i32 0, 2) 1) #13, !dbg !2429
  %619 = load i32, ptr @Port_CamTargetLog.lastCam.1, align 4, !dbg !2430
  %620 = icmp eq i32 %618, %619, !dbg !2454
  br i1 %620, label %621, label %625, !dbg !2455

621:                                              ; preds = %617
  %622 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortTarget, i64 4), align 4, !dbg !2433
  %623 = load i32, ptr @Port_CamTargetLog.lastGame.1, align 4, !dbg !2434
  %624 = icmp eq i32 %622, %623, !dbg !2456
  br i1 %624, label %632, label %625, !dbg !2457

625:                                              ; preds = %621, %617
  %626 = call i32 @Port_CamTarget(i32 noundef range(i32 0, 2) 1) #13, !dbg !2458
  store i32 %626, ptr @Port_CamTargetLog.lastCam.1, align 4, !dbg !2459
  %627 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortTarget, i64 4), align 4, !dbg !2460
  store i32 %627, ptr @Port_CamTargetLog.lastGame.1, align 4, !dbg !2461
  %628 = call ptr @BtlChar_Get(i32 noundef range(i32 0, 2) 1) #12, !dbg !2441
  %629 = call i32 @BtlAct_GetCurrent(ptr noundef %628) #12, !dbg !2462
    #dbg_value(i32 %629, !81, !DIExpression(), !2443)
  %630 = load i32, ptr @Port_CamTargetLog.lastGame.1, align 4, !dbg !2463
    #dbg_value(i32 %630, !85, !DIExpression(), !2443)
  %631 = load i32, ptr @Port_CamTargetLog.lastCam.1, align 4, !dbg !2464
    #dbg_value(i32 %631, !86, !DIExpression(), !2443)
    #dbg_value(i64 1, !87, !DIExpression(), !2443)
  call void @Port_CamFollowLog(i32 noundef range(i32 0, 2) 1, i32 noundef %631, i32 noundef %630, i32 noundef %629) #12, !dbg !2446
  br label %632, !dbg !2447

632:                                              ; preds = %612, %614, %621, %625, %269
  ret void, !dbg !2465
}

; Function Attrs: noimplicitfloat
declare !dbg !2466 dso_local i32 @Port_SequencePartner(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2467 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2470 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlOpp_GetTargetPos(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2473 {
    #dbg_value(ptr %0, !2477, !DIExpression(), !2482)
    #dbg_value(ptr %1, !2478, !DIExpression(), !2482)
    #dbg_value(ptr %1, !2479, !DIExpression(), !2483)
  %3 = load i32, ptr %0, align 8, !dbg !2484
  %4 = load i32, ptr @gPortCamOf, align 4, !dbg !2485
  %5 = icmp eq i32 %3, %4, !dbg !2486
  br i1 %5, label %6, label %8, !dbg !2487

6:                                                ; preds = %2
  %7 = tail call i32 @Port_CamTarget(i32 noundef %3) #13, !dbg !2488
  br label %12, !dbg !2489

8:                                                ; preds = %2
  %9 = sext i32 %3 to i64, !dbg !2490
  %10 = getelementptr inbounds i32, ptr @gPortTarget, i64 %9, !dbg !2490
  %11 = load i32, ptr %10, align 4, !dbg !2490
  br label %12, !dbg !2489

12:                                               ; preds = %8, %6
  %13 = phi i32 [ %7, %6 ], [ %11, %8 ], !dbg !2489
  %14 = tail call ptr @BtlChar_Get(i32 noundef %13) #12, !dbg !2491
    #dbg_value(ptr %14, !2481, !DIExpression(), !2483)
  tail call void @BtlChar_GetSnapPos(ptr noundef %14, ptr noundef %1, i32 noundef 6) #12, !dbg !2492
  ret void, !dbg !2493
}

; Function Attrs: noimplicitfloat
declare !dbg !2494 dso_local void @BtlChar_GetSnapPos(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlOpp_GetSnapPos(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2497 {
    #dbg_value(ptr %0, !2499, !DIExpression(), !2506)
    #dbg_value(ptr %1, !2500, !DIExpression(), !2506)
    #dbg_value(i32 %2, !2501, !DIExpression(), !2506)
    #dbg_value(i32 %2, !2502, !DIExpression(), !2507)
    #dbg_value(ptr %1, !2504, !DIExpression(), !2507)
  %4 = load i32, ptr %0, align 8, !dbg !2508
  %5 = load i32, ptr @gPortCamOf, align 4, !dbg !2509
  %6 = icmp eq i32 %4, %5, !dbg !2510
  br i1 %6, label %7, label %9, !dbg !2511

7:                                                ; preds = %3
  %8 = tail call i32 @Port_CamTarget(i32 noundef %4) #13, !dbg !2512
  br label %13, !dbg !2513

9:                                                ; preds = %3
  %10 = sext i32 %4 to i64, !dbg !2514
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !2514
  %12 = load i32, ptr %11, align 4, !dbg !2514
  br label %13, !dbg !2513

13:                                               ; preds = %9, %7
  %14 = phi i32 [ %8, %7 ], [ %12, %9 ], !dbg !2513
  %15 = tail call ptr @BtlChar_Get(i32 noundef %14) #12, !dbg !2515
    #dbg_value(ptr %15, !2505, !DIExpression(), !2507)
  tail call void @BtlChar_GetSnapPos(ptr noundef %15, ptr noundef %1, i32 noundef %2) #12, !dbg !2516
  ret void, !dbg !2517
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlOpp_GetTargetRot(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2518 {
    #dbg_value(ptr %0, !2520, !DIExpression(), !2525)
    #dbg_value(ptr %1, !2521, !DIExpression(), !2525)
    #dbg_value(ptr %1, !2522, !DIExpression(), !2526)
  %3 = load i32, ptr %0, align 8, !dbg !2527
  %4 = load i32, ptr @gPortCamOf, align 4, !dbg !2528
  %5 = icmp eq i32 %3, %4, !dbg !2529
  br i1 %5, label %6, label %8, !dbg !2530

6:                                                ; preds = %2
  %7 = tail call i32 @Port_CamTarget(i32 noundef %3) #13, !dbg !2531
  br label %12, !dbg !2532

8:                                                ; preds = %2
  %9 = sext i32 %3 to i64, !dbg !2533
  %10 = getelementptr inbounds i32, ptr @gPortTarget, i64 %9, !dbg !2533
  %11 = load i32, ptr %10, align 4, !dbg !2533
  br label %12, !dbg !2532

12:                                               ; preds = %8, %6
  %13 = phi i32 [ %7, %6 ], [ %11, %8 ], !dbg !2532
  %14 = tail call ptr @BtlChar_Get(i32 noundef %13) #12, !dbg !2534
    #dbg_value(ptr %14, !2524, !DIExpression(), !2526)
  tail call void @BtlChar_GetSnapRot(ptr noundef %14, ptr noundef %1, i32 noundef 6) #12, !dbg !2535
  ret void, !dbg !2536
}

; Function Attrs: noimplicitfloat
declare !dbg !2537 dso_local void @BtlChar_GetSnapRot(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlOpp_GetSnapRot(ptr noundef readonly captures(none) %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !2538 {
    #dbg_value(ptr %0, !2540, !DIExpression(), !2547)
    #dbg_value(ptr %1, !2541, !DIExpression(), !2547)
    #dbg_value(i32 %2, !2542, !DIExpression(), !2547)
    #dbg_value(i32 %2, !2543, !DIExpression(), !2548)
    #dbg_value(ptr %1, !2545, !DIExpression(), !2548)
  %4 = load i32, ptr %0, align 8, !dbg !2549
  %5 = load i32, ptr @gPortCamOf, align 4, !dbg !2550
  %6 = icmp eq i32 %4, %5, !dbg !2551
  br i1 %6, label %7, label %9, !dbg !2552

7:                                                ; preds = %3
  %8 = tail call i32 @Port_CamTarget(i32 noundef %4) #13, !dbg !2553
  br label %13, !dbg !2554

9:                                                ; preds = %3
  %10 = sext i32 %4 to i64, !dbg !2555
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !2555
  %12 = load i32, ptr %11, align 4, !dbg !2555
  br label %13, !dbg !2554

13:                                               ; preds = %9, %7
  %14 = phi i32 [ %8, %7 ], [ %12, %9 ], !dbg !2554
  %15 = tail call ptr @BtlChar_Get(i32 noundef %14) #12, !dbg !2556
    #dbg_value(ptr %15, !2546, !DIExpression(), !2548)
  tail call void @BtlChar_GetSnapRot(ptr noundef %15, ptr noundef %1, i32 noundef %2) #12, !dbg !2557
  ret void, !dbg !2558
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetTargetYaw(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2559 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2568
    #dbg_assign(i1 poison, !2564, !DIExpression(), !2568, ptr %2, !DIExpression(), !2569)
    #dbg_value(ptr %0, !2563, !DIExpression(), !2569)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !2570
    #dbg_value(ptr %2, !2565, !DIExpression(), !2571)
  %3 = load i32, ptr %0, align 8, !dbg !2572
  %4 = load i32, ptr @gPortCamOf, align 4, !dbg !2573
  %5 = icmp eq i32 %3, %4, !dbg !2574
  br i1 %5, label %6, label %8, !dbg !2575

6:                                                ; preds = %1
  %7 = tail call i32 @Port_CamTarget(i32 noundef %3) #13, !dbg !2576
  br label %12, !dbg !2577

8:                                                ; preds = %1
  %9 = sext i32 %3 to i64, !dbg !2578
  %10 = getelementptr inbounds i32, ptr @gPortTarget, i64 %9, !dbg !2578
  %11 = load i32, ptr %10, align 4, !dbg !2578
  br label %12, !dbg !2577

12:                                               ; preds = %8, %6
  %13 = phi i32 [ %7, %6 ], [ %11, %8 ], !dbg !2577
  %14 = tail call ptr @BtlChar_Get(i32 noundef %13) #12, !dbg !2579
    #dbg_value(ptr %14, !2567, !DIExpression(), !2571)
  call void @BtlChar_GetSnapRot(ptr noundef %14, ptr noundef nonnull %2, i32 noundef 6) #12, !dbg !2580
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2581
  %16 = load float, ptr %15, align 4, !dbg !2582
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !2583
  ret float %16, !dbg !2584
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlOpp_GetDelta(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2585 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2594
    #dbg_assign(i1 poison, !2589, !DIExpression(), !2594, ptr %3, !DIExpression(), !2595)
    #dbg_value(ptr %0, !2587, !DIExpression(), !2595)
    #dbg_value(ptr %1, !2588, !DIExpression(), !2595)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !2596
    #dbg_value(ptr %0, !2477, !DIExpression(), !2597)
    #dbg_value(ptr %3, !2478, !DIExpression(), !2597)
    #dbg_value(ptr %3, !2479, !DIExpression(), !2599)
  %4 = load i32, ptr %0, align 8, !dbg !2600
  %5 = load i32, ptr @gPortCamOf, align 4, !dbg !2601
  %6 = icmp eq i32 %4, %5, !dbg !2602
  br i1 %6, label %7, label %9, !dbg !2603

7:                                                ; preds = %2
  %8 = tail call i32 @Port_CamTarget(i32 noundef %4) #13, !dbg !2604
  br label %13, !dbg !2605

9:                                                ; preds = %2
  %10 = sext i32 %4 to i64, !dbg !2606
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !2606
  %12 = load i32, ptr %11, align 4, !dbg !2606
  br label %13, !dbg !2605

13:                                               ; preds = %7, %9
  %14 = phi i32 [ %8, %7 ], [ %12, %9 ], !dbg !2605
  %15 = tail call ptr @BtlChar_Get(i32 noundef %14) #12, !dbg !2607
    #dbg_value(ptr %15, !2481, !DIExpression(), !2599)
  call void @BtlChar_GetSnapPos(ptr noundef %15, ptr noundef nonnull %3, i32 noundef 6) #12, !dbg !2608
  %16 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !2609
    #dbg_value(ptr %16, !2590, !DIExpression(), !2610)
    #dbg_value(ptr %3, !2592, !DIExpression(), !2610)
    #dbg_value(ptr %1, !2593, !DIExpression(), !2610)
  call void @Vec4_Sub(ptr noundef %1, ptr noundef nonnull %3, ptr noundef %16) #12, !dbg !2611
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !2612
  ret void, !dbg !2613
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlOpp_GetPoseVec30(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2614 {
    #dbg_value(ptr %0, !2616, !DIExpression(), !2621)
    #dbg_value(ptr %1, !2617, !DIExpression(), !2621)
  %3 = load i32, ptr %0, align 8, !dbg !2622
  %4 = load i32, ptr @gPortCamOf, align 4, !dbg !2623
  %5 = icmp eq i32 %3, %4, !dbg !2624
  br i1 %5, label %6, label %8, !dbg !2625

6:                                                ; preds = %2
  %7 = tail call i32 @Port_CamTarget(i32 noundef %3) #13, !dbg !2626
  br label %12, !dbg !2627

8:                                                ; preds = %2
  %9 = sext i32 %3 to i64, !dbg !2628
  %10 = getelementptr inbounds i32, ptr @gPortTarget, i64 %9, !dbg !2628
  %11 = load i32, ptr %10, align 4, !dbg !2628
  br label %12, !dbg !2627

12:                                               ; preds = %8, %6
  %13 = phi i32 [ %7, %6 ], [ %11, %8 ], !dbg !2627
  %14 = tail call ptr @BtlChar_Get(i32 noundef %13) #12, !dbg !2629
  %15 = tail call ptr @BtlChar_GetPos(ptr noundef %14) #12, !dbg !2630
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 48, !dbg !2631
    #dbg_value(ptr %16, !2618, !DIExpression(), !2632)
    #dbg_value(ptr %1, !2620, !DIExpression(), !2632)
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef nonnull %16) #12, !dbg !2633
  ret void, !dbg !2634
}

; Function Attrs: noimplicitfloat
declare !dbg !2635 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlOpp_GetVelocity(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !2638 {
    #dbg_value(ptr %0, !2640, !DIExpression(), !2645)
    #dbg_value(ptr %1, !2641, !DIExpression(), !2645)
  %3 = load i32, ptr %0, align 8, !dbg !2646
  %4 = load i32, ptr @gPortCamOf, align 4, !dbg !2647
  %5 = icmp eq i32 %3, %4, !dbg !2648
  br i1 %5, label %6, label %8, !dbg !2649

6:                                                ; preds = %2
  %7 = tail call i32 @Port_CamTarget(i32 noundef %3) #13, !dbg !2650
  br label %12, !dbg !2651

8:                                                ; preds = %2
  %9 = sext i32 %3 to i64, !dbg !2652
  %10 = getelementptr inbounds i32, ptr @gPortTarget, i64 %9, !dbg !2652
  %11 = load i32, ptr %10, align 4, !dbg !2652
  br label %12, !dbg !2651

12:                                               ; preds = %8, %6
  %13 = phi i32 [ %7, %6 ], [ %11, %8 ], !dbg !2651
  %14 = tail call ptr @BtlChar_Get(i32 noundef %13) #12, !dbg !2653
  %15 = tail call ptr @BtlChar_GetPos(ptr noundef %14) #12, !dbg !2654
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 64, !dbg !2655
    #dbg_value(ptr %16, !2642, !DIExpression(), !2656)
    #dbg_value(ptr %1, !2644, !DIExpression(), !2656)
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef nonnull %16) #12, !dbg !2657
  ret void, !dbg !2658
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetDistance(ptr noundef %0) local_unnamed_addr #0 !dbg !2659 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2663
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2664
    #dbg_assign(i1 poison, !2662, !DIExpression(), !2664, ptr %3, !DIExpression(), !2665)
    #dbg_value(ptr %0, !2661, !DIExpression(), !2665)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !2666
    #dbg_assign(i1 poison, !2589, !DIExpression(), !2663, ptr %2, !DIExpression(), !2667)
    #dbg_value(ptr %0, !2587, !DIExpression(), !2667)
    #dbg_value(ptr %3, !2588, !DIExpression(), !2667)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !2669
    #dbg_value(ptr %0, !2477, !DIExpression(), !2670)
    #dbg_value(ptr %2, !2478, !DIExpression(), !2670)
    #dbg_value(ptr %2, !2479, !DIExpression(), !2672)
  %4 = load i32, ptr %0, align 8, !dbg !2673
  %5 = load i32, ptr @gPortCamOf, align 4, !dbg !2674
  %6 = icmp eq i32 %4, %5, !dbg !2675
  br i1 %6, label %7, label %9, !dbg !2676

7:                                                ; preds = %1
  %8 = tail call i32 @Port_CamTarget(i32 noundef %4) #13, !dbg !2677
  br label %13, !dbg !2678

9:                                                ; preds = %1
  %10 = sext i32 %4 to i64, !dbg !2679
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !2679
  %12 = load i32, ptr %11, align 4, !dbg !2679
  br label %13, !dbg !2678

13:                                               ; preds = %7, %9
  %14 = phi i32 [ %8, %7 ], [ %12, %9 ], !dbg !2678
  %15 = tail call ptr @BtlChar_Get(i32 noundef %14) #12, !dbg !2680
    #dbg_value(ptr %15, !2481, !DIExpression(), !2672)
  call void @BtlChar_GetSnapPos(ptr noundef %15, ptr noundef nonnull %2, i32 noundef 6) #12, !dbg !2681
  %16 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !2682
    #dbg_value(ptr %16, !2590, !DIExpression(), !2683)
    #dbg_value(ptr %2, !2592, !DIExpression(), !2683)
    #dbg_value(ptr %3, !2593, !DIExpression(), !2683)
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef %16) #12, !dbg !2684
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !2685
  %17 = call float @Vec3_Length(ptr noundef nonnull %3) #12, !dbg !2686
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !2687
  ret float %17, !dbg !2688
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetDistanceXZ(ptr noundef %0) local_unnamed_addr #0 !dbg !2689 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2693
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2694
    #dbg_assign(i1 poison, !2692, !DIExpression(), !2694, ptr %3, !DIExpression(), !2695)
    #dbg_value(ptr %0, !2691, !DIExpression(), !2695)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !2696
    #dbg_assign(i1 poison, !2589, !DIExpression(), !2693, ptr %2, !DIExpression(), !2697)
    #dbg_value(ptr %0, !2587, !DIExpression(), !2697)
    #dbg_value(ptr %3, !2588, !DIExpression(), !2697)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !2699
    #dbg_value(ptr %0, !2477, !DIExpression(), !2700)
    #dbg_value(ptr %2, !2478, !DIExpression(), !2700)
    #dbg_value(ptr %2, !2479, !DIExpression(), !2702)
  %4 = load i32, ptr %0, align 8, !dbg !2703
  %5 = load i32, ptr @gPortCamOf, align 4, !dbg !2704
  %6 = icmp eq i32 %4, %5, !dbg !2705
  br i1 %6, label %7, label %9, !dbg !2706

7:                                                ; preds = %1
  %8 = tail call i32 @Port_CamTarget(i32 noundef %4) #13, !dbg !2707
  br label %13, !dbg !2708

9:                                                ; preds = %1
  %10 = sext i32 %4 to i64, !dbg !2709
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !2709
  %12 = load i32, ptr %11, align 4, !dbg !2709
  br label %13, !dbg !2708

13:                                               ; preds = %7, %9
  %14 = phi i32 [ %8, %7 ], [ %12, %9 ], !dbg !2708
  %15 = tail call ptr @BtlChar_Get(i32 noundef %14) #12, !dbg !2710
    #dbg_value(ptr %15, !2481, !DIExpression(), !2702)
  call void @BtlChar_GetSnapPos(ptr noundef %15, ptr noundef nonnull %2, i32 noundef 6) #12, !dbg !2711
  %16 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !2712
    #dbg_value(ptr %16, !2590, !DIExpression(), !2713)
    #dbg_value(ptr %2, !2592, !DIExpression(), !2713)
    #dbg_value(ptr %3, !2593, !DIExpression(), !2713)
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef %16) #12, !dbg !2714
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !2715
  %17 = call float @BtlUtil_LengthXZ(ptr noundef nonnull %3) #12, !dbg !2716
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !2717
  ret float %17, !dbg !2718
}

; Function Attrs: noimplicitfloat
declare !dbg !2719 dso_local float @BtlUtil_LengthXZ(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetGapXZ(ptr noundef %0) local_unnamed_addr #0 !dbg !2720 {
    #dbg_value(ptr %0, !2722, !DIExpression(), !2724)
  %2 = tail call float @BtlOpp_GetDistanceXZ(ptr noundef %0) #13, !dbg !2725
    #dbg_value(float %2, !2723, !DIExpression(), !2724)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2726
  %4 = load i32, ptr %3, align 4, !dbg !2726
  %5 = tail call float @BtlCharApi_GetRadius(i32 noundef %4) #12, !dbg !2727
    #dbg_value(float poison, !2723, !DIExpression(), !2724)
    #dbg_value(ptr %0, !2728, !DIExpression(), !2731)
  %6 = load i32, ptr %0, align 8, !dbg !2733
  %7 = load i32, ptr @gPortCamOf, align 4, !dbg !2734
  %8 = icmp eq i32 %6, %7, !dbg !2735
  br i1 %8, label %9, label %11, !dbg !2736

9:                                                ; preds = %1
  %10 = tail call i32 @Port_CamTarget(i32 noundef %6) #13, !dbg !2737
  br label %15, !dbg !2738

11:                                               ; preds = %1
  %12 = sext i32 %6 to i64, !dbg !2739
  %13 = getelementptr inbounds i32, ptr @gPortTarget, i64 %12, !dbg !2739
  %14 = load i32, ptr %13, align 4, !dbg !2739
  br label %15, !dbg !2738

15:                                               ; preds = %9, %11
  %16 = phi i32 [ %10, %9 ], [ %14, %11 ], !dbg !2738
  %17 = fsub float %2, %5, !dbg !2740
    #dbg_value(float %17, !2723, !DIExpression(), !2724)
  %18 = tail call ptr @BtlChar_Get(i32 noundef %16) #12, !dbg !2741
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 12, !dbg !2742
  %20 = load i32, ptr %19, align 4, !dbg !2742
  %21 = tail call float @BtlCharApi_GetRadius(i32 noundef %20) #12, !dbg !2743
  %22 = fsub float %17, %21, !dbg !2744
    #dbg_value(float %22, !2723, !DIExpression(), !2724)
  %23 = tail call float @BtlUtil_MaxF(float noundef %22, float noundef 0.000000e+00) #12, !dbg !2745
  ret float %23, !dbg !2746
}

; Function Attrs: noimplicitfloat
declare !dbg !2747 dso_local float @BtlCharApi_GetRadius(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetRadius(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2729 {
    #dbg_value(ptr %0, !2728, !DIExpression(), !2750)
  %2 = load i32, ptr %0, align 8, !dbg !2751
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !2752
  %4 = icmp eq i32 %2, %3, !dbg !2753
  br i1 %4, label %5, label %7, !dbg !2754

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !2755
  br label %11, !dbg !2756

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !2757
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !2757
  %10 = load i32, ptr %9, align 4, !dbg !2757
  br label %11, !dbg !2756

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !2756
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !2758
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !2759
  %15 = load i32, ptr %14, align 4, !dbg !2759
  %16 = tail call float @BtlCharApi_GetRadius(i32 noundef %15) #12, !dbg !2760
  ret float %16, !dbg !2761
}

; Function Attrs: noimplicitfloat
declare !dbg !2762 dso_local float @BtlUtil_MaxF(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetYaw(ptr noundef %0) local_unnamed_addr #0 !dbg !2765 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2769
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2770
    #dbg_assign(i1 poison, !2768, !DIExpression(), !2770, ptr %3, !DIExpression(), !2771)
    #dbg_value(ptr %0, !2767, !DIExpression(), !2771)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !2772
    #dbg_assign(i1 poison, !2589, !DIExpression(), !2769, ptr %2, !DIExpression(), !2773)
    #dbg_value(ptr %0, !2587, !DIExpression(), !2773)
    #dbg_value(ptr %3, !2588, !DIExpression(), !2773)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !2775
    #dbg_value(ptr %0, !2477, !DIExpression(), !2776)
    #dbg_value(ptr %2, !2478, !DIExpression(), !2776)
    #dbg_value(ptr %2, !2479, !DIExpression(), !2778)
  %4 = load i32, ptr %0, align 8, !dbg !2779
  %5 = load i32, ptr @gPortCamOf, align 4, !dbg !2780
  %6 = icmp eq i32 %4, %5, !dbg !2781
  br i1 %6, label %7, label %9, !dbg !2782

7:                                                ; preds = %1
  %8 = tail call i32 @Port_CamTarget(i32 noundef %4) #13, !dbg !2783
  br label %13, !dbg !2784

9:                                                ; preds = %1
  %10 = sext i32 %4 to i64, !dbg !2785
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !2785
  %12 = load i32, ptr %11, align 4, !dbg !2785
  br label %13, !dbg !2784

13:                                               ; preds = %7, %9
  %14 = phi i32 [ %8, %7 ], [ %12, %9 ], !dbg !2784
  %15 = tail call ptr @BtlChar_Get(i32 noundef %14) #12, !dbg !2786
    #dbg_value(ptr %15, !2481, !DIExpression(), !2778)
  call void @BtlChar_GetSnapPos(ptr noundef %15, ptr noundef nonnull %2, i32 noundef 6) #12, !dbg !2787
  %16 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !2788
    #dbg_value(ptr %16, !2590, !DIExpression(), !2789)
    #dbg_value(ptr %2, !2592, !DIExpression(), !2789)
    #dbg_value(ptr %3, !2593, !DIExpression(), !2789)
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef %16) #12, !dbg !2790
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !2791
  %17 = load float, ptr %3, align 4, !dbg !2792
  %18 = call float @llvm.fabs.f32(float %17), !dbg !2794
  %19 = fcmp olt float %18, 0x3F1A36E2E0000000, !dbg !2795
  %20 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %21 = load float, ptr %20, align 4, !dbg !2771
  %22 = call float @llvm.fabs.f32(float %21)
  %23 = fcmp olt float %22, 0x3F1A36E2E0000000
  %24 = select i1 %19, i1 %23, i1 false, !dbg !2796
  br i1 %24, label %27, label %25, !dbg !2796

25:                                               ; preds = %13
  %26 = call float @Port_atan2f(float noundef %17, float noundef %21) #12, !dbg !2797
  br label %27, !dbg !2798

27:                                               ; preds = %13, %25
  %28 = phi float [ %26, %25 ], [ 0.000000e+00, %13 ], !dbg !2771
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !2799
  ret float %28, !dbg !2800
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #7

; Function Attrs: noimplicitfloat
declare !dbg !2801 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetYawFromFacing(ptr noundef %0) local_unnamed_addr #0 !dbg !2804 {
    #dbg_value(ptr %0, !2806, !DIExpression(), !2810)
  %2 = tail call float @BtlOpp_GetYaw(ptr noundef %0) #13, !dbg !2811
    #dbg_value(float %2, !2807, !DIExpression(), !2810)
  %3 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #12, !dbg !2812
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2813
    #dbg_value(ptr addrspace(271) %4, !2808, !DIExpression(), !2810)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 20, !dbg !2814
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !2814
  %7 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #12, !dbg !2815
  %8 = getelementptr inbounds nuw i8, ptr %7, i64 100, !dbg !2816
  %9 = load float, ptr %8, align 4, !dbg !2816
  %10 = fadd float %6, %9, !dbg !2817
  %11 = tail call float @BtlUtil_WrapAngle(float noundef %10) #12, !dbg !2818
  %12 = fsub float %2, %11, !dbg !2819
  %13 = tail call float @BtlUtil_WrapAngle(float noundef %12) #12, !dbg !2820
  ret float %13, !dbg !2821
}

; Function Attrs: noimplicitfloat
declare !dbg !2822 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetYawFromItsFacing(ptr noundef %0) local_unnamed_addr #0 !dbg !2825 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2829
    #dbg_value(ptr %0, !2827, !DIExpression(), !2830)
  %3 = tail call float @BtlOpp_GetYaw(ptr noundef %0) #13, !dbg !2831
    #dbg_value(float %3, !2828, !DIExpression(), !2830)
    #dbg_assign(i1 poison, !2564, !DIExpression(), !2829, ptr %2, !DIExpression(), !2832)
    #dbg_value(ptr %0, !2563, !DIExpression(), !2832)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !2834
    #dbg_value(ptr %2, !2565, !DIExpression(), !2835)
  %4 = load i32, ptr %0, align 8, !dbg !2836
  %5 = load i32, ptr @gPortCamOf, align 4, !dbg !2837
  %6 = icmp eq i32 %4, %5, !dbg !2838
  br i1 %6, label %7, label %9, !dbg !2839

7:                                                ; preds = %1
  %8 = tail call i32 @Port_CamTarget(i32 noundef %4) #13, !dbg !2840
  br label %13, !dbg !2841

9:                                                ; preds = %1
  %10 = sext i32 %4 to i64, !dbg !2842
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !2842
  %12 = load i32, ptr %11, align 4, !dbg !2842
  br label %13, !dbg !2841

13:                                               ; preds = %7, %9
  %14 = phi i32 [ %8, %7 ], [ %12, %9 ], !dbg !2841
  %15 = tail call ptr @BtlChar_Get(i32 noundef %14) #12, !dbg !2843
    #dbg_value(ptr %15, !2567, !DIExpression(), !2835)
  call void @BtlChar_GetSnapRot(ptr noundef %15, ptr noundef nonnull %2, i32 noundef 6) #12, !dbg !2844
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !2845
  %17 = load float, ptr %16, align 4, !dbg !2846
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !2847
  %18 = fsub float %3, %17, !dbg !2848
  %19 = call float @BtlUtil_WrapAngle(float noundef %18) #12, !dbg !2849
  ret float %19, !dbg !2850
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetPitch(ptr noundef %0) local_unnamed_addr #0 !dbg !2851 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2857
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2858
    #dbg_assign(i1 poison, !2854, !DIExpression(), !2858, ptr %3, !DIExpression(), !2859)
    #dbg_value(ptr %0, !2853, !DIExpression(), !2859)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !2860
    #dbg_assign(i1 poison, !2589, !DIExpression(), !2857, ptr %2, !DIExpression(), !2861)
    #dbg_value(ptr %0, !2587, !DIExpression(), !2861)
    #dbg_value(ptr %3, !2588, !DIExpression(), !2861)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !2863
    #dbg_value(ptr %0, !2477, !DIExpression(), !2864)
    #dbg_value(ptr %2, !2478, !DIExpression(), !2864)
    #dbg_value(ptr %2, !2479, !DIExpression(), !2866)
  %4 = load i32, ptr %0, align 8, !dbg !2867
  %5 = load i32, ptr @gPortCamOf, align 4, !dbg !2868
  %6 = icmp eq i32 %4, %5, !dbg !2869
  br i1 %6, label %7, label %9, !dbg !2870

7:                                                ; preds = %1
  %8 = tail call i32 @Port_CamTarget(i32 noundef %4) #13, !dbg !2871
  br label %13, !dbg !2872

9:                                                ; preds = %1
  %10 = sext i32 %4 to i64, !dbg !2873
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !2873
  %12 = load i32, ptr %11, align 4, !dbg !2873
  br label %13, !dbg !2872

13:                                               ; preds = %7, %9
  %14 = phi i32 [ %8, %7 ], [ %12, %9 ], !dbg !2872
  %15 = tail call ptr @BtlChar_Get(i32 noundef %14) #12, !dbg !2874
    #dbg_value(ptr %15, !2481, !DIExpression(), !2866)
  call void @BtlChar_GetSnapPos(ptr noundef %15, ptr noundef nonnull %2, i32 noundef 6) #12, !dbg !2875
  %16 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !2876
    #dbg_value(ptr %16, !2590, !DIExpression(), !2877)
    #dbg_value(ptr %2, !2592, !DIExpression(), !2877)
    #dbg_value(ptr %3, !2593, !DIExpression(), !2877)
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef %16) #12, !dbg !2878
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !2879
  %17 = call float @Vec3_Length(ptr noundef nonnull %3) #12, !dbg !2880
    #dbg_value(float %17, !2855, !DIExpression(), !2859)
    #dbg_value(float 0.000000e+00, !2856, !DIExpression(), !2859)
  %18 = fcmp ogt float %17, 0x3F50624DC0000000, !dbg !2881
  br i1 %18, label %19, label %25, !dbg !2883

19:                                               ; preds = %13
  %20 = fdiv float 1.000000e+00, %17, !dbg !2884
  call void @Vec4_Scale(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %20) #12, !dbg !2886
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2887
  %22 = load float, ptr %21, align 4, !dbg !2887
  %23 = call float @Mathf_Asin(float noundef %22) #12, !dbg !2888
  %24 = fneg float %23, !dbg !2889
    #dbg_value(float %24, !2856, !DIExpression(), !2859)
  br label %25, !dbg !2890

25:                                               ; preds = %19, %13
  %26 = phi float [ %24, %19 ], [ 0.000000e+00, %13 ], !dbg !2859
    #dbg_value(float %26, !2856, !DIExpression(), !2859)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !2891
  ret float %26, !dbg !2892
}

; Function Attrs: noimplicitfloat
declare !dbg !2893 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2896 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetPitchAdjusted(ptr noundef %0) local_unnamed_addr #0 !dbg !2897 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !2903
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !2904
    #dbg_assign(i1 poison, !2900, !DIExpression(), !2904, ptr %3, !DIExpression(), !2905)
    #dbg_value(ptr %0, !2899, !DIExpression(), !2905)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !2906
    #dbg_assign(i1 poison, !2589, !DIExpression(), !2903, ptr %2, !DIExpression(), !2907)
    #dbg_value(ptr %0, !2587, !DIExpression(), !2907)
    #dbg_value(ptr %3, !2588, !DIExpression(), !2907)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !2909
    #dbg_value(ptr %0, !2477, !DIExpression(), !2910)
    #dbg_value(ptr %2, !2478, !DIExpression(), !2910)
    #dbg_value(ptr %2, !2479, !DIExpression(), !2912)
  %4 = load i32, ptr %0, align 8, !dbg !2913
  %5 = load i32, ptr @gPortCamOf, align 4, !dbg !2914
  %6 = icmp eq i32 %4, %5, !dbg !2915
  br i1 %6, label %7, label %9, !dbg !2916

7:                                                ; preds = %1
  %8 = tail call i32 @Port_CamTarget(i32 noundef %4) #13, !dbg !2917
  br label %13, !dbg !2918

9:                                                ; preds = %1
  %10 = sext i32 %4 to i64, !dbg !2919
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !2919
  %12 = load i32, ptr %11, align 4, !dbg !2919
  br label %13, !dbg !2918

13:                                               ; preds = %7, %9
  %14 = phi i32 [ %8, %7 ], [ %12, %9 ], !dbg !2918
  %15 = tail call ptr @BtlChar_Get(i32 noundef %14) #12, !dbg !2920
    #dbg_value(ptr %15, !2481, !DIExpression(), !2912)
  call void @BtlChar_GetSnapPos(ptr noundef %15, ptr noundef nonnull %2, i32 noundef 6) #12, !dbg !2921
  %16 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !2922
    #dbg_value(ptr %16, !2590, !DIExpression(), !2923)
    #dbg_value(ptr %2, !2592, !DIExpression(), !2923)
    #dbg_value(ptr %3, !2593, !DIExpression(), !2923)
  call void @Vec4_Sub(ptr noundef nonnull %3, ptr noundef nonnull %2, ptr noundef %16) #12, !dbg !2924
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !2925
  %17 = call float @BtlOpp_GetHalfHeightDiff(ptr noundef nonnull %0) #13, !dbg !2926
  %18 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !2927
  %19 = load float, ptr %18, align 4, !dbg !2928
  %20 = fadd float %17, %19, !dbg !2929
  store float %20, ptr %18, align 4, !dbg !2930, !DIAssignID !2931
    #dbg_assign(float %20, !2900, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !2931, ptr %18, !DIExpression(), !2905)
  %21 = call float @Vec3_Length(ptr noundef nonnull %3) #12, !dbg !2932
    #dbg_value(float %21, !2901, !DIExpression(), !2905)
    #dbg_value(float 0.000000e+00, !2902, !DIExpression(), !2905)
  %22 = fcmp ogt float %21, 0x3F50624DC0000000, !dbg !2933
  br i1 %22, label %23, label %28, !dbg !2935

23:                                               ; preds = %13
  %24 = fdiv float 1.000000e+00, %21, !dbg !2936
  call void @Vec4_Scale(ptr noundef nonnull %3, ptr noundef nonnull %3, float noundef %24) #12, !dbg !2938
  %25 = load float, ptr %18, align 4, !dbg !2939
  %26 = call float @Mathf_Asin(float noundef %25) #12, !dbg !2940
  %27 = fneg float %26, !dbg !2941
    #dbg_value(float %27, !2902, !DIExpression(), !2905)
  br label %28, !dbg !2942

28:                                               ; preds = %23, %13
  %29 = phi float [ %27, %23 ], [ 0.000000e+00, %13 ], !dbg !2905
    #dbg_value(float %29, !2902, !DIExpression(), !2905)
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !2943
  ret float %29, !dbg !2944
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetHalfHeightDiff(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2945 {
    #dbg_value(ptr %0, !2947, !DIExpression(), !2950)
  %2 = load i32, ptr %0, align 8, !dbg !2951
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !2952
  %4 = icmp eq i32 %2, %3, !dbg !2953
  br i1 %4, label %5, label %7, !dbg !2954

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !2955
  br label %11, !dbg !2956

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !2957
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !2957
  %10 = load i32, ptr %9, align 4, !dbg !2957
  br label %11, !dbg !2956

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !2956
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !2958
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !2959
    #dbg_value(ptr addrspace(271) %14, !2948, !DIExpression(), !2950)
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !2960
  %16 = load i32, ptr %15, align 4, !dbg !2960
  %17 = tail call float @BtlCharApi_GetHeight(i32 noundef %16) #12, !dbg !2961
    #dbg_value(float %17, !2949, !DIExpression(), !2950)
  %18 = fmul float %17, 5.000000e-01, !dbg !2962
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 12, !dbg !2963
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !2963
  %21 = tail call float @BtlCharApi_GetHeight(i32 noundef %20) #12, !dbg !2964
  %22 = fmul float %21, 5.000000e-01, !dbg !2965
  %23 = fsub float %18, %22, !dbg !2966
  ret float %23, !dbg !2967
}

; Function Attrs: noimplicitfloat
declare !dbg !2968 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlOpp_GetParamByte2(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2969 {
    #dbg_value(ptr %0, !2971, !DIExpression(), !2972)
  %2 = load i32, ptr %0, align 8, !dbg !2973
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !2974
  %4 = icmp eq i32 %2, %3, !dbg !2975
  br i1 %4, label %5, label %7, !dbg !2976

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !2977
  br label %11, !dbg !2978

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !2979
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !2979
  %10 = load i32, ptr %9, align 4, !dbg !2979
  br label %11, !dbg !2978

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !2978
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !2980
  %14 = tail call i32 @BtlParam_GetUnk2(ptr noundef %13) #12, !dbg !2981
  ret i32 %14, !dbg !2982
}

; Function Attrs: noimplicitfloat
declare !dbg !2983 dso_local i32 @BtlParam_GetUnk2(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetHeight(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2984 {
    #dbg_value(ptr %0, !2986, !DIExpression(), !2987)
  %2 = load i32, ptr %0, align 8, !dbg !2988
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !2989
  %4 = icmp eq i32 %2, %3, !dbg !2990
  br i1 %4, label %5, label %7, !dbg !2991

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !2992
  br label %11, !dbg !2993

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !2994
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !2994
  %10 = load i32, ptr %9, align 4, !dbg !2994
  br label %11, !dbg !2993

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !2993
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !2995
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !2996
  %15 = load i32, ptr %14, align 4, !dbg !2996
  %16 = tail call float @BtlCharApi_GetHeight(i32 noundef %15) #12, !dbg !2997
  ret float %16, !dbg !2998
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetObjUnkFFC(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2999 {
    #dbg_value(ptr %0, !3001, !DIExpression(), !3002)
  %2 = load i32, ptr %0, align 8, !dbg !3003
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !3004
  %4 = icmp eq i32 %2, %3, !dbg !3005
  br i1 %4, label %5, label %7, !dbg !3006

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !3007
  br label %11, !dbg !3008

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !3009
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !3009
  %10 = load i32, ptr %9, align 4, !dbg !3009
  br label %11, !dbg !3008

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !3008
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !3010
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !3011
  %15 = load i32, ptr %14, align 4, !dbg !3011
  %16 = tail call float @BtlCharApi_GetCenterHeight(i32 noundef %15) #12, !dbg !3012
  ret float %16, !dbg !3013
}

; Function Attrs: noimplicitfloat
declare !dbg !3014 dso_local float @BtlCharApi_GetCenterHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlOpp_GetParamWord0(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3015 {
    #dbg_value(ptr %0, !3017, !DIExpression(), !3018)
  %2 = load i32, ptr %0, align 8, !dbg !3019
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !3020
  %4 = icmp eq i32 %2, %3, !dbg !3021
  br i1 %4, label %5, label %7, !dbg !3022

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !3023
  br label %11, !dbg !3024

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !3025
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !3025
  %10 = load i32, ptr %9, align 4, !dbg !3025
  br label %11, !dbg !3024

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !3024
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !3026
  %14 = tail call i32 @BtlParam_GetUnk0(ptr noundef %13) #12, !dbg !3027
  ret i32 %14, !dbg !3028
}

; Function Attrs: noimplicitfloat
declare !dbg !3029 dso_local i32 @BtlParam_GetUnk0(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlOpp_GetPlayer(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3030 {
    #dbg_value(ptr %0, !3032, !DIExpression(), !3033)
  %2 = load i32, ptr %0, align 8, !dbg !3034
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !3035
  %4 = icmp eq i32 %2, %3, !dbg !3036
  br i1 %4, label %5, label %7, !dbg !3037

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !3038
  br label %11, !dbg !3039

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !3040
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !3040
  %10 = load i32, ptr %9, align 4, !dbg !3040
  br label %11, !dbg !3039

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !3039
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !3041
  %14 = load i32, ptr %13, align 8, !dbg !3042
  ret i32 %14, !dbg !3043
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlOpp_GetObjId(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3044 {
    #dbg_value(ptr %0, !3046, !DIExpression(), !3047)
  %2 = load i32, ptr %0, align 8, !dbg !3048
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !3049
  %4 = icmp eq i32 %2, %3, !dbg !3050
  br i1 %4, label %5, label %7, !dbg !3051

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !3052
  br label %11, !dbg !3053

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !3054
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !3054
  %10 = load i32, ptr %9, align 4, !dbg !3054
  br label %11, !dbg !3053

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !3053
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !3055
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !3056
  %15 = load i32, ptr %14, align 4, !dbg !3057
  ret i32 %15, !dbg !3058
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlOpp_GetObj(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3059 {
    #dbg_value(ptr %0, !3063, !DIExpression(), !3064)
  %2 = load i32, ptr %0, align 8, !dbg !3065
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !3066
  %4 = icmp eq i32 %2, %3, !dbg !3067
  br i1 %4, label %5, label %7, !dbg !3068

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !3069
  br label %11, !dbg !3070

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !3071
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !3071
  %10 = load i32, ptr %9, align 4, !dbg !3071
  br label %11, !dbg !3070

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !3070
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !3072
  %14 = tail call ptr @BtlChar_GetObj(ptr noundef %13) #12, !dbg !3073
  ret ptr %14, !dbg !3074
}

; Function Attrs: noimplicitfloat
declare !dbg !3075 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlOpp_GetSeenAction(ptr noundef %0) local_unnamed_addr #0 !dbg !3076 {
    #dbg_value(ptr %0, !3078, !DIExpression(), !3080)
  %2 = load i32, ptr %0, align 8, !dbg !3081
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !3082
  %4 = icmp eq i32 %2, %3, !dbg !3083
  br i1 %4, label %5, label %7, !dbg !3084

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !3085
  br label %11, !dbg !3086

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !3087
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !3087
  %10 = load i32, ptr %9, align 4, !dbg !3087
  br label %11, !dbg !3086

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !3086
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !3088
  %14 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !3089
    #dbg_value(ptr addrspace(271) %14, !3079, !DIExpression(), !3080)
  %15 = tail call i32 @BtlChar_GetStage(ptr noundef nonnull %0) #12, !dbg !3090
  %16 = icmp ult i32 %15, 6, !dbg !3092
  br i1 %16, label %20, label %17, !dbg !3093

17:                                               ; preds = %11
  %18 = tail call i32 @BtlChar_GetStage(ptr noundef %13) #12, !dbg !3094
  %19 = icmp ult i32 %18, 6, !dbg !3095
  br i1 %19, label %20, label %23, !dbg !3096

20:                                               ; preds = %17, %11
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 2384, !dbg !3097
  %22 = load i32, ptr addrspace(271) %21, align 8, !dbg !3099
  br label %25, !dbg !3100

23:                                               ; preds = %17
  %24 = tail call i32 @BtlAct_GetCurrent(ptr noundef %13) #12, !dbg !3101
  br label %25, !dbg !3102

25:                                               ; preds = %23, %20
  %26 = phi i32 [ %22, %20 ], [ %24, %23 ], !dbg !3080
  ret i32 %26, !dbg !3103
}

; Function Attrs: noimplicitfloat
declare !dbg !3104 dso_local i32 @BtlChar_GetStage(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlOpp_GetSeenUnk964(ptr noundef %0) local_unnamed_addr #0 !dbg !3107 {
    #dbg_value(ptr %0, !3109, !DIExpression(), !3111)
  %2 = load i32, ptr %0, align 8, !dbg !3112
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !3113
  %4 = icmp eq i32 %2, %3, !dbg !3114
  br i1 %4, label %5, label %7, !dbg !3115

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !3116
  br label %11, !dbg !3117

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !3118
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !3118
  %10 = load i32, ptr %9, align 4, !dbg !3118
  br label %11, !dbg !3117

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !3117
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !3119
    #dbg_value(ptr addrspace(271) poison, !3110, !DIExpression(), !3111)
  %14 = tail call i32 @BtlChar_GetStage(ptr noundef nonnull %0) #12, !dbg !3120
  %15 = icmp ult i32 %14, 6, !dbg !3122
  br i1 %15, label %20, label %16, !dbg !3123

16:                                               ; preds = %11
  %17 = tail call i32 @BtlChar_GetStage(ptr noundef %13) #12, !dbg !3124
  %18 = icmp ult i32 %17, 6, !dbg !3125
  %19 = select i1 %18, i32 2408, i32 2404, !dbg !3126
  br label %20, !dbg !3126

20:                                               ; preds = %16, %11
  %21 = phi i32 [ 2408, %11 ], [ %19, %16 ]
  %22 = addrspacecast ptr %13 to ptr addrspace(271), !dbg !3127
    #dbg_value(ptr addrspace(271) %22, !3110, !DIExpression(), !3111)
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 %21, !dbg !3111
  %24 = load i32, ptr addrspace(271) %23, align 4, !dbg !3111
  ret i32 %24, !dbg !3128
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetObjUnkFF8(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3129 {
    #dbg_value(ptr %0, !3131, !DIExpression(), !3132)
  %2 = load i32, ptr %0, align 8, !dbg !3133
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !3134
  %4 = icmp eq i32 %2, %3, !dbg !3135
  br i1 %4, label %5, label %7, !dbg !3136

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !3137
  br label %11, !dbg !3138

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !3139
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !3139
  %10 = load i32, ptr %9, align 4, !dbg !3139
  br label %11, !dbg !3138

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !3138
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !3140
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 12, !dbg !3141
  %15 = load i32, ptr %14, align 4, !dbg !3141
  %16 = tail call float @BtlCharApi_GetBodyUnkFF8(i32 noundef %15) #12, !dbg !3142
  ret float %16, !dbg !3143
}

; Function Attrs: noimplicitfloat
declare !dbg !3144 dso_local float @BtlCharApi_GetBodyUnkFF8(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlOpp_GetUnk15A0(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3145 {
    #dbg_value(ptr %0, !3147, !DIExpression(), !3150)
    #dbg_value(ptr %1, !3148, !DIExpression(), !3150)
  %3 = load i32, ptr %0, align 8, !dbg !3151
  %4 = load i32, ptr @gPortCamOf, align 4, !dbg !3152
  %5 = icmp eq i32 %3, %4, !dbg !3153
  br i1 %5, label %6, label %8, !dbg !3154

6:                                                ; preds = %2
  %7 = tail call i32 @Port_CamTarget(i32 noundef %3) #13, !dbg !3155
  br label %12, !dbg !3156

8:                                                ; preds = %2
  %9 = sext i32 %3 to i64, !dbg !3157
  %10 = getelementptr inbounds i32, ptr @gPortTarget, i64 %9, !dbg !3157
  %11 = load i32, ptr %10, align 4, !dbg !3157
  br label %12, !dbg !3156

12:                                               ; preds = %8, %6
  %13 = phi i32 [ %7, %6 ], [ %11, %8 ], !dbg !3156
  %14 = tail call ptr @BtlChar_Get(i32 noundef %13) #12, !dbg !3158
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !3159
    #dbg_value(ptr addrspace(271) %15, !3149, !DIExpression(), !3150)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 5536, !dbg !3160
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !3161
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %17) #12, !dbg !3162
  ret void, !dbg !3163
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlOpp_GetNodePos(ptr noundef readonly captures(none) %0, i32 noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !3164 {
    #dbg_value(ptr %0, !3168, !DIExpression(), !3175)
    #dbg_value(i32 %1, !3169, !DIExpression(), !3175)
    #dbg_value(ptr %2, !3170, !DIExpression(), !3175)
    #dbg_value(ptr %2, !3171, !DIExpression(), !3176)
    #dbg_value(i32 %1, !3173, !DIExpression(), !3176)
  %4 = load i32, ptr %0, align 8, !dbg !3177
  %5 = load i32, ptr @gPortCamOf, align 4, !dbg !3178
  %6 = icmp eq i32 %4, %5, !dbg !3179
  br i1 %6, label %7, label %9, !dbg !3180

7:                                                ; preds = %3
  %8 = tail call i32 @Port_CamTarget(i32 noundef %4) #13, !dbg !3181
  br label %13, !dbg !3182

9:                                                ; preds = %3
  %10 = sext i32 %4 to i64, !dbg !3183
  %11 = getelementptr inbounds i32, ptr @gPortTarget, i64 %10, !dbg !3183
  %12 = load i32, ptr %11, align 4, !dbg !3183
  br label %13, !dbg !3182

13:                                               ; preds = %9, %7
  %14 = phi i32 [ %8, %7 ], [ %12, %9 ], !dbg !3182
  %15 = tail call ptr @BtlChar_Get(i32 noundef %14) #12, !dbg !3184
  %16 = getelementptr inbounds nuw i8, ptr %15, i64 12, !dbg !3185
  %17 = load i32, ptr %16, align 4, !dbg !3186
    #dbg_value(i32 %17, !3174, !DIExpression(), !3176)
  tail call void @BtlCharApi_GetNodePos(i32 noundef %17, i32 noundef %1, ptr noundef %2) #12, !dbg !3187
  ret void, !dbg !3188
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlOpp_GetObjVecFA0(ptr noundef readonly captures(none) %0, ptr noundef %1) local_unnamed_addr #0 !dbg !3189 {
    #dbg_value(ptr %0, !3191, !DIExpression(), !3196)
    #dbg_value(ptr %1, !3192, !DIExpression(), !3196)
  %3 = load i32, ptr %0, align 8, !dbg !3197
  %4 = load i32, ptr @gPortCamOf, align 4, !dbg !3198
  %5 = icmp eq i32 %3, %4, !dbg !3199
  br i1 %5, label %6, label %8, !dbg !3200

6:                                                ; preds = %2
  %7 = tail call i32 @Port_CamTarget(i32 noundef %3) #13, !dbg !3201
  br label %12, !dbg !3202

8:                                                ; preds = %2
  %9 = sext i32 %3 to i64, !dbg !3203
  %10 = getelementptr inbounds i32, ptr @gPortTarget, i64 %9, !dbg !3203
  %11 = load i32, ptr %10, align 4, !dbg !3203
  br label %12, !dbg !3202

12:                                               ; preds = %8, %6
  %13 = phi i32 [ %7, %6 ], [ %11, %8 ], !dbg !3202
  %14 = tail call ptr @BtlChar_Get(i32 noundef %13) #12, !dbg !3204
  %15 = getelementptr inbounds nuw i8, ptr %14, i64 12, !dbg !3205
  %16 = load i32, ptr %15, align 4, !dbg !3205
  %17 = tail call ptr @BtlObj_Get(i32 noundef %16) #12, !dbg !3206
  %18 = addrspacecast ptr %17 to ptr addrspace(271), !dbg !3207
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4000, !dbg !3208
  %20 = load ptr addrspace(271), ptr addrspace(271) %19, align 4, !dbg !3209
    #dbg_value(ptr addrspace(271) %20, !3193, !DIExpression(), !3210)
    #dbg_value(ptr %1, !3195, !DIExpression(), !3210)
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !3211
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %21) #12, !dbg !3212
  ret void, !dbg !3213
}

; Function Attrs: noimplicitfloat
declare !dbg !3214 dso_local ptr @BtlObj_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlOpp_GetUnkD88(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3217 {
    #dbg_value(ptr %0, !3219, !DIExpression(), !3220)
  %2 = load i32, ptr %0, align 8, !dbg !3221
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !3222
  %4 = icmp eq i32 %2, %3, !dbg !3223
  br i1 %4, label %5, label %7, !dbg !3224

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !3225
  br label %11, !dbg !3226

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !3227
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !3227
  %10 = load i32, ptr %9, align 4, !dbg !3227
  br label %11, !dbg !3226

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !3226
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !3228
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 3464, !dbg !3229
  %15 = load i32, ptr %14, align 8, !dbg !3230
  ret i32 %15, !dbg !3231
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetClosingTime(ptr noundef %0) local_unnamed_addr #0 !dbg !3232 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !3251
    #dbg_assign(i1 poison, !3235, !DIExpression(), !3251, ptr %2, !DIExpression(), !3252)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !3253
    #dbg_assign(i1 poison, !3236, !DIExpression(), !3253, ptr %3, !DIExpression(), !3252)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !3254
    #dbg_assign(i1 poison, !3237, !DIExpression(), !3254, ptr %4, !DIExpression(), !3252)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !3255
    #dbg_assign(i1 poison, !3238, !DIExpression(), !3255, ptr %5, !DIExpression(), !3252)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !3256
    #dbg_assign(i1 poison, !3239, !DIExpression(), !3256, ptr %6, !DIExpression(), !3252)
  %7 = alloca %struct.Vec4, align 4, !DIAssignID !3257
    #dbg_assign(i1 poison, !3240, !DIExpression(), !3257, ptr %7, !DIExpression(), !3252)
    #dbg_value(ptr %0, !3234, !DIExpression(), !3252)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #14, !dbg !3258
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !3259
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #14, !dbg !3260
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #14, !dbg !3261
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #14, !dbg !3262
  call void @llvm.lifetime.start.p0(ptr nonnull %7) #14, !dbg !3263
  %8 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #12, !dbg !3264
    #dbg_value(ptr %8, !3245, !DIExpression(), !3265)
    #dbg_value(ptr %2, !3247, !DIExpression(), !3265)
  call void @Vec4_Copy(ptr noundef nonnull %2, ptr noundef %8) #12, !dbg !3266
    #dbg_value(float 0x3F50624DC0000000, !3244, !DIExpression(), !3252)
    #dbg_value(ptr %0, !2477, !DIExpression(), !3267)
    #dbg_value(ptr %4, !2478, !DIExpression(), !3267)
    #dbg_value(ptr %4, !2479, !DIExpression(), !3269)
  %9 = load i32, ptr %0, align 8, !dbg !3270
  %10 = load i32, ptr @gPortCamOf, align 4, !dbg !3271
  %11 = icmp eq i32 %9, %10, !dbg !3272
  br i1 %11, label %12, label %14, !dbg !3273

12:                                               ; preds = %1
  %13 = call i32 @Port_CamTarget(i32 noundef %9) #13, !dbg !3274
  br label %18, !dbg !3275

14:                                               ; preds = %1
  %15 = sext i32 %9 to i64, !dbg !3276
  %16 = getelementptr inbounds i32, ptr @gPortTarget, i64 %15, !dbg !3276
  %17 = load i32, ptr %16, align 4, !dbg !3276
  br label %18, !dbg !3275

18:                                               ; preds = %12, %14
  %19 = phi i32 [ %13, %12 ], [ %17, %14 ], !dbg !3275
  %20 = call ptr @BtlChar_Get(i32 noundef %19) #12, !dbg !3277
    #dbg_value(ptr %20, !2481, !DIExpression(), !3269)
  call void @BtlChar_GetSnapPos(ptr noundef %20, ptr noundef nonnull %4, i32 noundef 6) #12, !dbg !3278
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef nonnull %4, ptr noundef nonnull %2) #12, !dbg !3279
  %21 = call float @Vec3_Length(ptr noundef nonnull %6) #12, !dbg !3280
    #dbg_value(float %21, !3241, !DIExpression(), !3252)
  %22 = fcmp olt float %21, 0x3F50624DC0000000, !dbg !3281
  br i1 %22, label %49, label %23, !dbg !3283

23:                                               ; preds = %18
  %24 = fdiv float 1.000000e+00, %21, !dbg !3284
  call void @Vec4_Scale(ptr noundef nonnull %7, ptr noundef nonnull %6, float noundef %24) #12, !dbg !3285
  %25 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #12, !dbg !3286
  %26 = getelementptr inbounds nuw i8, ptr %25, i64 64, !dbg !3287
    #dbg_value(ptr %26, !3248, !DIExpression(), !3288)
    #dbg_value(ptr %3, !3250, !DIExpression(), !3288)
  call void @Vec4_Copy(ptr noundef nonnull %3, ptr noundef nonnull %26) #12, !dbg !3289
    #dbg_value(ptr %0, !2640, !DIExpression(), !3290)
    #dbg_value(ptr %5, !2641, !DIExpression(), !3290)
  %27 = load i32, ptr %0, align 8, !dbg !3292
  %28 = load i32, ptr @gPortCamOf, align 4, !dbg !3293
  %29 = icmp eq i32 %27, %28, !dbg !3294
  br i1 %29, label %30, label %32, !dbg !3295

30:                                               ; preds = %23
  %31 = call i32 @Port_CamTarget(i32 noundef %27) #13, !dbg !3296
  br label %36, !dbg !3297

32:                                               ; preds = %23
  %33 = sext i32 %27 to i64, !dbg !3298
  %34 = getelementptr inbounds i32, ptr @gPortTarget, i64 %33, !dbg !3298
  %35 = load i32, ptr %34, align 4, !dbg !3298
  br label %36, !dbg !3297

36:                                               ; preds = %30, %32
  %37 = phi i32 [ %31, %30 ], [ %35, %32 ], !dbg !3297
  %38 = call ptr @BtlChar_Get(i32 noundef %37) #12, !dbg !3299
  %39 = call ptr @BtlChar_GetPos(ptr noundef %38) #12, !dbg !3300
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 64, !dbg !3301
    #dbg_value(ptr %40, !2642, !DIExpression(), !3302)
    #dbg_value(ptr %5, !2644, !DIExpression(), !3302)
  call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef nonnull %40) #12, !dbg !3303
  %41 = call float @Vec3_Dot(ptr noundef nonnull %3, ptr noundef nonnull %7) #12, !dbg !3304
    #dbg_value(float %41, !3242, !DIExpression(), !3252)
  %42 = fcmp olt float %41, 0.000000e+00, !dbg !3305
  br i1 %42, label %49, label %43, !dbg !3307

43:                                               ; preds = %36
  %44 = call float @Vec3_Dot(ptr noundef nonnull %5, ptr noundef nonnull %7) #12, !dbg !3308
  %45 = fsub float %41, %44, !dbg !3309
    #dbg_value(float %45, !3243, !DIExpression(), !3252)
  %46 = fcmp olt float %45, 0x3F50624DC0000000, !dbg !3310
  br i1 %46, label %49, label %47, !dbg !3312

47:                                               ; preds = %43
  %48 = fdiv float %21, %45, !dbg !3313
  br label %49, !dbg !3314

49:                                               ; preds = %43, %36, %18, %47
  %50 = phi float [ %48, %47 ], [ 0.000000e+00, %18 ], [ 1.000000e+07, %36 ], [ 1.000000e+07, %43 ], !dbg !3252
  call void @llvm.lifetime.end.p0(ptr nonnull %7) #14, !dbg !3315
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #14, !dbg !3315
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #14, !dbg !3315
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #14, !dbg !3315
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !3315
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #14, !dbg !3315
  ret float %50, !dbg !3316
}

; Function Attrs: noimplicitfloat
declare !dbg !3317 dso_local float @Vec3_Dot(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlOpp_HasAbility(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !3320 {
    #dbg_value(ptr %0, !3324, !DIExpression(), !3329)
    #dbg_value(i32 %1, !3325, !DIExpression(), !3329)
    #dbg_value(i32 %1, !3326, !DIExpression(), !3330)
  %3 = load i32, ptr %0, align 8, !dbg !3331
  %4 = load i32, ptr @gPortCamOf, align 4, !dbg !3332
  %5 = icmp eq i32 %3, %4, !dbg !3333
  br i1 %5, label %6, label %8, !dbg !3334

6:                                                ; preds = %2
  %7 = tail call i32 @Port_CamTarget(i32 noundef %3) #13, !dbg !3335
  br label %12, !dbg !3336

8:                                                ; preds = %2
  %9 = sext i32 %3 to i64, !dbg !3337
  %10 = getelementptr inbounds i32, ptr @gPortTarget, i64 %9, !dbg !3337
  %11 = load i32, ptr %10, align 4, !dbg !3337
  br label %12, !dbg !3336

12:                                               ; preds = %8, %6
  %13 = phi i32 [ %7, %6 ], [ %11, %8 ], !dbg !3336
  %14 = tail call ptr @BtlChar_Get(i32 noundef %13) #12, !dbg !3338
    #dbg_value(ptr %14, !3328, !DIExpression(), !3330)
  %15 = tail call i32 @BtlMember_HasAbility(ptr noundef %14, i32 noundef %1) #12, !dbg !3339
  ret i32 %15, !dbg !3340
}

; Function Attrs: noimplicitfloat
declare !dbg !3341 dso_local i32 @BtlMember_HasAbility(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlOpp_GetUnk20F318(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3342 {
    #dbg_value(ptr %0, !3344, !DIExpression(), !3345)
  %2 = load i32, ptr %0, align 8, !dbg !3346
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !3347
  %4 = icmp eq i32 %2, %3, !dbg !3348
  br i1 %4, label %5, label %7, !dbg !3349

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !3350
  br label %11, !dbg !3351

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !3352
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !3352
  %10 = load i32, ptr %9, align 4, !dbg !3352
  br label %11, !dbg !3351

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !3351
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !3353
  %14 = tail call float @BtlParam_GetUnkC7Scale(ptr noundef %13) #12, !dbg !3354
  ret float %14, !dbg !3355
}

; Function Attrs: noimplicitfloat
declare !dbg !3356 dso_local float @BtlParam_GetUnkC7Scale(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlOpp_GetClashCountB(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !3357 {
    #dbg_value(ptr %0, !3359, !DIExpression(), !3360)
  %2 = load i32, ptr %0, align 8, !dbg !3361
  %3 = load i32, ptr @gPortCamOf, align 4, !dbg !3362
  %4 = icmp eq i32 %2, %3, !dbg !3363
  br i1 %4, label %5, label %7, !dbg !3364

5:                                                ; preds = %1
  %6 = tail call i32 @Port_CamTarget(i32 noundef %2) #13, !dbg !3365
  br label %11, !dbg !3366

7:                                                ; preds = %1
  %8 = sext i32 %2 to i64, !dbg !3367
  %9 = getelementptr inbounds i32, ptr @gPortTarget, i64 %8, !dbg !3367
  %10 = load i32, ptr %9, align 4, !dbg !3367
  br label %11, !dbg !3366

11:                                               ; preds = %7, %5
  %12 = phi i32 [ %6, %5 ], [ %10, %7 ], !dbg !3366
  %13 = tail call ptr @BtlChar_Get(i32 noundef %12) #12, !dbg !3368
  %14 = getelementptr inbounds nuw i8, ptr %13, i64 3664, !dbg !3369
  %15 = load i32, ptr %14, align 8, !dbg !3370
  ret i32 %15, !dbg !3371
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlOpp_MirrorFlags(ptr noundef %0) local_unnamed_addr #0 !dbg !3372 {
    #dbg_value(ptr %0, !3374, !DIExpression(), !3379)
  %2 = tail call i32 @BtlChar_GetCount() #12, !dbg !3380
  %3 = icmp sgt i32 %2, 2, !dbg !3381
  %4 = load i32, ptr %0, align 8, !dbg !3382
  br i1 %3, label %5, label %17, !dbg !3383

5:                                                ; preds = %1
  %6 = sext i32 %4 to i64, !dbg !3384
  %7 = getelementptr inbounds i32, ptr @gPortTarget, i64 %6, !dbg !3384
  %8 = load i32, ptr %7, align 4, !dbg !3385
    #dbg_value(i32 %8, !3376, !DIExpression(), !3386)
  %9 = tail call i32 @BtlChar_GetCount() #12, !dbg !3387
  %10 = icmp uge i32 %8, %9, !dbg !3388
  %11 = load i32, ptr %0, align 8, !dbg !3389
  %12 = icmp eq i32 %8, %11
  %13 = select i1 %10, i1 true, i1 %12, !dbg !3390
  %14 = icmp eq i32 %11, 0, !dbg !3390
  %15 = zext i1 %14 to i32, !dbg !3390
  %16 = select i1 %13, i32 %15, i32 %8, !dbg !3390
    #dbg_value(ptr addrspace(271) poison, !3375, !DIExpression(), !3379)
  br label %20, !dbg !3391

17:                                               ; preds = %1
  %18 = icmp eq i32 %4, 0, !dbg !3392
    #dbg_value(ptr addrspace(271) poison, !3375, !DIExpression(), !3379)
    #dbg_value(ptr addrspace(271) poison, !3375, !DIExpression(), !3379)
  %19 = zext i1 %18 to i32
  br label %20

20:                                               ; preds = %17, %5
  %21 = phi i32 [ %19, %17 ], [ %16, %5 ]
  %22 = tail call ptr @BtlChar_Get(i32 noundef %21) #12, !dbg !3382
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !3382
    #dbg_value(ptr addrspace(271) %23, !3375, !DIExpression(), !3379)
  tail call void @BtlChar_ClearFlagRange(ptr noundef nonnull %0, i32 noundef 172, i32 noundef 185) #12, !dbg !3394
  %24 = tail call i32 @BtlChar_TestFlag(ptr noundef %22, i32 noundef 11) #12, !dbg !3395
  %25 = icmp eq i32 %24, 0, !dbg !3397
  br i1 %25, label %27, label %26, !dbg !3398

26:                                               ; preds = %20
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 172) #12, !dbg !3399
  br label %27, !dbg !3401

27:                                               ; preds = %26, %20
  %28 = tail call i32 @BtlChar_TestFlag(ptr noundef %22, i32 noundef 26) #12, !dbg !3402
  %29 = icmp eq i32 %28, 0, !dbg !3404
  br i1 %29, label %31, label %30, !dbg !3405

30:                                               ; preds = %27
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 173) #12, !dbg !3406
  br label %31, !dbg !3408

31:                                               ; preds = %30, %27
  %32 = tail call i32 @BtlChar_TestFlag(ptr noundef %22, i32 noundef 63) #12, !dbg !3409
  %33 = icmp eq i32 %32, 0, !dbg !3411
  br i1 %33, label %35, label %34, !dbg !3412

34:                                               ; preds = %31
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 174) #12, !dbg !3413
  br label %35, !dbg !3415

35:                                               ; preds = %34, %31
  %36 = tail call i32 @BtlChar_TestFlag(ptr noundef %22, i32 noundef 133) #12, !dbg !3416
  %37 = icmp eq i32 %36, 0, !dbg !3418
  br i1 %37, label %39, label %38, !dbg !3419

38:                                               ; preds = %35
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 179) #12, !dbg !3420
  br label %39, !dbg !3422

39:                                               ; preds = %38, %35
  %40 = tail call i32 @BtlAct_GetCurrent(ptr noundef %22) #12, !dbg !3423
  %41 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %40) #12, !dbg !3425
  %42 = icmp eq i32 %41, 0, !dbg !3426
  br i1 %42, label %44, label %43, !dbg !3427

43:                                               ; preds = %39
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 175) #12, !dbg !3428
  br label %44, !dbg !3430

44:                                               ; preds = %43, %39
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 12, !dbg !3431
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !3431
  %47 = tail call i32 @BtlCharApi_IsInSkill(i32 noundef %46) #12, !dbg !3433
  %48 = icmp eq i32 %47, 0, !dbg !3434
  br i1 %48, label %50, label %49, !dbg !3435

49:                                               ; preds = %44
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 176) #12, !dbg !3436
  br label %50, !dbg !3438

50:                                               ; preds = %49, %44
  %51 = tail call i32 @BtlChar_GetCount() #12, !dbg !3439
  %52 = icmp sgt i32 %51, 2, !dbg !3441
  br i1 %52, label %53, label %69, !dbg !3442

53:                                               ; preds = %50
  %54 = load i32, ptr %0, align 8, !dbg !3443
    #dbg_value(i32 %54, !3444, !DIExpression(), !3448)
    #dbg_value(i32 0, !3447, !DIExpression(), !3448)
  %55 = tail call i32 @BtlChar_GetCount() #12, !dbg !3450
  %56 = icmp sgt i32 %55, 0, !dbg !3452
  br i1 %56, label %57, label %72, !dbg !3453

57:                                               ; preds = %53, %65
  %58 = phi i32 [ %66, %65 ], [ 0, %53 ]
    #dbg_value(i32 %58, !3447, !DIExpression(), !3448)
  %59 = tail call i32 @Port_IsEnemy(i32 noundef %54, i32 noundef %58) #13, !dbg !3454
  %60 = icmp eq i32 %59, 0, !dbg !3457
  br i1 %60, label %65, label %61, !dbg !3458

61:                                               ; preds = %57
  %62 = tail call ptr @BtlChar_Get(i32 noundef %58) #12, !dbg !3459
  %63 = tail call i32 @BtlChar_IsDead(ptr noundef %62) #12, !dbg !3460
  %64 = icmp eq i32 %63, 0, !dbg !3461
  br i1 %64, label %73, label %65, !dbg !3462

65:                                               ; preds = %61, %57
  %66 = add nuw nsw i32 %58, 1, !dbg !3463
    #dbg_value(i32 %66, !3447, !DIExpression(), !3448)
  %67 = tail call i32 @BtlChar_GetCount() #12, !dbg !3450
  %68 = icmp slt i32 %66, %67, !dbg !3464
  br i1 %68, label %57, label %72, !dbg !3465, !llvm.loop !3466

69:                                               ; preds = %50
  %70 = tail call i32 @BtlChar_IsDead(ptr noundef %22) #12, !dbg !3469
  %71 = icmp eq i32 %70, 0, !dbg !3470
  br i1 %71, label %73, label %72, !dbg !3471

72:                                               ; preds = %65, %53, %69
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 177) #12, !dbg !3472
  br label %73, !dbg !3474

73:                                               ; preds = %61, %72, %69
  %74 = tail call i32 @BtlChar_TestFlag(ptr noundef %22, i32 noundef 204) #12, !dbg !3475
  %75 = icmp eq i32 %74, 0, !dbg !3477
  br i1 %75, label %77, label %76, !dbg !3478

76:                                               ; preds = %73
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 180) #12, !dbg !3479
  br label %77, !dbg !3481

77:                                               ; preds = %76, %73
  %78 = tail call i32 @BtlChar_TestFlag(ptr noundef %22, i32 noundef 38) #12, !dbg !3482
  %79 = icmp eq i32 %78, 0, !dbg !3484
  br i1 %79, label %81, label %80, !dbg !3485

80:                                               ; preds = %77
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 178) #12, !dbg !3486
  br label %81, !dbg !3488

81:                                               ; preds = %80, %77
  %82 = tail call i32 @BtlChar_TestFlag(ptr noundef %22, i32 noundef 39) #12, !dbg !3489
  %83 = icmp eq i32 %82, 0, !dbg !3491
  br i1 %83, label %85, label %84, !dbg !3492

84:                                               ; preds = %81
  tail call void @ChrCam_EndCut(ptr noundef nonnull %0) #12, !dbg !3493
  br label %85, !dbg !3495

85:                                               ; preds = %84, %81
  %86 = tail call i32 @BtlChar_TestFlag(ptr noundef %22, i32 noundef 144) #12, !dbg !3496
  %87 = icmp eq i32 %86, 0, !dbg !3498
  br i1 %87, label %89, label %88, !dbg !3499

88:                                               ; preds = %85
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 181) #12, !dbg !3500
  br label %89, !dbg !3502

89:                                               ; preds = %88, %85
  %90 = tail call i32 @BtlChar_TestFlag(ptr noundef %22, i32 noundef 22) #12, !dbg !3503
  %91 = icmp eq i32 %90, 0, !dbg !3505
  br i1 %91, label %93, label %92, !dbg !3506

92:                                               ; preds = %89
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 182) #12, !dbg !3507
  br label %93, !dbg !3509

93:                                               ; preds = %92, %89
  %94 = tail call i32 @BtlChar_TestFlag(ptr noundef %22, i32 noundef 23) #12, !dbg !3510
  %95 = icmp eq i32 %94, 0, !dbg !3512
  br i1 %95, label %97, label %96, !dbg !3513

96:                                               ; preds = %93
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 183) #12, !dbg !3514
  br label %97, !dbg !3516

97:                                               ; preds = %96, %93
  %98 = tail call i32 @BtlChar_TestFlag(ptr noundef %22, i32 noundef 40) #12, !dbg !3517
  %99 = icmp eq i32 %98, 0, !dbg !3519
  br i1 %99, label %101, label %100, !dbg !3520

100:                                              ; preds = %97
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 214) #12, !dbg !3521
  br label %101, !dbg !3523

101:                                              ; preds = %100, %97
  %102 = tail call i32 @BtlChar_TestFlag(ptr noundef %22, i32 noundef 220) #12, !dbg !3524
  %103 = icmp eq i32 %102, 0, !dbg !3526
  br i1 %103, label %105, label %104, !dbg !3527

104:                                              ; preds = %101
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 184) #12, !dbg !3528
  br label %105, !dbg !3530

105:                                              ; preds = %104, %101
  %106 = tail call i32 @BtlChar_TestFlag(ptr noundef %22, i32 noundef 146) #12, !dbg !3531
  %107 = icmp eq i32 %106, 0, !dbg !3533
  br i1 %107, label %109, label %108, !dbg !3534

108:                                              ; preds = %105
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 185) #12, !dbg !3535
  br label %109, !dbg !3537

109:                                              ; preds = %108, %105
  ret void, !dbg !3538
}

; Function Attrs: noimplicitfloat
declare !dbg !3539 dso_local void @BtlChar_ClearFlagRange(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3542 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3545 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3546 dso_local i32 @BtlCharApi_IsInSkill(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3547 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_ReviveSpectator(i32 noundef %0) local_unnamed_addr #8 !dbg !3548 {
    #dbg_value(i32 %0, !3550, !DIExpression(), !3551)
  %2 = icmp ult i32 %0, 16, !dbg !3552
  br i1 %2, label %3, label %8, !dbg !3554

3:                                                ; preds = %1
  %4 = zext nneg i32 %0 to i64, !dbg !3555
  %5 = getelementptr inbounds nuw i32, ptr @sPortWatch, i64 %4, !dbg !3555
  store i32 -1, ptr %5, align 4, !dbg !3557
  %6 = getelementptr inbounds nuw i32, ptr @sPortWatchWait, i64 %4, !dbg !3558
  store i32 0, ptr %6, align 4, !dbg !3559
  %7 = getelementptr inbounds nuw i32, ptr @sPortTargetHold, i64 %4, !dbg !3560
  store i32 0, ptr %7, align 4, !dbg !3561
  br label %8, !dbg !3562

8:                                                ; preds = %3, %1
  ret void, !dbg !3563
}

; Function Attrs: noimplicitfloat
declare !dbg !3564 dso_local i32 @BtlSeq_GetState() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3565 dso_local i32 @Port_StoryActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3566 dso_local i32 @Port_StorySceneParked(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3567 dso_local i32 @BtlChar_IsFrozen(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3570 dso_local i32 @ChrCam_IsCutActive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc i32 @Port_WatchNext(i32 noundef range(i32 -2147483648, 16) %0, i32 noundef %1) unnamed_addr #0 !dbg !3571 {
  %3 = alloca [16 x i32], align 16, !DIAssignID !3583
    #dbg_assign(i1 poison, !3576, !DIExpression(), !3583, ptr %3, !DIExpression(), !3584)
    #dbg_value(i32 %0, !3573, !DIExpression(), !3584)
    #dbg_value(i32 %1, !3574, !DIExpression(), !3584)
  %4 = tail call i32 @BtlChar_GetCount() #12, !dbg !3585
    #dbg_value(i32 %4, !3575, !DIExpression(), !3584)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #14, !dbg !3586
    #dbg_value(i32 0, !3577, !DIExpression(), !3584)
    #dbg_value(i32 -1, !3579, !DIExpression(), !3584)
    #dbg_value(i32 0, !3578, !DIExpression(), !3584)
  %5 = icmp sgt i32 %4, 0, !dbg !3587
  br i1 %5, label %8, label %120, !dbg !3589

6:                                                ; preds = %19
    #dbg_value(i32 0, !3578, !DIExpression(), !3584)
    #dbg_value(i32 %20, !3577, !DIExpression(), !3584)
  %7 = icmp slt i32 %20, 16, !dbg !3590
  br i1 %7, label %34, label %25, !dbg !3592

8:                                                ; preds = %2, %19
  %9 = phi i32 [ %21, %19 ], [ 0, %2 ]
  %10 = phi i32 [ %20, %19 ], [ 0, %2 ]
    #dbg_value(i32 %9, !3578, !DIExpression(), !3584)
    #dbg_value(i32 %10, !3577, !DIExpression(), !3584)
  %11 = icmp eq i32 %9, %0, !dbg !3593
  br i1 %11, label %19, label %12, !dbg !3596

12:                                               ; preds = %8
  %13 = tail call i32 @Port_IsEnemy(i32 noundef %0, i32 noundef %9) #13, !dbg !3597
  %14 = icmp eq i32 %13, 0, !dbg !3598
  br i1 %14, label %15, label %19, !dbg !3599

15:                                               ; preds = %12
  %16 = add nsw i32 %10, 1, !dbg !3600
    #dbg_value(i32 %16, !3577, !DIExpression(), !3584)
  %17 = sext i32 %10 to i64, !dbg !3602
  %18 = getelementptr inbounds i32, ptr %3, i64 %17, !dbg !3602
  store i32 %9, ptr %18, align 4, !dbg !3603
  br label %19, !dbg !3604

19:                                               ; preds = %8, %12, %15
  %20 = phi i32 [ %10, %12 ], [ %16, %15 ], [ %10, %8 ], !dbg !3584
    #dbg_value(i32 %20, !3577, !DIExpression(), !3584)
  %21 = add nuw nsw i32 %9, 1, !dbg !3605
    #dbg_value(i32 %21, !3578, !DIExpression(), !3584)
  %22 = icmp slt i32 %21, %4, !dbg !3606
  %23 = icmp slt i32 %20, 16, !dbg !3607
  %24 = select i1 %22, i1 %23, i1 false, !dbg !3607
  br i1 %24, label %8, label %6, !dbg !3608, !llvm.loop !3609

25:                                               ; preds = %45, %6
  %26 = phi i32 [ %20, %6 ], [ %46, %45 ], !dbg !3584
    #dbg_value(i32 -1, !3579, !DIExpression(), !3584)
    #dbg_value(i32 0, !3578, !DIExpression(), !3584)
  %27 = icmp sgt i32 %26, 0, !dbg !3612
  br i1 %27, label %28, label %120, !dbg !3614

28:                                               ; preds = %25
  %29 = zext nneg i32 %26 to i64, !dbg !3615
  %30 = and i64 %29, 3, !dbg !3616
  %31 = icmp ult i32 %26, 4, !dbg !3616
  br i1 %31, label %53, label %32, !dbg !3616

32:                                               ; preds = %28
  %33 = and i64 %29, 2147483644, !dbg !3616
  br label %72, !dbg !3616

34:                                               ; preds = %6, %45
  %35 = phi i32 [ %47, %45 ], [ 0, %6 ]
  %36 = phi i32 [ %46, %45 ], [ %20, %6 ]
    #dbg_value(i32 %35, !3578, !DIExpression(), !3584)
    #dbg_value(i32 %36, !3577, !DIExpression(), !3584)
  %37 = icmp eq i32 %35, %0, !dbg !3617
  br i1 %37, label %45, label %38, !dbg !3620

38:                                               ; preds = %34
  %39 = tail call i32 @Port_IsEnemy(i32 noundef %0, i32 noundef %35) #13, !dbg !3621
  %40 = icmp eq i32 %39, 0, !dbg !3622
  br i1 %40, label %45, label %41, !dbg !3623

41:                                               ; preds = %38
  %42 = add nsw i32 %36, 1, !dbg !3624
    #dbg_value(i32 %42, !3577, !DIExpression(), !3584)
  %43 = sext i32 %36 to i64, !dbg !3626
  %44 = getelementptr inbounds i32, ptr %3, i64 %43, !dbg !3626
  store i32 %35, ptr %44, align 4, !dbg !3627
  br label %45, !dbg !3628

45:                                               ; preds = %34, %38, %41
  %46 = phi i32 [ %42, %41 ], [ %36, %38 ], [ %36, %34 ], !dbg !3584
    #dbg_value(i32 %46, !3577, !DIExpression(), !3584)
  %47 = add nuw nsw i32 %35, 1, !dbg !3629
    #dbg_value(i32 %47, !3578, !DIExpression(), !3584)
  %48 = icmp slt i32 %47, %4, !dbg !3630
  %49 = icmp slt i32 %46, 16, !dbg !3631
  %50 = select i1 %48, i1 %49, i1 false, !dbg !3631
  br i1 %50, label %34, label %25, !dbg !3632, !llvm.loop !3633

51:                                               ; preds = %72
  %52 = icmp eq i64 %30, 0, !dbg !3616
  br i1 %52, label %69, label %53, !dbg !3616

53:                                               ; preds = %51, %28
  %54 = phi i64 [ 0, %28 ], [ %99, %51 ]
  %55 = phi i32 [ -1, %28 ], [ %98, %51 ]
  %56 = icmp ne i64 %30, 0, !dbg !3636
  tail call void @llvm.assume(i1 %56), !dbg !3636
  br label %57, !dbg !3636

57:                                               ; preds = %57, %53
  %58 = phi i64 [ %54, %53 ], [ %66, %57 ]
  %59 = phi i32 [ %55, %53 ], [ %65, %57 ]
  %60 = phi i64 [ 0, %53 ], [ %67, %57 ]
    #dbg_value(i32 %59, !3579, !DIExpression(), !3584)
    #dbg_value(i64 %58, !3578, !DIExpression(), !3584)
  %61 = getelementptr inbounds nuw i32, ptr %3, i64 %58, !dbg !3637
  %62 = load i32, ptr %61, align 4, !dbg !3637
  %63 = icmp eq i32 %62, %1, !dbg !3640
  %64 = trunc nuw nsw i64 %58 to i32, !dbg !3641
  %65 = select i1 %63, i32 %64, i32 %59, !dbg !3641
    #dbg_value(i32 %65, !3579, !DIExpression(), !3584)
  %66 = add nuw nsw i64 %58, 1, !dbg !3642
    #dbg_value(i64 %66, !3578, !DIExpression(), !3584)
  %67 = add i64 %60, 1, !dbg !3643
  %68 = icmp eq i64 %67, %30, !dbg !3643
  br i1 %68, label %69, label %57, !dbg !3643, !llvm.loop !3644

69:                                               ; preds = %57, %51
  %70 = phi i32 [ %98, %51 ], [ %65, %57 ], !dbg !3646
    #dbg_value(i32 1, !3578, !DIExpression(), !3584)
  %71 = add i32 %70, %26
  br label %102, !dbg !3647

72:                                               ; preds = %72, %32
  %73 = phi i64 [ 0, %32 ], [ %99, %72 ]
  %74 = phi i32 [ -1, %32 ], [ %98, %72 ]
  %75 = phi i64 [ 0, %32 ], [ %100, %72 ]
    #dbg_value(i32 %74, !3579, !DIExpression(), !3584)
    #dbg_value(i64 %73, !3578, !DIExpression(), !3584)
  %76 = getelementptr inbounds nuw i32, ptr %3, i64 %73, !dbg !3637
  %77 = load i32, ptr %76, align 16, !dbg !3637
  %78 = icmp eq i32 %77, %1, !dbg !3648
  %79 = trunc nuw nsw i64 %73 to i32, !dbg !3646
  %80 = select i1 %78, i32 %79, i32 %74, !dbg !3646
    #dbg_value(i32 %80, !3579, !DIExpression(), !3584)
  %81 = or disjoint i64 %73, 1, !dbg !3649
    #dbg_value(i64 %81, !3578, !DIExpression(), !3584)
  %82 = getelementptr inbounds nuw i32, ptr %3, i64 %81, !dbg !3637
  %83 = load i32, ptr %82, align 4, !dbg !3637
  %84 = icmp eq i32 %83, %1, !dbg !3650
  %85 = trunc nuw nsw i64 %81 to i32, !dbg !3651
  %86 = select i1 %84, i32 %85, i32 %80, !dbg !3651
    #dbg_value(i32 %86, !3579, !DIExpression(), !3584)
  %87 = or disjoint i64 %73, 2, !dbg !3652
    #dbg_value(i64 %87, !3578, !DIExpression(), !3584)
  %88 = getelementptr inbounds nuw i32, ptr %3, i64 %87, !dbg !3637
  %89 = load i32, ptr %88, align 8, !dbg !3637
  %90 = icmp eq i32 %89, %1, !dbg !3653
  %91 = trunc nuw nsw i64 %87 to i32, !dbg !3654
  %92 = select i1 %90, i32 %91, i32 %86, !dbg !3654
    #dbg_value(i32 %92, !3579, !DIExpression(), !3584)
  %93 = or disjoint i64 %73, 3, !dbg !3655
    #dbg_value(i64 %93, !3578, !DIExpression(), !3584)
  %94 = getelementptr inbounds nuw i32, ptr %3, i64 %93, !dbg !3637
  %95 = load i32, ptr %94, align 4, !dbg !3637
  %96 = icmp eq i32 %95, %1, !dbg !3656
  %97 = trunc nuw nsw i64 %93 to i32, !dbg !3657
  %98 = select i1 %96, i32 %97, i32 %92, !dbg !3657
    #dbg_value(i32 %98, !3579, !DIExpression(), !3584)
  %99 = add nuw nsw i64 %73, 4, !dbg !3658
    #dbg_value(i64 %99, !3578, !DIExpression(), !3584)
  %100 = add i64 %75, 4, !dbg !3659
  %101 = icmp eq i64 %100, %33, !dbg !3659
  br i1 %101, label %51, label %72, !dbg !3659, !llvm.loop !3660

102:                                              ; preds = %69, %117
  %103 = phi i32 [ 1, %69 ], [ %118, %117 ]
    #dbg_value(i32 %103, !3578, !DIExpression(), !3584)
  %104 = add i32 %71, %103, !dbg !3662
  %105 = srem i32 %104, %26, !dbg !3663
  %106 = sext i32 %105 to i64, !dbg !3664
  %107 = getelementptr inbounds i32, ptr %3, i64 %106, !dbg !3664
  %108 = load i32, ptr %107, align 4, !dbg !3665
    #dbg_value(i32 %108, !3580, !DIExpression(), !3666)
    #dbg_value(i32 %0, !1862, !DIExpression(), !3667)
    #dbg_value(i32 %108, !1865, !DIExpression(), !3667)
  %109 = icmp eq i32 %108, %0, !dbg !3670
  br i1 %109, label %117, label %110, !dbg !3671

110:                                              ; preds = %102
  %111 = tail call i32 @BtlChar_GetCount() #12, !dbg !3672
  %112 = icmp ult i32 %108, %111, !dbg !3673
  br i1 %112, label %113, label %117, !dbg !3674

113:                                              ; preds = %110
  %114 = tail call ptr @BtlChar_Get(i32 noundef %108) #12, !dbg !3675
  %115 = tail call i32 @BtlChar_IsDead(ptr noundef %114) #12, !dbg !3676
  %116 = icmp eq i32 %115, 0, !dbg !3677
  br i1 %116, label %120, label %117

117:                                              ; preds = %102, %110, %113
  %118 = add nuw i32 %103, 1, !dbg !3678
    #dbg_value(i32 %118, !3578, !DIExpression(), !3584)
  %119 = icmp eq i32 %103, %26, !dbg !3679
  br i1 %119, label %120, label %102, !dbg !3680, !llvm.loop !3681

120:                                              ; preds = %113, %117, %2, %25
  %121 = phi i32 [ -1, %25 ], [ -1, %2 ], [ %108, %113 ], [ -1, %117 ], !dbg !3584
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #14, !dbg !3684
  ret i32 %121, !dbg !3685
}

; Function Attrs: noimplicitfloat
declare !dbg !3686 dso_local ptr @Port_Pad(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3745 dso_local i32 @BtlInput_IsPressed(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3746 dso_local i32 @Port_ProjectPoint(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3749 dso_local void @Port_TargetLog(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !3752 dso_local void @Port_CamFollowLog(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #9

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #9

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #10

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #11

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nofree noimplicitfloat norecurse nosync nounwind memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #9 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #11 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #12 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #13 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #14 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!97, !98, !99, !100, !101, !102, !103}
!llvm.ident = !{!104}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gPortTarget", scope: !2, file: !27, line: 68, type: !42, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !24, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/btl_char_flag_opp.c", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!4 = !{!5, !8, !10, !13}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 32)
!9 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !12)
!12 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 32)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !16, line: 13, baseType: !17)
!16 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!17 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !16, line: 8, size: 128, elements: !18)
!18 = !{!19, !21, !22, !23}
!19 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !17, file: !16, line: 9, baseType: !20, size: 32)
!20 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !17, file: !16, line: 10, baseType: !20, size: 32, offset: 32)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !17, file: !16, line: 11, baseType: !20, size: 32, offset: 64)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !17, file: !16, line: 12, baseType: !20, size: 32, offset: 96)
!24 = !{!0, !25, !29, !35, !40, !45, !47, !49, !51, !53, !56, !58, !60, !62, !64, !69, !74, !91}
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(name: "gPortCamOf", scope: !2, file: !27, line: 302, type: !28, isLocal: false, isDefinition: true)
!27 = !DIFile(filename: "/src/src/battle/btl_char_flag_opp.c", directory: "")
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !9)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !27, line: 397, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 216, elements: !33)
!32 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!33 = !{!34}
!34 = !DISubrange(count: 27)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !27, line: 398, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 160, elements: !38)
!38 = !{!39}
!39 = !DISubrange(count: 20)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(name: "sPortTargetHold", scope: !2, file: !27, line: 69, type: !42, isLocal: true, isDefinition: true)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 512, elements: !43)
!43 = !{!44}
!44 = !DISubrange(count: 16)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(name: "sPortLock", scope: !2, file: !27, line: 137, type: !42, isLocal: true, isDefinition: true)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(name: "sPortLockAuto", scope: !2, file: !27, line: 138, type: !42, isLocal: true, isDefinition: true)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(name: "sPortLockNew", scope: !2, file: !27, line: 140, type: !42, isLocal: true, isDefinition: true)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "sPortWatchWait", scope: !2, file: !27, line: 143, type: !42, isLocal: true, isDefinition: true)
!53 = !DIGlobalVariableExpression(var: !54, expr: !DIExpression())
!54 = distinct !DIGlobalVariable(name: "sControlOwner", scope: !2, file: !27, line: 149, type: !55, isLocal: true, isDefinition: true)
!55 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !43)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(name: "sControlTarget", scope: !2, file: !27, line: 149, type: !55, isLocal: true, isDefinition: true)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(name: "sControlNotice", scope: !2, file: !27, line: 149, type: !55, isLocal: true, isDefinition: true)
!60 = !DIGlobalVariableExpression(var: !61, expr: !DIExpression())
!61 = distinct !DIGlobalVariable(name: "sPortWatch", scope: !2, file: !27, line: 141, type: !42, isLocal: true, isDefinition: true)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !27, line: 391, type: !31, isLocal: true, isDefinition: true)
!64 = !DIGlobalVariableExpression(var: !65, expr: !DIExpression())
!65 = distinct !DIGlobalVariable(scope: null, file: !27, line: 409, type: !66, isLocal: true, isDefinition: true)
!66 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 200, elements: !67)
!67 = !{!68}
!68 = !DISubrange(count: 25)
!69 = !DIGlobalVariableExpression(var: !70, expr: !DIExpression())
!70 = distinct !DIGlobalVariable(scope: null, file: !27, line: 429, type: !71, isLocal: true, isDefinition: true)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 240, elements: !72)
!72 = !{!73}
!73 = !DISubrange(count: 30)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "lastCam", scope: !76, file: !27, line: 305, type: !88, isLocal: true, isDefinition: true)
!76 = distinct !DISubprogram(name: "Port_CamTargetLog", scope: !27, file: !27, line: 304, type: !77, scopeLine: 304, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !79, keyInstructions: true)
!77 = !DISubroutineType(types: !78)
!78 = !{null, !28}
!79 = !{!80, !81, !85, !86, !87}
!80 = !DILocalVariable(name: "i", arg: 1, scope: !76, file: !27, line: 304, type: !28)
!81 = !DILocalVariable(name: "__r2l12", scope: !82, file: !27, line: 311, type: !28)
!82 = distinct !DILexicalBlock(scope: !83, file: !27, line: 311, column: 10)
!83 = distinct !DILexicalBlock(scope: !84, file: !27, line: 308, column: 109)
!84 = distinct !DILexicalBlock(scope: !76, file: !27, line: 308, column: 9)
!85 = !DILocalVariable(name: "__r2l13", scope: !82, file: !27, line: 311, type: !28)
!86 = !DILocalVariable(name: "__r2l14", scope: !82, file: !27, line: 311, type: !28)
!87 = !DILocalVariable(name: "__r2l15", scope: !82, file: !27, line: 311, type: !28)
!88 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 64, elements: !89)
!89 = !{!90}
!90 = !DISubrange(count: 2)
!91 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression())
!92 = distinct !DIGlobalVariable(name: "lastGame", scope: !76, file: !27, line: 305, type: !88, isLocal: true, isDefinition: true)
!93 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression(DW_OP_LLVM_fragment, 0, 32))
!94 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression(DW_OP_LLVM_fragment, 32, 32))
!95 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression(DW_OP_LLVM_fragment, 0, 32))
!96 = !DIGlobalVariableExpression(var: !92, expr: !DIExpression(DW_OP_LLVM_fragment, 32, 32))
!97 = !{i32 7, !"Dwarf Version", i32 4}
!98 = !{i32 2, !"Debug Info Version", i32 3}
!99 = !{i32 1, !"wchar_size", i32 2}
!100 = !{i32 8, !"PIC Level", i32 2}
!101 = !{i32 7, !"uwtable", i32 2}
!102 = !{i32 1, !"MaxTLSAlign", i32 65536}
!103 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!104 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!105 = distinct !DISubprogram(name: "Port_Team", scope: !27, file: !27, line: 71, type: !106, scopeLine: 71, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !108, keyInstructions: true)
!106 = !DISubroutineType(types: !107)
!107 = !{!28, !28}
!108 = !{!109, !110, !112}
!109 = !DILocalVariable(name: "i", arg: 1, scope: !105, file: !27, line: 71, type: !28)
!110 = !DILocalVariable(name: "__r2l1", scope: !111, file: !27, line: 73, type: !9)
!111 = distinct !DILexicalBlock(scope: !105, file: !27, line: 73, column: 13)
!112 = !DILocalVariable(name: "__r2l2", scope: !111, file: !27, line: 73, type: !28)
!113 = !DILocation(line: 0, scope: !105)
!114 = !DILocation(line: 73, column: 39, scope: !111, atomGroup: 3, atomRank: 2)
!115 = !DILocation(line: 73, column: 37, scope: !111, atomGroup: 3, atomRank: 1)
!116 = !DILocation(line: 73, column: 66, scope: !111)
!117 = !DILocation(line: 73, column: 49, scope: !111)
!118 = !DILocation(line: 73, column: 37, scope: !111)
!119 = !DILocation(line: 73, column: 37, scope: !111, atomGroup: 2, atomRank: 2)
!120 = !DILocation(line: 0, scope: !111)
!121 = !DILocation(line: 73, column: 99, scope: !111, atomGroup: 1, atomRank: 2)
!122 = !DILocation(line: 73, column: 5, scope: !105, atomGroup: 1, atomRank: 1)
!123 = !DISubprogram(name: "Port_FightTeam", scope: !27, file: !27, line: 66, type: !124, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!124 = !DISubroutineType(types: !125)
!125 = !{!9, !9}
!126 = !DISubprogram(name: "Port_StoryTeam", scope: !27, file: !27, line: 72, type: !127, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!127 = !DISubroutineType(types: !128)
!128 = !{!28, !28, !28}
!129 = distinct !DISubprogram(name: "Port_IsEnemy", scope: !27, file: !27, line: 75, type: !127, scopeLine: 75, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !130, keyInstructions: true)
!130 = !{!131, !132}
!131 = !DILocalVariable(name: "a", arg: 1, scope: !129, file: !27, line: 75, type: !28)
!132 = !DILocalVariable(name: "b", arg: 2, scope: !129, file: !27, line: 75, type: !28)
!133 = !DILocation(line: 0, scope: !129)
!134 = !DILocation(line: 76, column: 64, scope: !135)
!135 = distinct !DILexicalBlock(scope: !129, file: !27, line: 76, column: 64)
!136 = !DILocation(line: 76, column: 64, scope: !135, atomGroup: 1, atomRank: 2)
!137 = !DILocation(line: 76, column: 77, scope: !135, atomGroup: 1, atomRank: 1)
!138 = !DILocation(line: 76, column: 79, scope: !135)
!139 = !DILocation(line: 76, column: 79, scope: !135, atomGroup: 2, atomRank: 2)
!140 = !DILocation(line: 76, column: 77, scope: !135, atomGroup: 2, atomRank: 1)
!141 = !DILocation(line: 76, column: 100, scope: !135, atomGroup: 3, atomRank: 2)
!142 = !DILocation(line: 76, column: 93, scope: !135, atomGroup: 3, atomRank: 1)
!143 = !DILocation(line: 76, column: 134, scope: !129, atomGroup: 5, atomRank: 2)
!144 = !DILocation(line: 76, column: 139, scope: !129, atomGroup: 5, atomRank: 1)
!145 = !DILocation(line: 0, scope: !105, inlinedAt: !146)
!146 = distinct !DILocation(line: 76, column: 142, scope: !129)
!147 = !DILocation(line: 73, column: 39, scope: !111, inlinedAt: !146, atomGroup: 3, atomRank: 2)
!148 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !146, atomGroup: 3, atomRank: 1)
!149 = !DILocation(line: 73, column: 66, scope: !111, inlinedAt: !146)
!150 = !DILocation(line: 73, column: 49, scope: !111, inlinedAt: !146)
!151 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !146)
!152 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !146, atomGroup: 2, atomRank: 2)
!153 = !DILocation(line: 0, scope: !111, inlinedAt: !146)
!154 = !DILocation(line: 73, column: 99, scope: !111, inlinedAt: !146, atomGroup: 1, atomRank: 2)
!155 = !DILocation(line: 0, scope: !105, inlinedAt: !156)
!156 = distinct !DILocation(line: 76, column: 158, scope: !129)
!157 = !DILocation(line: 73, column: 39, scope: !111, inlinedAt: !156, atomGroup: 3, atomRank: 2)
!158 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !156, atomGroup: 3, atomRank: 1)
!159 = !DILocation(line: 73, column: 66, scope: !111, inlinedAt: !156)
!160 = !DILocation(line: 73, column: 49, scope: !111, inlinedAt: !156)
!161 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !156)
!162 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !156, atomGroup: 2, atomRank: 2)
!163 = !DILocation(line: 0, scope: !111, inlinedAt: !156)
!164 = !DILocation(line: 73, column: 99, scope: !111, inlinedAt: !156, atomGroup: 1, atomRank: 2)
!165 = !DILocation(line: 76, column: 155, scope: !129)
!166 = !DILocation(line: 76, column: 139, scope: !129, atomGroup: 4, atomRank: 2)
!167 = !DILocation(line: 76, scope: !129, atomGroup: 3, atomRank: 1)
!168 = !DILocation(line: 77, column: 1, scope: !129, atomGroup: 6, atomRank: 1)
!169 = !DISubprogram(name: "BulmaGuest", scope: !27, file: !27, line: 76, type: !124, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!170 = !DISubprogram(name: "BulmaGuestOpponent", scope: !27, file: !27, line: 76, type: !171, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!171 = !DISubroutineType(types: !172)
!172 = !{!9, !9, !9}
!173 = distinct !DISubprogram(name: "Port_TargetHit", scope: !27, file: !27, line: 100, type: !174, scopeLine: 100, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !176, keyInstructions: true)
!174 = !DISubroutineType(types: !175)
!175 = !{null, !28, !28}
!176 = !{!177, !178}
!177 = !DILocalVariable(name: "attacker", arg: 1, scope: !173, file: !27, line: 100, type: !28)
!178 = !DILocalVariable(name: "victim", arg: 2, scope: !173, file: !27, line: 100, type: !28)
!179 = !DILocation(line: 0, scope: !173)
!180 = !DILocation(line: 104, column: 30, scope: !181)
!181 = distinct !DILexicalBlock(scope: !173, file: !27, line: 104, column: 9)
!182 = !DILocation(line: 104, column: 23, scope: !181, atomGroup: 1, atomRank: 2)
!183 = !DILocation(line: 104, column: 49, scope: !181, atomGroup: 1, atomRank: 1)
!184 = !DILocation(line: 104, column: 71, scope: !181)
!185 = !DILocation(line: 104, column: 64, scope: !181, atomGroup: 2, atomRank: 2)
!186 = !DILocation(line: 104, column: 90, scope: !181, atomGroup: 2, atomRank: 1)
!187 = !DILocation(line: 105, column: 9, scope: !181)
!188 = !DILocation(line: 105, column: 9, scope: !181, atomGroup: 3, atomRank: 2)
!189 = !DILocation(line: 104, column: 90, scope: !181, atomGroup: 3, atomRank: 1)
!190 = !DILocation(line: 107, column: 14, scope: !191)
!191 = distinct !DILexicalBlock(scope: !192, file: !27, line: 107, column: 13)
!192 = distinct !DILexicalBlock(scope: !181, file: !27, line: 105, column: 41)
!193 = !DILocation(line: 107, column: 42, scope: !191, atomGroup: 4, atomRank: 2)
!194 = !DILocation(line: 107, column: 47, scope: !191, atomGroup: 4, atomRank: 1)
!195 = !DILocation(line: 107, column: 50, scope: !191)
!196 = !DILocation(line: 107, column: 78, scope: !191, atomGroup: 5, atomRank: 2)
!197 = !DILocation(line: 107, column: 89, scope: !191, atomGroup: 5, atomRank: 1)
!198 = !DILocation(line: 108, column: 14, scope: !191)
!199 = !DILocation(line: 108, column: 40, scope: !191, atomGroup: 6, atomRank: 2)
!200 = !DILocation(line: 108, column: 45, scope: !191, atomGroup: 6, atomRank: 1)
!201 = !DILocation(line: 108, column: 48, scope: !191)
!202 = !DILocation(line: 108, column: 74, scope: !191, atomGroup: 7, atomRank: 2)
!203 = !DILocation(line: 107, column: 89, scope: !191, atomGroup: 7, atomRank: 1)
!204 = !DILocalVariable(name: "i", arg: 1, scope: !205, file: !27, line: 88, type: !28)
!205 = distinct !DISubprogram(name: "Port_InSequence", scope: !27, file: !27, line: 88, type: !106, scopeLine: 88, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !206, keyInstructions: true)
!206 = !{!204, !207, !208}
!207 = !DILocalVariable(name: "action", scope: !205, file: !27, line: 89, type: !28)
!208 = !DILocalVariable(name: "cur", scope: !205, file: !27, line: 90, type: !28)
!209 = !DILocation(line: 0, scope: !205, inlinedAt: !210)
!210 = distinct !DILocation(line: 111, column: 14, scope: !211)
!211 = distinct !DILexicalBlock(scope: !192, file: !27, line: 111, column: 13)
!212 = !DILocation(line: 89, column: 36, scope: !205, inlinedAt: !210)
!213 = !DILocation(line: 89, column: 18, scope: !205, inlinedAt: !210, atomGroup: 1, atomRank: 2)
!214 = !DILocation(line: 90, column: 15, scope: !205, inlinedAt: !210)
!215 = !DILocation(line: 90, column: 15, scope: !205, inlinedAt: !210, atomGroup: 2, atomRank: 2)
!216 = !DILocation(line: 92, column: 9, scope: !217, inlinedAt: !210)
!217 = distinct !DILexicalBlock(scope: !205, file: !27, line: 92, column: 9)
!218 = !DILocation(line: 92, column: 33, scope: !217, inlinedAt: !210, atomGroup: 3, atomRank: 2)
!219 = !DILocation(line: 92, column: 33, scope: !217, inlinedAt: !210, atomGroup: 3, atomRank: 1)
!220 = !DILocation(line: 95, column: 28, scope: !221, inlinedAt: !210, atomGroup: 5, atomRank: 1)
!221 = distinct !DILexicalBlock(scope: !205, file: !27, line: 95, column: 9)
!222 = !DILocation(line: 98, column: 28, scope: !205, inlinedAt: !210)
!223 = !DILocation(line: 98, column: 21, scope: !205, inlinedAt: !210, atomGroup: 10, atomRank: 2)
!224 = !DILocation(line: 98, column: 47, scope: !205, inlinedAt: !210, atomGroup: 10, atomRank: 1)
!225 = !DILocation(line: 111, column: 14, scope: !211, atomGroup: 9, atomRank: 2)
!226 = !DILocation(line: 111, column: 13, scope: !211, atomGroup: 9, atomRank: 1)
!227 = !DILocation(line: 112, column: 35, scope: !228, atomGroup: 10, atomRank: 1)
!228 = distinct !DILexicalBlock(scope: !211, file: !27, line: 111, column: 41)
!229 = !DILocation(line: 113, column: 13, scope: !228)
!230 = !DILocation(line: 113, column: 39, scope: !228, atomGroup: 11, atomRank: 1)
!231 = !DILocation(line: 114, column: 9, scope: !228)
!232 = !DILocation(line: 0, scope: !205, inlinedAt: !233)
!233 = distinct !DILocation(line: 115, column: 13, scope: !234)
!234 = distinct !DILexicalBlock(scope: !192, file: !27, line: 115, column: 13)
!235 = !DILocation(line: 89, column: 36, scope: !205, inlinedAt: !233)
!236 = !DILocation(line: 89, column: 18, scope: !205, inlinedAt: !233, atomGroup: 1, atomRank: 2)
!237 = !DILocation(line: 90, column: 15, scope: !205, inlinedAt: !233)
!238 = !DILocation(line: 90, column: 15, scope: !205, inlinedAt: !233, atomGroup: 2, atomRank: 2)
!239 = !DILocation(line: 92, column: 9, scope: !217, inlinedAt: !233)
!240 = !DILocation(line: 92, column: 33, scope: !217, inlinedAt: !233, atomGroup: 3, atomRank: 2)
!241 = !DILocation(line: 92, column: 33, scope: !217, inlinedAt: !233, atomGroup: 3, atomRank: 1)
!242 = !DILocation(line: 95, column: 28, scope: !221, inlinedAt: !233, atomGroup: 5, atomRank: 1)
!243 = !DILocation(line: 98, column: 28, scope: !205, inlinedAt: !233)
!244 = !DILocation(line: 98, column: 21, scope: !205, inlinedAt: !233, atomGroup: 10, atomRank: 2)
!245 = !DILocation(line: 98, column: 47, scope: !205, inlinedAt: !233, atomGroup: 10, atomRank: 1)
!246 = !DILocation(line: 115, column: 13, scope: !234, atomGroup: 12, atomRank: 2)
!247 = !DILocation(line: 115, column: 13, scope: !234, atomGroup: 12, atomRank: 1)
!248 = !DILocation(line: 121, column: 29, scope: !192, atomGroup: 14, atomRank: 1)
!249 = !DILocation(line: 122, column: 9, scope: !192)
!250 = !DILocation(line: 122, column: 33, scope: !192, atomGroup: 15, atomRank: 1)
!251 = !DILocation(line: 123, column: 5, scope: !192)
!252 = !DILocation(line: 124, column: 1, scope: !173, atomGroup: 16, atomRank: 1)
!253 = !DISubprogram(name: "BtlChar_GetCount", scope: !27, file: !27, line: 65, type: !254, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!254 = !DISubroutineType(types: !255)
!255 = !{!28}
!256 = !DISubprogram(name: "Port_ClashPartner", scope: !27, file: !27, line: 70, type: !106, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!257 = distinct !DISubprogram(name: "Port_TakeoverReset", scope: !27, file: !27, line: 150, type: !258, scopeLine: 150, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !260, keyInstructions: true)
!258 = !DISubroutineType(types: !259)
!259 = !{null}
!260 = !{!261}
!261 = !DILocalVariable(name: "i", scope: !257, file: !27, line: 150, type: !9)
!262 = !DILocation(line: 0, scope: !257)
!263 = !DILocation(line: 150, column: 37, scope: !257, atomGroup: 88, atomRank: 1)
!264 = !DILocation(line: 150, column: 89, scope: !265)
!265 = distinct !DILexicalBlock(scope: !257, file: !27, line: 150, column: 37)
!266 = !DILocation(line: 150, column: 106, scope: !265, atomGroup: 6, atomRank: 1)
!267 = !DILocation(line: 150, column: 71, scope: !265)
!268 = !DILocation(line: 150, column: 88, scope: !265, atomGroup: 5, atomRank: 1)
!269 = !DILocation(line: 150, column: 54, scope: !265)
!270 = !DILocation(line: 150, column: 70, scope: !265, atomGroup: 4, atomRank: 1)
!271 = !DILocation(line: 150, column: 51, scope: !265, atomGroup: 7, atomRank: 2)
!272 = !DILocation(line: 150, column: 106, scope: !265, atomGroup: 470, atomRank: 1)
!273 = !DILocation(line: 150, column: 88, scope: !265, atomGroup: 471, atomRank: 1)
!274 = !DILocation(line: 150, column: 70, scope: !265, atomGroup: 472, atomRank: 1)
!275 = !DILocation(line: 150, column: 51, scope: !265, atomGroup: 473, atomRank: 2)
!276 = !DILocation(line: 150, column: 46, scope: !265, atomGroup: 474, atomRank: 1)
!277 = !DILocation(line: 150, column: 37, scope: !257, atomGroup: 475, atomRank: 1)
!278 = distinct !{!278, !279, !280}
!279 = !DILocation(line: 150, column: 37, scope: !257)
!280 = !DILocation(line: 150, column: 107, scope: !257)
!281 = !DILocation(line: 150, column: 109, scope: !257, atomGroup: 9, atomRank: 1)
!282 = distinct !DISubprogram(name: "Port_StoryHumanActor", scope: !27, file: !27, line: 153, type: !283, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !285, keyInstructions: true)
!283 = !DISubroutineType(types: !284)
!284 = !{!9}
!285 = !{!286}
!286 = !DILocalVariable(name: "i", scope: !282, file: !27, line: 153, type: !9)
!287 = !DILocation(line: 0, scope: !282)
!288 = !DILocation(line: 153, column: 48, scope: !289)
!289 = distinct !DILexicalBlock(scope: !282, file: !27, line: 153, column: 38)
!290 = !DILocation(line: 153, column: 47, scope: !289, atomGroup: 92, atomRank: 2)
!291 = !DILocation(line: 153, column: 38, scope: !282, atomGroup: 93, atomRank: 1)
!292 = !DILocalVariable(name: "i", arg: 1, scope: !293, file: !27, line: 176, type: !28)
!293 = distinct !DISubprogram(name: "Port_TargetHuman", scope: !27, file: !27, line: 176, type: !106, scopeLine: 176, flags: DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !294, keyInstructions: true)
!294 = !{!292}
!295 = !DILocation(line: 0, scope: !293, inlinedAt: !296)
!296 = distinct !DILocation(line: 153, column: 80, scope: !297)
!297 = distinct !DILexicalBlock(scope: !289, file: !27, line: 153, column: 80)
!298 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !296)
!299 = distinct !DILexicalBlock(scope: !293, file: !27, line: 177, column: 8)
!300 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !296, atomGroup: 94, atomRank: 2)
!301 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !296, atomGroup: 94, atomRank: 1)
!302 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !296, atomGroup: 95, atomRank: 3)
!303 = !DILocation(line: 153, column: 80, scope: !297, atomGroup: 103, atomRank: 1)
!304 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !296)
!305 = distinct !DILexicalBlock(scope: !306, file: !27, line: 179, column: 27)
!306 = distinct !DILexicalBlock(scope: !293, file: !27, line: 179, column: 9)
!307 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !296, atomGroup: 98, atomRank: 2)
!308 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !296, atomGroup: 98, atomRank: 1)
!309 = !DILocation(line: 180, column: 51, scope: !305, inlinedAt: !296)
!310 = !DILocation(line: 180, column: 48, scope: !305, inlinedAt: !296)
!311 = !DILocation(line: 153, column: 80, scope: !297, atomGroup: 99, atomRank: 1)
!312 = !DILocation(line: 153, column: 47, scope: !289, atomGroup: 101, atomRank: 2)
!313 = !DILocation(line: 153, column: 38, scope: !282, atomGroup: 102, atomRank: 1)
!314 = !DILocation(line: 153, column: 80, scope: !297, atomGroup: 104, atomRank: 1)
!315 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !296, atomGroup: 2, atomRank: 2)
!316 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !296, atomGroup: 2, atomRank: 1)
!317 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !296, atomGroup: 3, atomRank: 3)
!318 = !DILocation(line: 153, column: 80, scope: !297, atomGroup: 105, atomRank: 1)
!319 = !DILocation(line: 182, column: 26, scope: !293, inlinedAt: !296)
!320 = !DILocation(line: 182, column: 24, scope: !293, inlinedAt: !296, atomGroup: 11, atomRank: 2)
!321 = !DILocation(line: 182, column: 45, scope: !293, inlinedAt: !296, atomGroup: 11, atomRank: 1)
!322 = !DILocation(line: 182, column: 48, scope: !293, inlinedAt: !296)
!323 = !DILocation(line: 182, column: 69, scope: !293, inlinedAt: !296)
!324 = !DILocation(line: 153, column: 80, scope: !297, atomGroup: 4, atomRank: 1)
!325 = !DILocation(line: 153, column: 74, scope: !289, atomGroup: 6, atomRank: 2)
!326 = !DILocation(line: 153, column: 47, scope: !289, atomGroup: 2, atomRank: 2)
!327 = !DILocation(line: 153, column: 66, scope: !289, atomGroup: 2, atomRank: 1)
!328 = !DILocation(line: 153, column: 38, scope: !282, atomGroup: 3, atomRank: 1)
!329 = distinct !{!329, !330, !331, !332}
!330 = !DILocation(line: 153, column: 38, scope: !282)
!331 = !DILocation(line: 153, column: 107, scope: !282)
!332 = !{!"llvm.loop.peeled.count", i32 2}
!333 = !DILocation(line: 153, column: 119, scope: !282, atomGroup: 9, atomRank: 1)
!334 = !DILocation(line: 153, scope: !282, atomGroup: 5, atomRank: 1)
!335 = distinct !DISubprogram(name: "Port_StoryHandControl", scope: !27, file: !27, line: 154, type: !336, scopeLine: 154, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !338, keyInstructions: true)
!336 = !DISubroutineType(types: !337)
!337 = !{null, !9}
!338 = !{!339, !340, !341, !342, !343, !345}
!339 = !DILocalVariable(name: "to", arg: 1, scope: !335, file: !27, line: 154, type: !9)
!340 = !DILocalVariable(name: "from", scope: !335, file: !27, line: 154, type: !9)
!341 = !DILocalVariable(name: "i", scope: !335, file: !27, line: 154, type: !9)
!342 = !DILocalVariable(name: "pad", scope: !335, file: !27, line: 154, type: !28)
!343 = !DILocalVariable(name: "j", scope: !344, file: !27, line: 163, type: !9)
!344 = distinct !DILexicalBlock(scope: !335, file: !27, line: 163, column: 2)
!345 = !DILocalVariable(name: "c", scope: !346, file: !27, line: 164, type: !348)
!346 = distinct !DILexicalBlock(scope: !347, file: !27, line: 164, column: 19)
!347 = distinct !DILexicalBlock(scope: !344, file: !27, line: 164, column: 3)
!348 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !349, size: 32)
!349 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagChr", file: !350, line: 160, baseType: !351)
!350 = !DIFile(filename: "include/battle/btl_char_flag.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!351 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagChr", file: !350, line: 129, size: 45056, elements: !352)
!352 = !{!353, !354, !355, !356, !357, !361, !362, !364, !365, !366, !370, !371, !375, !376, !377, !381, !382, !386, !387, !391, !392, !396, !397, !398, !399, !403, !407, !418, !422, !423}
!353 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !351, file: !350, line: 130, baseType: !28, size: 32)
!354 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !351, file: !350, line: 131, baseType: !28, size: 32, offset: 32)
!355 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !351, file: !350, line: 132, baseType: !28, size: 32, offset: 64)
!356 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !351, file: !350, line: 133, baseType: !28, size: 32, offset: 96)
!357 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !351, file: !350, line: 134, baseType: !358, size: 18944, offset: 128)
!358 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 18944, elements: !359)
!359 = !{!360}
!360 = !DISubrange(count: 2368)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "prevAction", scope: !351, file: !350, line: 135, baseType: !28, size: 32, offset: 19072)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "unk954", scope: !351, file: !350, line: 136, baseType: !363, size: 128, offset: 19104)
!363 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 128, elements: !43)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "unk964", scope: !351, file: !350, line: 137, baseType: !28, size: 32, offset: 19232)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !351, file: !350, line: 138, baseType: !28, size: 32, offset: 19264)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "unk96C", scope: !351, file: !350, line: 139, baseType: !367, size: 8416, offset: 19296)
!367 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 8416, elements: !368)
!368 = !{!369}
!369 = !DISubrange(count: 1052)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "unkD88", scope: !351, file: !350, line: 140, baseType: !28, size: 32, offset: 27712)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8C", scope: !351, file: !350, line: 141, baseType: !372, size: 1536, offset: 27744)
!372 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 1536, elements: !373)
!373 = !{!374}
!374 = !DISubrange(count: 192)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "clashCountA", scope: !351, file: !350, line: 142, baseType: !28, size: 32, offset: 29280)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "clashCountB", scope: !351, file: !350, line: 143, baseType: !28, size: 32, offset: 29312)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "unkE54", scope: !351, file: !350, line: 144, baseType: !378, size: 32, offset: 29344)
!378 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 32, elements: !379)
!379 = !{!380}
!380 = !DISubrange(count: 4)
!381 = !DIDerivedType(tag: DW_TAG_member, name: "unkE58", scope: !351, file: !350, line: 145, baseType: !28, size: 32, offset: 29376)
!382 = !DIDerivedType(tag: DW_TAG_member, name: "unkE5C", scope: !351, file: !350, line: 146, baseType: !383, size: 2720, offset: 29408)
!383 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 2720, elements: !384)
!384 = !{!385}
!385 = !DISubrange(count: 340)
!386 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB0", scope: !351, file: !350, line: 147, baseType: !28, size: 32, offset: 32128)
!387 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB4", scope: !351, file: !350, line: 148, baseType: !388, size: 1664, offset: 32160)
!388 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 1664, elements: !389)
!389 = !{!390}
!390 = !DISubrange(count: 208)
!391 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !351, file: !350, line: 149, baseType: !11, size: 8, offset: 33824)
!392 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !351, file: !350, line: 150, baseType: !393, size: 320, offset: 33832)
!393 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 320, elements: !394)
!394 = !{!395}
!395 = !DISubrange(count: 40)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "pulse", scope: !351, file: !350, line: 151, baseType: !393, size: 320, offset: 34152)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "prevHeld", scope: !351, file: !350, line: 152, baseType: !393, size: 320, offset: 34472)
!398 = !DIDerivedType(tag: DW_TAG_member, name: "prevPulse", scope: !351, file: !350, line: 153, baseType: !393, size: 320, offset: 34792)
!399 = !DIDerivedType(tag: DW_TAG_member, name: "stamp", scope: !351, file: !350, line: 154, baseType: !400, size: 2536, offset: 35112)
!400 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 2536, elements: !401)
!401 = !{!402}
!402 = !DISubrange(count: 317)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "unk1262", scope: !351, file: !350, line: 155, baseType: !404, size: 5808, offset: 37648)
!404 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 5808, elements: !405)
!405 = !{!406}
!406 = !DISubrange(count: 726)
!407 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !351, file: !350, line: 156, baseType: !408, size: 128, offset: 43456)
!408 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagBits", file: !350, line: 113, baseType: !409)
!409 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagBits", file: !350, line: 110, size: 128, elements: !410)
!410 = !{!411, !414}
!411 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !409, file: !350, line: 111, baseType: !412, size: 64)
!412 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !413)
!413 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!414 = !DIDerivedType(tag: DW_TAG_member, name: "once", scope: !409, file: !350, line: 112, baseType: !415, size: 64, offset: 64)
!415 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 64, elements: !416)
!416 = !{!417}
!417 = !DISubrange(count: 8)
!418 = !DIDerivedType(tag: DW_TAG_member, name: "unk1548", scope: !351, file: !350, line: 157, baseType: !419, size: 704, offset: 43584)
!419 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 704, elements: !420)
!420 = !{!421}
!421 = !DISubrange(count: 88)
!422 = !DIDerivedType(tag: DW_TAG_member, name: "unk15A0", scope: !351, file: !350, line: 158, baseType: !15, size: 128, offset: 44288)
!423 = !DIDerivedType(tag: DW_TAG_member, name: "unk15B0", scope: !351, file: !350, line: 159, baseType: !424, size: 640, offset: 44416)
!424 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 640, elements: !425)
!425 = !{!426}
!426 = !DISubrange(count: 80)
!427 = !DILocation(line: 0, scope: !335)
!428 = !DILocation(line: 155, column: 12, scope: !429, atomGroup: 1, atomRank: 2)
!429 = distinct !DILexicalBlock(scope: !335, file: !27, line: 155, column: 5)
!430 = !DILocation(line: 155, column: 16, scope: !429, atomGroup: 1, atomRank: 1)
!431 = !DILocation(line: 155, column: 22, scope: !429)
!432 = !DILocation(line: 155, column: 20, scope: !429, atomGroup: 2, atomRank: 2)
!433 = !DILocation(line: 155, column: 16, scope: !429, atomGroup: 2, atomRank: 1)
!434 = !DILocation(line: 156, column: 12, scope: !435)
!435 = distinct !DILexicalBlock(scope: !335, file: !27, line: 156, column: 2)
!436 = !DILocation(line: 156, column: 11, scope: !435, atomGroup: 110, atomRank: 2)
!437 = !DILocation(line: 156, column: 2, scope: !335, atomGroup: 111, atomRank: 1)
!438 = !DILocation(line: 156, column: 45, scope: !439, atomGroup: 116, atomRank: 2)
!439 = distinct !DILexicalBlock(scope: !435, file: !27, line: 156, column: 44)
!440 = !DILocation(line: 156, column: 49, scope: !439, atomGroup: 116, atomRank: 1)
!441 = !DILocation(line: 0, scope: !293, inlinedAt: !442)
!442 = distinct !DILocation(line: 156, column: 51, scope: !439)
!443 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !442)
!444 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !442, atomGroup: 117, atomRank: 2)
!445 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !442, atomGroup: 117, atomRank: 1)
!446 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !442)
!447 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !442, atomGroup: 121, atomRank: 2)
!448 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !442, atomGroup: 121, atomRank: 1)
!449 = !DILocation(line: 180, column: 51, scope: !305, inlinedAt: !442)
!450 = !DILocation(line: 180, column: 48, scope: !305, inlinedAt: !442)
!451 = !DILocation(line: 156, column: 70, scope: !439, atomGroup: 122, atomRank: 1)
!452 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !442, atomGroup: 118, atomRank: 3)
!453 = !DILocation(line: 156, column: 70, scope: !439, atomGroup: 123, atomRank: 1)
!454 = !DILocation(line: 0, scope: !111, inlinedAt: !455)
!455 = distinct !DILocation(line: 156, column: 72, scope: !439)
!456 = !DILocation(line: 73, column: 99, scope: !111, inlinedAt: !455, atomGroup: 126, atomRank: 2)
!457 = !DILocation(line: 0, scope: !105, inlinedAt: !458)
!458 = distinct !DILocation(line: 156, column: 86, scope: !439)
!459 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !458, atomGroup: 127, atomRank: 1)
!460 = !DILocation(line: 73, column: 49, scope: !111, inlinedAt: !458)
!461 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !458)
!462 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !458, atomGroup: 128, atomRank: 2)
!463 = !DILocation(line: 0, scope: !111, inlinedAt: !458)
!464 = !DILocation(line: 73, column: 99, scope: !111, inlinedAt: !458, atomGroup: 129, atomRank: 2)
!465 = !DILocation(line: 156, column: 84, scope: !439, atomGroup: 130, atomRank: 2)
!466 = !DILocation(line: 156, column: 70, scope: !439, atomGroup: 130, atomRank: 1)
!467 = !DILocation(line: 156, column: 11, scope: !435, atomGroup: 132, atomRank: 2)
!468 = !DILocation(line: 156, column: 2, scope: !335, atomGroup: 133, atomRank: 1)
!469 = !DILocation(line: 156, column: 45, scope: !439, atomGroup: 476, atomRank: 2)
!470 = !DILocation(line: 156, column: 49, scope: !439, atomGroup: 476, atomRank: 1)
!471 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !442, atomGroup: 477, atomRank: 2)
!472 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !442, atomGroup: 477, atomRank: 1)
!473 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !442, atomGroup: 478, atomRank: 3)
!474 = !DILocation(line: 156, column: 70, scope: !439, atomGroup: 479, atomRank: 1)
!475 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !442, atomGroup: 484, atomRank: 2)
!476 = !DILocation(line: 156, column: 70, scope: !439, atomGroup: 485, atomRank: 1)
!477 = !DILocation(line: 73, column: 99, scope: !111, inlinedAt: !455, atomGroup: 488, atomRank: 2)
!478 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !458, atomGroup: 489, atomRank: 1)
!479 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !458, atomGroup: 490, atomRank: 2)
!480 = !DILocation(line: 73, column: 99, scope: !111, inlinedAt: !458, atomGroup: 491, atomRank: 2)
!481 = !DILocation(line: 156, column: 84, scope: !439, atomGroup: 492, atomRank: 2)
!482 = !DILocation(line: 156, column: 70, scope: !439, atomGroup: 492, atomRank: 1)
!483 = !DILocation(line: 156, column: 11, scope: !435, atomGroup: 494, atomRank: 2)
!484 = !DILocation(line: 156, column: 2, scope: !335, atomGroup: 495, atomRank: 1)
!485 = !DILocation(line: 156, column: 45, scope: !439, atomGroup: 8, atomRank: 2)
!486 = !DILocation(line: 156, column: 49, scope: !439, atomGroup: 8, atomRank: 1)
!487 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !442, atomGroup: 2, atomRank: 2)
!488 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !442, atomGroup: 2, atomRank: 1)
!489 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !442, atomGroup: 3, atomRank: 3)
!490 = !DILocation(line: 156, column: 70, scope: !439, atomGroup: 214, atomRank: 1)
!491 = !DILocation(line: 182, column: 26, scope: !293, inlinedAt: !442)
!492 = !DILocation(line: 182, column: 24, scope: !293, inlinedAt: !442, atomGroup: 11, atomRank: 2)
!493 = !DILocation(line: 182, column: 45, scope: !293, inlinedAt: !442, atomGroup: 11, atomRank: 1)
!494 = !DILocation(line: 182, column: 48, scope: !293, inlinedAt: !442)
!495 = !DILocation(line: 182, column: 69, scope: !293, inlinedAt: !442)
!496 = !DILocation(line: 156, column: 70, scope: !439, atomGroup: 9, atomRank: 1)
!497 = !DILocation(line: 0, scope: !105, inlinedAt: !455)
!498 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !455, atomGroup: 3, atomRank: 1)
!499 = !DILocation(line: 73, column: 49, scope: !111, inlinedAt: !455)
!500 = !DILocation(line: 73, column: 99, scope: !111, inlinedAt: !455, atomGroup: 1, atomRank: 2)
!501 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !458, atomGroup: 3, atomRank: 1)
!502 = !DILocation(line: 73, column: 37, scope: !111, inlinedAt: !458, atomGroup: 2, atomRank: 2)
!503 = !DILocation(line: 73, column: 99, scope: !111, inlinedAt: !458, atomGroup: 1, atomRank: 2)
!504 = !DILocation(line: 156, column: 84, scope: !439, atomGroup: 10, atomRank: 2)
!505 = !DILocation(line: 156, column: 70, scope: !439, atomGroup: 10, atomRank: 1)
!506 = !DILocation(line: 156, column: 38, scope: !435, atomGroup: 13, atomRank: 2)
!507 = !DILocation(line: 156, column: 11, scope: !435, atomGroup: 6, atomRank: 2)
!508 = !DILocation(line: 156, column: 30, scope: !435, atomGroup: 6, atomRank: 1)
!509 = !DILocation(line: 156, column: 2, scope: !335, atomGroup: 7, atomRank: 1)
!510 = distinct !{!510, !511, !512, !332}
!511 = !DILocation(line: 156, column: 2, scope: !335)
!512 = !DILocation(line: 156, column: 114, scope: !335)
!513 = !DILocation(line: 157, column: 23, scope: !335)
!514 = !DILocation(line: 157, column: 42, scope: !335)
!515 = !DILocation(line: 157, column: 42, scope: !335, atomGroup: 17, atomRank: 2)
!516 = !DILocation(line: 157, column: 57, scope: !517, atomGroup: 18, atomRank: 2)
!517 = distinct !DILexicalBlock(scope: !335, file: !27, line: 157, column: 49)
!518 = !DILocation(line: 157, column: 57, scope: !517, atomGroup: 18, atomRank: 1)
!519 = !DILocation(line: 158, column: 2, scope: !335)
!520 = !DILocation(line: 158, column: 21, scope: !335, atomGroup: 20, atomRank: 1)
!521 = !DILocation(line: 158, column: 45, scope: !335, atomGroup: 21, atomRank: 2)
!522 = !DILocation(line: 158, column: 24, scope: !335)
!523 = !DILocation(line: 158, column: 41, scope: !335, atomGroup: 21, atomRank: 1)
!524 = !DILocation(line: 159, column: 22, scope: !525)
!525 = distinct !DILexicalBlock(scope: !526, file: !27, line: 159, column: 22)
!526 = distinct !DILexicalBlock(scope: !335, file: !27, line: 159, column: 2)
!527 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 25, atomRank: 2)
!528 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 25, atomRank: 1)
!529 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 26, atomRank: 1)
!530 = !DILocation(line: 159, column: 48, scope: !525)
!531 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 134, atomRank: 2)
!532 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 134, atomRank: 1)
!533 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 135, atomRank: 1)
!534 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 139, atomRank: 2)
!535 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 139, atomRank: 1)
!536 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 140, atomRank: 1)
!537 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 144, atomRank: 2)
!538 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 144, atomRank: 1)
!539 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 145, atomRank: 1)
!540 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 149, atomRank: 2)
!541 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 149, atomRank: 1)
!542 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 150, atomRank: 1)
!543 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 154, atomRank: 2)
!544 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 154, atomRank: 1)
!545 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 155, atomRank: 1)
!546 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 159, atomRank: 2)
!547 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 159, atomRank: 1)
!548 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 160, atomRank: 1)
!549 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 164, atomRank: 2)
!550 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 164, atomRank: 1)
!551 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 165, atomRank: 1)
!552 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 169, atomRank: 2)
!553 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 169, atomRank: 1)
!554 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 170, atomRank: 1)
!555 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 174, atomRank: 2)
!556 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 174, atomRank: 1)
!557 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 175, atomRank: 1)
!558 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 179, atomRank: 2)
!559 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 179, atomRank: 1)
!560 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 180, atomRank: 1)
!561 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 184, atomRank: 2)
!562 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 184, atomRank: 1)
!563 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 185, atomRank: 1)
!564 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 189, atomRank: 2)
!565 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 189, atomRank: 1)
!566 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 190, atomRank: 1)
!567 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 194, atomRank: 2)
!568 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 194, atomRank: 1)
!569 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 195, atomRank: 1)
!570 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 199, atomRank: 2)
!571 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 199, atomRank: 1)
!572 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 200, atomRank: 1)
!573 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 204, atomRank: 2)
!574 = !DILocation(line: 159, column: 39, scope: !525, atomGroup: 204, atomRank: 1)
!575 = !DILocation(line: 159, column: 65, scope: !525, atomGroup: 205, atomRank: 1)
!576 = !DILocation(line: 160, column: 2, scope: !335)
!577 = !DILocation(line: 160, column: 22, scope: !335, atomGroup: 29, atomRank: 1)
!578 = !DILocation(line: 160, column: 28, scope: !335)
!579 = !DILocation(line: 160, column: 46, scope: !335, atomGroup: 30, atomRank: 1)
!580 = !DILocation(line: 160, column: 49, scope: !335)
!581 = !DILocation(line: 160, column: 63, scope: !335, atomGroup: 31, atomRank: 1)
!582 = !DILocation(line: 160, column: 67, scope: !335)
!583 = !DILocation(line: 160, column: 85, scope: !335, atomGroup: 32, atomRank: 1)
!584 = !DILocation(line: 160, column: 88, scope: !335)
!585 = !DILocation(line: 160, column: 106, scope: !335, atomGroup: 33, atomRank: 1)
!586 = !DILocation(line: 161, column: 21, scope: !335)
!587 = !DILocalVariable(name: "actor", arg: 1, scope: !588, file: !27, line: 173, type: !591)
!588 = distinct !DISubprogram(name: "Port_TakeoverApply", scope: !27, file: !27, line: 173, type: !589, scopeLine: 173, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !592, keyInstructions: true)
!589 = !DISubroutineType(types: !590)
!590 = !{null, !591}
!591 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!592 = !{!587, !593}
!593 = !DILocalVariable(name: "i", scope: !588, file: !27, line: 173, type: !9)
!594 = !DILocation(line: 0, scope: !588, inlinedAt: !595)
!595 = distinct !DILocation(line: 161, column: 2, scope: !335)
!596 = !DILocation(line: 173, column: 44, scope: !588, inlinedAt: !595)
!597 = !DILocation(line: 173, column: 43, scope: !588, inlinedAt: !595, atomGroup: 1, atomRank: 2)
!598 = !DILocation(line: 173, column: 81, scope: !599, inlinedAt: !595, atomGroup: 2, atomRank: 2)
!599 = distinct !DILexicalBlock(scope: !588, file: !27, line: 173, column: 75)
!600 = !DILocation(line: 173, column: 81, scope: !599, inlinedAt: !595, atomGroup: 2, atomRank: 1)
!601 = !DILocation(line: 174, column: 5, scope: !602, inlinedAt: !595)
!602 = distinct !DILexicalBlock(scope: !588, file: !27, line: 174, column: 5)
!603 = !DILocation(line: 174, column: 5, scope: !602, inlinedAt: !595, atomGroup: 4, atomRank: 2)
!604 = !DILocation(line: 174, column: 5, scope: !602, inlinedAt: !595, atomGroup: 4, atomRank: 1)
!605 = !DILocation(line: 174, column: 98, scope: !606, inlinedAt: !595, atomGroup: 5, atomRank: 3)
!606 = distinct !DILexicalBlock(scope: !602, file: !27, line: 174, column: 22)
!607 = !DILocation(line: 174, column: 98, scope: !606, inlinedAt: !595, atomGroup: 5, atomRank: 2)
!608 = !DILocation(line: 174, column: 23, scope: !606, inlinedAt: !595)
!609 = !DILocation(line: 174, column: 81, scope: !606, inlinedAt: !595, atomGroup: 5, atomRank: 1)
!610 = !DILocation(line: 174, column: 121, scope: !611, inlinedAt: !595, atomGroup: 6, atomRank: 2)
!611 = distinct !DILexicalBlock(scope: !606, file: !27, line: 174, column: 105)
!612 = !DILocation(line: 174, column: 121, scope: !611, inlinedAt: !595, atomGroup: 6, atomRank: 1)
!613 = !DILocation(line: 174, column: 195, scope: !611, inlinedAt: !595, atomGroup: 7, atomRank: 2)
!614 = !DILocation(line: 174, column: 125, scope: !611, inlinedAt: !595)
!615 = !DILocation(line: 174, column: 178, scope: !611, inlinedAt: !595, atomGroup: 7, atomRank: 1)
!616 = !DILocation(line: 161, column: 59, scope: !335)
!617 = !DILocation(line: 0, scope: !588, inlinedAt: !618)
!618 = distinct !DILocation(line: 161, column: 40, scope: !335)
!619 = !DILocation(line: 173, column: 44, scope: !588, inlinedAt: !618)
!620 = !DILocation(line: 173, column: 43, scope: !588, inlinedAt: !618, atomGroup: 1, atomRank: 2)
!621 = !DILocation(line: 173, column: 81, scope: !599, inlinedAt: !618, atomGroup: 2, atomRank: 2)
!622 = !DILocation(line: 173, column: 81, scope: !599, inlinedAt: !618, atomGroup: 2, atomRank: 1)
!623 = !DILocation(line: 174, column: 5, scope: !602, inlinedAt: !618)
!624 = !DILocation(line: 174, column: 5, scope: !602, inlinedAt: !618, atomGroup: 4, atomRank: 2)
!625 = !DILocation(line: 174, column: 5, scope: !602, inlinedAt: !618, atomGroup: 4, atomRank: 1)
!626 = !DILocation(line: 174, column: 98, scope: !606, inlinedAt: !618, atomGroup: 5, atomRank: 3)
!627 = !DILocation(line: 174, column: 98, scope: !606, inlinedAt: !618, atomGroup: 5, atomRank: 2)
!628 = !DILocation(line: 174, column: 23, scope: !606, inlinedAt: !618)
!629 = !DILocation(line: 174, column: 81, scope: !606, inlinedAt: !618, atomGroup: 5, atomRank: 1)
!630 = !DILocation(line: 174, column: 121, scope: !611, inlinedAt: !618, atomGroup: 6, atomRank: 2)
!631 = !DILocation(line: 174, column: 121, scope: !611, inlinedAt: !618, atomGroup: 6, atomRank: 1)
!632 = !DILocation(line: 174, column: 195, scope: !611, inlinedAt: !618, atomGroup: 7, atomRank: 2)
!633 = !DILocation(line: 174, column: 125, scope: !611, inlinedAt: !618)
!634 = !DILocation(line: 174, column: 178, scope: !611, inlinedAt: !618, atomGroup: 7, atomRank: 1)
!635 = !DILocation(line: 162, column: 75, scope: !636)
!636 = distinct !DILexicalBlock(scope: !335, file: !27, line: 162, column: 2)
!637 = !DILocation(line: 162, column: 61, scope: !636)
!638 = !DILocation(line: 162, column: 110, scope: !636)
!639 = !DILocation(line: 162, column: 92, scope: !636)
!640 = !DILocation(line: 0, scope: !344)
!641 = !DILocation(line: 164, column: 49, scope: !346, atomGroup: 37, atomRank: 3)
!642 = !DILocation(line: 0, scope: !346)
!643 = !DILocation(line: 164, column: 72, scope: !346)
!644 = !DILocation(line: 164, column: 89, scope: !346)
!645 = !DILocation(line: 164, column: 115, scope: !346)
!646 = !DILocation(line: 164, column: 141, scope: !346)
!647 = !DILocation(line: 164, column: 49, scope: !346, atomGroup: 210, atomRank: 3)
!648 = !DILocation(line: 166, column: 2, scope: !335)
!649 = !DILocation(line: 166, column: 30, scope: !335)
!650 = !DILocation(line: 166, column: 30, scope: !335, atomGroup: 41, atomRank: 1)
!651 = !DISubprogram(name: "BtlChar_Get", scope: !27, file: !27, line: 26, type: !652, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!652 = !DISubroutineType(types: !653)
!653 = !{!654, !28}
!654 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !349, size: 64)
!655 = !DILocation(line: 0, scope: !588)
!656 = !DILocation(line: 173, column: 44, scope: !588)
!657 = !DILocation(line: 173, column: 43, scope: !588, atomGroup: 1, atomRank: 2)
!658 = !DILocation(line: 173, column: 81, scope: !599, atomGroup: 2, atomRank: 2)
!659 = !DILocation(line: 173, column: 81, scope: !599, atomGroup: 2, atomRank: 1)
!660 = !DILocation(line: 174, column: 5, scope: !602)
!661 = !DILocation(line: 174, column: 5, scope: !602, atomGroup: 4, atomRank: 2)
!662 = !DILocation(line: 174, column: 5, scope: !602, atomGroup: 4, atomRank: 1)
!663 = !DILocation(line: 174, column: 98, scope: !606, atomGroup: 5, atomRank: 3)
!664 = !DILocation(line: 174, column: 98, scope: !606, atomGroup: 5, atomRank: 2)
!665 = !DILocation(line: 174, column: 23, scope: !606)
!666 = !DILocation(line: 174, column: 81, scope: !606, atomGroup: 5, atomRank: 1)
!667 = !DILocation(line: 174, column: 121, scope: !611, atomGroup: 6, atomRank: 2)
!668 = !DILocation(line: 174, column: 121, scope: !611, atomGroup: 6, atomRank: 1)
!669 = !DILocation(line: 174, column: 195, scope: !611, atomGroup: 7, atomRank: 2)
!670 = !DILocation(line: 174, column: 125, scope: !611)
!671 = !DILocation(line: 174, column: 178, scope: !611, atomGroup: 7, atomRank: 1)
!672 = !DILocation(line: 175, column: 1, scope: !588, atomGroup: 8, atomRank: 1)
!673 = !DISubprogram(name: "BtlInput_Init", scope: !27, file: !27, line: 162, type: !589, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!674 = !DISubprogram(name: "BtlAct_ClearQueue", scope: !27, file: !27, line: 162, type: !589, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!675 = !DISubprogram(name: "ChrCam_EndCut", scope: !27, file: !27, line: 31, type: !676, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!676 = !DISubroutineType(types: !677)
!677 = !{null, !654}
!678 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !350, file: !350, line: 226, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!679 = !DISubroutineType(types: !680)
!680 = !{null, !654, !5}
!681 = !DISubprogram(name: "Port_SpectateLog", scope: !27, file: !27, line: 154, type: !682, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!682 = !DISubroutineType(types: !683)
!683 = !{null, !9, !9, !9}
!684 = distinct !DISubprogram(name: "Port_StoryR3Pressed", scope: !27, file: !27, line: 168, type: !254, scopeLine: 168, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !685, keyInstructions: true)
!685 = !{!686, !687}
!686 = !DILocalVariable(name: "i", scope: !684, file: !27, line: 168, type: !9)
!687 = !DILocalVariable(name: "p", scope: !688, file: !27, line: 170, type: !9)
!688 = distinct !DILexicalBlock(scope: !689, file: !27, line: 169, column: 64)
!689 = distinct !DILexicalBlock(scope: !690, file: !27, line: 169, column: 44)
!690 = distinct !DILexicalBlock(scope: !684, file: !27, line: 169, column: 2)
!691 = !DILocation(line: 0, scope: !684)
!692 = !DILocation(line: 169, column: 12, scope: !690)
!693 = !DILocation(line: 169, column: 11, scope: !690, atomGroup: 218, atomRank: 2)
!694 = !DILocation(line: 169, column: 2, scope: !684, atomGroup: 219, atomRank: 1)
!695 = !DILocation(line: 0, scope: !293, inlinedAt: !696)
!696 = distinct !DILocation(line: 169, column: 44, scope: !689)
!697 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !696)
!698 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !696, atomGroup: 220, atomRank: 2)
!699 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !696, atomGroup: 220, atomRank: 1)
!700 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !696, atomGroup: 221, atomRank: 3)
!701 = !DILocation(line: 169, column: 44, scope: !689, atomGroup: 232, atomRank: 1)
!702 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !696)
!703 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !696, atomGroup: 224, atomRank: 2)
!704 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !696, atomGroup: 224, atomRank: 1)
!705 = !DILocation(line: 180, column: 51, scope: !305, inlinedAt: !696)
!706 = !DILocation(line: 180, column: 48, scope: !305, inlinedAt: !696)
!707 = !DILocation(line: 169, column: 44, scope: !689, atomGroup: 225, atomRank: 1)
!708 = !DILocation(line: 170, column: 9, scope: !688)
!709 = !DILocation(line: 170, column: 25, scope: !688)
!710 = !DILocation(line: 170, column: 25, scope: !688, atomGroup: 226, atomRank: 2)
!711 = !DILocation(line: 0, scope: !688)
!712 = !DILocation(line: 170, column: 38, scope: !713, atomGroup: 227, atomRank: 2)
!713 = distinct !DILexicalBlock(scope: !688, file: !27, line: 170, column: 32)
!714 = !DILocation(line: 170, column: 40, scope: !713, atomGroup: 227, atomRank: 1)
!715 = !DILocation(line: 170, column: 43, scope: !713)
!716 = !DILocation(line: 170, column: 61, scope: !713)
!717 = !DILocation(line: 170, column: 61, scope: !713, atomGroup: 228, atomRank: 2)
!718 = !DILocation(line: 170, column: 40, scope: !713, atomGroup: 228, atomRank: 1)
!719 = !DILocation(line: 169, column: 11, scope: !690, atomGroup: 230, atomRank: 2)
!720 = !DILocation(line: 169, column: 2, scope: !684, atomGroup: 231, atomRank: 1)
!721 = !DILocation(line: 169, column: 44, scope: !689, atomGroup: 233, atomRank: 1)
!722 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !696, atomGroup: 2, atomRank: 2)
!723 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !696, atomGroup: 2, atomRank: 1)
!724 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !696, atomGroup: 3, atomRank: 3)
!725 = !DILocation(line: 169, column: 44, scope: !689, atomGroup: 234, atomRank: 1)
!726 = !DILocation(line: 182, column: 26, scope: !293, inlinedAt: !696)
!727 = !DILocation(line: 182, column: 24, scope: !293, inlinedAt: !696, atomGroup: 11, atomRank: 2)
!728 = !DILocation(line: 182, column: 45, scope: !293, inlinedAt: !696, atomGroup: 11, atomRank: 1)
!729 = !DILocation(line: 182, column: 48, scope: !293, inlinedAt: !696)
!730 = !DILocation(line: 182, column: 69, scope: !293, inlinedAt: !696)
!731 = !DILocation(line: 169, column: 44, scope: !689, atomGroup: 4, atomRank: 1)
!732 = !DILocation(line: 170, column: 25, scope: !688, atomGroup: 5, atomRank: 2)
!733 = !DILocation(line: 170, column: 38, scope: !713, atomGroup: 6, atomRank: 2)
!734 = !DILocation(line: 170, column: 40, scope: !713, atomGroup: 6, atomRank: 1)
!735 = !DILocation(line: 170, column: 61, scope: !713, atomGroup: 7, atomRank: 2)
!736 = !DILocation(line: 170, column: 40, scope: !713, atomGroup: 7, atomRank: 1)
!737 = !DILocation(line: 169, column: 38, scope: !690, atomGroup: 9, atomRank: 2)
!738 = !DILocation(line: 169, column: 11, scope: !690, atomGroup: 2, atomRank: 2)
!739 = !DILocation(line: 169, column: 30, scope: !690, atomGroup: 2, atomRank: 1)
!740 = !DILocation(line: 169, column: 2, scope: !684, atomGroup: 3, atomRank: 1)
!741 = distinct !{!741, !742, !743, !332}
!742 = !DILocation(line: 169, column: 2, scope: !684)
!743 = !DILocation(line: 171, column: 2, scope: !684)
!744 = !DILocation(line: 172, column: 1, scope: !684, atomGroup: 12, atomRank: 1)
!745 = !DISubprogram(name: "Port_PadPressed", scope: !27, file: !27, line: 168, type: !746, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!746 = !DISubroutineType(types: !747)
!747 = !{!5, !28}
!748 = !DILocation(line: 0, scope: !293)
!749 = !DILocation(line: 177, column: 14, scope: !299, atomGroup: 1, atomRank: 2)
!750 = !DILocation(line: 177, column: 17, scope: !299, atomGroup: 1, atomRank: 1)
!751 = !DILocation(line: 177, column: 19, scope: !299)
!752 = !DILocation(line: 177, column: 19, scope: !299, atomGroup: 2, atomRank: 2)
!753 = !DILocation(line: 177, column: 17, scope: !299, atomGroup: 2, atomRank: 1)
!754 = !DILocation(line: 177, column: 59, scope: !299, atomGroup: 3, atomRank: 3)
!755 = !DILocation(line: 177, column: 36, scope: !299, atomGroup: 3, atomRank: 1)
!756 = !DILocation(line: 179, column: 16, scope: !306, atomGroup: 4, atomRank: 1)
!757 = !DILocation(line: 179, column: 11, scope: !306, atomGroup: 4, atomRank: 2)
!758 = !DILocation(line: 180, column: 17, scope: !305)
!759 = !DILocation(line: 180, column: 17, scope: !305, atomGroup: 7, atomRank: 2)
!760 = !DILocation(line: 180, column: 37, scope: !305, atomGroup: 7, atomRank: 1)
!761 = !DILocation(line: 180, column: 51, scope: !305)
!762 = !DILocation(line: 180, column: 48, scope: !305)
!763 = !DILocation(line: 182, column: 14, scope: !293, atomGroup: 10, atomRank: 2)
!764 = !DILocation(line: 182, column: 19, scope: !293, atomGroup: 10, atomRank: 1)
!765 = !DILocation(line: 182, column: 26, scope: !293)
!766 = !DILocation(line: 182, column: 24, scope: !293, atomGroup: 11, atomRank: 2)
!767 = !DILocation(line: 182, column: 45, scope: !293, atomGroup: 11, atomRank: 1)
!768 = !DILocation(line: 182, column: 64, scope: !293)
!769 = !DILocation(line: 182, column: 48, scope: !293)
!770 = !DILocation(line: 182, column: 69, scope: !293)
!771 = !DILocation(line: 183, column: 1, scope: !293, atomGroup: 12, atomRank: 1)
!772 = !DISubprogram(name: "BattleSide_IsCpu", scope: !27, file: !27, line: 144, type: !106, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!773 = !DISubprogram(name: "Port_TargetTestFlick", scope: !27, file: !27, line: 147, type: !124, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!774 = !DISubprogram(name: "Port_FightPad", scope: !27, file: !27, line: 178, type: !124, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!775 = distinct !DISubprogram(name: "Port_ModClashActionForPad", scope: !27, file: !27, line: 185, type: !106, scopeLine: 185, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !776, keyInstructions: true)
!776 = !{!777, !778, !779, !782, !783, !784}
!777 = !DILocalVariable(name: "pad", arg: 1, scope: !775, file: !27, line: 185, type: !28)
!778 = !DILocalVariable(name: "i", scope: !775, file: !27, line: 186, type: !28)
!779 = !DILocalVariable(name: "chr", scope: !780, file: !27, line: 189, type: !348)
!780 = distinct !DILexicalBlock(scope: !781, file: !27, line: 188, column: 38)
!781 = distinct !DILexicalBlock(scope: !775, file: !27, line: 188, column: 5)
!782 = !DILocalVariable(name: "move", scope: !780, file: !27, line: 189, type: !9)
!783 = !DILocalVariable(name: "attack", scope: !780, file: !27, line: 189, type: !9)
!784 = !DILocalVariable(name: "act", scope: !780, file: !27, line: 189, type: !9)
!785 = distinct !DIAssignID()
!786 = !DILocation(line: 0, scope: !780)
!787 = distinct !DIAssignID()
!788 = !DILocation(line: 0, scope: !775)
!789 = !DILocation(line: 187, column: 8, scope: !790)
!790 = distinct !DILexicalBlock(scope: !775, file: !27, line: 187, column: 8)
!791 = !DILocation(line: 187, column: 17, scope: !790, atomGroup: 1, atomRank: 2)
!792 = !DILocation(line: 187, column: 20, scope: !790, atomGroup: 1, atomRank: 1)
!793 = !DILocation(line: 188, column: 15, scope: !781)
!794 = !DILocation(line: 188, column: 14, scope: !781, atomGroup: 236, atomRank: 1)
!795 = !DILocation(line: 188, column: 5, scope: !775, atomGroup: 237, atomRank: 1)
!796 = !DILocation(line: 189, column: 40, scope: !780, atomGroup: 238, atomRank: 3)
!797 = !DILocation(line: 189, column: 40, scope: !780, atomGroup: 238, atomRank: 2)
!798 = !DILocation(line: 189, column: 55, scope: !780)
!799 = !DILocation(line: 190, column: 13, scope: !800, atomGroup: 239, atomRank: 2)
!800 = distinct !DILexicalBlock(scope: !780, file: !27, line: 190, column: 12)
!801 = !DILocation(line: 190, column: 16, scope: !800, atomGroup: 239, atomRank: 1)
!802 = !DILocation(line: 0, scope: !293, inlinedAt: !803)
!803 = distinct !DILocation(line: 190, column: 19, scope: !800)
!804 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !803)
!805 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !803, atomGroup: 241, atomRank: 2)
!806 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !803, atomGroup: 241, atomRank: 1)
!807 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !803, atomGroup: 242, atomRank: 3)
!808 = !DILocation(line: 190, column: 16, scope: !800, atomGroup: 255, atomRank: 1)
!809 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !803)
!810 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !803, atomGroup: 245, atomRank: 2)
!811 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !803, atomGroup: 245, atomRank: 1)
!812 = !DILocation(line: 180, column: 51, scope: !305, inlinedAt: !803)
!813 = !DILocation(line: 180, column: 48, scope: !305, inlinedAt: !803)
!814 = !DILocation(line: 190, column: 16, scope: !800, atomGroup: 246, atomRank: 1)
!815 = !DILocation(line: 190, column: 52, scope: !780, atomGroup: 247, atomRank: 2)
!816 = !DILocation(line: 191, column: 23, scope: !817, atomGroup: 248, atomRank: 1)
!817 = distinct !DILexicalBlock(scope: !780, file: !27, line: 191, column: 12)
!818 = !DILocation(line: 192, column: 12, scope: !819)
!819 = distinct !DILexicalBlock(scope: !780, file: !27, line: 192, column: 12)
!820 = !DILocation(line: 192, column: 12, scope: !819, atomGroup: 249, atomRank: 2)
!821 = !DILocation(line: 192, column: 12, scope: !819, atomGroup: 249, atomRank: 1)
!822 = !DILocation(line: 192, column: 56, scope: !823)
!823 = distinct !DILexicalBlock(scope: !824, file: !27, line: 192, column: 56)
!824 = distinct !DILexicalBlock(scope: !819, file: !27, line: 192, column: 52)
!825 = !DILocation(line: 192, column: 62, scope: !823, atomGroup: 250, atomRank: 2)
!826 = !DILocation(line: 192, column: 62, scope: !823, atomGroup: 250, atomRank: 1)
!827 = !DILocation(line: 193, column: 22, scope: !828)
!828 = distinct !DILexicalBlock(scope: !819, file: !27, line: 193, column: 17)
!829 = !DILocation(line: 193, column: 25, scope: !828, atomGroup: 251, atomRank: 2)
!830 = !DILocation(line: 193, column: 25, scope: !828, atomGroup: 251, atomRank: 1)
!831 = !DILocation(line: 194, column: 5, scope: !781)
!832 = !DILocation(line: 188, column: 14, scope: !781, atomGroup: 253, atomRank: 1)
!833 = !DILocation(line: 188, column: 5, scope: !775, atomGroup: 254, atomRank: 1)
!834 = !DILocation(line: 189, column: 40, scope: !780, atomGroup: 496, atomRank: 3)
!835 = !DILocation(line: 189, column: 40, scope: !780, atomGroup: 496, atomRank: 2)
!836 = !DILocation(line: 190, column: 13, scope: !800, atomGroup: 497, atomRank: 2)
!837 = !DILocation(line: 190, column: 16, scope: !800, atomGroup: 497, atomRank: 1)
!838 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !803, atomGroup: 499, atomRank: 2)
!839 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !803, atomGroup: 499, atomRank: 1)
!840 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !803, atomGroup: 500, atomRank: 3)
!841 = !DILocation(line: 190, column: 16, scope: !800, atomGroup: 501, atomRank: 1)
!842 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !803, atomGroup: 505, atomRank: 2)
!843 = !DILocation(line: 190, column: 16, scope: !800, atomGroup: 506, atomRank: 1)
!844 = !DILocation(line: 190, column: 52, scope: !780, atomGroup: 507, atomRank: 2)
!845 = !DILocation(line: 191, column: 23, scope: !817, atomGroup: 508, atomRank: 1)
!846 = !DILocation(line: 192, column: 12, scope: !819, atomGroup: 509, atomRank: 2)
!847 = !DILocation(line: 192, column: 12, scope: !819, atomGroup: 509, atomRank: 1)
!848 = !DILocation(line: 192, column: 62, scope: !823, atomGroup: 510, atomRank: 2)
!849 = !DILocation(line: 192, column: 62, scope: !823, atomGroup: 510, atomRank: 1)
!850 = !DILocation(line: 193, column: 25, scope: !828, atomGroup: 511, atomRank: 2)
!851 = !DILocation(line: 193, column: 25, scope: !828, atomGroup: 511, atomRank: 1)
!852 = !DILocation(line: 188, column: 14, scope: !781, atomGroup: 513, atomRank: 1)
!853 = !DILocation(line: 188, column: 5, scope: !775, atomGroup: 514, atomRank: 1)
!854 = !DILocation(line: 189, column: 40, scope: !780, atomGroup: 7, atomRank: 3)
!855 = !DILocation(line: 189, column: 40, scope: !780, atomGroup: 7, atomRank: 2)
!856 = !DILocation(line: 190, column: 13, scope: !800, atomGroup: 8, atomRank: 2)
!857 = !DILocation(line: 190, column: 16, scope: !800, atomGroup: 8, atomRank: 1)
!858 = !DILocation(line: 177, column: 14, scope: !299, inlinedAt: !803, atomGroup: 1, atomRank: 2)
!859 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !803, atomGroup: 1, atomRank: 1)
!860 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !803, atomGroup: 2, atomRank: 2)
!861 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !803, atomGroup: 2, atomRank: 1)
!862 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !803, atomGroup: 3, atomRank: 3)
!863 = !DILocation(line: 190, column: 16, scope: !800, atomGroup: 256, atomRank: 1)
!864 = !DILocation(line: 182, column: 26, scope: !293, inlinedAt: !803)
!865 = !DILocation(line: 182, column: 24, scope: !293, inlinedAt: !803, atomGroup: 11, atomRank: 2)
!866 = !DILocation(line: 182, column: 45, scope: !293, inlinedAt: !803, atomGroup: 11, atomRank: 1)
!867 = !DILocation(line: 182, column: 48, scope: !293, inlinedAt: !803)
!868 = !DILocation(line: 182, column: 69, scope: !293, inlinedAt: !803)
!869 = !DILocation(line: 190, column: 16, scope: !800, atomGroup: 9, atomRank: 1)
!870 = !DILocation(line: 190, column: 52, scope: !780, atomGroup: 11, atomRank: 2)
!871 = !DILocation(line: 191, column: 23, scope: !817, atomGroup: 12, atomRank: 1)
!872 = !DILocation(line: 192, column: 12, scope: !819, atomGroup: 16, atomRank: 2)
!873 = !DILocation(line: 192, column: 12, scope: !819, atomGroup: 16, atomRank: 1)
!874 = !DILocation(line: 192, column: 62, scope: !823, atomGroup: 17, atomRank: 2)
!875 = !DILocation(line: 192, column: 62, scope: !823, atomGroup: 17, atomRank: 1)
!876 = !DILocation(line: 193, column: 25, scope: !828, atomGroup: 19, atomRank: 2)
!877 = !DILocation(line: 193, column: 25, scope: !828, atomGroup: 19, atomRank: 1)
!878 = !DILocation(line: 188, column: 35, scope: !781, atomGroup: 21, atomRank: 2)
!879 = !DILocation(line: 188, column: 14, scope: !781, atomGroup: 5, atomRank: 1)
!880 = !DILocation(line: 188, column: 5, scope: !775, atomGroup: 6, atomRank: 1)
!881 = distinct !{!881, !882, !883, !332}
!882 = !DILocation(line: 188, column: 5, scope: !775)
!883 = !DILocation(line: 194, column: 5, scope: !775)
!884 = !DILocation(line: 196, column: 1, scope: !775, atomGroup: 24, atomRank: 1)
!885 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !27, file: !27, line: 35, type: !886, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!886 = !DISubroutineType(types: !887)
!887 = !{!28, !654}
!888 = !DISubprogram(name: "Port_FusionControlPads", scope: !27, file: !27, line: 192, type: !283, flags: DIFlagArtificial, spFlags: DISPFlagOptimized)
!889 = distinct !DISubprogram(name: "Port_TargetLocked", scope: !27, file: !27, line: 198, type: !106, scopeLine: 198, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !890, keyInstructions: true)
!890 = !{!891}
!891 = !DILocalVariable(name: "i", arg: 1, scope: !889, file: !27, line: 198, type: !28)
!892 = !DILocation(line: 0, scope: !889)
!893 = !DILocation(line: 199, column: 19, scope: !889, atomGroup: 2, atomRank: 2)
!894 = !DILocation(line: 199, column: 24, scope: !889, atomGroup: 2, atomRank: 1)
!895 = !DILocation(line: 199, column: 27, scope: !889)
!896 = !DILocation(line: 199, column: 40, scope: !889)
!897 = !DILocation(line: 199, column: 24, scope: !889, atomGroup: 1, atomRank: 2)
!898 = !DILocation(line: 199, column: 5, scope: !889, atomGroup: 1, atomRank: 1)
!899 = distinct !DISubprogram(name: "Port_CamTarget", scope: !27, file: !27, line: 294, type: !106, scopeLine: 294, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !900, keyInstructions: true)
!900 = !{!901}
!901 = !DILocalVariable(name: "i", arg: 1, scope: !899, file: !27, line: 294, type: !28)
!902 = !DILocation(line: 0, scope: !899)
!903 = !DILocation(line: 295, column: 9, scope: !904)
!904 = distinct !DILexicalBlock(scope: !899, file: !27, line: 295, column: 9)
!905 = !DILocation(line: 295, column: 28, scope: !904, atomGroup: 1, atomRank: 2)
!906 = !DILocation(line: 295, column: 32, scope: !904, atomGroup: 1, atomRank: 1)
!907 = !DILocation(line: 0, scope: !293, inlinedAt: !908)
!908 = distinct !DILocation(line: 295, column: 36, scope: !904)
!909 = !DILocation(line: 177, column: 14, scope: !299, inlinedAt: !908, atomGroup: 1, atomRank: 2)
!910 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !908, atomGroup: 1, atomRank: 1)
!911 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !908)
!912 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !908, atomGroup: 2, atomRank: 2)
!913 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !908, atomGroup: 2, atomRank: 1)
!914 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !908, atomGroup: 3, atomRank: 3)
!915 = !DILocation(line: 295, column: 56, scope: !904, atomGroup: 262, atomRank: 1)
!916 = !DILocation(line: 179, column: 16, scope: !306, inlinedAt: !908, atomGroup: 4, atomRank: 1)
!917 = !DILocation(line: 179, column: 11, scope: !306, inlinedAt: !908, atomGroup: 4, atomRank: 2)
!918 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !908)
!919 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !908, atomGroup: 7, atomRank: 2)
!920 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !908, atomGroup: 7, atomRank: 1)
!921 = !DILocation(line: 180, column: 51, scope: !305, inlinedAt: !908)
!922 = !DILocation(line: 180, column: 48, scope: !305, inlinedAt: !908)
!923 = !DILocation(line: 295, column: 56, scope: !904, atomGroup: 264, atomRank: 1)
!924 = !DILocation(line: 182, column: 14, scope: !293, inlinedAt: !908, atomGroup: 10, atomRank: 2)
!925 = !DILocation(line: 182, column: 19, scope: !293, inlinedAt: !908, atomGroup: 10, atomRank: 1)
!926 = !DILocation(line: 182, column: 26, scope: !293, inlinedAt: !908)
!927 = !DILocation(line: 182, column: 24, scope: !293, inlinedAt: !908, atomGroup: 11, atomRank: 2)
!928 = !DILocation(line: 182, column: 45, scope: !293, inlinedAt: !908, atomGroup: 11, atomRank: 1)
!929 = !DILocation(line: 182, column: 64, scope: !293, inlinedAt: !908)
!930 = !DILocation(line: 182, column: 48, scope: !293, inlinedAt: !908)
!931 = !DILocation(line: 182, column: 69, scope: !293, inlinedAt: !908)
!932 = !DILocation(line: 295, column: 56, scope: !904, atomGroup: 263, atomRank: 1)
!933 = !DILocation(line: 295, column: 56, scope: !904, atomGroup: 2, atomRank: 1)
!934 = !DILocalVariable(name: "i", arg: 1, scope: !935, file: !27, line: 201, type: !28)
!935 = distinct !DISubprogram(name: "Port_LockValid", scope: !27, file: !27, line: 201, type: !106, scopeLine: 201, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !936, keyInstructions: true)
!936 = !{!934, !937}
!937 = !DILocalVariable(name: "l", scope: !935, file: !27, line: 202, type: !28)
!938 = !DILocation(line: 0, scope: !935, inlinedAt: !939)
!939 = distinct !DILocation(line: 295, column: 60, scope: !904)
!940 = !DILocation(line: 202, column: 13, scope: !935, inlinedAt: !939)
!941 = !DILocation(line: 202, column: 26, scope: !935, inlinedAt: !939, atomGroup: 1, atomRank: 2)
!942 = !DILocation(line: 204, column: 14, scope: !935, inlinedAt: !939, atomGroup: 3, atomRank: 2)
!943 = !DILocation(line: 204, column: 19, scope: !935, inlinedAt: !939, atomGroup: 3, atomRank: 1)
!944 = !DILocation(line: 204, column: 26, scope: !935, inlinedAt: !939)
!945 = !DILocation(line: 204, column: 24, scope: !935, inlinedAt: !939, atomGroup: 4, atomRank: 2)
!946 = !DILocation(line: 204, column: 45, scope: !935, inlinedAt: !939, atomGroup: 4, atomRank: 1)
!947 = !DILocation(line: 204, column: 48, scope: !935, inlinedAt: !939)
!948 = !DILocation(line: 204, column: 48, scope: !935, inlinedAt: !939, atomGroup: 5, atomRank: 2)
!949 = !DILocation(line: 204, column: 67, scope: !935, inlinedAt: !939, atomGroup: 5, atomRank: 1)
!950 = !DILocation(line: 204, column: 86, scope: !935, inlinedAt: !939)
!951 = !DILocation(line: 204, column: 71, scope: !935, inlinedAt: !939)
!952 = !DILocation(line: 204, column: 70, scope: !935, inlinedAt: !939)
!953 = !DILocation(line: 295, column: 78, scope: !904, atomGroup: 3, atomRank: 1)
!954 = !DILocation(line: 0, scope: !205, inlinedAt: !955)
!955 = distinct !DILocation(line: 295, column: 81, scope: !904)
!956 = !DILocation(line: 89, column: 36, scope: !205, inlinedAt: !955)
!957 = !DILocation(line: 89, column: 18, scope: !205, inlinedAt: !955, atomGroup: 1, atomRank: 2)
!958 = !DILocation(line: 90, column: 15, scope: !205, inlinedAt: !955)
!959 = !DILocation(line: 90, column: 15, scope: !205, inlinedAt: !955, atomGroup: 2, atomRank: 2)
!960 = !DILocation(line: 92, column: 9, scope: !217, inlinedAt: !955)
!961 = !DILocation(line: 92, column: 33, scope: !217, inlinedAt: !955, atomGroup: 3, atomRank: 2)
!962 = !DILocation(line: 92, column: 33, scope: !217, inlinedAt: !955, atomGroup: 3, atomRank: 1)
!963 = !DILocation(line: 95, column: 28, scope: !221, inlinedAt: !955, atomGroup: 5, atomRank: 1)
!964 = !DILocation(line: 98, column: 28, scope: !205, inlinedAt: !955)
!965 = !DILocation(line: 98, column: 21, scope: !205, inlinedAt: !955, atomGroup: 10, atomRank: 2)
!966 = !DILocation(line: 98, column: 47, scope: !205, inlinedAt: !955, atomGroup: 10, atomRank: 1)
!967 = !DILocation(line: 295, column: 81, scope: !904, atomGroup: 4, atomRank: 2)
!968 = !DILocation(line: 295, column: 100, scope: !904, atomGroup: 4, atomRank: 1)
!969 = !DILocation(line: 296, column: 9, scope: !904)
!970 = !DILocation(line: 296, column: 30, scope: !904, atomGroup: 5, atomRank: 2)
!971 = !DILocation(line: 296, column: 35, scope: !904, atomGroup: 5, atomRank: 1)
!972 = !DILocation(line: 296, column: 77, scope: !904)
!973 = !DILocation(line: 296, column: 59, scope: !904)
!974 = !DILocation(line: 296, column: 38, scope: !904)
!975 = !DILocation(line: 296, column: 38, scope: !904, atomGroup: 6, atomRank: 2)
!976 = !DILocation(line: 296, column: 35, scope: !904, atomGroup: 6, atomRank: 1)
!977 = !DILocation(line: 297, column: 16, scope: !978)
!978 = distinct !DILexicalBlock(scope: !904, file: !27, line: 296, column: 95)
!979 = !DILocation(line: 297, column: 16, scope: !978, atomGroup: 7, atomRank: 2)
!980 = !DILocation(line: 297, column: 9, scope: !978, atomGroup: 7, atomRank: 1)
!981 = !DILocation(line: 299, column: 12, scope: !899)
!982 = !DILocation(line: 299, column: 25, scope: !899, atomGroup: 8, atomRank: 2)
!983 = !DILocation(line: 299, column: 5, scope: !899, atomGroup: 8, atomRank: 1)
!984 = !DILocation(line: 300, column: 1, scope: !899, atomGroup: 9, atomRank: 1)
!985 = !DISubprogram(name: "BtlAct_IsTechniqueId", scope: !27, file: !27, line: 36, type: !106, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!986 = distinct !DISubprogram(name: "Port_TargetMark", scope: !27, file: !27, line: 318, type: !987, scopeLine: 318, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !991, keyInstructions: true)
!987 = !DISubroutineType(types: !988)
!988 = !{!28, !28, !989, !989, !990}
!989 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !15, size: 64)
!990 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !28, size: 64)
!991 = !{!992, !993, !994, !995, !996, !997, !999}
!992 = !DILocalVariable(name: "p", arg: 1, scope: !986, file: !27, line: 318, type: !28)
!993 = !DILocalVariable(name: "head", arg: 2, scope: !986, file: !27, line: 318, type: !989)
!994 = !DILocalVariable(name: "feet", arg: 3, scope: !986, file: !27, line: 318, type: !989)
!995 = !DILocalVariable(name: "locked", arg: 4, scope: !986, file: !27, line: 318, type: !990)
!996 = !DILocalVariable(name: "t", scope: !986, file: !27, line: 319, type: !28)
!997 = !DILocalVariable(name: "__r2l16", scope: !998, file: !27, line: 325, type: !989)
!998 = distinct !DILexicalBlock(scope: !986, file: !27, line: 325, column: 6)
!999 = !DILocalVariable(name: "__r2l17", scope: !998, file: !27, line: 325, type: !28)
!1000 = !DILocation(line: 0, scope: !986)
!1001 = !DILocation(line: 319, column: 13, scope: !986, atomGroup: 1, atomRank: 2)
!1002 = !DILocation(line: 321, column: 9, scope: !1003)
!1003 = distinct !DILexicalBlock(scope: !986, file: !27, line: 321, column: 9)
!1004 = !DILocation(line: 321, column: 28, scope: !1003, atomGroup: 2, atomRank: 2)
!1005 = !DILocation(line: 321, column: 32, scope: !1003, atomGroup: 2, atomRank: 1)
!1006 = !DILocation(line: 0, scope: !293, inlinedAt: !1007)
!1007 = distinct !DILocation(line: 321, column: 36, scope: !1003)
!1008 = !DILocation(line: 177, column: 14, scope: !299, inlinedAt: !1007, atomGroup: 1, atomRank: 2)
!1009 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !1007, atomGroup: 1, atomRank: 1)
!1010 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1007)
!1011 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1007, atomGroup: 2, atomRank: 2)
!1012 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !1007, atomGroup: 2, atomRank: 1)
!1013 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !1007, atomGroup: 3, atomRank: 3)
!1014 = !DILocation(line: 321, column: 56, scope: !1003, atomGroup: 266, atomRank: 1)
!1015 = !DILocation(line: 179, column: 16, scope: !306, inlinedAt: !1007, atomGroup: 4, atomRank: 1)
!1016 = !DILocation(line: 179, column: 11, scope: !306, inlinedAt: !1007, atomGroup: 4, atomRank: 2)
!1017 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1007)
!1018 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1007, atomGroup: 7, atomRank: 2)
!1019 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !1007, atomGroup: 7, atomRank: 1)
!1020 = !DILocation(line: 180, column: 51, scope: !305, inlinedAt: !1007)
!1021 = !DILocation(line: 180, column: 48, scope: !305, inlinedAt: !1007)
!1022 = !DILocation(line: 321, column: 56, scope: !1003, atomGroup: 268, atomRank: 1)
!1023 = !DILocation(line: 182, column: 14, scope: !293, inlinedAt: !1007, atomGroup: 10, atomRank: 2)
!1024 = !DILocation(line: 182, column: 19, scope: !293, inlinedAt: !1007, atomGroup: 10, atomRank: 1)
!1025 = !DILocation(line: 182, column: 26, scope: !293, inlinedAt: !1007)
!1026 = !DILocation(line: 182, column: 24, scope: !293, inlinedAt: !1007, atomGroup: 11, atomRank: 2)
!1027 = !DILocation(line: 182, column: 45, scope: !293, inlinedAt: !1007, atomGroup: 11, atomRank: 1)
!1028 = !DILocation(line: 182, column: 64, scope: !293, inlinedAt: !1007)
!1029 = !DILocation(line: 182, column: 48, scope: !293, inlinedAt: !1007)
!1030 = !DILocation(line: 182, column: 69, scope: !293, inlinedAt: !1007)
!1031 = !DILocation(line: 321, column: 56, scope: !1003, atomGroup: 267, atomRank: 1)
!1032 = !DILocation(line: 321, column: 56, scope: !1003, atomGroup: 3, atomRank: 1)
!1033 = !DILocation(line: 321, column: 74, scope: !1003)
!1034 = !DILocation(line: 321, column: 66, scope: !1003, atomGroup: 4, atomRank: 2)
!1035 = !DILocation(line: 321, column: 93, scope: !1003, atomGroup: 4, atomRank: 1)
!1036 = !DILocation(line: 322, column: 10, scope: !1003)
!1037 = !DILocation(line: 322, column: 10, scope: !1003, atomGroup: 5, atomRank: 2)
!1038 = !DILocation(line: 322, column: 29, scope: !1003, atomGroup: 5, atomRank: 1)
!1039 = !DILocation(line: 322, column: 47, scope: !1003)
!1040 = !DILocation(line: 322, column: 32, scope: !1003)
!1041 = !DILocation(line: 322, column: 32, scope: !1003, atomGroup: 6, atomRank: 2)
!1042 = !DILocation(line: 322, column: 29, scope: !1003, atomGroup: 6, atomRank: 1)
!1043 = !DILocation(line: 0, scope: !998)
!1044 = !DILocation(line: 325, column: 61, scope: !998)
!1045 = !DILocation(line: 325, column: 77, scope: !998)
!1046 = !DILocation(line: 325, column: 77, scope: !998, atomGroup: 9, atomRank: 2)
!1047 = !DILocation(line: 325, column: 85, scope: !998)
!1048 = !DILocation(line: 326, column: 28, scope: !986)
!1049 = !DILocation(line: 326, column: 13, scope: !986)
!1050 = !DILocation(line: 326, column: 45, scope: !986, atomGroup: 10, atomRank: 1)
!1051 = !DILocation(line: 327, column: 15, scope: !986)
!1052 = !DILocation(line: 327, column: 33, scope: !986)
!1053 = !DILocation(line: 327, column: 28, scope: !986, atomGroup: 12, atomRank: 2)
!1054 = !DILocation(line: 327, column: 37, scope: !986, atomGroup: 12, atomRank: 1)
!1055 = !DILocation(line: 327, column: 41, scope: !986)
!1056 = !DILocation(line: 327, column: 40, scope: !986)
!1057 = !DILocation(line: 327, column: 37, scope: !986, atomGroup: 11, atomRank: 2)
!1058 = !DILocation(line: 327, column: 13, scope: !986, atomGroup: 11, atomRank: 1)
!1059 = !DILocation(line: 328, column: 5, scope: !986, atomGroup: 13, atomRank: 1)
!1060 = !DILocation(line: 329, column: 1, scope: !986, atomGroup: 14, atomRank: 1)
!1061 = !DISubprogram(name: "BtlChar_IsDead", scope: !27, file: !27, line: 29, type: !886, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1062 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !27, file: !27, line: 317, type: !1063, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1063 = !DISubroutineType(types: !1064)
!1064 = !{null, !28, !28, !989}
!1065 = !DISubprogram(name: "BtlChar_GetPos", scope: !27, file: !27, line: 27, type: !1066, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1066 = !DISubroutineType(types: !1067)
!1067 = !{!1068, !654}
!1068 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1069, size: 64)
!1069 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagPose", file: !350, line: 126, baseType: !1070)
!1070 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagPose", file: !350, line: 116, size: 1216, elements: !1071)
!1071 = !{!1072, !1073, !1074, !1075, !1076, !1077, !1079, !1081, !1085}
!1072 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !1070, file: !350, line: 117, baseType: !15, size: 128)
!1073 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !1070, file: !350, line: 118, baseType: !15, size: 128, offset: 128)
!1074 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !1070, file: !350, line: 119, baseType: !15, size: 128, offset: 256)
!1075 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !1070, file: !350, line: 120, baseType: !15, size: 128, offset: 384)
!1076 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !1070, file: !350, line: 121, baseType: !15, size: 128, offset: 512)
!1077 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !1070, file: !350, line: 122, baseType: !1078, size: 160, offset: 640)
!1078 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 160, elements: !38)
!1079 = !DIDerivedType(tag: DW_TAG_member, name: "unk64", scope: !1070, file: !350, line: 123, baseType: !1080, size: 32, offset: 800)
!1080 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !20)
!1081 = !DIDerivedType(tag: DW_TAG_member, name: "unk68", scope: !1070, file: !350, line: 124, baseType: !1082, size: 352, offset: 832)
!1082 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 352, elements: !1083)
!1083 = !{!1084}
!1084 = !DISubrange(count: 44)
!1085 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !1070, file: !350, line: 125, baseType: !1080, size: 32, offset: 1184)
!1086 = distinct !DISubprogram(name: "Port_TargetReset", scope: !27, file: !27, line: 331, type: !258, scopeLine: 331, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1087, keyInstructions: true)
!1087 = !{!1088}
!1088 = !DILocalVariable(name: "i", scope: !1086, file: !27, line: 332, type: !28)
!1089 = !DILocation(line: 0, scope: !1086)
!1090 = !DILocation(line: 334, column: 5, scope: !1086, atomGroup: 270, atomRank: 1)
!1091 = !DILocation(line: 335, column: 28, scope: !1092)
!1092 = distinct !DILexicalBlock(scope: !1093, file: !27, line: 334, column: 30)
!1093 = distinct !DILexicalBlock(scope: !1086, file: !27, line: 334, column: 5)
!1094 = !DILocation(line: 335, column: 26, scope: !1092, atomGroup: 4, atomRank: 2)
!1095 = !DILocation(line: 335, column: 9, scope: !1092)
!1096 = !DILocation(line: 335, column: 24, scope: !1092, atomGroup: 4, atomRank: 1)
!1097 = !DILocation(line: 336, column: 9, scope: !1092)
!1098 = !DILocation(line: 336, column: 23, scope: !1092, atomGroup: 5, atomRank: 1)
!1099 = !DILocation(line: 337, column: 9, scope: !1092)
!1100 = !DILocation(line: 337, column: 27, scope: !1092, atomGroup: 6, atomRank: 1)
!1101 = !DILocation(line: 338, column: 9, scope: !1092)
!1102 = !DILocation(line: 338, column: 28, scope: !1092, atomGroup: 7, atomRank: 1)
!1103 = !DILocation(line: 339, column: 9, scope: !1092)
!1104 = !DILocation(line: 339, column: 22, scope: !1092, atomGroup: 8, atomRank: 1)
!1105 = !DILocation(line: 341, column: 9, scope: !1092)
!1106 = !DILocation(line: 341, column: 26, scope: !1092, atomGroup: 10, atomRank: 1)
!1107 = !DILocation(line: 334, column: 26, scope: !1093, atomGroup: 11, atomRank: 2)
!1108 = !DILocation(line: 334, column: 19, scope: !1093, atomGroup: 2, atomRank: 1)
!1109 = !DILocation(line: 334, column: 5, scope: !1086, atomGroup: 3, atomRank: 1)
!1110 = distinct !{!1110, !1111, !1112}
!1111 = !DILocation(line: 334, column: 5, scope: !1086)
!1112 = !DILocation(line: 342, column: 5, scope: !1086)
!1113 = !DILocation(line: 343, column: 16, scope: !1086, atomGroup: 13, atomRank: 1)
!1114 = !DILocation(line: 344, column: 1, scope: !1086, atomGroup: 14, atomRank: 1)
!1115 = distinct !DISubprogram(name: "Port_TakeoverHud", scope: !27, file: !27, line: 396, type: !124, scopeLine: 396, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1116, keyInstructions: true)
!1116 = !{!1117, !1118}
!1117 = !DILocalVariable(name: "who", arg: 1, scope: !1115, file: !27, line: 396, type: !9)
!1118 = !DILocalVariable(name: "p", scope: !1115, file: !27, line: 396, type: !9)
!1119 = !DILocation(line: 0, scope: !1115)
!1120 = !DILocation(line: 396, column: 40, scope: !1121)
!1121 = distinct !DILexicalBlock(scope: !1115, file: !27, line: 396, column: 40)
!1122 = !DILocation(line: 396, column: 40, scope: !1121, atomGroup: 1, atomRank: 2)
!1123 = !DILocation(line: 396, column: 56, scope: !1121, atomGroup: 1, atomRank: 1)
!1124 = !DILocation(line: 396, column: 58, scope: !1121)
!1125 = !DILocation(line: 396, column: 58, scope: !1121, atomGroup: 2, atomRank: 2)
!1126 = !DILocation(line: 396, column: 56, scope: !1121, atomGroup: 2, atomRank: 1)
!1127 = !DILocation(line: 397, column: 13, scope: !1128, atomGroup: 4, atomRank: 2)
!1128 = distinct !DILexicalBlock(scope: !1115, file: !27, line: 397, column: 5)
!1129 = !DILocation(line: 397, column: 16, scope: !1128, atomGroup: 4, atomRank: 1)
!1130 = !DILocation(line: 397, column: 18, scope: !1128)
!1131 = !DILocation(line: 397, column: 37, scope: !1128, atomGroup: 5, atomRank: 2)
!1132 = !DILocation(line: 397, column: 39, scope: !1128, atomGroup: 5, atomRank: 1)
!1133 = !DILocation(line: 397, column: 41, scope: !1128)
!1134 = !DILocation(line: 397, column: 41, scope: !1128, atomGroup: 6, atomRank: 2)
!1135 = !DILocation(line: 397, column: 39, scope: !1128, atomGroup: 6, atomRank: 1)
!1136 = !DILocation(line: 398, column: 6, scope: !1137)
!1137 = distinct !DILexicalBlock(scope: !1115, file: !27, line: 398, column: 5)
!1138 = !DILocation(line: 398, column: 6, scope: !1137, atomGroup: 8, atomRank: 2)
!1139 = !DILocation(line: 398, column: 5, scope: !1137, atomGroup: 8, atomRank: 1)
!1140 = !DILocation(line: 399, column: 12, scope: !1141)
!1141 = distinct !DILexicalBlock(scope: !1115, file: !27, line: 399, column: 2)
!1142 = !DILocation(line: 399, column: 11, scope: !1141, atomGroup: 275, atomRank: 2)
!1143 = !DILocation(line: 399, column: 2, scope: !1115, atomGroup: 276, atomRank: 1)
!1144 = !DILocation(line: 399, column: 44, scope: !1145)
!1145 = distinct !DILexicalBlock(scope: !1141, file: !27, line: 399, column: 44)
!1146 = !DILocation(line: 399, column: 57, scope: !1145, atomGroup: 13, atomRank: 2)
!1147 = !DILocation(line: 399, column: 62, scope: !1145, atomGroup: 13, atomRank: 1)
!1148 = !DILocation(line: 399, column: 64, scope: !1145)
!1149 = !DILocation(line: 399, column: 89, scope: !1145, atomGroup: 14, atomRank: 2)
!1150 = !DILocation(line: 399, column: 62, scope: !1145, atomGroup: 14, atomRank: 1)
!1151 = !DILocation(line: 399, column: 38, scope: !1141, atomGroup: 16, atomRank: 2)
!1152 = !DILocation(line: 399, column: 11, scope: !1141, atomGroup: 11, atomRank: 2)
!1153 = !DILocation(line: 399, column: 30, scope: !1141, atomGroup: 11, atomRank: 1)
!1154 = !DILocation(line: 399, column: 2, scope: !1115, atomGroup: 12, atomRank: 1)
!1155 = distinct !{!1155, !1156, !1157}
!1156 = !DILocation(line: 399, column: 2, scope: !1115)
!1157 = !DILocation(line: 399, column: 102, scope: !1115)
!1158 = !DILocation(line: 401, column: 1, scope: !1115, atomGroup: 19, atomRank: 1)
!1159 = !DISubprogram(name: "Port_NetActive", scope: !27, file: !27, line: 386, type: !283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1160 = !DISubprogram(name: "BattleReplay_IsActive", scope: !27, file: !27, line: 386, type: !283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1161 = !DISubprogram(name: "Port_Setting", scope: !27, file: !27, line: 386, type: !1162, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1162 = !DISubroutineType(types: !1163)
!1163 = !{!9, !1164, !9}
!1164 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1165, size: 64)
!1165 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !32)
!1166 = distinct !DISubprogram(name: "Port_TakeoverCandidate", scope: !27, file: !27, line: 388, type: !124, scopeLine: 388, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1167, keyInstructions: true)
!1167 = !{!1168, !1169, !1170}
!1168 = !DILocalVariable(name: "p", arg: 1, scope: !1166, file: !27, line: 388, type: !9)
!1169 = !DILocalVariable(name: "t", scope: !1166, file: !27, line: 388, type: !9)
!1170 = !DILocalVariable(name: "c", scope: !1166, file: !27, line: 388, type: !348)
!1171 = !DILocation(line: 0, scope: !1166)
!1172 = !DILocation(line: 391, column: 5, scope: !1173)
!1173 = distinct !DILexicalBlock(scope: !1166, file: !27, line: 391, column: 5)
!1174 = !DILocation(line: 391, column: 5, scope: !1173, atomGroup: 1, atomRank: 2)
!1175 = !DILocation(line: 391, column: 21, scope: !1173, atomGroup: 1, atomRank: 1)
!1176 = !DILocation(line: 391, column: 23, scope: !1173)
!1177 = !DILocation(line: 391, column: 23, scope: !1173, atomGroup: 2, atomRank: 2)
!1178 = !DILocation(line: 391, column: 46, scope: !1173, atomGroup: 2, atomRank: 1)
!1179 = !DILocation(line: 391, column: 48, scope: !1173)
!1180 = !DILocation(line: 391, column: 65, scope: !1173, atomGroup: 3, atomRank: 2)
!1181 = !DILocation(line: 391, column: 68, scope: !1173, atomGroup: 3, atomRank: 1)
!1182 = !DILocation(line: 391, column: 71, scope: !1173)
!1183 = !DILocation(line: 391, column: 71, scope: !1173, atomGroup: 4, atomRank: 2)
!1184 = !DILocation(line: 391, column: 115, scope: !1173, atomGroup: 4, atomRank: 1)
!1185 = !DILocation(line: 0, scope: !293, inlinedAt: !1186)
!1186 = distinct !DILocation(line: 391, column: 130, scope: !1173)
!1187 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1186)
!1188 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1186, atomGroup: 2, atomRank: 2)
!1189 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !1186, atomGroup: 2, atomRank: 1)
!1190 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !1186, atomGroup: 3, atomRank: 3)
!1191 = !DILocation(line: 391, column: 149, scope: !1173, atomGroup: 272, atomRank: 1)
!1192 = !DILocation(line: 179, column: 16, scope: !306, inlinedAt: !1186, atomGroup: 4, atomRank: 1)
!1193 = !DILocation(line: 179, column: 11, scope: !306, inlinedAt: !1186, atomGroup: 4, atomRank: 2)
!1194 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1186)
!1195 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1186, atomGroup: 7, atomRank: 2)
!1196 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !1186, atomGroup: 7, atomRank: 1)
!1197 = !DILocation(line: 180, column: 51, scope: !305, inlinedAt: !1186)
!1198 = !DILocation(line: 180, column: 48, scope: !305, inlinedAt: !1186)
!1199 = !DILocation(line: 391, column: 149, scope: !1173, atomGroup: 274, atomRank: 1)
!1200 = !DILocation(line: 182, column: 26, scope: !293, inlinedAt: !1186)
!1201 = !DILocation(line: 182, column: 24, scope: !293, inlinedAt: !1186, atomGroup: 11, atomRank: 2)
!1202 = !DILocation(line: 182, column: 45, scope: !293, inlinedAt: !1186, atomGroup: 11, atomRank: 1)
!1203 = !DILocation(line: 182, column: 64, scope: !293, inlinedAt: !1186)
!1204 = !DILocation(line: 182, column: 48, scope: !293, inlinedAt: !1186)
!1205 = !DILocation(line: 182, column: 69, scope: !293, inlinedAt: !1186)
!1206 = !DILocation(line: 391, column: 149, scope: !1173, atomGroup: 273, atomRank: 1)
!1207 = !DILocation(line: 391, column: 149, scope: !1173, atomGroup: 6, atomRank: 1)
!1208 = !DILocation(line: 391, column: 167, scope: !1173)
!1209 = !DILocation(line: 391, column: 152, scope: !1173)
!1210 = !DILocation(line: 391, column: 152, scope: !1173, atomGroup: 7, atomRank: 2)
!1211 = !DILocation(line: 391, column: 149, scope: !1173, atomGroup: 7, atomRank: 1)
!1212 = !DILocation(line: 392, column: 4, scope: !1166)
!1213 = !DILocation(line: 392, column: 4, scope: !1166, atomGroup: 9, atomRank: 2)
!1214 = !DILocation(line: 392, column: 22, scope: !1215, atomGroup: 10, atomRank: 2)
!1215 = distinct !DILexicalBlock(scope: !1166, file: !27, line: 392, column: 21)
!1216 = !DILocation(line: 392, column: 24, scope: !1215, atomGroup: 10, atomRank: 1)
!1217 = !DILocation(line: 392, column: 29, scope: !1215)
!1218 = !DILocation(line: 392, column: 27, scope: !1215, atomGroup: 11, atomRank: 2)
!1219 = !DILocation(line: 392, column: 47, scope: !1215, atomGroup: 11, atomRank: 1)
!1220 = !DILocation(line: 392, column: 49, scope: !1215)
!1221 = !DILocation(line: 392, column: 49, scope: !1215, atomGroup: 12, atomRank: 2)
!1222 = !DILocation(line: 392, column: 68, scope: !1215, atomGroup: 12, atomRank: 1)
!1223 = !DILocation(line: 392, column: 70, scope: !1215)
!1224 = !DILocation(line: 392, column: 70, scope: !1215, atomGroup: 13, atomRank: 2)
!1225 = !DILocation(line: 392, column: 87, scope: !1215, atomGroup: 13, atomRank: 1)
!1226 = !DILocation(line: 392, column: 104, scope: !1215)
!1227 = !DILocation(line: 392, column: 89, scope: !1215)
!1228 = !DILocation(line: 392, column: 89, scope: !1215, atomGroup: 14, atomRank: 2)
!1229 = !DILocation(line: 392, column: 87, scope: !1215, atomGroup: 14, atomRank: 1)
!1230 = !DILocation(line: 393, column: 4, scope: !1166, atomGroup: 16, atomRank: 3)
!1231 = !DILocation(line: 393, column: 84, scope: !1232)
!1232 = distinct !DILexicalBlock(scope: !1233, file: !27, line: 393, column: 84)
!1233 = distinct !DILexicalBlock(scope: !1166, file: !27, line: 393, column: 19)
!1234 = !DILocation(line: 393, column: 84, scope: !1232, atomGroup: 17, atomRank: 2)
!1235 = !DILocation(line: 393, column: 102, scope: !1232, atomGroup: 17, atomRank: 1)
!1236 = !DILocation(line: 393, column: 104, scope: !1232)
!1237 = !DILocation(line: 393, column: 104, scope: !1232, atomGroup: 18, atomRank: 2)
!1238 = !DILocation(line: 393, column: 102, scope: !1232, atomGroup: 18, atomRank: 1)
!1239 = !DILocation(line: 393, column: 205, scope: !1240)
!1240 = distinct !DILexicalBlock(scope: !1241, file: !27, line: 393, column: 205)
!1241 = distinct !DILexicalBlock(scope: !1166, file: !27, line: 393, column: 140)
!1242 = !DILocation(line: 393, column: 205, scope: !1240, atomGroup: 20, atomRank: 2)
!1243 = !DILocation(line: 393, column: 224, scope: !1240, atomGroup: 20, atomRank: 1)
!1244 = !DILocation(line: 393, column: 226, scope: !1240)
!1245 = !DILocation(line: 393, column: 226, scope: !1240, atomGroup: 21, atomRank: 2)
!1246 = !DILocation(line: 393, column: 224, scope: !1240, atomGroup: 21, atomRank: 1)
!1247 = !DILocation(line: 395, column: 1, scope: !1166, atomGroup: 24, atomRank: 1)
!1248 = distinct !DISubprogram(name: "Port_Spectated", scope: !27, file: !27, line: 445, type: !106, scopeLine: 445, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1249, keyInstructions: true)
!1249 = !{!1250, !1251, !1252}
!1250 = !DILocalVariable(name: "p", arg: 1, scope: !1248, file: !27, line: 445, type: !28)
!1251 = !DILocalVariable(name: "subject", scope: !1248, file: !27, line: 448, type: !28)
!1252 = !DILocalVariable(name: "assist", scope: !1248, file: !27, line: 448, type: !28)
!1253 = !DILocation(line: 0, scope: !1248)
!1254 = !DILocation(line: 446, column: 45, scope: !1255, atomGroup: 1, atomRank: 2)
!1255 = distinct !DILexicalBlock(scope: !1248, file: !27, line: 446, column: 5)
!1256 = !DILocation(line: 449, column: 14, scope: !1257, atomGroup: 3, atomRank: 2)
!1257 = distinct !DILexicalBlock(scope: !1248, file: !27, line: 449, column: 8)
!1258 = !DILocation(line: 449, column: 17, scope: !1257, atomGroup: 3, atomRank: 1)
!1259 = !DILocation(line: 449, column: 19, scope: !1257)
!1260 = !DILocation(line: 449, column: 36, scope: !1257, atomGroup: 4, atomRank: 2)
!1261 = !DILocation(line: 449, column: 38, scope: !1257, atomGroup: 4, atomRank: 1)
!1262 = !DILocation(line: 449, column: 59, scope: !1257)
!1263 = !DILocation(line: 449, column: 57, scope: !1257, atomGroup: 5, atomRank: 2)
!1264 = !DILocation(line: 449, column: 38, scope: !1257, atomGroup: 5, atomRank: 1)
!1265 = !DILocation(line: 449, column: 86, scope: !1257)
!1266 = !DILocation(line: 449, column: 103, scope: !1257, atomGroup: 6, atomRank: 2)
!1267 = !DILocation(line: 450, column: 20, scope: !1268, atomGroup: 7, atomRank: 2)
!1268 = distinct !DILexicalBlock(scope: !1248, file: !27, line: 450, column: 8)
!1269 = !DILocation(line: 450, column: 23, scope: !1268, atomGroup: 7, atomRank: 1)
!1270 = !DILocation(line: 450, column: 25, scope: !1268)
!1271 = !DILocation(line: 450, column: 44, scope: !1268, atomGroup: 8, atomRank: 2)
!1272 = !DILocation(line: 450, column: 47, scope: !1268, atomGroup: 8, atomRank: 1)
!1273 = !DILocation(line: 450, column: 69, scope: !1268)
!1274 = !DILocation(line: 450, column: 68, scope: !1268, atomGroup: 9, atomRank: 2)
!1275 = !DILocation(line: 450, column: 47, scope: !1268, atomGroup: 9, atomRank: 1)
!1276 = !DILocation(line: 450, column: 96, scope: !1268, atomGroup: 10, atomRank: 2)
!1277 = !DILocation(line: 450, column: 88, scope: !1268)
!1278 = !DILocation(line: 451, column: 12, scope: !1248, atomGroup: 11, atomRank: 2)
!1279 = !DILocation(line: 451, column: 44, scope: !1248, atomGroup: 13, atomRank: 1)
!1280 = !DILocation(line: 451, column: 37, scope: !1248, atomGroup: 14, atomRank: 1)
!1281 = !DISubprogram(name: "Port_FusionViewOwner", scope: !27, file: !27, line: 446, type: !124, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1282 = !DISubprogram(name: "Port_AssistView", scope: !27, file: !27, line: 448, type: !124, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1283 = distinct !DISubprogram(name: "Port_HudFighter", scope: !27, file: !27, line: 460, type: !106, scopeLine: 460, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1284, keyInstructions: true)
!1284 = !{!1285, !1286, !1288, !1291, !1292, !1293}
!1285 = !DILocalVariable(name: "side", arg: 1, scope: !1283, file: !27, line: 460, type: !28)
!1286 = !DILocalVariable(name: "n", scope: !1287, file: !27, line: 461, type: !9)
!1287 = distinct !DILexicalBlock(scope: !1283, file: !27, line: 461, column: 5)
!1288 = !DILocalVariable(name: "who", scope: !1289, file: !27, line: 461, type: !9)
!1289 = distinct !DILexicalBlock(scope: !1290, file: !27, line: 461, column: 73)
!1290 = distinct !DILexicalBlock(scope: !1287, file: !27, line: 461, column: 69)
!1291 = !DILocalVariable(name: "me", scope: !1283, file: !27, line: 462, type: !28)
!1292 = !DILocalVariable(name: "w", scope: !1283, file: !27, line: 462, type: !28)
!1293 = !DILocalVariable(name: "t", scope: !1283, file: !27, line: 462, type: !28)
!1294 = !DILocation(line: 0, scope: !1283)
!1295 = !DILocation(line: 461, column: 45, scope: !1287, atomGroup: 1, atomRank: 2)
!1296 = !DILocation(line: 0, scope: !1287)
!1297 = !DILocation(line: 461, column: 70, scope: !1290, atomGroup: 2, atomRank: 2)
!1298 = !DILocation(line: 461, column: 70, scope: !1290, atomGroup: 2, atomRank: 1)
!1299 = !DILocation(line: 461, column: 82, scope: !1289, atomGroup: 3, atomRank: 2)
!1300 = !DILocation(line: 0, scope: !1289)
!1301 = !DILocation(line: 461, column: 113, scope: !1289, atomGroup: 5, atomRank: 2)
!1302 = !DILocation(line: 461, column: 116, scope: !1289, atomGroup: 5, atomRank: 1)
!1303 = !DILocation(line: 461, column: 126, scope: !1289)
!1304 = !DILocation(line: 461, column: 112, scope: !1289)
!1305 = !DILocation(line: 464, column: 10, scope: !1306)
!1306 = distinct !DILexicalBlock(scope: !1283, file: !27, line: 464, column: 8)
!1307 = !DILocation(line: 464, column: 10, scope: !1306, atomGroup: 7, atomRank: 2)
!1308 = !DILocation(line: 464, column: 30, scope: !1306, atomGroup: 7, atomRank: 1)
!1309 = !DILocation(line: 464, column: 32, scope: !1306)
!1310 = !DILocation(line: 464, column: 51, scope: !1306, atomGroup: 8, atomRank: 2)
!1311 = !DILocation(line: 464, column: 55, scope: !1306, atomGroup: 8, atomRank: 1)
!1312 = !DILocation(line: 464, column: 57, scope: !1306)
!1313 = !DILocation(line: 464, column: 79, scope: !1306, atomGroup: 9, atomRank: 2)
!1314 = !DILocation(line: 464, column: 8, scope: !1306, atomGroup: 9, atomRank: 1)
!1315 = !DILocation(line: 464, column: 145, scope: !1316)
!1316 = distinct !DILexicalBlock(scope: !1306, file: !27, line: 464, column: 84)
!1317 = !DILocation(line: 0, scope: !1248, inlinedAt: !1318)
!1318 = distinct !DILocation(line: 464, column: 130, scope: !1316)
!1319 = !DILocation(line: 446, column: 45, scope: !1255, inlinedAt: !1318, atomGroup: 1, atomRank: 2)
!1320 = !DILocation(line: 449, column: 14, scope: !1257, inlinedAt: !1318, atomGroup: 3, atomRank: 2)
!1321 = !DILocation(line: 449, column: 17, scope: !1257, inlinedAt: !1318, atomGroup: 3, atomRank: 1)
!1322 = !DILocation(line: 449, column: 19, scope: !1257, inlinedAt: !1318)
!1323 = !DILocation(line: 449, column: 36, scope: !1257, inlinedAt: !1318, atomGroup: 4, atomRank: 2)
!1324 = !DILocation(line: 449, column: 38, scope: !1257, inlinedAt: !1318, atomGroup: 4, atomRank: 1)
!1325 = !DILocation(line: 449, column: 59, scope: !1257, inlinedAt: !1318)
!1326 = !DILocation(line: 449, column: 57, scope: !1257, inlinedAt: !1318, atomGroup: 5, atomRank: 2)
!1327 = !DILocation(line: 449, column: 38, scope: !1257, inlinedAt: !1318, atomGroup: 5, atomRank: 1)
!1328 = !DILocation(line: 449, column: 86, scope: !1257, inlinedAt: !1318)
!1329 = !DILocation(line: 449, column: 103, scope: !1257, inlinedAt: !1318, atomGroup: 6, atomRank: 2)
!1330 = !DILocation(line: 450, column: 20, scope: !1268, inlinedAt: !1318, atomGroup: 7, atomRank: 2)
!1331 = !DILocation(line: 450, column: 23, scope: !1268, inlinedAt: !1318, atomGroup: 7, atomRank: 1)
!1332 = !DILocation(line: 450, column: 25, scope: !1268, inlinedAt: !1318)
!1333 = !DILocation(line: 450, column: 44, scope: !1268, inlinedAt: !1318, atomGroup: 8, atomRank: 2)
!1334 = !DILocation(line: 450, column: 47, scope: !1268, inlinedAt: !1318, atomGroup: 8, atomRank: 1)
!1335 = !DILocation(line: 450, column: 69, scope: !1268, inlinedAt: !1318)
!1336 = !DILocation(line: 450, column: 68, scope: !1268, inlinedAt: !1318, atomGroup: 9, atomRank: 2)
!1337 = !DILocation(line: 450, column: 47, scope: !1268, inlinedAt: !1318, atomGroup: 9, atomRank: 1)
!1338 = !DILocation(line: 450, column: 96, scope: !1268, inlinedAt: !1318, atomGroup: 10, atomRank: 2)
!1339 = !DILocation(line: 450, column: 88, scope: !1268, inlinedAt: !1318)
!1340 = !DILocation(line: 451, column: 12, scope: !1248, inlinedAt: !1318, atomGroup: 11, atomRank: 2)
!1341 = !DILocation(line: 451, column: 44, scope: !1248, inlinedAt: !1318, atomGroup: 13, atomRank: 1)
!1342 = !DILocation(line: 464, column: 123, scope: !1316, atomGroup: 10, atomRank: 1)
!1343 = !DILocation(line: 465, column: 9, scope: !1344)
!1344 = distinct !DILexicalBlock(scope: !1283, file: !27, line: 465, column: 9)
!1345 = !DILocation(line: 465, column: 28, scope: !1344, atomGroup: 11, atomRank: 2)
!1346 = !DILocation(line: 465, column: 32, scope: !1344, atomGroup: 11, atomRank: 1)
!1347 = !DILocation(line: 471, column: 13, scope: !1348)
!1348 = distinct !DILexicalBlock(scope: !1349, file: !27, line: 471, column: 13)
!1349 = distinct !DILexicalBlock(scope: !1283, file: !27, line: 468, column: 5)
!1350 = !DILocation(line: 471, column: 13, scope: !1348, atomGroup: 15, atomRank: 2)
!1351 = !DILocation(line: 471, column: 13, scope: !1348, atomGroup: 15, atomRank: 1)
!1352 = !DILocation(line: 472, column: 35, scope: !1353)
!1353 = distinct !DILexicalBlock(scope: !1348, file: !27, line: 471, column: 30)
!1354 = !DILocation(line: 0, scope: !1248, inlinedAt: !1355)
!1355 = distinct !DILocation(line: 472, column: 20, scope: !1353)
!1356 = !DILocation(line: 446, column: 45, scope: !1255, inlinedAt: !1355, atomGroup: 1, atomRank: 2)
!1357 = !DILocation(line: 449, column: 14, scope: !1257, inlinedAt: !1355, atomGroup: 3, atomRank: 2)
!1358 = !DILocation(line: 449, column: 17, scope: !1257, inlinedAt: !1355, atomGroup: 3, atomRank: 1)
!1359 = !DILocation(line: 449, column: 19, scope: !1257, inlinedAt: !1355)
!1360 = !DILocation(line: 449, column: 36, scope: !1257, inlinedAt: !1355, atomGroup: 4, atomRank: 2)
!1361 = !DILocation(line: 449, column: 38, scope: !1257, inlinedAt: !1355, atomGroup: 4, atomRank: 1)
!1362 = !DILocation(line: 449, column: 59, scope: !1257, inlinedAt: !1355)
!1363 = !DILocation(line: 449, column: 57, scope: !1257, inlinedAt: !1355, atomGroup: 5, atomRank: 2)
!1364 = !DILocation(line: 449, column: 38, scope: !1257, inlinedAt: !1355, atomGroup: 5, atomRank: 1)
!1365 = !DILocation(line: 449, column: 86, scope: !1257, inlinedAt: !1355)
!1366 = !DILocation(line: 449, column: 103, scope: !1257, inlinedAt: !1355, atomGroup: 6, atomRank: 2)
!1367 = !DILocation(line: 450, column: 20, scope: !1268, inlinedAt: !1355, atomGroup: 7, atomRank: 2)
!1368 = !DILocation(line: 450, column: 23, scope: !1268, inlinedAt: !1355, atomGroup: 7, atomRank: 1)
!1369 = !DILocation(line: 450, column: 25, scope: !1268, inlinedAt: !1355)
!1370 = !DILocation(line: 450, column: 44, scope: !1268, inlinedAt: !1355, atomGroup: 8, atomRank: 2)
!1371 = !DILocation(line: 450, column: 47, scope: !1268, inlinedAt: !1355, atomGroup: 8, atomRank: 1)
!1372 = !DILocation(line: 450, column: 69, scope: !1268, inlinedAt: !1355)
!1373 = !DILocation(line: 450, column: 68, scope: !1268, inlinedAt: !1355, atomGroup: 9, atomRank: 2)
!1374 = !DILocation(line: 450, column: 47, scope: !1268, inlinedAt: !1355, atomGroup: 9, atomRank: 1)
!1375 = !DILocation(line: 450, column: 96, scope: !1268, inlinedAt: !1355, atomGroup: 10, atomRank: 2)
!1376 = !DILocation(line: 450, column: 88, scope: !1268, inlinedAt: !1355)
!1377 = !DILocation(line: 451, column: 12, scope: !1248, inlinedAt: !1355, atomGroup: 11, atomRank: 2)
!1378 = !DILocation(line: 451, column: 44, scope: !1248, inlinedAt: !1355, atomGroup: 13, atomRank: 1)
!1379 = !DILocation(line: 472, column: 13, scope: !1353, atomGroup: 16, atomRank: 1)
!1380 = !DILocation(line: 0, scope: !293, inlinedAt: !1381)
!1381 = distinct !DILocation(line: 475, column: 9, scope: !1382)
!1382 = distinct !DILexicalBlock(scope: !1283, file: !27, line: 475, column: 9)
!1383 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1381)
!1384 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1381, atomGroup: 2, atomRank: 2)
!1385 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !1381, atomGroup: 2, atomRank: 1)
!1386 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !1381, atomGroup: 3, atomRank: 3)
!1387 = !DILocation(line: 475, column: 29, scope: !1382, atomGroup: 300, atomRank: 1)
!1388 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1381)
!1389 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1381, atomGroup: 7, atomRank: 2)
!1390 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !1381, atomGroup: 7, atomRank: 1)
!1391 = !DILocation(line: 180, column: 51, scope: !305, inlinedAt: !1381)
!1392 = !DILocation(line: 180, column: 48, scope: !305, inlinedAt: !1381)
!1393 = !DILocation(line: 475, column: 29, scope: !1382, atomGroup: 17, atomRank: 1)
!1394 = !DILocation(line: 0, scope: !293, inlinedAt: !1395)
!1395 = distinct !DILocation(line: 475, column: 32, scope: !1382)
!1396 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1395)
!1397 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1395, atomGroup: 2, atomRank: 2)
!1398 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !1395, atomGroup: 2, atomRank: 1)
!1399 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !1395, atomGroup: 3, atomRank: 3)
!1400 = !DILocation(line: 475, column: 29, scope: !1382, atomGroup: 301, atomRank: 1)
!1401 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1395)
!1402 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1395, atomGroup: 7, atomRank: 2)
!1403 = !DILocation(line: 475, column: 29, scope: !1382, atomGroup: 18, atomRank: 1)
!1404 = !DILocation(line: 476, column: 16, scope: !1405, atomGroup: 19, atomRank: 2)
!1405 = distinct !DILexicalBlock(scope: !1382, file: !27, line: 475, column: 53)
!1406 = !DILocation(line: 476, column: 9, scope: !1405, atomGroup: 19, atomRank: 1)
!1407 = !DILocation(line: 478, column: 11, scope: !1283)
!1408 = !DILocation(line: 478, column: 11, scope: !1283, atomGroup: 21, atomRank: 2)
!1409 = !DILocation(line: 478, column: 31, scope: !1283, atomGroup: 21, atomRank: 1)
!1410 = !DILocation(line: 0, scope: !293, inlinedAt: !1411)
!1411 = distinct !DILocation(line: 478, column: 34, scope: !1283)
!1412 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1411)
!1413 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1411, atomGroup: 2, atomRank: 2)
!1414 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !1411, atomGroup: 2, atomRank: 1)
!1415 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !1411, atomGroup: 3, atomRank: 3)
!1416 = !DILocation(line: 177, column: 36, scope: !299, inlinedAt: !1411, atomGroup: 3, atomRank: 1)
!1417 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1411)
!1418 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1411, atomGroup: 7, atomRank: 2)
!1419 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !1411, atomGroup: 7, atomRank: 1)
!1420 = !DILocation(line: 479, column: 9, scope: !1283, atomGroup: 22, atomRank: 2)
!1421 = !DILocation(line: 480, column: 14, scope: !1422, atomGroup: 23, atomRank: 2)
!1422 = distinct !DILexicalBlock(scope: !1283, file: !27, line: 480, column: 9)
!1423 = !DILocation(line: 480, column: 14, scope: !1422, atomGroup: 23, atomRank: 1)
!1424 = !DILocation(line: 483, column: 11, scope: !1283, atomGroup: 26, atomRank: 2)
!1425 = !DILocation(line: 483, column: 9, scope: !1283, atomGroup: 26, atomRank: 1)
!1426 = !DILocation(line: 483, column: 19, scope: !1283)
!1427 = !DILocation(line: 483, column: 9, scope: !1283)
!1428 = !DILocation(line: 483, column: 40, scope: !1283)
!1429 = !DILocation(line: 483, column: 9, scope: !1283, atomGroup: 25, atomRank: 2)
!1430 = !DILocation(line: 484, column: 26, scope: !1283)
!1431 = !DILocation(line: 484, column: 19, scope: !1283, atomGroup: 28, atomRank: 2)
!1432 = !DILocation(line: 484, column: 45, scope: !1283, atomGroup: 28, atomRank: 1)
!1433 = !DILocation(line: 484, column: 5, scope: !1283, atomGroup: 27, atomRank: 1)
!1434 = !DILocation(line: 485, column: 1, scope: !1283, atomGroup: 30, atomRank: 1)
!1435 = !DISubprogram(name: "Port_FusionViews", scope: !27, file: !27, line: 461, type: !124, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1436 = !DISubprogram(name: "Port_TagTourActive", scope: !1437, file: !1437, line: 13, type: !283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1437 = !DIFile(filename: "port/include/tag_tournament_port.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!1438 = !DISubprogram(name: "Port_TagTourViews", scope: !1437, file: !1437, line: 28, type: !283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1439 = !DISubprogram(name: "Port_CoopPlayerViews", scope: !1440, file: !1440, line: 25, type: !283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1440 = !DIFile(filename: "port/include/coop_selection.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!1441 = distinct !DISubprogram(name: "Port_QuarterFighter", scope: !27, file: !27, line: 523, type: !106, scopeLine: 523, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1442, keyInstructions: true)
!1442 = !{!1443, !1444, !1446, !1447, !1448}
!1443 = !DILocalVariable(name: "q", arg: 1, scope: !1441, file: !27, line: 523, type: !28)
!1444 = !DILocalVariable(name: "slot", scope: !1441, file: !27, line: 525, type: !1445)
!1445 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 128, elements: !379)
!1446 = !DILocalVariable(name: "k", scope: !1441, file: !27, line: 525, type: !28)
!1447 = !DILocalVariable(name: "n", scope: !1441, file: !27, line: 525, type: !28)
!1448 = !DILocalVariable(name: "pad", scope: !1449, file: !27, line: 528, type: !28)
!1449 = distinct !DILexicalBlock(scope: !1450, file: !27, line: 527, column: 46)
!1450 = distinct !DILexicalBlock(scope: !1441, file: !27, line: 527, column: 5)
!1451 = distinct !DIAssignID()
!1452 = !DILocation(line: 0, scope: !1441)
!1453 = !DILocation(line: 524, column: 42, scope: !1454)
!1454 = distinct !DILexicalBlock(scope: !1455, file: !27, line: 524, column: 42)
!1455 = distinct !DILexicalBlock(scope: !1441, file: !27, line: 524, column: 5)
!1456 = !DILocation(line: 524, column: 62, scope: !1454, atomGroup: 1, atomRank: 2)
!1457 = !DILocation(line: 524, column: 62, scope: !1454, atomGroup: 1, atomRank: 1)
!1458 = !DILocation(line: 524, column: 72, scope: !1454, atomGroup: 2, atomRank: 2)
!1459 = !DILocation(line: 524, column: 65, scope: !1454, atomGroup: 2, atomRank: 1)
!1460 = !DILocation(line: 525, column: 5, scope: !1441)
!1461 = !DILocation(line: 525, column: 9, scope: !1441, atomGroup: 3, atomRank: 1)
!1462 = distinct !DIAssignID()
!1463 = !DILocation(line: 527, column: 21, scope: !1450)
!1464 = !DILocation(line: 527, column: 19, scope: !1450, atomGroup: 280, atomRank: 1)
!1465 = !DILocation(line: 527, column: 5, scope: !1441, atomGroup: 281, atomRank: 1)
!1466 = !DILocation(line: 528, column: 19, scope: !1449)
!1467 = !DILocation(line: 528, column: 35, scope: !1449)
!1468 = !DILocation(line: 528, column: 35, scope: !1449, atomGroup: 285, atomRank: 2)
!1469 = !DILocation(line: 0, scope: !1449)
!1470 = !DILocation(line: 0, scope: !293, inlinedAt: !1471)
!1471 = distinct !DILocation(line: 529, column: 13, scope: !1472)
!1472 = distinct !DILexicalBlock(scope: !1449, file: !27, line: 529, column: 13)
!1473 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1471)
!1474 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1471, atomGroup: 287, atomRank: 2)
!1475 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !1471, atomGroup: 287, atomRank: 1)
!1476 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !1471, atomGroup: 288, atomRank: 3)
!1477 = !DILocation(line: 177, column: 36, scope: !299, inlinedAt: !1471, atomGroup: 288, atomRank: 1)
!1478 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1471)
!1479 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1471, atomGroup: 291, atomRank: 2)
!1480 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !1471, atomGroup: 291, atomRank: 1)
!1481 = !DILocation(line: 180, column: 51, scope: !305, inlinedAt: !1471)
!1482 = !DILocation(line: 180, column: 48, scope: !305, inlinedAt: !1471)
!1483 = !DILocation(line: 529, column: 33, scope: !1472, atomGroup: 292, atomRank: 1)
!1484 = !DILocation(line: 529, column: 52, scope: !1472)
!1485 = !DILocation(line: 529, column: 49, scope: !1472, atomGroup: 293, atomRank: 1)
!1486 = !DILocation(line: 0, scope: !1472)
!1487 = !DILocation(line: 527, column: 19, scope: !1450, atomGroup: 295, atomRank: 1)
!1488 = !DILocation(line: 527, column: 5, scope: !1441, atomGroup: 296, atomRank: 1)
!1489 = !DILocation(line: 529, column: 62, scope: !1472, atomGroup: 293, atomRank: 2)
!1490 = !DILocation(line: 533, column: 5, scope: !1441, atomGroup: 284, atomRank: 1)
!1491 = !DILocation(line: 528, column: 35, scope: !1449, atomGroup: 7, atomRank: 2)
!1492 = !DILocation(line: 177, column: 14, scope: !299, inlinedAt: !1471, atomGroup: 1, atomRank: 2)
!1493 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !1471, atomGroup: 1, atomRank: 1)
!1494 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1471, atomGroup: 2, atomRank: 2)
!1495 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !1471, atomGroup: 2, atomRank: 1)
!1496 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !1471, atomGroup: 3, atomRank: 3)
!1497 = !DILocation(line: 177, column: 36, scope: !299, inlinedAt: !1471, atomGroup: 3, atomRank: 1)
!1498 = !DILocation(line: 182, column: 26, scope: !293, inlinedAt: !1471)
!1499 = !DILocation(line: 182, column: 24, scope: !293, inlinedAt: !1471, atomGroup: 11, atomRank: 2)
!1500 = !DILocation(line: 182, column: 45, scope: !293, inlinedAt: !1471, atomGroup: 11, atomRank: 1)
!1501 = !DILocation(line: 182, column: 48, scope: !293, inlinedAt: !1471)
!1502 = !DILocation(line: 182, column: 69, scope: !293, inlinedAt: !1471)
!1503 = !DILocation(line: 529, column: 33, scope: !1472, atomGroup: 8, atomRank: 1)
!1504 = !DILocation(line: 529, column: 62, scope: !1472, atomGroup: 10, atomRank: 2)
!1505 = !DILocation(line: 529, column: 49, scope: !1472, atomGroup: 10, atomRank: 1)
!1506 = !DILocation(line: 527, column: 42, scope: !1450, atomGroup: 12, atomRank: 2)
!1507 = !DILocation(line: 527, column: 19, scope: !1450, atomGroup: 5, atomRank: 1)
!1508 = !DILocation(line: 527, column: 5, scope: !1441, atomGroup: 6, atomRank: 1)
!1509 = distinct !{!1509, !1510, !1511, !332}
!1510 = !DILocation(line: 527, column: 5, scope: !1441)
!1511 = !DILocation(line: 532, column: 5, scope: !1441)
!1512 = !DILocation(line: 534, column: 13, scope: !1513)
!1513 = distinct !DILexicalBlock(scope: !1514, file: !27, line: 534, column: 13)
!1514 = distinct !DILexicalBlock(scope: !1515, file: !27, line: 533, column: 29)
!1515 = distinct !DILexicalBlock(scope: !1441, file: !27, line: 533, column: 5)
!1516 = !DILocation(line: 534, column: 21, scope: !1513, atomGroup: 17, atomRank: 2)
!1517 = !DILocation(line: 534, column: 21, scope: !1513, atomGroup: 17, atomRank: 1)
!1518 = !DILocation(line: 537, column: 15, scope: !1519, atomGroup: 19, atomRank: 2)
!1519 = distinct !DILexicalBlock(scope: !1514, file: !27, line: 537, column: 13)
!1520 = !DILocation(line: 537, column: 19, scope: !1519, atomGroup: 19, atomRank: 1)
!1521 = !DILocation(line: 541, column: 25, scope: !1522)
!1522 = distinct !DILexicalBlock(scope: !1514, file: !27, line: 541, column: 9)
!1523 = !DILocation(line: 541, column: 23, scope: !1522, atomGroup: 282, atomRank: 2)
!1524 = !DILocation(line: 541, column: 44, scope: !1522, atomGroup: 282, atomRank: 1)
!1525 = !DILocation(line: 538, column: 21, scope: !1526, atomGroup: 24, atomRank: 1)
!1526 = distinct !DILexicalBlock(scope: !1519, file: !27, line: 537, column: 84)
!1527 = !DILocation(line: 539, column: 13, scope: !1526, atomGroup: 25, atomRank: 1)
!1528 = !DILocation(line: 541, column: 47, scope: !1522)
!1529 = !DILocation(line: 541, column: 55, scope: !1522)
!1530 = !DILocation(line: 541, column: 9, scope: !1514, atomGroup: 28, atomRank: 1)
!1531 = !DILocation(line: 542, column: 17, scope: !1532)
!1532 = distinct !DILexicalBlock(scope: !1533, file: !27, line: 542, column: 17)
!1533 = distinct !DILexicalBlock(scope: !1522, file: !27, line: 541, column: 65)
!1534 = !DILocation(line: 542, column: 25, scope: !1532, atomGroup: 29, atomRank: 2)
!1535 = !DILocation(line: 542, column: 30, scope: !1532, atomGroup: 29, atomRank: 1)
!1536 = !DILocation(line: 543, column: 25, scope: !1537, atomGroup: 33, atomRank: 1)
!1537 = distinct !DILexicalBlock(scope: !1532, file: !27, line: 542, column: 79)
!1538 = !DILocation(line: 544, column: 13, scope: !1537)
!1539 = !DILocation(line: 541, column: 61, scope: !1522, atomGroup: 34, atomRank: 2)
!1540 = !DILocation(line: 541, column: 23, scope: !1522, atomGroup: 27, atomRank: 2)
!1541 = !DILocation(line: 541, column: 44, scope: !1522, atomGroup: 27, atomRank: 1)
!1542 = distinct !{!1542, !1543, !1544}
!1543 = !DILocation(line: 541, column: 9, scope: !1514)
!1544 = !DILocation(line: 545, column: 9, scope: !1514)
!1545 = !DILocation(line: 533, column: 25, scope: !1515, atomGroup: 36, atomRank: 2)
!1546 = !DILocation(line: 533, column: 19, scope: !1515, atomGroup: 15, atomRank: 1)
!1547 = !DILocation(line: 533, column: 5, scope: !1441, atomGroup: 16, atomRank: 1)
!1548 = distinct !{!1548, !1549, !1550}
!1549 = !DILocation(line: 533, column: 5, scope: !1441)
!1550 = !DILocation(line: 546, column: 5, scope: !1441)
!1551 = !DILocation(line: 547, column: 19, scope: !1441, atomGroup: 39, atomRank: 2)
!1552 = !DILocation(line: 547, column: 23, scope: !1441, atomGroup: 39, atomRank: 1)
!1553 = !DILocation(line: 547, column: 26, scope: !1441)
!1554 = !DILocation(line: 547, column: 12, scope: !1441, atomGroup: 40, atomRank: 1)
!1555 = !DILocation(line: 547, column: 12, scope: !1441, atomGroup: 38, atomRank: 2)
!1556 = !DILocation(line: 548, column: 1, scope: !1441)
!1557 = !DILocation(line: 548, column: 1, scope: !1441, atomGroup: 41, atomRank: 1)
!1558 = distinct !DISubprogram(name: "Port_QuadMode", scope: !27, file: !27, line: 491, type: !254, scopeLine: 491, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1559, keyInstructions: true)
!1559 = !{!1560, !1562}
!1560 = !DILocalVariable(name: "n", scope: !1561, file: !27, line: 492, type: !9)
!1561 = distinct !DILexicalBlock(scope: !1558, file: !27, line: 492, column: 5)
!1562 = !DILocalVariable(name: "k", scope: !1558, file: !27, line: 495, type: !28)
!1563 = !DILocation(line: 492, column: 45, scope: !1561, atomGroup: 1, atomRank: 2)
!1564 = !DILocation(line: 0, scope: !1561)
!1565 = !DILocation(line: 492, column: 70, scope: !1566, atomGroup: 2, atomRank: 2)
!1566 = distinct !DILexicalBlock(scope: !1561, file: !27, line: 492, column: 69)
!1567 = !DILocation(line: 492, column: 70, scope: !1566, atomGroup: 2, atomRank: 1)
!1568 = !DILocation(line: 497, column: 9, scope: !1569)
!1569 = distinct !DILexicalBlock(scope: !1558, file: !27, line: 497, column: 9)
!1570 = !DILocation(line: 497, column: 28, scope: !1569, atomGroup: 4, atomRank: 2)
!1571 = !DILocation(line: 497, column: 32, scope: !1569, atomGroup: 4, atomRank: 1)
!1572 = !DILocation(line: 497, column: 36, scope: !1569)
!1573 = !DILocation(line: 497, column: 36, scope: !1569, atomGroup: 5, atomRank: 2)
!1574 = !DILocation(line: 497, column: 59, scope: !1569, atomGroup: 5, atomRank: 1)
!1575 = !DILocation(line: 497, column: 62, scope: !1569)
!1576 = !DILocation(line: 497, column: 84, scope: !1569, atomGroup: 6, atomRank: 2)
!1577 = !DILocation(line: 497, column: 88, scope: !1569, atomGroup: 6, atomRank: 1)
!1578 = !DILocation(line: 497, column: 92, scope: !1569)
!1579 = !DILocation(line: 497, column: 92, scope: !1569, atomGroup: 7, atomRank: 2)
!1580 = !DILocation(line: 497, column: 112, scope: !1569, atomGroup: 7, atomRank: 1)
!1581 = !DILocation(line: 497, column: 114, scope: !1569)
!1582 = !DILocation(line: 497, column: 133, scope: !1569, atomGroup: 8, atomRank: 2)
!1583 = !DILocation(line: 497, column: 88, scope: !1569, atomGroup: 8, atomRank: 1)
!1584 = !DILocation(line: 0, scope: !1558)
!1585 = !DILocation(line: 500, column: 21, scope: !1586)
!1586 = distinct !DILexicalBlock(scope: !1558, file: !27, line: 500, column: 5)
!1587 = !DILocation(line: 500, column: 19, scope: !1586, atomGroup: 297, atomRank: 1)
!1588 = !DILocation(line: 500, column: 5, scope: !1558, atomGroup: 298, atomRank: 1)
!1589 = !DILocation(line: 500, column: 42, scope: !1586, atomGroup: 15, atomRank: 2)
!1590 = !DILocation(line: 500, column: 19, scope: !1586, atomGroup: 11, atomRank: 1)
!1591 = !DILocation(line: 500, column: 5, scope: !1558, atomGroup: 12, atomRank: 1)
!1592 = distinct !{!1592, !1593, !1594}
!1593 = !DILocation(line: 500, column: 5, scope: !1558)
!1594 = !DILocation(line: 504, column: 5, scope: !1558)
!1595 = !DILocation(line: 501, column: 29, scope: !1596)
!1596 = distinct !DILexicalBlock(scope: !1597, file: !27, line: 501, column: 13)
!1597 = distinct !DILexicalBlock(scope: !1586, file: !27, line: 500, column: 46)
!1598 = !DILocation(line: 501, column: 13, scope: !1596)
!1599 = !DILocation(line: 501, column: 34, scope: !1596, atomGroup: 13, atomRank: 2)
!1600 = !DILocation(line: 501, column: 34, scope: !1596, atomGroup: 13, atomRank: 1)
!1601 = !DILocation(line: 506, column: 1, scope: !1558, atomGroup: 18, atomRank: 1)
!1602 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !27, file: !27, line: 493, type: !254, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1603 = distinct !DISubprogram(name: "Port_QuadThree", scope: !27, file: !27, line: 509, type: !254, scopeLine: 509, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1604, keyInstructions: true)
!1604 = !{!1605, !1607}
!1605 = !DILocalVariable(name: "n", scope: !1606, file: !27, line: 510, type: !9)
!1606 = distinct !DILexicalBlock(scope: !1603, file: !27, line: 510, column: 5)
!1607 = !DILocalVariable(name: "k", scope: !1603, file: !27, line: 511, type: !28)
!1608 = !DILocation(line: 510, column: 45, scope: !1606, atomGroup: 1, atomRank: 2)
!1609 = !DILocation(line: 0, scope: !1606)
!1610 = !DILocation(line: 510, column: 70, scope: !1611, atomGroup: 2, atomRank: 2)
!1611 = distinct !DILexicalBlock(scope: !1606, file: !27, line: 510, column: 69)
!1612 = !DILocation(line: 510, column: 70, scope: !1611, atomGroup: 2, atomRank: 1)
!1613 = !DILocation(line: 513, column: 10, scope: !1614)
!1614 = distinct !DILexicalBlock(scope: !1603, file: !27, line: 513, column: 9)
!1615 = !DILocation(line: 513, column: 10, scope: !1614, atomGroup: 4, atomRank: 2)
!1616 = !DILocation(line: 513, column: 9, scope: !1614, atomGroup: 4, atomRank: 1)
!1617 = !DILocation(line: 0, scope: !1603)
!1618 = !DILocation(line: 516, column: 21, scope: !1619)
!1619 = distinct !DILexicalBlock(scope: !1603, file: !27, line: 516, column: 5)
!1620 = !DILocation(line: 516, column: 19, scope: !1619, atomGroup: 303, atomRank: 1)
!1621 = !DILocation(line: 516, column: 5, scope: !1603, atomGroup: 304, atomRank: 1)
!1622 = !DILocation(line: 0, scope: !293, inlinedAt: !1623)
!1623 = distinct !DILocation(line: 517, column: 13, scope: !1624)
!1624 = distinct !DILexicalBlock(scope: !1625, file: !27, line: 517, column: 13)
!1625 = distinct !DILexicalBlock(scope: !1619, file: !27, line: 516, column: 46)
!1626 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1623)
!1627 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1623, atomGroup: 306, atomRank: 2)
!1628 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !1623, atomGroup: 306, atomRank: 1)
!1629 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !1623, atomGroup: 307, atomRank: 3)
!1630 = !DILocation(line: 517, column: 33, scope: !1624, atomGroup: 316, atomRank: 1)
!1631 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1623)
!1632 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1623, atomGroup: 310, atomRank: 2)
!1633 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !1623, atomGroup: 310, atomRank: 1)
!1634 = !DILocation(line: 180, column: 51, scope: !305, inlinedAt: !1623)
!1635 = !DILocation(line: 180, column: 48, scope: !305, inlinedAt: !1623)
!1636 = !DILocation(line: 517, column: 33, scope: !1624, atomGroup: 311, atomRank: 1)
!1637 = !DILocation(line: 517, column: 36, scope: !1624)
!1638 = !DILocation(line: 517, column: 52, scope: !1624)
!1639 = !DILocation(line: 517, column: 56, scope: !1624, atomGroup: 312, atomRank: 2)
!1640 = !DILocation(line: 517, column: 33, scope: !1624, atomGroup: 312, atomRank: 1)
!1641 = !DILocation(line: 516, column: 19, scope: !1619, atomGroup: 314, atomRank: 1)
!1642 = !DILocation(line: 516, column: 5, scope: !1603, atomGroup: 315, atomRank: 1)
!1643 = !DILocation(line: 517, column: 33, scope: !1624, atomGroup: 317, atomRank: 1)
!1644 = !DILocation(line: 177, column: 14, scope: !299, inlinedAt: !1623, atomGroup: 1, atomRank: 2)
!1645 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !1623, atomGroup: 1, atomRank: 1)
!1646 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1623, atomGroup: 2, atomRank: 2)
!1647 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !1623, atomGroup: 2, atomRank: 1)
!1648 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !1623, atomGroup: 3, atomRank: 3)
!1649 = !DILocation(line: 517, column: 33, scope: !1624, atomGroup: 318, atomRank: 1)
!1650 = !DILocation(line: 182, column: 26, scope: !293, inlinedAt: !1623)
!1651 = !DILocation(line: 182, column: 24, scope: !293, inlinedAt: !1623, atomGroup: 11, atomRank: 2)
!1652 = !DILocation(line: 182, column: 45, scope: !293, inlinedAt: !1623, atomGroup: 11, atomRank: 1)
!1653 = !DILocation(line: 182, column: 48, scope: !293, inlinedAt: !1623)
!1654 = !DILocation(line: 182, column: 69, scope: !293, inlinedAt: !1623)
!1655 = !DILocation(line: 517, column: 33, scope: !1624, atomGroup: 9, atomRank: 1)
!1656 = !DILocation(line: 517, column: 56, scope: !1624, atomGroup: 10, atomRank: 2)
!1657 = !DILocation(line: 517, column: 33, scope: !1624, atomGroup: 10, atomRank: 1)
!1658 = !DILocation(line: 516, column: 42, scope: !1619, atomGroup: 12, atomRank: 2)
!1659 = !DILocation(line: 516, column: 19, scope: !1619, atomGroup: 7, atomRank: 1)
!1660 = !DILocation(line: 516, column: 5, scope: !1603, atomGroup: 8, atomRank: 1)
!1661 = distinct !{!1661, !1662, !1663, !332}
!1662 = !DILocation(line: 516, column: 5, scope: !1603)
!1663 = !DILocation(line: 520, column: 5, scope: !1603)
!1664 = !DILocation(line: 522, column: 1, scope: !1603, atomGroup: 15, atomRank: 1)
!1665 = distinct !DISubprogram(name: "Port_SpectateOf", scope: !27, file: !27, line: 551, type: !106, scopeLine: 551, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1666, keyInstructions: true)
!1666 = !{!1667, !1668}
!1667 = !DILocalVariable(name: "i", arg: 1, scope: !1665, file: !27, line: 551, type: !28)
!1668 = !DILocalVariable(name: "p", scope: !1665, file: !27, line: 552, type: !28)
!1669 = !DILocation(line: 0, scope: !1665)
!1670 = !DILocation(line: 554, column: 24, scope: !1671, atomGroup: 319, atomRank: 1)
!1671 = distinct !DILexicalBlock(scope: !1665, file: !27, line: 554, column: 5)
!1672 = !DILocation(line: 554, column: 31, scope: !1671)
!1673 = !DILocation(line: 554, column: 29, scope: !1671, atomGroup: 515, atomRank: 2)
!1674 = !DILocation(line: 554, column: 50, scope: !1671, atomGroup: 515, atomRank: 1)
!1675 = !DILocation(line: 554, column: 62, scope: !1671, atomGroup: 7, atomRank: 2)
!1676 = !DILocation(line: 554, column: 29, scope: !1671, atomGroup: 3, atomRank: 2)
!1677 = !DILocation(line: 554, column: 50, scope: !1671, atomGroup: 3, atomRank: 1)
!1678 = !DILocation(line: 555, column: 13, scope: !1679)
!1679 = distinct !DILexicalBlock(scope: !1680, file: !27, line: 555, column: 13)
!1680 = distinct !DILexicalBlock(scope: !1671, file: !27, line: 554, column: 66)
!1681 = !DILocation(line: 555, column: 27, scope: !1679, atomGroup: 5, atomRank: 2)
!1682 = !DILocation(line: 555, column: 27, scope: !1679, atomGroup: 5, atomRank: 1)
!1683 = !DILocation(line: 560, column: 1, scope: !1665, atomGroup: 10, atomRank: 1)
!1684 = distinct !DISubprogram(name: "Port_UpdateTarget", scope: !27, file: !27, line: 562, type: !258, scopeLine: 562, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1685, keyInstructions: true)
!1685 = !{!1686, !1687, !1688, !1689, !1692, !1693, !1694, !1695, !1696, !1697, !1700, !1702, !1703}
!1686 = !DILocalVariable(name: "count", scope: !1684, file: !27, line: 563, type: !28)
!1687 = !DILocalVariable(name: "i", scope: !1684, file: !27, line: 564, type: !28)
!1688 = !DILocalVariable(name: "k", scope: !1684, file: !27, line: 564, type: !28)
!1689 = !DILocalVariable(name: "me", scope: !1690, file: !27, line: 573, type: !348)
!1690 = distinct !DILexicalBlock(scope: !1691, file: !27, line: 572, column: 43)
!1691 = distinct !DILexicalBlock(scope: !1684, file: !27, line: 572, column: 5)
!1692 = !DILocalVariable(name: "cur", scope: !1690, file: !27, line: 574, type: !28)
!1693 = !DILocalVariable(name: "best", scope: !1690, file: !27, line: 575, type: !28)
!1694 = !DILocalVariable(name: "bestDist", scope: !1690, file: !27, line: 576, type: !1080)
!1695 = !DILocalVariable(name: "curDist", scope: !1690, file: !27, line: 576, type: !1080)
!1696 = !DILocalVariable(name: "d", scope: !1690, file: !27, line: 577, type: !15)
!1697 = !DILocalVariable(name: "dist", scope: !1698, file: !27, line: 621, type: !1080)
!1698 = distinct !DILexicalBlock(scope: !1699, file: !27, line: 620, column: 37)
!1699 = distinct !DILexicalBlock(scope: !1690, file: !27, line: 620, column: 9)
!1700 = !DILocalVariable(name: "__r2l18", scope: !1701, file: !27, line: 626, type: !989)
!1701 = distinct !DILexicalBlock(scope: !1698, file: !27, line: 626, column: 14)
!1702 = !DILocalVariable(name: "__r2l19", scope: !1701, file: !27, line: 626, type: !989)
!1703 = !DILocalVariable(name: "__r2l20", scope: !1701, file: !27, line: 626, type: !989)
!1704 = distinct !DIAssignID()
!1705 = !DILocalVariable(name: "cx", scope: !1706, file: !27, line: 208, type: !28)
!1706 = distinct !DISubprogram(name: "Port_NextOnScreen", scope: !27, file: !27, line: 207, type: !127, scopeLine: 207, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1707, keyInstructions: true)
!1707 = !{!1708, !1709, !1710, !1711, !1712, !1713, !1705, !1714, !1715, !1716, !1717, !1718, !1719, !1720, !1721, !1722, !1726, !1727, !1731}
!1708 = !DILocalVariable(name: "i", arg: 1, scope: !1706, file: !27, line: 207, type: !28)
!1709 = !DILocalVariable(name: "dir", arg: 2, scope: !1706, file: !27, line: 207, type: !28)
!1710 = !DILocalVariable(name: "count", scope: !1706, file: !27, line: 208, type: !28)
!1711 = !DILocalVariable(name: "k", scope: !1706, file: !27, line: 208, type: !28)
!1712 = !DILocalVariable(name: "best", scope: !1706, file: !27, line: 208, type: !28)
!1713 = !DILocalVariable(name: "wrap", scope: !1706, file: !27, line: 208, type: !28)
!1714 = !DILocalVariable(name: "cy", scope: !1706, file: !27, line: 208, type: !28)
!1715 = !DILocalVariable(name: "x", scope: !1706, file: !27, line: 208, type: !28)
!1716 = !DILocalVariable(name: "y", scope: !1706, file: !27, line: 208, type: !28)
!1717 = !DILocalVariable(name: "cur", scope: !1706, file: !27, line: 209, type: !28)
!1718 = !DILocalVariable(name: "bestD", scope: !1706, file: !27, line: 210, type: !28)
!1719 = !DILocalVariable(name: "wrapD", scope: !1706, file: !27, line: 210, type: !28)
!1720 = !DILocalVariable(name: "d", scope: !1706, file: !27, line: 210, type: !28)
!1721 = !DILocalVariable(name: "pos", scope: !1706, file: !27, line: 211, type: !15)
!1722 = !DILocalVariable(name: "__r2l3", scope: !1723, file: !27, line: 214, type: !989)
!1723 = distinct !DILexicalBlock(scope: !1724, file: !27, line: 214, column: 10)
!1724 = distinct !DILexicalBlock(scope: !1725, file: !27, line: 213, column: 32)
!1725 = distinct !DILexicalBlock(scope: !1706, file: !27, line: 213, column: 9)
!1726 = !DILocalVariable(name: "__r2l4", scope: !1723, file: !27, line: 214, type: !654)
!1727 = !DILocalVariable(name: "__r2l5", scope: !1728, file: !27, line: 223, type: !989)
!1728 = distinct !DILexicalBlock(scope: !1729, file: !27, line: 223, column: 10)
!1729 = distinct !DILexicalBlock(scope: !1730, file: !27, line: 219, column: 33)
!1730 = distinct !DILexicalBlock(scope: !1706, file: !27, line: 219, column: 5)
!1731 = !DILocalVariable(name: "__r2l6", scope: !1728, file: !27, line: 223, type: !654)
!1732 = !DILocation(line: 0, scope: !1706, inlinedAt: !1733)
!1733 = distinct !DILocation(line: 249, column: 13, scope: !1734, inlinedAt: !1764)
!1734 = distinct !DILexicalBlock(scope: !1735, file: !27, line: 248, column: 19)
!1735 = distinct !DILexicalBlock(scope: !1736, file: !27, line: 248, column: 9)
!1736 = distinct !DISubprogram(name: "Port_TargetChoose", scope: !27, file: !27, line: 239, type: !77, scopeLine: 239, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1737, keyInstructions: true)
!1737 = !{!1738, !1739, !1740, !1741, !1742, !1743, !1744, !1745, !1749, !1750, !1753, !1754, !1755, !1756, !1757, !1758, !1762, !1763}
!1738 = !DILocalVariable(name: "i", arg: 1, scope: !1736, file: !27, line: 239, type: !28)
!1739 = !DILocalVariable(name: "me", scope: !1736, file: !27, line: 240, type: !348)
!1740 = !DILocalVariable(name: "dir", scope: !1736, file: !27, line: 241, type: !28)
!1741 = !DILocalVariable(name: "n", scope: !1736, file: !27, line: 241, type: !28)
!1742 = !DILocalVariable(name: "x", scope: !1736, file: !27, line: 241, type: !28)
!1743 = !DILocalVariable(name: "y", scope: !1736, file: !27, line: 241, type: !28)
!1744 = !DILocalVariable(name: "pos", scope: !1736, file: !27, line: 242, type: !15)
!1745 = !DILocalVariable(name: "__r2l7", scope: !1746, file: !27, line: 254, type: !989)
!1746 = distinct !DILexicalBlock(scope: !1747, file: !27, line: 254, column: 14)
!1747 = distinct !DILexicalBlock(scope: !1748, file: !27, line: 250, column: 21)
!1748 = distinct !DILexicalBlock(scope: !1734, file: !27, line: 250, column: 13)
!1749 = !DILocalVariable(name: "__r2l8", scope: !1746, file: !27, line: 254, type: !654)
!1750 = !DILocalVariable(name: "count", scope: !1751, file: !27, line: 267, type: !28)
!1751 = distinct !DILexicalBlock(scope: !1752, file: !27, line: 266, column: 28)
!1752 = distinct !DILexicalBlock(scope: !1736, file: !27, line: 266, column: 9)
!1753 = !DILocalVariable(name: "k", scope: !1751, file: !27, line: 267, type: !28)
!1754 = !DILocalVariable(name: "best", scope: !1751, file: !27, line: 267, type: !28)
!1755 = !DILocalVariable(name: "bestDist", scope: !1751, file: !27, line: 268, type: !1080)
!1756 = !DILocalVariable(name: "dist", scope: !1751, file: !27, line: 268, type: !1080)
!1757 = !DILocalVariable(name: "d", scope: !1751, file: !27, line: 269, type: !15)
!1758 = !DILocalVariable(name: "__r2l9", scope: !1759, file: !27, line: 275, type: !989)
!1759 = distinct !DILexicalBlock(scope: !1760, file: !27, line: 275, column: 14)
!1760 = distinct !DILexicalBlock(scope: !1761, file: !27, line: 271, column: 37)
!1761 = distinct !DILexicalBlock(scope: !1751, file: !27, line: 271, column: 9)
!1762 = !DILocalVariable(name: "__r2l10", scope: !1759, file: !27, line: 275, type: !989)
!1763 = !DILocalVariable(name: "__r2l11", scope: !1759, file: !27, line: 275, type: !989)
!1764 = distinct !DILocation(line: 582, column: 9, scope: !1690)
!1765 = distinct !DIAssignID()
!1766 = distinct !DIAssignID()
!1767 = distinct !DIAssignID()
!1768 = distinct !DIAssignID()
!1769 = distinct !DIAssignID()
!1770 = !DILocation(line: 0, scope: !1736, inlinedAt: !1764)
!1771 = distinct !DIAssignID()
!1772 = distinct !DIAssignID()
!1773 = distinct !DIAssignID()
!1774 = distinct !DIAssignID()
!1775 = !DILocation(line: 0, scope: !1690)
!1776 = !DILocation(line: 563, column: 17, scope: !1684, atomGroup: 1, atomRank: 2)
!1777 = !DILocation(line: 0, scope: !1684)
!1778 = !DILocalVariable(name: "p", scope: !1779, file: !27, line: 404, type: !28)
!1779 = distinct !DISubprogram(name: "Port_UpdateSpectate", scope: !27, file: !27, line: 402, type: !258, scopeLine: 402, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1780, keyInstructions: true)
!1780 = !{!1778, !1781, !1784, !1787, !1788, !1791}
!1781 = !DILocalVariable(name: "was", scope: !1782, file: !27, line: 407, type: !28)
!1782 = distinct !DILexicalBlock(scope: !1783, file: !27, line: 406, column: 56)
!1783 = distinct !DILexicalBlock(scope: !1779, file: !27, line: 406, column: 5)
!1784 = !DILocalVariable(name: "pad", scope: !1785, file: !27, line: 425, type: !28)
!1785 = distinct !DILexicalBlock(scope: !1786, file: !27, line: 424, column: 16)
!1786 = distinct !DILexicalBlock(scope: !1782, file: !27, line: 419, column: 13)
!1787 = !DILocalVariable(name: "t", scope: !1785, file: !27, line: 426, type: !9)
!1788 = !DILocalVariable(name: "seconds", scope: !1789, file: !27, line: 429, type: !9)
!1789 = distinct !DILexicalBlock(scope: !1790, file: !27, line: 428, column: 102)
!1790 = distinct !DILexicalBlock(scope: !1785, file: !27, line: 428, column: 16)
!1791 = !DILocalVariable(name: "q", scope: !1792, file: !27, line: 431, type: !9)
!1792 = distinct !DILexicalBlock(scope: !1789, file: !27, line: 431, column: 14)
!1793 = !DILocation(line: 0, scope: !1779, inlinedAt: !1794)
!1794 = distinct !DILocation(line: 566, column: 5, scope: !1684)
!1795 = !DILocation(line: 406, column: 21, scope: !1783, inlinedAt: !1794)
!1796 = !DILocation(line: 406, column: 19, scope: !1783, inlinedAt: !1794, atomGroup: 339, atomRank: 2)
!1797 = !DILocation(line: 406, column: 5, scope: !1779, inlinedAt: !1794, atomGroup: 340, atomRank: 1)
!1798 = !DILocation(line: 407, column: 19, scope: !1782, inlinedAt: !1794)
!1799 = !DILocation(line: 407, column: 19, scope: !1782, inlinedAt: !1794, atomGroup: 4, atomRank: 2)
!1800 = !DILocation(line: 0, scope: !1782, inlinedAt: !1794)
!1801 = !DILocation(line: 408, column: 12, scope: !1802, inlinedAt: !1794)
!1802 = distinct !DILexicalBlock(scope: !1782, file: !27, line: 408, column: 12)
!1803 = !DILocation(line: 408, column: 29, scope: !1802, inlinedAt: !1794, atomGroup: 5, atomRank: 2)
!1804 = !DILocation(line: 408, column: 29, scope: !1802, inlinedAt: !1794, atomGroup: 5, atomRank: 1)
!1805 = !DILocation(line: 408, column: 49, scope: !1802, inlinedAt: !1794, atomGroup: 6, atomRank: 2)
!1806 = !DILocation(line: 408, column: 49, scope: !1802, inlinedAt: !1794, atomGroup: 6, atomRank: 1)
!1807 = !DILocation(line: 408, column: 32, scope: !1802, inlinedAt: !1794)
!1808 = !DILocation(line: 409, column: 13, scope: !1809, inlinedAt: !1794)
!1809 = distinct !DILexicalBlock(scope: !1782, file: !27, line: 409, column: 12)
!1810 = !DILocation(line: 409, column: 13, scope: !1809, inlinedAt: !1794, atomGroup: 7, atomRank: 2)
!1811 = !DILocation(line: 409, column: 12, scope: !1809, inlinedAt: !1794, atomGroup: 7, atomRank: 1)
!1812 = !DILocation(line: 409, column: 70, scope: !1813, inlinedAt: !1794, atomGroup: 8, atomRank: 1)
!1813 = distinct !DILexicalBlock(scope: !1809, file: !27, line: 409, column: 56)
!1814 = !DILocation(line: 409, column: 74, scope: !1813, inlinedAt: !1794)
!1815 = !DILocation(line: 409, column: 91, scope: !1813, inlinedAt: !1794, atomGroup: 9, atomRank: 1)
!1816 = !DILocation(line: 409, column: 94, scope: !1813, inlinedAt: !1794, atomGroup: 10, atomRank: 1)
!1817 = !DILocation(line: 410, column: 13, scope: !1818, inlinedAt: !1794)
!1818 = distinct !DILexicalBlock(scope: !1782, file: !27, line: 410, column: 13)
!1819 = !DILocation(line: 410, column: 32, scope: !1818, inlinedAt: !1794, atomGroup: 11, atomRank: 2)
!1820 = !DILocation(line: 410, column: 36, scope: !1818, inlinedAt: !1794, atomGroup: 11, atomRank: 1)
!1821 = !DILocation(line: 0, scope: !293, inlinedAt: !1822)
!1822 = distinct !DILocation(line: 410, column: 40, scope: !1818, inlinedAt: !1794)
!1823 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1822)
!1824 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !1822, atomGroup: 2, atomRank: 2)
!1825 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !1822, atomGroup: 2, atomRank: 1)
!1826 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !1822, atomGroup: 3, atomRank: 3)
!1827 = !DILocation(line: 410, column: 60, scope: !1818, inlinedAt: !1794, atomGroup: 416, atomRank: 1)
!1828 = !DILocation(line: 410, column: 79, scope: !1818, inlinedAt: !1794)
!1829 = !DILocation(line: 179, column: 16, scope: !306, inlinedAt: !1822, atomGroup: 4, atomRank: 1)
!1830 = !DILocation(line: 179, column: 11, scope: !306, inlinedAt: !1822, atomGroup: 4, atomRank: 2)
!1831 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1822)
!1832 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !1822, atomGroup: 7, atomRank: 2)
!1833 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !1822, atomGroup: 7, atomRank: 1)
!1834 = !DILocation(line: 180, column: 51, scope: !305, inlinedAt: !1822)
!1835 = !DILocation(line: 180, column: 48, scope: !305, inlinedAt: !1822)
!1836 = !DILocation(line: 410, column: 60, scope: !1818, inlinedAt: !1794, atomGroup: 418, atomRank: 1)
!1837 = !DILocation(line: 182, column: 26, scope: !293, inlinedAt: !1822)
!1838 = !DILocation(line: 182, column: 24, scope: !293, inlinedAt: !1822, atomGroup: 11, atomRank: 2)
!1839 = !DILocation(line: 182, column: 45, scope: !293, inlinedAt: !1822, atomGroup: 11, atomRank: 1)
!1840 = !DILocation(line: 182, column: 48, scope: !293, inlinedAt: !1822)
!1841 = !DILocation(line: 182, column: 69, scope: !293, inlinedAt: !1822)
!1842 = !DILocation(line: 410, column: 60, scope: !1818, inlinedAt: !1794, atomGroup: 417, atomRank: 1)
!1843 = !DILocation(line: 410, column: 60, scope: !1818, inlinedAt: !1794, atomGroup: 12, atomRank: 1)
!1844 = !DILocation(line: 410, column: 64, scope: !1818, inlinedAt: !1794)
!1845 = !DILocation(line: 410, column: 64, scope: !1818, inlinedAt: !1794, atomGroup: 13, atomRank: 2)
!1846 = !DILocation(line: 410, column: 60, scope: !1818, inlinedAt: !1794, atomGroup: 13, atomRank: 1)
!1847 = !DILocation(line: 411, column: 27, scope: !1848, inlinedAt: !1794, atomGroup: 14, atomRank: 1)
!1848 = distinct !DILexicalBlock(scope: !1818, file: !27, line: 410, column: 96)
!1849 = !DILocation(line: 412, column: 13, scope: !1848, inlinedAt: !1794)
!1850 = !DILocation(line: 412, column: 31, scope: !1848, inlinedAt: !1794, atomGroup: 15, atomRank: 1)
!1851 = !DILocation(line: 413, column: 13, scope: !1848, inlinedAt: !1794, atomGroup: 16, atomRank: 1)
!1852 = !DILocation(line: 415, column: 13, scope: !1853, inlinedAt: !1794)
!1853 = distinct !DILexicalBlock(scope: !1782, file: !27, line: 415, column: 13)
!1854 = !DILocation(line: 415, column: 31, scope: !1853, inlinedAt: !1794, atomGroup: 17, atomRank: 2)
!1855 = !DILocation(line: 415, column: 31, scope: !1853, inlinedAt: !1794, atomGroup: 17, atomRank: 1)
!1856 = !DILocation(line: 416, column: 30, scope: !1857, inlinedAt: !1794, atomGroup: 18, atomRank: 2)
!1857 = distinct !DILexicalBlock(scope: !1853, file: !27, line: 415, column: 37)
!1858 = !DILocation(line: 416, column: 30, scope: !1857, inlinedAt: !1794, atomGroup: 18, atomRank: 1)
!1859 = !DILocation(line: 417, column: 13, scope: !1857, inlinedAt: !1794, atomGroup: 19, atomRank: 1)
!1860 = !DILocation(line: 419, column: 13, scope: !1786, inlinedAt: !1794)
!1861 = !DILocation(line: 419, column: 27, scope: !1786, inlinedAt: !1794, atomGroup: 20, atomRank: 2)
!1862 = !DILocalVariable(name: "p", arg: 1, scope: !1863, file: !27, line: 355, type: !28)
!1863 = distinct !DISubprogram(name: "Port_WatchOk", scope: !27, file: !27, line: 355, type: !127, scopeLine: 355, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1864, keyInstructions: true)
!1864 = !{!1862, !1865}
!1865 = !DILocalVariable(name: "k", arg: 2, scope: !1863, file: !27, line: 355, type: !28)
!1866 = !DILocation(line: 0, scope: !1863, inlinedAt: !1867)
!1867 = distinct !DILocation(line: 419, column: 35, scope: !1786, inlinedAt: !1794)
!1868 = !DILocation(line: 419, column: 31, scope: !1786, inlinedAt: !1794, atomGroup: 20, atomRank: 1)
!1869 = !DILocation(line: 356, column: 36, scope: !1863, inlinedAt: !1867)
!1870 = !DILocation(line: 356, column: 29, scope: !1863, inlinedAt: !1867, atomGroup: 3, atomRank: 2)
!1871 = !DILocation(line: 356, column: 55, scope: !1863, inlinedAt: !1867, atomGroup: 3, atomRank: 1)
!1872 = !DILocation(line: 356, column: 74, scope: !1863, inlinedAt: !1867)
!1873 = !DILocation(line: 356, column: 59, scope: !1863, inlinedAt: !1867)
!1874 = !DILocation(line: 356, column: 58, scope: !1863, inlinedAt: !1867)
!1875 = !DILocation(line: 419, column: 31, scope: !1786, inlinedAt: !1794, atomGroup: 21, atomRank: 1)
!1876 = !DILocation(line: 420, column: 47, scope: !1877, inlinedAt: !1794)
!1877 = distinct !DILexicalBlock(scope: !1786, file: !27, line: 419, column: 67)
!1878 = !DILocation(line: 420, column: 29, scope: !1877, inlinedAt: !1794, atomGroup: 22, atomRank: 2)
!1879 = !DILocation(line: 420, column: 27, scope: !1877, inlinedAt: !1794, atomGroup: 22, atomRank: 1)
!1880 = !DILocation(line: 421, column: 31, scope: !1881, inlinedAt: !1794, atomGroup: 23, atomRank: 2)
!1881 = distinct !DILexicalBlock(scope: !1877, file: !27, line: 421, column: 17)
!1882 = !DILocation(line: 421, column: 31, scope: !1881, inlinedAt: !1794, atomGroup: 23, atomRank: 1)
!1883 = !DILocation(line: 422, column: 56, scope: !1884, inlinedAt: !1794)
!1884 = distinct !DILexicalBlock(scope: !1881, file: !27, line: 421, column: 39)
!1885 = !DILocation(line: 422, column: 52, scope: !1884, inlinedAt: !1794)
!1886 = !DILocation(line: 422, column: 17, scope: !1884, inlinedAt: !1794)
!1887 = !DILocation(line: 423, column: 13, scope: !1884, inlinedAt: !1794)
!1888 = !DILocation(line: 425, column: 23, scope: !1785, inlinedAt: !1794)
!1889 = !DILocation(line: 425, column: 39, scope: !1785, inlinedAt: !1794)
!1890 = !DILocation(line: 425, column: 39, scope: !1785, inlinedAt: !1794, atomGroup: 24, atomRank: 2)
!1891 = !DILocation(line: 0, scope: !1785, inlinedAt: !1794)
!1892 = !DILocation(line: 426, column: 19, scope: !1785, inlinedAt: !1794, atomGroup: 25, atomRank: 2)
!1893 = !DILocation(line: 427, column: 52, scope: !1894, inlinedAt: !1794, atomGroup: 26, atomRank: 2)
!1894 = distinct !DILexicalBlock(scope: !1895, file: !27, line: 427, column: 51)
!1895 = distinct !DILexicalBlock(scope: !1785, file: !27, line: 427, column: 13)
!1896 = !DILocation(line: 427, column: 55, scope: !1894, inlinedAt: !1794, atomGroup: 26, atomRank: 1)
!1897 = !DILocation(line: 437, column: 30, scope: !1898, inlinedAt: !1794, atomGroup: 336, atomRank: 1)
!1898 = distinct !DILexicalBlock(scope: !1785, file: !27, line: 437, column: 17)
!1899 = !DILocation(line: 427, column: 57, scope: !1894, inlinedAt: !1794)
!1900 = !DILocation(line: 427, column: 57, scope: !1894, inlinedAt: !1794, atomGroup: 27, atomRank: 2)
!1901 = !DILocation(line: 427, column: 55, scope: !1894, inlinedAt: !1794, atomGroup: 27, atomRank: 1)
!1902 = !DILocation(line: 427, column: 77, scope: !1903, inlinedAt: !1794)
!1903 = distinct !DILexicalBlock(scope: !1894, file: !27, line: 427, column: 76)
!1904 = !DILocation(line: 427, column: 102, scope: !1903, inlinedAt: !1794, atomGroup: 28, atomRank: 1)
!1905 = !DILocation(line: 428, column: 20, scope: !1790, inlinedAt: !1794, atomGroup: 29, atomRank: 1)
!1906 = !DILocation(line: 428, column: 35, scope: !1790, inlinedAt: !1794)
!1907 = !DILocation(line: 428, column: 50, scope: !1790, inlinedAt: !1794)
!1908 = !DILocation(line: 428, column: 54, scope: !1790, inlinedAt: !1794)
!1909 = !DILocation(line: 428, column: 54, scope: !1790, inlinedAt: !1794, atomGroup: 31, atomRank: 2)
!1910 = !DILocation(line: 428, column: 66, scope: !1790, inlinedAt: !1794, atomGroup: 31, atomRank: 1)
!1911 = !DILocation(line: 428, column: 69, scope: !1790, inlinedAt: !1794)
!1912 = !DILocation(line: 428, column: 89, scope: !1790, inlinedAt: !1794)
!1913 = !DILocation(line: 428, column: 89, scope: !1790, inlinedAt: !1794, atomGroup: 32, atomRank: 2)
!1914 = !DILocation(line: 428, column: 66, scope: !1790, inlinedAt: !1794, atomGroup: 32, atomRank: 1)
!1915 = !DILocation(line: 429, column: 26, scope: !1789, inlinedAt: !1794, atomGroup: 33, atomRank: 2)
!1916 = !DILocation(line: 0, scope: !1789, inlinedAt: !1794)
!1917 = !DILocation(line: 430, column: 30, scope: !1789, inlinedAt: !1794, atomGroup: 38, atomRank: 1)
!1918 = !DILocation(line: 430, column: 53, scope: !1789, inlinedAt: !1794, atomGroup: 39, atomRank: 2)
!1919 = !DILocation(line: 430, column: 33, scope: !1789, inlinedAt: !1794)
!1920 = !DILocation(line: 430, column: 49, scope: !1789, inlinedAt: !1794, atomGroup: 39, atomRank: 1)
!1921 = !DILocation(line: 0, scope: !1792, inlinedAt: !1794)
!1922 = !DILocation(line: 431, column: 41, scope: !1923, inlinedAt: !1794)
!1923 = distinct !DILexicalBlock(scope: !1924, file: !27, line: 431, column: 41)
!1924 = distinct !DILexicalBlock(scope: !1792, file: !27, line: 431, column: 21)
!1925 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 43, atomRank: 2)
!1926 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 43, atomRank: 1)
!1927 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 44, atomRank: 1)
!1928 = !DILocation(line: 431, column: 64, scope: !1923, inlinedAt: !1794)
!1929 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 341, atomRank: 2)
!1930 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 341, atomRank: 1)
!1931 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 342, atomRank: 1)
!1932 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 346, atomRank: 2)
!1933 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 346, atomRank: 1)
!1934 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 347, atomRank: 1)
!1935 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 351, atomRank: 2)
!1936 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 351, atomRank: 1)
!1937 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 352, atomRank: 1)
!1938 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 356, atomRank: 2)
!1939 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 356, atomRank: 1)
!1940 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 357, atomRank: 1)
!1941 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 361, atomRank: 2)
!1942 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 361, atomRank: 1)
!1943 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 362, atomRank: 1)
!1944 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 366, atomRank: 2)
!1945 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 366, atomRank: 1)
!1946 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 367, atomRank: 1)
!1947 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 371, atomRank: 2)
!1948 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 371, atomRank: 1)
!1949 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 372, atomRank: 1)
!1950 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 376, atomRank: 2)
!1951 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 376, atomRank: 1)
!1952 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 377, atomRank: 1)
!1953 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 381, atomRank: 2)
!1954 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 381, atomRank: 1)
!1955 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 382, atomRank: 1)
!1956 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 386, atomRank: 2)
!1957 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 386, atomRank: 1)
!1958 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 387, atomRank: 1)
!1959 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 391, atomRank: 2)
!1960 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 391, atomRank: 1)
!1961 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 392, atomRank: 1)
!1962 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 396, atomRank: 2)
!1963 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 396, atomRank: 1)
!1964 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 397, atomRank: 1)
!1965 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 401, atomRank: 2)
!1966 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 401, atomRank: 1)
!1967 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 402, atomRank: 1)
!1968 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 406, atomRank: 2)
!1969 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 406, atomRank: 1)
!1970 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 407, atomRank: 1)
!1971 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 411, atomRank: 2)
!1972 = !DILocation(line: 431, column: 58, scope: !1923, inlinedAt: !1794, atomGroup: 411, atomRank: 1)
!1973 = !DILocation(line: 431, column: 81, scope: !1923, inlinedAt: !1794, atomGroup: 412, atomRank: 1)
!1974 = !DILocation(line: 429, column: 84, scope: !1975, inlinedAt: !1794, atomGroup: 34, atomRank: 1)
!1975 = distinct !DILexicalBlock(scope: !1789, file: !27, line: 429, column: 77)
!1976 = !DILocation(line: 429, column: 107, scope: !1977, inlinedAt: !1794, atomGroup: 36, atomRank: 1)
!1977 = distinct !DILexicalBlock(scope: !1789, file: !27, line: 429, column: 100)
!1978 = !DILocation(line: 432, column: 14, scope: !1789, inlinedAt: !1794)
!1979 = !DILocation(line: 432, column: 31, scope: !1789, inlinedAt: !1794, atomGroup: 47, atomRank: 1)
!1980 = !DILocation(line: 432, column: 36, scope: !1789, inlinedAt: !1794)
!1981 = !DILocation(line: 432, column: 53, scope: !1789, inlinedAt: !1794, atomGroup: 48, atomRank: 1)
!1982 = !DILocation(line: 432, column: 56, scope: !1789, inlinedAt: !1794)
!1983 = !DILocation(line: 432, column: 69, scope: !1789, inlinedAt: !1794, atomGroup: 49, atomRank: 1)
!1984 = !DILocation(line: 432, column: 73, scope: !1789, inlinedAt: !1794)
!1985 = !DILocation(line: 432, column: 90, scope: !1789, inlinedAt: !1794, atomGroup: 50, atomRank: 1)
!1986 = !DILocation(line: 432, column: 110, scope: !1789, inlinedAt: !1794, atomGroup: 51, atomRank: 1)
!1987 = !DILocation(line: 432, column: 138, scope: !1789, inlinedAt: !1794, atomGroup: 52, atomRank: 2)
!1988 = !DILocation(line: 432, column: 113, scope: !1789, inlinedAt: !1794)
!1989 = !DILocation(line: 432, column: 130, scope: !1789, inlinedAt: !1794, atomGroup: 52, atomRank: 1)
!1990 = !DILocation(line: 433, column: 33, scope: !1789, inlinedAt: !1794)
!1991 = !DILocation(line: 0, scope: !588, inlinedAt: !1992)
!1992 = distinct !DILocation(line: 433, column: 14, scope: !1789, inlinedAt: !1794)
!1993 = !DILocation(line: 173, column: 44, scope: !588, inlinedAt: !1992)
!1994 = !DILocation(line: 173, column: 43, scope: !588, inlinedAt: !1992, atomGroup: 1, atomRank: 2)
!1995 = !DILocation(line: 173, column: 81, scope: !599, inlinedAt: !1992, atomGroup: 2, atomRank: 2)
!1996 = !DILocation(line: 173, column: 81, scope: !599, inlinedAt: !1992, atomGroup: 2, atomRank: 1)
!1997 = !DILocation(line: 174, column: 5, scope: !602, inlinedAt: !1992)
!1998 = !DILocation(line: 174, column: 5, scope: !602, inlinedAt: !1992, atomGroup: 4, atomRank: 2)
!1999 = !DILocation(line: 174, column: 5, scope: !602, inlinedAt: !1992, atomGroup: 4, atomRank: 1)
!2000 = !DILocation(line: 174, column: 98, scope: !606, inlinedAt: !1992, atomGroup: 5, atomRank: 3)
!2001 = !DILocation(line: 174, column: 98, scope: !606, inlinedAt: !1992, atomGroup: 5, atomRank: 2)
!2002 = !DILocation(line: 174, column: 23, scope: !606, inlinedAt: !1992)
!2003 = !DILocation(line: 174, column: 81, scope: !606, inlinedAt: !1992, atomGroup: 5, atomRank: 1)
!2004 = !DILocation(line: 174, column: 121, scope: !611, inlinedAt: !1992, atomGroup: 6, atomRank: 2)
!2005 = !DILocation(line: 174, column: 121, scope: !611, inlinedAt: !1992, atomGroup: 6, atomRank: 1)
!2006 = !DILocation(line: 174, column: 195, scope: !611, inlinedAt: !1992, atomGroup: 7, atomRank: 2)
!2007 = !DILocation(line: 174, column: 125, scope: !611, inlinedAt: !1992)
!2008 = !DILocation(line: 174, column: 178, scope: !611, inlinedAt: !1992, atomGroup: 7, atomRank: 1)
!2009 = !DILocation(line: 433, column: 68, scope: !1789, inlinedAt: !1794)
!2010 = !DILocation(line: 0, scope: !588, inlinedAt: !2011)
!2011 = distinct !DILocation(line: 433, column: 49, scope: !1789, inlinedAt: !1794)
!2012 = !DILocation(line: 173, column: 44, scope: !588, inlinedAt: !2011)
!2013 = !DILocation(line: 173, column: 43, scope: !588, inlinedAt: !2011, atomGroup: 1, atomRank: 2)
!2014 = !DILocation(line: 173, column: 81, scope: !599, inlinedAt: !2011, atomGroup: 2, atomRank: 2)
!2015 = !DILocation(line: 173, column: 81, scope: !599, inlinedAt: !2011, atomGroup: 2, atomRank: 1)
!2016 = !DILocation(line: 174, column: 5, scope: !602, inlinedAt: !2011)
!2017 = !DILocation(line: 174, column: 5, scope: !602, inlinedAt: !2011, atomGroup: 4, atomRank: 2)
!2018 = !DILocation(line: 174, column: 5, scope: !602, inlinedAt: !2011, atomGroup: 4, atomRank: 1)
!2019 = !DILocation(line: 174, column: 98, scope: !606, inlinedAt: !2011, atomGroup: 5, atomRank: 3)
!2020 = !DILocation(line: 174, column: 98, scope: !606, inlinedAt: !2011, atomGroup: 5, atomRank: 2)
!2021 = !DILocation(line: 174, column: 23, scope: !606, inlinedAt: !2011)
!2022 = !DILocation(line: 174, column: 81, scope: !606, inlinedAt: !2011, atomGroup: 5, atomRank: 1)
!2023 = !DILocation(line: 174, column: 121, scope: !611, inlinedAt: !2011, atomGroup: 6, atomRank: 2)
!2024 = !DILocation(line: 174, column: 121, scope: !611, inlinedAt: !2011, atomGroup: 6, atomRank: 1)
!2025 = !DILocation(line: 174, column: 195, scope: !611, inlinedAt: !2011, atomGroup: 7, atomRank: 2)
!2026 = !DILocation(line: 174, column: 125, scope: !611, inlinedAt: !2011)
!2027 = !DILocation(line: 174, column: 178, scope: !611, inlinedAt: !2011, atomGroup: 7, atomRank: 1)
!2028 = !DILocation(line: 434, column: 87, scope: !2029, inlinedAt: !1794)
!2029 = distinct !DILexicalBlock(scope: !1789, file: !27, line: 434, column: 14)
!2030 = !DILocation(line: 434, column: 73, scope: !2029, inlinedAt: !1794)
!2031 = !DILocation(line: 434, column: 121, scope: !2029, inlinedAt: !1794)
!2032 = !DILocation(line: 434, column: 103, scope: !2029, inlinedAt: !1794)
!2033 = !DILocation(line: 435, column: 14, scope: !1789, inlinedAt: !1794)
!2034 = !DILocation(line: 437, column: 34, scope: !1898, inlinedAt: !1794)
!2035 = !DILocation(line: 437, column: 55, scope: !1898, inlinedAt: !1794)
!2036 = !DILocation(line: 437, column: 55, scope: !1898, inlinedAt: !1794, atomGroup: 55, atomRank: 2)
!2037 = !DILocation(line: 437, column: 30, scope: !1898, inlinedAt: !1794, atomGroup: 55, atomRank: 1)
!2038 = !DILocation(line: 438, column: 51, scope: !2039, inlinedAt: !1794)
!2039 = distinct !DILexicalBlock(scope: !1898, file: !27, line: 437, column: 66)
!2040 = !DILocation(line: 438, column: 33, scope: !2039, inlinedAt: !1794, atomGroup: 56, atomRank: 2)
!2041 = !DILocation(line: 438, column: 31, scope: !2039, inlinedAt: !1794, atomGroup: 56, atomRank: 1)
!2042 = !DILocation(line: 439, column: 17, scope: !2039, inlinedAt: !1794)
!2043 = !DILocation(line: 440, column: 13, scope: !2039, inlinedAt: !1794)
!2044 = !DILocation(line: 406, column: 52, scope: !1783, inlinedAt: !1794, atomGroup: 57, atomRank: 2)
!2045 = !DILocation(line: 406, column: 19, scope: !1783, inlinedAt: !1794, atomGroup: 2, atomRank: 2)
!2046 = !DILocation(line: 406, column: 40, scope: !1783, inlinedAt: !1794, atomGroup: 2, atomRank: 1)
!2047 = !DILocation(line: 406, column: 5, scope: !1779, inlinedAt: !1794, atomGroup: 3, atomRank: 1)
!2048 = distinct !{!2048, !2049, !2050}
!2049 = !DILocation(line: 406, column: 5, scope: !1779, inlinedAt: !1794)
!2050 = !DILocation(line: 442, column: 5, scope: !1779, inlinedAt: !1794)
!2051 = !DILocation(line: 567, column: 15, scope: !2052, atomGroup: 2, atomRank: 2)
!2052 = distinct !DILexicalBlock(scope: !1684, file: !27, line: 567, column: 9)
!2053 = !DILocation(line: 567, column: 15, scope: !2052, atomGroup: 2, atomRank: 1)
!2054 = !DILocation(line: 572, column: 5, scope: !1684)
!2055 = !DILocation(line: 572, column: 27, scope: !1691, atomGroup: 7, atomRank: 1)
!2056 = !DILocation(line: 572, column: 5, scope: !1684, atomGroup: 447, atomRank: 1)
!2057 = !DILocation(line: 568, column: 24, scope: !2058, atomGroup: 3, atomRank: 1)
!2058 = distinct !DILexicalBlock(scope: !2052, file: !27, line: 567, column: 20)
!2059 = !DILocation(line: 569, column: 24, scope: !2058, atomGroup: 4, atomRank: 1)
!2060 = !DILocation(line: 570, column: 9, scope: !2058, atomGroup: 5, atomRank: 1)
!2061 = !DILocation(line: 0, scope: !76, inlinedAt: !2062)
!2062 = distinct !DILocation(line: 654, column: 9, scope: !2063)
!2063 = distinct !DILexicalBlock(scope: !2064, file: !27, line: 653, column: 42)
!2064 = distinct !DILexicalBlock(scope: !1684, file: !27, line: 653, column: 5)
!2065 = !DILocation(line: 0, scope: !293, inlinedAt: !2066)
!2066 = distinct !DILocation(line: 308, column: 18, scope: !84, inlinedAt: !2062)
!2067 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !2066)
!2068 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !2066, atomGroup: 2, atomRank: 2)
!2069 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !2066, atomGroup: 2, atomRank: 1)
!2070 = !DILocation(line: 573, column: 42, scope: !1690, atomGroup: 9, atomRank: 3)
!2071 = !DILocation(line: 574, column: 19, scope: !1690)
!2072 = !DILocation(line: 574, column: 19, scope: !1690, atomGroup: 10, atomRank: 2)
!2073 = !DILocation(line: 577, column: 9, scope: !1690)
!2074 = !DILocation(line: 579, column: 17, scope: !2075, atomGroup: 14, atomRank: 2)
!2075 = distinct !DILexicalBlock(scope: !1690, file: !27, line: 579, column: 13)
!2076 = !DILocation(line: 579, column: 26, scope: !2075, atomGroup: 14, atomRank: 1)
!2077 = !DILocation(line: 579, column: 30, scope: !2075)
!2078 = !DILocation(line: 579, column: 30, scope: !2075, atomGroup: 15, atomRank: 2)
!2079 = !DILocation(line: 579, column: 51, scope: !2075, atomGroup: 15, atomRank: 1)
!2080 = !DILocation(line: 579, column: 59, scope: !2075, atomGroup: 16, atomRank: 2)
!2081 = !DILocation(line: 579, column: 64, scope: !2075, atomGroup: 16, atomRank: 1)
!2082 = !DILocation(line: 579, column: 82, scope: !2075)
!2083 = !DILocation(line: 579, column: 67, scope: !2075)
!2084 = !DILocation(line: 579, column: 67, scope: !2075, atomGroup: 17, atomRank: 2)
!2085 = !DILocation(line: 579, column: 51, scope: !2075, atomGroup: 17, atomRank: 1)
!2086 = !DILocation(line: 581, column: 9, scope: !2087)
!2087 = distinct !DILexicalBlock(scope: !2075, file: !27, line: 579, column: 102)
!2088 = !DILocation(line: 0, scope: !1751, inlinedAt: !1764)
!2089 = !DILocation(line: 240, column: 38, scope: !1736, inlinedAt: !1764, atomGroup: 1, atomRank: 3)
!2090 = !DILocation(line: 241, column: 5, scope: !1736, inlinedAt: !1764)
!2091 = !DILocation(line: 241, column: 17, scope: !1736, inlinedAt: !1764, atomGroup: 2, atomRank: 1)
!2092 = distinct !DIAssignID()
!2093 = !DILocation(line: 242, column: 5, scope: !1736, inlinedAt: !1764)
!2094 = !DILocation(line: 0, scope: !293, inlinedAt: !2095)
!2095 = distinct !DILocation(line: 244, column: 10, scope: !2096, inlinedAt: !1764)
!2096 = distinct !DILexicalBlock(scope: !1736, file: !27, line: 244, column: 9)
!2097 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !2095)
!2098 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !2095, atomGroup: 2, atomRank: 2)
!2099 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !2095, atomGroup: 2, atomRank: 1)
!2100 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !2095, atomGroup: 3, atomRank: 3)
!2101 = !DILocation(line: 244, column: 9, scope: !2096, inlinedAt: !1764, atomGroup: 434, atomRank: 1)
!2102 = !DILocation(line: 179, column: 16, scope: !306, inlinedAt: !2095, atomGroup: 4, atomRank: 1)
!2103 = !DILocation(line: 179, column: 11, scope: !306, inlinedAt: !2095, atomGroup: 4, atomRank: 2)
!2104 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !2095)
!2105 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !2095, atomGroup: 7, atomRank: 2)
!2106 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !2095, atomGroup: 7, atomRank: 1)
!2107 = !DILocation(line: 180, column: 51, scope: !305, inlinedAt: !2095)
!2108 = !DILocation(line: 180, column: 48, scope: !305, inlinedAt: !2095)
!2109 = !DILocation(line: 244, column: 9, scope: !2096, inlinedAt: !1764, atomGroup: 436, atomRank: 1)
!2110 = !DILocation(line: 182, column: 26, scope: !293, inlinedAt: !2095)
!2111 = !DILocation(line: 182, column: 24, scope: !293, inlinedAt: !2095, atomGroup: 11, atomRank: 2)
!2112 = !DILocation(line: 182, column: 45, scope: !293, inlinedAt: !2095, atomGroup: 11, atomRank: 1)
!2113 = !DILocation(line: 182, column: 48, scope: !293, inlinedAt: !2095)
!2114 = !DILocation(line: 182, column: 69, scope: !293, inlinedAt: !2095)
!2115 = !DILocation(line: 244, column: 9, scope: !2096, inlinedAt: !1764, atomGroup: 435, atomRank: 1)
!2116 = !DILocation(line: 244, column: 9, scope: !2096, inlinedAt: !1764, atomGroup: 3, atomRank: 1)
!2117 = !DILocation(line: 247, column: 11, scope: !1736, inlinedAt: !1764)
!2118 = !DILocation(line: 247, column: 11, scope: !1736, inlinedAt: !1764, atomGroup: 6, atomRank: 2)
!2119 = !DILocation(line: 247, column: 11, scope: !1736, inlinedAt: !1764, atomGroup: 6, atomRank: 1)
!2120 = !DILocation(line: 247, column: 47, scope: !1736, inlinedAt: !1764)
!2121 = !DILocation(line: 247, column: 47, scope: !1736, inlinedAt: !1764, atomGroup: 7, atomRank: 2)
!2122 = !DILocation(line: 247, column: 47, scope: !1736, inlinedAt: !1764, atomGroup: 7, atomRank: 1)
!2123 = !DILocation(line: 247, column: 84, scope: !1736, inlinedAt: !1764)
!2124 = !DILocation(line: 248, column: 13, scope: !1735, inlinedAt: !1764, atomGroup: 8, atomRank: 2)
!2125 = !DILocation(line: 248, column: 13, scope: !1735, inlinedAt: !1764, atomGroup: 8, atomRank: 1)
!2126 = !DILocation(line: 208, column: 17, scope: !1706, inlinedAt: !1733, atomGroup: 1, atomRank: 2)
!2127 = !DILocation(line: 208, column: 5, scope: !1706, inlinedAt: !1733)
!2128 = !DILocation(line: 208, column: 62, scope: !1706, inlinedAt: !1733, atomGroup: 4, atomRank: 1)
!2129 = distinct !DIAssignID()
!2130 = !DILocation(line: 0, scope: !935, inlinedAt: !2131)
!2131 = distinct !DILocation(line: 209, column: 15, scope: !1706, inlinedAt: !1733)
!2132 = !DILocation(line: 202, column: 13, scope: !935, inlinedAt: !2131)
!2133 = !DILocation(line: 202, column: 26, scope: !935, inlinedAt: !2131, atomGroup: 1, atomRank: 2)
!2134 = !DILocation(line: 204, column: 14, scope: !935, inlinedAt: !2131, atomGroup: 3, atomRank: 2)
!2135 = !DILocation(line: 204, column: 19, scope: !935, inlinedAt: !2131, atomGroup: 3, atomRank: 1)
!2136 = !DILocation(line: 204, column: 26, scope: !935, inlinedAt: !2131)
!2137 = !DILocation(line: 204, column: 24, scope: !935, inlinedAt: !2131, atomGroup: 4, atomRank: 2)
!2138 = !DILocation(line: 204, column: 45, scope: !935, inlinedAt: !2131, atomGroup: 4, atomRank: 1)
!2139 = !DILocation(line: 204, column: 48, scope: !935, inlinedAt: !2131)
!2140 = !DILocation(line: 204, column: 48, scope: !935, inlinedAt: !2131, atomGroup: 5, atomRank: 2)
!2141 = !DILocation(line: 204, column: 67, scope: !935, inlinedAt: !2131, atomGroup: 5, atomRank: 1)
!2142 = !DILocation(line: 204, column: 86, scope: !935, inlinedAt: !2131)
!2143 = !DILocation(line: 204, column: 71, scope: !935, inlinedAt: !2131)
!2144 = !DILocation(line: 204, column: 70, scope: !935, inlinedAt: !2131)
!2145 = !DILocation(line: 209, column: 15, scope: !1706, inlinedAt: !1733, atomGroup: 6, atomRank: 1)
!2146 = !DILocation(line: 209, column: 35, scope: !1706, inlinedAt: !1733)
!2147 = !DILocation(line: 209, column: 48, scope: !1706, inlinedAt: !1733)
!2148 = !DILocation(line: 209, column: 15, scope: !1706, inlinedAt: !1733)
!2149 = !DILocation(line: 209, column: 54, scope: !1706, inlinedAt: !1733)
!2150 = !DILocation(line: 209, column: 15, scope: !1706, inlinedAt: !1733, atomGroup: 5, atomRank: 2)
!2151 = !DILocation(line: 211, column: 5, scope: !1706, inlinedAt: !1733)
!2152 = !DILocation(line: 213, column: 18, scope: !1725, inlinedAt: !1733, atomGroup: 9, atomRank: 2)
!2153 = !DILocation(line: 213, column: 18, scope: !1725, inlinedAt: !1733, atomGroup: 9, atomRank: 1)
!2154 = !DILocation(line: 0, scope: !1723, inlinedAt: !1733)
!2155 = !DILocation(line: 214, column: 63, scope: !1723, inlinedAt: !1733, atomGroup: 11, atomRank: 2)
!2156 = !DILocation(line: 214, column: 82, scope: !1723, inlinedAt: !1733)
!2157 = !DILocation(line: 215, column: 14, scope: !2158, inlinedAt: !1733)
!2158 = distinct !DILexicalBlock(scope: !1724, file: !27, line: 215, column: 13)
!2159 = !DILocation(line: 215, column: 14, scope: !2158, inlinedAt: !1733, atomGroup: 12, atomRank: 2)
!2160 = !DILocation(line: 215, column: 13, scope: !2158, inlinedAt: !1733, atomGroup: 12, atomRank: 1)
!2161 = !DILocation(line: 216, column: 16, scope: !2162, inlinedAt: !1733, atomGroup: 13, atomRank: 1)
!2162 = distinct !DILexicalBlock(scope: !2158, file: !27, line: 215, column: 49)
!2163 = distinct !DIAssignID()
!2164 = !DILocation(line: 217, column: 9, scope: !2162, inlinedAt: !1733)
!2165 = !DILocation(line: 219, column: 19, scope: !1730, inlinedAt: !1733, atomGroup: 420, atomRank: 1)
!2166 = !DILocation(line: 219, column: 5, scope: !1706, inlinedAt: !1733, atomGroup: 421, atomRank: 1)
!2167 = !DILocation(line: 238, column: 1, scope: !1706, inlinedAt: !1733)
!2168 = !DILocation(line: 250, column: 15, scope: !1748, inlinedAt: !1764, atomGroup: 429, atomRank: 1)
!2169 = !DILocation(line: 220, column: 15, scope: !2170, inlinedAt: !1733, atomGroup: 17, atomRank: 2)
!2170 = distinct !DILexicalBlock(scope: !1729, file: !27, line: 220, column: 13)
!2171 = !DILocation(line: 220, column: 22, scope: !2170, inlinedAt: !1733, atomGroup: 17, atomRank: 1)
!2172 = !DILocation(line: 220, column: 26, scope: !2170, inlinedAt: !1733)
!2173 = !DILocation(line: 220, column: 26, scope: !2170, inlinedAt: !1733, atomGroup: 18, atomRank: 2)
!2174 = !DILocation(line: 220, column: 45, scope: !2170, inlinedAt: !1733, atomGroup: 18, atomRank: 1)
!2175 = !DILocation(line: 220, column: 63, scope: !2170, inlinedAt: !1733)
!2176 = !DILocation(line: 220, column: 48, scope: !2170, inlinedAt: !1733)
!2177 = !DILocation(line: 220, column: 48, scope: !2170, inlinedAt: !1733, atomGroup: 19, atomRank: 2)
!2178 = !DILocation(line: 220, column: 45, scope: !2170, inlinedAt: !1733, atomGroup: 19, atomRank: 1)
!2179 = !DILocation(line: 0, scope: !1728, inlinedAt: !1733)
!2180 = !DILocation(line: 223, column: 63, scope: !1728, inlinedAt: !1733, atomGroup: 22, atomRank: 2)
!2181 = !DILocation(line: 223, column: 80, scope: !1728, inlinedAt: !1733)
!2182 = !DILocation(line: 224, column: 14, scope: !2183, inlinedAt: !1733)
!2183 = distinct !DILexicalBlock(scope: !1729, file: !27, line: 224, column: 13)
!2184 = !DILocation(line: 224, column: 14, scope: !2183, inlinedAt: !1733, atomGroup: 23, atomRank: 2)
!2185 = !DILocation(line: 224, column: 13, scope: !2183, inlinedAt: !1733, atomGroup: 23, atomRank: 1)
!2186 = !DILocation(line: 227, column: 14, scope: !1729, inlinedAt: !1733)
!2187 = !DILocation(line: 227, column: 18, scope: !1729, inlinedAt: !1733)
!2188 = !DILocation(line: 225, column: 17, scope: !2189, inlinedAt: !1733)
!2189 = distinct !DILexicalBlock(scope: !2183, file: !27, line: 224, column: 47)
!2190 = !DILocation(line: 225, column: 20, scope: !2189, inlinedAt: !1733, atomGroup: 24, atomRank: 2)
!2191 = !DILocation(line: 225, column: 15, scope: !2189, inlinedAt: !1733, atomGroup: 24, atomRank: 1)
!2192 = distinct !DIAssignID()
!2193 = !DILocation(line: 226, column: 9, scope: !2189, inlinedAt: !1733)
!2194 = !DILocation(line: 227, column: 16, scope: !1729, inlinedAt: !1733)
!2195 = !DILocation(line: 227, column: 22, scope: !1729, inlinedAt: !1733, atomGroup: 25, atomRank: 2)
!2196 = !DILocation(line: 228, column: 15, scope: !2197, inlinedAt: !1733, atomGroup: 26, atomRank: 2)
!2197 = distinct !DILexicalBlock(scope: !1729, file: !27, line: 228, column: 13)
!2198 = !DILocation(line: 228, column: 20, scope: !2197, inlinedAt: !1733, atomGroup: 26, atomRank: 1)
!2199 = !DILocation(line: 228, column: 29, scope: !2197, inlinedAt: !1733, atomGroup: 27, atomRank: 2)
!2200 = !DILocation(line: 228, column: 33, scope: !2197, inlinedAt: !1733, atomGroup: 27, atomRank: 1)
!2201 = !DILocation(line: 232, column: 18, scope: !2202, inlinedAt: !1733, atomGroup: 31, atomRank: 2)
!2202 = distinct !DILexicalBlock(scope: !1729, file: !27, line: 232, column: 13)
!2203 = !DILocation(line: 232, column: 22, scope: !2202, inlinedAt: !1733, atomGroup: 31, atomRank: 1)
!2204 = !DILocation(line: 237, column: 12, scope: !1706, inlinedAt: !1733, atomGroup: 38, atomRank: 1)
!2205 = !DILocation(line: 219, column: 29, scope: !1730, inlinedAt: !1733, atomGroup: 35, atomRank: 2)
!2206 = !DILocation(line: 219, column: 19, scope: !1730, inlinedAt: !1733, atomGroup: 15, atomRank: 1)
!2207 = !DILocation(line: 219, column: 5, scope: !1706, inlinedAt: !1733, atomGroup: 16, atomRank: 1)
!2208 = distinct !{!2208, !2209, !2210}
!2209 = !DILocation(line: 219, column: 5, scope: !1706, inlinedAt: !1733)
!2210 = !DILocation(line: 236, column: 5, scope: !1706, inlinedAt: !1733)
!2211 = !DILocation(line: 237, column: 12, scope: !1706, inlinedAt: !1733)
!2212 = !DILocation(line: 250, column: 15, scope: !1748, inlinedAt: !1764, atomGroup: 10, atomRank: 2)
!2213 = !DILocation(line: 250, column: 15, scope: !1748, inlinedAt: !1764, atomGroup: 10, atomRank: 1)
!2214 = !DILocation(line: 251, column: 30, scope: !1747, inlinedAt: !1764, atomGroup: 11, atomRank: 2)
!2215 = !DILocation(line: 251, column: 26, scope: !1747, inlinedAt: !1764, atomGroup: 11, atomRank: 1)
!2216 = !DILocation(line: 253, column: 13, scope: !1747, inlinedAt: !1764)
!2217 = !DILocation(line: 253, column: 30, scope: !1747, inlinedAt: !1764, atomGroup: 13, atomRank: 1)
!2218 = !DILocation(line: 0, scope: !1746, inlinedAt: !1764)
!2219 = !DILocation(line: 254, column: 67, scope: !1746, inlinedAt: !1764, atomGroup: 15, atomRank: 2)
!2220 = !DILocation(line: 254, column: 84, scope: !1746, inlinedAt: !1764)
!2221 = !DILocation(line: 255, column: 13, scope: !1747, inlinedAt: !1764)
!2222 = !DILocation(line: 256, column: 34, scope: !1747, inlinedAt: !1764)
!2223 = !DILocation(line: 256, column: 13, scope: !1747, inlinedAt: !1764)
!2224 = !DILocation(line: 257, column: 9, scope: !1747, inlinedAt: !1764)
!2225 = !DILocation(line: 259, column: 9, scope: !2226, inlinedAt: !1764)
!2226 = distinct !DILexicalBlock(scope: !1736, file: !27, line: 259, column: 9)
!2227 = !DILocation(line: 259, column: 22, scope: !2226, inlinedAt: !1764, atomGroup: 16, atomRank: 2)
!2228 = !DILocation(line: 259, column: 27, scope: !2226, inlinedAt: !1764, atomGroup: 16, atomRank: 1)
!2229 = !DILocation(line: 0, scope: !935, inlinedAt: !2230)
!2230 = distinct !DILocation(line: 259, column: 31, scope: !2226, inlinedAt: !1764)
!2231 = !DILocation(line: 202, column: 26, scope: !935, inlinedAt: !2230, atomGroup: 1, atomRank: 2)
!2232 = !DILocation(line: 204, column: 14, scope: !935, inlinedAt: !2230, atomGroup: 3, atomRank: 2)
!2233 = !DILocation(line: 204, column: 19, scope: !935, inlinedAt: !2230, atomGroup: 3, atomRank: 1)
!2234 = !DILocation(line: 204, column: 26, scope: !935, inlinedAt: !2230)
!2235 = !DILocation(line: 204, column: 24, scope: !935, inlinedAt: !2230, atomGroup: 4, atomRank: 2)
!2236 = !DILocation(line: 204, column: 45, scope: !935, inlinedAt: !2230, atomGroup: 4, atomRank: 1)
!2237 = !DILocation(line: 204, column: 48, scope: !935, inlinedAt: !2230)
!2238 = !DILocation(line: 204, column: 48, scope: !935, inlinedAt: !2230, atomGroup: 5, atomRank: 2)
!2239 = !DILocation(line: 204, column: 67, scope: !935, inlinedAt: !2230, atomGroup: 5, atomRank: 1)
!2240 = !DILocation(line: 204, column: 86, scope: !935, inlinedAt: !2230)
!2241 = !DILocation(line: 204, column: 71, scope: !935, inlinedAt: !2230)
!2242 = !DILocation(line: 204, column: 70, scope: !935, inlinedAt: !2230)
!2243 = !DILocation(line: 259, column: 27, scope: !2226, inlinedAt: !1764, atomGroup: 17, atomRank: 1)
!2244 = !DILocation(line: 260, column: 27, scope: !2245, inlinedAt: !1764)
!2245 = distinct !DILexicalBlock(scope: !2226, file: !27, line: 259, column: 50)
!2246 = !DILocation(line: 260, column: 40, scope: !2245, inlinedAt: !1764)
!2247 = !DILocation(line: 260, column: 9, scope: !2245, inlinedAt: !1764)
!2248 = !DILocation(line: 261, column: 22, scope: !2245, inlinedAt: !1764, atomGroup: 18, atomRank: 1)
!2249 = !DILocation(line: 263, column: 5, scope: !2245, inlinedAt: !1764)
!2250 = !DILocation(line: 266, column: 9, scope: !1752, inlinedAt: !1764)
!2251 = !DILocation(line: 266, column: 22, scope: !1752, inlinedAt: !1764, atomGroup: 20, atomRank: 2)
!2252 = !DILocation(line: 266, column: 22, scope: !1752, inlinedAt: !1764, atomGroup: 20, atomRank: 1)
!2253 = !DILocation(line: 267, column: 21, scope: !1751, inlinedAt: !1764, atomGroup: 21, atomRank: 2)
!2254 = !DILocation(line: 269, column: 9, scope: !1751, inlinedAt: !1764)
!2255 = !DILocation(line: 271, column: 23, scope: !1761, inlinedAt: !1764, atomGroup: 432, atomRank: 1)
!2256 = !DILocation(line: 271, column: 9, scope: !1751, inlinedAt: !1764, atomGroup: 433, atomRank: 1)
!2257 = !DILocation(line: 272, column: 18, scope: !2258, inlinedAt: !1764)
!2258 = distinct !DILexicalBlock(scope: !1760, file: !27, line: 272, column: 17)
!2259 = !DILocation(line: 272, column: 18, scope: !2258, inlinedAt: !1764, atomGroup: 27, atomRank: 2)
!2260 = !DILocation(line: 272, column: 37, scope: !2258, inlinedAt: !1764, atomGroup: 27, atomRank: 1)
!2261 = !DILocation(line: 272, column: 55, scope: !2258, inlinedAt: !1764)
!2262 = !DILocation(line: 272, column: 40, scope: !2258, inlinedAt: !1764)
!2263 = !DILocation(line: 272, column: 40, scope: !2258, inlinedAt: !1764, atomGroup: 28, atomRank: 2)
!2264 = !DILocation(line: 272, column: 37, scope: !2258, inlinedAt: !1764, atomGroup: 28, atomRank: 1)
!2265 = !DILocation(line: 275, column: 39, scope: !1759, inlinedAt: !1764)
!2266 = !DILocation(line: 0, scope: !1759, inlinedAt: !1764)
!2267 = !DILocation(line: 275, column: 104, scope: !1759, inlinedAt: !1764)
!2268 = !DILocation(line: 275, column: 89, scope: !1759, inlinedAt: !1764)
!2269 = !DILocation(line: 275, column: 155, scope: !1759, inlinedAt: !1764)
!2270 = !DILocation(line: 276, column: 20, scope: !1760, inlinedAt: !1764, atomGroup: 33, atomRank: 2)
!2271 = !DILocation(line: 277, column: 22, scope: !2272, inlinedAt: !1764, atomGroup: 34, atomRank: 2)
!2272 = distinct !DILexicalBlock(scope: !1760, file: !27, line: 277, column: 17)
!2273 = !DILocation(line: 277, column: 26, scope: !2272, inlinedAt: !1764, atomGroup: 34, atomRank: 1)
!2274 = !DILocation(line: 271, column: 33, scope: !1761, inlinedAt: !1764, atomGroup: 38, atomRank: 2)
!2275 = !DILocation(line: 271, column: 23, scope: !1761, inlinedAt: !1764, atomGroup: 25, atomRank: 1)
!2276 = !DILocation(line: 271, column: 9, scope: !1751, inlinedAt: !1764, atomGroup: 26, atomRank: 1)
!2277 = distinct !{!2277, !2278, !2279}
!2278 = !DILocation(line: 271, column: 9, scope: !1751, inlinedAt: !1764)
!2279 = !DILocation(line: 281, column: 9, scope: !1751, inlinedAt: !1764)
!2280 = !DILocation(line: 282, column: 18, scope: !2281, inlinedAt: !1764, atomGroup: 40, atomRank: 2)
!2281 = distinct !DILexicalBlock(scope: !1751, file: !27, line: 282, column: 13)
!2282 = !DILocation(line: 282, column: 18, scope: !2281, inlinedAt: !1764, atomGroup: 40, atomRank: 1)
!2283 = !DILocation(line: 283, column: 33, scope: !2284, inlinedAt: !1764, atomGroup: 41, atomRank: 2)
!2284 = distinct !DILexicalBlock(scope: !2281, file: !27, line: 282, column: 24)
!2285 = !DILocation(line: 283, column: 26, scope: !2284, inlinedAt: !1764, atomGroup: 41, atomRank: 1)
!2286 = !DILocation(line: 285, column: 13, scope: !2284, inlinedAt: !1764)
!2287 = !DILocation(line: 285, column: 30, scope: !2284, inlinedAt: !1764, atomGroup: 43, atomRank: 1)
!2288 = !DILocation(line: 286, column: 9, scope: !2284, inlinedAt: !1764)
!2289 = !DILocation(line: 287, column: 5, scope: !1752, inlinedAt: !1764)
!2290 = !DILocation(line: 287, column: 5, scope: !1751, inlinedAt: !1764)
!2291 = !DILocation(line: 288, column: 1, scope: !1736, inlinedAt: !1764)
!2292 = !DILocation(line: 585, column: 13, scope: !2293)
!2293 = distinct !DILexicalBlock(scope: !1690, file: !27, line: 585, column: 13)
!2294 = !DILocation(line: 585, column: 37, scope: !2293, atomGroup: 19, atomRank: 2)
!2295 = !DILocation(line: 585, column: 37, scope: !2293, atomGroup: 19, atomRank: 1)
!2296 = !DILocation(line: 586, column: 30, scope: !2297, atomGroup: 20, atomRank: 2)
!2297 = distinct !DILexicalBlock(scope: !2293, file: !27, line: 585, column: 43)
!2298 = !DILocation(line: 586, column: 28, scope: !2297, atomGroup: 20, atomRank: 1)
!2299 = !DILocation(line: 587, column: 13, scope: !2297)
!2300 = !DILocation(line: 587, column: 32, scope: !2297, atomGroup: 21, atomRank: 1)
!2301 = !DILocation(line: 588, column: 13, scope: !2297, atomGroup: 22, atomRank: 1)
!2302 = !DILocation(line: 592, column: 13, scope: !2303)
!2303 = distinct !DILexicalBlock(scope: !1690, file: !27, line: 592, column: 13)
!2304 = !DILocation(line: 592, column: 34, scope: !2303, atomGroup: 23, atomRank: 2)
!2305 = !DILocation(line: 592, column: 34, scope: !2303, atomGroup: 23, atomRank: 1)
!2306 = !DILocation(line: 593, column: 30, scope: !2307, atomGroup: 24, atomRank: 2)
!2307 = distinct !DILexicalBlock(scope: !2303, file: !27, line: 592, column: 40)
!2308 = !DILocation(line: 593, column: 28, scope: !2307, atomGroup: 24, atomRank: 1)
!2309 = !DILocation(line: 594, column: 13, scope: !2307)
!2310 = !DILocation(line: 594, column: 32, scope: !2307, atomGroup: 25, atomRank: 1)
!2311 = !DILocation(line: 595, column: 13, scope: !2307, atomGroup: 26, atomRank: 1)
!2312 = !DILocation(line: 603, column: 17, scope: !2313, atomGroup: 27, atomRank: 2)
!2313 = distinct !DILexicalBlock(scope: !1690, file: !27, line: 603, column: 13)
!2314 = !DILocation(line: 603, column: 22, scope: !2313, atomGroup: 27, atomRank: 1)
!2315 = !DILocation(line: 603, column: 47, scope: !2313)
!2316 = !DILocation(line: 603, column: 26, scope: !2313)
!2317 = !DILocation(line: 603, column: 26, scope: !2313, atomGroup: 28, atomRank: 2)
!2318 = !DILocation(line: 603, column: 70, scope: !2313, atomGroup: 28, atomRank: 1)
!2319 = !DILocation(line: 604, column: 26, scope: !2313)
!2320 = !DILocation(line: 604, column: 48, scope: !2313, atomGroup: 29, atomRank: 2)
!2321 = !DILocation(line: 603, column: 22, scope: !2313, atomGroup: 29, atomRank: 1)
!2322 = !DILocation(line: 605, column: 13, scope: !2323)
!2323 = distinct !DILexicalBlock(scope: !2313, file: !27, line: 604, column: 59)
!2324 = !DILocation(line: 605, column: 32, scope: !2323, atomGroup: 30, atomRank: 1)
!2325 = !DILocation(line: 606, column: 13, scope: !2323, atomGroup: 31, atomRank: 1)
!2326 = !DILocation(line: 0, scope: !935, inlinedAt: !2327)
!2327 = distinct !DILocation(line: 608, column: 13, scope: !2328)
!2328 = distinct !DILexicalBlock(scope: !1690, file: !27, line: 608, column: 13)
!2329 = !DILocation(line: 202, column: 13, scope: !935, inlinedAt: !2327)
!2330 = !DILocation(line: 202, column: 26, scope: !935, inlinedAt: !2327, atomGroup: 1, atomRank: 2)
!2331 = !DILocation(line: 204, column: 14, scope: !935, inlinedAt: !2327, atomGroup: 3, atomRank: 2)
!2332 = !DILocation(line: 204, column: 19, scope: !935, inlinedAt: !2327, atomGroup: 3, atomRank: 1)
!2333 = !DILocation(line: 204, column: 26, scope: !935, inlinedAt: !2327)
!2334 = !DILocation(line: 204, column: 24, scope: !935, inlinedAt: !2327, atomGroup: 4, atomRank: 2)
!2335 = !DILocation(line: 204, column: 45, scope: !935, inlinedAt: !2327, atomGroup: 4, atomRank: 1)
!2336 = !DILocation(line: 204, column: 48, scope: !935, inlinedAt: !2327)
!2337 = !DILocation(line: 204, column: 48, scope: !935, inlinedAt: !2327, atomGroup: 5, atomRank: 2)
!2338 = !DILocation(line: 204, column: 67, scope: !935, inlinedAt: !2327, atomGroup: 5, atomRank: 1)
!2339 = !DILocation(line: 204, column: 86, scope: !935, inlinedAt: !2327)
!2340 = !DILocation(line: 204, column: 71, scope: !935, inlinedAt: !2327)
!2341 = !DILocation(line: 204, column: 70, scope: !935, inlinedAt: !2327)
!2342 = !DILocation(line: 608, column: 13, scope: !2328, atomGroup: 32, atomRank: 1)
!2343 = !DILocation(line: 609, column: 30, scope: !2344)
!2344 = distinct !DILexicalBlock(scope: !2328, file: !27, line: 608, column: 32)
!2345 = !DILocation(line: 609, column: 43, scope: !2344, atomGroup: 33, atomRank: 2)
!2346 = !DILocation(line: 609, column: 28, scope: !2344, atomGroup: 33, atomRank: 1)
!2347 = !DILocation(line: 610, column: 13, scope: !2344)
!2348 = !DILocation(line: 610, column: 32, scope: !2344, atomGroup: 34, atomRank: 1)
!2349 = !DILocation(line: 612, column: 13, scope: !2344, atomGroup: 36, atomRank: 1)
!2350 = !DILocation(line: 616, column: 22, scope: !2351, atomGroup: 37, atomRank: 1)
!2351 = distinct !DILexicalBlock(scope: !1690, file: !27, line: 616, column: 13)
!2352 = !DILocation(line: 616, column: 25, scope: !2351)
!2353 = !DILocation(line: 616, column: 44, scope: !2351, atomGroup: 38, atomRank: 2)
!2354 = !DILocation(line: 616, column: 22, scope: !2351, atomGroup: 38, atomRank: 1)
!2355 = !DILocation(line: 620, column: 9, scope: !1690)
!2356 = !DILocation(line: 617, column: 31, scope: !2357, atomGroup: 39, atomRank: 2)
!2357 = distinct !DILexicalBlock(scope: !2351, file: !27, line: 616, column: 49)
!2358 = !DILocation(line: 617, column: 31, scope: !2357, atomGroup: 39, atomRank: 1)
!2359 = !DILocation(line: 618, column: 13, scope: !2357, atomGroup: 40, atomRank: 1)
!2360 = !DILocation(line: 623, column: 18, scope: !2361)
!2361 = distinct !DILexicalBlock(scope: !1698, file: !27, line: 623, column: 17)
!2362 = !DILocation(line: 623, column: 18, scope: !2361, atomGroup: 44, atomRank: 2)
!2363 = !DILocation(line: 623, column: 37, scope: !2361, atomGroup: 44, atomRank: 1)
!2364 = !DILocation(line: 623, column: 55, scope: !2361)
!2365 = !DILocation(line: 623, column: 40, scope: !2361)
!2366 = !DILocation(line: 623, column: 40, scope: !2361, atomGroup: 45, atomRank: 2)
!2367 = !DILocation(line: 623, column: 37, scope: !2361, atomGroup: 45, atomRank: 1)
!2368 = !DILocation(line: 626, column: 40, scope: !1701)
!2369 = !DILocation(line: 0, scope: !1701)
!2370 = !DILocation(line: 626, column: 105, scope: !1701)
!2371 = !DILocation(line: 626, column: 90, scope: !1701)
!2372 = !DILocation(line: 626, column: 156, scope: !1701)
!2373 = !DILocation(line: 627, column: 20, scope: !1698, atomGroup: 50, atomRank: 2)
!2374 = !DILocation(line: 0, scope: !1698)
!2375 = !DILocation(line: 628, column: 19, scope: !2376, atomGroup: 51, atomRank: 2)
!2376 = distinct !DILexicalBlock(scope: !1698, file: !27, line: 628, column: 17)
!2377 = !DILocation(line: 628, column: 19, scope: !2376, atomGroup: 51, atomRank: 1)
!2378 = !DILocation(line: 631, column: 22, scope: !2379, atomGroup: 53, atomRank: 2)
!2379 = distinct !DILexicalBlock(scope: !1698, file: !27, line: 631, column: 17)
!2380 = !DILocation(line: 631, column: 26, scope: !2379, atomGroup: 53, atomRank: 1)
!2381 = !DILocation(line: 635, column: 9, scope: !1699)
!2382 = !DILocation(line: 620, column: 33, scope: !1699, atomGroup: 57, atomRank: 2)
!2383 = !DILocation(line: 620, column: 23, scope: !1699, atomGroup: 42, atomRank: 1)
!2384 = !DILocation(line: 620, column: 9, scope: !1690, atomGroup: 43, atomRank: 1)
!2385 = distinct !{!2385, !2355, !2386}
!2386 = !DILocation(line: 635, column: 9, scope: !1690)
!2387 = !DILocation(line: 636, column: 18, scope: !2388, atomGroup: 59, atomRank: 2)
!2388 = distinct !DILexicalBlock(scope: !1690, file: !27, line: 636, column: 13)
!2389 = !DILocation(line: 636, column: 18, scope: !2388, atomGroup: 59, atomRank: 1)
!2390 = !DILocation(line: 638, column: 21, scope: !2391, atomGroup: 60, atomRank: 2)
!2391 = distinct !DILexicalBlock(scope: !2392, file: !27, line: 638, column: 17)
!2392 = distinct !DILexicalBlock(scope: !2388, file: !27, line: 636, column: 23)
!2393 = !DILocation(line: 638, column: 21, scope: !2391, atomGroup: 60, atomRank: 1)
!2394 = !DILocation(line: 640, column: 25, scope: !2395)
!2395 = distinct !DILexicalBlock(scope: !2396, file: !27, line: 640, column: 25)
!2396 = distinct !DILexicalBlock(scope: !2397, file: !27, line: 639, column: 45)
!2397 = distinct !DILexicalBlock(scope: !2398, file: !27, line: 639, column: 17)
!2398 = distinct !DILexicalBlock(scope: !2391, file: !27, line: 638, column: 26)
!2399 = !DILocation(line: 640, column: 25, scope: !2395, atomGroup: 64, atomRank: 2)
!2400 = !DILocation(line: 640, column: 25, scope: !2395, atomGroup: 64, atomRank: 1)
!2401 = !DILocation(line: 639, column: 41, scope: !2397, atomGroup: 67, atomRank: 2)
!2402 = !DILocation(line: 639, column: 31, scope: !2397, atomGroup: 62, atomRank: 1)
!2403 = !DILocation(line: 639, column: 17, scope: !2398, atomGroup: 63, atomRank: 1)
!2404 = distinct !{!2404, !2405, !2406}
!2405 = !DILocation(line: 639, column: 17, scope: !2398)
!2406 = !DILocation(line: 644, column: 17, scope: !2398)
!2407 = !DILocation(line: 645, column: 34, scope: !2398, atomGroup: 70, atomRank: 1)
!2408 = !DILocation(line: 645, column: 32, scope: !2398, atomGroup: 69, atomRank: 1)
!2409 = !DILocation(line: 646, column: 13, scope: !2398)
!2410 = !DILocation(line: 649, column: 21, scope: !2411, atomGroup: 72, atomRank: 2)
!2411 = distinct !DILexicalBlock(scope: !1690, file: !27, line: 649, column: 13)
!2412 = !DILocation(line: 649, column: 30, scope: !2411, atomGroup: 72, atomRank: 1)
!2413 = !DILocation(line: 650, column: 28, scope: !2414, atomGroup: 74, atomRank: 1)
!2414 = distinct !DILexicalBlock(scope: !2411, file: !27, line: 649, column: 69)
!2415 = !DILocation(line: 651, column: 9, scope: !2414)
!2416 = !DILocation(line: 652, column: 5, scope: !1691)
!2417 = !DILocation(line: 572, column: 39, scope: !1691, atomGroup: 75, atomRank: 2)
!2418 = !DILocation(line: 572, column: 5, scope: !1684, atomGroup: 8, atomRank: 1)
!2419 = distinct !{!2419, !2054, !2420}
!2420 = !DILocation(line: 652, column: 5, scope: !1684)
!2421 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !2066, atomGroup: 3, atomRank: 3)
!2422 = !DILocation(line: 308, column: 38, scope: !84, inlinedAt: !2062, atomGroup: 439, atomRank: 1)
!2423 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !2066)
!2424 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !2066, atomGroup: 7, atomRank: 2)
!2425 = !DILocation(line: 180, column: 37, scope: !305, inlinedAt: !2066, atomGroup: 7, atomRank: 1)
!2426 = !DILocation(line: 180, column: 51, scope: !305, inlinedAt: !2066)
!2427 = !DILocation(line: 180, column: 48, scope: !305, inlinedAt: !2066)
!2428 = !DILocation(line: 308, column: 38, scope: !84, inlinedAt: !2062, atomGroup: 440, atomRank: 1)
!2429 = !DILocation(line: 308, column: 42, scope: !84, inlinedAt: !2062)
!2430 = !DILocation(line: 308, column: 63, scope: !84, inlinedAt: !2062)
!2431 = !DILocation(line: 308, column: 60, scope: !84, inlinedAt: !2062, atomGroup: 3, atomRank: 2)
!2432 = !DILocation(line: 308, column: 74, scope: !84, inlinedAt: !2062, atomGroup: 3, atomRank: 1)
!2433 = !DILocation(line: 308, column: 77, scope: !84, inlinedAt: !2062)
!2434 = !DILocation(line: 308, column: 95, scope: !84, inlinedAt: !2062)
!2435 = !DILocation(line: 308, column: 92, scope: !84, inlinedAt: !2062, atomGroup: 4, atomRank: 2)
!2436 = !DILocation(line: 308, column: 38, scope: !84, inlinedAt: !2062, atomGroup: 4, atomRank: 1)
!2437 = !DILocation(line: 309, column: 22, scope: !83, inlinedAt: !2062, atomGroup: 5, atomRank: 2)
!2438 = !DILocation(line: 309, column: 20, scope: !83, inlinedAt: !2062, atomGroup: 5, atomRank: 1)
!2439 = !DILocation(line: 310, column: 23, scope: !83, inlinedAt: !2062, atomGroup: 6, atomRank: 2)
!2440 = !DILocation(line: 310, column: 21, scope: !83, inlinedAt: !2062, atomGroup: 6, atomRank: 1)
!2441 = !DILocation(line: 311, column: 53, scope: !82, inlinedAt: !2062)
!2442 = !DILocation(line: 311, column: 35, scope: !82, inlinedAt: !2062, atomGroup: 7, atomRank: 2)
!2443 = !DILocation(line: 0, scope: !82, inlinedAt: !2062)
!2444 = !DILocation(line: 311, column: 94, scope: !82, inlinedAt: !2062, atomGroup: 8, atomRank: 2)
!2445 = !DILocation(line: 311, column: 131, scope: !82, inlinedAt: !2062, atomGroup: 9, atomRank: 2)
!2446 = !DILocation(line: 311, column: 171, scope: !82, inlinedAt: !2062)
!2447 = !DILocation(line: 312, column: 5, scope: !83, inlinedAt: !2062)
!2448 = !DILocation(line: 177, column: 19, scope: !299, inlinedAt: !2066, atomGroup: 450, atomRank: 2)
!2449 = !DILocation(line: 177, column: 17, scope: !299, inlinedAt: !2066, atomGroup: 450, atomRank: 1)
!2450 = !DILocation(line: 177, column: 59, scope: !299, inlinedAt: !2066, atomGroup: 451, atomRank: 3)
!2451 = !DILocation(line: 308, column: 38, scope: !84, inlinedAt: !2062, atomGroup: 452, atomRank: 1)
!2452 = !DILocation(line: 180, column: 17, scope: !305, inlinedAt: !2066, atomGroup: 454, atomRank: 2)
!2453 = !DILocation(line: 308, column: 38, scope: !84, inlinedAt: !2062, atomGroup: 456, atomRank: 1)
!2454 = !DILocation(line: 308, column: 60, scope: !84, inlinedAt: !2062, atomGroup: 457, atomRank: 2)
!2455 = !DILocation(line: 308, column: 74, scope: !84, inlinedAt: !2062, atomGroup: 457, atomRank: 1)
!2456 = !DILocation(line: 308, column: 92, scope: !84, inlinedAt: !2062, atomGroup: 458, atomRank: 2)
!2457 = !DILocation(line: 308, column: 38, scope: !84, inlinedAt: !2062, atomGroup: 458, atomRank: 1)
!2458 = !DILocation(line: 309, column: 22, scope: !83, inlinedAt: !2062, atomGroup: 459, atomRank: 2)
!2459 = !DILocation(line: 309, column: 20, scope: !83, inlinedAt: !2062, atomGroup: 459, atomRank: 1)
!2460 = !DILocation(line: 310, column: 23, scope: !83, inlinedAt: !2062, atomGroup: 460, atomRank: 2)
!2461 = !DILocation(line: 310, column: 21, scope: !83, inlinedAt: !2062, atomGroup: 460, atomRank: 1)
!2462 = !DILocation(line: 311, column: 35, scope: !82, inlinedAt: !2062, atomGroup: 461, atomRank: 2)
!2463 = !DILocation(line: 311, column: 94, scope: !82, inlinedAt: !2062, atomGroup: 462, atomRank: 2)
!2464 = !DILocation(line: 311, column: 131, scope: !82, inlinedAt: !2062, atomGroup: 463, atomRank: 2)
!2465 = !DILocation(line: 656, column: 1, scope: !1684, atomGroup: 82, atomRank: 1)
!2466 = !DISubprogram(name: "Port_SequencePartner", scope: !27, file: !27, line: 87, type: !106, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2467 = !DISubprogram(name: "Vec4_Sub", scope: !27, file: !27, line: 19, type: !2468, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2468 = !DISubroutineType(types: !2469)
!2469 = !{null, !989, !989, !989}
!2470 = !DISubprogram(name: "Vec3_Length", scope: !27, file: !27, line: 22, type: !2471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2471 = !DISubroutineType(types: !2472)
!2472 = !{!1080, !989}
!2473 = distinct !DISubprogram(name: "BtlOpp_GetTargetPos", scope: !27, file: !27, line: 663, type: !2474, scopeLine: 663, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2476, keyInstructions: true)
!2474 = !DISubroutineType(types: !2475)
!2475 = !{null, !654, !989}
!2476 = !{!2477, !2478, !2479, !2481}
!2477 = !DILocalVariable(name: "chr", arg: 1, scope: !2473, file: !27, line: 663, type: !654)
!2478 = !DILocalVariable(name: "out", arg: 2, scope: !2473, file: !27, line: 663, type: !989)
!2479 = !DILocalVariable(name: "__r2l21", scope: !2480, file: !27, line: 664, type: !989)
!2480 = distinct !DILexicalBlock(scope: !2473, file: !27, line: 664, column: 6)
!2481 = !DILocalVariable(name: "__r2l22", scope: !2480, file: !27, line: 664, type: !654)
!2482 = !DILocation(line: 0, scope: !2473)
!2483 = !DILocation(line: 0, scope: !2480)
!2484 = !DILocation(line: 664, column: 79, scope: !2480)
!2485 = !DILocation(line: 664, column: 89, scope: !2480)
!2486 = !DILocation(line: 664, column: 86, scope: !2480, atomGroup: 3, atomRank: 2)
!2487 = !DILocation(line: 664, column: 72, scope: !2480, atomGroup: 3, atomRank: 1)
!2488 = !DILocation(line: 664, column: 102, scope: !2480)
!2489 = !DILocation(line: 664, column: 72, scope: !2480)
!2490 = !DILocation(line: 664, column: 134, scope: !2480)
!2491 = !DILocation(line: 664, column: 60, scope: !2480, atomGroup: 2, atomRank: 2)
!2492 = !DILocation(line: 664, column: 164, scope: !2480)
!2493 = !DILocation(line: 665, column: 1, scope: !2473, atomGroup: 4, atomRank: 1)
!2494 = !DISubprogram(name: "BtlChar_GetSnapPos", scope: !27, file: !27, line: 32, type: !2495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2495 = !DISubroutineType(types: !2496)
!2496 = !{null, !654, !989, !28}
!2497 = distinct !DISubprogram(name: "BtlOpp_GetSnapPos", scope: !27, file: !27, line: 668, type: !2495, scopeLine: 668, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2498, keyInstructions: true)
!2498 = !{!2499, !2500, !2501, !2502, !2504, !2505}
!2499 = !DILocalVariable(name: "chr", arg: 1, scope: !2497, file: !27, line: 668, type: !654)
!2500 = !DILocalVariable(name: "out", arg: 2, scope: !2497, file: !27, line: 668, type: !989)
!2501 = !DILocalVariable(name: "slot", arg: 3, scope: !2497, file: !27, line: 668, type: !28)
!2502 = !DILocalVariable(name: "__r2l23", scope: !2503, file: !27, line: 669, type: !28)
!2503 = distinct !DILexicalBlock(scope: !2497, file: !27, line: 669, column: 6)
!2504 = !DILocalVariable(name: "__r2l24", scope: !2503, file: !27, line: 669, type: !989)
!2505 = !DILocalVariable(name: "__r2l25", scope: !2503, file: !27, line: 669, type: !654)
!2506 = !DILocation(line: 0, scope: !2497)
!2507 = !DILocation(line: 0, scope: !2503)
!2508 = !DILocation(line: 669, column: 109, scope: !2503)
!2509 = !DILocation(line: 669, column: 119, scope: !2503)
!2510 = !DILocation(line: 669, column: 116, scope: !2503, atomGroup: 4, atomRank: 2)
!2511 = !DILocation(line: 669, column: 102, scope: !2503, atomGroup: 4, atomRank: 1)
!2512 = !DILocation(line: 669, column: 132, scope: !2503)
!2513 = !DILocation(line: 669, column: 102, scope: !2503)
!2514 = !DILocation(line: 669, column: 164, scope: !2503)
!2515 = !DILocation(line: 669, column: 90, scope: !2503, atomGroup: 3, atomRank: 2)
!2516 = !DILocation(line: 669, column: 194, scope: !2503)
!2517 = !DILocation(line: 670, column: 1, scope: !2497, atomGroup: 5, atomRank: 1)
!2518 = distinct !DISubprogram(name: "BtlOpp_GetTargetRot", scope: !27, file: !27, line: 673, type: !2474, scopeLine: 673, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2519, keyInstructions: true)
!2519 = !{!2520, !2521, !2522, !2524}
!2520 = !DILocalVariable(name: "chr", arg: 1, scope: !2518, file: !27, line: 673, type: !654)
!2521 = !DILocalVariable(name: "out", arg: 2, scope: !2518, file: !27, line: 673, type: !989)
!2522 = !DILocalVariable(name: "__r2l26", scope: !2523, file: !27, line: 674, type: !989)
!2523 = distinct !DILexicalBlock(scope: !2518, file: !27, line: 674, column: 6)
!2524 = !DILocalVariable(name: "__r2l27", scope: !2523, file: !27, line: 674, type: !654)
!2525 = !DILocation(line: 0, scope: !2518)
!2526 = !DILocation(line: 0, scope: !2523)
!2527 = !DILocation(line: 674, column: 79, scope: !2523)
!2528 = !DILocation(line: 674, column: 89, scope: !2523)
!2529 = !DILocation(line: 674, column: 86, scope: !2523, atomGroup: 3, atomRank: 2)
!2530 = !DILocation(line: 674, column: 72, scope: !2523, atomGroup: 3, atomRank: 1)
!2531 = !DILocation(line: 674, column: 102, scope: !2523)
!2532 = !DILocation(line: 674, column: 72, scope: !2523)
!2533 = !DILocation(line: 674, column: 134, scope: !2523)
!2534 = !DILocation(line: 674, column: 60, scope: !2523, atomGroup: 2, atomRank: 2)
!2535 = !DILocation(line: 674, column: 164, scope: !2523)
!2536 = !DILocation(line: 675, column: 1, scope: !2518, atomGroup: 4, atomRank: 1)
!2537 = !DISubprogram(name: "BtlChar_GetSnapRot", scope: !27, file: !27, line: 33, type: !2495, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2538 = distinct !DISubprogram(name: "BtlOpp_GetSnapRot", scope: !27, file: !27, line: 678, type: !2495, scopeLine: 678, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2539, keyInstructions: true)
!2539 = !{!2540, !2541, !2542, !2543, !2545, !2546}
!2540 = !DILocalVariable(name: "chr", arg: 1, scope: !2538, file: !27, line: 678, type: !654)
!2541 = !DILocalVariable(name: "out", arg: 2, scope: !2538, file: !27, line: 678, type: !989)
!2542 = !DILocalVariable(name: "slot", arg: 3, scope: !2538, file: !27, line: 678, type: !28)
!2543 = !DILocalVariable(name: "__r2l28", scope: !2544, file: !27, line: 679, type: !28)
!2544 = distinct !DILexicalBlock(scope: !2538, file: !27, line: 679, column: 6)
!2545 = !DILocalVariable(name: "__r2l29", scope: !2544, file: !27, line: 679, type: !989)
!2546 = !DILocalVariable(name: "__r2l30", scope: !2544, file: !27, line: 679, type: !654)
!2547 = !DILocation(line: 0, scope: !2538)
!2548 = !DILocation(line: 0, scope: !2544)
!2549 = !DILocation(line: 679, column: 109, scope: !2544)
!2550 = !DILocation(line: 679, column: 119, scope: !2544)
!2551 = !DILocation(line: 679, column: 116, scope: !2544, atomGroup: 4, atomRank: 2)
!2552 = !DILocation(line: 679, column: 102, scope: !2544, atomGroup: 4, atomRank: 1)
!2553 = !DILocation(line: 679, column: 132, scope: !2544)
!2554 = !DILocation(line: 679, column: 102, scope: !2544)
!2555 = !DILocation(line: 679, column: 164, scope: !2544)
!2556 = !DILocation(line: 679, column: 90, scope: !2544, atomGroup: 3, atomRank: 2)
!2557 = !DILocation(line: 679, column: 194, scope: !2544)
!2558 = !DILocation(line: 680, column: 1, scope: !2538, atomGroup: 5, atomRank: 1)
!2559 = distinct !DISubprogram(name: "BtlOpp_GetTargetYaw", scope: !27, file: !27, line: 683, type: !2560, scopeLine: 683, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2562, keyInstructions: true)
!2560 = !DISubroutineType(types: !2561)
!2561 = !{!1080, !654}
!2562 = !{!2563, !2564, !2565, !2567}
!2563 = !DILocalVariable(name: "chr", arg: 1, scope: !2559, file: !27, line: 683, type: !654)
!2564 = !DILocalVariable(name: "rot", scope: !2559, file: !27, line: 684, type: !15)
!2565 = !DILocalVariable(name: "__r2l31", scope: !2566, file: !27, line: 686, type: !989)
!2566 = distinct !DILexicalBlock(scope: !2559, file: !27, line: 686, column: 6)
!2567 = !DILocalVariable(name: "__r2l32", scope: !2566, file: !27, line: 686, type: !654)
!2568 = distinct !DIAssignID()
!2569 = !DILocation(line: 0, scope: !2559)
!2570 = !DILocation(line: 684, column: 5, scope: !2559)
!2571 = !DILocation(line: 0, scope: !2566)
!2572 = !DILocation(line: 686, column: 80, scope: !2566)
!2573 = !DILocation(line: 686, column: 90, scope: !2566)
!2574 = !DILocation(line: 686, column: 87, scope: !2566, atomGroup: 3, atomRank: 2)
!2575 = !DILocation(line: 686, column: 73, scope: !2566, atomGroup: 3, atomRank: 1)
!2576 = !DILocation(line: 686, column: 103, scope: !2566)
!2577 = !DILocation(line: 686, column: 73, scope: !2566)
!2578 = !DILocation(line: 686, column: 135, scope: !2566)
!2579 = !DILocation(line: 686, column: 61, scope: !2566, atomGroup: 2, atomRank: 2)
!2580 = !DILocation(line: 686, column: 165, scope: !2566)
!2581 = !DILocation(line: 687, column: 16, scope: !2559)
!2582 = !DILocation(line: 687, column: 16, scope: !2559, atomGroup: 5, atomRank: 2)
!2583 = !DILocation(line: 688, column: 1, scope: !2559)
!2584 = !DILocation(line: 687, column: 5, scope: !2559, atomGroup: 5, atomRank: 1)
!2585 = distinct !DISubprogram(name: "BtlOpp_GetDelta", scope: !27, file: !27, line: 691, type: !2474, scopeLine: 691, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2586, keyInstructions: true)
!2586 = !{!2587, !2588, !2589, !2590, !2592, !2593}
!2587 = !DILocalVariable(name: "chr", arg: 1, scope: !2585, file: !27, line: 691, type: !654)
!2588 = !DILocalVariable(name: "out", arg: 2, scope: !2585, file: !27, line: 691, type: !989)
!2589 = !DILocalVariable(name: "pos", scope: !2585, file: !27, line: 692, type: !15)
!2590 = !DILocalVariable(name: "__r2l33", scope: !2591, file: !27, line: 695, type: !989)
!2591 = distinct !DILexicalBlock(scope: !2585, file: !27, line: 695, column: 6)
!2592 = !DILocalVariable(name: "__r2l34", scope: !2591, file: !27, line: 695, type: !989)
!2593 = !DILocalVariable(name: "__r2l35", scope: !2591, file: !27, line: 695, type: !989)
!2594 = distinct !DIAssignID()
!2595 = !DILocation(line: 0, scope: !2585)
!2596 = !DILocation(line: 692, column: 5, scope: !2585)
!2597 = !DILocation(line: 0, scope: !2473, inlinedAt: !2598)
!2598 = distinct !DILocation(line: 694, column: 5, scope: !2585)
!2599 = !DILocation(line: 0, scope: !2480, inlinedAt: !2598)
!2600 = !DILocation(line: 664, column: 79, scope: !2480, inlinedAt: !2598)
!2601 = !DILocation(line: 664, column: 89, scope: !2480, inlinedAt: !2598)
!2602 = !DILocation(line: 664, column: 86, scope: !2480, inlinedAt: !2598, atomGroup: 3, atomRank: 2)
!2603 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !2598, atomGroup: 3, atomRank: 1)
!2604 = !DILocation(line: 664, column: 102, scope: !2480, inlinedAt: !2598)
!2605 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !2598)
!2606 = !DILocation(line: 664, column: 134, scope: !2480, inlinedAt: !2598)
!2607 = !DILocation(line: 664, column: 60, scope: !2480, inlinedAt: !2598, atomGroup: 2, atomRank: 2)
!2608 = !DILocation(line: 664, column: 164, scope: !2480, inlinedAt: !2598)
!2609 = !DILocation(line: 695, column: 32, scope: !2591)
!2610 = !DILocation(line: 0, scope: !2591)
!2611 = !DILocation(line: 695, column: 118, scope: !2591)
!2612 = !DILocation(line: 696, column: 1, scope: !2585)
!2613 = !DILocation(line: 696, column: 1, scope: !2585, atomGroup: 4, atomRank: 1)
!2614 = distinct !DISubprogram(name: "BtlOpp_GetPoseVec30", scope: !27, file: !27, line: 699, type: !2474, scopeLine: 699, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2615, keyInstructions: true)
!2615 = !{!2616, !2617, !2618, !2620}
!2616 = !DILocalVariable(name: "chr", arg: 1, scope: !2614, file: !27, line: 699, type: !654)
!2617 = !DILocalVariable(name: "out", arg: 2, scope: !2614, file: !27, line: 699, type: !989)
!2618 = !DILocalVariable(name: "__r2l36", scope: !2619, file: !27, line: 700, type: !989)
!2619 = distinct !DILexicalBlock(scope: !2614, file: !27, line: 700, column: 6)
!2620 = !DILocalVariable(name: "__r2l37", scope: !2619, file: !27, line: 700, type: !989)
!2621 = !DILocation(line: 0, scope: !2614)
!2622 = !DILocation(line: 700, column: 66, scope: !2619)
!2623 = !DILocation(line: 700, column: 76, scope: !2619)
!2624 = !DILocation(line: 700, column: 73, scope: !2619, atomGroup: 2, atomRank: 2)
!2625 = !DILocation(line: 700, column: 59, scope: !2619, atomGroup: 2, atomRank: 1)
!2626 = !DILocation(line: 700, column: 89, scope: !2619)
!2627 = !DILocation(line: 700, column: 59, scope: !2619)
!2628 = !DILocation(line: 700, column: 121, scope: !2619)
!2629 = !DILocation(line: 700, column: 47, scope: !2619)
!2630 = !DILocation(line: 700, column: 32, scope: !2619)
!2631 = !DILocation(line: 700, column: 151, scope: !2619, atomGroup: 1, atomRank: 2)
!2632 = !DILocation(line: 0, scope: !2619)
!2633 = !DILocation(line: 700, column: 188, scope: !2619)
!2634 = !DILocation(line: 701, column: 1, scope: !2614, atomGroup: 4, atomRank: 1)
!2635 = !DISubprogram(name: "Vec4_Copy", scope: !27, file: !27, line: 18, type: !2636, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2636 = !DISubroutineType(types: !2637)
!2637 = !{null, !989, !989}
!2638 = distinct !DISubprogram(name: "BtlOpp_GetVelocity", scope: !27, file: !27, line: 704, type: !2474, scopeLine: 704, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2639, keyInstructions: true)
!2639 = !{!2640, !2641, !2642, !2644}
!2640 = !DILocalVariable(name: "chr", arg: 1, scope: !2638, file: !27, line: 704, type: !654)
!2641 = !DILocalVariable(name: "out", arg: 2, scope: !2638, file: !27, line: 704, type: !989)
!2642 = !DILocalVariable(name: "__r2l38", scope: !2643, file: !27, line: 705, type: !989)
!2643 = distinct !DILexicalBlock(scope: !2638, file: !27, line: 705, column: 6)
!2644 = !DILocalVariable(name: "__r2l39", scope: !2643, file: !27, line: 705, type: !989)
!2645 = !DILocation(line: 0, scope: !2638)
!2646 = !DILocation(line: 705, column: 66, scope: !2643)
!2647 = !DILocation(line: 705, column: 76, scope: !2643)
!2648 = !DILocation(line: 705, column: 73, scope: !2643, atomGroup: 2, atomRank: 2)
!2649 = !DILocation(line: 705, column: 59, scope: !2643, atomGroup: 2, atomRank: 1)
!2650 = !DILocation(line: 705, column: 89, scope: !2643)
!2651 = !DILocation(line: 705, column: 59, scope: !2643)
!2652 = !DILocation(line: 705, column: 121, scope: !2643)
!2653 = !DILocation(line: 705, column: 47, scope: !2643)
!2654 = !DILocation(line: 705, column: 32, scope: !2643)
!2655 = !DILocation(line: 705, column: 151, scope: !2643, atomGroup: 1, atomRank: 2)
!2656 = !DILocation(line: 0, scope: !2643)
!2657 = !DILocation(line: 705, column: 186, scope: !2643)
!2658 = !DILocation(line: 706, column: 1, scope: !2638, atomGroup: 4, atomRank: 1)
!2659 = distinct !DISubprogram(name: "BtlOpp_GetDistance", scope: !27, file: !27, line: 709, type: !2560, scopeLine: 709, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2660, keyInstructions: true)
!2660 = !{!2661, !2662}
!2661 = !DILocalVariable(name: "chr", arg: 1, scope: !2659, file: !27, line: 709, type: !654)
!2662 = !DILocalVariable(name: "d", scope: !2659, file: !27, line: 710, type: !15)
!2663 = distinct !DIAssignID()
!2664 = distinct !DIAssignID()
!2665 = !DILocation(line: 0, scope: !2659)
!2666 = !DILocation(line: 710, column: 5, scope: !2659)
!2667 = !DILocation(line: 0, scope: !2585, inlinedAt: !2668)
!2668 = distinct !DILocation(line: 712, column: 5, scope: !2659)
!2669 = !DILocation(line: 692, column: 5, scope: !2585, inlinedAt: !2668)
!2670 = !DILocation(line: 0, scope: !2473, inlinedAt: !2671)
!2671 = distinct !DILocation(line: 694, column: 5, scope: !2585, inlinedAt: !2668)
!2672 = !DILocation(line: 0, scope: !2480, inlinedAt: !2671)
!2673 = !DILocation(line: 664, column: 79, scope: !2480, inlinedAt: !2671)
!2674 = !DILocation(line: 664, column: 89, scope: !2480, inlinedAt: !2671)
!2675 = !DILocation(line: 664, column: 86, scope: !2480, inlinedAt: !2671, atomGroup: 3, atomRank: 2)
!2676 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !2671, atomGroup: 3, atomRank: 1)
!2677 = !DILocation(line: 664, column: 102, scope: !2480, inlinedAt: !2671)
!2678 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !2671)
!2679 = !DILocation(line: 664, column: 134, scope: !2480, inlinedAt: !2671)
!2680 = !DILocation(line: 664, column: 60, scope: !2480, inlinedAt: !2671, atomGroup: 2, atomRank: 2)
!2681 = !DILocation(line: 664, column: 164, scope: !2480, inlinedAt: !2671)
!2682 = !DILocation(line: 695, column: 32, scope: !2591, inlinedAt: !2668)
!2683 = !DILocation(line: 0, scope: !2591, inlinedAt: !2668)
!2684 = !DILocation(line: 695, column: 118, scope: !2591, inlinedAt: !2668)
!2685 = !DILocation(line: 696, column: 1, scope: !2585, inlinedAt: !2668)
!2686 = !DILocation(line: 713, column: 12, scope: !2659, atomGroup: 2, atomRank: 2)
!2687 = !DILocation(line: 714, column: 1, scope: !2659)
!2688 = !DILocation(line: 713, column: 5, scope: !2659, atomGroup: 2, atomRank: 1)
!2689 = distinct !DISubprogram(name: "BtlOpp_GetDistanceXZ", scope: !27, file: !27, line: 717, type: !2560, scopeLine: 717, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2690, keyInstructions: true)
!2690 = !{!2691, !2692}
!2691 = !DILocalVariable(name: "chr", arg: 1, scope: !2689, file: !27, line: 717, type: !654)
!2692 = !DILocalVariable(name: "d", scope: !2689, file: !27, line: 718, type: !15)
!2693 = distinct !DIAssignID()
!2694 = distinct !DIAssignID()
!2695 = !DILocation(line: 0, scope: !2689)
!2696 = !DILocation(line: 718, column: 5, scope: !2689)
!2697 = !DILocation(line: 0, scope: !2585, inlinedAt: !2698)
!2698 = distinct !DILocation(line: 720, column: 5, scope: !2689)
!2699 = !DILocation(line: 692, column: 5, scope: !2585, inlinedAt: !2698)
!2700 = !DILocation(line: 0, scope: !2473, inlinedAt: !2701)
!2701 = distinct !DILocation(line: 694, column: 5, scope: !2585, inlinedAt: !2698)
!2702 = !DILocation(line: 0, scope: !2480, inlinedAt: !2701)
!2703 = !DILocation(line: 664, column: 79, scope: !2480, inlinedAt: !2701)
!2704 = !DILocation(line: 664, column: 89, scope: !2480, inlinedAt: !2701)
!2705 = !DILocation(line: 664, column: 86, scope: !2480, inlinedAt: !2701, atomGroup: 3, atomRank: 2)
!2706 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !2701, atomGroup: 3, atomRank: 1)
!2707 = !DILocation(line: 664, column: 102, scope: !2480, inlinedAt: !2701)
!2708 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !2701)
!2709 = !DILocation(line: 664, column: 134, scope: !2480, inlinedAt: !2701)
!2710 = !DILocation(line: 664, column: 60, scope: !2480, inlinedAt: !2701, atomGroup: 2, atomRank: 2)
!2711 = !DILocation(line: 664, column: 164, scope: !2480, inlinedAt: !2701)
!2712 = !DILocation(line: 695, column: 32, scope: !2591, inlinedAt: !2698)
!2713 = !DILocation(line: 0, scope: !2591, inlinedAt: !2698)
!2714 = !DILocation(line: 695, column: 118, scope: !2591, inlinedAt: !2698)
!2715 = !DILocation(line: 696, column: 1, scope: !2585, inlinedAt: !2698)
!2716 = !DILocation(line: 721, column: 12, scope: !2689, atomGroup: 2, atomRank: 2)
!2717 = !DILocation(line: 722, column: 1, scope: !2689)
!2718 = !DILocation(line: 721, column: 5, scope: !2689, atomGroup: 2, atomRank: 1)
!2719 = !DISubprogram(name: "BtlUtil_LengthXZ", scope: !27, file: !27, line: 24, type: !2471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2720 = distinct !DISubprogram(name: "BtlOpp_GetGapXZ", scope: !27, file: !27, line: 725, type: !2560, scopeLine: 725, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2721, keyInstructions: true)
!2721 = !{!2722, !2723}
!2722 = !DILocalVariable(name: "chr", arg: 1, scope: !2720, file: !27, line: 725, type: !654)
!2723 = !DILocalVariable(name: "d", scope: !2720, file: !27, line: 726, type: !1080)
!2724 = !DILocation(line: 0, scope: !2720)
!2725 = !DILocation(line: 726, column: 13, scope: !2720, atomGroup: 1, atomRank: 2)
!2726 = !DILocation(line: 728, column: 36, scope: !2720)
!2727 = !DILocation(line: 728, column: 10, scope: !2720)
!2728 = !DILocalVariable(name: "chr", arg: 1, scope: !2729, file: !27, line: 801, type: !654)
!2729 = distinct !DISubprogram(name: "BtlOpp_GetRadius", scope: !27, file: !27, line: 801, type: !2560, scopeLine: 801, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2730, keyInstructions: true)
!2730 = !{!2728}
!2731 = !DILocation(line: 0, scope: !2729, inlinedAt: !2732)
!2732 = distinct !DILocation(line: 729, column: 10, scope: !2720)
!2733 = !DILocation(line: 802, column: 52, scope: !2729, inlinedAt: !2732)
!2734 = !DILocation(line: 802, column: 62, scope: !2729, inlinedAt: !2732)
!2735 = !DILocation(line: 802, column: 59, scope: !2729, inlinedAt: !2732, atomGroup: 2, atomRank: 2)
!2736 = !DILocation(line: 802, column: 45, scope: !2729, inlinedAt: !2732, atomGroup: 2, atomRank: 1)
!2737 = !DILocation(line: 802, column: 75, scope: !2729, inlinedAt: !2732)
!2738 = !DILocation(line: 802, column: 45, scope: !2729, inlinedAt: !2732)
!2739 = !DILocation(line: 802, column: 107, scope: !2729, inlinedAt: !2732)
!2740 = !DILocation(line: 728, column: 7, scope: !2720, atomGroup: 2, atomRank: 2)
!2741 = !DILocation(line: 802, column: 33, scope: !2729, inlinedAt: !2732)
!2742 = !DILocation(line: 802, column: 136, scope: !2729, inlinedAt: !2732)
!2743 = !DILocation(line: 802, column: 12, scope: !2729, inlinedAt: !2732, atomGroup: 1, atomRank: 2)
!2744 = !DILocation(line: 729, column: 7, scope: !2720, atomGroup: 3, atomRank: 2)
!2745 = !DILocation(line: 730, column: 12, scope: !2720, atomGroup: 5, atomRank: 2)
!2746 = !DILocation(line: 730, column: 5, scope: !2720, atomGroup: 5, atomRank: 1)
!2747 = !DISubprogram(name: "BtlCharApi_GetRadius", scope: !27, file: !27, line: 41, type: !2748, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2748 = !DISubroutineType(types: !2749)
!2749 = !{!1080, !28}
!2750 = !DILocation(line: 0, scope: !2729)
!2751 = !DILocation(line: 802, column: 52, scope: !2729)
!2752 = !DILocation(line: 802, column: 62, scope: !2729)
!2753 = !DILocation(line: 802, column: 59, scope: !2729, atomGroup: 2, atomRank: 2)
!2754 = !DILocation(line: 802, column: 45, scope: !2729, atomGroup: 2, atomRank: 1)
!2755 = !DILocation(line: 802, column: 75, scope: !2729)
!2756 = !DILocation(line: 802, column: 45, scope: !2729)
!2757 = !DILocation(line: 802, column: 107, scope: !2729)
!2758 = !DILocation(line: 802, column: 33, scope: !2729)
!2759 = !DILocation(line: 802, column: 136, scope: !2729)
!2760 = !DILocation(line: 802, column: 12, scope: !2729, atomGroup: 1, atomRank: 2)
!2761 = !DILocation(line: 802, column: 5, scope: !2729, atomGroup: 1, atomRank: 1)
!2762 = !DISubprogram(name: "BtlUtil_MaxF", scope: !27, file: !27, line: 25, type: !2763, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2763 = !DISubroutineType(types: !2764)
!2764 = !{!1080, !1080, !1080}
!2765 = distinct !DISubprogram(name: "BtlOpp_GetYaw", scope: !27, file: !27, line: 734, type: !2560, scopeLine: 734, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2766, keyInstructions: true)
!2766 = !{!2767, !2768}
!2767 = !DILocalVariable(name: "chr", arg: 1, scope: !2765, file: !27, line: 734, type: !654)
!2768 = !DILocalVariable(name: "d", scope: !2765, file: !27, line: 735, type: !15)
!2769 = distinct !DIAssignID()
!2770 = distinct !DIAssignID()
!2771 = !DILocation(line: 0, scope: !2765)
!2772 = !DILocation(line: 735, column: 5, scope: !2765)
!2773 = !DILocation(line: 0, scope: !2585, inlinedAt: !2774)
!2774 = distinct !DILocation(line: 737, column: 5, scope: !2765)
!2775 = !DILocation(line: 692, column: 5, scope: !2585, inlinedAt: !2774)
!2776 = !DILocation(line: 0, scope: !2473, inlinedAt: !2777)
!2777 = distinct !DILocation(line: 694, column: 5, scope: !2585, inlinedAt: !2774)
!2778 = !DILocation(line: 0, scope: !2480, inlinedAt: !2777)
!2779 = !DILocation(line: 664, column: 79, scope: !2480, inlinedAt: !2777)
!2780 = !DILocation(line: 664, column: 89, scope: !2480, inlinedAt: !2777)
!2781 = !DILocation(line: 664, column: 86, scope: !2480, inlinedAt: !2777, atomGroup: 3, atomRank: 2)
!2782 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !2777, atomGroup: 3, atomRank: 1)
!2783 = !DILocation(line: 664, column: 102, scope: !2480, inlinedAt: !2777)
!2784 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !2777)
!2785 = !DILocation(line: 664, column: 134, scope: !2480, inlinedAt: !2777)
!2786 = !DILocation(line: 664, column: 60, scope: !2480, inlinedAt: !2777, atomGroup: 2, atomRank: 2)
!2787 = !DILocation(line: 664, column: 164, scope: !2480, inlinedAt: !2777)
!2788 = !DILocation(line: 695, column: 32, scope: !2591, inlinedAt: !2774)
!2789 = !DILocation(line: 0, scope: !2591, inlinedAt: !2774)
!2790 = !DILocation(line: 695, column: 118, scope: !2591, inlinedAt: !2774)
!2791 = !DILocation(line: 696, column: 1, scope: !2585, inlinedAt: !2774)
!2792 = !DILocation(line: 738, column: 27, scope: !2793)
!2793 = distinct !DILexicalBlock(scope: !2765, file: !27, line: 738, column: 9)
!2794 = !DILocation(line: 738, column: 9, scope: !2793)
!2795 = !DILocation(line: 738, column: 30, scope: !2793, atomGroup: 1, atomRank: 2)
!2796 = !DILocation(line: 738, column: 46, scope: !2793, atomGroup: 1, atomRank: 1)
!2797 = !DILocation(line: 741, column: 12, scope: !2765, atomGroup: 4, atomRank: 2)
!2798 = !DILocation(line: 741, column: 5, scope: !2765, atomGroup: 4, atomRank: 1)
!2799 = !DILocation(line: 742, column: 1, scope: !2765)
!2800 = !DILocation(line: 742, column: 1, scope: !2765, atomGroup: 5, atomRank: 1)
!2801 = !DISubprogram(name: "Port_atan2f", scope: !27, file: !27, line: 16, type: !2802, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2802 = !DISubroutineType(types: !2803)
!2803 = !{!20, !1080, !1080}
!2804 = distinct !DISubprogram(name: "BtlOpp_GetYawFromFacing", scope: !27, file: !27, line: 745, type: !2560, scopeLine: 745, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2805, keyInstructions: true)
!2805 = !{!2806, !2807, !2808}
!2806 = !DILocalVariable(name: "chr", arg: 1, scope: !2804, file: !27, line: 745, type: !654)
!2807 = !DILocalVariable(name: "yaw", scope: !2804, file: !27, line: 746, type: !1080)
!2808 = !DILocalVariable(name: "pose", scope: !2804, file: !27, line: 747, type: !2809)
!2809 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1069, size: 32)
!2810 = !DILocation(line: 0, scope: !2804)
!2811 = !DILocation(line: 746, column: 15, scope: !2804, atomGroup: 1, atomRank: 2)
!2812 = !DILocation(line: 747, column: 41, scope: !2804, atomGroup: 2, atomRank: 3)
!2813 = !DILocation(line: 747, column: 41, scope: !2804, atomGroup: 2, atomRank: 2)
!2814 = !DILocation(line: 749, column: 64, scope: !2804)
!2815 = !DILocation(line: 749, column: 68, scope: !2804)
!2816 = !DILocation(line: 749, column: 89, scope: !2804)
!2817 = !DILocation(line: 749, column: 66, scope: !2804)
!2818 = !DILocation(line: 749, column: 36, scope: !2804)
!2819 = !DILocation(line: 749, column: 34, scope: !2804)
!2820 = !DILocation(line: 749, column: 12, scope: !2804, atomGroup: 4, atomRank: 2)
!2821 = !DILocation(line: 749, column: 5, scope: !2804, atomGroup: 4, atomRank: 1)
!2822 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !27, file: !27, line: 23, type: !2823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2823 = !DISubroutineType(types: !2824)
!2824 = !{!1080, !1080}
!2825 = distinct !DISubprogram(name: "BtlOpp_GetYawFromItsFacing", scope: !27, file: !27, line: 753, type: !2560, scopeLine: 753, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2826, keyInstructions: true)
!2826 = !{!2827, !2828}
!2827 = !DILocalVariable(name: "chr", arg: 1, scope: !2825, file: !27, line: 753, type: !654)
!2828 = !DILocalVariable(name: "yaw", scope: !2825, file: !27, line: 754, type: !1080)
!2829 = distinct !DIAssignID()
!2830 = !DILocation(line: 0, scope: !2825)
!2831 = !DILocation(line: 754, column: 15, scope: !2825, atomGroup: 1, atomRank: 2)
!2832 = !DILocation(line: 0, scope: !2559, inlinedAt: !2833)
!2833 = distinct !DILocation(line: 756, column: 36, scope: !2825)
!2834 = !DILocation(line: 684, column: 5, scope: !2559, inlinedAt: !2833)
!2835 = !DILocation(line: 0, scope: !2566, inlinedAt: !2833)
!2836 = !DILocation(line: 686, column: 80, scope: !2566, inlinedAt: !2833)
!2837 = !DILocation(line: 686, column: 90, scope: !2566, inlinedAt: !2833)
!2838 = !DILocation(line: 686, column: 87, scope: !2566, inlinedAt: !2833, atomGroup: 3, atomRank: 2)
!2839 = !DILocation(line: 686, column: 73, scope: !2566, inlinedAt: !2833, atomGroup: 3, atomRank: 1)
!2840 = !DILocation(line: 686, column: 103, scope: !2566, inlinedAt: !2833)
!2841 = !DILocation(line: 686, column: 73, scope: !2566, inlinedAt: !2833)
!2842 = !DILocation(line: 686, column: 135, scope: !2566, inlinedAt: !2833)
!2843 = !DILocation(line: 686, column: 61, scope: !2566, inlinedAt: !2833, atomGroup: 2, atomRank: 2)
!2844 = !DILocation(line: 686, column: 165, scope: !2566, inlinedAt: !2833)
!2845 = !DILocation(line: 687, column: 16, scope: !2559, inlinedAt: !2833)
!2846 = !DILocation(line: 687, column: 16, scope: !2559, inlinedAt: !2833, atomGroup: 5, atomRank: 2)
!2847 = !DILocation(line: 688, column: 1, scope: !2559, inlinedAt: !2833)
!2848 = !DILocation(line: 756, column: 34, scope: !2825)
!2849 = !DILocation(line: 756, column: 12, scope: !2825, atomGroup: 3, atomRank: 2)
!2850 = !DILocation(line: 756, column: 5, scope: !2825, atomGroup: 3, atomRank: 1)
!2851 = distinct !DISubprogram(name: "BtlOpp_GetPitch", scope: !27, file: !27, line: 760, type: !2560, scopeLine: 760, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2852, keyInstructions: true)
!2852 = !{!2853, !2854, !2855, !2856}
!2853 = !DILocalVariable(name: "chr", arg: 1, scope: !2851, file: !27, line: 760, type: !654)
!2854 = !DILocalVariable(name: "d", scope: !2851, file: !27, line: 761, type: !15)
!2855 = !DILocalVariable(name: "len", scope: !2851, file: !27, line: 762, type: !1080)
!2856 = !DILocalVariable(name: "pitch", scope: !2851, file: !27, line: 763, type: !1080)
!2857 = distinct !DIAssignID()
!2858 = distinct !DIAssignID()
!2859 = !DILocation(line: 0, scope: !2851)
!2860 = !DILocation(line: 761, column: 5, scope: !2851)
!2861 = !DILocation(line: 0, scope: !2585, inlinedAt: !2862)
!2862 = distinct !DILocation(line: 765, column: 5, scope: !2851)
!2863 = !DILocation(line: 692, column: 5, scope: !2585, inlinedAt: !2862)
!2864 = !DILocation(line: 0, scope: !2473, inlinedAt: !2865)
!2865 = distinct !DILocation(line: 694, column: 5, scope: !2585, inlinedAt: !2862)
!2866 = !DILocation(line: 0, scope: !2480, inlinedAt: !2865)
!2867 = !DILocation(line: 664, column: 79, scope: !2480, inlinedAt: !2865)
!2868 = !DILocation(line: 664, column: 89, scope: !2480, inlinedAt: !2865)
!2869 = !DILocation(line: 664, column: 86, scope: !2480, inlinedAt: !2865, atomGroup: 3, atomRank: 2)
!2870 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !2865, atomGroup: 3, atomRank: 1)
!2871 = !DILocation(line: 664, column: 102, scope: !2480, inlinedAt: !2865)
!2872 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !2865)
!2873 = !DILocation(line: 664, column: 134, scope: !2480, inlinedAt: !2865)
!2874 = !DILocation(line: 664, column: 60, scope: !2480, inlinedAt: !2865, atomGroup: 2, atomRank: 2)
!2875 = !DILocation(line: 664, column: 164, scope: !2480, inlinedAt: !2865)
!2876 = !DILocation(line: 695, column: 32, scope: !2591, inlinedAt: !2862)
!2877 = !DILocation(line: 0, scope: !2591, inlinedAt: !2862)
!2878 = !DILocation(line: 695, column: 118, scope: !2591, inlinedAt: !2862)
!2879 = !DILocation(line: 696, column: 1, scope: !2585, inlinedAt: !2862)
!2880 = !DILocation(line: 766, column: 11, scope: !2851, atomGroup: 1, atomRank: 2)
!2881 = !DILocation(line: 768, column: 23, scope: !2882, atomGroup: 3, atomRank: 2)
!2882 = distinct !DILexicalBlock(scope: !2851, file: !27, line: 768, column: 9)
!2883 = !DILocation(line: 768, column: 23, scope: !2882, atomGroup: 3, atomRank: 1)
!2884 = !DILocation(line: 769, column: 42, scope: !2885)
!2885 = distinct !DILexicalBlock(scope: !2882, file: !27, line: 768, column: 30)
!2886 = !DILocation(line: 769, column: 9, scope: !2885)
!2887 = !DILocation(line: 770, column: 31, scope: !2885)
!2888 = !DILocation(line: 770, column: 18, scope: !2885)
!2889 = !DILocation(line: 770, column: 17, scope: !2885, atomGroup: 4, atomRank: 2)
!2890 = !DILocation(line: 771, column: 5, scope: !2885)
!2891 = !DILocation(line: 773, column: 1, scope: !2851)
!2892 = !DILocation(line: 772, column: 5, scope: !2851, atomGroup: 6, atomRank: 1)
!2893 = !DISubprogram(name: "Vec4_Scale", scope: !27, file: !27, line: 20, type: !2894, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2894 = !DISubroutineType(types: !2895)
!2895 = !{null, !989, !989, !1080}
!2896 = !DISubprogram(name: "Mathf_Asin", scope: !27, file: !27, line: 17, type: !2823, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2897 = distinct !DISubprogram(name: "BtlOpp_GetPitchAdjusted", scope: !27, file: !27, line: 776, type: !2560, scopeLine: 776, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2898, keyInstructions: true)
!2898 = !{!2899, !2900, !2901, !2902}
!2899 = !DILocalVariable(name: "chr", arg: 1, scope: !2897, file: !27, line: 776, type: !654)
!2900 = !DILocalVariable(name: "d", scope: !2897, file: !27, line: 777, type: !15)
!2901 = !DILocalVariable(name: "len", scope: !2897, file: !27, line: 778, type: !1080)
!2902 = !DILocalVariable(name: "pitch", scope: !2897, file: !27, line: 779, type: !1080)
!2903 = distinct !DIAssignID()
!2904 = distinct !DIAssignID()
!2905 = !DILocation(line: 0, scope: !2897)
!2906 = !DILocation(line: 777, column: 5, scope: !2897)
!2907 = !DILocation(line: 0, scope: !2585, inlinedAt: !2908)
!2908 = distinct !DILocation(line: 781, column: 5, scope: !2897)
!2909 = !DILocation(line: 692, column: 5, scope: !2585, inlinedAt: !2908)
!2910 = !DILocation(line: 0, scope: !2473, inlinedAt: !2911)
!2911 = distinct !DILocation(line: 694, column: 5, scope: !2585, inlinedAt: !2908)
!2912 = !DILocation(line: 0, scope: !2480, inlinedAt: !2911)
!2913 = !DILocation(line: 664, column: 79, scope: !2480, inlinedAt: !2911)
!2914 = !DILocation(line: 664, column: 89, scope: !2480, inlinedAt: !2911)
!2915 = !DILocation(line: 664, column: 86, scope: !2480, inlinedAt: !2911, atomGroup: 3, atomRank: 2)
!2916 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !2911, atomGroup: 3, atomRank: 1)
!2917 = !DILocation(line: 664, column: 102, scope: !2480, inlinedAt: !2911)
!2918 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !2911)
!2919 = !DILocation(line: 664, column: 134, scope: !2480, inlinedAt: !2911)
!2920 = !DILocation(line: 664, column: 60, scope: !2480, inlinedAt: !2911, atomGroup: 2, atomRank: 2)
!2921 = !DILocation(line: 664, column: 164, scope: !2480, inlinedAt: !2911)
!2922 = !DILocation(line: 695, column: 32, scope: !2591, inlinedAt: !2908)
!2923 = !DILocation(line: 0, scope: !2591, inlinedAt: !2908)
!2924 = !DILocation(line: 695, column: 118, scope: !2591, inlinedAt: !2908)
!2925 = !DILocation(line: 696, column: 1, scope: !2585, inlinedAt: !2908)
!2926 = !DILocation(line: 782, column: 12, scope: !2897)
!2927 = !DILocation(line: 782, column: 7, scope: !2897)
!2928 = !DILocation(line: 782, column: 9, scope: !2897)
!2929 = !DILocation(line: 782, column: 9, scope: !2897, atomGroup: 1, atomRank: 2)
!2930 = !DILocation(line: 782, column: 9, scope: !2897, atomGroup: 1, atomRank: 1)
!2931 = distinct !DIAssignID()
!2932 = !DILocation(line: 783, column: 11, scope: !2897, atomGroup: 2, atomRank: 2)
!2933 = !DILocation(line: 785, column: 23, scope: !2934, atomGroup: 4, atomRank: 2)
!2934 = distinct !DILexicalBlock(scope: !2897, file: !27, line: 785, column: 9)
!2935 = !DILocation(line: 785, column: 23, scope: !2934, atomGroup: 4, atomRank: 1)
!2936 = !DILocation(line: 786, column: 42, scope: !2937)
!2937 = distinct !DILexicalBlock(scope: !2934, file: !27, line: 785, column: 30)
!2938 = !DILocation(line: 786, column: 9, scope: !2937)
!2939 = !DILocation(line: 787, column: 31, scope: !2937)
!2940 = !DILocation(line: 787, column: 18, scope: !2937)
!2941 = !DILocation(line: 787, column: 17, scope: !2937, atomGroup: 5, atomRank: 2)
!2942 = !DILocation(line: 788, column: 5, scope: !2937)
!2943 = !DILocation(line: 790, column: 1, scope: !2897)
!2944 = !DILocation(line: 789, column: 5, scope: !2897, atomGroup: 7, atomRank: 1)
!2945 = distinct !DISubprogram(name: "BtlOpp_GetHalfHeightDiff", scope: !27, file: !27, line: 793, type: !2560, scopeLine: 793, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2946, keyInstructions: true)
!2946 = !{!2947, !2948, !2949}
!2947 = !DILocalVariable(name: "chr", arg: 1, scope: !2945, file: !27, line: 793, type: !654)
!2948 = !DILocalVariable(name: "opp", scope: !2945, file: !27, line: 794, type: !348)
!2949 = !DILocalVariable(name: "own", scope: !2945, file: !27, line: 795, type: !1080)
!2950 = !DILocation(line: 0, scope: !2945)
!2951 = !DILocation(line: 794, column: 58, scope: !2945)
!2952 = !DILocation(line: 794, column: 68, scope: !2945)
!2953 = !DILocation(line: 794, column: 65, scope: !2945, atomGroup: 2, atomRank: 2)
!2954 = !DILocation(line: 794, column: 51, scope: !2945, atomGroup: 2, atomRank: 1)
!2955 = !DILocation(line: 794, column: 81, scope: !2945)
!2956 = !DILocation(line: 794, column: 51, scope: !2945)
!2957 = !DILocation(line: 794, column: 113, scope: !2945)
!2958 = !DILocation(line: 794, column: 39, scope: !2945, atomGroup: 1, atomRank: 3)
!2959 = !DILocation(line: 794, column: 39, scope: !2945, atomGroup: 1, atomRank: 2)
!2960 = !DILocation(line: 795, column: 41, scope: !2945)
!2961 = !DILocation(line: 795, column: 15, scope: !2945, atomGroup: 3, atomRank: 2)
!2962 = !DILocation(line: 797, column: 16, scope: !2945)
!2963 = !DILocation(line: 797, column: 60, scope: !2945)
!2964 = !DILocation(line: 797, column: 34, scope: !2945)
!2965 = !DILocation(line: 797, column: 67, scope: !2945)
!2966 = !DILocation(line: 797, column: 32, scope: !2945, atomGroup: 5, atomRank: 2)
!2967 = !DILocation(line: 797, column: 5, scope: !2945, atomGroup: 5, atomRank: 1)
!2968 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !27, file: !27, line: 37, type: !2748, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2969 = distinct !DISubprogram(name: "BtlOpp_GetParamByte2", scope: !27, file: !27, line: 806, type: !886, scopeLine: 806, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2970, keyInstructions: true)
!2970 = !{!2971}
!2971 = !DILocalVariable(name: "chr", arg: 1, scope: !2969, file: !27, line: 806, type: !654)
!2972 = !DILocation(line: 0, scope: !2969)
!2973 = !DILocation(line: 807, column: 48, scope: !2969)
!2974 = !DILocation(line: 807, column: 58, scope: !2969)
!2975 = !DILocation(line: 807, column: 55, scope: !2969, atomGroup: 2, atomRank: 2)
!2976 = !DILocation(line: 807, column: 41, scope: !2969, atomGroup: 2, atomRank: 1)
!2977 = !DILocation(line: 807, column: 71, scope: !2969)
!2978 = !DILocation(line: 807, column: 41, scope: !2969)
!2979 = !DILocation(line: 807, column: 103, scope: !2969)
!2980 = !DILocation(line: 807, column: 29, scope: !2969)
!2981 = !DILocation(line: 807, column: 12, scope: !2969, atomGroup: 1, atomRank: 2)
!2982 = !DILocation(line: 807, column: 5, scope: !2969, atomGroup: 1, atomRank: 1)
!2983 = !DISubprogram(name: "BtlParam_GetUnk2", scope: !27, file: !27, line: 44, type: !886, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2984 = distinct !DISubprogram(name: "BtlOpp_GetHeight", scope: !27, file: !27, line: 811, type: !2560, scopeLine: 811, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2985, keyInstructions: true)
!2985 = !{!2986}
!2986 = !DILocalVariable(name: "chr", arg: 1, scope: !2984, file: !27, line: 811, type: !654)
!2987 = !DILocation(line: 0, scope: !2984)
!2988 = !DILocation(line: 812, column: 52, scope: !2984)
!2989 = !DILocation(line: 812, column: 62, scope: !2984)
!2990 = !DILocation(line: 812, column: 59, scope: !2984, atomGroup: 2, atomRank: 2)
!2991 = !DILocation(line: 812, column: 45, scope: !2984, atomGroup: 2, atomRank: 1)
!2992 = !DILocation(line: 812, column: 75, scope: !2984)
!2993 = !DILocation(line: 812, column: 45, scope: !2984)
!2994 = !DILocation(line: 812, column: 107, scope: !2984)
!2995 = !DILocation(line: 812, column: 33, scope: !2984)
!2996 = !DILocation(line: 812, column: 136, scope: !2984)
!2997 = !DILocation(line: 812, column: 12, scope: !2984, atomGroup: 1, atomRank: 2)
!2998 = !DILocation(line: 812, column: 5, scope: !2984, atomGroup: 1, atomRank: 1)
!2999 = distinct !DISubprogram(name: "BtlOpp_GetObjUnkFFC", scope: !27, file: !27, line: 816, type: !2560, scopeLine: 816, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3000, keyInstructions: true)
!3000 = !{!3001}
!3001 = !DILocalVariable(name: "chr", arg: 1, scope: !2999, file: !27, line: 816, type: !654)
!3002 = !DILocation(line: 0, scope: !2999)
!3003 = !DILocation(line: 817, column: 58, scope: !2999)
!3004 = !DILocation(line: 817, column: 68, scope: !2999)
!3005 = !DILocation(line: 817, column: 65, scope: !2999, atomGroup: 2, atomRank: 2)
!3006 = !DILocation(line: 817, column: 51, scope: !2999, atomGroup: 2, atomRank: 1)
!3007 = !DILocation(line: 817, column: 81, scope: !2999)
!3008 = !DILocation(line: 817, column: 51, scope: !2999)
!3009 = !DILocation(line: 817, column: 113, scope: !2999)
!3010 = !DILocation(line: 817, column: 39, scope: !2999)
!3011 = !DILocation(line: 817, column: 142, scope: !2999)
!3012 = !DILocation(line: 817, column: 12, scope: !2999, atomGroup: 1, atomRank: 2)
!3013 = !DILocation(line: 817, column: 5, scope: !2999, atomGroup: 1, atomRank: 1)
!3014 = !DISubprogram(name: "BtlCharApi_GetCenterHeight", scope: !27, file: !27, line: 39, type: !2748, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3015 = distinct !DISubprogram(name: "BtlOpp_GetParamWord0", scope: !27, file: !27, line: 821, type: !886, scopeLine: 821, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3016, keyInstructions: true)
!3016 = !{!3017}
!3017 = !DILocalVariable(name: "chr", arg: 1, scope: !3015, file: !27, line: 821, type: !654)
!3018 = !DILocation(line: 0, scope: !3015)
!3019 = !DILocation(line: 822, column: 48, scope: !3015)
!3020 = !DILocation(line: 822, column: 58, scope: !3015)
!3021 = !DILocation(line: 822, column: 55, scope: !3015, atomGroup: 2, atomRank: 2)
!3022 = !DILocation(line: 822, column: 41, scope: !3015, atomGroup: 2, atomRank: 1)
!3023 = !DILocation(line: 822, column: 71, scope: !3015)
!3024 = !DILocation(line: 822, column: 41, scope: !3015)
!3025 = !DILocation(line: 822, column: 103, scope: !3015)
!3026 = !DILocation(line: 822, column: 29, scope: !3015)
!3027 = !DILocation(line: 822, column: 12, scope: !3015, atomGroup: 1, atomRank: 2)
!3028 = !DILocation(line: 822, column: 5, scope: !3015, atomGroup: 1, atomRank: 1)
!3029 = !DISubprogram(name: "BtlParam_GetUnk0", scope: !27, file: !27, line: 43, type: !886, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3030 = distinct !DISubprogram(name: "BtlOpp_GetPlayer", scope: !27, file: !27, line: 826, type: !886, scopeLine: 826, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3031, keyInstructions: true)
!3031 = !{!3032}
!3032 = !DILocalVariable(name: "chr", arg: 1, scope: !3030, file: !27, line: 826, type: !654)
!3033 = !DILocation(line: 0, scope: !3030)
!3034 = !DILocation(line: 827, column: 31, scope: !3030)
!3035 = !DILocation(line: 827, column: 41, scope: !3030)
!3036 = !DILocation(line: 827, column: 38, scope: !3030, atomGroup: 2, atomRank: 2)
!3037 = !DILocation(line: 827, column: 24, scope: !3030, atomGroup: 2, atomRank: 1)
!3038 = !DILocation(line: 827, column: 54, scope: !3030)
!3039 = !DILocation(line: 827, column: 24, scope: !3030)
!3040 = !DILocation(line: 827, column: 86, scope: !3030)
!3041 = !DILocation(line: 827, column: 12, scope: !3030)
!3042 = !DILocation(line: 827, column: 115, scope: !3030, atomGroup: 1, atomRank: 2)
!3043 = !DILocation(line: 827, column: 5, scope: !3030, atomGroup: 1, atomRank: 1)
!3044 = distinct !DISubprogram(name: "BtlOpp_GetObjId", scope: !27, file: !27, line: 831, type: !886, scopeLine: 831, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3045, keyInstructions: true)
!3045 = !{!3046}
!3046 = !DILocalVariable(name: "chr", arg: 1, scope: !3044, file: !27, line: 831, type: !654)
!3047 = !DILocation(line: 0, scope: !3044)
!3048 = !DILocation(line: 832, column: 31, scope: !3044)
!3049 = !DILocation(line: 832, column: 41, scope: !3044)
!3050 = !DILocation(line: 832, column: 38, scope: !3044, atomGroup: 2, atomRank: 2)
!3051 = !DILocation(line: 832, column: 24, scope: !3044, atomGroup: 2, atomRank: 1)
!3052 = !DILocation(line: 832, column: 54, scope: !3044)
!3053 = !DILocation(line: 832, column: 24, scope: !3044)
!3054 = !DILocation(line: 832, column: 86, scope: !3044)
!3055 = !DILocation(line: 832, column: 12, scope: !3044)
!3056 = !DILocation(line: 832, column: 115, scope: !3044)
!3057 = !DILocation(line: 832, column: 115, scope: !3044, atomGroup: 1, atomRank: 2)
!3058 = !DILocation(line: 832, column: 5, scope: !3044, atomGroup: 1, atomRank: 1)
!3059 = distinct !DISubprogram(name: "BtlOpp_GetObj", scope: !27, file: !27, line: 836, type: !3060, scopeLine: 836, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3062, keyInstructions: true)
!3060 = !DISubroutineType(types: !3061)
!3061 = !{!591, !654}
!3062 = !{!3063}
!3063 = !DILocalVariable(name: "chr", arg: 1, scope: !3059, file: !27, line: 836, type: !654)
!3064 = !DILocation(line: 0, scope: !3059)
!3065 = !DILocation(line: 837, column: 46, scope: !3059)
!3066 = !DILocation(line: 837, column: 56, scope: !3059)
!3067 = !DILocation(line: 837, column: 53, scope: !3059, atomGroup: 2, atomRank: 2)
!3068 = !DILocation(line: 837, column: 39, scope: !3059, atomGroup: 2, atomRank: 1)
!3069 = !DILocation(line: 837, column: 69, scope: !3059)
!3070 = !DILocation(line: 837, column: 39, scope: !3059)
!3071 = !DILocation(line: 837, column: 101, scope: !3059)
!3072 = !DILocation(line: 837, column: 27, scope: !3059)
!3073 = !DILocation(line: 837, column: 12, scope: !3059, atomGroup: 1, atomRank: 2)
!3074 = !DILocation(line: 837, column: 5, scope: !3059, atomGroup: 1, atomRank: 1)
!3075 = !DISubprogram(name: "BtlChar_GetObj", scope: !27, file: !27, line: 28, type: !3060, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3076 = distinct !DISubprogram(name: "BtlOpp_GetSeenAction", scope: !27, file: !27, line: 841, type: !886, scopeLine: 841, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3077, keyInstructions: true)
!3077 = !{!3078, !3079}
!3078 = !DILocalVariable(name: "chr", arg: 1, scope: !3076, file: !27, line: 841, type: !654)
!3079 = !DILocalVariable(name: "opp", scope: !3076, file: !27, line: 842, type: !348)
!3080 = !DILocation(line: 0, scope: !3076)
!3081 = !DILocation(line: 842, column: 58, scope: !3076)
!3082 = !DILocation(line: 842, column: 68, scope: !3076)
!3083 = !DILocation(line: 842, column: 65, scope: !3076, atomGroup: 2, atomRank: 2)
!3084 = !DILocation(line: 842, column: 51, scope: !3076, atomGroup: 2, atomRank: 1)
!3085 = !DILocation(line: 842, column: 81, scope: !3076)
!3086 = !DILocation(line: 842, column: 51, scope: !3076)
!3087 = !DILocation(line: 842, column: 113, scope: !3076)
!3088 = !DILocation(line: 842, column: 39, scope: !3076, atomGroup: 1, atomRank: 3)
!3089 = !DILocation(line: 842, column: 39, scope: !3076, atomGroup: 1, atomRank: 2)
!3090 = !DILocation(line: 844, column: 9, scope: !3091)
!3091 = distinct !DILexicalBlock(scope: !3076, file: !27, line: 844, column: 9)
!3092 = !DILocation(line: 844, column: 31, scope: !3091, atomGroup: 3, atomRank: 2)
!3093 = !DILocation(line: 844, column: 35, scope: !3091, atomGroup: 3, atomRank: 1)
!3094 = !DILocation(line: 844, column: 38, scope: !3091)
!3095 = !DILocation(line: 844, column: 60, scope: !3091, atomGroup: 4, atomRank: 2)
!3096 = !DILocation(line: 844, column: 35, scope: !3091, atomGroup: 4, atomRank: 1)
!3097 = !DILocation(line: 845, column: 21, scope: !3098)
!3098 = distinct !DILexicalBlock(scope: !3091, file: !27, line: 844, column: 65)
!3099 = !DILocation(line: 845, column: 21, scope: !3098, atomGroup: 5, atomRank: 2)
!3100 = !DILocation(line: 845, column: 9, scope: !3098, atomGroup: 5, atomRank: 1)
!3101 = !DILocation(line: 847, column: 12, scope: !3076, atomGroup: 6, atomRank: 2)
!3102 = !DILocation(line: 847, column: 5, scope: !3076, atomGroup: 6, atomRank: 1)
!3103 = !DILocation(line: 848, column: 1, scope: !3076, atomGroup: 7, atomRank: 1)
!3104 = !DISubprogram(name: "BtlChar_GetStage", scope: !350, file: !350, line: 224, type: !3105, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3105 = !DISubroutineType(types: !3106)
!3106 = !{!5, !654}
!3107 = distinct !DISubprogram(name: "BtlOpp_GetSeenUnk964", scope: !27, file: !27, line: 851, type: !886, scopeLine: 851, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3108, keyInstructions: true)
!3108 = !{!3109, !3110}
!3109 = !DILocalVariable(name: "chr", arg: 1, scope: !3107, file: !27, line: 851, type: !654)
!3110 = !DILocalVariable(name: "opp", scope: !3107, file: !27, line: 852, type: !348)
!3111 = !DILocation(line: 0, scope: !3107)
!3112 = !DILocation(line: 852, column: 58, scope: !3107)
!3113 = !DILocation(line: 852, column: 68, scope: !3107)
!3114 = !DILocation(line: 852, column: 65, scope: !3107, atomGroup: 2, atomRank: 2)
!3115 = !DILocation(line: 852, column: 51, scope: !3107, atomGroup: 2, atomRank: 1)
!3116 = !DILocation(line: 852, column: 81, scope: !3107)
!3117 = !DILocation(line: 852, column: 51, scope: !3107)
!3118 = !DILocation(line: 852, column: 113, scope: !3107)
!3119 = !DILocation(line: 852, column: 39, scope: !3107, atomGroup: 1, atomRank: 3)
!3120 = !DILocation(line: 854, column: 9, scope: !3121)
!3121 = distinct !DILexicalBlock(scope: !3107, file: !27, line: 854, column: 9)
!3122 = !DILocation(line: 854, column: 31, scope: !3121, atomGroup: 3, atomRank: 2)
!3123 = !DILocation(line: 854, column: 35, scope: !3121, atomGroup: 3, atomRank: 1)
!3124 = !DILocation(line: 854, column: 38, scope: !3121)
!3125 = !DILocation(line: 854, column: 60, scope: !3121, atomGroup: 4, atomRank: 2)
!3126 = !DILocation(line: 854, column: 35, scope: !3121, atomGroup: 4, atomRank: 1)
!3127 = !DILocation(line: 852, column: 39, scope: !3107, atomGroup: 1, atomRank: 2)
!3128 = !DILocation(line: 858, column: 1, scope: !3107, atomGroup: 7, atomRank: 1)
!3129 = distinct !DISubprogram(name: "BtlOpp_GetObjUnkFF8", scope: !27, file: !27, line: 861, type: !2560, scopeLine: 861, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3130, keyInstructions: true)
!3130 = !{!3131}
!3131 = !DILocalVariable(name: "chr", arg: 1, scope: !3129, file: !27, line: 861, type: !654)
!3132 = !DILocation(line: 0, scope: !3129)
!3133 = !DILocation(line: 862, column: 56, scope: !3129)
!3134 = !DILocation(line: 862, column: 66, scope: !3129)
!3135 = !DILocation(line: 862, column: 63, scope: !3129, atomGroup: 2, atomRank: 2)
!3136 = !DILocation(line: 862, column: 49, scope: !3129, atomGroup: 2, atomRank: 1)
!3137 = !DILocation(line: 862, column: 79, scope: !3129)
!3138 = !DILocation(line: 862, column: 49, scope: !3129)
!3139 = !DILocation(line: 862, column: 111, scope: !3129)
!3140 = !DILocation(line: 862, column: 37, scope: !3129)
!3141 = !DILocation(line: 862, column: 140, scope: !3129)
!3142 = !DILocation(line: 862, column: 12, scope: !3129, atomGroup: 1, atomRank: 2)
!3143 = !DILocation(line: 862, column: 5, scope: !3129, atomGroup: 1, atomRank: 1)
!3144 = !DISubprogram(name: "BtlCharApi_GetBodyUnkFF8", scope: !27, file: !27, line: 38, type: !2748, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3145 = distinct !DISubprogram(name: "BtlOpp_GetUnk15A0", scope: !27, file: !27, line: 866, type: !2474, scopeLine: 866, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3146, keyInstructions: true)
!3146 = !{!3147, !3148, !3149}
!3147 = !DILocalVariable(name: "chr", arg: 1, scope: !3145, file: !27, line: 866, type: !654)
!3148 = !DILocalVariable(name: "out", arg: 2, scope: !3145, file: !27, line: 866, type: !989)
!3149 = !DILocalVariable(name: "opp", scope: !3145, file: !27, line: 867, type: !348)
!3150 = !DILocation(line: 0, scope: !3145)
!3151 = !DILocation(line: 867, column: 58, scope: !3145)
!3152 = !DILocation(line: 867, column: 68, scope: !3145)
!3153 = !DILocation(line: 867, column: 65, scope: !3145, atomGroup: 2, atomRank: 2)
!3154 = !DILocation(line: 867, column: 51, scope: !3145, atomGroup: 2, atomRank: 1)
!3155 = !DILocation(line: 867, column: 81, scope: !3145)
!3156 = !DILocation(line: 867, column: 51, scope: !3145)
!3157 = !DILocation(line: 867, column: 113, scope: !3145)
!3158 = !DILocation(line: 867, column: 39, scope: !3145, atomGroup: 1, atomRank: 3)
!3159 = !DILocation(line: 867, column: 39, scope: !3145, atomGroup: 1, atomRank: 2)
!3160 = !DILocation(line: 869, column: 26, scope: !3145)
!3161 = !DILocation(line: 869, column: 20, scope: !3145)
!3162 = !DILocation(line: 869, column: 5, scope: !3145)
!3163 = !DILocation(line: 870, column: 1, scope: !3145, atomGroup: 3, atomRank: 1)
!3164 = distinct !DISubprogram(name: "BtlOpp_GetNodePos", scope: !27, file: !27, line: 873, type: !3165, scopeLine: 873, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3167, keyInstructions: true)
!3165 = !DISubroutineType(types: !3166)
!3166 = !{null, !654, !28, !989}
!3167 = !{!3168, !3169, !3170, !3171, !3173, !3174}
!3168 = !DILocalVariable(name: "chr", arg: 1, scope: !3164, file: !27, line: 873, type: !654)
!3169 = !DILocalVariable(name: "node", arg: 2, scope: !3164, file: !27, line: 873, type: !28)
!3170 = !DILocalVariable(name: "out", arg: 3, scope: !3164, file: !27, line: 873, type: !989)
!3171 = !DILocalVariable(name: "__r2l40", scope: !3172, file: !27, line: 874, type: !989)
!3172 = distinct !DILexicalBlock(scope: !3164, file: !27, line: 874, column: 6)
!3173 = !DILocalVariable(name: "__r2l41", scope: !3172, file: !27, line: 874, type: !28)
!3174 = !DILocalVariable(name: "__r2l42", scope: !3172, file: !27, line: 874, type: !28)
!3175 = !DILocation(line: 0, scope: !3164)
!3176 = !DILocation(line: 0, scope: !3172)
!3177 = !DILocation(line: 874, column: 109, scope: !3172)
!3178 = !DILocation(line: 874, column: 119, scope: !3172)
!3179 = !DILocation(line: 874, column: 116, scope: !3172, atomGroup: 4, atomRank: 2)
!3180 = !DILocation(line: 874, column: 102, scope: !3172, atomGroup: 4, atomRank: 1)
!3181 = !DILocation(line: 874, column: 132, scope: !3172)
!3182 = !DILocation(line: 874, column: 102, scope: !3172)
!3183 = !DILocation(line: 874, column: 164, scope: !3172)
!3184 = !DILocation(line: 874, column: 90, scope: !3172)
!3185 = !DILocation(line: 874, column: 193, scope: !3172)
!3186 = !DILocation(line: 874, column: 193, scope: !3172, atomGroup: 3, atomRank: 2)
!3187 = !DILocation(line: 874, column: 201, scope: !3172)
!3188 = !DILocation(line: 875, column: 1, scope: !3164, atomGroup: 5, atomRank: 1)
!3189 = distinct !DISubprogram(name: "BtlOpp_GetObjVecFA0", scope: !27, file: !27, line: 878, type: !2474, scopeLine: 878, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3190, keyInstructions: true)
!3190 = !{!3191, !3192, !3193, !3195}
!3191 = !DILocalVariable(name: "chr", arg: 1, scope: !3189, file: !27, line: 878, type: !654)
!3192 = !DILocalVariable(name: "out", arg: 2, scope: !3189, file: !27, line: 878, type: !989)
!3193 = !DILocalVariable(name: "__r2l43", scope: !3194, file: !27, line: 879, type: !14)
!3194 = distinct !DILexicalBlock(scope: !3189, file: !27, line: 879, column: 6)
!3195 = !DILocalVariable(name: "__r2l44", scope: !3194, file: !27, line: 879, type: !989)
!3196 = !DILocation(line: 0, scope: !3189)
!3197 = !DILocation(line: 879, column: 126, scope: !3194)
!3198 = !DILocation(line: 879, column: 136, scope: !3194)
!3199 = !DILocation(line: 879, column: 133, scope: !3194, atomGroup: 2, atomRank: 2)
!3200 = !DILocation(line: 879, column: 119, scope: !3194, atomGroup: 2, atomRank: 1)
!3201 = !DILocation(line: 879, column: 149, scope: !3194)
!3202 = !DILocation(line: 879, column: 119, scope: !3194)
!3203 = !DILocation(line: 879, column: 181, scope: !3194)
!3204 = !DILocation(line: 879, column: 107, scope: !3194)
!3205 = !DILocation(line: 879, column: 210, scope: !3194)
!3206 = !DILocation(line: 879, column: 96, scope: !3194)
!3207 = !DILocation(line: 879, column: 74, scope: !3194)
!3208 = !DILocation(line: 879, column: 31, scope: !3194)
!3209 = !DILocation(line: 879, column: 31, scope: !3194, atomGroup: 1, atomRank: 2)
!3210 = !DILocation(line: 0, scope: !3194)
!3211 = !DILocation(line: 879, column: 276, scope: !3194)
!3212 = !DILocation(line: 879, column: 257, scope: !3194)
!3213 = !DILocation(line: 880, column: 1, scope: !3189, atomGroup: 4, atomRank: 1)
!3214 = !DISubprogram(name: "BtlObj_Get", scope: !27, file: !27, line: 30, type: !3215, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3215 = !DISubroutineType(types: !3216)
!3216 = !{!591, !28}
!3217 = distinct !DISubprogram(name: "BtlOpp_GetUnkD88", scope: !27, file: !27, line: 883, type: !886, scopeLine: 883, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3218, keyInstructions: true)
!3218 = !{!3219}
!3219 = !DILocalVariable(name: "chr", arg: 1, scope: !3217, file: !27, line: 883, type: !654)
!3220 = !DILocation(line: 0, scope: !3217)
!3221 = !DILocation(line: 884, column: 31, scope: !3217)
!3222 = !DILocation(line: 884, column: 41, scope: !3217)
!3223 = !DILocation(line: 884, column: 38, scope: !3217, atomGroup: 2, atomRank: 2)
!3224 = !DILocation(line: 884, column: 24, scope: !3217, atomGroup: 2, atomRank: 1)
!3225 = !DILocation(line: 884, column: 54, scope: !3217)
!3226 = !DILocation(line: 884, column: 24, scope: !3217)
!3227 = !DILocation(line: 884, column: 86, scope: !3217)
!3228 = !DILocation(line: 884, column: 12, scope: !3217)
!3229 = !DILocation(line: 884, column: 115, scope: !3217)
!3230 = !DILocation(line: 884, column: 115, scope: !3217, atomGroup: 1, atomRank: 2)
!3231 = !DILocation(line: 884, column: 5, scope: !3217, atomGroup: 1, atomRank: 1)
!3232 = distinct !DISubprogram(name: "BtlOpp_GetClosingTime", scope: !27, file: !27, line: 888, type: !2560, scopeLine: 888, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3233, keyInstructions: true)
!3233 = !{!3234, !3235, !3236, !3237, !3238, !3239, !3240, !3241, !3242, !3243, !3244, !3245, !3247, !3248, !3250}
!3234 = !DILocalVariable(name: "chr", arg: 1, scope: !3232, file: !27, line: 888, type: !654)
!3235 = !DILocalVariable(name: "pos", scope: !3232, file: !27, line: 889, type: !15)
!3236 = !DILocalVariable(name: "vel", scope: !3232, file: !27, line: 890, type: !15)
!3237 = !DILocalVariable(name: "oppPos", scope: !3232, file: !27, line: 891, type: !15)
!3238 = !DILocalVariable(name: "oppVel", scope: !3232, file: !27, line: 892, type: !15)
!3239 = !DILocalVariable(name: "d", scope: !3232, file: !27, line: 893, type: !15)
!3240 = !DILocalVariable(name: "dir", scope: !3232, file: !27, line: 894, type: !15)
!3241 = !DILocalVariable(name: "dist", scope: !3232, file: !27, line: 895, type: !1080)
!3242 = !DILocalVariable(name: "speed", scope: !3232, file: !27, line: 896, type: !1080)
!3243 = !DILocalVariable(name: "rel", scope: !3232, file: !27, line: 897, type: !1080)
!3244 = !DILocalVariable(name: "eps", scope: !3232, file: !27, line: 898, type: !1080)
!3245 = !DILocalVariable(name: "__r2l45", scope: !3246, file: !27, line: 900, type: !989)
!3246 = distinct !DILexicalBlock(scope: !3232, file: !27, line: 900, column: 6)
!3247 = !DILocalVariable(name: "__r2l46", scope: !3246, file: !27, line: 900, type: !989)
!3248 = !DILocalVariable(name: "__r2l47", scope: !3249, file: !27, line: 909, type: !989)
!3249 = distinct !DILexicalBlock(scope: !3232, file: !27, line: 909, column: 6)
!3250 = !DILocalVariable(name: "__r2l48", scope: !3249, file: !27, line: 909, type: !989)
!3251 = distinct !DIAssignID()
!3252 = !DILocation(line: 0, scope: !3232)
!3253 = distinct !DIAssignID()
!3254 = distinct !DIAssignID()
!3255 = distinct !DIAssignID()
!3256 = distinct !DIAssignID()
!3257 = distinct !DIAssignID()
!3258 = !DILocation(line: 889, column: 5, scope: !3232)
!3259 = !DILocation(line: 890, column: 5, scope: !3232)
!3260 = !DILocation(line: 891, column: 5, scope: !3232)
!3261 = !DILocation(line: 892, column: 5, scope: !3232)
!3262 = !DILocation(line: 893, column: 5, scope: !3232)
!3263 = !DILocation(line: 894, column: 5, scope: !3232)
!3264 = !DILocation(line: 900, column: 32, scope: !3246)
!3265 = !DILocation(line: 0, scope: !3246)
!3266 = !DILocation(line: 900, column: 89, scope: !3246)
!3267 = !DILocation(line: 0, scope: !2473, inlinedAt: !3268)
!3268 = distinct !DILocation(line: 902, column: 5, scope: !3232)
!3269 = !DILocation(line: 0, scope: !2480, inlinedAt: !3268)
!3270 = !DILocation(line: 664, column: 79, scope: !2480, inlinedAt: !3268)
!3271 = !DILocation(line: 664, column: 89, scope: !2480, inlinedAt: !3268)
!3272 = !DILocation(line: 664, column: 86, scope: !2480, inlinedAt: !3268, atomGroup: 3, atomRank: 2)
!3273 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !3268, atomGroup: 3, atomRank: 1)
!3274 = !DILocation(line: 664, column: 102, scope: !2480, inlinedAt: !3268)
!3275 = !DILocation(line: 664, column: 72, scope: !2480, inlinedAt: !3268)
!3276 = !DILocation(line: 664, column: 134, scope: !2480, inlinedAt: !3268)
!3277 = !DILocation(line: 664, column: 60, scope: !2480, inlinedAt: !3268, atomGroup: 2, atomRank: 2)
!3278 = !DILocation(line: 664, column: 164, scope: !2480, inlinedAt: !3268)
!3279 = !DILocation(line: 903, column: 5, scope: !3232)
!3280 = !DILocation(line: 904, column: 12, scope: !3232, atomGroup: 4, atomRank: 2)
!3281 = !DILocation(line: 905, column: 14, scope: !3282, atomGroup: 5, atomRank: 2)
!3282 = distinct !DILexicalBlock(scope: !3232, file: !27, line: 905, column: 9)
!3283 = !DILocation(line: 905, column: 14, scope: !3282, atomGroup: 5, atomRank: 1)
!3284 = !DILocation(line: 908, column: 40, scope: !3232)
!3285 = !DILocation(line: 908, column: 5, scope: !3232)
!3286 = !DILocation(line: 909, column: 32, scope: !3249)
!3287 = !DILocation(line: 909, column: 53, scope: !3249, atomGroup: 7, atomRank: 2)
!3288 = !DILocation(line: 0, scope: !3249)
!3289 = !DILocation(line: 909, column: 89, scope: !3249)
!3290 = !DILocation(line: 0, scope: !2638, inlinedAt: !3291)
!3291 = distinct !DILocation(line: 910, column: 5, scope: !3232)
!3292 = !DILocation(line: 705, column: 66, scope: !2643, inlinedAt: !3291)
!3293 = !DILocation(line: 705, column: 76, scope: !2643, inlinedAt: !3291)
!3294 = !DILocation(line: 705, column: 73, scope: !2643, inlinedAt: !3291, atomGroup: 2, atomRank: 2)
!3295 = !DILocation(line: 705, column: 59, scope: !2643, inlinedAt: !3291, atomGroup: 2, atomRank: 1)
!3296 = !DILocation(line: 705, column: 89, scope: !2643, inlinedAt: !3291)
!3297 = !DILocation(line: 705, column: 59, scope: !2643, inlinedAt: !3291)
!3298 = !DILocation(line: 705, column: 121, scope: !2643, inlinedAt: !3291)
!3299 = !DILocation(line: 705, column: 47, scope: !2643, inlinedAt: !3291)
!3300 = !DILocation(line: 705, column: 32, scope: !2643, inlinedAt: !3291)
!3301 = !DILocation(line: 705, column: 151, scope: !2643, inlinedAt: !3291, atomGroup: 1, atomRank: 2)
!3302 = !DILocation(line: 0, scope: !2643, inlinedAt: !3291)
!3303 = !DILocation(line: 705, column: 186, scope: !2643, inlinedAt: !3291)
!3304 = !DILocation(line: 911, column: 13, scope: !3232, atomGroup: 9, atomRank: 2)
!3305 = !DILocation(line: 912, column: 15, scope: !3306, atomGroup: 10, atomRank: 2)
!3306 = distinct !DILexicalBlock(scope: !3232, file: !27, line: 912, column: 9)
!3307 = !DILocation(line: 912, column: 15, scope: !3306, atomGroup: 10, atomRank: 1)
!3308 = !DILocation(line: 915, column: 19, scope: !3232)
!3309 = !DILocation(line: 915, column: 17, scope: !3232, atomGroup: 12, atomRank: 2)
!3310 = !DILocation(line: 916, column: 13, scope: !3311, atomGroup: 13, atomRank: 2)
!3311 = distinct !DILexicalBlock(scope: !3232, file: !27, line: 916, column: 9)
!3312 = !DILocation(line: 916, column: 13, scope: !3311, atomGroup: 13, atomRank: 1)
!3313 = !DILocation(line: 919, column: 17, scope: !3232, atomGroup: 15, atomRank: 2)
!3314 = !DILocation(line: 919, column: 5, scope: !3232, atomGroup: 15, atomRank: 1)
!3315 = !DILocation(line: 920, column: 1, scope: !3232)
!3316 = !DILocation(line: 920, column: 1, scope: !3232, atomGroup: 16, atomRank: 1)
!3317 = !DISubprogram(name: "Vec3_Dot", scope: !27, file: !27, line: 21, type: !3318, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3318 = !DISubroutineType(types: !3319)
!3319 = !{!1080, !989, !989}
!3320 = distinct !DISubprogram(name: "BtlOpp_HasAbility", scope: !27, file: !27, line: 923, type: !3321, scopeLine: 923, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3323, keyInstructions: true)
!3321 = !DISubroutineType(types: !3322)
!3322 = !{!28, !654, !28}
!3323 = !{!3324, !3325, !3326, !3328}
!3324 = !DILocalVariable(name: "chr", arg: 1, scope: !3320, file: !27, line: 923, type: !654)
!3325 = !DILocalVariable(name: "arg", arg: 2, scope: !3320, file: !27, line: 923, type: !28)
!3326 = !DILocalVariable(name: "__r2l49", scope: !3327, file: !27, line: 924, type: !28)
!3327 = distinct !DILexicalBlock(scope: !3320, file: !27, line: 924, column: 13)
!3328 = !DILocalVariable(name: "__r2l50", scope: !3327, file: !27, line: 924, type: !654)
!3329 = !DILocation(line: 0, scope: !3320)
!3330 = !DILocation(line: 0, scope: !3327)
!3331 = !DILocation(line: 924, column: 86, scope: !3327)
!3332 = !DILocation(line: 924, column: 96, scope: !3327)
!3333 = !DILocation(line: 924, column: 93, scope: !3327, atomGroup: 4, atomRank: 2)
!3334 = !DILocation(line: 924, column: 79, scope: !3327, atomGroup: 4, atomRank: 1)
!3335 = !DILocation(line: 924, column: 109, scope: !3327)
!3336 = !DILocation(line: 924, column: 79, scope: !3327)
!3337 = !DILocation(line: 924, column: 141, scope: !3327)
!3338 = !DILocation(line: 924, column: 67, scope: !3327, atomGroup: 3, atomRank: 2)
!3339 = !DILocation(line: 924, column: 171, scope: !3327, atomGroup: 1, atomRank: 2)
!3340 = !DILocation(line: 924, column: 5, scope: !3320, atomGroup: 1, atomRank: 1)
!3341 = !DISubprogram(name: "BtlMember_HasAbility", scope: !27, file: !27, line: 34, type: !3321, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3342 = distinct !DISubprogram(name: "BtlOpp_GetUnk20F318", scope: !27, file: !27, line: 928, type: !2560, scopeLine: 928, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3343, keyInstructions: true)
!3343 = !{!3344}
!3344 = !DILocalVariable(name: "chr", arg: 1, scope: !3342, file: !27, line: 928, type: !654)
!3345 = !DILocation(line: 0, scope: !3342)
!3346 = !DILocation(line: 929, column: 54, scope: !3342)
!3347 = !DILocation(line: 929, column: 64, scope: !3342)
!3348 = !DILocation(line: 929, column: 61, scope: !3342, atomGroup: 2, atomRank: 2)
!3349 = !DILocation(line: 929, column: 47, scope: !3342, atomGroup: 2, atomRank: 1)
!3350 = !DILocation(line: 929, column: 77, scope: !3342)
!3351 = !DILocation(line: 929, column: 47, scope: !3342)
!3352 = !DILocation(line: 929, column: 109, scope: !3342)
!3353 = !DILocation(line: 929, column: 35, scope: !3342)
!3354 = !DILocation(line: 929, column: 12, scope: !3342, atomGroup: 1, atomRank: 2)
!3355 = !DILocation(line: 929, column: 5, scope: !3342, atomGroup: 1, atomRank: 1)
!3356 = !DISubprogram(name: "BtlParam_GetUnkC7Scale", scope: !27, file: !27, line: 45, type: !2560, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3357 = distinct !DISubprogram(name: "BtlOpp_GetClashCountB", scope: !27, file: !27, line: 933, type: !886, scopeLine: 933, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3358, keyInstructions: true)
!3358 = !{!3359}
!3359 = !DILocalVariable(name: "chr", arg: 1, scope: !3357, file: !27, line: 933, type: !654)
!3360 = !DILocation(line: 0, scope: !3357)
!3361 = !DILocation(line: 934, column: 31, scope: !3357)
!3362 = !DILocation(line: 934, column: 41, scope: !3357)
!3363 = !DILocation(line: 934, column: 38, scope: !3357, atomGroup: 2, atomRank: 2)
!3364 = !DILocation(line: 934, column: 24, scope: !3357, atomGroup: 2, atomRank: 1)
!3365 = !DILocation(line: 934, column: 54, scope: !3357)
!3366 = !DILocation(line: 934, column: 24, scope: !3357)
!3367 = !DILocation(line: 934, column: 86, scope: !3357)
!3368 = !DILocation(line: 934, column: 12, scope: !3357)
!3369 = !DILocation(line: 934, column: 115, scope: !3357)
!3370 = !DILocation(line: 934, column: 115, scope: !3357, atomGroup: 1, atomRank: 2)
!3371 = !DILocation(line: 934, column: 5, scope: !3357, atomGroup: 1, atomRank: 1)
!3372 = distinct !DISubprogram(name: "BtlOpp_MirrorFlags", scope: !27, file: !27, line: 951, type: !676, scopeLine: 951, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3373, keyInstructions: true)
!3373 = !{!3374, !3375, !3376}
!3374 = !DILocalVariable(name: "chr", arg: 1, scope: !3372, file: !27, line: 951, type: !654)
!3375 = !DILocalVariable(name: "opp", scope: !3372, file: !27, line: 952, type: !348)
!3376 = !DILocalVariable(name: "t", scope: !3377, file: !27, line: 960, type: !28)
!3377 = distinct !DILexicalBlock(scope: !3378, file: !27, line: 959, column: 33)
!3378 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 959, column: 9)
!3379 = !DILocation(line: 0, scope: !3372)
!3380 = !DILocation(line: 959, column: 9, scope: !3378)
!3381 = !DILocation(line: 959, column: 28, scope: !3378, atomGroup: 1, atomRank: 2)
!3382 = !DILocation(line: 0, scope: !3378)
!3383 = !DILocation(line: 959, column: 28, scope: !3378, atomGroup: 1, atomRank: 1)
!3384 = !DILocation(line: 960, column: 17, scope: !3377)
!3385 = !DILocation(line: 960, column: 17, scope: !3377, atomGroup: 2, atomRank: 2)
!3386 = !DILocation(line: 0, scope: !3377)
!3387 = !DILocation(line: 961, column: 41, scope: !3377)
!3388 = !DILocation(line: 961, column: 34, scope: !3377, atomGroup: 4, atomRank: 2)
!3389 = !DILocation(line: 961, column: 91, scope: !3377)
!3390 = !DILocation(line: 961, column: 60, scope: !3377, atomGroup: 4, atomRank: 1)
!3391 = !DILocation(line: 962, column: 5, scope: !3377)
!3392 = !DILocation(line: 964, column: 21, scope: !3393, atomGroup: 6, atomRank: 2)
!3393 = distinct !DILexicalBlock(scope: !3378, file: !27, line: 964, column: 9)
!3394 = !DILocation(line: 969, column: 5, scope: !3372)
!3395 = !DILocation(line: 970, column: 9, scope: !3396)
!3396 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 970, column: 9)
!3397 = !DILocation(line: 970, column: 9, scope: !3396, atomGroup: 9, atomRank: 2)
!3398 = !DILocation(line: 970, column: 9, scope: !3396, atomGroup: 9, atomRank: 1)
!3399 = !DILocation(line: 971, column: 9, scope: !3400)
!3400 = distinct !DILexicalBlock(scope: !3396, file: !27, line: 970, column: 37)
!3401 = !DILocation(line: 972, column: 5, scope: !3400)
!3402 = !DILocation(line: 973, column: 9, scope: !3403)
!3403 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 973, column: 9)
!3404 = !DILocation(line: 973, column: 9, scope: !3403, atomGroup: 10, atomRank: 2)
!3405 = !DILocation(line: 973, column: 9, scope: !3403, atomGroup: 10, atomRank: 1)
!3406 = !DILocation(line: 974, column: 9, scope: !3407)
!3407 = distinct !DILexicalBlock(scope: !3403, file: !27, line: 973, column: 38)
!3408 = !DILocation(line: 975, column: 5, scope: !3407)
!3409 = !DILocation(line: 976, column: 9, scope: !3410)
!3410 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 976, column: 9)
!3411 = !DILocation(line: 976, column: 9, scope: !3410, atomGroup: 11, atomRank: 2)
!3412 = !DILocation(line: 976, column: 9, scope: !3410, atomGroup: 11, atomRank: 1)
!3413 = !DILocation(line: 977, column: 9, scope: !3414)
!3414 = distinct !DILexicalBlock(scope: !3410, file: !27, line: 976, column: 38)
!3415 = !DILocation(line: 978, column: 5, scope: !3414)
!3416 = !DILocation(line: 979, column: 9, scope: !3417)
!3417 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 979, column: 9)
!3418 = !DILocation(line: 979, column: 9, scope: !3417, atomGroup: 12, atomRank: 2)
!3419 = !DILocation(line: 979, column: 9, scope: !3417, atomGroup: 12, atomRank: 1)
!3420 = !DILocation(line: 980, column: 9, scope: !3421)
!3421 = distinct !DILexicalBlock(scope: !3417, file: !27, line: 979, column: 38)
!3422 = !DILocation(line: 981, column: 5, scope: !3421)
!3423 = !DILocation(line: 982, column: 30, scope: !3424)
!3424 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 982, column: 9)
!3425 = !DILocation(line: 982, column: 9, scope: !3424)
!3426 = !DILocation(line: 982, column: 9, scope: !3424, atomGroup: 13, atomRank: 2)
!3427 = !DILocation(line: 982, column: 9, scope: !3424, atomGroup: 13, atomRank: 1)
!3428 = !DILocation(line: 983, column: 9, scope: !3429)
!3429 = distinct !DILexicalBlock(scope: !3424, file: !27, line: 982, column: 55)
!3430 = !DILocation(line: 984, column: 5, scope: !3429)
!3431 = !DILocation(line: 985, column: 35, scope: !3432)
!3432 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 985, column: 9)
!3433 = !DILocation(line: 985, column: 9, scope: !3432)
!3434 = !DILocation(line: 985, column: 9, scope: !3432, atomGroup: 14, atomRank: 2)
!3435 = !DILocation(line: 985, column: 9, scope: !3432, atomGroup: 14, atomRank: 1)
!3436 = !DILocation(line: 986, column: 9, scope: !3437)
!3437 = distinct !DILexicalBlock(scope: !3432, file: !27, line: 985, column: 43)
!3438 = !DILocation(line: 987, column: 5, scope: !3437)
!3439 = !DILocation(line: 989, column: 9, scope: !3440)
!3440 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 989, column: 9)
!3441 = !DILocation(line: 989, column: 28, scope: !3440, atomGroup: 15, atomRank: 2)
!3442 = !DILocation(line: 989, column: 9, scope: !3440, atomGroup: 15, atomRank: 1)
!3443 = !DILocation(line: 989, column: 60, scope: !3440)
!3444 = !DILocalVariable(name: "i", arg: 1, scope: !3445, file: !27, line: 939, type: !28)
!3445 = distinct !DISubprogram(name: "Port_AnyEnemyStands", scope: !27, file: !27, line: 939, type: !106, scopeLine: 939, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3446, keyInstructions: true)
!3446 = !{!3444, !3447}
!3447 = !DILocalVariable(name: "k", scope: !3445, file: !27, line: 940, type: !28)
!3448 = !DILocation(line: 0, scope: !3445, inlinedAt: !3449)
!3449 = distinct !DILocation(line: 989, column: 35, scope: !3440)
!3450 = !DILocation(line: 941, column: 21, scope: !3451, inlinedAt: !3449)
!3451 = distinct !DILexicalBlock(scope: !3445, file: !27, line: 941, column: 5)
!3452 = !DILocation(line: 941, column: 19, scope: !3451, inlinedAt: !3449, atomGroup: 467, atomRank: 1)
!3453 = !DILocation(line: 941, column: 5, scope: !3445, inlinedAt: !3449, atomGroup: 468, atomRank: 1)
!3454 = !DILocation(line: 942, column: 13, scope: !3455, inlinedAt: !3449)
!3455 = distinct !DILexicalBlock(scope: !3456, file: !27, line: 942, column: 13)
!3456 = distinct !DILexicalBlock(scope: !3451, file: !27, line: 941, column: 46)
!3457 = !DILocation(line: 942, column: 13, scope: !3455, inlinedAt: !3449, atomGroup: 4, atomRank: 2)
!3458 = !DILocation(line: 942, column: 32, scope: !3455, inlinedAt: !3449, atomGroup: 4, atomRank: 1)
!3459 = !DILocation(line: 942, column: 51, scope: !3455, inlinedAt: !3449)
!3460 = !DILocation(line: 942, column: 36, scope: !3455, inlinedAt: !3449)
!3461 = !DILocation(line: 942, column: 36, scope: !3455, inlinedAt: !3449, atomGroup: 5, atomRank: 2)
!3462 = !DILocation(line: 942, column: 32, scope: !3455, inlinedAt: !3449, atomGroup: 5, atomRank: 1)
!3463 = !DILocation(line: 941, column: 42, scope: !3451, inlinedAt: !3449, atomGroup: 7, atomRank: 2)
!3464 = !DILocation(line: 941, column: 19, scope: !3451, inlinedAt: !3449, atomGroup: 2, atomRank: 1)
!3465 = !DILocation(line: 941, column: 5, scope: !3445, inlinedAt: !3449, atomGroup: 3, atomRank: 1)
!3466 = distinct !{!3466, !3467, !3468}
!3467 = !DILocation(line: 941, column: 5, scope: !3445, inlinedAt: !3449)
!3468 = !DILocation(line: 945, column: 5, scope: !3445, inlinedAt: !3449)
!3469 = !DILocation(line: 989, column: 70, scope: !3440)
!3470 = !DILocation(line: 989, column: 70, scope: !3440, atomGroup: 17, atomRank: 2)
!3471 = !DILocation(line: 989, column: 9, scope: !3440, atomGroup: 17, atomRank: 1)
!3472 = !DILocation(line: 993, column: 9, scope: !3473)
!3473 = distinct !DILexicalBlock(scope: !3440, file: !27, line: 989, column: 91)
!3474 = !DILocation(line: 994, column: 5, scope: !3473)
!3475 = !DILocation(line: 995, column: 9, scope: !3476)
!3476 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 995, column: 9)
!3477 = !DILocation(line: 995, column: 9, scope: !3476, atomGroup: 18, atomRank: 2)
!3478 = !DILocation(line: 995, column: 9, scope: !3476, atomGroup: 18, atomRank: 1)
!3479 = !DILocation(line: 996, column: 9, scope: !3480)
!3480 = distinct !DILexicalBlock(scope: !3476, file: !27, line: 995, column: 38)
!3481 = !DILocation(line: 997, column: 5, scope: !3480)
!3482 = !DILocation(line: 998, column: 9, scope: !3483)
!3483 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 998, column: 9)
!3484 = !DILocation(line: 998, column: 9, scope: !3483, atomGroup: 19, atomRank: 2)
!3485 = !DILocation(line: 998, column: 9, scope: !3483, atomGroup: 19, atomRank: 1)
!3486 = !DILocation(line: 999, column: 9, scope: !3487)
!3487 = distinct !DILexicalBlock(scope: !3483, file: !27, line: 998, column: 38)
!3488 = !DILocation(line: 1000, column: 5, scope: !3487)
!3489 = !DILocation(line: 1001, column: 9, scope: !3490)
!3490 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 1001, column: 9)
!3491 = !DILocation(line: 1001, column: 9, scope: !3490, atomGroup: 20, atomRank: 2)
!3492 = !DILocation(line: 1001, column: 9, scope: !3490, atomGroup: 20, atomRank: 1)
!3493 = !DILocation(line: 1002, column: 9, scope: !3494)
!3494 = distinct !DILexicalBlock(scope: !3490, file: !27, line: 1001, column: 38)
!3495 = !DILocation(line: 1003, column: 5, scope: !3494)
!3496 = !DILocation(line: 1004, column: 9, scope: !3497)
!3497 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 1004, column: 9)
!3498 = !DILocation(line: 1004, column: 9, scope: !3497, atomGroup: 21, atomRank: 2)
!3499 = !DILocation(line: 1004, column: 9, scope: !3497, atomGroup: 21, atomRank: 1)
!3500 = !DILocation(line: 1005, column: 9, scope: !3501)
!3501 = distinct !DILexicalBlock(scope: !3497, file: !27, line: 1004, column: 38)
!3502 = !DILocation(line: 1006, column: 5, scope: !3501)
!3503 = !DILocation(line: 1007, column: 9, scope: !3504)
!3504 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 1007, column: 9)
!3505 = !DILocation(line: 1007, column: 9, scope: !3504, atomGroup: 22, atomRank: 2)
!3506 = !DILocation(line: 1007, column: 9, scope: !3504, atomGroup: 22, atomRank: 1)
!3507 = !DILocation(line: 1008, column: 9, scope: !3508)
!3508 = distinct !DILexicalBlock(scope: !3504, file: !27, line: 1007, column: 38)
!3509 = !DILocation(line: 1009, column: 5, scope: !3508)
!3510 = !DILocation(line: 1010, column: 9, scope: !3511)
!3511 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 1010, column: 9)
!3512 = !DILocation(line: 1010, column: 9, scope: !3511, atomGroup: 23, atomRank: 2)
!3513 = !DILocation(line: 1010, column: 9, scope: !3511, atomGroup: 23, atomRank: 1)
!3514 = !DILocation(line: 1011, column: 9, scope: !3515)
!3515 = distinct !DILexicalBlock(scope: !3511, file: !27, line: 1010, column: 38)
!3516 = !DILocation(line: 1012, column: 5, scope: !3515)
!3517 = !DILocation(line: 1013, column: 9, scope: !3518)
!3518 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 1013, column: 9)
!3519 = !DILocation(line: 1013, column: 9, scope: !3518, atomGroup: 24, atomRank: 2)
!3520 = !DILocation(line: 1013, column: 9, scope: !3518, atomGroup: 24, atomRank: 1)
!3521 = !DILocation(line: 1014, column: 9, scope: !3522)
!3522 = distinct !DILexicalBlock(scope: !3518, file: !27, line: 1013, column: 38)
!3523 = !DILocation(line: 1015, column: 5, scope: !3522)
!3524 = !DILocation(line: 1016, column: 9, scope: !3525)
!3525 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 1016, column: 9)
!3526 = !DILocation(line: 1016, column: 9, scope: !3525, atomGroup: 25, atomRank: 2)
!3527 = !DILocation(line: 1016, column: 9, scope: !3525, atomGroup: 25, atomRank: 1)
!3528 = !DILocation(line: 1017, column: 9, scope: !3529)
!3529 = distinct !DILexicalBlock(scope: !3525, file: !27, line: 1016, column: 38)
!3530 = !DILocation(line: 1018, column: 5, scope: !3529)
!3531 = !DILocation(line: 1019, column: 9, scope: !3532)
!3532 = distinct !DILexicalBlock(scope: !3372, file: !27, line: 1019, column: 9)
!3533 = !DILocation(line: 1019, column: 9, scope: !3532, atomGroup: 26, atomRank: 2)
!3534 = !DILocation(line: 1019, column: 9, scope: !3532, atomGroup: 26, atomRank: 1)
!3535 = !DILocation(line: 1020, column: 9, scope: !3536)
!3536 = distinct !DILexicalBlock(scope: !3532, file: !27, line: 1019, column: 38)
!3537 = !DILocation(line: 1021, column: 5, scope: !3536)
!3538 = !DILocation(line: 1022, column: 1, scope: !3372, atomGroup: 27, atomRank: 1)
!3539 = !DISubprogram(name: "BtlChar_ClearFlagRange", scope: !350, file: !350, line: 227, type: !3540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3540 = !DISubroutineType(types: !3541)
!3541 = !{null, !654, !5, !5}
!3542 = !DISubprogram(name: "BtlChar_TestFlag", scope: !350, file: !350, line: 230, type: !3543, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3543 = !DISubroutineType(types: !3544)
!3544 = !{!28, !654, !5}
!3545 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !350, file: !350, line: 225, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3546 = !DISubprogram(name: "BtlCharApi_IsInSkill", scope: !27, file: !27, line: 42, type: !106, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3547 = !DISubprogram(name: "BtlChar_SetFlag", scope: !350, file: !350, line: 229, type: !679, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3548 = distinct !DISubprogram(name: "Port_ReviveSpectator", scope: !27, file: !27, line: 1025, type: !77, scopeLine: 1025, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3549, keyInstructions: true)
!3549 = !{!3550}
!3550 = !DILocalVariable(name: "who", arg: 1, scope: !3548, file: !27, line: 1025, type: !28)
!3551 = !DILocation(line: 0, scope: !3548)
!3552 = !DILocation(line: 1026, column: 13, scope: !3553, atomGroup: 1, atomRank: 2)
!3553 = distinct !DILexicalBlock(scope: !3548, file: !27, line: 1026, column: 5)
!3554 = !DILocation(line: 1026, column: 13, scope: !3553, atomGroup: 1, atomRank: 1)
!3555 = !DILocation(line: 1026, column: 18, scope: !3556)
!3556 = distinct !DILexicalBlock(scope: !3553, file: !27, line: 1026, column: 17)
!3557 = !DILocation(line: 1026, column: 33, scope: !3556, atomGroup: 2, atomRank: 1)
!3558 = !DILocation(line: 1026, column: 37, scope: !3556)
!3559 = !DILocation(line: 1026, column: 56, scope: !3556, atomGroup: 3, atomRank: 1)
!3560 = !DILocation(line: 1026, column: 59, scope: !3556)
!3561 = !DILocation(line: 1026, column: 79, scope: !3556, atomGroup: 4, atomRank: 1)
!3562 = !DILocation(line: 1026, column: 82, scope: !3556)
!3563 = !DILocation(line: 1027, column: 1, scope: !3548, atomGroup: 5, atomRank: 1)
!3564 = !DISubprogram(name: "BtlSeq_GetState", scope: !27, file: !27, line: 386, type: !283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3565 = !DISubprogram(name: "Port_StoryActive", scope: !27, file: !27, line: 393, type: !283, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3566 = !DISubprogram(name: "Port_StorySceneParked", scope: !27, file: !27, line: 393, type: !124, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3567 = !DISubprogram(name: "BtlChar_IsFrozen", scope: !27, file: !27, line: 393, type: !3568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3568 = !DISubroutineType(types: !3569)
!3569 = !{!9, !591}
!3570 = !DISubprogram(name: "ChrCam_IsCutActive", scope: !27, file: !27, line: 393, type: !3568, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3571 = distinct !DISubprogram(name: "Port_WatchNext", scope: !27, file: !27, line: 359, type: !127, scopeLine: 359, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !3572, keyInstructions: true)
!3572 = !{!3573, !3574, !3575, !3576, !3577, !3578, !3579, !3580}
!3573 = !DILocalVariable(name: "p", arg: 1, scope: !3571, file: !27, line: 359, type: !28)
!3574 = !DILocalVariable(name: "cur", arg: 2, scope: !3571, file: !27, line: 359, type: !28)
!3575 = !DILocalVariable(name: "count", scope: !3571, file: !27, line: 360, type: !28)
!3576 = !DILocalVariable(name: "order", scope: !3571, file: !27, line: 360, type: !42)
!3577 = !DILocalVariable(name: "n", scope: !3571, file: !27, line: 360, type: !28)
!3578 = !DILocalVariable(name: "k", scope: !3571, file: !27, line: 360, type: !28)
!3579 = !DILocalVariable(name: "at", scope: !3571, file: !27, line: 360, type: !28)
!3580 = !DILocalVariable(name: "c", scope: !3581, file: !27, line: 378, type: !28)
!3581 = distinct !DILexicalBlock(scope: !3582, file: !27, line: 377, column: 30)
!3582 = distinct !DILexicalBlock(scope: !3571, file: !27, line: 377, column: 5)
!3583 = distinct !DIAssignID()
!3584 = !DILocation(line: 0, scope: !3571)
!3585 = !DILocation(line: 360, column: 17, scope: !3571, atomGroup: 1, atomRank: 2)
!3586 = !DILocation(line: 360, column: 5, scope: !3571)
!3587 = !DILocation(line: 362, column: 19, scope: !3588, atomGroup: 321, atomRank: 2)
!3588 = distinct !DILexicalBlock(scope: !3571, file: !27, line: 362, column: 5)
!3589 = !DILocation(line: 362, column: 5, scope: !3571, atomGroup: 322, atomRank: 1)
!3590 = !DILocation(line: 367, column: 27, scope: !3591, atomGroup: 323, atomRank: 1)
!3591 = distinct !DILexicalBlock(scope: !3571, file: !27, line: 367, column: 5)
!3592 = !DILocation(line: 367, column: 5, scope: !3571, atomGroup: 324, atomRank: 1)
!3593 = !DILocation(line: 363, column: 15, scope: !3594, atomGroup: 7, atomRank: 2)
!3594 = distinct !DILexicalBlock(scope: !3595, file: !27, line: 363, column: 13)
!3595 = distinct !DILexicalBlock(scope: !3588, file: !27, line: 362, column: 43)
!3596 = !DILocation(line: 363, column: 20, scope: !3594, atomGroup: 7, atomRank: 1)
!3597 = !DILocation(line: 363, column: 24, scope: !3594)
!3598 = !DILocation(line: 363, column: 24, scope: !3594, atomGroup: 8, atomRank: 2)
!3599 = !DILocation(line: 363, column: 20, scope: !3594, atomGroup: 8, atomRank: 1)
!3600 = !DILocation(line: 364, column: 20, scope: !3601, atomGroup: 10, atomRank: 2)
!3601 = distinct !DILexicalBlock(scope: !3594, file: !27, line: 363, column: 44)
!3602 = !DILocation(line: 364, column: 13, scope: !3601)
!3603 = !DILocation(line: 364, column: 24, scope: !3601, atomGroup: 9, atomRank: 1)
!3604 = !DILocation(line: 365, column: 9, scope: !3601)
!3605 = !DILocation(line: 362, column: 39, scope: !3588, atomGroup: 11, atomRank: 2)
!3606 = !DILocation(line: 362, column: 19, scope: !3588, atomGroup: 5, atomRank: 2)
!3607 = !DILocation(line: 362, column: 27, scope: !3588, atomGroup: 5, atomRank: 1)
!3608 = !DILocation(line: 362, column: 5, scope: !3571, atomGroup: 6, atomRank: 1)
!3609 = distinct !{!3609, !3610, !3611}
!3610 = !DILocation(line: 362, column: 5, scope: !3571)
!3611 = !DILocation(line: 366, column: 5, scope: !3571)
!3612 = !DILocation(line: 372, column: 19, scope: !3613, atomGroup: 325, atomRank: 1)
!3613 = distinct !DILexicalBlock(scope: !3571, file: !27, line: 372, column: 5)
!3614 = !DILocation(line: 372, column: 5, scope: !3571, atomGroup: 326, atomRank: 1)
!3615 = !DILocation(line: 372, column: 19, scope: !3613, atomGroup: 23, atomRank: 1)
!3616 = !DILocation(line: 372, column: 5, scope: !3571)
!3617 = !DILocation(line: 368, column: 15, scope: !3618, atomGroup: 16, atomRank: 2)
!3618 = distinct !DILexicalBlock(scope: !3619, file: !27, line: 368, column: 13)
!3619 = distinct !DILexicalBlock(scope: !3591, file: !27, line: 367, column: 43)
!3620 = !DILocation(line: 368, column: 20, scope: !3618, atomGroup: 16, atomRank: 1)
!3621 = !DILocation(line: 368, column: 23, scope: !3618)
!3622 = !DILocation(line: 368, column: 23, scope: !3618, atomGroup: 17, atomRank: 2)
!3623 = !DILocation(line: 368, column: 20, scope: !3618, atomGroup: 17, atomRank: 1)
!3624 = !DILocation(line: 369, column: 20, scope: !3625, atomGroup: 19, atomRank: 2)
!3625 = distinct !DILexicalBlock(scope: !3618, file: !27, line: 368, column: 43)
!3626 = !DILocation(line: 369, column: 13, scope: !3625)
!3627 = !DILocation(line: 369, column: 24, scope: !3625, atomGroup: 18, atomRank: 1)
!3628 = !DILocation(line: 370, column: 9, scope: !3625)
!3629 = !DILocation(line: 367, column: 39, scope: !3591, atomGroup: 20, atomRank: 2)
!3630 = !DILocation(line: 367, column: 19, scope: !3591, atomGroup: 14, atomRank: 2)
!3631 = !DILocation(line: 367, column: 27, scope: !3591, atomGroup: 14, atomRank: 1)
!3632 = !DILocation(line: 367, column: 5, scope: !3571, atomGroup: 15, atomRank: 1)
!3633 = distinct !{!3633, !3634, !3635}
!3634 = !DILocation(line: 367, column: 5, scope: !3571)
!3635 = !DILocation(line: 371, column: 5, scope: !3571)
!3636 = !DILocation(line: 372, column: 5, scope: !3571, atomGroup: 24, atomRank: 1)
!3637 = !DILocation(line: 373, column: 13, scope: !3638)
!3638 = distinct !DILexicalBlock(scope: !3639, file: !27, line: 373, column: 13)
!3639 = distinct !DILexicalBlock(scope: !3613, file: !27, line: 372, column: 29)
!3640 = !DILocation(line: 373, column: 22, scope: !3638, atomGroup: 516, atomRank: 2)
!3641 = !DILocation(line: 373, column: 22, scope: !3638, atomGroup: 516, atomRank: 1)
!3642 = !DILocation(line: 372, column: 25, scope: !3613, atomGroup: 517, atomRank: 2)
!3643 = !DILocation(line: 372, column: 5, scope: !3571, atomGroup: 519, atomRank: 1)
!3644 = distinct !{!3644, !3645}
!3645 = !{!"llvm.loop.unroll.disable"}
!3646 = !DILocation(line: 373, column: 22, scope: !3638, atomGroup: 25, atomRank: 1)
!3647 = !DILocation(line: 377, column: 5, scope: !3571, atomGroup: 328, atomRank: 1)
!3648 = !DILocation(line: 373, column: 22, scope: !3638, atomGroup: 25, atomRank: 2)
!3649 = !DILocation(line: 372, column: 25, scope: !3613, atomGroup: 27, atomRank: 2)
!3650 = !DILocation(line: 373, column: 22, scope: !3638, atomGroup: 520, atomRank: 2)
!3651 = !DILocation(line: 373, column: 22, scope: !3638, atomGroup: 520, atomRank: 1)
!3652 = !DILocation(line: 372, column: 25, scope: !3613, atomGroup: 521, atomRank: 2)
!3653 = !DILocation(line: 373, column: 22, scope: !3638, atomGroup: 524, atomRank: 2)
!3654 = !DILocation(line: 373, column: 22, scope: !3638, atomGroup: 524, atomRank: 1)
!3655 = !DILocation(line: 372, column: 25, scope: !3613, atomGroup: 525, atomRank: 2)
!3656 = !DILocation(line: 373, column: 22, scope: !3638, atomGroup: 528, atomRank: 2)
!3657 = !DILocation(line: 373, column: 22, scope: !3638, atomGroup: 528, atomRank: 1)
!3658 = !DILocation(line: 372, column: 25, scope: !3613, atomGroup: 529, atomRank: 2)
!3659 = !DILocation(line: 372, column: 5, scope: !3571, atomGroup: 531, atomRank: 1)
!3660 = distinct !{!3660, !3616, !3661}
!3661 = !DILocation(line: 376, column: 5, scope: !3571)
!3662 = !DILocation(line: 378, column: 31, scope: !3581)
!3663 = !DILocation(line: 378, column: 36, scope: !3581)
!3664 = !DILocation(line: 378, column: 17, scope: !3581)
!3665 = !DILocation(line: 378, column: 17, scope: !3581, atomGroup: 32, atomRank: 2)
!3666 = !DILocation(line: 0, scope: !3581)
!3667 = !DILocation(line: 0, scope: !1863, inlinedAt: !3668)
!3668 = distinct !DILocation(line: 379, column: 13, scope: !3669)
!3669 = distinct !DILexicalBlock(scope: !3581, file: !27, line: 379, column: 13)
!3670 = !DILocation(line: 356, column: 14, scope: !1863, inlinedAt: !3668, atomGroup: 2, atomRank: 2)
!3671 = !DILocation(line: 356, column: 19, scope: !1863, inlinedAt: !3668, atomGroup: 2, atomRank: 1)
!3672 = !DILocation(line: 356, column: 36, scope: !1863, inlinedAt: !3668)
!3673 = !DILocation(line: 356, column: 29, scope: !1863, inlinedAt: !3668, atomGroup: 3, atomRank: 2)
!3674 = !DILocation(line: 356, column: 55, scope: !1863, inlinedAt: !3668, atomGroup: 3, atomRank: 1)
!3675 = !DILocation(line: 356, column: 74, scope: !1863, inlinedAt: !3668)
!3676 = !DILocation(line: 356, column: 59, scope: !1863, inlinedAt: !3668)
!3677 = !DILocation(line: 356, column: 58, scope: !1863, inlinedAt: !3668)
!3678 = !DILocation(line: 377, column: 26, scope: !3582, atomGroup: 35, atomRank: 2)
!3679 = !DILocation(line: 377, column: 19, scope: !3582, atomGroup: 30, atomRank: 1)
!3680 = !DILocation(line: 377, column: 5, scope: !3571, atomGroup: 31, atomRank: 1)
!3681 = distinct !{!3681, !3682, !3683}
!3682 = !DILocation(line: 377, column: 5, scope: !3571)
!3683 = !DILocation(line: 382, column: 5, scope: !3571)
!3684 = !DILocation(line: 384, column: 1, scope: !3571)
!3685 = !DILocation(line: 384, column: 1, scope: !3571, atomGroup: 38, atomRank: 1)
!3686 = !DISubprogram(name: "Port_Pad", scope: !27, file: !27, line: 387, type: !3687, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3687 = !DISubroutineType(types: !3688)
!3688 = !{!3689, !28}
!3689 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !3690, size: 64)
!3690 = !DIDerivedType(tag: DW_TAG_typedef, name: "Pad", file: !3691, line: 129, baseType: !3692)
!3691 = !DIFile(filename: "include/sys/pad.h", directory: "/tmp/bt3-pc-scratch-v1/cinco-reportes")
!3692 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pad", file: !3691, line: 93, size: 3584, align: 128, elements: !3693)
!3693 = !{!3694, !3698, !3699, !3700, !3701, !3702, !3703, !3707, !3708, !3711, !3713, !3715, !3716, !3717, !3718, !3719, !3720, !3721, !3722, !3723, !3724, !3725, !3726, !3730, !3731, !3732, !3733, !3734, !3735, !3736, !3737, !3738, !3739, !3740, !3741}
!3694 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !3692, file: !3691, line: 94, baseType: !3695, size: 2048)
!3695 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 2048, elements: !3696)
!3696 = !{!3697}
!3697 = !DISubrange(count: 256)
!3698 = !DIDerivedType(tag: DW_TAG_member, name: "socket", scope: !3692, file: !3691, line: 95, baseType: !28, size: 32, offset: 2048)
!3699 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !3692, file: !3691, line: 96, baseType: !28, size: 32, offset: 2080)
!3700 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !3692, file: !3691, line: 97, baseType: !28, size: 32, offset: 2112)
!3701 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !3692, file: !3691, line: 98, baseType: !378, size: 32, offset: 2144)
!3702 = !DIDerivedType(tag: DW_TAG_member, name: "profileSize", scope: !3692, file: !3691, line: 99, baseType: !28, size: 32, offset: 2176)
!3703 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !3692, file: !3691, line: 100, baseType: !3704, size: 144, offset: 2208)
!3704 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 144, elements: !3705)
!3705 = !{!3706}
!3706 = !DISubrange(count: 18)
!3707 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !3692, file: !3691, line: 101, baseType: !28, size: 32, offset: 2368)
!3708 = !DIDerivedType(tag: DW_TAG_member, name: "vibData", scope: !3692, file: !3691, line: 102, baseType: !3709, size: 16, offset: 2400)
!3709 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !6, line: 16, baseType: !3710)
!3710 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!3711 = !DIDerivedType(tag: DW_TAG_member, name: "vibProfile", scope: !3692, file: !3691, line: 103, baseType: !3712, size: 16, offset: 2416)
!3712 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 16, elements: !89)
!3713 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !3692, file: !3691, line: 104, baseType: !3714, size: 64, offset: 2432)
!3714 = !DICompositeType(tag: DW_TAG_array_type, baseType: !1080, size: 64, elements: !89)
!3715 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !3692, file: !3691, line: 105, baseType: !3714, size: 64, offset: 2496)
!3716 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !3692, file: !3691, line: 106, baseType: !28, size: 32, offset: 2560)
!3717 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !3692, file: !3691, line: 107, baseType: !28, size: 32, offset: 2592)
!3718 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !3692, file: !3691, line: 108, baseType: !5, size: 32, offset: 2624)
!3719 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !3692, file: !3691, line: 109, baseType: !5, size: 32, offset: 2656)
!3720 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !3692, file: !3691, line: 110, baseType: !5, size: 32, offset: 2688)
!3721 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !3692, file: !3691, line: 111, baseType: !5, size: 32, offset: 2720)
!3722 = !DIDerivedType(tag: DW_TAG_member, name: "repeatTimer", scope: !3692, file: !3691, line: 112, baseType: !28, size: 32, offset: 2752)
!3723 = !DIDerivedType(tag: DW_TAG_member, name: "repeatLast", scope: !3692, file: !3691, line: 113, baseType: !5, size: 32, offset: 2784)
!3724 = !DIDerivedType(tag: DW_TAG_member, name: "vibPower", scope: !3692, file: !3691, line: 114, baseType: !1080, size: 32, offset: 2816)
!3725 = !DIDerivedType(tag: DW_TAG_member, name: "vibSmall", scope: !3692, file: !3691, line: 115, baseType: !28, size: 32, offset: 2848)
!3726 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !3692, file: !3691, line: 116, baseType: !3727, size: 192, offset: 2880)
!3727 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 192, elements: !3728)
!3728 = !{!3729}
!3729 = !DISubrange(count: 24)
!3730 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !3692, file: !3691, line: 117, baseType: !28, size: 32, offset: 3072)
!3731 = !DIDerivedType(tag: DW_TAG_member, name: "lastStatus", scope: !3692, file: !3691, line: 118, baseType: !28, size: 32, offset: 3104)
!3732 = !DIDerivedType(tag: DW_TAG_member, name: "gameHeld", scope: !3692, file: !3691, line: 119, baseType: !5, size: 32, offset: 3136)
!3733 = !DIDerivedType(tag: DW_TAG_member, name: "gamePressed", scope: !3692, file: !3691, line: 120, baseType: !5, size: 32, offset: 3168)
!3734 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeat", scope: !3692, file: !3691, line: 121, baseType: !5, size: 32, offset: 3200)
!3735 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatTimer", scope: !3692, file: !3691, line: 122, baseType: !28, size: 32, offset: 3232)
!3736 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatLast", scope: !3692, file: !3691, line: 123, baseType: !5, size: 32, offset: 3264)
!3737 = !DIDerivedType(tag: DW_TAG_member, name: "repeatDelay", scope: !3692, file: !3691, line: 124, baseType: !28, size: 32, offset: 3296)
!3738 = !DIDerivedType(tag: DW_TAG_member, name: "repeatInterval", scope: !3692, file: !3691, line: 125, baseType: !28, size: 32, offset: 3328)
!3739 = !DIDerivedType(tag: DW_TAG_member, name: "gameLeft", scope: !3692, file: !3691, line: 126, baseType: !3714, size: 64, offset: 3360)
!3740 = !DIDerivedType(tag: DW_TAG_member, name: "gameRight", scope: !3692, file: !3691, line: 127, baseType: !3714, size: 64, offset: 3424)
!3741 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B4", scope: !3692, file: !3691, line: 128, baseType: !3742, size: 96, offset: 3488)
!3742 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 96, elements: !3743)
!3743 = !{!3744}
!3744 = !DISubrange(count: 12)
!3745 = !DISubprogram(name: "BtlInput_IsPressed", scope: !27, file: !27, line: 145, type: !3543, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3746 = !DISubprogram(name: "Port_ProjectPoint", scope: !27, file: !27, line: 146, type: !3747, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3747 = !DISubroutineType(types: !3748)
!3748 = !{!28, !989, !990, !990}
!3749 = !DISubprogram(name: "Port_TargetLog", scope: !27, file: !27, line: 148, type: !3750, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!3750 = !DISubroutineType(types: !3751)
!3751 = !{null, !9, !9, !9, !9}
!3752 = !DISubprogram(name: "Port_CamFollowLog", scope: !27, file: !27, line: 306, type: !3750, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
