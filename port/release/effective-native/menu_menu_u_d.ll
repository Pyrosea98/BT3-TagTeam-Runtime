; ModuleID = '/src/port/build/gen/src/src/menu/menu_u_d.c'
source_filename = "/src/port/build/gen/src/src/menu/menu_u_d.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Pad = type { [256 x i8], i32, i32, i32, [4 x i8], i32, [18 x i8], i32, i16, [2 x i8], [2 x float], [2 x float], i32, i32, i32, i32, i32, i32, i32, i32, float, i32, [24 x i8], i32, i32, i32, i32, i32, i32, i32, i32, i32, [2 x float], [2 x float], [12 x i8] }
%struct.USimTrain = type { i32, i32, i32, i32, i32, i32 }
%struct.MFlashRef = type { i32, i32 }
%struct.MFlashUv = type { i32, i32, i32, i32, i32 }

@gSimPopoState = external local_unnamed_addr global i32, align 4
@sSimPopoSpeed = internal unnamed_addr constant [3 x i32] [i32 6, i32 10, i32 14], align 4, !dbg !0
@gSimPopoSpeed = external local_unnamed_addr global i32, align 4
@gSimPopoDy = external local_unnamed_addr global i32, align 4
@sSimPopoX = internal unnamed_addr constant [5 x i32] [i32 76, i32 150, i32 224, i32 298, i32 372], align 16, !dbg !34
@gSimPopoDx = external local_unnamed_addr global i32, align 4
@gSimPopoTarget = external local_unnamed_addr global i32, align 4
@sSimPopoClip = internal constant [12 x i8] c"mc_popo%02d\00", align 8, !dbg !43
@.str = private unnamed_addr constant [15 x i8] c"fl_select_loop\00", align 1, !dbg !5
@.str.1 = private unnamed_addr constant [14 x i8] c"fl_select_off\00", align 1, !dbg !12
@gPad = external local_unnamed_addr global [2 x %struct.Pad], align 16
@gSimPopoRank = external local_unnamed_addr global i32, align 4
@gSimPopoCount = external local_unnamed_addr global i32, align 4
@gSimPopoWon = external local_unnamed_addr global i32, align 4
@gSimTrain2 = external local_unnamed_addr global [5 x %struct.USimTrain], align 16
@gSimPopoA = external local_unnamed_addr global i32, align 4
@gSimPopoB = external local_unnamed_addr global i32, align 4
@.str.2 = private unnamed_addr constant [17 x i8] c"mc_fukidasi_popo\00", align 1, !dbg !17
@.str.3 = private unnamed_addr constant [13 x i8] c"mc_lose_text\00", align 1, !dbg !22
@.str.4 = private unnamed_addr constant [14 x i8] c"mc_maru_batsu\00", align 1, !dbg !27
@.str.5 = private unnamed_addr constant [16 x i8] c"mc_popo_anime00\00", align 1, !dbg !29

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @SimPopo_Swap(ptr noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !60 {
  %4 = alloca %struct.MFlashRef, align 4, !DIAssignID !150
    #dbg_assign(i1 poison, !136, !DIExpression(), !150, ptr %4, !DIExpression(), !151)
  %5 = alloca [64 x i8], align 16, !DIAssignID !152
    #dbg_assign(i1 poison, !142, !DIExpression(), !152, ptr %5, !DIExpression(), !151)
    #dbg_value(ptr %0, !133, !DIExpression(), !151)
    #dbg_value(i32 %1, !134, !DIExpression(), !151)
    #dbg_value(i32 %2, !135, !DIExpression(), !151)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #3, !dbg !153
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #3, !dbg !154
    #dbg_value(i32 0, !146, !DIExpression(), !151)
  %6 = load i32, ptr @gSimPopoState, align 4, !dbg !155
  switch i32 %6, label %48 [
    i32 0, label %7
    i32 1, label %16
    i32 2, label %32
    i32 3, label %41
  ], !dbg !156

7:                                                ; preds = %3
  %8 = load i32, ptr @gSimPopoSpeed, align 4, !dbg !157
  %9 = sext i32 %8 to i64, !dbg !159
  %10 = getelementptr inbounds i32, ptr @sSimPopoSpeed, i64 %9, !dbg !159
  %11 = load i32, ptr %10, align 4, !dbg !159
  %12 = load i32, ptr @gSimPopoDy, align 4, !dbg !160
  %13 = sub nsw i32 %12, %11, !dbg !161
  store i32 %13, ptr @gSimPopoDy, align 4, !dbg !162
  %14 = icmp slt i32 %13, -109, !dbg !163
  br i1 %14, label %15, label %48, !dbg !165

15:                                               ; preds = %7
  store i32 1, ptr @gSimPopoState, align 4, !dbg !166
  store i32 -110, ptr @gSimPopoDy, align 4, !dbg !168
  br label %48, !dbg !169

16:                                               ; preds = %3
  %17 = sext i32 %2 to i64, !dbg !170
  %18 = getelementptr inbounds i32, ptr @sSimPopoX, i64 %17, !dbg !170
  %19 = load i32, ptr %18, align 4, !dbg !170
  %20 = sext i32 %1 to i64, !dbg !171
  %21 = getelementptr inbounds i32, ptr @sSimPopoX, i64 %20, !dbg !171
  %22 = load i32, ptr %21, align 4, !dbg !171
  %23 = sub nsw i32 %19, %22, !dbg !172
    #dbg_value(i32 %23, !147, !DIExpression(), !151)
  %24 = load i32, ptr @gSimPopoSpeed, align 4, !dbg !173
  %25 = sext i32 %24 to i64, !dbg !174
  %26 = getelementptr inbounds i32, ptr @sSimPopoSpeed, i64 %25, !dbg !174
  %27 = load i32, ptr %26, align 4, !dbg !174
  %28 = load i32, ptr @gSimPopoDx, align 4, !dbg !175
  %29 = add nsw i32 %28, %27, !dbg !176
  store i32 %29, ptr @gSimPopoDx, align 4, !dbg !177
  %30 = icmp slt i32 %29, %23, !dbg !178
  br i1 %30, label %48, label %31, !dbg !180

31:                                               ; preds = %16
  store i32 %23, ptr @gSimPopoDx, align 4, !dbg !181
  store i32 2, ptr @gSimPopoState, align 4, !dbg !183
  br label %48, !dbg !184

32:                                               ; preds = %3
  %33 = load i32, ptr @gSimPopoSpeed, align 4, !dbg !185
  %34 = sext i32 %33 to i64, !dbg !186
  %35 = getelementptr inbounds i32, ptr @sSimPopoSpeed, i64 %34, !dbg !186
  %36 = load i32, ptr %35, align 4, !dbg !186
  %37 = load i32, ptr @gSimPopoDy, align 4, !dbg !187
  %38 = add nsw i32 %37, %36, !dbg !188
  store i32 %38, ptr @gSimPopoDy, align 4, !dbg !189
  %39 = icmp sgt i32 %38, -1, !dbg !190
  br i1 %39, label %40, label %48, !dbg !192

40:                                               ; preds = %32
  store i32 0, ptr @gSimPopoDy, align 4, !dbg !193
  store i32 3, ptr @gSimPopoState, align 4, !dbg !195
  br label %48, !dbg !196

41:                                               ; preds = %3
    #dbg_value(i32 1, !146, !DIExpression(), !151)
  store i32 0, ptr @gSimPopoState, align 4, !dbg !197
  store i32 0, ptr @gSimPopoDy, align 4, !dbg !198
  store i32 0, ptr @gSimPopoDx, align 4, !dbg !199
  %42 = load i32, ptr @gSimPopoTarget, align 4, !dbg !200
  %43 = icmp eq i32 %1, %42, !dbg !202
  br i1 %43, label %44, label %45, !dbg !203

44:                                               ; preds = %41
  store i32 %2, ptr @gSimPopoTarget, align 4, !dbg !204
  br label %48, !dbg !206

45:                                               ; preds = %41
  %46 = icmp eq i32 %2, %42, !dbg !207
  br i1 %46, label %47, label %48, !dbg !209

47:                                               ; preds = %45
  store i32 %1, ptr @gSimPopoTarget, align 4, !dbg !210
  br label %48, !dbg !212

48:                                               ; preds = %44, %47, %45, %32, %40, %16, %31, %7, %15, %3
  %49 = phi i32 [ 0, %3 ], [ 0, %15 ], [ 0, %7 ], [ 0, %31 ], [ 0, %16 ], [ 0, %40 ], [ 0, %32 ], [ 1, %44 ], [ 1, %47 ], [ 1, %45 ], !dbg !151
    #dbg_value(i32 %49, !146, !DIExpression(), !151)
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !213
    #dbg_value(ptr addrspace(271) poison, !148, !DIExpression(), !151)
  %51 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @sSimPopoClip, i32 noundef %1) #4, !dbg !214
  call void @Flash_FindLabel(ptr noundef nonnull %50, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #4, !dbg !215
  %52 = load i32, ptr @gSimPopoDx, align 4, !dbg !216
  %53 = load i32, ptr @gSimPopoDy, align 4, !dbg !217
  call void @Flash_ClipSetOffset(ptr noundef nonnull %50, ptr noundef nonnull %4, i32 noundef %52, i32 noundef %53) #4, !dbg !218
  %54 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %5, ptr noundef nonnull @sSimPopoClip, i32 noundef %2) #4, !dbg !219
  call void @Flash_FindLabel(ptr noundef nonnull %50, ptr noundef null, ptr noundef nonnull %5, ptr noundef nonnull %4) #4, !dbg !220
  %55 = load i32, ptr @gSimPopoDx, align 4, !dbg !221
  %56 = sub nsw i32 0, %55, !dbg !222
  %57 = load i32, ptr @gSimPopoDy, align 4, !dbg !223
  call void @Flash_ClipSetOffset(ptr noundef nonnull %50, ptr noundef nonnull %4, i32 noundef %56, i32 noundef %57) #4, !dbg !224
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #3, !dbg !225
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #3, !dbg !225
  ret i32 %49, !dbg !226
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !227 dso_local i32 @sprintf(ptr noundef, ptr noundef, ...) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !232 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !237 dso_local void @Flash_ClipSetOffset(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SimPopo_CursorOn(ptr noundef %0) local_unnamed_addr #0 !dbg !240 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !248
    #dbg_assign(i1 poison, !245, !DIExpression(), !248, ptr %2, !DIExpression(), !249)
  %3 = alloca [64 x i8], align 16, !DIAssignID !250
    #dbg_assign(i1 poison, !246, !DIExpression(), !250, ptr %3, !DIExpression(), !249)
    #dbg_value(ptr %0, !244, !DIExpression(), !249)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !251
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !252
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !253
    #dbg_value(ptr addrspace(271) poison, !247, !DIExpression(), !249)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1380, !dbg !254
  %6 = load i32, ptr %5, align 4, !dbg !254
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @sSimPopoClip, i32 noundef %6) #4, !dbg !255
  call void @Flash_FindLabel(ptr noundef nonnull %4, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #4, !dbg !256
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %4, ptr noundef nonnull %2, ptr noundef nonnull @.str) #4, !dbg !257
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !258
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !258
  ret void, !dbg !259
}

; Function Attrs: noimplicitfloat
declare !dbg !260 dso_local void @Flash_ClipGotoLabel(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @SimPopo_CursorOff(ptr noundef %0) local_unnamed_addr #0 !dbg !263 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !269
    #dbg_assign(i1 poison, !266, !DIExpression(), !269, ptr %2, !DIExpression(), !270)
  %3 = alloca [64 x i8], align 16, !DIAssignID !271
    #dbg_assign(i1 poison, !267, !DIExpression(), !271, ptr %3, !DIExpression(), !270)
    #dbg_value(ptr %0, !265, !DIExpression(), !270)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !272
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !273
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !274
    #dbg_value(ptr addrspace(271) poison, !268, !DIExpression(), !270)
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 1380, !dbg !275
  %6 = load i32, ptr %5, align 4, !dbg !275
  %7 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %3, ptr noundef nonnull @sSimPopoClip, i32 noundef %6) #4, !dbg !276
  call void @Flash_FindLabel(ptr noundef nonnull %4, ptr noundef null, ptr noundef nonnull %3, ptr noundef nonnull %2) #4, !dbg !277
  call void @Flash_ClipGotoLabel(ptr noundef nonnull %4, ptr noundef nonnull %2, ptr noundef nonnull @.str.1) #4, !dbg !278
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !279
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !279
  ret void, !dbg !280
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @SimEv34(ptr noundef %0) local_unnamed_addr #0 !dbg !281 {
  %2 = alloca %struct.MFlashRef, align 4, !DIAssignID !313
    #dbg_assign(i1 poison, !286, !DIExpression(), !313, ptr %2, !DIExpression(), !314)
  %3 = alloca %struct.MFlashUv, align 4, !DIAssignID !315
    #dbg_assign(i1 poison, !287, !DIExpression(), !315, ptr %3, !DIExpression(), !314)
  %4 = alloca [64 x i8], align 16, !DIAssignID !316
    #dbg_assign(i1 poison, !296, !DIExpression(), !316, ptr %4, !DIExpression(), !314)
    #dbg_value(ptr %0, !285, !DIExpression(), !314)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #3, !dbg !317
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #3, !dbg !318
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #3, !dbg !319
    #dbg_value(i32 0, !297, !DIExpression(), !314)
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 400), align 16, !dbg !320
  %6 = and i32 %5, 1, !dbg !321
    #dbg_value(i32 %6, !298, !DIExpression(), !314)
    #dbg_value(i32 poison, !299, !DIExpression(DW_OP_constu, 512, DW_OP_and, DW_OP_stack_value), !314)
  %7 = and i32 %5, 2, !dbg !322
    #dbg_value(i32 %7, !300, !DIExpression(), !314)
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 2920, !dbg !323
  %9 = load i32, ptr %8, align 4, !dbg !324
  switch i32 %9, label %313 [
    i32 0, label %10
    i32 1, label %15
    i32 2, label %24
    i32 3, label %29
    i32 4, label %36
    i32 5, label %44
    i32 6, label %49
    i32 7, label %67
    i32 8, label %73
    i32 9, label %78
    i32 10, label %87
    i32 11, label %95
    i32 12, label %103
    i32 13, label %110
    i32 14, label %116
    i32 15, label %151
    i32 16, label %158
    i32 17, label %210
    i32 18, label %217
    i32 19, label %230
    i32 20, label %239
    i32 21, label %253
    i32 22, label %271
    i32 23, label %277
    i32 24, label %288
    i32 25, label %294
    i32 26, label %299
    i32 27, label %311
  ], !dbg !325

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 2936, !dbg !326
  store i32 11, ptr %11, align 4, !dbg !327
  tail call void @SimDay_Cmd(i32 noundef 5) #4, !dbg !328
  %12 = load i32, ptr %8, align 4, !dbg !329
  %13 = add nsw i32 %12, 1, !dbg !330
  store i32 %13, ptr %8, align 4, !dbg !331
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !332
  store i32 0, ptr %14, align 4, !dbg !333
  br label %313, !dbg !334

