; ModuleID = '/src/src/battle/btl_char_flag_clash.c'
source_filename = "/src/src/battle/btl_char_flag_clash.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.Vec4 = type { float, float, float, float }
%struct.ModClashPace = type { i64 }

@gPortClash = dso_local local_unnamed_addr global [2 x i32] [i32 0, i32 1], align 4, !dbg !0
@gBtlChars = external local_unnamed_addr global i32, align 4
@sPortClashPending = internal unnamed_addr global i32 0, align 4, !dbg !49
@D_002EC2A0 = external global %struct.Vec4, align 4
@sCpuClashPace = internal unnamed_addr global [16 x [2 x %struct.ModClashPace]] zeroinitializer, align 16, !dbg !52
@.str = private unnamed_addr constant [17 x i8] c"struggle decided\00", align 1, !dbg !11
@.str.1 = private unnamed_addr constant [14 x i8] c"blows decided\00", align 1, !dbg !18
@gProgress = external local_unnamed_addr global i32, align 4
@.str.2 = private unnamed_addr constant [15 x i8] c"vanish decided\00", align 1, !dbg !23
@sPortBeamAudioSlot = internal unnamed_addr global i32 -1, align 4, !dbg !76
@.str.3 = private unnamed_addr constant [16 x i8] c"struggle starts\00", align 1, !dbg !28
@.str.4 = private unnamed_addr constant [12 x i8] c"blows start\00", align 1, !dbg !33
@.str.5 = private unnamed_addr constant [14 x i8] c"vanish starts\00", align 1, !dbg !38
@.str.6 = private unnamed_addr constant [14 x i8] c"struggle over\00", align 1, !dbg !40
@.str.7 = private unnamed_addr constant [11 x i8] c"blows over\00", align 1, !dbg !42
@.str.8 = private unnamed_addr constant [12 x i8] c"vanish over\00", align 1, !dbg !47
@.str.9 = private unnamed_addr constant [32 x i8] c"beam_struggle_cpu_power_percent\00", align 1, !dbg !62
@.str.10 = private unnamed_addr constant [32 x i8] c"dash_struggle_cpu_power_percent\00", align 1, !dbg !67
@.str.11 = private unnamed_addr constant [21 x i8] c"beam_struggle_length\00", align 1, !dbg !69
@.str.12 = private unnamed_addr constant [21 x i8] c"dash_struggle_length\00", align 1, !dbg !74
@switch.table.BtlClash_UpdateA = private unnamed_addr constant [3 x i32] [i32 8388608, i32 16777216, i32 33554432], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StoryForceClash(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !88 {
    #dbg_value(i32 %0, !92, !DIExpression(), !195)
    #dbg_value(i32 %1, !93, !DIExpression(), !195)
  %3 = tail call i32 @BtlChar_GetCount() #8, !dbg !196
  %4 = icmp ult i32 %0, %3, !dbg !198
  br i1 %4, label %5, label %48, !dbg !199

5:                                                ; preds = %2
  %6 = tail call i32 @BtlChar_GetCount() #8, !dbg !200
  %7 = icmp ult i32 %1, %6, !dbg !201
  br i1 %7, label %8, label %48, !dbg !202

8:                                                ; preds = %5
  %9 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !203
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 64, !dbg !204
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !204
  %12 = icmp ne i32 %11, 0, !dbg !205
  %13 = load i32, ptr @sPortClashPending, align 4
  %14 = icmp sgt i32 %13, 0
  %15 = select i1 %12, i1 true, i1 %14, !dbg !206
  br i1 %15, label %48, label %16, !dbg !206

16:                                               ; preds = %8
  %17 = tail call ptr @BtlChar_Get(i32 noundef %0) #8, !dbg !207
  %18 = tail call ptr @BtlChar_GetPos(ptr noundef %17) #8, !dbg !208
  %19 = addrspacecast ptr %18 to ptr addrspace(271), !dbg !209
    #dbg_value(ptr addrspace(271) %19, !94, !DIExpression(), !195)
  %20 = tail call ptr @BtlChar_Get(i32 noundef %1) #8, !dbg !210
  %21 = tail call ptr @BtlChar_GetPos(ptr noundef %20) #8, !dbg !211
  %22 = addrspacecast ptr %21 to ptr addrspace(271), !dbg !212
    #dbg_value(ptr addrspace(271) %22, !105, !DIExpression(), !195)
  %23 = load float, ptr addrspace(271) %19, align 4, !dbg !213
  %24 = load float, ptr addrspace(271) %22, align 4, !dbg !214
  %25 = fsub float %23, %24, !dbg !215
    #dbg_value(float %25, !106, !DIExpression(), !195)
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 4, !dbg !216
  %27 = load float, ptr addrspace(271) %26, align 4, !dbg !216
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 4, !dbg !217
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !217
  %30 = fsub float %27, %29, !dbg !218
    #dbg_value(float %30, !108, !DIExpression(), !195)
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 8, !dbg !219
  %32 = load float, ptr addrspace(271) %31, align 4, !dbg !219
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %22, i32 8, !dbg !220
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !220
  %35 = fsub float %32, %34, !dbg !221
    #dbg_value(float %35, !109, !DIExpression(), !195)
  %36 = fmul float %25, %25, !dbg !222
  %37 = fmul float %30, %30, !dbg !224
  %38 = fadd float %36, %37, !dbg !225
  %39 = fmul float %35, %35, !dbg !226
  %40 = fadd float %38, %39, !dbg !227
  %41 = fcmp ult float %40, 9.000000e+02, !dbg !228
  br i1 %41, label %42, label %48, !dbg !229

42:                                               ; preds = %16
  %43 = tail call i32 @Port_ClashPair(i32 noundef %0, i32 noundef %1) #9, !dbg !230
  %44 = icmp eq i32 %43, 0, !dbg !231
  br i1 %44, label %48, label %45, !dbg !232

45:                                               ; preds = %42
  %46 = tail call ptr @BtlChar_Get(i32 noundef %0) #8, !dbg !233
    #dbg_value(ptr %46, !110, !DIExpression(), !234)
  tail call void @BtlChar_SetFlag(ptr noundef %46, i32 noundef 97) #8, !dbg !235
  %47 = tail call ptr @BtlChar_Get(i32 noundef %1) #8, !dbg !236
    #dbg_value(ptr %47, !193, !DIExpression(), !237)
  tail call void @BtlChar_SetFlag(ptr noundef %47, i32 noundef 97) #8, !dbg !238
  br label %48, !dbg !239

48:                                               ; preds = %16, %42, %2, %5, %8, %45
  %49 = phi i32 [ 1, %45 ], [ 0, %2 ], [ 0, %8 ], [ 0, %5 ], [ 0, %42 ], [ 0, %16 ], !dbg !195
  ret i32 %49, !dbg !240
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !241 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !244 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !266 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_ClashPair(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !269 {
    #dbg_value(i32 %0, !271, !DIExpression(), !273)
    #dbg_value(i32 %1, !272, !DIExpression(), !273)
  %3 = icmp eq i32 %0, %1, !dbg !274
  br i1 %3, label %34, label %4, !dbg !276

4:                                                ; preds = %2
  %5 = tail call i32 @BtlChar_GetCount() #8, !dbg !277
  %6 = icmp ult i32 %0, %5, !dbg !278
  br i1 %6, label %7, label %34, !dbg !279

7:                                                ; preds = %4
  %8 = tail call i32 @BtlChar_GetCount() #8, !dbg !280
  %9 = icmp ult i32 %1, %8, !dbg !281
  br i1 %9, label %10, label %34, !dbg !282

10:                                               ; preds = %7
  %11 = tail call i32 @Port_IsEnemy(i32 noundef %0, i32 noundef %1) #8, !dbg !283
  %12 = icmp eq i32 %11, 0, !dbg !284
  br i1 %12, label %34, label %13, !dbg !285

13:                                               ; preds = %10
  %14 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !286
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %14, i32 64, !dbg !290
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !290
  %17 = icmp eq i32 %16, 0, !dbg !291
  %18 = load i32, ptr @sPortClashPending, align 4, !dbg !292
  %19 = icmp slt i32 %18, 1, !dbg !292
  %20 = select i1 %17, i1 %19, i1 false, !dbg !293
  br i1 %20, label %31, label %21, !dbg !294

21:                                               ; preds = %13
  %22 = load i32, ptr @gPortClash, align 4, !dbg !295
  %23 = icmp eq i32 %0, %22, !dbg !296
  %24 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4
  %25 = icmp eq i32 %1, %24
  %26 = select i1 %23, i1 %25, i1 false, !dbg !297
  br i1 %26, label %31, label %27, !dbg !297

27:                                               ; preds = %21
  %28 = icmp eq i32 %0, %24, !dbg !298
  %29 = icmp eq i32 %1, %22
  %30 = and i1 %29, %28, !dbg !299
  br i1 %30, label %31, label %34, !dbg !299

31:                                               ; preds = %27, %21, %13
  %32 = tail call i32 @llvm.smin.i32(i32 %0, i32 %1), !dbg !300
  store i32 %32, ptr @gPortClash, align 4, !dbg !301
  %33 = tail call i32 @llvm.smax.i32(i32 %0, i32 %1), !dbg !302
  store i32 %33, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !303
  store i32 10, ptr @sPortClashPending, align 4, !dbg !304
  tail call void @Port_TargetHit(i32 noundef %0, i32 noundef %1) #8, !dbg !305
  br label %34, !dbg !306

34:                                               ; preds = %27, %2, %4, %7, %10, %31
  %35 = phi i32 [ 0, %2 ], [ 1, %31 ], [ 0, %10 ], [ 0, %7 ], [ 0, %4 ], [ 0, %27 ], !dbg !273
  ret i32 %35, !dbg !307
}

; Function Attrs: noimplicitfloat
declare !dbg !308 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 2) i32 @Port_ClashBusy() local_unnamed_addr #3 !dbg !287 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !311
  %2 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 64, !dbg !312
  %3 = load i32, ptr addrspace(271) %2, align 4, !dbg !312
  %4 = icmp ne i32 %3, 0, !dbg !313
  %5 = load i32, ptr @sPortClashPending, align 4, !dbg !314
  %6 = icmp sgt i32 %5, 0, !dbg !314
  %7 = select i1 %4, i1 true, i1 %6, !dbg !314
  %8 = zext i1 %7 to i32, !dbg !315
  ret i32 %8, !dbg !316
}

; Function Attrs: noimplicitfloat
declare !dbg !317 dso_local i32 @Port_IsEnemy(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !318 dso_local void @Port_TargetHit(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_ClashPartner(i32 noundef %0) local_unnamed_addr #0 !dbg !321 {
    #dbg_value(i32 %0, !325, !DIExpression(), !326)
  %2 = tail call i32 @BtlChar_GetCount() #8, !dbg !327
  %3 = icmp sgt i32 %2, 2, !dbg !329
  br i1 %3, label %4, label %18, !dbg !330

4:                                                ; preds = %1
  %5 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !331
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 64, !dbg !333
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !333
  %8 = icmp eq i32 %7, 0, !dbg !334
  %9 = load i32, ptr @sPortClashPending, align 4, !dbg !335
  %10 = icmp slt i32 %9, 1, !dbg !335
  %11 = select i1 %8, i1 %10, i1 false, !dbg !336
  br i1 %11, label %18, label %12, !dbg !337

12:                                               ; preds = %4
  %13 = load i32, ptr @gPortClash, align 4, !dbg !338
  %14 = icmp eq i32 %0, %13, !dbg !341
  %15 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !342
  br i1 %14, label %19, label %16, !dbg !343

16:                                               ; preds = %12
  %17 = icmp eq i32 %0, %15, !dbg !344
  br i1 %17, label %19, label %18, !dbg !346

18:                                               ; preds = %16, %4, %1
  br label %19, !dbg !347

19:                                               ; preds = %12, %16, %18
  %20 = phi i32 [ %13, %16 ], [ -1, %18 ], [ %15, %12 ], !dbg !326
  ret i32 %20, !dbg !348
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlClash_BothInClashA() local_unnamed_addr #0 !dbg !349 {
  %1 = load i32, ptr @gPortClash, align 4, !dbg !350
  %2 = tail call i32 @BtlCharApi_IsInClashA(i32 noundef %1) #8, !dbg !352
  %3 = icmp eq i32 %2, 0, !dbg !353
  br i1 %3, label %8, label %4, !dbg !354

4:                                                ; preds = %0
  %5 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !355
  %6 = tail call i32 @BtlCharApi_IsInClashA(i32 noundef %5) #8, !dbg !356
  %7 = icmp eq i32 %6, 0, !dbg !357
  br i1 %7, label %8, label %9, !dbg !358

8:                                                ; preds = %4, %0
  br label %9, !dbg !359

9:                                                ; preds = %4, %8
  %10 = phi i32 [ 0, %8 ], [ 1, %4 ], !dbg !360
  ret i32 %10, !dbg !361
}

; Function Attrs: noimplicitfloat
declare !dbg !362 dso_local i32 @BtlCharApi_IsInClashA(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlClash_HoldClashA(i32 noundef %0) local_unnamed_addr #0 !dbg !363 {
    #dbg_value(i32 %0, !367, !DIExpression(), !372)
  %2 = tail call i32 @BtlCharApi_IsInClashA(i32 noundef %0) #8, !dbg !373
  %3 = icmp eq i32 %2, 0, !dbg !374
  br i1 %3, label %6, label %4, !dbg !375

4:                                                ; preds = %1
  %5 = tail call ptr @BtlChar_Get(i32 noundef %0) #8, !dbg !376
    #dbg_value(ptr %5, !368, !DIExpression(), !377)
  tail call void @BtlChar_SetHeldFlag(ptr noundef %5, i32 noundef 195) #8, !dbg !378
  br label %6, !dbg !379

6:                                                ; preds = %4, %1
  ret void, !dbg !380
}

; Function Attrs: noimplicitfloat
declare !dbg !381 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlClash_BothInActionFA() local_unnamed_addr #0 !dbg !382 {
  %1 = load i32, ptr @gPortClash, align 4, !dbg !385
  %2 = tail call ptr @BtlChar_Get(i32 noundef %1) #8, !dbg !386
  %3 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #8, !dbg !387
    #dbg_value(i32 %3, !384, !DIExpression(), !388)
  %4 = icmp eq i32 %3, 250, !dbg !389
  br i1 %4, label %5, label %11, !dbg !391

5:                                                ; preds = %0
  %6 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !392
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #8, !dbg !393
  %8 = tail call i32 @BtlAct_GetCurrent(ptr noundef %7) #8, !dbg !394
  %9 = icmp eq i32 %8, 250, !dbg !395
  %10 = zext i1 %9 to i32, !dbg !396
  br label %11, !dbg !397

11:                                               ; preds = %0, %5
  %12 = phi i32 [ %10, %5 ], [ 0, %0 ], !dbg !388
  ret i32 %12, !dbg !398
}

; Function Attrs: noimplicitfloat
declare !dbg !399 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlClash_EndActionFA(i32 noundef %0) local_unnamed_addr #0 !dbg !402 {
    #dbg_value(i32 %0, !404, !DIExpression(), !407)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #8, !dbg !408
    #dbg_value(ptr addrspace(271) poison, !405, !DIExpression(), !407)
  %3 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #8, !dbg !409
  %4 = icmp eq i32 %3, 250, !dbg !411
  br i1 %4, label %5, label %6, !dbg !412

5:                                                ; preds = %1
  tail call void @BtlChar_SetFlag(ptr noundef %2, i32 noundef 191) #8, !dbg !413
  br label %6, !dbg !415

6:                                                ; preds = %5, %1
  ret void, !dbg !416
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlClash_BothInActionFB() local_unnamed_addr #0 !dbg !417 {
  %1 = load i32, ptr @gPortClash, align 4, !dbg !420
  %2 = tail call ptr @BtlChar_Get(i32 noundef %1) #8, !dbg !421
  %3 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #8, !dbg !422
    #dbg_value(i32 %3, !419, !DIExpression(), !423)
  %4 = icmp eq i32 %3, 251, !dbg !424
  br i1 %4, label %5, label %11, !dbg !426

5:                                                ; preds = %0
  %6 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !427
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #8, !dbg !428
  %8 = tail call i32 @BtlAct_GetCurrent(ptr noundef %7) #8, !dbg !429
  %9 = icmp eq i32 %8, 251, !dbg !430
  %10 = zext i1 %9 to i32, !dbg !431
  br label %11, !dbg !432

11:                                               ; preds = %0, %5
  %12 = phi i32 [ %10, %5 ], [ 0, %0 ], !dbg !423
  ret i32 %12, !dbg !433
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlClash_BothInActionFC() local_unnamed_addr #0 !dbg !434 {
  %1 = load i32, ptr @gPortClash, align 4, !dbg !437
  %2 = tail call ptr @BtlChar_Get(i32 noundef %1) #8, !dbg !438
  %3 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #8, !dbg !439
    #dbg_value(i32 %3, !436, !DIExpression(), !440)
  %4 = icmp eq i32 %3, 252, !dbg !441
  br i1 %4, label %5, label %11, !dbg !443

5:                                                ; preds = %0
  %6 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !444
  %7 = tail call ptr @BtlChar_Get(i32 noundef %6) #8, !dbg !445
  %8 = tail call i32 @BtlAct_GetCurrent(ptr noundef %7) #8, !dbg !446
  %9 = icmp eq i32 %8, 252, !dbg !447
  %10 = zext i1 %9 to i32, !dbg !448
  br label %11, !dbg !449

11:                                               ; preds = %0, %5
  %12 = phi i32 [ %10, %5 ], [ 0, %0 ], !dbg !440
  ret i32 %12, !dbg !450
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlClash_EndActionFC(i32 noundef %0) local_unnamed_addr #0 !dbg !451 {
    #dbg_value(i32 %0, !453, !DIExpression(), !455)
  %2 = tail call ptr @BtlChar_Get(i32 noundef %0) #8, !dbg !456
    #dbg_value(ptr addrspace(271) poison, !454, !DIExpression(), !455)
  %3 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #8, !dbg !457
  %4 = icmp eq i32 %3, 252, !dbg !459
  br i1 %4, label %5, label %6, !dbg !460

5:                                                ; preds = %1
  tail call void @BtlChar_SetFlag(ptr noundef %2, i32 noundef 198) #8, !dbg !461
  br label %6, !dbg !463

6:                                                ; preds = %5, %1
  ret void, !dbg !464
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlClash_SetOrbitCut(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !465 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !476
    #dbg_assign(i1 poison, !469, !DIExpression(), !476, ptr %3, !DIExpression(), !477)
    #dbg_value(i32 %0, !467, !DIExpression(), !477)
    #dbg_value(i32 %1, !468, !DIExpression(), !477)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !478
    #dbg_value(i32 3, !471, !DIExpression(), !477)
    #dbg_value(i32 17, !472, !DIExpression(), !477)
  %4 = tail call ptr @BtlChar_Get(i32 noundef %0) #8, !dbg !479
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !480
    #dbg_value(ptr addrspace(271) %5, !470, !DIExpression(), !477)
    #dbg_value(float 0.000000e+00, !473, !DIExpression(), !477)
  call void @BtlOpp_GetDelta(ptr noundef %4, ptr noundef nonnull %3) #8, !dbg !481
    #dbg_value(float 0.000000e+00, !474, !DIExpression(), !477)
    #dbg_value(float 0.000000e+00, !475, !DIExpression(), !477)
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #8, !dbg !482
  switch i32 %1, label %52 [
    i32 0, label %6
    i32 1, label %18
    i32 2, label %30
  ], !dbg !483

6:                                                ; preds = %2
  %7 = load i32, ptr @gPortClash, align 4, !dbg !484
  %8 = icmp eq i32 %0, %7, !dbg !487
  %9 = select i1 %8, float 0x4003333320000000, float 0xC003333320000000
    #dbg_value(float %9, !475, !DIExpression(), !477)
    #dbg_value(float 0.000000e+00, !473, !DIExpression(), !477)
  %10 = call ptr @BtlChar_GetPos(ptr noundef %4) #8, !dbg !488
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 148, !dbg !489
  %12 = load float, ptr %11, align 4, !dbg !489
  %13 = fsub float %12, %9, !dbg !490
  %14 = call float @BtlUtil_WrapAngle(float noundef %13) #8, !dbg !491
    #dbg_value(float %14, !474, !DIExpression(), !477)
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !492
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !492
  %17 = call float @BtlCharApi_GetHeight(i32 noundef %16) #8, !dbg !493
    #dbg_value(float %17, !475, !DIExpression(), !477)
    #dbg_value(float %51, !475, !DIExpression(), !477)
  br label %44, !dbg !494

18:                                               ; preds = %2
  %19 = load i32, ptr @gPortClash, align 4, !dbg !495
  %20 = icmp eq i32 %0, %19, !dbg !497
  %21 = select i1 %20, float 5.000000e-01, float -5.000000e-01
    #dbg_value(float %21, !475, !DIExpression(), !477)
    #dbg_value(float 0.000000e+00, !473, !DIExpression(), !477)
  %22 = call ptr @BtlChar_GetPos(ptr noundef %4) #8, !dbg !498
  %23 = getelementptr inbounds nuw i8, ptr %22, i64 148, !dbg !499
  %24 = load float, ptr %23, align 4, !dbg !499
  %25 = fsub float %24, %21, !dbg !500
  %26 = call float @BtlUtil_WrapAngle(float noundef %25) #8, !dbg !501
    #dbg_value(float %26, !474, !DIExpression(), !477)
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !502
  %28 = load i32, ptr addrspace(271) %27, align 4, !dbg !502
  %29 = call float @BtlCharApi_GetHeight(i32 noundef %28) #8, !dbg !503
    #dbg_value(float %29, !475, !DIExpression(), !477)
    #dbg_value(float %51, !475, !DIExpression(), !477)
  br label %44, !dbg !504

30:                                               ; preds = %2
    #dbg_value(float 0x400921FB40000000, !475, !DIExpression(), !477)
    #dbg_value(i32 48, !471, !DIExpression(), !477)
    #dbg_value(i32 48, !472, !DIExpression(), !477)
  %31 = call ptr @BtlChar_GetPos(ptr noundef %4) #8, !dbg !505
  %32 = getelementptr inbounds nuw i8, ptr %31, i64 148, !dbg !506
  %33 = load float, ptr %32, align 4, !dbg !506
  %34 = fadd float %33, 0xC00921FB40000000, !dbg !507
  %35 = call float @BtlUtil_WrapAngle(float noundef %34) #8, !dbg !508
    #dbg_value(float %35, !474, !DIExpression(), !477)
  %36 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !509
  %37 = load float, ptr %36, align 4, !dbg !509
  %38 = call float @Mathf_Asin(float noundef %37) #8, !dbg !510
  %39 = fadd float %38, 0xBFC9999980000000, !dbg !511
    #dbg_value(float %39, !473, !DIExpression(), !477)
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !512
  %41 = load i32, ptr addrspace(271) %40, align 4, !dbg !512
  %42 = call float @BtlCharApi_GetHeight(i32 noundef %41) #8, !dbg !513
  %43 = fmul float %42, 0x3FD9999980000000, !dbg !514
    #dbg_value(float %43, !475, !DIExpression(), !477)
    #dbg_value(float %51, !475, !DIExpression(), !477)
  br label %44, !dbg !515

44:                                               ; preds = %6, %18, %30
  %45 = phi float [ %43, %30 ], [ %29, %18 ], [ %17, %6 ]
  %46 = phi i32 [ 48, %30 ], [ 3, %18 ], [ 3, %6 ]
  %47 = phi i32 [ 48, %30 ], [ 17, %18 ], [ 17, %6 ]
  %48 = phi float [ %39, %30 ], [ 0.000000e+00, %18 ], [ 0.000000e+00, %6 ]
  %49 = phi float [ %35, %30 ], [ %26, %18 ], [ %14, %6 ]
  %50 = call float @EftStruggle_GetCamDist(i32 noundef %0, i32 noundef %1) #8, !dbg !516
  %51 = fadd float %45, %50, !dbg !516
  br label %52, !dbg !517

52:                                               ; preds = %44, %2
  %53 = phi i32 [ 3, %2 ], [ %46, %44 ], !dbg !477
  %54 = phi i32 [ 17, %2 ], [ %47, %44 ], !dbg !477
  %55 = phi float [ 0.000000e+00, %2 ], [ %48, %44 ], !dbg !477
  %56 = phi float [ 0.000000e+00, %2 ], [ %49, %44 ], !dbg !477
  %57 = phi float [ 0.000000e+00, %2 ], [ %51, %44 ], !dbg !477
    #dbg_value(float %57, !475, !DIExpression(), !477)
    #dbg_value(float %56, !474, !DIExpression(), !477)
    #dbg_value(float %55, !473, !DIExpression(), !477)
    #dbg_value(i32 %54, !472, !DIExpression(), !477)
    #dbg_value(i32 %53, !471, !DIExpression(), !477)
  call void @ChrCam_SetCut(ptr noundef %4, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull @D_002EC2A0, i32 noundef %53, float noundef %56, float noundef 0.000000e+00, float noundef %55, float noundef 0.000000e+00, float noundef %57, float noundef 0.000000e+00, i32 noundef %53, i32 noundef %54, i32 noundef %54, i32 noundef 1, i32 noundef 69) #8, !dbg !517
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !518
  ret void, !dbg !519
}

; Function Attrs: noimplicitfloat
declare !dbg !520 dso_local void @BtlOpp_GetDelta(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !524 dso_local void @Vec3_Normalize(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !527 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !530 dso_local float @BtlCharApi_GetHeight(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !533 dso_local float @EftStruggle_GetCamDist(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !536 dso_local float @Mathf_Asin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !537 dso_local void @ChrCam_SetCut(ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, ptr noundef, i32 noundef, float noundef, float noundef, float noundef, float noundef, float noundef, float noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlClash_SetMidCut(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !540 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !570
    #dbg_assign(i1 poison, !546, !DIExpression(), !570, ptr %3, !DIExpression(), !571)
  %4 = alloca %struct.Vec4, align 4, !DIAssignID !572
    #dbg_assign(i1 poison, !547, !DIExpression(), !572, ptr %4, !DIExpression(), !571)
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !573
    #dbg_assign(i1 poison, !548, !DIExpression(), !573, ptr %5, !DIExpression(), !571)
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !574
    #dbg_assign(i1 poison, !549, !DIExpression(), !574, ptr %6, !DIExpression(), !571)
    #dbg_value(ptr %0, !544, !DIExpression(), !571)
    #dbg_value(float %1, !545, !DIExpression(), !571)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !575
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #10, !dbg !576
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #10, !dbg !577
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #10, !dbg !578
  %7 = load i32, ptr @gPortClash, align 4, !dbg !579
  %8 = tail call ptr @BtlChar_Get(i32 noundef %7) #8, !dbg !580
    #dbg_value(ptr addrspace(271) poison, !550, !DIExpression(), !571)
    #dbg_value(float 0x3FF921FB40000000, !551, !DIExpression(), !571)
  call void @BtlOpp_GetDelta(ptr noundef %8, ptr noundef nonnull %3) #8, !dbg !581
    #dbg_value(float 5.000000e-01, !552, !DIExpression(), !571)
  %9 = fmul float %1, 0x3FF921FB40000000, !dbg !582
    #dbg_value(float %9, !551, !DIExpression(), !571)
    #dbg_value(float 5.000000e+01, !553, !DIExpression(), !571)
  call void @Vec3_Normalize(ptr noundef nonnull %3, ptr noundef nonnull %3) #8, !dbg !583
  %10 = load i32, ptr @gPortClash, align 4, !dbg !584
  call void @BtlCharApi_GetNodePos(i32 noundef %10, i32 noundef 17, ptr noundef nonnull %5) #8, !dbg !585
  %11 = fmul float %9, 5.000000e-01, !dbg !586
    #dbg_value(float %11, !551, !DIExpression(), !571)
  %12 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !587
  call void @BtlCharApi_GetNodePos(i32 noundef %12, i32 noundef 17, ptr noundef nonnull %6) #8, !dbg !588
  %13 = fmul float %1, 0x3FE3333320000000, !dbg !589
  %14 = fadd float %13, 5.000000e-01, !dbg !590
  call void @Vec4_Lerp(ptr noundef nonnull %4, ptr noundef nonnull %6, ptr noundef nonnull %5, float noundef %14) #8, !dbg !591
  %15 = fadd float %11, 0xBFF921FB40000000, !dbg !592
    #dbg_value(float %15, !551, !DIExpression(), !571)
  %16 = load float, ptr %3, align 4, !dbg !593
  %17 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !594
  %18 = load float, ptr %17, align 4, !dbg !594
  %19 = call float @Port_atan2f(float noundef %16, float noundef %18) #8, !dbg !595
  %20 = fadd float %15, %19, !dbg !596
  %21 = call float @BtlUtil_WrapAngle(float noundef %20) #8, !dbg !597
    #dbg_value(float %21, !554, !DIExpression(), !571)
  %22 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !598
  %23 = load float, ptr %22, align 4, !dbg !598
  %24 = call float @Mathf_Asin(float noundef %23) #8, !dbg !599
  %25 = fneg float %24, !dbg !600
    #dbg_value(float %25, !555, !DIExpression(), !571)
  %26 = fmul float %1, %25, !dbg !601
    #dbg_value(float %26, !555, !DIExpression(), !571)
    #dbg_value(float 0.000000e+00, !556, !DIExpression(), !602)
  %27 = call float @EftStruggle_GetMidDist() #8, !dbg !603
  %28 = fadd float %27, 5.000000e+01, !dbg !604
    #dbg_value(float %28, !558, !DIExpression(), !602)
    #dbg_value(float 0.000000e+00, !559, !DIExpression(), !602)
    #dbg_value(float %26, !560, !DIExpression(), !602)
    #dbg_value(float 0.000000e+00, !561, !DIExpression(), !602)
    #dbg_value(float %21, !562, !DIExpression(), !602)
    #dbg_value(ptr @D_002EC2A0, !563, !DIExpression(), !602)
    #dbg_value(ptr %4, !564, !DIExpression(), !602)
    #dbg_value(ptr @D_002EC2A0, !565, !DIExpression(), !602)
    #dbg_value(ptr %0, !566, !DIExpression(), !602)
    #dbg_value(ptr @D_002EC2A0, !567, !DIExpression(), !602)
    #dbg_value(ptr %0, !568, !DIExpression(), !602)
    #dbg_value(ptr addrspace(271) poison, !569, !DIExpression(), !602)
  call void @ChrCam_SetCut(ptr noundef %8, ptr noundef %0, ptr noundef nonnull @D_002EC2A0, ptr noundef %0, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull %4, ptr noundef nonnull @D_002EC2A0, i32 noundef -1, float noundef %21, float noundef 0.000000e+00, float noundef %26, float noundef 0.000000e+00, float noundef %28, float noundef 0.000000e+00, i32 noundef -1, i32 noundef -1, i32 noundef -1, i32 noundef 1, i32 noundef 69) #8, !dbg !605
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #10, !dbg !606
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #10, !dbg !606
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #10, !dbg !606
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !606
  ret void, !dbg !607
}

; Function Attrs: noimplicitfloat
declare !dbg !608 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !611 dso_local void @Vec4_Lerp(ptr noundef, ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !614 dso_local float @Port_atan2f(float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !617 dso_local float @EftStruggle_GetMidDist() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_VanishPathsReady() local_unnamed_addr #0 !dbg !620 {
  %1 = tail call i32 @BtlStage_GetPathCount() #8, !dbg !635
    #dbg_value(i32 %1, !623, !DIExpression(), !636)
  %2 = icmp slt i32 %1, 3, !dbg !637
  br i1 %2, label %23, label %6, !dbg !639

3:                                                ; preds = %19
  %4 = add nuw nsw i32 %7, 1, !dbg !640
    #dbg_value(i32 %4, !622, !DIExpression(), !636)
  %5 = icmp eq i32 %4, %1, !dbg !641
  br i1 %5, label %23, label %6, !dbg !642, !llvm.loop !643

6:                                                ; preds = %0, %3
  %7 = phi i32 [ %4, %3 ], [ 1, %0 ]
    #dbg_value(i32 %7, !622, !DIExpression(), !636)
  %8 = tail call ptr @BtlStage_GetPath(i32 noundef %7) #8, !dbg !646
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !647
    #dbg_value(ptr addrspace(271) %9, !624, !DIExpression(), !648)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !649
  br i1 %10, label %23, label %11, !dbg !651

11:                                               ; preds = %6
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !652
  %13 = load ptr addrspace(271), ptr addrspace(271) %12, align 4, !dbg !652
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !653
  br i1 %14, label %23, label %15, !dbg !654

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !655
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !655
  %18 = icmp slt i32 %17, 0, !dbg !656
  br i1 %18, label %23, label %19, !dbg !657

19:                                               ; preds = %15
  %20 = load i32, ptr addrspace(271) %9, align 4, !dbg !658
  %21 = sub nsw i32 %20, %17, !dbg !659
  %22 = icmp slt i32 %21, 2, !dbg !660
    #dbg_value(i32 %7, !622, !DIExpression(DW_OP_plus_uconst, 1, DW_OP_stack_value), !636)
  br i1 %22, label %23, label %3, !dbg !661

23:                                               ; preds = %3, %19, %15, %11, %6, %0
  %24 = phi i32 [ 0, %0 ], [ 1, %3 ], [ 0, %15 ], [ 0, %11 ], [ 0, %6 ], [ 0, %19 ], !dbg !636
  ret i32 %24, !dbg !662
}

; Function Attrs: noimplicitfloat
declare !dbg !663 dso_local i32 @BtlStage_GetPathCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !664 dso_local ptr @BtlStage_GetPath(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlClash_SetPathCut(i32 noundef %0) local_unnamed_addr #0 !dbg !668 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !691
    #dbg_assign(i1 poison, !671, !DIExpression(), !691, ptr %2, !DIExpression(), !692)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !693
    #dbg_assign(i1 poison, !672, !DIExpression(), !693, ptr %3, !DIExpression(), !692)
    #dbg_value(i32 %0, !670, !DIExpression(), !692)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !694
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !695
  %4 = tail call ptr @BtlStage_GetPath(i32 noundef %0) #8, !dbg !696
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !697
    #dbg_value(ptr addrspace(271) %5, !673, !DIExpression(), !692)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !698
  br i1 %6, label %34, label %7, !dbg !699

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !700
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !701
    #dbg_value(ptr addrspace(271) %9, !674, !DIExpression(), !702)
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !703
  store float %10, ptr %2, align 4, !dbg !704, !DIAssignID !705
    #dbg_assign(float %10, !671, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !705, ptr %2, !DIExpression(), !692)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !706
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !707
  %13 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !708
  store float %12, ptr %13, align 4, !dbg !709, !DIAssignID !710
    #dbg_assign(float %12, !671, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !710, ptr %13, !DIExpression(), !692)
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !711
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !712
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !713
  store float %15, ptr %16, align 4, !dbg !714, !DIAssignID !715
    #dbg_assign(float %15, !671, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !715, ptr %16, !DIExpression(), !692)
  %17 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !716
  store float 1.000000e+00, ptr %17, align 4, !dbg !717, !DIAssignID !718
    #dbg_assign(float 1.000000e+00, !671, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !718, ptr %17, !DIExpression(), !692)
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 20, !dbg !719
  %19 = load float, ptr addrspace(271) %18, align 4, !dbg !719
  %20 = tail call float @Port_sinf(float noundef %19) #8, !dbg !720
  %21 = fadd float %10, %20, !dbg !721
  store float %21, ptr %3, align 4, !dbg !722, !DIAssignID !723
    #dbg_assign(float %21, !672, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !723, ptr %3, !DIExpression(), !692)
  %22 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 16, !dbg !724
  %23 = load float, ptr addrspace(271) %22, align 4, !dbg !724
  %24 = tail call float @Port_sinf(float noundef %23) #8, !dbg !725
  %25 = fsub float %12, %24, !dbg !726
  %26 = getelementptr inbounds nuw i8, ptr %3, i64 4, !dbg !727
  store float %25, ptr %26, align 4, !dbg !728, !DIAssignID !729
    #dbg_assign(float %25, !672, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !729, ptr %26, !DIExpression(), !692)
  %27 = load float, ptr addrspace(271) %18, align 4, !dbg !730
  %28 = tail call float @Port_cosf(float noundef %27) #8, !dbg !731
  %29 = fadd float %15, %28, !dbg !732
  %30 = getelementptr inbounds nuw i8, ptr %3, i64 8, !dbg !733
  store float %29, ptr %30, align 4, !dbg !734, !DIAssignID !735
    #dbg_assign(float %29, !672, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !735, ptr %30, !DIExpression(), !692)
  %31 = getelementptr inbounds nuw i8, ptr %3, i64 12, !dbg !736
  store float 1.000000e+00, ptr %31, align 4, !dbg !737, !DIAssignID !738
    #dbg_assign(float 1.000000e+00, !672, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !738, ptr %31, !DIExpression(), !692)
    #dbg_value(float 0.000000e+00, !677, !DIExpression(), !739)
    #dbg_value(float 0.000000e+00, !679, !DIExpression(), !739)
    #dbg_value(float 0.000000e+00, !680, !DIExpression(), !739)
    #dbg_value(float 0.000000e+00, !681, !DIExpression(), !739)
    #dbg_value(float 0.000000e+00, !682, !DIExpression(), !739)
    #dbg_value(float 0.000000e+00, !683, !DIExpression(), !739)
    #dbg_value(ptr @D_002EC2A0, !684, !DIExpression(), !739)
    #dbg_value(ptr %3, !685, !DIExpression(), !739)
    #dbg_value(ptr @D_002EC2A0, !686, !DIExpression(), !739)
    #dbg_value(ptr %2, !687, !DIExpression(), !739)
    #dbg_value(ptr @D_002EC2A0, !688, !DIExpression(), !739)
    #dbg_value(ptr %2, !689, !DIExpression(), !739)
  %32 = load i32, ptr @gPortClash, align 4, !dbg !740
  %33 = tail call ptr @BtlChar_Get(i32 noundef %32) #8, !dbg !741
    #dbg_value(ptr %33, !690, !DIExpression(), !739)
  call void @ChrCam_SetCut(ptr noundef %33, ptr noundef nonnull %2, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull %2, ptr noundef nonnull @D_002EC2A0, ptr noundef nonnull %3, ptr noundef nonnull @D_002EC2A0, i32 noundef -1, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, float noundef 0.000000e+00, i32 noundef -1, i32 noundef -1, i32 noundef -1, i32 noundef 1, i32 noundef 69) #8, !dbg !742
  br label %34, !dbg !743

34:                                               ; preds = %7, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !744
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !744
  ret void, !dbg !745
}

; Function Attrs: noimplicitfloat
declare !dbg !746 dso_local float @Port_sinf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !749 dso_local float @Port_cosf(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlClash_CalcBias(i32 noundef %0) local_unnamed_addr #0 !dbg !750 {
    #dbg_value(i32 %0, !752, !DIExpression(), !758)
  %2 = sitofp i32 %0 to float, !dbg !759
  %3 = fmul float %2, 0x3FA9999980000000, !dbg !760
    #dbg_value(float %3, !753, !DIExpression(), !758)
    #dbg_value(float 0x3FE9999980000000, !754, !DIExpression(), !761)
    #dbg_value(float 0xBFE9999980000000, !756, !DIExpression(), !761)
  %4 = tail call float @llvm.fabs.f32(float %3), !dbg !762
  %5 = fadd float %4, 1.000000e+00, !dbg !763
  %6 = fdiv float %3, %5, !dbg !764
    #dbg_value(float %6, !757, !DIExpression(), !761)
  %7 = tail call float @BtlUtil_ClampF(float noundef %6, float noundef 0xBFE9999980000000, float noundef 0x3FE9999980000000) #8, !dbg !765
  ret float %7, !dbg !766
}

; Function Attrs: mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fabs.f32(float) #4

; Function Attrs: noimplicitfloat
declare !dbg !767 dso_local float @BtlUtil_ClampF(float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local void @Port_ClashCpuReset(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #5 !dbg !770 {
    #dbg_value(i32 %0, !774, !DIExpression(), !777)
    #dbg_value(i32 %1, !775, !DIExpression(), !777)
    #dbg_value(i32 %2, !776, !DIExpression(), !777)
  %4 = icmp ult i32 %0, 16, !dbg !778
  br i1 %4, label %5, label %11, !dbg !778

5:                                                ; preds = %3
  %6 = zext nneg i32 %0 to i64, !dbg !780
  %7 = getelementptr inbounds nuw [2 x %struct.ModClashPace], ptr @sCpuClashPace, i64 %6, !dbg !780
  %8 = icmp ne i32 %2, 0, !dbg !781
  %9 = zext i1 %8 to i64, !dbg !780
  %10 = getelementptr inbounds nuw %struct.ModClashPace, ptr %7, i64 %9, !dbg !780
    #dbg_value(ptr %10, !782, !DIExpression(), !789)
    #dbg_value(i32 %1, !788, !DIExpression(), !789)
  store i64 0, ptr %10, align 8, !dbg !791
  br label %11, !dbg !792

11:                                               ; preds = %5, %3
  ret void, !dbg !793
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_ClashCpuPoint(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !794 {
    #dbg_value(i32 %0, !798, !DIExpression(), !807)
    #dbg_value(i32 %1, !799, !DIExpression(), !807)
    #dbg_value(i32 %2, !800, !DIExpression(), !807)
  %4 = tail call i32 @Port_NetActive() #8, !dbg !808
  %5 = icmp eq i32 %4, 0, !dbg !810
  br i1 %5, label %6, label %46, !dbg !811

6:                                                ; preds = %3
  %7 = tail call i32 @BattleReplay_IsActive() #8, !dbg !812
  %8 = icmp ne i32 %7, 0, !dbg !813
  %9 = icmp ugt i32 %0, 15, !dbg !814
  %10 = or i1 %9, %8, !dbg !814
  br i1 %10, label %46, label %11, !dbg !814

11:                                               ; preds = %6
  %12 = tail call ptr @BtlChar_Get(i32 noundef %0) #8, !dbg !815
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !816
    #dbg_value(ptr addrspace(271) %13, !801, !DIExpression(), !807)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !817
  br i1 %14, label %46, label %15, !dbg !818

15:                                               ; preds = %11
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 12, !dbg !819
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !819
  %18 = tail call i32 @BtlCharApi_IsInputInjected(i32 noundef %17) #8, !dbg !820
  %19 = icmp eq i32 %18, 0, !dbg !821
  br i1 %19, label %46, label %20, !dbg !822

20:                                               ; preds = %15
  %21 = load i32, ptr addrspace(271) %16, align 4, !dbg !823
  %22 = tail call i32 @BtlCharApi_GetCpuLevel(i32 noundef %21) #8, !dbg !824
    #dbg_value(i32 %22, !802, !DIExpression(), !825)
    #dbg_value(i32 %2, !804, !DIExpression(), !825)
    #dbg_value(i32 %1, !805, !DIExpression(), !825)
  %23 = zext nneg i32 %0 to i64, !dbg !826
  %24 = getelementptr inbounds nuw [2 x %struct.ModClashPace], ptr @sCpuClashPace, i64 %23, !dbg !826
  %25 = icmp ne i32 %2, 0, !dbg !827
  %26 = zext i1 %25 to i64, !dbg !826
  %27 = getelementptr inbounds nuw %struct.ModClashPace, ptr %24, i64 %26, !dbg !828
    #dbg_value(ptr %27, !806, !DIExpression(), !825)
    #dbg_value(ptr %27, !829, !DIExpression(), !839)
    #dbg_value(i32 %1, !834, !DIExpression(), !839)
    #dbg_value(i32 %2, !835, !DIExpression(), !839)
    #dbg_value(i32 %22, !836, !DIExpression(), !839)
  %28 = sext i32 %1 to i64, !dbg !841
  %29 = icmp eq i32 %2, 0, !dbg !842
  %30 = select i1 %29, i64 0, i64 -16, !dbg !842
  %31 = add nsw i64 %30, %28, !dbg !843
    #dbg_value(i64 %31, !837, !DIExpression(), !839)
  %32 = icmp slt i64 %31, 0, !dbg !844
  br i1 %32, label %46, label %33, !dbg !846

33:                                               ; preds = %20
    #dbg_value(i32 %22, !847, !DIExpression(), !852)
  %34 = icmp slt i32 %22, 7, !dbg !854
  %35 = icmp samesign ult i32 %22, 14, !dbg !855
  %36 = select i1 %35, i64 6, i64 8, !dbg !855
  %37 = select i1 %34, i64 4, i64 %36, !dbg !855
  %38 = mul nuw nsw i64 %37, %31, !dbg !856
    #dbg_value(i64 %38, !838, !DIExpression(), !839)
  %39 = load i64, ptr %27, align 8, !dbg !857
  %40 = icmp slt i64 %38, %39, !dbg !859
  br i1 %40, label %46, label %41, !dbg !860

41:                                               ; preds = %33
  %42 = add nsw i64 %39, 30, !dbg !861
  %43 = icmp sgt i64 %42, %38, !dbg !862
  %44 = add nuw nsw i64 %38, 30
  %45 = select i1 %43, i64 %42, i64 %44, !dbg !864
  store i64 %45, ptr %27, align 8, !dbg !865
  br label %46, !dbg !866

46:                                               ; preds = %41, %33, %20, %3, %6, %11, %15
  %47 = phi i32 [ 1, %3 ], [ 1, %15 ], [ 1, %11 ], [ 1, %6 ], [ 1, %41 ], [ 0, %20 ], [ 0, %33 ], !dbg !807
  ret i32 %47, !dbg !867
}

; Function Attrs: noimplicitfloat
declare !dbg !868 dso_local i32 @Port_NetActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !871 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !872 dso_local i32 @BtlCharApi_IsInputInjected(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !873 dso_local i32 @BtlCharApi_GetCpuLevel(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlClash_UpdateA(i32 noundef %0) local_unnamed_addr #0 !dbg !874 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !984
    #dbg_assign(i1 poison, !877, !DIExpression(), !984, ptr %2, !DIExpression(), !985)
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !986
    #dbg_assign(i1 poison, !878, !DIExpression(), !986, ptr %3, !DIExpression(), !985)
    #dbg_value(i32 %0, !876, !DIExpression(), !985)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !987
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #10, !dbg !988
  %4 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !989
    #dbg_value(ptr addrspace(271) %4, !879, !DIExpression(), !985)
  %5 = load i32, ptr @gPortClash, align 4, !dbg !990
  %6 = tail call ptr @BtlChar_Get(i32 noundef %5) #8, !dbg !991
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !992
    #dbg_value(ptr addrspace(271) %7, !958, !DIExpression(), !985)
  %8 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !993
  %9 = tail call ptr @BtlChar_Get(i32 noundef %8) #8, !dbg !994
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !995
    #dbg_value(ptr addrspace(271) %10, !959, !DIExpression(), !985)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 3660, !dbg !996
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !996
    #dbg_value(ptr %6, !997, !DIExpression(), !1005)
    #dbg_value(i32 %12, !1002, !DIExpression(), !1005)
    #dbg_value(i32 1, !1003, !DIExpression(), !1005)
  %13 = tail call i32 @Port_NetActive() #8, !dbg !1007
  %14 = icmp eq i32 %13, 0, !dbg !1009
  br i1 %14, label %15, label %36, !dbg !1010

15:                                               ; preds = %1
  %16 = tail call i32 @BattleReplay_IsActive() #8, !dbg !1011
  %17 = icmp eq i32 %16, 0, !dbg !1012
  br i1 %17, label %18, label %36, !dbg !1013

18:                                               ; preds = %15
  %19 = getelementptr inbounds nuw i8, ptr %6, i64 12, !dbg !1014
  %20 = load i32, ptr %19, align 4, !dbg !1014
  %21 = tail call i32 @BtlCharApi_IsInputInjected(i32 noundef %20) #8, !dbg !1016
  %22 = icmp eq i32 %21, 0, !dbg !1017
  br i1 %22, label %32, label %23, !dbg !1018

23:                                               ; preds = %18
  %24 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.9, i32 noundef 100) #8, !dbg !1019
    #dbg_value(i32 %24, !1004, !DIExpression(), !1005)
  %25 = tail call i32 @llvm.smax.i32(i32 %24, i32 25), !dbg !1021
    #dbg_value(i32 %25, !1004, !DIExpression(), !1005)
  %26 = tail call i32 @llvm.umin.i32(i32 %25, i32 200), !dbg !1023
    #dbg_value(i32 %26, !1004, !DIExpression(), !1005)
  %27 = sext i32 %12 to i64, !dbg !1025
  %28 = zext nneg i32 %26 to i64, !dbg !1026
  %29 = mul nsw i64 %28, %27, !dbg !1027
  %30 = sdiv i64 %29, 100, !dbg !1028
  %31 = trunc i64 %30 to i32, !dbg !1029
    #dbg_value(i32 %31, !1002, !DIExpression(), !1005)
  br label %32, !dbg !1030

32:                                               ; preds = %23, %18
  %33 = phi i32 [ %31, %23 ], [ %12, %18 ]
    #dbg_value(i32 %33, !1002, !DIExpression(), !1005)
  %34 = load i32, ptr %6, align 8, !dbg !1031
  %35 = tail call i32 @Port_AssistScore(i32 noundef %34, i32 noundef %33, i32 noundef 1) #8, !dbg !1032
  br label %36, !dbg !1033

36:                                               ; preds = %1, %15, %32
  %37 = phi i32 [ %35, %32 ], [ %12, %15 ], [ %12, %1 ], !dbg !1005
    #dbg_value(i32 %37, !960, !DIExpression(), !985)
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 80, !dbg !1034
    #dbg_value(ptr addrspace(271) %38, !961, !DIExpression(), !985)
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 3660, !dbg !1035
  %40 = load i32, ptr addrspace(271) %39, align 4, !dbg !1035
    #dbg_value(ptr %9, !997, !DIExpression(), !1036)
    #dbg_value(i32 %40, !1002, !DIExpression(), !1036)
    #dbg_value(i32 1, !1003, !DIExpression(), !1036)
  %41 = tail call i32 @Port_NetActive() #8, !dbg !1038
  %42 = icmp eq i32 %41, 0, !dbg !1039
  br i1 %42, label %43, label %64, !dbg !1040

43:                                               ; preds = %36
  %44 = tail call i32 @BattleReplay_IsActive() #8, !dbg !1041
  %45 = icmp eq i32 %44, 0, !dbg !1042
  br i1 %45, label %46, label %64, !dbg !1043

46:                                               ; preds = %43
  %47 = getelementptr inbounds nuw i8, ptr %9, i64 12, !dbg !1044
  %48 = load i32, ptr %47, align 4, !dbg !1044
  %49 = tail call i32 @BtlCharApi_IsInputInjected(i32 noundef %48) #8, !dbg !1045
  %50 = icmp eq i32 %49, 0, !dbg !1046
  br i1 %50, label %60, label %51, !dbg !1047

51:                                               ; preds = %46
  %52 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.9, i32 noundef 100) #8, !dbg !1048
    #dbg_value(i32 %52, !1004, !DIExpression(), !1036)
  %53 = tail call i32 @llvm.smax.i32(i32 %52, i32 25), !dbg !1049
    #dbg_value(i32 %53, !1004, !DIExpression(), !1036)
  %54 = tail call i32 @llvm.umin.i32(i32 %53, i32 200), !dbg !1050
    #dbg_value(i32 %54, !1004, !DIExpression(), !1036)
  %55 = sext i32 %40 to i64, !dbg !1051
  %56 = zext nneg i32 %54 to i64, !dbg !1052
  %57 = mul nsw i64 %56, %55, !dbg !1053
  %58 = sdiv i64 %57, 100, !dbg !1054
  %59 = trunc i64 %58 to i32, !dbg !1055
    #dbg_value(i32 %59, !1002, !DIExpression(), !1036)
  br label %60, !dbg !1056

60:                                               ; preds = %51, %46
  %61 = phi i32 [ %59, %51 ], [ %40, %46 ]
    #dbg_value(i32 %61, !1002, !DIExpression(), !1036)
  %62 = load i32, ptr %9, align 8, !dbg !1057
  %63 = tail call i32 @Port_AssistScore(i32 noundef %62, i32 noundef %61, i32 noundef 1) #8, !dbg !1058
  br label %64, !dbg !1059

64:                                               ; preds = %36, %43, %60
  %65 = phi i32 [ %63, %60 ], [ %40, %43 ], [ %40, %36 ], !dbg !1036
    #dbg_value(i32 %65, !963, !DIExpression(), !985)
  switch i32 %0, label %255 [
    i32 1, label %66
    i32 2, label %86
    i32 3, label %148
    i32 4, label %175
    i32 5, label %189
  ], !dbg !1060

66:                                               ; preds = %64
  store i32 0, ptr addrspace(271) %38, align 4, !dbg !1061
  %67 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !1062
  store i32 0, ptr addrspace(271) %67, align 4, !dbg !1063
    #dbg_value(i32 2, !876, !DIExpression(), !985)
  %68 = load i32, ptr addrspace(271) %7, align 8, !dbg !1064
    #dbg_value(i32 %68, !1065, !DIExpression(), !1068)
  %69 = load i32, ptr @sPortBeamAudioSlot, align 4, !dbg !1070
  %70 = icmp sgt i32 %69, -1, !dbg !1076
  br i1 %70, label %71, label %72, !dbg !1077

71:                                               ; preds = %66
  tail call void @Port_StreamBeamLoop(i32 noundef %69, i32 noundef 0) #8, !dbg !1078
  br label %72, !dbg !1078

72:                                               ; preds = %71, %66
  store i32 -1, ptr @sPortBeamAudioSlot, align 4, !dbg !1079
  %73 = tail call i32 @Port_NetActive() #8, !dbg !1080
  %74 = icmp eq i32 %73, 0, !dbg !1082
  br i1 %74, label %75, label %81, !dbg !1083

75:                                               ; preds = %72
  %76 = tail call i32 @BattleReplay_IsActive() #8, !dbg !1084
  %77 = icmp eq i32 %76, 0, !dbg !1085
  br i1 %77, label %78, label %81, !dbg !1086

78:                                               ; preds = %75
  %79 = icmp ult i32 %68, 2, !dbg !1087
  %80 = select i1 %79, i32 %68, i32 0, !dbg !1088
  store i32 %80, ptr @sPortBeamAudioSlot, align 4, !dbg !1089
  tail call void @Port_StreamBeamLoop(i32 noundef %80, i32 noundef 1) #8, !dbg !1090
  br label %81, !dbg !1091

81:                                               ; preds = %72, %75, %78
  %82 = load i32, ptr addrspace(271) %7, align 8, !dbg !1092
  %83 = icmp sgt i32 %82, 1, !dbg !1094
  br i1 %83, label %84, label %85, !dbg !1095

84:                                               ; preds = %81
  tail call void @StreamSe_PlayDefault(i32 noundef 0, i32 noundef 36144) #8, !dbg !1096
  br label %255, !dbg !1098

85:                                               ; preds = %81
  tail call void @BtlCharSnd_PlayStream(ptr noundef %6, i32 noundef 36144) #8, !dbg !1099
  br label %255

86:                                               ; preds = %64
  %87 = load i32, ptr addrspace(271) %38, align 4, !dbg !1100
  %88 = icmp eq i32 %87, 0, !dbg !1102
  br i1 %88, label %89, label %91, !dbg !1103

89:                                               ; preds = %86
  tail call void @BtlChar_PlayVoice(ptr noundef %6, i32 noundef 20) #8, !dbg !1104
  %90 = load i32, ptr addrspace(271) %38, align 4, !dbg !1106
  br label %91, !dbg !1108

91:                                               ; preds = %89, %86
  %92 = phi i32 [ %90, %89 ], [ %87, %86 ], !dbg !1106
  %93 = icmp eq i32 %92, 30, !dbg !1109
  br i1 %93, label %94, label %96, !dbg !1110

94:                                               ; preds = %91
  tail call void @BtlChar_PlayVoice(ptr noundef %9, i32 noundef 20) #8, !dbg !1111
  %95 = load i32, ptr addrspace(271) %38, align 4, !dbg !1113
  br label %96, !dbg !1115

96:                                               ; preds = %94, %91
  %97 = phi i32 [ %95, %94 ], [ %92, %91 ], !dbg !1113
  %98 = icmp slt i32 %97, 30, !dbg !1116
  br i1 %98, label %99, label %101, !dbg !1117

99:                                               ; preds = %96
  %100 = load i32, ptr @gPortClash, align 4, !dbg !1118
  tail call void @BtlClash_SetOrbitCut(i32 noundef %100, i32 noundef 0) #9, !dbg !1120
  br label %130, !dbg !1121

101:                                              ; preds = %96
  %102 = icmp samesign ult i32 %97, 60, !dbg !1122
  br i1 %102, label %103, label %105, !dbg !1124

103:                                              ; preds = %101
  %104 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1125
  tail call void @BtlClash_SetOrbitCut(i32 noundef %104, i32 noundef 0) #9, !dbg !1127
  br label %130, !dbg !1128

105:                                              ; preds = %101
  %106 = icmp slt i32 %65, %37, !dbg !1129
  br i1 %106, label %107, label %111, !dbg !1132

107:                                              ; preds = %105
  %108 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !1133
  %109 = load i32, ptr addrspace(271) %108, align 4, !dbg !1135
  %110 = add nsw i32 %109, 1, !dbg !1136
  store i32 %110, ptr addrspace(271) %108, align 4, !dbg !1137
  br label %111, !dbg !1138

111:                                              ; preds = %107, %105
  %112 = icmp slt i32 %37, %65, !dbg !1139
  br i1 %112, label %113, label %117, !dbg !1141

113:                                              ; preds = %111
  %114 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !1142
  %115 = load i32, ptr addrspace(271) %114, align 4, !dbg !1144
  %116 = add nsw i32 %115, -1, !dbg !1145
  store i32 %116, ptr addrspace(271) %114, align 4, !dbg !1146
  br label %117, !dbg !1147

117:                                              ; preds = %113, %111
  %118 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 92, !dbg !1148
  %119 = load float, ptr addrspace(271) %118, align 4, !dbg !1148
  %120 = fcmp olt float %119, 0xBFE47AE140000000, !dbg !1150
  br i1 %120, label %121, label %123, !dbg !1151

121:                                              ; preds = %117
  %122 = load i32, ptr @gPortClash, align 4, !dbg !1152
  tail call void @BtlClash_SetOrbitCut(i32 noundef %122, i32 noundef 1) #9, !dbg !1154
  br label %130, !dbg !1155

123:                                              ; preds = %117
  %124 = fcmp ogt float %119, 0x3FE47AE140000000, !dbg !1156
  br i1 %124, label %125, label %127, !dbg !1158

125:                                              ; preds = %123
  %126 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1159
  tail call void @BtlClash_SetOrbitCut(i32 noundef %126, i32 noundef 1) #9, !dbg !1161
  br label %130, !dbg !1162

127:                                              ; preds = %123
  %128 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !1163
  %129 = addrspacecast ptr addrspace(271) %128 to ptr, !dbg !1165
  tail call void @BtlClash_SetMidCut(ptr noundef %129, float noundef %119) #9, !dbg !1166
  br label %130

130:                                              ; preds = %103, %125, %127, %121, %99
  %131 = load i32, ptr addrspace(271) %38, align 4, !dbg !1167
  %132 = add nsw i32 %131, 1, !dbg !1168
  store i32 %132, ptr addrspace(271) %38, align 4, !dbg !1169
    #dbg_value(i32 1, !1170, !DIExpression(), !1174)
  %133 = tail call i32 @Port_NetActive() #8, !dbg !1177
  %134 = icmp eq i32 %133, 0, !dbg !1179
  br i1 %134, label %135, label %144, !dbg !1180

135:                                              ; preds = %130
  %136 = tail call i32 @BattleReplay_IsActive() #8, !dbg !1181
  %137 = icmp eq i32 %136, 0, !dbg !1182
  br i1 %137, label %138, label %144, !dbg !1183

138:                                              ; preds = %135
  %139 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.11, i32 noundef 0) #8, !dbg !1184
    #dbg_value(i32 %139, !1173, !DIExpression(), !1174)
  %140 = icmp eq i32 %139, 1, !dbg !1185
  %141 = icmp eq i32 %139, 2, !dbg !1186
  %142 = select i1 %141, i32 424, i32 106, !dbg !1187
  %143 = select i1 %140, i32 212, i32 %142, !dbg !1186
  br label %144, !dbg !1188

144:                                              ; preds = %130, %135, %138
  %145 = phi i32 [ %143, %138 ], [ 106, %135 ], [ 106, %130 ], !dbg !1189
  %146 = icmp slt i32 %132, %145, !dbg !1190
  br i1 %146, label %255, label %147, !dbg !1191

147:                                              ; preds = %144
  store i32 0, ptr addrspace(271) %38, align 4, !dbg !1192
    #dbg_value(i32 3, !876, !DIExpression(), !985)
  br label %255, !dbg !1194

148:                                              ; preds = %64
  %149 = load i32, ptr addrspace(271) %38, align 4, !dbg !1195
  %150 = icmp eq i32 %149, 0, !dbg !1197
  br i1 %150, label %151, label %163, !dbg !1198

151:                                              ; preds = %148
  %152 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !1199
  %153 = load i32, ptr addrspace(271) %152, align 4, !dbg !1199
  %154 = icmp eq i32 %153, 0, !dbg !1202
  br i1 %154, label %155, label %159, !dbg !1203

155:                                              ; preds = %151
  %156 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !1204
  %157 = icmp eq i32 %156, 0, !dbg !1204
  %158 = select i1 %157, i32 -1, i32 1, !dbg !1206
  store i32 %158, ptr addrspace(271) %152, align 4, !dbg !1207
  br label %159, !dbg !1208

159:                                              ; preds = %155, %151
  %160 = phi i32 [ %158, %155 ], [ %153, %151 ], !dbg !1209
  %161 = icmp sgt i32 %160, 0, !dbg !1211
  %162 = select i1 %161, ptr %6, ptr %9
  tail call void @BtlChar_PlayVoice(ptr noundef %162, i32 noundef 21) #8, !dbg !1212
  br label %163, !dbg !1213

163:                                              ; preds = %159, %148
  %164 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !1213
  %165 = load i32, ptr addrspace(271) %164, align 4, !dbg !1213
  %166 = icmp sgt i32 %165, 0, !dbg !1215
  %167 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1216
  %168 = load i32, ptr @gPortClash, align 4, !dbg !1216
  %169 = select i1 %166, i32 %168, i32 %167, !dbg !1216
  tail call void @BtlClash_SetOrbitCut(i32 noundef %169, i32 noundef 2) #9, !dbg !1217
  %170 = load i32, ptr addrspace(271) %38, align 4, !dbg !1218
  %171 = add nsw i32 %170, 1, !dbg !1219
  %172 = icmp sgt i32 %170, 14, !dbg !1220
  %173 = select i1 %172, i32 0, i32 %171, !dbg !1222
  store i32 %173, ptr addrspace(271) %38, align 4, !dbg !1223
  %174 = select i1 %172, i32 4, i32 3, !dbg !1222
  br label %255, !dbg !1222

175:                                              ; preds = %64
  %176 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !1224
  %177 = load i32, ptr addrspace(271) %176, align 4, !dbg !1224
  %178 = icmp sgt i32 %177, 0, !dbg !1226
  %179 = select i1 %178, i32 4, i32 -4, !dbg !1227
  %180 = add nsw i32 %179, %177, !dbg !1227
  store i32 %180, ptr addrspace(271) %176, align 4, !dbg !1228
  %181 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !1229
  %182 = addrspacecast ptr addrspace(271) %181 to ptr, !dbg !1230
  %183 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 92, !dbg !1231
  %184 = load float, ptr addrspace(271) %183, align 4, !dbg !1231
  tail call void @BtlClash_SetMidCut(ptr noundef %182, float noundef %184) #9, !dbg !1232
  %185 = load i32, ptr addrspace(271) %176, align 4, !dbg !1233
  %186 = tail call i32 @llvm.abs.i32(i32 %185, i1 true), !dbg !1235
  %187 = icmp samesign ugt i32 %186, 70, !dbg !1236
  br i1 %187, label %188, label %255, !dbg !1237

188:                                              ; preds = %175
  store i32 0, ptr addrspace(271) %38, align 4, !dbg !1238
    #dbg_value(i32 5, !876, !DIExpression(), !985)
  br label %255, !dbg !1240

189:                                              ; preds = %64
  %190 = load i32, ptr addrspace(271) %38, align 4, !dbg !1241
  %191 = icmp eq i32 %190, 0, !dbg !1242
  br i1 %191, label %192, label %247, !dbg !1243

192:                                              ; preds = %189
    #dbg_value(i32 0, !969, !DIExpression(), !1244)
    #dbg_value(ptr addrspace(271) %7, !964, !DIExpression(), !1244)
    #dbg_value(ptr addrspace(271) %10, !968, !DIExpression(), !1244)
  %193 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !1245
  %194 = load i32, ptr addrspace(271) %193, align 4, !dbg !1245
  %195 = icmp sgt i32 %194, 0, !dbg !1247
  br i1 %195, label %203, label %196, !dbg !1248

196:                                              ; preds = %192
  %197 = icmp slt i32 %194, 0, !dbg !1249
  br i1 %197, label %203, label %198, !dbg !1252

198:                                              ; preds = %196
  %199 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !1253
  %200 = icmp eq i32 %199, 0, !dbg !1255
  %201 = select i1 %200, ptr addrspace(271) %7, ptr addrspace(271) %10, !dbg !1256
  %202 = select i1 %200, ptr addrspace(271) %10, ptr addrspace(271) %7, !dbg !1256
  br label %203, !dbg !1256

203:                                              ; preds = %198, %196, %192
  %204 = phi ptr addrspace(271) [ %10, %192 ], [ %201, %198 ], [ %7, %196 ], !dbg !1244
  %205 = phi ptr addrspace(271) [ %7, %192 ], [ %202, %198 ], [ %10, %196 ], !dbg !1244
    #dbg_value(ptr addrspace(271) %205, !964, !DIExpression(), !1244)
    #dbg_value(ptr addrspace(271) %204, !968, !DIExpression(), !1244)
  %206 = addrspacecast ptr addrspace(271) %205 to ptr, !dbg !1257
  %207 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %206) #8, !dbg !1258
    #dbg_value(i32 %207, !970, !DIExpression(), !1244)
  %208 = addrspacecast ptr addrspace(271) %204 to ptr, !dbg !1259
  %209 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %208) #8, !dbg !1260
    #dbg_value(i32 %209, !971, !DIExpression(), !1244)
  tail call void @BtlChar_SetHeldFlag(ptr noundef %206, i32 noundef 193) #8, !dbg !1261
  tail call void @BtlChar_SetHeldFlag(ptr noundef %206, i32 noundef 195) #8, !dbg !1262
  %210 = load i32, ptr addrspace(271) %205, align 8, !dbg !1263
  %211 = load i32, ptr addrspace(271) %204, align 8, !dbg !1264
  %212 = tail call i32 @Port_PowerArmorProtectsFinish(i32 noundef %210, i32 noundef %211) #8, !dbg !1265
  %213 = icmp eq i32 %212, 0, !dbg !1265
  %214 = select i1 %213, i32 194, i32 195, !dbg !1265
  tail call void @BtlChar_SetHeldFlag(ptr noundef %208, i32 noundef %214) #8, !dbg !1266
  %215 = tail call i32 @BtlSuper_IsThrow(ptr noundef %206, i32 noundef %207) #8, !dbg !1267
  %216 = icmp eq i32 %215, 0, !dbg !1268
  br i1 %216, label %223, label %217, !dbg !1269

217:                                              ; preds = %203
  %218 = tail call i32 @BtlSuper_GetFlags(ptr noundef %206, i32 noundef %207) #8, !dbg !1270
    #dbg_value(i32 %218, !973, !DIExpression(), !1271)
    #dbg_value(i32 %207, !977, !DIExpression(), !1271)
    #dbg_value(ptr addrspace(271) %204, !978, !DIExpression(), !1271)
    #dbg_value(ptr addrspace(271) %205, !979, !DIExpression(), !1271)
  tail call void @BtlColl_StartThrow(ptr noundef %206, ptr noundef %208, i32 noundef %207, i32 noundef %218) #8, !dbg !1272
  %219 = load i32, ptr addrspace(271) %205, align 8, !dbg !1273
  %220 = load i32, ptr addrspace(271) %204, align 8, !dbg !1275
  tail call void @Port_AssistClashThrow(i32 noundef %219, i32 noundef %220) #8, !dbg !1276
  tail call void @BtlChar_SetHeldFlag(ptr noundef %206, i32 noundef 160) #8, !dbg !1277
  %221 = getelementptr inbounds nuw i8, ptr addrspace(271) %205, i32 12, !dbg !1278
  %222 = load i32, ptr addrspace(271) %221, align 4, !dbg !1278
  br label %241, !dbg !1279

223:                                              ; preds = %203
  %224 = tail call i32 @BtlSuper_GetDamage(ptr noundef %206, i32 noundef %207, i32 noundef 0, i32 noundef 1) #8, !dbg !1280
    #dbg_value(i32 %224, !972, !DIExpression(), !1244)
  %225 = tail call i32 @BtlSuper_GetDamage(ptr noundef %208, i32 noundef %209, i32 noundef 0, i32 noundef 1) #8, !dbg !1281
  %226 = sdiv i32 %225, 2, !dbg !1282
    #dbg_value(i32 %226, !980, !DIExpression(), !1283)
    #dbg_value(i32 %224, !983, !DIExpression(), !1283)
    #dbg_value(i32 %224, !1284, !DIExpression(), !1291)
    #dbg_value(i32 %226, !1290, !DIExpression(), !1291)
    #dbg_value(!DIArgList(i32 %224, i32 %226), !1293, !DIExpression(DW_OP_LLVM_arg, 0, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_LLVM_arg, 1, DW_OP_LLVM_convert, 32, DW_ATE_signed, DW_OP_LLVM_convert, 64, DW_ATE_signed, DW_OP_plus, DW_OP_stack_value), !1298)
  %227 = tail call noundef i32 @llvm.sadd.sat.i32(i32 %224, i32 range(i32 -1073741824, 1073741824) %226), !dbg !1300
    #dbg_value(i32 %227, !972, !DIExpression(), !1244)
  %228 = add i32 %207, -2, !dbg !1301
  %229 = icmp ult i32 %228, 3, !dbg !1301
  br i1 %229, label %230, label %234, !dbg !1301

230:                                              ; preds = %223
  %231 = zext nneg i32 %228 to i64, !dbg !1301
  %232 = getelementptr inbounds nuw i32, ptr @switch.table.BtlClash_UpdateA, i64 %231, !dbg !1301
  %233 = load i32, ptr %232, align 4, !dbg !1301
  br label %234, !dbg !1301

234:                                              ; preds = %230, %223
  %235 = phi i32 [ 0, %223 ], [ %233, %230 ], !dbg !1244
    #dbg_value(i32 %235, !969, !DIExpression(), !1244)
  %236 = load i32, ptr addrspace(271) %205, align 8, !dbg !1302
  %237 = tail call i32 @Port_AssistBeamClashDamage(i32 noundef %236, i32 noundef %227) #8, !dbg !1304
    #dbg_value(i32 %237, !972, !DIExpression(), !1244)
  tail call void @BtlMember_Damage(ptr noundef %208, i32 noundef %237, i32 noundef %235) #8, !dbg !1305
  %238 = load i32, ptr addrspace(271) %205, align 8, !dbg !1306
  %239 = load i32, ptr addrspace(271) %204, align 8, !dbg !1308
  %240 = add nsw i32 %207, 256, !dbg !1309
  tail call void @Port_StoryAttackContact(i32 noundef %238, i32 noundef %239, i32 noundef %240) #8, !dbg !1310
  tail call void @BtlChar_PlayVoice(ptr noundef %208, i32 noundef 22) #8, !dbg !1311
  tail call void @BtlCharSnd_PlayStream(ptr noundef %208, i32 noundef 36145) #8, !dbg !1312
  tail call void @Port_TerrainBeamStruggle() #8, !dbg !1313
  br label %241

241:                                              ; preds = %234, %217
  %242 = phi i32 [ -1, %234 ], [ %222, %217 ]
  tail call void @EftStruggle_End(i32 noundef %242) #8, !dbg !1315
  tail call void @BtlChar_RaiseFirstClash(ptr noundef %206) #8, !dbg !1316
  %243 = load i32, ptr addrspace(271) %205, align 8, !dbg !1317
  %244 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !1318
  store i32 %243, ptr addrspace(271) %244, align 4, !dbg !1319
  %245 = load i32, ptr @gPortClash, align 4, !dbg !1320
  %246 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1321
  tail call void @Port_ClashPairLog(ptr noundef nonnull @.str, i32 noundef %245, i32 noundef %246, i32 noundef %37, i32 noundef %65, i32 noundef %243) #8, !dbg !1322
  br label %247, !dbg !1323

247:                                              ; preds = %241, %189
  %248 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 84, !dbg !1324
  %249 = load i32, ptr addrspace(271) %248, align 4, !dbg !1324
  %250 = load i32, ptr @gPortClash, align 4, !dbg !1326
  %251 = icmp eq i32 %249, %250, !dbg !1327
  %252 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1328
  %253 = select i1 %251, i32 %252, i32 %250, !dbg !1328
  tail call void @BtlClash_SetOrbitCut(i32 noundef %253, i32 noundef 0) #9, !dbg !1329
  %254 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !1330
  store i32 0, ptr addrspace(271) %254, align 4, !dbg !1331
    #dbg_value(i32 0, !876, !DIExpression(), !985)
  br label %255, !dbg !1332

255:                                              ; preds = %163, %175, %188, %144, %147, %84, %85, %64, %247
  %256 = phi i32 [ %0, %64 ], [ 2, %84 ], [ 2, %85 ], [ 3, %147 ], [ 2, %144 ], [ 0, %247 ], [ %174, %163 ], [ 5, %188 ], [ 4, %175 ]
    #dbg_value(i32 %256, !876, !DIExpression(), !985)
  %257 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 88, !dbg !1333
  %258 = load i32, ptr addrspace(271) %257, align 4, !dbg !1333
    #dbg_value(i32 %258, !752, !DIExpression(), !1334)
  %259 = sitofp i32 %258 to float, !dbg !1336
  %260 = fmul float %259, 0x3FA9999980000000, !dbg !1337
    #dbg_value(float %260, !753, !DIExpression(), !1334)
    #dbg_value(float 0x3FE9999980000000, !754, !DIExpression(), !1338)
    #dbg_value(float 0xBFE9999980000000, !756, !DIExpression(), !1338)
  %261 = tail call float @llvm.fabs.f32(float %260), !dbg !1339
  %262 = fadd float %261, 1.000000e+00, !dbg !1340
  %263 = fdiv float %260, %262, !dbg !1341
    #dbg_value(float %263, !757, !DIExpression(), !1338)
  %264 = tail call float @BtlUtil_ClampF(float noundef %263, float noundef 0xBFE9999980000000, float noundef 0x3FE9999980000000) #8, !dbg !1342
  %265 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 92, !dbg !1343
  store float %264, ptr addrspace(271) %265, align 4, !dbg !1344
  %266 = load i32, ptr @gPortClash, align 4, !dbg !1345
  call void @BtlCharApi_GetNodePos(i32 noundef %266, i32 noundef 17, ptr noundef nonnull %2) #8, !dbg !1346
  %267 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1347
  call void @BtlCharApi_GetNodePos(i32 noundef %267, i32 noundef 17, ptr noundef nonnull %3) #8, !dbg !1348
  %268 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 96, !dbg !1349
  %269 = addrspacecast ptr addrspace(271) %268 to ptr, !dbg !1350
  %270 = load float, ptr addrspace(271) %265, align 4, !dbg !1351
  %271 = fmul float %270, 5.000000e-01, !dbg !1352
  %272 = fadd float %271, 5.000000e-01, !dbg !1353
  call void @Vec4_Lerp(ptr noundef %269, ptr noundef nonnull %3, ptr noundef nonnull %2, float noundef %272) #8, !dbg !1354
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #10, !dbg !1355
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !1355
  ret i32 %256, !dbg !1356
}

; Function Attrs: noimplicitfloat
declare !dbg !1357 dso_local void @StreamSe_PlayDefault(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1358 dso_local void @BtlCharSnd_PlayStream(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1361 dso_local void @BtlChar_PlayVoice(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1362 dso_local i32 @BtlChar_FrameMod(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !1363 dso_local i32 @BtlAct_GetCurrentClass(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1364 dso_local i32 @Port_PowerArmorProtectsFinish(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1365 dso_local i32 @BtlSuper_IsThrow(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1368 dso_local i32 @BtlSuper_GetFlags(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1369 dso_local void @BtlColl_StartThrow(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1372 dso_local void @Port_AssistClashThrow(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1375 dso_local void @EftStruggle_End(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1376 dso_local i32 @BtlSuper_GetDamage(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1379 dso_local i32 @Port_AssistBeamClashDamage(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1380 dso_local void @BtlMember_Damage(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1383 dso_local void @Port_StoryAttackContact(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1384 dso_local void @Port_TerrainBeamStruggle() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1385 dso_local void @BtlChar_RaiseFirstClash(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1388 dso_local void @Port_ClashPairLog(ptr noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 7, 6) i32 @BtlClash_UpdateB(i32 noundef %0) local_unnamed_addr #0 !dbg !1393 {
    #dbg_value(i32 %0, !1395, !DIExpression(), !1407)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1408
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 112, !dbg !1409
    #dbg_value(ptr addrspace(271) %3, !1396, !DIExpression(), !1407)
  %4 = load i32, ptr @gPortClash, align 4, !dbg !1410
  %5 = tail call ptr @BtlChar_Get(i32 noundef %4) #8, !dbg !1411
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1412
    #dbg_value(ptr addrspace(271) %6, !1398, !DIExpression(), !1407)
  %7 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1413
  %8 = tail call ptr @BtlChar_Get(i32 noundef %7) #8, !dbg !1414
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1415
    #dbg_value(ptr addrspace(271) %9, !1399, !DIExpression(), !1407)
  switch i32 %0, label %215 [
    i32 6, label %10
    i32 7, label %11
    i32 8, label %62
  ], !dbg !1416

10:                                               ; preds = %1
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !1417
    #dbg_value(i32 7, !1395, !DIExpression(), !1407)
  tail call void @ChrCam_RequestCut(ptr noundef %5, i32 noundef 1, i32 noundef 6) #8, !dbg !1418
  br label %215, !dbg !1419

11:                                               ; preds = %1
  %12 = load i32, ptr addrspace(271) %3, align 4, !dbg !1420
  %13 = icmp eq i32 %12, 0, !dbg !1422
  br i1 %13, label %14, label %16, !dbg !1423

14:                                               ; preds = %11
  tail call void @BtlChar_PlayVoice(ptr noundef %5, i32 noundef 24) #8, !dbg !1424
  %15 = load i32, ptr addrspace(271) %3, align 4, !dbg !1426
  br label %16, !dbg !1428

16:                                               ; preds = %14, %11
  %17 = phi i32 [ %15, %14 ], [ %12, %11 ], !dbg !1426
  %18 = icmp eq i32 %17, 15, !dbg !1429
  br i1 %18, label %19, label %21, !dbg !1430

19:                                               ; preds = %16
  tail call void @BtlChar_PlayVoice(ptr noundef %8, i32 noundef 24) #8, !dbg !1431
  %20 = load i32, ptr addrspace(271) %3, align 4, !dbg !1433
  br label %21, !dbg !1434

21:                                               ; preds = %19, %16
  %22 = phi i32 [ %20, %19 ], [ %17, %16 ], !dbg !1433
  %23 = add nsw i32 %22, 1, !dbg !1435
  store i32 %23, ptr addrspace(271) %3, align 4, !dbg !1436
    #dbg_value(i32 0, !1170, !DIExpression(), !1437)
  %24 = tail call i32 @Port_NetActive() #8, !dbg !1440
  %25 = icmp eq i32 %24, 0, !dbg !1441
  br i1 %25, label %26, label %35, !dbg !1442

26:                                               ; preds = %21
  %27 = tail call i32 @BattleReplay_IsActive() #8, !dbg !1443
  %28 = icmp eq i32 %27, 0, !dbg !1444
  br i1 %28, label %29, label %35, !dbg !1445

29:                                               ; preds = %26
  %30 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.12, i32 noundef 0) #8, !dbg !1446
    #dbg_value(i32 %30, !1173, !DIExpression(), !1437)
  %31 = icmp eq i32 %30, 1, !dbg !1447
  %32 = icmp eq i32 %30, 2, !dbg !1448
  %33 = select i1 %32, i32 304, i32 76, !dbg !1449
  %34 = select i1 %31, i32 152, i32 %33, !dbg !1448
  br label %35, !dbg !1450

35:                                               ; preds = %21, %26, %29
  %36 = phi i32 [ %34, %29 ], [ 76, %26 ], [ 76, %21 ], !dbg !1451
  %37 = icmp slt i32 %23, %36, !dbg !1452
  br i1 %37, label %39, label %38, !dbg !1453

38:                                               ; preds = %35
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !1454
    #dbg_value(i32 8, !1395, !DIExpression(), !1407)
  br label %39, !dbg !1456

39:                                               ; preds = %38, %35
  %40 = phi i32 [ 8, %38 ], [ 7, %35 ]
    #dbg_value(i32 %40, !1395, !DIExpression(), !1407)
  %41 = load i32, ptr @gPortClash, align 4, !dbg !1457
  %42 = tail call ptr @BtlChar_Get(i32 noundef %41) #8, !dbg !1460
  %43 = tail call i32 @BtlAct_GetCurrent(ptr noundef %42) #8, !dbg !1461
    #dbg_value(i32 %43, !384, !DIExpression(), !1462)
  %44 = icmp eq i32 %43, 250, !dbg !1463
  br i1 %44, label %45, label %50, !dbg !1464

45:                                               ; preds = %39
  %46 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1465
  %47 = tail call ptr @BtlChar_Get(i32 noundef %46) #8, !dbg !1466
  %48 = tail call i32 @BtlAct_GetCurrent(ptr noundef %47) #8, !dbg !1467
  %49 = icmp eq i32 %48, 250, !dbg !1468
  br i1 %49, label %215, label %50, !dbg !1469

50:                                               ; preds = %39, %45
    #dbg_value(i32 0, !1395, !DIExpression(), !1407)
  %51 = load i32, ptr @gPortClash, align 4, !dbg !1470
    #dbg_value(i32 %51, !404, !DIExpression(), !1472)
  %52 = tail call ptr @BtlChar_Get(i32 noundef %51) #8, !dbg !1474
    #dbg_value(ptr addrspace(271) poison, !405, !DIExpression(), !1472)
  %53 = tail call i32 @BtlAct_GetCurrent(ptr noundef %52) #8, !dbg !1475
  %54 = icmp eq i32 %53, 250, !dbg !1476
  br i1 %54, label %55, label %56, !dbg !1477

55:                                               ; preds = %50
  tail call void @BtlChar_SetFlag(ptr noundef %52, i32 noundef 191) #8, !dbg !1478
  br label %56, !dbg !1479

56:                                               ; preds = %50, %55
  %57 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1480
    #dbg_value(i32 %57, !404, !DIExpression(), !1481)
  %58 = tail call ptr @BtlChar_Get(i32 noundef %57) #8, !dbg !1483
    #dbg_value(ptr addrspace(271) poison, !405, !DIExpression(), !1481)
  %59 = tail call i32 @BtlAct_GetCurrent(ptr noundef %58) #8, !dbg !1484
  %60 = icmp eq i32 %59, 250, !dbg !1485
  br i1 %60, label %61, label %215, !dbg !1486

61:                                               ; preds = %56
  tail call void @BtlChar_SetFlag(ptr noundef %58, i32 noundef 191) #8, !dbg !1487
  br label %215, !dbg !1488

62:                                               ; preds = %1
  %63 = load i32, ptr addrspace(271) %3, align 4, !dbg !1489
  %64 = icmp eq i32 %63, 0, !dbg !1490
  br i1 %64, label %65, label %201, !dbg !1491

65:                                               ; preds = %62
  %66 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 3664, !dbg !1492
  %67 = load i32, ptr addrspace(271) %66, align 8, !dbg !1492
    #dbg_value(ptr %8, !997, !DIExpression(), !1494)
    #dbg_value(i32 %67, !1002, !DIExpression(), !1494)
    #dbg_value(i32 0, !1003, !DIExpression(), !1494)
  %68 = tail call i32 @Port_NetActive() #8, !dbg !1496
  %69 = icmp eq i32 %68, 0, !dbg !1497
  br i1 %69, label %70, label %91, !dbg !1498

70:                                               ; preds = %65
  %71 = tail call i32 @BattleReplay_IsActive() #8, !dbg !1499
  %72 = icmp eq i32 %71, 0, !dbg !1500
  br i1 %72, label %73, label %91, !dbg !1501

73:                                               ; preds = %70
  %74 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !1502
  %75 = load i32, ptr %74, align 4, !dbg !1502
  %76 = tail call i32 @BtlCharApi_IsInputInjected(i32 noundef %75) #8, !dbg !1503
  %77 = icmp eq i32 %76, 0, !dbg !1504
  br i1 %77, label %87, label %78, !dbg !1505

78:                                               ; preds = %73
  %79 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.10, i32 noundef 100) #8, !dbg !1506
    #dbg_value(i32 %79, !1004, !DIExpression(), !1494)
  %80 = tail call i32 @llvm.smax.i32(i32 %79, i32 25), !dbg !1507
    #dbg_value(i32 %80, !1004, !DIExpression(), !1494)
  %81 = tail call i32 @llvm.umin.i32(i32 %80, i32 200), !dbg !1508
    #dbg_value(i32 %81, !1004, !DIExpression(), !1494)
  %82 = sext i32 %67 to i64, !dbg !1509
  %83 = zext nneg i32 %81 to i64, !dbg !1510
  %84 = mul nsw i64 %83, %82, !dbg !1511
  %85 = sdiv i64 %84, 100, !dbg !1512
  %86 = trunc i64 %85 to i32, !dbg !1513
    #dbg_value(i32 %86, !1002, !DIExpression(), !1494)
  br label %87, !dbg !1514

87:                                               ; preds = %78, %73
  %88 = phi i32 [ %86, %78 ], [ %67, %73 ]
    #dbg_value(i32 %88, !1002, !DIExpression(), !1494)
  %89 = load i32, ptr %8, align 8, !dbg !1515
  %90 = tail call i32 @Port_AssistScore(i32 noundef %89, i32 noundef %88, i32 noundef 0) #8, !dbg !1516
  br label %91, !dbg !1517

91:                                               ; preds = %65, %70, %87
  %92 = phi i32 [ %90, %87 ], [ %67, %70 ], [ %67, %65 ], !dbg !1494
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3664, !dbg !1518
  %94 = load i32, ptr addrspace(271) %93, align 8, !dbg !1518
    #dbg_value(ptr %5, !997, !DIExpression(), !1519)
    #dbg_value(i32 %94, !1002, !DIExpression(), !1519)
    #dbg_value(i32 0, !1003, !DIExpression(), !1519)
  %95 = tail call i32 @Port_NetActive() #8, !dbg !1521
  %96 = icmp eq i32 %95, 0, !dbg !1522
  br i1 %96, label %97, label %118, !dbg !1523

97:                                               ; preds = %91
  %98 = tail call i32 @BattleReplay_IsActive() #8, !dbg !1524
  %99 = icmp eq i32 %98, 0, !dbg !1525
  br i1 %99, label %100, label %118, !dbg !1526

100:                                              ; preds = %97
  %101 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1527
  %102 = load i32, ptr %101, align 4, !dbg !1527
  %103 = tail call i32 @BtlCharApi_IsInputInjected(i32 noundef %102) #8, !dbg !1528
  %104 = icmp eq i32 %103, 0, !dbg !1529
  br i1 %104, label %114, label %105, !dbg !1530

105:                                              ; preds = %100
  %106 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.10, i32 noundef 100) #8, !dbg !1531
    #dbg_value(i32 %106, !1004, !DIExpression(), !1519)
  %107 = tail call i32 @llvm.smax.i32(i32 %106, i32 25), !dbg !1532
    #dbg_value(i32 %107, !1004, !DIExpression(), !1519)
  %108 = tail call i32 @llvm.umin.i32(i32 %107, i32 200), !dbg !1533
    #dbg_value(i32 %108, !1004, !DIExpression(), !1519)
  %109 = sext i32 %94 to i64, !dbg !1534
  %110 = zext nneg i32 %108 to i64, !dbg !1535
  %111 = mul nsw i64 %110, %109, !dbg !1536
  %112 = sdiv i64 %111, 100, !dbg !1537
  %113 = trunc i64 %112 to i32, !dbg !1538
    #dbg_value(i32 %113, !1002, !DIExpression(), !1519)
  br label %114, !dbg !1539

114:                                              ; preds = %105, %100
  %115 = phi i32 [ %113, %105 ], [ %94, %100 ]
    #dbg_value(i32 %115, !1002, !DIExpression(), !1519)
  %116 = load i32, ptr %5, align 8, !dbg !1540
  %117 = tail call i32 @Port_AssistScore(i32 noundef %116, i32 noundef %115, i32 noundef 0) #8, !dbg !1541
  br label %118, !dbg !1542

118:                                              ; preds = %91, %97, %114
  %119 = phi i32 [ %117, %114 ], [ %94, %97 ], [ %94, %91 ], !dbg !1519
  %120 = icmp slt i32 %92, %119, !dbg !1543
  br i1 %120, label %179, label %121, !dbg !1544

121:                                              ; preds = %118
  %122 = load i32, ptr addrspace(271) %93, align 8, !dbg !1545
    #dbg_value(ptr %5, !997, !DIExpression(), !1547)
    #dbg_value(i32 %122, !1002, !DIExpression(), !1547)
    #dbg_value(i32 0, !1003, !DIExpression(), !1547)
  %123 = tail call i32 @Port_NetActive() #8, !dbg !1549
  %124 = icmp eq i32 %123, 0, !dbg !1550
  br i1 %124, label %125, label %146, !dbg !1551

125:                                              ; preds = %121
  %126 = tail call i32 @BattleReplay_IsActive() #8, !dbg !1552
  %127 = icmp eq i32 %126, 0, !dbg !1553
  br i1 %127, label %128, label %146, !dbg !1554

128:                                              ; preds = %125
  %129 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1555
  %130 = load i32, ptr %129, align 4, !dbg !1555
  %131 = tail call i32 @BtlCharApi_IsInputInjected(i32 noundef %130) #8, !dbg !1556
  %132 = icmp eq i32 %131, 0, !dbg !1557
  br i1 %132, label %142, label %133, !dbg !1558

133:                                              ; preds = %128
  %134 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.10, i32 noundef 100) #8, !dbg !1559
    #dbg_value(i32 %134, !1004, !DIExpression(), !1547)
  %135 = tail call i32 @llvm.smax.i32(i32 %134, i32 25), !dbg !1560
    #dbg_value(i32 %135, !1004, !DIExpression(), !1547)
  %136 = tail call i32 @llvm.umin.i32(i32 %135, i32 200), !dbg !1561
    #dbg_value(i32 %136, !1004, !DIExpression(), !1547)
  %137 = sext i32 %122 to i64, !dbg !1562
  %138 = zext nneg i32 %136 to i64, !dbg !1563
  %139 = mul nsw i64 %138, %137, !dbg !1564
  %140 = sdiv i64 %139, 100, !dbg !1565
  %141 = trunc i64 %140 to i32, !dbg !1566
    #dbg_value(i32 %141, !1002, !DIExpression(), !1547)
  br label %142, !dbg !1567

142:                                              ; preds = %133, %128
  %143 = phi i32 [ %141, %133 ], [ %122, %128 ]
    #dbg_value(i32 %143, !1002, !DIExpression(), !1547)
  %144 = load i32, ptr %5, align 8, !dbg !1568
  %145 = tail call i32 @Port_AssistScore(i32 noundef %144, i32 noundef %143, i32 noundef 0) #8, !dbg !1569
  br label %146, !dbg !1570

146:                                              ; preds = %121, %125, %142
  %147 = phi i32 [ %145, %142 ], [ %122, %125 ], [ %122, %121 ], !dbg !1547
  %148 = load i32, ptr addrspace(271) %66, align 8, !dbg !1571
    #dbg_value(ptr %8, !997, !DIExpression(), !1572)
    #dbg_value(i32 %148, !1002, !DIExpression(), !1572)
    #dbg_value(i32 0, !1003, !DIExpression(), !1572)
  %149 = tail call i32 @Port_NetActive() #8, !dbg !1574
  %150 = icmp eq i32 %149, 0, !dbg !1575
  br i1 %150, label %151, label %172, !dbg !1576

151:                                              ; preds = %146
  %152 = tail call i32 @BattleReplay_IsActive() #8, !dbg !1577
  %153 = icmp eq i32 %152, 0, !dbg !1578
  br i1 %153, label %154, label %172, !dbg !1579

154:                                              ; preds = %151
  %155 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !1580
  %156 = load i32, ptr %155, align 4, !dbg !1580
  %157 = tail call i32 @BtlCharApi_IsInputInjected(i32 noundef %156) #8, !dbg !1581
  %158 = icmp eq i32 %157, 0, !dbg !1582
  br i1 %158, label %168, label %159, !dbg !1583

159:                                              ; preds = %154
  %160 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.10, i32 noundef 100) #8, !dbg !1584
    #dbg_value(i32 %160, !1004, !DIExpression(), !1572)
  %161 = tail call i32 @llvm.smax.i32(i32 %160, i32 25), !dbg !1585
    #dbg_value(i32 %161, !1004, !DIExpression(), !1572)
  %162 = tail call i32 @llvm.umin.i32(i32 %161, i32 200), !dbg !1586
    #dbg_value(i32 %162, !1004, !DIExpression(), !1572)
  %163 = sext i32 %148 to i64, !dbg !1587
  %164 = zext nneg i32 %162 to i64, !dbg !1588
  %165 = mul nsw i64 %164, %163, !dbg !1589
  %166 = sdiv i64 %165, 100, !dbg !1590
  %167 = trunc i64 %166 to i32, !dbg !1591
    #dbg_value(i32 %167, !1002, !DIExpression(), !1572)
  br label %168, !dbg !1592

168:                                              ; preds = %159, %154
  %169 = phi i32 [ %167, %159 ], [ %148, %154 ]
    #dbg_value(i32 %169, !1002, !DIExpression(), !1572)
  %170 = load i32, ptr %8, align 8, !dbg !1593
  %171 = tail call i32 @Port_AssistScore(i32 noundef %170, i32 noundef %169, i32 noundef 0) #8, !dbg !1594
  br label %172, !dbg !1595

172:                                              ; preds = %146, %151, %168
  %173 = phi i32 [ %171, %168 ], [ %148, %151 ], [ %148, %146 ], !dbg !1572
  %174 = icmp slt i32 %147, %173, !dbg !1596
  br i1 %174, label %179, label %175, !dbg !1597

175:                                              ; preds = %172
  %176 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !1598
  %177 = icmp eq i32 %176, 0, !dbg !1600
  %178 = zext i1 %177 to i32, !dbg !1601
    #dbg_value(i32 %178, !1400, !DIExpression(), !1602)
  br label %179

179:                                              ; preds = %172, %118, %175
  %180 = phi i32 [ %178, %175 ], [ 0, %118 ], [ 1, %172 ], !dbg !1603
    #dbg_value(i32 %180, !1400, !DIExpression(), !1602)
  %181 = xor i32 %180, 1, !dbg !1604
    #dbg_value(i32 %181, !1404, !DIExpression(), !1602)
  %182 = zext nneg i32 %180 to i64, !dbg !1605
  %183 = getelementptr inbounds nuw i32, ptr @gPortClash, i64 %182, !dbg !1605
  %184 = load i32, ptr %183, align 4, !dbg !1605
  %185 = tail call ptr @BtlChar_Get(i32 noundef %184) #8, !dbg !1606
  %186 = addrspacecast ptr %185 to ptr addrspace(271), !dbg !1607
    #dbg_value(ptr addrspace(271) %186, !1405, !DIExpression(), !1602)
  %187 = zext nneg i32 %181 to i64, !dbg !1608
  %188 = getelementptr inbounds nuw i32, ptr @gPortClash, i64 %187, !dbg !1608
  %189 = load i32, ptr %188, align 4, !dbg !1608
  %190 = tail call ptr @BtlChar_Get(i32 noundef %189) #8, !dbg !1609
  %191 = addrspacecast ptr %190 to ptr addrspace(271), !dbg !1610
    #dbg_value(ptr addrspace(271) %191, !1406, !DIExpression(), !1602)
  tail call void @BtlChar_SetFlag(ptr noundef %185, i32 noundef 191) #8, !dbg !1611
  tail call void @BtlChar_SetFlag(ptr noundef %190, i32 noundef 192) #8, !dbg !1612
  %192 = load i32, ptr addrspace(271) %186, align 8, !dbg !1613
  %193 = load i32, ptr addrspace(271) %191, align 8, !dbg !1615
  tail call void @Port_AssistRushOutcome(i32 noundef %192, i32 noundef %193) #8, !dbg !1616
  tail call void @BtlChar_PlayVoice(ptr noundef %185, i32 noundef 25) #8, !dbg !1617
  tail call void @BtlChar_RaiseFirstClash(ptr noundef %185) #8, !dbg !1618
  tail call void @ChrCam_EndCut(ptr noundef %5) #8, !dbg !1619
  %194 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 116, !dbg !1620
  store i32 %180, ptr addrspace(271) %194, align 4, !dbg !1621
  %195 = load i32, ptr @gPortClash, align 4, !dbg !1622
  %196 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1623
  %197 = load i32, ptr addrspace(271) %93, align 8, !dbg !1624
  %198 = load i32, ptr addrspace(271) %66, align 8, !dbg !1625
  %199 = load i32, ptr addrspace(271) %186, align 8, !dbg !1626
  tail call void @Port_ClashPairLog(ptr noundef nonnull @.str.1, i32 noundef %195, i32 noundef %196, i32 noundef %197, i32 noundef %198, i32 noundef %199) #8, !dbg !1627
  %200 = load i32, ptr addrspace(271) %3, align 4, !dbg !1628
  br label %201, !dbg !1629

201:                                              ; preds = %179, %62
  %202 = phi i32 [ %200, %179 ], [ %63, %62 ], !dbg !1628
  %203 = add nsw i32 %202, 1, !dbg !1630
  store i32 %203, ptr addrspace(271) %3, align 4, !dbg !1631
  %204 = load i32, ptr @gPortClash, align 4, !dbg !1632
  %205 = tail call ptr @BtlChar_Get(i32 noundef %204) #8, !dbg !1635
  %206 = tail call i32 @BtlAct_GetCurrent(ptr noundef %205) #8, !dbg !1636
    #dbg_value(i32 %206, !384, !DIExpression(), !1637)
  %207 = icmp eq i32 %206, 250, !dbg !1638
  br i1 %207, label %208, label %214, !dbg !1639

208:                                              ; preds = %201
  %209 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1640
  %210 = tail call ptr @BtlChar_Get(i32 noundef %209) #8, !dbg !1641
  %211 = tail call i32 @BtlAct_GetCurrent(ptr noundef %210) #8, !dbg !1642
  %212 = freeze i32 %211, !dbg !1643
  %213 = icmp eq i32 %212, 250, !dbg !1643
  br i1 %213, label %215, label %214, !dbg !1644

214:                                              ; preds = %201, %208
  br label %215, !dbg !1645

215:                                              ; preds = %214, %208, %61, %56, %45, %1, %10
  %216 = phi i32 [ %0, %1 ], [ 7, %10 ], [ %40, %45 ], [ 0, %61 ], [ 0, %56 ], [ 0, %214 ], [ 8, %208 ]
    #dbg_value(i32 %216, !1395, !DIExpression(), !1407)
  ret i32 %216, !dbg !1646
}

; Function Attrs: noimplicitfloat
declare !dbg !1647 dso_local void @ChrCam_RequestCut(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1648 dso_local void @Port_AssistRushOutcome(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1649 dso_local void @ChrCam_EndCut(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 10, 9) i32 @BtlClash_UpdateC(i32 noundef %0) local_unnamed_addr #0 !dbg !1650 {
    #dbg_value(i32 %0, !1652, !DIExpression(), !1673)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1674
  %3 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 124, !dbg !1675
    #dbg_value(ptr addrspace(271) %3, !1653, !DIExpression(), !1673)
  %4 = load i32, ptr @gPortClash, align 4, !dbg !1676
  %5 = tail call ptr @BtlChar_Get(i32 noundef %4) #8, !dbg !1677
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1678
    #dbg_value(ptr addrspace(271) %6, !1655, !DIExpression(), !1673)
  %7 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1679
  %8 = tail call ptr @BtlChar_Get(i32 noundef %7) #8, !dbg !1680
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1681
    #dbg_value(ptr addrspace(271) %9, !1656, !DIExpression(), !1673)
  switch i32 %0, label %273 [
    i32 9, label %10
    i32 10, label %54
    i32 11, label %261
  ], !dbg !1682

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 128, !dbg !1683
  store i32 0, ptr addrspace(271) %11, align 4, !dbg !1684
  %12 = tail call i32 @BtlChar_Rand() #8, !dbg !1685
  %13 = lshr i32 %12, 2, !dbg !1686
  %14 = tail call i32 @BtlStage_GetPathCount() #8, !dbg !1687
  %15 = add nsw i32 %14, -1, !dbg !1688
  %16 = urem i32 %13, %15, !dbg !1689
  %17 = add nuw nsw i32 %16, 1, !dbg !1690
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 132, !dbg !1691
  store i32 %17, ptr addrspace(271) %18, align 4, !dbg !1692
  %19 = tail call i32 @BtlChar_Rand() #8, !dbg !1693
  %20 = lshr i32 %19, 2, !dbg !1694
  %21 = urem i32 %20, 10, !dbg !1695
  %22 = icmp samesign ult i32 %21, 7, !dbg !1696
  %23 = select i1 %22, i32 2, i32 1, !dbg !1697
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 140, !dbg !1698
  store i32 %23, ptr addrspace(271) %24, align 4, !dbg !1699
  %25 = load i32, ptr addrspace(271) %18, align 4, !dbg !1700
  %26 = tail call ptr @BtlStage_GetPath(i32 noundef %25) #8, !dbg !1701
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !1702
    #dbg_value(ptr addrspace(271) %27, !1657, !DIExpression(), !1673)
  %28 = icmp eq ptr addrspace(271) %27, null, !dbg !1703
  br i1 %28, label %38, label %29, !dbg !1705

29:                                               ; preds = %10
  %30 = tail call i32 @BtlChar_Rand() #8, !dbg !1706
  %31 = lshr i32 %30, 2, !dbg !1708
  %32 = load i32, ptr addrspace(271) %27, align 4, !dbg !1709
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 8, !dbg !1710
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !1710
  %35 = sub nsw i32 %32, %34, !dbg !1711
  %36 = urem i32 %31, %35, !dbg !1712
  %37 = add i32 %36, %34, !dbg !1713
  br label %38, !dbg !1714

38:                                               ; preds = %10, %29
  %39 = phi i32 [ %37, %29 ], [ 0, %10 ], !dbg !1715
  %40 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 136, !dbg !1715
  store i32 %39, ptr addrspace(271) %40, align 4, !dbg !1715
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 148, !dbg !1716
  store i32 -1, ptr addrspace(271) %41, align 4, !dbg !1717
  %42 = tail call i32 @BtlChar_Rand() #8, !dbg !1718
  %43 = lshr i32 %42, 2, !dbg !1719
  %44 = and i32 %43, 3, !dbg !1720
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 144, !dbg !1721
  store i32 %44, ptr addrspace(271) %45, align 4, !dbg !1722
  %46 = tail call i32 @Battle_GetMode() #8, !dbg !1723
  %47 = icmp eq i32 %46, 1, !dbg !1725
  br i1 %47, label %48, label %52, !dbg !1726

48:                                               ; preds = %38
  %49 = load ptr addrspace(271), ptr @gProgress, align 4, !dbg !1727
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %49, i32 60, !dbg !1729
  %51 = load i32, ptr addrspace(271) %50, align 4, !dbg !1730
  br label %52, !dbg !1731

52:                                               ; preds = %38, %48
  %53 = phi i32 [ %51, %48 ], [ 1, %38 ], !dbg !1732
  store i32 %53, ptr addrspace(271) %3, align 4, !dbg !1732
    #dbg_value(i32 10, !1652, !DIExpression(), !1673)
  br label %273, !dbg !1733

54:                                               ; preds = %1
  %55 = load i32, ptr @gPortClash, align 4, !dbg !1734
  %56 = tail call ptr @BtlChar_Get(i32 noundef %55) #8, !dbg !1737
  %57 = tail call i32 @BtlAct_GetCurrent(ptr noundef %56) #8, !dbg !1738
    #dbg_value(i32 %57, !436, !DIExpression(), !1739)
  %58 = icmp eq i32 %57, 252, !dbg !1740
  br i1 %58, label %59, label %67, !dbg !1741

59:                                               ; preds = %54
  %60 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1742
  %61 = tail call ptr @BtlChar_Get(i32 noundef %60) #8, !dbg !1743
  %62 = tail call i32 @BtlAct_GetCurrent(ptr noundef %61) #8, !dbg !1744
  %63 = icmp eq i32 %62, 252, !dbg !1745
  br i1 %63, label %64, label %67, !dbg !1746

64:                                               ; preds = %59
  %65 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 132, !dbg !1747
  %66 = load i32, ptr addrspace(271) %65, align 4, !dbg !1747
  tail call void @BtlClash_SetPathCut(i32 noundef %66) #9, !dbg !1749
  br label %67, !dbg !1750

67:                                               ; preds = %54, %64, %59
  %68 = tail call i32 @BtlChar_TestFlag(ptr noundef %5, i32 noundef 196) #8, !dbg !1751
  %69 = icmp eq i32 %68, 0, !dbg !1752
  br i1 %69, label %228, label %70, !dbg !1753

70:                                               ; preds = %67
  %71 = tail call i32 @BtlChar_TestFlag(ptr noundef %8, i32 noundef 196) #8, !dbg !1754
  %72 = icmp eq i32 %71, 0, !dbg !1755
  br i1 %72, label %228, label %73, !dbg !1756

73:                                               ; preds = %70
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3672, !dbg !1757
  %75 = load i32, ptr addrspace(271) %74, align 8, !dbg !1757
  %76 = icmp slt i32 %75, 0
  %77 = select i1 %76, ptr %8, ptr %5
  tail call void @BtlAct_CountAndMarkOpponent(ptr noundef %77) #8, !dbg !1759
  %78 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 128, !dbg !1760
  %79 = load i32, ptr addrspace(271) %78, align 4, !dbg !1761
  %80 = add nsw i32 %79, 1, !dbg !1762
  store i32 %80, ptr addrspace(271) %78, align 4, !dbg !1763
    #dbg_value(i32 0, !1170, !DIExpression(), !1764)
  %81 = tail call i32 @Port_NetActive() #8, !dbg !1766
  %82 = icmp eq i32 %81, 0, !dbg !1767
  br i1 %82, label %83, label %92, !dbg !1768

83:                                               ; preds = %73
  %84 = tail call i32 @BattleReplay_IsActive() #8, !dbg !1769
  %85 = icmp eq i32 %84, 0, !dbg !1770
  br i1 %85, label %86, label %92, !dbg !1771

86:                                               ; preds = %83
  %87 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.12, i32 noundef 0) #8, !dbg !1772
    #dbg_value(i32 %87, !1173, !DIExpression(), !1764)
  %88 = icmp eq i32 %87, 1, !dbg !1773
  %89 = icmp eq i32 %87, 2, !dbg !1774
  %90 = select i1 %89, i32 28, i32 7, !dbg !1775
  %91 = select i1 %88, i32 14, i32 %90, !dbg !1774
  br label %92, !dbg !1776

92:                                               ; preds = %73, %83, %86
  %93 = phi i32 [ %91, %86 ], [ 7, %83 ], [ 7, %73 ], !dbg !1777
  %94 = icmp slt i32 %80, %93, !dbg !1778
  br i1 %94, label %165, label %95, !dbg !1779

95:                                               ; preds = %92
  %96 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 3664, !dbg !1780
  %97 = load i32, ptr addrspace(271) %96, align 8, !dbg !1780
  %98 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 3664, !dbg !1781
  %99 = load i32, ptr addrspace(271) %98, align 8, !dbg !1781
  %100 = icmp eq i32 %97, %99, !dbg !1782
  br i1 %100, label %165, label %101, !dbg !1783

101:                                              ; preds = %95
    #dbg_value(ptr %8, !997, !DIExpression(), !1784)
    #dbg_value(i32 %99, !1002, !DIExpression(), !1784)
    #dbg_value(i32 0, !1003, !DIExpression(), !1784)
  %102 = tail call i32 @Port_NetActive() #8, !dbg !1788
  %103 = icmp eq i32 %102, 0, !dbg !1789
  br i1 %103, label %104, label %125, !dbg !1790

104:                                              ; preds = %101
  %105 = tail call i32 @BattleReplay_IsActive() #8, !dbg !1791
  %106 = icmp eq i32 %105, 0, !dbg !1792
  br i1 %106, label %107, label %125, !dbg !1793

107:                                              ; preds = %104
  %108 = getelementptr inbounds nuw i8, ptr %8, i64 12, !dbg !1794
  %109 = load i32, ptr %108, align 4, !dbg !1794
  %110 = tail call i32 @BtlCharApi_IsInputInjected(i32 noundef %109) #8, !dbg !1795
  %111 = icmp eq i32 %110, 0, !dbg !1796
  br i1 %111, label %121, label %112, !dbg !1797

112:                                              ; preds = %107
  %113 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.10, i32 noundef 100) #8, !dbg !1798
    #dbg_value(i32 %113, !1004, !DIExpression(), !1784)
  %114 = tail call i32 @llvm.smax.i32(i32 %113, i32 25), !dbg !1799
    #dbg_value(i32 %114, !1004, !DIExpression(), !1784)
  %115 = tail call i32 @llvm.umin.i32(i32 %114, i32 200), !dbg !1800
    #dbg_value(i32 %115, !1004, !DIExpression(), !1784)
  %116 = sext i32 %99 to i64, !dbg !1801
  %117 = zext nneg i32 %115 to i64, !dbg !1802
  %118 = mul nsw i64 %117, %116, !dbg !1803
  %119 = sdiv i64 %118, 100, !dbg !1804
  %120 = trunc i64 %119 to i32, !dbg !1805
    #dbg_value(i32 %120, !1002, !DIExpression(), !1784)
  br label %121, !dbg !1806

121:                                              ; preds = %112, %107
  %122 = phi i32 [ %120, %112 ], [ %99, %107 ]
    #dbg_value(i32 %122, !1002, !DIExpression(), !1784)
  %123 = load i32, ptr %8, align 8, !dbg !1807
  %124 = tail call i32 @Port_AssistScore(i32 noundef %123, i32 noundef %122, i32 noundef 0) #8, !dbg !1808
  br label %125, !dbg !1809

125:                                              ; preds = %101, %104, %121
  %126 = phi i32 [ %124, %121 ], [ %99, %104 ], [ %99, %101 ], !dbg !1784
  %127 = load i32, ptr addrspace(271) %96, align 8, !dbg !1810
    #dbg_value(ptr %5, !997, !DIExpression(), !1811)
    #dbg_value(i32 %127, !1002, !DIExpression(), !1811)
    #dbg_value(i32 0, !1003, !DIExpression(), !1811)
  %128 = tail call i32 @Port_NetActive() #8, !dbg !1813
  %129 = icmp eq i32 %128, 0, !dbg !1814
  br i1 %129, label %130, label %151, !dbg !1815

130:                                              ; preds = %125
  %131 = tail call i32 @BattleReplay_IsActive() #8, !dbg !1816
  %132 = icmp eq i32 %131, 0, !dbg !1817
  br i1 %132, label %133, label %151, !dbg !1818

133:                                              ; preds = %130
  %134 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !1819
  %135 = load i32, ptr %134, align 4, !dbg !1819
  %136 = tail call i32 @BtlCharApi_IsInputInjected(i32 noundef %135) #8, !dbg !1820
  %137 = icmp eq i32 %136, 0, !dbg !1821
  br i1 %137, label %147, label %138, !dbg !1822

138:                                              ; preds = %133
  %139 = tail call i32 @Port_Setting(ptr noundef nonnull @.str.10, i32 noundef 100) #8, !dbg !1823
    #dbg_value(i32 %139, !1004, !DIExpression(), !1811)
  %140 = tail call i32 @llvm.smax.i32(i32 %139, i32 25), !dbg !1824
    #dbg_value(i32 %140, !1004, !DIExpression(), !1811)
  %141 = tail call i32 @llvm.umin.i32(i32 %140, i32 200), !dbg !1825
    #dbg_value(i32 %141, !1004, !DIExpression(), !1811)
  %142 = sext i32 %127 to i64, !dbg !1826
  %143 = zext nneg i32 %141 to i64, !dbg !1827
  %144 = mul nsw i64 %143, %142, !dbg !1828
  %145 = sdiv i64 %144, 100, !dbg !1829
  %146 = trunc i64 %145 to i32, !dbg !1830
    #dbg_value(i32 %146, !1002, !DIExpression(), !1811)
  br label %147, !dbg !1831

147:                                              ; preds = %138, %133
  %148 = phi i32 [ %146, %138 ], [ %127, %133 ]
    #dbg_value(i32 %148, !1002, !DIExpression(), !1811)
  %149 = load i32, ptr %5, align 8, !dbg !1832
  %150 = tail call i32 @Port_AssistScore(i32 noundef %149, i32 noundef %148, i32 noundef 0) #8, !dbg !1833
  br label %151, !dbg !1834

151:                                              ; preds = %125, %130, %147
  %152 = phi i32 [ %150, %147 ], [ %127, %130 ], [ %127, %125 ], !dbg !1811
  %153 = icmp slt i32 %126, %152, !dbg !1835
  %154 = select i1 %153, ptr addrspace(271) %9, ptr addrspace(271) %6
  %155 = select i1 %153, ptr addrspace(271) %6, ptr addrspace(271) %9
    #dbg_value(ptr addrspace(271) %155, !1658, !DIExpression(), !1673)
    #dbg_value(ptr addrspace(271) %154, !1659, !DIExpression(), !1673)
  %156 = addrspacecast ptr addrspace(271) %155 to ptr, !dbg !1836
  tail call void @BtlChar_SetFlag(ptr noundef %156, i32 noundef 199) #8, !dbg !1837
    #dbg_value(i32 11, !1652, !DIExpression(), !1673)
  %157 = addrspacecast ptr addrspace(271) %154 to ptr, !dbg !1838
  tail call void @BtlChar_SetFlag(ptr noundef %157, i32 noundef 200) #8, !dbg !1839
  %158 = load i32, ptr addrspace(271) %155, align 8, !dbg !1840
  %159 = load i32, ptr addrspace(271) %154, align 8, !dbg !1842
  tail call void @Port_AssistRushOutcome(i32 noundef %158, i32 noundef %159) #8, !dbg !1843
  %160 = load i32, ptr @gPortClash, align 4, !dbg !1844
  %161 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1845
  %162 = load i32, ptr addrspace(271) %96, align 8, !dbg !1846
  %163 = load i32, ptr addrspace(271) %98, align 8, !dbg !1847
  %164 = load i32, ptr addrspace(271) %155, align 8, !dbg !1848
  tail call void @Port_ClashPairLog(ptr noundef nonnull @.str.2, i32 noundef %160, i32 noundef %161, i32 noundef %162, i32 noundef %163, i32 noundef %164) #8, !dbg !1849
  br label %228, !dbg !1850

165:                                              ; preds = %95, %92
  %166 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 140, !dbg !1851
  %167 = load i32, ptr addrspace(271) %166, align 4, !dbg !1852
  %168 = add nsw i32 %167, -1, !dbg !1853
  store i32 %168, ptr addrspace(271) %166, align 4, !dbg !1854
  %169 = icmp slt i32 %167, 2, !dbg !1855
  %170 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 132, !dbg !1856
  %171 = load i32, ptr addrspace(271) %170, align 4, !dbg !1856
  br i1 %169, label %172, label %201, !dbg !1857

172:                                              ; preds = %165
    #dbg_value(i32 %171, !1660, !DIExpression(), !1858)
  %173 = tail call i32 @BtlChar_Rand() #8, !dbg !1859
  %174 = lshr i32 %173, 2, !dbg !1860
  %175 = tail call i32 @BtlStage_GetPathCount() #8, !dbg !1861
  %176 = add nsw i32 %175, -2, !dbg !1862
  %177 = urem i32 %174, %176, !dbg !1863
    #dbg_value(i32 %177, !1668, !DIExpression(), !1858)
  %178 = add nuw nsw i32 %177, 1, !dbg !1864
  %179 = icmp slt i32 %178, %171, !dbg !1865
  %180 = add nuw nsw i32 %177, 2
  %181 = select i1 %179, i32 %178, i32 %180, !dbg !1867
  store i32 %181, ptr addrspace(271) %170, align 4, !dbg !1858
  %182 = tail call i32 @BtlChar_Rand() #8, !dbg !1868
  %183 = lshr i32 %182, 2, !dbg !1869
  %184 = urem i32 %183, 10, !dbg !1870
  %185 = icmp samesign ult i32 %184, 7, !dbg !1871
  %186 = select i1 %185, i32 2, i32 1, !dbg !1872
  store i32 %186, ptr addrspace(271) %166, align 4, !dbg !1873
  %187 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 136, !dbg !1874
  store i32 0, ptr addrspace(271) %187, align 4, !dbg !1875
  %188 = load i32, ptr addrspace(271) %170, align 4, !dbg !1876
  %189 = tail call ptr @BtlStage_GetPath(i32 noundef %188) #8, !dbg !1877
  %190 = addrspacecast ptr %189 to ptr addrspace(271), !dbg !1878
    #dbg_value(ptr addrspace(271) %190, !1657, !DIExpression(), !1673)
  %191 = icmp eq ptr addrspace(271) %190, null, !dbg !1879
  br i1 %191, label %221, label %192, !dbg !1881

192:                                              ; preds = %172
  %193 = tail call i32 @BtlChar_Rand() #8, !dbg !1882
  %194 = lshr i32 %193, 2, !dbg !1884
  %195 = load i32, ptr addrspace(271) %190, align 4, !dbg !1885
  %196 = getelementptr inbounds nuw i8, ptr addrspace(271) %190, i32 8, !dbg !1886
  %197 = load i32, ptr addrspace(271) %196, align 4, !dbg !1886
  %198 = sub nsw i32 %195, %197, !dbg !1887
  %199 = urem i32 %194, %198, !dbg !1888
  %200 = add i32 %199, %197, !dbg !1889
  store i32 %200, ptr addrspace(271) %187, align 4, !dbg !1890
  br label %221, !dbg !1891

201:                                              ; preds = %165
  %202 = tail call ptr @BtlStage_GetPath(i32 noundef %171) #8, !dbg !1892
  %203 = addrspacecast ptr %202 to ptr addrspace(271), !dbg !1893
    #dbg_value(ptr addrspace(271) %203, !1657, !DIExpression(), !1673)
  %204 = icmp eq ptr addrspace(271) %203, null, !dbg !1894
  %205 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 136, !dbg !1895
  br i1 %204, label %220, label %206, !dbg !1896

206:                                              ; preds = %201
  %207 = load i32, ptr addrspace(271) %205, align 4, !dbg !1897
    #dbg_value(i32 %207, !1669, !DIExpression(), !1898)
  %208 = tail call i32 @BtlChar_Rand() #8, !dbg !1899
  %209 = lshr i32 %208, 2, !dbg !1900
  %210 = load i32, ptr addrspace(271) %203, align 4, !dbg !1901
  %211 = getelementptr inbounds nuw i8, ptr addrspace(271) %203, i32 8, !dbg !1902
  %212 = load i32, ptr addrspace(271) %211, align 4, !dbg !1902
  %213 = xor i32 %212, -1, !dbg !1903
  %214 = add i32 %210, %213, !dbg !1903
  %215 = urem i32 %209, %214, !dbg !1904
  %216 = add i32 %215, %212, !dbg !1905
  %217 = icmp sge i32 %216, %207, !dbg !1906
  %218 = zext i1 %217 to i32, !dbg !1908
  %219 = add nsw i32 %216, %218, !dbg !1908
  store i32 %219, ptr addrspace(271) %205, align 4, !dbg !1898
  br label %221, !dbg !1909

220:                                              ; preds = %201
  store i32 0, ptr addrspace(271) %205, align 4, !dbg !1910
  br label %221

221:                                              ; preds = %172, %192, %206, %220
  %222 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 144, !dbg !1912
  %223 = load i32, ptr addrspace(271) %222, align 4, !dbg !1913
  %224 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 148, !dbg !1914
  store i32 %223, ptr addrspace(271) %224, align 4, !dbg !1915
  %225 = tail call i32 @BtlChar_Rand() #8, !dbg !1916
  %226 = lshr i32 %225, 2, !dbg !1917
  %227 = and i32 %226, 3, !dbg !1918
  store i32 %227, ptr addrspace(271) %222, align 4, !dbg !1919
  tail call void @BtlChar_SetFlag(ptr noundef %5, i32 noundef 197) #8, !dbg !1920
  tail call void @BtlChar_SetFlag(ptr noundef %8, i32 noundef 197) #8, !dbg !1921
  br label %228

228:                                              ; preds = %151, %221, %70, %67
  %229 = phi i32 [ 11, %151 ], [ 10, %221 ], [ 10, %70 ], [ 10, %67 ]
    #dbg_value(i32 %229, !1652, !DIExpression(), !1673)
  %230 = load i32, ptr @gPortClash, align 4, !dbg !1922
  %231 = tail call ptr @BtlChar_Get(i32 noundef %230) #8, !dbg !1925
  %232 = tail call i32 @BtlAct_GetCurrent(ptr noundef %231) #8, !dbg !1926
    #dbg_value(i32 %232, !419, !DIExpression(), !1927)
  %233 = icmp eq i32 %232, 251, !dbg !1928
  br i1 %233, label %234, label %239, !dbg !1929

234:                                              ; preds = %228
  %235 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1930
  %236 = tail call ptr @BtlChar_Get(i32 noundef %235) #8, !dbg !1931
  %237 = tail call i32 @BtlAct_GetCurrent(ptr noundef %236) #8, !dbg !1932
  %238 = icmp eq i32 %237, 251, !dbg !1933
  br i1 %238, label %273, label %239, !dbg !1934

239:                                              ; preds = %228, %234
  %240 = load i32, ptr @gPortClash, align 4, !dbg !1935
  %241 = tail call ptr @BtlChar_Get(i32 noundef %240) #8, !dbg !1937
  %242 = tail call i32 @BtlAct_GetCurrent(ptr noundef %241) #8, !dbg !1938
    #dbg_value(i32 %242, !436, !DIExpression(), !1939)
  %243 = icmp eq i32 %242, 252, !dbg !1940
  br i1 %243, label %244, label %249, !dbg !1941

244:                                              ; preds = %239
  %245 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1942
  %246 = tail call ptr @BtlChar_Get(i32 noundef %245) #8, !dbg !1943
  %247 = tail call i32 @BtlAct_GetCurrent(ptr noundef %246) #8, !dbg !1944
  %248 = icmp eq i32 %247, 252, !dbg !1945
  br i1 %248, label %273, label %249, !dbg !1946

249:                                              ; preds = %239, %244
    #dbg_value(i32 0, !1652, !DIExpression(), !1673)
  %250 = load i32, ptr @gPortClash, align 4, !dbg !1947
    #dbg_value(i32 %250, !453, !DIExpression(), !1949)
  %251 = tail call ptr @BtlChar_Get(i32 noundef %250) #8, !dbg !1951
    #dbg_value(ptr addrspace(271) poison, !454, !DIExpression(), !1949)
  %252 = tail call i32 @BtlAct_GetCurrent(ptr noundef %251) #8, !dbg !1952
  %253 = icmp eq i32 %252, 252, !dbg !1953
  br i1 %253, label %254, label %255, !dbg !1954

254:                                              ; preds = %249
  tail call void @BtlChar_SetFlag(ptr noundef %251, i32 noundef 198) #8, !dbg !1955
  br label %255, !dbg !1956

255:                                              ; preds = %249, %254
  %256 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1957
    #dbg_value(i32 %256, !453, !DIExpression(), !1958)
  %257 = tail call ptr @BtlChar_Get(i32 noundef %256) #8, !dbg !1960
    #dbg_value(ptr addrspace(271) poison, !454, !DIExpression(), !1958)
  %258 = tail call i32 @BtlAct_GetCurrent(ptr noundef %257) #8, !dbg !1961
  %259 = icmp eq i32 %258, 252, !dbg !1962
  br i1 %259, label %260, label %273, !dbg !1963

260:                                              ; preds = %255
  tail call void @BtlChar_SetFlag(ptr noundef %257, i32 noundef 198) #8, !dbg !1964
  br label %273, !dbg !1965

261:                                              ; preds = %1
  %262 = load i32, ptr @gPortClash, align 4, !dbg !1966
  %263 = tail call ptr @BtlChar_Get(i32 noundef %262) #8, !dbg !1969
  %264 = tail call i32 @BtlAct_GetCurrent(ptr noundef %263) #8, !dbg !1970
    #dbg_value(i32 %264, !436, !DIExpression(), !1971)
  %265 = icmp eq i32 %264, 252, !dbg !1972
  br i1 %265, label %266, label %272, !dbg !1973

266:                                              ; preds = %261
  %267 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !1974
  %268 = tail call ptr @BtlChar_Get(i32 noundef %267) #8, !dbg !1975
  %269 = tail call i32 @BtlAct_GetCurrent(ptr noundef %268) #8, !dbg !1976
  %270 = freeze i32 %269, !dbg !1977
  %271 = icmp eq i32 %270, 252, !dbg !1977
  br i1 %271, label %273, label %272, !dbg !1978

272:                                              ; preds = %261, %266
  br label %273, !dbg !1979

273:                                              ; preds = %272, %266, %260, %255, %234, %244, %1, %52
  %274 = phi i32 [ %0, %1 ], [ 10, %52 ], [ %229, %234 ], [ %229, %244 ], [ 0, %260 ], [ 0, %255 ], [ 0, %272 ], [ 11, %266 ]
    #dbg_value(i32 %274, !1652, !DIExpression(), !1673)
  ret i32 %274, !dbg !1980
}

; Function Attrs: noimplicitfloat
declare !dbg !1981 dso_local i32 @BtlChar_Rand() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1984 dso_local i32 @Battle_GetMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1985 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1988 dso_local void @BtlAct_CountAndMarkOpponent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlClash_Update() local_unnamed_addr #0 !dbg !1989 {
  %1 = alloca i32, align 4, !DIAssignID !2028
    #dbg_assign(i1 poison, !1994, !DIExpression(), !2028, ptr %1, !DIExpression(), !2029)
  %2 = alloca i32, align 4, !DIAssignID !2030
    #dbg_assign(i1 poison, !1997, !DIExpression(), !2030, ptr %2, !DIExpression(), !2029)
  %3 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !2031
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 64, !dbg !2032
    #dbg_value(ptr addrspace(271) %4, !1991, !DIExpression(), !2033)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2034
    #dbg_value(i32 %5, !1993, !DIExpression(), !2033)
  %6 = icmp eq i32 %5, 0, !dbg !2035
  br i1 %6, label %7, label %246, !dbg !2036

7:                                                ; preds = %0
  call void @llvm.lifetime.start.p0(ptr nonnull %1) #10, !dbg !2037
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #10, !dbg !2037
  %8 = call i32 @Port_ForceClash(ptr noundef nonnull %1, ptr noundef nonnull %2) #8, !dbg !2038
    #dbg_value(i32 %8, !1998, !DIExpression(), !2029)
  switch i32 %8, label %67 [
    i32 3, label %9
    i32 0, label %123
  ], !dbg !2039

9:                                                ; preds = %7
  %10 = load i32, ptr %1, align 4, !dbg !2040
  %11 = call i32 @BtlChar_GetCount() #8, !dbg !2041
  %12 = icmp ult i32 %10, %11, !dbg !2042
  br i1 %12, label %13, label %123, !dbg !2043

13:                                               ; preds = %9
  %14 = load i32, ptr %2, align 4, !dbg !2044
  %15 = call i32 @BtlChar_GetCount() #8, !dbg !2045
  %16 = icmp ult i32 %14, %15, !dbg !2046
  br i1 %16, label %17, label %123, !dbg !2047

17:                                               ; preds = %13
  %18 = load i32, ptr %1, align 4, !dbg !2048
  %19 = call ptr @BtlChar_Get(i32 noundef %18) #8, !dbg !2049
  %20 = call i32 @BtlAct_GetCurrent(ptr noundef %19) #8, !dbg !2050
  %21 = call i32 @BtlAct_IsTechniqueId(i32 noundef %20) #8, !dbg !2051
  %22 = icmp eq i32 %21, 0, !dbg !2052
  br i1 %22, label %123, label %23, !dbg !2053

23:                                               ; preds = %17
  %24 = load i32, ptr %2, align 4, !dbg !2054
  %25 = call ptr @BtlChar_Get(i32 noundef %24) #8, !dbg !2055
  %26 = call i32 @BtlAct_GetCurrent(ptr noundef %25) #8, !dbg !2056
  %27 = call i32 @BtlAct_IsTechniqueId(i32 noundef %26) #8, !dbg !2057
  %28 = icmp eq i32 %27, 0, !dbg !2058
  br i1 %28, label %123, label %29, !dbg !2059

29:                                               ; preds = %23
  %30 = load i32, ptr %1, align 4, !dbg !2060
  %31 = call ptr @BtlChar_Get(i32 noundef %30) #8, !dbg !2061
  %32 = call i32 @BtlAct_GetCurrentClass(ptr noundef %31) #8, !dbg !2062
  %33 = add nsw i32 %32, -2, !dbg !2063
  %34 = icmp ult i32 %33, 3, !dbg !2064
  br i1 %34, label %35, label %123, !dbg !2065

35:                                               ; preds = %29
  %36 = load i32, ptr %2, align 4, !dbg !2066
  %37 = call ptr @BtlChar_Get(i32 noundef %36) #8, !dbg !2067
  %38 = call i32 @BtlAct_GetCurrentClass(ptr noundef %37) #8, !dbg !2068
  %39 = add nsw i32 %38, -2, !dbg !2069
  %40 = icmp ult i32 %39, 3, !dbg !2070
  br i1 %40, label %41, label %123, !dbg !2071

41:                                               ; preds = %35
  %42 = load i32, ptr %1, align 4, !dbg !2072
  %43 = call i32 @BtlCharApi_IsInClashA(i32 noundef %42) #8, !dbg !2073
  %44 = icmp eq i32 %43, 0, !dbg !2074
  br i1 %44, label %45, label %123, !dbg !2075

45:                                               ; preds = %41
  %46 = load i32, ptr %2, align 4, !dbg !2076
  %47 = call i32 @BtlCharApi_IsInClashA(i32 noundef %46) #8, !dbg !2077
  %48 = icmp eq i32 %47, 0, !dbg !2078
  br i1 %48, label %49, label %123, !dbg !2079

49:                                               ; preds = %45
  %50 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !2080
  %51 = getelementptr inbounds nuw i8, ptr addrspace(271) %50, i32 64, !dbg !2082
  %52 = load i32, ptr addrspace(271) %51, align 4, !dbg !2082
  %53 = icmp eq i32 %52, 0, !dbg !2083
  %54 = load i32, ptr @sPortClashPending, align 4, !dbg !2084
  %55 = icmp slt i32 %54, 1, !dbg !2084
  %56 = select i1 %53, i1 %55, i1 false, !dbg !2085
  br i1 %56, label %57, label %123, !dbg !2086

57:                                               ; preds = %49
  %58 = load i32, ptr %1, align 4, !dbg !2087
  %59 = load i32, ptr %2, align 4, !dbg !2088
  %60 = call i32 @Port_ClashPair(i32 noundef %58, i32 noundef %59) #9, !dbg !2089
  %61 = icmp eq i32 %60, 0, !dbg !2090
  br i1 %61, label %123, label %62, !dbg !2091

62:                                               ; preds = %57
  %63 = load i32, ptr %1, align 4, !dbg !2092
  %64 = call ptr @BtlChar_Get(i32 noundef %63) #8, !dbg !2093
    #dbg_value(ptr %64, !1999, !DIExpression(), !2094)
  call void @BtlChar_SetHeldFlag(ptr noundef %64, i32 noundef 170) #8, !dbg !2095
  %65 = load i32, ptr %2, align 4, !dbg !2096
  %66 = call ptr @BtlChar_Get(i32 noundef %65) #8, !dbg !2097
    #dbg_value(ptr %66, !2005, !DIExpression(), !2098)
  call void @BtlChar_SetHeldFlag(ptr noundef %66, i32 noundef 170) #8, !dbg !2099
  br label %123, !dbg !2100

67:                                               ; preds = %7
  %68 = load i32, ptr %1, align 4, !dbg !2101
  %69 = call i32 @BtlChar_GetCount() #8, !dbg !2102
  %70 = icmp ult i32 %68, %69, !dbg !2103
  br i1 %70, label %71, label %123, !dbg !2104

71:                                               ; preds = %67
  %72 = load i32, ptr %2, align 4, !dbg !2105
  %73 = call i32 @BtlChar_GetCount() #8, !dbg !2106
  %74 = icmp ult i32 %72, %73, !dbg !2107
  br i1 %74, label %75, label %123, !dbg !2108

75:                                               ; preds = %71
  %76 = load i32, ptr %1, align 4, !dbg !2109
  %77 = call ptr @BtlChar_Get(i32 noundef %76) #8, !dbg !2110
  %78 = call ptr @BtlChar_GetPos(ptr noundef %77) #8, !dbg !2111
  %79 = addrspacecast ptr %78 to ptr addrspace(271), !dbg !2112
    #dbg_value(ptr addrspace(271) %79, !2007, !DIExpression(), !2113)
  %80 = load i32, ptr %2, align 4, !dbg !2114
  %81 = call ptr @BtlChar_Get(i32 noundef %80) #8, !dbg !2115
  %82 = call ptr @BtlChar_GetPos(ptr noundef %81) #8, !dbg !2116
  %83 = addrspacecast ptr %82 to ptr addrspace(271), !dbg !2117
    #dbg_value(ptr addrspace(271) %83, !2010, !DIExpression(), !2113)
  %84 = load float, ptr addrspace(271) %79, align 4, !dbg !2118
  %85 = load float, ptr addrspace(271) %83, align 4, !dbg !2119
  %86 = fsub float %84, %85, !dbg !2120
    #dbg_value(float %86, !2011, !DIExpression(), !2113)
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 4, !dbg !2121
  %88 = load float, ptr addrspace(271) %87, align 4, !dbg !2121
  %89 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 4, !dbg !2122
  %90 = load float, ptr addrspace(271) %89, align 4, !dbg !2122
  %91 = fsub float %88, %90, !dbg !2123
    #dbg_value(float %91, !2012, !DIExpression(), !2113)
  %92 = getelementptr inbounds nuw i8, ptr addrspace(271) %79, i32 8, !dbg !2124
  %93 = load float, ptr addrspace(271) %92, align 4, !dbg !2124
  %94 = getelementptr inbounds nuw i8, ptr addrspace(271) %83, i32 8, !dbg !2125
  %95 = load float, ptr addrspace(271) %94, align 4, !dbg !2125
  %96 = fsub float %93, %95, !dbg !2126
    #dbg_value(float %96, !2013, !DIExpression(), !2113)
  %97 = fmul float %86, %86, !dbg !2127
  %98 = fmul float %91, %91, !dbg !2128
  %99 = fadd float %97, %98, !dbg !2129
  %100 = fmul float %96, %96, !dbg !2130
  %101 = fadd float %99, %100, !dbg !2131
  %102 = fcmp olt float %101, 9.000000e+02, !dbg !2132
  br i1 %102, label %103, label %123, !dbg !2133

103:                                              ; preds = %75
  %104 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !2134
  %105 = getelementptr inbounds nuw i8, ptr addrspace(271) %104, i32 64, !dbg !2136
  %106 = load i32, ptr addrspace(271) %105, align 4, !dbg !2136
  %107 = icmp eq i32 %106, 0, !dbg !2137
  %108 = load i32, ptr @sPortClashPending, align 4, !dbg !2138
  %109 = icmp slt i32 %108, 1, !dbg !2138
  %110 = select i1 %107, i1 %109, i1 false, !dbg !2139
  br i1 %110, label %111, label %123, !dbg !2140

111:                                              ; preds = %103
  %112 = load i32, ptr %1, align 4, !dbg !2141
  %113 = load i32, ptr %2, align 4, !dbg !2142
  %114 = call i32 @Port_ClashPair(i32 noundef %112, i32 noundef %113) #9, !dbg !2143
  %115 = icmp eq i32 %114, 0, !dbg !2144
  br i1 %115, label %123, label %116, !dbg !2145

116:                                              ; preds = %111
  %117 = icmp eq i32 %8, 2, !dbg !2146
  %118 = select i1 %117, i32 98, i32 97, !dbg !2147
    #dbg_value(i32 %118, !2014, !DIExpression(), !2148)
  %119 = load i32, ptr %1, align 4, !dbg !2149
  %120 = call ptr @BtlChar_Get(i32 noundef %119) #8, !dbg !2150
    #dbg_value(ptr %120, !2018, !DIExpression(), !2148)
  call void @BtlChar_SetFlag(ptr noundef %120, i32 noundef %118) #8, !dbg !2151
    #dbg_value(i32 %118, !2019, !DIExpression(), !2152)
  %121 = load i32, ptr %2, align 4, !dbg !2153
  %122 = call ptr @BtlChar_Get(i32 noundef %121) #8, !dbg !2154
    #dbg_value(ptr %122, !2021, !DIExpression(), !2152)
  call void @BtlChar_SetFlag(ptr noundef %122, i32 noundef %118) #8, !dbg !2155
  call void @Port_ForceClashDone() #8, !dbg !2156
  br label %123, !dbg !2157

123:                                              ; preds = %75, %103, %111, %116, %7, %67, %71, %9, %13, %17, %23, %29, %35, %41, %45, %49, %57, %62
  %124 = call i32 @BtlChar_GetCount() #8, !dbg !2158
    #dbg_value(i32 %124, !2161, !DIExpression(), !2165)
  %125 = load i32, ptr @sPortClashPending, align 4, !dbg !2166
  %126 = icmp sgt i32 %125, 0, !dbg !2168
  br i1 %126, label %127, label %130, !dbg !2169

127:                                              ; preds = %123
  %128 = add nsw i32 %125, -1, !dbg !2170
  store i32 %128, ptr @sPortClashPending, align 4, !dbg !2172
  %129 = icmp slt i32 %124, 3, !dbg !2173
  br i1 %129, label %132, label %133, !dbg !2175

130:                                              ; preds = %123
  %131 = icmp slt i32 %124, 3, !dbg !2176
  br i1 %131, label %132, label %167, !dbg !2177

132:                                              ; preds = %130, %127
  store i32 0, ptr @gPortClash, align 4, !dbg !2178
  store i32 1, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !2180
  store i32 0, ptr @sPortClashPending, align 4, !dbg !2181
  br label %210, !dbg !2182

133:                                              ; preds = %127
  %134 = icmp eq i32 %125, 1, !dbg !2183
  br i1 %134, label %167, label %135, !dbg !2185

135:                                              ; preds = %133
  %136 = load i32, ptr @gPortClash, align 4, !dbg !2186
    #dbg_value(i32 %136, !2187, !DIExpression(), !2191)
  %137 = call ptr @BtlChar_Get(i32 noundef %136) #8, !dbg !2193
  %138 = call i32 @BtlAct_GetCurrent(ptr noundef %137) #8, !dbg !2194
    #dbg_value(i32 %138, !2190, !DIExpression(), !2191)
  %139 = call i32 @BtlCharApi_IsInClashA(i32 noundef %136) #8, !dbg !2195
  %140 = icmp eq i32 %139, 0, !dbg !2197
  %141 = add i32 %138, -252, !dbg !2198
  %142 = icmp ult i32 %141, -2, !dbg !2198
  %143 = select i1 %140, i1 %142, i1 false, !dbg !2198
  br i1 %143, label %167, label %144, !dbg !2199

144:                                              ; preds = %135
  %145 = load i32, ptr @gPortClash, align 4, !dbg !2200
    #dbg_value(i32 %145, !2187, !DIExpression(), !2201)
  %146 = call ptr @BtlChar_Get(i32 noundef %145) #8, !dbg !2203
  %147 = call i32 @BtlAct_GetCurrent(ptr noundef %146) #8, !dbg !2204
    #dbg_value(i32 %147, !2190, !DIExpression(), !2201)
  %148 = call i32 @BtlCharApi_IsInClashA(i32 noundef %145) #8, !dbg !2205
  %149 = icmp eq i32 %148, 0, !dbg !2206
  %150 = icmp eq i32 %147, 250, !dbg !2207
  %151 = icmp eq i32 %147, 251, !dbg !2207
  %152 = select i1 %151, i32 9, i32 0, !dbg !2207
  %153 = select i1 %150, i32 6, i32 %152, !dbg !2207
  %154 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !2208
    #dbg_value(i32 %154, !2187, !DIExpression(), !2209)
  %155 = call ptr @BtlChar_Get(i32 noundef %154) #8, !dbg !2211
  %156 = call i32 @BtlAct_GetCurrent(ptr noundef %155) #8, !dbg !2212
    #dbg_value(i32 %156, !2190, !DIExpression(), !2209)
  %157 = call i32 @BtlCharApi_IsInClashA(i32 noundef %154) #8, !dbg !2213
  %158 = icmp eq i32 %157, 0, !dbg !2214
  %159 = icmp eq i32 %156, 250, !dbg !2215
  %160 = icmp eq i32 %156, 251, !dbg !2215
  %161 = select i1 %160, i32 9, i32 0, !dbg !2215
  %162 = select i1 %159, i32 6, i32 %161, !dbg !2215
  %163 = icmp ne i32 %162, %153, !dbg !2216
  %164 = xor i1 %158, true, !dbg !2216
  %165 = select i1 %164, i1 true, i1 %163, !dbg !2216
  %166 = select i1 %149, i1 %165, i1 %158, !dbg !2216
    #dbg_value(i32 0, !2162, !DIExpression(), !2165)
  br i1 %166, label %167, label %210, !dbg !2217

167:                                              ; preds = %144, %135, %133, %130
  br label %170, !dbg !2218

168:                                              ; preds = %207, %170
    #dbg_value(i32 %172, !2162, !DIExpression(), !2165)
  %169 = icmp eq i32 %172, %124, !dbg !2221
  br i1 %169, label %210, label %170, !dbg !2222

170:                                              ; preds = %167, %168
  %171 = phi i32 [ %172, %168 ], [ 0, %167 ]
    #dbg_value(i32 %171, !2162, !DIExpression(), !2165)
  %172 = add nuw nsw i32 %171, 1, !dbg !2223
    #dbg_value(i32 %172, !2163, !DIExpression(), !2165)
  %173 = icmp slt i32 %172, %124, !dbg !2224
  br i1 %173, label %174, label %168, !dbg !2218

174:                                              ; preds = %170, %207
  %175 = phi i32 [ %208, %207 ], [ %172, %170 ]
    #dbg_value(i32 %175, !2163, !DIExpression(), !2165)
    #dbg_value(i32 %171, !2187, !DIExpression(), !2226)
  %176 = call ptr @BtlChar_Get(i32 noundef %171) #8, !dbg !2230
  %177 = call i32 @BtlAct_GetCurrent(ptr noundef %176) #8, !dbg !2231
    #dbg_value(i32 %177, !2190, !DIExpression(), !2226)
  %178 = call i32 @BtlCharApi_IsInClashA(i32 noundef %171) #8, !dbg !2232
  %179 = icmp eq i32 %178, 0, !dbg !2233
  %180 = add i32 %177, -252, !dbg !2234
  %181 = icmp ult i32 %180, -2, !dbg !2234
  %182 = select i1 %179, i1 %181, i1 false, !dbg !2234
  br i1 %182, label %207, label %183, !dbg !2235

183:                                              ; preds = %174
    #dbg_value(i32 %171, !2187, !DIExpression(), !2236)
  %184 = call ptr @BtlChar_Get(i32 noundef %171) #8, !dbg !2238
  %185 = call i32 @BtlAct_GetCurrent(ptr noundef %184) #8, !dbg !2239
    #dbg_value(i32 %185, !2190, !DIExpression(), !2236)
  %186 = call i32 @BtlCharApi_IsInClashA(i32 noundef %171) #8, !dbg !2240
  %187 = icmp eq i32 %186, 0, !dbg !2241
  %188 = icmp eq i32 %185, 250, !dbg !2242
  %189 = icmp eq i32 %185, 251, !dbg !2242
  %190 = select i1 %189, i32 9, i32 0, !dbg !2242
  %191 = select i1 %188, i32 6, i32 %190, !dbg !2242
  %192 = select i1 %187, i32 %191, i32 1, !dbg !2242
    #dbg_value(i32 %175, !2187, !DIExpression(), !2243)
  %193 = call ptr @BtlChar_Get(i32 noundef %175) #8, !dbg !2245
  %194 = call i32 @BtlAct_GetCurrent(ptr noundef %193) #8, !dbg !2246
    #dbg_value(i32 %194, !2190, !DIExpression(), !2243)
  %195 = call i32 @BtlCharApi_IsInClashA(i32 noundef %175) #8, !dbg !2247
  %196 = icmp eq i32 %195, 0, !dbg !2248
  %197 = icmp eq i32 %194, 250, !dbg !2249
  %198 = icmp eq i32 %194, 251, !dbg !2249
  %199 = select i1 %198, i32 9, i32 0, !dbg !2249
  %200 = select i1 %197, i32 6, i32 %199, !dbg !2249
  %201 = select i1 %196, i32 %200, i32 1, !dbg !2249
  %202 = icmp eq i32 %192, %201, !dbg !2250
  br i1 %202, label %203, label %207, !dbg !2251

203:                                              ; preds = %183
  %204 = call i32 @Port_IsEnemy(i32 noundef %171, i32 noundef %175) #8, !dbg !2252
  %205 = icmp eq i32 %204, 0, !dbg !2253
  br i1 %205, label %207, label %206, !dbg !2254

206:                                              ; preds = %203
  store i32 %171, ptr @gPortClash, align 4, !dbg !2255
  store i32 %175, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !2257
  call void @Port_TargetHit(i32 noundef %171, i32 noundef %175) #8, !dbg !2258
  br label %210, !dbg !2259

207:                                              ; preds = %203, %183, %174
  %208 = add nuw i32 %175, 1, !dbg !2260
    #dbg_value(i32 %208, !2163, !DIExpression(), !2165)
  %209 = icmp eq i32 %208, %124, !dbg !2261
  br i1 %209, label %168, label %174, !dbg !2262, !llvm.loop !2263

210:                                              ; preds = %168, %206, %144, %132
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #10, !dbg !2266
  call void @llvm.lifetime.end.p0(ptr nonnull %1) #10, !dbg !2266
  %211 = load i32, ptr addrspace(271) %4, align 4, !dbg !2267
  %212 = icmp eq i32 %211, 0, !dbg !2269
  br i1 %212, label %213, label %246, !dbg !2270

213:                                              ; preds = %210
  %214 = load i32, ptr @gPortClash, align 4, !dbg !2271
  %215 = call i32 @BtlCharApi_IsInClashA(i32 noundef %214) #8, !dbg !2275
  %216 = icmp eq i32 %215, 0, !dbg !2276
  br i1 %216, label %222, label %217, !dbg !2277

217:                                              ; preds = %213
  %218 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !2278
  %219 = call i32 @BtlCharApi_IsInClashA(i32 noundef %218) #8, !dbg !2279
  %220 = icmp eq i32 %219, 0, !dbg !2280
  br i1 %220, label %222, label %221, !dbg !2281

221:                                              ; preds = %217
  store i32 1, ptr addrspace(271) %4, align 4, !dbg !2282
  br label %222, !dbg !2284

222:                                              ; preds = %217, %213, %221
  %223 = load i32, ptr @gPortClash, align 4, !dbg !2285
  %224 = call ptr @BtlChar_Get(i32 noundef %223) #8, !dbg !2288
  %225 = call i32 @BtlAct_GetCurrent(ptr noundef %224) #8, !dbg !2289
    #dbg_value(i32 %225, !384, !DIExpression(), !2290)
  %226 = icmp eq i32 %225, 250, !dbg !2291
  br i1 %226, label %227, label %233, !dbg !2292

227:                                              ; preds = %222
  %228 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !2293
  %229 = call ptr @BtlChar_Get(i32 noundef %228) #8, !dbg !2294
  %230 = call i32 @BtlAct_GetCurrent(ptr noundef %229) #8, !dbg !2295
  %231 = icmp eq i32 %230, 250, !dbg !2296
  br i1 %231, label %232, label %233, !dbg !2297

232:                                              ; preds = %227
  store i32 6, ptr addrspace(271) %4, align 4, !dbg !2298
  br label %233, !dbg !2300

233:                                              ; preds = %222, %232, %227
  %234 = load i32, ptr @gPortClash, align 4, !dbg !2301
  %235 = call ptr @BtlChar_Get(i32 noundef %234) #8, !dbg !2304
  %236 = call i32 @BtlAct_GetCurrent(ptr noundef %235) #8, !dbg !2305
    #dbg_value(i32 %236, !419, !DIExpression(), !2306)
  %237 = icmp eq i32 %236, 251, !dbg !2307
  br i1 %237, label %238, label %244, !dbg !2308

238:                                              ; preds = %233
  %239 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !2309
  %240 = call ptr @BtlChar_Get(i32 noundef %239) #8, !dbg !2310
  %241 = call i32 @BtlAct_GetCurrent(ptr noundef %240) #8, !dbg !2311
  %242 = icmp eq i32 %241, 251, !dbg !2312
  br i1 %242, label %243, label %244, !dbg !2313

243:                                              ; preds = %238
  store i32 9, ptr addrspace(271) %4, align 4, !dbg !2314
  br label %305, !dbg !2316

244:                                              ; preds = %233, %238
  %245 = load i32, ptr addrspace(271) %4, align 4, !dbg !2317
  br label %246, !dbg !2317

246:                                              ; preds = %0, %244, %210
  %247 = phi i32 [ %245, %244 ], [ %211, %210 ], [ %5, %0 ], !dbg !2317
  switch i32 %247, label %310 [
    i32 0, label %248
    i32 1, label %282
    i32 2, label %282
    i32 3, label %282
    i32 4, label %282
    i32 5, label %282
    i32 6, label %303
    i32 7, label %303
    i32 8, label %303
    i32 9, label %305
    i32 10, label %305
    i32 11, label %305
  ], !dbg !2318

248:                                              ; preds = %246
    #dbg_value(i32 0, !2022, !DIExpression(), !2319)
  %249 = call i32 @BtlChar_GetCount() #8, !dbg !2320
  %250 = icmp sgt i32 %249, 0, !dbg !2322
  br i1 %250, label %254, label %251, !dbg !2323

251:                                              ; preds = %260, %248
    #dbg_value(i32 0, !2022, !DIExpression(), !2319)
  %252 = call i32 @BtlChar_GetCount() #8, !dbg !2324
  %253 = icmp sgt i32 %252, 0, !dbg !2326
  br i1 %253, label %264, label %310, !dbg !2327

254:                                              ; preds = %248, %260
  %255 = phi i32 [ %261, %260 ], [ 0, %248 ]
    #dbg_value(i32 %255, !2022, !DIExpression(), !2319)
    #dbg_value(i32 %255, !367, !DIExpression(), !2328)
  %256 = call i32 @BtlCharApi_IsInClashA(i32 noundef %255) #8, !dbg !2331
  %257 = icmp eq i32 %256, 0, !dbg !2332
  br i1 %257, label %260, label %258, !dbg !2333

258:                                              ; preds = %254
  %259 = call ptr @BtlChar_Get(i32 noundef %255) #8, !dbg !2334
    #dbg_value(ptr %259, !368, !DIExpression(), !2335)
  call void @BtlChar_SetHeldFlag(ptr noundef %259, i32 noundef 195) #8, !dbg !2336
  br label %260, !dbg !2337

260:                                              ; preds = %254, %258
  %261 = add nuw nsw i32 %255, 1, !dbg !2338
    #dbg_value(i32 %261, !2022, !DIExpression(), !2319)
  %262 = call i32 @BtlChar_GetCount() #8, !dbg !2320
  %263 = icmp slt i32 %261, %262, !dbg !2339
  br i1 %263, label %254, label %251, !dbg !2340, !llvm.loop !2341

264:                                              ; preds = %251, %278
  %265 = phi i32 [ %279, %278 ], [ 0, %251 ]
    #dbg_value(i32 %265, !2022, !DIExpression(), !2319)
    #dbg_value(i32 %265, !404, !DIExpression(), !2344)
  %266 = call ptr @BtlChar_Get(i32 noundef %265) #8, !dbg !2347
    #dbg_value(ptr addrspace(271) poison, !405, !DIExpression(), !2344)
  %267 = call i32 @BtlAct_GetCurrent(ptr noundef %266) #8, !dbg !2348
  %268 = icmp eq i32 %267, 250, !dbg !2349
  br i1 %268, label %269, label %270, !dbg !2350

269:                                              ; preds = %264
  call void @BtlChar_SetFlag(ptr noundef %266, i32 noundef 191) #8, !dbg !2351
  br label %270, !dbg !2352

270:                                              ; preds = %264, %269
  %271 = call i32 @BtlChar_GetCount() #8, !dbg !2353
  %272 = icmp sgt i32 %271, 2, !dbg !2355
  br i1 %272, label %273, label %278, !dbg !2356

273:                                              ; preds = %270
    #dbg_value(i32 %265, !453, !DIExpression(), !2357)
  %274 = call ptr @BtlChar_Get(i32 noundef %265) #8, !dbg !2360
    #dbg_value(ptr addrspace(271) poison, !454, !DIExpression(), !2357)
  %275 = call i32 @BtlAct_GetCurrent(ptr noundef %274) #8, !dbg !2361
  %276 = icmp eq i32 %275, 252, !dbg !2362
  br i1 %276, label %277, label %278, !dbg !2363

277:                                              ; preds = %273
  call void @BtlChar_SetFlag(ptr noundef %274, i32 noundef 198) #8, !dbg !2364
  br label %278, !dbg !2365

278:                                              ; preds = %277, %273, %270
  %279 = add nuw nsw i32 %265, 1, !dbg !2366
    #dbg_value(i32 %279, !2022, !DIExpression(), !2319)
  %280 = call i32 @BtlChar_GetCount() #8, !dbg !2324
  %281 = icmp slt i32 %279, %280, !dbg !2367
  br i1 %281, label %264, label %310, !dbg !2368, !llvm.loop !2369

282:                                              ; preds = %246, %246, %246, %246, %246
  %283 = call i32 @BtlClash_UpdateA(i32 noundef %247) #9, !dbg !2372
  store i32 %283, ptr addrspace(271) %4, align 4, !dbg !2373
  %284 = load i32, ptr @gPortClash, align 4, !dbg !2374
  %285 = call i32 @BtlCharApi_IsInClashA(i32 noundef %284) #8, !dbg !2377
  %286 = icmp eq i32 %285, 0, !dbg !2378
  br i1 %286, label %291, label %287, !dbg !2379

287:                                              ; preds = %282
  %288 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !2380
  %289 = call i32 @BtlCharApi_IsInClashA(i32 noundef %288) #8, !dbg !2381
  %290 = icmp eq i32 %289, 0, !dbg !2382
  br i1 %290, label %291, label %310, !dbg !2383

291:                                              ; preds = %282, %287
  %292 = load i32, ptr @gPortClash, align 4, !dbg !2384
    #dbg_value(i32 %292, !367, !DIExpression(), !2386)
  %293 = call i32 @BtlCharApi_IsInClashA(i32 noundef %292) #8, !dbg !2388
  %294 = icmp eq i32 %293, 0, !dbg !2389
  br i1 %294, label %297, label %295, !dbg !2390

295:                                              ; preds = %291
  %296 = call ptr @BtlChar_Get(i32 noundef %292) #8, !dbg !2391
    #dbg_value(ptr %296, !368, !DIExpression(), !2392)
  call void @BtlChar_SetHeldFlag(ptr noundef %296, i32 noundef 195) #8, !dbg !2393
  br label %297, !dbg !2394

297:                                              ; preds = %291, %295
  %298 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !2395
    #dbg_value(i32 %298, !367, !DIExpression(), !2396)
  %299 = call i32 @BtlCharApi_IsInClashA(i32 noundef %298) #8, !dbg !2398
  %300 = icmp eq i32 %299, 0, !dbg !2399
  br i1 %300, label %308, label %301, !dbg !2400

301:                                              ; preds = %297
  %302 = call ptr @BtlChar_Get(i32 noundef %298) #8, !dbg !2401
    #dbg_value(ptr %302, !368, !DIExpression(), !2402)
  call void @BtlChar_SetHeldFlag(ptr noundef %302, i32 noundef 195) #8, !dbg !2403
  br label %308, !dbg !2404

303:                                              ; preds = %246, %246, %246
  %304 = call i32 @BtlClash_UpdateB(i32 noundef %247) #9, !dbg !2405
  br label %308, !dbg !2406

305:                                              ; preds = %243, %246, %246, %246
  %306 = phi i32 [ 9, %243 ], [ %247, %246 ], [ %247, %246 ], [ %247, %246 ]
  %307 = call i32 @BtlClash_UpdateC(i32 noundef %306) #9, !dbg !2407
  br label %308, !dbg !2408

308:                                              ; preds = %301, %297, %303, %305
  %309 = phi i32 [ %304, %303 ], [ %307, %305 ], [ 0, %297 ], [ 0, %301 ]
  store i32 %309, ptr addrspace(271) %4, align 4, !dbg !2409
  br label %310, !dbg !2410

310:                                              ; preds = %278, %308, %251, %287, %246
  %311 = load i32, ptr @sPortBeamAudioSlot, align 4, !dbg !2410
  %312 = icmp sgt i32 %311, -1, !dbg !2412
  br i1 %312, label %313, label %318, !dbg !2413

313:                                              ; preds = %310
  %314 = load i32, ptr addrspace(271) %4, align 4, !dbg !2414
  %315 = add i32 %314, -5, !dbg !2415
  %316 = icmp ult i32 %315, -4, !dbg !2415
  br i1 %316, label %317, label %318, !dbg !2415

317:                                              ; preds = %313
  call void @Port_StreamBeamLoop(i32 noundef %311, i32 noundef 0) #8, !dbg !2416
  store i32 -1, ptr @sPortBeamAudioSlot, align 4, !dbg !2418
  br label %318, !dbg !2419

318:                                              ; preds = %313, %317, %310
  %319 = call i32 @BtlChar_GetCount() #8, !dbg !2420
  %320 = icmp sgt i32 %319, 2, !dbg !2421
  br i1 %320, label %321, label %353, !dbg !2422

321:                                              ; preds = %318
  %322 = load i32, ptr addrspace(271) %4, align 4, !dbg !2423
  %323 = icmp eq i32 %322, 0, !dbg !2424
  br i1 %323, label %353, label %324, !dbg !2425

324:                                              ; preds = %321
    #dbg_value(i32 0, !2025, !DIExpression(), !2426)
  %325 = call i32 @BtlChar_GetCount() #8, !dbg !2427
  %326 = icmp sgt i32 %325, 0, !dbg !2429
  br i1 %326, label %327, label %353, !dbg !2430

327:                                              ; preds = %324, %349
  %328 = phi i32 [ %350, %349 ], [ 0, %324 ]
    #dbg_value(i32 %328, !2025, !DIExpression(), !2426)
  %329 = load i32, ptr @gPortClash, align 4, !dbg !2431
  %330 = icmp eq i32 %328, %329, !dbg !2434
  %331 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4
  %332 = icmp eq i32 %328, %331
  %333 = select i1 %330, i1 true, i1 %332, !dbg !2435
  br i1 %333, label %349, label %334, !dbg !2435

334:                                              ; preds = %327
    #dbg_value(i32 %328, !367, !DIExpression(), !2436)
  %335 = call i32 @BtlCharApi_IsInClashA(i32 noundef %328) #8, !dbg !2439
  %336 = icmp eq i32 %335, 0, !dbg !2440
  br i1 %336, label %339, label %337, !dbg !2441

337:                                              ; preds = %334
  %338 = call ptr @BtlChar_Get(i32 noundef %328) #8, !dbg !2442
    #dbg_value(ptr %338, !368, !DIExpression(), !2443)
  call void @BtlChar_SetHeldFlag(ptr noundef %338, i32 noundef 195) #8, !dbg !2444
  br label %339, !dbg !2445

339:                                              ; preds = %334, %337
    #dbg_value(i32 %328, !404, !DIExpression(), !2446)
  %340 = call ptr @BtlChar_Get(i32 noundef %328) #8, !dbg !2448
    #dbg_value(ptr addrspace(271) poison, !405, !DIExpression(), !2446)
  %341 = call i32 @BtlAct_GetCurrent(ptr noundef %340) #8, !dbg !2449
  %342 = icmp eq i32 %341, 250, !dbg !2450
  br i1 %342, label %343, label %344, !dbg !2451

343:                                              ; preds = %339
  call void @BtlChar_SetFlag(ptr noundef %340, i32 noundef 191) #8, !dbg !2452
  br label %344, !dbg !2453

344:                                              ; preds = %339, %343
    #dbg_value(i32 %328, !453, !DIExpression(), !2454)
  %345 = call ptr @BtlChar_Get(i32 noundef %328) #8, !dbg !2456
    #dbg_value(ptr addrspace(271) poison, !454, !DIExpression(), !2454)
  %346 = call i32 @BtlAct_GetCurrent(ptr noundef %345) #8, !dbg !2457
  %347 = icmp eq i32 %346, 252, !dbg !2458
  br i1 %347, label %348, label %349, !dbg !2459

348:                                              ; preds = %344
  call void @BtlChar_SetFlag(ptr noundef %345, i32 noundef 198) #8, !dbg !2460
  br label %349, !dbg !2461

349:                                              ; preds = %348, %344, %327
  %350 = add nuw nsw i32 %328, 1, !dbg !2462
    #dbg_value(i32 %350, !2025, !DIExpression(), !2426)
  %351 = call i32 @BtlChar_GetCount() #8, !dbg !2427
  %352 = icmp slt i32 %350, %351, !dbg !2463
  br i1 %352, label %327, label %353, !dbg !2464, !llvm.loop !2465

353:                                              ; preds = %349, %324, %321, %318
  %354 = load i32, ptr addrspace(271) %4, align 4, !dbg !2033
  %355 = icmp eq i32 %354, 0, !dbg !2033
  br i1 %6, label %356, label %362, !dbg !2468

356:                                              ; preds = %353
  br i1 %355, label %372, label %357, !dbg !2470

357:                                              ; preds = %356
  %358 = icmp slt i32 %354, 6, !dbg !2471
  %359 = icmp slt i32 %354, 9, !dbg !2473
  %360 = select i1 %359, ptr @.str.4, ptr @.str.5, !dbg !2473
  %361 = select i1 %358, ptr @.str.3, ptr %360, !dbg !2473
  br label %368, !dbg !2474

362:                                              ; preds = %353
  br i1 %355, label %363, label %372, !dbg !2475

363:                                              ; preds = %362
  %364 = icmp slt i32 %5, 6, !dbg !2477
  %365 = icmp slt i32 %5, 9, !dbg !2479
  %366 = select i1 %365, ptr @.str.7, ptr @.str.8, !dbg !2479
  %367 = select i1 %364, ptr @.str.6, ptr %366, !dbg !2479
  br label %368, !dbg !2480

368:                                              ; preds = %363, %357
  %369 = phi ptr [ %361, %357 ], [ %367, %363 ]
  %370 = load i32, ptr @gPortClash, align 4, !dbg !2033
  %371 = load i32, ptr getelementptr inbounds nuw (i8, ptr @gPortClash, i64 4), align 4, !dbg !2033
  call void @Port_ClashPairLog(ptr noundef nonnull %369, i32 noundef %370, i32 noundef %371, i32 noundef 0, i32 noundef 0, i32 noundef -1) #8, !dbg !2033
  br label %372, !dbg !2481

372:                                              ; preds = %368, %356, %362
  ret void, !dbg !2481
}

; Function Attrs: noimplicitfloat
declare !dbg !2482 dso_local i32 @Port_ForceClash(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2486 dso_local i32 @BtlAct_IsTechniqueId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2487 dso_local void @Port_ForceClashDone() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2488 dso_local i32 @Port_Setting(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2491 dso_local i32 @Port_AssistScore(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2492 dso_local void @Port_StreamBeamLoop(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #7

; Function Attrs: nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.sadd.sat.i32(i32, i32) #7

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(write, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nocallback nocreateundeforpoison nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #10 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!80, !81, !82, !83, !84, !85, !86}
!llvm.ident = !{!87}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "gPortClash", scope: !2, file: !13, line: 82, type: !78, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C89, file: !3, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !10, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/src/src/battle/btl_char_flag_clash.c", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!4 = !{!5, !8, !9}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !6, line: 18, baseType: !7)
!6 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!7 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!8 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!9 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!10 = !{!0, !11, !18, !23, !28, !33, !38, !40, !42, !47, !49, !52, !62, !67, !69, !74, !76}
!11 = !DIGlobalVariableExpression(var: !12, expr: !DIExpression())
!12 = distinct !DIGlobalVariable(scope: null, file: !13, line: 558, type: !14, isLocal: true, isDefinition: true)
!13 = !DIFile(filename: "/src/src/battle/btl_char_flag_clash.c", directory: "")
!14 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 136, elements: !16)
!15 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!16 = !{!17}
!17 = !DISubrange(count: 17)
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !13, line: 634, type: !20, isLocal: true, isDefinition: true)
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 112, elements: !21)
!21 = !{!22}
!22 = !DISubrange(count: 14)
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(scope: null, file: !13, line: 701, type: !25, isLocal: true, isDefinition: true)
!25 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 120, elements: !26)
!26 = !{!27}
!27 = !DISubrange(count: 15)
!28 = !DIGlobalVariableExpression(var: !29, expr: !DIExpression())
!29 = distinct !DIGlobalVariable(scope: null, file: !13, line: 865, type: !30, isLocal: true, isDefinition: true)
!30 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 128, elements: !31)
!31 = !{!32}
!32 = !DISubrange(count: 16)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !13, line: 865, type: !35, isLocal: true, isDefinition: true)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 96, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 12)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(scope: null, file: !13, line: 865, type: !20, isLocal: true, isDefinition: true)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !13, line: 869, type: !20, isLocal: true, isDefinition: true)
!42 = !DIGlobalVariableExpression(var: !43, expr: !DIExpression())
!43 = distinct !DIGlobalVariable(scope: null, file: !13, line: 869, type: !44, isLocal: true, isDefinition: true)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 88, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 11)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !13, line: 869, type: !35, isLocal: true, isDefinition: true)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(name: "sPortClashPending", scope: !2, file: !13, line: 83, type: !51, isLocal: true, isDefinition: true)
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !6, line: 17, baseType: !9)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "sCpuClashPace", scope: !2, file: !13, line: 386, type: !54, isLocal: true, isDefinition: true)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 2048, elements: !60)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "ModClashPace", file: !56, line: 5, baseType: !57)
!56 = !DIFile(filename: "port/include/mod_clash_pace.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !56, line: 5, size: 64, elements: !58)
!58 = !{!59}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !57, file: !56, line: 5, baseType: !8, size: 64)
!60 = !{!32, !61}
!61 = !DISubrange(count: 2)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !13, line: 396, type: !64, isLocal: true, isDefinition: true)
!64 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 256, elements: !65)
!65 = !{!66}
!66 = !DISubrange(count: 32)
!67 = !DIGlobalVariableExpression(var: !68, expr: !DIExpression())
!68 = distinct !DIGlobalVariable(scope: null, file: !13, line: 396, type: !64, isLocal: true, isDefinition: true)
!69 = !DIGlobalVariableExpression(var: !70, expr: !DIExpression())
!70 = distinct !DIGlobalVariable(scope: null, file: !13, line: 393, type: !71, isLocal: true, isDefinition: true)
!71 = !DICompositeType(tag: DW_TAG_array_type, baseType: !15, size: 168, elements: !72)
!72 = !{!73}
!73 = !DISubrange(count: 21)
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(scope: null, file: !13, line: 393, type: !71, isLocal: true, isDefinition: true)
!76 = !DIGlobalVariableExpression(var: !77, expr: !DIExpression())
!77 = distinct !DIGlobalVariable(name: "sPortBeamAudioSlot", scope: !2, file: !13, line: 370, type: !51, isLocal: true, isDefinition: true)
!78 = !DICompositeType(tag: DW_TAG_array_type, baseType: !51, size: 64, elements: !79)
!79 = !{!61}
!80 = !{i32 7, !"Dwarf Version", i32 4}
!81 = !{i32 2, !"Debug Info Version", i32 3}
!82 = !{i32 1, !"wchar_size", i32 2}
!83 = !{i32 8, !"PIC Level", i32 2}
!84 = !{i32 7, !"uwtable", i32 2}
!85 = !{i32 1, !"MaxTLSAlign", i32 65536}
!86 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!87 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!88 = distinct !DISubprogram(name: "Port_StoryForceClash", scope: !13, file: !13, line: 91, type: !89, scopeLine: 91, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !91, keyInstructions: true)
!89 = !DISubroutineType(types: !90)
!90 = !{!51, !51, !51}
!91 = !{!92, !93, !94, !105, !106, !108, !109, !110, !193}
!92 = !DILocalVariable(name: "a", arg: 1, scope: !88, file: !13, line: 91, type: !51)
!93 = !DILocalVariable(name: "b", arg: 2, scope: !88, file: !13, line: 91, type: !51)
!94 = !DILocalVariable(name: "pa", scope: !88, file: !13, line: 92, type: !95)
!95 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 32)
!96 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !97, line: 13, baseType: !98)
!97 = !DIFile(filename: "include/sys/math3d.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!98 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !97, line: 8, size: 128, elements: !99)
!99 = !{!100, !102, !103, !104}
!100 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !98, file: !97, line: 9, baseType: !101, size: 32)
!101 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!102 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !98, file: !97, line: 10, baseType: !101, size: 32, offset: 32)
!103 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !98, file: !97, line: 11, baseType: !101, size: 32, offset: 64)
!104 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !98, file: !97, line: 12, baseType: !101, size: 32, offset: 96)
!105 = !DILocalVariable(name: "pb", scope: !88, file: !13, line: 92, type: !95)
!106 = !DILocalVariable(name: "dx", scope: !88, file: !13, line: 93, type: !107)
!107 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !6, line: 21, baseType: !101)
!108 = !DILocalVariable(name: "dy", scope: !88, file: !13, line: 93, type: !107)
!109 = !DILocalVariable(name: "dz", scope: !88, file: !13, line: 93, type: !107)
!110 = !DILocalVariable(name: "__r2l1", scope: !111, file: !13, line: 103, type: !112)
!111 = distinct !DILexicalBlock(scope: !88, file: !13, line: 103, column: 6)
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!113 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagChr", file: !114, line: 160, baseType: !115)
!114 = !DIFile(filename: "include/battle/btl_char_flag.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!115 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagChr", file: !114, line: 129, size: 45056, elements: !116)
!116 = !{!117, !118, !119, !120, !121, !127, !128, !130, !131, !132, !136, !137, !141, !142, !143, !147, !148, !152, !153, !157, !158, !162, !163, !164, !165, !169, !173, !184, !188, !189}
!117 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !115, file: !114, line: 130, baseType: !51, size: 32)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !115, file: !114, line: 131, baseType: !51, size: 32, offset: 32)
!119 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !115, file: !114, line: 132, baseType: !51, size: 32, offset: 64)
!120 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !115, file: !114, line: 133, baseType: !51, size: 32, offset: 96)
!121 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !115, file: !114, line: 134, baseType: !122, size: 18944, offset: 128)
!122 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 18944, elements: !125)
!123 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !6, line: 14, baseType: !124)
!124 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!125 = !{!126}
!126 = !DISubrange(count: 2368)
!127 = !DIDerivedType(tag: DW_TAG_member, name: "prevAction", scope: !115, file: !114, line: 135, baseType: !51, size: 32, offset: 19072)
!128 = !DIDerivedType(tag: DW_TAG_member, name: "unk954", scope: !115, file: !114, line: 136, baseType: !129, size: 128, offset: 19104)
!129 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 128, elements: !31)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "unk964", scope: !115, file: !114, line: 137, baseType: !51, size: 32, offset: 19232)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "unk968", scope: !115, file: !114, line: 138, baseType: !51, size: 32, offset: 19264)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "unk96C", scope: !115, file: !114, line: 139, baseType: !133, size: 8416, offset: 19296)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 8416, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 1052)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "unkD88", scope: !115, file: !114, line: 140, baseType: !51, size: 32, offset: 27712)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "unkD8C", scope: !115, file: !114, line: 141, baseType: !138, size: 1536, offset: 27744)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 1536, elements: !139)
!139 = !{!140}
!140 = !DISubrange(count: 192)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "clashCountA", scope: !115, file: !114, line: 142, baseType: !51, size: 32, offset: 29280)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "clashCountB", scope: !115, file: !114, line: 143, baseType: !51, size: 32, offset: 29312)
!143 = !DIDerivedType(tag: DW_TAG_member, name: "unkE54", scope: !115, file: !114, line: 144, baseType: !144, size: 32, offset: 29344)
!144 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 32, elements: !145)
!145 = !{!146}
!146 = !DISubrange(count: 4)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unkE58", scope: !115, file: !114, line: 145, baseType: !51, size: 32, offset: 29376)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "unkE5C", scope: !115, file: !114, line: 146, baseType: !149, size: 2720, offset: 29408)
!149 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 2720, elements: !150)
!150 = !{!151}
!151 = !DISubrange(count: 340)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB0", scope: !115, file: !114, line: 147, baseType: !51, size: 32, offset: 32128)
!153 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB4", scope: !115, file: !114, line: 148, baseType: !154, size: 1664, offset: 32160)
!154 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 1664, elements: !155)
!155 = !{!156}
!156 = !DISubrange(count: 208)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "stage", scope: !115, file: !114, line: 149, baseType: !123, size: 8, offset: 33824)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "held", scope: !115, file: !114, line: 150, baseType: !159, size: 320, offset: 33832)
!159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 320, elements: !160)
!160 = !{!161}
!161 = !DISubrange(count: 40)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "pulse", scope: !115, file: !114, line: 151, baseType: !159, size: 320, offset: 34152)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "prevHeld", scope: !115, file: !114, line: 152, baseType: !159, size: 320, offset: 34472)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "prevPulse", scope: !115, file: !114, line: 153, baseType: !159, size: 320, offset: 34792)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "stamp", scope: !115, file: !114, line: 154, baseType: !166, size: 2536, offset: 35112)
!166 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 2536, elements: !167)
!167 = !{!168}
!168 = !DISubrange(count: 317)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "unk1262", scope: !115, file: !114, line: 155, baseType: !170, size: 5808, offset: 37648)
!170 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 5808, elements: !171)
!171 = !{!172}
!172 = !DISubrange(count: 726)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "bits", scope: !115, file: !114, line: 156, baseType: !174, size: 128, offset: 43456)
!174 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagBits", file: !114, line: 113, baseType: !175)
!175 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagBits", file: !114, line: 110, size: 128, elements: !176)
!176 = !{!177, !180}
!177 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !175, file: !114, line: 111, baseType: !178, size: 64)
!178 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !6, line: 20, baseType: !179)
!179 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!180 = !DIDerivedType(tag: DW_TAG_member, name: "once", scope: !175, file: !114, line: 112, baseType: !181, size: 64, offset: 64)
!181 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 64, elements: !182)
!182 = !{!183}
!183 = !DISubrange(count: 8)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "unk1548", scope: !115, file: !114, line: 157, baseType: !185, size: 704, offset: 43584)
!185 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 704, elements: !186)
!186 = !{!187}
!187 = !DISubrange(count: 88)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "unk15A0", scope: !115, file: !114, line: 158, baseType: !96, size: 128, offset: 44288)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "unk15B0", scope: !115, file: !114, line: 159, baseType: !190, size: 640, offset: 44416)
!190 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 640, elements: !191)
!191 = !{!192}
!192 = !DISubrange(count: 80)
!193 = !DILocalVariable(name: "__r2l2", scope: !194, file: !13, line: 104, type: !112)
!194 = distinct !DILexicalBlock(scope: !88, file: !13, line: 104, column: 6)
!195 = !DILocation(line: 0, scope: !88)
!196 = !DILocation(line: 94, column: 24, scope: !197)
!197 = distinct !DILexicalBlock(scope: !88, file: !13, line: 94, column: 9)
!198 = !DILocation(line: 94, column: 16, scope: !197, atomGroup: 1, atomRank: 2)
!199 = !DILocation(line: 94, column: 43, scope: !197, atomGroup: 1, atomRank: 1)
!200 = !DILocation(line: 94, column: 61, scope: !197)
!201 = !DILocation(line: 94, column: 53, scope: !197, atomGroup: 2, atomRank: 2)
!202 = !DILocation(line: 94, column: 80, scope: !197, atomGroup: 2, atomRank: 1)
!203 = !DILocation(line: 94, column: 83, scope: !197)
!204 = !DILocation(line: 94, column: 94, scope: !197)
!205 = !DILocation(line: 94, column: 105, scope: !197, atomGroup: 3, atomRank: 2)
!206 = !DILocation(line: 94, column: 110, scope: !197, atomGroup: 3, atomRank: 1)
!207 = !DILocation(line: 97, column: 26, scope: !88)
!208 = !DILocation(line: 97, column: 11, scope: !88)
!209 = !DILocation(line: 97, column: 10, scope: !88, atomGroup: 6, atomRank: 2)
!210 = !DILocation(line: 98, column: 26, scope: !88)
!211 = !DILocation(line: 98, column: 11, scope: !88)
!212 = !DILocation(line: 98, column: 10, scope: !88, atomGroup: 7, atomRank: 2)
!213 = !DILocation(line: 99, column: 14, scope: !88)
!214 = !DILocation(line: 99, column: 22, scope: !88)
!215 = !DILocation(line: 99, column: 16, scope: !88, atomGroup: 8, atomRank: 2)
!216 = !DILocation(line: 99, column: 34, scope: !88)
!217 = !DILocation(line: 99, column: 42, scope: !88)
!218 = !DILocation(line: 99, column: 36, scope: !88, atomGroup: 9, atomRank: 2)
!219 = !DILocation(line: 99, column: 54, scope: !88)
!220 = !DILocation(line: 99, column: 62, scope: !88)
!221 = !DILocation(line: 99, column: 56, scope: !88, atomGroup: 10, atomRank: 2)
!222 = !DILocation(line: 100, column: 12, scope: !223)
!223 = distinct !DILexicalBlock(scope: !88, file: !13, line: 100, column: 9)
!224 = !DILocation(line: 100, column: 22, scope: !223)
!225 = !DILocation(line: 100, column: 17, scope: !223)
!226 = !DILocation(line: 100, column: 32, scope: !223)
!227 = !DILocation(line: 100, column: 27, scope: !223)
!228 = !DILocation(line: 100, column: 37, scope: !223, atomGroup: 11, atomRank: 2)
!229 = !DILocation(line: 100, column: 54, scope: !223, atomGroup: 11, atomRank: 1)
!230 = !DILocation(line: 100, column: 58, scope: !223)
!231 = !DILocation(line: 100, column: 58, scope: !223, atomGroup: 12, atomRank: 2)
!232 = !DILocation(line: 100, column: 54, scope: !223, atomGroup: 12, atomRank: 1)
!233 = !DILocation(line: 103, column: 30, scope: !111, atomGroup: 14, atomRank: 2)
!234 = !DILocation(line: 0, scope: !111)
!235 = !DILocation(line: 103, column: 47, scope: !111)
!236 = !DILocation(line: 104, column: 30, scope: !194, atomGroup: 15, atomRank: 2)
!237 = !DILocation(line: 0, scope: !194)
!238 = !DILocation(line: 104, column: 47, scope: !194)
!239 = !DILocation(line: 105, column: 5, scope: !88, atomGroup: 16, atomRank: 1)
!240 = !DILocation(line: 106, column: 1, scope: !88, atomGroup: 17, atomRank: 1)
!241 = !DISubprogram(name: "BtlChar_GetCount", scope: !13, file: !13, line: 75, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!242 = !DISubroutineType(types: !243)
!243 = !{!51}
!244 = !DISubprogram(name: "BtlChar_GetPos", scope: !13, file: !13, line: 25, type: !245, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!245 = !DISubroutineType(types: !246)
!246 = !{!247, !112}
!247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !248, size: 64)
!248 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagPose", file: !114, line: 126, baseType: !249)
!249 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagPose", file: !114, line: 116, size: 1216, elements: !250)
!250 = !{!251, !252, !253, !254, !255, !256, !260, !261, !265}
!251 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !249, file: !114, line: 117, baseType: !96, size: 128)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !249, file: !114, line: 118, baseType: !96, size: 128, offset: 128)
!253 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !249, file: !114, line: 119, baseType: !96, size: 128, offset: 256)
!254 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !249, file: !114, line: 120, baseType: !96, size: 128, offset: 384)
!255 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !249, file: !114, line: 121, baseType: !96, size: 128, offset: 512)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !249, file: !114, line: 122, baseType: !257, size: 160, offset: 640)
!257 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 160, elements: !258)
!258 = !{!259}
!259 = !DISubrange(count: 20)
!260 = !DIDerivedType(tag: DW_TAG_member, name: "unk64", scope: !249, file: !114, line: 123, baseType: !107, size: 32, offset: 800)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "unk68", scope: !249, file: !114, line: 124, baseType: !262, size: 352, offset: 832)
!262 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 352, elements: !263)
!263 = !{!264}
!264 = !DISubrange(count: 44)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !249, file: !114, line: 125, baseType: !107, size: 32, offset: 1184)
!266 = !DISubprogram(name: "BtlChar_Get", scope: !13, file: !13, line: 24, type: !267, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!267 = !DISubroutineType(types: !268)
!268 = !{!112, !51}
!269 = distinct !DISubprogram(name: "Port_ClashPair", scope: !13, file: !13, line: 114, type: !89, scopeLine: 114, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !270, keyInstructions: true)
!270 = !{!271, !272}
!271 = !DILocalVariable(name: "a", arg: 1, scope: !269, file: !13, line: 114, type: !51)
!272 = !DILocalVariable(name: "b", arg: 2, scope: !269, file: !13, line: 114, type: !51)
!273 = !DILocation(line: 0, scope: !269)
!274 = !DILocation(line: 115, column: 11, scope: !275, atomGroup: 1, atomRank: 2)
!275 = distinct !DILexicalBlock(scope: !269, file: !13, line: 115, column: 9)
!276 = !DILocation(line: 115, column: 16, scope: !275, atomGroup: 1, atomRank: 1)
!277 = !DILocation(line: 115, column: 34, scope: !275)
!278 = !DILocation(line: 115, column: 26, scope: !275, atomGroup: 2, atomRank: 2)
!279 = !DILocation(line: 115, column: 53, scope: !275, atomGroup: 2, atomRank: 1)
!280 = !DILocation(line: 115, column: 71, scope: !275)
!281 = !DILocation(line: 115, column: 63, scope: !275, atomGroup: 3, atomRank: 2)
!282 = !DILocation(line: 115, column: 90, scope: !275, atomGroup: 3, atomRank: 1)
!283 = !DILocation(line: 115, column: 94, scope: !275)
!284 = !DILocation(line: 115, column: 94, scope: !275, atomGroup: 4, atomRank: 2)
!285 = !DILocation(line: 115, column: 90, scope: !275, atomGroup: 4, atomRank: 1)
!286 = !DILocation(line: 110, column: 12, scope: !287, inlinedAt: !288)
!287 = distinct !DISubprogram(name: "Port_ClashBusy", scope: !13, file: !13, line: 109, type: !242, scopeLine: 109, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!288 = distinct !DILocation(line: 118, column: 9, scope: !289)
!289 = distinct !DILexicalBlock(scope: !269, file: !13, line: 118, column: 9)
!290 = !DILocation(line: 110, column: 23, scope: !287, inlinedAt: !288)
!291 = !DILocation(line: 110, column: 34, scope: !287, inlinedAt: !288, atomGroup: 2, atomRank: 2)
!292 = !DILocation(line: 110, column: 39, scope: !287, inlinedAt: !288, atomGroup: 2, atomRank: 1)
!293 = !DILocation(line: 118, column: 9, scope: !289, atomGroup: 6, atomRank: 2)
!294 = !DILocation(line: 118, column: 26, scope: !289, atomGroup: 6, atomRank: 1)
!295 = !DILocation(line: 118, column: 37, scope: !289)
!296 = !DILocation(line: 118, column: 34, scope: !289, atomGroup: 7, atomRank: 2)
!297 = !DILocation(line: 118, column: 51, scope: !289, atomGroup: 7, atomRank: 1)
!298 = !DILocation(line: 118, column: 80, scope: !289, atomGroup: 9, atomRank: 2)
!299 = !DILocation(line: 118, column: 97, scope: !289, atomGroup: 9, atomRank: 1)
!300 = !DILocation(line: 121, column: 21, scope: !269, atomGroup: 13, atomRank: 1)
!301 = !DILocation(line: 121, column: 19, scope: !269, atomGroup: 12, atomRank: 1)
!302 = !DILocation(line: 122, column: 21, scope: !269, atomGroup: 15, atomRank: 1)
!303 = !DILocation(line: 122, column: 19, scope: !269, atomGroup: 14, atomRank: 1)
!304 = !DILocation(line: 123, column: 23, scope: !269, atomGroup: 16, atomRank: 1)
!305 = !DILocation(line: 124, column: 5, scope: !269)
!306 = !DILocation(line: 125, column: 5, scope: !269, atomGroup: 17, atomRank: 1)
!307 = !DILocation(line: 126, column: 1, scope: !269, atomGroup: 18, atomRank: 1)
!308 = !DISubprogram(name: "BtlChar_SetFlag", scope: !114, file: !114, line: 229, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!309 = !DISubroutineType(types: !310)
!310 = !{null, !112, !5}
!311 = !DILocation(line: 110, column: 12, scope: !287)
!312 = !DILocation(line: 110, column: 23, scope: !287)
!313 = !DILocation(line: 110, column: 34, scope: !287, atomGroup: 2, atomRank: 2)
!314 = !DILocation(line: 110, column: 39, scope: !287, atomGroup: 2, atomRank: 1)
!315 = !DILocation(line: 110, column: 39, scope: !287, atomGroup: 1, atomRank: 2)
!316 = !DILocation(line: 110, column: 5, scope: !287, atomGroup: 1, atomRank: 1)
!317 = !DISubprogram(name: "Port_IsEnemy", scope: !13, file: !13, line: 76, type: !89, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!318 = !DISubprogram(name: "Port_TargetHit", scope: !13, file: !13, line: 77, type: !319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!319 = !DISubroutineType(types: !320)
!320 = !{null, !51, !51}
!321 = distinct !DISubprogram(name: "Port_ClashPartner", scope: !13, file: !13, line: 129, type: !322, scopeLine: 129, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !324, keyInstructions: true)
!322 = !DISubroutineType(types: !323)
!323 = !{!51, !51}
!324 = !{!325}
!325 = !DILocalVariable(name: "i", arg: 1, scope: !321, file: !13, line: 129, type: !51)
!326 = !DILocation(line: 0, scope: !321)
!327 = !DILocation(line: 130, column: 9, scope: !328)
!328 = distinct !DILexicalBlock(scope: !321, file: !13, line: 130, column: 9)
!329 = !DILocation(line: 130, column: 28, scope: !328, atomGroup: 1, atomRank: 2)
!330 = !DILocation(line: 130, column: 32, scope: !328, atomGroup: 1, atomRank: 1)
!331 = !DILocation(line: 110, column: 12, scope: !287, inlinedAt: !332)
!332 = distinct !DILocation(line: 130, column: 35, scope: !328)
!333 = !DILocation(line: 110, column: 23, scope: !287, inlinedAt: !332)
!334 = !DILocation(line: 110, column: 34, scope: !287, inlinedAt: !332, atomGroup: 2, atomRank: 2)
!335 = !DILocation(line: 110, column: 39, scope: !287, inlinedAt: !332, atomGroup: 2, atomRank: 1)
!336 = !DILocation(line: 130, column: 35, scope: !328, atomGroup: 2, atomRank: 2)
!337 = !DILocation(line: 130, column: 32, scope: !328, atomGroup: 2, atomRank: 1)
!338 = !DILocation(line: 131, column: 18, scope: !339)
!339 = distinct !DILexicalBlock(scope: !340, file: !13, line: 131, column: 13)
!340 = distinct !DILexicalBlock(scope: !328, file: !13, line: 130, column: 53)
!341 = !DILocation(line: 131, column: 15, scope: !339, atomGroup: 3, atomRank: 2)
!342 = !DILocation(line: 0, scope: !340)
!343 = !DILocation(line: 131, column: 15, scope: !339, atomGroup: 3, atomRank: 1)
!344 = !DILocation(line: 134, column: 15, scope: !345, atomGroup: 5, atomRank: 2)
!345 = distinct !DILexicalBlock(scope: !340, file: !13, line: 134, column: 13)
!346 = !DILocation(line: 134, column: 15, scope: !345, atomGroup: 5, atomRank: 1)
!347 = !DILocation(line: 138, column: 5, scope: !321, atomGroup: 7, atomRank: 1)
!348 = !DILocation(line: 139, column: 1, scope: !321, atomGroup: 8, atomRank: 1)
!349 = distinct !DISubprogram(name: "BtlClash_BothInClashA", scope: !13, file: !13, line: 187, type: !242, scopeLine: 187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!350 = !DILocation(line: 188, column: 31, scope: !351)
!351 = distinct !DILexicalBlock(scope: !349, file: !13, line: 188, column: 9)
!352 = !DILocation(line: 188, column: 9, scope: !351)
!353 = !DILocation(line: 188, column: 9, scope: !351, atomGroup: 1, atomRank: 2)
!354 = !DILocation(line: 188, column: 46, scope: !351, atomGroup: 1, atomRank: 1)
!355 = !DILocation(line: 188, column: 71, scope: !351)
!356 = !DILocation(line: 188, column: 49, scope: !351)
!357 = !DILocation(line: 188, column: 49, scope: !351, atomGroup: 2, atomRank: 2)
!358 = !DILocation(line: 188, column: 46, scope: !351, atomGroup: 2, atomRank: 1)
!359 = !DILocation(line: 191, column: 5, scope: !349, atomGroup: 4, atomRank: 1)
!360 = !DILocation(line: 0, scope: !349)
!361 = !DILocation(line: 192, column: 1, scope: !349, atomGroup: 5, atomRank: 1)
!362 = !DISubprogram(name: "BtlCharApi_IsInClashA", scope: !13, file: !13, line: 35, type: !322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!363 = distinct !DISubprogram(name: "BtlClash_HoldClashA", scope: !13, file: !13, line: 195, type: !364, scopeLine: 195, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !366, keyInstructions: true)
!364 = !DISubroutineType(types: !365)
!365 = !{null, !51}
!366 = !{!367, !368}
!367 = !DILocalVariable(name: "player", arg: 1, scope: !363, file: !13, line: 195, type: !51)
!368 = !DILocalVariable(name: "__r2l3", scope: !369, file: !13, line: 197, type: !112)
!369 = distinct !DILexicalBlock(scope: !370, file: !13, line: 197, column: 10)
!370 = distinct !DILexicalBlock(scope: !371, file: !13, line: 196, column: 40)
!371 = distinct !DILexicalBlock(scope: !363, file: !13, line: 196, column: 9)
!372 = !DILocation(line: 0, scope: !363)
!373 = !DILocation(line: 196, column: 9, scope: !371)
!374 = !DILocation(line: 196, column: 9, scope: !371, atomGroup: 1, atomRank: 2)
!375 = !DILocation(line: 196, column: 9, scope: !371, atomGroup: 1, atomRank: 1)
!376 = !DILocation(line: 197, column: 34, scope: !369, atomGroup: 2, atomRank: 2)
!377 = !DILocation(line: 0, scope: !369)
!378 = !DILocation(line: 197, column: 56, scope: !369)
!379 = !DILocation(line: 198, column: 5, scope: !370)
!380 = !DILocation(line: 199, column: 1, scope: !363, atomGroup: 3, atomRank: 1)
!381 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !114, file: !114, line: 225, type: !309, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!382 = distinct !DISubprogram(name: "BtlClash_BothInActionFA", scope: !13, file: !13, line: 202, type: !242, scopeLine: 202, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !383, keyInstructions: true)
!383 = !{!384}
!384 = !DILocalVariable(name: "action", scope: !382, file: !13, line: 203, type: !51)
!385 = !DILocation(line: 203, column: 48, scope: !382)
!386 = !DILocation(line: 203, column: 36, scope: !382)
!387 = !DILocation(line: 203, column: 18, scope: !382, atomGroup: 1, atomRank: 2)
!388 = !DILocation(line: 0, scope: !382)
!389 = !DILocation(line: 205, column: 16, scope: !390, atomGroup: 2, atomRank: 2)
!390 = distinct !DILexicalBlock(scope: !382, file: !13, line: 205, column: 9)
!391 = !DILocation(line: 205, column: 16, scope: !390, atomGroup: 2, atomRank: 1)
!392 = !DILocation(line: 208, column: 42, scope: !382)
!393 = !DILocation(line: 208, column: 30, scope: !382)
!394 = !DILocation(line: 208, column: 12, scope: !382)
!395 = !DILocation(line: 208, column: 58, scope: !382, atomGroup: 4, atomRank: 3)
!396 = !DILocation(line: 208, column: 58, scope: !382, atomGroup: 4, atomRank: 2)
!397 = !DILocation(line: 208, column: 5, scope: !382, atomGroup: 4, atomRank: 1)
!398 = !DILocation(line: 209, column: 1, scope: !382, atomGroup: 5, atomRank: 1)
!399 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !13, file: !13, line: 36, type: !400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!400 = !DISubroutineType(types: !401)
!401 = !{!51, !112}
!402 = distinct !DISubprogram(name: "BtlClash_EndActionFA", scope: !13, file: !13, line: 212, type: !364, scopeLine: 212, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !403, keyInstructions: true)
!403 = !{!404, !405}
!404 = !DILocalVariable(name: "player", arg: 1, scope: !402, file: !13, line: 212, type: !51)
!405 = !DILocalVariable(name: "chr", scope: !402, file: !13, line: 213, type: !406)
!406 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 32)
!407 = !DILocation(line: 0, scope: !402)
!408 = !DILocation(line: 213, column: 39, scope: !402, atomGroup: 1, atomRank: 3)
!409 = !DILocation(line: 215, column: 9, scope: !410)
!410 = distinct !DILexicalBlock(scope: !402, file: !13, line: 215, column: 9)
!411 = !DILocation(line: 215, column: 32, scope: !410, atomGroup: 2, atomRank: 2)
!412 = !DILocation(line: 215, column: 32, scope: !410, atomGroup: 2, atomRank: 1)
!413 = !DILocation(line: 216, column: 9, scope: !414)
!414 = distinct !DILexicalBlock(scope: !410, file: !13, line: 215, column: 41)
!415 = !DILocation(line: 217, column: 5, scope: !414)
!416 = !DILocation(line: 218, column: 1, scope: !402, atomGroup: 3, atomRank: 1)
!417 = distinct !DISubprogram(name: "BtlClash_BothInActionFB", scope: !13, file: !13, line: 221, type: !242, scopeLine: 221, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !418, keyInstructions: true)
!418 = !{!419}
!419 = !DILocalVariable(name: "action", scope: !417, file: !13, line: 222, type: !51)
!420 = !DILocation(line: 222, column: 48, scope: !417)
!421 = !DILocation(line: 222, column: 36, scope: !417)
!422 = !DILocation(line: 222, column: 18, scope: !417, atomGroup: 1, atomRank: 2)
!423 = !DILocation(line: 0, scope: !417)
!424 = !DILocation(line: 224, column: 16, scope: !425, atomGroup: 2, atomRank: 2)
!425 = distinct !DILexicalBlock(scope: !417, file: !13, line: 224, column: 9)
!426 = !DILocation(line: 224, column: 16, scope: !425, atomGroup: 2, atomRank: 1)
!427 = !DILocation(line: 227, column: 42, scope: !417)
!428 = !DILocation(line: 227, column: 30, scope: !417)
!429 = !DILocation(line: 227, column: 12, scope: !417)
!430 = !DILocation(line: 227, column: 58, scope: !417, atomGroup: 4, atomRank: 3)
!431 = !DILocation(line: 227, column: 58, scope: !417, atomGroup: 4, atomRank: 2)
!432 = !DILocation(line: 227, column: 5, scope: !417, atomGroup: 4, atomRank: 1)
!433 = !DILocation(line: 228, column: 1, scope: !417, atomGroup: 5, atomRank: 1)
!434 = distinct !DISubprogram(name: "BtlClash_BothInActionFC", scope: !13, file: !13, line: 231, type: !242, scopeLine: 231, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !435, keyInstructions: true)
!435 = !{!436}
!436 = !DILocalVariable(name: "action", scope: !434, file: !13, line: 232, type: !51)
!437 = !DILocation(line: 232, column: 48, scope: !434)
!438 = !DILocation(line: 232, column: 36, scope: !434)
!439 = !DILocation(line: 232, column: 18, scope: !434, atomGroup: 1, atomRank: 2)
!440 = !DILocation(line: 0, scope: !434)
!441 = !DILocation(line: 234, column: 16, scope: !442, atomGroup: 2, atomRank: 2)
!442 = distinct !DILexicalBlock(scope: !434, file: !13, line: 234, column: 9)
!443 = !DILocation(line: 234, column: 16, scope: !442, atomGroup: 2, atomRank: 1)
!444 = !DILocation(line: 237, column: 42, scope: !434)
!445 = !DILocation(line: 237, column: 30, scope: !434)
!446 = !DILocation(line: 237, column: 12, scope: !434)
!447 = !DILocation(line: 237, column: 58, scope: !434, atomGroup: 4, atomRank: 3)
!448 = !DILocation(line: 237, column: 58, scope: !434, atomGroup: 4, atomRank: 2)
!449 = !DILocation(line: 237, column: 5, scope: !434, atomGroup: 4, atomRank: 1)
!450 = !DILocation(line: 238, column: 1, scope: !434, atomGroup: 5, atomRank: 1)
!451 = distinct !DISubprogram(name: "BtlClash_EndActionFC", scope: !13, file: !13, line: 241, type: !364, scopeLine: 241, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !452, keyInstructions: true)
!452 = !{!453, !454}
!453 = !DILocalVariable(name: "player", arg: 1, scope: !451, file: !13, line: 241, type: !51)
!454 = !DILocalVariable(name: "chr", scope: !451, file: !13, line: 242, type: !406)
!455 = !DILocation(line: 0, scope: !451)
!456 = !DILocation(line: 242, column: 39, scope: !451, atomGroup: 1, atomRank: 3)
!457 = !DILocation(line: 244, column: 9, scope: !458)
!458 = distinct !DILexicalBlock(scope: !451, file: !13, line: 244, column: 9)
!459 = !DILocation(line: 244, column: 32, scope: !458, atomGroup: 2, atomRank: 2)
!460 = !DILocation(line: 244, column: 32, scope: !458, atomGroup: 2, atomRank: 1)
!461 = !DILocation(line: 245, column: 9, scope: !462)
!462 = distinct !DILexicalBlock(scope: !458, file: !13, line: 244, column: 41)
!463 = !DILocation(line: 246, column: 5, scope: !462)
!464 = !DILocation(line: 247, column: 1, scope: !451, atomGroup: 3, atomRank: 1)
!465 = distinct !DISubprogram(name: "BtlClash_SetOrbitCut", scope: !13, file: !13, line: 250, type: !319, scopeLine: 250, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !466, keyInstructions: true)
!466 = !{!467, !468, !469, !470, !471, !472, !473, !474, !475}
!467 = !DILocalVariable(name: "player", arg: 1, scope: !465, file: !13, line: 250, type: !51)
!468 = !DILocalVariable(name: "type", arg: 2, scope: !465, file: !13, line: 250, type: !51)
!469 = !DILocalVariable(name: "d", scope: !465, file: !13, line: 251, type: !96)
!470 = !DILocalVariable(name: "chr", scope: !465, file: !13, line: 252, type: !406)
!471 = !DILocalVariable(name: "nodeA", scope: !465, file: !13, line: 253, type: !51)
!472 = !DILocalVariable(name: "nodeB", scope: !465, file: !13, line: 254, type: !51)
!473 = !DILocalVariable(name: "pitch", scope: !465, file: !13, line: 255, type: !107)
!474 = !DILocalVariable(name: "yaw", scope: !465, file: !13, line: 256, type: !107)
!475 = !DILocalVariable(name: "dist", scope: !465, file: !13, line: 257, type: !107)
!476 = distinct !DIAssignID()
!477 = !DILocation(line: 0, scope: !465)
!478 = !DILocation(line: 251, column: 5, scope: !465)
!479 = !DILocation(line: 259, column: 11, scope: !465, atomGroup: 3, atomRank: 3)
!480 = !DILocation(line: 259, column: 11, scope: !465, atomGroup: 3, atomRank: 2)
!481 = !DILocation(line: 261, column: 5, scope: !465)
!482 = !DILocation(line: 264, column: 5, scope: !465)
!483 = !DILocation(line: 265, column: 5, scope: !465, atomGroup: 7, atomRank: 1)
!484 = !DILocation(line: 267, column: 23, scope: !485)
!485 = distinct !DILexicalBlock(scope: !486, file: !13, line: 267, column: 13)
!486 = distinct !DILexicalBlock(scope: !465, file: !13, line: 265, column: 19)
!487 = !DILocation(line: 267, column: 20, scope: !485, atomGroup: 8, atomRank: 2)
!488 = !DILocation(line: 273, column: 33, scope: !486)
!489 = !DILocation(line: 273, column: 54, scope: !486)
!490 = !DILocation(line: 273, column: 58, scope: !486)
!491 = !DILocation(line: 273, column: 15, scope: !486, atomGroup: 12, atomRank: 2)
!492 = !DILocation(line: 274, column: 42, scope: !486)
!493 = !DILocation(line: 274, column: 16, scope: !486, atomGroup: 13, atomRank: 2)
!494 = !DILocation(line: 276, column: 9, scope: !486, atomGroup: 15, atomRank: 1)
!495 = !DILocation(line: 278, column: 23, scope: !496)
!496 = distinct !DILexicalBlock(scope: !486, file: !13, line: 278, column: 13)
!497 = !DILocation(line: 278, column: 20, scope: !496, atomGroup: 16, atomRank: 2)
!498 = !DILocation(line: 284, column: 33, scope: !486)
!499 = !DILocation(line: 284, column: 54, scope: !486)
!500 = !DILocation(line: 284, column: 58, scope: !486)
!501 = !DILocation(line: 284, column: 15, scope: !486, atomGroup: 20, atomRank: 2)
!502 = !DILocation(line: 285, column: 42, scope: !486)
!503 = !DILocation(line: 285, column: 16, scope: !486, atomGroup: 21, atomRank: 2)
!504 = !DILocation(line: 287, column: 9, scope: !486, atomGroup: 23, atomRank: 1)
!505 = !DILocation(line: 292, column: 33, scope: !486)
!506 = !DILocation(line: 292, column: 54, scope: !486)
!507 = !DILocation(line: 292, column: 58, scope: !486)
!508 = !DILocation(line: 292, column: 15, scope: !486, atomGroup: 27, atomRank: 2)
!509 = !DILocation(line: 293, column: 30, scope: !486)
!510 = !DILocation(line: 293, column: 17, scope: !486)
!511 = !DILocation(line: 293, column: 33, scope: !486, atomGroup: 28, atomRank: 2)
!512 = !DILocation(line: 294, column: 42, scope: !486)
!513 = !DILocation(line: 294, column: 16, scope: !486)
!514 = !DILocation(line: 294, column: 49, scope: !486, atomGroup: 29, atomRank: 2)
!515 = !DILocation(line: 296, column: 9, scope: !486, atomGroup: 31, atomRank: 1)
!516 = !DILocation(line: 0, scope: !486)
!517 = !DILocation(line: 298, column: 5, scope: !465)
!518 = !DILocation(line: 300, column: 1, scope: !465)
!519 = !DILocation(line: 300, column: 1, scope: !465, atomGroup: 32, atomRank: 1)
!520 = !DISubprogram(name: "BtlOpp_GetDelta", scope: !114, file: !114, line: 247, type: !521, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!521 = !DISubroutineType(types: !522)
!522 = !{null, !112, !523}
!523 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !96, size: 64)
!524 = !DISubprogram(name: "Vec3_Normalize", scope: !13, file: !13, line: 20, type: !525, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!525 = !DISubroutineType(types: !526)
!526 = !{null, !523, !523}
!527 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !13, file: !13, line: 22, type: !528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!528 = !DISubroutineType(types: !529)
!529 = !{!107, !107}
!530 = !DISubprogram(name: "BtlCharApi_GetHeight", scope: !13, file: !13, line: 39, type: !531, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!531 = !DISubroutineType(types: !532)
!532 = !{!107, !51}
!533 = !DISubprogram(name: "EftStruggle_GetCamDist", scope: !13, file: !13, line: 41, type: !534, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!534 = !DISubroutineType(types: !535)
!535 = !{!107, !51, !51}
!536 = !DISubprogram(name: "Mathf_Asin", scope: !13, file: !13, line: 19, type: !528, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!537 = !DISubprogram(name: "ChrCam_SetCut", scope: !13, file: !13, line: 30, type: !538, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!538 = !DISubroutineType(types: !539)
!539 = !{null, !112, !523, !523, !523, !523, !523, !523, !51, !107, !107, !107, !107, !107, !107, !51, !51, !51, !51, !51}
!540 = distinct !DISubprogram(name: "BtlClash_SetMidCut", scope: !13, file: !13, line: 303, type: !541, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !543, keyInstructions: true)
!541 = !DISubroutineType(types: !542)
!542 = !{null, !523, !107}
!543 = !{!544, !545, !546, !547, !548, !549, !550, !551, !552, !553, !554, !555, !556, !558, !559, !560, !561, !562, !563, !564, !565, !566, !567, !568, !569}
!544 = !DILocalVariable(name: "mid", arg: 1, scope: !540, file: !13, line: 303, type: !523)
!545 = !DILocalVariable(name: "bias", arg: 2, scope: !540, file: !13, line: 303, type: !107)
!546 = !DILocalVariable(name: "d", scope: !540, file: !13, line: 304, type: !96)
!547 = !DILocalVariable(name: "look", scope: !540, file: !13, line: 305, type: !96)
!548 = !DILocalVariable(name: "a", scope: !540, file: !13, line: 306, type: !96)
!549 = !DILocalVariable(name: "b", scope: !540, file: !13, line: 307, type: !96)
!550 = !DILocalVariable(name: "chr", scope: !540, file: !13, line: 308, type: !406)
!551 = !DILocalVariable(name: "ang", scope: !540, file: !13, line: 309, type: !107)
!552 = !DILocalVariable(name: "half", scope: !540, file: !13, line: 310, type: !107)
!553 = !DILocalVariable(name: "base", scope: !540, file: !13, line: 311, type: !107)
!554 = !DILocalVariable(name: "yaw", scope: !540, file: !13, line: 312, type: !107)
!555 = !DILocalVariable(name: "pitch", scope: !540, file: !13, line: 313, type: !107)
!556 = !DILocalVariable(name: "__r2l4", scope: !557, file: !13, line: 328, type: !101)
!557 = distinct !DILexicalBlock(scope: !540, file: !13, line: 328, column: 6)
!558 = !DILocalVariable(name: "__r2l5", scope: !557, file: !13, line: 328, type: !107)
!559 = !DILocalVariable(name: "__r2l6", scope: !557, file: !13, line: 328, type: !101)
!560 = !DILocalVariable(name: "__r2l7", scope: !557, file: !13, line: 328, type: !107)
!561 = !DILocalVariable(name: "__r2l8", scope: !557, file: !13, line: 328, type: !101)
!562 = !DILocalVariable(name: "__r2l9", scope: !557, file: !13, line: 328, type: !107)
!563 = !DILocalVariable(name: "__r2l10", scope: !557, file: !13, line: 328, type: !523)
!564 = !DILocalVariable(name: "__r2l11", scope: !557, file: !13, line: 328, type: !523)
!565 = !DILocalVariable(name: "__r2l12", scope: !557, file: !13, line: 328, type: !523)
!566 = !DILocalVariable(name: "__r2l13", scope: !557, file: !13, line: 328, type: !523)
!567 = !DILocalVariable(name: "__r2l14", scope: !557, file: !13, line: 328, type: !523)
!568 = !DILocalVariable(name: "__r2l15", scope: !557, file: !13, line: 328, type: !523)
!569 = !DILocalVariable(name: "__r2l16", scope: !557, file: !13, line: 328, type: !406)
!570 = distinct !DIAssignID()
!571 = !DILocation(line: 0, scope: !540)
!572 = distinct !DIAssignID()
!573 = distinct !DIAssignID()
!574 = distinct !DIAssignID()
!575 = !DILocation(line: 304, column: 5, scope: !540)
!576 = !DILocation(line: 305, column: 5, scope: !540)
!577 = !DILocation(line: 306, column: 5, scope: !540)
!578 = !DILocation(line: 307, column: 5, scope: !540)
!579 = !DILocation(line: 308, column: 51, scope: !540)
!580 = !DILocation(line: 308, column: 39, scope: !540, atomGroup: 1, atomRank: 3)
!581 = !DILocation(line: 315, column: 5, scope: !540)
!582 = !DILocation(line: 317, column: 16, scope: !540, atomGroup: 4, atomRank: 2)
!583 = !DILocation(line: 319, column: 5, scope: !540)
!584 = !DILocation(line: 320, column: 27, scope: !540)
!585 = !DILocation(line: 320, column: 5, scope: !540)
!586 = !DILocation(line: 321, column: 15, scope: !540, atomGroup: 6, atomRank: 2)
!587 = !DILocation(line: 322, column: 27, scope: !540)
!588 = !DILocation(line: 322, column: 5, scope: !540)
!589 = !DILocation(line: 323, column: 35, scope: !540)
!590 = !DILocation(line: 323, column: 51, scope: !540)
!591 = !DILocation(line: 323, column: 5, scope: !540)
!592 = !DILocation(line: 324, column: 15, scope: !540, atomGroup: 7, atomRank: 2)
!593 = !DILocation(line: 325, column: 43, scope: !540)
!594 = !DILocation(line: 325, column: 48, scope: !540)
!595 = !DILocation(line: 325, column: 29, scope: !540)
!596 = !DILocation(line: 325, column: 51, scope: !540)
!597 = !DILocation(line: 325, column: 11, scope: !540, atomGroup: 8, atomRank: 2)
!598 = !DILocation(line: 326, column: 27, scope: !540)
!599 = !DILocation(line: 326, column: 14, scope: !540)
!600 = !DILocation(line: 326, column: 13, scope: !540, atomGroup: 9, atomRank: 2)
!601 = !DILocation(line: 327, column: 11, scope: !540, atomGroup: 10, atomRank: 2)
!602 = !DILocation(line: 0, scope: !557)
!603 = !DILocation(line: 328, column: 61, scope: !557)
!604 = !DILocation(line: 328, column: 86, scope: !557, atomGroup: 12, atomRank: 2)
!605 = !DILocation(line: 328, column: 444, scope: !557)
!606 = !DILocation(line: 329, column: 1, scope: !540)
!607 = !DILocation(line: 329, column: 1, scope: !540, atomGroup: 24, atomRank: 1)
!608 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !13, file: !13, line: 40, type: !609, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!609 = !DISubroutineType(types: !610)
!610 = !{null, !51, !51, !523}
!611 = !DISubprogram(name: "Vec4_Lerp", scope: !13, file: !13, line: 21, type: !612, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!612 = !DISubroutineType(types: !613)
!613 = !{null, !523, !523, !523, !107}
!614 = !DISubprogram(name: "Port_atan2f", scope: !13, file: !13, line: 16, type: !615, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!615 = !DISubroutineType(types: !616)
!616 = !{!101, !107, !107}
!617 = !DISubprogram(name: "EftStruggle_GetMidDist", scope: !13, file: !13, line: 42, type: !618, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!618 = !DISubroutineType(types: !619)
!619 = !{!107}
!620 = distinct !DISubprogram(name: "Port_VanishPathsReady", scope: !13, file: !13, line: 334, type: !242, scopeLine: 334, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !621, keyInstructions: true)
!621 = !{!622, !623, !624}
!622 = !DILocalVariable(name: "i", scope: !620, file: !13, line: 334, type: !51)
!623 = !DILocalVariable(name: "n", scope: !620, file: !13, line: 334, type: !51)
!624 = !DILocalVariable(name: "p", scope: !625, file: !13, line: 336, type: !627)
!625 = distinct !DILexicalBlock(scope: !626, file: !13, line: 336, column: 18)
!626 = distinct !DILexicalBlock(scope: !620, file: !13, line: 336, column: 2)
!627 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !628, size: 32)
!628 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClashPath", file: !114, line: 107, baseType: !629)
!629 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClashPath", file: !114, line: 103, size: 96, elements: !630)
!630 = !{!631, !632, !634}
!631 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !629, file: !114, line: 104, baseType: !51, size: 32)
!632 = !DIDerivedType(tag: DW_TAG_member, name: "points", scope: !629, file: !114, line: 105, baseType: !633, size: 32, offset: 32)
!633 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !107, size: 32)
!634 = !DIDerivedType(tag: DW_TAG_member, name: "first", scope: !629, file: !114, line: 106, baseType: !51, size: 32, offset: 64)
!635 = !DILocation(line: 334, column: 41, scope: !620, atomGroup: 1, atomRank: 2)
!636 = !DILocation(line: 0, scope: !620)
!637 = !DILocation(line: 335, column: 6, scope: !638, atomGroup: 2, atomRank: 2)
!638 = distinct !DILexicalBlock(scope: !620, file: !13, line: 335, column: 5)
!639 = !DILocation(line: 335, column: 6, scope: !638, atomGroup: 2, atomRank: 1)
!640 = !DILocation(line: 336, column: 15, scope: !626, atomGroup: 13, atomRank: 2)
!641 = !DILocation(line: 336, column: 11, scope: !626, atomGroup: 5, atomRank: 1)
!642 = !DILocation(line: 336, column: 2, scope: !620, atomGroup: 6, atomRank: 1)
!643 = distinct !{!643, !644, !645}
!644 = !DILocation(line: 336, column: 2, scope: !620)
!645 = !DILocation(line: 336, column: 128, scope: !620)
!646 = !DILocation(line: 336, column: 50, scope: !625, atomGroup: 7, atomRank: 3)
!647 = !DILocation(line: 336, column: 50, scope: !625, atomGroup: 7, atomRank: 2)
!648 = !DILocation(line: 0, scope: !625)
!649 = !DILocation(line: 336, column: 74, scope: !650, atomGroup: 8, atomRank: 2)
!650 = distinct !DILexicalBlock(scope: !625, file: !13, line: 336, column: 73)
!651 = !DILocation(line: 336, column: 75, scope: !650, atomGroup: 8, atomRank: 1)
!652 = !DILocation(line: 336, column: 81, scope: !650)
!653 = !DILocation(line: 336, column: 78, scope: !650, atomGroup: 9, atomRank: 2)
!654 = !DILocation(line: 336, column: 87, scope: !650, atomGroup: 9, atomRank: 1)
!655 = !DILocation(line: 336, column: 92, scope: !650)
!656 = !DILocation(line: 336, column: 97, scope: !650, atomGroup: 10, atomRank: 2)
!657 = !DILocation(line: 336, column: 99, scope: !650, atomGroup: 10, atomRank: 1)
!658 = !DILocation(line: 336, column: 104, scope: !650)
!659 = !DILocation(line: 336, column: 107, scope: !650)
!660 = !DILocation(line: 336, column: 116, scope: !650, atomGroup: 11, atomRank: 2)
!661 = !DILocation(line: 336, column: 99, scope: !650, atomGroup: 11, atomRank: 1)
!662 = !DILocation(line: 338, column: 1, scope: !620, atomGroup: 16, atomRank: 1)
!663 = !DISubprogram(name: "BtlStage_GetPathCount", scope: !13, file: !13, line: 44, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!664 = !DISubprogram(name: "BtlStage_GetPath", scope: !13, file: !13, line: 45, type: !665, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!665 = !DISubroutineType(types: !666)
!666 = !{!667, !51}
!667 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !628, size: 64)
!668 = distinct !DISubprogram(name: "BtlClash_SetPathCut", scope: !13, file: !13, line: 342, type: !364, scopeLine: 342, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !669, keyInstructions: true)
!669 = !{!670, !671, !672, !673, !674, !677, !679, !680, !681, !682, !683, !684, !685, !686, !687, !688, !689, !690}
!670 = !DILocalVariable(name: "n", arg: 1, scope: !668, file: !13, line: 342, type: !51)
!671 = !DILocalVariable(name: "pos", scope: !668, file: !13, line: 343, type: !96)
!672 = !DILocalVariable(name: "look", scope: !668, file: !13, line: 344, type: !96)
!673 = !DILocalVariable(name: "path", scope: !668, file: !13, line: 345, type: !627)
!674 = !DILocalVariable(name: "p", scope: !675, file: !13, line: 348, type: !633)
!675 = distinct !DILexicalBlock(scope: !676, file: !13, line: 347, column: 20)
!676 = distinct !DILexicalBlock(scope: !668, file: !13, line: 347, column: 9)
!677 = !DILocalVariable(name: "__r2l17", scope: !678, file: !13, line: 358, type: !101)
!678 = distinct !DILexicalBlock(scope: !675, file: !13, line: 358, column: 10)
!679 = !DILocalVariable(name: "__r2l18", scope: !678, file: !13, line: 358, type: !101)
!680 = !DILocalVariable(name: "__r2l19", scope: !678, file: !13, line: 358, type: !101)
!681 = !DILocalVariable(name: "__r2l20", scope: !678, file: !13, line: 358, type: !101)
!682 = !DILocalVariable(name: "__r2l21", scope: !678, file: !13, line: 358, type: !101)
!683 = !DILocalVariable(name: "__r2l22", scope: !678, file: !13, line: 358, type: !101)
!684 = !DILocalVariable(name: "__r2l23", scope: !678, file: !13, line: 358, type: !523)
!685 = !DILocalVariable(name: "__r2l24", scope: !678, file: !13, line: 358, type: !523)
!686 = !DILocalVariable(name: "__r2l25", scope: !678, file: !13, line: 358, type: !523)
!687 = !DILocalVariable(name: "__r2l26", scope: !678, file: !13, line: 358, type: !523)
!688 = !DILocalVariable(name: "__r2l27", scope: !678, file: !13, line: 358, type: !523)
!689 = !DILocalVariable(name: "__r2l28", scope: !678, file: !13, line: 358, type: !523)
!690 = !DILocalVariable(name: "__r2l29", scope: !678, file: !13, line: 358, type: !112)
!691 = distinct !DIAssignID()
!692 = !DILocation(line: 0, scope: !668)
!693 = distinct !DIAssignID()
!694 = !DILocation(line: 343, column: 5, scope: !668)
!695 = !DILocation(line: 344, column: 5, scope: !668)
!696 = !DILocation(line: 345, column: 42, scope: !668, atomGroup: 1, atomRank: 3)
!697 = !DILocation(line: 345, column: 42, scope: !668, atomGroup: 1, atomRank: 2)
!698 = !DILocation(line: 347, column: 14, scope: !676, atomGroup: 2, atomRank: 2)
!699 = !DILocation(line: 347, column: 14, scope: !676, atomGroup: 2, atomRank: 1)
!700 = !DILocation(line: 348, column: 40, scope: !675)
!701 = !DILocation(line: 348, column: 40, scope: !675, atomGroup: 3, atomRank: 2)
!702 = !DILocation(line: 0, scope: !675)
!703 = !DILocation(line: 350, column: 17, scope: !675, atomGroup: 4, atomRank: 2)
!704 = !DILocation(line: 350, column: 15, scope: !675, atomGroup: 4, atomRank: 1)
!705 = distinct !DIAssignID()
!706 = !DILocation(line: 351, column: 17, scope: !675)
!707 = !DILocation(line: 351, column: 17, scope: !675, atomGroup: 5, atomRank: 2)
!708 = !DILocation(line: 351, column: 13, scope: !675)
!709 = !DILocation(line: 351, column: 15, scope: !675, atomGroup: 5, atomRank: 1)
!710 = distinct !DIAssignID()
!711 = !DILocation(line: 352, column: 17, scope: !675)
!712 = !DILocation(line: 352, column: 17, scope: !675, atomGroup: 6, atomRank: 2)
!713 = !DILocation(line: 352, column: 13, scope: !675)
!714 = !DILocation(line: 352, column: 15, scope: !675, atomGroup: 6, atomRank: 1)
!715 = distinct !DIAssignID()
!716 = !DILocation(line: 353, column: 13, scope: !675)
!717 = !DILocation(line: 353, column: 15, scope: !675, atomGroup: 7, atomRank: 1)
!718 = distinct !DIAssignID()
!719 = !DILocation(line: 354, column: 36, scope: !675)
!720 = !DILocation(line: 354, column: 26, scope: !675)
!721 = !DILocation(line: 354, column: 24, scope: !675, atomGroup: 8, atomRank: 2)
!722 = !DILocation(line: 354, column: 16, scope: !675, atomGroup: 8, atomRank: 1)
!723 = distinct !DIAssignID()
!724 = !DILocation(line: 355, column: 36, scope: !675)
!725 = !DILocation(line: 355, column: 26, scope: !675)
!726 = !DILocation(line: 355, column: 24, scope: !675, atomGroup: 9, atomRank: 2)
!727 = !DILocation(line: 355, column: 14, scope: !675)
!728 = !DILocation(line: 355, column: 16, scope: !675, atomGroup: 9, atomRank: 1)
!729 = distinct !DIAssignID()
!730 = !DILocation(line: 356, column: 36, scope: !675)
!731 = !DILocation(line: 356, column: 26, scope: !675)
!732 = !DILocation(line: 356, column: 24, scope: !675, atomGroup: 10, atomRank: 2)
!733 = !DILocation(line: 356, column: 14, scope: !675)
!734 = !DILocation(line: 356, column: 16, scope: !675, atomGroup: 10, atomRank: 1)
!735 = distinct !DIAssignID()
!736 = !DILocation(line: 357, column: 14, scope: !675)
!737 = !DILocation(line: 357, column: 16, scope: !675, atomGroup: 11, atomRank: 1)
!738 = distinct !DIAssignID()
!739 = !DILocation(line: 0, scope: !678)
!740 = !DILocation(line: 358, column: 441, scope: !678)
!741 = !DILocation(line: 358, column: 429, scope: !678, atomGroup: 24, atomRank: 2)
!742 = !DILocation(line: 358, column: 458, scope: !678)
!743 = !DILocation(line: 359, column: 5, scope: !675)
!744 = !DILocation(line: 360, column: 1, scope: !668)
!745 = !DILocation(line: 360, column: 1, scope: !668, atomGroup: 25, atomRank: 1)
!746 = !DISubprogram(name: "Port_sinf", scope: !13, file: !13, line: 17, type: !747, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!747 = !DISubroutineType(types: !748)
!748 = !{!101, !107}
!749 = !DISubprogram(name: "Port_cosf", scope: !13, file: !13, line: 18, type: !747, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!750 = distinct !DISubprogram(name: "BtlClash_CalcBias", scope: !13, file: !13, line: 363, type: !531, scopeLine: 363, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !751, keyInstructions: true)
!751 = !{!752, !753, !754, !756, !757}
!752 = !DILocalVariable(name: "lead", arg: 1, scope: !750, file: !13, line: 363, type: !51)
!753 = !DILocalVariable(name: "x", scope: !750, file: !13, line: 364, type: !107)
!754 = !DILocalVariable(name: "__r2l30", scope: !755, file: !13, line: 366, type: !101)
!755 = distinct !DILexicalBlock(scope: !750, file: !13, line: 366, column: 13)
!756 = !DILocalVariable(name: "__r2l31", scope: !755, file: !13, line: 366, type: !101)
!757 = !DILocalVariable(name: "__r2l32", scope: !755, file: !13, line: 366, type: !101)
!758 = !DILocation(line: 0, scope: !750)
!759 = !DILocation(line: 364, column: 13, scope: !750)
!760 = !DILocation(line: 364, column: 18, scope: !750, atomGroup: 1, atomRank: 2)
!761 = !DILocation(line: 0, scope: !755)
!762 = !DILocation(line: 366, column: 124, scope: !755)
!763 = !DILocation(line: 366, column: 143, scope: !755)
!764 = !DILocation(line: 366, column: 121, scope: !755, atomGroup: 5, atomRank: 2)
!765 = !DILocation(line: 366, column: 162, scope: !755, atomGroup: 2, atomRank: 2)
!766 = !DILocation(line: 366, column: 5, scope: !750, atomGroup: 6, atomRank: 1)
!767 = !DISubprogram(name: "BtlUtil_ClampF", scope: !13, file: !13, line: 23, type: !768, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!768 = !DISubroutineType(types: !769)
!769 = !{!107, !107, !107, !107}
!770 = distinct !DISubprogram(name: "Port_ClashCpuReset", scope: !13, file: !13, line: 387, type: !771, scopeLine: 387, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !773, keyInstructions: true)
!771 = !DISubroutineType(types: !772)
!772 = !{null, !9, !9, !9}
!773 = !{!774, !775, !776}
!774 = !DILocalVariable(name: "actor", arg: 1, scope: !770, file: !13, line: 387, type: !9)
!775 = !DILocalVariable(name: "score", arg: 2, scope: !770, file: !13, line: 387, type: !9)
!776 = !DILocalVariable(name: "beam", arg: 3, scope: !770, file: !13, line: 387, type: !9)
!777 = !DILocation(line: 0, scope: !770)
!778 = !DILocation(line: 387, column: 66, scope: !779, atomGroup: 1, atomRank: 1)
!779 = distinct !DILexicalBlock(scope: !770, file: !13, line: 387, column: 58)
!780 = !DILocation(line: 387, column: 88, scope: !779)
!781 = !DILocation(line: 387, column: 110, scope: !779)
!782 = !DILocalVariable(name: "s", arg: 1, scope: !783, file: !56, line: 7, type: !786)
!783 = distinct !DISubprogram(name: "MCP_Begin", scope: !56, file: !56, line: 7, type: !784, scopeLine: 7, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !787, keyInstructions: true)
!784 = !DISubroutineType(types: !785)
!785 = !{null, !786, !9}
!786 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !55, size: 64)
!787 = !{!782, !788}
!788 = !DILocalVariable(name: "base", arg: 2, scope: !783, file: !56, line: 7, type: !9)
!789 = !DILocation(line: 0, scope: !783, inlinedAt: !790)
!790 = distinct !DILocation(line: 387, column: 77, scope: !779)
!791 = !DILocation(line: 7, column: 66, scope: !783, inlinedAt: !790, atomGroup: 1, atomRank: 1)
!792 = !DILocation(line: 387, column: 77, scope: !779)
!793 = !DILocation(line: 387, column: 124, scope: !770, atomGroup: 3, atomRank: 1)
!794 = distinct !DISubprogram(name: "Port_ClashCpuPoint", scope: !13, file: !13, line: 388, type: !795, scopeLine: 388, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !797, keyInstructions: true)
!795 = !DISubroutineType(types: !796)
!796 = !{!9, !9, !9, !9}
!797 = !{!798, !799, !800, !801, !802, !804, !805, !806}
!798 = !DILocalVariable(name: "actor", arg: 1, scope: !794, file: !13, line: 388, type: !9)
!799 = !DILocalVariable(name: "frame", arg: 2, scope: !794, file: !13, line: 388, type: !9)
!800 = !DILocalVariable(name: "beam", arg: 3, scope: !794, file: !13, line: 388, type: !9)
!801 = !DILocalVariable(name: "c", scope: !794, file: !13, line: 389, type: !406)
!802 = !DILocalVariable(name: "__r2l33", scope: !803, file: !13, line: 391, type: !9)
!803 = distinct !DILexicalBlock(scope: !794, file: !13, line: 391, column: 10)
!804 = !DILocalVariable(name: "__r2l34", scope: !803, file: !13, line: 391, type: !9)
!805 = !DILocalVariable(name: "__r2l35", scope: !803, file: !13, line: 391, type: !9)
!806 = !DILocalVariable(name: "__r2l36", scope: !803, file: !13, line: 391, type: !786)
!807 = !DILocation(line: 0, scope: !794)
!808 = !DILocation(line: 390, column: 5, scope: !809)
!809 = distinct !DILexicalBlock(scope: !794, file: !13, line: 390, column: 5)
!810 = !DILocation(line: 390, column: 5, scope: !809, atomGroup: 1, atomRank: 2)
!811 = !DILocation(line: 390, column: 21, scope: !809, atomGroup: 1, atomRank: 1)
!812 = !DILocation(line: 390, column: 23, scope: !809)
!813 = !DILocation(line: 390, column: 23, scope: !809, atomGroup: 2, atomRank: 2)
!814 = !DILocation(line: 390, column: 46, scope: !809, atomGroup: 2, atomRank: 1)
!815 = !DILocation(line: 390, column: 71, scope: !809, atomGroup: 5, atomRank: 3)
!816 = !DILocation(line: 390, column: 71, scope: !809, atomGroup: 5, atomRank: 2)
!817 = !DILocation(line: 390, column: 90, scope: !809, atomGroup: 6, atomRank: 2)
!818 = !DILocation(line: 390, column: 93, scope: !809, atomGroup: 6, atomRank: 1)
!819 = !DILocation(line: 390, column: 126, scope: !809)
!820 = !DILocation(line: 390, column: 96, scope: !809)
!821 = !DILocation(line: 390, column: 96, scope: !809, atomGroup: 7, atomRank: 2)
!822 = !DILocation(line: 390, column: 93, scope: !809, atomGroup: 7, atomRank: 1)
!823 = !DILocation(line: 391, column: 61, scope: !803)
!824 = !DILocation(line: 391, column: 35, scope: !803, atomGroup: 10, atomRank: 2)
!825 = !DILocation(line: 0, scope: !803)
!826 = !DILocation(line: 391, column: 155, scope: !803)
!827 = !DILocation(line: 391, column: 177, scope: !803)
!828 = !DILocation(line: 391, column: 155, scope: !803, atomGroup: 13, atomRank: 2)
!829 = !DILocalVariable(name: "s", arg: 1, scope: !830, file: !56, line: 8, type: !786)
!830 = distinct !DISubprogram(name: "MCP_Point", scope: !56, file: !56, line: 8, type: !831, scopeLine: 8, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !833, keyInstructions: true)
!831 = !DISubroutineType(types: !832)
!832 = !{!9, !786, !9, !9, !9}
!833 = !{!829, !834, !835, !836, !837, !838}
!834 = !DILocalVariable(name: "frame", arg: 2, scope: !830, file: !56, line: 8, type: !9)
!835 = !DILocalVariable(name: "beam", arg: 3, scope: !830, file: !56, line: 8, type: !9)
!836 = !DILocalVariable(name: "level", arg: 4, scope: !830, file: !56, line: 8, type: !9)
!837 = !DILocalVariable(name: "elapsed", scope: !830, file: !56, line: 9, type: !8)
!838 = !DILocalVariable(name: "now", scope: !830, file: !56, line: 9, type: !8)
!839 = !DILocation(line: 0, scope: !830, inlinedAt: !840)
!840 = distinct !DILocation(line: 391, column: 186, scope: !803)
!841 = !DILocation(line: 9, column: 20, scope: !830, inlinedAt: !840)
!842 = !DILocation(line: 9, column: 38, scope: !830, inlinedAt: !840)
!843 = !DILocation(line: 9, column: 36, scope: !830, inlinedAt: !840, atomGroup: 1, atomRank: 2)
!844 = !DILocation(line: 10, column: 12, scope: !845, inlinedAt: !840, atomGroup: 2, atomRank: 2)
!845 = distinct !DILexicalBlock(scope: !830, file: !56, line: 10, column: 5)
!846 = !DILocation(line: 10, column: 12, scope: !845, inlinedAt: !840, atomGroup: 2, atomRank: 1)
!847 = !DILocalVariable(name: "level", arg: 1, scope: !848, file: !56, line: 6, type: !9)
!848 = distinct !DISubprogram(name: "MCP_Rate", scope: !56, file: !56, line: 6, type: !849, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !851, keyInstructions: true)
!849 = !DISubroutineType(types: !850)
!850 = !{!9, !9}
!851 = !{!847}
!852 = !DILocation(line: 0, scope: !848, inlinedAt: !853)
!853 = distinct !DILocation(line: 10, column: 36, scope: !830, inlinedAt: !840)
!854 = !DILocation(line: 6, column: 44, scope: !848, inlinedAt: !853, atomGroup: 2, atomRank: 2)
!855 = !DILocation(line: 6, column: 39, scope: !848, inlinedAt: !853, atomGroup: 2, atomRank: 1)
!856 = !DILocation(line: 10, column: 35, scope: !830, inlinedAt: !840, atomGroup: 4, atomRank: 2)
!857 = !DILocation(line: 11, column: 12, scope: !858, inlinedAt: !840)
!858 = distinct !DILexicalBlock(scope: !830, file: !56, line: 11, column: 5)
!859 = !DILocation(line: 11, column: 8, scope: !858, inlinedAt: !840, atomGroup: 5, atomRank: 2)
!860 = !DILocation(line: 11, column: 8, scope: !858, inlinedAt: !840, atomGroup: 5, atomRank: 1)
!861 = !DILocation(line: 11, column: 33, scope: !830, inlinedAt: !840, atomGroup: 7, atomRank: 2)
!862 = !DILocation(line: 11, column: 48, scope: !863, inlinedAt: !840, atomGroup: 8, atomRank: 2)
!863 = distinct !DILexicalBlock(scope: !830, file: !56, line: 11, column: 41)
!864 = !DILocation(line: 11, column: 48, scope: !863, inlinedAt: !840, atomGroup: 8, atomRank: 1)
!865 = !DILocation(line: 11, scope: !830, inlinedAt: !840, atomGroup: 7, atomRank: 1)
!866 = !DILocation(line: 12, column: 2, scope: !830, inlinedAt: !840, atomGroup: 10, atomRank: 1)
!867 = !DILocation(line: 392, column: 1, scope: !794, atomGroup: 14, atomRank: 1)
!868 = !DISubprogram(name: "Port_NetActive", scope: !13, file: !13, line: 382, type: !869, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!869 = !DISubroutineType(types: !870)
!870 = !{!9}
!871 = !DISubprogram(name: "BattleReplay_IsActive", scope: !13, file: !13, line: 382, type: !869, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!872 = !DISubprogram(name: "BtlCharApi_IsInputInjected", scope: !13, file: !13, line: 382, type: !849, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!873 = !DISubprogram(name: "BtlCharApi_GetCpuLevel", scope: !13, file: !13, line: 389, type: !849, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!874 = distinct !DISubprogram(name: "BtlClash_UpdateA", scope: !13, file: !13, line: 403, type: !322, scopeLine: 403, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !875, keyInstructions: true)
!875 = !{!876, !877, !878, !879, !958, !959, !960, !961, !963, !964, !968, !969, !970, !971, !972, !973, !977, !978, !979, !980, !983}
!876 = !DILocalVariable(name: "state", arg: 1, scope: !874, file: !13, line: 403, type: !51)
!877 = !DILocalVariable(name: "a", scope: !874, file: !13, line: 404, type: !96)
!878 = !DILocalVariable(name: "b", scope: !874, file: !13, line: 405, type: !96)
!879 = !DILocalVariable(name: "roster", scope: !874, file: !13, line: 406, type: !880)
!880 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !881, size: 32)
!881 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagRoster", file: !114, line: 177, baseType: !882)
!882 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagRoster", file: !114, line: 163, size: 2336, elements: !883)
!883 = !{!884, !885, !886, !900, !901, !905, !906, !908, !917, !923, !924, !935, !936}
!884 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !882, file: !114, line: 164, baseType: !51, size: 32)
!885 = !DIDerivedType(tag: DW_TAG_member, name: "chars", scope: !882, file: !114, line: 165, baseType: !406, size: 32, offset: 32)
!886 = !DIDerivedType(tag: DW_TAG_member, name: "sounds", scope: !882, file: !114, line: 166, baseType: !887, size: 32, offset: 64)
!887 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !888, size: 32)
!888 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagSoundSet", file: !114, line: 54, baseType: !889)
!889 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagSoundSet", file: !114, line: 51, size: 416, elements: !890)
!890 = !{!891, !899}
!891 = !DIDerivedType(tag: DW_TAG_member, name: "slot", scope: !889, file: !114, line: 52, baseType: !892, size: 384)
!892 = !DICompositeType(tag: DW_TAG_array_type, baseType: !893, size: 384, elements: !145)
!893 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagSound", file: !114, line: 49, baseType: !894)
!894 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagSound", file: !114, line: 45, size: 96, elements: !895)
!895 = !{!896, !897, !898}
!896 = !DIDerivedType(tag: DW_TAG_member, name: "handle", scope: !894, file: !114, line: 46, baseType: !51, size: 32)
!897 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !894, file: !114, line: 47, baseType: !51, size: 32, offset: 32)
!898 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !894, file: !114, line: 48, baseType: !123, size: 8, offset: 64)
!899 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !889, file: !114, line: 53, baseType: !51, size: 32, offset: 384)
!900 = !DIDerivedType(tag: DW_TAG_member, name: "loopSounds", scope: !882, file: !114, line: 167, baseType: !887, size: 32, offset: 96)
!901 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !882, file: !114, line: 168, baseType: !902, size: 384, offset: 128)
!902 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 384, elements: !903)
!903 = !{!904}
!904 = !DISubrange(count: 48)
!905 = !DIDerivedType(tag: DW_TAG_member, name: "clashState", scope: !882, file: !114, line: 169, baseType: !51, size: 32, offset: 512)
!906 = !DIDerivedType(tag: DW_TAG_member, name: "unk44", scope: !882, file: !114, line: 170, baseType: !907, size: 96, offset: 544)
!907 = !DICompositeType(tag: DW_TAG_array_type, baseType: !123, size: 96, elements: !36)
!908 = !DIDerivedType(tag: DW_TAG_member, name: "clashA", scope: !882, file: !114, line: 171, baseType: !909, size: 256, offset: 640)
!909 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClashA", file: !114, line: 83, baseType: !910)
!910 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClashA", file: !114, line: 77, size: 256, elements: !911)
!911 = !{!912, !913, !914, !915, !916}
!912 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !910, file: !114, line: 78, baseType: !51, size: 32)
!913 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !910, file: !114, line: 79, baseType: !51, size: 32, offset: 32)
!914 = !DIDerivedType(tag: DW_TAG_member, name: "lead", scope: !910, file: !114, line: 80, baseType: !51, size: 32, offset: 64)
!915 = !DIDerivedType(tag: DW_TAG_member, name: "bias", scope: !910, file: !114, line: 81, baseType: !107, size: 32, offset: 96)
!916 = !DIDerivedType(tag: DW_TAG_member, name: "mid", scope: !910, file: !114, line: 82, baseType: !96, size: 128, offset: 128)
!917 = !DIDerivedType(tag: DW_TAG_member, name: "clashB", scope: !882, file: !114, line: 172, baseType: !918, size: 64, offset: 896)
!918 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClashB", file: !114, line: 89, baseType: !919)
!919 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClashB", file: !114, line: 86, size: 64, elements: !920)
!920 = !{!921, !922}
!921 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !919, file: !114, line: 87, baseType: !51, size: 32)
!922 = !DIDerivedType(tag: DW_TAG_member, name: "winner", scope: !919, file: !114, line: 88, baseType: !51, size: 32, offset: 32)
!923 = !DIDerivedType(tag: DW_TAG_member, name: "unk78", scope: !882, file: !114, line: 173, baseType: !144, size: 32, offset: 960)
!924 = !DIDerivedType(tag: DW_TAG_member, name: "clashC", scope: !882, file: !114, line: 174, baseType: !925, size: 224, offset: 992)
!925 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlClashC", file: !114, line: 100, baseType: !926)
!926 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlClashC", file: !114, line: 92, size: 224, elements: !927)
!927 = !{!928, !929, !930, !931, !932, !933, !934}
!928 = !DIDerivedType(tag: DW_TAG_member, name: "level", scope: !926, file: !114, line: 93, baseType: !51, size: 32)
!929 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !926, file: !114, line: 94, baseType: !51, size: 32, offset: 32)
!930 = !DIDerivedType(tag: DW_TAG_member, name: "path", scope: !926, file: !114, line: 95, baseType: !51, size: 32, offset: 64)
!931 = !DIDerivedType(tag: DW_TAG_member, name: "point", scope: !926, file: !114, line: 96, baseType: !51, size: 32, offset: 96)
!932 = !DIDerivedType(tag: DW_TAG_member, name: "hold", scope: !926, file: !114, line: 97, baseType: !51, size: 32, offset: 128)
!933 = !DIDerivedType(tag: DW_TAG_member, name: "pick", scope: !926, file: !114, line: 98, baseType: !51, size: 32, offset: 160)
!934 = !DIDerivedType(tag: DW_TAG_member, name: "prevPick", scope: !926, file: !114, line: 99, baseType: !51, size: 32, offset: 192)
!935 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !882, file: !114, line: 175, baseType: !181, size: 64, offset: 1216)
!936 = !DIDerivedType(tag: DW_TAG_member, name: "snd", scope: !882, file: !114, line: 176, baseType: !937, size: 1056, offset: 1280)
!937 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagSndReqList", file: !114, line: 74, baseType: !938)
!938 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagSndReqList", file: !114, line: 71, size: 1056, elements: !939)
!939 = !{!940, !957}
!940 = !DIDerivedType(tag: DW_TAG_member, name: "req", scope: !938, file: !114, line: 72, baseType: !941, size: 1024)
!941 = !DICompositeType(tag: DW_TAG_array_type, baseType: !942, size: 1024, elements: !145)
!942 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagSndReq", file: !114, line: 69, baseType: !943)
!943 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagSndReq", file: !114, line: 66, size: 256, elements: !944)
!944 = !{!945, !946}
!945 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !943, file: !114, line: 67, baseType: !96, size: 128)
!946 = !DIDerivedType(tag: DW_TAG_member, name: "p", scope: !943, file: !114, line: 68, baseType: !947, size: 128, offset: 128)
!947 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlFlagSndParam", file: !114, line: 63, baseType: !948)
!948 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlFlagSndParam", file: !114, line: 57, size: 128, elements: !949)
!949 = !{!950, !951, !952, !953, !956}
!950 = !DIDerivedType(tag: DW_TAG_member, name: "near", scope: !948, file: !114, line: 58, baseType: !107, size: 32)
!951 = !DIDerivedType(tag: DW_TAG_member, name: "far", scope: !948, file: !114, line: 59, baseType: !107, size: 32, offset: 32)
!952 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !948, file: !114, line: 60, baseType: !51, size: 32, offset: 64)
!953 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !948, file: !114, line: 61, baseType: !954, size: 8, offset: 96)
!954 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !6, line: 13, baseType: !955)
!955 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!956 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !948, file: !114, line: 62, baseType: !123, size: 8, offset: 104)
!957 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !938, file: !114, line: 73, baseType: !51, size: 32, offset: 1024)
!958 = !DILocalVariable(name: "chr0", scope: !874, file: !13, line: 407, type: !406)
!959 = !DILocalVariable(name: "chr1", scope: !874, file: !13, line: 408, type: !406)
!960 = !DILocalVariable(name: "count0", scope: !874, file: !13, line: 409, type: !51)
!961 = !DILocalVariable(name: "c", scope: !874, file: !13, line: 410, type: !962)
!962 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !909, size: 32)
!963 = !DILocalVariable(name: "count1", scope: !874, file: !13, line: 411, type: !51)
!964 = !DILocalVariable(name: "winner", scope: !965, file: !13, line: 493, type: !406)
!965 = distinct !DILexicalBlock(scope: !966, file: !13, line: 492, column: 28)
!966 = distinct !DILexicalBlock(scope: !967, file: !13, line: 492, column: 13)
!967 = distinct !DILexicalBlock(scope: !874, file: !13, line: 413, column: 20)
!968 = !DILocalVariable(name: "loser", scope: !965, file: !13, line: 494, type: !406)
!969 = !DILocalVariable(name: "flags", scope: !965, file: !13, line: 495, type: !51)
!970 = !DILocalVariable(name: "cls", scope: !965, file: !13, line: 496, type: !51)
!971 = !DILocalVariable(name: "loserCls", scope: !965, file: !13, line: 497, type: !51)
!972 = !DILocalVariable(name: "damage", scope: !965, file: !13, line: 498, type: !51)
!973 = !DILocalVariable(name: "__r2l37", scope: !974, file: !13, line: 518, type: !51)
!974 = distinct !DILexicalBlock(scope: !975, file: !13, line: 518, column: 18)
!975 = distinct !DILexicalBlock(scope: !976, file: !13, line: 517, column: 48)
!976 = distinct !DILexicalBlock(scope: !965, file: !13, line: 517, column: 17)
!977 = !DILocalVariable(name: "__r2l38", scope: !974, file: !13, line: 518, type: !51)
!978 = !DILocalVariable(name: "__r2l39", scope: !974, file: !13, line: 518, type: !406)
!979 = !DILocalVariable(name: "__r2l40", scope: !974, file: !13, line: 518, type: !406)
!980 = !DILocalVariable(name: "__r2l41", scope: !981, file: !13, line: 526, type: !9)
!981 = distinct !DILexicalBlock(scope: !982, file: !13, line: 526, column: 27)
!982 = distinct !DILexicalBlock(scope: !976, file: !13, line: 524, column: 20)
!983 = !DILocalVariable(name: "__r2l42", scope: !981, file: !13, line: 526, type: !51)
!984 = distinct !DIAssignID()
!985 = !DILocation(line: 0, scope: !874)
!986 = distinct !DIAssignID()
!987 = !DILocation(line: 404, column: 5, scope: !874)
!988 = !DILocation(line: 405, column: 5, scope: !874)
!989 = !DILocation(line: 406, column: 45, scope: !874, atomGroup: 1, atomRank: 2)
!990 = !DILocation(line: 407, column: 52, scope: !874)
!991 = !DILocation(line: 407, column: 40, scope: !874, atomGroup: 2, atomRank: 3)
!992 = !DILocation(line: 407, column: 40, scope: !874, atomGroup: 2, atomRank: 2)
!993 = !DILocation(line: 408, column: 52, scope: !874)
!994 = !DILocation(line: 408, column: 40, scope: !874, atomGroup: 3, atomRank: 3)
!995 = !DILocation(line: 408, column: 40, scope: !874, atomGroup: 3, atomRank: 2)
!996 = !DILocation(line: 409, column: 46, scope: !874)
!997 = !DILocalVariable(name: "c", arg: 1, scope: !998, file: !13, line: 395, type: !112)
!998 = distinct !DISubprogram(name: "port_clash_count", scope: !13, file: !13, line: 395, type: !999, scopeLine: 395, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1001, keyInstructions: true)
!999 = !DISubroutineType(types: !1000)
!1000 = !{!9, !112, !9, !9}
!1001 = !{!997, !1002, !1003, !1004}
!1002 = !DILocalVariable(name: "n", arg: 2, scope: !998, file: !13, line: 395, type: !9)
!1003 = !DILocalVariable(name: "beam", arg: 3, scope: !998, file: !13, line: 395, type: !9)
!1004 = !DILocalVariable(name: "x", scope: !998, file: !13, line: 395, type: !9)
!1005 = !DILocation(line: 0, scope: !998, inlinedAt: !1006)
!1006 = distinct !DILocation(line: 409, column: 18, scope: !874)
!1007 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1006)
!1008 = distinct !DILexicalBlock(scope: !998, file: !13, line: 395, column: 67)
!1009 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1006, atomGroup: 1, atomRank: 2)
!1010 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1006, atomGroup: 1, atomRank: 1)
!1011 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1006)
!1012 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1006, atomGroup: 2, atomRank: 2)
!1013 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1006, atomGroup: 2, atomRank: 1)
!1014 = !DILocation(line: 396, column: 35, scope: !1015, inlinedAt: !1006)
!1015 = distinct !DILexicalBlock(scope: !998, file: !13, line: 396, column: 5)
!1016 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1006)
!1017 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1006, atomGroup: 4, atomRank: 2)
!1018 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1006, atomGroup: 4, atomRank: 1)
!1019 = !DILocation(line: 396, column: 45, scope: !1020, inlinedAt: !1006, atomGroup: 5, atomRank: 2)
!1020 = distinct !DILexicalBlock(scope: !1015, file: !13, line: 396, column: 42)
!1021 = !DILocation(line: 396, column: 140, scope: !1022, inlinedAt: !1006, atomGroup: 6, atomRank: 1)
!1022 = distinct !DILexicalBlock(scope: !1020, file: !13, line: 396, column: 139)
!1023 = !DILocation(line: 396, column: 153, scope: !1024, inlinedAt: !1006, atomGroup: 8, atomRank: 1)
!1024 = distinct !DILexicalBlock(scope: !1020, file: !13, line: 396, column: 152)
!1025 = !DILocation(line: 396, column: 172, scope: !1020, inlinedAt: !1006)
!1026 = !DILocation(line: 396, column: 185, scope: !1020, inlinedAt: !1006)
!1027 = !DILocation(line: 396, column: 184, scope: !1020, inlinedAt: !1006)
!1028 = !DILocation(line: 396, column: 186, scope: !1020, inlinedAt: !1006, atomGroup: 10, atomRank: 3)
!1029 = !DILocation(line: 396, column: 166, scope: !1020, inlinedAt: !1006, atomGroup: 10, atomRank: 2)
!1030 = !DILocation(line: 396, column: 192, scope: !1020, inlinedAt: !1006)
!1031 = !DILocation(line: 397, column: 29, scope: !998, inlinedAt: !1006)
!1032 = !DILocation(line: 397, column: 9, scope: !998, inlinedAt: !1006, atomGroup: 11, atomRank: 2)
!1033 = !DILocation(line: 397, column: 2, scope: !998, inlinedAt: !1006, atomGroup: 11, atomRank: 1)
!1034 = !DILocation(line: 410, column: 45, scope: !874, atomGroup: 5, atomRank: 2)
!1035 = !DILocation(line: 411, column: 46, scope: !874)
!1036 = !DILocation(line: 0, scope: !998, inlinedAt: !1037)
!1037 = distinct !DILocation(line: 411, column: 18, scope: !874)
!1038 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1037)
!1039 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1037, atomGroup: 1, atomRank: 2)
!1040 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1037, atomGroup: 1, atomRank: 1)
!1041 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1037)
!1042 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1037, atomGroup: 2, atomRank: 2)
!1043 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1037, atomGroup: 2, atomRank: 1)
!1044 = !DILocation(line: 396, column: 35, scope: !1015, inlinedAt: !1037)
!1045 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1037)
!1046 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1037, atomGroup: 4, atomRank: 2)
!1047 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1037, atomGroup: 4, atomRank: 1)
!1048 = !DILocation(line: 396, column: 45, scope: !1020, inlinedAt: !1037, atomGroup: 5, atomRank: 2)
!1049 = !DILocation(line: 396, column: 140, scope: !1022, inlinedAt: !1037, atomGroup: 6, atomRank: 1)
!1050 = !DILocation(line: 396, column: 153, scope: !1024, inlinedAt: !1037, atomGroup: 8, atomRank: 1)
!1051 = !DILocation(line: 396, column: 172, scope: !1020, inlinedAt: !1037)
!1052 = !DILocation(line: 396, column: 185, scope: !1020, inlinedAt: !1037)
!1053 = !DILocation(line: 396, column: 184, scope: !1020, inlinedAt: !1037)
!1054 = !DILocation(line: 396, column: 186, scope: !1020, inlinedAt: !1037, atomGroup: 10, atomRank: 3)
!1055 = !DILocation(line: 396, column: 166, scope: !1020, inlinedAt: !1037, atomGroup: 10, atomRank: 2)
!1056 = !DILocation(line: 396, column: 192, scope: !1020, inlinedAt: !1037)
!1057 = !DILocation(line: 397, column: 29, scope: !998, inlinedAt: !1037)
!1058 = !DILocation(line: 397, column: 9, scope: !998, inlinedAt: !1037, atomGroup: 11, atomRank: 2)
!1059 = !DILocation(line: 397, column: 2, scope: !998, inlinedAt: !1037, atomGroup: 11, atomRank: 1)
!1060 = !DILocation(line: 413, column: 5, scope: !874, atomGroup: 7, atomRank: 1)
!1061 = !DILocation(line: 415, column: 18, scope: !967, atomGroup: 8, atomRank: 1)
!1062 = !DILocation(line: 416, column: 12, scope: !967)
!1063 = !DILocation(line: 416, column: 17, scope: !967, atomGroup: 9, atomRank: 1)
!1064 = !DILocation(line: 419, column: 37, scope: !967)
!1065 = !DILocalVariable(name: "owner", arg: 1, scope: !1066, file: !13, line: 372, type: !51)
!1066 = distinct !DISubprogram(name: "port_beam_audio_begin", scope: !13, file: !13, line: 372, type: !364, scopeLine: 372, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1067, keyInstructions: true)
!1067 = !{!1065}
!1068 = !DILocation(line: 0, scope: !1066, inlinedAt: !1069)
!1069 = distinct !DILocation(line: 419, column: 9, scope: !967)
!1070 = !DILocation(line: 371, column: 83, scope: !1071, inlinedAt: !1075)
!1071 = distinct !DILexicalBlock(scope: !1072, file: !13, line: 371, column: 83)
!1072 = distinct !DISubprogram(name: "port_beam_audio_end", scope: !13, file: !13, line: 371, type: !1073, scopeLine: 371, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, keyInstructions: true)
!1073 = !DISubroutineType(types: !1074)
!1074 = !{null}
!1075 = distinct !DILocation(line: 375, column: 2, scope: !1066, inlinedAt: !1069)
!1076 = !DILocation(line: 371, column: 101, scope: !1071, inlinedAt: !1075, atomGroup: 1, atomRank: 2)
!1077 = !DILocation(line: 371, column: 101, scope: !1071, inlinedAt: !1075, atomGroup: 1, atomRank: 1)
!1078 = !DILocation(line: 371, column: 105, scope: !1071, inlinedAt: !1075)
!1079 = !DILocation(line: 371, column: 165, scope: !1072, inlinedAt: !1075, atomGroup: 2, atomRank: 1)
!1080 = !DILocation(line: 375, column: 27, scope: !1081, inlinedAt: !1069)
!1081 = distinct !DILexicalBlock(scope: !1066, file: !13, line: 375, column: 27)
!1082 = !DILocation(line: 375, column: 27, scope: !1081, inlinedAt: !1069, atomGroup: 1, atomRank: 2)
!1083 = !DILocation(line: 375, column: 43, scope: !1081, inlinedAt: !1069, atomGroup: 1, atomRank: 1)
!1084 = !DILocation(line: 375, column: 45, scope: !1081, inlinedAt: !1069)
!1085 = !DILocation(line: 375, column: 45, scope: !1081, inlinedAt: !1069, atomGroup: 2, atomRank: 2)
!1086 = !DILocation(line: 375, column: 43, scope: !1081, inlinedAt: !1069, atomGroup: 2, atomRank: 1)
!1087 = !DILocation(line: 376, column: 31, scope: !1066, inlinedAt: !1069, atomGroup: 5, atomRank: 2)
!1088 = !DILocation(line: 376, column: 21, scope: !1066, inlinedAt: !1069, atomGroup: 5, atomRank: 1)
!1089 = !DILocation(line: 376, column: 20, scope: !1066, inlinedAt: !1069, atomGroup: 4, atomRank: 1)
!1090 = !DILocation(line: 376, column: 42, scope: !1066, inlinedAt: !1069)
!1091 = !DILocation(line: 377, column: 1, scope: !1066, inlinedAt: !1069)
!1092 = !DILocation(line: 420, column: 18, scope: !1093)
!1093 = distinct !DILexicalBlock(scope: !967, file: !13, line: 420, column: 12)
!1094 = !DILocation(line: 420, column: 24, scope: !1093, atomGroup: 11, atomRank: 2)
!1095 = !DILocation(line: 420, column: 24, scope: !1093, atomGroup: 11, atomRank: 1)
!1096 = !DILocation(line: 420, column: 71, scope: !1097)
!1097 = distinct !DILexicalBlock(scope: !1093, file: !13, line: 420, column: 28)
!1098 = !DILocation(line: 420, column: 102, scope: !1097)
!1099 = !DILocation(line: 423, column: 9, scope: !1093)
!1100 = !DILocation(line: 426, column: 16, scope: !1101)
!1101 = distinct !DILexicalBlock(scope: !967, file: !13, line: 426, column: 13)
!1102 = !DILocation(line: 426, column: 22, scope: !1101, atomGroup: 13, atomRank: 2)
!1103 = !DILocation(line: 426, column: 22, scope: !1101, atomGroup: 13, atomRank: 1)
!1104 = !DILocation(line: 427, column: 13, scope: !1105)
!1105 = distinct !DILexicalBlock(scope: !1101, file: !13, line: 426, column: 28)
!1106 = !DILocation(line: 429, column: 16, scope: !1107)
!1107 = distinct !DILexicalBlock(scope: !967, file: !13, line: 429, column: 13)
!1108 = !DILocation(line: 428, column: 9, scope: !1105)
!1109 = !DILocation(line: 429, column: 22, scope: !1107, atomGroup: 14, atomRank: 2)
!1110 = !DILocation(line: 429, column: 22, scope: !1107, atomGroup: 14, atomRank: 1)
!1111 = !DILocation(line: 430, column: 13, scope: !1112)
!1112 = distinct !DILexicalBlock(scope: !1107, file: !13, line: 429, column: 31)
!1113 = !DILocation(line: 432, column: 16, scope: !1114)
!1114 = distinct !DILexicalBlock(scope: !967, file: !13, line: 432, column: 13)
!1115 = !DILocation(line: 431, column: 9, scope: !1112)
!1116 = !DILocation(line: 432, column: 22, scope: !1114, atomGroup: 15, atomRank: 2)
!1117 = !DILocation(line: 432, column: 22, scope: !1114, atomGroup: 15, atomRank: 1)
!1118 = !DILocation(line: 433, column: 34, scope: !1119)
!1119 = distinct !DILexicalBlock(scope: !1114, file: !13, line: 432, column: 30)
!1120 = !DILocation(line: 433, column: 13, scope: !1119)
!1121 = !DILocation(line: 434, column: 9, scope: !1119)
!1122 = !DILocation(line: 434, column: 29, scope: !1123, atomGroup: 16, atomRank: 2)
!1123 = distinct !DILexicalBlock(scope: !1114, file: !13, line: 434, column: 20)
!1124 = !DILocation(line: 434, column: 29, scope: !1123, atomGroup: 16, atomRank: 1)
!1125 = !DILocation(line: 435, column: 34, scope: !1126)
!1126 = distinct !DILexicalBlock(scope: !1123, file: !13, line: 434, column: 37)
!1127 = !DILocation(line: 435, column: 13, scope: !1126)
!1128 = !DILocation(line: 436, column: 9, scope: !1126)
!1129 = !DILocation(line: 437, column: 24, scope: !1130, atomGroup: 17, atomRank: 2)
!1130 = distinct !DILexicalBlock(scope: !1131, file: !13, line: 437, column: 17)
!1131 = distinct !DILexicalBlock(scope: !1123, file: !13, line: 436, column: 16)
!1132 = !DILocation(line: 437, column: 24, scope: !1130, atomGroup: 17, atomRank: 1)
!1133 = !DILocation(line: 438, column: 20, scope: !1134)
!1134 = distinct !DILexicalBlock(scope: !1130, file: !13, line: 437, column: 34)
!1135 = !DILocation(line: 438, column: 24, scope: !1134)
!1136 = !DILocation(line: 438, column: 24, scope: !1134, atomGroup: 18, atomRank: 2)
!1137 = !DILocation(line: 438, column: 24, scope: !1134, atomGroup: 18, atomRank: 1)
!1138 = !DILocation(line: 439, column: 13, scope: !1134)
!1139 = !DILocation(line: 440, column: 24, scope: !1140, atomGroup: 19, atomRank: 2)
!1140 = distinct !DILexicalBlock(scope: !1131, file: !13, line: 440, column: 17)
!1141 = !DILocation(line: 440, column: 24, scope: !1140, atomGroup: 19, atomRank: 1)
!1142 = !DILocation(line: 441, column: 20, scope: !1143)
!1143 = distinct !DILexicalBlock(scope: !1140, file: !13, line: 440, column: 34)
!1144 = !DILocation(line: 441, column: 24, scope: !1143)
!1145 = !DILocation(line: 441, column: 24, scope: !1143, atomGroup: 20, atomRank: 2)
!1146 = !DILocation(line: 441, column: 24, scope: !1143, atomGroup: 20, atomRank: 1)
!1147 = !DILocation(line: 442, column: 13, scope: !1143)
!1148 = !DILocation(line: 443, column: 20, scope: !1149)
!1149 = distinct !DILexicalBlock(scope: !1131, file: !13, line: 443, column: 17)
!1150 = !DILocation(line: 443, column: 25, scope: !1149, atomGroup: 21, atomRank: 2)
!1151 = !DILocation(line: 443, column: 25, scope: !1149, atomGroup: 21, atomRank: 1)
!1152 = !DILocation(line: 444, column: 38, scope: !1153)
!1153 = distinct !DILexicalBlock(scope: !1149, file: !13, line: 443, column: 45)
!1154 = !DILocation(line: 444, column: 17, scope: !1153)
!1155 = !DILocation(line: 445, column: 13, scope: !1153)
!1156 = !DILocation(line: 445, column: 38, scope: !1157, atomGroup: 22, atomRank: 2)
!1157 = distinct !DILexicalBlock(scope: !1149, file: !13, line: 445, column: 24)
!1158 = !DILocation(line: 445, column: 38, scope: !1157, atomGroup: 22, atomRank: 1)
!1159 = !DILocation(line: 446, column: 38, scope: !1160)
!1160 = distinct !DILexicalBlock(scope: !1157, file: !13, line: 445, column: 49)
!1161 = !DILocation(line: 446, column: 17, scope: !1160)
!1162 = !DILocation(line: 447, column: 13, scope: !1160)
!1163 = !DILocation(line: 448, column: 40, scope: !1164)
!1164 = distinct !DILexicalBlock(scope: !1157, file: !13, line: 447, column: 20)
!1165 = !DILocation(line: 448, column: 36, scope: !1164)
!1166 = !DILocation(line: 448, column: 17, scope: !1164)
!1167 = !DILocation(line: 451, column: 17, scope: !967)
!1168 = !DILocation(line: 451, column: 17, scope: !967, atomGroup: 23, atomRank: 2)
!1169 = !DILocation(line: 451, column: 17, scope: !967, atomGroup: 23, atomRank: 1)
!1170 = !DILocalVariable(name: "beam", arg: 1, scope: !1171, file: !13, line: 393, type: !9)
!1171 = distinct !DISubprogram(name: "port_clash_scale", scope: !13, file: !13, line: 393, type: !849, scopeLine: 393, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1172, keyInstructions: true)
!1172 = !{!1170, !1173}
!1173 = !DILocalVariable(name: "x", scope: !1171, file: !13, line: 393, type: !9)
!1174 = !DILocation(line: 0, scope: !1171, inlinedAt: !1175)
!1175 = distinct !DILocation(line: 452, column: 30, scope: !1176)
!1176 = distinct !DILexicalBlock(scope: !967, file: !13, line: 452, column: 13)
!1177 = !DILocation(line: 393, column: 48, scope: !1178, inlinedAt: !1175)
!1178 = distinct !DILexicalBlock(scope: !1171, file: !13, line: 393, column: 48)
!1179 = !DILocation(line: 393, column: 48, scope: !1178, inlinedAt: !1175, atomGroup: 1, atomRank: 2)
!1180 = !DILocation(line: 393, column: 64, scope: !1178, inlinedAt: !1175, atomGroup: 1, atomRank: 1)
!1181 = !DILocation(line: 393, column: 66, scope: !1178, inlinedAt: !1175)
!1182 = !DILocation(line: 393, column: 66, scope: !1178, inlinedAt: !1175, atomGroup: 2, atomRank: 2)
!1183 = !DILocation(line: 393, column: 64, scope: !1178, inlinedAt: !1175, atomGroup: 2, atomRank: 1)
!1184 = !DILocation(line: 393, column: 101, scope: !1171, inlinedAt: !1175, atomGroup: 4, atomRank: 2)
!1185 = !DILocation(line: 393, column: 176, scope: !1171, inlinedAt: !1175, atomGroup: 6, atomRank: 2)
!1186 = !DILocation(line: 393, column: 175, scope: !1171, inlinedAt: !1175, atomGroup: 6, atomRank: 1)
!1187 = !DILocation(line: 452, column: 29, scope: !1176)
!1188 = !DILocation(line: 393, column: 168, scope: !1171, inlinedAt: !1175, atomGroup: 5, atomRank: 1)
!1189 = !DILocation(line: 393, scope: !1171, inlinedAt: !1175, atomGroup: 3, atomRank: 1)
!1190 = !DILocation(line: 452, column: 22, scope: !1176, atomGroup: 24, atomRank: 2)
!1191 = !DILocation(line: 452, column: 22, scope: !1176, atomGroup: 24, atomRank: 1)
!1192 = !DILocation(line: 453, column: 22, scope: !1193, atomGroup: 25, atomRank: 1)
!1193 = distinct !DILexicalBlock(scope: !1176, file: !13, line: 452, column: 51)
!1194 = !DILocation(line: 455, column: 9, scope: !1193)
!1195 = !DILocation(line: 458, column: 16, scope: !1196)
!1196 = distinct !DILexicalBlock(scope: !967, file: !13, line: 458, column: 13)
!1197 = !DILocation(line: 458, column: 22, scope: !1196, atomGroup: 28, atomRank: 2)
!1198 = !DILocation(line: 458, column: 22, scope: !1196, atomGroup: 28, atomRank: 1)
!1199 = !DILocation(line: 459, column: 20, scope: !1200)
!1200 = distinct !DILexicalBlock(scope: !1201, file: !13, line: 459, column: 17)
!1201 = distinct !DILexicalBlock(scope: !1196, file: !13, line: 458, column: 28)
!1202 = !DILocation(line: 459, column: 25, scope: !1200, atomGroup: 29, atomRank: 2)
!1203 = !DILocation(line: 459, column: 25, scope: !1200, atomGroup: 29, atomRank: 1)
!1204 = !DILocation(line: 460, column: 27, scope: !1205)
!1205 = distinct !DILexicalBlock(scope: !1200, file: !13, line: 459, column: 31)
!1206 = !DILocation(line: 460, column: 27, scope: !1205, atomGroup: 30, atomRank: 2)
!1207 = !DILocation(line: 460, column: 25, scope: !1205, atomGroup: 30, atomRank: 1)
!1208 = !DILocation(line: 461, column: 13, scope: !1205)
!1209 = !DILocation(line: 462, column: 20, scope: !1210)
!1210 = distinct !DILexicalBlock(scope: !1201, file: !13, line: 462, column: 17)
!1211 = !DILocation(line: 462, column: 25, scope: !1210, atomGroup: 31, atomRank: 2)
!1212 = !DILocation(line: 0, scope: !1210)
!1213 = !DILocation(line: 468, column: 16, scope: !1214)
!1214 = distinct !DILexicalBlock(scope: !967, file: !13, line: 468, column: 13)
!1215 = !DILocation(line: 468, column: 21, scope: !1214, atomGroup: 32, atomRank: 2)
!1216 = !DILocation(line: 468, column: 21, scope: !1214, atomGroup: 32, atomRank: 1)
!1217 = !DILocation(line: 0, scope: !1214)
!1218 = !DILocation(line: 473, column: 17, scope: !967)
!1219 = !DILocation(line: 473, column: 17, scope: !967, atomGroup: 33, atomRank: 2)
!1220 = !DILocation(line: 474, column: 22, scope: !1221, atomGroup: 34, atomRank: 2)
!1221 = distinct !DILexicalBlock(scope: !967, file: !13, line: 474, column: 13)
!1222 = !DILocation(line: 474, column: 22, scope: !1221, atomGroup: 34, atomRank: 1)
!1223 = !DILocation(line: 0, scope: !1221)
!1224 = !DILocation(line: 480, column: 16, scope: !1225)
!1225 = distinct !DILexicalBlock(scope: !967, file: !13, line: 480, column: 13)
!1226 = !DILocation(line: 480, column: 21, scope: !1225, atomGroup: 38, atomRank: 2)
!1227 = !DILocation(line: 480, column: 21, scope: !1225, atomGroup: 38, atomRank: 1)
!1228 = !DILocation(line: 0, scope: !1225)
!1229 = !DILocation(line: 485, column: 32, scope: !967)
!1230 = !DILocation(line: 485, column: 28, scope: !967)
!1231 = !DILocation(line: 485, column: 40, scope: !967)
!1232 = !DILocation(line: 485, column: 9, scope: !967)
!1233 = !DILocation(line: 486, column: 30, scope: !1234)
!1234 = distinct !DILexicalBlock(scope: !967, file: !13, line: 486, column: 13)
!1235 = !DILocation(line: 486, column: 13, scope: !1234)
!1236 = !DILocation(line: 486, column: 36, scope: !1234, atomGroup: 41, atomRank: 2)
!1237 = !DILocation(line: 486, column: 36, scope: !1234, atomGroup: 41, atomRank: 1)
!1238 = !DILocation(line: 487, column: 22, scope: !1239, atomGroup: 42, atomRank: 1)
!1239 = distinct !DILexicalBlock(scope: !1234, file: !13, line: 486, column: 45)
!1240 = !DILocation(line: 489, column: 9, scope: !1239)
!1241 = !DILocation(line: 492, column: 16, scope: !966)
!1242 = !DILocation(line: 492, column: 22, scope: !966, atomGroup: 45, atomRank: 2)
!1243 = !DILocation(line: 492, column: 22, scope: !966, atomGroup: 45, atomRank: 1)
!1244 = !DILocation(line: 0, scope: !965)
!1245 = !DILocation(line: 502, column: 22, scope: !1246)
!1246 = distinct !DILexicalBlock(scope: !965, file: !13, line: 502, column: 17)
!1247 = !DILocation(line: 502, column: 27, scope: !1246, atomGroup: 49, atomRank: 2)
!1248 = !DILocation(line: 502, column: 17, scope: !1246, atomGroup: 49, atomRank: 1)
!1249 = !DILocation(line: 503, column: 29, scope: !1250, atomGroup: 50, atomRank: 2)
!1250 = distinct !DILexicalBlock(scope: !1251, file: !13, line: 503, column: 21)
!1251 = distinct !DILexicalBlock(scope: !1246, file: !13, line: 502, column: 33)
!1252 = !DILocation(line: 503, column: 29, scope: !1250, atomGroup: 50, atomRank: 1)
!1253 = !DILocation(line: 506, column: 28, scope: !1254)
!1254 = distinct !DILexicalBlock(scope: !1250, file: !13, line: 506, column: 28)
!1255 = !DILocation(line: 506, column: 48, scope: !1254, atomGroup: 53, atomRank: 2)
!1256 = !DILocation(line: 506, column: 48, scope: !1254, atomGroup: 53, atomRank: 1)
!1257 = !DILocation(line: 511, column: 42, scope: !965)
!1258 = !DILocation(line: 511, column: 19, scope: !965, atomGroup: 56, atomRank: 2)
!1259 = !DILocation(line: 512, column: 47, scope: !965)
!1260 = !DILocation(line: 512, column: 24, scope: !965, atomGroup: 57, atomRank: 2)
!1261 = !DILocation(line: 513, column: 13, scope: !965)
!1262 = !DILocation(line: 514, column: 13, scope: !965)
!1263 = !DILocation(line: 516, column: 77, scope: !965)
!1264 = !DILocation(line: 516, column: 91, scope: !965)
!1265 = !DILocation(line: 516, column: 39, scope: !965)
!1266 = !DILocation(line: 516, column: 13, scope: !965)
!1267 = !DILocation(line: 517, column: 17, scope: !976)
!1268 = !DILocation(line: 517, column: 17, scope: !976, atomGroup: 58, atomRank: 2)
!1269 = !DILocation(line: 517, column: 17, scope: !976, atomGroup: 58, atomRank: 1)
!1270 = !DILocation(line: 518, column: 43, scope: !974, atomGroup: 59, atomRank: 2)
!1271 = !DILocation(line: 0, scope: !974)
!1272 = !DILocation(line: 518, column: 168, scope: !974)
!1273 = !DILocation(line: 520, column: 91, scope: !1274)
!1274 = distinct !DILexicalBlock(scope: !975, file: !13, line: 520, column: 17)
!1275 = !DILocation(line: 520, column: 105, scope: !1274)
!1276 = !DILocation(line: 520, column: 61, scope: !1274)
!1277 = !DILocation(line: 522, column: 17, scope: !975)
!1278 = !DILocation(line: 523, column: 41, scope: !975)
!1279 = !DILocation(line: 524, column: 13, scope: !975)
!1280 = !DILocation(line: 525, column: 26, scope: !982, atomGroup: 63, atomRank: 2)
!1281 = !DILocation(line: 526, column: 52, scope: !981)
!1282 = !DILocation(line: 526, column: 93, scope: !981, atomGroup: 65, atomRank: 2)
!1283 = !DILocation(line: 0, scope: !981)
!1284 = !DILocalVariable(name: "a", arg: 1, scope: !1285, file: !1286, line: 6, type: !9)
!1285 = distinct !DISubprogram(name: "MD_Add", scope: !1286, file: !1286, line: 6, type: !1287, scopeLine: 6, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1289, keyInstructions: true)
!1286 = !DIFile(filename: "port/include/mod_damage_safe.h", directory: "/tmp/bt3-base-armadura-rayos-20261209")
!1287 = !DISubroutineType(types: !1288)
!1288 = !{!9, !9, !9}
!1289 = !{!1284, !1290}
!1290 = !DILocalVariable(name: "b", arg: 2, scope: !1285, file: !1286, line: 6, type: !9)
!1291 = !DILocation(line: 0, scope: !1285, inlinedAt: !1292)
!1292 = distinct !DILocation(line: 526, column: 130, scope: !981)
!1293 = !DILocalVariable(name: "v", arg: 1, scope: !1294, file: !1286, line: 5, type: !8)
!1294 = distinct !DISubprogram(name: "MD_Clamp", scope: !1286, file: !1286, line: 5, type: !1295, scopeLine: 5, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1297, keyInstructions: true)
!1295 = !DISubroutineType(types: !1296)
!1296 = !{!9, !8}
!1297 = !{!1293}
!1298 = !DILocation(line: 0, scope: !1294, inlinedAt: !1299)
!1299 = distinct !DILocation(line: 6, column: 39, scope: !1285, inlinedAt: !1292)
!1300 = !DILocation(line: 5, column: 41, scope: !1294, inlinedAt: !1299, atomGroup: 2, atomRank: 1)
!1301 = !DILocation(line: 527, column: 17, scope: !982, atomGroup: 67, atomRank: 1)
!1302 = !DILocation(line: 539, column: 107, scope: !1303)
!1303 = distinct !DILexicalBlock(scope: !982, file: !13, line: 539, column: 17)
!1304 = !DILocation(line: 539, column: 72, scope: !1303, atomGroup: 74, atomRank: 2)
!1305 = !DILocation(line: 541, column: 17, scope: !982)
!1306 = !DILocation(line: 546, column: 50, scope: !1307)
!1307 = distinct !DILexicalBlock(scope: !982, file: !13, line: 545, column: 17)
!1308 = !DILocation(line: 546, column: 64, scope: !1307)
!1309 = !DILocation(line: 546, column: 76, scope: !1307)
!1310 = !DILocation(line: 546, column: 18, scope: !1307)
!1311 = !DILocation(line: 548, column: 17, scope: !982)
!1312 = !DILocation(line: 549, column: 17, scope: !982)
!1313 = !DILocation(line: 551, column: 61, scope: !1314)
!1314 = distinct !DILexicalBlock(scope: !982, file: !13, line: 551, column: 17)
!1315 = !DILocation(line: 0, scope: !976)
!1316 = !DILocation(line: 555, column: 13, scope: !965)
!1317 = !DILocation(line: 556, column: 33, scope: !965, atomGroup: 75, atomRank: 2)
!1318 = !DILocation(line: 556, column: 16, scope: !965)
!1319 = !DILocation(line: 556, column: 23, scope: !965, atomGroup: 75, atomRank: 1)
!1320 = !DILocation(line: 558, column: 51, scope: !965)
!1321 = !DILocation(line: 558, column: 66, scope: !965)
!1322 = !DILocation(line: 558, column: 13, scope: !965)
!1323 = !DILocation(line: 560, column: 9, scope: !965)
!1324 = !DILocation(line: 561, column: 16, scope: !1325)
!1325 = distinct !DILexicalBlock(scope: !967, file: !13, line: 561, column: 13)
!1326 = !DILocation(line: 561, column: 26, scope: !1325)
!1327 = !DILocation(line: 561, column: 23, scope: !1325, atomGroup: 76, atomRank: 2)
!1328 = !DILocation(line: 561, column: 23, scope: !1325, atomGroup: 76, atomRank: 1)
!1329 = !DILocation(line: 0, scope: !1325)
!1330 = !DILocation(line: 566, column: 12, scope: !967)
!1331 = !DILocation(line: 566, column: 17, scope: !967, atomGroup: 77, atomRank: 1)
!1332 = !DILocation(line: 568, column: 9, scope: !967, atomGroup: 79, atomRank: 1)
!1333 = !DILocation(line: 570, column: 36, scope: !874)
!1334 = !DILocation(line: 0, scope: !750, inlinedAt: !1335)
!1335 = distinct !DILocation(line: 570, column: 15, scope: !874)
!1336 = !DILocation(line: 364, column: 13, scope: !750, inlinedAt: !1335)
!1337 = !DILocation(line: 364, column: 18, scope: !750, inlinedAt: !1335, atomGroup: 1, atomRank: 2)
!1338 = !DILocation(line: 0, scope: !755, inlinedAt: !1335)
!1339 = !DILocation(line: 366, column: 124, scope: !755, inlinedAt: !1335)
!1340 = !DILocation(line: 366, column: 143, scope: !755, inlinedAt: !1335)
!1341 = !DILocation(line: 366, column: 121, scope: !755, inlinedAt: !1335, atomGroup: 5, atomRank: 2)
!1342 = !DILocation(line: 366, column: 162, scope: !755, inlinedAt: !1335, atomGroup: 2, atomRank: 2)
!1343 = !DILocation(line: 570, column: 8, scope: !874)
!1344 = !DILocation(line: 570, column: 13, scope: !874, atomGroup: 80, atomRank: 1)
!1345 = !DILocation(line: 571, column: 27, scope: !874)
!1346 = !DILocation(line: 571, column: 5, scope: !874)
!1347 = !DILocation(line: 572, column: 27, scope: !874)
!1348 = !DILocation(line: 572, column: 5, scope: !874)
!1349 = !DILocation(line: 573, column: 19, scope: !874)
!1350 = !DILocation(line: 573, column: 15, scope: !874)
!1351 = !DILocation(line: 573, column: 35, scope: !874)
!1352 = !DILocation(line: 573, column: 40, scope: !874)
!1353 = !DILocation(line: 573, column: 56, scope: !874)
!1354 = !DILocation(line: 573, column: 5, scope: !874)
!1355 = !DILocation(line: 575, column: 1, scope: !874)
!1356 = !DILocation(line: 574, column: 5, scope: !874, atomGroup: 82, atomRank: 1)
!1357 = !DISubprogram(name: "StreamSe_PlayDefault", scope: !13, file: !13, line: 420, type: !319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1358 = !DISubprogram(name: "BtlCharSnd_PlayStream", scope: !114, file: !114, line: 213, type: !1359, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1359 = !DISubroutineType(types: !1360)
!1360 = !{null, !112, !51}
!1361 = !DISubprogram(name: "BtlChar_PlayVoice", scope: !13, file: !13, line: 28, type: !1359, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1362 = !DISubprogram(name: "BtlChar_FrameMod", scope: !13, file: !13, line: 26, type: !322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1363 = !DISubprogram(name: "BtlAct_GetCurrentClass", scope: !13, file: !13, line: 37, type: !400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1364 = !DISubprogram(name: "Port_PowerArmorProtectsFinish", scope: !13, file: !13, line: 515, type: !1287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1365 = !DISubprogram(name: "BtlSuper_IsThrow", scope: !13, file: !13, line: 46, type: !1366, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1366 = !DISubroutineType(types: !1367)
!1367 = !{!51, !112, !51}
!1368 = !DISubprogram(name: "BtlSuper_GetFlags", scope: !13, file: !13, line: 47, type: !1366, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1369 = !DISubprogram(name: "BtlColl_StartThrow", scope: !13, file: !13, line: 49, type: !1370, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1370 = !DISubroutineType(types: !1371)
!1371 = !{null, !112, !112, !51, !51}
!1372 = !DISubprogram(name: "Port_AssistClashThrow", scope: !13, file: !13, line: 520, type: !1373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1373 = !DISubroutineType(types: !1374)
!1374 = !{null, !9, !9}
!1375 = !DISubprogram(name: "EftStruggle_End", scope: !13, file: !13, line: 43, type: !364, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1376 = !DISubprogram(name: "BtlSuper_GetDamage", scope: !13, file: !13, line: 48, type: !1377, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1377 = !DISubroutineType(types: !1378)
!1378 = !{!51, !112, !51, !51, !51}
!1379 = !DISubprogram(name: "Port_AssistBeamClashDamage", scope: !13, file: !13, line: 539, type: !1287, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1380 = !DISubprogram(name: "BtlMember_Damage", scope: !13, file: !13, line: 50, type: !1381, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1381 = !DISubroutineType(types: !1382)
!1382 = !{null, !112, !51, !51}
!1383 = !DISubprogram(name: "Port_StoryAttackContact", scope: !13, file: !13, line: 545, type: !771, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1384 = !DISubprogram(name: "Port_TerrainBeamStruggle", scope: !13, file: !13, line: 551, type: !1073, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1385 = !DISubprogram(name: "BtlChar_RaiseFirstClash", scope: !114, file: !114, line: 239, type: !1386, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1386 = !DISubroutineType(types: !1387)
!1387 = !{null, !112}
!1388 = !DISubprogram(name: "Port_ClashPairLog", scope: !13, file: !13, line: 78, type: !1389, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1389 = !DISubroutineType(types: !1390)
!1390 = !{null, !1391, !9, !9, !9, !9, !9}
!1391 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1392, size: 64)
!1392 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !15)
!1393 = distinct !DISubprogram(name: "BtlClash_UpdateB", scope: !13, file: !13, line: 578, type: !322, scopeLine: 578, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1394, keyInstructions: true)
!1394 = !{!1395, !1396, !1398, !1399, !1400, !1404, !1405, !1406}
!1395 = !DILocalVariable(name: "state", arg: 1, scope: !1393, file: !13, line: 578, type: !51)
!1396 = !DILocalVariable(name: "c", scope: !1393, file: !13, line: 579, type: !1397)
!1397 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !918, size: 32)
!1398 = !DILocalVariable(name: "chr0", scope: !1393, file: !13, line: 580, type: !406)
!1399 = !DILocalVariable(name: "chr1", scope: !1393, file: !13, line: 581, type: !406)
!1400 = !DILocalVariable(name: "win", scope: !1401, file: !13, line: 609, type: !51)
!1401 = distinct !DILexicalBlock(scope: !1402, file: !13, line: 608, column: 28)
!1402 = distinct !DILexicalBlock(scope: !1403, file: !13, line: 608, column: 13)
!1403 = distinct !DILexicalBlock(scope: !1393, file: !13, line: 583, column: 20)
!1404 = !DILocalVariable(name: "lose", scope: !1401, file: !13, line: 610, type: !51)
!1405 = !DILocalVariable(name: "winner", scope: !1401, file: !13, line: 611, type: !406)
!1406 = !DILocalVariable(name: "loser", scope: !1401, file: !13, line: 612, type: !406)
!1407 = !DILocation(line: 0, scope: !1393)
!1408 = !DILocation(line: 579, column: 37, scope: !1393)
!1409 = !DILocation(line: 579, column: 48, scope: !1393, atomGroup: 1, atomRank: 2)
!1410 = !DILocation(line: 580, column: 52, scope: !1393)
!1411 = !DILocation(line: 580, column: 40, scope: !1393, atomGroup: 2, atomRank: 3)
!1412 = !DILocation(line: 580, column: 40, scope: !1393, atomGroup: 2, atomRank: 2)
!1413 = !DILocation(line: 581, column: 52, scope: !1393)
!1414 = !DILocation(line: 581, column: 40, scope: !1393, atomGroup: 3, atomRank: 3)
!1415 = !DILocation(line: 581, column: 40, scope: !1393, atomGroup: 3, atomRank: 2)
!1416 = !DILocation(line: 583, column: 5, scope: !1393, atomGroup: 4, atomRank: 1)
!1417 = !DILocation(line: 585, column: 18, scope: !1403, atomGroup: 5, atomRank: 1)
!1418 = !DILocation(line: 587, column: 9, scope: !1403)
!1419 = !DILocation(line: 588, column: 9, scope: !1403, atomGroup: 7, atomRank: 1)
!1420 = !DILocation(line: 590, column: 16, scope: !1421)
!1421 = distinct !DILexicalBlock(scope: !1403, file: !13, line: 590, column: 13)
!1422 = !DILocation(line: 590, column: 22, scope: !1421, atomGroup: 8, atomRank: 2)
!1423 = !DILocation(line: 590, column: 22, scope: !1421, atomGroup: 8, atomRank: 1)
!1424 = !DILocation(line: 591, column: 13, scope: !1425)
!1425 = distinct !DILexicalBlock(scope: !1421, file: !13, line: 590, column: 28)
!1426 = !DILocation(line: 593, column: 16, scope: !1427)
!1427 = distinct !DILexicalBlock(scope: !1403, file: !13, line: 593, column: 13)
!1428 = !DILocation(line: 592, column: 9, scope: !1425)
!1429 = !DILocation(line: 593, column: 22, scope: !1427, atomGroup: 9, atomRank: 2)
!1430 = !DILocation(line: 593, column: 22, scope: !1427, atomGroup: 9, atomRank: 1)
!1431 = !DILocation(line: 594, column: 13, scope: !1432)
!1432 = distinct !DILexicalBlock(scope: !1427, file: !13, line: 593, column: 30)
!1433 = !DILocation(line: 596, column: 17, scope: !1403)
!1434 = !DILocation(line: 595, column: 9, scope: !1432)
!1435 = !DILocation(line: 596, column: 17, scope: !1403, atomGroup: 10, atomRank: 2)
!1436 = !DILocation(line: 596, column: 17, scope: !1403, atomGroup: 10, atomRank: 1)
!1437 = !DILocation(line: 0, scope: !1171, inlinedAt: !1438)
!1438 = distinct !DILocation(line: 597, column: 30, scope: !1439)
!1439 = distinct !DILexicalBlock(scope: !1403, file: !13, line: 597, column: 13)
!1440 = !DILocation(line: 393, column: 48, scope: !1178, inlinedAt: !1438)
!1441 = !DILocation(line: 393, column: 48, scope: !1178, inlinedAt: !1438, atomGroup: 1, atomRank: 2)
!1442 = !DILocation(line: 393, column: 64, scope: !1178, inlinedAt: !1438, atomGroup: 1, atomRank: 1)
!1443 = !DILocation(line: 393, column: 66, scope: !1178, inlinedAt: !1438)
!1444 = !DILocation(line: 393, column: 66, scope: !1178, inlinedAt: !1438, atomGroup: 2, atomRank: 2)
!1445 = !DILocation(line: 393, column: 64, scope: !1178, inlinedAt: !1438, atomGroup: 2, atomRank: 1)
!1446 = !DILocation(line: 393, column: 101, scope: !1171, inlinedAt: !1438, atomGroup: 4, atomRank: 2)
!1447 = !DILocation(line: 393, column: 176, scope: !1171, inlinedAt: !1438, atomGroup: 6, atomRank: 2)
!1448 = !DILocation(line: 393, column: 175, scope: !1171, inlinedAt: !1438, atomGroup: 6, atomRank: 1)
!1449 = !DILocation(line: 597, column: 29, scope: !1439)
!1450 = !DILocation(line: 393, column: 168, scope: !1171, inlinedAt: !1438, atomGroup: 5, atomRank: 1)
!1451 = !DILocation(line: 393, scope: !1171, inlinedAt: !1438, atomGroup: 3, atomRank: 1)
!1452 = !DILocation(line: 597, column: 22, scope: !1439, atomGroup: 11, atomRank: 2)
!1453 = !DILocation(line: 597, column: 22, scope: !1439, atomGroup: 11, atomRank: 1)
!1454 = !DILocation(line: 598, column: 22, scope: !1455, atomGroup: 12, atomRank: 1)
!1455 = distinct !DILexicalBlock(scope: !1439, file: !13, line: 597, column: 51)
!1456 = !DILocation(line: 600, column: 9, scope: !1455)
!1457 = !DILocation(line: 203, column: 48, scope: !382, inlinedAt: !1458)
!1458 = distinct !DILocation(line: 601, column: 14, scope: !1459)
!1459 = distinct !DILexicalBlock(scope: !1403, file: !13, line: 601, column: 13)
!1460 = !DILocation(line: 203, column: 36, scope: !382, inlinedAt: !1458)
!1461 = !DILocation(line: 203, column: 18, scope: !382, inlinedAt: !1458, atomGroup: 1, atomRank: 2)
!1462 = !DILocation(line: 0, scope: !382, inlinedAt: !1458)
!1463 = !DILocation(line: 205, column: 16, scope: !390, inlinedAt: !1458, atomGroup: 2, atomRank: 2)
!1464 = !DILocation(line: 205, column: 16, scope: !390, inlinedAt: !1458, atomGroup: 2, atomRank: 1)
!1465 = !DILocation(line: 208, column: 42, scope: !382, inlinedAt: !1458)
!1466 = !DILocation(line: 208, column: 30, scope: !382, inlinedAt: !1458)
!1467 = !DILocation(line: 208, column: 12, scope: !382, inlinedAt: !1458)
!1468 = !DILocation(line: 208, column: 58, scope: !382, inlinedAt: !1458, atomGroup: 4, atomRank: 3)
!1469 = !DILocation(line: 601, column: 13, scope: !1459, atomGroup: 14, atomRank: 1)
!1470 = !DILocation(line: 603, column: 34, scope: !1471)
!1471 = distinct !DILexicalBlock(scope: !1459, file: !13, line: 601, column: 41)
!1472 = !DILocation(line: 0, scope: !402, inlinedAt: !1473)
!1473 = distinct !DILocation(line: 603, column: 13, scope: !1471)
!1474 = !DILocation(line: 213, column: 39, scope: !402, inlinedAt: !1473, atomGroup: 1, atomRank: 3)
!1475 = !DILocation(line: 215, column: 9, scope: !410, inlinedAt: !1473)
!1476 = !DILocation(line: 215, column: 32, scope: !410, inlinedAt: !1473, atomGroup: 2, atomRank: 2)
!1477 = !DILocation(line: 215, column: 32, scope: !410, inlinedAt: !1473, atomGroup: 2, atomRank: 1)
!1478 = !DILocation(line: 216, column: 9, scope: !414, inlinedAt: !1473)
!1479 = !DILocation(line: 217, column: 5, scope: !414, inlinedAt: !1473)
!1480 = !DILocation(line: 604, column: 34, scope: !1471)
!1481 = !DILocation(line: 0, scope: !402, inlinedAt: !1482)
!1482 = distinct !DILocation(line: 604, column: 13, scope: !1471)
!1483 = !DILocation(line: 213, column: 39, scope: !402, inlinedAt: !1482, atomGroup: 1, atomRank: 3)
!1484 = !DILocation(line: 215, column: 9, scope: !410, inlinedAt: !1482)
!1485 = !DILocation(line: 215, column: 32, scope: !410, inlinedAt: !1482, atomGroup: 2, atomRank: 2)
!1486 = !DILocation(line: 215, column: 32, scope: !410, inlinedAt: !1482, atomGroup: 2, atomRank: 1)
!1487 = !DILocation(line: 216, column: 9, scope: !414, inlinedAt: !1482)
!1488 = !DILocation(line: 217, column: 5, scope: !414, inlinedAt: !1482)
!1489 = !DILocation(line: 608, column: 16, scope: !1402)
!1490 = !DILocation(line: 608, column: 22, scope: !1402, atomGroup: 17, atomRank: 2)
!1491 = !DILocation(line: 608, column: 22, scope: !1402, atomGroup: 17, atomRank: 1)
!1492 = !DILocation(line: 614, column: 45, scope: !1493)
!1493 = distinct !DILexicalBlock(scope: !1401, file: !13, line: 614, column: 17)
!1494 = !DILocation(line: 0, scope: !998, inlinedAt: !1495)
!1495 = distinct !DILocation(line: 614, column: 17, scope: !1493)
!1496 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1495)
!1497 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1495, atomGroup: 1, atomRank: 2)
!1498 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1495, atomGroup: 1, atomRank: 1)
!1499 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1495)
!1500 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1495, atomGroup: 2, atomRank: 2)
!1501 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1495, atomGroup: 2, atomRank: 1)
!1502 = !DILocation(line: 396, column: 35, scope: !1015, inlinedAt: !1495)
!1503 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1495)
!1504 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1495, atomGroup: 4, atomRank: 2)
!1505 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1495, atomGroup: 4, atomRank: 1)
!1506 = !DILocation(line: 396, column: 45, scope: !1020, inlinedAt: !1495, atomGroup: 5, atomRank: 2)
!1507 = !DILocation(line: 396, column: 140, scope: !1022, inlinedAt: !1495, atomGroup: 6, atomRank: 1)
!1508 = !DILocation(line: 396, column: 153, scope: !1024, inlinedAt: !1495, atomGroup: 8, atomRank: 1)
!1509 = !DILocation(line: 396, column: 172, scope: !1020, inlinedAt: !1495)
!1510 = !DILocation(line: 396, column: 185, scope: !1020, inlinedAt: !1495)
!1511 = !DILocation(line: 396, column: 184, scope: !1020, inlinedAt: !1495)
!1512 = !DILocation(line: 396, column: 186, scope: !1020, inlinedAt: !1495, atomGroup: 10, atomRank: 3)
!1513 = !DILocation(line: 396, column: 166, scope: !1020, inlinedAt: !1495, atomGroup: 10, atomRank: 2)
!1514 = !DILocation(line: 396, column: 192, scope: !1020, inlinedAt: !1495)
!1515 = !DILocation(line: 397, column: 29, scope: !998, inlinedAt: !1495)
!1516 = !DILocation(line: 397, column: 9, scope: !998, inlinedAt: !1495, atomGroup: 11, atomRank: 2)
!1517 = !DILocation(line: 397, column: 2, scope: !998, inlinedAt: !1495, atomGroup: 11, atomRank: 1)
!1518 = !DILocation(line: 614, column: 90, scope: !1493)
!1519 = !DILocation(line: 0, scope: !998, inlinedAt: !1520)
!1520 = distinct !DILocation(line: 614, column: 62, scope: !1493)
!1521 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1520)
!1522 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1520, atomGroup: 1, atomRank: 2)
!1523 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1520, atomGroup: 1, atomRank: 1)
!1524 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1520)
!1525 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1520, atomGroup: 2, atomRank: 2)
!1526 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1520, atomGroup: 2, atomRank: 1)
!1527 = !DILocation(line: 396, column: 35, scope: !1015, inlinedAt: !1520)
!1528 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1520)
!1529 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1520, atomGroup: 4, atomRank: 2)
!1530 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1520, atomGroup: 4, atomRank: 1)
!1531 = !DILocation(line: 396, column: 45, scope: !1020, inlinedAt: !1520, atomGroup: 5, atomRank: 2)
!1532 = !DILocation(line: 396, column: 140, scope: !1022, inlinedAt: !1520, atomGroup: 6, atomRank: 1)
!1533 = !DILocation(line: 396, column: 153, scope: !1024, inlinedAt: !1520, atomGroup: 8, atomRank: 1)
!1534 = !DILocation(line: 396, column: 172, scope: !1020, inlinedAt: !1520)
!1535 = !DILocation(line: 396, column: 185, scope: !1020, inlinedAt: !1520)
!1536 = !DILocation(line: 396, column: 184, scope: !1020, inlinedAt: !1520)
!1537 = !DILocation(line: 396, column: 186, scope: !1020, inlinedAt: !1520, atomGroup: 10, atomRank: 3)
!1538 = !DILocation(line: 396, column: 166, scope: !1020, inlinedAt: !1520, atomGroup: 10, atomRank: 2)
!1539 = !DILocation(line: 396, column: 192, scope: !1020, inlinedAt: !1520)
!1540 = !DILocation(line: 397, column: 29, scope: !998, inlinedAt: !1520)
!1541 = !DILocation(line: 397, column: 9, scope: !998, inlinedAt: !1520, atomGroup: 11, atomRank: 2)
!1542 = !DILocation(line: 397, column: 2, scope: !998, inlinedAt: !1520, atomGroup: 11, atomRank: 1)
!1543 = !DILocation(line: 614, column: 60, scope: !1493, atomGroup: 18, atomRank: 2)
!1544 = !DILocation(line: 614, column: 60, scope: !1493, atomGroup: 18, atomRank: 1)
!1545 = !DILocation(line: 616, column: 52, scope: !1546)
!1546 = distinct !DILexicalBlock(scope: !1493, file: !13, line: 616, column: 24)
!1547 = !DILocation(line: 0, scope: !998, inlinedAt: !1548)
!1548 = distinct !DILocation(line: 616, column: 24, scope: !1546)
!1549 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1548)
!1550 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1548, atomGroup: 1, atomRank: 2)
!1551 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1548, atomGroup: 1, atomRank: 1)
!1552 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1548)
!1553 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1548, atomGroup: 2, atomRank: 2)
!1554 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1548, atomGroup: 2, atomRank: 1)
!1555 = !DILocation(line: 396, column: 35, scope: !1015, inlinedAt: !1548)
!1556 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1548)
!1557 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1548, atomGroup: 4, atomRank: 2)
!1558 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1548, atomGroup: 4, atomRank: 1)
!1559 = !DILocation(line: 396, column: 45, scope: !1020, inlinedAt: !1548, atomGroup: 5, atomRank: 2)
!1560 = !DILocation(line: 396, column: 140, scope: !1022, inlinedAt: !1548, atomGroup: 6, atomRank: 1)
!1561 = !DILocation(line: 396, column: 153, scope: !1024, inlinedAt: !1548, atomGroup: 8, atomRank: 1)
!1562 = !DILocation(line: 396, column: 172, scope: !1020, inlinedAt: !1548)
!1563 = !DILocation(line: 396, column: 185, scope: !1020, inlinedAt: !1548)
!1564 = !DILocation(line: 396, column: 184, scope: !1020, inlinedAt: !1548)
!1565 = !DILocation(line: 396, column: 186, scope: !1020, inlinedAt: !1548, atomGroup: 10, atomRank: 3)
!1566 = !DILocation(line: 396, column: 166, scope: !1020, inlinedAt: !1548, atomGroup: 10, atomRank: 2)
!1567 = !DILocation(line: 396, column: 192, scope: !1020, inlinedAt: !1548)
!1568 = !DILocation(line: 397, column: 29, scope: !998, inlinedAt: !1548)
!1569 = !DILocation(line: 397, column: 9, scope: !998, inlinedAt: !1548, atomGroup: 11, atomRank: 2)
!1570 = !DILocation(line: 397, column: 2, scope: !998, inlinedAt: !1548, atomGroup: 11, atomRank: 1)
!1571 = !DILocation(line: 616, column: 97, scope: !1546)
!1572 = !DILocation(line: 0, scope: !998, inlinedAt: !1573)
!1573 = distinct !DILocation(line: 616, column: 69, scope: !1546)
!1574 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1573)
!1575 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1573, atomGroup: 1, atomRank: 2)
!1576 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1573, atomGroup: 1, atomRank: 1)
!1577 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1573)
!1578 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1573, atomGroup: 2, atomRank: 2)
!1579 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1573, atomGroup: 2, atomRank: 1)
!1580 = !DILocation(line: 396, column: 35, scope: !1015, inlinedAt: !1573)
!1581 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1573)
!1582 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1573, atomGroup: 4, atomRank: 2)
!1583 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1573, atomGroup: 4, atomRank: 1)
!1584 = !DILocation(line: 396, column: 45, scope: !1020, inlinedAt: !1573, atomGroup: 5, atomRank: 2)
!1585 = !DILocation(line: 396, column: 140, scope: !1022, inlinedAt: !1573, atomGroup: 6, atomRank: 1)
!1586 = !DILocation(line: 396, column: 153, scope: !1024, inlinedAt: !1573, atomGroup: 8, atomRank: 1)
!1587 = !DILocation(line: 396, column: 172, scope: !1020, inlinedAt: !1573)
!1588 = !DILocation(line: 396, column: 185, scope: !1020, inlinedAt: !1573)
!1589 = !DILocation(line: 396, column: 184, scope: !1020, inlinedAt: !1573)
!1590 = !DILocation(line: 396, column: 186, scope: !1020, inlinedAt: !1573, atomGroup: 10, atomRank: 3)
!1591 = !DILocation(line: 396, column: 166, scope: !1020, inlinedAt: !1573, atomGroup: 10, atomRank: 2)
!1592 = !DILocation(line: 396, column: 192, scope: !1020, inlinedAt: !1573)
!1593 = !DILocation(line: 397, column: 29, scope: !998, inlinedAt: !1573)
!1594 = !DILocation(line: 397, column: 9, scope: !998, inlinedAt: !1573, atomGroup: 11, atomRank: 2)
!1595 = !DILocation(line: 397, column: 2, scope: !998, inlinedAt: !1573, atomGroup: 11, atomRank: 1)
!1596 = !DILocation(line: 616, column: 67, scope: !1546, atomGroup: 20, atomRank: 2)
!1597 = !DILocation(line: 616, column: 67, scope: !1546, atomGroup: 20, atomRank: 1)
!1598 = !DILocation(line: 619, column: 23, scope: !1599)
!1599 = distinct !DILexicalBlock(scope: !1546, file: !13, line: 618, column: 20)
!1600 = !DILocation(line: 619, column: 43, scope: !1599, atomGroup: 22, atomRank: 3)
!1601 = !DILocation(line: 619, column: 43, scope: !1599, atomGroup: 22, atomRank: 2)
!1602 = !DILocation(line: 0, scope: !1401)
!1603 = !DILocation(line: 0, scope: !1493)
!1604 = !DILocation(line: 621, column: 20, scope: !1401, atomGroup: 23, atomRank: 2)
!1605 = !DILocation(line: 622, column: 34, scope: !1401)
!1606 = !DILocation(line: 622, column: 22, scope: !1401, atomGroup: 24, atomRank: 3)
!1607 = !DILocation(line: 622, column: 22, scope: !1401, atomGroup: 24, atomRank: 2)
!1608 = !DILocation(line: 623, column: 33, scope: !1401)
!1609 = !DILocation(line: 623, column: 21, scope: !1401, atomGroup: 25, atomRank: 3)
!1610 = !DILocation(line: 623, column: 21, scope: !1401, atomGroup: 25, atomRank: 2)
!1611 = !DILocation(line: 624, column: 13, scope: !1401)
!1612 = !DILocation(line: 625, column: 13, scope: !1401)
!1613 = !DILocation(line: 627, column: 89, scope: !1614)
!1614 = distinct !DILexicalBlock(scope: !1401, file: !13, line: 627, column: 13)
!1615 = !DILocation(line: 627, column: 103, scope: !1614)
!1616 = !DILocation(line: 627, column: 58, scope: !1614)
!1617 = !DILocation(line: 629, column: 13, scope: !1401)
!1618 = !DILocation(line: 630, column: 13, scope: !1401)
!1619 = !DILocation(line: 631, column: 13, scope: !1401)
!1620 = !DILocation(line: 632, column: 16, scope: !1401)
!1621 = !DILocation(line: 632, column: 23, scope: !1401, atomGroup: 26, atomRank: 1)
!1622 = !DILocation(line: 634, column: 48, scope: !1401)
!1623 = !DILocation(line: 634, column: 63, scope: !1401)
!1624 = !DILocation(line: 634, column: 84, scope: !1401)
!1625 = !DILocation(line: 634, column: 103, scope: !1401)
!1626 = !DILocation(line: 634, column: 124, scope: !1401)
!1627 = !DILocation(line: 634, column: 13, scope: !1401)
!1628 = !DILocation(line: 637, column: 17, scope: !1403)
!1629 = !DILocation(line: 636, column: 9, scope: !1401)
!1630 = !DILocation(line: 637, column: 17, scope: !1403, atomGroup: 27, atomRank: 2)
!1631 = !DILocation(line: 637, column: 17, scope: !1403, atomGroup: 27, atomRank: 1)
!1632 = !DILocation(line: 203, column: 48, scope: !382, inlinedAt: !1633)
!1633 = distinct !DILocation(line: 638, column: 14, scope: !1634)
!1634 = distinct !DILexicalBlock(scope: !1403, file: !13, line: 638, column: 13)
!1635 = !DILocation(line: 203, column: 36, scope: !382, inlinedAt: !1633)
!1636 = !DILocation(line: 203, column: 18, scope: !382, inlinedAt: !1633, atomGroup: 1, atomRank: 2)
!1637 = !DILocation(line: 0, scope: !382, inlinedAt: !1633)
!1638 = !DILocation(line: 205, column: 16, scope: !390, inlinedAt: !1633, atomGroup: 2, atomRank: 2)
!1639 = !DILocation(line: 205, column: 16, scope: !390, inlinedAt: !1633, atomGroup: 2, atomRank: 1)
!1640 = !DILocation(line: 208, column: 42, scope: !382, inlinedAt: !1633)
!1641 = !DILocation(line: 208, column: 30, scope: !382, inlinedAt: !1633)
!1642 = !DILocation(line: 208, column: 12, scope: !382, inlinedAt: !1633)
!1643 = !DILocation(line: 208, column: 58, scope: !382, inlinedAt: !1633, atomGroup: 4, atomRank: 3)
!1644 = !DILocation(line: 638, column: 13, scope: !1634)
!1645 = !DILocation(line: 638, column: 13, scope: !1634, atomGroup: 28, atomRank: 1)
!1646 = !DILocation(line: 643, column: 5, scope: !1393, atomGroup: 32, atomRank: 1)
!1647 = !DISubprogram(name: "ChrCam_RequestCut", scope: !13, file: !13, line: 33, type: !1381, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1648 = !DISubprogram(name: "Port_AssistRushOutcome", scope: !13, file: !13, line: 627, type: !1373, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1649 = !DISubprogram(name: "ChrCam_EndCut", scope: !13, file: !13, line: 34, type: !1386, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1650 = distinct !DISubprogram(name: "BtlClash_UpdateC", scope: !13, file: !13, line: 647, type: !322, scopeLine: 647, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1651, keyInstructions: true)
!1651 = !{!1652, !1653, !1655, !1656, !1657, !1658, !1659, !1660, !1668, !1669}
!1652 = !DILocalVariable(name: "state", arg: 1, scope: !1650, file: !13, line: 647, type: !51)
!1653 = !DILocalVariable(name: "c", scope: !1650, file: !13, line: 648, type: !1654)
!1654 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !925, size: 32)
!1655 = !DILocalVariable(name: "chr0", scope: !1650, file: !13, line: 649, type: !406)
!1656 = !DILocalVariable(name: "chr1", scope: !1650, file: !13, line: 650, type: !406)
!1657 = !DILocalVariable(name: "path", scope: !1650, file: !13, line: 651, type: !627)
!1658 = !DILocalVariable(name: "winner", scope: !1650, file: !13, line: 652, type: !406)
!1659 = !DILocalVariable(name: "loser", scope: !1650, file: !13, line: 653, type: !406)
!1660 = !DILocalVariable(name: "prev", scope: !1661, file: !13, line: 706, type: !51)
!1661 = distinct !DILexicalBlock(scope: !1662, file: !13, line: 705, column: 35)
!1662 = distinct !DILexicalBlock(scope: !1663, file: !13, line: 705, column: 21)
!1663 = distinct !DILexicalBlock(scope: !1664, file: !13, line: 703, column: 20)
!1664 = distinct !DILexicalBlock(scope: !1665, file: !13, line: 686, column: 17)
!1665 = distinct !DILexicalBlock(scope: !1666, file: !13, line: 679, column: 75)
!1666 = distinct !DILexicalBlock(scope: !1667, file: !13, line: 679, column: 13)
!1667 = distinct !DILexicalBlock(scope: !1650, file: !13, line: 655, column: 20)
!1668 = !DILocalVariable(name: "n", scope: !1661, file: !13, line: 707, type: !51)
!1669 = !DILocalVariable(name: "prev", scope: !1670, file: !13, line: 721, type: !51)
!1670 = distinct !DILexicalBlock(scope: !1671, file: !13, line: 720, column: 36)
!1671 = distinct !DILexicalBlock(scope: !1672, file: !13, line: 720, column: 25)
!1672 = distinct !DILexicalBlock(scope: !1662, file: !13, line: 718, column: 24)
!1673 = !DILocation(line: 0, scope: !1650)
!1674 = !DILocation(line: 648, column: 37, scope: !1650)
!1675 = !DILocation(line: 648, column: 48, scope: !1650, atomGroup: 1, atomRank: 2)
!1676 = !DILocation(line: 649, column: 52, scope: !1650)
!1677 = !DILocation(line: 649, column: 40, scope: !1650, atomGroup: 2, atomRank: 3)
!1678 = !DILocation(line: 649, column: 40, scope: !1650, atomGroup: 2, atomRank: 2)
!1679 = !DILocation(line: 650, column: 52, scope: !1650)
!1680 = !DILocation(line: 650, column: 40, scope: !1650, atomGroup: 3, atomRank: 3)
!1681 = !DILocation(line: 650, column: 40, scope: !1650, atomGroup: 3, atomRank: 2)
!1682 = !DILocation(line: 655, column: 5, scope: !1650, atomGroup: 4, atomRank: 1)
!1683 = !DILocation(line: 657, column: 12, scope: !1667)
!1684 = !DILocation(line: 657, column: 18, scope: !1667, atomGroup: 5, atomRank: 1)
!1685 = !DILocation(line: 658, column: 20, scope: !1667)
!1686 = !DILocation(line: 658, column: 35, scope: !1667)
!1687 = !DILocation(line: 658, column: 49, scope: !1667)
!1688 = !DILocation(line: 658, column: 73, scope: !1667)
!1689 = !DILocation(line: 658, column: 41, scope: !1667)
!1690 = !DILocation(line: 658, column: 78, scope: !1667, atomGroup: 6, atomRank: 2)
!1691 = !DILocation(line: 658, column: 12, scope: !1667)
!1692 = !DILocation(line: 658, column: 17, scope: !1667, atomGroup: 6, atomRank: 1)
!1693 = !DILocation(line: 659, column: 20, scope: !1667)
!1694 = !DILocation(line: 659, column: 35, scope: !1667)
!1695 = !DILocation(line: 659, column: 41, scope: !1667)
!1696 = !DILocation(line: 659, column: 46, scope: !1667)
!1697 = !DILocation(line: 659, column: 19, scope: !1667, atomGroup: 7, atomRank: 2)
!1698 = !DILocation(line: 659, column: 12, scope: !1667)
!1699 = !DILocation(line: 659, column: 17, scope: !1667, atomGroup: 7, atomRank: 1)
!1700 = !DILocation(line: 660, column: 36, scope: !1667)
!1701 = !DILocation(line: 660, column: 16, scope: !1667, atomGroup: 8, atomRank: 3)
!1702 = !DILocation(line: 660, column: 16, scope: !1667, atomGroup: 8, atomRank: 2)
!1703 = !DILocation(line: 661, column: 18, scope: !1704, atomGroup: 9, atomRank: 2)
!1704 = distinct !DILexicalBlock(scope: !1667, file: !13, line: 661, column: 13)
!1705 = !DILocation(line: 661, column: 18, scope: !1704, atomGroup: 9, atomRank: 1)
!1706 = !DILocation(line: 662, column: 25, scope: !1707)
!1707 = distinct !DILexicalBlock(scope: !1704, file: !13, line: 661, column: 24)
!1708 = !DILocation(line: 662, column: 40, scope: !1707)
!1709 = !DILocation(line: 662, column: 60, scope: !1707)
!1710 = !DILocation(line: 662, column: 72, scope: !1707)
!1711 = !DILocation(line: 662, column: 64, scope: !1707)
!1712 = !DILocation(line: 662, column: 46, scope: !1707)
!1713 = !DILocation(line: 662, column: 79, scope: !1707, atomGroup: 10, atomRank: 2)
!1714 = !DILocation(line: 663, column: 9, scope: !1707)
!1715 = !DILocation(line: 0, scope: !1704)
!1716 = !DILocation(line: 666, column: 12, scope: !1667)
!1717 = !DILocation(line: 666, column: 21, scope: !1667, atomGroup: 12, atomRank: 1)
!1718 = !DILocation(line: 667, column: 20, scope: !1667)
!1719 = !DILocation(line: 667, column: 35, scope: !1667)
!1720 = !DILocation(line: 667, column: 41, scope: !1667, atomGroup: 13, atomRank: 2)
!1721 = !DILocation(line: 667, column: 12, scope: !1667)
!1722 = !DILocation(line: 667, column: 17, scope: !1667, atomGroup: 13, atomRank: 1)
!1723 = !DILocation(line: 668, column: 13, scope: !1724)
!1724 = distinct !DILexicalBlock(scope: !1667, file: !13, line: 668, column: 13)
!1725 = !DILocation(line: 668, column: 30, scope: !1724, atomGroup: 14, atomRank: 2)
!1726 = !DILocation(line: 668, column: 30, scope: !1724, atomGroup: 14, atomRank: 1)
!1727 = !DILocation(line: 669, column: 24, scope: !1728)
!1728 = distinct !DILexicalBlock(scope: !1724, file: !13, line: 668, column: 36)
!1729 = !DILocation(line: 669, column: 35, scope: !1728)
!1730 = !DILocation(line: 669, column: 35, scope: !1728, atomGroup: 15, atomRank: 2)
!1731 = !DILocation(line: 670, column: 9, scope: !1728)
!1732 = !DILocation(line: 0, scope: !1724)
!1733 = !DILocation(line: 674, column: 9, scope: !1667, atomGroup: 18, atomRank: 1)
!1734 = !DILocation(line: 232, column: 48, scope: !434, inlinedAt: !1735)
!1735 = distinct !DILocation(line: 676, column: 13, scope: !1736)
!1736 = distinct !DILexicalBlock(scope: !1667, file: !13, line: 676, column: 13)
!1737 = !DILocation(line: 232, column: 36, scope: !434, inlinedAt: !1735)
!1738 = !DILocation(line: 232, column: 18, scope: !434, inlinedAt: !1735, atomGroup: 1, atomRank: 2)
!1739 = !DILocation(line: 0, scope: !434, inlinedAt: !1735)
!1740 = !DILocation(line: 234, column: 16, scope: !442, inlinedAt: !1735, atomGroup: 2, atomRank: 2)
!1741 = !DILocation(line: 234, column: 16, scope: !442, inlinedAt: !1735, atomGroup: 2, atomRank: 1)
!1742 = !DILocation(line: 237, column: 42, scope: !434, inlinedAt: !1735)
!1743 = !DILocation(line: 237, column: 30, scope: !434, inlinedAt: !1735)
!1744 = !DILocation(line: 237, column: 12, scope: !434, inlinedAt: !1735)
!1745 = !DILocation(line: 237, column: 58, scope: !434, inlinedAt: !1735, atomGroup: 4, atomRank: 3)
!1746 = !DILocation(line: 676, column: 13, scope: !1736, atomGroup: 19, atomRank: 1)
!1747 = !DILocation(line: 677, column: 36, scope: !1748)
!1748 = distinct !DILexicalBlock(scope: !1736, file: !13, line: 676, column: 40)
!1749 = !DILocation(line: 677, column: 13, scope: !1748)
!1750 = !DILocation(line: 678, column: 9, scope: !1748)
!1751 = !DILocation(line: 679, column: 13, scope: !1666)
!1752 = !DILocation(line: 679, column: 13, scope: !1666, atomGroup: 20, atomRank: 2)
!1753 = !DILocation(line: 679, column: 42, scope: !1666, atomGroup: 20, atomRank: 1)
!1754 = !DILocation(line: 679, column: 45, scope: !1666)
!1755 = !DILocation(line: 679, column: 45, scope: !1666, atomGroup: 21, atomRank: 2)
!1756 = !DILocation(line: 679, column: 42, scope: !1666, atomGroup: 21, atomRank: 1)
!1757 = !DILocation(line: 680, column: 23, scope: !1758)
!1758 = distinct !DILexicalBlock(scope: !1665, file: !13, line: 680, column: 17)
!1759 = !DILocation(line: 0, scope: !1758)
!1760 = !DILocation(line: 685, column: 16, scope: !1665)
!1761 = !DILocation(line: 685, column: 21, scope: !1665)
!1762 = !DILocation(line: 685, column: 21, scope: !1665, atomGroup: 23, atomRank: 2)
!1763 = !DILocation(line: 685, column: 21, scope: !1665, atomGroup: 23, atomRank: 1)
!1764 = !DILocation(line: 0, scope: !1171, inlinedAt: !1765)
!1765 = distinct !DILocation(line: 686, column: 31, scope: !1664)
!1766 = !DILocation(line: 393, column: 48, scope: !1178, inlinedAt: !1765)
!1767 = !DILocation(line: 393, column: 48, scope: !1178, inlinedAt: !1765, atomGroup: 1, atomRank: 2)
!1768 = !DILocation(line: 393, column: 64, scope: !1178, inlinedAt: !1765, atomGroup: 1, atomRank: 1)
!1769 = !DILocation(line: 393, column: 66, scope: !1178, inlinedAt: !1765)
!1770 = !DILocation(line: 393, column: 66, scope: !1178, inlinedAt: !1765, atomGroup: 2, atomRank: 2)
!1771 = !DILocation(line: 393, column: 64, scope: !1178, inlinedAt: !1765, atomGroup: 2, atomRank: 1)
!1772 = !DILocation(line: 393, column: 101, scope: !1171, inlinedAt: !1765, atomGroup: 4, atomRank: 2)
!1773 = !DILocation(line: 393, column: 176, scope: !1171, inlinedAt: !1765, atomGroup: 6, atomRank: 2)
!1774 = !DILocation(line: 393, column: 175, scope: !1171, inlinedAt: !1765, atomGroup: 6, atomRank: 1)
!1775 = !DILocation(line: 686, column: 30, scope: !1664)
!1776 = !DILocation(line: 393, column: 168, scope: !1171, inlinedAt: !1765, atomGroup: 5, atomRank: 1)
!1777 = !DILocation(line: 393, scope: !1171, inlinedAt: !1765, atomGroup: 3, atomRank: 1)
!1778 = !DILocation(line: 686, column: 26, scope: !1664, atomGroup: 24, atomRank: 2)
!1779 = !DILocation(line: 686, column: 51, scope: !1664, atomGroup: 24, atomRank: 1)
!1780 = !DILocation(line: 686, column: 60, scope: !1664)
!1781 = !DILocation(line: 686, column: 81, scope: !1664)
!1782 = !DILocation(line: 686, column: 72, scope: !1664, atomGroup: 25, atomRank: 2)
!1783 = !DILocation(line: 686, column: 51, scope: !1664, atomGroup: 25, atomRank: 1)
!1784 = !DILocation(line: 0, scope: !998, inlinedAt: !1785)
!1785 = distinct !DILocation(line: 687, column: 21, scope: !1786)
!1786 = distinct !DILexicalBlock(scope: !1787, file: !13, line: 687, column: 21)
!1787 = distinct !DILexicalBlock(scope: !1664, file: !13, line: 686, column: 94)
!1788 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1785)
!1789 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1785, atomGroup: 1, atomRank: 2)
!1790 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1785, atomGroup: 1, atomRank: 1)
!1791 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1785)
!1792 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1785, atomGroup: 2, atomRank: 2)
!1793 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1785, atomGroup: 2, atomRank: 1)
!1794 = !DILocation(line: 396, column: 35, scope: !1015, inlinedAt: !1785)
!1795 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1785)
!1796 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1785, atomGroup: 4, atomRank: 2)
!1797 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1785, atomGroup: 4, atomRank: 1)
!1798 = !DILocation(line: 396, column: 45, scope: !1020, inlinedAt: !1785, atomGroup: 5, atomRank: 2)
!1799 = !DILocation(line: 396, column: 140, scope: !1022, inlinedAt: !1785, atomGroup: 6, atomRank: 1)
!1800 = !DILocation(line: 396, column: 153, scope: !1024, inlinedAt: !1785, atomGroup: 8, atomRank: 1)
!1801 = !DILocation(line: 396, column: 172, scope: !1020, inlinedAt: !1785)
!1802 = !DILocation(line: 396, column: 185, scope: !1020, inlinedAt: !1785)
!1803 = !DILocation(line: 396, column: 184, scope: !1020, inlinedAt: !1785)
!1804 = !DILocation(line: 396, column: 186, scope: !1020, inlinedAt: !1785, atomGroup: 10, atomRank: 3)
!1805 = !DILocation(line: 396, column: 166, scope: !1020, inlinedAt: !1785, atomGroup: 10, atomRank: 2)
!1806 = !DILocation(line: 396, column: 192, scope: !1020, inlinedAt: !1785)
!1807 = !DILocation(line: 397, column: 29, scope: !998, inlinedAt: !1785)
!1808 = !DILocation(line: 397, column: 9, scope: !998, inlinedAt: !1785, atomGroup: 11, atomRank: 2)
!1809 = !DILocation(line: 397, column: 2, scope: !998, inlinedAt: !1785, atomGroup: 11, atomRank: 1)
!1810 = !DILocation(line: 687, column: 94, scope: !1786)
!1811 = !DILocation(line: 0, scope: !998, inlinedAt: !1812)
!1812 = distinct !DILocation(line: 687, column: 66, scope: !1786)
!1813 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1812)
!1814 = !DILocation(line: 395, column: 67, scope: !1008, inlinedAt: !1812, atomGroup: 1, atomRank: 2)
!1815 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1812, atomGroup: 1, atomRank: 1)
!1816 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1812)
!1817 = !DILocation(line: 395, column: 85, scope: !1008, inlinedAt: !1812, atomGroup: 2, atomRank: 2)
!1818 = !DILocation(line: 395, column: 83, scope: !1008, inlinedAt: !1812, atomGroup: 2, atomRank: 1)
!1819 = !DILocation(line: 396, column: 35, scope: !1015, inlinedAt: !1812)
!1820 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1812)
!1821 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1812, atomGroup: 4, atomRank: 2)
!1822 = !DILocation(line: 396, column: 5, scope: !1015, inlinedAt: !1812, atomGroup: 4, atomRank: 1)
!1823 = !DILocation(line: 396, column: 45, scope: !1020, inlinedAt: !1812, atomGroup: 5, atomRank: 2)
!1824 = !DILocation(line: 396, column: 140, scope: !1022, inlinedAt: !1812, atomGroup: 6, atomRank: 1)
!1825 = !DILocation(line: 396, column: 153, scope: !1024, inlinedAt: !1812, atomGroup: 8, atomRank: 1)
!1826 = !DILocation(line: 396, column: 172, scope: !1020, inlinedAt: !1812)
!1827 = !DILocation(line: 396, column: 185, scope: !1020, inlinedAt: !1812)
!1828 = !DILocation(line: 396, column: 184, scope: !1020, inlinedAt: !1812)
!1829 = !DILocation(line: 396, column: 186, scope: !1020, inlinedAt: !1812, atomGroup: 10, atomRank: 3)
!1830 = !DILocation(line: 396, column: 166, scope: !1020, inlinedAt: !1812, atomGroup: 10, atomRank: 2)
!1831 = !DILocation(line: 396, column: 192, scope: !1020, inlinedAt: !1812)
!1832 = !DILocation(line: 397, column: 29, scope: !998, inlinedAt: !1812)
!1833 = !DILocation(line: 397, column: 9, scope: !998, inlinedAt: !1812, atomGroup: 11, atomRank: 2)
!1834 = !DILocation(line: 397, column: 2, scope: !998, inlinedAt: !1812, atomGroup: 11, atomRank: 1)
!1835 = !DILocation(line: 687, column: 64, scope: !1786, atomGroup: 26, atomRank: 2)
!1836 = !DILocation(line: 694, column: 33, scope: !1787)
!1837 = !DILocation(line: 694, column: 17, scope: !1787)
!1838 = !DILocation(line: 696, column: 33, scope: !1787)
!1839 = !DILocation(line: 696, column: 17, scope: !1787)
!1840 = !DILocation(line: 698, column: 93, scope: !1841)
!1841 = distinct !DILexicalBlock(scope: !1787, file: !13, line: 698, column: 17)
!1842 = !DILocation(line: 698, column: 107, scope: !1841)
!1843 = !DILocation(line: 698, column: 62, scope: !1841)
!1844 = !DILocation(line: 701, column: 53, scope: !1787)
!1845 = !DILocation(line: 701, column: 68, scope: !1787)
!1846 = !DILocation(line: 701, column: 89, scope: !1787)
!1847 = !DILocation(line: 701, column: 108, scope: !1787)
!1848 = !DILocation(line: 701, column: 129, scope: !1787)
!1849 = !DILocation(line: 701, column: 17, scope: !1787)
!1850 = !DILocation(line: 703, column: 13, scope: !1787)
!1851 = !DILocation(line: 704, column: 20, scope: !1663)
!1852 = !DILocation(line: 704, column: 24, scope: !1663)
!1853 = !DILocation(line: 704, column: 24, scope: !1663, atomGroup: 32, atomRank: 2)
!1854 = !DILocation(line: 704, column: 24, scope: !1663, atomGroup: 32, atomRank: 1)
!1855 = !DILocation(line: 705, column: 29, scope: !1662, atomGroup: 33, atomRank: 2)
!1856 = !DILocation(line: 0, scope: !1662)
!1857 = !DILocation(line: 705, column: 29, scope: !1662, atomGroup: 33, atomRank: 1)
!1858 = !DILocation(line: 0, scope: !1661)
!1859 = !DILocation(line: 707, column: 30, scope: !1661)
!1860 = !DILocation(line: 707, column: 45, scope: !1661)
!1861 = !DILocation(line: 707, column: 59, scope: !1661)
!1862 = !DILocation(line: 707, column: 83, scope: !1661)
!1863 = !DILocation(line: 707, column: 51, scope: !1661, atomGroup: 35, atomRank: 2)
!1864 = !DILocation(line: 708, column: 33, scope: !1661, atomGroup: 36, atomRank: 2)
!1865 = !DILocation(line: 709, column: 33, scope: !1866, atomGroup: 37, atomRank: 2)
!1866 = distinct !DILexicalBlock(scope: !1661, file: !13, line: 709, column: 25)
!1867 = !DILocation(line: 709, column: 33, scope: !1866, atomGroup: 37, atomRank: 1)
!1868 = !DILocation(line: 712, column: 32, scope: !1661)
!1869 = !DILocation(line: 712, column: 47, scope: !1661)
!1870 = !DILocation(line: 712, column: 53, scope: !1661)
!1871 = !DILocation(line: 712, column: 58, scope: !1661)
!1872 = !DILocation(line: 712, column: 31, scope: !1661, atomGroup: 39, atomRank: 2)
!1873 = !DILocation(line: 712, column: 29, scope: !1661, atomGroup: 39, atomRank: 1)
!1874 = !DILocation(line: 713, column: 24, scope: !1661)
!1875 = !DILocation(line: 713, column: 30, scope: !1661, atomGroup: 40, atomRank: 1)
!1876 = !DILocation(line: 714, column: 48, scope: !1661)
!1877 = !DILocation(line: 714, column: 28, scope: !1661, atomGroup: 41, atomRank: 3)
!1878 = !DILocation(line: 714, column: 28, scope: !1661, atomGroup: 41, atomRank: 2)
!1879 = !DILocation(line: 715, column: 30, scope: !1880, atomGroup: 42, atomRank: 2)
!1880 = distinct !DILexicalBlock(scope: !1661, file: !13, line: 715, column: 25)
!1881 = !DILocation(line: 715, column: 30, scope: !1880, atomGroup: 42, atomRank: 1)
!1882 = !DILocation(line: 716, column: 37, scope: !1883)
!1883 = distinct !DILexicalBlock(scope: !1880, file: !13, line: 715, column: 36)
!1884 = !DILocation(line: 716, column: 52, scope: !1883)
!1885 = !DILocation(line: 716, column: 72, scope: !1883)
!1886 = !DILocation(line: 716, column: 84, scope: !1883)
!1887 = !DILocation(line: 716, column: 76, scope: !1883)
!1888 = !DILocation(line: 716, column: 58, scope: !1883)
!1889 = !DILocation(line: 716, column: 91, scope: !1883, atomGroup: 43, atomRank: 2)
!1890 = !DILocation(line: 716, column: 34, scope: !1883, atomGroup: 43, atomRank: 1)
!1891 = !DILocation(line: 717, column: 21, scope: !1883)
!1892 = !DILocation(line: 719, column: 28, scope: !1672, atomGroup: 44, atomRank: 3)
!1893 = !DILocation(line: 719, column: 28, scope: !1672, atomGroup: 44, atomRank: 2)
!1894 = !DILocation(line: 720, column: 30, scope: !1671, atomGroup: 45, atomRank: 2)
!1895 = !DILocation(line: 0, scope: !1671)
!1896 = !DILocation(line: 720, column: 30, scope: !1671, atomGroup: 45, atomRank: 1)
!1897 = !DILocation(line: 721, column: 39, scope: !1670, atomGroup: 46, atomRank: 2)
!1898 = !DILocation(line: 0, scope: !1670)
!1899 = !DILocation(line: 722, column: 37, scope: !1670)
!1900 = !DILocation(line: 722, column: 52, scope: !1670)
!1901 = !DILocation(line: 722, column: 72, scope: !1670)
!1902 = !DILocation(line: 722, column: 84, scope: !1670)
!1903 = !DILocation(line: 722, column: 90, scope: !1670)
!1904 = !DILocation(line: 722, column: 58, scope: !1670)
!1905 = !DILocation(line: 722, column: 95, scope: !1670, atomGroup: 47, atomRank: 2)
!1906 = !DILocation(line: 723, column: 38, scope: !1907, atomGroup: 48, atomRank: 2)
!1907 = distinct !DILexicalBlock(scope: !1670, file: !13, line: 723, column: 29)
!1908 = !DILocation(line: 723, column: 38, scope: !1907, atomGroup: 48, atomRank: 1)
!1909 = !DILocation(line: 726, column: 21, scope: !1670)
!1910 = !DILocation(line: 727, column: 34, scope: !1911, atomGroup: 50, atomRank: 1)
!1911 = distinct !DILexicalBlock(scope: !1671, file: !13, line: 726, column: 28)
!1912 = !DILocation(line: 730, column: 34, scope: !1663)
!1913 = !DILocation(line: 730, column: 34, scope: !1663, atomGroup: 51, atomRank: 2)
!1914 = !DILocation(line: 730, column: 20, scope: !1663)
!1915 = !DILocation(line: 730, column: 29, scope: !1663, atomGroup: 51, atomRank: 1)
!1916 = !DILocation(line: 731, column: 28, scope: !1663)
!1917 = !DILocation(line: 731, column: 43, scope: !1663)
!1918 = !DILocation(line: 731, column: 49, scope: !1663, atomGroup: 52, atomRank: 2)
!1919 = !DILocation(line: 731, column: 25, scope: !1663, atomGroup: 52, atomRank: 1)
!1920 = !DILocation(line: 732, column: 17, scope: !1663)
!1921 = !DILocation(line: 733, column: 17, scope: !1663)
!1922 = !DILocation(line: 222, column: 48, scope: !417, inlinedAt: !1923)
!1923 = distinct !DILocation(line: 736, column: 14, scope: !1924)
!1924 = distinct !DILexicalBlock(scope: !1667, file: !13, line: 736, column: 13)
!1925 = !DILocation(line: 222, column: 36, scope: !417, inlinedAt: !1923)
!1926 = !DILocation(line: 222, column: 18, scope: !417, inlinedAt: !1923, atomGroup: 1, atomRank: 2)
!1927 = !DILocation(line: 0, scope: !417, inlinedAt: !1923)
!1928 = !DILocation(line: 224, column: 16, scope: !425, inlinedAt: !1923, atomGroup: 2, atomRank: 2)
!1929 = !DILocation(line: 224, column: 16, scope: !425, inlinedAt: !1923, atomGroup: 2, atomRank: 1)
!1930 = !DILocation(line: 227, column: 42, scope: !417, inlinedAt: !1923)
!1931 = !DILocation(line: 227, column: 30, scope: !417, inlinedAt: !1923)
!1932 = !DILocation(line: 227, column: 12, scope: !417, inlinedAt: !1923)
!1933 = !DILocation(line: 227, column: 58, scope: !417, inlinedAt: !1923, atomGroup: 4, atomRank: 3)
!1934 = !DILocation(line: 736, column: 40, scope: !1924, atomGroup: 53, atomRank: 1)
!1935 = !DILocation(line: 232, column: 48, scope: !434, inlinedAt: !1936)
!1936 = distinct !DILocation(line: 736, column: 44, scope: !1924)
!1937 = !DILocation(line: 232, column: 36, scope: !434, inlinedAt: !1936)
!1938 = !DILocation(line: 232, column: 18, scope: !434, inlinedAt: !1936, atomGroup: 1, atomRank: 2)
!1939 = !DILocation(line: 0, scope: !434, inlinedAt: !1936)
!1940 = !DILocation(line: 234, column: 16, scope: !442, inlinedAt: !1936, atomGroup: 2, atomRank: 2)
!1941 = !DILocation(line: 234, column: 16, scope: !442, inlinedAt: !1936, atomGroup: 2, atomRank: 1)
!1942 = !DILocation(line: 237, column: 42, scope: !434, inlinedAt: !1936)
!1943 = !DILocation(line: 237, column: 30, scope: !434, inlinedAt: !1936)
!1944 = !DILocation(line: 237, column: 12, scope: !434, inlinedAt: !1936)
!1945 = !DILocation(line: 237, column: 58, scope: !434, inlinedAt: !1936, atomGroup: 4, atomRank: 3)
!1946 = !DILocation(line: 736, column: 40, scope: !1924, atomGroup: 54, atomRank: 1)
!1947 = !DILocation(line: 738, column: 34, scope: !1948)
!1948 = distinct !DILexicalBlock(scope: !1924, file: !13, line: 736, column: 71)
!1949 = !DILocation(line: 0, scope: !451, inlinedAt: !1950)
!1950 = distinct !DILocation(line: 738, column: 13, scope: !1948)
!1951 = !DILocation(line: 242, column: 39, scope: !451, inlinedAt: !1950, atomGroup: 1, atomRank: 3)
!1952 = !DILocation(line: 244, column: 9, scope: !458, inlinedAt: !1950)
!1953 = !DILocation(line: 244, column: 32, scope: !458, inlinedAt: !1950, atomGroup: 2, atomRank: 2)
!1954 = !DILocation(line: 244, column: 32, scope: !458, inlinedAt: !1950, atomGroup: 2, atomRank: 1)
!1955 = !DILocation(line: 245, column: 9, scope: !462, inlinedAt: !1950)
!1956 = !DILocation(line: 246, column: 5, scope: !462, inlinedAt: !1950)
!1957 = !DILocation(line: 739, column: 34, scope: !1948)
!1958 = !DILocation(line: 0, scope: !451, inlinedAt: !1959)
!1959 = distinct !DILocation(line: 739, column: 13, scope: !1948)
!1960 = !DILocation(line: 242, column: 39, scope: !451, inlinedAt: !1959, atomGroup: 1, atomRank: 3)
!1961 = !DILocation(line: 244, column: 9, scope: !458, inlinedAt: !1959)
!1962 = !DILocation(line: 244, column: 32, scope: !458, inlinedAt: !1959, atomGroup: 2, atomRank: 2)
!1963 = !DILocation(line: 244, column: 32, scope: !458, inlinedAt: !1959, atomGroup: 2, atomRank: 1)
!1964 = !DILocation(line: 245, column: 9, scope: !462, inlinedAt: !1959)
!1965 = !DILocation(line: 246, column: 5, scope: !462, inlinedAt: !1959)
!1966 = !DILocation(line: 232, column: 48, scope: !434, inlinedAt: !1967)
!1967 = distinct !DILocation(line: 743, column: 14, scope: !1968)
!1968 = distinct !DILexicalBlock(scope: !1667, file: !13, line: 743, column: 13)
!1969 = !DILocation(line: 232, column: 36, scope: !434, inlinedAt: !1967)
!1970 = !DILocation(line: 232, column: 18, scope: !434, inlinedAt: !1967, atomGroup: 1, atomRank: 2)
!1971 = !DILocation(line: 0, scope: !434, inlinedAt: !1967)
!1972 = !DILocation(line: 234, column: 16, scope: !442, inlinedAt: !1967, atomGroup: 2, atomRank: 2)
!1973 = !DILocation(line: 234, column: 16, scope: !442, inlinedAt: !1967, atomGroup: 2, atomRank: 1)
!1974 = !DILocation(line: 237, column: 42, scope: !434, inlinedAt: !1967)
!1975 = !DILocation(line: 237, column: 30, scope: !434, inlinedAt: !1967)
!1976 = !DILocation(line: 237, column: 12, scope: !434, inlinedAt: !1967)
!1977 = !DILocation(line: 237, column: 58, scope: !434, inlinedAt: !1967, atomGroup: 4, atomRank: 3)
!1978 = !DILocation(line: 743, column: 13, scope: !1968)
!1979 = !DILocation(line: 743, column: 13, scope: !1968, atomGroup: 57, atomRank: 1)
!1980 = !DILocation(line: 748, column: 5, scope: !1650, atomGroup: 61, atomRank: 1)
!1981 = !DISubprogram(name: "BtlChar_Rand", scope: !13, file: !13, line: 27, type: !1982, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1982 = !DISubroutineType(types: !1983)
!1983 = !{!5}
!1984 = !DISubprogram(name: "Battle_GetMode", scope: !13, file: !13, line: 29, type: !242, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1985 = !DISubprogram(name: "BtlChar_TestFlag", scope: !114, file: !114, line: 230, type: !1986, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1986 = !DISubroutineType(types: !1987)
!1987 = !{!51, !112, !5}
!1988 = !DISubprogram(name: "BtlAct_CountAndMarkOpponent", scope: !13, file: !13, line: 38, type: !1386, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1989 = distinct !DISubprogram(name: "BtlClash_Update", scope: !13, file: !13, line: 752, type: !1073, scopeLine: 752, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !1990, keyInstructions: true)
!1990 = !{!1991, !1993, !1994, !1997, !1998, !1999, !2005, !2007, !2010, !2011, !2012, !2013, !2014, !2018, !2019, !2021, !2022, !2025}
!1991 = !DILocalVariable(name: "state", scope: !1989, file: !13, line: 753, type: !1992)
!1992 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !51, size: 32)
!1993 = !DILocalVariable(name: "was", scope: !1989, file: !13, line: 755, type: !51)
!1994 = !DILocalVariable(name: "a", scope: !1995, file: !13, line: 758, type: !51)
!1995 = distinct !DILexicalBlock(scope: !1996, file: !13, line: 757, column: 22)
!1996 = distinct !DILexicalBlock(scope: !1989, file: !13, line: 757, column: 9)
!1997 = !DILocalVariable(name: "b", scope: !1995, file: !13, line: 758, type: !51)
!1998 = !DILocalVariable(name: "kind", scope: !1995, file: !13, line: 759, type: !51)
!1999 = !DILocalVariable(name: "__r2l43", scope: !2000, file: !13, line: 771, type: !112)
!2000 = distinct !DILexicalBlock(scope: !2001, file: !13, line: 771, column: 18)
!2001 = distinct !DILexicalBlock(scope: !2002, file: !13, line: 770, column: 89)
!2002 = distinct !DILexicalBlock(scope: !2003, file: !13, line: 765, column: 17)
!2003 = distinct !DILexicalBlock(scope: !2004, file: !13, line: 764, column: 24)
!2004 = distinct !DILexicalBlock(scope: !1995, file: !13, line: 764, column: 13)
!2005 = !DILocalVariable(name: "__r2l44", scope: !2006, file: !13, line: 772, type: !112)
!2006 = distinct !DILexicalBlock(scope: !2001, file: !13, line: 772, column: 18)
!2007 = !DILocalVariable(name: "pa", scope: !2008, file: !13, line: 776, type: !95)
!2008 = distinct !DILexicalBlock(scope: !2009, file: !13, line: 774, column: 103)
!2009 = distinct !DILexicalBlock(scope: !2004, file: !13, line: 774, column: 20)
!2010 = !DILocalVariable(name: "pb", scope: !2008, file: !13, line: 777, type: !95)
!2011 = !DILocalVariable(name: "dx", scope: !2008, file: !13, line: 778, type: !107)
!2012 = !DILocalVariable(name: "dy", scope: !2008, file: !13, line: 778, type: !107)
!2013 = !DILocalVariable(name: "dz", scope: !2008, file: !13, line: 778, type: !107)
!2014 = !DILocalVariable(name: "__r2l45", scope: !2015, file: !13, line: 781, type: !9)
!2015 = distinct !DILexicalBlock(scope: !2016, file: !13, line: 781, column: 18)
!2016 = distinct !DILexicalBlock(scope: !2017, file: !13, line: 780, column: 107)
!2017 = distinct !DILexicalBlock(scope: !2008, file: !13, line: 780, column: 17)
!2018 = !DILocalVariable(name: "__r2l46", scope: !2015, file: !13, line: 781, type: !112)
!2019 = !DILocalVariable(name: "__r2l47", scope: !2020, file: !13, line: 782, type: !9)
!2020 = distinct !DILexicalBlock(scope: !2016, file: !13, line: 782, column: 18)
!2021 = !DILocalVariable(name: "__r2l48", scope: !2020, file: !13, line: 782, type: !112)
!2022 = !DILocalVariable(name: "i", scope: !2023, file: !13, line: 808, type: !51)
!2023 = distinct !DILexicalBlock(scope: !2024, file: !13, line: 807, column: 9)
!2024 = distinct !DILexicalBlock(scope: !1989, file: !13, line: 801, column: 21)
!2025 = !DILocalVariable(name: "i", scope: !2026, file: !13, line: 854, type: !51)
!2026 = distinct !DILexicalBlock(scope: !2027, file: !13, line: 852, column: 48)
!2027 = distinct !DILexicalBlock(scope: !1989, file: !13, line: 852, column: 9)
!2028 = distinct !DIAssignID()
!2029 = !DILocation(line: 0, scope: !1995)
!2030 = distinct !DIAssignID()
!2031 = !DILocation(line: 753, column: 35, scope: !1989)
!2032 = !DILocation(line: 753, column: 46, scope: !1989, atomGroup: 1, atomRank: 2)
!2033 = !DILocation(line: 0, scope: !1989)
!2034 = !DILocation(line: 755, column: 15, scope: !1989, atomGroup: 2, atomRank: 2)
!2035 = !DILocation(line: 757, column: 16, scope: !1996, atomGroup: 3, atomRank: 2)
!2036 = !DILocation(line: 757, column: 16, scope: !1996, atomGroup: 3, atomRank: 1)
!2037 = !DILocation(line: 758, column: 9, scope: !1995)
!2038 = !DILocation(line: 759, column: 20, scope: !1995, atomGroup: 4, atomRank: 2)
!2039 = !DILocation(line: 764, column: 18, scope: !2004, atomGroup: 5, atomRank: 1)
!2040 = !DILocation(line: 765, column: 22, scope: !2002)
!2041 = !DILocation(line: 765, column: 31, scope: !2002)
!2042 = !DILocation(line: 765, column: 24, scope: !2002, atomGroup: 6, atomRank: 2)
!2043 = !DILocation(line: 765, column: 50, scope: !2002, atomGroup: 6, atomRank: 1)
!2044 = !DILocation(line: 765, column: 58, scope: !2002)
!2045 = !DILocation(line: 765, column: 67, scope: !2002)
!2046 = !DILocation(line: 765, column: 60, scope: !2002, atomGroup: 7, atomRank: 2)
!2047 = !DILocation(line: 765, column: 86, scope: !2002, atomGroup: 7, atomRank: 1)
!2048 = !DILocation(line: 766, column: 68, scope: !2002)
!2049 = !DILocation(line: 766, column: 56, scope: !2002)
!2050 = !DILocation(line: 766, column: 38, scope: !2002)
!2051 = !DILocation(line: 766, column: 17, scope: !2002)
!2052 = !DILocation(line: 766, column: 17, scope: !2002, atomGroup: 8, atomRank: 2)
!2053 = !DILocation(line: 766, column: 73, scope: !2002, atomGroup: 8, atomRank: 1)
!2054 = !DILocation(line: 767, column: 68, scope: !2002)
!2055 = !DILocation(line: 767, column: 56, scope: !2002)
!2056 = !DILocation(line: 767, column: 38, scope: !2002)
!2057 = !DILocation(line: 767, column: 17, scope: !2002)
!2058 = !DILocation(line: 767, column: 17, scope: !2002, atomGroup: 9, atomRank: 2)
!2059 = !DILocation(line: 767, column: 73, scope: !2002, atomGroup: 9, atomRank: 1)
!2060 = !DILocation(line: 768, column: 58, scope: !2002)
!2061 = !DILocation(line: 768, column: 46, scope: !2002)
!2062 = !DILocation(line: 768, column: 23, scope: !2002)
!2063 = !DILocation(line: 768, column: 62, scope: !2002)
!2064 = !DILocation(line: 768, column: 67, scope: !2002, atomGroup: 10, atomRank: 2)
!2065 = !DILocation(line: 768, column: 71, scope: !2002, atomGroup: 10, atomRank: 1)
!2066 = !DILocation(line: 769, column: 58, scope: !2002)
!2067 = !DILocation(line: 769, column: 46, scope: !2002)
!2068 = !DILocation(line: 769, column: 23, scope: !2002)
!2069 = !DILocation(line: 769, column: 62, scope: !2002)
!2070 = !DILocation(line: 769, column: 67, scope: !2002, atomGroup: 11, atomRank: 2)
!2071 = !DILocation(line: 769, column: 71, scope: !2002, atomGroup: 11, atomRank: 1)
!2072 = !DILocation(line: 769, column: 97, scope: !2002)
!2073 = !DILocation(line: 769, column: 75, scope: !2002)
!2074 = !DILocation(line: 769, column: 75, scope: !2002, atomGroup: 12, atomRank: 2)
!2075 = !DILocation(line: 769, column: 100, scope: !2002, atomGroup: 12, atomRank: 1)
!2076 = !DILocation(line: 770, column: 40, scope: !2002)
!2077 = !DILocation(line: 770, column: 18, scope: !2002)
!2078 = !DILocation(line: 770, column: 18, scope: !2002, atomGroup: 13, atomRank: 2)
!2079 = !DILocation(line: 770, column: 43, scope: !2002, atomGroup: 13, atomRank: 1)
!2080 = !DILocation(line: 110, column: 12, scope: !287, inlinedAt: !2081)
!2081 = distinct !DILocation(line: 770, column: 47, scope: !2002)
!2082 = !DILocation(line: 110, column: 23, scope: !287, inlinedAt: !2081)
!2083 = !DILocation(line: 110, column: 34, scope: !287, inlinedAt: !2081, atomGroup: 2, atomRank: 2)
!2084 = !DILocation(line: 110, column: 39, scope: !287, inlinedAt: !2081, atomGroup: 2, atomRank: 1)
!2085 = !DILocation(line: 770, column: 47, scope: !2002, atomGroup: 14, atomRank: 2)
!2086 = !DILocation(line: 770, column: 64, scope: !2002, atomGroup: 14, atomRank: 1)
!2087 = !DILocation(line: 770, column: 82, scope: !2002)
!2088 = !DILocation(line: 770, column: 85, scope: !2002)
!2089 = !DILocation(line: 770, column: 67, scope: !2002)
!2090 = !DILocation(line: 770, column: 67, scope: !2002, atomGroup: 15, atomRank: 2)
!2091 = !DILocation(line: 770, column: 64, scope: !2002, atomGroup: 15, atomRank: 1)
!2092 = !DILocation(line: 771, column: 55, scope: !2000)
!2093 = !DILocation(line: 771, column: 43, scope: !2000, atomGroup: 16, atomRank: 2)
!2094 = !DILocation(line: 0, scope: !2000)
!2095 = !DILocation(line: 771, column: 60, scope: !2000)
!2096 = !DILocation(line: 772, column: 55, scope: !2006)
!2097 = !DILocation(line: 772, column: 43, scope: !2006, atomGroup: 17, atomRank: 2)
!2098 = !DILocation(line: 0, scope: !2006)
!2099 = !DILocation(line: 772, column: 60, scope: !2006)
!2100 = !DILocation(line: 773, column: 13, scope: !2001)
!2101 = !DILocation(line: 774, column: 38, scope: !2009)
!2102 = !DILocation(line: 774, column: 47, scope: !2009)
!2103 = !DILocation(line: 774, column: 40, scope: !2009, atomGroup: 19, atomRank: 2)
!2104 = !DILocation(line: 774, column: 66, scope: !2009, atomGroup: 19, atomRank: 1)
!2105 = !DILocation(line: 774, column: 74, scope: !2009)
!2106 = !DILocation(line: 774, column: 83, scope: !2009)
!2107 = !DILocation(line: 774, column: 76, scope: !2009, atomGroup: 20, atomRank: 2)
!2108 = !DILocation(line: 774, column: 66, scope: !2009, atomGroup: 20, atomRank: 1)
!2109 = !DILocation(line: 776, column: 68, scope: !2008)
!2110 = !DILocation(line: 776, column: 56, scope: !2008)
!2111 = !DILocation(line: 776, column: 41, scope: !2008)
!2112 = !DILocation(line: 776, column: 40, scope: !2008, atomGroup: 21, atomRank: 2)
!2113 = !DILocation(line: 0, scope: !2008)
!2114 = !DILocation(line: 777, column: 68, scope: !2008)
!2115 = !DILocation(line: 777, column: 56, scope: !2008)
!2116 = !DILocation(line: 777, column: 41, scope: !2008)
!2117 = !DILocation(line: 777, column: 40, scope: !2008, atomGroup: 22, atomRank: 2)
!2118 = !DILocation(line: 778, column: 26, scope: !2008)
!2119 = !DILocation(line: 778, column: 34, scope: !2008)
!2120 = !DILocation(line: 778, column: 28, scope: !2008, atomGroup: 23, atomRank: 2)
!2121 = !DILocation(line: 778, column: 46, scope: !2008)
!2122 = !DILocation(line: 778, column: 54, scope: !2008)
!2123 = !DILocation(line: 778, column: 48, scope: !2008, atomGroup: 24, atomRank: 2)
!2124 = !DILocation(line: 778, column: 66, scope: !2008)
!2125 = !DILocation(line: 778, column: 74, scope: !2008)
!2126 = !DILocation(line: 778, column: 68, scope: !2008, atomGroup: 25, atomRank: 2)
!2127 = !DILocation(line: 780, column: 20, scope: !2017)
!2128 = !DILocation(line: 780, column: 30, scope: !2017)
!2129 = !DILocation(line: 780, column: 25, scope: !2017)
!2130 = !DILocation(line: 780, column: 40, scope: !2017)
!2131 = !DILocation(line: 780, column: 35, scope: !2017)
!2132 = !DILocation(line: 780, column: 45, scope: !2017, atomGroup: 26, atomRank: 2)
!2133 = !DILocation(line: 780, column: 61, scope: !2017, atomGroup: 26, atomRank: 1)
!2134 = !DILocation(line: 110, column: 12, scope: !287, inlinedAt: !2135)
!2135 = distinct !DILocation(line: 780, column: 65, scope: !2017)
!2136 = !DILocation(line: 110, column: 23, scope: !287, inlinedAt: !2135)
!2137 = !DILocation(line: 110, column: 34, scope: !287, inlinedAt: !2135, atomGroup: 2, atomRank: 2)
!2138 = !DILocation(line: 110, column: 39, scope: !287, inlinedAt: !2135, atomGroup: 2, atomRank: 1)
!2139 = !DILocation(line: 780, column: 65, scope: !2017, atomGroup: 27, atomRank: 2)
!2140 = !DILocation(line: 780, column: 82, scope: !2017, atomGroup: 27, atomRank: 1)
!2141 = !DILocation(line: 780, column: 100, scope: !2017)
!2142 = !DILocation(line: 780, column: 103, scope: !2017)
!2143 = !DILocation(line: 780, column: 85, scope: !2017)
!2144 = !DILocation(line: 780, column: 85, scope: !2017, atomGroup: 28, atomRank: 2)
!2145 = !DILocation(line: 780, column: 82, scope: !2017, atomGroup: 28, atomRank: 1)
!2146 = !DILocation(line: 781, column: 48, scope: !2015)
!2147 = !DILocation(line: 781, column: 43, scope: !2015, atomGroup: 29, atomRank: 2)
!2148 = !DILocation(line: 0, scope: !2015)
!2149 = !DILocation(line: 781, column: 104, scope: !2015)
!2150 = !DILocation(line: 781, column: 92, scope: !2015, atomGroup: 30, atomRank: 2)
!2151 = !DILocation(line: 781, column: 109, scope: !2015)
!2152 = !DILocation(line: 0, scope: !2020)
!2153 = !DILocation(line: 782, column: 104, scope: !2020)
!2154 = !DILocation(line: 782, column: 92, scope: !2020, atomGroup: 32, atomRank: 2)
!2155 = !DILocation(line: 782, column: 109, scope: !2020)
!2156 = !DILocation(line: 783, column: 17, scope: !2016)
!2157 = !DILocation(line: 784, column: 13, scope: !2016)
!2158 = !DILocation(line: 154, column: 17, scope: !2159, inlinedAt: !2164, atomGroup: 1, atomRank: 2)
!2159 = distinct !DISubprogram(name: "Port_ClashFind", scope: !13, file: !13, line: 153, type: !1073, scopeLine: 153, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2160, keyInstructions: true)
!2160 = !{!2161, !2162, !2163}
!2161 = !DILocalVariable(name: "count", scope: !2159, file: !13, line: 154, type: !51)
!2162 = !DILocalVariable(name: "i", scope: !2159, file: !13, line: 155, type: !51)
!2163 = !DILocalVariable(name: "k", scope: !2159, file: !13, line: 155, type: !51)
!2164 = distinct !DILocation(line: 786, column: 9, scope: !1995)
!2165 = !DILocation(line: 0, scope: !2159, inlinedAt: !2164)
!2166 = !DILocation(line: 157, column: 9, scope: !2167, inlinedAt: !2164)
!2167 = distinct !DILexicalBlock(scope: !2159, file: !13, line: 157, column: 9)
!2168 = !DILocation(line: 157, column: 27, scope: !2167, inlinedAt: !2164, atomGroup: 2, atomRank: 2)
!2169 = !DILocation(line: 157, column: 27, scope: !2167, inlinedAt: !2164, atomGroup: 2, atomRank: 1)
!2170 = !DILocation(line: 158, column: 26, scope: !2171, inlinedAt: !2164, atomGroup: 3, atomRank: 2)
!2171 = distinct !DILexicalBlock(scope: !2167, file: !13, line: 157, column: 32)
!2172 = !DILocation(line: 158, column: 26, scope: !2171, inlinedAt: !2164, atomGroup: 3, atomRank: 1)
!2173 = !DILocation(line: 160, column: 15, scope: !2174, inlinedAt: !2164, atomGroup: 4, atomRank: 2)
!2174 = distinct !DILexicalBlock(scope: !2159, file: !13, line: 160, column: 9)
!2175 = !DILocation(line: 160, column: 15, scope: !2174, inlinedAt: !2164, atomGroup: 4, atomRank: 1)
!2176 = !DILocation(line: 160, column: 15, scope: !2174, inlinedAt: !2164, atomGroup: 95, atomRank: 2)
!2177 = !DILocation(line: 160, column: 15, scope: !2174, inlinedAt: !2164, atomGroup: 95, atomRank: 1)
!2178 = !DILocation(line: 161, column: 23, scope: !2179, inlinedAt: !2164, atomGroup: 5, atomRank: 1)
!2179 = distinct !DILexicalBlock(scope: !2174, file: !13, line: 160, column: 20)
!2180 = !DILocation(line: 162, column: 23, scope: !2179, inlinedAt: !2164, atomGroup: 6, atomRank: 1)
!2181 = !DILocation(line: 163, column: 27, scope: !2179, inlinedAt: !2164, atomGroup: 7, atomRank: 1)
!2182 = !DILocation(line: 164, column: 9, scope: !2179, inlinedAt: !2164, atomGroup: 8, atomRank: 1)
!2183 = !DILocation(line: 166, column: 27, scope: !2184, inlinedAt: !2164, atomGroup: 9, atomRank: 2)
!2184 = distinct !DILexicalBlock(scope: !2159, file: !13, line: 166, column: 9)
!2185 = !DILocation(line: 166, column: 31, scope: !2184, inlinedAt: !2164, atomGroup: 9, atomRank: 1)
!2186 = !DILocation(line: 166, column: 51, scope: !2184, inlinedAt: !2164)
!2187 = !DILocalVariable(name: "i", arg: 1, scope: !2188, file: !13, line: 143, type: !51)
!2188 = distinct !DISubprogram(name: "Port_ClashKindOf", scope: !13, file: !13, line: 143, type: !322, scopeLine: 143, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !2189, keyInstructions: true)
!2189 = !{!2187, !2190}
!2190 = !DILocalVariable(name: "action", scope: !2188, file: !13, line: 144, type: !51)
!2191 = !DILocation(line: 0, scope: !2188, inlinedAt: !2192)
!2192 = distinct !DILocation(line: 166, column: 34, scope: !2184, inlinedAt: !2164)
!2193 = !DILocation(line: 144, column: 36, scope: !2188, inlinedAt: !2192)
!2194 = !DILocation(line: 144, column: 18, scope: !2188, inlinedAt: !2192, atomGroup: 1, atomRank: 2)
!2195 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2192)
!2196 = distinct !DILexicalBlock(scope: !2188, file: !13, line: 146, column: 9)
!2197 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2192, atomGroup: 2, atomRank: 2)
!2198 = !DILocation(line: 166, column: 66, scope: !2184, inlinedAt: !2164, atomGroup: 10, atomRank: 2)
!2199 = !DILocation(line: 166, column: 71, scope: !2184, inlinedAt: !2164, atomGroup: 10, atomRank: 1)
!2200 = !DILocation(line: 166, column: 91, scope: !2184, inlinedAt: !2164)
!2201 = !DILocation(line: 0, scope: !2188, inlinedAt: !2202)
!2202 = distinct !DILocation(line: 166, column: 74, scope: !2184, inlinedAt: !2164)
!2203 = !DILocation(line: 144, column: 36, scope: !2188, inlinedAt: !2202)
!2204 = !DILocation(line: 144, column: 18, scope: !2188, inlinedAt: !2202, atomGroup: 1, atomRank: 2)
!2205 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2202)
!2206 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2202, atomGroup: 2, atomRank: 2)
!2207 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2202, atomGroup: 2, atomRank: 1)
!2208 = !DILocation(line: 166, column: 126, scope: !2184, inlinedAt: !2164)
!2209 = !DILocation(line: 0, scope: !2188, inlinedAt: !2210)
!2210 = distinct !DILocation(line: 166, column: 109, scope: !2184, inlinedAt: !2164)
!2211 = !DILocation(line: 144, column: 36, scope: !2188, inlinedAt: !2210)
!2212 = !DILocation(line: 144, column: 18, scope: !2188, inlinedAt: !2210, atomGroup: 1, atomRank: 2)
!2213 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2210)
!2214 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2210, atomGroup: 2, atomRank: 2)
!2215 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2210, atomGroup: 2, atomRank: 1)
!2216 = !DILocation(line: 166, column: 106, scope: !2184, inlinedAt: !2164, atomGroup: 11, atomRank: 2)
!2217 = !DILocation(line: 166, column: 71, scope: !2184, inlinedAt: !2164, atomGroup: 11, atomRank: 1)
!2218 = !DILocation(line: 170, column: 9, scope: !2219, inlinedAt: !2164, atomGroup: 92, atomRank: 1)
!2219 = distinct !DILexicalBlock(scope: !2220, file: !13, line: 169, column: 33)
!2220 = distinct !DILexicalBlock(scope: !2159, file: !13, line: 169, column: 5)
!2221 = !DILocation(line: 169, column: 19, scope: !2220, inlinedAt: !2164, atomGroup: 14, atomRank: 1)
!2222 = !DILocation(line: 169, column: 5, scope: !2159, inlinedAt: !2164, atomGroup: 15, atomRank: 1)
!2223 = !DILocation(line: 170, column: 20, scope: !2219, inlinedAt: !2164, atomGroup: 16, atomRank: 2)
!2224 = !DILocation(line: 170, column: 27, scope: !2225, inlinedAt: !2164, atomGroup: 91, atomRank: 1)
!2225 = distinct !DILexicalBlock(scope: !2219, file: !13, line: 170, column: 9)
!2226 = !DILocation(line: 0, scope: !2188, inlinedAt: !2227)
!2227 = distinct !DILocation(line: 171, column: 17, scope: !2228, inlinedAt: !2164)
!2228 = distinct !DILexicalBlock(scope: !2229, file: !13, line: 171, column: 17)
!2229 = distinct !DILexicalBlock(scope: !2225, file: !13, line: 170, column: 41)
!2230 = !DILocation(line: 144, column: 36, scope: !2188, inlinedAt: !2227)
!2231 = !DILocation(line: 144, column: 18, scope: !2188, inlinedAt: !2227, atomGroup: 1, atomRank: 2)
!2232 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2227)
!2233 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2227, atomGroup: 2, atomRank: 2)
!2234 = !DILocation(line: 171, column: 37, scope: !2228, inlinedAt: !2164, atomGroup: 19, atomRank: 2)
!2235 = !DILocation(line: 171, column: 42, scope: !2228, inlinedAt: !2164, atomGroup: 19, atomRank: 1)
!2236 = !DILocation(line: 0, scope: !2188, inlinedAt: !2237)
!2237 = distinct !DILocation(line: 171, column: 45, scope: !2228, inlinedAt: !2164)
!2238 = !DILocation(line: 144, column: 36, scope: !2188, inlinedAt: !2237)
!2239 = !DILocation(line: 144, column: 18, scope: !2188, inlinedAt: !2237, atomGroup: 1, atomRank: 2)
!2240 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2237)
!2241 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2237, atomGroup: 2, atomRank: 2)
!2242 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2237, atomGroup: 2, atomRank: 1)
!2243 = !DILocation(line: 0, scope: !2188, inlinedAt: !2244)
!2244 = distinct !DILocation(line: 171, column: 68, scope: !2228, inlinedAt: !2164)
!2245 = !DILocation(line: 144, column: 36, scope: !2188, inlinedAt: !2244)
!2246 = !DILocation(line: 144, column: 18, scope: !2188, inlinedAt: !2244, atomGroup: 1, atomRank: 2)
!2247 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2244)
!2248 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2244, atomGroup: 2, atomRank: 2)
!2249 = !DILocation(line: 146, column: 9, scope: !2196, inlinedAt: !2244, atomGroup: 2, atomRank: 1)
!2250 = !DILocation(line: 171, column: 65, scope: !2228, inlinedAt: !2164, atomGroup: 20, atomRank: 2)
!2251 = !DILocation(line: 171, column: 88, scope: !2228, inlinedAt: !2164, atomGroup: 20, atomRank: 1)
!2252 = !DILocation(line: 171, column: 91, scope: !2228, inlinedAt: !2164)
!2253 = !DILocation(line: 171, column: 91, scope: !2228, inlinedAt: !2164, atomGroup: 21, atomRank: 2)
!2254 = !DILocation(line: 171, column: 88, scope: !2228, inlinedAt: !2164, atomGroup: 21, atomRank: 1)
!2255 = !DILocation(line: 172, column: 31, scope: !2256, inlinedAt: !2164, atomGroup: 22, atomRank: 1)
!2256 = distinct !DILexicalBlock(scope: !2228, file: !13, line: 171, column: 111)
!2257 = !DILocation(line: 173, column: 31, scope: !2256, inlinedAt: !2164, atomGroup: 23, atomRank: 1)
!2258 = !DILocation(line: 174, column: 17, scope: !2256, inlinedAt: !2164)
!2259 = !DILocation(line: 175, column: 17, scope: !2256, inlinedAt: !2164, atomGroup: 24, atomRank: 1)
!2260 = !DILocation(line: 170, column: 37, scope: !2225, inlinedAt: !2164, atomGroup: 25, atomRank: 2)
!2261 = !DILocation(line: 170, column: 27, scope: !2225, inlinedAt: !2164, atomGroup: 17, atomRank: 1)
!2262 = !DILocation(line: 170, column: 9, scope: !2219, inlinedAt: !2164, atomGroup: 18, atomRank: 1)
!2263 = distinct !{!2263, !2264, !2265}
!2264 = !DILocation(line: 170, column: 9, scope: !2219, inlinedAt: !2164)
!2265 = !DILocation(line: 177, column: 9, scope: !2219, inlinedAt: !2164)
!2266 = !DILocation(line: 787, column: 5, scope: !1996)
!2267 = !DILocation(line: 790, column: 9, scope: !2268)
!2268 = distinct !DILexicalBlock(scope: !1989, file: !13, line: 790, column: 9)
!2269 = !DILocation(line: 790, column: 16, scope: !2268, atomGroup: 33, atomRank: 2)
!2270 = !DILocation(line: 790, column: 16, scope: !2268, atomGroup: 33, atomRank: 1)
!2271 = !DILocation(line: 188, column: 31, scope: !351, inlinedAt: !2272)
!2272 = distinct !DILocation(line: 791, column: 13, scope: !2273)
!2273 = distinct !DILexicalBlock(scope: !2274, file: !13, line: 791, column: 13)
!2274 = distinct !DILexicalBlock(scope: !2268, file: !13, line: 790, column: 22)
!2275 = !DILocation(line: 188, column: 9, scope: !351, inlinedAt: !2272)
!2276 = !DILocation(line: 188, column: 9, scope: !351, inlinedAt: !2272, atomGroup: 1, atomRank: 2)
!2277 = !DILocation(line: 188, column: 46, scope: !351, inlinedAt: !2272, atomGroup: 1, atomRank: 1)
!2278 = !DILocation(line: 188, column: 71, scope: !351, inlinedAt: !2272)
!2279 = !DILocation(line: 188, column: 49, scope: !351, inlinedAt: !2272)
!2280 = !DILocation(line: 188, column: 49, scope: !351, inlinedAt: !2272, atomGroup: 2, atomRank: 2)
!2281 = !DILocation(line: 188, column: 46, scope: !351, inlinedAt: !2272, atomGroup: 2, atomRank: 1)
!2282 = !DILocation(line: 792, column: 20, scope: !2283, atomGroup: 35, atomRank: 1)
!2283 = distinct !DILexicalBlock(scope: !2273, file: !13, line: 791, column: 38)
!2284 = !DILocation(line: 793, column: 9, scope: !2283)
!2285 = !DILocation(line: 203, column: 48, scope: !382, inlinedAt: !2286)
!2286 = distinct !DILocation(line: 794, column: 13, scope: !2287)
!2287 = distinct !DILexicalBlock(scope: !2274, file: !13, line: 794, column: 13)
!2288 = !DILocation(line: 203, column: 36, scope: !382, inlinedAt: !2286)
!2289 = !DILocation(line: 203, column: 18, scope: !382, inlinedAt: !2286, atomGroup: 1, atomRank: 2)
!2290 = !DILocation(line: 0, scope: !382, inlinedAt: !2286)
!2291 = !DILocation(line: 205, column: 16, scope: !390, inlinedAt: !2286, atomGroup: 2, atomRank: 2)
!2292 = !DILocation(line: 205, column: 16, scope: !390, inlinedAt: !2286, atomGroup: 2, atomRank: 1)
!2293 = !DILocation(line: 208, column: 42, scope: !382, inlinedAt: !2286)
!2294 = !DILocation(line: 208, column: 30, scope: !382, inlinedAt: !2286)
!2295 = !DILocation(line: 208, column: 12, scope: !382, inlinedAt: !2286)
!2296 = !DILocation(line: 208, column: 58, scope: !382, inlinedAt: !2286, atomGroup: 4, atomRank: 3)
!2297 = !DILocation(line: 794, column: 13, scope: !2287, atomGroup: 36, atomRank: 1)
!2298 = !DILocation(line: 795, column: 20, scope: !2299, atomGroup: 37, atomRank: 1)
!2299 = distinct !DILexicalBlock(scope: !2287, file: !13, line: 794, column: 40)
!2300 = !DILocation(line: 796, column: 9, scope: !2299)
!2301 = !DILocation(line: 222, column: 48, scope: !417, inlinedAt: !2302)
!2302 = distinct !DILocation(line: 797, column: 13, scope: !2303)
!2303 = distinct !DILexicalBlock(scope: !2274, file: !13, line: 797, column: 13)
!2304 = !DILocation(line: 222, column: 36, scope: !417, inlinedAt: !2302)
!2305 = !DILocation(line: 222, column: 18, scope: !417, inlinedAt: !2302, atomGroup: 1, atomRank: 2)
!2306 = !DILocation(line: 0, scope: !417, inlinedAt: !2302)
!2307 = !DILocation(line: 224, column: 16, scope: !425, inlinedAt: !2302, atomGroup: 2, atomRank: 2)
!2308 = !DILocation(line: 224, column: 16, scope: !425, inlinedAt: !2302, atomGroup: 2, atomRank: 1)
!2309 = !DILocation(line: 227, column: 42, scope: !417, inlinedAt: !2302)
!2310 = !DILocation(line: 227, column: 30, scope: !417, inlinedAt: !2302)
!2311 = !DILocation(line: 227, column: 12, scope: !417, inlinedAt: !2302)
!2312 = !DILocation(line: 227, column: 58, scope: !417, inlinedAt: !2302, atomGroup: 4, atomRank: 3)
!2313 = !DILocation(line: 797, column: 13, scope: !2303, atomGroup: 38, atomRank: 1)
!2314 = !DILocation(line: 798, column: 20, scope: !2315, atomGroup: 39, atomRank: 1)
!2315 = distinct !DILexicalBlock(scope: !2303, file: !13, line: 797, column: 40)
!2316 = !DILocation(line: 801, column: 5, scope: !1989, atomGroup: 100, atomRank: 1)
!2317 = !DILocation(line: 801, column: 13, scope: !1989, atomGroup: 40, atomRank: 2)
!2318 = !DILocation(line: 801, column: 5, scope: !1989, atomGroup: 40, atomRank: 1)
!2319 = !DILocation(line: 0, scope: !2023)
!2320 = !DILocation(line: 810, column: 29, scope: !2321)
!2321 = distinct !DILexicalBlock(scope: !2023, file: !13, line: 810, column: 13)
!2322 = !DILocation(line: 810, column: 27, scope: !2321, atomGroup: 102, atomRank: 1)
!2323 = !DILocation(line: 810, column: 13, scope: !2023, atomGroup: 103, atomRank: 1)
!2324 = !DILocation(line: 813, column: 29, scope: !2325)
!2325 = distinct !DILexicalBlock(scope: !2023, file: !13, line: 813, column: 13)
!2326 = !DILocation(line: 813, column: 27, scope: !2325, atomGroup: 104, atomRank: 1)
!2327 = !DILocation(line: 813, column: 13, scope: !2023, atomGroup: 105, atomRank: 1)
!2328 = !DILocation(line: 0, scope: !363, inlinedAt: !2329)
!2329 = distinct !DILocation(line: 811, column: 17, scope: !2330)
!2330 = distinct !DILexicalBlock(scope: !2321, file: !13, line: 810, column: 54)
!2331 = !DILocation(line: 196, column: 9, scope: !371, inlinedAt: !2329)
!2332 = !DILocation(line: 196, column: 9, scope: !371, inlinedAt: !2329, atomGroup: 1, atomRank: 2)
!2333 = !DILocation(line: 196, column: 9, scope: !371, inlinedAt: !2329, atomGroup: 1, atomRank: 1)
!2334 = !DILocation(line: 197, column: 34, scope: !369, inlinedAt: !2329, atomGroup: 2, atomRank: 2)
!2335 = !DILocation(line: 0, scope: !369, inlinedAt: !2329)
!2336 = !DILocation(line: 197, column: 56, scope: !369, inlinedAt: !2329)
!2337 = !DILocation(line: 198, column: 5, scope: !370, inlinedAt: !2329)
!2338 = !DILocation(line: 810, column: 50, scope: !2321, atomGroup: 44, atomRank: 2)
!2339 = !DILocation(line: 810, column: 27, scope: !2321, atomGroup: 42, atomRank: 1)
!2340 = !DILocation(line: 810, column: 13, scope: !2023, atomGroup: 43, atomRank: 1)
!2341 = distinct !{!2341, !2342, !2343}
!2342 = !DILocation(line: 810, column: 13, scope: !2023)
!2343 = !DILocation(line: 812, column: 13, scope: !2023)
!2344 = !DILocation(line: 0, scope: !402, inlinedAt: !2345)
!2345 = distinct !DILocation(line: 814, column: 17, scope: !2346)
!2346 = distinct !DILexicalBlock(scope: !2325, file: !13, line: 813, column: 54)
!2347 = !DILocation(line: 213, column: 39, scope: !402, inlinedAt: !2345, atomGroup: 1, atomRank: 3)
!2348 = !DILocation(line: 215, column: 9, scope: !410, inlinedAt: !2345)
!2349 = !DILocation(line: 215, column: 32, scope: !410, inlinedAt: !2345, atomGroup: 2, atomRank: 2)
!2350 = !DILocation(line: 215, column: 32, scope: !410, inlinedAt: !2345, atomGroup: 2, atomRank: 1)
!2351 = !DILocation(line: 216, column: 9, scope: !414, inlinedAt: !2345)
!2352 = !DILocation(line: 217, column: 5, scope: !414, inlinedAt: !2345)
!2353 = !DILocation(line: 815, column: 21, scope: !2354)
!2354 = distinct !DILexicalBlock(scope: !2346, file: !13, line: 815, column: 21)
!2355 = !DILocation(line: 815, column: 40, scope: !2354, atomGroup: 49, atomRank: 2)
!2356 = !DILocation(line: 815, column: 40, scope: !2354, atomGroup: 49, atomRank: 1)
!2357 = !DILocation(line: 0, scope: !451, inlinedAt: !2358)
!2358 = distinct !DILocation(line: 816, column: 21, scope: !2359)
!2359 = distinct !DILexicalBlock(scope: !2354, file: !13, line: 815, column: 45)
!2360 = !DILocation(line: 242, column: 39, scope: !451, inlinedAt: !2358, atomGroup: 1, atomRank: 3)
!2361 = !DILocation(line: 244, column: 9, scope: !458, inlinedAt: !2358)
!2362 = !DILocation(line: 244, column: 32, scope: !458, inlinedAt: !2358, atomGroup: 2, atomRank: 2)
!2363 = !DILocation(line: 244, column: 32, scope: !458, inlinedAt: !2358, atomGroup: 2, atomRank: 1)
!2364 = !DILocation(line: 245, column: 9, scope: !462, inlinedAt: !2358)
!2365 = !DILocation(line: 246, column: 5, scope: !462, inlinedAt: !2358)
!2366 = !DILocation(line: 813, column: 50, scope: !2325, atomGroup: 50, atomRank: 2)
!2367 = !DILocation(line: 813, column: 27, scope: !2325, atomGroup: 47, atomRank: 1)
!2368 = !DILocation(line: 813, column: 13, scope: !2023, atomGroup: 48, atomRank: 1)
!2369 = distinct !{!2369, !2370, !2371}
!2370 = !DILocation(line: 813, column: 13, scope: !2023)
!2371 = !DILocation(line: 818, column: 13, scope: !2023)
!2372 = !DILocation(line: 832, column: 18, scope: !2024, atomGroup: 53, atomRank: 2)
!2373 = !DILocation(line: 832, column: 16, scope: !2024, atomGroup: 53, atomRank: 1)
!2374 = !DILocation(line: 188, column: 31, scope: !351, inlinedAt: !2375)
!2375 = distinct !DILocation(line: 833, column: 14, scope: !2376)
!2376 = distinct !DILexicalBlock(scope: !2024, file: !13, line: 833, column: 13)
!2377 = !DILocation(line: 188, column: 9, scope: !351, inlinedAt: !2375)
!2378 = !DILocation(line: 188, column: 9, scope: !351, inlinedAt: !2375, atomGroup: 1, atomRank: 2)
!2379 = !DILocation(line: 188, column: 46, scope: !351, inlinedAt: !2375, atomGroup: 1, atomRank: 1)
!2380 = !DILocation(line: 188, column: 71, scope: !351, inlinedAt: !2375)
!2381 = !DILocation(line: 188, column: 49, scope: !351, inlinedAt: !2375)
!2382 = !DILocation(line: 188, column: 49, scope: !351, inlinedAt: !2375, atomGroup: 2, atomRank: 2)
!2383 = !DILocation(line: 188, column: 46, scope: !351, inlinedAt: !2375, atomGroup: 2, atomRank: 1)
!2384 = !DILocation(line: 834, column: 33, scope: !2385)
!2385 = distinct !DILexicalBlock(scope: !2376, file: !13, line: 833, column: 39)
!2386 = !DILocation(line: 0, scope: !363, inlinedAt: !2387)
!2387 = distinct !DILocation(line: 834, column: 13, scope: !2385)
!2388 = !DILocation(line: 196, column: 9, scope: !371, inlinedAt: !2387)
!2389 = !DILocation(line: 196, column: 9, scope: !371, inlinedAt: !2387, atomGroup: 1, atomRank: 2)
!2390 = !DILocation(line: 196, column: 9, scope: !371, inlinedAt: !2387, atomGroup: 1, atomRank: 1)
!2391 = !DILocation(line: 197, column: 34, scope: !369, inlinedAt: !2387, atomGroup: 2, atomRank: 2)
!2392 = !DILocation(line: 0, scope: !369, inlinedAt: !2387)
!2393 = !DILocation(line: 197, column: 56, scope: !369, inlinedAt: !2387)
!2394 = !DILocation(line: 198, column: 5, scope: !370, inlinedAt: !2387)
!2395 = !DILocation(line: 835, column: 33, scope: !2385)
!2396 = !DILocation(line: 0, scope: !363, inlinedAt: !2397)
!2397 = distinct !DILocation(line: 835, column: 13, scope: !2385)
!2398 = !DILocation(line: 196, column: 9, scope: !371, inlinedAt: !2397)
!2399 = !DILocation(line: 196, column: 9, scope: !371, inlinedAt: !2397, atomGroup: 1, atomRank: 2)
!2400 = !DILocation(line: 196, column: 9, scope: !371, inlinedAt: !2397, atomGroup: 1, atomRank: 1)
!2401 = !DILocation(line: 197, column: 34, scope: !369, inlinedAt: !2397, atomGroup: 2, atomRank: 2)
!2402 = !DILocation(line: 0, scope: !369, inlinedAt: !2397)
!2403 = !DILocation(line: 197, column: 56, scope: !369, inlinedAt: !2397)
!2404 = !DILocation(line: 198, column: 5, scope: !370, inlinedAt: !2397)
!2405 = !DILocation(line: 842, column: 18, scope: !2024, atomGroup: 57, atomRank: 2)
!2406 = !DILocation(line: 843, column: 9, scope: !2024, atomGroup: 58, atomRank: 1)
!2407 = !DILocation(line: 847, column: 18, scope: !2024, atomGroup: 59, atomRank: 2)
!2408 = !DILocation(line: 848, column: 9, scope: !2024, atomGroup: 60, atomRank: 1)
!2409 = !DILocation(line: 0, scope: !2024)
!2410 = !DILocation(line: 851, column: 8, scope: !2411)
!2411 = distinct !DILexicalBlock(scope: !1989, file: !13, line: 851, column: 8)
!2412 = !DILocation(line: 851, column: 26, scope: !2411, atomGroup: 61, atomRank: 2)
!2413 = !DILocation(line: 851, column: 29, scope: !2411, atomGroup: 61, atomRank: 1)
!2414 = !DILocation(line: 851, column: 32, scope: !2411)
!2415 = !DILocation(line: 851, column: 40, scope: !2411, atomGroup: 62, atomRank: 1)
!2416 = !DILocation(line: 371, column: 105, scope: !1071, inlinedAt: !2417)
!2417 = distinct !DILocation(line: 851, column: 52, scope: !2411)
!2418 = !DILocation(line: 371, column: 165, scope: !1072, inlinedAt: !2417, atomGroup: 2, atomRank: 1)
!2419 = !DILocation(line: 851, column: 52, scope: !2411)
!2420 = !DILocation(line: 852, column: 9, scope: !2027)
!2421 = !DILocation(line: 852, column: 28, scope: !2027, atomGroup: 64, atomRank: 2)
!2422 = !DILocation(line: 852, column: 32, scope: !2027, atomGroup: 64, atomRank: 1)
!2423 = !DILocation(line: 852, column: 35, scope: !2027)
!2424 = !DILocation(line: 852, column: 42, scope: !2027, atomGroup: 65, atomRank: 2)
!2425 = !DILocation(line: 852, column: 32, scope: !2027, atomGroup: 65, atomRank: 1)
!2426 = !DILocation(line: 0, scope: !2026)
!2427 = !DILocation(line: 856, column: 25, scope: !2428)
!2428 = distinct !DILexicalBlock(scope: !2026, file: !13, line: 856, column: 9)
!2429 = !DILocation(line: 856, column: 23, scope: !2428, atomGroup: 106, atomRank: 1)
!2430 = !DILocation(line: 856, column: 9, scope: !2026, atomGroup: 107, atomRank: 1)
!2431 = !DILocation(line: 857, column: 22, scope: !2432)
!2432 = distinct !DILexicalBlock(scope: !2433, file: !13, line: 857, column: 17)
!2433 = distinct !DILexicalBlock(scope: !2428, file: !13, line: 856, column: 50)
!2434 = !DILocation(line: 857, column: 19, scope: !2432, atomGroup: 69, atomRank: 2)
!2435 = !DILocation(line: 857, column: 36, scope: !2432, atomGroup: 69, atomRank: 1)
!2436 = !DILocation(line: 0, scope: !363, inlinedAt: !2437)
!2437 = distinct !DILocation(line: 858, column: 17, scope: !2438)
!2438 = distinct !DILexicalBlock(scope: !2432, file: !13, line: 857, column: 59)
!2439 = !DILocation(line: 196, column: 9, scope: !371, inlinedAt: !2437)
!2440 = !DILocation(line: 196, column: 9, scope: !371, inlinedAt: !2437, atomGroup: 1, atomRank: 2)
!2441 = !DILocation(line: 196, column: 9, scope: !371, inlinedAt: !2437, atomGroup: 1, atomRank: 1)
!2442 = !DILocation(line: 197, column: 34, scope: !369, inlinedAt: !2437, atomGroup: 2, atomRank: 2)
!2443 = !DILocation(line: 0, scope: !369, inlinedAt: !2437)
!2444 = !DILocation(line: 197, column: 56, scope: !369, inlinedAt: !2437)
!2445 = !DILocation(line: 198, column: 5, scope: !370, inlinedAt: !2437)
!2446 = !DILocation(line: 0, scope: !402, inlinedAt: !2447)
!2447 = distinct !DILocation(line: 859, column: 17, scope: !2438)
!2448 = !DILocation(line: 213, column: 39, scope: !402, inlinedAt: !2447, atomGroup: 1, atomRank: 3)
!2449 = !DILocation(line: 215, column: 9, scope: !410, inlinedAt: !2447)
!2450 = !DILocation(line: 215, column: 32, scope: !410, inlinedAt: !2447, atomGroup: 2, atomRank: 2)
!2451 = !DILocation(line: 215, column: 32, scope: !410, inlinedAt: !2447, atomGroup: 2, atomRank: 1)
!2452 = !DILocation(line: 216, column: 9, scope: !414, inlinedAt: !2447)
!2453 = !DILocation(line: 217, column: 5, scope: !414, inlinedAt: !2447)
!2454 = !DILocation(line: 0, scope: !451, inlinedAt: !2455)
!2455 = distinct !DILocation(line: 860, column: 17, scope: !2438)
!2456 = !DILocation(line: 242, column: 39, scope: !451, inlinedAt: !2455, atomGroup: 1, atomRank: 3)
!2457 = !DILocation(line: 244, column: 9, scope: !458, inlinedAt: !2455)
!2458 = !DILocation(line: 244, column: 32, scope: !458, inlinedAt: !2455, atomGroup: 2, atomRank: 2)
!2459 = !DILocation(line: 244, column: 32, scope: !458, inlinedAt: !2455, atomGroup: 2, atomRank: 1)
!2460 = !DILocation(line: 245, column: 9, scope: !462, inlinedAt: !2455)
!2461 = !DILocation(line: 246, column: 5, scope: !462, inlinedAt: !2455)
!2462 = !DILocation(line: 856, column: 46, scope: !2428, atomGroup: 71, atomRank: 2)
!2463 = !DILocation(line: 856, column: 23, scope: !2428, atomGroup: 67, atomRank: 1)
!2464 = !DILocation(line: 856, column: 9, scope: !2026, atomGroup: 68, atomRank: 1)
!2465 = distinct !{!2465, !2466, !2467}
!2466 = !DILocation(line: 856, column: 9, scope: !2026)
!2467 = !DILocation(line: 862, column: 9, scope: !2026)
!2468 = !DILocation(line: 864, column: 18, scope: !2469, atomGroup: 73, atomRank: 1)
!2469 = distinct !DILexicalBlock(scope: !1989, file: !13, line: 864, column: 9)
!2470 = !DILocation(line: 864, column: 18, scope: !2469, atomGroup: 74, atomRank: 1)
!2471 = !DILocation(line: 865, column: 34, scope: !2472, atomGroup: 75, atomRank: 2)
!2472 = distinct !DILexicalBlock(scope: !2469, file: !13, line: 864, column: 34)
!2473 = !DILocation(line: 865, column: 27, scope: !2472, atomGroup: 75, atomRank: 1)
!2474 = !DILocation(line: 867, column: 5, scope: !2472)
!2475 = !DILocation(line: 868, column: 18, scope: !2476, atomGroup: 77, atomRank: 1)
!2476 = distinct !DILexicalBlock(scope: !1989, file: !13, line: 868, column: 9)
!2477 = !DILocation(line: 869, column: 31, scope: !2478, atomGroup: 78, atomRank: 2)
!2478 = distinct !DILexicalBlock(scope: !2476, file: !13, line: 868, column: 34)
!2479 = !DILocation(line: 869, column: 27, scope: !2478, atomGroup: 78, atomRank: 1)
!2480 = !DILocation(line: 870, column: 5, scope: !2478)
!2481 = !DILocation(line: 872, column: 1, scope: !1989, atomGroup: 79, atomRank: 1)
!2482 = !DISubprogram(name: "Port_ForceClash", scope: !13, file: !13, line: 79, type: !2483, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2483 = !DISubroutineType(types: !2484)
!2484 = !{!9, !2485, !2485}
!2485 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!2486 = !DISubprogram(name: "BtlAct_IsTechniqueId", scope: !13, file: !13, line: 81, type: !322, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2487 = !DISubprogram(name: "Port_ForceClashDone", scope: !13, file: !13, line: 80, type: !1073, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2488 = !DISubprogram(name: "Port_Setting", scope: !13, file: !13, line: 382, type: !2489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2489 = !DISubroutineType(types: !2490)
!2490 = !{!9, !1391, !9}
!2491 = !DISubprogram(name: "Port_AssistScore", scope: !13, file: !13, line: 394, type: !795, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2492 = !DISubprogram(name: "Port_StreamBeamLoop", scope: !13, file: !13, line: 374, type: !319, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
