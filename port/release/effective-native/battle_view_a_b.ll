; ModuleID = '/src/src/battle/view_a_b.c'
source_filename = "/src/src/battle/view_a_b.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.FlashRef = type { i32, i32 }

@gMsgWin = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [16 x i8] c"mc_message_text\00", align 1, !dbg !114
@.str.1 = private unnamed_addr constant [8 x i8] c"fl_l_in\00", align 1, !dbg !121
@.str.2 = private unnamed_addr constant [8 x i8] c"fl_r_in\00", align 1, !dbg !124
@.str.3 = private unnamed_addr constant [9 x i8] c"fl_l_out\00", align 1, !dbg !126
@.str.4 = private unnamed_addr constant [9 x i8] c"fl_r_out\00", align 1, !dbg !131
@sMsgWinTextX = internal unnamed_addr global float -1.000000e+00, align 4, !dbg !133

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MsgWin_Init(ptr noundef %0, ptr noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !167 {
  %4 = alloca ptr addrspace(271), align 4, !DIAssignID !183
    #dbg_assign(i1 poison, !176, !DIExpression(), !183, ptr %4, !DIExpression(), !184)
    #dbg_value(ptr %0, !173, !DIExpression(), !184)
    #dbg_value(ptr %1, !174, !DIExpression(), !184)
    #dbg_value(i32 %2, !175, !DIExpression(), !184)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !185
    #dbg_assign(ptr addrspace(271) null, !176, !DIExpression(), !186, ptr %4, !DIExpression(), !184)
  %5 = tail call ptr @Heap_Alloc(i32 noundef 208, i32 noundef 32, i32 noundef 0, i32 noundef 2) #6, !dbg !187
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !188
  store ptr addrspace(271) %6, ptr @gMsgWin, align 4, !dbg !189
  %7 = tail call ptr @memset(ptr noundef %5, i32 noundef 0, i32 noundef 208) #6, !dbg !190
  %8 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !191
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !192
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !192
  %11 = and i32 %10, -4, !dbg !193
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %11, !dbg !194
  store ptr addrspace(271) %12, ptr %4, align 4, !dbg !195, !DIAssignID !196
    #dbg_assign(ptr addrspace(271) %12, !176, !DIExpression(), !196, ptr %4, !DIExpression(), !184)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !197
  call void @Res_RelocateOffsets(ptr noundef nonnull %4, ptr noundef %13, ptr noundef %13) #6, !dbg !198
  %14 = load ptr addrspace(271), ptr %4, align 4, !dbg !199
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 16, !dbg !200
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !201
  %17 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !202
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 48, !dbg !203
  store ptr addrspace(271) %16, ptr addrspace(271) %18, align 4, !dbg !204
  %19 = load ptr addrspace(271), ptr %4, align 4, !dbg !205
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 16, !dbg !206
  %21 = load ptr addrspace(271), ptr addrspace(271) %20, align 4, !dbg !206
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %21, i32 64, !dbg !207
  %23 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !208
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 52, !dbg !208
  store ptr addrspace(271) %22, ptr addrspace(271) %24, align 4, !dbg !209
  %25 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !210
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 4, !dbg !211
  %27 = addrspacecast ptr addrspace(271) %26 to ptr, !dbg !210
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 8, !dbg !212
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !212
  %30 = and i32 %29, -4, !dbg !213
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 %30, !dbg !214
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !215
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %25, i32 48, !dbg !216
  %34 = addrspacecast ptr addrspace(271) %33 to ptr, !dbg !217
  call void @Flash_Create(ptr noundef %27, ptr noundef %32, ptr noundef %34) #6, !dbg !218
  %35 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !219
  %36 = getelementptr inbounds nuw i8, ptr addrspace(271) %35, i32 4, !dbg !220
  %37 = addrspacecast ptr addrspace(271) %36 to ptr, !dbg !219
  call void @Flash_Play(ptr noundef %37, i32 noundef 1) #6, !dbg !221
  %38 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !222
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 68, !dbg !223
  %40 = addrspacecast ptr addrspace(271) %39 to ptr, !dbg !224
  call void @TextBox_Init(ptr noundef %40, ptr noundef %1, i32 noundef 5) #6, !dbg !225
  %41 = addrspacecast ptr %1 to ptr addrspace(271), !dbg !226
  %42 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !227
  store ptr addrspace(271) %41, ptr addrspace(271) %42, align 4, !dbg !228
  %43 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !229
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %43, i32 64, !dbg !230
  store i32 %2, ptr addrspace(271) %44, align 4, !dbg !231
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !232
  ret void, !dbg !233
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !234 dso_local ptr @Heap_Alloc(i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !238 dso_local ptr @memset(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !241 dso_local void @Res_RelocateOffsets(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !244 dso_local void @Flash_Create(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !248 dso_local void @Flash_Play(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !251 dso_local void @TextBox_Init(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MsgWin_Term() local_unnamed_addr #0 !dbg !255 {
  %1 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !258
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !259
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !258
  tail call void @Flash_Destroy(ptr noundef %3) #6, !dbg !260
  %4 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !261
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !263
  br i1 %5, label %8, label %6, !dbg !264

6:                                                ; preds = %0
  %7 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !265
  tail call void @Heap_Free(ptr noundef %7) #6, !dbg !267
  store ptr addrspace(271) null, ptr @gMsgWin, align 4, !dbg !268
  br label %8, !dbg !269

8:                                                ; preds = %6, %0
  ret void, !dbg !270
}

; Function Attrs: noimplicitfloat
declare !dbg !271 dso_local void @Flash_Destroy(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !274 dso_local void @Heap_Free(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MsgWin_Draw(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !277 {
  %4 = alloca %struct.FlashRef, align 4, !DIAssignID !293
    #dbg_assign(i1 poison, !284, !DIExpression(), !293, ptr %4, !DIExpression(), !294)
    #dbg_value(i32 %0, !281, !DIExpression(), !294)
    #dbg_value(i32 %1, !282, !DIExpression(), !294)
    #dbg_value(i32 %2, !283, !DIExpression(), !294)
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #5, !dbg !295
  %5 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !296
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !297
  %7 = addrspacecast ptr addrspace(271) %6 to ptr, !dbg !296
  tail call void @Flash_Advance(ptr noundef %7) #6, !dbg !298
  %8 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !299
    #dbg_value(ptr addrspace(271) %8, !290, !DIExpression(DW_OP_plus_uconst, 4, DW_OP_stack_value), !294)
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !300
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !302
  br i1 %10, label %17, label %11, !dbg !303

11:                                               ; preds = %3
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 4, !dbg !304
    #dbg_value(ptr addrspace(271) %12, !290, !DIExpression(), !294)
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !305
  call void @Flash_FindLabel(ptr noundef %13, ptr noundef null, ptr noundef nonnull @.str, ptr noundef nonnull %4) #6, !dbg !307
  %14 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !308
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 68, !dbg !309
  %16 = addrspacecast ptr addrspace(271) %15 to ptr, !dbg !310
  call void @TextBox_AttachLine(ptr noundef %13, ptr noundef nonnull %4, i32 noundef 0, i32 noundef 0, i32 noundef %2, ptr noundef %16) #6, !dbg !311
  br label %17, !dbg !312

17:                                               ; preds = %3, %11
    #dbg_value(i32 0, !292, !DIExpression(), !294)
    #dbg_value(i32 poison, !292, !DIExpression(), !294)
  %18 = call i32 @Port_TournamentActive() #6, !dbg !313
  %19 = icmp eq i32 %18, 0, !dbg !317
  %20 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !318
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %20, i32 4, !dbg !318
  %22 = addrspacecast ptr addrspace(271) %21 to ptr, !dbg !318
  br i1 %19, label %24, label %23, !dbg !319

23:                                               ; preds = %17
  call void @Port_TournamentDraw(ptr noundef %22, ptr noundef null) #6, !dbg !320
  br label %25, !dbg !320

24:                                               ; preds = %17
  call void @Flash_Draw(ptr noundef %22) #6, !dbg !321
  br label %25

25:                                               ; preds = %24, %23
    #dbg_value(i32 poison, !292, !DIExpression(), !294)
  call void @Font_FlushAll() #6, !dbg !322
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #5, !dbg !323
  ret void, !dbg !324
}

; Function Attrs: noimplicitfloat
declare !dbg !325 dso_local void @Flash_Advance(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !326 dso_local void @Flash_FindLabel(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !331 dso_local void @TextBox_AttachLine(ptr noundef, ptr noundef, i32 noundef, i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !334 dso_local i32 @Port_TournamentActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !337 dso_local void @Port_TournamentDraw(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !342 dso_local void @Flash_Draw(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !343 dso_local void @Font_FlushAll() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MsgWin_Open() local_unnamed_addr #0 !dbg !344 {
  %1 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !345
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !347
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !347
  %4 = icmp eq i32 %3, 0, !dbg !348
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !349
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !349
  %7 = select i1 %4, ptr @.str.1, ptr @.str.2
  tail call void @Flash_GotoLabel(ptr noundef %6, ptr noundef nonnull %7, i32 noundef 1) #6, !dbg !349
  ret void, !dbg !350
}

; Function Attrs: noimplicitfloat
declare !dbg !351 dso_local void @Flash_GotoLabel(ptr noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MsgWin_Close() local_unnamed_addr #0 !dbg !354 {
  %1 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !355
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !357
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !357
  %4 = icmp eq i32 %3, 0, !dbg !358
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 4, !dbg !359
  %6 = addrspacecast ptr addrspace(271) %5 to ptr, !dbg !359
  %7 = select i1 %4, ptr @.str.3, ptr @.str.4
  tail call void @Flash_GotoLabel(ptr noundef %6, ptr noundef nonnull %7, i32 noundef 1) #6, !dbg !359
  ret void, !dbg !360
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @MsgWin_SetText(ptr noundef %0) local_unnamed_addr #3 !dbg !361 {
    #dbg_value(ptr %0, !363, !DIExpression(), !364)
  %2 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !365
  %3 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !366
  store ptr addrspace(271) %2, ptr addrspace(271) %3, align 4, !dbg !367
  %4 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !368
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 72, !dbg !369
  store ptr addrspace(271) %2, ptr addrspace(271) %5, align 4, !dbg !370
  ret void, !dbg !371
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @MsgWin_SetSide(i32 noundef %0) local_unnamed_addr #3 !dbg !372 {
    #dbg_value(i32 %0, !376, !DIExpression(), !377)
  %2 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !378
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 64, !dbg !379
  store i32 %0, ptr addrspace(271) %3, align 4, !dbg !380
  ret void, !dbg !381
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MsgWin_PortDrawString(ptr noundef %0) local_unnamed_addr #0 !dbg !382 {
  %2 = alloca %struct.FlashRef, align 4, !DIAssignID !390
    #dbg_assign(i1 poison, !388, !DIExpression(), !390, ptr %2, !DIExpression(), !391)
    #dbg_value(ptr %0, !387, !DIExpression(), !391)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #5, !dbg !392
  %3 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !393
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !394
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !393
  tail call void @Flash_Advance(ptr noundef %5) #6, !dbg !395
  %6 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !396
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4, !dbg !397
    #dbg_value(ptr addrspace(271) %7, !389, !DIExpression(), !391)
  %8 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !398
  store ptr addrspace(271) %8, ptr addrspace(271) %6, align 4, !dbg !399
  %9 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !400
  call void @Flash_FindLabel(ptr noundef %9, ptr noundef null, ptr noundef nonnull @.str, ptr noundef nonnull %2) #6, !dbg !401
  %10 = icmp eq ptr %0, null, !dbg !402
  br i1 %10, label %18, label %11, !dbg !404

11:                                               ; preds = %1
  %12 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !405
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 68, !dbg !407
  %14 = addrspacecast ptr addrspace(271) %13 to ptr, !dbg !408
  call void @TextBox_AttachString(ptr noundef %9, ptr noundef nonnull %2, i32 noundef 0, i32 noundef 0, ptr noundef nonnull %0, ptr noundef %14) #6, !dbg !409
  %15 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !410
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 148, !dbg !411
  %17 = addrspacecast ptr addrspace(271) %16 to ptr, !dbg !412
  call void @Flash_ClipSetCallbackC(ptr noundef %9, ptr noundef nonnull %2, ptr noundef nonnull @MsgWin_PortDrawClip, ptr noundef %17) #6, !dbg !413
  br label %19, !dbg !414

18:                                               ; preds = %1
  call void @Flash_ClipSetCallbackC(ptr noundef %9, ptr noundef nonnull %2, ptr noundef null, ptr noundef null) #6, !dbg !415
  br label %19

19:                                               ; preds = %18, %11
  call void @Flash_Draw(ptr noundef %9) #6, !dbg !417
  call void @Font_FlushAll() #6, !dbg !418
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #5, !dbg !419
  ret void, !dbg !420
}

; Function Attrs: noimplicitfloat
declare !dbg !421 dso_local void @TextBox_AttachString(ptr noundef, ptr noundef, i32 noundef, i32 noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !424 dso_local void @Flash_ClipSetCallbackC(ptr noundef, ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define internal void @MsgWin_PortDrawClip(ptr noundef %0, ptr noundef %1) #0 !dbg !427 {
    #dbg_value(ptr %0, !432, !DIExpression(), !434)
    #dbg_value(ptr %1, !433, !DIExpression(), !434)
  %3 = getelementptr inbounds nuw i8, ptr %1, i64 56, !dbg !435
  %4 = load float, ptr %3, align 4, !dbg !436
  store float %4, ptr @sMsgWinTextX, align 4, !dbg !437
  %5 = tail call i32 @TextBox_DrawClip(ptr noundef %0, ptr noundef %1) #6, !dbg !438
  ret void, !dbg !439
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @MsgWin_PortLineRoom(i32 noundef %0) local_unnamed_addr #4 !dbg !440 {
    #dbg_value(i32 %0, !444, !DIExpression(), !446)
  %2 = load float, ptr @sMsgWinTextX, align 4, !dbg !447
  %3 = fcmp olt float %2, 0.000000e+00, !dbg !448
  br i1 %3, label %10, label %4, !dbg !449

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !450
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 80, !dbg !451
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !451
  %8 = sitofp i32 %7 to float, !dbg !452
  %9 = fadd float %2, %8, !dbg !453
  br label %10, !dbg !447

10:                                               ; preds = %1, %4
  %11 = phi float [ %9, %4 ], [ 4.000000e+01, %1 ], !dbg !454
    #dbg_value(float %11, !445, !DIExpression(), !446)
  %12 = sitofp i32 %0 to float, !dbg !455
  %13 = fsub float %12, %11, !dbg !456
  %14 = fptosi float %13 to i32, !dbg !457
  ret i32 %14, !dbg !458
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MsgWin_PortSameTop() local_unnamed_addr #0 !dbg !459 {
  %1 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !460
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 68, !dbg !461
  %3 = addrspacecast ptr addrspace(271) %2 to ptr, !dbg !462
  tail call void @TextBox_SetLineOffsets(ptr noundef %3, i32 noundef 20, i32 noundef 20, i32 noundef 10, i32 noundef 0, i32 noundef 0) #6, !dbg !463
  ret void, !dbg !464
}

; Function Attrs: noimplicitfloat
declare !dbg !465 dso_local void @TextBox_SetLineOffsets(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @MsgWin_SetBoxParam(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !469 {
    #dbg_value(i32 %0, !473, !DIExpression(), !475)
    #dbg_value(i32 %1, !474, !DIExpression(), !475)
  %3 = load ptr addrspace(271), ptr @gMsgWin, align 4, !dbg !476
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 68, !dbg !477
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !478
  tail call void @TextBox_SetSpacing(ptr noundef %5, i32 noundef %0, i32 noundef %1) #6, !dbg !479
  ret void, !dbg !480
}

; Function Attrs: noimplicitfloat
declare !dbg !481 dso_local void @TextBox_SetSpacing(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !484 dso_local i32 @TextBox_DrawClip(ptr noundef, ptr noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(readwrite, argmem: write, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nounwind }
attributes #6 = { nobuiltin noimplicitfloat nounwind "no-builtins" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!159, !160, !161, !162, !163, !164, !165}
!llvm.ident = !{!166}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gMsgWin", scope: !2, file: !116, line: 31, type: !135, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !113, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/view_a_b.c", directory: "/src")
!4 = !{!5, !6, !10, !13, !52, !19, !61, !88, !89}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 32)
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !8, line: 14, baseType: !9)
!8 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!9 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!10 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 32)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !8, line: 18, baseType: !12)
!12 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !14, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "TextBoxFull", file: !15, line: 59, baseType: !16)
!15 = !DIFile(filename: "include/battle/view_b.h", directory: "/src")
!16 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TextBoxFull", file: !15, line: 44, size: 1120, elements: !17)
!17 = !{!18, !21, !22, !23, !24, !25, !29, !30, !31, !35, !36, !38, !39, !40}
!18 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !16, file: !15, line: 45, baseType: !19, size: 32)
!19 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !8, line: 17, baseType: !20)
!20 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !16, file: !15, line: 46, baseType: !5, size: 32, offset: 32)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !16, file: !15, line: 47, baseType: !19, size: 32, offset: 64)
!23 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !16, file: !15, line: 48, baseType: !19, size: 32, offset: 96)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !16, file: !15, line: 49, baseType: !19, size: 32, offset: 128)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "lineY", scope: !16, file: !15, line: 50, baseType: !26, size: 160, offset: 160)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 160, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 5)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "maxW", scope: !16, file: !15, line: 51, baseType: !19, size: 32, offset: 320)
!30 = !DIDerivedType(tag: DW_TAG_member, name: "maxH", scope: !16, file: !15, line: 52, baseType: !19, size: 32, offset: 352)
!31 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !16, file: !15, line: 53, baseType: !32, size: 32, offset: 384)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 32, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 4)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "shadow", scope: !16, file: !15, line: 54, baseType: !32, size: 32, offset: 416)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "clip", scope: !16, file: !15, line: 55, baseType: !37, size: 128, offset: 448)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 128, elements: !33)
!38 = !DIDerivedType(tag: DW_TAG_member, name: "spacingX", scope: !16, file: !15, line: 56, baseType: !19, size: 32, offset: 576)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "spacingY", scope: !16, file: !15, line: 57, baseType: !19, size: 32, offset: 608)
!40 = !DIDerivedType(tag: DW_TAG_member, name: "draw", scope: !16, file: !15, line: 58, baseType: !41, size: 480, offset: 640)
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "TextBoxDraw", file: !15, line: 42, baseType: !42)
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TextBoxDraw", file: !15, line: 29, size: 480, elements: !43)
!43 = !{!44, !45, !49, !50, !51, !54, !55, !56, !57, !58, !59, !60}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "align", scope: !42, file: !15, line: 30, baseType: !19, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "str", scope: !42, file: !15, line: 31, baseType: !46, size: 32, offset: 32)
!46 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 32)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !8, line: 16, baseType: !48)
!48 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !42, file: !15, line: 32, baseType: !19, size: 32, offset: 64)
!50 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !42, file: !15, line: 33, baseType: !19, size: 32, offset: 96)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "scaleX", scope: !42, file: !15, line: 34, baseType: !52, size: 32, offset: 128)
!52 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !8, line: 21, baseType: !53)
!53 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!54 = !DIDerivedType(tag: DW_TAG_member, name: "scaleY", scope: !42, file: !15, line: 35, baseType: !52, size: 32, offset: 160)
!55 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !42, file: !15, line: 36, baseType: !32, size: 32, offset: 192)
!56 = !DIDerivedType(tag: DW_TAG_member, name: "shadow", scope: !42, file: !15, line: 37, baseType: !32, size: 32, offset: 224)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "clip", scope: !42, file: !15, line: 38, baseType: !37, size: 128, offset: 256)
!58 = !DIDerivedType(tag: DW_TAG_member, name: "noFlush", scope: !42, file: !15, line: 39, baseType: !19, size: 32, offset: 384)
!59 = !DIDerivedType(tag: DW_TAG_member, name: "spacingX", scope: !42, file: !15, line: 40, baseType: !19, size: 32, offset: 416)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "spacingY", scope: !42, file: !15, line: 41, baseType: !19, size: 32, offset: 448)
!61 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!62 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TextBox", file: !63, line: 69, size: 1120, elements: !64)
!63 = !DIFile(filename: "include/battle/view_a.h", directory: "/src")
!64 = !{!65, !66, !67, !68, !69, !70, !74, !75, !76, !77, !81, !82, !86, !87}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !62, file: !63, line: 70, baseType: !19, size: 32)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !62, file: !63, line: 71, baseType: !5, size: 32, offset: 32)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !62, file: !63, line: 72, baseType: !19, size: 32, offset: 64)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "unkC", scope: !62, file: !63, line: 73, baseType: !19, size: 32, offset: 96)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !62, file: !63, line: 74, baseType: !19, size: 32, offset: 128)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !62, file: !63, line: 75, baseType: !71, size: 224, offset: 160)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 224, elements: !72)
!72 = !{!73}
!73 = !DISubrange(count: 28)
!74 = !DIDerivedType(tag: DW_TAG_member, name: "color", scope: !62, file: !63, line: 76, baseType: !32, size: 32, offset: 384)
!75 = !DIDerivedType(tag: DW_TAG_member, name: "color2", scope: !62, file: !63, line: 77, baseType: !32, size: 32, offset: 416)
!76 = !DIDerivedType(tag: DW_TAG_member, name: "rect", scope: !62, file: !63, line: 78, baseType: !37, size: 128, offset: 448)
!77 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !62, file: !63, line: 79, baseType: !78, size: 64, offset: 576)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 64, elements: !79)
!79 = !{!80}
!80 = !DISubrange(count: 8)
!81 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !62, file: !63, line: 80, baseType: !19, size: 32, offset: 640)
!82 = !DIDerivedType(tag: DW_TAG_member, name: "unk54", scope: !62, file: !63, line: 81, baseType: !83, size: 352, offset: 672)
!83 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 352, elements: !84)
!84 = !{!85}
!85 = !DISubrange(count: 44)
!86 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !62, file: !63, line: 82, baseType: !19, size: 32, offset: 1024)
!87 = !DIDerivedType(tag: DW_TAG_member, name: "unk84", scope: !62, file: !63, line: 83, baseType: !78, size: 64, offset: 1056)
!88 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!89 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !90, size: 32)
!90 = !DIDerivedType(tag: DW_TAG_typedef, name: "TextBoxClipProp", file: !15, line: 70, baseType: !91)
!91 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "TextBoxClipProp", file: !15, line: 62, size: 864, elements: !92)
!92 = !{!93, !97, !98, !102, !103, !107, !109}
!93 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !91, file: !15, line: 63, baseType: !94, size: 448)
!94 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 448, elements: !95)
!95 = !{!96}
!96 = !DISubrange(count: 56)
!97 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !91, file: !15, line: 64, baseType: !52, size: 32, offset: 448)
!98 = !DIDerivedType(tag: DW_TAG_member, name: "unk3C", scope: !91, file: !15, line: 65, baseType: !99, size: 64, offset: 480)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 64, elements: !100)
!100 = !{!101}
!101 = !DISubrange(count: 2)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !91, file: !15, line: 66, baseType: !52, size: 32, offset: 544)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "unk48", scope: !91, file: !15, line: 67, baseType: !104, size: 96, offset: 576)
!104 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 96, elements: !105)
!105 = !{!106}
!106 = !DISubrange(count: 3)
!107 = !DIDerivedType(tag: DW_TAG_member, name: "mul", scope: !91, file: !15, line: 68, baseType: !108, size: 128, offset: 672)
!108 = !DICompositeType(tag: DW_TAG_array_type, baseType: !52, size: 128, elements: !33)
!109 = !DIDerivedType(tag: DW_TAG_member, name: "add", scope: !91, file: !15, line: 69, baseType: !110, size: 64, offset: 800)
!110 = !DICompositeType(tag: DW_TAG_array_type, baseType: !111, size: 64, elements: !33)
!111 = !DIDerivedType(tag: DW_TAG_typedef, name: "s16", file: !8, line: 15, baseType: !112)
!112 = !DIBasicType(name: "short", size: 16, encoding: DW_ATE_signed)
!113 = !{!0, !114, !121, !124, !126, !131, !133}
!114 = !DIGlobalVariableExpression(var: !115, expr: !DIExpression())
!115 = distinct !DIGlobalVariable(scope: null, file: !116, line: 70, type: !117, isLocal: true, isDefinition: true)
!116 = !DIFile(filename: "src/battle/view_a_b.c", directory: "/src")
!117 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 128, elements: !119)
!118 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!119 = !{!120}
!120 = !DISubrange(count: 16)
!121 = !DIGlobalVariableExpression(var: !122, expr: !DIExpression())
!122 = distinct !DIGlobalVariable(scope: null, file: !116, line: 86, type: !123, isLocal: true, isDefinition: true)
!123 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 64, elements: !79)
!124 = !DIGlobalVariableExpression(var: !125, expr: !DIExpression())
!125 = distinct !DIGlobalVariable(scope: null, file: !116, line: 88, type: !123, isLocal: true, isDefinition: true)
!126 = !DIGlobalVariableExpression(var: !127, expr: !DIExpression())
!127 = distinct !DIGlobalVariable(scope: null, file: !116, line: 95, type: !128, isLocal: true, isDefinition: true)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !118, size: 72, elements: !129)
!129 = !{!130}
!130 = !DISubrange(count: 9)
!131 = !DIGlobalVariableExpression(var: !132, expr: !DIExpression())
!132 = distinct !DIGlobalVariable(scope: null, file: !116, line: 97, type: !128, isLocal: true, isDefinition: true)
!133 = !DIGlobalVariableExpression(var: !134, expr: !DIExpression())
!134 = distinct !DIGlobalVariable(name: "sMsgWinTextX", scope: !2, file: !116, line: 121, type: !52, isLocal: true, isDefinition: true)
!135 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !136, size: 32)
!136 = !DIDerivedType(tag: DW_TAG_typedef, name: "MsgWin", file: !63, line: 148, baseType: !137)
!137 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "MsgWin", file: !63, line: 142, size: 1664, elements: !138)
!138 = !{!139, !140, !154, !156, !157}
!139 = !DIDerivedType(tag: DW_TAG_member, name: "text", scope: !137, file: !63, line: 143, baseType: !5, size: 32)
!140 = !DIDerivedType(tag: DW_TAG_member, name: "flash", scope: !137, file: !63, line: 144, baseType: !141, size: 352, offset: 32)
!141 = !DICompositeType(tag: DW_TAG_array_type, baseType: !142, size: 352, elements: !152)
!142 = !DIDerivedType(tag: DW_TAG_typedef, name: "Flash", file: !63, line: 30, baseType: !143)
!143 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Flash", file: !63, line: 26, size: 352, elements: !144)
!144 = !{!145, !147, !148}
!145 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !143, file: !63, line: 27, baseType: !146, size: 96)
!146 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 96, elements: !105)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !143, file: !63, line: 28, baseType: !19, size: 32, offset: 96)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !143, file: !63, line: 29, baseType: !149, size: 224, offset: 128)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !19, size: 224, elements: !150)
!150 = !{!151}
!151 = !DISubrange(count: 7)
!152 = !{!153}
!153 = !DISubrange(count: 1)
!154 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !137, file: !63, line: 145, baseType: !155, size: 128, offset: 384)
!155 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 128, elements: !33)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !137, file: !63, line: 146, baseType: !19, size: 32, offset: 512)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "box", scope: !137, file: !63, line: 147, baseType: !158, size: 1120, offset: 544)
!158 = !DIDerivedType(tag: DW_TAG_typedef, name: "TextBox", file: !63, line: 84, baseType: !62)
!159 = !{i32 7, !"Dwarf Version", i32 4}
!160 = !{i32 2, !"Debug Info Version", i32 3}
!161 = !{i32 1, !"wchar_size", i32 2}
!162 = !{i32 8, !"PIC Level", i32 2}
!163 = !{i32 7, !"uwtable", i32 2}
!164 = !{i32 1, !"MaxTLSAlign", i32 65536}
!165 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!166 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!167 = distinct !DISubprogram(name: "MsgWin_Init", scope: !116, file: !116, line: 34, type: !168, scopeLine: 34, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !172, keyInstructions: true)
!168 = !DISubroutineType(types: !169)
!169 = !{null, !170, !171, !19}
!170 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !11, size: 64)
!171 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!172 = !{!173, !174, !175, !176}
!173 = !DILocalVariable(name: "pack", arg: 1, scope: !167, file: !116, line: 34, type: !170)
!174 = !DILocalVariable(name: "text", arg: 2, scope: !167, file: !116, line: 34, type: !171)
!175 = !DILocalVariable(name: "side", arg: 3, scope: !167, file: !116, line: 34, type: !19)
!176 = !DILocalVariable(name: "res", scope: !167, file: !116, line: 35, type: !177)
!177 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !178, size: 32)
!178 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashTexRes", file: !63, line: 55, baseType: !179)
!179 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashTexRes", file: !63, line: 52, size: 160, elements: !180)
!180 = !{!181, !182}
!181 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !179, file: !63, line: 53, baseType: !37, size: 128)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "tex", scope: !179, file: !63, line: 54, baseType: !6, size: 32, offset: 128)
!183 = distinct !DIAssignID()
!184 = !DILocation(line: 0, scope: !167)
!185 = !DILocation(line: 35, column: 5, scope: !167)
!186 = distinct !DIAssignID()
!187 = !DILocation(line: 37, column: 15, scope: !167, atomGroup: 2, atomRank: 3)
!188 = !DILocation(line: 37, column: 15, scope: !167, atomGroup: 2, atomRank: 2)
!189 = !DILocation(line: 37, column: 13, scope: !167, atomGroup: 2, atomRank: 1)
!190 = !DILocation(line: 38, column: 5, scope: !167)
!191 = !DILocation(line: 40, column: 37, scope: !167)
!192 = !DILocation(line: 40, column: 70, scope: !167)
!193 = !DILocation(line: 40, column: 111, scope: !167)
!194 = !DILocation(line: 40, column: 66, scope: !167, atomGroup: 3, atomRank: 2)
!195 = !DILocation(line: 40, column: 9, scope: !167, atomGroup: 3, atomRank: 1)
!196 = distinct !DIAssignID()
!197 = !DILocation(line: 41, column: 31, scope: !167)
!198 = !DILocation(line: 41, column: 5, scope: !167)
!199 = !DILocation(line: 42, column: 23, scope: !167)
!200 = !DILocation(line: 42, column: 28, scope: !167)
!201 = !DILocation(line: 42, column: 28, scope: !167, atomGroup: 4, atomRank: 2)
!202 = !DILocation(line: 42, column: 5, scope: !167)
!203 = !DILocation(line: 42, column: 14, scope: !167)
!204 = !DILocation(line: 42, column: 21, scope: !167, atomGroup: 4, atomRank: 1)
!205 = !DILocation(line: 43, column: 23, scope: !167)
!206 = !DILocation(line: 43, column: 28, scope: !167)
!207 = !DILocation(line: 43, column: 32, scope: !167, atomGroup: 5, atomRank: 2)
!208 = !DILocation(line: 43, column: 5, scope: !167)
!209 = !DILocation(line: 43, column: 21, scope: !167, atomGroup: 5, atomRank: 1)
!210 = !DILocation(line: 45, column: 18, scope: !167)
!211 = !DILocation(line: 45, column: 27, scope: !167)
!212 = !DILocation(line: 45, column: 93, scope: !167)
!213 = !DILocation(line: 45, column: 134, scope: !167)
!214 = !DILocation(line: 45, column: 89, scope: !167)
!215 = !DILocation(line: 45, column: 34, scope: !167)
!216 = !DILocation(line: 45, column: 152, scope: !167)
!217 = !DILocation(line: 45, column: 143, scope: !167)
!218 = !DILocation(line: 45, column: 5, scope: !167)
!219 = !DILocation(line: 46, column: 16, scope: !167)
!220 = !DILocation(line: 46, column: 25, scope: !167)
!221 = !DILocation(line: 46, column: 5, scope: !167)
!222 = !DILocation(line: 47, column: 19, scope: !167)
!223 = !DILocation(line: 47, column: 28, scope: !167)
!224 = !DILocation(line: 47, column: 18, scope: !167)
!225 = !DILocation(line: 47, column: 5, scope: !167)
!226 = !DILocation(line: 48, column: 21, scope: !167, atomGroup: 6, atomRank: 2)
!227 = !DILocation(line: 48, column: 5, scope: !167)
!228 = !DILocation(line: 48, column: 19, scope: !167, atomGroup: 6, atomRank: 1)
!229 = !DILocation(line: 49, column: 5, scope: !167)
!230 = !DILocation(line: 49, column: 14, scope: !167)
!231 = !DILocation(line: 49, column: 19, scope: !167, atomGroup: 7, atomRank: 1)
!232 = !DILocation(line: 50, column: 1, scope: !167)
!233 = !DILocation(line: 50, column: 1, scope: !167, atomGroup: 8, atomRank: 1)
!234 = !DISubprogram(name: "Heap_Alloc", scope: !235, file: !235, line: 23, type: !236, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!235 = !DIFile(filename: "include/sys/heap.h", directory: "/src")
!236 = !DISubroutineType(types: !237)
!237 = !{!171, !19, !11, !19, !19}
!238 = !DISubprogram(name: "memset", scope: !116, file: !116, line: 14, type: !239, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!239 = !DISubroutineType(types: !240)
!240 = !{!171, !171, !19, !11}
!241 = !DISubprogram(name: "Res_RelocateOffsets", scope: !116, file: !116, line: 16, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!242 = !DISubroutineType(types: !243)
!243 = !{null, !171, !171, !171}
!244 = !DISubprogram(name: "Flash_Create", scope: !116, file: !116, line: 17, type: !245, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!245 = !DISubroutineType(types: !246)
!246 = !{null, !247, !171, !171}
!247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !142, size: 64)
!248 = !DISubprogram(name: "Flash_Play", scope: !116, file: !116, line: 21, type: !249, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!249 = !DISubroutineType(types: !250)
!250 = !{null, !247, !19}
!251 = !DISubprogram(name: "TextBox_Init", scope: !63, file: !63, line: 86, type: !252, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!252 = !DISubroutineType(types: !253)
!253 = !{null, !254, !171, !11}
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !158, size: 64)
!255 = distinct !DISubprogram(name: "MsgWin_Term", scope: !116, file: !116, line: 53, type: !256, scopeLine: 53, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!256 = !DISubroutineType(types: !257)
!257 = !{null}
!258 = !DILocation(line: 54, column: 19, scope: !255)
!259 = !DILocation(line: 54, column: 28, scope: !255)
!260 = !DILocation(line: 54, column: 5, scope: !255)
!261 = !DILocation(line: 55, column: 9, scope: !262)
!262 = distinct !DILexicalBlock(scope: !255, file: !116, line: 55, column: 9)
!263 = !DILocation(line: 55, column: 17, scope: !262, atomGroup: 1, atomRank: 2)
!264 = !DILocation(line: 55, column: 17, scope: !262, atomGroup: 1, atomRank: 1)
!265 = !DILocation(line: 56, column: 19, scope: !266)
!266 = distinct !DILexicalBlock(scope: !262, file: !116, line: 55, column: 23)
!267 = !DILocation(line: 56, column: 9, scope: !266)
!268 = !DILocation(line: 57, column: 17, scope: !266, atomGroup: 2, atomRank: 1)
!269 = !DILocation(line: 58, column: 5, scope: !266)
!270 = !DILocation(line: 59, column: 1, scope: !255, atomGroup: 3, atomRank: 1)
!271 = !DISubprogram(name: "Flash_Destroy", scope: !116, file: !116, line: 18, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!272 = !DISubroutineType(types: !273)
!273 = !{null, !247}
!274 = !DISubprogram(name: "Heap_Free", scope: !235, file: !235, line: 24, type: !275, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!275 = !DISubroutineType(types: !276)
!276 = !{null, !171}
!277 = distinct !DISubprogram(name: "MsgWin_Draw", scope: !116, file: !116, line: 62, type: !278, scopeLine: 62, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !280, keyInstructions: true)
!278 = !DISubroutineType(types: !279)
!279 = !{null, !19, !19, !19}
!280 = !{!281, !282, !283, !284, !290, !292}
!281 = !DILocalVariable(name: "unused0", arg: 1, scope: !277, file: !116, line: 62, type: !19)
!282 = !DILocalVariable(name: "unused1", arg: 2, scope: !277, file: !116, line: 62, type: !19)
!283 = !DILocalVariable(name: "line", arg: 3, scope: !277, file: !116, line: 62, type: !19)
!284 = !DILocalVariable(name: "ref", scope: !277, file: !116, line: 63, type: !285)
!285 = !DIDerivedType(tag: DW_TAG_typedef, name: "FlashRef", file: !63, line: 36, baseType: !286)
!286 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FlashRef", file: !63, line: 33, size: 64, elements: !287)
!287 = !{!288, !289}
!288 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !286, file: !63, line: 34, baseType: !19, size: 32)
!289 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !286, file: !63, line: 35, baseType: !19, size: 32, offset: 32)
!290 = !DILocalVariable(name: "flash", scope: !277, file: !116, line: 64, type: !291)
!291 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !142, size: 32)
!292 = !DILocalVariable(name: "i", scope: !277, file: !116, line: 65, type: !19)
!293 = distinct !DIAssignID()
!294 = !DILocation(line: 0, scope: !277)
!295 = !DILocation(line: 63, column: 5, scope: !277)
!296 = !DILocation(line: 67, column: 19, scope: !277)
!297 = !DILocation(line: 67, column: 28, scope: !277)
!298 = !DILocation(line: 67, column: 5, scope: !277)
!299 = !DILocation(line: 68, column: 13, scope: !277)
!300 = !DILocation(line: 69, column: 18, scope: !301)
!301 = distinct !DILexicalBlock(scope: !277, file: !116, line: 69, column: 9)
!302 = !DILocation(line: 69, column: 23, scope: !301, atomGroup: 2, atomRank: 2)
!303 = !DILocation(line: 69, column: 23, scope: !301, atomGroup: 2, atomRank: 1)
!304 = !DILocation(line: 68, column: 22, scope: !277)
!305 = !DILocation(line: 70, column: 25, scope: !306)
!306 = distinct !DILexicalBlock(scope: !301, file: !116, line: 69, column: 29)
!307 = !DILocation(line: 70, column: 9, scope: !306)
!308 = !DILocation(line: 71, column: 54, scope: !306)
!309 = !DILocation(line: 71, column: 63, scope: !306)
!310 = !DILocation(line: 71, column: 53, scope: !306)
!311 = !DILocation(line: 71, column: 9, scope: !306)
!312 = !DILocation(line: 72, column: 5, scope: !306)
!313 = !DILocation(line: 75, column: 12, scope: !314)
!314 = distinct !DILexicalBlock(scope: !315, file: !116, line: 75, column: 12)
!315 = distinct !DILexicalBlock(scope: !316, file: !116, line: 73, column: 29)
!316 = distinct !DILexicalBlock(scope: !277, file: !116, line: 73, column: 5)
!317 = !DILocation(line: 75, column: 12, scope: !314, atomGroup: 6, atomRank: 2)
!318 = !DILocation(line: 0, scope: !314)
!319 = !DILocation(line: 75, column: 12, scope: !314, atomGroup: 6, atomRank: 1)
!320 = !DILocation(line: 75, column: 37, scope: !314)
!321 = !DILocation(line: 78, column: 9, scope: !314)
!322 = !DILocation(line: 80, column: 5, scope: !277)
!323 = !DILocation(line: 81, column: 1, scope: !277)
!324 = !DILocation(line: 81, column: 1, scope: !277, atomGroup: 9, atomRank: 1)
!325 = !DISubprogram(name: "Flash_Advance", scope: !116, file: !116, line: 19, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!326 = !DISubprogram(name: "Flash_FindLabel", scope: !116, file: !116, line: 23, type: !327, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!327 = !DISubroutineType(types: !328)
!328 = !{null, !247, !329, !329, !330}
!329 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !118, size: 64)
!330 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !285, size: 64)
!331 = !DISubprogram(name: "TextBox_AttachLine", scope: !116, file: !116, line: 27, type: !332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!332 = !DISubroutineType(types: !333)
!333 = !{null, !247, !330, !19, !19, !19, !254}
!334 = !DISubprogram(name: "Port_TournamentActive", scope: !116, file: !116, line: 3, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!335 = !DISubroutineType(types: !336)
!336 = !{!20}
!337 = !DISubprogram(name: "Port_TournamentDraw", scope: !116, file: !116, line: 4, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!338 = !DISubroutineType(types: !339)
!339 = !{null, !171, !340}
!340 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !341, size: 64)
!341 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !118)
!342 = !DISubprogram(name: "Flash_Draw", scope: !116, file: !116, line: 20, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!343 = !DISubprogram(name: "Font_FlushAll", scope: !116, file: !116, line: 24, type: !256, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!344 = distinct !DISubprogram(name: "MsgWin_Open", scope: !116, file: !116, line: 84, type: !256, scopeLine: 84, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!345 = !DILocation(line: 85, column: 9, scope: !346)
!346 = distinct !DILexicalBlock(scope: !344, file: !116, line: 85, column: 9)
!347 = !DILocation(line: 85, column: 18, scope: !346)
!348 = !DILocation(line: 85, column: 23, scope: !346, atomGroup: 1, atomRank: 2)
!349 = !DILocation(line: 0, scope: !346)
!350 = !DILocation(line: 90, column: 1, scope: !344, atomGroup: 2, atomRank: 1)
!351 = !DISubprogram(name: "Flash_GotoLabel", scope: !116, file: !116, line: 22, type: !352, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!352 = !DISubroutineType(types: !353)
!353 = !{null, !247, !329, !19}
!354 = distinct !DISubprogram(name: "MsgWin_Close", scope: !116, file: !116, line: 93, type: !256, scopeLine: 93, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!355 = !DILocation(line: 94, column: 9, scope: !356)
!356 = distinct !DILexicalBlock(scope: !354, file: !116, line: 94, column: 9)
!357 = !DILocation(line: 94, column: 18, scope: !356)
!358 = !DILocation(line: 94, column: 23, scope: !356, atomGroup: 1, atomRank: 2)
!359 = !DILocation(line: 0, scope: !356)
!360 = !DILocation(line: 99, column: 1, scope: !354, atomGroup: 2, atomRank: 1)
!361 = distinct !DISubprogram(name: "MsgWin_SetText", scope: !116, file: !116, line: 102, type: !275, scopeLine: 102, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !362, keyInstructions: true)
!362 = !{!363}
!363 = !DILocalVariable(name: "text", arg: 1, scope: !361, file: !116, line: 102, type: !171)
!364 = !DILocation(line: 0, scope: !361)
!365 = !DILocation(line: 103, column: 21, scope: !361, atomGroup: 1, atomRank: 2)
!366 = !DILocation(line: 103, column: 5, scope: !361)
!367 = !DILocation(line: 103, column: 19, scope: !361, atomGroup: 1, atomRank: 1)
!368 = !DILocation(line: 104, column: 5, scope: !361)
!369 = !DILocation(line: 104, column: 18, scope: !361)
!370 = !DILocation(line: 104, column: 23, scope: !361, atomGroup: 2, atomRank: 1)
!371 = !DILocation(line: 105, column: 1, scope: !361, atomGroup: 3, atomRank: 1)
!372 = distinct !DISubprogram(name: "MsgWin_SetSide", scope: !116, file: !116, line: 108, type: !373, scopeLine: 108, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !375, keyInstructions: true)
!373 = !DISubroutineType(types: !374)
!374 = !{null, !19}
!375 = !{!376}
!376 = !DILocalVariable(name: "side", arg: 1, scope: !372, file: !116, line: 108, type: !19)
!377 = !DILocation(line: 0, scope: !372)
!378 = !DILocation(line: 109, column: 5, scope: !372)
!379 = !DILocation(line: 109, column: 14, scope: !372)
!380 = !DILocation(line: 109, column: 19, scope: !372, atomGroup: 1, atomRank: 1)
!381 = !DILocation(line: 110, column: 1, scope: !372, atomGroup: 2, atomRank: 1)
!382 = distinct !DISubprogram(name: "MsgWin_PortDrawString", scope: !116, file: !116, line: 131, type: !383, scopeLine: 131, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !386, keyInstructions: true)
!383 = !DISubroutineType(types: !384)
!384 = !{null, !385}
!385 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!386 = !{!387, !388, !389}
!387 = !DILocalVariable(name: "str", arg: 1, scope: !382, file: !116, line: 131, type: !385)
!388 = !DILocalVariable(name: "ref", scope: !382, file: !116, line: 132, type: !285)
!389 = !DILocalVariable(name: "flash", scope: !382, file: !116, line: 133, type: !291)
!390 = distinct !DIAssignID()
!391 = !DILocation(line: 0, scope: !382)
!392 = !DILocation(line: 132, column: 5, scope: !382)
!393 = !DILocation(line: 135, column: 19, scope: !382)
!394 = !DILocation(line: 135, column: 28, scope: !382)
!395 = !DILocation(line: 135, column: 5, scope: !382)
!396 = !DILocation(line: 136, column: 13, scope: !382)
!397 = !DILocation(line: 136, column: 22, scope: !382)
!398 = !DILocation(line: 137, column: 21, scope: !382, atomGroup: 2, atomRank: 2)
!399 = !DILocation(line: 137, column: 19, scope: !382, atomGroup: 2, atomRank: 1)
!400 = !DILocation(line: 138, column: 21, scope: !382)
!401 = !DILocation(line: 138, column: 5, scope: !382)
!402 = !DILocation(line: 139, column: 13, scope: !403, atomGroup: 3, atomRank: 2)
!403 = distinct !DILexicalBlock(scope: !382, file: !116, line: 139, column: 9)
!404 = !DILocation(line: 139, column: 13, scope: !403, atomGroup: 3, atomRank: 1)
!405 = !DILocation(line: 140, column: 55, scope: !406)
!406 = distinct !DILexicalBlock(scope: !403, file: !116, line: 139, column: 19)
!407 = !DILocation(line: 140, column: 64, scope: !406)
!408 = !DILocation(line: 140, column: 54, scope: !406)
!409 = !DILocation(line: 140, column: 9, scope: !406)
!410 = !DILocation(line: 141, column: 100, scope: !406)
!411 = !DILocation(line: 141, column: 115, scope: !406)
!412 = !DILocation(line: 141, column: 66, scope: !406)
!413 = !DILocation(line: 141, column: 9, scope: !406)
!414 = !DILocation(line: 142, column: 5, scope: !406)
!415 = !DILocation(line: 143, column: 9, scope: !416)
!416 = distinct !DILexicalBlock(scope: !403, file: !116, line: 142, column: 12)
!417 = !DILocation(line: 145, column: 5, scope: !382)
!418 = !DILocation(line: 146, column: 5, scope: !382)
!419 = !DILocation(line: 147, column: 1, scope: !382)
!420 = !DILocation(line: 147, column: 1, scope: !382, atomGroup: 4, atomRank: 1)
!421 = !DISubprogram(name: "TextBox_AttachString", scope: !116, file: !116, line: 119, type: !422, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!422 = !DISubroutineType(types: !423)
!423 = !{null, !247, !330, !19, !19, !385, !254}
!424 = !DISubprogram(name: "Flash_ClipSetCallbackC", scope: !116, file: !116, line: 118, type: !425, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!425 = !DISubroutineType(types: !426)
!426 = !{null, !247, !330, !171, !171}
!427 = distinct !DISubprogram(name: "MsgWin_PortDrawClip", scope: !116, file: !116, line: 124, type: !428, scopeLine: 124, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !431, keyInstructions: true)
!428 = !DISubroutineType(types: !429)
!429 = !{null, !171, !430}
!430 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !52, size: 64)
!431 = !{!432, !433}
!432 = !DILocalVariable(name: "draw", arg: 1, scope: !427, file: !116, line: 124, type: !171)
!433 = !DILocalVariable(name: "prop", arg: 2, scope: !427, file: !116, line: 124, type: !430)
!434 = !DILocation(line: 0, scope: !427)
!435 = !DILocation(line: 125, column: 20, scope: !427)
!436 = !DILocation(line: 125, column: 20, scope: !427, atomGroup: 1, atomRank: 2)
!437 = !DILocation(line: 125, column: 18, scope: !427, atomGroup: 1, atomRank: 1)
!438 = !DILocation(line: 126, column: 5, scope: !427)
!439 = !DILocation(line: 127, column: 1, scope: !427, atomGroup: 2, atomRank: 1)
!440 = distinct !DISubprogram(name: "MsgWin_PortLineRoom", scope: !116, file: !116, line: 150, type: !441, scopeLine: 150, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !443, keyInstructions: true)
!441 = !DISubroutineType(types: !442)
!442 = !{!19, !19}
!443 = !{!444, !445}
!444 = !DILocalVariable(name: "right", arg: 1, scope: !440, file: !116, line: 150, type: !19)
!445 = !DILocalVariable(name: "x", scope: !440, file: !116, line: 151, type: !52)
!446 = !DILocation(line: 0, scope: !440)
!447 = !DILocation(line: 151, column: 13, scope: !440)
!448 = !DILocation(line: 151, column: 26, scope: !440, atomGroup: 2, atomRank: 2)
!449 = !DILocation(line: 151, column: 13, scope: !440, atomGroup: 2, atomRank: 1)
!450 = !DILocation(line: 151, column: 73, scope: !440)
!451 = !DILocation(line: 151, column: 86, scope: !440)
!452 = !DILocation(line: 151, column: 68, scope: !440)
!453 = !DILocation(line: 151, column: 66, scope: !440)
!454 = !DILocation(line: 151, column: 13, scope: !440, atomGroup: 1, atomRank: 2)
!455 = !DILocation(line: 153, column: 18, scope: !440)
!456 = !DILocation(line: 153, column: 29, scope: !440, atomGroup: 4, atomRank: 3)
!457 = !DILocation(line: 153, column: 12, scope: !440, atomGroup: 4, atomRank: 2)
!458 = !DILocation(line: 153, column: 5, scope: !440, atomGroup: 4, atomRank: 1)
!459 = distinct !DISubprogram(name: "MsgWin_PortSameTop", scope: !116, file: !116, line: 158, type: !256, scopeLine: 158, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!460 = !DILocation(line: 159, column: 63, scope: !459)
!461 = !DILocation(line: 159, column: 72, scope: !459)
!462 = !DILocation(line: 159, column: 28, scope: !459)
!463 = !DILocation(line: 159, column: 5, scope: !459)
!464 = !DILocation(line: 160, column: 1, scope: !459, atomGroup: 1, atomRank: 1)
!465 = !DISubprogram(name: "TextBox_SetLineOffsets", scope: !15, file: !15, line: 79, type: !466, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!466 = !DISubroutineType(types: !467)
!467 = !{null, !468, !19, !19, !19, !19, !19}
!468 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 64)
!469 = distinct !DISubprogram(name: "MsgWin_SetBoxParam", scope: !116, file: !116, line: 164, type: !470, scopeLine: 164, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !472, keyInstructions: true)
!470 = !DISubroutineType(types: !471)
!471 = !{null, !19, !19}
!472 = !{!473, !474}
!473 = !DILocalVariable(name: "a", arg: 1, scope: !469, file: !116, line: 164, type: !19)
!474 = !DILocalVariable(name: "b", arg: 2, scope: !469, file: !116, line: 164, type: !19)
!475 = !DILocation(line: 0, scope: !469)
!476 = !DILocation(line: 165, column: 25, scope: !469)
!477 = !DILocation(line: 165, column: 34, scope: !469)
!478 = !DILocation(line: 165, column: 24, scope: !469)
!479 = !DILocation(line: 165, column: 5, scope: !469)
!480 = !DILocation(line: 166, column: 1, scope: !469, atomGroup: 1, atomRank: 1)
!481 = !DISubprogram(name: "TextBox_SetSpacing", scope: !15, file: !15, line: 80, type: !482, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!482 = !DISubroutineType(types: !483)
!483 = !{null, !468, !19, !19}
!484 = !DISubprogram(name: "TextBox_DrawClip", scope: !15, file: !15, line: 81, type: !485, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!485 = !DISubroutineType(types: !486)
!486 = !{!19, !487, !488}
!487 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 64)
!488 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !90, size: 64)