15:                                               ; preds = %1
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !335
  store i32 98, ptr %16, align 4, !dbg !336
  %17 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 23) #4, !dbg !337
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !338
  %19 = load i32, ptr %18, align 4, !dbg !339
  %20 = or i32 %19, 128, !dbg !340
  store i32 %20, ptr %18, align 4, !dbg !341
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !342
  store i32 0, ptr %21, align 4, !dbg !343
  %22 = load i32, ptr %8, align 4, !dbg !344
  %23 = add nsw i32 %22, 1, !dbg !345
  store i32 %23, ptr %8, align 4, !dbg !346
  br label %313, !dbg !347

24:                                               ; preds = %1
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !348
  store i32 -1, ptr %25, align 4, !dbg !349
  tail call void @SimDay_Cmd(i32 noundef 25) #4, !dbg !350
  %26 = load i32, ptr %8, align 4, !dbg !351
  %27 = add nsw i32 %26, 1, !dbg !352
  store i32 %27, ptr %8, align 4, !dbg !353
  %28 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !354
  store i32 0, ptr %28, align 4, !dbg !355
  br label %313, !dbg !356

29:                                               ; preds = %1
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !357
  store i32 -1, ptr %30, align 4, !dbg !358
  %31 = getelementptr inbounds nuw i8, ptr %0, i64 2936, !dbg !359
  store i32 5, ptr %31, align 4, !dbg !360
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 2940, !dbg !361
  store i32 4, ptr %32, align 4, !dbg !362
  tail call void @SimDay_Cmd(i32 noundef 5) #4, !dbg !363
  %33 = load i32, ptr %8, align 4, !dbg !364
  %34 = add nsw i32 %33, 1, !dbg !365
  store i32 %34, ptr %8, align 4, !dbg !366
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !367
  store i32 0, ptr %35, align 4, !dbg !368
  br label %313, !dbg !369

36:                                               ; preds = %1
  tail call void @SimDay_Cmd(i32 noundef 6) #4, !dbg !370
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !371
  store i32 193, ptr %37, align 4, !dbg !372
  %38 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !373
  %39 = load i32, ptr %38, align 4, !dbg !374
  %40 = or i32 %39, 128, !dbg !375
  store i32 %40, ptr %38, align 4, !dbg !376
  %41 = load i32, ptr %8, align 4, !dbg !377
  %42 = add nsw i32 %41, 1, !dbg !378
  store i32 %42, ptr %8, align 4, !dbg !379
  %43 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !380
  store i32 0, ptr %43, align 4, !dbg !381
  br label %313, !dbg !382

44:                                               ; preds = %1
  %45 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !383
  store i32 199, ptr %45, align 4, !dbg !384
  tail call void @SimDay_Cmd(i32 noundef 17) #4, !dbg !385
  %46 = load i32, ptr %8, align 4, !dbg !386
  %47 = add nsw i32 %46, 1, !dbg !387
  store i32 %47, ptr %8, align 4, !dbg !388
  %48 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !389
  store i32 0, ptr %48, align 4, !dbg !390
  br label %313, !dbg !391

49:                                               ; preds = %1
  %50 = getelementptr inbounds nuw i8, ptr %0, i64 2956, !dbg !392
  %51 = load i32, ptr %50, align 4, !dbg !392
  %52 = icmp eq i32 %51, 0, !dbg !394
  br i1 %52, label %53, label %55, !dbg !395

53:                                               ; preds = %49
  store i32 24, ptr %8, align 4, !dbg !396
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !398
  store i32 0, ptr %54, align 4, !dbg !399
  br label %313, !dbg !400

55:                                               ; preds = %49
  %56 = getelementptr inbounds nuw i8, ptr %0, i64 2952, !dbg !401
  %57 = load i32, ptr %56, align 4, !dbg !403
  store i32 %57, ptr @gSimPopoRank, align 4, !dbg !404
  %58 = tail call i32 @Rand_Range(i32 noundef 5) #4, !dbg !405
  store i32 %58, ptr @gSimPopoTarget, align 4, !dbg !406
  store i32 0, ptr @gSimPopoCount, align 4, !dbg !407
  store i32 0, ptr @gSimPopoWon, align 4, !dbg !408
  %59 = load i32, ptr @gSimPopoRank, align 4, !dbg !409
  %60 = sext i32 %59 to i64, !dbg !410
  %61 = getelementptr inbounds %struct.USimTrain, ptr @gSimTrain2, i64 %60, !dbg !410
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 4, !dbg !411
  %63 = load i32, ptr %62, align 4, !dbg !412
  store i32 %63, ptr @gSimPopoSpeed, align 4, !dbg !413
  %64 = load i32, ptr %8, align 4, !dbg !414
  %65 = add nsw i32 %64, 1, !dbg !415
  store i32 %65, ptr %8, align 4, !dbg !416
  %66 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !417
  store i32 0, ptr %66, align 4, !dbg !418
  br label %313

67:                                               ; preds = %1
  %68 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !419
  store i32 201, ptr %68, align 4, !dbg !420
  %69 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !421
  %70 = load i32, ptr %69, align 4, !dbg !422
  %71 = or i32 %70, 128, !dbg !423
  store i32 %71, ptr %69, align 4, !dbg !424
  store i32 8, ptr %8, align 4, !dbg !425
  %72 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !426
  store i32 0, ptr %72, align 4, !dbg !427
  br label %313, !dbg !428

73:                                               ; preds = %1
  tail call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 68577) #4, !dbg !429
  tail call void @Bgm_Stop() #4, !dbg !430
  %74 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !431
  store i32 202, ptr %74, align 4, !dbg !432
  tail call void @SimDay_Cmd(i32 noundef 45) #4, !dbg !433
  %75 = load i32, ptr %8, align 4, !dbg !434
  %76 = add nsw i32 %75, 1, !dbg !435
  store i32 %76, ptr %8, align 4, !dbg !436
  %77 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !437
  store i32 0, ptr %77, align 4, !dbg !438
  br label %313, !dbg !439

78:                                               ; preds = %1
  %79 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !440
  %80 = load i32, ptr %79, align 4, !dbg !440
  %81 = and i32 %80, 1, !dbg !442
  %82 = icmp eq i32 %81, 0, !dbg !443
  br i1 %82, label %313, label %83, !dbg !444

83:                                               ; preds = %78
  tail call void @SimDay_Cmd(i32 noundef 46) #4, !dbg !445
  %84 = load i32, ptr %8, align 4, !dbg !447
  %85 = add nsw i32 %84, 1, !dbg !448
  store i32 %85, ptr %8, align 4, !dbg !449
  %86 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !450
  store i32 0, ptr %86, align 4, !dbg !451
  br label %313, !dbg !452

87:                                               ; preds = %1
  %88 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !453
  %89 = load i32, ptr %88, align 4, !dbg !455
  %90 = add nsw i32 %89, 1, !dbg !456
  store i32 %90, ptr %88, align 4, !dbg !457
  %91 = icmp sgt i32 %89, 119, !dbg !458
  br i1 %91, label %92, label %313, !dbg !459

92:                                               ; preds = %87
  tail call void @SimDay_Cmd(i32 noundef 47) #4, !dbg !460
  %93 = load i32, ptr %8, align 4, !dbg !462
  %94 = add nsw i32 %93, 1, !dbg !463
  store i32 %94, ptr %8, align 4, !dbg !464
  store i32 0, ptr %88, align 4, !dbg !465
  br label %313, !dbg !466

95:                                               ; preds = %1
  %96 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !467
  %97 = load i32, ptr %96, align 4, !dbg !469
  %98 = add nsw i32 %97, 1, !dbg !470
  store i32 %98, ptr %96, align 4, !dbg !471
  %99 = icmp sgt i32 %97, 9, !dbg !472
  br i1 %99, label %100, label %313, !dbg !473

100:                                              ; preds = %95
  tail call void @SimDay_Cmd(i32 noundef 48) #4, !dbg !474
  %101 = load i32, ptr %8, align 4, !dbg !476
  %102 = add nsw i32 %101, 1, !dbg !477
  store i32 %102, ptr %8, align 4, !dbg !478
  store i32 0, ptr %96, align 4, !dbg !479
  br label %313, !dbg !480

103:                                              ; preds = %1
  %104 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !481
  %105 = load i32, ptr %104, align 4, !dbg !481
  %106 = and i32 %105, 16, !dbg !483
  %107 = icmp eq i32 %106, 0, !dbg !484
  br i1 %107, label %313, label %108, !dbg !485

108:                                              ; preds = %103
  store i32 13, ptr %8, align 4, !dbg !486
  %109 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !488
  store i32 0, ptr %109, align 4, !dbg !489
  br label %313, !dbg !490

110:                                              ; preds = %1
  %111 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !491
  %112 = load i32, ptr %111, align 4, !dbg !493
  %113 = add nsw i32 %112, 1, !dbg !494
  store i32 %113, ptr %111, align 4, !dbg !495
  %114 = icmp sgt i32 %112, 59, !dbg !496
  br i1 %114, label %115, label %313, !dbg !497

115:                                              ; preds = %110
  store i32 14, ptr %8, align 4, !dbg !498
  store i32 0, ptr %111, align 4, !dbg !500
  br label %313, !dbg !501

116:                                              ; preds = %1
  %117 = load i32, ptr @gSimPopoCount, align 4, !dbg !502
  %118 = load i32, ptr @gSimPopoRank, align 4, !dbg !503
  %119 = sext i32 %118 to i64, !dbg !504
  %120 = getelementptr inbounds %struct.USimTrain, ptr @gSimTrain2, i64 %119, !dbg !504
  %121 = load i32, ptr %120, align 8, !dbg !505
  %122 = icmp slt i32 %117, %121, !dbg !506
  br i1 %122, label %125, label %123, !dbg !507

123:                                              ; preds = %116
  store i32 16, ptr %8, align 4, !dbg !508
  %124 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !510
  store i32 0, ptr %124, align 4, !dbg !511
  tail call void @SimPopo_CursorOn(ptr noundef nonnull %0) #5, !dbg !512
  br label %313, !dbg !513

125:                                              ; preds = %116
  %126 = tail call i32 @Rand_Range(i32 noundef 256) #4, !dbg !514
  %127 = icmp slt i32 %126, 170, !dbg !516
  br i1 %127, label %128, label %130, !dbg !517

128:                                              ; preds = %125
  %129 = tail call i32 @Rand_Range(i32 noundef 5) #4, !dbg !518
  br label %132, !dbg !520

130:                                              ; preds = %125
  %131 = load i32, ptr @gSimPopoTarget, align 4, !dbg !521
  br label %132

132:                                              ; preds = %130, %128
  %133 = phi i32 [ %131, %130 ], [ %129, %128 ], !dbg !523
  store i32 %133, ptr @gSimPopoA, align 4, !dbg !523
  br label %134, !dbg !524

134:                                              ; preds = %134, %132
  %135 = tail call i32 @Rand_Range(i32 noundef 5) #4, !dbg !525
  store i32 %135, ptr @gSimPopoB, align 4, !dbg !527
  %136 = load i32, ptr @gSimPopoA, align 4, !dbg !528
  %137 = icmp eq i32 %136, %135, !dbg !529
  %138 = load i32, ptr @gSimPopoTarget, align 4, !dbg !530
  %139 = icmp eq i32 %135, %138, !dbg !530
  %140 = select i1 %137, i1 true, i1 %139, !dbg !530
  br i1 %140, label %134, label %141, !dbg !531, !llvm.loop !532

141:                                              ; preds = %134
  %142 = icmp slt i32 %135, %136, !dbg !534
  br i1 %142, label %143, label %144, !dbg !535

143:                                              ; preds = %141
    #dbg_value(i32 %136, !303, !DIExpression(), !536)
  store i32 %135, ptr @gSimPopoA, align 4, !dbg !537
  store i32 %136, ptr @gSimPopoB, align 4, !dbg !538
  br label %144, !dbg !539

144:                                              ; preds = %143, %141
  %145 = load i32, ptr %8, align 4, !dbg !540
  %146 = add nsw i32 %145, 1, !dbg !541
  store i32 %146, ptr %8, align 4, !dbg !542
  %147 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !543
  store i32 0, ptr %147, align 4, !dbg !544
  %148 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 30) #4, !dbg !545
  %149 = load i32, ptr @gSimPopoCount, align 4, !dbg !546
  %150 = add nsw i32 %149, 1, !dbg !547
  store i32 %150, ptr @gSimPopoCount, align 4, !dbg !548
  br label %313

151:                                              ; preds = %1
  %152 = load i32, ptr @gSimPopoA, align 4, !dbg !549
  %153 = load i32, ptr @gSimPopoB, align 4, !dbg !551
  %154 = tail call i32 @SimPopo_Swap(ptr noundef nonnull %0, i32 noundef %152, i32 noundef %153) #5, !dbg !552
  %155 = icmp eq i32 %154, 0, !dbg !553
  br i1 %155, label %313, label %156, !dbg !554

156:                                              ; preds = %151
  store i32 14, ptr %8, align 4, !dbg !555
  %157 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !557
  store i32 0, ptr %157, align 4, !dbg !558
  br label %313, !dbg !559

158:                                              ; preds = %1
  %159 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPad, i64 396), align 4, !dbg !560
    #dbg_value(i32 %159, !299, !DIExpression(DW_OP_constu, 512, DW_OP_and, DW_OP_stack_value), !314)
  %160 = and i32 %159, 512, !dbg !561
    #dbg_value(i32 %160, !299, !DIExpression(), !314)
  %161 = icmp eq i32 %160, 0, !dbg !562
  br i1 %161, label %176, label %162, !dbg !564

162:                                              ; preds = %158
  %163 = getelementptr inbounds nuw i8, ptr %0, i64 1368, !dbg !565
  %164 = getelementptr inbounds nuw i8, ptr %0, i64 1424, !dbg !568
  %165 = load i32, ptr %164, align 4, !dbg !568
  %166 = sext i32 %165 to i64, !dbg !569
  %167 = getelementptr inbounds i32, ptr %163, i64 %166, !dbg !569
  %168 = load i32, ptr %167, align 4, !dbg !569
  %169 = load i32, ptr @gSimPopoTarget, align 4, !dbg !570
  %170 = icmp eq i32 %168, %169, !dbg !571
  br i1 %170, label %171, label %172, !dbg !572

171:                                              ; preds = %162
  store i32 1, ptr @gSimPopoWon, align 4, !dbg !573
  br label %172, !dbg !575

172:                                              ; preds = %171, %162
  tail call void @SimDay_Cmd(i32 noundef 49) #4, !dbg !576
  %173 = load i32, ptr %8, align 4, !dbg !577
  %174 = add nsw i32 %173, 1, !dbg !578
  store i32 %174, ptr %8, align 4, !dbg !579
  %175 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !580
  store i32 0, ptr %175, align 4, !dbg !581
  br label %313, !dbg !582

176:                                              ; preds = %158
  %177 = icmp eq i32 %6, 0, !dbg !583
  br i1 %177, label %193, label %178, !dbg !585

