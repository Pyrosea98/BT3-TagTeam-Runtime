; ModuleID = '/src/src/battle/btl_replay.c'
source_filename = "/src/src/battle/btl_replay.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.BtlReplayTrack = type { [9000 x [2 x i8]], [9000 x i32], i32, i32 }

@gBtlChars = external local_unnamed_addr global i32, align 4
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@gBtlReplayHudMode = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlReplay_Rewind(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !15 {
    #dbg_value(ptr %0, !28, !DIExpression(), !48)
  %2 = tail call ptr @BattleReplay_GetData() #4, !dbg !49
  %3 = load i32, ptr %0, align 4, !dbg !50
  %4 = sext i32 %3 to i64, !dbg !49
  %5 = getelementptr inbounds %struct.BtlReplayTrack, ptr %2, i64 %4, !dbg !51
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !52
    #dbg_value(ptr addrspace(271) %6, !29, !DIExpression(), !48)
  %7 = icmp sgt i32 %3, 1, !dbg !53
  br i1 %7, label %14, label %8, !dbg !55

8:                                                ; preds = %1
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 54004, !dbg !56
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !57
  %10 = tail call i32 @BattleReplay_IsActive() #4, !dbg !58
  %11 = icmp eq i32 %10, 0, !dbg !60
  br i1 %11, label %12, label %14, !dbg !61

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 54000, !dbg !62
  store i32 0, ptr addrspace(271) %13, align 4, !dbg !64
  br label %14, !dbg !65

14:                                               ; preds = %8, %12, %1
  ret void, !dbg !66
}

; Function Attrs: noimplicitfloat
declare !dbg !67 dso_local ptr @BattleReplay_GetData() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !78 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlReplay_Record(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !81 {
    #dbg_value(ptr %0, !86, !DIExpression(), !93)
    #dbg_value(i32 %1, !87, !DIExpression(), !93)
    #dbg_value(i32 %2, !88, !DIExpression(), !93)
    #dbg_value(ptr %3, !89, !DIExpression(), !93)
  %5 = tail call ptr @BattleReplay_GetData() #4, !dbg !94
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !95
    #dbg_value(ptr addrspace(271) %6, !90, !DIExpression(), !93)
  %7 = load i32, ptr %0, align 4, !dbg !96
  %8 = getelementptr inbounds %struct.BtlReplayTrack, ptr addrspace(271) %6, i32 %7, !dbg !97
    #dbg_value(ptr addrspace(271) %8, !92, !DIExpression(), !93)
  %9 = icmp sgt i32 %7, 1, !dbg !98
  br i1 %9, label %31, label %10, !dbg !100

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 54000, !dbg !101
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !101
  %13 = icmp sgt i32 %12, 8999, !dbg !103
  br i1 %13, label %14, label %18, !dbg !104

14:                                               ; preds = %10
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 108016, !dbg !105
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !107
  %17 = or i32 %16, 1, !dbg !108
  store i32 %17, ptr addrspace(271) %15, align 4, !dbg !109
  br label %31, !dbg !110

18:                                               ; preds = %10
  %19 = load i8, ptr %3, align 1, !dbg !111
  %20 = getelementptr inbounds [2 x i8], ptr addrspace(271) %8, i32 %12, !dbg !112
  store i8 %19, ptr addrspace(271) %20, align 2, !dbg !113
  %21 = getelementptr inbounds nuw i8, ptr %3, i64 1, !dbg !114
  %22 = load i8, ptr %21, align 1, !dbg !115
  %23 = load i32, ptr addrspace(271) %11, align 4, !dbg !116
  %24 = getelementptr inbounds [2 x i8], ptr addrspace(271) %8, i32 %23, !dbg !117
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 1, !dbg !117
  store i8 %22, ptr addrspace(271) %25, align 1, !dbg !118
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 18000, !dbg !119
  %27 = load i32, ptr addrspace(271) %11, align 4, !dbg !120
  %28 = getelementptr inbounds i32, ptr addrspace(271) %26, i32 %27, !dbg !121
  store i32 %1, ptr addrspace(271) %28, align 4, !dbg !122
  %29 = load i32, ptr addrspace(271) %11, align 4, !dbg !123
  %30 = add nsw i32 %29, 1, !dbg !124
  store i32 %30, ptr addrspace(271) %11, align 4, !dbg !125
  br label %31, !dbg !126

31:                                               ; preds = %4, %18, %14
  ret void, !dbg !127
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlReplay_Play(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) initializes((0, 4)) %1, ptr noundef writeonly captures(none) initializes((0, 2)) %2) local_unnamed_addr #0 !dbg !128 {
    #dbg_value(ptr %0, !133, !DIExpression(), !138)
    #dbg_value(ptr %1, !134, !DIExpression(), !138)
    #dbg_value(ptr %2, !135, !DIExpression(), !138)
  %4 = tail call ptr @BattleReplay_GetData() #4, !dbg !139
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !140
    #dbg_value(ptr addrspace(271) %5, !136, !DIExpression(), !138)
  %6 = load i32, ptr %0, align 4, !dbg !141
  %7 = getelementptr inbounds %struct.BtlReplayTrack, ptr addrspace(271) %5, i32 %6, !dbg !142
    #dbg_value(ptr addrspace(271) %7, !137, !DIExpression(), !138)
  %8 = icmp sgt i32 %6, 1, !dbg !143
  br i1 %8, label %9, label %11, !dbg !145

9:                                                ; preds = %3
  store i32 0, ptr %1, align 4, !dbg !146
  store i8 127, ptr %2, align 1, !dbg !148
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 1, !dbg !149
  store i8 127, ptr %10, align 1, !dbg !150
  br label %36, !dbg !151

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 54004, !dbg !152
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !152
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 54000, !dbg !154
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !154
  %16 = icmp slt i32 %13, %15, !dbg !155
  br i1 %16, label %22, label %17, !dbg !156

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 108016, !dbg !157
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !159
  %20 = or i32 %19, 1, !dbg !160
  store i32 %20, ptr addrspace(271) %18, align 4, !dbg !161
  store i32 0, ptr %1, align 4, !dbg !162
  store i8 127, ptr %2, align 1, !dbg !163
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 1, !dbg !164
  store i8 127, ptr %21, align 1, !dbg !165
  br label %36, !dbg !166

22:                                               ; preds = %11
  %23 = getelementptr inbounds [2 x i8], ptr addrspace(271) %7, i32 %13, !dbg !167
  %24 = load i8, ptr addrspace(271) %23, align 2, !dbg !168
  store i8 %24, ptr %2, align 1, !dbg !169
  %25 = load i32, ptr addrspace(271) %12, align 4, !dbg !170
  %26 = getelementptr inbounds [2 x i8], ptr addrspace(271) %7, i32 %25, !dbg !171
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %26, i32 1, !dbg !171
  %28 = load i8, ptr addrspace(271) %27, align 1, !dbg !172
  %29 = getelementptr inbounds nuw i8, ptr %2, i64 1, !dbg !173
  store i8 %28, ptr %29, align 1, !dbg !174
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 18000, !dbg !175
  %31 = load i32, ptr addrspace(271) %12, align 4, !dbg !176
  %32 = getelementptr inbounds i32, ptr addrspace(271) %30, i32 %31, !dbg !177
  %33 = load i32, ptr addrspace(271) %32, align 4, !dbg !178
  store i32 %33, ptr %1, align 4, !dbg !179
  %34 = load i32, ptr addrspace(271) %12, align 4, !dbg !180
  %35 = add nsw i32 %34, 1, !dbg !181
  store i32 %35, ptr addrspace(271) %12, align 4, !dbg !182
  br label %36, !dbg !183

36:                                               ; preds = %22, %17, %9
  ret void, !dbg !184
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @BtlReplay_ResetViewer() local_unnamed_addr #2 !dbg !185 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !188
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !190
  br i1 %2, label %5, label %3, !dbg !191

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 304, !dbg !192
  store i64 0, ptr addrspace(271) %4, align 4, !dbg !194
  br label %5, !dbg !195

5:                                                ; preds = %3, %0
  ret void, !dbg !196
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlReplay_UpdateViewer() local_unnamed_addr #0 !dbg !197 {
    #dbg_value(ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), !199, !DIExpression(), !268)
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !269
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !271
  br i1 %2, label %91, label %3, !dbg !272

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 304, !dbg !273
    #dbg_value(ptr addrspace(271) %4, !261, !DIExpression(), !268)
  %5 = tail call i32 @BattleReplay_IsActive() #4, !dbg !274
  %6 = icmp eq i32 %5, 0, !dbg !276
  br i1 %6, label %91, label %7, !dbg !277

7:                                                ; preds = %3
  %8 = tail call ptr @BattleReplay_GetData() #4, !dbg !278
  %9 = getelementptr inbounds nuw i8, ptr %8, i64 108016, !dbg !280
  %10 = load i32, ptr %9, align 4, !dbg !280
  %11 = and i32 %10, 1, !dbg !281
  %12 = icmp eq i32 %11, 0, !dbg !282
  br i1 %12, label %13, label %91, !dbg !283

13:                                               ; preds = %7
  %14 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 396), align 4, !dbg !284
  %15 = and i32 %14, 8, !dbg !286
  %16 = icmp eq i32 %15, 0, !dbg !287
  br i1 %16, label %21, label %17, !dbg !288

17:                                               ; preds = %13
  %18 = load i32, ptr addrspace(271) %4, align 4, !dbg !289
  %19 = add nsw i32 %18, -1, !dbg !291
  store i32 %19, ptr addrspace(271) %4, align 4, !dbg !292
  %20 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 396), align 4, !dbg !293
  br label %21, !dbg !295

