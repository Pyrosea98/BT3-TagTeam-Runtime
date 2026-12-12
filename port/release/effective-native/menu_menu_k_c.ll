; ModuleID = '/tmp/bt3/src/menu/menu_k_c.c'
source_filename = "/tmp/bt3/src/menu/menu_k_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.BracketReward = type { i32, i32 }

@sWorldSpeaker = internal unnamed_addr global i32 0, align 4, !dbg !0
@sWorldSaidRound = internal unnamed_addr global i32 -1, align 4, !dbg !127
@sWorldQuiet = internal unnamed_addr global i32 0, align 4, !dbg !125
@gProgress = external local_unnamed_addr global i32, align 4
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@.str = private unnamed_addr constant [14 x i8] c"fl_direct_out\00", align 1, !dbg !94
@.str.1 = private unnamed_addr constant [7 x i8] c"fl_out\00", align 1, !dbg !101
@.str.2 = private unnamed_addr constant [12 x i8] c"fl_guide_in\00", align 1, !dbg !106
@.str.3 = private unnamed_addr constant [12 x i8] c"fl_yusyo_in\00", align 1, !dbg !111
@.str.4 = private unnamed_addr constant [13 x i8] c"fl_guide_out\00", align 1, !dbg !113
@.str.5 = private unnamed_addr constant [13 x i8] c"fl_yusyo_out\00", align 1, !dbg !118
@.str.6 = private unnamed_addr constant [14 x i8] c"fl_haiboku_in\00", align 1, !dbg !120
@.str.7 = private unnamed_addr constant [16 x i8] c"fl_jyunyusyo_in\00", align 1, !dbg !122
@Grand_HostLine.hostBeforeFight = internal unnamed_addr constant [19 x i32] [i32 147, i32 148, i32 146, i32 147, i32 149, i32 151, i32 152, i32 153, i32 155, i32 154, i32 156, i32 157, i32 148, i32 151, i32 147, i32 148, i32 150, i32 151, i32 153], align 16, !dbg !129
@.str.8 = private unnamed_addr constant [47 x i8] c"tournament announcer round/match/sequence/line\00", align 1, !dbg !141
@switch.table.Bracket_UpdateSeq = private unnamed_addr constant [5 x i32] [i32 50, i32 126, i32 95, i32 175, i32 219], align 4
@switch.table.Bracket_UpdateSeq.9 = private unnamed_addr constant [5 x i32] [i32 61, i32 137, i32 106, i32 186, i32 230], align 4
@switch.table.Bracket_UpdateSeq.10 = private unnamed_addr constant [5 x i32] [i32 14, i32 7, i32 14, i32 14, i32 14], align 4
@switch.table.Bracket_UpdateSeq.11 = private unnamed_addr constant [5 x i32] [i32 62, i32 138, i32 107, i32 187, i32 231], align 4
@switch.table.Bracket_UpdateSeq.12 = private unnamed_addr constant [5 x i32] [i32 36, i32 125, i32 80, i32 161, i32 205], align 4
@switch.table.Bracket_UpdateSeq.13 = private unnamed_addr constant [5 x i32] [i32 56, i32 56, i32 54, i32 56, i32 56], align 4
@switch.table.Bracket_UpdateSeq.14 = private unnamed_addr constant [5 x i32] [i32 35, i32 143, i32 80, i32 160, i32 204], align 4
@switch.table.Bracket_UpdateSeq.16 = private unnamed_addr constant [5 x i32] [i32 76, i32 158, i32 121, i32 201, i32 245], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_WorldSceneReset() local_unnamed_addr #0 !dbg !154 {
  store i32 0, ptr @sWorldSpeaker, align 4, !dbg !157
  store i32 -1, ptr @sWorldSaidRound, align 4, !dbg !158
  store i32 0, ptr @sWorldQuiet, align 4, !dbg !159
  tail call void @Port_WorldSpeaker(i32 noundef 0) #5, !dbg !160
  tail call void @Port_SeriesCue(i32 noundef -1, i32 noundef 0) #5, !dbg !161
  ret void, !dbg !162
}