178:                                              ; preds = %176
  tail call void @SimPopo_CursorOff(ptr noundef nonnull %0) #5, !dbg !586
  %179 = getelementptr inbounds nuw i8, ptr %0, i64 1368, !dbg !588
  %180 = getelementptr inbounds nuw i8, ptr %0, i64 1424, !dbg !589
  %181 = load i32, ptr %180, align 4, !dbg !589
  %182 = sext i32 %181 to i64, !dbg !590
  %183 = getelementptr inbounds i32, ptr %179, i64 %182, !dbg !590
  %184 = load i32, ptr %183, align 4, !dbg !591
  %185 = add nsw i32 %184, -1, !dbg !592
  store i32 %185, ptr %183, align 4, !dbg !593
  %186 = load i32, ptr %180, align 4, !dbg !594
  %187 = sext i32 %186 to i64, !dbg !596
  %188 = getelementptr inbounds i32, ptr %179, i64 %187, !dbg !596
  %189 = load i32, ptr %188, align 4, !dbg !596
  %190 = icmp slt i32 %189, 0, !dbg !597
  br i1 %190, label %191, label %192, !dbg !598

191:                                              ; preds = %178
  store i32 4, ptr %188, align 4, !dbg !599
  br label %192, !dbg !601

192:                                              ; preds = %191, %178
  tail call void @SimPopo_CursorOn(ptr noundef nonnull %0) #5, !dbg !602
  br label %313, !dbg !603

193:                                              ; preds = %176
  %194 = icmp eq i32 %7, 0, !dbg !604
  br i1 %194, label %313, label %195, !dbg !606

195:                                              ; preds = %193
  tail call void @SimPopo_CursorOff(ptr noundef nonnull %0) #5, !dbg !607
  %196 = getelementptr inbounds nuw i8, ptr %0, i64 1368, !dbg !609
  %197 = getelementptr inbounds nuw i8, ptr %0, i64 1424, !dbg !610
  %198 = load i32, ptr %197, align 4, !dbg !610
  %199 = sext i32 %198 to i64, !dbg !611
  %200 = getelementptr inbounds i32, ptr %196, i64 %199, !dbg !611
  %201 = load i32, ptr %200, align 4, !dbg !612
  %202 = add nsw i32 %201, 1, !dbg !613
  store i32 %202, ptr %200, align 4, !dbg !614
  %203 = load i32, ptr %197, align 4, !dbg !615
  %204 = sext i32 %203 to i64, !dbg !617
  %205 = getelementptr inbounds i32, ptr %196, i64 %204, !dbg !617
  %206 = load i32, ptr %205, align 4, !dbg !617
  %207 = icmp sgt i32 %206, 4, !dbg !618
  br i1 %207, label %208, label %209, !dbg !619

208:                                              ; preds = %195
  store i32 0, ptr %205, align 4, !dbg !620
  br label %209, !dbg !622

209:                                              ; preds = %208, %195
  tail call void @SimPopo_CursorOn(ptr noundef nonnull %0) #5, !dbg !623
  br label %313, !dbg !624

210:                                              ; preds = %1
  %211 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !625
  %212 = load i32, ptr %211, align 4, !dbg !625
  %213 = and i32 %212, 4, !dbg !627
  %214 = icmp eq i32 %213, 0, !dbg !628
  br i1 %214, label %313, label %215, !dbg !629

215:                                              ; preds = %210
  store i32 18, ptr %8, align 4, !dbg !630
  %216 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !632
  store i32 0, ptr %216, align 4, !dbg !633
  br label %313, !dbg !634

217:                                              ; preds = %1
  %218 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !635
  %219 = load i32, ptr %218, align 4, !dbg !637
  %220 = add nsw i32 %219, 1, !dbg !638
  store i32 %220, ptr %218, align 4, !dbg !639
  %221 = icmp sgt i32 %219, 29, !dbg !640
  br i1 %221, label %222, label %313, !dbg !641

222:                                              ; preds = %217
  %223 = load i32, ptr @gSimPopoWon, align 4, !dbg !642
  %224 = icmp eq i32 %223, 0, !dbg !645
  %225 = select i1 %224, i32 51, i32 50
  %226 = select i1 %224, i32 32, i32 31
  tail call void @SimDay_Cmd(i32 noundef %225) #4, !dbg !646
  %227 = tail call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef %226) #4, !dbg !646
  %228 = load i32, ptr %8, align 4, !dbg !647
  %229 = add nsw i32 %228, 1, !dbg !648
  store i32 %229, ptr %8, align 4, !dbg !649
  store i32 0, ptr %218, align 4, !dbg !650
  br label %313, !dbg !651

230:                                              ; preds = %1
  %231 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !652
  %232 = load i32, ptr %231, align 4, !dbg !652
  %233 = and i32 %232, 2, !dbg !654
  %234 = icmp eq i32 %233, 0, !dbg !655
  br i1 %234, label %313, label %235, !dbg !656

235:                                              ; preds = %230
  tail call void @StreamSe_Stop(i32 noundef 0) #4, !dbg !657
  tail call void @SimDay_PlayBgm() #4, !dbg !659
  tail call void @SimDay_Cmd(i32 noundef 52) #4, !dbg !660
  %236 = load i32, ptr %8, align 4, !dbg !661
  %237 = add nsw i32 %236, 1, !dbg !662
  store i32 %237, ptr %8, align 4, !dbg !663
  %238 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !664
  store i32 0, ptr %238, align 4, !dbg !665
  br label %313, !dbg !666

239:                                              ; preds = %1
  %240 = getelementptr inbounds nuw i8, ptr %0, i64 176, !dbg !667
  %241 = load i32, ptr %240, align 4, !dbg !667
  %242 = and i32 %241, 32, !dbg !669
  %243 = icmp eq i32 %242, 0, !dbg !670
  br i1 %243, label %313, label %244, !dbg !671

244:                                              ; preds = %239
  tail call void @SimDay_Cmd(i32 noundef 53) #4, !dbg !672
  %245 = load i32, ptr @gSimPopoWon, align 4, !dbg !674
  %246 = icmp eq i32 %245, 0, !dbg !676
  br i1 %246, label %251, label %247, !dbg !677

247:                                              ; preds = %244
  %248 = load i32, ptr %8, align 4, !dbg !678
  %249 = add nsw i32 %248, 1, !dbg !680
  store i32 %249, ptr %8, align 4, !dbg !681
  %250 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !682
  store i32 0, ptr %250, align 4, !dbg !683
  br label %313, !dbg !684

251:                                              ; preds = %244
  store i32 23, ptr %8, align 4, !dbg !685
  %252 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !687
  store i32 0, ptr %252, align 4, !dbg !688
  br label %313

253:                                              ; preds = %1
  %254 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !689
  store i32 203, ptr %254, align 4, !dbg !690
  %255 = load i32, ptr @gSimPopoRank, align 4, !dbg !691
  %256 = sext i32 %255 to i64, !dbg !692
  %257 = getelementptr inbounds %struct.USimTrain, ptr @gSimTrain2, i64 %256, !dbg !692
  %258 = getelementptr inbounds nuw i8, ptr %257, i64 12, !dbg !693
  %259 = load i32, ptr %258, align 4, !dbg !693
  tail call void @SimDay_AddChange(i32 noundef 1, i32 noundef %259) #4, !dbg !694
  %260 = load i32, ptr @gSimPopoRank, align 4, !dbg !695
  %261 = sext i32 %260 to i64, !dbg !696
  %262 = getelementptr inbounds %struct.USimTrain, ptr @gSimTrain2, i64 %261, !dbg !696
  %263 = getelementptr inbounds nuw i8, ptr %262, i64 8, !dbg !697
  %264 = load i32, ptr %263, align 8, !dbg !697
  tail call void @SimDay_AddChange(i32 noundef 3, i32 noundef %264) #4, !dbg !698
  tail call void @SimDay_Cmd(i32 noundef 26) #4, !dbg !699
  %265 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !700
  %266 = load i32, ptr %265, align 4, !dbg !701
  %267 = or i32 %266, 128, !dbg !702
  store i32 %267, ptr %265, align 4, !dbg !703
  %268 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !704
  store i32 0, ptr %268, align 4, !dbg !705
  %269 = load i32, ptr %8, align 4, !dbg !706
  %270 = add nsw i32 %269, 1, !dbg !707
  store i32 %270, ptr %8, align 4, !dbg !708
  br label %313, !dbg !709

271:                                              ; preds = %1
  %272 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !710
  store i32 204, ptr %272, align 4, !dbg !711
  %273 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !712
  %274 = load i32, ptr %273, align 4, !dbg !713
  %275 = or i32 %274, 128, !dbg !714
  store i32 %275, ptr %273, align 4, !dbg !715
  store i32 27, ptr %8, align 4, !dbg !716
  %276 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !717
  store i32 0, ptr %276, align 4, !dbg !718
  br label %313, !dbg !719

277:                                              ; preds = %1
  %278 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !720
  store i32 205, ptr %278, align 4, !dbg !721
  %279 = load i32, ptr @gSimPopoRank, align 4, !dbg !722
  %280 = sext i32 %279 to i64, !dbg !723
  %281 = getelementptr inbounds %struct.USimTrain, ptr @gSimTrain2, i64 %280, !dbg !723
  %282 = getelementptr inbounds nuw i8, ptr %281, i64 16, !dbg !724
  %283 = load i32, ptr %282, align 8, !dbg !724
  tail call void @SimDay_AddChange(i32 noundef 1, i32 noundef %283) #4, !dbg !725
  tail call void @SimDay_Cmd(i32 noundef 26) #4, !dbg !726
  %284 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !727
  %285 = load i32, ptr %284, align 4, !dbg !728
  %286 = or i32 %285, 128, !dbg !729
  store i32 %286, ptr %284, align 4, !dbg !730
  %287 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !731
  store i32 0, ptr %287, align 4, !dbg !732
  store i32 27, ptr %8, align 4, !dbg !733
  br label %313, !dbg !734

288:                                              ; preds = %1
  %289 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !735
  store i32 200, ptr %289, align 4, !dbg !736
  %290 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !737
  %291 = load i32, ptr %290, align 4, !dbg !738
  %292 = or i32 %291, 128, !dbg !739
  store i32 %292, ptr %290, align 4, !dbg !740
  store i32 25, ptr %8, align 4, !dbg !741
  %293 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !742
  store i32 0, ptr %293, align 4, !dbg !743
  br label %313, !dbg !744

294:                                              ; preds = %1
  %295 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !745
  store i32 -1, ptr %295, align 4, !dbg !746
  tail call void @SimDay_Cmd(i32 noundef 7) #4, !dbg !747
  %296 = load i32, ptr %8, align 4, !dbg !748
  %297 = add nsw i32 %296, 1, !dbg !749
  store i32 %297, ptr %8, align 4, !dbg !750
  %298 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !751
  store i32 0, ptr %298, align 4, !dbg !752
  br label %313, !dbg !753

299:                                              ; preds = %1
  %300 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !754
  store i32 99, ptr %300, align 4, !dbg !755
  %301 = tail call i32 @Rand_Range(i32 noundef 3) #4, !dbg !756
  %302 = sub nsw i32 0, %301, !dbg !757
    #dbg_value(i32 %302, !309, !DIExpression(), !758)
  tail call void @SimDay_AddChange(i32 noundef 0, i32 noundef %302) #4, !dbg !759
  %303 = tail call i32 @Rand_Range(i32 noundef 3) #4, !dbg !760
  %304 = sub nsw i32 0, %303, !dbg !761
    #dbg_value(i32 %304, !311, !DIExpression(), !762)
  tail call void @SimDay_AddChange(i32 noundef 1, i32 noundef %304) #4, !dbg !763
  tail call void @SimDay_Cmd(i32 noundef 26) #4, !dbg !764
  %305 = getelementptr inbounds nuw i8, ptr %0, i64 1360, !dbg !765
  %306 = load i32, ptr %305, align 4, !dbg !766
  %307 = or i32 %306, 128, !dbg !767
  store i32 %307, ptr %305, align 4, !dbg !768
  %308 = getelementptr inbounds nuw i8, ptr %0, i64 2924, !dbg !769
  store i32 0, ptr %308, align 4, !dbg !770
  %309 = load i32, ptr %8, align 4, !dbg !771
  %310 = add nsw i32 %309, 1, !dbg !772
  store i32 %310, ptr %8, align 4, !dbg !773
  br label %313, !dbg !774

311:                                              ; preds = %1
    #dbg_value(i32 1, !297, !DIExpression(), !314)
  %312 = getelementptr inbounds nuw i8, ptr %0, i64 1440, !dbg !775
  store i32 -1, ptr %312, align 4, !dbg !776
  br label %313, !dbg !777