21:                                               ; preds = %17, %13
  %22 = phi i32 [ %20, %17 ], [ %14, %13 ], !dbg !293
  %23 = and i32 %22, 4, !dbg !296
  %24 = icmp eq i32 %23, 0, !dbg !297
  %25 = load i32, ptr addrspace(271) %4, align 4, !dbg !268
  br i1 %24, label %28, label %26, !dbg !298

26:                                               ; preds = %21
  %27 = add nsw i32 %25, 1, !dbg !299
  store i32 %27, ptr addrspace(271) %4, align 4, !dbg !301
  br label %28, !dbg !302

28:                                               ; preds = %21, %26
  %29 = phi i32 [ %27, %26 ], [ %25, %21 ], !dbg !303
  %30 = icmp slt i32 %29, 0, !dbg !305
  br i1 %30, label %33, label %31, !dbg !306

31:                                               ; preds = %28
  %32 = icmp samesign ugt i32 %29, 1, !dbg !307
  br i1 %32, label %33, label %35, !dbg !309

33:                                               ; preds = %31, %28
  %34 = phi i32 [ 1, %28 ], [ 0, %31 ]
  store i32 %34, ptr addrspace(271) %4, align 4, !dbg !268
  br label %35, !dbg !310

35:                                               ; preds = %33, %31
  %36 = tail call ptr @Battle_GetWork() #4, !dbg !310
  %37 = getelementptr inbounds nuw i8, ptr %36, i64 6640, !dbg !312
  %38 = load i64, ptr %37, align 8, !dbg !312
  %39 = and i64 %38, 256, !dbg !313
  %40 = icmp eq i64 %39, 0, !dbg !314
  br i1 %40, label %41, label %66, !dbg !315

41:                                               ; preds = %35
  %42 = tail call i32 @BtlMenu_IsActive() #4, !dbg !316
  %43 = icmp eq i32 %42, 0, !dbg !317
  br i1 %43, label %44, label %66, !dbg !318

44:                                               ; preds = %41
  %45 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 396), align 4, !dbg !319
  %46 = and i32 %45, 8, !dbg !322
  %47 = icmp eq i32 %46, 0, !dbg !323
  br i1 %47, label %51, label %48, !dbg !324

48:                                               ; preds = %44
  %49 = load i32, ptr @gBtlReplayHudMode, align 4, !dbg !325
  %50 = add nsw i32 %49, -1, !dbg !327
  store i32 %50, ptr @gBtlReplayHudMode, align 4, !dbg !328
  br label %51, !dbg !329

51:                                               ; preds = %48, %44
  %52 = and i32 %45, 4, !dbg !330
  %53 = icmp eq i32 %52, 0, !dbg !332
  %54 = load i32, ptr @gBtlReplayHudMode, align 4, !dbg !333
  br i1 %53, label %57, label %55, !dbg !334

55:                                               ; preds = %51
  %56 = add nsw i32 %54, 1, !dbg !335
  store i32 %56, ptr @gBtlReplayHudMode, align 4, !dbg !337
  br label %57, !dbg !338

57:                                               ; preds = %51, %55
  %58 = phi i32 [ %56, %55 ], [ %54, %51 ], !dbg !339
  %59 = icmp sgt i32 %58, 2, !dbg !341
  br i1 %59, label %62, label %60, !dbg !342

60:                                               ; preds = %57
  %61 = icmp slt i32 %58, 0, !dbg !343
  br i1 %61, label %62, label %64, !dbg !345

62:                                               ; preds = %60, %57
  %63 = phi i32 [ 0, %57 ], [ 2, %60 ]
  store i32 %63, ptr @gBtlReplayHudMode, align 4, !dbg !333
  br label %64, !dbg !346

64:                                               ; preds = %62, %60
  %65 = phi i32 [ %58, %60 ], [ %63, %62 ], !dbg !347
  tail call void @Hud_SetReplayMode(i32 noundef %65) #4, !dbg !346
  br label %66, !dbg !348

66:                                               ; preds = %35, %41, %64
  store i32 0, ptr addrspace(271) %4, align 4, !dbg !349
  %67 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 396), align 4, !dbg !350
  %68 = and i32 %67, 1, !dbg !352
  %69 = icmp eq i32 %68, 0, !dbg !353
  br i1 %69, label %75, label %70, !dbg !354

70:                                               ; preds = %66
  %71 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 308, !dbg !355
  %72 = load i32, ptr addrspace(271) %71, align 4, !dbg !357
  %73 = add nsw i32 %72, -1, !dbg !358
  store i32 %73, ptr addrspace(271) %71, align 4, !dbg !359
  %74 = load i32, ptr addrspace(271) getelementptr inbounds nuw (i8, ptr addrspace(271) addrspacecast (ptr @gPad to ptr addrspace(271)), i32 396), align 4, !dbg !360
  br label %75, !dbg !362

75:                                               ; preds = %70, %66
  %76 = phi i32 [ %74, %70 ], [ %67, %66 ], !dbg !360
  %77 = and i32 %76, 2, !dbg !363
  %78 = icmp eq i32 %77, 0, !dbg !364
  br i1 %78, label %83, label %79, !dbg !365

79:                                               ; preds = %75
  %80 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 308, !dbg !366
  %81 = load i32, ptr addrspace(271) %80, align 4, !dbg !368
  %82 = add nsw i32 %81, 1, !dbg !369
  store i32 %82, ptr addrspace(271) %80, align 4, !dbg !370
  br label %83, !dbg !371

83:                                               ; preds = %75, %79
  %84 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 308, !dbg !372
  %85 = load i32, ptr addrspace(271) %84, align 4, !dbg !372
  %86 = icmp slt i32 %85, 0, !dbg !376
  br i1 %86, label %89, label %87, !dbg !377

87:                                               ; preds = %83
  %88 = icmp samesign ugt i32 %85, 1, !dbg !378
  br i1 %88, label %89, label %91, !dbg !380

89:                                               ; preds = %87, %83
  %90 = phi i32 [ 1, %83 ], [ 0, %87 ]
  store i32 %90, ptr addrspace(271) %84, align 4, !dbg !381
  br label %91, !dbg !382

91:                                               ; preds = %89, %87, %7, %3, %0
  ret void, !dbg !382
}

; Function Attrs: noimplicitfloat
declare !dbg !383 dso_local ptr @Battle_GetWork() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !540 dso_local i32 @BtlMenu_IsActive() local_unnamed_addr #1

; Function Attrs: noimplicitfloat
declare !dbg !541 dso_local void @Hud_SetReplayMode(i32 noundef) local_unnamed_addr #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlReplay_GetViewSide() local_unnamed_addr #3 !dbg !544 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !547
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !549
  br i1 %2, label %10, label %3, !dbg !550

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 304, !dbg !551
    #dbg_value(ptr addrspace(271) %4, !546, !DIExpression(), !552)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !553
  %6 = icmp eq i32 %5, 0, !dbg !555
  br i1 %6, label %7, label %10, !dbg !556

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 308, !dbg !557
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !559
  br label %10, !dbg !560