; Function Attrs: noimplicitfloat
declare !dbg !163 dso_local void @Port_WorldSpeaker(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !166 dso_local void @Port_SeriesCue(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_WorldAnnounce(i32 noundef %0) local_unnamed_addr #0 !dbg !169 {
    #dbg_value(i32 %0, !171, !DIExpression(), !172)
  %2 = add nsw i32 %0, 34259, !dbg !173
  tail call void @Voice_Play(i32 noundef 0, i32 noundef %2, i32 noundef 128, i32 noundef 0) #5, !dbg !174
  %3 = add nsw i32 %0, 1, !dbg !175
  store i32 %3, ptr @sWorldSpeaker, align 4, !dbg !176
  store i32 0, ptr @sWorldQuiet, align 4, !dbg !177
  tail call void @Port_WorldSpeaker(i32 noundef %3) #5, !dbg !178
  ret void, !dbg !179
}

; Function Attrs: noimplicitfloat
declare !dbg !180 dso_local void @Voice_Play(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_BigTournamentVoice(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !183 {
  %3 = alloca [512 x i8], align 16, !DIAssignID !203
    #dbg_assign(i1 poison, !192, !DIExpression(), !203, ptr %3, !DIExpression(), !204)
    #dbg_value(i32 %0, !189, !DIExpression(), !204)
    #dbg_value(ptr %1, !190, !DIExpression(), !204)
    #dbg_value(i32 %0, !191, !DIExpression(), !204)
    #dbg_value(i32 %0, !136, !DIExpression(), !205)
  %4 = add i32 %0, -126, !dbg !207
  %5 = icmp ult i32 %4, 19, !dbg !207
  br i1 %5, label %6, label %11, !dbg !207

6:                                                ; preds = %2
  %7 = zext nneg i32 %0 to i64, !dbg !208
  %8 = getelementptr i32, ptr @Grand_HostLine.hostBeforeFight, i64 %7, !dbg !208
  %9 = getelementptr i8, ptr %8, i64 -504, !dbg !208
  %10 = load i32, ptr %9, align 4, !dbg !208
  br label %11, !dbg !209

11:                                               ; preds = %2, %6
  %12 = phi i32 [ %10, %6 ], [ %0, %2 ], !dbg !210
    #dbg_value(i32 %12, !189, !DIExpression(), !204)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #6, !dbg !211
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(512) %3, i8 0, i64 512, i1 false), !dbg !212, !DIAssignID !213
    #dbg_assign(i8 0, !192, !DIExpression(), !213, ptr %3, !DIExpression(), !204)
  %13 = icmp ne ptr %1, null, !dbg !214
  %14 = icmp sgt i32 %12, -1
  %15 = select i1 %13, i1 %14, i1 false, !dbg !215
  br i1 %15, label %16, label %25, !dbg !215

16:                                               ; preds = %11
  %17 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !216
    #dbg_value(ptr addrspace(271) %17, !196, !DIExpression(), !217)
  %18 = getelementptr inbounds nuw i32, ptr addrspace(271) %17, i32 %12, !dbg !218
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 4, !dbg !218
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !218
  %21 = and i32 %20, -4, !dbg !219
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 %21, !dbg !220
    #dbg_value(ptr addrspace(271) %22, !202, !DIExpression(), !217)
  %23 = addrspacecast ptr addrspace(271) %22 to ptr, !dbg !221
  %24 = call i32 @PortA11y_Utf8(ptr noundef nonnull %3, i32 noundef 512, ptr noundef %23) #5, !dbg !222
  br label %25, !dbg !223

25:                                               ; preds = %16, %11
  %26 = add nsw i32 %12, 34259, !dbg !224
  call void @Voice_Play(i32 noundef 0, i32 noundef %26, i32 noundef 128, i32 noundef 0) #5, !dbg !225
  call void @Port_BigTournamentCue(i32 noundef %0, ptr noundef nonnull %3) #5, !dbg !226
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #6, !dbg !227
  ret void, !dbg !228
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #3

; Function Attrs: noimplicitfloat
declare !dbg !229 dso_local i32 @PortA11y_Utf8(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #2

; Function Attrs: noimplicitfloat
declare !dbg !234 dso_local void @Port_BigTournamentCue(i32 noundef, ptr noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_SeriesSay(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !239 {
    #dbg_value(i32 %0, !241, !DIExpression(), !243)
    #dbg_value(i32 %1, !242, !DIExpression(), !243)
  %3 = add nsw i32 %0, 34259, !dbg !244
  tail call void @Voice_Play(i32 noundef 0, i32 noundef %3, i32 noundef 128, i32 noundef 0) #5, !dbg !245
  tail call void @Port_SeriesCue(i32 noundef %0, i32 noundef %1) #5, !dbg !246
  ret void, !dbg !247
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_WorldSceneDialogue(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !248 {
    #dbg_value(ptr %0, !253, !DIExpression(), !390)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !391
    #dbg_value(ptr addrspace(271) %2, !254, !DIExpression(), !390)
  %3 = tail call i32 @Port_SeriesKind() #5, !dbg !392
  %4 = icmp eq i32 %3, 3, !dbg !393
  br i1 %4, label %5, label %27, !dbg !394

5:                                                ; preds = %1
  %6 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !395
    #dbg_value(i32 %6, !374, !DIExpression(), !396)
  switch i32 %6, label %26 [
    i32 5, label %7
    i32 0, label %7
  ], !dbg !397

7:                                                ; preds = %5, %5
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 732, !dbg !398
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !398
  %10 = and i32 %9, 4, !dbg !399
  %11 = icmp eq i32 %10, 0, !dbg !400
  br i1 %11, label %26, label %12, !dbg !401

12:                                               ; preds = %7
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 6724, !dbg !402
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !402
  %15 = load i32, ptr @sWorldSaidRound, align 4, !dbg !403
  %16 = icmp eq i32 %14, %15, !dbg !404
  br i1 %16, label %26, label %17, !dbg !405

17:                                               ; preds = %12
  %18 = load i32, ptr @sWorldQuiet, align 4, !dbg !406
  %19 = add nsw i32 %18, 1, !dbg !407
  store i32 %19, ptr @sWorldQuiet, align 4, !dbg !408
  %20 = icmp sgt i32 %18, 38, !dbg !409
  br i1 %20, label %21, label %74, !dbg !410

21:                                               ; preds = %17
  %22 = and i32 %14, 1, !dbg !411
  %23 = or disjoint i32 %22, 38874, !dbg !412
    #dbg_value(i32 %23, !377, !DIExpression(), !413)
  %24 = or disjoint i32 %22, 42274, !dbg !414
  tail call void @Voice_Play(i32 noundef 0, i32 noundef %24, i32 noundef 128, i32 noundef 0) #5, !dbg !415
  tail call void @Port_SeriesCue(i32 noundef %23, i32 noundef 1) #5, !dbg !416
  %25 = load i32, ptr addrspace(271) %13, align 4, !dbg !417
  store i32 %25, ptr @sWorldSaidRound, align 4, !dbg !418
  br label %74, !dbg !419

26:                                               ; preds = %5, %12, %7
  store i32 0, ptr @sWorldQuiet, align 4, !dbg !420
  br label %74

27:                                               ; preds = %1
  %28 = tail call i32 @Port_WorldSceneEnabled() #5, !dbg !421
  %29 = icmp eq i32 %28, 0, !dbg !423
  br i1 %29, label %74, label %30, !dbg !424

30:                                               ; preds = %27
  %31 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !425
    #dbg_value(i32 %31, !382, !DIExpression(), !390)
  switch i32 %31, label %65 [
    i32 5, label %32
    i32 0, label %32
  ], !dbg !426

32:                                               ; preds = %30, %30
  store i32 0, ptr @sWorldSpeaker, align 4, !dbg !427
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 732, !dbg !428
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !428
  %35 = and i32 %34, 4, !dbg !429
  %36 = icmp eq i32 %35, 0, !dbg !430
  br i1 %36, label %64, label %37, !dbg !431

37:                                               ; preds = %32
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 6724, !dbg !432
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !432
  %40 = load i32, ptr @sWorldSaidRound, align 4, !dbg !433
  %41 = icmp eq i32 %39, %40, !dbg !434
  br i1 %41, label %64, label %42, !dbg !435

42:                                               ; preds = %37
  %43 = load i32, ptr @sWorldQuiet, align 4, !dbg !436
  %44 = add nsw i32 %43, 1, !dbg !437
  store i32 %44, ptr @sWorldQuiet, align 4, !dbg !438
  %45 = icmp eq i32 %44, 30, !dbg !439
  br i1 %45, label %46, label %67, !dbg !440

46:                                               ; preds = %42
  %47 = tail call i32 @Port_WorldAncient() #5, !dbg !441
  %48 = icmp eq i32 %47, 0, !dbg !442
  br i1 %48, label %53, label %49, !dbg !443

49:                                               ; preds = %46
  %50 = load i32, ptr addrspace(271) %38, align 4, !dbg !444
  %51 = icmp eq i32 %50, 0, !dbg !445
  %52 = select i1 %51, i32 42778, i32 42814, !dbg !446
  br label %53, !dbg !441

53:                                               ; preds = %46, %49
  %54 = phi i32 [ %52, %49 ], [ 42005, %46 ], !dbg !447
    #dbg_value(i32 %54, !383, !DIExpression(), !448)
  tail call void @Voice_Play(i32 noundef 0, i32 noundef %54, i32 noundef 128, i32 noundef 0) #5, !dbg !449
  %55 = load i32, ptr addrspace(271) %38, align 4, !dbg !450
  store i32 %55, ptr @sWorldSaidRound, align 4, !dbg !451
  %56 = tail call i32 @Port_WorldAncient() #5, !dbg !452
  %57 = icmp eq i32 %56, 0, !dbg !453
  br i1 %57, label %62, label %58, !dbg !454

58:                                               ; preds = %53
  %59 = load i32, ptr addrspace(271) %38, align 4, !dbg !455
  %60 = icmp eq i32 %59, 0, !dbg !456
  %61 = select i1 %60, i32 -1, i32 -2, !dbg !457
  br label %62, !dbg !452

62:                                               ; preds = %53, %58
  %63 = phi i32 [ %61, %58 ], [ -3, %53 ], !dbg !458
  store i32 %63, ptr @sWorldSpeaker, align 4, !dbg !459
  br label %67, !dbg !460

64:                                               ; preds = %37, %32
  store i32 0, ptr @sWorldQuiet, align 4, !dbg !461
  br label %67

65:                                               ; preds = %30
  store i32 0, ptr @sWorldQuiet, align 4, !dbg !462
  %66 = load i32, ptr @sWorldSpeaker, align 4, !dbg !463
  br label %67

67:                                               ; preds = %64, %62, %42, %65
  %68 = phi i32 [ 0, %64 ], [ %63, %62 ], [ 0, %42 ], [ %66, %65 ], !dbg !463
  tail call void @Port_WorldSpeaker(i32 noundef %68) #5, !dbg !464
  %69 = load i32, ptr @sWorldSpeaker, align 4, !dbg !465
  %70 = icmp eq i32 %69, 37, !dbg !466
  %71 = icmp eq i32 %69, 52, !dbg !467
  %72 = or i1 %70, %71, !dbg !467
  %73 = zext i1 %72 to i32, !dbg !468
  br label %74

74:                                               ; preds = %27, %26, %21, %17, %67
  %75 = phi i32 [ 0, %26 ], [ %73, %67 ], [ 0, %17 ], [ 0, %21 ], [ 0, %27 ], !dbg !390
  ret i32 %75, !dbg !469
}

; Function Attrs: noimplicitfloat
declare !dbg !470 dso_local i32 @Port_SeriesKind() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !473 dso_local i32 @Voice_GetStat(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !476 dso_local i32 @Port_WorldSceneEnabled() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !477 dso_local i32 @Port_WorldAncient() local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Bracket_SetTalker(ptr noundef %0, i32 noundef %1) local_unnamed_addr #4 !dbg !478 {
    #dbg_value(ptr %0, !483, !DIExpression(), !485)
    #dbg_value(i32 %1, !484, !DIExpression(), !485)
  switch i32 %1, label %97 [
    i32 77, label %3
    i32 78, label %3
    i32 79, label %3
    i32 80, label %3
    i32 81, label %3
    i32 82, label %3
    i32 83, label %3
    i32 84, label %3
    i32 86, label %3
    i32 87, label %3
    i32 88, label %3
    i32 89, label %3
    i32 90, label %3
    i32 91, label %3
    i32 92, label %3
    i32 95, label %3
    i32 96, label %3
    i32 97, label %3
    i32 98, label %3
    i32 99, label %3
    i32 100, label %3
    i32 101, label %3
    i32 102, label %3
    i32 103, label %3
    i32 104, label %3
    i32 105, label %3
    i32 106, label %3
    i32 107, label %3
    i32 108, label %3
    i32 109, label %3
    i32 110, label %3
    i32 111, label %3
    i32 112, label %3
    i32 113, label %3
    i32 114, label %3
    i32 115, label %3
    i32 116, label %3
    i32 117, label %3
    i32 118, label %3
    i32 119, label %3
    i32 120, label %3
    i32 121, label %3
    i32 85, label %18
    i32 93, label %18
    i32 94, label %18
    i32 125, label %33
    i32 145, label %33
    i32 146, label %33
    i32 147, label %33
    i32 148, label %33
    i32 149, label %33
    i32 150, label %33
    i32 151, label %33
    i32 152, label %33
    i32 155, label %33
    i32 157, label %33
    i32 158, label %33
    i32 153, label %48
    i32 154, label %48
    i32 156, label %48
    i32 209, label %63
    i32 215, label %63
    i32 205, label %65
    i32 206, label %65
    i32 207, label %65
    i32 210, label %65
    i32 211, label %65
    i32 213, label %65
    i32 214, label %65
    i32 216, label %65
    i32 217, label %65
    i32 218, label %65
    i32 219, label %65
    i32 220, label %65
    i32 221, label %65
    i32 222, label %65
    i32 223, label %65
    i32 224, label %65
    i32 225, label %65
    i32 226, label %65
    i32 227, label %65
    i32 228, label %65
    i32 229, label %65
    i32 230, label %65
    i32 208, label %81
    i32 212, label %81
    i32 245, label %81
  ], !dbg !486

3:                                                ; preds = %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 748, !dbg !487
  store i32 0, ptr %4, align 4, !dbg !489
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 316, !dbg !490
  %6 = load ptr addrspace(271), ptr %5, align 4, !dbg !491
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 16, !dbg !492
  %8 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !492
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !493
  store ptr addrspace(271) %8, ptr %9, align 4, !dbg !494
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 64, !dbg !495
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !496
  store ptr addrspace(271) %10, ptr %11, align 4, !dbg !497
  %12 = load ptr addrspace(271), ptr addrspace(271) %7, align 4, !dbg !498
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 192, !dbg !499
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !500
  store ptr addrspace(271) %13, ptr %14, align 4, !dbg !501
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !502
  store ptr addrspace(271) null, ptr %15, align 4, !dbg !503
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 604, !dbg !504
  store ptr addrspace(271) null, ptr %16, align 4, !dbg !505
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !506
  store ptr addrspace(271) null, ptr %17, align 4, !dbg !507
  br label %97, !dbg !508

18:                                               ; preds = %2, %2, %2
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 748, !dbg !509
  store i32 1, ptr %19, align 4, !dbg !510
  %20 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !511
  store ptr addrspace(271) null, ptr %20, align 4, !dbg !512
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !513
  store ptr addrspace(271) null, ptr %21, align 4, !dbg !514
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !515
  store ptr addrspace(271) null, ptr %22, align 4, !dbg !516
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !517
  %24 = load ptr addrspace(271), ptr %23, align 4, !dbg !517
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 16, !dbg !518
  %26 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !518
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !519
  store ptr addrspace(271) %26, ptr %27, align 4, !dbg !520
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 64, !dbg !521
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 604, !dbg !522
  store ptr addrspace(271) %28, ptr %29, align 4, !dbg !523
  %30 = load ptr addrspace(271), ptr addrspace(271) %25, align 4, !dbg !524
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %30, i32 192, !dbg !525
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !526
  store ptr addrspace(271) %31, ptr %32, align 4, !dbg !527
  br label %97, !dbg !528

33:                                               ; preds = %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 748, !dbg !529
  store i32 0, ptr %34, align 4, !dbg !530
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 316, !dbg !531
  %36 = load ptr addrspace(271), ptr %35, align 4, !dbg !532
  %37 = getelementptr inbounds nuw i8, ptr addrspace(271) %36, i32 16, !dbg !533
  %38 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !533
  %39 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !534
  store ptr addrspace(271) %38, ptr %39, align 4, !dbg !535
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 64, !dbg !536
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !537
  store ptr addrspace(271) %40, ptr %41, align 4, !dbg !538
  %42 = load ptr addrspace(271), ptr addrspace(271) %37, align 4, !dbg !539
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 192, !dbg !540
  %44 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !541
  store ptr addrspace(271) %43, ptr %44, align 4, !dbg !542
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !543
  store ptr addrspace(271) null, ptr %45, align 4, !dbg !544
  %46 = getelementptr inbounds nuw i8, ptr %0, i64 604, !dbg !545
  store ptr addrspace(271) null, ptr %46, align 4, !dbg !546
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !547
  store ptr addrspace(271) null, ptr %47, align 4, !dbg !548
  br label %97, !dbg !549

48:                                               ; preds = %2, %2, %2
  %49 = getelementptr inbounds nuw i8, ptr %0, i64 748, !dbg !550
  store i32 1, ptr %49, align 4, !dbg !551
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !552
  store ptr addrspace(271) null, ptr %50, align 4, !dbg !553
  %51 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !554
  store ptr addrspace(271) null, ptr %51, align 4, !dbg !555
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !556
  store ptr addrspace(271) null, ptr %52, align 4, !dbg !557
  %53 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !558
  %54 = load ptr addrspace(271), ptr %53, align 4, !dbg !558
  %55 = getelementptr inbounds nuw i8, ptr addrspace(271) %54, i32 16, !dbg !559
  %56 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !559
  %57 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !560
  store ptr addrspace(271) %56, ptr %57, align 4, !dbg !561
  %58 = getelementptr inbounds nuw i8, ptr addrspace(271) %56, i32 64, !dbg !562
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 604, !dbg !563
  store ptr addrspace(271) %58, ptr %59, align 4, !dbg !564
  %60 = load ptr addrspace(271), ptr addrspace(271) %55, align 4, !dbg !565
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %60, i32 192, !dbg !566
  %62 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !567
  store ptr addrspace(271) %61, ptr %62, align 4, !dbg !568
  br label %97, !dbg !569

63:                                               ; preds = %2, %2
  %64 = getelementptr inbounds nuw i8, ptr %0, i64 752, !dbg !570
  store i32 0, ptr %64, align 4, !dbg !571
  br label %97, !dbg !572

65:                                               ; preds = %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2, %2
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 748, !dbg !573
  store i32 0, ptr %66, align 4, !dbg !574
  %67 = getelementptr inbounds nuw i8, ptr %0, i64 752, !dbg !575
  store i32 1, ptr %67, align 4, !dbg !576
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 316, !dbg !577
  %69 = load ptr addrspace(271), ptr %68, align 4, !dbg !578
  %70 = getelementptr inbounds nuw i8, ptr addrspace(271) %69, i32 16, !dbg !579
  %71 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !579
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !580
  store ptr addrspace(271) %71, ptr %72, align 4, !dbg !581
  %73 = getelementptr inbounds nuw i8, ptr addrspace(271) %71, i32 64, !dbg !582
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !583
  store ptr addrspace(271) %73, ptr %74, align 4, !dbg !584
  %75 = load ptr addrspace(271), ptr addrspace(271) %70, align 4, !dbg !585
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %75, i32 192, !dbg !586
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !587
  store ptr addrspace(271) %76, ptr %77, align 4, !dbg !588
  %78 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !589
  store ptr addrspace(271) null, ptr %78, align 4, !dbg !590
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 604, !dbg !591
  store ptr addrspace(271) null, ptr %79, align 4, !dbg !592
  %80 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !593
  store ptr addrspace(271) null, ptr %80, align 4, !dbg !594
  br label %97, !dbg !595

81:                                               ; preds = %2, %2, %2
  %82 = getelementptr inbounds nuw i8, ptr %0, i64 752, !dbg !596
  store i32 1, ptr %82, align 4, !dbg !597
  %83 = getelementptr inbounds nuw i8, ptr %0, i64 748, !dbg !598
  store i32 1, ptr %83, align 4, !dbg !599
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 584, !dbg !600
  store ptr addrspace(271) null, ptr %84, align 4, !dbg !601
  %85 = getelementptr inbounds nuw i8, ptr %0, i64 592, !dbg !602
  store ptr addrspace(271) null, ptr %85, align 4, !dbg !603
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 588, !dbg !604
  store ptr addrspace(271) null, ptr %86, align 4, !dbg !605
  %87 = getelementptr inbounds nuw i8, ptr %0, i64 320, !dbg !606
  %88 = load ptr addrspace(271), ptr %87, align 4, !dbg !606
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %88, i32 16, !dbg !607
  %90 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !607
  %91 = getelementptr inbounds nuw i8, ptr %0, i64 596, !dbg !608
  store ptr addrspace(271) %90, ptr %91, align 4, !dbg !609
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %90, i32 64, !dbg !610
  %93 = getelementptr inbounds nuw i8, ptr %0, i64 604, !dbg !611
  store ptr addrspace(271) %92, ptr %93, align 4, !dbg !612
  %94 = load ptr addrspace(271), ptr addrspace(271) %89, align 4, !dbg !613
  %95 = getelementptr inbounds nuw i8, ptr addrspace(271) %94, i32 192, !dbg !614
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 600, !dbg !615
  store ptr addrspace(271) %95, ptr %96, align 4, !dbg !616
  br label %97, !dbg !617

97:                                               ; preds = %2, %81, %65, %63, %48, %33, %18, %3
  ret void, !dbg !618
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Bracket_UpdateSeq(ptr noundef %0) local_unnamed_addr #0 !dbg !619 {
    #dbg_value(ptr %0, !623, !DIExpression(), !636)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 6716, !dbg !637
  %3 = load i32, ptr %2, align 4, !dbg !637
  switch i32 %3, label %715 [
    i32 0, label %716
    i32 1, label %4
    i32 2, label %41
    i32 3, label %58
    i32 4, label %75
    i32 5, label %98
    i32 6, label %115
    i32 7, label %132
    i32 8, label %157
    i32 9, label %174
    i32 10, label %194
    i32 432, label %211
    i32 11, label %222
    i32 51, label %241
    i32 52, label %242
    i32 53, label %248
    i32 54, label %272
    i32 55, label %284
    i32 56, label %296
    i32 57, label %308
    i32 101, label %311
    i32 102, label %351
    i32 103, label %365
    i32 104, label %380
    i32 105, label %394
    i32 151, label %399
    i32 152, label %403
    i32 153, label %409
    i32 251, label %446
    i32 252, label %460
    i32 253, label %466
    i32 254, label %487
    i32 255, label %493
    i32 256, label %499
    i32 257, label %505
    i32 258, label %523
    i32 259, label %529
    i32 260, label %541
    i32 261, label %542
    i32 262, label %548
    i32 301, label %549
    i32 302, label %563
    i32 303, label %569
    i32 304, label %590
    i32 305, label %596
    i32 351, label %602
    i32 352, label %616
    i32 353, label %622
    i32 354, label %628
    i32 355, label %633
    i32 356, label %639
    i32 357, label %657
    i32 358, label %663
    i32 359, label %675
    i32 360, label %676
    i32 361, label %682
    i32 201, label %683
    i32 202, label %697
    i32 203, label %703
    i32 204, label %709
  ], !dbg !639

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !640
  %6 = load i32, ptr %5, align 4, !dbg !641
  %7 = or i32 %6, 8, !dbg !642
  store i32 %7, ptr %5, align 4, !dbg !643
  %8 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !644
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 20, !dbg !646
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !646
  %11 = and i32 %10, 32, !dbg !647
  %12 = icmp eq i32 %11, 0, !dbg !648
  br i1 %12, label %14, label %13, !dbg !649

13:                                               ; preds = %4
  store i32 9, ptr %2, align 4, !dbg !650
  br label %716, !dbg !652

14:                                               ; preds = %4
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 132, !dbg !653
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !654
  %17 = icmp ult i32 %16, 5, !dbg !655
  br i1 %17, label %18, label %27, !dbg !655

18:                                               ; preds = %14
  %19 = zext nneg i32 %16 to i64, !dbg !655
  %20 = getelementptr inbounds nuw i32, ptr @switch.table.Bracket_UpdateSeq, i64 %19, !dbg !655
  %21 = load i32, ptr %20, align 4, !dbg !655
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 6724, !dbg !656
  %23 = load i32, ptr %22, align 4, !dbg !656
  %24 = shl nsw i32 %23, 1, !dbg !656
  %25 = add nsw i32 %24, %21, !dbg !656
  %26 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !656
  store i32 %25, ptr %26, align 4, !dbg !656
  br label %27, !dbg !658

27:                                               ; preds = %14, %18
  tail call fastcc void @Bracket_Say(ptr noundef nonnull %0) #7, !dbg !658
  %28 = load i32, ptr %2, align 4, !dbg !659
  %29 = add nsw i32 %28, 1, !dbg !660
  store i32 %29, ptr %2, align 4, !dbg !661
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !662
  %31 = load i32, ptr %30, align 4, !dbg !662
  tail call void @Bracket_SetTalker(ptr noundef nonnull %0, i32 noundef %31) #7, !dbg !663
  %32 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !664
  %33 = and i32 %32, 512, !dbg !666
  %34 = icmp eq i32 %33, 0, !dbg !667
  br i1 %34, label %716, label %35, !dbg !668

35:                                               ; preds = %27
  %36 = load i32, ptr %5, align 4, !dbg !669
  %37 = and i32 %36, 512, !dbg !670
  %38 = icmp eq i32 %37, 0, !dbg !671
  br i1 %38, label %716, label %39, !dbg !672

39:                                               ; preds = %35
  store i32 11, ptr %2, align 4, !dbg !673
  %40 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !675
  br label %716, !dbg !676

41:                                               ; preds = %1
  %42 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !677
  %43 = icmp eq i32 %42, 5, !dbg !679
  br i1 %43, label %44, label %47, !dbg !680

44:                                               ; preds = %41
  %45 = load i32, ptr %2, align 4, !dbg !681
  %46 = add nsw i32 %45, 1, !dbg !683
  store i32 %46, ptr %2, align 4, !dbg !684
  br label %716, !dbg !685

47:                                               ; preds = %41
  %48 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !686
  %49 = and i32 %48, 512, !dbg !688
  %50 = icmp eq i32 %49, 0, !dbg !689
  br i1 %50, label %716, label %51, !dbg !690

51:                                               ; preds = %47
  %52 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !691
  %53 = load i32, ptr %52, align 4, !dbg !691
  %54 = and i32 %53, 512, !dbg !692
  %55 = icmp eq i32 %54, 0, !dbg !693
  br i1 %55, label %716, label %56, !dbg !694

56:                                               ; preds = %51
  store i32 11, ptr %2, align 4, !dbg !695
  %57 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !697
  br label %716, !dbg !698

58:                                               ; preds = %1
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !699
  %60 = load i32, ptr %59, align 4, !dbg !700
  %61 = add nsw i32 %60, 1, !dbg !701
  store i32 %61, ptr %59, align 4, !dbg !702
  tail call fastcc void @Bracket_Say(ptr noundef nonnull %0) #7, !dbg !703
  %62 = load i32, ptr %59, align 4, !dbg !704
  tail call void @Bracket_SetTalker(ptr noundef nonnull %0, i32 noundef %62) #7, !dbg !705
  %63 = load i32, ptr %2, align 4, !dbg !706
  %64 = add nsw i32 %63, 1, !dbg !707
  store i32 %64, ptr %2, align 4, !dbg !708
  %65 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !709
  %66 = and i32 %65, 512, !dbg !711
  %67 = icmp eq i32 %66, 0, !dbg !712
  br i1 %67, label %716, label %68, !dbg !713

68:                                               ; preds = %58
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !714
  %70 = load i32, ptr %69, align 4, !dbg !714
  %71 = and i32 %70, 512, !dbg !715
  %72 = icmp eq i32 %71, 0, !dbg !716
  br i1 %72, label %716, label %73, !dbg !717

73:                                               ; preds = %68
  store i32 11, ptr %2, align 4, !dbg !718
  %74 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !720
  br label %716, !dbg !721

75:                                               ; preds = %1
  %76 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !722
  %77 = icmp eq i32 %76, 5, !dbg !724
  br i1 %77, label %78, label %87, !dbg !725

78:                                               ; preds = %75
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 6724, !dbg !726
  %80 = load i32, ptr %79, align 4, !dbg !726
  %81 = icmp eq i32 %80, 4, !dbg !729
  %82 = load i32, ptr %2, align 4, !dbg !730
  br i1 %81, label %83, label %85, !dbg !731

83:                                               ; preds = %78
  %84 = add nsw i32 %82, 1, !dbg !732
  store i32 %84, ptr %2, align 4, !dbg !734
  br label %716, !dbg !735

85:                                               ; preds = %78
  %86 = add nsw i32 %82, 5, !dbg !736
  store i32 %86, ptr %2, align 4, !dbg !738
  br label %716

87:                                               ; preds = %75
  %88 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !739
  %89 = and i32 %88, 512, !dbg !741
  %90 = icmp eq i32 %89, 0, !dbg !742
  br i1 %90, label %716, label %91, !dbg !743

91:                                               ; preds = %87
  %92 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !744
  %93 = load i32, ptr %92, align 4, !dbg !744
  %94 = and i32 %93, 512, !dbg !745
  %95 = icmp eq i32 %94, 0, !dbg !746
  br i1 %95, label %716, label %96, !dbg !747

96:                                               ; preds = %91
  store i32 11, ptr %2, align 4, !dbg !748
  %97 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !750
  br label %716, !dbg !751

98:                                               ; preds = %1
  %99 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !752
  %100 = load i32, ptr %99, align 4, !dbg !753
  %101 = add nsw i32 %100, 1, !dbg !754
  store i32 %101, ptr %99, align 4, !dbg !755
  tail call fastcc void @Bracket_Say(ptr noundef nonnull %0) #7, !dbg !756
  %102 = load i32, ptr %99, align 4, !dbg !757
  tail call void @Bracket_SetTalker(ptr noundef nonnull %0, i32 noundef %102) #7, !dbg !758
  %103 = load i32, ptr %2, align 4, !dbg !759
  %104 = add nsw i32 %103, 1, !dbg !760
  store i32 %104, ptr %2, align 4, !dbg !761
  %105 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !762
  %106 = and i32 %105, 512, !dbg !764
  %107 = icmp eq i32 %106, 0, !dbg !765
  br i1 %107, label %716, label %108, !dbg !766

108:                                              ; preds = %98
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !767
  %110 = load i32, ptr %109, align 4, !dbg !767
  %111 = and i32 %110, 512, !dbg !768
  %112 = icmp eq i32 %111, 0, !dbg !769
  br i1 %112, label %716, label %113, !dbg !770

113:                                              ; preds = %108
  store i32 11, ptr %2, align 4, !dbg !771
  %114 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !773
  br label %716, !dbg !774

115:                                              ; preds = %1
  %116 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !775
  %117 = icmp eq i32 %116, 5, !dbg !777
  br i1 %117, label %118, label %121, !dbg !778

118:                                              ; preds = %115
  %119 = load i32, ptr %2, align 4, !dbg !779
  %120 = add nsw i32 %119, 1, !dbg !781
  store i32 %120, ptr %2, align 4, !dbg !782
  br label %716, !dbg !783

121:                                              ; preds = %115
  %122 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !784
  %123 = and i32 %122, 512, !dbg !786
  %124 = icmp eq i32 %123, 0, !dbg !787
  br i1 %124, label %716, label %125, !dbg !788

125:                                              ; preds = %121
  %126 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !789
  %127 = load i32, ptr %126, align 4, !dbg !789
  %128 = and i32 %127, 512, !dbg !790
  %129 = icmp eq i32 %128, 0, !dbg !791
  br i1 %129, label %716, label %130, !dbg !792

130:                                              ; preds = %125
  store i32 11, ptr %2, align 4, !dbg !793
  %131 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !795
  br label %716, !dbg !796

132:                                              ; preds = %1
  %133 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !797
  %134 = getelementptr inbounds nuw i8, ptr addrspace(271) %133, i32 132, !dbg !798
  %135 = load i32, ptr addrspace(271) %134, align 4, !dbg !799
  %136 = icmp ult i32 %135, 5, !dbg !800
  br i1 %136, label %137, label %142, !dbg !800

137:                                              ; preds = %132
  %138 = zext nneg i32 %135 to i64, !dbg !800
  %139 = getelementptr inbounds nuw i32, ptr @switch.table.Bracket_UpdateSeq.9, i64 %138, !dbg !800
  %140 = load i32, ptr %139, align 4, !dbg !800
  %141 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !801
  store i32 %140, ptr %141, align 4, !dbg !801
  br label %142, !dbg !803

142:                                              ; preds = %132, %137
  tail call fastcc void @Bracket_Say(ptr noundef nonnull %0) #7, !dbg !803
  %143 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !804
  %144 = load i32, ptr %143, align 4, !dbg !804
  tail call void @Bracket_SetTalker(ptr noundef nonnull %0, i32 noundef %144) #7, !dbg !805
  %145 = load i32, ptr %2, align 4, !dbg !806
  %146 = add nsw i32 %145, 1, !dbg !807
  store i32 %146, ptr %2, align 4, !dbg !808
  %147 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !809
  %148 = and i32 %147, 512, !dbg !811
  %149 = icmp eq i32 %148, 0, !dbg !812
  br i1 %149, label %716, label %150, !dbg !813

150:                                              ; preds = %142
  %151 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !814
  %152 = load i32, ptr %151, align 4, !dbg !814
  %153 = and i32 %152, 512, !dbg !815
  %154 = icmp eq i32 %153, 0, !dbg !816
  br i1 %154, label %716, label %155, !dbg !817

155:                                              ; preds = %150
  store i32 11, ptr %2, align 4, !dbg !818
  %156 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !820
  br label %716, !dbg !821

157:                                              ; preds = %1
  %158 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !822
  %159 = icmp eq i32 %158, 5, !dbg !824
  br i1 %159, label %160, label %163, !dbg !825

160:                                              ; preds = %157
  %161 = load i32, ptr %2, align 4, !dbg !826
  %162 = add nsw i32 %161, 1, !dbg !828
  store i32 %162, ptr %2, align 4, !dbg !829
  br label %716, !dbg !830

163:                                              ; preds = %157
  %164 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !831
  %165 = and i32 %164, 512, !dbg !833
  %166 = icmp eq i32 %165, 0, !dbg !834
  br i1 %166, label %716, label %167, !dbg !835

167:                                              ; preds = %163
  %168 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !836
  %169 = load i32, ptr %168, align 4, !dbg !836
  %170 = and i32 %169, 512, !dbg !837
  %171 = icmp eq i32 %170, 0, !dbg !838
  br i1 %171, label %716, label %172, !dbg !839

172:                                              ; preds = %167
  store i32 11, ptr %2, align 4, !dbg !840
  %173 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !842
  br label %716, !dbg !843

174:                                              ; preds = %1
  %175 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !844
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %175, i32 132, !dbg !845
  %177 = load i32, ptr addrspace(271) %176, align 4, !dbg !846
  %178 = icmp ult i32 %177, 5, !dbg !847
  br i1 %178, label %179, label %189, !dbg !847

179:                                              ; preds = %174
  %180 = zext nneg i32 %177 to i64, !dbg !847
  %181 = getelementptr inbounds nuw i32, ptr @switch.table.Bracket_UpdateSeq.10, i64 %180, !dbg !847
  %182 = load i32, ptr %181, align 4, !dbg !847
  %183 = zext nneg i32 %177 to i64, !dbg !847
  %184 = getelementptr inbounds nuw i32, ptr @switch.table.Bracket_UpdateSeq.11, i64 %183, !dbg !847
  %185 = load i32, ptr %184, align 4, !dbg !847
  %186 = tail call i32 @Rand_Range(i32 noundef %182) #5, !dbg !848
  %187 = add i32 %186, %185, !dbg !848
  %188 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !848
  store i32 %187, ptr %188, align 4, !dbg !848
  br label %189, !dbg !850

189:                                              ; preds = %174, %179
  tail call fastcc void @Bracket_Say(ptr noundef nonnull %0) #7, !dbg !850
  %190 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !851
  %191 = load i32, ptr %190, align 4, !dbg !851
  tail call void @Bracket_SetTalker(ptr noundef nonnull %0, i32 noundef %191) #7, !dbg !852
  %192 = load i32, ptr %2, align 4, !dbg !853
  %193 = add nsw i32 %192, 1, !dbg !854
  store i32 %193, ptr %2, align 4, !dbg !855
  br label %716, !dbg !856

194:                                              ; preds = %1
  %195 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !857
  %196 = icmp eq i32 %195, 5, !dbg !859
  br i1 %196, label %197, label %200, !dbg !860

197:                                              ; preds = %194
  %198 = load i32, ptr %2, align 4, !dbg !861
  %199 = add nsw i32 %198, 1, !dbg !863
  store i32 %199, ptr %2, align 4, !dbg !864
  br label %716, !dbg !865

200:                                              ; preds = %194
  %201 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !866
  %202 = and i32 %201, 512, !dbg !868
  %203 = icmp eq i32 %202, 0, !dbg !869
  br i1 %203, label %716, label %204, !dbg !870

204:                                              ; preds = %200
  %205 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !871
  %206 = load i32, ptr %205, align 4, !dbg !871
  %207 = and i32 %206, 512, !dbg !872
  %208 = icmp eq i32 %207, 0, !dbg !873
  br i1 %208, label %716, label %209, !dbg !874

209:                                              ; preds = %204
  store i32 11, ptr %2, align 4, !dbg !875
  %210 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !877
  br label %716, !dbg !878

211:                                              ; preds = %1
  %212 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !879
  %213 = icmp eq i32 %212, 5, !dbg !881
  br i1 %213, label %221, label %214, !dbg !882

214:                                              ; preds = %211
  %215 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !883
  %216 = icmp eq i32 %215, 0, !dbg !884
  br i1 %216, label %221, label %217, !dbg !885

217:                                              ; preds = %214
  %218 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !886
  %219 = and i32 %218, 512, !dbg !887
  %220 = icmp eq i32 %219, 0, !dbg !888
  br i1 %220, label %716, label %221, !dbg !889

221:                                              ; preds = %217, %214, %211
  tail call void @Voice_StopWithLip() #5, !dbg !890
  store i32 0, ptr @sWorldSpeaker, align 4, !dbg !892
  tail call void @Port_WorldSpeaker(i32 noundef 0) #5, !dbg !893
  store i32 11, ptr %2, align 4, !dbg !894
  br label %716, !dbg !895

222:                                              ; preds = %1
  %223 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !896
  %224 = and i32 %223, 512, !dbg !898
  %225 = icmp eq i32 %224, 0, !dbg !899
  br i1 %225, label %226, label %230, !dbg !900

226:                                              ; preds = %222
  %227 = tail call fastcc i32 @Bracket_CompanionTurn(ptr noundef nonnull %0) #7, !dbg !901
  %228 = icmp eq i32 %227, 0, !dbg !902
  br i1 %228, label %230, label %229, !dbg !903

229:                                              ; preds = %226
  store i32 432, ptr %2, align 4, !dbg !904
  br label %716, !dbg !906

230:                                              ; preds = %226, %222
  %231 = getelementptr inbounds nuw i8, ptr %0, i64 6708, !dbg !907
  store i32 12, ptr %231, align 4, !dbg !908
  %232 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !909
  store i32 -1, ptr %232, align 4, !dbg !910
  %233 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !911
  %234 = load i32, ptr %233, align 4, !dbg !912
  %235 = and i32 %234, -11, !dbg !913
  %236 = or disjoint i32 %235, 2, !dbg !914
  store i32 %236, ptr %233, align 4, !dbg !915
  store i32 0, ptr %2, align 4, !dbg !916
  %237 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !917
  %238 = getelementptr inbounds nuw i8, ptr addrspace(271) %237, i32 20, !dbg !918
  %239 = load i32, ptr addrspace(271) %238, align 4, !dbg !919
  %240 = or i32 %239, 32, !dbg !920
  store i32 %240, ptr addrspace(271) %238, align 4, !dbg !921
  br label %716, !dbg !922

241:                                              ; preds = %1
  store i32 52, ptr %2, align 4, !dbg !923
  br label %242, !dbg !924

242:                                              ; preds = %1, %241
  %243 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !925
  %244 = load i32, ptr %243, align 4, !dbg !925
  %245 = and i32 %244, 2, !dbg !927
  %246 = icmp eq i32 %245, 0, !dbg !928
  br i1 %246, label %716, label %247, !dbg !929

247:                                              ; preds = %242
  store i32 53, ptr %2, align 4, !dbg !930
  br label %716, !dbg !932

248:                                              ; preds = %1
  %249 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !933
  %250 = load i32, ptr %249, align 4, !dbg !934
  %251 = and i32 %250, -9, !dbg !935
  store i32 %251, ptr %249, align 4, !dbg !936
  %252 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !937
  %253 = getelementptr inbounds nuw i8, ptr addrspace(271) %252, i32 132, !dbg !938
  %254 = load i32, ptr addrspace(271) %253, align 4, !dbg !939
  %255 = icmp ult i32 %254, 5, !dbg !940
  br i1 %255, label %256, label %264, !dbg !940

256:                                              ; preds = %248
  %257 = zext nneg i32 %254 to i64, !dbg !940
  %258 = getelementptr inbounds nuw i32, ptr @switch.table.Bracket_UpdateSeq.12, i64 %257, !dbg !940
  %259 = load i32, ptr %258, align 4, !dbg !940
  %260 = zext nneg i32 %254 to i64, !dbg !940
  %261 = getelementptr inbounds nuw i32, ptr @switch.table.Bracket_UpdateSeq.13, i64 %260, !dbg !940
  %262 = load i32, ptr %261, align 4, !dbg !940
  %263 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !941
  store i32 %259, ptr %263, align 4, !dbg !941
  store i32 %262, ptr %2, align 4, !dbg !941
  br label %264, !dbg !943

264:                                              ; preds = %248, %256
  tail call fastcc void @Bracket_Say(ptr noundef nonnull %0) #7, !dbg !943
  %265 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !944
  %266 = load i32, ptr %265, align 4, !dbg !944
  tail call void @Bracket_SetTalker(ptr noundef nonnull %0, i32 noundef %266) #7, !dbg !945
  %267 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !946
  %268 = and i32 %267, 512, !dbg !948
  %269 = icmp eq i32 %268, 0, !dbg !949
  br i1 %269, label %716, label %270, !dbg !950

270:                                              ; preds = %264
  store i32 57, ptr %2, align 4, !dbg !951
  %271 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !953
  br label %716, !dbg !954

272:                                              ; preds = %1
  %273 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !955
  %274 = icmp eq i32 %273, 5, !dbg !957
  br i1 %274, label %275, label %278, !dbg !958

275:                                              ; preds = %272
  %276 = load i32, ptr %2, align 4, !dbg !959
  %277 = add nsw i32 %276, 1, !dbg !961
  store i32 %277, ptr %2, align 4, !dbg !962
  br label %278, !dbg !963

278:                                              ; preds = %275, %272
  %279 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !964
  %280 = and i32 %279, 512, !dbg !966
  %281 = icmp eq i32 %280, 0, !dbg !967
  br i1 %281, label %716, label %282, !dbg !968

282:                                              ; preds = %278
  store i32 57, ptr %2, align 4, !dbg !969
  %283 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !971
  br label %716, !dbg !972

284:                                              ; preds = %1
  %285 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !973
  %286 = load i32, ptr %285, align 4, !dbg !974
  %287 = add nsw i32 %286, 1, !dbg !975
  store i32 %287, ptr %285, align 4, !dbg !976
  tail call fastcc void @Bracket_Say(ptr noundef nonnull %0) #7, !dbg !977
  %288 = load i32, ptr %2, align 4, !dbg !978
  %289 = add nsw i32 %288, 1, !dbg !979
  store i32 %289, ptr %2, align 4, !dbg !980
  %290 = load i32, ptr %285, align 4, !dbg !981
  tail call void @Bracket_SetTalker(ptr noundef nonnull %0, i32 noundef %290) #7, !dbg !982
  %291 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !983
  %292 = and i32 %291, 512, !dbg !985
  %293 = icmp eq i32 %292, 0, !dbg !986
  br i1 %293, label %716, label %294, !dbg !987

294:                                              ; preds = %284
  store i32 57, ptr %2, align 4, !dbg !988
  %295 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !990
  br label %716, !dbg !991

296:                                              ; preds = %1
  %297 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !992
  %298 = icmp eq i32 %297, 5, !dbg !994
  br i1 %298, label %299, label %302, !dbg !995

299:                                              ; preds = %296
  %300 = load i32, ptr %2, align 4, !dbg !996
  %301 = add nsw i32 %300, 1, !dbg !998
  store i32 %301, ptr %2, align 4, !dbg !999
  br label %302, !dbg !1000

302:                                              ; preds = %299, %296
  %303 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1001
  %304 = and i32 %303, 512, !dbg !1003
  %305 = icmp eq i32 %304, 0, !dbg !1004
  br i1 %305, label %716, label %306, !dbg !1005

306:                                              ; preds = %302
  store i32 57, ptr %2, align 4, !dbg !1006
  %307 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1008
  br label %716, !dbg !1009

308:                                              ; preds = %1
  %309 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1010
  %310 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !1011
  tail call void @Flash_GotoLabel(ptr noundef nonnull %310, ptr noundef nonnull @.str, i32 noundef 1) #5, !dbg !1012
  tail call void @Flash_Play(ptr noundef nonnull %309, i32 noundef 1) #5, !dbg !1013
  store i32 101, ptr %2, align 4, !dbg !1014
  br label %716, !dbg !1015

311:                                              ; preds = %1
  %312 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !1016
  %313 = load i32, ptr %312, align 4, !dbg !1017
  %314 = and i32 %313, -265, !dbg !1018
  %315 = or disjoint i32 %314, 256, !dbg !1019
  store i32 %315, ptr %312, align 4, !dbg !1020
  %316 = getelementptr inbounds nuw i8, ptr %0, i64 6724, !dbg !1021
  %317 = load i32, ptr %316, align 4, !dbg !1021
  %318 = icmp eq i32 %317, 0, !dbg !1023
  %319 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1024
  %320 = getelementptr inbounds nuw i8, ptr addrspace(271) %319, i32 132, !dbg !1024
  %321 = load i32, ptr addrspace(271) %320, align 4, !dbg !1024
  br i1 %318, label %322, label %330, !dbg !1025

322:                                              ; preds = %311
  switch i32 %321, label %341 [
    i32 0, label %323
    i32 1, label %338
    i32 2, label %327
    i32 3, label %328
    i32 4, label %329
  ], !dbg !1026

323:                                              ; preds = %322
  %324 = tail call i32 @Port_TagTourActive() #5, !dbg !1028
  %325 = icmp eq i32 %324, 0, !dbg !1028
  %326 = select i1 %325, i32 37, i32 51, !dbg !1030
  br label %338, !dbg !1031

327:                                              ; preds = %322
  br label %338, !dbg !1032

328:                                              ; preds = %322
  br label %338, !dbg !1033

329:                                              ; preds = %322
  br label %338, !dbg !1034

330:                                              ; preds = %311
  %331 = icmp ult i32 %321, 5, !dbg !1035
  br i1 %331, label %332, label %341, !dbg !1035

332:                                              ; preds = %330
  %333 = zext nneg i32 %321 to i64, !dbg !1035
  %334 = getelementptr inbounds nuw i32, ptr @switch.table.Bracket_UpdateSeq.14, i64 %333, !dbg !1035
  %335 = load i32, ptr %334, align 4, !dbg !1035
  %336 = mul nsw i32 %317, 3, !dbg !1037
  %337 = add nsw i32 %336, %335, !dbg !1037
  br label %338, !dbg !1039

338:                                              ; preds = %329, %328, %327, %323, %322, %332
  %339 = phi i32 [ %337, %332 ], [ 206, %329 ], [ 162, %328 ], [ 82, %327 ], [ %326, %323 ], [ 145, %322 ]
  %340 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1024
  store i32 %339, ptr %340, align 4, !dbg !1024
  br label %341, !dbg !1024

341:                                              ; preds = %330, %338, %322
  tail call fastcc void @Bracket_Say(ptr noundef nonnull %0) #7, !dbg !1024
  %342 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1024
  %343 = load i32, ptr %342, align 4, !dbg !1024
  tail call void @Bracket_SetTalker(ptr noundef nonnull %0, i32 noundef %343) #7, !dbg !1024
  %344 = load i32, ptr %2, align 4, !dbg !1040
  %345 = add nsw i32 %344, 1, !dbg !1041
  store i32 %345, ptr %2, align 4, !dbg !1042
  %346 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1043
  %347 = and i32 %346, 512, !dbg !1045
  %348 = icmp eq i32 %347, 0, !dbg !1046
  br i1 %348, label %716, label %349, !dbg !1047

349:                                              ; preds = %341
  store i32 103, ptr %2, align 4, !dbg !1048
  %350 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1050
  br label %716, !dbg !1051

351:                                              ; preds = %1
  %352 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1052
  %353 = icmp eq i32 %352, 5, !dbg !1054
  br i1 %353, label %354, label %357, !dbg !1055

354:                                              ; preds = %351
  %355 = load i32, ptr %2, align 4, !dbg !1056
  %356 = add nsw i32 %355, 1, !dbg !1058
  store i32 %356, ptr %2, align 4, !dbg !1059
  br label %716, !dbg !1060

357:                                              ; preds = %351
  %358 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1061
  %359 = and i32 %358, 512, !dbg !1063
  %360 = icmp eq i32 %359, 0, !dbg !1064
  br i1 %360, label %716, label %361, !dbg !1065

361:                                              ; preds = %357
  %362 = load i32, ptr %2, align 4, !dbg !1066
  %363 = add nsw i32 %362, 1, !dbg !1068
  store i32 %363, ptr %2, align 4, !dbg !1069
  %364 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1070
  br label %716, !dbg !1071

365:                                              ; preds = %1
  %366 = getelementptr inbounds nuw i8, ptr %0, i64 6724, !dbg !1072
  %367 = load i32, ptr %366, align 4, !dbg !1072
  %368 = icmp eq i32 %367, 0, !dbg !1074
  br i1 %368, label %379, label %369, !dbg !1075

369:                                              ; preds = %365
  %370 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1076
  %371 = load i32, ptr %370, align 4, !dbg !1076
  %372 = tail call i32 @Port_Rand() #5, !dbg !1078
  %373 = and i32 %372, 1, !dbg !1079
  %374 = add i32 %371, 1, !dbg !1080
  %375 = add i32 %374, %373, !dbg !1081
  store i32 %375, ptr %370, align 4, !dbg !1082
  tail call fastcc void @Bracket_Say(ptr noundef nonnull %0) #7, !dbg !1083
  %376 = load i32, ptr %2, align 4, !dbg !1084
  %377 = add nsw i32 %376, 1, !dbg !1085
  store i32 %377, ptr %2, align 4, !dbg !1086
  %378 = load i32, ptr %370, align 4, !dbg !1087
  tail call void @Bracket_SetTalker(ptr noundef nonnull %0, i32 noundef %378) #7, !dbg !1088
  br label %716, !dbg !1089

379:                                              ; preds = %365
  store i32 105, ptr %2, align 4, !dbg !1090
  br label %716

380:                                              ; preds = %1
  %381 = tail call i32 @Voice_GetStat(i32 noundef 0) #5, !dbg !1092
  %382 = icmp eq i32 %381, 5, !dbg !1094
  br i1 %382, label %383, label %386, !dbg !1095

383:                                              ; preds = %380
  %384 = load i32, ptr %2, align 4, !dbg !1096
  %385 = add nsw i32 %384, 1, !dbg !1098
  store i32 %385, ptr %2, align 4, !dbg !1099
  br label %716, !dbg !1100

386:                                              ; preds = %380
  %387 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1101
  %388 = and i32 %387, 512, !dbg !1103
  %389 = icmp eq i32 %388, 0, !dbg !1104
  br i1 %389, label %716, label %390, !dbg !1105

390:                                              ; preds = %386
  %391 = load i32, ptr %2, align 4, !dbg !1106
  %392 = add nsw i32 %391, 1, !dbg !1108
  store i32 %392, ptr %2, align 4, !dbg !1109
  %393 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1110
  br label %716, !dbg !1111

394:                                              ; preds = %1
  store i32 0, ptr %2, align 4, !dbg !1112
  %395 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !1113
  %396 = load i32, ptr %395, align 4, !dbg !1114
  %397 = and i32 %396, -257, !dbg !1115
  store i32 %397, ptr %395, align 4, !dbg !1116
  tail call void @Voice_StopWithLip() #5, !dbg !1117
  %398 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1118
  store i32 -1, ptr %398, align 4, !dbg !1119
  br label %716, !dbg !1120

399:                                              ; preds = %1
  store i32 152, ptr %2, align 4, !dbg !1121
  %400 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !1122
  %401 = load i32, ptr %400, align 4, !dbg !1123
  %402 = or i32 %401, 8, !dbg !1124
  store i32 %402, ptr %400, align 4, !dbg !1125
  br label %716, !dbg !1126

403:                                              ; preds = %1
  %404 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1127
  %405 = and i32 %404, 512, !dbg !1129
  %406 = icmp eq i32 %405, 0, !dbg !1130
  br i1 %406, label %716, label %407, !dbg !1131

407:                                              ; preds = %403
  store i32 153, ptr %2, align 4, !dbg !1132
  %408 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1134
  br label %716, !dbg !1135

409:                                              ; preds = %1
  %410 = tail call i32 @Grand_Count() #5, !dbg !1136
  %411 = icmp eq i32 %410, 0, !dbg !1137
  br i1 %411, label %438, label %412, !dbg !1138

412:                                              ; preds = %409
  %413 = tail call i32 @Grand_Advance() #5, !dbg !1139
    #dbg_value(i32 %413, !624, !DIExpression(), !1140)
  %414 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1141
  store i32 -1, ptr %414, align 4, !dbg !1142
  %415 = icmp eq i32 %413, 0, !dbg !1143
  br i1 %415, label %433, label %416, !dbg !1145

416:                                              ; preds = %412
  %417 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !1146
  %418 = load i32, ptr %417, align 4, !dbg !1148
  %419 = or i32 %418, 128, !dbg !1149
  store i32 %419, ptr %417, align 4, !dbg !1150
  %420 = icmp slt i32 %413, 0, !dbg !1151
  br i1 %420, label %436, label %421, !dbg !1152

421:                                              ; preds = %416
  %422 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1153
  %423 = getelementptr inbounds nuw i8, ptr addrspace(271) %422, i32 128, !dbg !1154
  %424 = load i32, ptr addrspace(271) %423, align 4, !dbg !1154
  %425 = icmp eq i32 %424, 0, !dbg !1155
  br i1 %425, label %436, label %426, !dbg !1156

426:                                              ; preds = %421
  %427 = tail call i32 @Port_TagTourActive() #5, !dbg !1157
  %428 = icmp eq i32 %427, 0, !dbg !1158
  br i1 %428, label %436, label %429, !dbg !1159

429:                                              ; preds = %426
  %430 = tail call i32 @Port_TagTourConfig(i32 noundef 0) #5, !dbg !1160
  %431 = icmp sgt i32 %430, 0, !dbg !1161
  %432 = select i1 %431, i32 251, i32 301, !dbg !1162
  br label %436

433:                                              ; preds = %412
  %434 = tail call i32 @Grand_Round() #5, !dbg !1163
  %435 = getelementptr inbounds nuw i8, ptr %0, i64 6724, !dbg !1165
  store i32 %434, ptr %435, align 4, !dbg !1166
  br label %436

436:                                              ; preds = %416, %426, %429, %421, %433
  %437 = phi i32 [ 101, %433 ], [ 201, %416 ], [ 251, %421 ], [ 301, %426 ], [ %432, %429 ], !dbg !1167
  store i32 %437, ptr %2, align 4, !dbg !1167
  br label %716

438:                                              ; preds = %409
  %439 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1168
  store i32 -1, ptr %439, align 4, !dbg !1169
  %440 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !1170
  %441 = load i32, ptr %440, align 4, !dbg !1171
  %442 = and i32 %441, -25, !dbg !1172
  store i32 %442, ptr %440, align 4, !dbg !1174
  store i32 0, ptr %2, align 4, !dbg !1175
  %443 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !1176
  %444 = getelementptr inbounds nuw i8, ptr %0, i64 224, !dbg !1177
  tail call void @Flash_GotoLabel(ptr noundef nonnull %444, ptr noundef nonnull @.str.1, i32 noundef 1) #5, !dbg !1178
  tail call void @Flash_Play(ptr noundef nonnull %443, i32 noundef 1) #5, !dbg !1179
  %445 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !1180
  tail call void @Flash_Play(ptr noundef nonnull %445, i32 noundef 1) #5, !dbg !1181
  tail call void @Flash_GotoLabel(ptr noundef nonnull %445, ptr noundef nonnull @.str.2, i32 noundef 1) #5, !dbg !1182
  tail call void @MsgWin_Open() #5, !dbg !1183
  br label %716, !dbg !1184

446:                                              ; preds = %1
  %447 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !1185
  tail call void @Flash_GotoLabel(ptr noundef nonnull %447, ptr noundef nonnull @.str.3, i32 noundef 1) #5, !dbg !1186
  %448 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !1187
  tail call void @Flash_GotoLabel(ptr noundef nonnull %448, ptr noundef nonnull @.str.4, i32 noundef 1) #5, !dbg !1188
  tail call void @MsgWin_Close() #5, !dbg !1189
  %449 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !1190
  %450 = load i32, ptr %449, align 4, !dbg !1191
  %451 = or i32 %450, 1024, !dbg !1192
  store i32 %451, ptr %449, align 4, !dbg !1193
    #dbg_value(i32 30, !628, !DIExpression(), !1194)
  %452 = getelementptr inbounds nuw i8, ptr %0, i64 6740, !dbg !1195
  %453 = load float, ptr %452, align 4, !dbg !1195
  %454 = fptosi float %453 to i32, !dbg !1196
  %455 = sub nsw i32 512, %454, !dbg !1197
  %456 = sdiv i32 %455, 30, !dbg !1198
  %457 = getelementptr inbounds nuw i8, ptr %0, i64 6736, !dbg !1199
  store i32 %456, ptr %457, align 4, !dbg !1200
  %458 = load i32, ptr %2, align 4, !dbg !1201
  %459 = add nsw i32 %458, 1, !dbg !1202
  store i32 %459, ptr %2, align 4, !dbg !1203
  br label %716

460:                                              ; preds = %1
  %461 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !1204
  %462 = load i32, ptr %461, align 4, !dbg !1204
  %463 = and i32 %462, 8, !dbg !1206
  %464 = icmp eq i32 %463, 0, !dbg !1207
  br i1 %464, label %716, label %465, !dbg !1208

465:                                              ; preds = %460
  store i32 253, ptr %2, align 4, !dbg !1209
  br label %716, !dbg !1211

466:                                              ; preds = %1
  %467 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !1212
  %468 = load i32, ptr %467, align 4, !dbg !1213
  %469 = and i32 %468, -9, !dbg !1214
  store i32 %469, ptr %467, align 4, !dbg !1215
  %470 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1216
  %471 = getelementptr inbounds nuw i8, ptr addrspace(271) %470, i32 132, !dbg !1217
  %472 = load i32, ptr addrspace(271) %471, align 4, !dbg !1218
  %473 = icmp ult i32 %472, 5, !dbg !1219
  br i1 %473, label %474, label %479, !dbg !1219

474:                                              ; preds = %466
  %475 = zext nneg i32 %472 to i64, !dbg !1219
  %476 = getelementptr inbounds nuw i32, ptr @switch.table.Bracket_UpdateSeq.16, i64 %475, !dbg !1219
  %477 = load i32, ptr %476, align 4, !dbg !1219
  %478 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1220
  store i32 %477, ptr %478, align 4, !dbg !1220
  br label %479, !dbg !1222

479:                                              ; preds = %466, %474
  tail call fastcc void @Bracket_Say(ptr noundef nonnull %0) #7, !dbg !1222
  %480 = load i32, ptr %2, align 4, !dbg !1223
  %481 = add nsw i32 %480, 1, !dbg !1224
  store i32 %481, ptr %2, align 4, !dbg !1225
  %482 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1226
  %483 = load i32, ptr %482, align 4, !dbg !1226
  tail call void @Bracket_SetTalker(ptr noundef nonnull %0, i32 noundef %483) #7, !dbg !1227
  %484 = load i32, ptr %467, align 4, !dbg !1228
  %485 = or i32 %484, 262144, !dbg !1229
  store i32 %485, ptr %467, align 4, !dbg !1230
  %486 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !1231
  tail call void @Flash_GotoLabel(ptr noundef nonnull %486, ptr noundef nonnull @.str.2, i32 noundef 1) #5, !dbg !1232
  tail call void @MsgWin_Open() #5, !dbg !1233
  br label %716, !dbg !1234

487:                                              ; preds = %1
  %488 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1235
  %489 = and i32 %488, 512, !dbg !1237
  %490 = icmp eq i32 %489, 0, !dbg !1238
  br i1 %490, label %716, label %491, !dbg !1239

491:                                              ; preds = %487
  store i32 255, ptr %2, align 4, !dbg !1240
  %492 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1242
  br label %716, !dbg !1243

493:                                              ; preds = %1
  %494 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !1244
  tail call void @Flash_GotoLabel(ptr noundef nonnull %494, ptr noundef nonnull @.str.4, i32 noundef 1) #5, !dbg !1245
  tail call void @MsgWin_Close() #5, !dbg !1246
  %495 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !1247
  tail call void @Flash_GotoLabel(ptr noundef nonnull %495, ptr noundef nonnull @.str.5, i32 noundef 1) #5, !dbg !1248
  tail call void @Bracket_GivePrizes(ptr noundef nonnull %0, i32 noundef 0) #5, !dbg !1249
  %496 = getelementptr inbounds nuw i8, ptr %0, i64 8332, !dbg !1250
  store i32 0, ptr %496, align 4, !dbg !1251
  %497 = load i32, ptr %2, align 4, !dbg !1252
  %498 = add nsw i32 %497, 1, !dbg !1253
  store i32 %498, ptr %2, align 4, !dbg !1254
  br label %716, !dbg !1255

499:                                              ; preds = %1
  %500 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !1256
  %501 = load i32, ptr %500, align 4, !dbg !1256
  %502 = and i32 %501, 8, !dbg !1258
  %503 = icmp eq i32 %502, 0, !dbg !1259
  br i1 %503, label %716, label %504, !dbg !1260

504:                                              ; preds = %499
  store i32 257, ptr %2, align 4, !dbg !1261
  br label %716, !dbg !1263

505:                                              ; preds = %1
  %506 = getelementptr inbounds nuw i8, ptr %0, i64 8264, !dbg !1264
  %507 = getelementptr inbounds nuw i8, ptr %0, i64 8332, !dbg !1265
  %508 = load i32, ptr %507, align 4, !dbg !1265
  %509 = sext i32 %508 to i64, !dbg !1266
  %510 = getelementptr inbounds %struct.BracketReward, ptr %506, i64 %509, !dbg !1266
  %511 = load i32, ptr %510, align 4, !dbg !1267
  %512 = getelementptr inbounds nuw i8, ptr %510, i64 4, !dbg !1268
  %513 = load i32, ptr %512, align 4, !dbg !1268
  tail call void @GetWin_Setup(i32 noundef %511, i32 noundef %513) #5, !dbg !1269
  %514 = load i32, ptr %507, align 4, !dbg !1270
  %515 = icmp eq i32 %514, 0, !dbg !1272
  br i1 %515, label %517, label %516, !dbg !1273

516:                                              ; preds = %505
  tail call void @GetWin_Next() #5, !dbg !1274
  br label %518, !dbg !1276

517:                                              ; preds = %505
  tail call void @GetWin_Open() #5, !dbg !1277
  br label %518

518:                                              ; preds = %517, %516
  %519 = load i32, ptr %507, align 4, !dbg !1279
  %520 = add nsw i32 %519, 1, !dbg !1280
  store i32 %520, ptr %507, align 4, !dbg !1281
  %521 = load i32, ptr %2, align 4, !dbg !1282
  %522 = add nsw i32 %521, 1, !dbg !1283
  store i32 %522, ptr %2, align 4, !dbg !1284
  br label %716, !dbg !1285

523:                                              ; preds = %1
  %524 = tail call i32 @GetWin_IsAnimating() #5, !dbg !1286
  %525 = icmp eq i32 %524, 0, !dbg !1288
  br i1 %525, label %716, label %526, !dbg !1289

526:                                              ; preds = %523
  %527 = load i32, ptr %2, align 4, !dbg !1290
  %528 = add nsw i32 %527, 1, !dbg !1292
  store i32 %528, ptr %2, align 4, !dbg !1293
  br label %716, !dbg !1294

529:                                              ; preds = %1
  %530 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1295
  %531 = and i32 %530, 512, !dbg !1297
  %532 = icmp eq i32 %531, 0, !dbg !1298
  br i1 %532, label %716, label %533, !dbg !1299

533:                                              ; preds = %529
  %534 = getelementptr inbounds nuw i8, ptr %0, i64 8332, !dbg !1300
  %535 = load i32, ptr %534, align 4, !dbg !1300
  %536 = getelementptr inbounds nuw i8, ptr %0, i64 8328, !dbg !1303
  %537 = load i32, ptr %536, align 4, !dbg !1303
  %538 = icmp eq i32 %535, %537, !dbg !1304
  %539 = select i1 %538, i32 260, i32 257, !dbg !1305
  store i32 %539, ptr %2, align 4, !dbg !1306
  %540 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1307
  br label %716, !dbg !1308

541:                                              ; preds = %1
  store i32 261, ptr %2, align 4, !dbg !1309
  tail call void @GetWin_Close() #5, !dbg !1310
  br label %716, !dbg !1311

542:                                              ; preds = %1
  %543 = tail call i32 @GetWin_IsAnimating() #5, !dbg !1312
  %544 = icmp eq i32 %543, 0, !dbg !1314
  br i1 %544, label %716, label %545, !dbg !1315

545:                                              ; preds = %542
  %546 = load i32, ptr %2, align 4, !dbg !1316
  %547 = add nsw i32 %546, 1, !dbg !1318
  store i32 %547, ptr %2, align 4, !dbg !1319
  br label %716, !dbg !1320

548:                                              ; preds = %1
  store i32 0, ptr %2, align 4, !dbg !1321
  tail call void @McFlow_Start(i32 noundef 0) #5, !dbg !1322
  br label %716, !dbg !1323

549:                                              ; preds = %1
  %550 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !1324
  tail call void @Flash_GotoLabel(ptr noundef nonnull %550, ptr noundef nonnull @.str.3, i32 noundef 1) #5, !dbg !1325
  %551 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !1326
  tail call void @Flash_GotoLabel(ptr noundef nonnull %551, ptr noundef nonnull @.str.4, i32 noundef 1) #5, !dbg !1327
  tail call void @MsgWin_Close() #5, !dbg !1328
  %552 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !1329
  %553 = load i32, ptr %552, align 4, !dbg !1330
  %554 = or i32 %553, 1024, !dbg !1331
  store i32 %554, ptr %552, align 4, !dbg !1332
    #dbg_value(i32 30, !630, !DIExpression(), !1333)
  %555 = getelementptr inbounds nuw i8, ptr %0, i64 6740, !dbg !1334
  %556 = load float, ptr %555, align 4, !dbg !1334
  %557 = fptosi float %556 to i32, !dbg !1335
  %558 = sub nsw i32 512, %557, !dbg !1336
  %559 = sdiv i32 %558, 30, !dbg !1337
  %560 = getelementptr inbounds nuw i8, ptr %0, i64 6736, !dbg !1338
  store i32 %559, ptr %560, align 4, !dbg !1339
  %561 = load i32, ptr %2, align 4, !dbg !1340
  %562 = add nsw i32 %561, 1, !dbg !1341
  store i32 %562, ptr %2, align 4, !dbg !1342
  br label %716

563:                                              ; preds = %1
  %564 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !1343
  %565 = load i32, ptr %564, align 4, !dbg !1343
  %566 = and i32 %565, 8, !dbg !1345
  %567 = icmp eq i32 %566, 0, !dbg !1346
  br i1 %567, label %716, label %568, !dbg !1347

568:                                              ; preds = %563
  store i32 303, ptr %2, align 4, !dbg !1348
  br label %716, !dbg !1350

569:                                              ; preds = %1
  %570 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !1351
  %571 = load i32, ptr %570, align 4, !dbg !1352
  %572 = and i32 %571, -9, !dbg !1353
  store i32 %572, ptr %570, align 4, !dbg !1354
  %573 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1355
  %574 = getelementptr inbounds nuw i8, ptr addrspace(271) %573, i32 132, !dbg !1356
  %575 = load i32, ptr addrspace(271) %574, align 4, !dbg !1357
  %576 = icmp ult i32 %575, 5, !dbg !1358
  br i1 %576, label %577, label %582, !dbg !1358

577:                                              ; preds = %569
  %578 = zext nneg i32 %575 to i64, !dbg !1358
  %579 = getelementptr inbounds nuw i32, ptr @switch.table.Bracket_UpdateSeq.16, i64 %578, !dbg !1358
  %580 = load i32, ptr %579, align 4, !dbg !1358
  %581 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1359
  store i32 %580, ptr %581, align 4, !dbg !1359
  br label %582, !dbg !1361

582:                                              ; preds = %569, %577
  tail call fastcc void @Bracket_Say(ptr noundef nonnull %0) #7, !dbg !1361
  %583 = load i32, ptr %2, align 4, !dbg !1362
  %584 = add nsw i32 %583, 1, !dbg !1363
  store i32 %584, ptr %2, align 4, !dbg !1364
  %585 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1365
  %586 = load i32, ptr %585, align 4, !dbg !1365
  tail call void @Bracket_SetTalker(ptr noundef nonnull %0, i32 noundef %586) #7, !dbg !1366
  %587 = load i32, ptr %570, align 4, !dbg !1367
  %588 = or i32 %587, 262144, !dbg !1368
  store i32 %588, ptr %570, align 4, !dbg !1369
  %589 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !1370
  tail call void @Flash_GotoLabel(ptr noundef nonnull %589, ptr noundef nonnull @.str.2, i32 noundef 1) #5, !dbg !1371
  tail call void @MsgWin_Open() #5, !dbg !1372
  br label %716, !dbg !1373

590:                                              ; preds = %1
  %591 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1374
  %592 = and i32 %591, 512, !dbg !1376
  %593 = icmp eq i32 %592, 0, !dbg !1377
  br i1 %593, label %716, label %594, !dbg !1378

594:                                              ; preds = %590
  store i32 305, ptr %2, align 4, !dbg !1379
  %595 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1381
  br label %716, !dbg !1382

596:                                              ; preds = %1
  store i32 0, ptr %2, align 4, !dbg !1383
  %597 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !1384
  %598 = load i32, ptr %597, align 4, !dbg !1385
  %599 = or i32 %598, 3, !dbg !1386
  store i32 %599, ptr %597, align 4, !dbg !1387
  %600 = getelementptr inbounds nuw i8, ptr %0, i64 6708, !dbg !1388
  store i32 15, ptr %600, align 4, !dbg !1389
  %601 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !1390
  store i32 0, ptr %601, align 4, !dbg !1391
  br label %716, !dbg !1392

602:                                              ; preds = %1
  %603 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !1393
  tail call void @Flash_GotoLabel(ptr noundef nonnull %603, ptr noundef nonnull @.str.6, i32 noundef 1) #5, !dbg !1394
  %604 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !1395
  tail call void @Flash_GotoLabel(ptr noundef nonnull %604, ptr noundef nonnull @.str.4, i32 noundef 1) #5, !dbg !1396
  tail call void @MsgWin_Close() #5, !dbg !1397
  %605 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !1398
  %606 = load i32, ptr %605, align 4, !dbg !1399
  %607 = or i32 %606, 1024, !dbg !1400
  store i32 %607, ptr %605, align 4, !dbg !1401
    #dbg_value(i32 30, !632, !DIExpression(), !1402)
  %608 = getelementptr inbounds nuw i8, ptr %0, i64 6740, !dbg !1403
  %609 = load float, ptr %608, align 4, !dbg !1403
  %610 = fptosi float %609 to i32, !dbg !1404
  %611 = sub nsw i32 512, %610, !dbg !1405
  %612 = sdiv i32 %611, 30, !dbg !1406
  %613 = getelementptr inbounds nuw i8, ptr %0, i64 6736, !dbg !1407
  store i32 %612, ptr %613, align 4, !dbg !1408
  %614 = load i32, ptr %2, align 4, !dbg !1409
  %615 = add nsw i32 %614, 1, !dbg !1410
  store i32 %615, ptr %2, align 4, !dbg !1411
  br label %716

616:                                              ; preds = %1
  %617 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !1412
  %618 = load i32, ptr %617, align 4, !dbg !1412
  %619 = and i32 %618, 8, !dbg !1414
  %620 = icmp eq i32 %619, 0, !dbg !1415
  br i1 %620, label %716, label %621, !dbg !1416

621:                                              ; preds = %616
  store i32 353, ptr %2, align 4, !dbg !1417
  br label %716, !dbg !1419

622:                                              ; preds = %1
  %623 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1420
  %624 = and i32 %623, 512, !dbg !1422
  %625 = icmp eq i32 %624, 0, !dbg !1423
  br i1 %625, label %716, label %626, !dbg !1424

626:                                              ; preds = %622
  store i32 354, ptr %2, align 4, !dbg !1425
  %627 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1427
  br label %716, !dbg !1428

628:                                              ; preds = %1
  %629 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !1429
  tail call void @Flash_GotoLabel(ptr noundef nonnull %629, ptr noundef nonnull @.str.7, i32 noundef 1) #5, !dbg !1430
  tail call void @Bracket_GivePrizes(ptr noundef nonnull %0, i32 noundef 1) #5, !dbg !1431
  %630 = getelementptr inbounds nuw i8, ptr %0, i64 8332, !dbg !1432
  store i32 0, ptr %630, align 4, !dbg !1433
  %631 = load i32, ptr %2, align 4, !dbg !1434
  %632 = add nsw i32 %631, 1, !dbg !1435
  store i32 %632, ptr %2, align 4, !dbg !1436
  br label %716, !dbg !1437

633:                                              ; preds = %1
  %634 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !1438
  %635 = load i32, ptr %634, align 4, !dbg !1438
  %636 = and i32 %635, 8, !dbg !1440
  %637 = icmp eq i32 %636, 0, !dbg !1441
  br i1 %637, label %716, label %638, !dbg !1442

638:                                              ; preds = %633
  store i32 356, ptr %2, align 4, !dbg !1443
  br label %716, !dbg !1445

639:                                              ; preds = %1
  %640 = getelementptr inbounds nuw i8, ptr %0, i64 8264, !dbg !1446
  %641 = getelementptr inbounds nuw i8, ptr %0, i64 8332, !dbg !1447
  %642 = load i32, ptr %641, align 4, !dbg !1447
  %643 = sext i32 %642 to i64, !dbg !1448
  %644 = getelementptr inbounds %struct.BracketReward, ptr %640, i64 %643, !dbg !1448
  %645 = load i32, ptr %644, align 4, !dbg !1449
  %646 = getelementptr inbounds nuw i8, ptr %644, i64 4, !dbg !1450
  %647 = load i32, ptr %646, align 4, !dbg !1450
  tail call void @GetWin_Setup(i32 noundef %645, i32 noundef %647) #5, !dbg !1451
  %648 = load i32, ptr %641, align 4, !dbg !1452
  %649 = icmp eq i32 %648, 0, !dbg !1454
  br i1 %649, label %651, label %650, !dbg !1455

650:                                              ; preds = %639
  tail call void @GetWin_Next() #5, !dbg !1456
  br label %652, !dbg !1458

651:                                              ; preds = %639
  tail call void @GetWin_Open() #5, !dbg !1459
  br label %652

652:                                              ; preds = %651, %650
  %653 = load i32, ptr %641, align 4, !dbg !1461
  %654 = add nsw i32 %653, 1, !dbg !1462
  store i32 %654, ptr %641, align 4, !dbg !1463
  %655 = load i32, ptr %2, align 4, !dbg !1464
  %656 = add nsw i32 %655, 1, !dbg !1465
  store i32 %656, ptr %2, align 4, !dbg !1466
  br label %716, !dbg !1467

657:                                              ; preds = %1
  %658 = tail call i32 @GetWin_IsAnimating() #5, !dbg !1468
  %659 = icmp eq i32 %658, 0, !dbg !1470
  br i1 %659, label %716, label %660, !dbg !1471

660:                                              ; preds = %657
  %661 = load i32, ptr %2, align 4, !dbg !1472
  %662 = add nsw i32 %661, 1, !dbg !1474
  store i32 %662, ptr %2, align 4, !dbg !1475
  br label %716, !dbg !1476

663:                                              ; preds = %1
  %664 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1477
  %665 = and i32 %664, 512, !dbg !1479
  %666 = icmp eq i32 %665, 0, !dbg !1480
  br i1 %666, label %716, label %667, !dbg !1481

667:                                              ; preds = %663
  %668 = getelementptr inbounds nuw i8, ptr %0, i64 8332, !dbg !1482
  %669 = load i32, ptr %668, align 4, !dbg !1482
  %670 = getelementptr inbounds nuw i8, ptr %0, i64 8328, !dbg !1485
  %671 = load i32, ptr %670, align 4, !dbg !1485
  %672 = icmp eq i32 %669, %671, !dbg !1486
  %673 = select i1 %672, i32 359, i32 356, !dbg !1487
  store i32 %673, ptr %2, align 4, !dbg !1488
  %674 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1489
  br label %716, !dbg !1490

675:                                              ; preds = %1
  store i32 360, ptr %2, align 4, !dbg !1491
  tail call void @GetWin_Close() #5, !dbg !1492
  br label %716, !dbg !1493

676:                                              ; preds = %1
  %677 = tail call i32 @GetWin_IsAnimating() #5, !dbg !1494
  %678 = icmp eq i32 %677, 0, !dbg !1496
  br i1 %678, label %716, label %679, !dbg !1497

679:                                              ; preds = %676
  %680 = load i32, ptr %2, align 4, !dbg !1498
  %681 = add nsw i32 %680, 1, !dbg !1500
  store i32 %681, ptr %2, align 4, !dbg !1501
  br label %716, !dbg !1502

682:                                              ; preds = %1
  store i32 0, ptr %2, align 4, !dbg !1503
  tail call void @McFlow_Start(i32 noundef 0) #5, !dbg !1504
  br label %716, !dbg !1505

683:                                              ; preds = %1
  %684 = getelementptr inbounds nuw i8, ptr %0, i64 268, !dbg !1506
  tail call void @Flash_GotoLabel(ptr noundef nonnull %684, ptr noundef nonnull @.str.6, i32 noundef 1) #5, !dbg !1507
  %685 = getelementptr inbounds nuw i8, ptr %0, i64 180, !dbg !1508
  tail call void @Flash_GotoLabel(ptr noundef nonnull %685, ptr noundef nonnull @.str.4, i32 noundef 1) #5, !dbg !1509
  tail call void @MsgWin_Close() #5, !dbg !1510
  %686 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !1511
  %687 = load i32, ptr %686, align 4, !dbg !1512
  %688 = or i32 %687, 1024, !dbg !1513
  store i32 %688, ptr %686, align 4, !dbg !1514
    #dbg_value(i32 30, !634, !DIExpression(), !1515)
  %689 = getelementptr inbounds nuw i8, ptr %0, i64 6740, !dbg !1516
  %690 = load float, ptr %689, align 4, !dbg !1516
  %691 = fptosi float %690 to i32, !dbg !1517
  %692 = sub nsw i32 512, %691, !dbg !1518
  %693 = sdiv i32 %692, 30, !dbg !1519
  %694 = getelementptr inbounds nuw i8, ptr %0, i64 6736, !dbg !1520
  store i32 %693, ptr %694, align 4, !dbg !1521
  %695 = load i32, ptr %2, align 4, !dbg !1522
  %696 = add nsw i32 %695, 1, !dbg !1523
  store i32 %696, ptr %2, align 4, !dbg !1524
  br label %716

697:                                              ; preds = %1
  %698 = getelementptr inbounds nuw i8, ptr %0, i64 276, !dbg !1525
  %699 = load i32, ptr %698, align 4, !dbg !1525
  %700 = and i32 %699, 8, !dbg !1527
  %701 = icmp eq i32 %700, 0, !dbg !1528
  br i1 %701, label %716, label %702, !dbg !1529

702:                                              ; preds = %697
  store i32 203, ptr %2, align 4, !dbg !1530
  br label %716, !dbg !1532

703:                                              ; preds = %1
  %704 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !1533
  %705 = and i32 %704, 512, !dbg !1535
  %706 = icmp eq i32 %705, 0, !dbg !1536
  br i1 %706, label %716, label %707, !dbg !1537

707:                                              ; preds = %703
  store i32 204, ptr %2, align 4, !dbg !1538
  %708 = tail call i32 @Snd_PlaySe(i32 noundef 1, i32 noundef 1) #5, !dbg !1540
  br label %716, !dbg !1541

709:                                              ; preds = %1
  store i32 0, ptr %2, align 4, !dbg !1542
  %710 = getelementptr inbounds nuw i8, ptr %0, i64 732, !dbg !1543
  %711 = load i32, ptr %710, align 4, !dbg !1544
  %712 = or i32 %711, 3, !dbg !1545
  store i32 %712, ptr %710, align 4, !dbg !1546
  %713 = getelementptr inbounds nuw i8, ptr %0, i64 6708, !dbg !1547
  store i32 15, ptr %713, align 4, !dbg !1548
  %714 = getelementptr inbounds nuw i8, ptr %0, i64 744, !dbg !1549
  store i32 0, ptr %714, align 4, !dbg !1550
  br label %716, !dbg !1551

715:                                              ; preds = %1
  tail call void @Voice_FadeOutStep(i32 noundef 0) #5, !dbg !1552
  br label %716, !dbg !1553

716:                                              ; preds = %1, %703, %707, %697, %702, %676, %679, %663, %667, %657, %660, %633, %638, %622, %626, %616, %621, %590, %594, %563, %568, %542, %545, %529, %533, %523, %526, %499, %504, %487, %491, %460, %465, %403, %407, %383, %390, %386, %369, %379, %354, %361, %357, %341, %349, %302, %306, %284, %294, %278, %282, %264, %270, %242, %247, %217, %221, %197, %209, %204, %200, %160, %172, %167, %163, %142, %150, %155, %118, %130, %125, %121, %98, %108, %113, %85, %83, %96, %91, %87, %58, %68, %73, %44, %56, %51, %47, %27, %35, %39, %715, %709, %683, %682, %675, %652, %628, %602, %596, %582, %549, %548, %541, %518, %493, %479, %446, %438, %436, %399, %394, %308, %230, %229, %189, %13
  ret void, !dbg !1554
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc void @Bracket_Say(ptr noundef %0) unnamed_addr #0 !dbg !1555 {
  %2 = alloca [512 x i8], align 16, !DIAssignID !1565
    #dbg_value(ptr %0, !1557, !DIExpression(), !1566)
  %3 = tail call i32 @Port_TagTourActive() #5, !dbg !1567
  %4 = icmp eq i32 %3, 0, !dbg !1569
  br i1 %4, label %14, label %5, !dbg !1570

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 6724, !dbg !1571
  %7 = load i32, ptr %6, align 4, !dbg !1571
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 6728, !dbg !1572
  %9 = load i32, ptr %8, align 4, !dbg !1572
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 6716, !dbg !1573
  %11 = load i32, ptr %10, align 4, !dbg !1573
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1574
  %13 = load i32, ptr %12, align 4, !dbg !1574
  tail call void @Port_Dbg3(ptr noundef nonnull @.str.8, i32 noundef %7, i32 noundef %9, i32 noundef %11, i32 noundef %13) #5, !dbg !1575
  br label %14, !dbg !1575

14:                                               ; preds = %5, %1
  %15 = tail call i32 @Port_SeriesKind() #5, !dbg !1576
    #dbg_value(i32 %15, !1558, !DIExpression(), !1566)
  switch i32 %15, label %16 [
    i32 0, label %30
    i32 4, label %21
  ], !dbg !1577

16:                                               ; preds = %14
  %17 = icmp ne i32 %15, 3, !dbg !1578
    #dbg_value(i1 %17, !1559, !DIExpression(DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !1579)
  %18 = zext i1 %17 to i32, !dbg !1580
    #dbg_value(i32 %18, !1559, !DIExpression(), !1579)
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 736
  %20 = load i32, ptr %19, align 4, !dbg !1581
  br label %26, !dbg !1582

21:                                               ; preds = %14
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1583
  %23 = load i32, ptr %22, align 4, !dbg !1583
  tail call void @Bracket_SetTalker(ptr noundef %0, i32 noundef %23) #7, !dbg !1584
  %24 = load i32, ptr %22, align 4, !dbg !1585
    #dbg_value(i32 %24, !1562, !DIExpression(), !1586)
  switch i32 %24, label %25 [
    i32 209, label %26
    i32 204, label %26
    i32 202, label %26
    i32 215, label %26
  ], !dbg !1587

25:                                               ; preds = %21
  br label %26, !dbg !1588

26:                                               ; preds = %16, %21, %25, %21, %21, %21
  %27 = phi i32 [ %20, %16 ], [ %24, %21 ], [ %24, %25 ], [ %24, %21 ], [ %24, %21 ], [ %24, %21 ], !dbg !1581
  %28 = phi i32 [ %18, %16 ], [ 1, %21 ], [ 2, %25 ], [ 1, %21 ], [ 1, %21 ], [ 1, %21 ], !dbg !1579
    #dbg_value(i32 %28, !1559, !DIExpression(), !1579)
    #dbg_value(i32 %27, !241, !DIExpression(), !1589)
    #dbg_value(i32 %28, !242, !DIExpression(), !1589)
  %29 = add nsw i32 %27, 34259, !dbg !1591
  tail call void @Voice_Play(i32 noundef 0, i32 noundef %29, i32 noundef 128, i32 noundef 0) #5, !dbg !1592
  tail call void @Port_SeriesCue(i32 noundef %27, i32 noundef %28) #5, !dbg !1593
  br label %78, !dbg !1594

30:                                               ; preds = %14
  %31 = tail call i32 @Port_WorldSceneEnabled() #5, !dbg !1595
  %32 = icmp eq i32 %31, 0, !dbg !1597
  br i1 %32, label %38, label %33, !dbg !1598

33:                                               ; preds = %30
  %34 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1599
  %35 = load i32, ptr %34, align 4, !dbg !1599
    #dbg_value(i32 %35, !171, !DIExpression(), !1601)
  %36 = add nsw i32 %35, 34259, !dbg !1603
  tail call void @Voice_Play(i32 noundef 0, i32 noundef %36, i32 noundef 128, i32 noundef 0) #5, !dbg !1604
  %37 = add nsw i32 %35, 1, !dbg !1605
  store i32 %37, ptr @sWorldSpeaker, align 4, !dbg !1606
  store i32 0, ptr @sWorldQuiet, align 4, !dbg !1607
  tail call void @Port_WorldSpeaker(i32 noundef %37) #5, !dbg !1608
  br label %78, !dbg !1609

38:                                               ; preds = %30
  %39 = tail call i32 @Port_TagTourActive() #5, !dbg !1610
  %40 = icmp eq i32 %39, 0, !dbg !1612
  br i1 %40, label %72, label %41, !dbg !1613

41:                                               ; preds = %38
  %42 = tail call i32 @Port_TagTourConfig(i32 noundef 2) #5, !dbg !1614
  %43 = icmp eq i32 %42, 1, !dbg !1615
  br i1 %43, label %44, label %72, !dbg !1616

44:                                               ; preds = %41
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1617
  %46 = load i32, ptr %45, align 4, !dbg !1617
  %47 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !1619
  %48 = load ptr addrspace(271), ptr %47, align 4, !dbg !1619
  %49 = addrspacecast ptr addrspace(271) %48 to ptr, !dbg !1620
    #dbg_assign(i1 poison, !192, !DIExpression(), !1565, ptr %2, !DIExpression(), !1621)
    #dbg_value(i32 %46, !189, !DIExpression(), !1621)
    #dbg_value(ptr %49, !190, !DIExpression(), !1621)
    #dbg_value(i32 %46, !191, !DIExpression(), !1621)
    #dbg_value(i32 %46, !136, !DIExpression(), !1623)
  %50 = add i32 %46, -126, !dbg !1625
  %51 = icmp ult i32 %50, 19, !dbg !1625
  br i1 %51, label %52, label %57, !dbg !1625

52:                                               ; preds = %44
  %53 = zext nneg i32 %46 to i64, !dbg !1626
  %54 = getelementptr i32, ptr @Grand_HostLine.hostBeforeFight, i64 %53, !dbg !1626
  %55 = getelementptr i8, ptr %54, i64 -504, !dbg !1626
  %56 = load i32, ptr %55, align 4, !dbg !1626
  br label %57, !dbg !1627

57:                                               ; preds = %52, %44
  %58 = phi i32 [ %56, %52 ], [ %46, %44 ], !dbg !1628
    #dbg_value(i32 %58, !189, !DIExpression(), !1621)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #6, !dbg !1629
  call void @llvm.memset.p0.i64(ptr noundef nonnull align 16 dereferenceable(512) %2, i8 0, i64 512, i1 false), !dbg !1630, !DIAssignID !1631
    #dbg_assign(i8 0, !192, !DIExpression(), !1631, ptr %2, !DIExpression(), !1621)
  %59 = icmp ne ptr %49, null, !dbg !1632
  %60 = icmp sgt i32 %58, -1
  %61 = select i1 %59, i1 %60, i1 false, !dbg !1633
  br i1 %61, label %62, label %70, !dbg !1633

62:                                               ; preds = %57
    #dbg_value(ptr addrspace(271) %48, !196, !DIExpression(), !1634)
  %63 = getelementptr inbounds nuw i32, ptr addrspace(271) %48, i32 %58, !dbg !1635
  %64 = getelementptr inbounds nuw i8, ptr addrspace(271) %63, i32 4, !dbg !1635
  %65 = load i32, ptr addrspace(271) %64, align 4, !dbg !1635
  %66 = and i32 %65, -4, !dbg !1636
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %48, i32 %66, !dbg !1637
    #dbg_value(ptr addrspace(271) %67, !202, !DIExpression(), !1634)
  %68 = addrspacecast ptr addrspace(271) %67 to ptr, !dbg !1638
  %69 = call i32 @PortA11y_Utf8(ptr noundef nonnull %2, i32 noundef 512, ptr noundef %68) #5, !dbg !1639
  br label %70, !dbg !1640

70:                                               ; preds = %57, %62
  %71 = add nsw i32 %58, 34259, !dbg !1641
  call void @Voice_Play(i32 noundef 0, i32 noundef %71, i32 noundef 128, i32 noundef 0) #5, !dbg !1642
  call void @Port_BigTournamentCue(i32 noundef %46, ptr noundef nonnull %2) #5, !dbg !1643
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #6, !dbg !1644
  br label %78, !dbg !1645

72:                                               ; preds = %41, %38
  %73 = getelementptr inbounds nuw i8, ptr %0, i64 28, !dbg !1646
  %74 = load ptr addrspace(271), ptr %73, align 4, !dbg !1646
  %75 = addrspacecast ptr addrspace(271) %74 to ptr, !dbg !1648
  %76 = getelementptr inbounds nuw i8, ptr %0, i64 736, !dbg !1649
  %77 = load i32, ptr %76, align 4, !dbg !1649
  tail call void @Voice_PlayWithSubtitle(ptr noundef %75, i32 noundef 34259, i32 noundef %77) #5, !dbg !1650
  br label %78

78:                                               ; preds = %33, %72, %70, %26
  ret void, !dbg !1651
}

; Function Attrs: noimplicitfloat
declare !dbg !1652 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1655 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1658 dso_local void @Voice_StopWithLip() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @Bracket_CompanionTurn(ptr noundef readonly captures(none) %0) unnamed_addr #0 !dbg !1659 {
    #dbg_value(ptr %0, !1663, !DIExpression(), !1670)
  %2 = tail call i32 @Port_SeriesKind() #5, !dbg !1671
    #dbg_value(i32 %2, !1664, !DIExpression(), !1670)
  %3 = load i32, ptr @sWorldSaidRound, align 4, !dbg !1672
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 6724, !dbg !1674
  %5 = load i32, ptr %4, align 4, !dbg !1674
  %6 = icmp eq i32 %3, %5, !dbg !1675
  br i1 %6, label %31, label %7, !dbg !1676

7:                                                ; preds = %1
  %8 = icmp eq i32 %2, 3, !dbg !1677
  br i1 %8, label %9, label %13, !dbg !1678

9:                                                ; preds = %7
  %10 = and i32 %5, 1, !dbg !1679
  %11 = or disjoint i32 %10, 38874, !dbg !1681
    #dbg_value(i32 %11, !1665, !DIExpression(), !1670)
  %12 = or disjoint i32 %10, 42274, !dbg !1682
  tail call void @Voice_Play(i32 noundef 0, i32 noundef %12, i32 noundef 128, i32 noundef 0) #5, !dbg !1683
  tail call void @Port_SeriesCue(i32 noundef %11, i32 noundef 1) #5, !dbg !1684
  br label %29, !dbg !1685

13:                                               ; preds = %7
  %14 = tail call i32 @Port_WorldSceneEnabled() #5, !dbg !1686
  %15 = icmp eq i32 %14, 0, !dbg !1687
  br i1 %15, label %31, label %16, !dbg !1688

16:                                               ; preds = %13
  %17 = tail call i32 @Port_WorldAncient() #5, !dbg !1689
    #dbg_value(i32 %17, !1666, !DIExpression(), !1690)
  %18 = icmp eq i32 %17, 0, !dbg !1691
  br i1 %18, label %26, label %19, !dbg !1692

19:                                               ; preds = %16
  %20 = load i32, ptr %4, align 4, !dbg !1693
  %21 = icmp eq i32 %20, 0, !dbg !1694
  %22 = select i1 %21, i32 42778, i32 42814, !dbg !1695
    #dbg_value(i32 %22, !1665, !DIExpression(), !1670)
  tail call void @Voice_Play(i32 noundef 0, i32 noundef %22, i32 noundef 128, i32 noundef 0) #5, !dbg !1696
  %23 = load i32, ptr %4, align 4, !dbg !1697
  %24 = icmp eq i32 %23, 0, !dbg !1698
  %25 = select i1 %24, i32 -1, i32 -2, !dbg !1699
  br label %27, !dbg !1700

26:                                               ; preds = %16
    #dbg_value(i32 %22, !1665, !DIExpression(), !1670)
  tail call void @Voice_Play(i32 noundef 0, i32 noundef 42005, i32 noundef 128, i32 noundef 0) #5, !dbg !1696
  br label %27, !dbg !1701

27:                                               ; preds = %26, %19
  %28 = phi i32 [ %25, %19 ], [ -3, %26 ], !dbg !1702
  store i32 %28, ptr @sWorldSpeaker, align 4, !dbg !1703
  tail call void @Port_WorldSpeaker(i32 noundef %28) #5, !dbg !1704
  br label %29

29:                                               ; preds = %27, %9
  %30 = load i32, ptr %4, align 4, !dbg !1705
  store i32 %30, ptr @sWorldSaidRound, align 4, !dbg !1706
  store i32 0, ptr @sWorldQuiet, align 4, !dbg !1707
  br label %31, !dbg !1708

31:                                               ; preds = %13, %1, %29
  %32 = phi i32 [ 0, %1 ], [ 1, %29 ], [ 0, %13 ], !dbg !1670
  ret i32 %32, !dbg !1709
}

; Function Attrs: noimplicitfloat
declare !dbg !1710 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1714 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1717 dso_local i32 @Port_TagTourActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1718 dso_local i32 @Port_Rand() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1721 dso_local i32 @Grand_Count() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1723 dso_local i32 @Grand_Advance() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1724 dso_local i32 @Port_TagTourConfig(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1725 dso_local i32 @Grand_Round() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1726 dso_local void @MsgWin_Open() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1727 dso_local void @MsgWin_Close() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1728 dso_local void @Bracket_GivePrizes(ptr noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1729 dso_local void @GetWin_Setup(i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1732 dso_local void @GetWin_Next() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1733 dso_local void @GetWin_Open() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1734 dso_local i32 @GetWin_IsAnimating() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1735 dso_local void @GetWin_Close() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1736 dso_local void @McFlow_Start(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1739 dso_local void @Voice_FadeOutStep(i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1740 dso_local void @Port_Dbg3(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !1743 dso_local void @Voice_PlayWithSubtitle(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #1

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: readwrite, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nounwind }
attributes #7 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!146, !147, !148, !149, !150, !151, !152}
!llvm.ident = !{!153}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sWorldSpeaker", scope: !2, file: !96, line: 21, type: !29, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !12, globals: !93, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/tmp/bt3/src/menu/menu_k_c.c", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!4 = !{!5}
!5 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "SeriesSpeaker", file: !6, line: 3, baseType: !7, size: 32, elements: !8)
!6 = !DIFile(filename: "port/include/tournament_series.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !{!9, !10, !11}
!9 = !DIEnumerator(name: "SERIES_ARENA", value: 0)
!10 = !DIEnumerator(name: "SERIES_HOST", value: 1)
!11 = !DIEnumerator(name: "SERIES_PUAR", value: 2)
!12 = !{!13, !18, !22, !28}
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !16, line: 16, baseType: !17)
!16 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!17 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !20)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !16, line: 14, baseType: !21)
!21 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourProgress2", file: !24, line: 143, baseType: !25)
!24 = !DIFile(filename: "include/menu/menu_k.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!25 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourProgress2", file: !24, line: 128, size: 8704, elements: !26)
!26 = !{!27, !30, !31, !36, !37, !38, !42, !43, !44, !45, !46, !47, !48, !72}
!27 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !25, file: !24, line: 129, baseType: !28, size: 32)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !16, line: 17, baseType: !29)
!29 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "baseFile", scope: !25, file: !24, line: 130, baseType: !28, size: 32, offset: 32)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !25, file: !24, line: 131, baseType: !32, size: 96, offset: 64)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 96, elements: !34)
!33 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!34 = !{!35}
!35 = !DISubrange(count: 3)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !25, file: !24, line: 132, baseType: !28, size: 32, offset: 160)
!37 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !25, file: !24, line: 133, baseType: !28, size: 32, offset: 192)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !25, file: !24, line: 134, baseType: !39, size: 800, offset: 224)
!39 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 800, elements: !40)
!40 = !{!41}
!41 = !DISubrange(count: 100)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "entry", scope: !25, file: !24, line: 135, baseType: !28, size: 32, offset: 1024)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "tour", scope: !25, file: !24, line: 136, baseType: !28, size: 32, offset: 1056)
!44 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !25, file: !24, line: 137, baseType: !28, size: 32, offset: 1088)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "entryNum", scope: !25, file: !24, line: 138, baseType: !28, size: 32, offset: 1120)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "round", scope: !25, file: !24, line: 139, baseType: !28, size: 32, offset: 1152)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !25, file: !24, line: 140, baseType: !28, size: 32, offset: 1184)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "ents", scope: !25, file: !24, line: 141, baseType: !49, size: 5440, offset: 1216)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourEntrants", file: !24, line: 122, baseType: !50)
!50 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourEntrants", file: !24, line: 120, size: 5440, elements: !51)
!51 = !{!52}
!52 = !DIDerivedType(tag: DW_TAG_member, name: "e", scope: !50, file: !24, line: 121, baseType: !53, size: 5440)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !54, size: 5440, elements: !70)
!54 = !DIDerivedType(tag: DW_TAG_typedef, name: "BrkEntrant", file: !24, line: 89, baseType: !55)
!55 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BrkEntrant", file: !24, line: 80, size: 320, elements: !56)
!56 = !{!57, !58, !59, !60, !61, !62, !63, !66}
!57 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !55, file: !24, line: 81, baseType: !15, size: 16)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !55, file: !24, line: 82, baseType: !15, size: 16, offset: 16)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !55, file: !24, line: 83, baseType: !28, size: 32, offset: 32)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !55, file: !24, line: 84, baseType: !28, size: 32, offset: 64)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !55, file: !24, line: 85, baseType: !28, size: 32, offset: 96)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !55, file: !24, line: 86, baseType: !28, size: 32, offset: 128)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !55, file: !24, line: 87, baseType: !64, size: 32, offset: 160)
!64 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !16, line: 21, baseType: !65)
!65 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "item", scope: !55, file: !24, line: 88, baseType: !67, size: 128, offset: 192)
!67 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 128, elements: !68)
!68 = !{!69}
!69 = !DISubrange(count: 8)
!70 = !{!71}
!71 = !DISubrange(count: 17)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "matches", scope: !25, file: !24, line: 142, baseType: !73, size: 2048, offset: 6656)
!73 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourMatches", file: !24, line: 126, baseType: !74)
!74 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourMatches", file: !24, line: 124, size: 2048, elements: !75)
!75 = !{!76}
!76 = !DIDerivedType(tag: DW_TAG_member, name: "m", scope: !74, file: !24, line: 125, baseType: !77, size: 2048)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !78, size: 2048, elements: !91)
!78 = !DIDerivedType(tag: DW_TAG_typedef, name: "TourMatch", file: !24, line: 109, baseType: !79)
!79 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TourMatch", file: !24, line: 101, size: 128, elements: !80)
!80 = !{!81, !82, !86, !87, !88, !89, !90}
!81 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !79, file: !24, line: 102, baseType: !15, size: 16)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "ent", scope: !79, file: !24, line: 103, baseType: !83, size: 32, offset: 16)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 32, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 2)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !79, file: !24, line: 104, baseType: !15, size: 16, offset: 48)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !79, file: !24, line: 105, baseType: !15, size: 16, offset: 64)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "vsAnim", scope: !79, file: !24, line: 106, baseType: !15, size: 16, offset: 80)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "view", scope: !79, file: !24, line: 107, baseType: !15, size: 16, offset: 96)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "winAnim", scope: !79, file: !24, line: 108, baseType: !15, size: 16, offset: 112)
!91 = !{!92}
!92 = !DISubrange(count: 16)
!93 = !{!94, !101, !106, !111, !113, !118, !120, !122, !0, !125, !127, !129, !141}
!94 = !DIGlobalVariableExpression(var: !95, expr: !DIExpression())
!95 = distinct !DIGlobalVariable(scope: null, file: !96, line: 493, type: !97, isLocal: true, isDefinition: true)
!96 = !DIFile(filename: "bt3/src/menu/menu_k_c.c", directory: "/tmp")
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 112, elements: !99)
!98 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!99 = !{!100}
!100 = !DISubrange(count: 14)
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(scope: null, file: !96, line: 619, type: !103, isLocal: true, isDefinition: true)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 56, elements: !104)
!104 = !{!105}
!105 = !DISubrange(count: 7)
!106 = !DIGlobalVariableExpression(var: !107, expr: !DIExpression())
!107 = distinct !DIGlobalVariable(scope: null, file: !96, line: 622, type: !108, isLocal: true, isDefinition: true)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 96, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 12)
!111 = !DIGlobalVariableExpression(var: !112, expr: !DIExpression())
!112 = distinct !DIGlobalVariable(scope: null, file: !96, line: 629, type: !108, isLocal: true, isDefinition: true)
!113 = !DIGlobalVariableExpression(var: !114, expr: !DIExpression())
!114 = distinct !DIGlobalVariable(scope: null, file: !96, line: 630, type: !115, isLocal: true, isDefinition: true)
!115 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 104, elements: !116)
!116 = !{!117}
!117 = !DISubrange(count: 13)
!118 = !DIGlobalVariableExpression(var: !119, expr: !DIExpression())
!119 = distinct !DIGlobalVariable(scope: null, file: !96, line: 678, type: !115, isLocal: true, isDefinition: true)
!120 = !DIGlobalVariableExpression(var: !121, expr: !DIExpression())
!121 = distinct !DIGlobalVariable(scope: null, file: !96, line: 787, type: !97, isLocal: true, isDefinition: true)
!122 = !DIGlobalVariableExpression(var: !123, expr: !DIExpression())
!123 = distinct !DIGlobalVariable(scope: null, file: !96, line: 808, type: !124, isLocal: true, isDefinition: true)
!124 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 128, elements: !91)
!125 = !DIGlobalVariableExpression(var: !126, expr: !DIExpression())
!126 = distinct !DIGlobalVariable(name: "sWorldQuiet", scope: !2, file: !96, line: 23, type: !29, isLocal: true, isDefinition: true)
!127 = !DIGlobalVariableExpression(var: !128, expr: !DIExpression())
!128 = distinct !DIGlobalVariable(name: "sWorldSaidRound", scope: !2, file: !96, line: 22, type: !29, isLocal: true, isDefinition: true)
!129 = !DIGlobalVariableExpression(var: !130, expr: !DIExpression())
!130 = distinct !DIGlobalVariable(name: "hostBeforeFight", scope: !131, file: !132, line: 6, type: !137, isLocal: true, isDefinition: true)
!131 = distinct !DISubprogram(name: "Grand_HostLine", scope: !132, file: !132, line: 3, type: !133, scopeLine: 3, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !135, keyInstructions: true)
!132 = !DIFile(filename: "port/include/grand_host_voice.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!133 = !DISubroutineType(types: !134)
!134 = !{!29, !29}
!135 = !{!136}
!136 = !DILocalVariable(name: "line", arg: 1, scope: !131, file: !132, line: 3, type: !29)
!137 = !DICompositeType(tag: DW_TAG_array_type, baseType: !138, size: 608, elements: !139)
!138 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !29)
!139 = !{!140}
!140 = !DISubrange(count: 19)
!141 = !DIGlobalVariableExpression(var: !142, expr: !DIExpression())
!142 = distinct !DIGlobalVariable(scope: null, file: !96, line: 57, type: !143, isLocal: true, isDefinition: true)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 376, elements: !144)
!144 = !{!145}
!145 = !DISubrange(count: 47)
!146 = !{i32 7, !"Dwarf Version", i32 4}
!147 = !{i32 2, !"Debug Info Version", i32 3}
!148 = !{i32 1, !"wchar_size", i32 2}
!149 = !{i32 8, !"PIC Level", i32 2}
!150 = !{i32 7, !"uwtable", i32 2}
!151 = !{i32 1, !"MaxTLSAlign", i32 65536}
!152 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!153 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!154 = distinct !DISubprogram(name: "Port_WorldSceneReset", scope: !96, file: !96, line: 25, type: !155, scopeLine: 25, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!155 = !DISubroutineType(types: !156)
!156 = !{null}
!157 = !DILocation(line: 26, column: 18, scope: !154, atomGroup: 1, atomRank: 1)
!158 = !DILocation(line: 27, column: 20, scope: !154, atomGroup: 2, atomRank: 1)
!159 = !DILocation(line: 28, column: 16, scope: !154, atomGroup: 3, atomRank: 1)
!160 = !DILocation(line: 29, column: 5, scope: !154)
!161 = !DILocation(line: 30, column: 5, scope: !154)
!162 = !DILocation(line: 31, column: 1, scope: !154, atomGroup: 4, atomRank: 1)
!163 = !DISubprogram(name: "Port_WorldSpeaker", scope: !96, file: !96, line: 24, type: !164, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!164 = !DISubroutineType(types: !165)
!165 = !{null, !29}
!166 = !DISubprogram(name: "Port_SeriesCue", scope: !6, file: !6, line: 8, type: !167, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!167 = !DISubroutineType(types: !168)
!168 = !{null, !29, !29}
!169 = distinct !DISubprogram(name: "Port_WorldAnnounce", scope: !96, file: !96, line: 32, type: !164, scopeLine: 32, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !170, keyInstructions: true)
!170 = !{!171}
!171 = !DILocalVariable(name: "line", arg: 1, scope: !169, file: !96, line: 32, type: !29)
!172 = !DILocation(line: 0, scope: !169)
!173 = !DILocation(line: 33, column: 25, scope: !169)
!174 = !DILocation(line: 33, column: 5, scope: !169)
!175 = !DILocation(line: 34, column: 23, scope: !169, atomGroup: 1, atomRank: 2)
!176 = !DILocation(line: 34, column: 18, scope: !169, atomGroup: 1, atomRank: 1)
!177 = !DILocation(line: 35, column: 16, scope: !169, atomGroup: 2, atomRank: 1)
!178 = !DILocation(line: 36, column: 5, scope: !169)
!179 = !DILocation(line: 37, column: 1, scope: !169, atomGroup: 3, atomRank: 1)
!180 = !DISubprogram(name: "Voice_Play", scope: !96, file: !96, line: 20, type: !181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!181 = !DISubroutineType(types: !182)
!182 = !{null, !28, !28, !28, !28}
!183 = distinct !DISubprogram(name: "Port_BigTournamentVoice", scope: !96, file: !96, line: 40, type: !184, scopeLine: 40, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !188, keyInstructions: true)
!184 = !DISubroutineType(types: !185)
!185 = !{null, !29, !186}
!186 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !187, size: 64)
!187 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!188 = !{!189, !190, !191, !192, !196, !202}
!189 = !DILocalVariable(name: "line", arg: 1, scope: !183, file: !96, line: 40, type: !29)
!190 = !DILocalVariable(name: "subtitles", arg: 2, scope: !183, file: !96, line: 40, type: !186)
!191 = !DILocalVariable(name: "nativeLine", scope: !183, file: !96, line: 41, type: !138)
!192 = !DILocalVariable(name: "text", scope: !183, file: !96, line: 43, type: !193)
!193 = !DICompositeType(tag: DW_TAG_array_type, baseType: !98, size: 4096, elements: !194)
!194 = !{!195}
!195 = !DISubrange(count: 512)
!196 = !DILocalVariable(name: "offsets", scope: !197, file: !96, line: 45, type: !199)
!197 = distinct !DILexicalBlock(scope: !198, file: !96, line: 44, column: 29)
!198 = distinct !DILexicalBlock(scope: !183, file: !96, line: 44, column: 8)
!199 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !200, size: 32)
!200 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !201)
!201 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !16, line: 18, baseType: !7)
!202 = !DILocalVariable(name: "native", scope: !197, file: !96, line: 46, type: !13)
!203 = distinct !DIAssignID()
!204 = !DILocation(line: 0, scope: !183)
!205 = !DILocation(line: 0, scope: !131, inlinedAt: !206)
!206 = distinct !DILocation(line: 42, column: 10, scope: !183)
!207 = !DILocation(line: 10, column: 23, scope: !131, inlinedAt: !206, atomGroup: 2, atomRank: 1)
!208 = !DILocation(line: 10, column: 37, scope: !131, inlinedAt: !206)
!209 = !DILocation(line: 10, column: 12, scope: !131, inlinedAt: !206)
!210 = !DILocation(line: 10, column: 12, scope: !131, inlinedAt: !206, atomGroup: 1, atomRank: 2)
!211 = !DILocation(line: 43, column: 5, scope: !183)
!212 = !DILocation(line: 43, column: 10, scope: !183, atomGroup: 3, atomRank: 1)
!213 = distinct !DIAssignID()
!214 = !DILocation(line: 44, column: 8, scope: !198, atomGroup: 4, atomRank: 2)
!215 = !DILocation(line: 44, column: 18, scope: !198, atomGroup: 4, atomRank: 1)
!216 = !DILocation(line: 45, column: 44, scope: !197, atomGroup: 6, atomRank: 2)
!217 = !DILocation(line: 0, scope: !197)
!218 = !DILocation(line: 46, column: 112, scope: !197)
!219 = !DILocation(line: 46, column: 127, scope: !197)
!220 = !DILocation(line: 46, column: 110, scope: !197, atomGroup: 7, atomRank: 2)
!221 = !DILocation(line: 47, column: 41, scope: !197)
!222 = !DILocation(line: 47, column: 9, scope: !197)
!223 = !DILocation(line: 48, column: 5, scope: !197)
!224 = !DILocation(line: 49, column: 26, scope: !183)
!225 = !DILocation(line: 49, column: 5, scope: !183)
!226 = !DILocation(line: 50, column: 5, scope: !183)
!227 = !DILocation(line: 51, column: 1, scope: !183)
!228 = !DILocation(line: 51, column: 1, scope: !183, atomGroup: 8, atomRank: 1)
!229 = !DISubprogram(name: "PortA11y_Utf8", scope: !96, file: !96, line: 39, type: !230, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!230 = !DISubroutineType(types: !231)
!231 = !{!29, !232, !29, !233}
!232 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !98, size: 64)
!233 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 64)
!234 = !DISubprogram(name: "Port_BigTournamentCue", scope: !96, file: !96, line: 38, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!235 = !DISubroutineType(types: !236)
!236 = !{null, !29, !237}
!237 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !238, size: 64)
!238 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !98)
!239 = distinct !DISubprogram(name: "Port_SeriesSay", scope: !96, file: !96, line: 52, type: !167, scopeLine: 52, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !240, keyInstructions: true)
!240 = !{!241, !242}
!241 = !DILocalVariable(name: "line", arg: 1, scope: !239, file: !96, line: 52, type: !29)
!242 = !DILocalVariable(name: "role", arg: 2, scope: !239, file: !96, line: 52, type: !29)
!243 = !DILocation(line: 0, scope: !239)
!244 = !DILocation(line: 53, column: 25, scope: !239)
!245 = !DILocation(line: 53, column: 5, scope: !239)
!246 = !DILocation(line: 54, column: 5, scope: !239)
!247 = !DILocation(line: 55, column: 1, scope: !239, atomGroup: 1, atomRank: 1)
!248 = distinct !DISubprogram(name: "Port_WorldSceneDialogue", scope: !96, file: !96, line: 76, type: !249, scopeLine: 76, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !252, keyInstructions: true)
!249 = !DISubroutineType(types: !250)
!250 = !{!29, !251}
!251 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!252 = !{!253, !254, !374, !377, !382, !383}
!253 = !DILocalVariable(name: "bracket", arg: 1, scope: !248, file: !96, line: 76, type: !251)
!254 = !DILocalVariable(name: "b", scope: !248, file: !96, line: 77, type: !255)
!255 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !256, size: 32)
!256 = !DIDerivedType(tag: DW_TAG_typedef, name: "Bracket", file: !24, line: 228, baseType: !257)
!257 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Bracket", file: !24, line: 177, size: 66688, elements: !258)
!258 = !{!259, !260, !262, !264, !265, !266, !267, !268, !269, !270, !271, !288, !289, !300, !301, !305, !309, !313, !315, !316, !318, !319, !320, !321, !322, !323, !324, !325, !334, !335, !339, !340, !341, !342, !343, !344, !345, !346, !347, !348, !350, !351, !352, !353, !362, !363, !364, !365, !372, !373}
!259 = !DIDerivedType(tag: DW_TAG_member, name: "pack", scope: !257, file: !24, line: 178, baseType: !33, size: 32)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !257, file: !24, line: 179, baseType: !261, size: 32, offset: 32)
!261 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !201, size: 32)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "imageFile", scope: !257, file: !24, line: 180, baseType: !263, size: 64, offset: 64)
!263 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 64, elements: !84)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "imageRes", scope: !257, file: !24, line: 181, baseType: !263, size: 64, offset: 128)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "chips", scope: !257, file: !24, line: 182, baseType: !261, size: 32, offset: 192)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "subtitles", scope: !257, file: !24, line: 183, baseType: !33, size: 32, offset: 224)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "msgText", scope: !257, file: !24, line: 184, baseType: !33, size: 32, offset: 256)
!268 = !DIDerivedType(tag: DW_TAG_member, name: "nameText", scope: !257, file: !24, line: 185, baseType: !33, size: 32, offset: 288)
!269 = !DIDerivedType(tag: DW_TAG_member, name: "formText", scope: !257, file: !24, line: 186, baseType: !33, size: 32, offset: 320)
!270 = !DIDerivedType(tag: DW_TAG_member, name: "file", scope: !257, file: !24, line: 187, baseType: !33, size: 32, offset: 352)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !257, file: !24, line: 188, baseType: !272, size: 2112, offset: 384)
!272 = !DICompositeType(tag: DW_TAG_array_type, baseType: !273, size: 2112, elements: !286)
!273 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !274, line: 27, baseType: !275)
!274 = !DIFile(filename: "include/menu/menu_a.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!275 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !274, line: 20, size: 352, elements: !276)
!276 = !{!277, !279, !281, !282, !283, !284}
!277 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !275, file: !274, line: 21, baseType: !278, size: 32)
!278 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!279 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !275, file: !274, line: 22, baseType: !280, size: 32, offset: 32)
!280 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !33, size: 32)
!281 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !275, file: !274, line: 23, baseType: !201, size: 32, offset: 64)
!282 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !275, file: !274, line: 24, baseType: !201, size: 32, offset: 96)
!283 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !275, file: !274, line: 25, baseType: !201, size: 32, offset: 128)
!284 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !275, file: !274, line: 26, baseType: !285, size: 192, offset: 160)
!285 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 192, elements: !286)
!286 = !{!287}
!287 = !DISubrange(count: 6)
!288 = !DIDerivedType(tag: DW_TAG_member, name: "unk138", scope: !257, file: !24, line: 189, baseType: !28, size: 32, offset: 2496)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "guideTex", scope: !257, file: !24, line: 190, baseType: !290, size: 64, offset: 2528)
!290 = !DICompositeType(tag: DW_TAG_array_type, baseType: !291, size: 64, elements: !84)
!291 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !292, size: 32)
!292 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTexRes", file: !274, line: 50, baseType: !293)
!293 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTexRes", file: !274, line: 47, size: 160, elements: !294)
!294 = !{!295, !299}
!295 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !293, file: !274, line: 48, baseType: !296, size: 128)
!296 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 128, elements: !297)
!297 = !{!298}
!298 = !DISubrange(count: 4)
!299 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !293, file: !274, line: 49, baseType: !278, size: 32, offset: 128)
!300 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !257, file: !24, line: 191, baseType: !28, size: 32, offset: 2592)
!301 = !DIDerivedType(tag: DW_TAG_member, name: "texTree", scope: !257, file: !24, line: 192, baseType: !302, size: 832, offset: 2624)
!302 = !DICompositeType(tag: DW_TAG_array_type, baseType: !278, size: 832, elements: !303)
!303 = !{!304}
!304 = !DISubrange(count: 26)
!305 = !DIDerivedType(tag: DW_TAG_member, name: "texTitle", scope: !257, file: !24, line: 193, baseType: !306, size: 1216, offset: 3456)
!306 = !DICompositeType(tag: DW_TAG_array_type, baseType: !278, size: 1216, elements: !307)
!307 = !{!308}
!308 = !DISubrange(count: 38)
!309 = !DIDerivedType(tag: DW_TAG_member, name: "texGuide", scope: !257, file: !24, line: 194, baseType: !310, size: 288, offset: 4672)
!310 = !DICompositeType(tag: DW_TAG_array_type, baseType: !278, size: 288, elements: !311)
!311 = !{!312}
!312 = !DISubrange(count: 9)
!313 = !DIDerivedType(tag: DW_TAG_member, name: "texMoveA", scope: !257, file: !24, line: 195, baseType: !314, size: 192, offset: 4960)
!314 = !DICompositeType(tag: DW_TAG_array_type, baseType: !278, size: 192, elements: !286)
!315 = !DIDerivedType(tag: DW_TAG_member, name: "texMoveB", scope: !257, file: !24, line: 196, baseType: !314, size: 192, offset: 5152)
!316 = !DIDerivedType(tag: DW_TAG_member, name: "texVs", scope: !257, file: !24, line: 197, baseType: !317, size: 512, offset: 5344)
!317 = !DICompositeType(tag: DW_TAG_array_type, baseType: !278, size: 512, elements: !91)
!318 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !257, file: !24, line: 198, baseType: !28, size: 32, offset: 5856)
!319 = !DIDerivedType(tag: DW_TAG_member, name: "voiceLine", scope: !257, file: !24, line: 199, baseType: !28, size: 32, offset: 5888)
!320 = !DIDerivedType(tag: DW_TAG_member, name: "winSide", scope: !257, file: !24, line: 200, baseType: !28, size: 32, offset: 5920)
!321 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !257, file: !24, line: 201, baseType: !28, size: 32, offset: 5952)
!322 = !DIDerivedType(tag: DW_TAG_member, name: "pose", scope: !257, file: !24, line: 202, baseType: !28, size: 32, offset: 5984)
!323 = !DIDerivedType(tag: DW_TAG_member, name: "talker", scope: !257, file: !24, line: 203, baseType: !28, size: 32, offset: 6016)
!324 = !DIDerivedType(tag: DW_TAG_member, name: "gridCount", scope: !257, file: !24, line: 204, baseType: !28, size: 32, offset: 6048)
!325 = !DIDerivedType(tag: DW_TAG_member, name: "grid", scope: !257, file: !24, line: 205, baseType: !326, size: 32, offset: 6080)
!326 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !327, size: 32)
!327 = !DIDerivedType(tag: DW_TAG_typedef, name: "BrkCell", file: !24, line: 61, baseType: !328)
!328 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BrkCell", file: !24, line: 57, size: 288, elements: !329)
!329 = !{!330, !331, !332}
!330 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !328, file: !24, line: 58, baseType: !28, size: 32)
!331 = !DIDerivedType(tag: DW_TAG_member, name: "formCount", scope: !328, file: !24, line: 59, baseType: !28, size: 32, offset: 32)
!332 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !328, file: !24, line: 60, baseType: !333, size: 224, offset: 64)
!333 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 224, elements: !104)
!334 = !DIDerivedType(tag: DW_TAG_member, name: "gridOutCount", scope: !257, file: !24, line: 206, baseType: !28, size: 32, offset: 6112)
!335 = !DIDerivedType(tag: DW_TAG_member, name: "gridBuf", scope: !257, file: !24, line: 207, baseType: !336, size: 47520, offset: 6144)
!336 = !DICompositeType(tag: DW_TAG_array_type, baseType: !327, size: 47520, elements: !337)
!337 = !{!338}
!338 = !DISubrange(count: 165)
!339 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !257, file: !24, line: 208, baseType: !28, size: 32, offset: 53664)
!340 = !DIDerivedType(tag: DW_TAG_member, name: "started", scope: !257, file: !24, line: 209, baseType: !28, size: 32, offset: 53696)
!341 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !257, file: !24, line: 210, baseType: !28, size: 32, offset: 53728)
!342 = !DIDerivedType(tag: DW_TAG_member, name: "loadState", scope: !257, file: !24, line: 211, baseType: !28, size: 32, offset: 53760)
!343 = !DIDerivedType(tag: DW_TAG_member, name: "round", scope: !257, file: !24, line: 212, baseType: !28, size: 32, offset: 53792)
!344 = !DIDerivedType(tag: DW_TAG_member, name: "match", scope: !257, file: !24, line: 213, baseType: !28, size: 32, offset: 53824)
!345 = !DIDerivedType(tag: DW_TAG_member, name: "mcState", scope: !257, file: !24, line: 214, baseType: !28, size: 32, offset: 53856)
!346 = !DIDerivedType(tag: DW_TAG_member, name: "scrollSpeed", scope: !257, file: !24, line: 215, baseType: !28, size: 32, offset: 53888)
!347 = !DIDerivedType(tag: DW_TAG_member, name: "scroll", scope: !257, file: !24, line: 216, baseType: !64, size: 32, offset: 53920)
!348 = !DIDerivedType(tag: DW_TAG_member, name: "blink", scope: !257, file: !24, line: 217, baseType: !349, size: 64, offset: 53952)
!349 = !DICompositeType(tag: DW_TAG_array_type, baseType: !28, size: 64, elements: !84)
!350 = !DIDerivedType(tag: DW_TAG_member, name: "talk", scope: !257, file: !24, line: 218, baseType: !349, size: 64, offset: 54016)
!351 = !DIDerivedType(tag: DW_TAG_member, name: "ents", scope: !257, file: !24, line: 219, baseType: !49, size: 5440, offset: 54080)
!352 = !DIDerivedType(tag: DW_TAG_member, name: "matches", scope: !257, file: !24, line: 220, baseType: !73, size: 2048, offset: 59520)
!353 = !DIDerivedType(tag: DW_TAG_member, name: "nameBox", scope: !257, file: !24, line: 221, baseType: !354, size: 2240, offset: 61568)
!354 = !DICompositeType(tag: DW_TAG_array_type, baseType: !355, size: 2240, elements: !84)
!355 = !DIDerivedType(tag: DW_TAG_typedef, name: "MTextBox", file: !274, line: 270, baseType: !356)
!356 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MTextBox", file: !274, line: 268, size: 1120, elements: !357)
!357 = !{!358}
!358 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !356, file: !274, line: 269, baseType: !359, size: 1120)
!359 = !DICompositeType(tag: DW_TAG_array_type, baseType: !20, size: 1120, elements: !360)
!360 = !{!361}
!361 = !DISubrange(count: 140)
!362 = !DIDerivedType(tag: DW_TAG_member, name: "formBox", scope: !257, file: !24, line: 222, baseType: !354, size: 2240, offset: 63808)
!363 = !DIDerivedType(tag: DW_TAG_member, name: "cpu", scope: !257, file: !24, line: 223, baseType: !33, size: 32, offset: 66048)
!364 = !DIDerivedType(tag: DW_TAG_member, name: "prize", scope: !257, file: !24, line: 224, baseType: !33, size: 32, offset: 66080)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "reward", scope: !257, file: !24, line: 225, baseType: !366, size: 512, offset: 66112)
!366 = !DICompositeType(tag: DW_TAG_array_type, baseType: !367, size: 512, elements: !68)
!367 = !DIDerivedType(tag: DW_TAG_typedef, name: "BracketReward", file: !24, line: 175, baseType: !368)
!368 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BracketReward", file: !24, line: 172, size: 64, elements: !369)
!369 = !{!370, !371}
!370 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !368, file: !24, line: 173, baseType: !28, size: 32)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !368, file: !24, line: 174, baseType: !28, size: 32, offset: 32)
!372 = !DIDerivedType(tag: DW_TAG_member, name: "rewardCount", scope: !257, file: !24, line: 226, baseType: !28, size: 32, offset: 66624)
!373 = !DIDerivedType(tag: DW_TAG_member, name: "rewardIdx", scope: !257, file: !24, line: 227, baseType: !28, size: 32, offset: 66656)
!374 = !DILocalVariable(name: "state", scope: !375, file: !96, line: 79, type: !29)
!375 = distinct !DILexicalBlock(scope: !376, file: !96, line: 78, column: 29)
!376 = distinct !DILexicalBlock(scope: !248, file: !96, line: 78, column: 8)
!377 = !DILocalVariable(name: "file", scope: !378, file: !96, line: 82, type: !29)
!378 = distinct !DILexicalBlock(scope: !379, file: !96, line: 81, column: 34)
!379 = distinct !DILexicalBlock(scope: !380, file: !96, line: 81, column: 16)
!380 = distinct !DILexicalBlock(scope: !381, file: !96, line: 80, column: 80)
!381 = distinct !DILexicalBlock(scope: !375, file: !96, line: 80, column: 12)
!382 = !DILocalVariable(name: "voiceStat", scope: !248, file: !96, line: 91, type: !29)
!383 = !DILocalVariable(name: "line", scope: !384, file: !96, line: 96, type: !29)
!384 = distinct !DILexicalBlock(scope: !385, file: !96, line: 95, column: 36)
!385 = distinct !DILexicalBlock(scope: !386, file: !96, line: 95, column: 17)
!386 = distinct !DILexicalBlock(scope: !387, file: !96, line: 94, column: 54)
!387 = distinct !DILexicalBlock(scope: !388, file: !96, line: 94, column: 13)
!388 = distinct !DILexicalBlock(scope: !389, file: !96, line: 92, column: 37)
!389 = distinct !DILexicalBlock(scope: !248, file: !96, line: 92, column: 9)
!390 = !DILocation(line: 0, scope: !248)
!391 = !DILocation(line: 77, column: 32, scope: !248, atomGroup: 1, atomRank: 2)
!392 = !DILocation(line: 78, column: 8, scope: !376)
!393 = !DILocation(line: 78, column: 25, scope: !376, atomGroup: 2, atomRank: 2)
!394 = !DILocation(line: 78, column: 25, scope: !376, atomGroup: 2, atomRank: 1)
!395 = !DILocation(line: 79, column: 19, scope: !375, atomGroup: 3, atomRank: 2)
!396 = !DILocation(line: 0, scope: !375)
!397 = !DILocation(line: 80, column: 22, scope: !381, atomGroup: 4, atomRank: 1)
!398 = !DILocation(line: 80, column: 42, scope: !381)
!399 = !DILocation(line: 80, column: 47, scope: !381)
!400 = !DILocation(line: 80, column: 47, scope: !381, atomGroup: 6, atomRank: 2)
!401 = !DILocation(line: 80, column: 51, scope: !381, atomGroup: 6, atomRank: 1)
!402 = !DILocation(line: 80, column: 57, scope: !381)
!403 = !DILocation(line: 80, column: 64, scope: !381)
!404 = !DILocation(line: 80, column: 62, scope: !381, atomGroup: 7, atomRank: 2)
!405 = !DILocation(line: 80, column: 51, scope: !381, atomGroup: 7, atomRank: 1)
!406 = !DILocation(line: 81, column: 16, scope: !379)
!407 = !DILocation(line: 81, column: 16, scope: !379, atomGroup: 8, atomRank: 2)
!408 = !DILocation(line: 81, column: 16, scope: !379, atomGroup: 8, atomRank: 1)
!409 = !DILocation(line: 81, column: 29, scope: !379, atomGroup: 9, atomRank: 2)
!410 = !DILocation(line: 81, column: 29, scope: !379, atomGroup: 9, atomRank: 1)
!411 = !DILocation(line: 82, column: 26, scope: !378)
!412 = !DILocation(line: 82, column: 26, scope: !378, atomGroup: 10, atomRank: 2)
!413 = !DILocation(line: 0, scope: !378)
!414 = !DILocation(line: 83, column: 34, scope: !378)
!415 = !DILocation(line: 83, column: 17, scope: !378)
!416 = !DILocation(line: 84, column: 17, scope: !378)
!417 = !DILocation(line: 85, column: 36, scope: !378, atomGroup: 11, atomRank: 2)
!418 = !DILocation(line: 85, column: 32, scope: !378, atomGroup: 11, atomRank: 1)
!419 = !DILocation(line: 86, column: 13, scope: !378)
!420 = !DILocation(line: 87, column: 27, scope: !381, atomGroup: 12, atomRank: 1)
!421 = !DILocation(line: 90, column: 10, scope: !422)
!422 = distinct !DILexicalBlock(scope: !248, file: !96, line: 90, column: 9)
!423 = !DILocation(line: 90, column: 10, scope: !422, atomGroup: 14, atomRank: 2)
!424 = !DILocation(line: 90, column: 9, scope: !422, atomGroup: 14, atomRank: 1)
!425 = !DILocation(line: 91, column: 19, scope: !248, atomGroup: 16, atomRank: 2)
!426 = !DILocation(line: 92, column: 21, scope: !389, atomGroup: 17, atomRank: 1)
!427 = !DILocation(line: 93, column: 22, scope: !388, atomGroup: 19, atomRank: 1)
!428 = !DILocation(line: 94, column: 17, scope: !387)
!429 = !DILocation(line: 94, column: 22, scope: !387)
!430 = !DILocation(line: 94, column: 22, scope: !387, atomGroup: 20, atomRank: 2)
!431 = !DILocation(line: 94, column: 25, scope: !387, atomGroup: 20, atomRank: 1)
!432 = !DILocation(line: 94, column: 30, scope: !387)
!433 = !DILocation(line: 94, column: 37, scope: !387)
!434 = !DILocation(line: 94, column: 35, scope: !387, atomGroup: 21, atomRank: 2)
!435 = !DILocation(line: 94, column: 25, scope: !387, atomGroup: 21, atomRank: 1)
!436 = !DILocation(line: 95, column: 17, scope: !385)
!437 = !DILocation(line: 95, column: 17, scope: !385, atomGroup: 22, atomRank: 2)
!438 = !DILocation(line: 95, column: 17, scope: !385, atomGroup: 22, atomRank: 1)
!439 = !DILocation(line: 95, column: 30, scope: !385, atomGroup: 23, atomRank: 2)
!440 = !DILocation(line: 95, column: 30, scope: !385, atomGroup: 23, atomRank: 1)
!441 = !DILocation(line: 96, column: 26, scope: !384)
!442 = !DILocation(line: 96, column: 26, scope: !384, atomGroup: 25, atomRank: 2)
!443 = !DILocation(line: 96, column: 26, scope: !384, atomGroup: 25, atomRank: 1)
!444 = !DILocation(line: 96, column: 50, scope: !384)
!445 = !DILocation(line: 96, column: 55, scope: !384)
!446 = !DILocation(line: 97, column: 34, scope: !384)
!447 = !DILocation(line: 96, column: 26, scope: !384, atomGroup: 24, atomRank: 2)
!448 = !DILocation(line: 0, scope: !384)
!449 = !DILocation(line: 97, column: 17, scope: !384)
!450 = !DILocation(line: 98, column: 36, scope: !384, atomGroup: 26, atomRank: 2)
!451 = !DILocation(line: 98, column: 32, scope: !384, atomGroup: 26, atomRank: 1)
!452 = !DILocation(line: 99, column: 31, scope: !384)
!453 = !DILocation(line: 99, column: 31, scope: !384, atomGroup: 28, atomRank: 2)
!454 = !DILocation(line: 99, column: 31, scope: !384, atomGroup: 28, atomRank: 1)
!455 = !DILocation(line: 99, column: 55, scope: !384)
!456 = !DILocation(line: 99, column: 60, scope: !384)
!457 = !DILocation(line: 99, column: 52, scope: !384)
!458 = !DILocation(line: 99, column: 31, scope: !384, atomGroup: 27, atomRank: 2)
!459 = !DILocation(line: 99, column: 30, scope: !384, atomGroup: 27, atomRank: 1)
!460 = !DILocation(line: 100, column: 13, scope: !384)
!461 = !DILocation(line: 101, column: 27, scope: !387, atomGroup: 29, atomRank: 1)
!462 = !DILocation(line: 102, column: 23, scope: !389, atomGroup: 30, atomRank: 1)
!463 = !DILocation(line: 103, column: 23, scope: !248)
!464 = !DILocation(line: 103, column: 5, scope: !248)
!465 = !DILocation(line: 104, column: 12, scope: !248)
!466 = !DILocation(line: 104, column: 25, scope: !248, atomGroup: 32, atomRank: 2)
!467 = !DILocation(line: 104, column: 32, scope: !248, atomGroup: 32, atomRank: 1)
!468 = !DILocation(line: 104, column: 32, scope: !248, atomGroup: 31, atomRank: 2)
!469 = !DILocation(line: 105, column: 1, scope: !248, atomGroup: 33, atomRank: 1)
!470 = !DISubprogram(name: "Port_SeriesKind", scope: !6, file: !6, line: 7, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!471 = !DISubroutineType(types: !472)
!472 = !{!29}
!473 = !DISubprogram(name: "Voice_GetStat", scope: !274, file: !274, line: 126, type: !474, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!474 = !DISubroutineType(types: !475)
!475 = !{!28, !28}
!476 = !DISubprogram(name: "Port_WorldSceneEnabled", scope: !96, file: !96, line: 18, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!477 = !DISubprogram(name: "Port_WorldAncient", scope: !96, file: !96, line: 19, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!478 = distinct !DISubprogram(name: "Bracket_SetTalker", scope: !96, file: !96, line: 122, type: !479, scopeLine: 122, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !482, keyInstructions: true)
!479 = !DISubroutineType(types: !480)
!480 = !{null, !481, !28}
!481 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !256, size: 64)
!482 = !{!483, !484}
!483 = !DILocalVariable(name: "b", arg: 1, scope: !478, file: !96, line: 122, type: !481)
!484 = !DILocalVariable(name: "line", arg: 2, scope: !478, file: !96, line: 122, type: !28)
!485 = !DILocation(line: 0, scope: !478)
!486 = !DILocation(line: 123, column: 5, scope: !478, atomGroup: 1, atomRank: 1)
!487 = !DILocation(line: 167, column: 12, scope: !488)
!488 = distinct !DILexicalBlock(scope: !478, file: !96, line: 123, column: 19)
!489 = !DILocation(line: 167, column: 17, scope: !488, atomGroup: 2, atomRank: 1)
!490 = !DILocation(line: 168, column: 31, scope: !488)
!491 = !DILocation(line: 168, column: 28, scope: !488)
!492 = !DILocation(line: 168, column: 45, scope: !488)
!493 = !DILocation(line: 168, column: 12, scope: !488)
!494 = !DILocation(line: 168, column: 24, scope: !488, atomGroup: 3, atomRank: 1)
!495 = !DILocation(line: 169, column: 49, scope: !488, atomGroup: 4, atomRank: 2)
!496 = !DILocation(line: 169, column: 9, scope: !488)
!497 = !DILocation(line: 169, column: 24, scope: !488, atomGroup: 4, atomRank: 1)
!498 = !DILocation(line: 170, column: 45, scope: !488)
!499 = !DILocation(line: 170, column: 49, scope: !488, atomGroup: 5, atomRank: 2)
!500 = !DILocation(line: 170, column: 9, scope: !488)
!501 = !DILocation(line: 170, column: 24, scope: !488, atomGroup: 5, atomRank: 1)
!502 = !DILocation(line: 171, column: 9, scope: !488)
!503 = !DILocation(line: 171, column: 24, scope: !488, atomGroup: 6, atomRank: 1)
!504 = !DILocation(line: 172, column: 9, scope: !488)
!505 = !DILocation(line: 172, column: 24, scope: !488, atomGroup: 7, atomRank: 1)
!506 = !DILocation(line: 173, column: 9, scope: !488)
!507 = !DILocation(line: 173, column: 24, scope: !488, atomGroup: 8, atomRank: 1)
!508 = !DILocation(line: 174, column: 9, scope: !488, atomGroup: 9, atomRank: 1)
!509 = !DILocation(line: 178, column: 12, scope: !488)
!510 = !DILocation(line: 178, column: 17, scope: !488, atomGroup: 10, atomRank: 1)
!511 = !DILocation(line: 179, column: 12, scope: !488)
!512 = !DILocation(line: 179, column: 24, scope: !488, atomGroup: 11, atomRank: 1)
!513 = !DILocation(line: 180, column: 9, scope: !488)
!514 = !DILocation(line: 180, column: 24, scope: !488, atomGroup: 12, atomRank: 1)
!515 = !DILocation(line: 181, column: 9, scope: !488)
!516 = !DILocation(line: 181, column: 24, scope: !488, atomGroup: 13, atomRank: 1)
!517 = !DILocation(line: 182, column: 28, scope: !488)
!518 = !DILocation(line: 182, column: 45, scope: !488)
!519 = !DILocation(line: 182, column: 9, scope: !488)
!520 = !DILocation(line: 182, column: 24, scope: !488, atomGroup: 14, atomRank: 1)
!521 = !DILocation(line: 183, column: 49, scope: !488, atomGroup: 15, atomRank: 2)
!522 = !DILocation(line: 183, column: 9, scope: !488)
!523 = !DILocation(line: 183, column: 24, scope: !488, atomGroup: 15, atomRank: 1)
!524 = !DILocation(line: 184, column: 45, scope: !488)
!525 = !DILocation(line: 184, column: 49, scope: !488, atomGroup: 16, atomRank: 2)
!526 = !DILocation(line: 184, column: 9, scope: !488)
!527 = !DILocation(line: 184, column: 24, scope: !488, atomGroup: 16, atomRank: 1)
!528 = !DILocation(line: 185, column: 9, scope: !488, atomGroup: 17, atomRank: 1)
!529 = !DILocation(line: 199, column: 12, scope: !488)
!530 = !DILocation(line: 199, column: 17, scope: !488, atomGroup: 18, atomRank: 1)
!531 = !DILocation(line: 200, column: 31, scope: !488)
!532 = !DILocation(line: 200, column: 28, scope: !488)
!533 = !DILocation(line: 200, column: 45, scope: !488)
!534 = !DILocation(line: 200, column: 12, scope: !488)
!535 = !DILocation(line: 200, column: 24, scope: !488, atomGroup: 19, atomRank: 1)
!536 = !DILocation(line: 201, column: 49, scope: !488, atomGroup: 20, atomRank: 2)
!537 = !DILocation(line: 201, column: 9, scope: !488)
!538 = !DILocation(line: 201, column: 24, scope: !488, atomGroup: 20, atomRank: 1)
!539 = !DILocation(line: 202, column: 45, scope: !488)
!540 = !DILocation(line: 202, column: 49, scope: !488, atomGroup: 21, atomRank: 2)
!541 = !DILocation(line: 202, column: 9, scope: !488)
!542 = !DILocation(line: 202, column: 24, scope: !488, atomGroup: 21, atomRank: 1)
!543 = !DILocation(line: 203, column: 9, scope: !488)
!544 = !DILocation(line: 203, column: 24, scope: !488, atomGroup: 22, atomRank: 1)
!545 = !DILocation(line: 204, column: 9, scope: !488)
!546 = !DILocation(line: 204, column: 24, scope: !488, atomGroup: 23, atomRank: 1)
!547 = !DILocation(line: 205, column: 9, scope: !488)
!548 = !DILocation(line: 205, column: 24, scope: !488, atomGroup: 24, atomRank: 1)
!549 = !DILocation(line: 206, column: 9, scope: !488, atomGroup: 25, atomRank: 1)
!550 = !DILocation(line: 210, column: 12, scope: !488)
!551 = !DILocation(line: 210, column: 17, scope: !488, atomGroup: 26, atomRank: 1)
!552 = !DILocation(line: 211, column: 12, scope: !488)
!553 = !DILocation(line: 211, column: 24, scope: !488, atomGroup: 27, atomRank: 1)
!554 = !DILocation(line: 212, column: 9, scope: !488)
!555 = !DILocation(line: 212, column: 24, scope: !488, atomGroup: 28, atomRank: 1)
!556 = !DILocation(line: 213, column: 9, scope: !488)
!557 = !DILocation(line: 213, column: 24, scope: !488, atomGroup: 29, atomRank: 1)
!558 = !DILocation(line: 214, column: 28, scope: !488)
!559 = !DILocation(line: 214, column: 45, scope: !488)
!560 = !DILocation(line: 214, column: 9, scope: !488)
!561 = !DILocation(line: 214, column: 24, scope: !488, atomGroup: 30, atomRank: 1)
!562 = !DILocation(line: 215, column: 49, scope: !488, atomGroup: 31, atomRank: 2)
!563 = !DILocation(line: 215, column: 9, scope: !488)
!564 = !DILocation(line: 215, column: 24, scope: !488, atomGroup: 31, atomRank: 1)
!565 = !DILocation(line: 216, column: 45, scope: !488)
!566 = !DILocation(line: 216, column: 49, scope: !488, atomGroup: 32, atomRank: 2)
!567 = !DILocation(line: 216, column: 9, scope: !488)
!568 = !DILocation(line: 216, column: 24, scope: !488, atomGroup: 32, atomRank: 1)
!569 = !DILocation(line: 217, column: 9, scope: !488, atomGroup: 33, atomRank: 1)
!570 = !DILocation(line: 221, column: 12, scope: !488)
!571 = !DILocation(line: 221, column: 19, scope: !488, atomGroup: 34, atomRank: 1)
!572 = !DILocation(line: 222, column: 9, scope: !488, atomGroup: 35, atomRank: 1)
!573 = !DILocation(line: 245, column: 12, scope: !488)
!574 = !DILocation(line: 245, column: 17, scope: !488, atomGroup: 36, atomRank: 1)
!575 = !DILocation(line: 246, column: 12, scope: !488)
!576 = !DILocation(line: 246, column: 19, scope: !488, atomGroup: 37, atomRank: 1)
!577 = !DILocation(line: 247, column: 31, scope: !488)
!578 = !DILocation(line: 247, column: 28, scope: !488)
!579 = !DILocation(line: 247, column: 45, scope: !488)
!580 = !DILocation(line: 247, column: 12, scope: !488)
!581 = !DILocation(line: 247, column: 24, scope: !488, atomGroup: 38, atomRank: 1)
!582 = !DILocation(line: 248, column: 49, scope: !488, atomGroup: 39, atomRank: 2)
!583 = !DILocation(line: 248, column: 9, scope: !488)
!584 = !DILocation(line: 248, column: 24, scope: !488, atomGroup: 39, atomRank: 1)
!585 = !DILocation(line: 249, column: 45, scope: !488)
!586 = !DILocation(line: 249, column: 49, scope: !488, atomGroup: 40, atomRank: 2)
!587 = !DILocation(line: 249, column: 9, scope: !488)
!588 = !DILocation(line: 249, column: 24, scope: !488, atomGroup: 40, atomRank: 1)
!589 = !DILocation(line: 250, column: 9, scope: !488)
!590 = !DILocation(line: 250, column: 24, scope: !488, atomGroup: 41, atomRank: 1)
!591 = !DILocation(line: 251, column: 9, scope: !488)
!592 = !DILocation(line: 251, column: 24, scope: !488, atomGroup: 42, atomRank: 1)
!593 = !DILocation(line: 252, column: 9, scope: !488)
!594 = !DILocation(line: 252, column: 24, scope: !488, atomGroup: 43, atomRank: 1)
!595 = !DILocation(line: 253, column: 9, scope: !488, atomGroup: 44, atomRank: 1)
!596 = !DILocation(line: 257, column: 12, scope: !488)
!597 = !DILocation(line: 257, column: 19, scope: !488, atomGroup: 45, atomRank: 1)
!598 = !DILocation(line: 258, column: 12, scope: !488)
!599 = !DILocation(line: 258, column: 17, scope: !488, atomGroup: 46, atomRank: 1)
!600 = !DILocation(line: 259, column: 12, scope: !488)
!601 = !DILocation(line: 259, column: 24, scope: !488, atomGroup: 47, atomRank: 1)
!602 = !DILocation(line: 260, column: 9, scope: !488)
!603 = !DILocation(line: 260, column: 24, scope: !488, atomGroup: 48, atomRank: 1)
!604 = !DILocation(line: 261, column: 9, scope: !488)
!605 = !DILocation(line: 261, column: 24, scope: !488, atomGroup: 49, atomRank: 1)
!606 = !DILocation(line: 262, column: 28, scope: !488)
!607 = !DILocation(line: 262, column: 45, scope: !488)
!608 = !DILocation(line: 262, column: 9, scope: !488)
!609 = !DILocation(line: 262, column: 24, scope: !488, atomGroup: 50, atomRank: 1)
!610 = !DILocation(line: 263, column: 49, scope: !488, atomGroup: 51, atomRank: 2)
!611 = !DILocation(line: 263, column: 9, scope: !488)
!612 = !DILocation(line: 263, column: 24, scope: !488, atomGroup: 51, atomRank: 1)
!613 = !DILocation(line: 264, column: 45, scope: !488)
!614 = !DILocation(line: 264, column: 49, scope: !488, atomGroup: 52, atomRank: 2)
!615 = !DILocation(line: 264, column: 9, scope: !488)
!616 = !DILocation(line: 264, column: 24, scope: !488, atomGroup: 52, atomRank: 1)
!617 = !DILocation(line: 265, column: 9, scope: !488, atomGroup: 53, atomRank: 1)
!618 = !DILocation(line: 267, column: 1, scope: !478, atomGroup: 54, atomRank: 1)
!619 = distinct !DISubprogram(name: "Bracket_UpdateSeq", scope: !96, file: !96, line: 286, type: !620, scopeLine: 286, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !622, keyInstructions: true)
!620 = !DISubroutineType(types: !621)
!621 = !{null, !481}
!622 = !{!623, !624, !628, !630, !632, !634}
!623 = !DILocalVariable(name: "b", arg: 1, scope: !619, file: !96, line: 286, type: !481)
!624 = !DILocalVariable(name: "outcome", scope: !625, file: !96, line: 601, type: !29)
!625 = distinct !DILexicalBlock(scope: !626, file: !96, line: 600, column: 26)
!626 = distinct !DILexicalBlock(scope: !627, file: !96, line: 600, column: 12)
!627 = distinct !DILexicalBlock(scope: !619, file: !96, line: 290, column: 21)
!628 = !DILocalVariable(name: "frames", scope: !629, file: !96, line: 627, type: !28)
!629 = distinct !DILexicalBlock(scope: !627, file: !96, line: 626, column: 16)
!630 = !DILocalVariable(name: "frames", scope: !631, file: !96, line: 728, type: !28)
!631 = distinct !DILexicalBlock(scope: !627, file: !96, line: 727, column: 17)
!632 = !DILocalVariable(name: "frames", scope: !633, file: !96, line: 785, type: !28)
!633 = distinct !DILexicalBlock(scope: !627, file: !96, line: 784, column: 17)
!634 = !DILocalVariable(name: "frames", scope: !635, file: !96, line: 858, type: !28)
!635 = distinct !DILexicalBlock(scope: !627, file: !96, line: 857, column: 16)
!636 = !DILocation(line: 0, scope: !619)
!637 = !DILocation(line: 287, column: 12, scope: !638)
!638 = distinct !DILexicalBlock(scope: !619, file: !96, line: 287, column: 9)
!639 = !DILocation(line: 287, column: 16, scope: !638, atomGroup: 1, atomRank: 1)
!640 = !DILocation(line: 293, column: 12, scope: !627)
!641 = !DILocation(line: 293, column: 18, scope: !627)
!642 = !DILocation(line: 293, column: 18, scope: !627, atomGroup: 4, atomRank: 2)
!643 = !DILocation(line: 293, column: 18, scope: !627, atomGroup: 4, atomRank: 1)
!644 = !DILocation(line: 294, column: 13, scope: !645)
!645 = distinct !DILexicalBlock(scope: !627, file: !96, line: 294, column: 13)
!646 = !DILocation(line: 294, column: 24, scope: !645)
!647 = !DILocation(line: 294, column: 30, scope: !645)
!648 = !DILocation(line: 294, column: 30, scope: !645, atomGroup: 5, atomRank: 2)
!649 = !DILocation(line: 294, column: 30, scope: !645, atomGroup: 5, atomRank: 1)
!650 = !DILocation(line: 295, column: 20, scope: !651, atomGroup: 6, atomRank: 1)
!651 = distinct !DILexicalBlock(scope: !645, file: !96, line: 294, column: 38)
!652 = !DILocation(line: 296, column: 13, scope: !651, atomGroup: 7, atomRank: 1)
!653 = !DILocation(line: 298, column: 63, scope: !627)
!654 = !DILocation(line: 298, column: 63, scope: !627, atomGroup: 8, atomRank: 2)
!655 = !DILocation(line: 298, column: 9, scope: !627, atomGroup: 8, atomRank: 1)
!656 = !DILocation(line: 0, scope: !657)
!657 = distinct !DILexicalBlock(scope: !627, file: !96, line: 298, column: 69)
!658 = !DILocation(line: 315, column: 9, scope: !627)
!659 = !DILocation(line: 316, column: 15, scope: !627)
!660 = !DILocation(line: 316, column: 15, scope: !627, atomGroup: 19, atomRank: 2)
!661 = !DILocation(line: 316, column: 15, scope: !627, atomGroup: 19, atomRank: 1)
!662 = !DILocation(line: 317, column: 33, scope: !627)
!663 = !DILocation(line: 317, column: 9, scope: !627)
!664 = !DILocation(line: 318, column: 22, scope: !665)
!665 = distinct !DILexicalBlock(scope: !627, file: !96, line: 318, column: 13)
!666 = !DILocation(line: 318, column: 34, scope: !665)
!667 = !DILocation(line: 318, column: 34, scope: !665, atomGroup: 20, atomRank: 2)
!668 = !DILocation(line: 318, column: 43, scope: !665, atomGroup: 20, atomRank: 1)
!669 = !DILocation(line: 318, column: 52, scope: !665)
!670 = !DILocation(line: 318, column: 58, scope: !665)
!671 = !DILocation(line: 318, column: 58, scope: !665, atomGroup: 21, atomRank: 2)
!672 = !DILocation(line: 318, column: 43, scope: !665, atomGroup: 21, atomRank: 1)
!673 = !DILocation(line: 318, column: 79, scope: !674, atomGroup: 22, atomRank: 1)
!674 = distinct !DILexicalBlock(scope: !665, file: !96, line: 318, column: 68)
!675 = !DILocation(line: 318, column: 86, scope: !674)
!676 = !DILocation(line: 318, column: 104, scope: !674)
!677 = !DILocation(line: 321, column: 13, scope: !678)
!678 = distinct !DILexicalBlock(scope: !627, file: !96, line: 321, column: 13)
!679 = !DILocation(line: 321, column: 30, scope: !678, atomGroup: 24, atomRank: 2)
!680 = !DILocation(line: 321, column: 30, scope: !678, atomGroup: 24, atomRank: 1)
!681 = !DILocation(line: 322, column: 19, scope: !682)
!682 = distinct !DILexicalBlock(scope: !678, file: !96, line: 321, column: 36)
!683 = !DILocation(line: 322, column: 19, scope: !682, atomGroup: 25, atomRank: 2)
!684 = !DILocation(line: 322, column: 19, scope: !682, atomGroup: 25, atomRank: 1)
!685 = !DILocation(line: 323, column: 9, scope: !682)
!686 = !DILocation(line: 323, column: 29, scope: !687)
!687 = distinct !DILexicalBlock(scope: !678, file: !96, line: 323, column: 20)
!688 = !DILocation(line: 323, column: 41, scope: !687)
!689 = !DILocation(line: 323, column: 41, scope: !687, atomGroup: 26, atomRank: 2)
!690 = !DILocation(line: 323, column: 50, scope: !687, atomGroup: 26, atomRank: 1)
!691 = !DILocation(line: 323, column: 59, scope: !687)
!692 = !DILocation(line: 323, column: 65, scope: !687)
!693 = !DILocation(line: 323, column: 65, scope: !687, atomGroup: 27, atomRank: 2)
!694 = !DILocation(line: 323, column: 50, scope: !687, atomGroup: 27, atomRank: 1)
!695 = !DILocation(line: 323, column: 86, scope: !696, atomGroup: 28, atomRank: 1)
!696 = distinct !DILexicalBlock(scope: !687, file: !96, line: 323, column: 75)
!697 = !DILocation(line: 323, column: 93, scope: !696)
!698 = !DILocation(line: 323, column: 111, scope: !696)
!699 = !DILocation(line: 326, column: 12, scope: !627)
!700 = !DILocation(line: 326, column: 21, scope: !627)
!701 = !DILocation(line: 326, column: 21, scope: !627, atomGroup: 30, atomRank: 2)
!702 = !DILocation(line: 326, column: 21, scope: !627, atomGroup: 30, atomRank: 1)
!703 = !DILocation(line: 327, column: 9, scope: !627)
!704 = !DILocation(line: 328, column: 33, scope: !627)
!705 = !DILocation(line: 328, column: 9, scope: !627)
!706 = !DILocation(line: 329, column: 15, scope: !627)
!707 = !DILocation(line: 329, column: 15, scope: !627, atomGroup: 31, atomRank: 2)
!708 = !DILocation(line: 329, column: 15, scope: !627, atomGroup: 31, atomRank: 1)
!709 = !DILocation(line: 330, column: 22, scope: !710)
!710 = distinct !DILexicalBlock(scope: !627, file: !96, line: 330, column: 13)
!711 = !DILocation(line: 330, column: 34, scope: !710)
!712 = !DILocation(line: 330, column: 34, scope: !710, atomGroup: 32, atomRank: 2)
!713 = !DILocation(line: 330, column: 43, scope: !710, atomGroup: 32, atomRank: 1)
!714 = !DILocation(line: 330, column: 52, scope: !710)
!715 = !DILocation(line: 330, column: 58, scope: !710)
!716 = !DILocation(line: 330, column: 58, scope: !710, atomGroup: 33, atomRank: 2)
!717 = !DILocation(line: 330, column: 43, scope: !710, atomGroup: 33, atomRank: 1)
!718 = !DILocation(line: 330, column: 79, scope: !719, atomGroup: 34, atomRank: 1)
!719 = distinct !DILexicalBlock(scope: !710, file: !96, line: 330, column: 68)
!720 = !DILocation(line: 330, column: 86, scope: !719)
!721 = !DILocation(line: 330, column: 104, scope: !719)
!722 = !DILocation(line: 333, column: 13, scope: !723)
!723 = distinct !DILexicalBlock(scope: !627, file: !96, line: 333, column: 13)
!724 = !DILocation(line: 333, column: 30, scope: !723, atomGroup: 36, atomRank: 2)
!725 = !DILocation(line: 333, column: 30, scope: !723, atomGroup: 36, atomRank: 1)
!726 = !DILocation(line: 334, column: 20, scope: !727)
!727 = distinct !DILexicalBlock(scope: !728, file: !96, line: 334, column: 17)
!728 = distinct !DILexicalBlock(scope: !723, file: !96, line: 333, column: 36)
!729 = !DILocation(line: 334, column: 26, scope: !727, atomGroup: 37, atomRank: 2)
!730 = !DILocation(line: 0, scope: !727)
!731 = !DILocation(line: 334, column: 26, scope: !727, atomGroup: 37, atomRank: 1)
!732 = !DILocation(line: 335, column: 23, scope: !733, atomGroup: 38, atomRank: 2)
!733 = distinct !DILexicalBlock(scope: !727, file: !96, line: 334, column: 32)
!734 = !DILocation(line: 335, column: 23, scope: !733, atomGroup: 38, atomRank: 1)
!735 = !DILocation(line: 336, column: 13, scope: !733)
!736 = !DILocation(line: 337, column: 24, scope: !737, atomGroup: 39, atomRank: 2)
!737 = distinct !DILexicalBlock(scope: !727, file: !96, line: 336, column: 20)
!738 = !DILocation(line: 337, column: 24, scope: !737, atomGroup: 39, atomRank: 1)
!739 = !DILocation(line: 339, column: 29, scope: !740)
!740 = distinct !DILexicalBlock(scope: !723, file: !96, line: 339, column: 20)
!741 = !DILocation(line: 339, column: 41, scope: !740)
!742 = !DILocation(line: 339, column: 41, scope: !740, atomGroup: 40, atomRank: 2)
!743 = !DILocation(line: 339, column: 50, scope: !740, atomGroup: 40, atomRank: 1)
!744 = !DILocation(line: 339, column: 59, scope: !740)
!745 = !DILocation(line: 339, column: 65, scope: !740)
!746 = !DILocation(line: 339, column: 65, scope: !740, atomGroup: 41, atomRank: 2)
!747 = !DILocation(line: 339, column: 50, scope: !740, atomGroup: 41, atomRank: 1)
!748 = !DILocation(line: 339, column: 86, scope: !749, atomGroup: 42, atomRank: 1)
!749 = distinct !DILexicalBlock(scope: !740, file: !96, line: 339, column: 75)
!750 = !DILocation(line: 339, column: 93, scope: !749)
!751 = !DILocation(line: 339, column: 111, scope: !749)
!752 = !DILocation(line: 342, column: 12, scope: !627)
!753 = !DILocation(line: 342, column: 21, scope: !627)
!754 = !DILocation(line: 342, column: 21, scope: !627, atomGroup: 44, atomRank: 2)
!755 = !DILocation(line: 342, column: 21, scope: !627, atomGroup: 44, atomRank: 1)
!756 = !DILocation(line: 343, column: 9, scope: !627)
!757 = !DILocation(line: 344, column: 33, scope: !627)
!758 = !DILocation(line: 344, column: 9, scope: !627)
!759 = !DILocation(line: 345, column: 15, scope: !627)
!760 = !DILocation(line: 345, column: 15, scope: !627, atomGroup: 45, atomRank: 2)
!761 = !DILocation(line: 345, column: 15, scope: !627, atomGroup: 45, atomRank: 1)
!762 = !DILocation(line: 346, column: 22, scope: !763)
!763 = distinct !DILexicalBlock(scope: !627, file: !96, line: 346, column: 13)
!764 = !DILocation(line: 346, column: 34, scope: !763)
!765 = !DILocation(line: 346, column: 34, scope: !763, atomGroup: 46, atomRank: 2)
!766 = !DILocation(line: 346, column: 43, scope: !763, atomGroup: 46, atomRank: 1)
!767 = !DILocation(line: 346, column: 52, scope: !763)
!768 = !DILocation(line: 346, column: 58, scope: !763)
!769 = !DILocation(line: 346, column: 58, scope: !763, atomGroup: 47, atomRank: 2)
!770 = !DILocation(line: 346, column: 43, scope: !763, atomGroup: 47, atomRank: 1)
!771 = !DILocation(line: 346, column: 79, scope: !772, atomGroup: 48, atomRank: 1)
!772 = distinct !DILexicalBlock(scope: !763, file: !96, line: 346, column: 68)
!773 = !DILocation(line: 346, column: 86, scope: !772)
!774 = !DILocation(line: 346, column: 104, scope: !772)
!775 = !DILocation(line: 349, column: 13, scope: !776)
!776 = distinct !DILexicalBlock(scope: !627, file: !96, line: 349, column: 13)
!777 = !DILocation(line: 349, column: 30, scope: !776, atomGroup: 50, atomRank: 2)
!778 = !DILocation(line: 349, column: 30, scope: !776, atomGroup: 50, atomRank: 1)
!779 = !DILocation(line: 350, column: 19, scope: !780)
!780 = distinct !DILexicalBlock(scope: !776, file: !96, line: 349, column: 36)
!781 = !DILocation(line: 350, column: 19, scope: !780, atomGroup: 51, atomRank: 2)
!782 = !DILocation(line: 350, column: 19, scope: !780, atomGroup: 51, atomRank: 1)
!783 = !DILocation(line: 351, column: 9, scope: !780)
!784 = !DILocation(line: 351, column: 29, scope: !785)
!785 = distinct !DILexicalBlock(scope: !776, file: !96, line: 351, column: 20)
!786 = !DILocation(line: 351, column: 41, scope: !785)
!787 = !DILocation(line: 351, column: 41, scope: !785, atomGroup: 52, atomRank: 2)
!788 = !DILocation(line: 351, column: 50, scope: !785, atomGroup: 52, atomRank: 1)
!789 = !DILocation(line: 351, column: 59, scope: !785)
!790 = !DILocation(line: 351, column: 65, scope: !785)
!791 = !DILocation(line: 351, column: 65, scope: !785, atomGroup: 53, atomRank: 2)
!792 = !DILocation(line: 351, column: 50, scope: !785, atomGroup: 53, atomRank: 1)
!793 = !DILocation(line: 351, column: 86, scope: !794, atomGroup: 54, atomRank: 1)
!794 = distinct !DILexicalBlock(scope: !785, file: !96, line: 351, column: 75)
!795 = !DILocation(line: 351, column: 93, scope: !794)
!796 = !DILocation(line: 351, column: 111, scope: !794)
!797 = !DILocation(line: 354, column: 51, scope: !627)
!798 = !DILocation(line: 354, column: 63, scope: !627)
!799 = !DILocation(line: 354, column: 63, scope: !627, atomGroup: 56, atomRank: 2)
!800 = !DILocation(line: 354, column: 9, scope: !627, atomGroup: 56, atomRank: 1)
!801 = !DILocation(line: 0, scope: !802)
!802 = distinct !DILexicalBlock(scope: !627, file: !96, line: 354, column: 69)
!803 = !DILocation(line: 371, column: 9, scope: !627)
!804 = !DILocation(line: 372, column: 33, scope: !627)
!805 = !DILocation(line: 372, column: 9, scope: !627)
!806 = !DILocation(line: 373, column: 15, scope: !627)
!807 = !DILocation(line: 373, column: 15, scope: !627, atomGroup: 67, atomRank: 2)
!808 = !DILocation(line: 373, column: 15, scope: !627, atomGroup: 67, atomRank: 1)
!809 = !DILocation(line: 374, column: 22, scope: !810)
!810 = distinct !DILexicalBlock(scope: !627, file: !96, line: 374, column: 13)
!811 = !DILocation(line: 374, column: 34, scope: !810)
!812 = !DILocation(line: 374, column: 34, scope: !810, atomGroup: 68, atomRank: 2)
!813 = !DILocation(line: 374, column: 43, scope: !810, atomGroup: 68, atomRank: 1)
!814 = !DILocation(line: 374, column: 52, scope: !810)
!815 = !DILocation(line: 374, column: 58, scope: !810)
!816 = !DILocation(line: 374, column: 58, scope: !810, atomGroup: 69, atomRank: 2)
!817 = !DILocation(line: 374, column: 43, scope: !810, atomGroup: 69, atomRank: 1)
!818 = !DILocation(line: 374, column: 79, scope: !819, atomGroup: 70, atomRank: 1)
!819 = distinct !DILexicalBlock(scope: !810, file: !96, line: 374, column: 68)
!820 = !DILocation(line: 374, column: 86, scope: !819)
!821 = !DILocation(line: 374, column: 104, scope: !819)
!822 = !DILocation(line: 377, column: 13, scope: !823)
!823 = distinct !DILexicalBlock(scope: !627, file: !96, line: 377, column: 13)
!824 = !DILocation(line: 377, column: 30, scope: !823, atomGroup: 72, atomRank: 2)
!825 = !DILocation(line: 377, column: 30, scope: !823, atomGroup: 72, atomRank: 1)
!826 = !DILocation(line: 378, column: 19, scope: !827)
!827 = distinct !DILexicalBlock(scope: !823, file: !96, line: 377, column: 36)
!828 = !DILocation(line: 378, column: 19, scope: !827, atomGroup: 73, atomRank: 2)
!829 = !DILocation(line: 378, column: 19, scope: !827, atomGroup: 73, atomRank: 1)
!830 = !DILocation(line: 379, column: 9, scope: !827)
!831 = !DILocation(line: 379, column: 29, scope: !832)
!832 = distinct !DILexicalBlock(scope: !823, file: !96, line: 379, column: 20)
!833 = !DILocation(line: 379, column: 41, scope: !832)
!834 = !DILocation(line: 379, column: 41, scope: !832, atomGroup: 74, atomRank: 2)
!835 = !DILocation(line: 379, column: 50, scope: !832, atomGroup: 74, atomRank: 1)
!836 = !DILocation(line: 379, column: 59, scope: !832)
!837 = !DILocation(line: 379, column: 65, scope: !832)
!838 = !DILocation(line: 379, column: 65, scope: !832, atomGroup: 75, atomRank: 2)
!839 = !DILocation(line: 379, column: 50, scope: !832, atomGroup: 75, atomRank: 1)
!840 = !DILocation(line: 379, column: 86, scope: !841, atomGroup: 76, atomRank: 1)
!841 = distinct !DILexicalBlock(scope: !832, file: !96, line: 379, column: 75)
!842 = !DILocation(line: 379, column: 93, scope: !841)
!843 = !DILocation(line: 379, column: 111, scope: !841)
!844 = !DILocation(line: 383, column: 51, scope: !627)
!845 = !DILocation(line: 383, column: 63, scope: !627)
!846 = !DILocation(line: 383, column: 63, scope: !627, atomGroup: 78, atomRank: 2)
!847 = !DILocation(line: 383, column: 9, scope: !627, atomGroup: 78, atomRank: 1)
!848 = !DILocation(line: 0, scope: !849)
!849 = distinct !DILexicalBlock(scope: !627, file: !96, line: 383, column: 69)
!850 = !DILocation(line: 400, column: 9, scope: !627)
!851 = !DILocation(line: 401, column: 33, scope: !627)
!852 = !DILocation(line: 401, column: 9, scope: !627)
!853 = !DILocation(line: 402, column: 15, scope: !627)
!854 = !DILocation(line: 402, column: 15, scope: !627, atomGroup: 89, atomRank: 2)
!855 = !DILocation(line: 402, column: 15, scope: !627, atomGroup: 89, atomRank: 1)
!856 = !DILocation(line: 403, column: 9, scope: !627, atomGroup: 90, atomRank: 1)
!857 = !DILocation(line: 405, column: 13, scope: !858)
!858 = distinct !DILexicalBlock(scope: !627, file: !96, line: 405, column: 13)
!859 = !DILocation(line: 405, column: 30, scope: !858, atomGroup: 91, atomRank: 2)
!860 = !DILocation(line: 405, column: 30, scope: !858, atomGroup: 91, atomRank: 1)
!861 = !DILocation(line: 406, column: 19, scope: !862)
!862 = distinct !DILexicalBlock(scope: !858, file: !96, line: 405, column: 36)
!863 = !DILocation(line: 406, column: 19, scope: !862, atomGroup: 92, atomRank: 2)
!864 = !DILocation(line: 406, column: 19, scope: !862, atomGroup: 92, atomRank: 1)
!865 = !DILocation(line: 407, column: 9, scope: !862)
!866 = !DILocation(line: 407, column: 29, scope: !867)
!867 = distinct !DILexicalBlock(scope: !858, file: !96, line: 407, column: 20)
!868 = !DILocation(line: 407, column: 41, scope: !867)
!869 = !DILocation(line: 407, column: 41, scope: !867, atomGroup: 93, atomRank: 2)
!870 = !DILocation(line: 407, column: 50, scope: !867, atomGroup: 93, atomRank: 1)
!871 = !DILocation(line: 407, column: 59, scope: !867)
!872 = !DILocation(line: 407, column: 65, scope: !867)
!873 = !DILocation(line: 407, column: 65, scope: !867, atomGroup: 94, atomRank: 2)
!874 = !DILocation(line: 407, column: 50, scope: !867, atomGroup: 94, atomRank: 1)
!875 = !DILocation(line: 407, column: 86, scope: !876, atomGroup: 95, atomRank: 1)
!876 = distinct !DILexicalBlock(scope: !867, file: !96, line: 407, column: 75)
!877 = !DILocation(line: 407, column: 93, scope: !876)
!878 = !DILocation(line: 407, column: 111, scope: !876)
!879 = !DILocation(line: 410, column: 12, scope: !880)
!880 = distinct !DILexicalBlock(scope: !627, file: !96, line: 410, column: 12)
!881 = !DILocation(line: 410, column: 28, scope: !880, atomGroup: 97, atomRank: 2)
!882 = !DILocation(line: 410, column: 32, scope: !880, atomGroup: 97, atomRank: 1)
!883 = !DILocation(line: 410, column: 35, scope: !880)
!884 = !DILocation(line: 410, column: 51, scope: !880, atomGroup: 98, atomRank: 2)
!885 = !DILocation(line: 410, column: 55, scope: !880, atomGroup: 98, atomRank: 1)
!886 = !DILocation(line: 410, column: 67, scope: !880)
!887 = !DILocation(line: 410, column: 78, scope: !880)
!888 = !DILocation(line: 410, column: 78, scope: !880, atomGroup: 99, atomRank: 2)
!889 = !DILocation(line: 410, column: 55, scope: !880, atomGroup: 99, atomRank: 1)
!890 = !DILocation(line: 411, column: 13, scope: !891)
!891 = distinct !DILexicalBlock(scope: !880, file: !96, line: 410, column: 86)
!892 = !DILocation(line: 411, column: 46, scope: !891, atomGroup: 100, atomRank: 1)
!893 = !DILocation(line: 411, column: 49, scope: !891)
!894 = !DILocation(line: 411, column: 76, scope: !891, atomGroup: 101, atomRank: 1)
!895 = !DILocation(line: 412, column: 9, scope: !891)
!896 = !DILocation(line: 415, column: 22, scope: !897)
!897 = distinct !DILexicalBlock(scope: !627, file: !96, line: 415, column: 12)
!898 = !DILocation(line: 415, column: 33, scope: !897)
!899 = !DILocation(line: 415, column: 33, scope: !897, atomGroup: 103, atomRank: 2)
!900 = !DILocation(line: 415, column: 41, scope: !897, atomGroup: 103, atomRank: 1)
!901 = !DILocation(line: 415, column: 44, scope: !897)
!902 = !DILocation(line: 415, column: 44, scope: !897, atomGroup: 104, atomRank: 2)
!903 = !DILocation(line: 415, column: 41, scope: !897, atomGroup: 104, atomRank: 1)
!904 = !DILocation(line: 415, column: 76, scope: !905, atomGroup: 105, atomRank: 1)
!905 = distinct !DILexicalBlock(scope: !897, file: !96, line: 415, column: 69)
!906 = !DILocation(line: 415, column: 83, scope: !905, atomGroup: 106, atomRank: 1)
!907 = !DILocation(line: 418, column: 12, scope: !627)
!908 = !DILocation(line: 418, column: 18, scope: !627, atomGroup: 107, atomRank: 1)
!909 = !DILocation(line: 419, column: 12, scope: !627)
!910 = !DILocation(line: 419, column: 22, scope: !627, atomGroup: 108, atomRank: 1)
!911 = !DILocation(line: 420, column: 12, scope: !627)
!912 = !DILocation(line: 420, column: 18, scope: !627)
!913 = !DILocation(line: 420, column: 18, scope: !627, atomGroup: 109, atomRank: 2)
!914 = !DILocation(line: 421, column: 18, scope: !627, atomGroup: 110, atomRank: 2)
!915 = !DILocation(line: 421, column: 18, scope: !627, atomGroup: 110, atomRank: 1)
!916 = !DILocation(line: 422, column: 16, scope: !627, atomGroup: 111, atomRank: 1)
!917 = !DILocation(line: 423, column: 9, scope: !627)
!918 = !DILocation(line: 423, column: 20, scope: !627)
!919 = !DILocation(line: 423, column: 26, scope: !627)
!920 = !DILocation(line: 423, column: 26, scope: !627, atomGroup: 112, atomRank: 2)
!921 = !DILocation(line: 423, column: 26, scope: !627, atomGroup: 112, atomRank: 1)
!922 = !DILocation(line: 424, column: 9, scope: !627, atomGroup: 113, atomRank: 1)
!923 = !DILocation(line: 427, column: 15, scope: !627, atomGroup: 114, atomRank: 1)
!924 = !DILocation(line: 427, column: 9, scope: !627)
!925 = !DILocation(line: 429, column: 25, scope: !926)
!926 = distinct !DILexicalBlock(scope: !627, file: !96, line: 429, column: 13)
!927 = !DILocation(line: 429, column: 31, scope: !926)
!928 = !DILocation(line: 429, column: 31, scope: !926, atomGroup: 115, atomRank: 2)
!929 = !DILocation(line: 429, column: 31, scope: !926, atomGroup: 115, atomRank: 1)
!930 = !DILocation(line: 430, column: 19, scope: !931, atomGroup: 116, atomRank: 1)
!931 = distinct !DILexicalBlock(scope: !926, file: !96, line: 429, column: 36)
!932 = !DILocation(line: 431, column: 9, scope: !931)
!933 = !DILocation(line: 434, column: 12, scope: !627)
!934 = !DILocation(line: 434, column: 18, scope: !627)
!935 = !DILocation(line: 434, column: 18, scope: !627, atomGroup: 118, atomRank: 2)
!936 = !DILocation(line: 434, column: 18, scope: !627, atomGroup: 118, atomRank: 1)
!937 = !DILocation(line: 435, column: 51, scope: !627)
!938 = !DILocation(line: 435, column: 63, scope: !627)
!939 = !DILocation(line: 435, column: 63, scope: !627, atomGroup: 119, atomRank: 2)
!940 = !DILocation(line: 435, column: 9, scope: !627, atomGroup: 119, atomRank: 1)
!941 = !DILocation(line: 0, scope: !942)
!942 = distinct !DILexicalBlock(scope: !627, file: !96, line: 435, column: 69)
!943 = !DILocation(line: 457, column: 9, scope: !627)
!944 = !DILocation(line: 458, column: 33, scope: !627)
!945 = !DILocation(line: 458, column: 9, scope: !627)
!946 = !DILocation(line: 459, column: 21, scope: !947)
!947 = distinct !DILexicalBlock(scope: !627, file: !96, line: 459, column: 13)
!948 = !DILocation(line: 459, column: 33, scope: !947)
!949 = !DILocation(line: 459, column: 33, scope: !947, atomGroup: 135, atomRank: 2)
!950 = !DILocation(line: 459, column: 33, scope: !947, atomGroup: 135, atomRank: 1)
!951 = !DILocation(line: 460, column: 20, scope: !952, atomGroup: 136, atomRank: 1)
!952 = distinct !DILexicalBlock(scope: !947, file: !96, line: 459, column: 42)
!953 = !DILocation(line: 461, column: 13, scope: !952)
!954 = !DILocation(line: 462, column: 9, scope: !952)
!955 = !DILocation(line: 465, column: 13, scope: !956)
!956 = distinct !DILexicalBlock(scope: !627, file: !96, line: 465, column: 13)
!957 = !DILocation(line: 465, column: 30, scope: !956, atomGroup: 138, atomRank: 2)
!958 = !DILocation(line: 465, column: 30, scope: !956, atomGroup: 138, atomRank: 1)
!959 = !DILocation(line: 466, column: 19, scope: !960)
!960 = distinct !DILexicalBlock(scope: !956, file: !96, line: 465, column: 36)
!961 = !DILocation(line: 466, column: 19, scope: !960, atomGroup: 139, atomRank: 2)
!962 = !DILocation(line: 466, column: 19, scope: !960, atomGroup: 139, atomRank: 1)
!963 = !DILocation(line: 467, column: 9, scope: !960)
!964 = !DILocation(line: 468, column: 21, scope: !965)
!965 = distinct !DILexicalBlock(scope: !627, file: !96, line: 468, column: 13)
!966 = !DILocation(line: 468, column: 33, scope: !965)
!967 = !DILocation(line: 468, column: 33, scope: !965, atomGroup: 140, atomRank: 2)
!968 = !DILocation(line: 468, column: 33, scope: !965, atomGroup: 140, atomRank: 1)
!969 = !DILocation(line: 469, column: 20, scope: !970, atomGroup: 141, atomRank: 1)
!970 = distinct !DILexicalBlock(scope: !965, file: !96, line: 468, column: 42)
!971 = !DILocation(line: 470, column: 13, scope: !970)
!972 = !DILocation(line: 471, column: 9, scope: !970)
!973 = !DILocation(line: 474, column: 12, scope: !627)
!974 = !DILocation(line: 474, column: 21, scope: !627)
!975 = !DILocation(line: 474, column: 21, scope: !627, atomGroup: 143, atomRank: 2)
!976 = !DILocation(line: 474, column: 21, scope: !627, atomGroup: 143, atomRank: 1)
!977 = !DILocation(line: 475, column: 9, scope: !627)
!978 = !DILocation(line: 476, column: 15, scope: !627)
!979 = !DILocation(line: 476, column: 15, scope: !627, atomGroup: 144, atomRank: 2)
!980 = !DILocation(line: 476, column: 15, scope: !627, atomGroup: 144, atomRank: 1)
!981 = !DILocation(line: 477, column: 33, scope: !627)
!982 = !DILocation(line: 477, column: 9, scope: !627)
!983 = !DILocation(line: 478, column: 21, scope: !984)
!984 = distinct !DILexicalBlock(scope: !627, file: !96, line: 478, column: 13)
!985 = !DILocation(line: 478, column: 33, scope: !984)
!986 = !DILocation(line: 478, column: 33, scope: !984, atomGroup: 145, atomRank: 2)
!987 = !DILocation(line: 478, column: 33, scope: !984, atomGroup: 145, atomRank: 1)
!988 = !DILocation(line: 479, column: 20, scope: !989, atomGroup: 146, atomRank: 1)
!989 = distinct !DILexicalBlock(scope: !984, file: !96, line: 478, column: 42)
!990 = !DILocation(line: 480, column: 13, scope: !989)
!991 = !DILocation(line: 481, column: 9, scope: !989)
!992 = !DILocation(line: 484, column: 13, scope: !993)
!993 = distinct !DILexicalBlock(scope: !627, file: !96, line: 484, column: 13)
!994 = !DILocation(line: 484, column: 30, scope: !993, atomGroup: 148, atomRank: 2)
!995 = !DILocation(line: 484, column: 30, scope: !993, atomGroup: 148, atomRank: 1)
!996 = !DILocation(line: 485, column: 19, scope: !997)
!997 = distinct !DILexicalBlock(scope: !993, file: !96, line: 484, column: 36)
!998 = !DILocation(line: 485, column: 19, scope: !997, atomGroup: 149, atomRank: 2)
!999 = !DILocation(line: 485, column: 19, scope: !997, atomGroup: 149, atomRank: 1)
!1000 = !DILocation(line: 486, column: 9, scope: !997)
!1001 = !DILocation(line: 487, column: 21, scope: !1002)
!1002 = distinct !DILexicalBlock(scope: !627, file: !96, line: 487, column: 13)
!1003 = !DILocation(line: 487, column: 33, scope: !1002)
!1004 = !DILocation(line: 487, column: 33, scope: !1002, atomGroup: 150, atomRank: 2)
!1005 = !DILocation(line: 487, column: 33, scope: !1002, atomGroup: 150, atomRank: 1)
!1006 = !DILocation(line: 488, column: 20, scope: !1007, atomGroup: 151, atomRank: 1)
!1007 = distinct !DILexicalBlock(scope: !1002, file: !96, line: 487, column: 42)
!1008 = !DILocation(line: 489, column: 13, scope: !1007)
!1009 = !DILocation(line: 490, column: 9, scope: !1007)
!1010 = !DILocation(line: 493, column: 29, scope: !627)
!1011 = !DILocation(line: 493, column: 26, scope: !627)
!1012 = !DILocation(line: 493, column: 9, scope: !627)
!1013 = !DILocation(line: 494, column: 9, scope: !627)
!1014 = !DILocation(line: 495, column: 16, scope: !627, atomGroup: 153, atomRank: 1)
!1015 = !DILocation(line: 496, column: 9, scope: !627, atomGroup: 154, atomRank: 1)
!1016 = !DILocation(line: 499, column: 12, scope: !627)
!1017 = !DILocation(line: 499, column: 18, scope: !627)
!1018 = !DILocation(line: 499, column: 18, scope: !627, atomGroup: 155, atomRank: 2)
!1019 = !DILocation(line: 500, column: 18, scope: !627, atomGroup: 156, atomRank: 2)
!1020 = !DILocation(line: 500, column: 18, scope: !627, atomGroup: 156, atomRank: 1)
!1021 = !DILocation(line: 501, column: 16, scope: !1022)
!1022 = distinct !DILexicalBlock(scope: !627, file: !96, line: 501, column: 13)
!1023 = !DILocation(line: 501, column: 22, scope: !1022, atomGroup: 157, atomRank: 2)
!1024 = !DILocation(line: 0, scope: !1022)
!1025 = !DILocation(line: 501, column: 22, scope: !1022, atomGroup: 157, atomRank: 1)
!1026 = !DILocation(line: 502, column: 13, scope: !1027, atomGroup: 158, atomRank: 1)
!1027 = distinct !DILexicalBlock(scope: !1022, file: !96, line: 501, column: 28)
!1028 = !DILocation(line: 507, column: 32, scope: !1029)
!1029 = distinct !DILexicalBlock(scope: !1027, file: !96, line: 502, column: 73)
!1030 = !DILocation(line: 507, column: 32, scope: !1029, atomGroup: 159, atomRank: 2)
!1031 = !DILocation(line: 511, column: 17, scope: !1029, atomGroup: 160, atomRank: 1)
!1032 = !DILocation(line: 517, column: 17, scope: !1029, atomGroup: 164, atomRank: 1)
!1033 = !DILocation(line: 520, column: 17, scope: !1029, atomGroup: 166, atomRank: 1)
!1034 = !DILocation(line: 523, column: 17, scope: !1029, atomGroup: 168, atomRank: 1)
!1035 = !DILocation(line: 528, column: 13, scope: !1036, atomGroup: 169, atomRank: 1)
!1036 = distinct !DILexicalBlock(scope: !1022, file: !96, line: 527, column: 16)
!1037 = !DILocation(line: 0, scope: !1038)
!1038 = distinct !DILexicalBlock(scope: !1036, file: !96, line: 528, column: 73)
!1039 = !DILocation(line: 545, column: 13, scope: !1036)
!1040 = !DILocation(line: 548, column: 15, scope: !627)
!1041 = !DILocation(line: 548, column: 15, scope: !627, atomGroup: 180, atomRank: 2)
!1042 = !DILocation(line: 548, column: 15, scope: !627, atomGroup: 180, atomRank: 1)
!1043 = !DILocation(line: 549, column: 21, scope: !1044)
!1044 = distinct !DILexicalBlock(scope: !627, file: !96, line: 549, column: 13)
!1045 = !DILocation(line: 549, column: 33, scope: !1044)
!1046 = !DILocation(line: 549, column: 33, scope: !1044, atomGroup: 181, atomRank: 2)
!1047 = !DILocation(line: 549, column: 33, scope: !1044, atomGroup: 181, atomRank: 1)
!1048 = !DILocation(line: 550, column: 20, scope: !1049, atomGroup: 182, atomRank: 1)
!1049 = distinct !DILexicalBlock(scope: !1044, file: !96, line: 549, column: 42)
!1050 = !DILocation(line: 551, column: 13, scope: !1049)
!1051 = !DILocation(line: 552, column: 9, scope: !1049)
!1052 = !DILocation(line: 555, column: 13, scope: !1053)
!1053 = distinct !DILexicalBlock(scope: !627, file: !96, line: 555, column: 13)
!1054 = !DILocation(line: 555, column: 30, scope: !1053, atomGroup: 184, atomRank: 2)
!1055 = !DILocation(line: 555, column: 30, scope: !1053, atomGroup: 184, atomRank: 1)
!1056 = !DILocation(line: 556, column: 19, scope: !1057)
!1057 = distinct !DILexicalBlock(scope: !1053, file: !96, line: 555, column: 36)
!1058 = !DILocation(line: 556, column: 19, scope: !1057, atomGroup: 185, atomRank: 2)
!1059 = !DILocation(line: 556, column: 19, scope: !1057, atomGroup: 185, atomRank: 1)
!1060 = !DILocation(line: 557, column: 9, scope: !1057)
!1061 = !DILocation(line: 557, column: 28, scope: !1062)
!1062 = distinct !DILexicalBlock(scope: !1053, file: !96, line: 557, column: 20)
!1063 = !DILocation(line: 557, column: 40, scope: !1062)
!1064 = !DILocation(line: 557, column: 40, scope: !1062, atomGroup: 186, atomRank: 2)
!1065 = !DILocation(line: 557, column: 40, scope: !1062, atomGroup: 186, atomRank: 1)
!1066 = !DILocation(line: 558, column: 19, scope: !1067)
!1067 = distinct !DILexicalBlock(scope: !1062, file: !96, line: 557, column: 49)
!1068 = !DILocation(line: 558, column: 19, scope: !1067, atomGroup: 187, atomRank: 2)
!1069 = !DILocation(line: 558, column: 19, scope: !1067, atomGroup: 187, atomRank: 1)
!1070 = !DILocation(line: 559, column: 13, scope: !1067)
!1071 = !DILocation(line: 560, column: 9, scope: !1067)
!1072 = !DILocation(line: 563, column: 16, scope: !1073)
!1073 = distinct !DILexicalBlock(scope: !627, file: !96, line: 563, column: 13)
!1074 = !DILocation(line: 563, column: 22, scope: !1073, atomGroup: 189, atomRank: 2)
!1075 = !DILocation(line: 563, column: 22, scope: !1073, atomGroup: 189, atomRank: 1)
!1076 = !DILocation(line: 565, column: 31, scope: !1077)
!1077 = distinct !DILexicalBlock(scope: !1073, file: !96, line: 563, column: 28)
!1078 = !DILocation(line: 565, column: 44, scope: !1077)
!1079 = !DILocation(line: 565, column: 56, scope: !1077)
!1080 = !DILocation(line: 565, column: 41, scope: !1077)
!1081 = !DILocation(line: 565, column: 61, scope: !1077, atomGroup: 190, atomRank: 2)
!1082 = !DILocation(line: 565, column: 26, scope: !1077, atomGroup: 190, atomRank: 1)
!1083 = !DILocation(line: 566, column: 13, scope: !1077)
!1084 = !DILocation(line: 567, column: 19, scope: !1077)
!1085 = !DILocation(line: 567, column: 19, scope: !1077, atomGroup: 191, atomRank: 2)
!1086 = !DILocation(line: 567, column: 19, scope: !1077, atomGroup: 191, atomRank: 1)
!1087 = !DILocation(line: 568, column: 37, scope: !1077)
!1088 = !DILocation(line: 568, column: 13, scope: !1077)
!1089 = !DILocation(line: 569, column: 9, scope: !1077)
!1090 = !DILocation(line: 570, column: 20, scope: !1091, atomGroup: 192, atomRank: 1)
!1091 = distinct !DILexicalBlock(scope: !1073, file: !96, line: 569, column: 16)
!1092 = !DILocation(line: 574, column: 13, scope: !1093)
!1093 = distinct !DILexicalBlock(scope: !627, file: !96, line: 574, column: 13)
!1094 = !DILocation(line: 574, column: 30, scope: !1093, atomGroup: 194, atomRank: 2)
!1095 = !DILocation(line: 574, column: 30, scope: !1093, atomGroup: 194, atomRank: 1)
!1096 = !DILocation(line: 575, column: 19, scope: !1097)
!1097 = distinct !DILexicalBlock(scope: !1093, file: !96, line: 574, column: 36)
!1098 = !DILocation(line: 575, column: 19, scope: !1097, atomGroup: 195, atomRank: 2)
!1099 = !DILocation(line: 575, column: 19, scope: !1097, atomGroup: 195, atomRank: 1)
!1100 = !DILocation(line: 576, column: 9, scope: !1097)
!1101 = !DILocation(line: 576, column: 28, scope: !1102)
!1102 = distinct !DILexicalBlock(scope: !1093, file: !96, line: 576, column: 20)
!1103 = !DILocation(line: 576, column: 40, scope: !1102)
!1104 = !DILocation(line: 576, column: 40, scope: !1102, atomGroup: 196, atomRank: 2)
!1105 = !DILocation(line: 576, column: 40, scope: !1102, atomGroup: 196, atomRank: 1)
!1106 = !DILocation(line: 577, column: 19, scope: !1107)
!1107 = distinct !DILexicalBlock(scope: !1102, file: !96, line: 576, column: 49)
!1108 = !DILocation(line: 577, column: 19, scope: !1107, atomGroup: 197, atomRank: 2)
!1109 = !DILocation(line: 577, column: 19, scope: !1107, atomGroup: 197, atomRank: 1)
!1110 = !DILocation(line: 578, column: 13, scope: !1107)
!1111 = !DILocation(line: 579, column: 9, scope: !1107)
!1112 = !DILocation(line: 582, column: 16, scope: !627, atomGroup: 199, atomRank: 1)
!1113 = !DILocation(line: 583, column: 12, scope: !627)
!1114 = !DILocation(line: 583, column: 18, scope: !627)
!1115 = !DILocation(line: 583, column: 18, scope: !627, atomGroup: 200, atomRank: 2)
!1116 = !DILocation(line: 583, column: 18, scope: !627, atomGroup: 200, atomRank: 1)
!1117 = !DILocation(line: 584, column: 9, scope: !627)
!1118 = !DILocation(line: 585, column: 12, scope: !627)
!1119 = !DILocation(line: 585, column: 22, scope: !627, atomGroup: 201, atomRank: 1)
!1120 = !DILocation(line: 586, column: 9, scope: !627, atomGroup: 202, atomRank: 1)
!1121 = !DILocation(line: 589, column: 15, scope: !627, atomGroup: 203, atomRank: 1)
!1122 = !DILocation(line: 590, column: 12, scope: !627)
!1123 = !DILocation(line: 590, column: 18, scope: !627)
!1124 = !DILocation(line: 590, column: 18, scope: !627, atomGroup: 204, atomRank: 2)
!1125 = !DILocation(line: 590, column: 18, scope: !627, atomGroup: 204, atomRank: 1)
!1126 = !DILocation(line: 591, column: 9, scope: !627, atomGroup: 205, atomRank: 1)
!1127 = !DILocation(line: 593, column: 21, scope: !1128)
!1128 = distinct !DILexicalBlock(scope: !627, file: !96, line: 593, column: 13)
!1129 = !DILocation(line: 593, column: 33, scope: !1128)
!1130 = !DILocation(line: 593, column: 33, scope: !1128, atomGroup: 206, atomRank: 2)
!1131 = !DILocation(line: 593, column: 33, scope: !1128, atomGroup: 206, atomRank: 1)
!1132 = !DILocation(line: 594, column: 20, scope: !1133, atomGroup: 207, atomRank: 1)
!1133 = distinct !DILexicalBlock(scope: !1128, file: !96, line: 593, column: 42)
!1134 = !DILocation(line: 595, column: 13, scope: !1133)
!1135 = !DILocation(line: 596, column: 9, scope: !1133)
!1136 = !DILocation(line: 600, column: 12, scope: !626)
!1137 = !DILocation(line: 600, column: 12, scope: !626, atomGroup: 209, atomRank: 2)
!1138 = !DILocation(line: 600, column: 12, scope: !626, atomGroup: 209, atomRank: 1)
!1139 = !DILocation(line: 601, column: 25, scope: !625, atomGroup: 210, atomRank: 2)
!1140 = !DILocation(line: 0, scope: !625)
!1141 = !DILocation(line: 602, column: 16, scope: !625)
!1142 = !DILocation(line: 602, column: 25, scope: !625, atomGroup: 211, atomRank: 1)
!1143 = !DILocation(line: 603, column: 23, scope: !1144, atomGroup: 212, atomRank: 2)
!1144 = distinct !DILexicalBlock(scope: !625, file: !96, line: 603, column: 16)
!1145 = !DILocation(line: 603, column: 23, scope: !1144, atomGroup: 212, atomRank: 1)
!1146 = !DILocation(line: 604, column: 20, scope: !1147)
!1147 = distinct !DILexicalBlock(scope: !1144, file: !96, line: 603, column: 27)
!1148 = !DILocation(line: 604, column: 25, scope: !1147)
!1149 = !DILocation(line: 604, column: 25, scope: !1147, atomGroup: 213, atomRank: 2)
!1150 = !DILocation(line: 604, column: 25, scope: !1147, atomGroup: 213, atomRank: 1)
!1151 = !DILocation(line: 605, column: 31, scope: !1147, atomGroup: 215, atomRank: 2)
!1152 = !DILocation(line: 605, column: 24, scope: !1147, atomGroup: 215, atomRank: 1)
!1153 = !DILocation(line: 605, column: 74, scope: !1147)
!1154 = !DILocation(line: 605, column: 86, scope: !1147)
!1155 = !DILocation(line: 605, column: 91, scope: !1147, atomGroup: 216, atomRank: 2)
!1156 = !DILocation(line: 605, column: 95, scope: !1147, atomGroup: 216, atomRank: 1)
!1157 = !DILocation(line: 605, column: 99, scope: !1147)
!1158 = !DILocation(line: 605, column: 99, scope: !1147, atomGroup: 217, atomRank: 2)
!1159 = !DILocation(line: 605, column: 120, scope: !1147, atomGroup: 217, atomRank: 1)
!1160 = !DILocation(line: 605, column: 123, scope: !1147)
!1161 = !DILocation(line: 605, column: 144, scope: !1147)
!1162 = !DILocation(line: 605, column: 39, scope: !1147)
!1163 = !DILocation(line: 607, column: 26, scope: !1164, atomGroup: 218, atomRank: 2)
!1164 = distinct !DILexicalBlock(scope: !1144, file: !96, line: 606, column: 19)
!1165 = !DILocation(line: 607, column: 20, scope: !1164)
!1166 = !DILocation(line: 607, column: 25, scope: !1164, atomGroup: 218, atomRank: 1)
!1167 = !DILocation(line: 0, scope: !1144)
!1168 = !DILocation(line: 613, column: 12, scope: !627)
!1169 = !DILocation(line: 613, column: 22, scope: !627, atomGroup: 221, atomRank: 1)
!1170 = !DILocation(line: 614, column: 12, scope: !627)
!1171 = !DILocation(line: 614, column: 18, scope: !627)
!1172 = !DILocation(line: 615, column: 22, scope: !1173, atomGroup: 223, atomRank: 1)
!1173 = distinct !DILexicalBlock(scope: !627, file: !96, line: 615, column: 13)
!1174 = !DILocation(line: 0, scope: !627)
!1175 = !DILocation(line: 618, column: 16, scope: !627, atomGroup: 225, atomRank: 1)
!1176 = !DILocation(line: 619, column: 29, scope: !627)
!1177 = !DILocation(line: 619, column: 26, scope: !627)
!1178 = !DILocation(line: 619, column: 9, scope: !627)
!1179 = !DILocation(line: 620, column: 9, scope: !627)
!1180 = !DILocation(line: 621, column: 21, scope: !627)
!1181 = !DILocation(line: 621, column: 9, scope: !627)
!1182 = !DILocation(line: 622, column: 9, scope: !627)
!1183 = !DILocation(line: 623, column: 9, scope: !627)
!1184 = !DILocation(line: 624, column: 9, scope: !627, atomGroup: 226, atomRank: 1)
!1185 = !DILocation(line: 629, column: 26, scope: !629)
!1186 = !DILocation(line: 629, column: 9, scope: !629)
!1187 = !DILocation(line: 630, column: 26, scope: !629)
!1188 = !DILocation(line: 630, column: 9, scope: !629)
!1189 = !DILocation(line: 631, column: 9, scope: !629)
!1190 = !DILocation(line: 632, column: 12, scope: !629)
!1191 = !DILocation(line: 632, column: 18, scope: !629)
!1192 = !DILocation(line: 632, column: 18, scope: !629, atomGroup: 227, atomRank: 2)
!1193 = !DILocation(line: 632, column: 18, scope: !629, atomGroup: 227, atomRank: 1)
!1194 = !DILocation(line: 0, scope: !629)
!1195 = !DILocation(line: 634, column: 43, scope: !629)
!1196 = !DILocation(line: 634, column: 35, scope: !629)
!1197 = !DILocation(line: 634, column: 33, scope: !629)
!1198 = !DILocation(line: 634, column: 51, scope: !629, atomGroup: 229, atomRank: 2)
!1199 = !DILocation(line: 634, column: 12, scope: !629)
!1200 = !DILocation(line: 634, column: 24, scope: !629, atomGroup: 229, atomRank: 1)
!1201 = !DILocation(line: 635, column: 15, scope: !629)
!1202 = !DILocation(line: 635, column: 15, scope: !629, atomGroup: 230, atomRank: 2)
!1203 = !DILocation(line: 635, column: 15, scope: !629, atomGroup: 230, atomRank: 1)
!1204 = !DILocation(line: 639, column: 25, scope: !1205)
!1205 = distinct !DILexicalBlock(scope: !627, file: !96, line: 639, column: 13)
!1206 = !DILocation(line: 639, column: 31, scope: !1205)
!1207 = !DILocation(line: 639, column: 31, scope: !1205, atomGroup: 232, atomRank: 2)
!1208 = !DILocation(line: 639, column: 31, scope: !1205, atomGroup: 232, atomRank: 1)
!1209 = !DILocation(line: 640, column: 19, scope: !1210, atomGroup: 233, atomRank: 1)
!1210 = distinct !DILexicalBlock(scope: !1205, file: !96, line: 639, column: 36)
!1211 = !DILocation(line: 641, column: 9, scope: !1210)
!1212 = !DILocation(line: 644, column: 12, scope: !627)
!1213 = !DILocation(line: 644, column: 18, scope: !627)
!1214 = !DILocation(line: 644, column: 18, scope: !627, atomGroup: 235, atomRank: 2)
!1215 = !DILocation(line: 644, column: 18, scope: !627, atomGroup: 235, atomRank: 1)
!1216 = !DILocation(line: 645, column: 51, scope: !627)
!1217 = !DILocation(line: 645, column: 63, scope: !627)
!1218 = !DILocation(line: 645, column: 63, scope: !627, atomGroup: 236, atomRank: 2)
!1219 = !DILocation(line: 645, column: 9, scope: !627, atomGroup: 236, atomRank: 1)
!1220 = !DILocation(line: 0, scope: !1221)
!1221 = distinct !DILexicalBlock(scope: !627, file: !96, line: 645, column: 69)
!1222 = !DILocation(line: 662, column: 9, scope: !627)
!1223 = !DILocation(line: 663, column: 15, scope: !627)
!1224 = !DILocation(line: 663, column: 15, scope: !627, atomGroup: 247, atomRank: 2)
!1225 = !DILocation(line: 663, column: 15, scope: !627, atomGroup: 247, atomRank: 1)
!1226 = !DILocation(line: 664, column: 33, scope: !627)
!1227 = !DILocation(line: 664, column: 9, scope: !627)
!1228 = !DILocation(line: 665, column: 18, scope: !627)
!1229 = !DILocation(line: 665, column: 18, scope: !627, atomGroup: 248, atomRank: 2)
!1230 = !DILocation(line: 665, column: 18, scope: !627, atomGroup: 248, atomRank: 1)
!1231 = !DILocation(line: 666, column: 26, scope: !627)
!1232 = !DILocation(line: 666, column: 9, scope: !627)
!1233 = !DILocation(line: 667, column: 9, scope: !627)
!1234 = !DILocation(line: 668, column: 9, scope: !627, atomGroup: 249, atomRank: 1)
!1235 = !DILocation(line: 670, column: 21, scope: !1236)
!1236 = distinct !DILexicalBlock(scope: !627, file: !96, line: 670, column: 13)
!1237 = !DILocation(line: 670, column: 33, scope: !1236)
!1238 = !DILocation(line: 670, column: 33, scope: !1236, atomGroup: 250, atomRank: 2)
!1239 = !DILocation(line: 670, column: 33, scope: !1236, atomGroup: 250, atomRank: 1)
!1240 = !DILocation(line: 671, column: 19, scope: !1241, atomGroup: 251, atomRank: 1)
!1241 = distinct !DILexicalBlock(scope: !1236, file: !96, line: 670, column: 42)
!1242 = !DILocation(line: 672, column: 13, scope: !1241)
!1243 = !DILocation(line: 673, column: 9, scope: !1241)
!1244 = !DILocation(line: 676, column: 26, scope: !627)
!1245 = !DILocation(line: 676, column: 9, scope: !627)
!1246 = !DILocation(line: 677, column: 9, scope: !627)
!1247 = !DILocation(line: 678, column: 26, scope: !627)
!1248 = !DILocation(line: 678, column: 9, scope: !627)
!1249 = !DILocation(line: 679, column: 9, scope: !627)
!1250 = !DILocation(line: 680, column: 12, scope: !627)
!1251 = !DILocation(line: 680, column: 22, scope: !627, atomGroup: 253, atomRank: 1)
!1252 = !DILocation(line: 681, column: 15, scope: !627)
!1253 = !DILocation(line: 681, column: 15, scope: !627, atomGroup: 254, atomRank: 2)
!1254 = !DILocation(line: 681, column: 15, scope: !627, atomGroup: 254, atomRank: 1)
!1255 = !DILocation(line: 682, column: 9, scope: !627, atomGroup: 255, atomRank: 1)
!1256 = !DILocation(line: 684, column: 25, scope: !1257)
!1257 = distinct !DILexicalBlock(scope: !627, file: !96, line: 684, column: 13)
!1258 = !DILocation(line: 684, column: 31, scope: !1257)
!1259 = !DILocation(line: 684, column: 31, scope: !1257, atomGroup: 256, atomRank: 2)
!1260 = !DILocation(line: 684, column: 31, scope: !1257, atomGroup: 256, atomRank: 1)
!1261 = !DILocation(line: 685, column: 19, scope: !1262, atomGroup: 257, atomRank: 1)
!1262 = distinct !DILexicalBlock(scope: !1257, file: !96, line: 684, column: 36)
!1263 = !DILocation(line: 686, column: 9, scope: !1262)
!1264 = !DILocation(line: 689, column: 25, scope: !627)
!1265 = !DILocation(line: 689, column: 35, scope: !627)
!1266 = !DILocation(line: 689, column: 22, scope: !627)
!1267 = !DILocation(line: 689, column: 46, scope: !627)
!1268 = !DILocation(line: 689, column: 76, scope: !627)
!1269 = !DILocation(line: 689, column: 9, scope: !627)
!1270 = !DILocation(line: 690, column: 16, scope: !1271)
!1271 = distinct !DILexicalBlock(scope: !627, file: !96, line: 690, column: 13)
!1272 = !DILocation(line: 690, column: 26, scope: !1271, atomGroup: 259, atomRank: 2)
!1273 = !DILocation(line: 690, column: 26, scope: !1271, atomGroup: 259, atomRank: 1)
!1274 = !DILocation(line: 691, column: 13, scope: !1275)
!1275 = distinct !DILexicalBlock(scope: !1271, file: !96, line: 690, column: 32)
!1276 = !DILocation(line: 692, column: 9, scope: !1275)
!1277 = !DILocation(line: 693, column: 13, scope: !1278)
!1278 = distinct !DILexicalBlock(scope: !1271, file: !96, line: 692, column: 16)
!1279 = !DILocation(line: 695, column: 21, scope: !627)
!1280 = !DILocation(line: 695, column: 21, scope: !627, atomGroup: 260, atomRank: 2)
!1281 = !DILocation(line: 695, column: 21, scope: !627, atomGroup: 260, atomRank: 1)
!1282 = !DILocation(line: 696, column: 15, scope: !627)
!1283 = !DILocation(line: 696, column: 15, scope: !627, atomGroup: 261, atomRank: 2)
!1284 = !DILocation(line: 696, column: 15, scope: !627, atomGroup: 261, atomRank: 1)
!1285 = !DILocation(line: 697, column: 9, scope: !627, atomGroup: 262, atomRank: 1)
!1286 = !DILocation(line: 699, column: 13, scope: !1287)
!1287 = distinct !DILexicalBlock(scope: !627, file: !96, line: 699, column: 13)
!1288 = !DILocation(line: 699, column: 13, scope: !1287, atomGroup: 263, atomRank: 2)
!1289 = !DILocation(line: 699, column: 13, scope: !1287, atomGroup: 263, atomRank: 1)
!1290 = !DILocation(line: 700, column: 19, scope: !1291)
!1291 = distinct !DILexicalBlock(scope: !1287, file: !96, line: 699, column: 35)
!1292 = !DILocation(line: 700, column: 19, scope: !1291, atomGroup: 264, atomRank: 2)
!1293 = !DILocation(line: 700, column: 19, scope: !1291, atomGroup: 264, atomRank: 1)
!1294 = !DILocation(line: 701, column: 9, scope: !1291)
!1295 = !DILocation(line: 704, column: 21, scope: !1296)
!1296 = distinct !DILexicalBlock(scope: !627, file: !96, line: 704, column: 13)
!1297 = !DILocation(line: 704, column: 33, scope: !1296)
!1298 = !DILocation(line: 704, column: 33, scope: !1296, atomGroup: 266, atomRank: 2)
!1299 = !DILocation(line: 704, column: 33, scope: !1296, atomGroup: 266, atomRank: 1)
!1300 = !DILocation(line: 705, column: 20, scope: !1301)
!1301 = distinct !DILexicalBlock(scope: !1302, file: !96, line: 705, column: 17)
!1302 = distinct !DILexicalBlock(scope: !1296, file: !96, line: 704, column: 42)
!1303 = !DILocation(line: 705, column: 36, scope: !1301)
!1304 = !DILocation(line: 705, column: 30, scope: !1301, atomGroup: 267, atomRank: 2)
!1305 = !DILocation(line: 705, column: 30, scope: !1301, atomGroup: 267, atomRank: 1)
!1306 = !DILocation(line: 0, scope: !1301)
!1307 = !DILocation(line: 710, column: 13, scope: !1302)
!1308 = !DILocation(line: 711, column: 9, scope: !1302)
!1309 = !DILocation(line: 714, column: 15, scope: !627, atomGroup: 271, atomRank: 1)
!1310 = !DILocation(line: 715, column: 9, scope: !627)
!1311 = !DILocation(line: 716, column: 9, scope: !627, atomGroup: 272, atomRank: 1)
!1312 = !DILocation(line: 718, column: 13, scope: !1313)
!1313 = distinct !DILexicalBlock(scope: !627, file: !96, line: 718, column: 13)
!1314 = !DILocation(line: 718, column: 13, scope: !1313, atomGroup: 273, atomRank: 2)
!1315 = !DILocation(line: 718, column: 13, scope: !1313, atomGroup: 273, atomRank: 1)
!1316 = !DILocation(line: 719, column: 19, scope: !1317)
!1317 = distinct !DILexicalBlock(scope: !1313, file: !96, line: 718, column: 35)
!1318 = !DILocation(line: 719, column: 19, scope: !1317, atomGroup: 274, atomRank: 2)
!1319 = !DILocation(line: 719, column: 19, scope: !1317, atomGroup: 274, atomRank: 1)
!1320 = !DILocation(line: 720, column: 9, scope: !1317)
!1321 = !DILocation(line: 723, column: 16, scope: !627, atomGroup: 276, atomRank: 1)
!1322 = !DILocation(line: 724, column: 9, scope: !627)
!1323 = !DILocation(line: 725, column: 9, scope: !627, atomGroup: 277, atomRank: 1)
!1324 = !DILocation(line: 730, column: 26, scope: !631)
!1325 = !DILocation(line: 730, column: 9, scope: !631)
!1326 = !DILocation(line: 731, column: 26, scope: !631)
!1327 = !DILocation(line: 731, column: 9, scope: !631)
!1328 = !DILocation(line: 732, column: 9, scope: !631)
!1329 = !DILocation(line: 733, column: 12, scope: !631)
!1330 = !DILocation(line: 733, column: 18, scope: !631)
!1331 = !DILocation(line: 733, column: 18, scope: !631, atomGroup: 278, atomRank: 2)
!1332 = !DILocation(line: 733, column: 18, scope: !631, atomGroup: 278, atomRank: 1)
!1333 = !DILocation(line: 0, scope: !631)
!1334 = !DILocation(line: 735, column: 43, scope: !631)
!1335 = !DILocation(line: 735, column: 35, scope: !631)
!1336 = !DILocation(line: 735, column: 33, scope: !631)
!1337 = !DILocation(line: 735, column: 51, scope: !631, atomGroup: 280, atomRank: 2)
!1338 = !DILocation(line: 735, column: 12, scope: !631)
!1339 = !DILocation(line: 735, column: 24, scope: !631, atomGroup: 280, atomRank: 1)
!1340 = !DILocation(line: 736, column: 15, scope: !631)
!1341 = !DILocation(line: 736, column: 15, scope: !631, atomGroup: 281, atomRank: 2)
!1342 = !DILocation(line: 736, column: 15, scope: !631, atomGroup: 281, atomRank: 1)
!1343 = !DILocation(line: 740, column: 25, scope: !1344)
!1344 = distinct !DILexicalBlock(scope: !627, file: !96, line: 740, column: 13)
!1345 = !DILocation(line: 740, column: 31, scope: !1344)
!1346 = !DILocation(line: 740, column: 31, scope: !1344, atomGroup: 283, atomRank: 2)
!1347 = !DILocation(line: 740, column: 31, scope: !1344, atomGroup: 283, atomRank: 1)
!1348 = !DILocation(line: 741, column: 19, scope: !1349, atomGroup: 284, atomRank: 1)
!1349 = distinct !DILexicalBlock(scope: !1344, file: !96, line: 740, column: 36)
!1350 = !DILocation(line: 742, column: 9, scope: !1349)
!1351 = !DILocation(line: 745, column: 12, scope: !627)
!1352 = !DILocation(line: 745, column: 18, scope: !627)
!1353 = !DILocation(line: 745, column: 18, scope: !627, atomGroup: 286, atomRank: 2)
!1354 = !DILocation(line: 745, column: 18, scope: !627, atomGroup: 286, atomRank: 1)
!1355 = !DILocation(line: 746, column: 51, scope: !627)
!1356 = !DILocation(line: 746, column: 63, scope: !627)
!1357 = !DILocation(line: 746, column: 63, scope: !627, atomGroup: 287, atomRank: 2)
!1358 = !DILocation(line: 746, column: 9, scope: !627, atomGroup: 287, atomRank: 1)
!1359 = !DILocation(line: 0, scope: !1360)
!1360 = distinct !DILexicalBlock(scope: !627, file: !96, line: 746, column: 69)
!1361 = !DILocation(line: 763, column: 9, scope: !627)
!1362 = !DILocation(line: 764, column: 15, scope: !627)
!1363 = !DILocation(line: 764, column: 15, scope: !627, atomGroup: 298, atomRank: 2)
!1364 = !DILocation(line: 764, column: 15, scope: !627, atomGroup: 298, atomRank: 1)
!1365 = !DILocation(line: 765, column: 33, scope: !627)
!1366 = !DILocation(line: 765, column: 9, scope: !627)
!1367 = !DILocation(line: 766, column: 18, scope: !627)
!1368 = !DILocation(line: 766, column: 18, scope: !627, atomGroup: 299, atomRank: 2)
!1369 = !DILocation(line: 766, column: 18, scope: !627, atomGroup: 299, atomRank: 1)
!1370 = !DILocation(line: 767, column: 26, scope: !627)
!1371 = !DILocation(line: 767, column: 9, scope: !627)
!1372 = !DILocation(line: 768, column: 9, scope: !627)
!1373 = !DILocation(line: 769, column: 9, scope: !627, atomGroup: 300, atomRank: 1)
!1374 = !DILocation(line: 771, column: 21, scope: !1375)
!1375 = distinct !DILexicalBlock(scope: !627, file: !96, line: 771, column: 13)
!1376 = !DILocation(line: 771, column: 33, scope: !1375)
!1377 = !DILocation(line: 771, column: 33, scope: !1375, atomGroup: 301, atomRank: 2)
!1378 = !DILocation(line: 771, column: 33, scope: !1375, atomGroup: 301, atomRank: 1)
!1379 = !DILocation(line: 772, column: 19, scope: !1380, atomGroup: 302, atomRank: 1)
!1380 = distinct !DILexicalBlock(scope: !1375, file: !96, line: 771, column: 42)
!1381 = !DILocation(line: 773, column: 13, scope: !1380)
!1382 = !DILocation(line: 774, column: 9, scope: !1380)
!1383 = !DILocation(line: 777, column: 16, scope: !627, atomGroup: 304, atomRank: 1)
!1384 = !DILocation(line: 778, column: 12, scope: !627)
!1385 = !DILocation(line: 778, column: 18, scope: !627)
!1386 = !DILocation(line: 779, column: 18, scope: !627, atomGroup: 306, atomRank: 2)
!1387 = !DILocation(line: 779, column: 18, scope: !627, atomGroup: 306, atomRank: 1)
!1388 = !DILocation(line: 780, column: 12, scope: !627)
!1389 = !DILocation(line: 780, column: 18, scope: !627, atomGroup: 307, atomRank: 1)
!1390 = !DILocation(line: 781, column: 12, scope: !627)
!1391 = !DILocation(line: 781, column: 19, scope: !627, atomGroup: 308, atomRank: 1)
!1392 = !DILocation(line: 782, column: 9, scope: !627, atomGroup: 309, atomRank: 1)
!1393 = !DILocation(line: 787, column: 26, scope: !633)
!1394 = !DILocation(line: 787, column: 9, scope: !633)
!1395 = !DILocation(line: 788, column: 26, scope: !633)
!1396 = !DILocation(line: 788, column: 9, scope: !633)
!1397 = !DILocation(line: 789, column: 9, scope: !633)
!1398 = !DILocation(line: 790, column: 12, scope: !633)
!1399 = !DILocation(line: 790, column: 18, scope: !633)
!1400 = !DILocation(line: 790, column: 18, scope: !633, atomGroup: 310, atomRank: 2)
!1401 = !DILocation(line: 790, column: 18, scope: !633, atomGroup: 310, atomRank: 1)
!1402 = !DILocation(line: 0, scope: !633)
!1403 = !DILocation(line: 792, column: 43, scope: !633)
!1404 = !DILocation(line: 792, column: 35, scope: !633)
!1405 = !DILocation(line: 792, column: 33, scope: !633)
!1406 = !DILocation(line: 792, column: 51, scope: !633, atomGroup: 312, atomRank: 2)
!1407 = !DILocation(line: 792, column: 12, scope: !633)
!1408 = !DILocation(line: 792, column: 24, scope: !633, atomGroup: 312, atomRank: 1)
!1409 = !DILocation(line: 793, column: 15, scope: !633)
!1410 = !DILocation(line: 793, column: 15, scope: !633, atomGroup: 313, atomRank: 2)
!1411 = !DILocation(line: 793, column: 15, scope: !633, atomGroup: 313, atomRank: 1)
!1412 = !DILocation(line: 797, column: 25, scope: !1413)
!1413 = distinct !DILexicalBlock(scope: !627, file: !96, line: 797, column: 13)
!1414 = !DILocation(line: 797, column: 31, scope: !1413)
!1415 = !DILocation(line: 797, column: 31, scope: !1413, atomGroup: 315, atomRank: 2)
!1416 = !DILocation(line: 797, column: 31, scope: !1413, atomGroup: 315, atomRank: 1)
!1417 = !DILocation(line: 798, column: 19, scope: !1418, atomGroup: 316, atomRank: 1)
!1418 = distinct !DILexicalBlock(scope: !1413, file: !96, line: 797, column: 36)
!1419 = !DILocation(line: 799, column: 9, scope: !1418)
!1420 = !DILocation(line: 802, column: 21, scope: !1421)
!1421 = distinct !DILexicalBlock(scope: !627, file: !96, line: 802, column: 13)
!1422 = !DILocation(line: 802, column: 33, scope: !1421)
!1423 = !DILocation(line: 802, column: 33, scope: !1421, atomGroup: 318, atomRank: 2)
!1424 = !DILocation(line: 802, column: 33, scope: !1421, atomGroup: 318, atomRank: 1)
!1425 = !DILocation(line: 803, column: 19, scope: !1426, atomGroup: 319, atomRank: 1)
!1426 = distinct !DILexicalBlock(scope: !1421, file: !96, line: 802, column: 42)
!1427 = !DILocation(line: 804, column: 13, scope: !1426)
!1428 = !DILocation(line: 805, column: 9, scope: !1426)
!1429 = !DILocation(line: 808, column: 26, scope: !627)
!1430 = !DILocation(line: 808, column: 9, scope: !627)
!1431 = !DILocation(line: 809, column: 9, scope: !627)
!1432 = !DILocation(line: 810, column: 12, scope: !627)
!1433 = !DILocation(line: 810, column: 22, scope: !627, atomGroup: 321, atomRank: 1)
!1434 = !DILocation(line: 811, column: 15, scope: !627)
!1435 = !DILocation(line: 811, column: 15, scope: !627, atomGroup: 322, atomRank: 2)
!1436 = !DILocation(line: 811, column: 15, scope: !627, atomGroup: 322, atomRank: 1)
!1437 = !DILocation(line: 812, column: 9, scope: !627, atomGroup: 323, atomRank: 1)
!1438 = !DILocation(line: 814, column: 25, scope: !1439)
!1439 = distinct !DILexicalBlock(scope: !627, file: !96, line: 814, column: 13)
!1440 = !DILocation(line: 814, column: 31, scope: !1439)
!1441 = !DILocation(line: 814, column: 31, scope: !1439, atomGroup: 324, atomRank: 2)
!1442 = !DILocation(line: 814, column: 31, scope: !1439, atomGroup: 324, atomRank: 1)
!1443 = !DILocation(line: 815, column: 19, scope: !1444, atomGroup: 325, atomRank: 1)
!1444 = distinct !DILexicalBlock(scope: !1439, file: !96, line: 814, column: 36)
!1445 = !DILocation(line: 816, column: 9, scope: !1444)
!1446 = !DILocation(line: 819, column: 25, scope: !627)
!1447 = !DILocation(line: 819, column: 35, scope: !627)
!1448 = !DILocation(line: 819, column: 22, scope: !627)
!1449 = !DILocation(line: 819, column: 46, scope: !627)
!1450 = !DILocation(line: 819, column: 76, scope: !627)
!1451 = !DILocation(line: 819, column: 9, scope: !627)
!1452 = !DILocation(line: 820, column: 16, scope: !1453)
!1453 = distinct !DILexicalBlock(scope: !627, file: !96, line: 820, column: 13)
!1454 = !DILocation(line: 820, column: 26, scope: !1453, atomGroup: 327, atomRank: 2)
!1455 = !DILocation(line: 820, column: 26, scope: !1453, atomGroup: 327, atomRank: 1)
!1456 = !DILocation(line: 821, column: 13, scope: !1457)
!1457 = distinct !DILexicalBlock(scope: !1453, file: !96, line: 820, column: 32)
!1458 = !DILocation(line: 822, column: 9, scope: !1457)
!1459 = !DILocation(line: 823, column: 13, scope: !1460)
!1460 = distinct !DILexicalBlock(scope: !1453, file: !96, line: 822, column: 16)
!1461 = !DILocation(line: 825, column: 21, scope: !627)
!1462 = !DILocation(line: 825, column: 21, scope: !627, atomGroup: 328, atomRank: 2)
!1463 = !DILocation(line: 825, column: 21, scope: !627, atomGroup: 328, atomRank: 1)
!1464 = !DILocation(line: 826, column: 15, scope: !627)
!1465 = !DILocation(line: 826, column: 15, scope: !627, atomGroup: 329, atomRank: 2)
!1466 = !DILocation(line: 826, column: 15, scope: !627, atomGroup: 329, atomRank: 1)
!1467 = !DILocation(line: 827, column: 9, scope: !627, atomGroup: 330, atomRank: 1)
!1468 = !DILocation(line: 829, column: 13, scope: !1469)
!1469 = distinct !DILexicalBlock(scope: !627, file: !96, line: 829, column: 13)
!1470 = !DILocation(line: 829, column: 13, scope: !1469, atomGroup: 331, atomRank: 2)
!1471 = !DILocation(line: 829, column: 13, scope: !1469, atomGroup: 331, atomRank: 1)
!1472 = !DILocation(line: 830, column: 19, scope: !1473)
!1473 = distinct !DILexicalBlock(scope: !1469, file: !96, line: 829, column: 35)
!1474 = !DILocation(line: 830, column: 19, scope: !1473, atomGroup: 332, atomRank: 2)
!1475 = !DILocation(line: 830, column: 19, scope: !1473, atomGroup: 332, atomRank: 1)
!1476 = !DILocation(line: 831, column: 9, scope: !1473)
!1477 = !DILocation(line: 834, column: 21, scope: !1478)
!1478 = distinct !DILexicalBlock(scope: !627, file: !96, line: 834, column: 13)
!1479 = !DILocation(line: 834, column: 33, scope: !1478)
!1480 = !DILocation(line: 834, column: 33, scope: !1478, atomGroup: 334, atomRank: 2)
!1481 = !DILocation(line: 834, column: 33, scope: !1478, atomGroup: 334, atomRank: 1)
!1482 = !DILocation(line: 835, column: 20, scope: !1483)
!1483 = distinct !DILexicalBlock(scope: !1484, file: !96, line: 835, column: 17)
!1484 = distinct !DILexicalBlock(scope: !1478, file: !96, line: 834, column: 42)
!1485 = !DILocation(line: 835, column: 36, scope: !1483)
!1486 = !DILocation(line: 835, column: 30, scope: !1483, atomGroup: 335, atomRank: 2)
!1487 = !DILocation(line: 835, column: 30, scope: !1483, atomGroup: 335, atomRank: 1)
!1488 = !DILocation(line: 0, scope: !1483)
!1489 = !DILocation(line: 840, column: 13, scope: !1484)
!1490 = !DILocation(line: 841, column: 9, scope: !1484)
!1491 = !DILocation(line: 844, column: 15, scope: !627, atomGroup: 339, atomRank: 1)
!1492 = !DILocation(line: 845, column: 9, scope: !627)
!1493 = !DILocation(line: 846, column: 9, scope: !627, atomGroup: 340, atomRank: 1)
!1494 = !DILocation(line: 848, column: 13, scope: !1495)
!1495 = distinct !DILexicalBlock(scope: !627, file: !96, line: 848, column: 13)
!1496 = !DILocation(line: 848, column: 13, scope: !1495, atomGroup: 341, atomRank: 2)
!1497 = !DILocation(line: 848, column: 13, scope: !1495, atomGroup: 341, atomRank: 1)
!1498 = !DILocation(line: 849, column: 19, scope: !1499)
!1499 = distinct !DILexicalBlock(scope: !1495, file: !96, line: 848, column: 35)
!1500 = !DILocation(line: 849, column: 19, scope: !1499, atomGroup: 342, atomRank: 2)
!1501 = !DILocation(line: 849, column: 19, scope: !1499, atomGroup: 342, atomRank: 1)
!1502 = !DILocation(line: 850, column: 9, scope: !1499)
!1503 = !DILocation(line: 853, column: 16, scope: !627, atomGroup: 344, atomRank: 1)
!1504 = !DILocation(line: 854, column: 9, scope: !627)
!1505 = !DILocation(line: 855, column: 9, scope: !627, atomGroup: 345, atomRank: 1)
!1506 = !DILocation(line: 860, column: 26, scope: !635)
!1507 = !DILocation(line: 860, column: 9, scope: !635)
!1508 = !DILocation(line: 861, column: 26, scope: !635)
!1509 = !DILocation(line: 861, column: 9, scope: !635)
!1510 = !DILocation(line: 862, column: 9, scope: !635)
!1511 = !DILocation(line: 863, column: 12, scope: !635)
!1512 = !DILocation(line: 863, column: 18, scope: !635)
!1513 = !DILocation(line: 863, column: 18, scope: !635, atomGroup: 346, atomRank: 2)
!1514 = !DILocation(line: 863, column: 18, scope: !635, atomGroup: 346, atomRank: 1)
!1515 = !DILocation(line: 0, scope: !635)
!1516 = !DILocation(line: 865, column: 43, scope: !635)
!1517 = !DILocation(line: 865, column: 35, scope: !635)
!1518 = !DILocation(line: 865, column: 33, scope: !635)
!1519 = !DILocation(line: 865, column: 51, scope: !635, atomGroup: 348, atomRank: 2)
!1520 = !DILocation(line: 865, column: 12, scope: !635)
!1521 = !DILocation(line: 865, column: 24, scope: !635, atomGroup: 348, atomRank: 1)
!1522 = !DILocation(line: 866, column: 15, scope: !635)
!1523 = !DILocation(line: 866, column: 15, scope: !635, atomGroup: 349, atomRank: 2)
!1524 = !DILocation(line: 866, column: 15, scope: !635, atomGroup: 349, atomRank: 1)
!1525 = !DILocation(line: 870, column: 25, scope: !1526)
!1526 = distinct !DILexicalBlock(scope: !627, file: !96, line: 870, column: 13)
!1527 = !DILocation(line: 870, column: 31, scope: !1526)
!1528 = !DILocation(line: 870, column: 31, scope: !1526, atomGroup: 351, atomRank: 2)
!1529 = !DILocation(line: 870, column: 31, scope: !1526, atomGroup: 351, atomRank: 1)
!1530 = !DILocation(line: 871, column: 19, scope: !1531, atomGroup: 352, atomRank: 1)
!1531 = distinct !DILexicalBlock(scope: !1526, file: !96, line: 870, column: 36)
!1532 = !DILocation(line: 872, column: 9, scope: !1531)
!1533 = !DILocation(line: 875, column: 21, scope: !1534)
!1534 = distinct !DILexicalBlock(scope: !627, file: !96, line: 875, column: 13)
!1535 = !DILocation(line: 875, column: 33, scope: !1534)
!1536 = !DILocation(line: 875, column: 33, scope: !1534, atomGroup: 354, atomRank: 2)
!1537 = !DILocation(line: 875, column: 33, scope: !1534, atomGroup: 354, atomRank: 1)
!1538 = !DILocation(line: 876, column: 19, scope: !1539, atomGroup: 355, atomRank: 1)
!1539 = distinct !DILexicalBlock(scope: !1534, file: !96, line: 875, column: 42)
!1540 = !DILocation(line: 877, column: 13, scope: !1539)
!1541 = !DILocation(line: 878, column: 9, scope: !1539)
!1542 = !DILocation(line: 881, column: 16, scope: !627, atomGroup: 357, atomRank: 1)
!1543 = !DILocation(line: 882, column: 12, scope: !627)
!1544 = !DILocation(line: 882, column: 18, scope: !627)
!1545 = !DILocation(line: 883, column: 18, scope: !627, atomGroup: 359, atomRank: 2)
!1546 = !DILocation(line: 883, column: 18, scope: !627, atomGroup: 359, atomRank: 1)
!1547 = !DILocation(line: 884, column: 12, scope: !627)
!1548 = !DILocation(line: 884, column: 18, scope: !627, atomGroup: 360, atomRank: 1)
!1549 = !DILocation(line: 885, column: 12, scope: !627)
!1550 = !DILocation(line: 885, column: 19, scope: !627, atomGroup: 361, atomRank: 1)
!1551 = !DILocation(line: 886, column: 9, scope: !627, atomGroup: 362, atomRank: 1)
!1552 = !DILocation(line: 888, column: 9, scope: !627)
!1553 = !DILocation(line: 889, column: 9, scope: !627, atomGroup: 363, atomRank: 1)
!1554 = !DILocation(line: 891, column: 1, scope: !619, atomGroup: 364, atomRank: 1)
!1555 = distinct !DISubprogram(name: "Bracket_Say", scope: !96, file: !96, line: 56, type: !620, scopeLine: 56, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1556, keyInstructions: true)
!1556 = !{!1557, !1558, !1559, !1562}
!1557 = !DILocalVariable(name: "b", arg: 1, scope: !1555, file: !96, line: 56, type: !481)
!1558 = !DILocalVariable(name: "kind", scope: !1555, file: !96, line: 58, type: !138)
!1559 = !DILocalVariable(name: "role", scope: !1560, file: !96, line: 60, type: !29)
!1560 = distinct !DILexicalBlock(scope: !1561, file: !96, line: 59, column: 13)
!1561 = distinct !DILexicalBlock(scope: !1555, file: !96, line: 59, column: 8)
!1562 = !DILocalVariable(name: "line", scope: !1563, file: !96, line: 64, type: !29)
!1563 = distinct !DILexicalBlock(scope: !1564, file: !96, line: 61, column: 20)
!1564 = distinct !DILexicalBlock(scope: !1560, file: !96, line: 61, column: 12)
!1565 = distinct !DIAssignID()
!1566 = !DILocation(line: 0, scope: !1555)
!1567 = !DILocation(line: 57, column: 9, scope: !1568)
!1568 = distinct !DILexicalBlock(scope: !1555, file: !96, line: 57, column: 9)
!1569 = !DILocation(line: 57, column: 9, scope: !1568, atomGroup: 1, atomRank: 2)
!1570 = !DILocation(line: 57, column: 9, scope: !1568, atomGroup: 1, atomRank: 1)
!1571 = !DILocation(line: 57, column: 93, scope: !1568)
!1572 = !DILocation(line: 57, column: 102, scope: !1568)
!1573 = !DILocation(line: 57, column: 111, scope: !1568)
!1574 = !DILocation(line: 57, column: 118, scope: !1568)
!1575 = !DILocation(line: 57, column: 31, scope: !1568)
!1576 = !DILocation(line: 58, column: 20, scope: !1555, atomGroup: 2, atomRank: 2)
!1577 = !DILocation(line: 59, column: 8, scope: !1561, atomGroup: 3, atomRank: 1)
!1578 = !DILocation(line: 60, column: 22, scope: !1560)
!1579 = !DILocation(line: 0, scope: !1560)
!1580 = !DILocation(line: 60, column: 18, scope: !1560, atomGroup: 4, atomRank: 2)
!1581 = !DILocation(line: 67, column: 27, scope: !1560)
!1582 = !DILocation(line: 61, column: 16, scope: !1564, atomGroup: 5, atomRank: 1)
!1583 = !DILocation(line: 62, column: 36, scope: !1563)
!1584 = !DILocation(line: 62, column: 13, scope: !1563)
!1585 = !DILocation(line: 64, column: 25, scope: !1563, atomGroup: 6, atomRank: 2)
!1586 = !DILocation(line: 0, scope: !1563)
!1587 = !DILocation(line: 65, column: 30, scope: !1563, atomGroup: 8, atomRank: 1)
!1588 = !DILocation(line: 65, column: 58, scope: !1563)
!1589 = !DILocation(line: 0, scope: !239, inlinedAt: !1590)
!1590 = distinct !DILocation(line: 67, column: 9, scope: !1560)
!1591 = !DILocation(line: 53, column: 25, scope: !239, inlinedAt: !1590)
!1592 = !DILocation(line: 53, column: 5, scope: !239, inlinedAt: !1590)
!1593 = !DILocation(line: 54, column: 5, scope: !239, inlinedAt: !1590)
!1594 = !DILocation(line: 68, column: 5, scope: !1560)
!1595 = !DILocation(line: 68, column: 16, scope: !1596)
!1596 = distinct !DILexicalBlock(scope: !1561, file: !96, line: 68, column: 16)
!1597 = !DILocation(line: 68, column: 16, scope: !1596, atomGroup: 11, atomRank: 2)
!1598 = !DILocation(line: 68, column: 16, scope: !1596, atomGroup: 11, atomRank: 1)
!1599 = !DILocation(line: 69, column: 31, scope: !1600)
!1600 = distinct !DILexicalBlock(scope: !1596, file: !96, line: 68, column: 42)
!1601 = !DILocation(line: 0, scope: !169, inlinedAt: !1602)
!1602 = distinct !DILocation(line: 69, column: 9, scope: !1600)
!1603 = !DILocation(line: 33, column: 25, scope: !169, inlinedAt: !1602)
!1604 = !DILocation(line: 33, column: 5, scope: !169, inlinedAt: !1602)
!1605 = !DILocation(line: 34, column: 23, scope: !169, inlinedAt: !1602, atomGroup: 1, atomRank: 2)
!1606 = !DILocation(line: 34, column: 18, scope: !169, inlinedAt: !1602, atomGroup: 1, atomRank: 1)
!1607 = !DILocation(line: 35, column: 16, scope: !169, inlinedAt: !1602, atomGroup: 2, atomRank: 1)
!1608 = !DILocation(line: 36, column: 5, scope: !169, inlinedAt: !1602)
!1609 = !DILocation(line: 70, column: 5, scope: !1600)
!1610 = !DILocation(line: 70, column: 16, scope: !1611)
!1611 = distinct !DILexicalBlock(scope: !1596, file: !96, line: 70, column: 16)
!1612 = !DILocation(line: 70, column: 16, scope: !1611, atomGroup: 12, atomRank: 2)
!1613 = !DILocation(line: 70, column: 37, scope: !1611, atomGroup: 12, atomRank: 1)
!1614 = !DILocation(line: 70, column: 40, scope: !1611)
!1615 = !DILocation(line: 70, column: 62, scope: !1611, atomGroup: 13, atomRank: 2)
!1616 = !DILocation(line: 70, column: 37, scope: !1611, atomGroup: 13, atomRank: 1)
!1617 = !DILocation(line: 71, column: 36, scope: !1618)
!1618 = distinct !DILexicalBlock(scope: !1611, file: !96, line: 70, column: 68)
!1619 = !DILocation(line: 71, column: 49, scope: !1618)
!1620 = !DILocation(line: 71, column: 46, scope: !1618)
!1621 = !DILocation(line: 0, scope: !183, inlinedAt: !1622)
!1622 = distinct !DILocation(line: 71, column: 9, scope: !1618)
!1623 = !DILocation(line: 0, scope: !131, inlinedAt: !1624)
!1624 = distinct !DILocation(line: 42, column: 10, scope: !183, inlinedAt: !1622)
!1625 = !DILocation(line: 10, column: 23, scope: !131, inlinedAt: !1624, atomGroup: 2, atomRank: 1)
!1626 = !DILocation(line: 10, column: 37, scope: !131, inlinedAt: !1624)
!1627 = !DILocation(line: 10, column: 12, scope: !131, inlinedAt: !1624)
!1628 = !DILocation(line: 10, column: 12, scope: !131, inlinedAt: !1624, atomGroup: 1, atomRank: 2)
!1629 = !DILocation(line: 43, column: 5, scope: !183, inlinedAt: !1622)
!1630 = !DILocation(line: 43, column: 10, scope: !183, inlinedAt: !1622, atomGroup: 3, atomRank: 1)
!1631 = distinct !DIAssignID()
!1632 = !DILocation(line: 44, column: 8, scope: !198, inlinedAt: !1622, atomGroup: 4, atomRank: 2)
!1633 = !DILocation(line: 44, column: 18, scope: !198, inlinedAt: !1622, atomGroup: 4, atomRank: 1)
!1634 = !DILocation(line: 0, scope: !197, inlinedAt: !1622)
!1635 = !DILocation(line: 46, column: 112, scope: !197, inlinedAt: !1622)
!1636 = !DILocation(line: 46, column: 127, scope: !197, inlinedAt: !1622)
!1637 = !DILocation(line: 46, column: 110, scope: !197, inlinedAt: !1622, atomGroup: 7, atomRank: 2)
!1638 = !DILocation(line: 47, column: 41, scope: !197, inlinedAt: !1622)
!1639 = !DILocation(line: 47, column: 9, scope: !197, inlinedAt: !1622)
!1640 = !DILocation(line: 48, column: 5, scope: !197, inlinedAt: !1622)
!1641 = !DILocation(line: 49, column: 26, scope: !183, inlinedAt: !1622)
!1642 = !DILocation(line: 49, column: 5, scope: !183, inlinedAt: !1622)
!1643 = !DILocation(line: 50, column: 5, scope: !183, inlinedAt: !1622)
!1644 = !DILocation(line: 51, column: 1, scope: !183, inlinedAt: !1622)
!1645 = !DILocation(line: 72, column: 5, scope: !1618)
!1646 = !DILocation(line: 73, column: 35, scope: !1647)
!1647 = distinct !DILexicalBlock(scope: !1611, file: !96, line: 72, column: 12)
!1648 = !DILocation(line: 73, column: 32, scope: !1647)
!1649 = !DILocation(line: 73, column: 56, scope: !1647)
!1650 = !DILocation(line: 73, column: 9, scope: !1647)
!1651 = !DILocation(line: 75, column: 1, scope: !1555, atomGroup: 14, atomRank: 1)
!1652 = !DISubprogram(name: "Snd_PlaySe", scope: !274, file: !274, line: 130, type: !1653, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1653 = !DISubroutineType(types: !1654)
!1654 = !{!28, !201, !28}
!1655 = !DISubprogram(name: "Rand_Range", scope: !274, file: !274, line: 98, type: !1656, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1656 = !DISubroutineType(types: !1657)
!1657 = !{!201, !201}
!1658 = !DISubprogram(name: "Voice_StopWithLip", scope: !24, file: !24, line: 34, type: !155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1659 = distinct !DISubprogram(name: "Bracket_CompanionTurn", scope: !96, file: !96, line: 270, type: !1660, scopeLine: 270, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1662, keyInstructions: true)
!1660 = !DISubroutineType(types: !1661)
!1661 = !{!29, !481}
!1662 = !{!1663, !1664, !1665, !1666}
!1663 = !DILocalVariable(name: "b", arg: 1, scope: !1659, file: !96, line: 270, type: !481)
!1664 = !DILocalVariable(name: "series", scope: !1659, file: !96, line: 271, type: !29)
!1665 = !DILocalVariable(name: "file", scope: !1659, file: !96, line: 271, type: !29)
!1666 = !DILocalVariable(name: "old", scope: !1667, file: !96, line: 277, type: !29)
!1667 = distinct !DILexicalBlock(scope: !1668, file: !96, line: 276, column: 39)
!1668 = distinct !DILexicalBlock(scope: !1669, file: !96, line: 276, column: 14)
!1669 = distinct !DILexicalBlock(scope: !1659, file: !96, line: 273, column: 8)
!1670 = !DILocation(line: 0, scope: !1659)
!1671 = !DILocation(line: 271, column: 16, scope: !1659, atomGroup: 1, atomRank: 2)
!1672 = !DILocation(line: 272, column: 8, scope: !1673)
!1673 = distinct !DILexicalBlock(scope: !1659, file: !96, line: 272, column: 8)
!1674 = !DILocation(line: 272, column: 28, scope: !1673)
!1675 = !DILocation(line: 272, column: 23, scope: !1673, atomGroup: 2, atomRank: 2)
!1676 = !DILocation(line: 272, column: 23, scope: !1673, atomGroup: 2, atomRank: 1)
!1677 = !DILocation(line: 273, column: 14, scope: !1669, atomGroup: 4, atomRank: 2)
!1678 = !DILocation(line: 273, column: 14, scope: !1669, atomGroup: 4, atomRank: 1)
!1679 = !DILocation(line: 274, column: 14, scope: !1680)
!1680 = distinct !DILexicalBlock(scope: !1669, file: !96, line: 273, column: 18)
!1681 = !DILocation(line: 274, column: 14, scope: !1680, atomGroup: 5, atomRank: 2)
!1682 = !DILocation(line: 275, column: 26, scope: !1680)
!1683 = !DILocation(line: 275, column: 9, scope: !1680)
!1684 = !DILocation(line: 275, column: 41, scope: !1680)
!1685 = !DILocation(line: 276, column: 5, scope: !1680)
!1686 = !DILocation(line: 276, column: 14, scope: !1668)
!1687 = !DILocation(line: 276, column: 14, scope: !1668, atomGroup: 6, atomRank: 2)
!1688 = !DILocation(line: 276, column: 14, scope: !1668, atomGroup: 6, atomRank: 1)
!1689 = !DILocation(line: 277, column: 17, scope: !1667, atomGroup: 7, atomRank: 2)
!1690 = !DILocation(line: 0, scope: !1667)
!1691 = !DILocation(line: 278, column: 14, scope: !1667, atomGroup: 9, atomRank: 2)
!1692 = !DILocation(line: 278, column: 14, scope: !1667, atomGroup: 9, atomRank: 1)
!1693 = !DILocation(line: 278, column: 22, scope: !1667)
!1694 = !DILocation(line: 278, column: 27, scope: !1667)
!1695 = !DILocation(line: 279, column: 26, scope: !1667)
!1696 = !DILocation(line: 279, column: 9, scope: !1667)
!1697 = !DILocation(line: 280, column: 31, scope: !1667)
!1698 = !DILocation(line: 280, column: 36, scope: !1667)
!1699 = !DILocation(line: 280, column: 28, scope: !1667)
!1700 = !DILocation(line: 280, column: 23, scope: !1667)
!1701 = !DILocation(line: 280, column: 23, scope: !1667, atomGroup: 11, atomRank: 1)
!1702 = !DILocation(line: 280, column: 23, scope: !1667, atomGroup: 10, atomRank: 2)
!1703 = !DILocation(line: 280, column: 22, scope: !1667, atomGroup: 10, atomRank: 1)
!1704 = !DILocation(line: 280, column: 50, scope: !1667)
!1705 = !DILocation(line: 282, column: 24, scope: !1659, atomGroup: 13, atomRank: 2)
!1706 = !DILocation(line: 282, column: 20, scope: !1659, atomGroup: 13, atomRank: 1)
!1707 = !DILocation(line: 282, column: 41, scope: !1659, atomGroup: 14, atomRank: 1)
!1708 = !DILocation(line: 283, column: 5, scope: !1659, atomGroup: 15, atomRank: 1)
!1709 = !DILocation(line: 284, column: 1, scope: !1659, atomGroup: 16, atomRank: 1)
!1710 = !DISubprogram(name: "Flash_GotoLabel", scope: !274, file: !274, line: 104, type: !1711, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1711 = !DISubroutineType(types: !1712)
!1712 = !{null, !1713, !232, !28}
!1713 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !273, size: 64)
!1714 = !DISubprogram(name: "Flash_Play", scope: !274, file: !274, line: 103, type: !1715, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1715 = !DISubroutineType(types: !1716)
!1716 = !{null, !1713, !28}
!1717 = !DISubprogram(name: "Port_TagTourActive", scope: !96, file: !96, line: 15, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1718 = !DISubprogram(name: "Port_Rand", scope: !24, file: !24, line: 33, type: !1719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1719 = !DISubroutineType(types: !1720)
!1720 = !{!28}
!1721 = !DISubprogram(name: "Grand_Count", scope: !1722, file: !1722, line: 13, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1722 = !DIFile(filename: "port/include/grand_individual.h", directory: "/tmp/bt3-pc-scratch-v1/reportes-pc")
!1723 = !DISubprogram(name: "Grand_Advance", scope: !1722, file: !1722, line: 20, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1724 = !DISubprogram(name: "Port_TagTourConfig", scope: !96, file: !96, line: 16, type: !133, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1725 = !DISubprogram(name: "Grand_Round", scope: !1722, file: !1722, line: 15, type: !471, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1726 = !DISubprogram(name: "MsgWin_Open", scope: !274, file: !274, line: 119, type: !155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1727 = !DISubprogram(name: "MsgWin_Close", scope: !274, file: !274, line: 120, type: !155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1728 = !DISubprogram(name: "Bracket_GivePrizes", scope: !24, file: !24, line: 268, type: !479, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1729 = !DISubprogram(name: "GetWin_Setup", scope: !24, file: !24, line: 44, type: !1730, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1730 = !DISubroutineType(types: !1731)
!1731 = !{null, !28, !28}
!1732 = !DISubprogram(name: "GetWin_Next", scope: !24, file: !24, line: 42, type: !155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1733 = !DISubprogram(name: "GetWin_Open", scope: !24, file: !24, line: 40, type: !155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1734 = !DISubprogram(name: "GetWin_IsAnimating", scope: !24, file: !24, line: 43, type: !1719, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1735 = !DISubprogram(name: "GetWin_Close", scope: !24, file: !24, line: 41, type: !155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1736 = !DISubprogram(name: "McFlow_Start", scope: !274, file: !274, line: 152, type: !1737, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1737 = !DISubroutineType(types: !1738)
!1738 = !{null, !28}
!1739 = !DISubprogram(name: "Voice_FadeOutStep", scope: !274, file: !274, line: 128, type: !1737, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1740 = !DISubprogram(name: "Port_Dbg3", scope: !96, file: !96, line: 17, type: !1741, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1741 = !DISubroutineType(types: !1742)
!1742 = !{null, !237, !29, !29, !29, !29}
!1743 = !DISubprogram(name: "Voice_PlayWithSubtitle", scope: !274, file: !274, line: 127, type: !1744, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1744 = !DISubroutineType(types: !1745)
!1745 = !{null, !251, !28, !28}