313:                                              ; preds = %239, %251, %247, %230, %235, %217, %222, %210, %215, %172, %193, %209, %192, %151, %156, %123, %144, %110, %115, %103, %108, %95, %100, %87, %92, %78, %83, %53, %55, %1, %311, %299, %294, %288, %277, %271, %253, %73, %67, %44, %36, %29, %24, %15, %10
  %314 = phi i32 [ 0, %1 ], [ 0, %10 ], [ 0, %15 ], [ 0, %24 ], [ 0, %29 ], [ 0, %36 ], [ 0, %44 ], [ 0, %53 ], [ 0, %55 ], [ 0, %67 ], [ 0, %73 ], [ 0, %83 ], [ 0, %78 ], [ 0, %92 ], [ 0, %87 ], [ 0, %100 ], [ 0, %95 ], [ 0, %108 ], [ 0, %103 ], [ 0, %115 ], [ 0, %110 ], [ 0, %123 ], [ 0, %144 ], [ 0, %156 ], [ 0, %151 ], [ 0, %172 ], [ 0, %192 ], [ 0, %209 ], [ 0, %193 ], [ 0, %215 ], [ 0, %210 ], [ 0, %222 ], [ 0, %217 ], [ 0, %235 ], [ 0, %230 ], [ 0, %247 ], [ 0, %251 ], [ 0, %239 ], [ 0, %253 ], [ 0, %271 ], [ 0, %277 ], [ 0, %288 ], [ 0, %294 ], [ 0, %299 ], [ 1, %311 ], !dbg !314
    #dbg_value(i32 %314, !297, !DIExpression(), !314)
  %315 = getelementptr inbounds nuw i8, ptr %0, i64 164, !dbg !778
    #dbg_value(ptr addrspace(271) %337, !301, !DIExpression(), !314)
  call void @Flash_FindLabel(ptr noundef nonnull %315, ptr noundef null, ptr noundef nonnull @.str.2, ptr noundef nonnull %2) #4, !dbg !779
  %316 = load i32, ptr @gSimPopoTarget, align 4, !dbg !780
  %317 = sext i32 %316 to i64, !dbg !781
  %318 = getelementptr inbounds i32, ptr @sSimPopoX, i64 %317, !dbg !781
  %319 = load i32, ptr %318, align 4, !dbg !781
  call void @Flash_ClipSetOffset(ptr noundef nonnull %315, ptr noundef nonnull %2, i32 noundef %319, i32 noundef 0) #4, !dbg !782
  %320 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !783
  store i32 128, ptr %320, align 4, !dbg !784, !DIAssignID !785
    #dbg_assign(i32 128, !287, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !785, ptr %320, !DIExpression(), !314)
  %321 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !786
  store i32 512, ptr %321, align 4, !dbg !787, !DIAssignID !788
    #dbg_assign(i32 512, !287, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !788, ptr %321, !DIExpression(), !314)
  %322 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !789
  store i32 256, ptr %322, align 4, !dbg !790, !DIAssignID !791
    #dbg_assign(i32 256, !287, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !791, ptr %322, !DIExpression(), !314)
  store i32 0, ptr %3, align 4, !dbg !792, !DIAssignID !793
    #dbg_assign(i32 0, !287, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !793, ptr %3, !DIExpression(), !314)
  call void @Flash_FindLabel(ptr noundef nonnull %315, ptr noundef null, ptr noundef nonnull @.str.3, ptr noundef nonnull %2) #4, !dbg !794
  call void @Flash_ClipSetUv(ptr noundef nonnull %315, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !795
    #dbg_value(i32 0, !302, !DIExpression(), !314)
  br label %323, !dbg !796

323:                                              ; preds = %313, %323
  %324 = phi i32 [ 0, %313 ], [ %334, %323 ]
    #dbg_value(i32 %324, !302, !DIExpression(), !314)
  %325 = load i32, ptr @gSimPopoTarget, align 4, !dbg !797
  %326 = icmp eq i32 %324, %325, !dbg !801
    #dbg_assign(i32 0, !287, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !802, ptr %320, !DIExpression(), !314)
    #dbg_assign(i32 0, !287, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !802, ptr %320, !DIExpression(), !314)
    #dbg_assign(i32 64, !287, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !803, ptr %322, !DIExpression(), !314)
    #dbg_assign(i32 64, !287, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !803, ptr %322, !DIExpression(), !314)
  %327 = select i1 %326, i32 0, i32 64
  %328 = select i1 %326, i32 64, i32 128
  store i32 %327, ptr %3, align 4, !dbg !804, !DIAssignID !805
  store i32 0, ptr %320, align 4, !dbg !804, !DIAssignID !802
  store i32 %328, ptr %321, align 4, !dbg !804, !DIAssignID !806
  store i32 64, ptr %322, align 4, !dbg !804, !DIAssignID !803
  %329 = call i32 (ptr, ptr, ...) @sprintf(ptr noundef nonnull %4, ptr noundef nonnull @sSimPopoClip, i32 noundef %324) #4, !dbg !807
  call void @Flash_FindLabel(ptr noundef nonnull %315, ptr noundef nonnull %4, ptr noundef nonnull @.str.4, ptr noundef nonnull %2) #4, !dbg !808
  call void @Flash_ClipSetUv(ptr noundef nonnull %315, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !809
  %330 = load i32, ptr @gSimPopoTarget, align 4, !dbg !810
  %331 = icmp eq i32 %324, %330, !dbg !812
  %332 = select i1 %331, i32 64, i32 0, !dbg !813
  %333 = select i1 %331, i32 128, i32 64, !dbg !813
  store i32 %332, ptr %3, align 4, !dbg !814, !DIAssignID !815
  store i32 0, ptr %320, align 4, !dbg !814, !DIAssignID !816
  store i32 %333, ptr %321, align 4, !dbg !814, !DIAssignID !817
  store i32 128, ptr %322, align 4, !dbg !814, !DIAssignID !818
  call void @Flash_FindLabel(ptr noundef nonnull %315, ptr noundef nonnull %4, ptr noundef nonnull @.str.5, ptr noundef nonnull %2) #4, !dbg !819
  call void @Flash_ClipSetUv(ptr noundef nonnull %315, ptr noundef nonnull %2, ptr noundef nonnull %3) #4, !dbg !820
  %334 = add nuw nsw i32 %324, 1, !dbg !821
    #dbg_value(i32 %334, !302, !DIExpression(), !314)
  %335 = icmp eq i32 %334, 5, !dbg !822
  br i1 %335, label %336, label %323, !dbg !823, !llvm.loop !824

336:                                              ; preds = %323
  %337 = addrspacecast ptr %315 to ptr addrspace(271), !dbg !827
  %338 = getelementptr inbounds nuw i8, ptr addrspace(271) %337, i32 16, !dbg !828
  %339 = load i32, ptr addrspace(271) %338, align 4, !dbg !828
  %340 = and i32 %339, 1, !dbg !830
  %341 = icmp eq i32 %340, 0, !dbg !831
  br i1 %341, label %344, label %342, !dbg !832

342:                                              ; preds = %336
  %343 = call i32 @Snd_PlaySe(i32 noundef 2, i32 noundef 60) #4, !dbg !833
  br label %344, !dbg !835

344:                                              ; preds = %342, %336
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #3, !dbg !836
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #3, !dbg !836
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #3, !dbg !836
  ret i32 %314, !dbg !837
}

; Function Attrs: noimplicitfloat
declare !dbg !838 dso_local void @SimDay_Cmd(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !841 dso_local i32 @Snd_PlaySe(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !844 dso_local i32 @Rand_Range(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !847 dso_local void @StreamSe_PlayDefault(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !850 dso_local void @Bgm_Stop() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !853 dso_local void @StreamSe_Stop(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !854 dso_local void @SimDay_PlayBgm() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !855 dso_local void @SimDay_AddChange(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !856 dso_local void @Flash_ClipSetUv(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #5 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!52, !53, !54, !55, !56, !57, !58}
!llvm.ident = !{!59}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "sSimPopoSpeed", scope: !2, file: !7, line: 15, type: !49, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, globals: !4, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/port/build/gen/src/src/menu/menu_u_d.c", directory: "/src")
!4 = !{!5, !12, !17, !22, !27, !29, !0, !34, !43}
!5 = !DIGlobalVariableExpression(var: !6, expr: !DIExpression())
!6 = distinct !DIGlobalVariable(scope: null, file: !7, line: 80, type: !8, isLocal: true, isDefinition: true)
!7 = !DIFile(filename: "port/build/gen/src/src/menu/menu_u_d.c", directory: "/src")
!8 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 120, elements: !10)
!9 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!10 = !{!11}
!11 = !DISubrange(count: 15)
!12 = !DIGlobalVariableExpression(var: !13, expr: !DIExpression())
!13 = distinct !DIGlobalVariable(scope: null, file: !7, line: 91, type: !14, isLocal: true, isDefinition: true)
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 112, elements: !15)
!15 = !{!16}
!16 = !DISubrange(count: 14)
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !7, line: 378, type: !19, isLocal: true, isDefinition: true)
!19 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 136, elements: !20)
!20 = !{!21}
!21 = !DISubrange(count: 17)
!22 = !DIGlobalVariableExpression(var: !23, expr: !DIExpression())
!23 = distinct !DIGlobalVariable(scope: null, file: !7, line: 384, type: !24, isLocal: true, isDefinition: true)
!24 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 104, elements: !25)
!25 = !{!26}
!26 = !DISubrange(count: 13)
!27 = !DIGlobalVariableExpression(var: !28, expr: !DIExpression())
!28 = distinct !DIGlobalVariable(scope: null, file: !7, line: 399, type: !14, isLocal: true, isDefinition: true)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !7, line: 412, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 128, elements: !32)
!32 = !{!33}
!33 = !DISubrange(count: 16)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(name: "sSimPopoX", scope: !2, file: !7, line: 14, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 160, elements: !41)
!37 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !38)
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !39, line: 17, baseType: !40)
!39 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!40 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!41 = !{!42}
!42 = !DISubrange(count: 5)
!43 = !DIGlobalVariableExpression(var: !44, expr: !DIExpression())
!44 = distinct !DIGlobalVariable(name: "sSimPopoClip", scope: !2, file: !7, line: 17, type: !45, isLocal: true, isDefinition: true, align: 64)
!45 = !DICompositeType(tag: DW_TAG_array_type, baseType: !46, size: 96, elements: !47)
!46 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !9)
!47 = !{!48}
!48 = !DISubrange(count: 12)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 96, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 3)
!52 = !{i32 7, !"Dwarf Version", i32 4}
!53 = !{i32 2, !"Debug Info Version", i32 3}
!54 = !{i32 1, !"wchar_size", i32 2}
!55 = !{i32 8, !"PIC Level", i32 2}
!56 = !{i32 7, !"uwtable", i32 2}
!57 = !{i32 1, !"MaxTLSAlign", i32 65536}
!58 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!59 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!60 = distinct !DISubprogram(name: "SimPopo_Swap", scope: !7, file: !7, line: 20, type: !61, scopeLine: 20, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !132, keyInstructions: true)
!61 = !DISubroutineType(types: !62)
!62 = !{!38, !63, !38, !38}
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!64 = !DIDerivedType(tag: DW_TAG_typedef, name: "USimDay", file: !65, line: 44, baseType: !66)
!65 = !DIFile(filename: "include/menu/menu_u.h", directory: "/src")
!66 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "USimDay", file: !65, line: 17, size: 23680, elements: !67)
!67 = !{!68, !74, !96, !100, !101, !102, !104, !105, !106, !107, !111, !112, !113, !114, !115, !116, !118, !122, !123, !124, !125, !126, !127, !128, !129, !131}
!68 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !66, file: !65, line: 18, baseType: !69, size: 256)
!69 = !DICompositeType(tag: DW_TAG_array_type, baseType: !70, size: 256, elements: !72)
!70 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !39, line: 14, baseType: !71)
!71 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!72 = !{!73}
!73 = !DISubrange(count: 32)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !66, file: !65, line: 19, baseType: !75, size: 2464, offset: 256)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !76, size: 2464, elements: !94)
!76 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlash", file: !77, line: 27, baseType: !78)
!77 = !DIFile(filename: "include/menu/menu_a.h", directory: "/src")
!78 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlash", file: !77, line: 20, size: 352, elements: !79)
!79 = !{!80, !82, !85, !88, !89, !90}
!80 = !DIDerivedType(tag: DW_TAG_member, name: "data", scope: !78, file: !77, line: 21, baseType: !81, size: 32)
!81 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !70, size: 32)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !78, file: !77, line: 22, baseType: !83, size: 32, offset: 32)
!83 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !84, size: 32)
!84 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!85 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !78, file: !77, line: 23, baseType: !86, size: 32, offset: 64)
!86 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !39, line: 18, baseType: !87)
!87 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!88 = !DIDerivedType(tag: DW_TAG_member, name: "trig", scope: !78, file: !77, line: 24, baseType: !86, size: 32, offset: 96)
!89 = !DIDerivedType(tag: DW_TAG_member, name: "se", scope: !78, file: !77, line: 25, baseType: !86, size: 32, offset: 128)
!90 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !78, file: !77, line: 26, baseType: !91, size: 192, offset: 160)
!91 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 192, elements: !92)
!92 = !{!93}
!93 = !DISubrange(count: 6)
!94 = !{!95}
!95 = !DISubrange(count: 7)
!96 = !DIDerivedType(tag: DW_TAG_member, name: "unk154", scope: !66, file: !65, line: 20, baseType: !97, size: 8160, offset: 2720)
!97 = !DICompositeType(tag: DW_TAG_array_type, baseType: !70, size: 8160, elements: !98)
!98 = !{!99}
!99 = !DISubrange(count: 1020)
!100 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !66, file: !65, line: 21, baseType: !38, size: 32, offset: 10880)
!101 = !DIDerivedType(tag: DW_TAG_member, name: "unk554", scope: !66, file: !65, line: 22, baseType: !38, size: 32, offset: 10912)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !66, file: !65, line: 23, baseType: !103, size: 416, offset: 10944)
!103 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 416, elements: !25)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !66, file: !65, line: 24, baseType: !38, size: 32, offset: 11360)
!105 = !DIDerivedType(tag: DW_TAG_member, name: "state", scope: !66, file: !65, line: 25, baseType: !38, size: 32, offset: 11392)
!106 = !DIDerivedType(tag: DW_TAG_member, name: "prevState", scope: !66, file: !65, line: 26, baseType: !38, size: 32, offset: 11424)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "unk598", scope: !66, file: !65, line: 27, baseType: !108, size: 64, offset: 11456)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 64, elements: !109)
!109 = !{!110}
!110 = !DISubrange(count: 2)
!111 = !DIDerivedType(tag: DW_TAG_member, name: "msgLine", scope: !66, file: !65, line: 28, baseType: !38, size: 32, offset: 11520)
!112 = !DIDerivedType(tag: DW_TAG_member, name: "menuText", scope: !66, file: !65, line: 29, baseType: !38, size: 32, offset: 11552)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "bgm", scope: !66, file: !65, line: 30, baseType: !38, size: 32, offset: 11584)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unk5AC", scope: !66, file: !65, line: 31, baseType: !38, size: 32, offset: 11616)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "day", scope: !66, file: !65, line: 32, baseType: !38, size: 32, offset: 11648)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "preview", scope: !66, file: !65, line: 33, baseType: !117, size: 160, offset: 11680)
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 160, elements: !41)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "unk5C8", scope: !66, file: !65, line: 34, baseType: !119, size: 11488, offset: 11840)
!119 = !DICompositeType(tag: DW_TAG_array_type, baseType: !70, size: 11488, elements: !120)
!120 = !{!121}
!121 = !DISubrange(count: 1436)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "event", scope: !66, file: !65, line: 35, baseType: !38, size: 32, offset: 23328)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "seq", scope: !66, file: !65, line: 36, baseType: !38, size: 32, offset: 23360)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "seqTimer", scope: !66, file: !65, line: 37, baseType: !38, size: 32, offset: 23392)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "lastEvent", scope: !66, file: !65, line: 38, baseType: !38, size: 32, offset: 23424)
!126 = !DIDerivedType(tag: DW_TAG_member, name: "repeat", scope: !66, file: !65, line: 39, baseType: !38, size: 32, offset: 23456)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "faceA", scope: !66, file: !65, line: 40, baseType: !38, size: 32, offset: 23488)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "faceB", scope: !66, file: !65, line: 41, baseType: !38, size: 32, offset: 23520)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "rank", scope: !66, file: !65, line: 42, baseType: !130, size: 96, offset: 23552)
!130 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 96, elements: !50)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unkB8C", scope: !66, file: !65, line: 43, baseType: !38, size: 32, offset: 23648)
!132 = !{!133, !134, !135, !136, !142, !146, !147, !148}
!133 = !DILocalVariable(name: "day", arg: 1, scope: !60, file: !7, line: 20, type: !63)
!134 = !DILocalVariable(name: "a", arg: 2, scope: !60, file: !7, line: 20, type: !38)
!135 = !DILocalVariable(name: "b", arg: 3, scope: !60, file: !7, line: 20, type: !38)
!136 = !DILocalVariable(name: "ref", scope: !60, file: !7, line: 21, type: !137)
!137 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashRef", file: !77, line: 35, baseType: !138)
!138 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashRef", file: !77, line: 32, size: 64, elements: !139)
!139 = !{!140, !141}
!140 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !138, file: !77, line: 33, baseType: !38, size: 32)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "more", scope: !138, file: !77, line: 34, baseType: !38, size: 32, offset: 32)
!142 = !DILocalVariable(name: "name", scope: !60, file: !7, line: 22, type: !143)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !9, size: 512, elements: !144)
!144 = !{!145}
!145 = !DISubrange(count: 64)
!146 = !DILocalVariable(name: "done", scope: !60, file: !7, line: 23, type: !38)
!147 = !DILocalVariable(name: "d", scope: !60, file: !7, line: 24, type: !38)
!148 = !DILocalVariable(name: "flash", scope: !60, file: !7, line: 25, type: !149)
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 32)
!150 = distinct !DIAssignID()
!151 = !DILocation(line: 0, scope: !60)
!152 = distinct !DIAssignID()
!153 = !DILocation(line: 21, column: 5, scope: !60)
!154 = !DILocation(line: 22, column: 5, scope: !60)
!155 = !DILocation(line: 27, column: 13, scope: !60, atomGroup: 2, atomRank: 2)
!156 = !DILocation(line: 27, column: 5, scope: !60, atomGroup: 2, atomRank: 1)
!157 = !DILocation(line: 29, column: 37, scope: !158)
!158 = distinct !DILexicalBlock(scope: !60, file: !7, line: 27, column: 28)
!159 = !DILocation(line: 29, column: 23, scope: !158)
!160 = !DILocation(line: 29, column: 20, scope: !158)
!161 = !DILocation(line: 29, column: 20, scope: !158, atomGroup: 3, atomRank: 2)
!162 = !DILocation(line: 29, column: 20, scope: !158, atomGroup: 3, atomRank: 1)
!163 = !DILocation(line: 30, column: 24, scope: !164, atomGroup: 4, atomRank: 2)
!164 = distinct !DILexicalBlock(scope: !158, file: !7, line: 30, column: 13)
!165 = !DILocation(line: 30, column: 24, scope: !164, atomGroup: 4, atomRank: 1)
!166 = !DILocation(line: 31, column: 27, scope: !167, atomGroup: 5, atomRank: 1)
!167 = distinct !DILexicalBlock(scope: !164, file: !7, line: 30, column: 33)
!168 = !DILocation(line: 32, column: 24, scope: !167, atomGroup: 6, atomRank: 1)
!169 = !DILocation(line: 33, column: 9, scope: !167)
!170 = !DILocation(line: 36, column: 13, scope: !158)
!171 = !DILocation(line: 36, column: 28, scope: !158)
!172 = !DILocation(line: 36, column: 26, scope: !158, atomGroup: 8, atomRank: 2)
!173 = !DILocation(line: 37, column: 37, scope: !158)
!174 = !DILocation(line: 37, column: 23, scope: !158)
!175 = !DILocation(line: 37, column: 20, scope: !158)
!176 = !DILocation(line: 37, column: 20, scope: !158, atomGroup: 9, atomRank: 2)
!177 = !DILocation(line: 37, column: 20, scope: !158, atomGroup: 9, atomRank: 1)
!178 = !DILocation(line: 38, column: 24, scope: !179, atomGroup: 10, atomRank: 2)
!179 = distinct !DILexicalBlock(scope: !158, file: !7, line: 38, column: 13)
!180 = !DILocation(line: 38, column: 24, scope: !179, atomGroup: 10, atomRank: 1)
!181 = !DILocation(line: 39, column: 24, scope: !182, atomGroup: 11, atomRank: 1)
!182 = distinct !DILexicalBlock(scope: !179, file: !7, line: 38, column: 30)
!183 = !DILocation(line: 40, column: 27, scope: !182, atomGroup: 12, atomRank: 1)
!184 = !DILocation(line: 41, column: 9, scope: !182)
!185 = !DILocation(line: 44, column: 37, scope: !158)
!186 = !DILocation(line: 44, column: 23, scope: !158)
!187 = !DILocation(line: 44, column: 20, scope: !158)
!188 = !DILocation(line: 44, column: 20, scope: !158, atomGroup: 14, atomRank: 2)
!189 = !DILocation(line: 44, column: 20, scope: !158, atomGroup: 14, atomRank: 1)
!190 = !DILocation(line: 45, column: 24, scope: !191, atomGroup: 15, atomRank: 2)
!191 = distinct !DILexicalBlock(scope: !158, file: !7, line: 45, column: 13)
!192 = !DILocation(line: 45, column: 24, scope: !191, atomGroup: 15, atomRank: 1)
!193 = !DILocation(line: 46, column: 24, scope: !194, atomGroup: 16, atomRank: 1)
!194 = distinct !DILexicalBlock(scope: !191, file: !7, line: 45, column: 30)
!195 = !DILocation(line: 47, column: 27, scope: !194, atomGroup: 17, atomRank: 1)
!196 = !DILocation(line: 48, column: 9, scope: !194)
!197 = !DILocation(line: 52, column: 23, scope: !158, atomGroup: 20, atomRank: 1)
!198 = !DILocation(line: 53, column: 20, scope: !158, atomGroup: 21, atomRank: 1)
!199 = !DILocation(line: 54, column: 20, scope: !158, atomGroup: 22, atomRank: 1)
!200 = !DILocation(line: 55, column: 18, scope: !201)
!201 = distinct !DILexicalBlock(scope: !158, file: !7, line: 55, column: 13)
!202 = !DILocation(line: 55, column: 15, scope: !201, atomGroup: 23, atomRank: 2)
!203 = !DILocation(line: 55, column: 15, scope: !201, atomGroup: 23, atomRank: 1)
!204 = !DILocation(line: 56, column: 28, scope: !205, atomGroup: 24, atomRank: 1)
!205 = distinct !DILexicalBlock(scope: !201, file: !7, line: 55, column: 34)
!206 = !DILocation(line: 57, column: 9, scope: !205)
!207 = !DILocation(line: 57, column: 22, scope: !208, atomGroup: 25, atomRank: 2)
!208 = distinct !DILexicalBlock(scope: !201, file: !7, line: 57, column: 20)
!209 = !DILocation(line: 57, column: 22, scope: !208, atomGroup: 25, atomRank: 1)
!210 = !DILocation(line: 58, column: 28, scope: !211, atomGroup: 26, atomRank: 1)
!211 = distinct !DILexicalBlock(scope: !208, file: !7, line: 57, column: 41)
!212 = !DILocation(line: 59, column: 9, scope: !211)
!213 = !DILocation(line: 62, column: 14, scope: !60, atomGroup: 28, atomRank: 3)
!214 = !DILocation(line: 63, column: 5, scope: !60)
!215 = !DILocation(line: 64, column: 5, scope: !60)
!216 = !DILocation(line: 65, column: 38, scope: !60)
!217 = !DILocation(line: 65, column: 50, scope: !60)
!218 = !DILocation(line: 65, column: 5, scope: !60)
!219 = !DILocation(line: 66, column: 5, scope: !60)
!220 = !DILocation(line: 67, column: 5, scope: !60)
!221 = !DILocation(line: 68, column: 39, scope: !60)
!222 = !DILocation(line: 68, column: 38, scope: !60)
!223 = !DILocation(line: 68, column: 51, scope: !60)
!224 = !DILocation(line: 68, column: 5, scope: !60)
!225 = !DILocation(line: 70, column: 1, scope: !60)
!226 = !DILocation(line: 69, column: 5, scope: !60, atomGroup: 30, atomRank: 1)
!227 = !DISubprogram(name: "sprintf", scope: !77, file: !77, line: 87, type: !228, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!228 = !DISubroutineType(types: !229)
!229 = !{!38, !230, !231, null}
!230 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!231 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 64)
!232 = !DISubprogram(name: "Flash_FindLabel", scope: !77, file: !77, line: 105, type: !233, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!233 = !DISubroutineType(types: !234)
!234 = !{null, !235, !230, !230, !236}
!235 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !76, size: 64)
!236 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !137, size: 64)
!237 = !DISubprogram(name: "Flash_ClipSetOffset", scope: !65, file: !65, line: 59, type: !238, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!238 = !DISubroutineType(types: !239)
!239 = !{null, !235, !236, !38, !38}
!240 = distinct !DISubprogram(name: "SimPopo_CursorOn", scope: !7, file: !7, line: 73, type: !241, scopeLine: 73, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !243, keyInstructions: true)
!241 = !DISubroutineType(types: !242)
!242 = !{null, !63}
!243 = !{!244, !245, !246, !247}
!244 = !DILocalVariable(name: "day", arg: 1, scope: !240, file: !7, line: 73, type: !63)
!245 = !DILocalVariable(name: "ref", scope: !240, file: !7, line: 74, type: !137)
!246 = !DILocalVariable(name: "name", scope: !240, file: !7, line: 75, type: !143)
!247 = !DILocalVariable(name: "flash", scope: !240, file: !7, line: 76, type: !149)
!248 = distinct !DIAssignID()
!249 = !DILocation(line: 0, scope: !240)
!250 = distinct !DIAssignID()
!251 = !DILocation(line: 74, column: 5, scope: !240)
!252 = !DILocation(line: 75, column: 5, scope: !240)
!253 = !DILocation(line: 76, column: 38, scope: !240, atomGroup: 1, atomRank: 3)
!254 = !DILocation(line: 78, column: 33, scope: !240)
!255 = !DILocation(line: 78, column: 5, scope: !240)
!256 = !DILocation(line: 79, column: 5, scope: !240)
!257 = !DILocation(line: 80, column: 5, scope: !240)
!258 = !DILocation(line: 81, column: 1, scope: !240)
!259 = !DILocation(line: 81, column: 1, scope: !240, atomGroup: 2, atomRank: 1)
!260 = !DISubprogram(name: "Flash_ClipGotoLabel", scope: !77, file: !77, line: 106, type: !261, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!261 = !DISubroutineType(types: !262)
!262 = !{null, !235, !236, !230}
!263 = distinct !DISubprogram(name: "SimPopo_CursorOff", scope: !7, file: !7, line: 84, type: !241, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !264, keyInstructions: true)
!264 = !{!265, !266, !267, !268}
!265 = !DILocalVariable(name: "day", arg: 1, scope: !263, file: !7, line: 84, type: !63)
!266 = !DILocalVariable(name: "ref", scope: !263, file: !7, line: 85, type: !137)
!267 = !DILocalVariable(name: "name", scope: !263, file: !7, line: 86, type: !143)
!268 = !DILocalVariable(name: "flash", scope: !263, file: !7, line: 87, type: !149)
!269 = distinct !DIAssignID()
!270 = !DILocation(line: 0, scope: !263)
!271 = distinct !DIAssignID()
!272 = !DILocation(line: 85, column: 5, scope: !263)
!273 = !DILocation(line: 86, column: 5, scope: !263)
!274 = !DILocation(line: 87, column: 38, scope: !263, atomGroup: 1, atomRank: 3)
!275 = !DILocation(line: 89, column: 33, scope: !263)
!276 = !DILocation(line: 89, column: 5, scope: !263)
!277 = !DILocation(line: 90, column: 5, scope: !263)
!278 = !DILocation(line: 91, column: 5, scope: !263)
!279 = !DILocation(line: 92, column: 1, scope: !263)
!280 = !DILocation(line: 92, column: 1, scope: !263, atomGroup: 2, atomRank: 1)
!281 = distinct !DISubprogram(name: "SimEv34", scope: !7, file: !7, line: 118, type: !282, scopeLine: 118, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !284, keyInstructions: true)
!282 = !DISubroutineType(types: !283)
!283 = !{!38, !63}
!284 = !{!285, !286, !287, !296, !297, !298, !299, !300, !301, !302, !303, !309, !311}
!285 = !DILocalVariable(name: "day", arg: 1, scope: !281, file: !7, line: 118, type: !63)
!286 = !DILocalVariable(name: "ref", scope: !281, file: !7, line: 119, type: !137)
!287 = !DILocalVariable(name: "uv", scope: !281, file: !7, line: 120, type: !288)
!288 = !DIDerivedType(tag: DW_TAG_typedef, name: "MFlashUv", file: !77, line: 44, baseType: !289)
!289 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MFlashUv", file: !77, line: 38, size: 160, elements: !290)
!290 = !{!291, !292, !293, !294, !295}
!291 = !DIDerivedType(tag: DW_TAG_member, name: "x0", scope: !289, file: !77, line: 39, baseType: !38, size: 32)
!292 = !DIDerivedType(tag: DW_TAG_member, name: "y0", scope: !289, file: !77, line: 40, baseType: !38, size: 32, offset: 32)
!293 = !DIDerivedType(tag: DW_TAG_member, name: "x1", scope: !289, file: !77, line: 41, baseType: !38, size: 32, offset: 64)
!294 = !DIDerivedType(tag: DW_TAG_member, name: "y1", scope: !289, file: !77, line: 42, baseType: !38, size: 32, offset: 96)
!295 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !289, file: !77, line: 43, baseType: !38, size: 32, offset: 128)
!296 = !DILocalVariable(name: "name", scope: !281, file: !7, line: 121, type: !143)
!297 = !DILocalVariable(name: "done", scope: !281, file: !7, line: 122, type: !38)
!298 = !DILocalVariable(name: "left", scope: !281, file: !7, line: 123, type: !38)
!299 = !DILocalVariable(name: "ok", scope: !281, file: !7, line: 124, type: !38)
!300 = !DILocalVariable(name: "right", scope: !281, file: !7, line: 125, type: !38)
!301 = !DILocalVariable(name: "flash", scope: !281, file: !7, line: 126, type: !149)
!302 = !DILocalVariable(name: "i", scope: !281, file: !7, line: 127, type: !38)
!303 = !DILocalVariable(name: "tmp", scope: !304, file: !7, line: 246, type: !38)
!304 = distinct !DILexicalBlock(scope: !305, file: !7, line: 245, column: 40)
!305 = distinct !DILexicalBlock(scope: !306, file: !7, line: 245, column: 17)
!306 = distinct !DILexicalBlock(scope: !307, file: !7, line: 236, column: 16)
!307 = distinct !DILexicalBlock(scope: !308, file: !7, line: 232, column: 13)
!308 = distinct !DILexicalBlock(scope: !281, file: !7, line: 129, column: 23)
!309 = !DILocalVariable(name: "__r2l1", scope: !310, file: !7, line: 364, type: !38)
!310 = distinct !DILexicalBlock(scope: !308, file: !7, line: 364, column: 10)
!311 = !DILocalVariable(name: "__r2l2", scope: !312, file: !7, line: 365, type: !38)
!312 = distinct !DILexicalBlock(scope: !308, file: !7, line: 365, column: 10)
!313 = distinct !DIAssignID()
!314 = !DILocation(line: 0, scope: !281)
!315 = distinct !DIAssignID()
!316 = distinct !DIAssignID()
!317 = !DILocation(line: 119, column: 5, scope: !281)
!318 = !DILocation(line: 120, column: 5, scope: !281)
!319 = !DILocation(line: 121, column: 5, scope: !281)
!320 = !DILocation(line: 123, column: 24, scope: !281)
!321 = !DILocation(line: 123, column: 35, scope: !281, atomGroup: 2, atomRank: 2)
!322 = !DILocation(line: 125, column: 36, scope: !281, atomGroup: 4, atomRank: 2)
!323 = !DILocation(line: 129, column: 18, scope: !281)
!324 = !DILocation(line: 129, column: 18, scope: !281, atomGroup: 5, atomRank: 2)
!325 = !DILocation(line: 129, column: 5, scope: !281, atomGroup: 5, atomRank: 1)
!326 = !DILocation(line: 131, column: 14, scope: !308)
!327 = !DILocation(line: 131, column: 20, scope: !308, atomGroup: 6, atomRank: 1)
!328 = !DILocation(line: 132, column: 9, scope: !308)
!329 = !DILocation(line: 133, column: 17, scope: !308)
!330 = !DILocation(line: 133, column: 17, scope: !308, atomGroup: 7, atomRank: 2)
!331 = !DILocation(line: 133, column: 17, scope: !308, atomGroup: 7, atomRank: 1)
!332 = !DILocation(line: 134, column: 14, scope: !308)
!333 = !DILocation(line: 134, column: 23, scope: !308, atomGroup: 8, atomRank: 1)
!334 = !DILocation(line: 135, column: 9, scope: !308, atomGroup: 9, atomRank: 1)
!335 = !DILocation(line: 137, column: 14, scope: !308)
!336 = !DILocation(line: 137, column: 22, scope: !308, atomGroup: 10, atomRank: 1)
!337 = !DILocation(line: 138, column: 9, scope: !308)
!338 = !DILocation(line: 139, column: 14, scope: !308)
!339 = !DILocation(line: 139, column: 20, scope: !308)
!340 = !DILocation(line: 139, column: 20, scope: !308, atomGroup: 11, atomRank: 2)
!341 = !DILocation(line: 139, column: 20, scope: !308, atomGroup: 11, atomRank: 1)
!342 = !DILocation(line: 140, column: 14, scope: !308)
!343 = !DILocation(line: 140, column: 23, scope: !308, atomGroup: 12, atomRank: 1)
!344 = !DILocation(line: 141, column: 17, scope: !308)
!345 = !DILocation(line: 141, column: 17, scope: !308, atomGroup: 13, atomRank: 2)
!346 = !DILocation(line: 141, column: 17, scope: !308, atomGroup: 13, atomRank: 1)
!347 = !DILocation(line: 142, column: 9, scope: !308, atomGroup: 14, atomRank: 1)
!348 = !DILocation(line: 144, column: 14, scope: !308)
!349 = !DILocation(line: 144, column: 22, scope: !308, atomGroup: 15, atomRank: 1)
!350 = !DILocation(line: 145, column: 9, scope: !308)
!351 = !DILocation(line: 146, column: 17, scope: !308)
!352 = !DILocation(line: 146, column: 17, scope: !308, atomGroup: 16, atomRank: 2)
!353 = !DILocation(line: 146, column: 17, scope: !308, atomGroup: 16, atomRank: 1)
!354 = !DILocation(line: 147, column: 14, scope: !308)
!355 = !DILocation(line: 147, column: 23, scope: !308, atomGroup: 17, atomRank: 1)
!356 = !DILocation(line: 148, column: 9, scope: !308, atomGroup: 18, atomRank: 1)
!357 = !DILocation(line: 150, column: 14, scope: !308)
!358 = !DILocation(line: 150, column: 22, scope: !308, atomGroup: 19, atomRank: 1)
!359 = !DILocation(line: 151, column: 14, scope: !308)
!360 = !DILocation(line: 151, column: 20, scope: !308, atomGroup: 20, atomRank: 1)
!361 = !DILocation(line: 152, column: 14, scope: !308)
!362 = !DILocation(line: 152, column: 20, scope: !308, atomGroup: 21, atomRank: 1)
!363 = !DILocation(line: 153, column: 9, scope: !308)
!364 = !DILocation(line: 154, column: 17, scope: !308)
!365 = !DILocation(line: 154, column: 17, scope: !308, atomGroup: 22, atomRank: 2)
!366 = !DILocation(line: 154, column: 17, scope: !308, atomGroup: 22, atomRank: 1)
!367 = !DILocation(line: 155, column: 14, scope: !308)
!368 = !DILocation(line: 155, column: 23, scope: !308, atomGroup: 23, atomRank: 1)
!369 = !DILocation(line: 156, column: 9, scope: !308, atomGroup: 24, atomRank: 1)
!370 = !DILocation(line: 158, column: 9, scope: !308)
!371 = !DILocation(line: 159, column: 14, scope: !308)
!372 = !DILocation(line: 159, column: 22, scope: !308, atomGroup: 25, atomRank: 1)
!373 = !DILocation(line: 160, column: 14, scope: !308)
!374 = !DILocation(line: 160, column: 20, scope: !308)
!375 = !DILocation(line: 160, column: 20, scope: !308, atomGroup: 26, atomRank: 2)
!376 = !DILocation(line: 160, column: 20, scope: !308, atomGroup: 26, atomRank: 1)
!377 = !DILocation(line: 161, column: 17, scope: !308)
!378 = !DILocation(line: 161, column: 17, scope: !308, atomGroup: 27, atomRank: 2)
!379 = !DILocation(line: 161, column: 17, scope: !308, atomGroup: 27, atomRank: 1)
!380 = !DILocation(line: 162, column: 14, scope: !308)
!381 = !DILocation(line: 162, column: 23, scope: !308, atomGroup: 28, atomRank: 1)
!382 = !DILocation(line: 163, column: 9, scope: !308, atomGroup: 29, atomRank: 1)
!383 = !DILocation(line: 165, column: 14, scope: !308)
!384 = !DILocation(line: 165, column: 22, scope: !308, atomGroup: 30, atomRank: 1)
!385 = !DILocation(line: 166, column: 9, scope: !308)
!386 = !DILocation(line: 167, column: 17, scope: !308)
!387 = !DILocation(line: 167, column: 17, scope: !308, atomGroup: 31, atomRank: 2)
!388 = !DILocation(line: 167, column: 17, scope: !308, atomGroup: 31, atomRank: 1)
!389 = !DILocation(line: 168, column: 14, scope: !308)
!390 = !DILocation(line: 168, column: 23, scope: !308, atomGroup: 32, atomRank: 1)
!391 = !DILocation(line: 169, column: 9, scope: !308, atomGroup: 33, atomRank: 1)
!392 = !DILocation(line: 171, column: 18, scope: !393)
!393 = distinct !DILexicalBlock(scope: !308, file: !7, line: 171, column: 13)
!394 = !DILocation(line: 171, column: 25, scope: !393, atomGroup: 34, atomRank: 2)
!395 = !DILocation(line: 171, column: 25, scope: !393, atomGroup: 34, atomRank: 1)
!396 = !DILocation(line: 172, column: 22, scope: !397, atomGroup: 35, atomRank: 1)
!397 = distinct !DILexicalBlock(scope: !393, file: !7, line: 171, column: 31)
!398 = !DILocation(line: 173, column: 18, scope: !397)
!399 = !DILocation(line: 173, column: 27, scope: !397, atomGroup: 36, atomRank: 1)
!400 = !DILocation(line: 174, column: 9, scope: !397)
!401 = !DILocation(line: 175, column: 28, scope: !402)
!402 = distinct !DILexicalBlock(scope: !393, file: !7, line: 174, column: 16)
!403 = !DILocation(line: 175, column: 28, scope: !402, atomGroup: 37, atomRank: 2)
!404 = !DILocation(line: 175, column: 26, scope: !402, atomGroup: 37, atomRank: 1)
!405 = !DILocation(line: 176, column: 30, scope: !402, atomGroup: 38, atomRank: 2)
!406 = !DILocation(line: 176, column: 28, scope: !402, atomGroup: 38, atomRank: 1)
!407 = !DILocation(line: 177, column: 27, scope: !402, atomGroup: 39, atomRank: 1)
!408 = !DILocation(line: 178, column: 25, scope: !402, atomGroup: 40, atomRank: 1)
!409 = !DILocation(line: 179, column: 40, scope: !402)
!410 = !DILocation(line: 179, column: 29, scope: !402)
!411 = !DILocation(line: 179, column: 54, scope: !402)
!412 = !DILocation(line: 179, column: 54, scope: !402, atomGroup: 41, atomRank: 2)
!413 = !DILocation(line: 179, column: 27, scope: !402, atomGroup: 41, atomRank: 1)
!414 = !DILocation(line: 180, column: 21, scope: !402)
!415 = !DILocation(line: 180, column: 21, scope: !402, atomGroup: 42, atomRank: 2)
!416 = !DILocation(line: 180, column: 21, scope: !402, atomGroup: 42, atomRank: 1)
!417 = !DILocation(line: 181, column: 18, scope: !402)
!418 = !DILocation(line: 181, column: 27, scope: !402, atomGroup: 43, atomRank: 1)
!419 = !DILocation(line: 185, column: 14, scope: !308)
!420 = !DILocation(line: 185, column: 22, scope: !308, atomGroup: 45, atomRank: 1)
!421 = !DILocation(line: 186, column: 14, scope: !308)
!422 = !DILocation(line: 186, column: 20, scope: !308)
!423 = !DILocation(line: 186, column: 20, scope: !308, atomGroup: 46, atomRank: 2)
!424 = !DILocation(line: 186, column: 20, scope: !308, atomGroup: 46, atomRank: 1)
!425 = !DILocation(line: 187, column: 17, scope: !308, atomGroup: 47, atomRank: 1)
!426 = !DILocation(line: 188, column: 14, scope: !308)
!427 = !DILocation(line: 188, column: 23, scope: !308, atomGroup: 48, atomRank: 1)
!428 = !DILocation(line: 189, column: 9, scope: !308, atomGroup: 49, atomRank: 1)
!429 = !DILocation(line: 191, column: 9, scope: !308)
!430 = !DILocation(line: 192, column: 9, scope: !308)
!431 = !DILocation(line: 193, column: 14, scope: !308)
!432 = !DILocation(line: 193, column: 22, scope: !308, atomGroup: 50, atomRank: 1)
!433 = !DILocation(line: 194, column: 9, scope: !308)
!434 = !DILocation(line: 195, column: 17, scope: !308)
!435 = !DILocation(line: 195, column: 17, scope: !308, atomGroup: 51, atomRank: 2)
!436 = !DILocation(line: 195, column: 17, scope: !308, atomGroup: 51, atomRank: 1)
!437 = !DILocation(line: 196, column: 14, scope: !308)
!438 = !DILocation(line: 196, column: 23, scope: !308, atomGroup: 52, atomRank: 1)
!439 = !DILocation(line: 197, column: 9, scope: !308, atomGroup: 53, atomRank: 1)
!440 = !DILocation(line: 199, column: 27, scope: !441)
!441 = distinct !DILexicalBlock(scope: !308, file: !7, line: 199, column: 13)
!442 = !DILocation(line: 199, column: 32, scope: !441)
!443 = !DILocation(line: 199, column: 32, scope: !441, atomGroup: 54, atomRank: 2)
!444 = !DILocation(line: 199, column: 32, scope: !441, atomGroup: 54, atomRank: 1)
!445 = !DILocation(line: 200, column: 13, scope: !446)
!446 = distinct !DILexicalBlock(scope: !441, file: !7, line: 199, column: 37)
!447 = !DILocation(line: 201, column: 21, scope: !446)
!448 = !DILocation(line: 201, column: 21, scope: !446, atomGroup: 55, atomRank: 2)
!449 = !DILocation(line: 201, column: 21, scope: !446, atomGroup: 55, atomRank: 1)
!450 = !DILocation(line: 202, column: 18, scope: !446)
!451 = !DILocation(line: 202, column: 27, scope: !446, atomGroup: 56, atomRank: 1)
!452 = !DILocation(line: 203, column: 9, scope: !446)
!453 = !DILocation(line: 206, column: 20, scope: !454)
!454 = distinct !DILexicalBlock(scope: !308, file: !7, line: 206, column: 13)
!455 = !DILocation(line: 206, column: 13, scope: !454)
!456 = !DILocation(line: 206, column: 13, scope: !454, atomGroup: 58, atomRank: 2)
!457 = !DILocation(line: 206, column: 13, scope: !454, atomGroup: 58, atomRank: 1)
!458 = !DILocation(line: 206, column: 29, scope: !454, atomGroup: 59, atomRank: 2)
!459 = !DILocation(line: 206, column: 29, scope: !454, atomGroup: 59, atomRank: 1)
!460 = !DILocation(line: 207, column: 13, scope: !461)
!461 = distinct !DILexicalBlock(scope: !454, file: !7, line: 206, column: 36)
!462 = !DILocation(line: 208, column: 21, scope: !461)
!463 = !DILocation(line: 208, column: 21, scope: !461, atomGroup: 60, atomRank: 2)
!464 = !DILocation(line: 208, column: 21, scope: !461, atomGroup: 60, atomRank: 1)
!465 = !DILocation(line: 209, column: 27, scope: !461, atomGroup: 61, atomRank: 1)
!466 = !DILocation(line: 210, column: 9, scope: !461)
!467 = !DILocation(line: 213, column: 20, scope: !468)
!468 = distinct !DILexicalBlock(scope: !308, file: !7, line: 213, column: 13)
!469 = !DILocation(line: 213, column: 13, scope: !468)
!470 = !DILocation(line: 213, column: 13, scope: !468, atomGroup: 63, atomRank: 2)
!471 = !DILocation(line: 213, column: 13, scope: !468, atomGroup: 63, atomRank: 1)
!472 = !DILocation(line: 213, column: 29, scope: !468, atomGroup: 64, atomRank: 2)
!473 = !DILocation(line: 213, column: 29, scope: !468, atomGroup: 64, atomRank: 1)
!474 = !DILocation(line: 214, column: 13, scope: !475)
!475 = distinct !DILexicalBlock(scope: !468, file: !7, line: 213, column: 35)
!476 = !DILocation(line: 215, column: 21, scope: !475)
!477 = !DILocation(line: 215, column: 21, scope: !475, atomGroup: 65, atomRank: 2)
!478 = !DILocation(line: 215, column: 21, scope: !475, atomGroup: 65, atomRank: 1)
!479 = !DILocation(line: 216, column: 27, scope: !475, atomGroup: 66, atomRank: 1)
!480 = !DILocation(line: 217, column: 9, scope: !475)
!481 = !DILocation(line: 220, column: 27, scope: !482)
!482 = distinct !DILexicalBlock(scope: !308, file: !7, line: 220, column: 13)
!483 = !DILocation(line: 220, column: 32, scope: !482)
!484 = !DILocation(line: 220, column: 32, scope: !482, atomGroup: 68, atomRank: 2)
!485 = !DILocation(line: 220, column: 32, scope: !482, atomGroup: 68, atomRank: 1)
!486 = !DILocation(line: 221, column: 21, scope: !487, atomGroup: 69, atomRank: 1)
!487 = distinct !DILexicalBlock(scope: !482, file: !7, line: 220, column: 40)
!488 = !DILocation(line: 222, column: 18, scope: !487)
!489 = !DILocation(line: 222, column: 27, scope: !487, atomGroup: 70, atomRank: 1)
!490 = !DILocation(line: 223, column: 9, scope: !487)
!491 = !DILocation(line: 226, column: 20, scope: !492)
!492 = distinct !DILexicalBlock(scope: !308, file: !7, line: 226, column: 13)
!493 = !DILocation(line: 226, column: 13, scope: !492)
!494 = !DILocation(line: 226, column: 13, scope: !492, atomGroup: 72, atomRank: 2)
!495 = !DILocation(line: 226, column: 13, scope: !492, atomGroup: 72, atomRank: 1)
!496 = !DILocation(line: 226, column: 29, scope: !492, atomGroup: 73, atomRank: 2)
!497 = !DILocation(line: 226, column: 29, scope: !492, atomGroup: 73, atomRank: 1)
!498 = !DILocation(line: 227, column: 21, scope: !499, atomGroup: 74, atomRank: 1)
!499 = distinct !DILexicalBlock(scope: !492, file: !7, line: 226, column: 35)
!500 = !DILocation(line: 228, column: 27, scope: !499, atomGroup: 75, atomRank: 1)
!501 = !DILocation(line: 229, column: 9, scope: !499)
!502 = !DILocation(line: 232, column: 13, scope: !307)
!503 = !DILocation(line: 232, column: 41, scope: !307)
!504 = !DILocation(line: 232, column: 30, scope: !307)
!505 = !DILocation(line: 232, column: 55, scope: !307)
!506 = !DILocation(line: 232, column: 27, scope: !307, atomGroup: 77, atomRank: 2)
!507 = !DILocation(line: 232, column: 27, scope: !307, atomGroup: 77, atomRank: 1)
!508 = !DILocation(line: 233, column: 22, scope: !509, atomGroup: 78, atomRank: 1)
!509 = distinct !DILexicalBlock(scope: !307, file: !7, line: 232, column: 62)
!510 = !DILocation(line: 234, column: 18, scope: !509)
!511 = !DILocation(line: 234, column: 27, scope: !509, atomGroup: 79, atomRank: 1)
!512 = !DILocation(line: 235, column: 13, scope: !509)
!513 = !DILocation(line: 236, column: 9, scope: !509)
!514 = !DILocation(line: 237, column: 17, scope: !515)
!515 = distinct !DILexicalBlock(scope: !306, file: !7, line: 237, column: 17)
!516 = !DILocation(line: 237, column: 35, scope: !515, atomGroup: 80, atomRank: 2)
!517 = !DILocation(line: 237, column: 35, scope: !515, atomGroup: 80, atomRank: 1)
!518 = !DILocation(line: 238, column: 29, scope: !519, atomGroup: 81, atomRank: 2)
!519 = distinct !DILexicalBlock(scope: !515, file: !7, line: 237, column: 43)
!520 = !DILocation(line: 239, column: 13, scope: !519)
!521 = !DILocation(line: 240, column: 29, scope: !522, atomGroup: 82, atomRank: 2)
!522 = distinct !DILexicalBlock(scope: !515, file: !7, line: 239, column: 20)
!523 = !DILocation(line: 0, scope: !515)
!524 = !DILocation(line: 242, column: 13, scope: !306)
!525 = !DILocation(line: 243, column: 29, scope: !526, atomGroup: 83, atomRank: 2)
!526 = distinct !DILexicalBlock(scope: !306, file: !7, line: 242, column: 16)
!527 = !DILocation(line: 243, column: 27, scope: !526, atomGroup: 83, atomRank: 1)
!528 = !DILocation(line: 244, column: 22, scope: !306)
!529 = !DILocation(line: 244, column: 32, scope: !306, atomGroup: 84, atomRank: 2)
!530 = !DILocation(line: 244, column: 45, scope: !306, atomGroup: 84, atomRank: 1)
!531 = !DILocation(line: 244, column: 13, scope: !526, atomGroup: 85, atomRank: 1)
!532 = distinct !{!532, !524, !533}
!533 = !DILocation(line: 244, column: 75, scope: !306)
!534 = !DILocation(line: 245, column: 27, scope: !305, atomGroup: 86, atomRank: 2)
!535 = !DILocation(line: 245, column: 27, scope: !305, atomGroup: 86, atomRank: 1)
!536 = !DILocation(line: 0, scope: !304)
!537 = !DILocation(line: 248, column: 27, scope: !304, atomGroup: 88, atomRank: 1)
!538 = !DILocation(line: 249, column: 27, scope: !304, atomGroup: 89, atomRank: 1)
!539 = !DILocation(line: 250, column: 13, scope: !304)
!540 = !DILocation(line: 251, column: 21, scope: !306)
!541 = !DILocation(line: 251, column: 21, scope: !306, atomGroup: 90, atomRank: 2)
!542 = !DILocation(line: 251, column: 21, scope: !306, atomGroup: 90, atomRank: 1)
!543 = !DILocation(line: 252, column: 18, scope: !306)
!544 = !DILocation(line: 252, column: 27, scope: !306, atomGroup: 91, atomRank: 1)
!545 = !DILocation(line: 253, column: 13, scope: !306)
!546 = !DILocation(line: 254, column: 26, scope: !306)
!547 = !DILocation(line: 254, column: 26, scope: !306, atomGroup: 92, atomRank: 2)
!548 = !DILocation(line: 254, column: 26, scope: !306, atomGroup: 92, atomRank: 1)
!549 = !DILocation(line: 258, column: 31, scope: !550)
!550 = distinct !DILexicalBlock(scope: !308, file: !7, line: 258, column: 13)
!551 = !DILocation(line: 258, column: 42, scope: !550)
!552 = !DILocation(line: 258, column: 13, scope: !550)
!553 = !DILocation(line: 258, column: 13, scope: !550, atomGroup: 94, atomRank: 2)
!554 = !DILocation(line: 258, column: 13, scope: !550, atomGroup: 94, atomRank: 1)
!555 = !DILocation(line: 259, column: 22, scope: !556, atomGroup: 95, atomRank: 1)
!556 = distinct !DILexicalBlock(scope: !550, file: !7, line: 258, column: 54)
!557 = !DILocation(line: 260, column: 18, scope: !556)
!558 = !DILocation(line: 260, column: 27, scope: !556, atomGroup: 96, atomRank: 1)
!559 = !DILocation(line: 261, column: 9, scope: !556)
!560 = !DILocation(line: 124, column: 22, scope: !281)
!561 = !DILocation(line: 124, column: 34, scope: !281, atomGroup: 3, atomRank: 2)
!562 = !DILocation(line: 264, column: 13, scope: !563, atomGroup: 98, atomRank: 2)
!563 = distinct !DILexicalBlock(scope: !308, file: !7, line: 264, column: 13)
!564 = !DILocation(line: 264, column: 13, scope: !563, atomGroup: 98, atomRank: 1)
!565 = !DILocation(line: 265, column: 22, scope: !566)
!566 = distinct !DILexicalBlock(scope: !567, file: !7, line: 265, column: 17)
!567 = distinct !DILexicalBlock(scope: !563, file: !7, line: 264, column: 17)
!568 = !DILocation(line: 265, column: 31, scope: !566)
!569 = !DILocation(line: 265, column: 17, scope: !566)
!570 = !DILocation(line: 265, column: 41, scope: !566)
!571 = !DILocation(line: 265, column: 38, scope: !566, atomGroup: 99, atomRank: 2)
!572 = !DILocation(line: 265, column: 38, scope: !566, atomGroup: 99, atomRank: 1)
!573 = !DILocation(line: 266, column: 29, scope: !574, atomGroup: 100, atomRank: 1)
!574 = distinct !DILexicalBlock(scope: !566, file: !7, line: 265, column: 57)
!575 = !DILocation(line: 267, column: 13, scope: !574)
!576 = !DILocation(line: 268, column: 13, scope: !567)
!577 = !DILocation(line: 269, column: 21, scope: !567)
!578 = !DILocation(line: 269, column: 21, scope: !567, atomGroup: 101, atomRank: 2)
!579 = !DILocation(line: 269, column: 21, scope: !567, atomGroup: 101, atomRank: 1)
!580 = !DILocation(line: 270, column: 18, scope: !567)
!581 = !DILocation(line: 270, column: 27, scope: !567, atomGroup: 102, atomRank: 1)
!582 = !DILocation(line: 271, column: 9, scope: !567)
!583 = !DILocation(line: 271, column: 20, scope: !584, atomGroup: 103, atomRank: 2)
!584 = distinct !DILexicalBlock(scope: !563, file: !7, line: 271, column: 20)
!585 = !DILocation(line: 271, column: 20, scope: !584, atomGroup: 103, atomRank: 1)
!586 = !DILocation(line: 272, column: 13, scope: !587)
!587 = distinct !DILexicalBlock(scope: !584, file: !7, line: 271, column: 26)
!588 = !DILocation(line: 273, column: 18, scope: !587)
!589 = !DILocation(line: 273, column: 27, scope: !587)
!590 = !DILocation(line: 273, column: 13, scope: !587)
!591 = !DILocation(line: 273, column: 33, scope: !587)
!592 = !DILocation(line: 273, column: 33, scope: !587, atomGroup: 104, atomRank: 2)
!593 = !DILocation(line: 273, column: 33, scope: !587, atomGroup: 104, atomRank: 1)
!594 = !DILocation(line: 274, column: 31, scope: !595)
!595 = distinct !DILexicalBlock(scope: !587, file: !7, line: 274, column: 17)
!596 = !DILocation(line: 274, column: 17, scope: !595)
!597 = !DILocation(line: 274, column: 38, scope: !595, atomGroup: 105, atomRank: 2)
!598 = !DILocation(line: 274, column: 38, scope: !595, atomGroup: 105, atomRank: 1)
!599 = !DILocation(line: 275, column: 38, scope: !600, atomGroup: 106, atomRank: 1)
!600 = distinct !DILexicalBlock(scope: !595, file: !7, line: 274, column: 43)
!601 = !DILocation(line: 276, column: 13, scope: !600)
!602 = !DILocation(line: 277, column: 13, scope: !587)
!603 = !DILocation(line: 278, column: 9, scope: !587)
!604 = !DILocation(line: 278, column: 20, scope: !605, atomGroup: 107, atomRank: 2)
!605 = distinct !DILexicalBlock(scope: !584, file: !7, line: 278, column: 20)
!606 = !DILocation(line: 278, column: 20, scope: !605, atomGroup: 107, atomRank: 1)
!607 = !DILocation(line: 279, column: 13, scope: !608)
!608 = distinct !DILexicalBlock(scope: !605, file: !7, line: 278, column: 27)
!609 = !DILocation(line: 280, column: 18, scope: !608)
!610 = !DILocation(line: 280, column: 27, scope: !608)
!611 = !DILocation(line: 280, column: 13, scope: !608)
!612 = !DILocation(line: 280, column: 33, scope: !608)
!613 = !DILocation(line: 280, column: 33, scope: !608, atomGroup: 108, atomRank: 2)
!614 = !DILocation(line: 280, column: 33, scope: !608, atomGroup: 108, atomRank: 1)
!615 = !DILocation(line: 281, column: 31, scope: !616)
!616 = distinct !DILexicalBlock(scope: !608, file: !7, line: 281, column: 17)
!617 = !DILocation(line: 281, column: 17, scope: !616)
!618 = !DILocation(line: 281, column: 38, scope: !616, atomGroup: 109, atomRank: 2)
!619 = !DILocation(line: 281, column: 38, scope: !616, atomGroup: 109, atomRank: 1)
!620 = !DILocation(line: 282, column: 38, scope: !621, atomGroup: 110, atomRank: 1)
!621 = distinct !DILexicalBlock(scope: !616, file: !7, line: 281, column: 44)
!622 = !DILocation(line: 283, column: 13, scope: !621)
!623 = !DILocation(line: 284, column: 13, scope: !608)
!624 = !DILocation(line: 285, column: 9, scope: !608)
!625 = !DILocation(line: 288, column: 27, scope: !626)
!626 = distinct !DILexicalBlock(scope: !308, file: !7, line: 288, column: 13)
!627 = !DILocation(line: 288, column: 32, scope: !626)
!628 = !DILocation(line: 288, column: 32, scope: !626, atomGroup: 112, atomRank: 2)
!629 = !DILocation(line: 288, column: 32, scope: !626, atomGroup: 112, atomRank: 1)
!630 = !DILocation(line: 289, column: 21, scope: !631, atomGroup: 113, atomRank: 1)
!631 = distinct !DILexicalBlock(scope: !626, file: !7, line: 288, column: 37)
!632 = !DILocation(line: 290, column: 18, scope: !631)
!633 = !DILocation(line: 290, column: 27, scope: !631, atomGroup: 114, atomRank: 1)
!634 = !DILocation(line: 291, column: 9, scope: !631)
!635 = !DILocation(line: 294, column: 20, scope: !636)
!636 = distinct !DILexicalBlock(scope: !308, file: !7, line: 294, column: 13)
!637 = !DILocation(line: 294, column: 13, scope: !636)
!638 = !DILocation(line: 294, column: 13, scope: !636, atomGroup: 116, atomRank: 2)
!639 = !DILocation(line: 294, column: 13, scope: !636, atomGroup: 116, atomRank: 1)
!640 = !DILocation(line: 294, column: 29, scope: !636, atomGroup: 117, atomRank: 2)
!641 = !DILocation(line: 294, column: 29, scope: !636, atomGroup: 117, atomRank: 1)
!642 = !DILocation(line: 295, column: 17, scope: !643)
!643 = distinct !DILexicalBlock(scope: !644, file: !7, line: 295, column: 17)
!644 = distinct !DILexicalBlock(scope: !636, file: !7, line: 294, column: 35)
!645 = !DILocation(line: 295, column: 17, scope: !643, atomGroup: 118, atomRank: 2)
!646 = !DILocation(line: 0, scope: !643)
!647 = !DILocation(line: 302, column: 21, scope: !644)
!648 = !DILocation(line: 302, column: 21, scope: !644, atomGroup: 119, atomRank: 2)
!649 = !DILocation(line: 302, column: 21, scope: !644, atomGroup: 119, atomRank: 1)
!650 = !DILocation(line: 303, column: 27, scope: !644, atomGroup: 120, atomRank: 1)
!651 = !DILocation(line: 304, column: 9, scope: !644)
!652 = !DILocation(line: 307, column: 27, scope: !653)
!653 = distinct !DILexicalBlock(scope: !308, file: !7, line: 307, column: 13)
!654 = !DILocation(line: 307, column: 32, scope: !653)
!655 = !DILocation(line: 307, column: 32, scope: !653, atomGroup: 122, atomRank: 2)
!656 = !DILocation(line: 307, column: 32, scope: !653, atomGroup: 122, atomRank: 1)
!657 = !DILocation(line: 308, column: 13, scope: !658)
!658 = distinct !DILexicalBlock(scope: !653, file: !7, line: 307, column: 37)
!659 = !DILocation(line: 309, column: 13, scope: !658)
!660 = !DILocation(line: 310, column: 13, scope: !658)
!661 = !DILocation(line: 311, column: 21, scope: !658)
!662 = !DILocation(line: 311, column: 21, scope: !658, atomGroup: 123, atomRank: 2)
!663 = !DILocation(line: 311, column: 21, scope: !658, atomGroup: 123, atomRank: 1)
!664 = !DILocation(line: 312, column: 18, scope: !658)
!665 = !DILocation(line: 312, column: 27, scope: !658, atomGroup: 124, atomRank: 1)
!666 = !DILocation(line: 313, column: 9, scope: !658)
!667 = !DILocation(line: 316, column: 27, scope: !668)
!668 = distinct !DILexicalBlock(scope: !308, file: !7, line: 316, column: 13)
!669 = !DILocation(line: 316, column: 32, scope: !668)
!670 = !DILocation(line: 316, column: 32, scope: !668, atomGroup: 126, atomRank: 2)
!671 = !DILocation(line: 316, column: 32, scope: !668, atomGroup: 126, atomRank: 1)
!672 = !DILocation(line: 317, column: 13, scope: !673)
!673 = distinct !DILexicalBlock(scope: !668, file: !7, line: 316, column: 40)
!674 = !DILocation(line: 318, column: 17, scope: !675)
!675 = distinct !DILexicalBlock(scope: !673, file: !7, line: 318, column: 17)
!676 = !DILocation(line: 318, column: 17, scope: !675, atomGroup: 127, atomRank: 2)
!677 = !DILocation(line: 318, column: 17, scope: !675, atomGroup: 127, atomRank: 1)
!678 = !DILocation(line: 319, column: 25, scope: !679)
!679 = distinct !DILexicalBlock(scope: !675, file: !7, line: 318, column: 30)
!680 = !DILocation(line: 319, column: 25, scope: !679, atomGroup: 128, atomRank: 2)
!681 = !DILocation(line: 319, column: 25, scope: !679, atomGroup: 128, atomRank: 1)
!682 = !DILocation(line: 320, column: 22, scope: !679)
!683 = !DILocation(line: 320, column: 31, scope: !679, atomGroup: 129, atomRank: 1)
!684 = !DILocation(line: 321, column: 13, scope: !679)
!685 = !DILocation(line: 322, column: 26, scope: !686, atomGroup: 130, atomRank: 1)
!686 = distinct !DILexicalBlock(scope: !675, file: !7, line: 321, column: 20)
!687 = !DILocation(line: 323, column: 22, scope: !686)
!688 = !DILocation(line: 323, column: 31, scope: !686, atomGroup: 131, atomRank: 1)
!689 = !DILocation(line: 328, column: 14, scope: !308)
!690 = !DILocation(line: 328, column: 22, scope: !308, atomGroup: 133, atomRank: 1)
!691 = !DILocation(line: 329, column: 40, scope: !308)
!692 = !DILocation(line: 329, column: 29, scope: !308)
!693 = !DILocation(line: 329, column: 54, scope: !308)
!694 = !DILocation(line: 329, column: 9, scope: !308)
!695 = !DILocation(line: 330, column: 40, scope: !308)
!696 = !DILocation(line: 330, column: 29, scope: !308)
!697 = !DILocation(line: 330, column: 54, scope: !308)
!698 = !DILocation(line: 330, column: 9, scope: !308)
!699 = !DILocation(line: 331, column: 9, scope: !308)
!700 = !DILocation(line: 332, column: 14, scope: !308)
!701 = !DILocation(line: 332, column: 20, scope: !308)
!702 = !DILocation(line: 332, column: 20, scope: !308, atomGroup: 134, atomRank: 2)
!703 = !DILocation(line: 332, column: 20, scope: !308, atomGroup: 134, atomRank: 1)
!704 = !DILocation(line: 333, column: 14, scope: !308)
!705 = !DILocation(line: 333, column: 23, scope: !308, atomGroup: 135, atomRank: 1)
!706 = !DILocation(line: 334, column: 17, scope: !308)
!707 = !DILocation(line: 334, column: 17, scope: !308, atomGroup: 136, atomRank: 2)
!708 = !DILocation(line: 334, column: 17, scope: !308, atomGroup: 136, atomRank: 1)
!709 = !DILocation(line: 335, column: 9, scope: !308, atomGroup: 137, atomRank: 1)
!710 = !DILocation(line: 337, column: 14, scope: !308)
!711 = !DILocation(line: 337, column: 22, scope: !308, atomGroup: 138, atomRank: 1)
!712 = !DILocation(line: 338, column: 14, scope: !308)
!713 = !DILocation(line: 338, column: 20, scope: !308)
!714 = !DILocation(line: 338, column: 20, scope: !308, atomGroup: 139, atomRank: 2)
!715 = !DILocation(line: 338, column: 20, scope: !308, atomGroup: 139, atomRank: 1)
!716 = !DILocation(line: 339, column: 18, scope: !308, atomGroup: 140, atomRank: 1)
!717 = !DILocation(line: 340, column: 14, scope: !308)
!718 = !DILocation(line: 340, column: 23, scope: !308, atomGroup: 141, atomRank: 1)
!719 = !DILocation(line: 341, column: 9, scope: !308, atomGroup: 142, atomRank: 1)
!720 = !DILocation(line: 343, column: 14, scope: !308)
!721 = !DILocation(line: 343, column: 22, scope: !308, atomGroup: 143, atomRank: 1)
!722 = !DILocation(line: 344, column: 40, scope: !308)
!723 = !DILocation(line: 344, column: 29, scope: !308)
!724 = !DILocation(line: 344, column: 54, scope: !308)
!725 = !DILocation(line: 344, column: 9, scope: !308)
!726 = !DILocation(line: 345, column: 9, scope: !308)
!727 = !DILocation(line: 346, column: 14, scope: !308)
!728 = !DILocation(line: 346, column: 20, scope: !308)
!729 = !DILocation(line: 346, column: 20, scope: !308, atomGroup: 144, atomRank: 2)
!730 = !DILocation(line: 346, column: 20, scope: !308, atomGroup: 144, atomRank: 1)
!731 = !DILocation(line: 347, column: 14, scope: !308)
!732 = !DILocation(line: 347, column: 23, scope: !308, atomGroup: 145, atomRank: 1)
!733 = !DILocation(line: 348, column: 18, scope: !308, atomGroup: 146, atomRank: 1)
!734 = !DILocation(line: 349, column: 9, scope: !308, atomGroup: 147, atomRank: 1)
!735 = !DILocation(line: 351, column: 14, scope: !308)
!736 = !DILocation(line: 351, column: 22, scope: !308, atomGroup: 148, atomRank: 1)
!737 = !DILocation(line: 352, column: 14, scope: !308)
!738 = !DILocation(line: 352, column: 20, scope: !308)
!739 = !DILocation(line: 352, column: 20, scope: !308, atomGroup: 149, atomRank: 2)
!740 = !DILocation(line: 352, column: 20, scope: !308, atomGroup: 149, atomRank: 1)
!741 = !DILocation(line: 353, column: 17, scope: !308, atomGroup: 150, atomRank: 1)
!742 = !DILocation(line: 354, column: 14, scope: !308)
!743 = !DILocation(line: 354, column: 23, scope: !308, atomGroup: 151, atomRank: 1)
!744 = !DILocation(line: 355, column: 9, scope: !308, atomGroup: 152, atomRank: 1)
!745 = !DILocation(line: 357, column: 14, scope: !308)
!746 = !DILocation(line: 357, column: 22, scope: !308, atomGroup: 153, atomRank: 1)
!747 = !DILocation(line: 358, column: 9, scope: !308)
!748 = !DILocation(line: 359, column: 17, scope: !308)
!749 = !DILocation(line: 359, column: 17, scope: !308, atomGroup: 154, atomRank: 2)
!750 = !DILocation(line: 359, column: 17, scope: !308, atomGroup: 154, atomRank: 1)
!751 = !DILocation(line: 360, column: 14, scope: !308)
!752 = !DILocation(line: 360, column: 23, scope: !308, atomGroup: 155, atomRank: 1)
!753 = !DILocation(line: 361, column: 9, scope: !308, atomGroup: 156, atomRank: 1)
!754 = !DILocation(line: 363, column: 14, scope: !308)
!755 = !DILocation(line: 363, column: 22, scope: !308, atomGroup: 157, atomRank: 1)
!756 = !DILocation(line: 364, column: 35, scope: !310)
!757 = !DILocation(line: 364, column: 34, scope: !310, atomGroup: 158, atomRank: 2)
!758 = !DILocation(line: 0, scope: !310)
!759 = !DILocation(line: 364, column: 51, scope: !310)
!760 = !DILocation(line: 365, column: 35, scope: !312)
!761 = !DILocation(line: 365, column: 34, scope: !312, atomGroup: 159, atomRank: 2)
!762 = !DILocation(line: 0, scope: !312)
!763 = !DILocation(line: 365, column: 51, scope: !312)
!764 = !DILocation(line: 366, column: 9, scope: !308)
!765 = !DILocation(line: 367, column: 14, scope: !308)
!766 = !DILocation(line: 367, column: 20, scope: !308)
!767 = !DILocation(line: 367, column: 20, scope: !308, atomGroup: 160, atomRank: 2)
!768 = !DILocation(line: 367, column: 20, scope: !308, atomGroup: 160, atomRank: 1)
!769 = !DILocation(line: 368, column: 14, scope: !308)
!770 = !DILocation(line: 368, column: 23, scope: !308, atomGroup: 161, atomRank: 1)
!771 = !DILocation(line: 369, column: 17, scope: !308)
!772 = !DILocation(line: 369, column: 17, scope: !308, atomGroup: 162, atomRank: 2)
!773 = !DILocation(line: 369, column: 17, scope: !308, atomGroup: 162, atomRank: 1)
!774 = !DILocation(line: 370, column: 9, scope: !308, atomGroup: 163, atomRank: 1)
!775 = !DILocation(line: 373, column: 14, scope: !308)
!776 = !DILocation(line: 373, column: 22, scope: !308, atomGroup: 165, atomRank: 1)
!777 = !DILocation(line: 374, column: 9, scope: !308, atomGroup: 166, atomRank: 1)
!778 = !DILocation(line: 377, column: 14, scope: !281, atomGroup: 167, atomRank: 3)
!779 = !DILocation(line: 378, column: 5, scope: !281)
!780 = !DILocation(line: 379, column: 48, scope: !281)
!781 = !DILocation(line: 379, column: 38, scope: !281)
!782 = !DILocation(line: 379, column: 5, scope: !281)
!783 = !DILocation(line: 380, column: 8, scope: !281)
!784 = !DILocation(line: 380, column: 11, scope: !281, atomGroup: 168, atomRank: 1)
!785 = distinct !DIAssignID()
!786 = !DILocation(line: 381, column: 8, scope: !281)
!787 = !DILocation(line: 381, column: 11, scope: !281, atomGroup: 169, atomRank: 1)
!788 = distinct !DIAssignID()
!789 = !DILocation(line: 382, column: 8, scope: !281)
!790 = !DILocation(line: 382, column: 11, scope: !281, atomGroup: 170, atomRank: 1)
!791 = distinct !DIAssignID()
!792 = !DILocation(line: 383, column: 11, scope: !281, atomGroup: 171, atomRank: 1)
!793 = distinct !DIAssignID()
!794 = !DILocation(line: 384, column: 5, scope: !281)
!795 = !DILocation(line: 385, column: 5, scope: !281)
!796 = !DILocation(line: 386, column: 5, scope: !281, atomGroup: 199, atomRank: 1)
!797 = !DILocation(line: 387, column: 18, scope: !798)
!798 = distinct !DILexicalBlock(scope: !799, file: !7, line: 387, column: 13)
!799 = distinct !DILexicalBlock(scope: !800, file: !7, line: 386, column: 29)
!800 = distinct !DILexicalBlock(scope: !281, file: !7, line: 386, column: 5)
!801 = !DILocation(line: 387, column: 15, scope: !798, atomGroup: 175, atomRank: 2)
!802 = distinct !DIAssignID()
!803 = distinct !DIAssignID()
!804 = !DILocation(line: 0, scope: !798)
!805 = distinct !DIAssignID()
!806 = distinct !DIAssignID()
!807 = !DILocation(line: 398, column: 9, scope: !799)
!808 = !DILocation(line: 399, column: 9, scope: !799)
!809 = !DILocation(line: 400, column: 9, scope: !799)
!810 = !DILocation(line: 401, column: 18, scope: !811)
!811 = distinct !DILexicalBlock(scope: !799, file: !7, line: 401, column: 13)
!812 = !DILocation(line: 401, column: 15, scope: !811, atomGroup: 184, atomRank: 2)
!813 = !DILocation(line: 401, column: 15, scope: !811, atomGroup: 184, atomRank: 1)
!814 = !DILocation(line: 0, scope: !811)
!815 = distinct !DIAssignID()
!816 = distinct !DIAssignID()
!817 = distinct !DIAssignID()
!818 = distinct !DIAssignID()
!819 = !DILocation(line: 412, column: 9, scope: !799)
!820 = !DILocation(line: 413, column: 9, scope: !799)
!821 = !DILocation(line: 386, column: 25, scope: !800, atomGroup: 193, atomRank: 2)
!822 = !DILocation(line: 386, column: 19, scope: !800, atomGroup: 173, atomRank: 1)
!823 = !DILocation(line: 386, column: 5, scope: !281, atomGroup: 174, atomRank: 1)
!824 = distinct !{!824, !825, !826}
!825 = !DILocation(line: 386, column: 5, scope: !281)
!826 = !DILocation(line: 414, column: 5, scope: !281)
!827 = !DILocation(line: 377, column: 13, scope: !281, atomGroup: 167, atomRank: 2)
!828 = !DILocation(line: 415, column: 16, scope: !829)
!829 = distinct !DILexicalBlock(scope: !281, file: !7, line: 415, column: 9)
!830 = !DILocation(line: 415, column: 19, scope: !829)
!831 = !DILocation(line: 415, column: 19, scope: !829, atomGroup: 195, atomRank: 2)
!832 = !DILocation(line: 415, column: 19, scope: !829, atomGroup: 195, atomRank: 1)
!833 = !DILocation(line: 416, column: 9, scope: !834)
!834 = distinct !DILexicalBlock(scope: !829, file: !7, line: 415, column: 24)
!835 = !DILocation(line: 417, column: 5, scope: !834)
!836 = !DILocation(line: 419, column: 1, scope: !281)
!837 = !DILocation(line: 418, column: 5, scope: !281, atomGroup: 197, atomRank: 1)
!838 = !DISubprogram(name: "SimDay_Cmd", scope: !65, file: !65, line: 94, type: !839, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!839 = !DISubroutineType(types: !840)
!840 = !{null, !38}
!841 = !DISubprogram(name: "Snd_PlaySe", scope: !65, file: !65, line: 12, type: !842, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!842 = !DISubroutineType(types: !843)
!843 = !{!38, !86, !38}
!844 = !DISubprogram(name: "Rand_Range", scope: !65, file: !65, line: 14, type: !845, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!845 = !DISubroutineType(types: !846)
!846 = !{!38, !38}
!847 = !DISubprogram(name: "StreamSe_PlayDefault", scope: !77, file: !77, line: 165, type: !848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!848 = !DISubroutineType(types: !849)
!849 = !{null, !38, !38}
!850 = !DISubprogram(name: "Bgm_Stop", scope: !65, file: !65, line: 61, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!851 = !DISubroutineType(types: !852)
!852 = !{null}
!853 = !DISubprogram(name: "StreamSe_Stop", scope: !65, file: !65, line: 60, type: !839, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!854 = !DISubprogram(name: "SimDay_PlayBgm", scope: !65, file: !65, line: 62, type: !851, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!855 = !DISubprogram(name: "SimDay_AddChange", scope: !65, file: !65, line: 91, type: !848, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!856 = !DISubprogram(name: "Flash_ClipSetUv", scope: !77, file: !77, line: 108, type: !857, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!857 = !DISubroutineType(types: !858)
!858 = !{null, !235, !236, !859}
!859 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !288, size: 64)