10:                                               ; preds = %3, %0, %7
  %11 = phi i32 [ 0, %0 ], [ %9, %7 ], [ 0, %3 ], !dbg !552
  ret i32 %11, !dbg !561
}

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!7, !8, !9, !10, !11, !12, !13}
!llvm.ident = !{!14}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_replay.c", directory: "/src")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !5, line: 20, baseType: !6)
!5 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!6 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!7 = !{i32 7, !"Dwarf Version", i32 4}
!8 = !{i32 2, !"Debug Info Version", i32 3}
!9 = !{i32 1, !"wchar_size", i32 2}
!10 = !{i32 8, !"PIC Level", i32 2}
!11 = !{i32 7, !"uwtable", i32 2}
!12 = !{i32 1, !"MaxTLSAlign", i32 65536}
!13 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!14 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!15 = distinct !DISubprogram(name: "BtlReplay_Rewind", scope: !16, file: !16, line: 28, type: !17, scopeLine: 28, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !27, keyInstructions: true)
!16 = !DIFile(filename: "src/battle/btl_replay.c", directory: "/src")
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlReplayChr", file: !21, line: 54, baseType: !22)
!21 = !DIFile(filename: "include/battle/btl_replay.h", directory: "/src")
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlReplayChr", file: !21, line: 52, size: 32, elements: !23)
!23 = !{!24}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !22, file: !21, line: 53, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !5, line: 17, baseType: !26)
!26 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!27 = !{!28, !29}
!28 = !DILocalVariable(name: "chr", arg: 1, scope: !15, file: !16, line: 28, type: !19)
!29 = !DILocalVariable(name: "trk", scope: !15, file: !16, line: 29, type: !30)
!30 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 32)
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlReplayTrack", file: !21, line: 31, baseType: !32)
!32 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlReplayTrack", file: !21, line: 26, size: 432064, elements: !33)
!33 = !{!34, !41, !46, !47}
!34 = !DIDerivedType(tag: DW_TAG_member, name: "stick", scope: !32, file: !21, line: 27, baseType: !35, size: 144000)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 144000, elements: !38)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !5, line: 14, baseType: !37)
!37 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!38 = !{!39, !40}
!39 = !DISubrange(count: 9000)
!40 = !DISubrange(count: 2)
!41 = !DIDerivedType(tag: DW_TAG_member, name: "buttons", scope: !32, file: !21, line: 28, baseType: !42, size: 288000, offset: 144000)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !43, size: 288000, elements: !45)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !5, line: 18, baseType: !44)
!44 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!45 = !{!39}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !32, file: !21, line: 29, baseType: !25, size: 32, offset: 432000)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !32, file: !21, line: 30, baseType: !25, size: 32, offset: 432032)
!48 = !DILocation(line: 0, scope: !15)
!49 = !DILocation(line: 29, column: 44, scope: !15)
!50 = !DILocation(line: 29, column: 79, scope: !15)
!51 = !DILocation(line: 29, column: 44, scope: !15, atomGroup: 1, atomRank: 3)
!52 = !DILocation(line: 29, column: 43, scope: !15, atomGroup: 1, atomRank: 2)
!53 = !DILocation(line: 32, column: 21, scope: !54, atomGroup: 2, atomRank: 2)
!54 = distinct !DILexicalBlock(scope: !15, file: !16, line: 32, column: 9)
!55 = !DILocation(line: 32, column: 21, scope: !54, atomGroup: 2, atomRank: 1)
!56 = !DILocation(line: 36, column: 10, scope: !15)
!57 = !DILocation(line: 36, column: 14, scope: !15, atomGroup: 4, atomRank: 1)
!58 = !DILocation(line: 37, column: 10, scope: !59)
!59 = distinct !DILexicalBlock(scope: !15, file: !16, line: 37, column: 9)
!60 = !DILocation(line: 37, column: 10, scope: !59, atomGroup: 5, atomRank: 2)
!61 = !DILocation(line: 37, column: 9, scope: !59, atomGroup: 5, atomRank: 1)
!62 = !DILocation(line: 38, column: 14, scope: !63)
!63 = distinct !DILexicalBlock(scope: !59, file: !16, line: 37, column: 35)
!64 = !DILocation(line: 38, column: 20, scope: !63, atomGroup: 6, atomRank: 1)
!65 = !DILocation(line: 39, column: 5, scope: !63)
!66 = !DILocation(line: 40, column: 1, scope: !15, atomGroup: 7, atomRank: 1)
!67 = !DISubprogram(name: "BattleReplay_GetData", scope: !16, file: !16, line: 19, type: !68, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!68 = !DISubroutineType(types: !69)
!69 = !{!70}
!70 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 64)
!71 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlReplayTracks", file: !21, line: 37, baseType: !72)
!72 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlReplayTracks", file: !21, line: 34, size: 864160, elements: !73)
!73 = !{!74, !77}
!74 = !DIDerivedType(tag: DW_TAG_member, name: "track", scope: !72, file: !21, line: 35, baseType: !75, size: 864128)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !31, size: 864128, elements: !76)
!76 = !{!40}
!77 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !72, file: !21, line: 36, baseType: !25, size: 32, offset: 864128)
!78 = !DISubprogram(name: "BattleReplay_IsActive", scope: !16, file: !16, line: 20, type: !79, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!79 = !DISubroutineType(types: !80)
!80 = !{!25}
!81 = distinct !DISubprogram(name: "BtlReplay_Record", scope: !16, file: !16, line: 43, type: !82, scopeLine: 43, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !85, keyInstructions: true)
!82 = !DISubroutineType(types: !83)
!83 = !{null, !19, !43, !43, !84}
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64)
!85 = !{!86, !87, !88, !89, !90, !92}
!86 = !DILocalVariable(name: "chr", arg: 1, scope: !81, file: !16, line: 43, type: !19)
!87 = !DILocalVariable(name: "buttons", arg: 2, scope: !81, file: !16, line: 43, type: !43)
!88 = !DILocalVariable(name: "commands", arg: 3, scope: !81, file: !16, line: 43, type: !43)
!89 = !DILocalVariable(name: "stick", arg: 4, scope: !81, file: !16, line: 43, type: !84)
!90 = !DILocalVariable(name: "data", scope: !81, file: !16, line: 44, type: !91)
!91 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !71, size: 32)
!92 = !DILocalVariable(name: "trk", scope: !81, file: !16, line: 45, type: !30)
!93 = !DILocation(line: 0, scope: !81)
!94 = !DILocation(line: 44, column: 45, scope: !81, atomGroup: 1, atomRank: 3)
!95 = !DILocation(line: 44, column: 45, scope: !81, atomGroup: 1, atomRank: 2)
!96 = !DILocation(line: 45, column: 61, scope: !81)
!97 = !DILocation(line: 45, column: 44, scope: !81, atomGroup: 2, atomRank: 2)
!98 = !DILocation(line: 48, column: 21, scope: !99, atomGroup: 3, atomRank: 2)
!99 = distinct !DILexicalBlock(scope: !81, file: !16, line: 48, column: 9)
!100 = !DILocation(line: 48, column: 21, scope: !99, atomGroup: 3, atomRank: 1)
!101 = !DILocation(line: 52, column: 14, scope: !102)
!102 = distinct !DILexicalBlock(scope: !81, file: !16, line: 52, column: 9)
!103 = !DILocation(line: 52, column: 20, scope: !102, atomGroup: 5, atomRank: 2)
!104 = !DILocation(line: 52, column: 20, scope: !102, atomGroup: 5, atomRank: 1)
!105 = !DILocation(line: 53, column: 15, scope: !106)
!106 = distinct !DILexicalBlock(scope: !102, file: !16, line: 52, column: 29)
!107 = !DILocation(line: 53, column: 21, scope: !106)
!108 = !DILocation(line: 53, column: 21, scope: !106, atomGroup: 6, atomRank: 2)
!109 = !DILocation(line: 53, column: 21, scope: !106, atomGroup: 6, atomRank: 1)
!110 = !DILocation(line: 54, column: 9, scope: !106, atomGroup: 7, atomRank: 1)
!111 = !DILocation(line: 56, column: 33, scope: !81, atomGroup: 8, atomRank: 2)
!112 = !DILocation(line: 56, column: 5, scope: !81)
!113 = !DILocation(line: 56, column: 31, scope: !81, atomGroup: 8, atomRank: 1)
!114 = !DILocation(line: 57, column: 33, scope: !81)
!115 = !DILocation(line: 57, column: 33, scope: !81, atomGroup: 9, atomRank: 2)
!116 = !DILocation(line: 57, column: 21, scope: !81)
!117 = !DILocation(line: 57, column: 5, scope: !81)
!118 = !DILocation(line: 57, column: 31, scope: !81, atomGroup: 9, atomRank: 1)
!119 = !DILocation(line: 58, column: 10, scope: !81)
!120 = !DILocation(line: 58, column: 23, scope: !81)
!121 = !DILocation(line: 58, column: 5, scope: !81)
!122 = !DILocation(line: 58, column: 30, scope: !81, atomGroup: 10, atomRank: 1)
!123 = !DILocation(line: 59, column: 15, scope: !81)
!124 = !DILocation(line: 59, column: 15, scope: !81, atomGroup: 11, atomRank: 2)
!125 = !DILocation(line: 59, column: 15, scope: !81, atomGroup: 11, atomRank: 1)
!126 = !DILocation(line: 60, column: 1, scope: !81)
!127 = !DILocation(line: 60, column: 1, scope: !81, atomGroup: 12, atomRank: 1)
!128 = distinct !DISubprogram(name: "BtlReplay_Play", scope: !16, file: !16, line: 63, type: !129, scopeLine: 63, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !132, keyInstructions: true)
!129 = !DISubroutineType(types: !130)
!130 = !{null, !19, !131, !84}
!131 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64)
!132 = !{!133, !134, !135, !136, !137}
!133 = !DILocalVariable(name: "chr", arg: 1, scope: !128, file: !16, line: 63, type: !19)
!134 = !DILocalVariable(name: "buttons", arg: 2, scope: !128, file: !16, line: 63, type: !131)
!135 = !DILocalVariable(name: "stick", arg: 3, scope: !128, file: !16, line: 63, type: !84)
!136 = !DILocalVariable(name: "data", scope: !128, file: !16, line: 64, type: !91)
!137 = !DILocalVariable(name: "trk", scope: !128, file: !16, line: 65, type: !30)
!138 = !DILocation(line: 0, scope: !128)
!139 = !DILocation(line: 64, column: 45, scope: !128, atomGroup: 1, atomRank: 3)
!140 = !DILocation(line: 64, column: 45, scope: !128, atomGroup: 1, atomRank: 2)
!141 = !DILocation(line: 65, column: 61, scope: !128)
!142 = !DILocation(line: 65, column: 44, scope: !128, atomGroup: 2, atomRank: 2)
!143 = !DILocation(line: 68, column: 21, scope: !144, atomGroup: 3, atomRank: 2)
!144 = distinct !DILexicalBlock(scope: !128, file: !16, line: 68, column: 9)
!145 = !DILocation(line: 68, column: 21, scope: !144, atomGroup: 3, atomRank: 1)
!146 = !DILocation(line: 69, column: 18, scope: !147, atomGroup: 4, atomRank: 1)
!147 = distinct !DILexicalBlock(scope: !144, file: !16, line: 68, column: 27)
!148 = !DILocation(line: 70, column: 29, scope: !147, atomGroup: 6, atomRank: 1)
!149 = !DILocation(line: 70, column: 9, scope: !147)
!150 = !DILocation(line: 70, column: 18, scope: !147, atomGroup: 5, atomRank: 1)
!151 = !DILocation(line: 71, column: 9, scope: !147, atomGroup: 7, atomRank: 1)
!152 = !DILocation(line: 74, column: 14, scope: !153)
!153 = distinct !DILexicalBlock(scope: !128, file: !16, line: 74, column: 9)
!154 = !DILocation(line: 74, column: 26, scope: !153)
!155 = !DILocation(line: 74, column: 18, scope: !153, atomGroup: 8, atomRank: 2)
!156 = !DILocation(line: 74, column: 18, scope: !153, atomGroup: 8, atomRank: 1)
!157 = !DILocation(line: 75, column: 15, scope: !158)
!158 = distinct !DILexicalBlock(scope: !153, file: !16, line: 74, column: 33)
!159 = !DILocation(line: 75, column: 21, scope: !158)
!160 = !DILocation(line: 75, column: 21, scope: !158, atomGroup: 9, atomRank: 2)
!161 = !DILocation(line: 75, column: 21, scope: !158, atomGroup: 9, atomRank: 1)
!162 = !DILocation(line: 76, column: 18, scope: !158, atomGroup: 10, atomRank: 1)
!163 = !DILocation(line: 77, column: 29, scope: !158, atomGroup: 12, atomRank: 1)
!164 = !DILocation(line: 77, column: 9, scope: !158)
!165 = !DILocation(line: 77, column: 18, scope: !158, atomGroup: 11, atomRank: 1)
!166 = !DILocation(line: 78, column: 9, scope: !158, atomGroup: 13, atomRank: 1)
!167 = !DILocation(line: 80, column: 16, scope: !128)
!168 = !DILocation(line: 80, column: 16, scope: !128, atomGroup: 14, atomRank: 2)
!169 = !DILocation(line: 80, column: 14, scope: !128, atomGroup: 14, atomRank: 1)
!170 = !DILocation(line: 81, column: 32, scope: !128)
!171 = !DILocation(line: 81, column: 16, scope: !128)
!172 = !DILocation(line: 81, column: 16, scope: !128, atomGroup: 15, atomRank: 2)
!173 = !DILocation(line: 81, column: 5, scope: !128)
!174 = !DILocation(line: 81, column: 14, scope: !128, atomGroup: 15, atomRank: 1)
!175 = !DILocation(line: 82, column: 21, scope: !128)
!176 = !DILocation(line: 82, column: 34, scope: !128)
!177 = !DILocation(line: 82, column: 16, scope: !128)
!178 = !DILocation(line: 82, column: 16, scope: !128, atomGroup: 16, atomRank: 2)
!179 = !DILocation(line: 82, column: 14, scope: !128, atomGroup: 16, atomRank: 1)
!180 = !DILocation(line: 83, column: 13, scope: !128)
!181 = !DILocation(line: 83, column: 13, scope: !128, atomGroup: 17, atomRank: 2)
!182 = !DILocation(line: 83, column: 13, scope: !128, atomGroup: 17, atomRank: 1)
!183 = !DILocation(line: 84, column: 1, scope: !128)
!184 = !DILocation(line: 84, column: 1, scope: !128, atomGroup: 18, atomRank: 1)
!185 = distinct !DISubprogram(name: "BtlReplay_ResetViewer", scope: !16, file: !16, line: 87, type: !186, scopeLine: 87, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!186 = !DISubroutineType(types: !187)
!187 = !{null}
!188 = !DILocation(line: 88, column: 9, scope: !189)
!189 = distinct !DILexicalBlock(scope: !185, file: !16, line: 88, column: 9)
!190 = !DILocation(line: 88, column: 19, scope: !189, atomGroup: 1, atomRank: 2)
!191 = !DILocation(line: 88, column: 19, scope: !189, atomGroup: 1, atomRank: 1)
!192 = !DILocation(line: 89, column: 45, scope: !193)
!193 = distinct !DILexicalBlock(scope: !189, file: !16, line: 88, column: 25)
!194 = !DILocation(line: 89, column: 52, scope: !193, atomGroup: 2, atomRank: 1)
!195 = !DILocation(line: 90, column: 5, scope: !193)
!196 = !DILocation(line: 91, column: 1, scope: !185, atomGroup: 3, atomRank: 1)
!197 = distinct !DISubprogram(name: "BtlReplay_UpdateViewer", scope: !16, file: !16, line: 94, type: !186, scopeLine: 94, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !198, keyInstructions: true)
!198 = !{!199, !261}
!199 = !DILocalVariable(name: "pad", scope: !197, file: !16, line: 95, type: !200)
!200 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !201, size: 32)
!201 = !DIDerivedType(tag: DW_TAG_typedef, name: "Pad", file: !202, line: 129, baseType: !203)
!202 = !DIFile(filename: "include/sys/pad.h", directory: "/src")
!203 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pad", file: !202, line: 93, size: 3584, align: 128, elements: !204)
!204 = !{!205, !209, !210, !211, !212, !216, !217, !221, !222, !225, !227, !231, !232, !233, !234, !235, !236, !237, !238, !239, !240, !241, !242, !246, !247, !248, !249, !250, !251, !252, !253, !254, !255, !256, !257}
!205 = !DIDerivedType(tag: DW_TAG_member, name: "work", scope: !203, file: !202, line: 94, baseType: !206, size: 2048)
!206 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 2048, elements: !207)
!207 = !{!208}
!208 = !DISubrange(count: 256)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "socket", scope: !203, file: !202, line: 95, baseType: !25, size: 32, offset: 2048)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !203, file: !202, line: 96, baseType: !25, size: 32, offset: 2080)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "phase", scope: !203, file: !202, line: 97, baseType: !25, size: 32, offset: 2112)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "profile", scope: !203, file: !202, line: 98, baseType: !213, size: 32, offset: 2144)
!213 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 32, elements: !214)
!214 = !{!215}
!215 = !DISubrange(count: 4)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "profileSize", scope: !203, file: !202, line: 99, baseType: !25, size: 32, offset: 2176)
!217 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !203, file: !202, line: 100, baseType: !218, size: 144, offset: 2208)
!218 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 144, elements: !219)
!219 = !{!220}
!220 = !DISubrange(count: 18)
!221 = !DIDerivedType(tag: DW_TAG_member, name: "dataSize", scope: !203, file: !202, line: 101, baseType: !25, size: 32, offset: 2368)
!222 = !DIDerivedType(tag: DW_TAG_member, name: "vibData", scope: !203, file: !202, line: 102, baseType: !223, size: 16, offset: 2400)
!223 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !5, line: 16, baseType: !224)
!224 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!225 = !DIDerivedType(tag: DW_TAG_member, name: "vibProfile", scope: !203, file: !202, line: 103, baseType: !226, size: 16, offset: 2416)
!226 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 16, elements: !76)
!227 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !203, file: !202, line: 104, baseType: !228, size: 64, offset: 2432)
!228 = !DICompositeType(tag: DW_TAG_array_type, baseType: !229, size: 64, elements: !76)
!229 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !5, line: 21, baseType: !230)
!230 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!231 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !203, file: !202, line: 105, baseType: !228, size: 64, offset: 2496)
!232 = !DIDerivedType(tag: DW_TAG_member, name: "unk140", scope: !203, file: !202, line: 106, baseType: !25, size: 32, offset: 2560)
!233 = !DIDerivedType(tag: DW_TAG_member, name: "unk144", scope: !203, file: !202, line: 107, baseType: !25, size: 32, offset: 2592)
!234 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !203, file: !202, line: 108, baseType: !43, size: 32, offset: 2624)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !203, file: !202, line: 109, baseType: !43, size: 32, offset: 2656)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "pressed", scope: !203, file: !202, line: 110, baseType: !43, size: 32, offset: 2688)
!237 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !203, file: !202, line: 111, baseType: !43, size: 32, offset: 2720)
!238 = !DIDerivedType(tag: DW_TAG_member, name: "repeatTimer", scope: !203, file: !202, line: 112, baseType: !25, size: 32, offset: 2752)
!239 = !DIDerivedType(tag: DW_TAG_member, name: "repeatLast", scope: !203, file: !202, line: 113, baseType: !43, size: 32, offset: 2784)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "vibPower", scope: !203, file: !202, line: 114, baseType: !229, size: 32, offset: 2816)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "vibSmall", scope: !203, file: !202, line: 115, baseType: !25, size: 32, offset: 2848)
!242 = !DIDerivedType(tag: DW_TAG_member, name: "unk168", scope: !203, file: !202, line: 116, baseType: !243, size: 192, offset: 2880)
!243 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 192, elements: !244)
!244 = !{!245}
!245 = !DISubrange(count: 24)
!246 = !DIDerivedType(tag: DW_TAG_member, name: "status", scope: !203, file: !202, line: 117, baseType: !25, size: 32, offset: 3072)
!247 = !DIDerivedType(tag: DW_TAG_member, name: "lastStatus", scope: !203, file: !202, line: 118, baseType: !25, size: 32, offset: 3104)
!248 = !DIDerivedType(tag: DW_TAG_member, name: "gameHeld", scope: !203, file: !202, line: 119, baseType: !43, size: 32, offset: 3136)
!249 = !DIDerivedType(tag: DW_TAG_member, name: "gamePressed", scope: !203, file: !202, line: 120, baseType: !43, size: 32, offset: 3168)
!250 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeat", scope: !203, file: !202, line: 121, baseType: !43, size: 32, offset: 3200)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatTimer", scope: !203, file: !202, line: 122, baseType: !25, size: 32, offset: 3232)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "gameRepeatLast", scope: !203, file: !202, line: 123, baseType: !43, size: 32, offset: 3264)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "repeatDelay", scope: !203, file: !202, line: 124, baseType: !25, size: 32, offset: 3296)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "repeatInterval", scope: !203, file: !202, line: 125, baseType: !25, size: 32, offset: 3328)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "gameLeft", scope: !203, file: !202, line: 126, baseType: !228, size: 64, offset: 3360)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "gameRight", scope: !203, file: !202, line: 127, baseType: !228, size: 64, offset: 3424)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "unk1B4", scope: !203, file: !202, line: 128, baseType: !258, size: 96, offset: 3488)
!258 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 96, elements: !259)
!259 = !{!260}
!260 = !DISubrange(count: 12)
!261 = !DILocalVariable(name: "v", scope: !197, file: !16, line: 96, type: !262)
!262 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !263, size: 32)
!263 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlReplayViewer", file: !21, line: 43, baseType: !264)
!264 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlReplayViewer", file: !21, line: 40, size: 64, elements: !265)
!265 = !{!266, !267}
!266 = !DIDerivedType(tag: DW_TAG_member, name: "row", scope: !264, file: !21, line: 41, baseType: !25, size: 32)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !264, file: !21, line: 42, baseType: !25, size: 32, offset: 32)
!268 = !DILocation(line: 0, scope: !197)
!269 = !DILocation(line: 98, column: 9, scope: !270)
!270 = distinct !DILexicalBlock(scope: !197, file: !16, line: 98, column: 9)
!271 = !DILocation(line: 98, column: 19, scope: !270, atomGroup: 2, atomRank: 2)
!272 = !DILocation(line: 98, column: 19, scope: !270, atomGroup: 2, atomRank: 1)
!273 = !DILocation(line: 101, column: 21, scope: !197, atomGroup: 4, atomRank: 2)
!274 = !DILocation(line: 102, column: 10, scope: !275)
!275 = distinct !DILexicalBlock(scope: !197, file: !16, line: 102, column: 9)
!276 = !DILocation(line: 102, column: 10, scope: !275, atomGroup: 5, atomRank: 2)
!277 = !DILocation(line: 102, column: 9, scope: !275, atomGroup: 5, atomRank: 1)
!278 = !DILocation(line: 105, column: 9, scope: !279)
!279 = distinct !DILexicalBlock(scope: !197, file: !16, line: 105, column: 9)
!280 = !DILocation(line: 105, column: 33, scope: !279)
!281 = !DILocation(line: 105, column: 39, scope: !279)
!282 = !DILocation(line: 105, column: 39, scope: !279, atomGroup: 7, atomRank: 2)
!283 = !DILocation(line: 105, column: 39, scope: !279, atomGroup: 7, atomRank: 1)
!284 = !DILocation(line: 108, column: 14, scope: !285)
!285 = distinct !DILexicalBlock(scope: !197, file: !16, line: 108, column: 9)
!286 = !DILocation(line: 108, column: 26, scope: !285)
!287 = !DILocation(line: 108, column: 26, scope: !285, atomGroup: 9, atomRank: 2)
!288 = !DILocation(line: 108, column: 26, scope: !285, atomGroup: 9, atomRank: 1)
!289 = !DILocation(line: 109, column: 15, scope: !290)
!290 = distinct !DILexicalBlock(scope: !285, file: !16, line: 108, column: 31)
!291 = !DILocation(line: 109, column: 15, scope: !290, atomGroup: 10, atomRank: 2)
!292 = !DILocation(line: 109, column: 15, scope: !290, atomGroup: 10, atomRank: 1)
!293 = !DILocation(line: 111, column: 14, scope: !294)
!294 = distinct !DILexicalBlock(scope: !197, file: !16, line: 111, column: 9)
!295 = !DILocation(line: 110, column: 5, scope: !290)
!296 = !DILocation(line: 111, column: 26, scope: !294)
!297 = !DILocation(line: 111, column: 26, scope: !294, atomGroup: 11, atomRank: 2)
!298 = !DILocation(line: 111, column: 26, scope: !294, atomGroup: 11, atomRank: 1)
!299 = !DILocation(line: 112, column: 15, scope: !300, atomGroup: 12, atomRank: 2)
!300 = distinct !DILexicalBlock(scope: !294, file: !16, line: 111, column: 31)
!301 = !DILocation(line: 112, column: 15, scope: !300, atomGroup: 12, atomRank: 1)
!302 = !DILocation(line: 113, column: 5, scope: !300)
!303 = !DILocation(line: 114, column: 12, scope: !304)
!304 = distinct !DILexicalBlock(scope: !197, file: !16, line: 114, column: 9)
!305 = !DILocation(line: 114, column: 16, scope: !304, atomGroup: 13, atomRank: 2)
!306 = !DILocation(line: 114, column: 16, scope: !304, atomGroup: 13, atomRank: 1)
!307 = !DILocation(line: 117, column: 16, scope: !308, atomGroup: 15, atomRank: 2)
!308 = distinct !DILexicalBlock(scope: !197, file: !16, line: 117, column: 9)
!309 = !DILocation(line: 117, column: 16, scope: !308, atomGroup: 15, atomRank: 1)
!310 = !DILocation(line: 120, column: 11, scope: !311)
!311 = distinct !DILexicalBlock(scope: !197, file: !16, line: 120, column: 9)
!312 = !DILocation(line: 120, column: 29, scope: !311)
!313 = !DILocation(line: 120, column: 35, scope: !311)
!314 = !DILocation(line: 120, column: 35, scope: !311, atomGroup: 17, atomRank: 2)
!315 = !DILocation(line: 120, column: 44, scope: !311, atomGroup: 17, atomRank: 1)
!316 = !DILocation(line: 120, column: 48, scope: !311)
!317 = !DILocation(line: 120, column: 48, scope: !311, atomGroup: 18, atomRank: 2)
!318 = !DILocation(line: 120, column: 44, scope: !311, atomGroup: 18, atomRank: 1)
!319 = !DILocation(line: 121, column: 18, scope: !320)
!320 = distinct !DILexicalBlock(scope: !321, file: !16, line: 121, column: 13)
!321 = distinct !DILexicalBlock(scope: !311, file: !16, line: 120, column: 68)
!322 = !DILocation(line: 121, column: 30, scope: !320)
!323 = !DILocation(line: 121, column: 30, scope: !320, atomGroup: 19, atomRank: 2)
!324 = !DILocation(line: 121, column: 30, scope: !320, atomGroup: 19, atomRank: 1)
!325 = !DILocation(line: 122, column: 30, scope: !326)
!326 = distinct !DILexicalBlock(scope: !320, file: !16, line: 121, column: 35)
!327 = !DILocation(line: 122, column: 30, scope: !326, atomGroup: 20, atomRank: 2)
!328 = !DILocation(line: 122, column: 30, scope: !326, atomGroup: 20, atomRank: 1)
!329 = !DILocation(line: 123, column: 9, scope: !326)
!330 = !DILocation(line: 124, column: 30, scope: !331)
!331 = distinct !DILexicalBlock(scope: !321, file: !16, line: 124, column: 13)
!332 = !DILocation(line: 124, column: 30, scope: !331, atomGroup: 21, atomRank: 2)
!333 = !DILocation(line: 0, scope: !321)
!334 = !DILocation(line: 124, column: 30, scope: !331, atomGroup: 21, atomRank: 1)
!335 = !DILocation(line: 125, column: 30, scope: !336, atomGroup: 22, atomRank: 2)
!336 = distinct !DILexicalBlock(scope: !331, file: !16, line: 124, column: 35)
!337 = !DILocation(line: 125, column: 30, scope: !336, atomGroup: 22, atomRank: 1)
!338 = !DILocation(line: 126, column: 9, scope: !336)
!339 = !DILocation(line: 127, column: 13, scope: !340)
!340 = distinct !DILexicalBlock(scope: !321, file: !16, line: 127, column: 13)
!341 = !DILocation(line: 127, column: 31, scope: !340, atomGroup: 23, atomRank: 2)
!342 = !DILocation(line: 127, column: 31, scope: !340, atomGroup: 23, atomRank: 1)
!343 = !DILocation(line: 130, column: 31, scope: !344, atomGroup: 25, atomRank: 2)
!344 = distinct !DILexicalBlock(scope: !321, file: !16, line: 130, column: 13)
!345 = !DILocation(line: 130, column: 31, scope: !344, atomGroup: 25, atomRank: 1)
!346 = !DILocation(line: 133, column: 9, scope: !321)
!347 = !DILocation(line: 133, column: 27, scope: !321)
!348 = !DILocation(line: 135, column: 5, scope: !321)
!349 = !DILocation(line: 0, scope: !311)
!350 = !DILocation(line: 138, column: 14, scope: !351)
!351 = distinct !DILexicalBlock(scope: !197, file: !16, line: 138, column: 9)
!352 = !DILocation(line: 138, column: 26, scope: !351)
!353 = !DILocation(line: 138, column: 26, scope: !351, atomGroup: 29, atomRank: 2)
!354 = !DILocation(line: 138, column: 26, scope: !351, atomGroup: 29, atomRank: 1)
!355 = !DILocation(line: 139, column: 12, scope: !356)
!356 = distinct !DILexicalBlock(scope: !351, file: !16, line: 138, column: 31)
!357 = !DILocation(line: 139, column: 16, scope: !356)
!358 = !DILocation(line: 139, column: 16, scope: !356, atomGroup: 30, atomRank: 2)
!359 = !DILocation(line: 139, column: 16, scope: !356, atomGroup: 30, atomRank: 1)
!360 = !DILocation(line: 141, column: 14, scope: !361)
!361 = distinct !DILexicalBlock(scope: !197, file: !16, line: 141, column: 9)
!362 = !DILocation(line: 140, column: 5, scope: !356)
!363 = !DILocation(line: 141, column: 26, scope: !361)
!364 = !DILocation(line: 141, column: 26, scope: !361, atomGroup: 31, atomRank: 2)
!365 = !DILocation(line: 141, column: 26, scope: !361, atomGroup: 31, atomRank: 1)
!366 = !DILocation(line: 142, column: 12, scope: !367)
!367 = distinct !DILexicalBlock(scope: !361, file: !16, line: 141, column: 31)
!368 = !DILocation(line: 142, column: 16, scope: !367)
!369 = !DILocation(line: 142, column: 16, scope: !367, atomGroup: 32, atomRank: 2)
!370 = !DILocation(line: 142, column: 16, scope: !367, atomGroup: 32, atomRank: 1)
!371 = !DILocation(line: 143, column: 5, scope: !367)
!372 = !DILocation(line: 145, column: 16, scope: !373)
!373 = distinct !DILexicalBlock(scope: !374, file: !16, line: 145, column: 13)
!374 = distinct !DILexicalBlock(scope: !375, file: !16, line: 144, column: 22)
!375 = distinct !DILexicalBlock(scope: !197, file: !16, line: 144, column: 9)
!376 = !DILocation(line: 145, column: 21, scope: !373, atomGroup: 34, atomRank: 2)
!377 = !DILocation(line: 145, column: 21, scope: !373, atomGroup: 34, atomRank: 1)
!378 = !DILocation(line: 148, column: 21, scope: !379, atomGroup: 36, atomRank: 2)
!379 = distinct !DILexicalBlock(scope: !374, file: !16, line: 148, column: 13)
!380 = !DILocation(line: 148, column: 21, scope: !379, atomGroup: 36, atomRank: 1)
!381 = !DILocation(line: 0, scope: !374)
!382 = !DILocation(line: 152, column: 1, scope: !197, atomGroup: 38, atomRank: 1)
!383 = !DISubprogram(name: "Battle_GetWork", scope: !384, file: !384, line: 263, type: !385, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!384 = !DIFile(filename: "include/battle/battle.h", directory: "/src")
!385 = !DISubroutineType(types: !386)
!386 = !{!387}
!387 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !388, size: 64)
!388 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleWork", file: !384, line: 260, baseType: !389)
!389 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleWork", file: !384, line: 252, size: 53248, elements: !390)
!390 = !{!391, !483, !493, !520, !537, !538, !539}
!391 = !DIDerivedType(tag: DW_TAG_member, name: "setup", scope: !389, file: !384, line: 253, baseType: !392, size: 11584)
!392 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSetup", file: !384, line: 210, baseType: !393)
!393 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSetup", file: !384, line: 201, size: 11584, elements: !394)
!394 = !{!395, !396, !397, !410, !423, !424, !481, !482}
!395 = !DIDerivedType(tag: DW_TAG_member, name: "magic", scope: !393, file: !384, line: 202, baseType: !213, size: 32)
!396 = !DIDerivedType(tag: DW_TAG_member, name: "version", scope: !393, file: !384, line: 203, baseType: !25, size: 32, offset: 32)
!397 = !DIDerivedType(tag: DW_TAG_member, name: "rule", scope: !393, file: !384, line: 204, baseType: !398, size: 288, offset: 64)
!398 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleRule", file: !384, line: 189, baseType: !399)
!399 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleRule", file: !384, line: 179, size: 288, elements: !400)
!400 = !{!401, !402, !403, !404, !405, !406, !407, !408, !409}
!401 = !DIDerivedType(tag: DW_TAG_member, name: "mode", scope: !399, file: !384, line: 180, baseType: !25, size: 32)
!402 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !399, file: !384, line: 181, baseType: !25, size: 32, offset: 32)
!403 = !DIDerivedType(tag: DW_TAG_member, name: "timeLimit", scope: !399, file: !384, line: 182, baseType: !25, size: 32, offset: 64)
!404 = !DIDerivedType(tag: DW_TAG_member, name: "announcer", scope: !399, file: !384, line: 183, baseType: !25, size: 32, offset: 96)
!405 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !399, file: !384, line: 184, baseType: !25, size: 32, offset: 128)
!406 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !399, file: !384, line: 185, baseType: !25, size: 32, offset: 160)
!407 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !399, file: !384, line: 186, baseType: !25, size: 32, offset: 192)
!408 = !DIDerivedType(tag: DW_TAG_member, name: "screenMode", scope: !399, file: !384, line: 187, baseType: !25, size: 32, offset: 224)
!409 = !DIDerivedType(tag: DW_TAG_member, name: "curStage", scope: !399, file: !384, line: 188, baseType: !25, size: 32, offset: 256)
!410 = !DIDerivedType(tag: DW_TAG_member, name: "option", scope: !393, file: !384, line: 205, baseType: !411, size: 1152, offset: 352)
!411 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleOption", file: !384, line: 198, baseType: !412)
!412 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleOption", file: !384, line: 192, size: 1152, elements: !413)
!413 = !{!414, !415, !417, !418, !419}
!414 = !DIDerivedType(tag: DW_TAG_member, name: "isSet", scope: !412, file: !384, line: 193, baseType: !25, size: 32)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "optA", scope: !412, file: !384, line: 194, baseType: !416, size: 64, offset: 32)
!416 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 64, elements: !76)
!417 = !DIDerivedType(tag: DW_TAG_member, name: "optB", scope: !412, file: !384, line: 195, baseType: !416, size: 64, offset: 96)
!418 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !412, file: !384, line: 196, baseType: !25, size: 32, offset: 160)
!419 = !DIDerivedType(tag: DW_TAG_member, name: "unk18", scope: !412, file: !384, line: 197, baseType: !420, size: 960, offset: 192)
!420 = !DICompositeType(tag: DW_TAG_array_type, baseType: !36, size: 960, elements: !421)
!421 = !{!422}
!422 = !DISubrange(count: 120)
!423 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !393, file: !384, line: 206, baseType: !25, size: 32, offset: 1504)
!424 = !DIDerivedType(tag: DW_TAG_member, name: "sides", scope: !393, file: !384, line: 207, baseType: !425, size: 9984, offset: 1536)
!425 = !DICompositeType(tag: DW_TAG_array_type, baseType: !426, size: 9984, elements: !76)
!426 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleSide", file: !384, line: 176, baseType: !427)
!427 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleSide", file: !384, line: 162, size: 4992, elements: !428)
!428 = !{!429, !430, !459, !460, !461, !462, !463, !464, !465, !471, !478, !479, !480}
!429 = !DIDerivedType(tag: DW_TAG_member, name: "memberCount", scope: !427, file: !384, line: 163, baseType: !25, size: 32)
!430 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !427, file: !384, line: 164, baseType: !431, size: 4000, offset: 32)
!431 = !DICompositeType(tag: DW_TAG_array_type, baseType: !432, size: 4000, elements: !457)
!432 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMember", file: !384, line: 147, baseType: !433)
!433 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMember", file: !384, line: 132, size: 800, elements: !434)
!434 = !{!435, !436, !437, !438, !439, !440, !448, !450, !451, !453, !455}
!435 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !433, file: !384, line: 133, baseType: !25, size: 32)
!436 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !433, file: !384, line: 134, baseType: !25, size: 32, offset: 32)
!437 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !433, file: !384, line: 135, baseType: !25, size: 32, offset: 64)
!438 = !DIDerivedType(tag: DW_TAG_member, name: "cpuLevel", scope: !433, file: !384, line: 136, baseType: !25, size: 32, offset: 96)
!439 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !433, file: !384, line: 137, baseType: !229, size: 32, offset: 128)
!440 = !DIDerivedType(tag: DW_TAG_member, name: "items", scope: !433, file: !384, line: 138, baseType: !441, size: 128, offset: 160)
!441 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleItemSet", file: !384, line: 129, baseType: !442)
!442 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleItemSet", file: !384, line: 127, size: 128, elements: !443)
!443 = !{!444}
!444 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !442, file: !384, line: 128, baseType: !445, size: 128)
!445 = !DICompositeType(tag: DW_TAG_array_type, baseType: !223, size: 128, elements: !446)
!446 = !{!447}
!447 = !DISubrange(count: 8)
!448 = !DIDerivedType(tag: DW_TAG_member, name: "bonus", scope: !433, file: !384, line: 139, baseType: !449, size: 256, offset: 288)
!449 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 256, elements: !446)
!450 = !DIDerivedType(tag: DW_TAG_member, name: "aiType", scope: !433, file: !384, line: 141, baseType: !25, size: 32, offset: 544)
!451 = !DIDerivedType(tag: DW_TAG_member, name: "ability", scope: !433, file: !384, line: 143, baseType: !452, size: 128, offset: 576)
!452 = !DICompositeType(tag: DW_TAG_array_type, baseType: !25, size: 128, elements: !214)
!453 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !433, file: !384, line: 144, baseType: !454, size: 32, offset: 704)
!454 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!455 = !DIDerivedType(tag: DW_TAG_member, name: "buf", scope: !433, file: !384, line: 146, baseType: !456, size: 64, offset: 736)
!456 = !DICompositeType(tag: DW_TAG_array_type, baseType: !454, size: 64, elements: !76)
!457 = !{!458}
!458 = !DISubrange(count: 5)
!459 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !427, file: !384, line: 165, baseType: !25, size: 32, offset: 4032)
!460 = !DIDerivedType(tag: DW_TAG_member, name: "unk1FC", scope: !427, file: !384, line: 166, baseType: !25, size: 32, offset: 4064)
!461 = !DIDerivedType(tag: DW_TAG_member, name: "unk200", scope: !427, file: !384, line: 167, baseType: !25, size: 32, offset: 4096)
!462 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !427, file: !384, line: 168, baseType: !25, size: 32, offset: 4128)
!463 = !DIDerivedType(tag: DW_TAG_member, name: "control", scope: !427, file: !384, line: 169, baseType: !25, size: 32, offset: 4160)
!464 = !DIDerivedType(tag: DW_TAG_member, name: "unk20C", scope: !427, file: !384, line: 170, baseType: !25, size: 32, offset: 4192)
!465 = !DIDerivedType(tag: DW_TAG_member, name: "charaBits", scope: !427, file: !384, line: 171, baseType: !466, size: 512, offset: 4224)
!466 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleCharaBits", file: !384, line: 159, baseType: !467)
!467 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleCharaBits", file: !384, line: 157, size: 512, elements: !468)
!468 = !{!469}
!469 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !467, file: !384, line: 158, baseType: !470, size: 512)
!470 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 512, elements: !446)
!471 = !DIDerivedType(tag: DW_TAG_member, name: "startForm", scope: !427, file: !384, line: 172, baseType: !472, size: 96, offset: 4736)
!472 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleForm", file: !384, line: 154, baseType: !473)
!473 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleForm", file: !384, line: 150, size: 96, elements: !474)
!474 = !{!475, !476, !477}
!475 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !473, file: !384, line: 151, baseType: !25, size: 32)
!476 = !DIDerivedType(tag: DW_TAG_member, name: "costume", scope: !473, file: !384, line: 152, baseType: !25, size: 32, offset: 32)
!477 = !DIDerivedType(tag: DW_TAG_member, name: "variant", scope: !473, file: !384, line: 153, baseType: !25, size: 32, offset: 64)
!478 = !DIDerivedType(tag: DW_TAG_member, name: "form", scope: !427, file: !384, line: 173, baseType: !472, size: 96, offset: 4832)
!479 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !427, file: !384, line: 174, baseType: !25, size: 32, offset: 4928)
!480 = !DIDerivedType(tag: DW_TAG_member, name: "modelSlot", scope: !427, file: !384, line: 175, baseType: !25, size: 32, offset: 4960)
!481 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A0", scope: !393, file: !384, line: 208, baseType: !25, size: 32, offset: 11520)
!482 = !DIDerivedType(tag: DW_TAG_member, name: "unk5A4", scope: !393, file: !384, line: 209, baseType: !25, size: 32, offset: 11552)
!483 = !DIDerivedType(tag: DW_TAG_member, name: "pool", scope: !389, file: !384, line: 254, baseType: !484, size: 40064, offset: 11584)
!484 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleMemberPool", file: !384, line: 217, baseType: !485)
!485 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleMemberPool", file: !384, line: 213, size: 40064, elements: !486)
!486 = !{!487, !488, !489}
!487 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !485, file: !384, line: 214, baseType: !25, size: 32)
!488 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !485, file: !384, line: 215, baseType: !25, size: 32, offset: 32)
!489 = !DIDerivedType(tag: DW_TAG_member, name: "members", scope: !485, file: !384, line: 216, baseType: !490, size: 40000, offset: 64)
!490 = !DICompositeType(tag: DW_TAG_array_type, baseType: !432, size: 40000, elements: !491)
!491 = !{!492}
!492 = !DISubrange(count: 50)
!493 = !DIDerivedType(tag: DW_TAG_member, name: "result", scope: !389, file: !384, line: 255, baseType: !494, size: 576, offset: 51648)
!494 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleResult", file: !384, line: 233, baseType: !495)
!495 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleResult", file: !384, line: 221, size: 576, elements: !496)
!496 = !{!497, !498, !499, !500, !501, !502, !503, !504, !505, !506, !519}
!497 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !495, file: !384, line: 222, baseType: !25, size: 32)
!498 = !DIDerivedType(tag: DW_TAG_member, name: "reason", scope: !495, file: !384, line: 223, baseType: !25, size: 32, offset: 32)
!499 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !495, file: !384, line: 224, baseType: !25, size: 32, offset: 64)
!500 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !495, file: !384, line: 225, baseType: !25, size: 32, offset: 96)
!501 = !DIDerivedType(tag: DW_TAG_member, name: "eventSummary", scope: !495, file: !384, line: 226, baseType: !4, size: 64, offset: 128)
!502 = !DIDerivedType(tag: DW_TAG_member, name: "frames", scope: !495, file: !384, line: 227, baseType: !25, size: 32, offset: 192)
!503 = !DIDerivedType(tag: DW_TAG_member, name: "unk1C", scope: !495, file: !384, line: 228, baseType: !416, size: 64, offset: 224)
!504 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !495, file: !384, line: 229, baseType: !416, size: 64, offset: 288)
!505 = !DIDerivedType(tag: DW_TAG_member, name: "health", scope: !495, file: !384, line: 230, baseType: !228, size: 64, offset: 352)
!506 = !DIDerivedType(tag: DW_TAG_member, name: "clock", scope: !495, file: !384, line: 231, baseType: !507, size: 128, offset: 416)
!507 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClock", file: !384, line: 124, baseType: !508)
!508 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClock", file: !384, line: 116, size: 128, elements: !509)
!509 = !{!510, !511, !514, !515, !516, !517, !518}
!510 = !DIDerivedType(tag: DW_TAG_member, name: "ticks", scope: !508, file: !384, line: 117, baseType: !43, size: 32)
!511 = !DIDerivedType(tag: DW_TAG_member, name: "hours", scope: !508, file: !384, line: 118, baseType: !512, size: 16, offset: 32)
!512 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !5, line: 15, baseType: !513)
!513 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!514 = !DIDerivedType(tag: DW_TAG_member, name: "minutes", scope: !508, file: !384, line: 119, baseType: !512, size: 16, offset: 48)
!515 = !DIDerivedType(tag: DW_TAG_member, name: "seconds", scope: !508, file: !384, line: 120, baseType: !512, size: 16, offset: 64)
!516 = !DIDerivedType(tag: DW_TAG_member, name: "ms", scope: !508, file: !384, line: 121, baseType: !512, size: 16, offset: 80)
!517 = !DIDerivedType(tag: DW_TAG_member, name: "timeLeft", scope: !508, file: !384, line: 122, baseType: !512, size: 16, offset: 96)
!518 = !DIDerivedType(tag: DW_TAG_member, name: "unkE", scope: !508, file: !384, line: 123, baseType: !512, size: 16, offset: 112)
!519 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !495, file: !384, line: 232, baseType: !25, size: 32, offset: 544)
!520 = !DIDerivedType(tag: DW_TAG_member, name: "events", scope: !389, file: !384, line: 256, baseType: !521, size: 896, offset: 52224)
!521 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEvents", file: !384, line: 249, baseType: !522)
!522 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEvents", file: !384, line: 243, size: 896, elements: !523)
!523 = !{!524, !525, !526, !535, !536}
!524 = !DIDerivedType(tag: DW_TAG_member, name: "script", scope: !522, file: !384, line: 244, baseType: !25, size: 32)
!525 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !522, file: !384, line: 245, baseType: !25, size: 32, offset: 32)
!526 = !DIDerivedType(tag: DW_TAG_member, name: "set", scope: !522, file: !384, line: 246, baseType: !527, size: 768, offset: 64)
!527 = !DICompositeType(tag: DW_TAG_array_type, baseType: !528, size: 768, elements: !76)
!528 = !DIDerivedType(tag: DW_TAG_typedef, name: "BattleEventSet", file: !384, line: 240, baseType: !529)
!529 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BattleEventSet", file: !384, line: 236, size: 384, elements: !530)
!530 = !{!531, !533, !534}
!531 = !DIDerivedType(tag: DW_TAG_member, name: "now", scope: !529, file: !384, line: 237, baseType: !532, size: 128)
!532 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 128, elements: !76)
!533 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !529, file: !384, line: 238, baseType: !532, size: 128, offset: 128)
!534 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !529, file: !384, line: 239, baseType: !532, size: 128, offset: 256)
!535 = !DIDerivedType(tag: DW_TAG_member, name: "interrupt", scope: !522, file: !384, line: 247, baseType: !25, size: 32, offset: 832)
!536 = !DIDerivedType(tag: DW_TAG_member, name: "waitFlag", scope: !522, file: !384, line: 248, baseType: !25, size: 32, offset: 864)
!537 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !389, file: !384, line: 257, baseType: !4, size: 64, offset: 53120)
!538 = !DIDerivedType(tag: DW_TAG_member, name: "running", scope: !389, file: !384, line: 258, baseType: !25, size: 32, offset: 53184)
!539 = !DIDerivedType(tag: DW_TAG_member, name: "unk19FC", scope: !389, file: !384, line: 259, baseType: !25, size: 32, offset: 53216)
!540 = !DISubprogram(name: "BtlMenu_IsActive", scope: !16, file: !16, line: 21, type: !79, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!541 = !DISubprogram(name: "Hud_SetReplayMode", scope: !16, file: !16, line: 22, type: !542, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!542 = !DISubroutineType(types: !543)
!543 = !{null, !25}
!544 = distinct !DISubprogram(name: "BtlReplay_GetViewSide", scope: !16, file: !16, line: 155, type: !79, scopeLine: 155, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !545, keyInstructions: true)
!545 = !{!546}
!546 = !DILocalVariable(name: "v", scope: !544, file: !16, line: 156, type: !262)
!547 = !DILocation(line: 158, column: 9, scope: !548)
!548 = distinct !DILexicalBlock(scope: !544, file: !16, line: 158, column: 9)
!549 = !DILocation(line: 158, column: 19, scope: !548, atomGroup: 1, atomRank: 2)
!550 = !DILocation(line: 158, column: 19, scope: !548, atomGroup: 1, atomRank: 1)
!551 = !DILocation(line: 161, column: 21, scope: !544, atomGroup: 3, atomRank: 2)
!552 = !DILocation(line: 0, scope: !544)
!553 = !DILocation(line: 162, column: 12, scope: !554)
!554 = distinct !DILexicalBlock(scope: !544, file: !16, line: 162, column: 9)
!555 = !DILocation(line: 162, column: 16, scope: !554, atomGroup: 4, atomRank: 2)
!556 = !DILocation(line: 162, column: 16, scope: !554, atomGroup: 4, atomRank: 1)
!557 = !DILocation(line: 163, column: 19, scope: !558)
!558 = distinct !DILexicalBlock(scope: !554, file: !16, line: 162, column: 22)
!559 = !DILocation(line: 163, column: 19, scope: !558, atomGroup: 5, atomRank: 2)
!560 = !DILocation(line: 163, column: 9, scope: !558, atomGroup: 5, atomRank: 1)
!561 = !DILocation(line: 166, column: 1, scope: !544, atomGroup: 7, atomRank: 1)
