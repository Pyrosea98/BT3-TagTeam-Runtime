; ModuleID = '/src/src/battle/btl_char_api.c'
source_filename = "/src/src/battle/btl_char_api.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.BtlCharApiSoundSet = type { [4 x %struct.BtlCharApiSound], i32 }
%struct.BtlCharApiSound = type { i32, i32, i8 }
%struct.Vec4 = type { float, float, float, float }

@gBtlChars = external local_unnamed_addr global i32, align 4
@gPortTarget = external local_unnamed_addr global [0 x i32], align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_ObjHasFlags22(i32 noundef %0) local_unnamed_addr #0 !dbg !16 {
    #dbg_value(i32 %0, !23, !DIExpression(), !62)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !63
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !64
    #dbg_value(ptr addrspace(271) %3, !24, !DIExpression(), !62)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !65
  br i1 %4, label %11, label %5, !dbg !67

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2624, !dbg !68
  %7 = load i64, ptr addrspace(271) %6, align 8, !dbg !70
  %8 = and i64 %7, 34, !dbg !71
  %9 = icmp eq i64 %8, 34, !dbg !72
  %10 = zext i1 %9 to i32, !dbg !73
  br label %11, !dbg !74

11:                                               ; preds = %1, %5
  %12 = phi i32 [ %10, %5 ], [ 0, %1 ], !dbg !62
  ret i32 %12, !dbg !75
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !76 dso_local ptr @BtlObj_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_ObjHasFlags42(i32 noundef %0) local_unnamed_addr #0 !dbg !80 {
    #dbg_value(i32 %0, !82, !DIExpression(), !84)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !85
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !86
    #dbg_value(ptr addrspace(271) %3, !83, !DIExpression(), !84)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !87
  br i1 %4, label %11, label %5, !dbg !89

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2624, !dbg !90
  %7 = load i64, ptr addrspace(271) %6, align 8, !dbg !92
  %8 = and i64 %7, 66, !dbg !93
  %9 = icmp eq i64 %8, 66, !dbg !94
  %10 = zext i1 %9 to i32, !dbg !95
  br label %11, !dbg !96

11:                                               ; preds = %1, %5
  %12 = phi i32 [ %10, %5 ], [ 0, %1 ], !dbg !84
  ret i32 %12, !dbg !97
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_AnyHasFlag128() local_unnamed_addr #0 !dbg !98 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !205
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !207
  br i1 %2, label %18, label %3, !dbg !208

3:                                                ; preds = %0
    #dbg_value(i32 0, !102, !DIExpression(), !209)
  %4 = tail call i32 @BtlChar_GetCount() #5, !dbg !210
  %5 = icmp sgt i32 %4, 0, !dbg !211
  br i1 %5, label %6, label %18, !dbg !212

6:                                                ; preds = %3, %14
  %7 = phi i32 [ %15, %14 ], [ 0, %3 ]
    #dbg_value(i32 %7, !102, !DIExpression(), !209)
  %8 = tail call i32 @Port_StorySceneParked(i32 noundef %7) #5, !dbg !213
  %9 = icmp eq i32 %8, 0, !dbg !216
  br i1 %9, label %10, label %14, !dbg !217

10:                                               ; preds = %6
  %11 = tail call ptr @BtlChar_Get(i32 noundef %7) #5, !dbg !218
    #dbg_value(ptr %11, !103, !DIExpression(), !219)
  %12 = tail call i32 @BtlChar_TestFlag(ptr noundef %11, i32 noundef 296) #5, !dbg !220
  %13 = icmp eq i32 %12, 0, !dbg !221
  br i1 %13, label %14, label %18, !dbg !222

14:                                               ; preds = %10, %6
  %15 = add nuw nsw i32 %7, 1, !dbg !223
    #dbg_value(i32 %15, !102, !DIExpression(), !209)
  %16 = tail call i32 @BtlChar_GetCount() #5, !dbg !210
  %17 = icmp slt i32 %15, %16, !dbg !224
  br i1 %17, label %6, label %18, !dbg !225, !llvm.loop !226

18:                                               ; preds = %10, %14, %3, %0
  %19 = phi i32 [ 0, %0 ], [ 0, %3 ], [ 1, %10 ], [ 0, %14 ], !dbg !209
  ret i32 %19, !dbg !229
}

; Function Attrs: noimplicitfloat
declare !dbg !230 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !231 dso_local i32 @Port_StorySceneParked(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !232 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !235 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_AiPairHasFlag128(i32 noundef %0) local_unnamed_addr #0 !dbg !238 {
    #dbg_value(i32 %0, !240, !DIExpression(), !248)
  %2 = tail call i32 @BtlChar_GetCount() #5, !dbg !249
    #dbg_value(i32 %2, !245, !DIExpression(), !248)
  %3 = icmp slt i32 %2, 3, !dbg !250
  br i1 %3, label %10, label %4, !dbg !252

4:                                                ; preds = %1
  %5 = tail call i32 @Port_NetActive() #5, !dbg !253
  %6 = icmp eq i32 %5, 0, !dbg !254
  br i1 %6, label %7, label %10, !dbg !255

7:                                                ; preds = %4
  %8 = tail call i32 @BattleReplay_IsActive() #5, !dbg !256
  %9 = icmp eq i32 %8, 0, !dbg !257
  br i1 %9, label %28, label %10, !dbg !258

10:                                               ; preds = %7, %4, %1
  %11 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !259
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !261
  br i1 %12, label %88, label %13, !dbg !262

13:                                               ; preds = %10
    #dbg_value(i32 0, !102, !DIExpression(), !263)
  %14 = tail call i32 @BtlChar_GetCount() #5, !dbg !264
  %15 = icmp sgt i32 %14, 0, !dbg !265
  br i1 %15, label %16, label %88, !dbg !266

16:                                               ; preds = %13, %24
  %17 = phi i32 [ %25, %24 ], [ 0, %13 ]
    #dbg_value(i32 %17, !102, !DIExpression(), !263)
  %18 = tail call i32 @Port_StorySceneParked(i32 noundef %17) #5, !dbg !267
  %19 = icmp eq i32 %18, 0, !dbg !268
  br i1 %19, label %20, label %24, !dbg !269

20:                                               ; preds = %16
  %21 = tail call ptr @BtlChar_Get(i32 noundef %17) #5, !dbg !270
    #dbg_value(ptr %21, !103, !DIExpression(), !271)
  %22 = tail call i32 @BtlChar_TestFlag(ptr noundef %21, i32 noundef 296) #5, !dbg !272
  %23 = icmp eq i32 %22, 0, !dbg !273
  br i1 %23, label %24, label %88, !dbg !274

24:                                               ; preds = %20, %16
  %25 = add nuw nsw i32 %17, 1, !dbg !275
    #dbg_value(i32 %25, !102, !DIExpression(), !263)
  %26 = tail call i32 @BtlChar_GetCount() #5, !dbg !264
  %27 = icmp slt i32 %25, %26, !dbg !276
  br i1 %27, label %16, label %88, !dbg !277, !llvm.loop !278

28:                                               ; preds = %7
  %29 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !281
  %30 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !282
    #dbg_value(ptr addrspace(271) %30, !241, !DIExpression(), !248)
  %31 = icmp eq ptr addrspace(271) %30, null, !dbg !283
  br i1 %31, label %32, label %50, !dbg !285

32:                                               ; preds = %28
  %33 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !286
  %34 = icmp eq ptr addrspace(271) %33, null, !dbg !288
  br i1 %34, label %88, label %35, !dbg !289

35:                                               ; preds = %32
    #dbg_value(i32 0, !102, !DIExpression(), !290)
  %36 = tail call i32 @BtlChar_GetCount() #5, !dbg !291
  %37 = icmp sgt i32 %36, 0, !dbg !292
  br i1 %37, label %38, label %88, !dbg !293

38:                                               ; preds = %35, %46
  %39 = phi i32 [ %47, %46 ], [ 0, %35 ]
    #dbg_value(i32 %39, !102, !DIExpression(), !290)
  %40 = tail call i32 @Port_StorySceneParked(i32 noundef %39) #5, !dbg !294
  %41 = icmp eq i32 %40, 0, !dbg !295
  br i1 %41, label %42, label %46, !dbg !296

42:                                               ; preds = %38
  %43 = tail call ptr @BtlChar_Get(i32 noundef %39) #5, !dbg !297
    #dbg_value(ptr %43, !103, !DIExpression(), !298)
  %44 = tail call i32 @BtlChar_TestFlag(ptr noundef %43, i32 noundef 296) #5, !dbg !299
  %45 = icmp eq i32 %44, 0, !dbg !300
  br i1 %45, label %46, label %88, !dbg !301

46:                                               ; preds = %42, %38
  %47 = add nuw nsw i32 %39, 1, !dbg !302
    #dbg_value(i32 %47, !102, !DIExpression(), !290)
  %48 = tail call i32 @BtlChar_GetCount() #5, !dbg !291
  %49 = icmp slt i32 %47, %48, !dbg !303
  br i1 %49, label %38, label %88, !dbg !304, !llvm.loop !305

50:                                               ; preds = %28
  %51 = load i32, ptr addrspace(271) %30, align 8, !dbg !308
    #dbg_value(i32 %51, !243, !DIExpression(), !248)
  %52 = icmp ult i32 %51, %2, !dbg !309
  br i1 %52, label %71, label %53, !dbg !311

53:                                               ; preds = %50
  %54 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !312
  %55 = icmp eq ptr addrspace(271) %54, null, !dbg !314
  br i1 %55, label %88, label %56, !dbg !315

56:                                               ; preds = %53
    #dbg_value(i32 0, !102, !DIExpression(), !316)
  %57 = tail call i32 @BtlChar_GetCount() #5, !dbg !317
  %58 = icmp sgt i32 %57, 0, !dbg !318
  br i1 %58, label %59, label %88, !dbg !319

59:                                               ; preds = %56, %67
  %60 = phi i32 [ %68, %67 ], [ 0, %56 ]
    #dbg_value(i32 %60, !102, !DIExpression(), !316)
  %61 = tail call i32 @Port_StorySceneParked(i32 noundef %60) #5, !dbg !320
  %62 = icmp eq i32 %61, 0, !dbg !321
  br i1 %62, label %63, label %67, !dbg !322

63:                                               ; preds = %59
  %64 = tail call ptr @BtlChar_Get(i32 noundef %60) #5, !dbg !323
    #dbg_value(ptr %64, !103, !DIExpression(), !324)
  %65 = tail call i32 @BtlChar_TestFlag(ptr noundef %64, i32 noundef 296) #5, !dbg !325
  %66 = icmp eq i32 %65, 0, !dbg !326
  br i1 %66, label %67, label %88, !dbg !327

67:                                               ; preds = %63, %59
  %68 = add nuw nsw i32 %60, 1, !dbg !328
    #dbg_value(i32 %68, !102, !DIExpression(), !316)
  %69 = tail call i32 @BtlChar_GetCount() #5, !dbg !317
  %70 = icmp slt i32 %68, %69, !dbg !329
  br i1 %70, label %59, label %88, !dbg !330, !llvm.loop !331

71:                                               ; preds = %50
  %72 = zext nneg i32 %51 to i64, !dbg !334
  %73 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %72, !dbg !334
  %74 = load i32, ptr %73, align 4, !dbg !335
    #dbg_value(i32 %74, !244, !DIExpression(), !248)
  %75 = icmp uge i32 %74, %2, !dbg !336
  %76 = icmp eq i32 %74, %51
  %77 = or i1 %75, %76, !dbg !338
  br i1 %77, label %78, label %80, !dbg !338

78:                                               ; preds = %71
  %79 = tail call i32 @BtlCharApi_AnyHasFlag128() #6, !dbg !339
  br label %88, !dbg !340

80:                                               ; preds = %71
  %81 = tail call i32 @BtlChar_TestFlag(ptr noundef %29, i32 noundef 296) #5, !dbg !341
  %82 = icmp eq i32 %81, 0, !dbg !342
  br i1 %82, label %83, label %88, !dbg !343

83:                                               ; preds = %80
  %84 = tail call ptr @BtlChar_Get(i32 noundef %74) #5, !dbg !344
    #dbg_value(ptr %84, !246, !DIExpression(), !345)
  %85 = tail call i32 @BtlChar_TestFlag(ptr noundef %84, i32 noundef 296) #5, !dbg !346
  %86 = icmp ne i32 %85, 0, !dbg !347
  %87 = zext i1 %86 to i32, !dbg !348
  br label %88, !dbg !347

88:                                               ; preds = %67, %63, %46, %42, %24, %20, %56, %53, %35, %32, %13, %10, %80, %83, %78
  %89 = phi i32 [ %87, %83 ], [ 0, %56 ], [ %79, %78 ], [ 0, %53 ], [ 1, %80 ], [ 0, %10 ], [ 0, %13 ], [ 0, %24 ], [ 0, %32 ], [ 0, %35 ], [ 0, %46 ], [ 1, %20 ], [ 1, %42 ], [ 0, %67 ], [ 1, %63 ], !dbg !248
  ret i32 %89, !dbg !349
}

; Function Attrs: noimplicitfloat
declare !dbg !350 dso_local i32 @Port_NetActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !351 dso_local i32 @BattleReplay_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !352 dso_local ptr @BtlChar_FindByObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsHpEmpty(i32 noundef %0) local_unnamed_addr #0 !dbg !353 {
    #dbg_value(i32 %0, !355, !DIExpression(), !357)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !358
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !359
    #dbg_value(ptr addrspace(271) %3, !356, !DIExpression(), !357)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !360
  br i1 %4, label %7, label %5, !dbg !362

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_IsDead(ptr noundef %2) #5, !dbg !363
  br label %7, !dbg !365

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !357
  ret i32 %8, !dbg !366
}

; Function Attrs: noimplicitfloat
declare !dbg !367 dso_local i32 @BtlChar_IsDead(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_TestFlagA4(i32 noundef %0) local_unnamed_addr #0 !dbg !370 {
    #dbg_value(i32 %0, !372, !DIExpression(), !374)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !375
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !376
    #dbg_value(ptr addrspace(271) %3, !373, !DIExpression(), !374)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !377
  br i1 %4, label %7, label %5, !dbg !379

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 164) #5, !dbg !380
  br label %7, !dbg !382

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !374
  ret i32 %8, !dbg !383
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetMemberUnk60(i32 noundef %0) local_unnamed_addr #0 !dbg !384 {
    #dbg_value(i32 %0, !386, !DIExpression(), !388)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !389
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !390
    #dbg_value(ptr addrspace(271) %3, !387, !DIExpression(), !388)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !391
  br i1 %4, label %9, label %5, !dbg !393

5:                                                ; preds = %1
  %6 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %2) #5, !dbg !394
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 32, !dbg !396
  %8 = load i32, ptr %7, align 4, !dbg !397
  br label %9, !dbg !398

9:                                                ; preds = %1, %5
  %10 = phi i32 [ %8, %5 ], [ 0, %1 ], !dbg !388
  ret i32 %10, !dbg !399
}

; Function Attrs: noimplicitfloat
declare !dbg !400 dso_local ptr @BtlMember_GetActiveGauge(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsFlag8Action104(i32 noundef %0) local_unnamed_addr #0 !dbg !416 {
    #dbg_value(i32 %0, !418, !DIExpression(), !420)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !421
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !422
    #dbg_value(ptr addrspace(271) %3, !419, !DIExpression(), !420)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !423
  br i1 %4, label %12, label %5, !dbg !425

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 8) #5, !dbg !426
  %7 = icmp eq i32 %6, 0, !dbg !429
  br i1 %7, label %11, label %8, !dbg !430

8:                                                ; preds = %5
  %9 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #5, !dbg !431
  %10 = icmp eq i32 %9, 260, !dbg !432
  br i1 %10, label %12, label %11, !dbg !433

11:                                               ; preds = %8, %5
  br label %12, !dbg !434

12:                                               ; preds = %1, %8, %11
  %13 = phi i32 [ 1, %8 ], [ 0, %11 ], [ 0, %1 ], !dbg !420
  ret i32 %13, !dbg !435
}

; Function Attrs: noimplicitfloat
declare !dbg !436 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsAction103OrFlagA6(i32 noundef %0) local_unnamed_addr #0 !dbg !437 {
    #dbg_value(i32 %0, !439, !DIExpression(), !441)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !442
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !443
    #dbg_value(ptr addrspace(271) %3, !440, !DIExpression(), !441)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !444
  br i1 %4, label %12, label %5, !dbg !446

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAct_GetCurrent(ptr noundef %2) #5, !dbg !447
  %7 = icmp eq i32 %6, 259, !dbg !450
  br i1 %7, label %12, label %8, !dbg !451

8:                                                ; preds = %5
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 166) #5, !dbg !452
  %10 = icmp ne i32 %9, 0, !dbg !453
  %11 = zext i1 %10 to i32, !dbg !454
  br label %12, !dbg !455

12:                                               ; preds = %1, %5, %8
  %13 = phi i32 [ 1, %5 ], [ %11, %8 ], [ 0, %1 ], !dbg !441
  ret i32 %13, !dbg !456
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_HasMemberUnk70(i32 noundef %0) local_unnamed_addr #0 !dbg !457 {
    #dbg_value(i32 %0, !459, !DIExpression(), !461)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !462
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !463
    #dbg_value(ptr addrspace(271) %3, !460, !DIExpression(), !461)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !464
  br i1 %4, label %7, label %5, !dbg !466

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestMemberUnk70(ptr noundef %2) #5, !dbg !467
  br label %7, !dbg !469

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !461
  ret i32 %8, !dbg !470
}

; Function Attrs: noimplicitfloat
declare !dbg !471 dso_local i32 @BtlChar_TestMemberUnk70(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_SetHeldFlagA7(i32 noundef %0) local_unnamed_addr #0 !dbg !472 {
    #dbg_value(i32 %0, !476, !DIExpression(), !478)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !479
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !480
    #dbg_value(ptr addrspace(271) %3, !477, !DIExpression(), !478)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !481
  br i1 %4, label %6, label %5, !dbg !483

5:                                                ; preds = %1
  tail call void @BtlChar_SetHeldFlag(ptr noundef %2, i32 noundef 167) #5, !dbg !484
  br label %6, !dbg !486

6:                                                ; preds = %5, %1
  ret void, !dbg !487
}

; Function Attrs: noimplicitfloat
declare !dbg !488 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_SetHeldFlagA8(i32 noundef %0) local_unnamed_addr #0 !dbg !491 {
    #dbg_value(i32 %0, !493, !DIExpression(), !495)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !496
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !497
    #dbg_value(ptr addrspace(271) %3, !494, !DIExpression(), !495)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !498
  br i1 %4, label %6, label %5, !dbg !500

5:                                                ; preds = %1
  tail call void @BtlChar_SetHeldFlag(ptr noundef %2, i32 noundef 168) #5, !dbg !501
  br label %6, !dbg !503

6:                                                ; preds = %5, %1
  ret void, !dbg !504
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_SetHeldFlagA9(i32 noundef %0) local_unnamed_addr #0 !dbg !505 {
    #dbg_value(i32 %0, !507, !DIExpression(), !509)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !510
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !511
    #dbg_value(ptr addrspace(271) %3, !508, !DIExpression(), !509)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !512
  br i1 %4, label %6, label %5, !dbg !514

5:                                                ; preds = %1
  tail call void @BtlChar_SetHeldFlag(ptr noundef %2, i32 noundef 169) #5, !dbg !515
  br label %6, !dbg !517

6:                                                ; preds = %5, %1
  ret void, !dbg !518
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_SetHeldFlagAA(i32 noundef %0) local_unnamed_addr #0 !dbg !519 {
    #dbg_value(i32 %0, !521, !DIExpression(), !523)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !524
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !525
    #dbg_value(ptr addrspace(271) %3, !522, !DIExpression(), !523)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !526
  br i1 %4, label %6, label %5, !dbg !528

5:                                                ; preds = %1
  tail call void @BtlChar_SetHeldFlag(ptr noundef %2, i32 noundef 170) #5, !dbg !529
  br label %6, !dbg !531

6:                                                ; preds = %5, %1
  ret void, !dbg !532
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_SetHeldFlagAB(i32 noundef %0) local_unnamed_addr #0 !dbg !533 {
    #dbg_value(i32 %0, !535, !DIExpression(), !537)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !538
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !539
    #dbg_value(ptr addrspace(271) %3, !536, !DIExpression(), !537)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !540
  br i1 %4, label %6, label %5, !dbg !542

5:                                                ; preds = %1
  tail call void @BtlChar_SetHeldFlag(ptr noundef %2, i32 noundef 171) #5, !dbg !543
  br label %6, !dbg !545

6:                                                ; preds = %5, %1
  ret void, !dbg !546
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_PlaySoundAt(ptr noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3, float noundef %4) local_unnamed_addr #0 !dbg !547 {
    #dbg_value(ptr %0, !552, !DIExpression(), !557)
    #dbg_value(i32 %1, !553, !DIExpression(), !557)
    #dbg_value(i32 %2, !554, !DIExpression(), !557)
    #dbg_value(float %3, !555, !DIExpression(), !557)
    #dbg_value(float %4, !556, !DIExpression(), !557)
  tail call void @BtlCharSnd_RequestAt(ptr noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3, float noundef %4) #5, !dbg !558
  ret void, !dbg !559
}

; Function Attrs: noimplicitfloat
declare !dbg !560 dso_local void @BtlCharSnd_RequestAt(ptr noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_PlayTechniqueSound(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !561 {
    #dbg_value(i32 %0, !565, !DIExpression(), !569)
    #dbg_value(i32 %1, !566, !DIExpression(), !569)
    #dbg_value(i32 -1, !567, !DIExpression(), !569)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !570
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !571
    #dbg_value(ptr addrspace(271) %4, !568, !DIExpression(), !569)
  %5 = icmp ne ptr addrspace(271) %4, null, !dbg !572
  %6 = icmp ult i32 %1, 4
  %7 = and i1 %6, %5, !dbg !574
  br i1 %7, label %8, label %14, !dbg !574

8:                                                ; preds = %2
  %9 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %3) #5, !dbg !575
  switch i32 %9, label %14 [
    i32 0, label %11
    i32 1, label %10
  ], !dbg !577

10:                                               ; preds = %8
    #dbg_value(i32 41, !567, !DIExpression(), !569)
  br label %11, !dbg !578

11:                                               ; preds = %8, %10
  %12 = phi i32 [ 41, %10 ], [ 37, %8 ], !dbg !569
    #dbg_value(i32 %12, !567, !DIExpression(), !569)
  %13 = add nuw nsw i32 %12, %1, !dbg !580
  tail call void @BtlCharSnd_PlayOwn(ptr noundef %3, i32 noundef %13) #5, !dbg !583
  br label %14, !dbg !584

14:                                               ; preds = %8, %11, %2
  ret i32 undef, !dbg !585
}

; Function Attrs: noimplicitfloat
declare !dbg !586 dso_local i32 @BtlAct_GetCurrentClass(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !587 dso_local void @BtlCharSnd_PlayOwn(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local range(i32 0, 5) i32 @BtlCharApi_GetSoundCount(i32 noundef %0) local_unnamed_addr #3 !dbg !588 {
    #dbg_value(i32 %0, !590, !DIExpression(), !601)
    #dbg_value(i32 0, !591, !DIExpression(), !601)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !602
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !604
  br i1 %3, label %26, label %4, !dbg !605

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 12, !dbg !606
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !606
  %7 = getelementptr inbounds %struct.BtlCharApiSoundSet, ptr addrspace(271) %6, i32 %0, !dbg !607
    #dbg_value(ptr addrspace(271) %7, !593, !DIExpression(), !601)
    #dbg_value(i32 0, !592, !DIExpression(), !601)
    #dbg_value(i32 0, !591, !DIExpression(), !601)
    #dbg_value(ptr addrspace(271) %7, !593, !DIExpression(), !601)
    #dbg_value(i32 0, !592, !DIExpression(), !601)
    #dbg_value(i32 0, !591, !DIExpression(), !601)
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !608
  %9 = icmp sgt i32 %8, -1, !dbg !612
  %10 = zext i1 %9 to i32, !dbg !612
    #dbg_value(i32 %10, !591, !DIExpression(), !601)
    #dbg_value(i32 1, !592, !DIExpression(), !601)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !613
    #dbg_value(ptr addrspace(271) %11, !593, !DIExpression(), !601)
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !608
  %13 = icmp sgt i32 %12, -1, !dbg !614
  %14 = zext i1 %13 to i32, !dbg !614
  %15 = add nuw nsw i32 %10, %14, !dbg !614
    #dbg_value(i32 %15, !591, !DIExpression(), !601)
    #dbg_value(i32 2, !592, !DIExpression(), !601)
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 24, !dbg !615
    #dbg_value(ptr addrspace(271) %16, !593, !DIExpression(), !601)
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !608
  %18 = icmp sgt i32 %17, -1, !dbg !616
  %19 = zext i1 %18 to i32, !dbg !616
  %20 = add nuw nsw i32 %15, %19, !dbg !616
    #dbg_value(i32 %20, !591, !DIExpression(), !601)
    #dbg_value(i32 3, !592, !DIExpression(), !601)
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 36, !dbg !617
    #dbg_value(ptr addrspace(271) %21, !593, !DIExpression(), !601)
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !608
  %23 = icmp sgt i32 %22, -1, !dbg !618
  %24 = zext i1 %23 to i32, !dbg !618
  %25 = add nuw nsw i32 %20, %24, !dbg !618
    #dbg_value(i32 %25, !591, !DIExpression(), !601)
    #dbg_value(i32 4, !592, !DIExpression(), !601)
    #dbg_value(ptr addrspace(271) %21, !593, !DIExpression(DW_OP_plus_uconst, 12, DW_OP_stack_value), !601)
  br label %26, !dbg !619

26:                                               ; preds = %4, %1
  %27 = phi i32 [ 0, %1 ], [ %25, %4 ], !dbg !601
  ret i32 %27, !dbg !619
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetSound(i32 noundef %0, i32 noundef %1, ptr noundef writeonly captures(address_is_null) %2, ptr noundef writeonly captures(address_is_null) %3, ptr noundef writeonly captures(address_is_null) %4) local_unnamed_addr #0 !dbg !620 {
    #dbg_value(i32 %0, !625, !DIExpression(), !633)
    #dbg_value(i32 %1, !626, !DIExpression(), !633)
    #dbg_value(ptr %2, !627, !DIExpression(), !633)
    #dbg_value(ptr %3, !628, !DIExpression(), !633)
    #dbg_value(ptr %4, !629, !DIExpression(), !633)
    #dbg_value(i32 0, !630, !DIExpression(), !633)
  %6 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !634
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !636
  br i1 %7, label %58, label %8, !dbg !637

8:                                                ; preds = %5
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 12, !dbg !638
  %10 = load ptr addrspace(271), ptr addrspace(271) %9, align 4, !dbg !638
  %11 = getelementptr inbounds %struct.BtlCharApiSoundSet, ptr addrspace(271) %10, i32 %0, !dbg !639
    #dbg_value(ptr addrspace(271) %11, !632, !DIExpression(), !633)
    #dbg_value(i32 0, !631, !DIExpression(), !633)
    #dbg_value(i32 0, !630, !DIExpression(), !633)
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !640
  %13 = icmp sgt i32 %12, -1, !dbg !644
  br i1 %13, label %14, label %33, !dbg !645

14:                                               ; preds = %8
  %15 = icmp eq i32 %1, 0, !dbg !646
  br i1 %15, label %16, label %33, !dbg !649

16:                                               ; preds = %51, %47, %38, %14
  %17 = phi ptr addrspace(271) [ %11, %14 ], [ %35, %38 ], [ %44, %47 ], [ %53, %51 ]
  %18 = phi i32 [ %12, %14 ], [ %36, %38 ], [ %45, %47 ], [ %54, %51 ], !dbg !640
  %19 = icmp eq ptr %2, null, !dbg !650
  br i1 %19, label %21, label %20, !dbg !653

20:                                               ; preds = %16
  store i32 %18, ptr %2, align 4, !dbg !654
  br label %21, !dbg !656

21:                                               ; preds = %20, %16
  %22 = icmp eq ptr %3, null, !dbg !657
  br i1 %22, label %28, label %23, !dbg !659

23:                                               ; preds = %21
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 8, !dbg !660
  %25 = load i8, ptr addrspace(271) %24, align 4, !dbg !660
  %26 = zext i8 %25 to i32, !dbg !662
  %27 = tail call i32 @BtlCharSnd_GetBankMask(i32 noundef %26) #5, !dbg !663
  store i32 %27, ptr %3, align 4, !dbg !664
  br label %28, !dbg !665

28:                                               ; preds = %23, %21
  %29 = icmp eq ptr %4, null, !dbg !666
  br i1 %29, label %58, label %30, !dbg !668

30:                                               ; preds = %28
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4, !dbg !669
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !671
  store i32 %32, ptr %4, align 4, !dbg !672
  br label %58, !dbg !673

33:                                               ; preds = %14, %8
  %34 = phi i32 [ 0, %8 ], [ 1, %14 ], !dbg !633
    #dbg_value(i32 %34, !630, !DIExpression(), !633)
    #dbg_value(i32 1, !631, !DIExpression(), !633)
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 12, !dbg !674
    #dbg_value(ptr addrspace(271) %35, !632, !DIExpression(), !633)
  %36 = load i32, ptr addrspace(271) %35, align 4, !dbg !640
  %37 = icmp sgt i32 %36, -1, !dbg !675
  br i1 %37, label %38, label %42, !dbg !676

38:                                               ; preds = %33
  %39 = icmp eq i32 %34, %1, !dbg !677
  br i1 %39, label %16, label %40, !dbg !678

40:                                               ; preds = %38
  %41 = add nuw nsw i32 %34, 1, !dbg !679
    #dbg_value(i32 %41, !630, !DIExpression(), !633)
  br label %42, !dbg !680

42:                                               ; preds = %40, %33
  %43 = phi i32 [ %41, %40 ], [ %34, %33 ], !dbg !633
    #dbg_value(i32 %43, !630, !DIExpression(), !633)
    #dbg_value(i32 2, !631, !DIExpression(), !633)
  %44 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 24, !dbg !681
    #dbg_value(ptr addrspace(271) %44, !632, !DIExpression(), !633)
  %45 = load i32, ptr addrspace(271) %44, align 4, !dbg !640
  %46 = icmp sgt i32 %45, -1, !dbg !682
  br i1 %46, label %47, label %51, !dbg !683

47:                                               ; preds = %42
  %48 = icmp eq i32 %43, %1, !dbg !684
  br i1 %48, label %16, label %49, !dbg !685

49:                                               ; preds = %47
  %50 = add nuw nsw i32 %43, 1, !dbg !686
    #dbg_value(i32 %50, !630, !DIExpression(), !633)
  br label %51, !dbg !680

51:                                               ; preds = %49, %42
  %52 = phi i32 [ %50, %49 ], [ %43, %42 ], !dbg !633
    #dbg_value(i32 %52, !630, !DIExpression(), !633)
    #dbg_value(i32 3, !631, !DIExpression(), !633)
  %53 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 36, !dbg !687
    #dbg_value(ptr addrspace(271) %53, !632, !DIExpression(), !633)
  %54 = load i32, ptr addrspace(271) %53, align 4, !dbg !640
  %55 = icmp sgt i32 %54, -1, !dbg !688
  %56 = icmp eq i32 %52, %1
  %57 = select i1 %55, i1 %56, i1 false, !dbg !689
  br i1 %57, label %16, label %58, !dbg !689

58:                                               ; preds = %51, %28, %30, %5
  ret void, !dbg !690
}

; Function Attrs: noimplicitfloat
declare !dbg !691 dso_local i32 @BtlCharSnd_GetBankMask(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_ObjClearMaskBit3(i32 noundef %0) local_unnamed_addr #0 !dbg !692 {
    #dbg_value(i32 %0, !694, !DIExpression(), !696)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !697
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !698
    #dbg_value(ptr addrspace(271) %3, !695, !DIExpression(), !696)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !699
  br i1 %4, label %6, label %5, !dbg !701

5:                                                ; preds = %1
  tail call void @BtlObj_SetColorMode(ptr noundef %2, i32 noundef 3, i32 noundef 0) #5, !dbg !702
  br label %6, !dbg !704

6:                                                ; preds = %5, %1
  ret void, !dbg !705
}

; Function Attrs: noimplicitfloat
declare !dbg !706 dso_local void @BtlObj_SetColorMode(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_ObjSetMaskBit3(i32 noundef %0) local_unnamed_addr #0 !dbg !709 {
    #dbg_value(i32 %0, !711, !DIExpression(), !713)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !714
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !715
    #dbg_value(ptr addrspace(271) %3, !712, !DIExpression(), !713)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !716
  br i1 %4, label %6, label %5, !dbg !718

5:                                                ; preds = %1
  tail call void @BtlObj_SetColorMode(ptr noundef %2, i32 noundef 3, i32 noundef 1) #5, !dbg !719
  br label %6, !dbg !721

6:                                                ; preds = %5, %1
  ret void, !dbg !722
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_ObjTestFlagBit21(i32 noundef %0) local_unnamed_addr #0 !dbg !723 {
    #dbg_value(i32 %0, !725, !DIExpression(), !727)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !728
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !729
    #dbg_value(ptr addrspace(271) %3, !726, !DIExpression(), !727)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !730
  br i1 %4, label %10, label %5, !dbg !732

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2624, !dbg !733
  %7 = load i32, ptr addrspace(271) %6, align 8, !dbg !735
  %8 = lshr i32 %7, 21, !dbg !736
  %9 = and i32 %8, 1, !dbg !737
  br label %10, !dbg !738

10:                                               ; preds = %1, %5
  %11 = phi i32 [ %9, %5 ], [ 0, %1 ], !dbg !727
  ret i32 %11, !dbg !739
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetUnkE44(i32 noundef %0) local_unnamed_addr #0 !dbg !740 {
    #dbg_value(i32 %0, !744, !DIExpression(), !746)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !747
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !748
    #dbg_value(ptr addrspace(271) %3, !745, !DIExpression(), !746)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !749
  br i1 %4, label %8, label %5, !dbg !751

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3652, !dbg !752
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !754
  br label %8, !dbg !755

8:                                                ; preds = %1, %5
  %9 = phi float [ %7, %5 ], [ 0.000000e+00, %1 ], !dbg !746
  ret float %9, !dbg !756
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetUnkE5CRatio(i32 noundef %0) local_unnamed_addr #0 !dbg !757 {
    #dbg_value(i32 %0, !759, !DIExpression(), !761)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !762
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !763
    #dbg_value(ptr addrspace(271) %3, !760, !DIExpression(), !761)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !764
  br i1 %4, label %11, label %5, !dbg !766

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3676, !dbg !767
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !767
  %8 = sitofp i32 %7 to float, !dbg !768
  %9 = fdiv float %8, 3.000000e+00, !dbg !769
  %10 = tail call float @BtlUtil_ClampF(float noundef %9, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !770
  br label %11, !dbg !771

11:                                               ; preds = %1, %5
  %12 = phi float [ %10, %5 ], [ 0.000000e+00, %1 ], !dbg !761
  ret float %12, !dbg !772
}

; Function Attrs: noimplicitfloat
declare !dbg !773 dso_local float @BtlUtil_ClampF(float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetUnkE60Ratio(i32 noundef %0) local_unnamed_addr #0 !dbg !776 {
    #dbg_value(i32 %0, !778, !DIExpression(), !780)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !781
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !782
    #dbg_value(ptr addrspace(271) %3, !779, !DIExpression(), !780)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !783
  br i1 %4, label %11, label %5, !dbg !785

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3680, !dbg !786
  %7 = load i32, ptr addrspace(271) %6, align 8, !dbg !786
  %8 = sitofp i32 %7 to float, !dbg !787
  %9 = fdiv float %8, 5.000000e+00, !dbg !788
  %10 = tail call float @BtlUtil_ClampF(float noundef %9, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !789
  br label %11, !dbg !790

11:                                               ; preds = %1, %5
  %12 = phi float [ %10, %5 ], [ 0.000000e+00, %1 ], !dbg !780
  ret float %12, !dbg !791
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_ObjSetFlag100(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !792 {
    #dbg_value(i32 %0, !796, !DIExpression(), !799)
    #dbg_value(i32 %1, !797, !DIExpression(), !799)
  %3 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !800
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !801
    #dbg_value(ptr addrspace(271) %4, !798, !DIExpression(), !799)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !802
  br i1 %5, label %13, label %6, !dbg !804

6:                                                ; preds = %2
  %7 = icmp eq i32 %1, 0, !dbg !805
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2624, !dbg !808
  %9 = load i32, ptr addrspace(271) %8, align 8, !dbg !808
  %10 = and i32 %9, -257, !dbg !809
  %11 = select i1 %7, i32 0, i32 256, !dbg !809
  %12 = or disjoint i32 %10, %11, !dbg !809
  store i32 %12, ptr addrspace(271) %8, align 8, !dbg !808
  br label %13, !dbg !810

13:                                               ; preds = %6, %2
  ret void, !dbg !810
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_ObjHasFlags102(i32 noundef %0) local_unnamed_addr #0 !dbg !811 {
    #dbg_value(i32 %0, !813, !DIExpression(), !815)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !816
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !817
    #dbg_value(ptr addrspace(271) %3, !814, !DIExpression(), !815)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !818
  br i1 %4, label %11, label %5, !dbg !820

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2624, !dbg !821
  %7 = load i64, ptr addrspace(271) %6, align 8, !dbg !823
  %8 = and i64 %7, 258, !dbg !824
  %9 = icmp eq i64 %8, 258, !dbg !825
  %10 = zext i1 %9 to i32, !dbg !826
  br label %11, !dbg !827

11:                                               ; preds = %1, %5
  %12 = phi i32 [ %10, %5 ], [ 0, %1 ], !dbg !815
  ret i32 %12, !dbg !828
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsTargetBelowHalfHp(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !829 {
    #dbg_value(i32 %0, !833, !DIExpression(), !838)
    #dbg_value(i32 %1, !834, !DIExpression(), !838)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !839
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !840
    #dbg_value(ptr addrspace(271) %4, !835, !DIExpression(), !838)
  %5 = tail call ptr @BtlChar_FindByObjId(i32 noundef %1) #5, !dbg !841
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !842
    #dbg_value(ptr addrspace(271) %6, !836, !DIExpression(), !838)
    #dbg_value(i32 0, !837, !DIExpression(), !838)
  %7 = icmp ne ptr addrspace(271) %4, null, !dbg !843
  %8 = icmp ne ptr addrspace(271) %6, null
  %9 = select i1 %7, i1 %8, i1 false, !dbg !845
  br i1 %9, label %10, label %25, !dbg !845

10:                                               ; preds = %2
  %11 = tail call i32 @BtlChar_IsDead(ptr noundef %3) #5, !dbg !846
  %12 = icmp eq i32 %11, 0, !dbg !849
  br i1 %12, label %13, label %25, !dbg !850

13:                                               ; preds = %10
  %14 = tail call i32 @BtlChar_IsDead(ptr noundef %5) #5, !dbg !851
  %15 = icmp eq i32 %14, 0, !dbg !853
  br i1 %15, label %16, label %25, !dbg !854

16:                                               ; preds = %13
  %17 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %5) #5, !dbg !855
  %18 = load i32, ptr %17, align 4, !dbg !856
  %19 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %5) #5, !dbg !857
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 4, !dbg !858
  %21 = load i32, ptr %20, align 4, !dbg !858
  %22 = sdiv i32 %21, 2, !dbg !859
  %23 = icmp slt i32 %18, %22, !dbg !860
  %24 = zext i1 %23 to i32, !dbg !861
  br label %25, !dbg !862

25:                                               ; preds = %2, %13, %10, %16
  %26 = phi i32 [ 0, %13 ], [ 0, %10 ], [ %24, %16 ], [ 0, %2 ], !dbg !838
  ret i32 %26, !dbg !863
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_CanTechniqueFinish(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !864 {
    #dbg_value(i32 %0, !866, !DIExpression(), !872)
    #dbg_value(i32 %1, !867, !DIExpression(), !872)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !873
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !874
    #dbg_value(ptr addrspace(271) %4, !868, !DIExpression(), !872)
  %5 = tail call ptr @BtlChar_FindByObjId(i32 noundef %1) #5, !dbg !875
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !876
    #dbg_value(ptr addrspace(271) %6, !869, !DIExpression(), !872)
    #dbg_value(i32 0, !871, !DIExpression(), !872)
  %7 = icmp ne ptr addrspace(271) %4, null, !dbg !877
  %8 = icmp ne ptr addrspace(271) %6, null
  %9 = select i1 %7, i1 %8, i1 false, !dbg !879
  br i1 %9, label %10, label %28, !dbg !879

10:                                               ; preds = %2
  %11 = tail call i32 @BtlAct_GetCurrent(ptr noundef %3) #5, !dbg !880
  %12 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %11) #5, !dbg !883
  %13 = icmp eq i32 %12, 0, !dbg !884
  br i1 %13, label %28, label %14, !dbg !885

14:                                               ; preds = %10
  %15 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %3) #5, !dbg !886
    #dbg_value(i32 %15, !870, !DIExpression(), !872)
  %16 = tail call i32 @BtlSuper_GetFlags(ptr noundef %3, i32 noundef %15) #5, !dbg !887
  %17 = and i32 %16, 524288, !dbg !889
  %18 = icmp eq i32 %17, 0, !dbg !890
  br i1 %18, label %28, label %19, !dbg !891

19:                                               ; preds = %14
  %20 = tail call i32 @BtlSuper_IsThrow(ptr noundef %3, i32 noundef %15) #5, !dbg !892
  %21 = icmp eq i32 %20, 0, !dbg !894
  br i1 %21, label %22, label %28, !dbg !895

22:                                               ; preds = %19
  %23 = tail call ptr @BtlMember_GetActiveGauge(ptr noundef %5) #5, !dbg !896
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 32, !dbg !897
  %25 = load i32, ptr %24, align 4, !dbg !897
  %26 = icmp eq i32 %25, 0, !dbg !898
  %27 = zext i1 %26 to i32, !dbg !899
  br label %28, !dbg !900

28:                                               ; preds = %2, %19, %14, %10, %22
  %29 = phi i32 [ 0, %14 ], [ %27, %22 ], [ 0, %10 ], [ 0, %19 ], [ 0, %2 ], !dbg !872
  ret i32 %29, !dbg !901
}

; Function Attrs: noimplicitfloat
declare !dbg !902 dso_local i32 @BtlAct_IsTechniqueId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !903 dso_local i32 @BtlSuper_GetFlags(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !904 dso_local i32 @BtlSuper_IsThrow(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetMgrTimerRatio() local_unnamed_addr #0 !dbg !905 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !908
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !910
  br i1 %2, label %9, label %3, !dbg !911

3:                                                ; preds = %0
  %4 = getelementptr inbounds nuw i8, ptr addrspace(271) %1, i32 28, !dbg !912
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !912
  %6 = sitofp i32 %5 to float, !dbg !913
  %7 = fdiv float %6, 9.000000e+01, !dbg !914
  %8 = tail call float @BtlUtil_ClampF(float noundef %7, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !915
  br label %9, !dbg !916

9:                                                ; preds = %0, %3
  %10 = phi float [ %8, %3 ], [ 0.000000e+00, %0 ], !dbg !917
  ret float %10, !dbg !918
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_RumbleNear(ptr noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4) local_unnamed_addr #0 !dbg !919 {
  %6 = alloca %struct.Vec4, align 4, !DIAssignID !939
    #dbg_assign(i1 poison, !928, !DIExpression(), !939, ptr %6, !DIExpression(), !940)
    #dbg_value(ptr %0, !923, !DIExpression(), !940)
    #dbg_value(float %1, !924, !DIExpression(), !940)
    #dbg_value(float %2, !925, !DIExpression(), !940)
    #dbg_value(float %3, !926, !DIExpression(), !940)
    #dbg_value(float %4, !927, !DIExpression(), !940)
  call void @llvm.lifetime.start.p0(ptr nonnull %6) #7, !dbg !941
  %7 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !942
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !944
  br i1 %8, label %34, label %9, !dbg !945

9:                                                ; preds = %5
    #dbg_value(i32 0, !929, !DIExpression(), !940)
  %10 = tail call i32 @BtlChar_GetCount() #5, !dbg !946
  %11 = icmp sgt i32 %10, 0, !dbg !947
  br i1 %11, label %12, label %34, !dbg !948

12:                                               ; preds = %9
  %13 = fsub float %2, %1
  br label %14, !dbg !948

14:                                               ; preds = %12, %30
  %15 = phi i32 [ 0, %12 ], [ %31, %30 ]
    #dbg_value(i32 %15, !929, !DIExpression(), !940)
  %16 = call ptr @BtlChar_Get(i32 noundef %15) #5, !dbg !949
    #dbg_value(ptr addrspace(271) poison, !930, !DIExpression(), !940)
    #dbg_value(ptr %0, !933, !DIExpression(), !950)
  %17 = call ptr @BtlChar_GetPos(ptr noundef %16) #5, !dbg !951
    #dbg_value(ptr %17, !937, !DIExpression(), !950)
    #dbg_value(ptr %6, !938, !DIExpression(), !950)
  call void @Vec4_Sub(ptr noundef nonnull %6, ptr noundef %17, ptr noundef %0) #5, !dbg !952
  %18 = call float @Vec3_Length(ptr noundef nonnull %6) #5, !dbg !953
  %19 = fsub float %18, %1, !dbg !954
  %20 = fdiv float %19, %13, !dbg !955
  %21 = fsub float 1.000000e+00, %20, !dbg !956
    #dbg_value(float %21, !931, !DIExpression(), !940)
  %22 = fcmp olt float %21, 0.000000e+00, !dbg !957
  br i1 %22, label %30, label %23, !dbg !959

23:                                               ; preds = %14
  %24 = fcmp ogt float %21, 1.000000e+00, !dbg !960
  %25 = select i1 %24, float 1.000000e+00, float %21, !dbg !962
    #dbg_value(float %25, !931, !DIExpression(), !940)
  %26 = fmul float %4, %25, !dbg !963
    #dbg_value(float %26, !932, !DIExpression(), !940)
  %27 = fmul float %3, %25, !dbg !964
  call void @BtlChar_SetVibration(ptr noundef %16, float noundef %27, float noundef %26) #5, !dbg !965
  %28 = fcmp ogt float %25, 5.000000e-01, !dbg !966
  br i1 %28, label %29, label %30, !dbg !968

29:                                               ; preds = %23
  call void @BtlChar_SetSmallVibration(ptr noundef %16, float noundef %26) #5, !dbg !969
  br label %30, !dbg !971

30:                                               ; preds = %23, %29, %14
  %31 = add nuw nsw i32 %15, 1, !dbg !972
    #dbg_value(i32 %31, !929, !DIExpression(), !940)
  %32 = call i32 @BtlChar_GetCount() #5, !dbg !946
  %33 = icmp slt i32 %31, %32, !dbg !973
  br i1 %33, label %14, label %34, !dbg !974, !llvm.loop !975

34:                                               ; preds = %30, %9, %5
  call void @llvm.lifetime.end.p0(ptr nonnull %6) #7, !dbg !978
  ret void, !dbg !979
}

; Function Attrs: noimplicitfloat
declare !dbg !980 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !983 dso_local void @Vec4_Sub(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !986 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !989 dso_local void @BtlChar_SetVibration(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !992 dso_local void @BtlChar_SetSmallVibration(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_ObjTestAttr(i32 noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !995 {
    #dbg_value(i32 %0, !999, !DIExpression(), !1003)
    #dbg_value(i64 %1, !1000, !DIExpression(), !1003)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1004
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1005
    #dbg_value(ptr addrspace(271) %4, !1001, !DIExpression(), !1003)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1006
  br i1 %5, label %8, label %6, !dbg !1008

6:                                                ; preds = %2
  %7 = tail call i32 @BtlAnim_TestAttr(ptr noundef %3, i64 noundef %1) #5, !dbg !1009
  br label %14, !dbg !1011

8:                                                ; preds = %2
  %9 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1012
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !1013
    #dbg_value(ptr addrspace(271) %10, !1002, !DIExpression(), !1003)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !1014
  br i1 %11, label %14, label %12, !dbg !1016

12:                                               ; preds = %8
  %13 = tail call i32 @BtlObjAnim_TestEvent(ptr noundef %9, i64 noundef %1) #5, !dbg !1017
  br label %14, !dbg !1019

14:                                               ; preds = %8, %12, %6
  %15 = phi i32 [ %7, %6 ], [ %13, %12 ], [ 0, %8 ], !dbg !1003
  ret i32 %15, !dbg !1020
}

; Function Attrs: noimplicitfloat
declare !dbg !1021 dso_local i32 @BtlAnim_TestAttr(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1024 dso_local i32 @BtlObjAnim_TestEvent(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_ObjGetAttrValue(i32 noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !1027 {
    #dbg_value(i32 %0, !1029, !DIExpression(), !1032)
    #dbg_value(i64 %1, !1030, !DIExpression(), !1032)
  %3 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1033
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1034
    #dbg_value(ptr addrspace(271) %4, !1031, !DIExpression(), !1032)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1035
  br i1 %5, label %8, label %6, !dbg !1037

6:                                                ; preds = %2
  %7 = tail call i32 @BtlObjAnim_GetEventArg(ptr noundef %3, i64 noundef %1) #5, !dbg !1038
  br label %8, !dbg !1040

8:                                                ; preds = %2, %6
  %9 = phi i32 [ %7, %6 ], [ 0, %2 ], !dbg !1032
  ret i32 %9, !dbg !1041
}

; Function Attrs: noimplicitfloat
declare !dbg !1042 dso_local i32 @BtlObjAnim_GetEventArg(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_ObjGetAttrKind(i32 noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !1043 {
    #dbg_value(i32 %0, !1045, !DIExpression(), !1050)
    #dbg_value(i64 %1, !1046, !DIExpression(), !1050)
  %3 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1051
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1052
    #dbg_value(ptr addrspace(271) %4, !1047, !DIExpression(), !1050)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1053
  br i1 %5, label %11, label %6, !dbg !1055

6:                                                ; preds = %2
  %7 = tail call i32 @BtlObjAnim_GetEventArg(ptr noundef %3, i64 noundef %1) #5, !dbg !1056
    #dbg_value(i32 %7, !1048, !DIExpression(), !1050)
    #dbg_value(i32 0, !1049, !DIExpression(), !1050)
  %8 = icmp eq i32 %7, 0, !dbg !1058
  br i1 %8, label %11, label %9, !dbg !1060

9:                                                ; preds = %6
  %10 = tail call i32 @BtlObjAnim_MaskToNode(i32 noundef %7) #5, !dbg !1061
    #dbg_value(i32 %10, !1049, !DIExpression(), !1050)
  br label %11, !dbg !1063

11:                                               ; preds = %2, %6, %9
  %12 = phi i32 [ 0, %6 ], [ %10, %9 ], [ 0, %2 ], !dbg !1050
  ret i32 %12, !dbg !1064
}

; Function Attrs: noimplicitfloat
declare !dbg !1065 dso_local i32 @BtlObjAnim_MaskToNode(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetChargedUnkC78(i32 noundef %0) local_unnamed_addr #0 !dbg !1066 {
    #dbg_value(i32 %0, !1068, !DIExpression(), !1078)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1079
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1080
    #dbg_value(ptr addrspace(271) %3, !1069, !DIExpression(), !1078)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1081
  br i1 %4, label %62, label %5, !dbg !1083

5:                                                ; preds = %1
  %6 = tail call float @BtlAnim_GetFrame(ptr noundef %2) #5, !dbg !1084
    #dbg_value(float %6, !1070, !DIExpression(), !1078)
  %7 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %0) #5, !dbg !1085
  %8 = icmp eq i32 %7, 0, !dbg !1086
  br i1 %8, label %62, label %9, !dbg !1087

9:                                                ; preds = %5
  %10 = tail call i32 @BtlAnim_GetId(ptr noundef %2) #5, !dbg !1088
    #dbg_value(i32 %10, !1073, !DIExpression(), !1089)
    #dbg_value(ptr addrspace(271) %3, !1077, !DIExpression(), !1089)
  %11 = tail call i32 @BtlAct_GetMotionLevel(ptr noundef %2, i32 noundef %10) #5, !dbg !1090
    #dbg_value(i32 %11, !1071, !DIExpression(), !1078)
    #dbg_value(i32 0, !1072, !DIExpression(), !1078)
    #dbg_value(float %6, !1070, !DIExpression(), !1078)
  %12 = icmp sgt i32 %11, 0, !dbg !1091
  br i1 %12, label %13, label %62, !dbg !1093

13:                                               ; preds = %9
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3836
  %15 = and i32 %11, 3, !dbg !1094
  %16 = icmp ult i32 %11, 4, !dbg !1094
  br i1 %16, label %47, label %17, !dbg !1094

17:                                               ; preds = %13
  %18 = and i32 %11, 2147483644, !dbg !1093
  br label %19, !dbg !1093

19:                                               ; preds = %19, %17
  %20 = phi float [ %6, %17 ], [ %41, %19 ]
  %21 = phi i32 [ 0, %17 ], [ %42, %19 ]
  %22 = phi i32 [ 0, %17 ], [ %43, %19 ]
    #dbg_value(float %20, !1070, !DIExpression(), !1078)
    #dbg_value(i32 %21, !1072, !DIExpression(), !1078)
  %23 = getelementptr inbounds nuw float, ptr addrspace(271) %14, i32 %21, !dbg !1095
  %24 = load float, ptr addrspace(271) %23, align 4, !dbg !1095
  %25 = fadd float %24, 1.000000e+00, !dbg !1097
  %26 = fadd float %20, %25, !dbg !1098
    #dbg_value(float %26, !1070, !DIExpression(), !1078)
    #dbg_value(i32 %21, !1072, !DIExpression(DW_OP_constu, 1, DW_OP_or, DW_OP_stack_value), !1078)
  %27 = getelementptr inbounds nuw float, ptr addrspace(271) %14, i32 %21, !dbg !1095
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %27, i32 4, !dbg !1095
  %29 = load float, ptr addrspace(271) %28, align 4, !dbg !1095
  %30 = fadd float %29, 1.000000e+00, !dbg !1097
  %31 = fadd float %26, %30, !dbg !1099
    #dbg_value(float %31, !1070, !DIExpression(), !1078)
    #dbg_value(i32 %21, !1072, !DIExpression(DW_OP_constu, 2, DW_OP_or, DW_OP_stack_value), !1078)
  %32 = getelementptr inbounds nuw float, ptr addrspace(271) %14, i32 %21, !dbg !1095
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %32, i32 8, !dbg !1095
  %34 = load float, ptr addrspace(271) %33, align 4, !dbg !1095
  %35 = fadd float %34, 1.000000e+00, !dbg !1097
  %36 = fadd float %31, %35, !dbg !1100
    #dbg_value(float %36, !1070, !DIExpression(), !1078)
    #dbg_value(i32 %21, !1072, !DIExpression(DW_OP_constu, 3, DW_OP_or, DW_OP_stack_value), !1078)
  %37 = getelementptr inbounds nuw float, ptr addrspace(271) %14, i32 %21, !dbg !1095
  %38 = getelementptr inbounds nuw i8, ptr addrspace(271) %37, i32 12, !dbg !1095
  %39 = load float, ptr addrspace(271) %38, align 4, !dbg !1095
  %40 = fadd float %39, 1.000000e+00, !dbg !1097
  %41 = fadd float %36, %40, !dbg !1101
    #dbg_value(float %41, !1070, !DIExpression(), !1078)
  %42 = add nuw nsw i32 %21, 4, !dbg !1102
    #dbg_value(i32 %42, !1072, !DIExpression(), !1078)
  %43 = add i32 %22, 4, !dbg !1103
  %44 = icmp eq i32 %43, %18, !dbg !1103
  br i1 %44, label %45, label %19, !dbg !1103, !llvm.loop !1104

45:                                               ; preds = %19
  %46 = icmp eq i32 %15, 0, !dbg !1094
  br i1 %46, label %62, label %47, !dbg !1094

47:                                               ; preds = %45, %13
  %48 = phi float [ %6, %13 ], [ %41, %45 ]
  %49 = phi i32 [ 0, %13 ], [ %42, %45 ]
  %50 = icmp ne i32 %15, 0, !dbg !1106
  tail call void @llvm.assume(i1 %50), !dbg !1106
  br label %51, !dbg !1106

51:                                               ; preds = %51, %47
  %52 = phi float [ %48, %47 ], [ %58, %51 ]
  %53 = phi i32 [ %49, %47 ], [ %59, %51 ]
  %54 = phi i32 [ 0, %47 ], [ %60, %51 ]
    #dbg_value(float %52, !1070, !DIExpression(), !1078)
    #dbg_value(i32 %53, !1072, !DIExpression(), !1078)
  %55 = getelementptr inbounds nuw float, ptr addrspace(271) %14, i32 %53, !dbg !1095
  %56 = load float, ptr addrspace(271) %55, align 4, !dbg !1095
  %57 = fadd float %56, 1.000000e+00, !dbg !1097
  %58 = fadd float %52, %57, !dbg !1107
    #dbg_value(float %58, !1070, !DIExpression(), !1078)
  %59 = add nuw nsw i32 %53, 1, !dbg !1108
    #dbg_value(i32 %59, !1072, !DIExpression(), !1078)
  %60 = add i32 %54, 1, !dbg !1109
  %61 = icmp eq i32 %60, %15, !dbg !1109
  br i1 %61, label %62, label %51, !dbg !1109, !llvm.loop !1110

62:                                               ; preds = %45, %51, %9, %5, %1
  %63 = phi float [ 0.000000e+00, %1 ], [ %6, %5 ], [ %6, %9 ], [ %41, %45 ], [ %58, %51 ], !dbg !1078
  ret float %63, !dbg !1112
}

; Function Attrs: noimplicitfloat
declare !dbg !1113 dso_local float @BtlAnim_GetFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1116 dso_local i32 @BtlCharApi_IsInRushSequence(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1117 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1118 dso_local i32 @BtlAct_GetMotionLevel(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_ObjGetUnkC78(i32 noundef %0) local_unnamed_addr #0 !dbg !1119 {
    #dbg_value(i32 %0, !1121, !DIExpression(), !1123)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1124
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1125
    #dbg_value(ptr addrspace(271) %3, !1122, !DIExpression(), !1123)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1126
  br i1 %4, label %8, label %5, !dbg !1128

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3192, !dbg !1129
  %7 = load float, ptr addrspace(271) %6, align 8, !dbg !1131
  br label %8, !dbg !1132

8:                                                ; preds = %1, %5
  %9 = phi float [ %7, %5 ], [ 0.000000e+00, %1 ], !dbg !1123
  ret float %9, !dbg !1133
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_ObjGetUnkC80(i32 noundef %0) local_unnamed_addr #0 !dbg !1134 {
    #dbg_value(i32 %0, !1136, !DIExpression(), !1138)
  %2 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1139
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1140
    #dbg_value(ptr addrspace(271) %3, !1137, !DIExpression(), !1138)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1141
  br i1 %4, label %8, label %5, !dbg !1143

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3200, !dbg !1144
  %7 = load float, ptr addrspace(271) %6, align 8, !dbg !1146
  br label %8, !dbg !1147

8:                                                ; preds = %1, %5
  %9 = phi float [ %7, %5 ], [ 0.000000e+00, %1 ], !dbg !1138
  ret float %9, !dbg !1148
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_ObjQuery24D610(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !1149 {
    #dbg_value(i32 %0, !1153, !DIExpression(), !1157)
    #dbg_value(i32 %1, !1154, !DIExpression(), !1157)
    #dbg_value(i32 %2, !1155, !DIExpression(), !1157)
  %4 = tail call ptr @BtlObj_Get(i32 noundef %0) #5, !dbg !1158
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1159
    #dbg_value(ptr addrspace(271) %5, !1156, !DIExpression(), !1157)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1160
  br i1 %6, label %10, label %7, !dbg !1162

7:                                                ; preds = %3
  %8 = sext i32 %1 to i64, !dbg !1163
  %9 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %4, i64 noundef %8, i32 noundef 0, i32 noundef %2) #5, !dbg !1165
  br label %10, !dbg !1166

10:                                               ; preds = %3, %7
  %11 = phi i32 [ %9, %7 ], [ 0, %3 ], !dbg !1157
  ret i32 %11, !dbg !1167
}

; Function Attrs: noimplicitfloat
declare !dbg !1168 dso_local i32 @BtlObjAnim_QueryEvent(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetUnk974(i32 noundef %0) local_unnamed_addr #0 !dbg !1171 {
    #dbg_value(i32 %0, !1173, !DIExpression(), !1175)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1176
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1177
    #dbg_value(ptr addrspace(271) %3, !1174, !DIExpression(), !1175)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1178
  br i1 %4, label %7, label %5, !dbg !1180

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAnim_GetId(ptr noundef %2) #5, !dbg !1181
  br label %7, !dbg !1183

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1175
  ret i32 %8, !dbg !1184
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlCharApi_GetUnk974Data(i32 noundef %0) local_unnamed_addr #0 !dbg !1185 {
    #dbg_value(i32 %0, !1190, !DIExpression(), !1192)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1193
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1194
    #dbg_value(ptr addrspace(271) %3, !1191, !DIExpression(), !1192)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1195
  br i1 %4, label %8, label %5, !dbg !1197

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAnim_GetId(ptr noundef %2) #5, !dbg !1198
  %7 = tail call ptr @BtlAnim_GetFlags(i32 noundef %6) #5, !dbg !1200
  br label %8, !dbg !1201

8:                                                ; preds = %1, %5
  %9 = phi ptr [ %7, %5 ], [ null, %1 ], !dbg !1192
  ret ptr %9, !dbg !1202
}

; Function Attrs: noimplicitfloat
declare !dbg !1203 dso_local ptr @BtlAnim_GetFlags(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_TestFlag2B(i32 noundef %0) local_unnamed_addr #0 !dbg !1204 {
    #dbg_value(i32 %0, !1206, !DIExpression(), !1208)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1209
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1210
    #dbg_value(ptr addrspace(271) %3, !1207, !DIExpression(), !1208)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1211
  br i1 %4, label %7, label %5, !dbg !1213

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 43) #5, !dbg !1214
  br label %7, !dbg !1216

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1208
  ret i32 %8, !dbg !1217
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetCamPose(i32 noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1218 {
    #dbg_value(i32 %0, !1222, !DIExpression(), !1226)
    #dbg_value(ptr %1, !1223, !DIExpression(), !1226)
    #dbg_value(ptr %2, !1224, !DIExpression(), !1226)
  %4 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1227
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1228
    #dbg_value(ptr addrspace(271) %5, !1225, !DIExpression(), !1226)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1229
  br i1 %6, label %14, label %7, !dbg !1231

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1072, !dbg !1232
  %9 = addrspacecast ptr addrspace(271) %8 to ptr, !dbg !1234
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %9) #5, !dbg !1235
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1088, !dbg !1236
  %11 = addrspacecast ptr addrspace(271) %10 to ptr, !dbg !1237
  tail call void @Vec4_Copy(ptr noundef %2, ptr noundef %11) #5, !dbg !1238
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 1172, !dbg !1239
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !1240
  br label %15, !dbg !1241

14:                                               ; preds = %3
  tail call void @Vec4_SetZeroW1(ptr noundef %1) #5, !dbg !1242
  tail call void @Vec4_SetZero(ptr noundef %2) #5, !dbg !1243
  br label %15, !dbg !1244

15:                                               ; preds = %14, %7
  %16 = phi i32 [ %13, %7 ], [ 0, %14 ], !dbg !1226
  ret i32 %16, !dbg !1245
}

; Function Attrs: noimplicitfloat
declare !dbg !1246 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1249 dso_local void @Vec4_SetZeroW1(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1252 dso_local void @Vec4_SetZero(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlCharApi_GetCamUnk4A0(i32 noundef %0) local_unnamed_addr #0 !dbg !1253 {
    #dbg_value(i32 %0, !1255, !DIExpression(), !1257)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1258
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1259
    #dbg_value(ptr addrspace(271) %3, !1256, !DIExpression(), !1257)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1260
  br i1 %4, label %8, label %5, !dbg !1262

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 1184, !dbg !1263
  %7 = load float, ptr addrspace(271) %6, align 8, !dbg !1265
  br label %8, !dbg !1266

8:                                                ; preds = %1, %5
  %9 = phi float [ %7, %5 ], [ 0.000000e+00, %1 ], !dbg !1257
  ret float %9, !dbg !1267
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_AboutPlayer(i32 noundef %0) local_unnamed_addr #0 !dbg !1268 {
    #dbg_value(i32 %0, !1270, !DIExpression(), !1271)
  %2 = tail call i32 @BtlChar_GetCount() #5, !dbg !1272
  %3 = icmp slt i32 %2, 3, !dbg !1274
  br i1 %3, label %46, label %4, !dbg !1275

4:                                                ; preds = %1
  %5 = tail call i32 @BtlChar_GetCount() #5, !dbg !1276
  %6 = icmp ult i32 %0, %5, !dbg !1277
  br i1 %6, label %7, label %46, !dbg !1278

7:                                                ; preds = %4
    #dbg_value(i32 %0, !1279, !DIExpression(), !1282)
  %8 = tail call i32 @Port_SpectateOf(i32 noundef %0) #5, !dbg !1284
  %9 = icmp eq i32 %8, 0, !dbg !1286
  br i1 %9, label %10, label %46, !dbg !1287

10:                                               ; preds = %7
  %11 = icmp ult i32 %0, 2, !dbg !1288
  br i1 %11, label %12, label %20, !dbg !1288

12:                                               ; preds = %10
  %13 = icmp ne i32 %0, 0, !dbg !1290
  %14 = tail call i32 @BattleSide_IsCpu(i32 noundef %0) #5, !dbg !1291
  %15 = icmp eq i32 %14, 0, !dbg !1293
  %16 = or i1 %13, %15, !dbg !1294
  br i1 %16, label %23, label %17, !dbg !1294

17:                                               ; preds = %12
  %18 = tail call i32 @BattleSide_IsCpu(i32 noundef 1) #5, !dbg !1295
  %19 = icmp eq i32 %18, 0, !dbg !1296
  br i1 %19, label %24, label %46, !dbg !1297

20:                                               ; preds = %10
  %21 = tail call i32 @Port_TargetHuman(i32 noundef %0) #5, !dbg !1298
  %22 = icmp eq i32 %21, 0, !dbg !1300
  br i1 %22, label %24, label %46, !dbg !1301

23:                                               ; preds = %12
  br i1 %15, label %46, label %24, !dbg !1302

24:                                               ; preds = %17, %20, %23
  %25 = sext i32 %0 to i64, !dbg !1303
  %26 = getelementptr inbounds i32, ptr @gPortTarget, i64 %25, !dbg !1303
  %27 = load i32, ptr %26, align 4, !dbg !1303
    #dbg_value(i32 %27, !1279, !DIExpression(), !1304)
  %28 = tail call i32 @Port_SpectateOf(i32 noundef %27) #5, !dbg !1306
  %29 = icmp eq i32 %28, 0, !dbg !1307
  br i1 %29, label %30, label %43, !dbg !1308

30:                                               ; preds = %24
  %31 = icmp ult i32 %27, 2, !dbg !1309
  br i1 %31, label %32, label %40, !dbg !1309

32:                                               ; preds = %30
  %33 = icmp ne i32 %27, 0, !dbg !1310
  %34 = tail call i32 @BattleSide_IsCpu(i32 noundef %27) #5, !dbg !1311
  %35 = icmp eq i32 %34, 0, !dbg !1312
  %36 = or i1 %33, %35, !dbg !1313
  br i1 %36, label %43, label %37, !dbg !1313

37:                                               ; preds = %32
  %38 = tail call i32 @BattleSide_IsCpu(i32 noundef 1) #5, !dbg !1314
  %39 = icmp ne i32 %38, 0, !dbg !1315
  br label %43

40:                                               ; preds = %30
  %41 = tail call i32 @Port_TargetHuman(i32 noundef %27) #5, !dbg !1316
  %42 = icmp ne i32 %41, 0, !dbg !1317
  br label %43, !dbg !1318

43:                                               ; preds = %24, %32, %37, %40
  %44 = phi i1 [ %42, %40 ], [ true, %24 ], [ %35, %32 ], [ %39, %37 ], !dbg !1304
  %45 = zext i1 %44 to i32, !dbg !1319
  br label %46, !dbg !1317

46:                                               ; preds = %17, %20, %7, %23, %43, %1, %4
  %47 = phi i32 [ 1, %1 ], [ 1, %4 ], [ 1, %23 ], [ %45, %43 ], [ 1, %7 ], [ 1, %20 ], [ 1, %17 ], !dbg !1271
  ret i32 %47, !dbg !1320
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_WatchedStopped() local_unnamed_addr #0 !dbg !1321 {
  %1 = tail call i32 @Port_QuadMode() #5, !dbg !1328
    #dbg_value(i32 %1, !1324, !DIExpression(), !1329)
    #dbg_value(i32 0, !1323, !DIExpression(), !1329)
  %2 = icmp eq i32 %1, 0
  br i1 %2, label %7, label %3, !dbg !1330

3:                                                ; preds = %0
  %4 = tail call i32 @Port_QuadThree() #5, !dbg !1331
  %5 = tail call i32 @Port_QuarterFighter(i32 noundef 0) #5, !dbg !1332
  %6 = tail call i32 @Port_Spectated(i32 noundef %5) #5, !dbg !1333
  br label %9, !dbg !1334

7:                                                ; preds = %0
  %8 = tail call i32 @Port_HudFighter(i32 noundef 0) #5, !dbg !1335
  br label %9, !dbg !1334

9:                                                ; preds = %7, %3
  %10 = phi i32 [ %6, %3 ], [ %8, %7 ], !dbg !1336
    #dbg_value(i32 %10, !1325, !DIExpression(), !1337)
  %11 = tail call i32 @BtlChar_GetCount() #5, !dbg !1338
  %12 = icmp ult i32 %10, %11, !dbg !1340
  br i1 %12, label %13, label %23, !dbg !1341

13:                                               ; preds = %9
  %14 = tail call ptr @BtlChar_Get(i32 noundef %10) #5, !dbg !1342
  %15 = tail call i32 @BtlChar_IsFrozen(ptr noundef %14) #5, !dbg !1343
  %16 = icmp eq i32 %15, 0, !dbg !1344
  br i1 %16, label %17, label %71, !dbg !1345

17:                                               ; preds = %13
  %18 = tail call ptr @BtlChar_Get(i32 noundef %10) #5, !dbg !1346
  %19 = getelementptr inbounds nuw i8, ptr %18, i64 12, !dbg !1347
  %20 = load i32, ptr %19, align 4, !dbg !1347
  %21 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %20) #5, !dbg !1348
  %22 = icmp eq i32 %21, 0, !dbg !1349
  br i1 %22, label %23, label %71, !dbg !1350

23:                                               ; preds = %17, %9
    #dbg_value(i32 1, !1323, !DIExpression(), !1329)
  br i1 %2, label %28, label %24, !dbg !1330

24:                                               ; preds = %23
  %25 = tail call i32 @Port_QuadThree() #5, !dbg !1331
  %26 = tail call i32 @Port_QuarterFighter(i32 noundef 1) #5, !dbg !1332
  %27 = tail call i32 @Port_Spectated(i32 noundef %26) #5, !dbg !1333
  br label %30, !dbg !1334

28:                                               ; preds = %23
  %29 = tail call i32 @Port_HudFighter(i32 noundef 1) #5, !dbg !1335
  br label %30, !dbg !1334

30:                                               ; preds = %28, %24
  %31 = phi i32 [ %27, %24 ], [ %29, %28 ], !dbg !1336
    #dbg_value(i32 %31, !1325, !DIExpression(), !1337)
  %32 = tail call i32 @BtlChar_GetCount() #5, !dbg !1338
  %33 = icmp ult i32 %31, %32, !dbg !1340
  br i1 %33, label %34, label %46, !dbg !1341

34:                                               ; preds = %30
  %35 = tail call ptr @BtlChar_Get(i32 noundef %31) #5, !dbg !1342
  %36 = tail call i32 @BtlChar_IsFrozen(ptr noundef %35) #5, !dbg !1343
  %37 = icmp eq i32 %36, 0, !dbg !1344
  br i1 %37, label %38, label %71, !dbg !1345

38:                                               ; preds = %34
  %39 = tail call ptr @BtlChar_Get(i32 noundef %31) #5, !dbg !1346
  %40 = getelementptr inbounds nuw i8, ptr %39, i64 12, !dbg !1347
  %41 = load i32, ptr %40, align 4, !dbg !1347
  %42 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %41) #5, !dbg !1348
  %43 = icmp ne i32 %42, 0, !dbg !1349
  %44 = or i1 %43, %2, !dbg !1350
  %45 = zext i1 %43 to i32, !dbg !1350
  br i1 %44, label %71, label %47, !dbg !1350

46:                                               ; preds = %30
    #dbg_value(i32 2, !1323, !DIExpression(), !1329)
  br i1 %2, label %71, label %47, !dbg !1351

47:                                               ; preds = %46, %38
  br label %48, !dbg !1352

48:                                               ; preds = %47, %69
  %49 = phi i32 [ %70, %69 ], [ 2, %47 ]
    #dbg_value(i32 %49, !1323, !DIExpression(), !1329)
  %50 = tail call i32 @Port_QuadThree() #5, !dbg !1331
  %51 = icmp eq i32 %50, 0, !dbg !1331
  %52 = select i1 %51, i32 4, i32 3, !dbg !1331
  %53 = icmp samesign ult i32 %49, %52, !dbg !1353
  br i1 %53, label %54, label %71, !dbg !1354

54:                                               ; preds = %48
  %55 = tail call i32 @Port_QuarterFighter(i32 noundef %49) #5, !dbg !1332
  %56 = tail call i32 @Port_Spectated(i32 noundef %55) #5, !dbg !1333
    #dbg_value(i32 %56, !1325, !DIExpression(), !1337)
  %57 = tail call i32 @BtlChar_GetCount() #5, !dbg !1338
  %58 = icmp ult i32 %56, %57, !dbg !1355
  br i1 %58, label %59, label %69, !dbg !1356

59:                                               ; preds = %54
  %60 = tail call ptr @BtlChar_Get(i32 noundef %56) #5, !dbg !1342
  %61 = tail call i32 @BtlChar_IsFrozen(ptr noundef %60) #5, !dbg !1343
  %62 = icmp eq i32 %61, 0, !dbg !1357
  br i1 %62, label %63, label %71, !dbg !1358

63:                                               ; preds = %59
  %64 = tail call ptr @BtlChar_Get(i32 noundef %56) #5, !dbg !1346
  %65 = getelementptr inbounds nuw i8, ptr %64, i64 12, !dbg !1347
  %66 = load i32, ptr %65, align 4, !dbg !1347
  %67 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %66) #5, !dbg !1348
  %68 = icmp eq i32 %67, 0, !dbg !1359
  br i1 %68, label %69, label %71, !dbg !1360

69:                                               ; preds = %63, %54
  %70 = add nuw nsw i32 %49, 1, !dbg !1361
    #dbg_value(i32 %70, !1323, !DIExpression(), !1329)
  br label %48, !dbg !1362, !llvm.loop !1363

71:                                               ; preds = %59, %63, %48, %38, %46, %34, %17, %13
  %72 = phi i32 [ 1, %13 ], [ 1, %17 ], [ 1, %34 ], [ %45, %38 ], [ 0, %46 ], [ 0, %48 ], [ 1, %59 ], [ 1, %63 ], !dbg !1329
  ret i32 %72, !dbg !1366
}

; Function Attrs: noimplicitfloat
declare !dbg !1367 dso_local i32 @Port_QuadMode() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1368 dso_local i32 @Port_QuadThree() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1369 dso_local i32 @Port_Spectated(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1370 dso_local i32 @Port_QuarterFighter(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1371 dso_local i32 @Port_HudFighter(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1372 dso_local i32 @BtlChar_IsFrozen(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_CutShownObj(i32 noundef %0) local_unnamed_addr #0 !dbg !1373 {
    #dbg_value(i32 %0, !1375, !DIExpression(), !1377)
  %2 = tail call i32 @BtlChar_GetCount() #5, !dbg !1378
  %3 = icmp slt i32 %2, 3, !dbg !1380
  %4 = icmp slt i32 %0, 0
  %5 = or i1 %4, %3, !dbg !1381
  br i1 %5, label %16, label %6, !dbg !1381

6:                                                ; preds = %1
  %7 = tail call i32 @Port_QuadMode() #5, !dbg !1382
  %8 = icmp eq i32 %7, 0, !dbg !1385
  br i1 %8, label %9, label %16, !dbg !1386

9:                                                ; preds = %6
  %10 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1387
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1388
    #dbg_value(ptr addrspace(271) %11, !1376, !DIExpression(), !1377)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !1389
  br i1 %12, label %16, label %13, !dbg !1390

13:                                               ; preds = %9
  %14 = load i32, ptr addrspace(271) %11, align 8, !dbg !1391
  %15 = tail call fastcc i32 @Port_CutShown(i32 noundef %14) #6, !dbg !1392
  br label %16, !dbg !1393

16:                                               ; preds = %9, %13, %6, %1
  %17 = phi i32 [ 0, %6 ], [ 1, %1 ], [ 1, %9 ], [ %15, %13 ], !dbg !1377
  ret i32 %17, !dbg !1394
}

; Function Attrs: noimplicitfloat nounwind uwtable
define internal fastcc range(i32 0, 2) i32 @Port_CutShown(i32 noundef %0) unnamed_addr #0 !dbg !1395 {
    #dbg_value(i32 %0, !1397, !DIExpression(), !1403)
  %2 = tail call i32 @Port_StorySceneParked(i32 noundef %0) #5, !dbg !1404
  %3 = icmp eq i32 %2, 0, !dbg !1407
  br i1 %3, label %4, label %30, !dbg !1408

4:                                                ; preds = %1
  %5 = tail call i32 @Port_StoryCameraActor() #5, !dbg !1409
    #dbg_value(i32 %5, !1399, !DIExpression(), !1410)
  %6 = icmp sgt i32 %5, -1, !dbg !1411
  br i1 %6, label %7, label %14, !dbg !1413

7:                                                ; preds = %4
  %8 = icmp eq i32 %0, %5, !dbg !1414
  br i1 %8, label %30, label %9, !dbg !1415

9:                                                ; preds = %7
  %10 = zext nneg i32 %5 to i64, !dbg !1416
  %11 = getelementptr inbounds nuw i32, ptr @gPortTarget, i64 %10, !dbg !1416
  %12 = load i32, ptr %11, align 4, !dbg !1416
  %13 = icmp eq i32 %0, %12, !dbg !1417
  br i1 %13, label %30, label %14, !dbg !1418

14:                                               ; preds = %9, %4
  %15 = tail call i32 @BtlChar_GetCount() #5, !dbg !1419
  %16 = icmp slt i32 %15, 3, !dbg !1421
  br i1 %16, label %30, label %17, !dbg !1422

17:                                               ; preds = %14
  %18 = tail call i32 @BtlChar_GetCount() #5, !dbg !1423
  %19 = icmp ult i32 %0, %18, !dbg !1424
  br i1 %19, label %20, label %30, !dbg !1425

20:                                               ; preds = %17
  %21 = tail call i32 @Port_FormPresentationOwner() #5, !dbg !1426
    #dbg_value(i32 %21, !1401, !DIExpression(), !1427)
  %22 = icmp slt i32 %21, 0, !dbg !1428
  %23 = icmp eq i32 %0, %21, !dbg !1430
  %24 = zext i1 %23 to i32, !dbg !1430
  br i1 %22, label %25, label %30

25:                                               ; preds = %20
  %26 = tail call i32 @Port_AboutPlayer(i32 noundef %0) #6, !dbg !1431
    #dbg_value(i32 %26, !1398, !DIExpression(), !1403)
  %27 = sext i32 %0 to i64, !dbg !1432
  %28 = getelementptr inbounds i32, ptr @gPortTarget, i64 %27, !dbg !1432
  %29 = load i32, ptr %28, align 4, !dbg !1432
  tail call void @Port_CamLog(i32 noundef %0, i32 noundef %29, i32 noundef %26) #5, !dbg !1433
  br label %30, !dbg !1434

30:                                               ; preds = %14, %17, %9, %7, %1, %20, %25
  %31 = phi i32 [ 0, %1 ], [ 1, %9 ], [ %26, %25 ], [ %24, %20 ], [ 1, %7 ], [ 1, %17 ], [ 1, %14 ], !dbg !1403
  ret i32 %31, !dbg !1435
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_HasCamPriority(i32 noundef %0) local_unnamed_addr #0 !dbg !1436 {
    #dbg_value(i32 %0, !1438, !DIExpression(), !1440)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1441
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1442
    #dbg_value(ptr addrspace(271) %3, !1439, !DIExpression(), !1440)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1443
  br i1 %4, label %11, label %5, !dbg !1445

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 211) #5, !dbg !1446
  %7 = icmp eq i32 %6, 0, !dbg !1448
  br i1 %7, label %11, label %8, !dbg !1449

8:                                                ; preds = %5
  %9 = load i32, ptr addrspace(271) %3, align 8, !dbg !1450
  %10 = tail call fastcc i32 @Port_CutShown(i32 noundef %9) #6, !dbg !1451
  br label %11

11:                                               ; preds = %1, %5, %8
  %12 = phi i32 [ %10, %8 ], [ 0, %5 ], [ 0, %1 ], !dbg !1440
  ret i32 %12, !dbg !1452
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_ShakeCamsNear(ptr noundef %0, float noundef %1, float noundef %2, float noundef %3, float noundef %4) local_unnamed_addr #0 !dbg !1453 {
    #dbg_value(ptr %0, !1455, !DIExpression(), !1464)
    #dbg_value(float %1, !1456, !DIExpression(), !1464)
    #dbg_value(float %2, !1457, !DIExpression(), !1464)
    #dbg_value(float %3, !1458, !DIExpression(), !1464)
    #dbg_value(float %4, !1459, !DIExpression(), !1464)
  %6 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1465
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1467
  br i1 %7, label %35, label %8, !dbg !1468

8:                                                ; preds = %5
    #dbg_value(i32 0, !1460, !DIExpression(), !1464)
  %9 = tail call i32 @BtlChar_GetCount() #5, !dbg !1469
  %10 = icmp sgt i32 %9, 0, !dbg !1471
  br i1 %10, label %11, label %35, !dbg !1472

11:                                               ; preds = %8
  %12 = fsub float %2, %1
  br label %13, !dbg !1472

13:                                               ; preds = %11, %31
  %14 = phi i32 [ 0, %11 ], [ %32, %31 ]
    #dbg_value(i32 %14, !1460, !DIExpression(), !1464)
  %15 = tail call ptr @BtlChar_Get(i32 noundef %14) #5, !dbg !1473
    #dbg_value(ptr addrspace(271) poison, !1461, !DIExpression(), !1464)
  %16 = tail call i32 @BtlChar_IsFrozen(ptr noundef %15) #5, !dbg !1475
  %17 = icmp eq i32 %16, 0, !dbg !1477
  br i1 %17, label %18, label %31, !dbg !1478

18:                                               ; preds = %13
  %19 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1479
    #dbg_value(ptr addrspace(271) %19, !1461, !DIExpression(), !1464)
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %19, i32 1056, !dbg !1480
  %21 = addrspacecast ptr addrspace(271) %20 to ptr, !dbg !1481
  %22 = tail call float @Vec3_Dist(ptr noundef %21, ptr noundef %0) #5, !dbg !1482
    #dbg_value(float %22, !1462, !DIExpression(), !1464)
  %23 = fcmp olt float %22, %2, !dbg !1483
  br i1 %23, label %24, label %31, !dbg !1485

24:                                               ; preds = %18
  %25 = fsub float %22, %1, !dbg !1486
  %26 = fdiv float %25, %12, !dbg !1488
  %27 = fsub float 1.000000e+00, %26, !dbg !1489
  %28 = tail call float @BtlUtil_ClampF(float noundef %27, float noundef 0.000000e+00, float noundef 1.000000e+00) #5, !dbg !1490
    #dbg_value(float %28, !1463, !DIExpression(), !1464)
  %29 = fmul float %3, %28, !dbg !1491
  %30 = fmul float %4, %28, !dbg !1492
  tail call void @ChrCam_AddShake(ptr noundef %15, float noundef %29, float noundef %30) #5, !dbg !1493
  br label %31, !dbg !1494

31:                                               ; preds = %18, %24, %13
  %32 = add nuw nsw i32 %14, 1, !dbg !1495
    #dbg_value(i32 %32, !1460, !DIExpression(), !1464)
  %33 = tail call i32 @BtlChar_GetCount() #5, !dbg !1469
  %34 = icmp slt i32 %32, %33, !dbg !1496
  br i1 %34, label %13, label %35, !dbg !1497, !llvm.loop !1498

35:                                               ; preds = %31, %8, %5
  ret void, !dbg !1501
}

; Function Attrs: noimplicitfloat
declare !dbg !1502 dso_local float @Vec3_Dist(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1505 dso_local void @ChrCam_AddShake(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_IsCamShown(i32 noundef %0) local_unnamed_addr #0 !dbg !1506 {
    #dbg_value(i32 %0, !1508, !DIExpression(), !1512)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1513
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1514
    #dbg_value(ptr addrspace(271) %3, !1509, !DIExpression(), !1512)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1515
  br i1 %4, label %52, label %5, !dbg !1517

5:                                                ; preds = %1
  %6 = tail call i32 @BtlCharApi_IsInClashA(i32 noundef %0) #5, !dbg !1518
  %7 = icmp eq i32 %6, 0, !dbg !1520
  br i1 %7, label %8, label %52, !dbg !1521

8:                                                ; preds = %5
  %9 = tail call i32 @BtlCharApi_IsInClashBC(i32 noundef %0) #5, !dbg !1522
  %10 = icmp eq i32 %9, 0, !dbg !1524
  br i1 %10, label %11, label %52, !dbg !1525

11:                                               ; preds = %8
  %12 = tail call i32 @DemoCam_IsActive() #5, !dbg !1526
  %13 = icmp eq i32 %12, 0, !dbg !1528
  br i1 %13, label %14, label %52, !dbg !1529

14:                                               ; preds = %11
    #dbg_value(i32 %0, !1438, !DIExpression(), !1530)
  %15 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1532
  %16 = addrspacecast ptr %15 to ptr addrspace(271), !dbg !1533
    #dbg_value(ptr addrspace(271) %16, !1439, !DIExpression(), !1530)
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1534
  br i1 %17, label %24, label %18, !dbg !1535

18:                                               ; preds = %14
  %19 = tail call i32 @BtlChar_TestFlag(ptr noundef %15, i32 noundef 211) #5, !dbg !1536
  %20 = icmp eq i32 %19, 0, !dbg !1537
  br i1 %20, label %24, label %21, !dbg !1538

21:                                               ; preds = %18
  %22 = load i32, ptr addrspace(271) %16, align 8, !dbg !1539
  %23 = tail call fastcc i32 @Port_CutShown(i32 noundef %22) #6, !dbg !1540
  br label %24

24:                                               ; preds = %14, %18, %21
  %25 = phi i32 [ %23, %21 ], [ 0, %18 ], [ 0, %14 ], !dbg !1530
    #dbg_value(i32 %25, !1510, !DIExpression(), !1512)
  %26 = tail call i32 @BtlOpp_GetObjId(ptr noundef %2) #5, !dbg !1541
    #dbg_value(i32 %26, !1438, !DIExpression(), !1542)
  %27 = tail call ptr @BtlChar_FindByObjId(i32 noundef %26) #5, !dbg !1544
  %28 = addrspacecast ptr %27 to ptr addrspace(271), !dbg !1545
    #dbg_value(ptr addrspace(271) %28, !1439, !DIExpression(), !1542)
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !1546
  br i1 %29, label %36, label %30, !dbg !1547

30:                                               ; preds = %24
  %31 = tail call i32 @BtlChar_TestFlag(ptr noundef %27, i32 noundef 211) #5, !dbg !1548
  %32 = icmp eq i32 %31, 0, !dbg !1549
  br i1 %32, label %36, label %33, !dbg !1550

33:                                               ; preds = %30
  %34 = load i32, ptr addrspace(271) %28, align 8, !dbg !1551
  %35 = tail call fastcc i32 @Port_CutShown(i32 noundef %34) #6, !dbg !1552
  br label %36

36:                                               ; preds = %24, %30, %33
  %37 = phi i32 [ %35, %33 ], [ 0, %30 ], [ 0, %24 ], !dbg !1542
    #dbg_value(i32 %37, !1511, !DIExpression(), !1512)
  %38 = icmp samesign ult i32 %37, %25, !dbg !1553
  br i1 %38, label %52, label %39, !dbg !1555

39:                                               ; preds = %36
  %40 = icmp samesign ult i32 %25, %37, !dbg !1556
  br i1 %40, label %52, label %41, !dbg !1558

41:                                               ; preds = %39
  %42 = tail call i32 @Battle_IsSplitScreen() #5, !dbg !1559
  %43 = icmp eq i32 %42, 0, !dbg !1561
  br i1 %43, label %47, label %44, !dbg !1562

44:                                               ; preds = %41
  %45 = tail call i32 @BattleReplay_IsActive() #5, !dbg !1563
  %46 = icmp eq i32 %45, 0, !dbg !1566
  br i1 %46, label %52, label %47, !dbg !1567

47:                                               ; preds = %44, %41
  %48 = load i32, ptr addrspace(271) %3, align 8, !dbg !1568
  %49 = tail call i32 @BtlCam_GetDefaultView() #5, !dbg !1569
  %50 = icmp eq i32 %48, %49, !dbg !1570
  %51 = zext i1 %50 to i32, !dbg !1571
  br label %52, !dbg !1572

52:                                               ; preds = %44, %39, %36, %11, %8, %5, %1, %47
  %53 = phi i32 [ 0, %39 ], [ 0, %1 ], [ 0, %5 ], [ 0, %8 ], [ 1, %11 ], [ 1, %36 ], [ %51, %47 ], [ 1, %44 ], !dbg !1512
  ret i32 %53, !dbg !1573
}

; Function Attrs: noimplicitfloat
declare !dbg !1574 dso_local i32 @BtlCharApi_IsInClashA(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1575 dso_local i32 @BtlCharApi_IsInClashBC(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1576 dso_local i32 @DemoCam_IsActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1577 dso_local i32 @BtlOpp_GetObjId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1578 dso_local i32 @Battle_IsSplitScreen() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1579 dso_local i32 @BtlCam_GetDefaultView() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_GetCamUnk460(i32 noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1580 {
    #dbg_value(i32 %0, !1584, !DIExpression(), !1587)
    #dbg_value(ptr %1, !1585, !DIExpression(), !1587)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1588
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1589
    #dbg_value(ptr addrspace(271) %4, !1586, !DIExpression(), !1587)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1590
  br i1 %5, label %9, label %6, !dbg !1592

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 1120, !dbg !1593
  %8 = addrspacecast ptr addrspace(271) %7 to ptr, !dbg !1595
  tail call void @Vec4_Copy(ptr noundef %1, ptr noundef %8) #5, !dbg !1596
  br label %9, !dbg !1597

9:                                                ; preds = %6, %2
  ret void, !dbg !1598
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetMgrUnk134() local_unnamed_addr #0 !dbg !1599 {
  %1 = tail call i32 @BtlReplay_GetViewSide() #5, !dbg !1600
  ret i32 %1, !dbg !1601
}

; Function Attrs: noimplicitfloat
declare !dbg !1602 dso_local i32 @BtlReplay_GetViewSide() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_AnyCamPriority() local_unnamed_addr #0 !dbg !1603 {
  %1 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1607
  %2 = icmp eq ptr addrspace(271) %1, null, !dbg !1609
  br i1 %2, label %24, label %3, !dbg !1610

3:                                                ; preds = %0
    #dbg_value(i32 0, !1605, !DIExpression(), !1611)
  %4 = load i32, ptr addrspace(271) %1, align 4, !dbg !1612
  %5 = icmp sgt i32 %4, 0, !dbg !1614
  br i1 %5, label %6, label %24, !dbg !1615

6:                                                ; preds = %3, %19
  %7 = phi i32 [ %20, %19 ], [ 0, %3 ]
    #dbg_value(i32 %7, !1605, !DIExpression(), !1611)
  %8 = tail call ptr @BtlChar_Get(i32 noundef %7) #5, !dbg !1616
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1618
    #dbg_value(ptr addrspace(271) %9, !1606, !DIExpression(), !1611)
  %10 = tail call i32 @ChrCam_IsCutActive(ptr noundef %8) #5, !dbg !1619
  %11 = icmp eq i32 %10, 0, !dbg !1621
  br i1 %11, label %19, label %12, !dbg !1622

12:                                               ; preds = %6
  %13 = tail call i32 @BtlChar_TestFlag(ptr noundef %8, i32 noundef 211) #5, !dbg !1623
  %14 = icmp eq i32 %13, 0, !dbg !1624
  br i1 %14, label %19, label %15, !dbg !1625

15:                                               ; preds = %12
  %16 = load i32, ptr addrspace(271) %9, align 8, !dbg !1626
  %17 = tail call fastcc i32 @Port_CutShown(i32 noundef %16) #6, !dbg !1627
  %18 = icmp eq i32 %17, 0, !dbg !1628
  br i1 %18, label %19, label %24, !dbg !1629

19:                                               ; preds = %6, %12, %15
  %20 = add nuw nsw i32 %7, 1, !dbg !1630
    #dbg_value(i32 %20, !1605, !DIExpression(), !1611)
  %21 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !1631
  %22 = load i32, ptr addrspace(271) %21, align 4, !dbg !1612
  %23 = icmp slt i32 %20, %22, !dbg !1632
  br i1 %23, label %6, label %24, !dbg !1633, !llvm.loop !1634

24:                                               ; preds = %15, %19, %3, %0
  %25 = phi i32 [ 0, %0 ], [ 0, %3 ], [ 1, %15 ], [ 0, %19 ], !dbg !1611
  ret i32 %25, !dbg !1637
}

; Function Attrs: noimplicitfloat
declare !dbg !1638 dso_local i32 @ChrCam_IsCutActive(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_IsInputInjected(i32 noundef %0) local_unnamed_addr #0 !dbg !1639 {
    #dbg_value(i32 %0, !1641, !DIExpression(), !1643)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1644
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1645
    #dbg_value(ptr addrspace(271) %3, !1642, !DIExpression(), !1643)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1646
  br i1 %4, label %8, label %5, !dbg !1648

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4728, !dbg !1649
  %7 = load i32, ptr addrspace(271) %6, align 8, !dbg !1651
  br label %8, !dbg !1652

8:                                                ; preds = %1, %5
  %9 = phi i32 [ %7, %5 ], [ 0, %1 ], !dbg !1643
  ret i32 %9, !dbg !1653
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlCharApi_SetInjectedInput(i32 noundef %0, i32 noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !1654 {
    #dbg_value(i32 %0, !1658, !DIExpression(), !1663)
    #dbg_value(i32 %1, !1659, !DIExpression(), !1663)
    #dbg_value(float %2, !1660, !DIExpression(), !1663)
    #dbg_value(float %3, !1661, !DIExpression(), !1663)
  %5 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1664
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1665
    #dbg_value(ptr addrspace(271) %6, !1662, !DIExpression(), !1663)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !1666
  br i1 %7, label %12, label %8, !dbg !1668

8:                                                ; preds = %4
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4732, !dbg !1669
  store i32 %1, ptr addrspace(271) %9, align 4, !dbg !1671
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4736, !dbg !1672
  store float %2, ptr addrspace(271) %10, align 8, !dbg !1673
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 4740, !dbg !1674
  store float %3, ptr addrspace(271) %11, align 4, !dbg !1675
  br label %12, !dbg !1676

12:                                               ; preds = %8, %4
  ret void, !dbg !1677
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_TestFlag0F(i32 noundef %0) local_unnamed_addr #0 !dbg !1678 {
    #dbg_value(i32 %0, !1680, !DIExpression(), !1682)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1683
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1684
    #dbg_value(ptr addrspace(271) %3, !1681, !DIExpression(), !1682)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1685
  br i1 %4, label %7, label %5, !dbg !1687

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 15) #5, !dbg !1688
  br label %7, !dbg !1690

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1682
  ret i32 %8, !dbg !1691
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_TestFlag05(i32 noundef %0) local_unnamed_addr #0 !dbg !1692 {
    #dbg_value(i32 %0, !1694, !DIExpression(), !1696)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1697
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1698
    #dbg_value(ptr addrspace(271) %3, !1695, !DIExpression(), !1696)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1699
  br i1 %4, label %7, label %5, !dbg !1701

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 5) #5, !dbg !1702
  br label %7, !dbg !1704

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1696
  ret i32 %8, !dbg !1705
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetParamByte84(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1706 {
    #dbg_value(i32 %0, !1708, !DIExpression(), !1711)
    #dbg_value(i32 %1, !1709, !DIExpression(), !1711)
  %3 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1712
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1713
    #dbg_value(ptr addrspace(271) %4, !1710, !DIExpression(), !1711)
  %5 = icmp eq ptr addrspace(271) %4, null, !dbg !1714
  br i1 %5, label %8, label %6, !dbg !1716

6:                                                ; preds = %2
  %7 = tail call i32 @BtlParam_GetUnk84(ptr noundef %3, i32 noundef %1) #5, !dbg !1717
  br label %8, !dbg !1719

8:                                                ; preds = %2, %6
  %9 = phi i32 [ %7, %6 ], [ 0, %2 ], !dbg !1711
  ret i32 %9, !dbg !1720
}

; Function Attrs: noimplicitfloat
declare !dbg !1721 dso_local i32 @BtlParam_GetUnk84(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetParamByte8A(i32 noundef %0) local_unnamed_addr #0 !dbg !1724 {
    #dbg_value(i32 %0, !1726, !DIExpression(), !1728)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1729
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1730
    #dbg_value(ptr addrspace(271) %3, !1727, !DIExpression(), !1728)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1731
  br i1 %4, label %7, label %5, !dbg !1733

5:                                                ; preds = %1
  %6 = tail call i32 @BtlParam_GetUnk8A(ptr noundef %2, i32 noundef 0) #5, !dbg !1734
  br label %7, !dbg !1736

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1728
  ret i32 %8, !dbg !1737
}

; Function Attrs: noimplicitfloat
declare !dbg !1738 dso_local i32 @BtlParam_GetUnk8A(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_GetParamByte8D(i32 noundef %0) local_unnamed_addr #0 !dbg !1739 {
    #dbg_value(i32 %0, !1741, !DIExpression(), !1743)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1744
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1745
    #dbg_value(ptr addrspace(271) %3, !1742, !DIExpression(), !1743)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1746
  br i1 %4, label %7, label %5, !dbg !1748

5:                                                ; preds = %1
  %6 = tail call i32 @BtlParam_GetUnk8A(ptr noundef %2, i32 noundef 3) #5, !dbg !1749
  br label %7, !dbg !1751

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1743
  ret i32 %8, !dbg !1752
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i64 @BtlCharApi_GetUnk1288(i32 noundef %0) local_unnamed_addr #0 !dbg !1753 {
    #dbg_value(i32 %0, !1757, !DIExpression(), !1759)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1760
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1761
    #dbg_value(ptr addrspace(271) %3, !1758, !DIExpression(), !1759)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1762
  br i1 %4, label %8, label %5, !dbg !1764

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4744, !dbg !1765
  %7 = load i64, ptr addrspace(271) %6, align 8, !dbg !1767
  br label %8, !dbg !1768

8:                                                ; preds = %1, %5
  %9 = phi i64 [ %7, %5 ], [ 0, %1 ], !dbg !1759
  ret i64 %9, !dbg !1769
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlCharApi_CheckUnkCAC(i32 noundef %0) local_unnamed_addr #0 !dbg !1770 {
    #dbg_value(i32 %0, !1772, !DIExpression(), !1775)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1776
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1777
    #dbg_value(ptr addrspace(271) %3, !1773, !DIExpression(), !1775)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1778
  br i1 %4, label %23, label %5, !dbg !1780

5:                                                ; preds = %1
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %2) #5, !dbg !1781
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !1782
    #dbg_value(ptr addrspace(271) %7, !1774, !DIExpression(), !1775)
  %8 = icmp eq ptr addrspace(271) %7, null, !dbg !1783
  br i1 %8, label %23, label %9, !dbg !1785

9:                                                ; preds = %5
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 3245, !dbg !1786
  %11 = load i8, ptr addrspace(271) %10, align 1, !dbg !1786
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 3244, !dbg !1788
  %13 = load i8, ptr addrspace(271) %12, align 4, !dbg !1788
  %14 = xor i8 %13, %11, !dbg !1789
  %15 = icmp eq i8 %14, -1, !dbg !1789
  br i1 %15, label %16, label %23, !dbg !1790

16:                                               ; preds = %9
  %17 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 96) #5, !dbg !1791
  %18 = icmp eq i32 %17, 1, !dbg !1793
  br i1 %18, label %23, label %19, !dbg !1794

19:                                               ; preds = %16
  %20 = load i8, ptr addrspace(271) %10, align 1, !dbg !1795
  %21 = icmp sgt i8 %20, -1, !dbg !1796
  %22 = zext i1 %21 to i32, !dbg !1797
  br label %23, !dbg !1798

23:                                               ; preds = %16, %9, %5, %1, %19
  %24 = phi i32 [ %22, %19 ], [ 0, %1 ], [ 0, %5 ], [ 1, %9 ], [ 0, %16 ], !dbg !1775
  ret i32 %24, !dbg !1799
}

; Function Attrs: noimplicitfloat
declare !dbg !1800 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlCharApi_TestFlag60(i32 noundef %0) local_unnamed_addr #0 !dbg !1803 {
    #dbg_value(i32 %0, !1805, !DIExpression(), !1807)
  %2 = tail call ptr @BtlChar_FindByObjId(i32 noundef %0) #5, !dbg !1808
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1809
    #dbg_value(ptr addrspace(271) %3, !1806, !DIExpression(), !1807)
  %4 = icmp eq ptr addrspace(271) %3, null, !dbg !1810
  br i1 %4, label %7, label %5, !dbg !1812

5:                                                ; preds = %1
  %6 = tail call i32 @BtlChar_TestFlag(ptr noundef %2, i32 noundef 96) #5, !dbg !1813
  br label %7, !dbg !1815

7:                                                ; preds = %1, %5
  %8 = phi i32 [ %6, %5 ], [ 0, %1 ], !dbg !1807
  ret i32 %8, !dbg !1816
}

; Function Attrs: noimplicitfloat
declare !dbg !1817 dso_local i32 @Port_SpectateOf(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1818 dso_local i32 @BattleSide_IsCpu(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1819 dso_local i32 @Port_TargetHuman(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1820 dso_local i32 @Port_StoryCameraActor() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1823 dso_local i32 @Port_FormPresentationOwner() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1824 dso_local void @Port_CamLog(i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write)
declare void @llvm.assume(i1 noundef) #4

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: write) }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }
attributes #7 = { nounwind }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!8, !9, !10, !11, !12, !13, !14}
!llvm.ident = !{!15}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/src/src/battle/btl_char_api.c", directory: "/src")
!2 = !{!3, !6}
!3 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !4, line: 18, baseType: !5)
!4 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!5 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !4, line: 21, baseType: !7)
!7 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 2}
!11 = !{i32 8, !"PIC Level", i32 2}
!12 = !{i32 7, !"uwtable", i32 2}
!13 = !{i32 1, !"MaxTLSAlign", i32 65536}
!14 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!15 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!16 = distinct !DISubprogram(name: "BtlCharApi_ObjHasFlags22", scope: !17, file: !17, line: 81, type: !18, scopeLine: 81, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !22, keyInstructions: true)
!17 = !DIFile(filename: "src/battle/btl_char_api.c", directory: "/src")
!18 = !DISubroutineType(types: !19)
!19 = !{!20, !20}
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !4, line: 17, baseType: !21)
!21 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!22 = !{!23, !24}
!23 = !DILocalVariable(name: "objId", arg: 1, scope: !16, file: !17, line: 81, type: !20)
!24 = !DILocalVariable(name: "obj", scope: !16, file: !17, line: 82, type: !25)
!25 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 32)
!26 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCharApiObj", file: !27, line: 91, baseType: !28)
!27 = !DIFile(filename: "include/battle/btl_char_api.h", directory: "/src")
!28 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCharApiObj", file: !27, line: 77, size: 25984, elements: !29)
!29 = !{!30, !36, !43, !47, !48, !52, !53, !57, !60, !61}
!30 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !28, file: !27, line: 78, baseType: !31, size: 20992)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 20992, elements: !34)
!32 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !4, line: 14, baseType: !33)
!33 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!34 = !{!35}
!35 = !DISubrange(count: 2624)
!36 = !DIDerivedType(tag: DW_TAG_member, name: "u", scope: !28, file: !27, line: 82, baseType: !37, size: 64, offset: 20992)
!37 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !28, file: !27, line: 79, size: 64, elements: !38)
!38 = !{!39, !42}
!39 = !DIDerivedType(tag: DW_TAG_member, name: "flags64", scope: !37, file: !27, line: 80, baseType: !40, size: 64)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !4, line: 20, baseType: !41)
!41 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!42 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !37, file: !27, line: 81, baseType: !20, size: 32)
!43 = !DIDerivedType(tag: DW_TAG_member, name: "unkA48", scope: !28, file: !27, line: 83, baseType: !44, size: 4480, offset: 21056)
!44 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 4480, elements: !45)
!45 = !{!46}
!46 = !DISubrange(count: 560)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "unkC78", scope: !28, file: !27, line: 84, baseType: !6, size: 32, offset: 25536)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unkC7C", scope: !28, file: !27, line: 85, baseType: !49, size: 32, offset: 25568)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 32, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 4)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "unkC80", scope: !28, file: !27, line: 86, baseType: !6, size: 32, offset: 25600)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unkC84", scope: !28, file: !27, line: 87, baseType: !54, size: 320, offset: 25632)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 320, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 40)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "unkCAC", scope: !28, file: !27, line: 88, baseType: !58, size: 8, offset: 25952)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !4, line: 13, baseType: !59)
!59 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "unkCAD", scope: !28, file: !27, line: 89, baseType: !58, size: 8, offset: 25960)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "attrCount", scope: !28, file: !27, line: 90, baseType: !58, size: 8, offset: 25968)
!62 = !DILocation(line: 0, scope: !16)
!63 = !DILocation(line: 82, column: 42, scope: !16, atomGroup: 1, atomRank: 3)
!64 = !DILocation(line: 82, column: 42, scope: !16, atomGroup: 1, atomRank: 2)
!65 = !DILocation(line: 84, column: 13, scope: !66, atomGroup: 2, atomRank: 2)
!66 = distinct !DILexicalBlock(scope: !16, file: !17, line: 84, column: 9)
!67 = !DILocation(line: 84, column: 13, scope: !66, atomGroup: 2, atomRank: 1)
!68 = !DILocation(line: 85, column: 22, scope: !69)
!69 = distinct !DILexicalBlock(scope: !66, file: !17, line: 84, column: 19)
!70 = !DILocation(line: 85, column: 24, scope: !69)
!71 = !DILocation(line: 85, column: 32, scope: !69)
!72 = !DILocation(line: 85, column: 40, scope: !69, atomGroup: 3, atomRank: 3)
!73 = !DILocation(line: 85, column: 40, scope: !69, atomGroup: 3, atomRank: 2)
!74 = !DILocation(line: 85, column: 9, scope: !69, atomGroup: 3, atomRank: 1)
!75 = !DILocation(line: 88, column: 1, scope: !16, atomGroup: 5, atomRank: 1)
!76 = !DISubprogram(name: "BtlObj_Get", scope: !17, file: !17, line: 27, type: !77, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!77 = !DISubroutineType(types: !78)
!78 = !{!79, !20}
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !26, size: 64)
!80 = distinct !DISubprogram(name: "BtlCharApi_ObjHasFlags42", scope: !17, file: !17, line: 91, type: !18, scopeLine: 91, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !81, keyInstructions: true)
!81 = !{!82, !83}
!82 = !DILocalVariable(name: "objId", arg: 1, scope: !80, file: !17, line: 91, type: !20)
!83 = !DILocalVariable(name: "obj", scope: !80, file: !17, line: 92, type: !25)
!84 = !DILocation(line: 0, scope: !80)
!85 = !DILocation(line: 92, column: 42, scope: !80, atomGroup: 1, atomRank: 3)
!86 = !DILocation(line: 92, column: 42, scope: !80, atomGroup: 1, atomRank: 2)
!87 = !DILocation(line: 94, column: 13, scope: !88, atomGroup: 2, atomRank: 2)
!88 = distinct !DILexicalBlock(scope: !80, file: !17, line: 94, column: 9)
!89 = !DILocation(line: 94, column: 13, scope: !88, atomGroup: 2, atomRank: 1)
!90 = !DILocation(line: 95, column: 22, scope: !91)
!91 = distinct !DILexicalBlock(scope: !88, file: !17, line: 94, column: 19)
!92 = !DILocation(line: 95, column: 24, scope: !91)
!93 = !DILocation(line: 95, column: 32, scope: !91)
!94 = !DILocation(line: 95, column: 40, scope: !91, atomGroup: 3, atomRank: 3)
!95 = !DILocation(line: 95, column: 40, scope: !91, atomGroup: 3, atomRank: 2)
!96 = !DILocation(line: 95, column: 9, scope: !91, atomGroup: 3, atomRank: 1)
!97 = !DILocation(line: 98, column: 1, scope: !80, atomGroup: 5, atomRank: 1)
!98 = distinct !DISubprogram(name: "BtlCharApi_AnyHasFlag128", scope: !17, file: !17, line: 101, type: !99, scopeLine: 101, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !101, keyInstructions: true)
!99 = !DISubroutineType(types: !100)
!100 = !{!20}
!101 = !{!102, !103}
!102 = !DILocalVariable(name: "i", scope: !98, file: !17, line: 102, type: !20)
!103 = !DILocalVariable(name: "__r2l1", scope: !104, file: !17, line: 114, type: !108)
!104 = distinct !DILexicalBlock(scope: !105, file: !17, line: 114, column: 14)
!105 = distinct !DILexicalBlock(scope: !106, file: !17, line: 114, column: 13)
!106 = distinct !DILexicalBlock(scope: !107, file: !17, line: 107, column: 46)
!107 = distinct !DILexicalBlock(scope: !98, file: !17, line: 107, column: 5)
!108 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !109, size: 64)
!109 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCharApiChr", file: !27, line: 74, baseType: !110)
!110 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCharApiChr", file: !27, line: 28, size: 45056, elements: !111)
!111 = !{!112, !113, !114, !115, !116, !125, !129, !130, !131, !132, !136, !137, !141, !142, !146, !147, !151, !152, !156, !157, !158, !159, !163, !164, !165, !169, !170, !171, !172, !173, !177, !179, !183, !184, !185, !186, !187, !188, !192, !193, !197, !198, !199, !200, !201}
!112 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !110, file: !27, line: 29, baseType: !20, size: 32)
!113 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !110, file: !27, line: 30, baseType: !20, size: 32, offset: 32)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !110, file: !27, line: 31, baseType: !49, size: 32, offset: 64)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !110, file: !27, line: 32, baseType: !20, size: 32, offset: 96)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !110, file: !27, line: 33, baseType: !117, size: 128, offset: 128)
!117 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !118, line: 13, baseType: !119)
!118 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!119 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !118, line: 8, size: 128, elements: !120)
!120 = !{!121, !122, !123, !124}
!121 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !119, file: !118, line: 9, baseType: !7, size: 32)
!122 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !119, file: !118, line: 10, baseType: !7, size: 32, offset: 32)
!123 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !119, file: !118, line: 11, baseType: !7, size: 32, offset: 64)
!124 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !119, file: !118, line: 12, baseType: !7, size: 32, offset: 96)
!125 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !110, file: !27, line: 34, baseType: !126, size: 8192, offset: 256)
!126 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 8192, elements: !127)
!127 = !{!128}
!128 = !DISubrange(count: 1024)
!129 = !DIDerivedType(tag: DW_TAG_member, name: "camUnk420", scope: !110, file: !27, line: 35, baseType: !117, size: 128, offset: 8448)
!130 = !DIDerivedType(tag: DW_TAG_member, name: "camPos", scope: !110, file: !27, line: 36, baseType: !117, size: 128, offset: 8576)
!131 = !DIDerivedType(tag: DW_TAG_member, name: "camRot", scope: !110, file: !27, line: 37, baseType: !117, size: 128, offset: 8704)
!132 = !DIDerivedType(tag: DW_TAG_member, name: "unk450", scope: !110, file: !27, line: 38, baseType: !133, size: 128, offset: 8832)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 128, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 16)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "camUnk460", scope: !110, file: !27, line: 39, baseType: !117, size: 128, offset: 8960)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "camShake", scope: !110, file: !27, line: 40, baseType: !138, size: 288, offset: 9088)
!138 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 288, elements: !139)
!139 = !{!140}
!140 = !DISubrange(count: 36)
!141 = !DIDerivedType(tag: DW_TAG_member, name: "camUnk494", scope: !110, file: !27, line: 41, baseType: !20, size: 32, offset: 9376)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "unk498", scope: !110, file: !27, line: 42, baseType: !143, size: 64, offset: 9408)
!143 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 64, elements: !144)
!144 = !{!145}
!145 = !DISubrange(count: 8)
!146 = !DIDerivedType(tag: DW_TAG_member, name: "camUnk4A0", scope: !110, file: !27, line: 43, baseType: !6, size: 32, offset: 9472)
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unk4A4", scope: !110, file: !27, line: 44, baseType: !148, size: 160, offset: 9504)
!148 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 160, elements: !149)
!149 = !{!150}
!150 = !DISubrange(count: 20)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "camShakeOn", scope: !110, file: !27, line: 45, baseType: !20, size: 32, offset: 9664)
!152 = !DIDerivedType(tag: DW_TAG_member, name: "unk4BC", scope: !110, file: !27, line: 46, baseType: !153, size: 9312, offset: 9696)
!153 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 9312, elements: !154)
!154 = !{!155}
!155 = !DISubrange(count: 1164)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "action", scope: !110, file: !27, line: 47, baseType: !20, size: 32, offset: 19008)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "unk94C", scope: !110, file: !27, line: 48, baseType: !54, size: 320, offset: 19040)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "unk974", scope: !110, file: !27, line: 49, baseType: !20, size: 32, offset: 19360)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "unk978", scope: !110, file: !27, line: 50, baseType: !160, size: 192, offset: 19392)
!160 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 192, elements: !161)
!161 = !{!162}
!162 = !DISubrange(count: 24)
!163 = !DIDerivedType(tag: DW_TAG_member, name: "unk990", scope: !110, file: !27, line: 51, baseType: !20, size: 32, offset: 19584)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "member", scope: !110, file: !27, line: 52, baseType: !20, size: 32, offset: 19616)
!165 = !DIDerivedType(tag: DW_TAG_member, name: "unk998", scope: !110, file: !27, line: 53, baseType: !166, size: 9568, offset: 19648)
!166 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 9568, elements: !167)
!167 = !{!168}
!168 = !DISubrange(count: 1196)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "unkE44", scope: !110, file: !27, line: 54, baseType: !6, size: 32, offset: 29216)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "unkE48", scope: !110, file: !27, line: 55, baseType: !148, size: 160, offset: 29248)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "unkE5C", scope: !110, file: !27, line: 56, baseType: !20, size: 32, offset: 29408)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "unkE60", scope: !110, file: !27, line: 57, baseType: !20, size: 32, offset: 29440)
!173 = !DIDerivedType(tag: DW_TAG_member, name: "unkE64", scope: !110, file: !27, line: 58, baseType: !174, size: 1216, offset: 29472)
!174 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 1216, elements: !175)
!175 = !{!176}
!176 = !DISubrange(count: 152)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "unkEFC", scope: !110, file: !27, line: 59, baseType: !178, size: 128, offset: 30688)
!178 = !DICompositeType(tag: DW_TAG_array_type, baseType: !6, size: 128, elements: !50)
!179 = !DIDerivedType(tag: DW_TAG_member, name: "unkF0C", scope: !110, file: !27, line: 60, baseType: !180, size: 7008, offset: 30816)
!180 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 7008, elements: !181)
!181 = !{!182}
!182 = !DISubrange(count: 876)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "injectOn", scope: !110, file: !27, line: 61, baseType: !20, size: 32, offset: 37824)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "injectButtons", scope: !110, file: !27, line: 62, baseType: !3, size: 32, offset: 37856)
!185 = !DIDerivedType(tag: DW_TAG_member, name: "injectStickX", scope: !110, file: !27, line: 63, baseType: !6, size: 32, offset: 37888)
!186 = !DIDerivedType(tag: DW_TAG_member, name: "injectStickY", scope: !110, file: !27, line: 64, baseType: !6, size: 32, offset: 37920)
!187 = !DIDerivedType(tag: DW_TAG_member, name: "unk1288", scope: !110, file: !27, line: 65, baseType: !40, size: 64, offset: 37952)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "unk1290", scope: !110, file: !27, line: 66, baseType: !189, size: 1152, offset: 38016)
!189 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 1152, elements: !190)
!190 = !{!191}
!191 = !DISubrange(count: 144)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "unk1320", scope: !110, file: !27, line: 67, baseType: !20, size: 32, offset: 39168)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "unk1324", scope: !110, file: !27, line: 68, baseType: !194, size: 5472, offset: 39200)
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 5472, elements: !195)
!195 = !{!196}
!196 = !DISubrange(count: 684)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "rumbleOn", scope: !110, file: !27, line: 69, baseType: !20, size: 32, offset: 44672)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "rumblePower", scope: !110, file: !27, line: 70, baseType: !6, size: 32, offset: 44704)
!199 = !DIDerivedType(tag: DW_TAG_member, name: "rumbleFrames", scope: !110, file: !27, line: 71, baseType: !20, size: 32, offset: 44736)
!200 = !DIDerivedType(tag: DW_TAG_member, name: "rumbleFrames2", scope: !110, file: !27, line: 72, baseType: !20, size: 32, offset: 44768)
!201 = !DIDerivedType(tag: DW_TAG_member, name: "unk15E0", scope: !110, file: !27, line: 73, baseType: !202, size: 256, offset: 44800)
!202 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 256, elements: !203)
!203 = !{!204}
!204 = !DISubrange(count: 32)
!205 = !DILocation(line: 104, column: 9, scope: !206)
!206 = distinct !DILexicalBlock(scope: !98, file: !17, line: 104, column: 9)
!207 = !DILocation(line: 104, column: 19, scope: !206, atomGroup: 1, atomRank: 2)
!208 = !DILocation(line: 104, column: 19, scope: !206, atomGroup: 1, atomRank: 1)
!209 = !DILocation(line: 0, scope: !98)
!210 = !DILocation(line: 107, column: 21, scope: !107)
!211 = !DILocation(line: 107, column: 19, scope: !107, atomGroup: 22, atomRank: 1)
!212 = !DILocation(line: 107, column: 5, scope: !98, atomGroup: 23, atomRank: 1)
!213 = !DILocation(line: 112, column: 51, scope: !214)
!214 = distinct !DILexicalBlock(scope: !215, file: !17, line: 112, column: 51)
!215 = distinct !DILexicalBlock(scope: !106, file: !17, line: 112, column: 9)
!216 = !DILocation(line: 112, column: 51, scope: !214, atomGroup: 6, atomRank: 2)
!217 = !DILocation(line: 112, column: 51, scope: !214, atomGroup: 6, atomRank: 1)
!218 = !DILocation(line: 114, column: 38, scope: !104, atomGroup: 8, atomRank: 2)
!219 = !DILocation(line: 0, scope: !104)
!220 = !DILocation(line: 114, column: 55, scope: !104)
!221 = !DILocation(line: 114, column: 13, scope: !105, atomGroup: 9, atomRank: 2)
!222 = !DILocation(line: 114, column: 13, scope: !105, atomGroup: 9, atomRank: 1)
!223 = !DILocation(line: 107, column: 42, scope: !107, atomGroup: 11, atomRank: 2)
!224 = !DILocation(line: 107, column: 19, scope: !107, atomGroup: 4, atomRank: 1)
!225 = !DILocation(line: 107, column: 5, scope: !98, atomGroup: 5, atomRank: 1)
!226 = distinct !{!226, !227, !228}
!227 = !DILocation(line: 107, column: 5, scope: !98)
!228 = !DILocation(line: 117, column: 5, scope: !98)
!229 = !DILocation(line: 119, column: 1, scope: !98, atomGroup: 14, atomRank: 1)
!230 = !DISubprogram(name: "BtlChar_GetCount", scope: !17, file: !17, line: 24, type: !99, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!231 = !DISubprogram(name: "Port_StorySceneParked", scope: !17, file: !17, line: 112, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!232 = !DISubprogram(name: "BtlChar_Get", scope: !17, file: !17, line: 25, type: !233, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!233 = !DISubroutineType(types: !234)
!234 = !{!108, !20}
!235 = !DISubprogram(name: "BtlChar_TestFlag", scope: !17, file: !17, line: 28, type: !236, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!236 = !DISubroutineType(types: !237)
!237 = !{!20, !108, !20}
!238 = distinct !DISubprogram(name: "Port_AiPairHasFlag128", scope: !17, file: !17, line: 125, type: !18, scopeLine: 125, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !239, keyInstructions: true)
!239 = !{!240, !241, !243, !244, !245, !246}
!240 = !DILocalVariable(name: "objId", arg: 1, scope: !238, file: !17, line: 125, type: !20)
!241 = !DILocalVariable(name: "chr", scope: !238, file: !17, line: 126, type: !242)
!242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !109, size: 32)
!243 = !DILocalVariable(name: "who", scope: !238, file: !17, line: 127, type: !20)
!244 = !DILocalVariable(name: "target", scope: !238, file: !17, line: 127, type: !20)
!245 = !DILocalVariable(name: "count", scope: !238, file: !17, line: 127, type: !20)
!246 = !DILocalVariable(name: "__r2l2", scope: !247, file: !17, line: 139, type: !108)
!247 = distinct !DILexicalBlock(scope: !238, file: !17, line: 139, column: 45)
!248 = !DILocation(line: 0, scope: !238)
!249 = !DILocation(line: 127, column: 30, scope: !238, atomGroup: 1, atomRank: 2)
!250 = !DILocation(line: 130, column: 15, scope: !251, atomGroup: 2, atomRank: 2)
!251 = distinct !DILexicalBlock(scope: !238, file: !17, line: 130, column: 9)
!252 = !DILocation(line: 130, column: 19, scope: !251, atomGroup: 2, atomRank: 1)
!253 = !DILocation(line: 130, column: 22, scope: !251)
!254 = !DILocation(line: 130, column: 22, scope: !251, atomGroup: 3, atomRank: 2)
!255 = !DILocation(line: 130, column: 39, scope: !251, atomGroup: 3, atomRank: 1)
!256 = !DILocation(line: 130, column: 42, scope: !251)
!257 = !DILocation(line: 130, column: 42, scope: !251, atomGroup: 4, atomRank: 2)
!258 = !DILocation(line: 130, column: 39, scope: !251, atomGroup: 4, atomRank: 1)
!259 = !DILocation(line: 104, column: 9, scope: !206, inlinedAt: !260)
!260 = distinct !DILocation(line: 131, column: 16, scope: !251)
!261 = !DILocation(line: 104, column: 19, scope: !206, inlinedAt: !260, atomGroup: 1, atomRank: 2)
!262 = !DILocation(line: 104, column: 19, scope: !206, inlinedAt: !260, atomGroup: 1, atomRank: 1)
!263 = !DILocation(line: 0, scope: !98, inlinedAt: !260)
!264 = !DILocation(line: 107, column: 21, scope: !107, inlinedAt: !260)
!265 = !DILocation(line: 107, column: 19, scope: !107, inlinedAt: !260, atomGroup: 22, atomRank: 1)
!266 = !DILocation(line: 107, column: 5, scope: !98, inlinedAt: !260, atomGroup: 23, atomRank: 1)
!267 = !DILocation(line: 112, column: 51, scope: !214, inlinedAt: !260)
!268 = !DILocation(line: 112, column: 51, scope: !214, inlinedAt: !260, atomGroup: 6, atomRank: 2)
!269 = !DILocation(line: 112, column: 51, scope: !214, inlinedAt: !260, atomGroup: 6, atomRank: 1)
!270 = !DILocation(line: 114, column: 38, scope: !104, inlinedAt: !260, atomGroup: 8, atomRank: 2)
!271 = !DILocation(line: 0, scope: !104, inlinedAt: !260)
!272 = !DILocation(line: 114, column: 55, scope: !104, inlinedAt: !260)
!273 = !DILocation(line: 114, column: 13, scope: !105, inlinedAt: !260, atomGroup: 9, atomRank: 2)
!274 = !DILocation(line: 114, column: 13, scope: !105, inlinedAt: !260, atomGroup: 9, atomRank: 1)
!275 = !DILocation(line: 107, column: 42, scope: !107, inlinedAt: !260, atomGroup: 11, atomRank: 2)
!276 = !DILocation(line: 107, column: 19, scope: !107, inlinedAt: !260, atomGroup: 4, atomRank: 1)
!277 = !DILocation(line: 107, column: 5, scope: !98, inlinedAt: !260, atomGroup: 5, atomRank: 1)
!278 = distinct !{!278, !279, !280}
!279 = !DILocation(line: 107, column: 5, scope: !98, inlinedAt: !260)
!280 = !DILocation(line: 117, column: 5, scope: !98, inlinedAt: !260)
!281 = !DILocation(line: 132, column: 11, scope: !238, atomGroup: 6, atomRank: 3)
!282 = !DILocation(line: 132, column: 11, scope: !238, atomGroup: 6, atomRank: 2)
!283 = !DILocation(line: 133, column: 10, scope: !284, atomGroup: 7, atomRank: 2)
!284 = distinct !DILexicalBlock(scope: !238, file: !17, line: 133, column: 9)
!285 = !DILocation(line: 133, column: 9, scope: !284, atomGroup: 7, atomRank: 1)
!286 = !DILocation(line: 104, column: 9, scope: !206, inlinedAt: !287)
!287 = distinct !DILocation(line: 133, column: 22, scope: !284)
!288 = !DILocation(line: 104, column: 19, scope: !206, inlinedAt: !287, atomGroup: 1, atomRank: 2)
!289 = !DILocation(line: 104, column: 19, scope: !206, inlinedAt: !287, atomGroup: 1, atomRank: 1)
!290 = !DILocation(line: 0, scope: !98, inlinedAt: !287)
!291 = !DILocation(line: 107, column: 21, scope: !107, inlinedAt: !287)
!292 = !DILocation(line: 107, column: 19, scope: !107, inlinedAt: !287, atomGroup: 22, atomRank: 1)
!293 = !DILocation(line: 107, column: 5, scope: !98, inlinedAt: !287, atomGroup: 23, atomRank: 1)
!294 = !DILocation(line: 112, column: 51, scope: !214, inlinedAt: !287)
!295 = !DILocation(line: 112, column: 51, scope: !214, inlinedAt: !287, atomGroup: 6, atomRank: 2)
!296 = !DILocation(line: 112, column: 51, scope: !214, inlinedAt: !287, atomGroup: 6, atomRank: 1)
!297 = !DILocation(line: 114, column: 38, scope: !104, inlinedAt: !287, atomGroup: 8, atomRank: 2)
!298 = !DILocation(line: 0, scope: !104, inlinedAt: !287)
!299 = !DILocation(line: 114, column: 55, scope: !104, inlinedAt: !287)
!300 = !DILocation(line: 114, column: 13, scope: !105, inlinedAt: !287, atomGroup: 9, atomRank: 2)
!301 = !DILocation(line: 114, column: 13, scope: !105, inlinedAt: !287, atomGroup: 9, atomRank: 1)
!302 = !DILocation(line: 107, column: 42, scope: !107, inlinedAt: !287, atomGroup: 11, atomRank: 2)
!303 = !DILocation(line: 107, column: 19, scope: !107, inlinedAt: !287, atomGroup: 4, atomRank: 1)
!304 = !DILocation(line: 107, column: 5, scope: !98, inlinedAt: !287, atomGroup: 5, atomRank: 1)
!305 = distinct !{!305, !306, !307}
!306 = !DILocation(line: 107, column: 5, scope: !98, inlinedAt: !287)
!307 = !DILocation(line: 117, column: 5, scope: !98, inlinedAt: !287)
!308 = !DILocation(line: 134, column: 16, scope: !238, atomGroup: 9, atomRank: 2)
!309 = !DILocation(line: 135, column: 18, scope: !310, atomGroup: 10, atomRank: 2)
!310 = distinct !DILexicalBlock(scope: !238, file: !17, line: 135, column: 9)
!311 = !DILocation(line: 135, column: 18, scope: !310, atomGroup: 10, atomRank: 1)
!312 = !DILocation(line: 104, column: 9, scope: !206, inlinedAt: !313)
!313 = distinct !DILocation(line: 135, column: 40, scope: !310)
!314 = !DILocation(line: 104, column: 19, scope: !206, inlinedAt: !313, atomGroup: 1, atomRank: 2)
!315 = !DILocation(line: 104, column: 19, scope: !206, inlinedAt: !313, atomGroup: 1, atomRank: 1)
!316 = !DILocation(line: 0, scope: !98, inlinedAt: !313)
!317 = !DILocation(line: 107, column: 21, scope: !107, inlinedAt: !313)
!318 = !DILocation(line: 107, column: 19, scope: !107, inlinedAt: !313, atomGroup: 22, atomRank: 1)
!319 = !DILocation(line: 107, column: 5, scope: !98, inlinedAt: !313, atomGroup: 23, atomRank: 1)
!320 = !DILocation(line: 112, column: 51, scope: !214, inlinedAt: !313)
!321 = !DILocation(line: 112, column: 51, scope: !214, inlinedAt: !313, atomGroup: 6, atomRank: 2)
!322 = !DILocation(line: 112, column: 51, scope: !214, inlinedAt: !313, atomGroup: 6, atomRank: 1)
!323 = !DILocation(line: 114, column: 38, scope: !104, inlinedAt: !313, atomGroup: 8, atomRank: 2)
!324 = !DILocation(line: 0, scope: !104, inlinedAt: !313)
!325 = !DILocation(line: 114, column: 55, scope: !104, inlinedAt: !313)
!326 = !DILocation(line: 114, column: 13, scope: !105, inlinedAt: !313, atomGroup: 9, atomRank: 2)
!327 = !DILocation(line: 114, column: 13, scope: !105, inlinedAt: !313, atomGroup: 9, atomRank: 1)
!328 = !DILocation(line: 107, column: 42, scope: !107, inlinedAt: !313, atomGroup: 11, atomRank: 2)
!329 = !DILocation(line: 107, column: 19, scope: !107, inlinedAt: !313, atomGroup: 4, atomRank: 1)
!330 = !DILocation(line: 107, column: 5, scope: !98, inlinedAt: !313, atomGroup: 5, atomRank: 1)
!331 = distinct !{!331, !332, !333}
!332 = !DILocation(line: 107, column: 5, scope: !98, inlinedAt: !313)
!333 = !DILocation(line: 117, column: 5, scope: !98, inlinedAt: !313)
!334 = !DILocation(line: 136, column: 14, scope: !238)
!335 = !DILocation(line: 136, column: 14, scope: !238, atomGroup: 12, atomRank: 2)
!336 = !DILocation(line: 137, column: 21, scope: !337, atomGroup: 13, atomRank: 2)
!337 = distinct !DILexicalBlock(scope: !238, file: !17, line: 137, column: 9)
!338 = !DILocation(line: 137, column: 35, scope: !337, atomGroup: 13, atomRank: 1)
!339 = !DILocation(line: 138, column: 16, scope: !337, atomGroup: 15, atomRank: 2)
!340 = !DILocation(line: 138, column: 9, scope: !337, atomGroup: 15, atomRank: 1)
!341 = !DILocation(line: 139, column: 12, scope: !238)
!342 = !DILocation(line: 139, column: 12, scope: !238, atomGroup: 17, atomRank: 2)
!343 = !DILocation(line: 139, column: 41, scope: !238, atomGroup: 17, atomRank: 1)
!344 = !DILocation(line: 139, column: 69, scope: !247, atomGroup: 18, atomRank: 2)
!345 = !DILocation(line: 0, scope: !247)
!346 = !DILocation(line: 139, column: 91, scope: !247, atomGroup: 16, atomRank: 2)
!347 = !DILocation(line: 139, column: 41, scope: !238)
!348 = !DILocation(line: 139, column: 41, scope: !238, atomGroup: 16, atomRank: 2)
!349 = !DILocation(line: 140, column: 1, scope: !238, atomGroup: 19, atomRank: 1)
!350 = !DISubprogram(name: "Port_NetActive", scope: !17, file: !17, line: 129, type: !99, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!351 = !DISubprogram(name: "BattleReplay_IsActive", scope: !17, file: !17, line: 129, type: !99, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!352 = !DISubprogram(name: "BtlChar_FindByObjId", scope: !17, file: !17, line: 26, type: !233, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!353 = distinct !DISubprogram(name: "BtlCharApi_IsHpEmpty", scope: !17, file: !17, line: 144, type: !18, scopeLine: 144, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !354, keyInstructions: true)
!354 = !{!355, !356}
!355 = !DILocalVariable(name: "objId", arg: 1, scope: !353, file: !17, line: 144, type: !20)
!356 = !DILocalVariable(name: "chr", scope: !353, file: !17, line: 145, type: !242)
!357 = !DILocation(line: 0, scope: !353)
!358 = !DILocation(line: 145, column: 42, scope: !353, atomGroup: 1, atomRank: 3)
!359 = !DILocation(line: 145, column: 42, scope: !353, atomGroup: 1, atomRank: 2)
!360 = !DILocation(line: 147, column: 13, scope: !361, atomGroup: 2, atomRank: 2)
!361 = distinct !DILexicalBlock(scope: !353, file: !17, line: 147, column: 9)
!362 = !DILocation(line: 147, column: 13, scope: !361, atomGroup: 2, atomRank: 1)
!363 = !DILocation(line: 148, column: 16, scope: !364, atomGroup: 3, atomRank: 2)
!364 = distinct !DILexicalBlock(scope: !361, file: !17, line: 147, column: 19)
!365 = !DILocation(line: 148, column: 9, scope: !364, atomGroup: 3, atomRank: 1)
!366 = !DILocation(line: 151, column: 1, scope: !353, atomGroup: 5, atomRank: 1)
!367 = !DISubprogram(name: "BtlChar_IsDead", scope: !17, file: !17, line: 54, type: !368, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!368 = !DISubroutineType(types: !369)
!369 = !{!20, !108}
!370 = distinct !DISubprogram(name: "BtlCharApi_TestFlagA4", scope: !17, file: !17, line: 154, type: !18, scopeLine: 154, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !371, keyInstructions: true)
!371 = !{!372, !373}
!372 = !DILocalVariable(name: "objId", arg: 1, scope: !370, file: !17, line: 154, type: !20)
!373 = !DILocalVariable(name: "chr", scope: !370, file: !17, line: 155, type: !242)
!374 = !DILocation(line: 0, scope: !370)
!375 = !DILocation(line: 155, column: 42, scope: !370, atomGroup: 1, atomRank: 3)
!376 = !DILocation(line: 155, column: 42, scope: !370, atomGroup: 1, atomRank: 2)
!377 = !DILocation(line: 157, column: 13, scope: !378, atomGroup: 2, atomRank: 2)
!378 = distinct !DILexicalBlock(scope: !370, file: !17, line: 157, column: 9)
!379 = !DILocation(line: 157, column: 13, scope: !378, atomGroup: 2, atomRank: 1)
!380 = !DILocation(line: 158, column: 16, scope: !381, atomGroup: 3, atomRank: 2)
!381 = distinct !DILexicalBlock(scope: !378, file: !17, line: 157, column: 19)
!382 = !DILocation(line: 158, column: 9, scope: !381, atomGroup: 3, atomRank: 1)
!383 = !DILocation(line: 161, column: 1, scope: !370, atomGroup: 5, atomRank: 1)
!384 = distinct !DISubprogram(name: "BtlCharApi_GetMemberUnk60", scope: !17, file: !17, line: 164, type: !18, scopeLine: 164, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !385, keyInstructions: true)
!385 = !{!386, !387}
!386 = !DILocalVariable(name: "objId", arg: 1, scope: !384, file: !17, line: 164, type: !20)
!387 = !DILocalVariable(name: "chr", scope: !384, file: !17, line: 165, type: !242)
!388 = !DILocation(line: 0, scope: !384)
!389 = !DILocation(line: 165, column: 42, scope: !384, atomGroup: 1, atomRank: 3)
!390 = !DILocation(line: 165, column: 42, scope: !384, atomGroup: 1, atomRank: 2)
!391 = !DILocation(line: 167, column: 13, scope: !392, atomGroup: 2, atomRank: 2)
!392 = distinct !DILexicalBlock(scope: !384, file: !17, line: 167, column: 9)
!393 = !DILocation(line: 167, column: 13, scope: !392, atomGroup: 2, atomRank: 1)
!394 = !DILocation(line: 168, column: 16, scope: !395)
!395 = distinct !DILexicalBlock(scope: !392, file: !17, line: 167, column: 19)
!396 = !DILocation(line: 168, column: 47, scope: !395)
!397 = !DILocation(line: 168, column: 47, scope: !395, atomGroup: 3, atomRank: 2)
!398 = !DILocation(line: 168, column: 9, scope: !395, atomGroup: 3, atomRank: 1)
!399 = !DILocation(line: 171, column: 1, scope: !384, atomGroup: 5, atomRank: 1)
!400 = !DISubprogram(name: "BtlMember_GetActiveGauge", scope: !17, file: !17, line: 44, type: !401, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!401 = !DISubroutineType(types: !402)
!402 = !{!403, !108}
!403 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !404, size: 64)
!404 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCharApiVitals", file: !27, line: 25, baseType: !405)
!405 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCharApiVitals", file: !27, line: 18, size: 416, elements: !406)
!406 = !{!407, !408, !409, !410, !411, !415}
!407 = !DIDerivedType(tag: DW_TAG_member, name: "hp", scope: !405, file: !27, line: 19, baseType: !20, size: 32)
!408 = !DIDerivedType(tag: DW_TAG_member, name: "hpMax", scope: !405, file: !27, line: 20, baseType: !20, size: 32, offset: 32)
!409 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !405, file: !27, line: 21, baseType: !160, size: 192, offset: 64)
!410 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !405, file: !27, line: 22, baseType: !20, size: 32, offset: 256)
!411 = !DIDerivedType(tag: DW_TAG_member, name: "unk24", scope: !405, file: !27, line: 23, baseType: !412, size: 96, offset: 288)
!412 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 96, elements: !413)
!413 = !{!414}
!414 = !DISubrange(count: 12)
!415 = !DIDerivedType(tag: DW_TAG_member, name: "unk30", scope: !405, file: !27, line: 24, baseType: !20, size: 32, offset: 384)
!416 = distinct !DISubprogram(name: "BtlCharApi_IsFlag8Action104", scope: !17, file: !17, line: 174, type: !18, scopeLine: 174, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !417, keyInstructions: true)
!417 = !{!418, !419}
!418 = !DILocalVariable(name: "objId", arg: 1, scope: !416, file: !17, line: 174, type: !20)
!419 = !DILocalVariable(name: "chr", scope: !416, file: !17, line: 175, type: !242)
!420 = !DILocation(line: 0, scope: !416)
!421 = !DILocation(line: 175, column: 42, scope: !416, atomGroup: 1, atomRank: 3)
!422 = !DILocation(line: 175, column: 42, scope: !416, atomGroup: 1, atomRank: 2)
!423 = !DILocation(line: 177, column: 13, scope: !424, atomGroup: 2, atomRank: 2)
!424 = distinct !DILexicalBlock(scope: !416, file: !17, line: 177, column: 9)
!425 = !DILocation(line: 177, column: 13, scope: !424, atomGroup: 2, atomRank: 1)
!426 = !DILocation(line: 178, column: 13, scope: !427)
!427 = distinct !DILexicalBlock(scope: !428, file: !17, line: 178, column: 13)
!428 = distinct !DILexicalBlock(scope: !424, file: !17, line: 177, column: 19)
!429 = !DILocation(line: 178, column: 13, scope: !427, atomGroup: 3, atomRank: 2)
!430 = !DILocation(line: 178, column: 38, scope: !427, atomGroup: 3, atomRank: 1)
!431 = !DILocation(line: 178, column: 41, scope: !427)
!432 = !DILocation(line: 178, column: 64, scope: !427, atomGroup: 4, atomRank: 2)
!433 = !DILocation(line: 178, column: 38, scope: !427, atomGroup: 4, atomRank: 1)
!434 = !DILocation(line: 181, column: 9, scope: !428, atomGroup: 6, atomRank: 1)
!435 = !DILocation(line: 184, column: 1, scope: !416, atomGroup: 8, atomRank: 1)
!436 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !17, file: !17, line: 58, type: !368, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!437 = distinct !DISubprogram(name: "BtlCharApi_IsAction103OrFlagA6", scope: !17, file: !17, line: 187, type: !18, scopeLine: 187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !438, keyInstructions: true)
!438 = !{!439, !440}
!439 = !DILocalVariable(name: "objId", arg: 1, scope: !437, file: !17, line: 187, type: !20)
!440 = !DILocalVariable(name: "chr", scope: !437, file: !17, line: 188, type: !242)
!441 = !DILocation(line: 0, scope: !437)
!442 = !DILocation(line: 188, column: 42, scope: !437, atomGroup: 1, atomRank: 3)
!443 = !DILocation(line: 188, column: 42, scope: !437, atomGroup: 1, atomRank: 2)
!444 = !DILocation(line: 190, column: 13, scope: !445, atomGroup: 2, atomRank: 2)
!445 = distinct !DILexicalBlock(scope: !437, file: !17, line: 190, column: 9)
!446 = !DILocation(line: 190, column: 13, scope: !445, atomGroup: 2, atomRank: 1)
!447 = !DILocation(line: 191, column: 13, scope: !448)
!448 = distinct !DILexicalBlock(scope: !449, file: !17, line: 191, column: 13)
!449 = distinct !DILexicalBlock(scope: !445, file: !17, line: 190, column: 19)
!450 = !DILocation(line: 191, column: 36, scope: !448, atomGroup: 3, atomRank: 2)
!451 = !DILocation(line: 191, column: 36, scope: !448, atomGroup: 3, atomRank: 1)
!452 = !DILocation(line: 194, column: 16, scope: !449)
!453 = !DILocation(line: 194, column: 44, scope: !449, atomGroup: 5, atomRank: 3)
!454 = !DILocation(line: 194, column: 44, scope: !449, atomGroup: 5, atomRank: 2)
!455 = !DILocation(line: 194, column: 9, scope: !449, atomGroup: 5, atomRank: 1)
!456 = !DILocation(line: 197, column: 1, scope: !437, atomGroup: 7, atomRank: 1)
!457 = distinct !DISubprogram(name: "BtlCharApi_HasMemberUnk70", scope: !17, file: !17, line: 200, type: !18, scopeLine: 200, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !458, keyInstructions: true)
!458 = !{!459, !460}
!459 = !DILocalVariable(name: "objId", arg: 1, scope: !457, file: !17, line: 200, type: !20)
!460 = !DILocalVariable(name: "chr", scope: !457, file: !17, line: 201, type: !242)
!461 = !DILocation(line: 0, scope: !457)
!462 = !DILocation(line: 201, column: 42, scope: !457, atomGroup: 1, atomRank: 3)
!463 = !DILocation(line: 201, column: 42, scope: !457, atomGroup: 1, atomRank: 2)
!464 = !DILocation(line: 203, column: 13, scope: !465, atomGroup: 2, atomRank: 2)
!465 = distinct !DILexicalBlock(scope: !457, file: !17, line: 203, column: 9)
!466 = !DILocation(line: 203, column: 13, scope: !465, atomGroup: 2, atomRank: 1)
!467 = !DILocation(line: 204, column: 16, scope: !468, atomGroup: 3, atomRank: 2)
!468 = distinct !DILexicalBlock(scope: !465, file: !17, line: 203, column: 19)
!469 = !DILocation(line: 204, column: 9, scope: !468, atomGroup: 3, atomRank: 1)
!470 = !DILocation(line: 207, column: 1, scope: !457, atomGroup: 5, atomRank: 1)
!471 = !DISubprogram(name: "BtlChar_TestMemberUnk70", scope: !17, file: !17, line: 55, type: !368, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!472 = distinct !DISubprogram(name: "BtlCharApi_SetHeldFlagA7", scope: !17, file: !17, line: 210, type: !473, scopeLine: 210, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !475, keyInstructions: true)
!473 = !DISubroutineType(types: !474)
!474 = !{null, !20}
!475 = !{!476, !477}
!476 = !DILocalVariable(name: "objId", arg: 1, scope: !472, file: !17, line: 210, type: !20)
!477 = !DILocalVariable(name: "chr", scope: !472, file: !17, line: 211, type: !242)
!478 = !DILocation(line: 0, scope: !472)
!479 = !DILocation(line: 211, column: 42, scope: !472, atomGroup: 1, atomRank: 3)
!480 = !DILocation(line: 211, column: 42, scope: !472, atomGroup: 1, atomRank: 2)
!481 = !DILocation(line: 213, column: 13, scope: !482, atomGroup: 2, atomRank: 2)
!482 = distinct !DILexicalBlock(scope: !472, file: !17, line: 213, column: 9)
!483 = !DILocation(line: 213, column: 13, scope: !482, atomGroup: 2, atomRank: 1)
!484 = !DILocation(line: 214, column: 9, scope: !485)
!485 = distinct !DILexicalBlock(scope: !482, file: !17, line: 213, column: 19)
!486 = !DILocation(line: 215, column: 5, scope: !485)
!487 = !DILocation(line: 216, column: 1, scope: !472, atomGroup: 3, atomRank: 1)
!488 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !17, file: !17, line: 29, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!489 = !DISubroutineType(types: !490)
!490 = !{null, !108, !20}
!491 = distinct !DISubprogram(name: "BtlCharApi_SetHeldFlagA8", scope: !17, file: !17, line: 219, type: !473, scopeLine: 219, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !492, keyInstructions: true)
!492 = !{!493, !494}
!493 = !DILocalVariable(name: "objId", arg: 1, scope: !491, file: !17, line: 219, type: !20)
!494 = !DILocalVariable(name: "chr", scope: !491, file: !17, line: 220, type: !242)
!495 = !DILocation(line: 0, scope: !491)
!496 = !DILocation(line: 220, column: 42, scope: !491, atomGroup: 1, atomRank: 3)
!497 = !DILocation(line: 220, column: 42, scope: !491, atomGroup: 1, atomRank: 2)
!498 = !DILocation(line: 222, column: 13, scope: !499, atomGroup: 2, atomRank: 2)
!499 = distinct !DILexicalBlock(scope: !491, file: !17, line: 222, column: 9)
!500 = !DILocation(line: 222, column: 13, scope: !499, atomGroup: 2, atomRank: 1)
!501 = !DILocation(line: 223, column: 9, scope: !502)
!502 = distinct !DILexicalBlock(scope: !499, file: !17, line: 222, column: 19)
!503 = !DILocation(line: 224, column: 5, scope: !502)
!504 = !DILocation(line: 225, column: 1, scope: !491, atomGroup: 3, atomRank: 1)
!505 = distinct !DISubprogram(name: "BtlCharApi_SetHeldFlagA9", scope: !17, file: !17, line: 228, type: !473, scopeLine: 228, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !506, keyInstructions: true)
!506 = !{!507, !508}
!507 = !DILocalVariable(name: "objId", arg: 1, scope: !505, file: !17, line: 228, type: !20)
!508 = !DILocalVariable(name: "chr", scope: !505, file: !17, line: 229, type: !242)
!509 = !DILocation(line: 0, scope: !505)
!510 = !DILocation(line: 229, column: 42, scope: !505, atomGroup: 1, atomRank: 3)
!511 = !DILocation(line: 229, column: 42, scope: !505, atomGroup: 1, atomRank: 2)
!512 = !DILocation(line: 231, column: 13, scope: !513, atomGroup: 2, atomRank: 2)
!513 = distinct !DILexicalBlock(scope: !505, file: !17, line: 231, column: 9)
!514 = !DILocation(line: 231, column: 13, scope: !513, atomGroup: 2, atomRank: 1)
!515 = !DILocation(line: 232, column: 9, scope: !516)
!516 = distinct !DILexicalBlock(scope: !513, file: !17, line: 231, column: 19)
!517 = !DILocation(line: 233, column: 5, scope: !516)
!518 = !DILocation(line: 234, column: 1, scope: !505, atomGroup: 3, atomRank: 1)
!519 = distinct !DISubprogram(name: "BtlCharApi_SetHeldFlagAA", scope: !17, file: !17, line: 237, type: !473, scopeLine: 237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !520, keyInstructions: true)
!520 = !{!521, !522}
!521 = !DILocalVariable(name: "objId", arg: 1, scope: !519, file: !17, line: 237, type: !20)
!522 = !DILocalVariable(name: "chr", scope: !519, file: !17, line: 238, type: !242)
!523 = !DILocation(line: 0, scope: !519)
!524 = !DILocation(line: 238, column: 42, scope: !519, atomGroup: 1, atomRank: 3)
!525 = !DILocation(line: 238, column: 42, scope: !519, atomGroup: 1, atomRank: 2)
!526 = !DILocation(line: 240, column: 13, scope: !527, atomGroup: 2, atomRank: 2)
!527 = distinct !DILexicalBlock(scope: !519, file: !17, line: 240, column: 9)
!528 = !DILocation(line: 240, column: 13, scope: !527, atomGroup: 2, atomRank: 1)
!529 = !DILocation(line: 241, column: 9, scope: !530)
!530 = distinct !DILexicalBlock(scope: !527, file: !17, line: 240, column: 19)
!531 = !DILocation(line: 242, column: 5, scope: !530)
!532 = !DILocation(line: 243, column: 1, scope: !519, atomGroup: 3, atomRank: 1)
!533 = distinct !DISubprogram(name: "BtlCharApi_SetHeldFlagAB", scope: !17, file: !17, line: 246, type: !473, scopeLine: 246, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !534, keyInstructions: true)
!534 = !{!535, !536}
!535 = !DILocalVariable(name: "objId", arg: 1, scope: !533, file: !17, line: 246, type: !20)
!536 = !DILocalVariable(name: "chr", scope: !533, file: !17, line: 247, type: !242)
!537 = !DILocation(line: 0, scope: !533)
!538 = !DILocation(line: 247, column: 42, scope: !533, atomGroup: 1, atomRank: 3)
!539 = !DILocation(line: 247, column: 42, scope: !533, atomGroup: 1, atomRank: 2)
!540 = !DILocation(line: 249, column: 13, scope: !541, atomGroup: 2, atomRank: 2)
!541 = distinct !DILexicalBlock(scope: !533, file: !17, line: 249, column: 9)
!542 = !DILocation(line: 249, column: 13, scope: !541, atomGroup: 2, atomRank: 1)
!543 = !DILocation(line: 250, column: 9, scope: !544)
!544 = distinct !DILexicalBlock(scope: !541, file: !17, line: 249, column: 19)
!545 = !DILocation(line: 251, column: 5, scope: !544)
!546 = !DILocation(line: 252, column: 1, scope: !533, atomGroup: 3, atomRank: 1)
!547 = distinct !DISubprogram(name: "BtlCharApi_PlaySoundAt", scope: !17, file: !17, line: 255, type: !548, scopeLine: 255, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !551, keyInstructions: true)
!548 = !DISubroutineType(types: !549)
!549 = !{null, !550, !20, !20, !6, !6}
!550 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !117, size: 64)
!551 = !{!552, !553, !554, !555, !556}
!552 = !DILocalVariable(name: "pos", arg: 1, scope: !547, file: !17, line: 255, type: !550)
!553 = !DILocalVariable(name: "kind", arg: 2, scope: !547, file: !17, line: 255, type: !20)
!554 = !DILocalVariable(name: "id", arg: 3, scope: !547, file: !17, line: 255, type: !20)
!555 = !DILocalVariable(name: "near", arg: 4, scope: !547, file: !17, line: 255, type: !6)
!556 = !DILocalVariable(name: "far", arg: 5, scope: !547, file: !17, line: 255, type: !6)
!557 = !DILocation(line: 0, scope: !547)
!558 = !DILocation(line: 256, column: 5, scope: !547)
!559 = !DILocation(line: 257, column: 1, scope: !547, atomGroup: 1, atomRank: 1)
!560 = !DISubprogram(name: "BtlCharSnd_RequestAt", scope: !17, file: !17, line: 46, type: !548, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!561 = distinct !DISubprogram(name: "BtlCharApi_PlayTechniqueSound", scope: !17, file: !17, line: 262, type: !562, scopeLine: 262, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !564, keyInstructions: true)
!562 = !DISubroutineType(types: !563)
!563 = !{!20, !20, !3}
!564 = !{!565, !566, !567, !568}
!565 = !DILocalVariable(name: "objId", arg: 1, scope: !561, file: !17, line: 262, type: !20)
!566 = !DILocalVariable(name: "n", arg: 2, scope: !561, file: !17, line: 262, type: !3)
!567 = !DILocalVariable(name: "base", scope: !561, file: !17, line: 263, type: !20)
!568 = !DILocalVariable(name: "chr", scope: !561, file: !17, line: 264, type: !242)
!569 = !DILocation(line: 0, scope: !561)
!570 = !DILocation(line: 264, column: 42, scope: !561, atomGroup: 2, atomRank: 3)
!571 = !DILocation(line: 264, column: 42, scope: !561, atomGroup: 2, atomRank: 2)
!572 = !DILocation(line: 266, column: 13, scope: !573, atomGroup: 3, atomRank: 2)
!573 = distinct !DILexicalBlock(scope: !561, file: !17, line: 266, column: 9)
!574 = !DILocation(line: 266, column: 18, scope: !573, atomGroup: 3, atomRank: 1)
!575 = !DILocation(line: 267, column: 17, scope: !576, atomGroup: 5, atomRank: 2)
!576 = distinct !DILexicalBlock(scope: !573, file: !17, line: 266, column: 28)
!577 = !DILocation(line: 267, column: 9, scope: !576, atomGroup: 5, atomRank: 1)
!578 = !DILocation(line: 273, column: 13, scope: !579, atomGroup: 9, atomRank: 1)
!579 = distinct !DILexicalBlock(scope: !576, file: !17, line: 267, column: 46)
!580 = !DILocation(line: 276, column: 42, scope: !581)
!581 = distinct !DILexicalBlock(scope: !582, file: !17, line: 275, column: 24)
!582 = distinct !DILexicalBlock(scope: !576, file: !17, line: 275, column: 13)
!583 = !DILocation(line: 276, column: 13, scope: !581)
!584 = !DILocation(line: 277, column: 9, scope: !581)
!585 = !DILocation(line: 279, column: 1, scope: !561, atomGroup: 11, atomRank: 1)
!586 = !DISubprogram(name: "BtlAct_GetCurrentClass", scope: !17, file: !17, line: 60, type: !368, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!587 = !DISubprogram(name: "BtlCharSnd_PlayOwn", scope: !17, file: !17, line: 47, type: !489, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!588 = distinct !DISubprogram(name: "BtlCharApi_GetSoundCount", scope: !17, file: !17, line: 282, type: !18, scopeLine: 282, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !589, keyInstructions: true)
!589 = !{!590, !591, !592, !593}
!590 = !DILocalVariable(name: "side", arg: 1, scope: !588, file: !17, line: 282, type: !20)
!591 = !DILocalVariable(name: "count", scope: !588, file: !17, line: 283, type: !20)
!592 = !DILocalVariable(name: "i", scope: !588, file: !17, line: 284, type: !20)
!593 = !DILocalVariable(name: "e", scope: !588, file: !17, line: 286, type: !594)
!594 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !595, size: 32)
!595 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlCharApiSound", file: !27, line: 98, baseType: !596)
!596 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlCharApiSound", file: !27, line: 94, size: 96, elements: !597)
!597 = !{!598, !599, !600}
!598 = !DIDerivedType(tag: DW_TAG_member, name: "handle", scope: !596, file: !27, line: 95, baseType: !20, size: 32)
!599 = !DIDerivedType(tag: DW_TAG_member, name: "unk4", scope: !596, file: !27, line: 96, baseType: !20, size: 32, offset: 32)
!600 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !596, file: !27, line: 97, baseType: !32, size: 8, offset: 64)
!601 = !DILocation(line: 0, scope: !588)
!602 = !DILocation(line: 288, column: 9, scope: !603)
!603 = distinct !DILexicalBlock(scope: !588, file: !17, line: 288, column: 9)
!604 = !DILocation(line: 288, column: 19, scope: !603, atomGroup: 2, atomRank: 2)
!605 = !DILocation(line: 288, column: 19, scope: !603, atomGroup: 2, atomRank: 1)
!606 = !DILocation(line: 291, column: 20, scope: !588)
!607 = !DILocation(line: 291, column: 9, scope: !588)
!608 = !DILocation(line: 293, column: 16, scope: !609)
!609 = distinct !DILexicalBlock(scope: !610, file: !17, line: 293, column: 13)
!610 = distinct !DILexicalBlock(scope: !611, file: !17, line: 292, column: 34)
!611 = distinct !DILexicalBlock(scope: !588, file: !17, line: 292, column: 5)
!612 = !DILocation(line: 293, column: 23, scope: !609, atomGroup: 8, atomRank: 1)
!613 = !DILocation(line: 292, column: 30, scope: !611, atomGroup: 11, atomRank: 2)
!614 = !DILocation(line: 293, column: 23, scope: !609, atomGroup: 26, atomRank: 1)
!615 = !DILocation(line: 292, column: 30, scope: !611, atomGroup: 28, atomRank: 2)
!616 = !DILocation(line: 293, column: 23, scope: !609, atomGroup: 31, atomRank: 1)
!617 = !DILocation(line: 292, column: 30, scope: !611, atomGroup: 33, atomRank: 2)
!618 = !DILocation(line: 293, column: 23, scope: !609, atomGroup: 36, atomRank: 1)
!619 = !DILocation(line: 298, column: 1, scope: !588, atomGroup: 14, atomRank: 1)
!620 = distinct !DISubprogram(name: "BtlCharApi_GetSound", scope: !17, file: !17, line: 301, type: !621, scopeLine: 301, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !624, keyInstructions: true)
!621 = !DISubroutineType(types: !622)
!622 = !{null, !20, !20, !623, !623, !623}
!623 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!624 = !{!625, !626, !627, !628, !629, !630, !631, !632}
!625 = !DILocalVariable(name: "side", arg: 1, scope: !620, file: !17, line: 301, type: !20)
!626 = !DILocalVariable(name: "n", arg: 2, scope: !620, file: !17, line: 301, type: !20)
!627 = !DILocalVariable(name: "handle", arg: 3, scope: !620, file: !17, line: 301, type: !623)
!628 = !DILocalVariable(name: "out3", arg: 4, scope: !620, file: !17, line: 301, type: !623)
!629 = !DILocalVariable(name: "out4", arg: 5, scope: !620, file: !17, line: 301, type: !623)
!630 = !DILocalVariable(name: "count", scope: !620, file: !17, line: 302, type: !20)
!631 = !DILocalVariable(name: "i", scope: !620, file: !17, line: 303, type: !20)
!632 = !DILocalVariable(name: "e", scope: !620, file: !17, line: 304, type: !594)
!633 = !DILocation(line: 0, scope: !620)
!634 = !DILocation(line: 306, column: 9, scope: !635)
!635 = distinct !DILexicalBlock(scope: !620, file: !17, line: 306, column: 9)
!636 = !DILocation(line: 306, column: 19, scope: !635, atomGroup: 2, atomRank: 2)
!637 = !DILocation(line: 306, column: 19, scope: !635, atomGroup: 2, atomRank: 1)
!638 = !DILocation(line: 309, column: 20, scope: !620)
!639 = !DILocation(line: 309, column: 9, scope: !620)
!640 = !DILocation(line: 311, column: 16, scope: !641)
!641 = distinct !DILexicalBlock(scope: !642, file: !17, line: 311, column: 13)
!642 = distinct !DILexicalBlock(scope: !643, file: !17, line: 310, column: 34)
!643 = distinct !DILexicalBlock(scope: !620, file: !17, line: 310, column: 5)
!644 = !DILocation(line: 311, column: 23, scope: !641, atomGroup: 8, atomRank: 2)
!645 = !DILocation(line: 311, column: 23, scope: !641, atomGroup: 8, atomRank: 1)
!646 = !DILocation(line: 312, column: 23, scope: !647, atomGroup: 9, atomRank: 2)
!647 = distinct !DILexicalBlock(scope: !648, file: !17, line: 312, column: 17)
!648 = distinct !DILexicalBlock(scope: !641, file: !17, line: 311, column: 29)
!649 = !DILocation(line: 312, column: 23, scope: !647, atomGroup: 9, atomRank: 1)
!650 = !DILocation(line: 313, column: 28, scope: !651, atomGroup: 10, atomRank: 2)
!651 = distinct !DILexicalBlock(scope: !652, file: !17, line: 313, column: 21)
!652 = distinct !DILexicalBlock(scope: !647, file: !17, line: 312, column: 29)
!653 = !DILocation(line: 313, column: 28, scope: !651, atomGroup: 10, atomRank: 1)
!654 = !DILocation(line: 314, column: 29, scope: !655, atomGroup: 11, atomRank: 1)
!655 = distinct !DILexicalBlock(scope: !651, file: !17, line: 313, column: 34)
!656 = !DILocation(line: 315, column: 17, scope: !655)
!657 = !DILocation(line: 316, column: 26, scope: !658, atomGroup: 12, atomRank: 2)
!658 = distinct !DILexicalBlock(scope: !652, file: !17, line: 316, column: 21)
!659 = !DILocation(line: 316, column: 26, scope: !658, atomGroup: 12, atomRank: 1)
!660 = !DILocation(line: 317, column: 55, scope: !661)
!661 = distinct !DILexicalBlock(scope: !658, file: !17, line: 316, column: 32)
!662 = !DILocation(line: 317, column: 52, scope: !661)
!663 = !DILocation(line: 317, column: 29, scope: !661, atomGroup: 13, atomRank: 2)
!664 = !DILocation(line: 317, column: 27, scope: !661, atomGroup: 13, atomRank: 1)
!665 = !DILocation(line: 318, column: 17, scope: !661)
!666 = !DILocation(line: 319, column: 26, scope: !667, atomGroup: 14, atomRank: 2)
!667 = distinct !DILexicalBlock(scope: !652, file: !17, line: 319, column: 21)
!668 = !DILocation(line: 319, column: 26, scope: !667, atomGroup: 14, atomRank: 1)
!669 = !DILocation(line: 320, column: 32, scope: !670)
!670 = distinct !DILexicalBlock(scope: !667, file: !17, line: 319, column: 32)
!671 = !DILocation(line: 320, column: 32, scope: !670, atomGroup: 15, atomRank: 2)
!672 = !DILocation(line: 320, column: 27, scope: !670, atomGroup: 15, atomRank: 1)
!673 = !DILocation(line: 321, column: 17, scope: !670)
!674 = !DILocation(line: 310, column: 30, scope: !643, atomGroup: 19, atomRank: 2)
!675 = !DILocation(line: 311, column: 23, scope: !641, atomGroup: 43, atomRank: 2)
!676 = !DILocation(line: 311, column: 23, scope: !641, atomGroup: 43, atomRank: 1)
!677 = !DILocation(line: 312, column: 23, scope: !647, atomGroup: 44, atomRank: 2)
!678 = !DILocation(line: 312, column: 23, scope: !647, atomGroup: 44, atomRank: 1)
!679 = !DILocation(line: 324, column: 18, scope: !648, atomGroup: 45, atomRank: 2)
!680 = !DILocation(line: 325, column: 9, scope: !648)
!681 = !DILocation(line: 310, column: 30, scope: !643, atomGroup: 47, atomRank: 2)
!682 = !DILocation(line: 311, column: 23, scope: !641, atomGroup: 50, atomRank: 2)
!683 = !DILocation(line: 311, column: 23, scope: !641, atomGroup: 50, atomRank: 1)
!684 = !DILocation(line: 312, column: 23, scope: !647, atomGroup: 51, atomRank: 2)
!685 = !DILocation(line: 312, column: 23, scope: !647, atomGroup: 51, atomRank: 1)
!686 = !DILocation(line: 324, column: 18, scope: !648, atomGroup: 52, atomRank: 2)
!687 = !DILocation(line: 310, column: 30, scope: !643, atomGroup: 54, atomRank: 2)
!688 = !DILocation(line: 311, column: 23, scope: !641, atomGroup: 57, atomRank: 2)
!689 = !DILocation(line: 311, column: 23, scope: !641, atomGroup: 57, atomRank: 1)
!690 = !DILocation(line: 327, column: 1, scope: !620, atomGroup: 21, atomRank: 1)
!691 = !DISubprogram(name: "BtlCharSnd_GetBankMask", scope: !17, file: !17, line: 48, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!692 = distinct !DISubprogram(name: "BtlCharApi_ObjClearMaskBit3", scope: !17, file: !17, line: 330, type: !473, scopeLine: 330, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !693, keyInstructions: true)
!693 = !{!694, !695}
!694 = !DILocalVariable(name: "objId", arg: 1, scope: !692, file: !17, line: 330, type: !20)
!695 = !DILocalVariable(name: "obj", scope: !692, file: !17, line: 331, type: !25)
!696 = !DILocation(line: 0, scope: !692)
!697 = !DILocation(line: 331, column: 42, scope: !692, atomGroup: 1, atomRank: 3)
!698 = !DILocation(line: 331, column: 42, scope: !692, atomGroup: 1, atomRank: 2)
!699 = !DILocation(line: 333, column: 13, scope: !700, atomGroup: 2, atomRank: 2)
!700 = distinct !DILexicalBlock(scope: !692, file: !17, line: 333, column: 9)
!701 = !DILocation(line: 333, column: 13, scope: !700, atomGroup: 2, atomRank: 1)
!702 = !DILocation(line: 334, column: 9, scope: !703)
!703 = distinct !DILexicalBlock(scope: !700, file: !17, line: 333, column: 19)
!704 = !DILocation(line: 335, column: 5, scope: !703)
!705 = !DILocation(line: 336, column: 1, scope: !692, atomGroup: 3, atomRank: 1)
!706 = !DISubprogram(name: "BtlObj_SetColorMode", scope: !17, file: !17, line: 73, type: !707, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!707 = !DISubroutineType(types: !708)
!708 = !{null, !79, !20, !20}
!709 = distinct !DISubprogram(name: "BtlCharApi_ObjSetMaskBit3", scope: !17, file: !17, line: 339, type: !473, scopeLine: 339, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !710, keyInstructions: true)
!710 = !{!711, !712}
!711 = !DILocalVariable(name: "objId", arg: 1, scope: !709, file: !17, line: 339, type: !20)
!712 = !DILocalVariable(name: "obj", scope: !709, file: !17, line: 340, type: !25)
!713 = !DILocation(line: 0, scope: !709)
!714 = !DILocation(line: 340, column: 42, scope: !709, atomGroup: 1, atomRank: 3)
!715 = !DILocation(line: 340, column: 42, scope: !709, atomGroup: 1, atomRank: 2)
!716 = !DILocation(line: 342, column: 13, scope: !717, atomGroup: 2, atomRank: 2)
!717 = distinct !DILexicalBlock(scope: !709, file: !17, line: 342, column: 9)
!718 = !DILocation(line: 342, column: 13, scope: !717, atomGroup: 2, atomRank: 1)
!719 = !DILocation(line: 343, column: 9, scope: !720)
!720 = distinct !DILexicalBlock(scope: !717, file: !17, line: 342, column: 19)
!721 = !DILocation(line: 344, column: 5, scope: !720)
!722 = !DILocation(line: 345, column: 1, scope: !709, atomGroup: 3, atomRank: 1)
!723 = distinct !DISubprogram(name: "BtlCharApi_ObjTestFlagBit21", scope: !17, file: !17, line: 348, type: !18, scopeLine: 348, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !724, keyInstructions: true)
!724 = !{!725, !726}
!725 = !DILocalVariable(name: "objId", arg: 1, scope: !723, file: !17, line: 348, type: !20)
!726 = !DILocalVariable(name: "obj", scope: !723, file: !17, line: 349, type: !25)
!727 = !DILocation(line: 0, scope: !723)
!728 = !DILocation(line: 349, column: 42, scope: !723, atomGroup: 1, atomRank: 3)
!729 = !DILocation(line: 349, column: 42, scope: !723, atomGroup: 1, atomRank: 2)
!730 = !DILocation(line: 351, column: 13, scope: !731, atomGroup: 2, atomRank: 2)
!731 = distinct !DILexicalBlock(scope: !723, file: !17, line: 351, column: 9)
!732 = !DILocation(line: 351, column: 13, scope: !731, atomGroup: 2, atomRank: 1)
!733 = !DILocation(line: 352, column: 22, scope: !734)
!734 = distinct !DILexicalBlock(scope: !731, file: !17, line: 351, column: 19)
!735 = !DILocation(line: 352, column: 24, scope: !734)
!736 = !DILocation(line: 352, column: 30, scope: !734)
!737 = !DILocation(line: 352, column: 37, scope: !734, atomGroup: 3, atomRank: 2)
!738 = !DILocation(line: 352, column: 9, scope: !734, atomGroup: 3, atomRank: 1)
!739 = !DILocation(line: 355, column: 1, scope: !723, atomGroup: 5, atomRank: 1)
!740 = distinct !DISubprogram(name: "BtlCharApi_GetUnkE44", scope: !17, file: !17, line: 358, type: !741, scopeLine: 358, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !743, keyInstructions: true)
!741 = !DISubroutineType(types: !742)
!742 = !{!6, !20}
!743 = !{!744, !745}
!744 = !DILocalVariable(name: "objId", arg: 1, scope: !740, file: !17, line: 358, type: !20)
!745 = !DILocalVariable(name: "chr", scope: !740, file: !17, line: 359, type: !242)
!746 = !DILocation(line: 0, scope: !740)
!747 = !DILocation(line: 359, column: 42, scope: !740, atomGroup: 1, atomRank: 3)
!748 = !DILocation(line: 359, column: 42, scope: !740, atomGroup: 1, atomRank: 2)
!749 = !DILocation(line: 361, column: 13, scope: !750, atomGroup: 2, atomRank: 2)
!750 = distinct !DILexicalBlock(scope: !740, file: !17, line: 361, column: 9)
!751 = !DILocation(line: 361, column: 13, scope: !750, atomGroup: 2, atomRank: 1)
!752 = !DILocation(line: 362, column: 21, scope: !753)
!753 = distinct !DILexicalBlock(scope: !750, file: !17, line: 361, column: 19)
!754 = !DILocation(line: 362, column: 21, scope: !753, atomGroup: 3, atomRank: 2)
!755 = !DILocation(line: 362, column: 9, scope: !753, atomGroup: 3, atomRank: 1)
!756 = !DILocation(line: 365, column: 1, scope: !740, atomGroup: 5, atomRank: 1)
!757 = distinct !DISubprogram(name: "BtlCharApi_GetUnkE5CRatio", scope: !17, file: !17, line: 368, type: !741, scopeLine: 368, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !758, keyInstructions: true)
!758 = !{!759, !760}
!759 = !DILocalVariable(name: "objId", arg: 1, scope: !757, file: !17, line: 368, type: !20)
!760 = !DILocalVariable(name: "chr", scope: !757, file: !17, line: 369, type: !242)
!761 = !DILocation(line: 0, scope: !757)
!762 = !DILocation(line: 369, column: 42, scope: !757, atomGroup: 1, atomRank: 3)
!763 = !DILocation(line: 369, column: 42, scope: !757, atomGroup: 1, atomRank: 2)
!764 = !DILocation(line: 372, column: 13, scope: !765, atomGroup: 2, atomRank: 2)
!765 = distinct !DILexicalBlock(scope: !757, file: !17, line: 372, column: 9)
!766 = !DILocation(line: 372, column: 13, scope: !765, atomGroup: 2, atomRank: 1)
!767 = !DILocation(line: 375, column: 37, scope: !757)
!768 = !DILocation(line: 375, column: 27, scope: !757)
!769 = !DILocation(line: 375, column: 44, scope: !757)
!770 = !DILocation(line: 375, column: 12, scope: !757, atomGroup: 4, atomRank: 2)
!771 = !DILocation(line: 375, column: 5, scope: !757, atomGroup: 4, atomRank: 1)
!772 = !DILocation(line: 376, column: 1, scope: !757, atomGroup: 5, atomRank: 1)
!773 = !DISubprogram(name: "BtlUtil_ClampF", scope: !17, file: !17, line: 50, type: !774, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!774 = !DISubroutineType(types: !775)
!775 = !{!6, !6, !6, !6}
!776 = distinct !DISubprogram(name: "BtlCharApi_GetUnkE60Ratio", scope: !17, file: !17, line: 379, type: !741, scopeLine: 379, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !777, keyInstructions: true)
!777 = !{!778, !779}
!778 = !DILocalVariable(name: "objId", arg: 1, scope: !776, file: !17, line: 379, type: !20)
!779 = !DILocalVariable(name: "chr", scope: !776, file: !17, line: 380, type: !242)
!780 = !DILocation(line: 0, scope: !776)
!781 = !DILocation(line: 380, column: 42, scope: !776, atomGroup: 1, atomRank: 3)
!782 = !DILocation(line: 380, column: 42, scope: !776, atomGroup: 1, atomRank: 2)
!783 = !DILocation(line: 382, column: 13, scope: !784, atomGroup: 2, atomRank: 2)
!784 = distinct !DILexicalBlock(scope: !776, file: !17, line: 382, column: 9)
!785 = !DILocation(line: 382, column: 13, scope: !784, atomGroup: 2, atomRank: 1)
!786 = !DILocation(line: 385, column: 37, scope: !776)
!787 = !DILocation(line: 385, column: 27, scope: !776)
!788 = !DILocation(line: 385, column: 44, scope: !776)
!789 = !DILocation(line: 385, column: 12, scope: !776, atomGroup: 4, atomRank: 2)
!790 = !DILocation(line: 385, column: 5, scope: !776, atomGroup: 4, atomRank: 1)
!791 = !DILocation(line: 386, column: 1, scope: !776, atomGroup: 5, atomRank: 1)
!792 = distinct !DISubprogram(name: "BtlCharApi_ObjSetFlag100", scope: !17, file: !17, line: 389, type: !793, scopeLine: 389, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !795, keyInstructions: true)
!793 = !DISubroutineType(types: !794)
!794 = !{null, !20, !20}
!795 = !{!796, !797, !798}
!796 = !DILocalVariable(name: "objId", arg: 1, scope: !792, file: !17, line: 389, type: !20)
!797 = !DILocalVariable(name: "on", arg: 2, scope: !792, file: !17, line: 389, type: !20)
!798 = !DILocalVariable(name: "obj", scope: !792, file: !17, line: 390, type: !25)
!799 = !DILocation(line: 0, scope: !792)
!800 = !DILocation(line: 390, column: 42, scope: !792, atomGroup: 1, atomRank: 3)
!801 = !DILocation(line: 390, column: 42, scope: !792, atomGroup: 1, atomRank: 2)
!802 = !DILocation(line: 392, column: 13, scope: !803, atomGroup: 2, atomRank: 2)
!803 = distinct !DILexicalBlock(scope: !792, file: !17, line: 392, column: 9)
!804 = !DILocation(line: 392, column: 13, scope: !803, atomGroup: 2, atomRank: 1)
!805 = !DILocation(line: 393, column: 13, scope: !806, atomGroup: 3, atomRank: 2)
!806 = distinct !DILexicalBlock(scope: !807, file: !17, line: 393, column: 13)
!807 = distinct !DILexicalBlock(scope: !803, file: !17, line: 392, column: 19)
!808 = !DILocation(line: 0, scope: !806)
!809 = !DILocation(line: 393, column: 13, scope: !806, atomGroup: 3, atomRank: 1)
!810 = !DILocation(line: 399, column: 1, scope: !792, atomGroup: 6, atomRank: 1)
!811 = distinct !DISubprogram(name: "BtlCharApi_ObjHasFlags102", scope: !17, file: !17, line: 402, type: !18, scopeLine: 402, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !812, keyInstructions: true)
!812 = !{!813, !814}
!813 = !DILocalVariable(name: "objId", arg: 1, scope: !811, file: !17, line: 402, type: !20)
!814 = !DILocalVariable(name: "obj", scope: !811, file: !17, line: 403, type: !25)
!815 = !DILocation(line: 0, scope: !811)
!816 = !DILocation(line: 403, column: 42, scope: !811, atomGroup: 1, atomRank: 3)
!817 = !DILocation(line: 403, column: 42, scope: !811, atomGroup: 1, atomRank: 2)
!818 = !DILocation(line: 405, column: 13, scope: !819, atomGroup: 2, atomRank: 2)
!819 = distinct !DILexicalBlock(scope: !811, file: !17, line: 405, column: 9)
!820 = !DILocation(line: 405, column: 13, scope: !819, atomGroup: 2, atomRank: 1)
!821 = !DILocation(line: 406, column: 22, scope: !822)
!822 = distinct !DILexicalBlock(scope: !819, file: !17, line: 405, column: 19)
!823 = !DILocation(line: 406, column: 24, scope: !822)
!824 = !DILocation(line: 406, column: 32, scope: !822)
!825 = !DILocation(line: 406, column: 41, scope: !822, atomGroup: 3, atomRank: 3)
!826 = !DILocation(line: 406, column: 41, scope: !822, atomGroup: 3, atomRank: 2)
!827 = !DILocation(line: 406, column: 9, scope: !822, atomGroup: 3, atomRank: 1)
!828 = !DILocation(line: 409, column: 1, scope: !811, atomGroup: 5, atomRank: 1)
!829 = distinct !DISubprogram(name: "BtlCharApi_IsTargetBelowHalfHp", scope: !17, file: !17, line: 412, type: !830, scopeLine: 412, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !832, keyInstructions: true)
!830 = !DISubroutineType(types: !831)
!831 = !{!20, !20, !20}
!832 = !{!833, !834, !835, !836, !837}
!833 = !DILocalVariable(name: "objId", arg: 1, scope: !829, file: !17, line: 412, type: !20)
!834 = !DILocalVariable(name: "targetId", arg: 2, scope: !829, file: !17, line: 412, type: !20)
!835 = !DILocalVariable(name: "chr", scope: !829, file: !17, line: 413, type: !242)
!836 = !DILocalVariable(name: "target", scope: !829, file: !17, line: 414, type: !242)
!837 = !DILocalVariable(name: "result", scope: !829, file: !17, line: 416, type: !20)
!838 = !DILocation(line: 0, scope: !829)
!839 = !DILocation(line: 413, column: 42, scope: !829, atomGroup: 1, atomRank: 3)
!840 = !DILocation(line: 413, column: 42, scope: !829, atomGroup: 1, atomRank: 2)
!841 = !DILocation(line: 414, column: 45, scope: !829, atomGroup: 2, atomRank: 3)
!842 = !DILocation(line: 414, column: 45, scope: !829, atomGroup: 2, atomRank: 2)
!843 = !DILocation(line: 418, column: 13, scope: !844, atomGroup: 4, atomRank: 2)
!844 = distinct !DILexicalBlock(scope: !829, file: !17, line: 418, column: 9)
!845 = !DILocation(line: 418, column: 18, scope: !844, atomGroup: 4, atomRank: 1)
!846 = !DILocation(line: 419, column: 13, scope: !847)
!847 = distinct !DILexicalBlock(scope: !848, file: !17, line: 419, column: 13)
!848 = distinct !DILexicalBlock(scope: !844, file: !17, line: 418, column: 34)
!849 = !DILocation(line: 419, column: 13, scope: !847, atomGroup: 6, atomRank: 2)
!850 = !DILocation(line: 419, column: 13, scope: !847, atomGroup: 6, atomRank: 1)
!851 = !DILocation(line: 422, column: 13, scope: !852)
!852 = distinct !DILexicalBlock(scope: !848, file: !17, line: 422, column: 13)
!853 = !DILocation(line: 422, column: 13, scope: !852, atomGroup: 8, atomRank: 2)
!854 = !DILocation(line: 422, column: 13, scope: !852, atomGroup: 8, atomRank: 1)
!855 = !DILocation(line: 425, column: 16, scope: !848)
!856 = !DILocation(line: 425, column: 50, scope: !848)
!857 = !DILocation(line: 425, column: 55, scope: !848)
!858 = !DILocation(line: 425, column: 89, scope: !848)
!859 = !DILocation(line: 425, column: 95, scope: !848)
!860 = !DILocation(line: 425, column: 53, scope: !848, atomGroup: 10, atomRank: 3)
!861 = !DILocation(line: 425, column: 53, scope: !848, atomGroup: 10, atomRank: 2)
!862 = !DILocation(line: 425, column: 9, scope: !848, atomGroup: 10, atomRank: 1)
!863 = !DILocation(line: 428, column: 1, scope: !829, atomGroup: 12, atomRank: 1)
!864 = distinct !DISubprogram(name: "BtlCharApi_CanTechniqueFinish", scope: !17, file: !17, line: 431, type: !830, scopeLine: 431, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !865, keyInstructions: true)
!865 = !{!866, !867, !868, !869, !870, !871}
!866 = !DILocalVariable(name: "objId", arg: 1, scope: !864, file: !17, line: 431, type: !20)
!867 = !DILocalVariable(name: "targetId", arg: 2, scope: !864, file: !17, line: 431, type: !20)
!868 = !DILocalVariable(name: "chr", scope: !864, file: !17, line: 432, type: !242)
!869 = !DILocalVariable(name: "target", scope: !864, file: !17, line: 433, type: !242)
!870 = !DILocalVariable(name: "slot", scope: !864, file: !17, line: 434, type: !20)
!871 = !DILocalVariable(name: "result", scope: !864, file: !17, line: 435, type: !20)
!872 = !DILocation(line: 0, scope: !864)
!873 = !DILocation(line: 432, column: 42, scope: !864, atomGroup: 1, atomRank: 3)
!874 = !DILocation(line: 432, column: 42, scope: !864, atomGroup: 1, atomRank: 2)
!875 = !DILocation(line: 433, column: 45, scope: !864, atomGroup: 2, atomRank: 3)
!876 = !DILocation(line: 433, column: 45, scope: !864, atomGroup: 2, atomRank: 2)
!877 = !DILocation(line: 437, column: 13, scope: !878, atomGroup: 4, atomRank: 2)
!878 = distinct !DILexicalBlock(scope: !864, file: !17, line: 437, column: 9)
!879 = !DILocation(line: 437, column: 18, scope: !878, atomGroup: 4, atomRank: 1)
!880 = !DILocation(line: 438, column: 35, scope: !881)
!881 = distinct !DILexicalBlock(scope: !882, file: !17, line: 438, column: 13)
!882 = distinct !DILexicalBlock(scope: !878, file: !17, line: 437, column: 34)
!883 = !DILocation(line: 438, column: 14, scope: !881)
!884 = !DILocation(line: 438, column: 14, scope: !881, atomGroup: 6, atomRank: 2)
!885 = !DILocation(line: 438, column: 13, scope: !881, atomGroup: 6, atomRank: 1)
!886 = !DILocation(line: 441, column: 16, scope: !882, atomGroup: 8, atomRank: 2)
!887 = !DILocation(line: 442, column: 15, scope: !888)
!888 = distinct !DILexicalBlock(scope: !882, file: !17, line: 442, column: 13)
!889 = !DILocation(line: 442, column: 44, scope: !888)
!890 = !DILocation(line: 442, column: 44, scope: !888, atomGroup: 9, atomRank: 2)
!891 = !DILocation(line: 442, column: 13, scope: !888, atomGroup: 9, atomRank: 1)
!892 = !DILocation(line: 445, column: 13, scope: !893)
!893 = distinct !DILexicalBlock(scope: !882, file: !17, line: 445, column: 13)
!894 = !DILocation(line: 445, column: 13, scope: !893, atomGroup: 11, atomRank: 2)
!895 = !DILocation(line: 445, column: 13, scope: !893, atomGroup: 11, atomRank: 1)
!896 = !DILocation(line: 448, column: 16, scope: !882)
!897 = !DILocation(line: 448, column: 50, scope: !882)
!898 = !DILocation(line: 448, column: 56, scope: !882, atomGroup: 13, atomRank: 3)
!899 = !DILocation(line: 448, column: 56, scope: !882, atomGroup: 13, atomRank: 2)
!900 = !DILocation(line: 448, column: 9, scope: !882, atomGroup: 13, atomRank: 1)
!901 = !DILocation(line: 451, column: 1, scope: !864, atomGroup: 15, atomRank: 1)
!902 = !DISubprogram(name: "BtlAct_IsTechniqueId", scope: !17, file: !17, line: 59, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!903 = !DISubprogram(name: "BtlSuper_GetFlags", scope: !17, file: !17, line: 67, type: !236, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!904 = !DISubprogram(name: "BtlSuper_IsThrow", scope: !17, file: !17, line: 68, type: !236, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!905 = distinct !DISubprogram(name: "BtlCharApi_GetMgrTimerRatio", scope: !17, file: !17, line: 454, type: !906, scopeLine: 454, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!906 = !DISubroutineType(types: !907)
!907 = !{!6}
!908 = !DILocation(line: 455, column: 9, scope: !909)
!909 = distinct !DILexicalBlock(scope: !905, file: !17, line: 455, column: 9)
!910 = !DILocation(line: 455, column: 19, scope: !909, atomGroup: 1, atomRank: 2)
!911 = !DILocation(line: 455, column: 19, scope: !909, atomGroup: 1, atomRank: 1)
!912 = !DILocation(line: 458, column: 43, scope: !905)
!913 = !DILocation(line: 458, column: 27, scope: !905)
!914 = !DILocation(line: 458, column: 49, scope: !905)
!915 = !DILocation(line: 458, column: 12, scope: !905, atomGroup: 3, atomRank: 2)
!916 = !DILocation(line: 458, column: 5, scope: !905, atomGroup: 3, atomRank: 1)
!917 = !DILocation(line: 0, scope: !905)
!918 = !DILocation(line: 459, column: 1, scope: !905, atomGroup: 4, atomRank: 1)
!919 = distinct !DISubprogram(name: "BtlCharApi_RumbleNear", scope: !17, file: !17, line: 462, type: !920, scopeLine: 462, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !922, keyInstructions: true)
!920 = !DISubroutineType(types: !921)
!921 = !{null, !550, !6, !6, !6, !6}
!922 = !{!923, !924, !925, !926, !927, !928, !929, !930, !931, !932, !933, !937, !938}
!923 = !DILocalVariable(name: "pos", arg: 1, scope: !919, file: !17, line: 462, type: !550)
!924 = !DILocalVariable(name: "near", arg: 2, scope: !919, file: !17, line: 462, type: !6)
!925 = !DILocalVariable(name: "far", arg: 3, scope: !919, file: !17, line: 462, type: !6)
!926 = !DILocalVariable(name: "power", arg: 4, scope: !919, file: !17, line: 462, type: !6)
!927 = !DILocalVariable(name: "time", arg: 5, scope: !919, file: !17, line: 462, type: !6)
!928 = !DILocalVariable(name: "diff", scope: !919, file: !17, line: 463, type: !117)
!929 = !DILocalVariable(name: "i", scope: !919, file: !17, line: 464, type: !20)
!930 = !DILocalVariable(name: "chr", scope: !919, file: !17, line: 465, type: !242)
!931 = !DILocalVariable(name: "rate", scope: !919, file: !17, line: 466, type: !6)
!932 = !DILocalVariable(name: "t", scope: !919, file: !17, line: 467, type: !6)
!933 = !DILocalVariable(name: "__r2l3", scope: !934, file: !17, line: 474, type: !550)
!934 = distinct !DILexicalBlock(scope: !935, file: !17, line: 474, column: 10)
!935 = distinct !DILexicalBlock(scope: !936, file: !17, line: 472, column: 46)
!936 = distinct !DILexicalBlock(scope: !919, file: !17, line: 472, column: 5)
!937 = !DILocalVariable(name: "__r2l4", scope: !934, file: !17, line: 474, type: !550)
!938 = !DILocalVariable(name: "__r2l5", scope: !934, file: !17, line: 474, type: !550)
!939 = distinct !DIAssignID()
!940 = !DILocation(line: 0, scope: !919)
!941 = !DILocation(line: 463, column: 5, scope: !919)
!942 = !DILocation(line: 469, column: 9, scope: !943)
!943 = distinct !DILexicalBlock(scope: !919, file: !17, line: 469, column: 9)
!944 = !DILocation(line: 469, column: 19, scope: !943, atomGroup: 1, atomRank: 2)
!945 = !DILocation(line: 469, column: 19, scope: !943, atomGroup: 1, atomRank: 1)
!946 = !DILocation(line: 472, column: 21, scope: !936)
!947 = !DILocation(line: 472, column: 19, scope: !936, atomGroup: 64, atomRank: 1)
!948 = !DILocation(line: 472, column: 5, scope: !919, atomGroup: 65, atomRank: 1)
!949 = !DILocation(line: 473, column: 15, scope: !935, atomGroup: 6, atomRank: 3)
!950 = !DILocation(line: 0, scope: !934)
!951 = !DILocation(line: 474, column: 62, scope: !934, atomGroup: 8, atomRank: 2)
!952 = !DILocation(line: 474, column: 114, scope: !934)
!953 = !DILocation(line: 475, column: 33, scope: !935)
!954 = !DILocation(line: 475, column: 52, scope: !935)
!955 = !DILocation(line: 475, column: 60, scope: !935)
!956 = !DILocation(line: 475, column: 30, scope: !935, atomGroup: 10, atomRank: 2)
!957 = !DILocation(line: 476, column: 18, scope: !958, atomGroup: 11, atomRank: 2)
!958 = distinct !DILexicalBlock(scope: !935, file: !17, line: 476, column: 13)
!959 = !DILocation(line: 476, column: 18, scope: !958, atomGroup: 11, atomRank: 1)
!960 = !DILocation(line: 479, column: 18, scope: !961, atomGroup: 13, atomRank: 2)
!961 = distinct !DILexicalBlock(scope: !935, file: !17, line: 479, column: 13)
!962 = !DILocation(line: 479, column: 18, scope: !961, atomGroup: 13, atomRank: 1)
!963 = !DILocation(line: 482, column: 18, scope: !935, atomGroup: 15, atomRank: 2)
!964 = !DILocation(line: 483, column: 41, scope: !935)
!965 = !DILocation(line: 483, column: 9, scope: !935)
!966 = !DILocation(line: 484, column: 18, scope: !967, atomGroup: 16, atomRank: 2)
!967 = distinct !DILexicalBlock(scope: !935, file: !17, line: 484, column: 13)
!968 = !DILocation(line: 484, column: 18, scope: !967, atomGroup: 16, atomRank: 1)
!969 = !DILocation(line: 485, column: 13, scope: !970)
!970 = distinct !DILexicalBlock(scope: !967, file: !17, line: 484, column: 35)
!971 = !DILocation(line: 486, column: 9, scope: !970)
!972 = !DILocation(line: 472, column: 42, scope: !936, atomGroup: 17, atomRank: 2)
!973 = !DILocation(line: 472, column: 19, scope: !936, atomGroup: 4, atomRank: 1)
!974 = !DILocation(line: 472, column: 5, scope: !919, atomGroup: 5, atomRank: 1)
!975 = distinct !{!975, !976, !977}
!976 = !DILocation(line: 472, column: 5, scope: !919)
!977 = !DILocation(line: 487, column: 5, scope: !919)
!978 = !DILocation(line: 488, column: 1, scope: !919)
!979 = !DILocation(line: 488, column: 1, scope: !919, atomGroup: 19, atomRank: 1)
!980 = !DISubprogram(name: "BtlChar_GetPos", scope: !17, file: !17, line: 52, type: !981, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!981 = !DISubroutineType(types: !982)
!982 = !{!550, !108}
!983 = !DISubprogram(name: "Vec4_Sub", scope: !17, file: !17, line: 32, type: !984, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!984 = !DISubroutineType(types: !985)
!985 = !{null, !550, !550, !550}
!986 = !DISubprogram(name: "Vec3_Length", scope: !17, file: !17, line: 33, type: !987, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!987 = !DISubroutineType(types: !988)
!988 = !{!6, !550}
!989 = !DISubprogram(name: "BtlChar_SetVibration", scope: !17, file: !17, line: 56, type: !990, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!990 = !DISubroutineType(types: !991)
!991 = !{null, !108, !6, !6}
!992 = !DISubprogram(name: "BtlChar_SetSmallVibration", scope: !17, file: !17, line: 57, type: !993, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!993 = !DISubroutineType(types: !994)
!994 = !{null, !108, !6}
!995 = distinct !DISubprogram(name: "BtlCharApi_ObjTestAttr", scope: !17, file: !17, line: 491, type: !996, scopeLine: 491, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !998, keyInstructions: true)
!996 = !DISubroutineType(types: !997)
!997 = !{!20, !20, !40}
!998 = !{!999, !1000, !1001, !1002}
!999 = !DILocalVariable(name: "objId", arg: 1, scope: !995, file: !17, line: 491, type: !20)
!1000 = !DILocalVariable(name: "mask", arg: 2, scope: !995, file: !17, line: 491, type: !40)
!1001 = !DILocalVariable(name: "chr", scope: !995, file: !17, line: 492, type: !242)
!1002 = !DILocalVariable(name: "obj", scope: !995, file: !17, line: 493, type: !25)
!1003 = !DILocation(line: 0, scope: !995)
!1004 = !DILocation(line: 492, column: 42, scope: !995, atomGroup: 1, atomRank: 3)
!1005 = !DILocation(line: 492, column: 42, scope: !995, atomGroup: 1, atomRank: 2)
!1006 = !DILocation(line: 495, column: 13, scope: !1007, atomGroup: 2, atomRank: 2)
!1007 = distinct !DILexicalBlock(scope: !995, file: !17, line: 495, column: 9)
!1008 = !DILocation(line: 495, column: 13, scope: !1007, atomGroup: 2, atomRank: 1)
!1009 = !DILocation(line: 496, column: 16, scope: !1010, atomGroup: 3, atomRank: 2)
!1010 = distinct !DILexicalBlock(scope: !1007, file: !17, line: 495, column: 19)
!1011 = !DILocation(line: 496, column: 9, scope: !1010, atomGroup: 3, atomRank: 1)
!1012 = !DILocation(line: 498, column: 11, scope: !995, atomGroup: 4, atomRank: 3)
!1013 = !DILocation(line: 498, column: 11, scope: !995, atomGroup: 4, atomRank: 2)
!1014 = !DILocation(line: 499, column: 13, scope: !1015, atomGroup: 5, atomRank: 2)
!1015 = distinct !DILexicalBlock(scope: !995, file: !17, line: 499, column: 9)
!1016 = !DILocation(line: 499, column: 13, scope: !1015, atomGroup: 5, atomRank: 1)
!1017 = !DILocation(line: 500, column: 16, scope: !1018, atomGroup: 6, atomRank: 2)
!1018 = distinct !DILexicalBlock(scope: !1015, file: !17, line: 499, column: 19)
!1019 = !DILocation(line: 500, column: 9, scope: !1018, atomGroup: 6, atomRank: 1)
!1020 = !DILocation(line: 503, column: 1, scope: !995, atomGroup: 8, atomRank: 1)
!1021 = !DISubprogram(name: "BtlAnim_TestAttr", scope: !17, file: !17, line: 41, type: !1022, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1022 = !DISubroutineType(types: !1023)
!1023 = !{!20, !108, !40}
!1024 = !DISubprogram(name: "BtlObjAnim_TestEvent", scope: !17, file: !17, line: 69, type: !1025, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1025 = !DISubroutineType(types: !1026)
!1026 = !{!20, !79, !40}
!1027 = distinct !DISubprogram(name: "BtlCharApi_ObjGetAttrValue", scope: !17, file: !17, line: 506, type: !996, scopeLine: 506, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1028, keyInstructions: true)
!1028 = !{!1029, !1030, !1031}
!1029 = !DILocalVariable(name: "objId", arg: 1, scope: !1027, file: !17, line: 506, type: !20)
!1030 = !DILocalVariable(name: "mask", arg: 2, scope: !1027, file: !17, line: 506, type: !40)
!1031 = !DILocalVariable(name: "obj", scope: !1027, file: !17, line: 507, type: !25)
!1032 = !DILocation(line: 0, scope: !1027)
!1033 = !DILocation(line: 507, column: 42, scope: !1027, atomGroup: 1, atomRank: 3)
!1034 = !DILocation(line: 507, column: 42, scope: !1027, atomGroup: 1, atomRank: 2)
!1035 = !DILocation(line: 509, column: 13, scope: !1036, atomGroup: 2, atomRank: 2)
!1036 = distinct !DILexicalBlock(scope: !1027, file: !17, line: 509, column: 9)
!1037 = !DILocation(line: 509, column: 13, scope: !1036, atomGroup: 2, atomRank: 1)
!1038 = !DILocation(line: 510, column: 16, scope: !1039, atomGroup: 3, atomRank: 2)
!1039 = distinct !DILexicalBlock(scope: !1036, file: !17, line: 509, column: 19)
!1040 = !DILocation(line: 510, column: 9, scope: !1039, atomGroup: 3, atomRank: 1)
!1041 = !DILocation(line: 513, column: 1, scope: !1027, atomGroup: 5, atomRank: 1)
!1042 = !DISubprogram(name: "BtlObjAnim_GetEventArg", scope: !17, file: !17, line: 70, type: !1025, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1043 = distinct !DISubprogram(name: "BtlCharApi_ObjGetAttrKind", scope: !17, file: !17, line: 516, type: !996, scopeLine: 516, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1044, keyInstructions: true)
!1044 = !{!1045, !1046, !1047, !1048, !1049}
!1045 = !DILocalVariable(name: "objId", arg: 1, scope: !1043, file: !17, line: 516, type: !20)
!1046 = !DILocalVariable(name: "mask", arg: 2, scope: !1043, file: !17, line: 516, type: !40)
!1047 = !DILocalVariable(name: "obj", scope: !1043, file: !17, line: 517, type: !25)
!1048 = !DILocalVariable(name: "bits", scope: !1043, file: !17, line: 518, type: !20)
!1049 = !DILocalVariable(name: "kind", scope: !1043, file: !17, line: 519, type: !20)
!1050 = !DILocation(line: 0, scope: !1043)
!1051 = !DILocation(line: 517, column: 42, scope: !1043, atomGroup: 1, atomRank: 3)
!1052 = !DILocation(line: 517, column: 42, scope: !1043, atomGroup: 1, atomRank: 2)
!1053 = !DILocation(line: 521, column: 13, scope: !1054, atomGroup: 2, atomRank: 2)
!1054 = distinct !DILexicalBlock(scope: !1043, file: !17, line: 521, column: 9)
!1055 = !DILocation(line: 521, column: 13, scope: !1054, atomGroup: 2, atomRank: 1)
!1056 = !DILocation(line: 522, column: 16, scope: !1057, atomGroup: 3, atomRank: 2)
!1057 = distinct !DILexicalBlock(scope: !1054, file: !17, line: 521, column: 19)
!1058 = !DILocation(line: 524, column: 18, scope: !1059, atomGroup: 5, atomRank: 2)
!1059 = distinct !DILexicalBlock(scope: !1057, file: !17, line: 524, column: 13)
!1060 = !DILocation(line: 524, column: 18, scope: !1059, atomGroup: 5, atomRank: 1)
!1061 = !DILocation(line: 525, column: 20, scope: !1062, atomGroup: 6, atomRank: 2)
!1062 = distinct !DILexicalBlock(scope: !1059, file: !17, line: 524, column: 24)
!1063 = !DILocation(line: 526, column: 9, scope: !1062)
!1064 = !DILocation(line: 530, column: 1, scope: !1043, atomGroup: 9, atomRank: 1)
!1065 = !DISubprogram(name: "BtlObjAnim_MaskToNode", scope: !17, file: !17, line: 71, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1066 = distinct !DISubprogram(name: "BtlCharApi_GetChargedUnkC78", scope: !17, file: !17, line: 533, type: !741, scopeLine: 533, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1067, keyInstructions: true)
!1067 = !{!1068, !1069, !1070, !1071, !1072, !1073, !1077}
!1068 = !DILocalVariable(name: "objId", arg: 1, scope: !1066, file: !17, line: 533, type: !20)
!1069 = !DILocalVariable(name: "chr", scope: !1066, file: !17, line: 534, type: !242)
!1070 = !DILocalVariable(name: "value", scope: !1066, file: !17, line: 535, type: !6)
!1071 = !DILocalVariable(name: "n", scope: !1066, file: !17, line: 536, type: !20)
!1072 = !DILocalVariable(name: "i", scope: !1066, file: !17, line: 537, type: !20)
!1073 = !DILocalVariable(name: "__r2l6", scope: !1074, file: !17, line: 544, type: !20)
!1074 = distinct !DILexicalBlock(scope: !1075, file: !17, line: 544, column: 14)
!1075 = distinct !DILexicalBlock(scope: !1076, file: !17, line: 543, column: 45)
!1076 = distinct !DILexicalBlock(scope: !1066, file: !17, line: 543, column: 9)
!1077 = !DILocalVariable(name: "__r2l7", scope: !1074, file: !17, line: 544, type: !242)
!1078 = !DILocation(line: 0, scope: !1066)
!1079 = !DILocation(line: 534, column: 42, scope: !1066, atomGroup: 1, atomRank: 3)
!1080 = !DILocation(line: 534, column: 42, scope: !1066, atomGroup: 1, atomRank: 2)
!1081 = !DILocation(line: 539, column: 13, scope: !1082, atomGroup: 2, atomRank: 2)
!1082 = distinct !DILexicalBlock(scope: !1066, file: !17, line: 539, column: 9)
!1083 = !DILocation(line: 539, column: 13, scope: !1082, atomGroup: 2, atomRank: 1)
!1084 = !DILocation(line: 542, column: 13, scope: !1066, atomGroup: 4, atomRank: 2)
!1085 = !DILocation(line: 543, column: 9, scope: !1076)
!1086 = !DILocation(line: 543, column: 9, scope: !1076, atomGroup: 5, atomRank: 2)
!1087 = !DILocation(line: 543, column: 9, scope: !1076, atomGroup: 5, atomRank: 1)
!1088 = !DILocation(line: 544, column: 38, scope: !1074, atomGroup: 7, atomRank: 2)
!1089 = !DILocation(line: 0, scope: !1074)
!1090 = !DILocation(line: 544, column: 87, scope: !1074, atomGroup: 6, atomRank: 2)
!1091 = !DILocation(line: 545, column: 23, scope: !1092, atomGroup: 66, atomRank: 1)
!1092 = distinct !DILexicalBlock(scope: !1075, file: !17, line: 545, column: 9)
!1093 = !DILocation(line: 545, column: 9, scope: !1075, atomGroup: 67, atomRank: 1)
!1094 = !DILocation(line: 545, column: 9, scope: !1075)
!1095 = !DILocation(line: 546, column: 22, scope: !1096)
!1096 = distinct !DILexicalBlock(scope: !1092, file: !17, line: 545, column: 33)
!1097 = !DILocation(line: 546, column: 37, scope: !1096)
!1098 = !DILocation(line: 546, column: 19, scope: !1096, atomGroup: 12, atomRank: 2)
!1099 = !DILocation(line: 546, column: 19, scope: !1096, atomGroup: 92, atomRank: 2)
!1100 = !DILocation(line: 546, column: 19, scope: !1096, atomGroup: 96, atomRank: 2)
!1101 = !DILocation(line: 546, column: 19, scope: !1096, atomGroup: 100, atomRank: 2)
!1102 = !DILocation(line: 545, column: 29, scope: !1092, atomGroup: 101, atomRank: 2)
!1103 = !DILocation(line: 545, column: 9, scope: !1075, atomGroup: 103, atomRank: 1)
!1104 = distinct !{!1104, !1094, !1105}
!1105 = !DILocation(line: 547, column: 9, scope: !1075)
!1106 = !DILocation(line: 545, column: 9, scope: !1075, atomGroup: 11, atomRank: 1)
!1107 = !DILocation(line: 546, column: 19, scope: !1096, atomGroup: 88, atomRank: 2)
!1108 = !DILocation(line: 545, column: 29, scope: !1092, atomGroup: 89, atomRank: 2)
!1109 = !DILocation(line: 545, column: 9, scope: !1075, atomGroup: 91, atomRank: 1)
!1110 = distinct !{!1110, !1111}
!1111 = !{!"llvm.loop.unroll.disable"}
!1112 = !DILocation(line: 550, column: 1, scope: !1066, atomGroup: 16, atomRank: 1)
!1113 = !DISubprogram(name: "BtlAnim_GetFrame", scope: !17, file: !17, line: 38, type: !1114, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1114 = !DISubroutineType(types: !1115)
!1115 = !{!6, !108}
!1116 = !DISubprogram(name: "BtlCharApi_IsInRushSequence", scope: !17, file: !17, line: 62, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1117 = !DISubprogram(name: "BtlAnim_GetId", scope: !17, file: !17, line: 39, type: !368, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1118 = !DISubprogram(name: "BtlAct_GetMotionLevel", scope: !17, file: !17, line: 61, type: !236, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1119 = distinct !DISubprogram(name: "BtlCharApi_ObjGetUnkC78", scope: !17, file: !17, line: 553, type: !741, scopeLine: 553, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1120, keyInstructions: true)
!1120 = !{!1121, !1122}
!1121 = !DILocalVariable(name: "objId", arg: 1, scope: !1119, file: !17, line: 553, type: !20)
!1122 = !DILocalVariable(name: "obj", scope: !1119, file: !17, line: 554, type: !25)
!1123 = !DILocation(line: 0, scope: !1119)
!1124 = !DILocation(line: 554, column: 42, scope: !1119, atomGroup: 1, atomRank: 3)
!1125 = !DILocation(line: 554, column: 42, scope: !1119, atomGroup: 1, atomRank: 2)
!1126 = !DILocation(line: 556, column: 13, scope: !1127, atomGroup: 2, atomRank: 2)
!1127 = distinct !DILexicalBlock(scope: !1119, file: !17, line: 556, column: 9)
!1128 = !DILocation(line: 556, column: 13, scope: !1127, atomGroup: 2, atomRank: 1)
!1129 = !DILocation(line: 557, column: 21, scope: !1130)
!1130 = distinct !DILexicalBlock(scope: !1127, file: !17, line: 556, column: 19)
!1131 = !DILocation(line: 557, column: 21, scope: !1130, atomGroup: 3, atomRank: 2)
!1132 = !DILocation(line: 557, column: 9, scope: !1130, atomGroup: 3, atomRank: 1)
!1133 = !DILocation(line: 560, column: 1, scope: !1119, atomGroup: 5, atomRank: 1)
!1134 = distinct !DISubprogram(name: "BtlCharApi_ObjGetUnkC80", scope: !17, file: !17, line: 563, type: !741, scopeLine: 563, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1135, keyInstructions: true)
!1135 = !{!1136, !1137}
!1136 = !DILocalVariable(name: "objId", arg: 1, scope: !1134, file: !17, line: 563, type: !20)
!1137 = !DILocalVariable(name: "obj", scope: !1134, file: !17, line: 564, type: !25)
!1138 = !DILocation(line: 0, scope: !1134)
!1139 = !DILocation(line: 564, column: 42, scope: !1134, atomGroup: 1, atomRank: 3)
!1140 = !DILocation(line: 564, column: 42, scope: !1134, atomGroup: 1, atomRank: 2)
!1141 = !DILocation(line: 566, column: 13, scope: !1142, atomGroup: 2, atomRank: 2)
!1142 = distinct !DILexicalBlock(scope: !1134, file: !17, line: 566, column: 9)
!1143 = !DILocation(line: 566, column: 13, scope: !1142, atomGroup: 2, atomRank: 1)
!1144 = !DILocation(line: 567, column: 21, scope: !1145)
!1145 = distinct !DILexicalBlock(scope: !1142, file: !17, line: 566, column: 19)
!1146 = !DILocation(line: 567, column: 21, scope: !1145, atomGroup: 3, atomRank: 2)
!1147 = !DILocation(line: 567, column: 9, scope: !1145, atomGroup: 3, atomRank: 1)
!1148 = !DILocation(line: 570, column: 1, scope: !1134, atomGroup: 5, atomRank: 1)
!1149 = distinct !DISubprogram(name: "BtlCharApi_ObjQuery24D610", scope: !17, file: !17, line: 573, type: !1150, scopeLine: 573, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1152, keyInstructions: true)
!1150 = !DISubroutineType(types: !1151)
!1151 = !{!20, !20, !20, !20}
!1152 = !{!1153, !1154, !1155, !1156}
!1153 = !DILocalVariable(name: "objId", arg: 1, scope: !1149, file: !17, line: 573, type: !20)
!1154 = !DILocalVariable(name: "arg1", arg: 2, scope: !1149, file: !17, line: 573, type: !20)
!1155 = !DILocalVariable(name: "arg2", arg: 3, scope: !1149, file: !17, line: 573, type: !20)
!1156 = !DILocalVariable(name: "obj", scope: !1149, file: !17, line: 574, type: !25)
!1157 = !DILocation(line: 0, scope: !1149)
!1158 = !DILocation(line: 574, column: 42, scope: !1149, atomGroup: 1, atomRank: 3)
!1159 = !DILocation(line: 574, column: 42, scope: !1149, atomGroup: 1, atomRank: 2)
!1160 = !DILocation(line: 576, column: 13, scope: !1161, atomGroup: 2, atomRank: 2)
!1161 = distinct !DILexicalBlock(scope: !1149, file: !17, line: 576, column: 9)
!1162 = !DILocation(line: 576, column: 13, scope: !1161, atomGroup: 2, atomRank: 1)
!1163 = !DILocation(line: 577, column: 43, scope: !1164)
!1164 = distinct !DILexicalBlock(scope: !1161, file: !17, line: 576, column: 19)
!1165 = !DILocation(line: 577, column: 16, scope: !1164, atomGroup: 3, atomRank: 2)
!1166 = !DILocation(line: 577, column: 9, scope: !1164, atomGroup: 3, atomRank: 1)
!1167 = !DILocation(line: 580, column: 1, scope: !1149, atomGroup: 5, atomRank: 1)
!1168 = !DISubprogram(name: "BtlObjAnim_QueryEvent", scope: !17, file: !17, line: 72, type: !1169, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1169 = !DISubroutineType(types: !1170)
!1170 = !{!20, !79, !40, !20, !20}
!1171 = distinct !DISubprogram(name: "BtlCharApi_GetUnk974", scope: !17, file: !17, line: 583, type: !18, scopeLine: 583, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1172, keyInstructions: true)
!1172 = !{!1173, !1174}
!1173 = !DILocalVariable(name: "objId", arg: 1, scope: !1171, file: !17, line: 583, type: !20)
!1174 = !DILocalVariable(name: "chr", scope: !1171, file: !17, line: 584, type: !242)
!1175 = !DILocation(line: 0, scope: !1171)
!1176 = !DILocation(line: 584, column: 42, scope: !1171, atomGroup: 1, atomRank: 3)
!1177 = !DILocation(line: 584, column: 42, scope: !1171, atomGroup: 1, atomRank: 2)
!1178 = !DILocation(line: 586, column: 13, scope: !1179, atomGroup: 2, atomRank: 2)
!1179 = distinct !DILexicalBlock(scope: !1171, file: !17, line: 586, column: 9)
!1180 = !DILocation(line: 586, column: 13, scope: !1179, atomGroup: 2, atomRank: 1)
!1181 = !DILocation(line: 587, column: 16, scope: !1182, atomGroup: 3, atomRank: 2)
!1182 = distinct !DILexicalBlock(scope: !1179, file: !17, line: 586, column: 19)
!1183 = !DILocation(line: 587, column: 9, scope: !1182, atomGroup: 3, atomRank: 1)
!1184 = !DILocation(line: 590, column: 1, scope: !1171, atomGroup: 5, atomRank: 1)
!1185 = distinct !DISubprogram(name: "BtlCharApi_GetUnk974Data", scope: !17, file: !17, line: 593, type: !1186, scopeLine: 593, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1189, keyInstructions: true)
!1186 = !DISubroutineType(types: !1187)
!1187 = !{!1188, !20}
!1188 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!1189 = !{!1190, !1191}
!1190 = !DILocalVariable(name: "objId", arg: 1, scope: !1185, file: !17, line: 593, type: !20)
!1191 = !DILocalVariable(name: "chr", scope: !1185, file: !17, line: 594, type: !242)
!1192 = !DILocation(line: 0, scope: !1185)
!1193 = !DILocation(line: 594, column: 42, scope: !1185, atomGroup: 1, atomRank: 3)
!1194 = !DILocation(line: 594, column: 42, scope: !1185, atomGroup: 1, atomRank: 2)
!1195 = !DILocation(line: 596, column: 13, scope: !1196, atomGroup: 2, atomRank: 2)
!1196 = distinct !DILexicalBlock(scope: !1185, file: !17, line: 596, column: 9)
!1197 = !DILocation(line: 596, column: 13, scope: !1196, atomGroup: 2, atomRank: 1)
!1198 = !DILocation(line: 597, column: 33, scope: !1199)
!1199 = distinct !DILexicalBlock(scope: !1196, file: !17, line: 596, column: 19)
!1200 = !DILocation(line: 597, column: 16, scope: !1199, atomGroup: 3, atomRank: 2)
!1201 = !DILocation(line: 597, column: 9, scope: !1199, atomGroup: 3, atomRank: 1)
!1202 = !DILocation(line: 600, column: 1, scope: !1185, atomGroup: 5, atomRank: 1)
!1203 = !DISubprogram(name: "BtlAnim_GetFlags", scope: !17, file: !17, line: 40, type: !1186, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1204 = distinct !DISubprogram(name: "BtlCharApi_TestFlag2B", scope: !17, file: !17, line: 603, type: !18, scopeLine: 603, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1205, keyInstructions: true)
!1205 = !{!1206, !1207}
!1206 = !DILocalVariable(name: "objId", arg: 1, scope: !1204, file: !17, line: 603, type: !20)
!1207 = !DILocalVariable(name: "chr", scope: !1204, file: !17, line: 604, type: !242)
!1208 = !DILocation(line: 0, scope: !1204)
!1209 = !DILocation(line: 604, column: 42, scope: !1204, atomGroup: 1, atomRank: 3)
!1210 = !DILocation(line: 604, column: 42, scope: !1204, atomGroup: 1, atomRank: 2)
!1211 = !DILocation(line: 606, column: 13, scope: !1212, atomGroup: 2, atomRank: 2)
!1212 = distinct !DILexicalBlock(scope: !1204, file: !17, line: 606, column: 9)
!1213 = !DILocation(line: 606, column: 13, scope: !1212, atomGroup: 2, atomRank: 1)
!1214 = !DILocation(line: 607, column: 16, scope: !1215, atomGroup: 3, atomRank: 2)
!1215 = distinct !DILexicalBlock(scope: !1212, file: !17, line: 606, column: 19)
!1216 = !DILocation(line: 607, column: 9, scope: !1215, atomGroup: 3, atomRank: 1)
!1217 = !DILocation(line: 610, column: 1, scope: !1204, atomGroup: 5, atomRank: 1)
!1218 = distinct !DISubprogram(name: "BtlCharApi_GetCamPose", scope: !17, file: !17, line: 613, type: !1219, scopeLine: 613, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1221, keyInstructions: true)
!1219 = !DISubroutineType(types: !1220)
!1220 = !{!20, !20, !550, !550}
!1221 = !{!1222, !1223, !1224, !1225}
!1222 = !DILocalVariable(name: "objId", arg: 1, scope: !1218, file: !17, line: 613, type: !20)
!1223 = !DILocalVariable(name: "pos", arg: 2, scope: !1218, file: !17, line: 613, type: !550)
!1224 = !DILocalVariable(name: "rot", arg: 3, scope: !1218, file: !17, line: 613, type: !550)
!1225 = !DILocalVariable(name: "chr", scope: !1218, file: !17, line: 614, type: !242)
!1226 = !DILocation(line: 0, scope: !1218)
!1227 = !DILocation(line: 614, column: 42, scope: !1218, atomGroup: 1, atomRank: 3)
!1228 = !DILocation(line: 614, column: 42, scope: !1218, atomGroup: 1, atomRank: 2)
!1229 = !DILocation(line: 616, column: 13, scope: !1230, atomGroup: 2, atomRank: 2)
!1230 = distinct !DILexicalBlock(scope: !1218, file: !17, line: 616, column: 9)
!1231 = !DILocation(line: 616, column: 13, scope: !1230, atomGroup: 2, atomRank: 1)
!1232 = !DILocation(line: 617, column: 30, scope: !1233)
!1233 = distinct !DILexicalBlock(scope: !1230, file: !17, line: 616, column: 19)
!1234 = !DILocation(line: 617, column: 24, scope: !1233)
!1235 = !DILocation(line: 617, column: 9, scope: !1233)
!1236 = !DILocation(line: 618, column: 30, scope: !1233)
!1237 = !DILocation(line: 618, column: 24, scope: !1233)
!1238 = !DILocation(line: 618, column: 9, scope: !1233)
!1239 = !DILocation(line: 619, column: 21, scope: !1233)
!1240 = !DILocation(line: 619, column: 21, scope: !1233, atomGroup: 3, atomRank: 2)
!1241 = !DILocation(line: 619, column: 9, scope: !1233, atomGroup: 3, atomRank: 1)
!1242 = !DILocation(line: 621, column: 5, scope: !1218)
!1243 = !DILocation(line: 622, column: 5, scope: !1218)
!1244 = !DILocation(line: 623, column: 5, scope: !1218, atomGroup: 4, atomRank: 1)
!1245 = !DILocation(line: 624, column: 1, scope: !1218, atomGroup: 5, atomRank: 1)
!1246 = !DISubprogram(name: "Vec4_Copy", scope: !17, file: !17, line: 31, type: !1247, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1247 = !DISubroutineType(types: !1248)
!1248 = !{null, !550, !550}
!1249 = !DISubprogram(name: "Vec4_SetZeroW1", scope: !17, file: !17, line: 34, type: !1250, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1250 = !DISubroutineType(types: !1251)
!1251 = !{null, !550}
!1252 = !DISubprogram(name: "Vec4_SetZero", scope: !17, file: !17, line: 35, type: !1250, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1253 = distinct !DISubprogram(name: "BtlCharApi_GetCamUnk4A0", scope: !17, file: !17, line: 627, type: !741, scopeLine: 627, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1254, keyInstructions: true)
!1254 = !{!1255, !1256}
!1255 = !DILocalVariable(name: "objId", arg: 1, scope: !1253, file: !17, line: 627, type: !20)
!1256 = !DILocalVariable(name: "chr", scope: !1253, file: !17, line: 628, type: !242)
!1257 = !DILocation(line: 0, scope: !1253)
!1258 = !DILocation(line: 628, column: 42, scope: !1253, atomGroup: 1, atomRank: 3)
!1259 = !DILocation(line: 628, column: 42, scope: !1253, atomGroup: 1, atomRank: 2)
!1260 = !DILocation(line: 630, column: 13, scope: !1261, atomGroup: 2, atomRank: 2)
!1261 = distinct !DILexicalBlock(scope: !1253, file: !17, line: 630, column: 9)
!1262 = !DILocation(line: 630, column: 13, scope: !1261, atomGroup: 2, atomRank: 1)
!1263 = !DILocation(line: 631, column: 21, scope: !1264)
!1264 = distinct !DILexicalBlock(scope: !1261, file: !17, line: 630, column: 19)
!1265 = !DILocation(line: 631, column: 21, scope: !1264, atomGroup: 3, atomRank: 2)
!1266 = !DILocation(line: 631, column: 9, scope: !1264, atomGroup: 3, atomRank: 1)
!1267 = !DILocation(line: 634, column: 1, scope: !1253, atomGroup: 5, atomRank: 1)
!1268 = distinct !DISubprogram(name: "Port_AboutPlayer", scope: !17, file: !17, line: 662, type: !18, scopeLine: 662, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1269, keyInstructions: true)
!1269 = !{!1270}
!1270 = !DILocalVariable(name: "i", arg: 1, scope: !1268, file: !17, line: 662, type: !20)
!1271 = !DILocation(line: 0, scope: !1268)
!1272 = !DILocation(line: 663, column: 9, scope: !1273)
!1273 = distinct !DILexicalBlock(scope: !1268, file: !17, line: 663, column: 9)
!1274 = !DILocation(line: 663, column: 28, scope: !1273, atomGroup: 1, atomRank: 2)
!1275 = !DILocation(line: 663, column: 32, scope: !1273, atomGroup: 1, atomRank: 1)
!1276 = !DILocation(line: 663, column: 50, scope: !1273)
!1277 = !DILocation(line: 663, column: 42, scope: !1273, atomGroup: 2, atomRank: 2)
!1278 = !DILocation(line: 663, column: 32, scope: !1273, atomGroup: 2, atomRank: 1)
!1279 = !DILocalVariable(name: "i", arg: 1, scope: !1280, file: !17, line: 646, type: !20)
!1280 = distinct !DISubprogram(name: "Port_IsWatched", scope: !17, file: !17, line: 646, type: !18, scopeLine: 646, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1281, keyInstructions: true)
!1281 = !{!1279}
!1282 = !DILocation(line: 0, scope: !1280, inlinedAt: !1283)
!1283 = distinct !DILocation(line: 666, column: 12, scope: !1268)
!1284 = !DILocation(line: 648, column: 9, scope: !1285, inlinedAt: !1283)
!1285 = distinct !DILexicalBlock(scope: !1280, file: !17, line: 648, column: 9)
!1286 = !DILocation(line: 648, column: 9, scope: !1285, inlinedAt: !1283, atomGroup: 1, atomRank: 2)
!1287 = !DILocation(line: 648, column: 9, scope: !1285, inlinedAt: !1283, atomGroup: 1, atomRank: 1)
!1288 = !DILocation(line: 651, column: 16, scope: !1289, inlinedAt: !1283, atomGroup: 3, atomRank: 1)
!1289 = distinct !DILexicalBlock(scope: !1280, file: !17, line: 651, column: 9)
!1290 = !DILocation(line: 651, column: 11, scope: !1289, inlinedAt: !1283, atomGroup: 3, atomRank: 2)
!1291 = !DILocation(line: 652, column: 17, scope: !1292, inlinedAt: !1283)
!1292 = distinct !DILexicalBlock(scope: !1289, file: !17, line: 651, column: 27)
!1293 = !DILocation(line: 652, column: 17, scope: !1292, inlinedAt: !1283, atomGroup: 6, atomRank: 2)
!1294 = !DILocation(line: 652, column: 37, scope: !1292, inlinedAt: !1283, atomGroup: 6, atomRank: 1)
!1295 = !DILocation(line: 652, column: 51, scope: !1292, inlinedAt: !1283)
!1296 = !DILocation(line: 652, column: 48, scope: !1292, inlinedAt: !1283)
!1297 = !DILocation(line: 666, column: 30, scope: !1268, atomGroup: 70, atomRank: 1)
!1298 = !DILocation(line: 656, column: 16, scope: !1299, inlinedAt: !1283, atomGroup: 8, atomRank: 2)
!1299 = distinct !DILexicalBlock(scope: !1280, file: !17, line: 654, column: 5)
!1300 = !DILocation(line: 666, column: 12, scope: !1268, atomGroup: 5, atomRank: 2)
!1301 = !DILocation(line: 666, column: 30, scope: !1268, atomGroup: 69, atomRank: 1)
!1302 = !DILocation(line: 666, column: 30, scope: !1268, atomGroup: 5, atomRank: 1)
!1303 = !DILocation(line: 666, column: 48, scope: !1268)
!1304 = !DILocation(line: 0, scope: !1280, inlinedAt: !1305)
!1305 = distinct !DILocation(line: 666, column: 33, scope: !1268)
!1306 = !DILocation(line: 648, column: 9, scope: !1285, inlinedAt: !1305)
!1307 = !DILocation(line: 648, column: 9, scope: !1285, inlinedAt: !1305, atomGroup: 1, atomRank: 2)
!1308 = !DILocation(line: 648, column: 9, scope: !1285, inlinedAt: !1305, atomGroup: 1, atomRank: 1)
!1309 = !DILocation(line: 651, column: 16, scope: !1289, inlinedAt: !1305, atomGroup: 3, atomRank: 1)
!1310 = !DILocation(line: 651, column: 11, scope: !1289, inlinedAt: !1305, atomGroup: 3, atomRank: 2)
!1311 = !DILocation(line: 652, column: 17, scope: !1292, inlinedAt: !1305)
!1312 = !DILocation(line: 652, column: 17, scope: !1292, inlinedAt: !1305, atomGroup: 6, atomRank: 2)
!1313 = !DILocation(line: 652, column: 37, scope: !1292, inlinedAt: !1305, atomGroup: 6, atomRank: 1)
!1314 = !DILocation(line: 652, column: 51, scope: !1292, inlinedAt: !1305)
!1315 = !DILocation(line: 652, column: 48, scope: !1292, inlinedAt: !1305)
!1316 = !DILocation(line: 656, column: 16, scope: !1299, inlinedAt: !1305, atomGroup: 8, atomRank: 2)
!1317 = !DILocation(line: 666, column: 30, scope: !1268)
!1318 = !DILocation(line: 656, column: 9, scope: !1299, inlinedAt: !1305, atomGroup: 8, atomRank: 1)
!1319 = !DILocation(line: 666, column: 30, scope: !1268, atomGroup: 4, atomRank: 2)
!1320 = !DILocation(line: 667, column: 1, scope: !1268, atomGroup: 6, atomRank: 1)
!1321 = distinct !DISubprogram(name: "Port_WatchedStopped", scope: !17, file: !17, line: 690, type: !99, scopeLine: 690, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1322, keyInstructions: true)
!1322 = !{!1323, !1324, !1325}
!1323 = !DILocalVariable(name: "s", scope: !1321, file: !17, line: 693, type: !20)
!1324 = !DILocalVariable(name: "quad", scope: !1321, file: !17, line: 698, type: !20)
!1325 = !DILocalVariable(name: "i", scope: !1326, file: !17, line: 702, type: !20)
!1326 = distinct !DILexicalBlock(scope: !1327, file: !17, line: 701, column: 67)
!1327 = distinct !DILexicalBlock(scope: !1321, file: !17, line: 701, column: 5)
!1328 = !DILocation(line: 698, column: 16, scope: !1321, atomGroup: 1, atomRank: 2)
!1329 = !DILocation(line: 0, scope: !1321)
!1330 = !DILocation(line: 701, column: 22, scope: !1327, atomGroup: 74, atomRank: 1)
!1331 = !DILocation(line: 701, column: 30, scope: !1327)
!1332 = !DILocation(line: 702, column: 39, scope: !1326)
!1333 = !DILocation(line: 702, column: 24, scope: !1326)
!1334 = !DILocation(line: 702, column: 17, scope: !1326)
!1335 = !DILocation(line: 702, column: 65, scope: !1326)
!1336 = !DILocation(line: 702, column: 17, scope: !1326, atomGroup: 79, atomRank: 2)
!1337 = !DILocation(line: 0, scope: !1326)
!1338 = !DILocation(line: 703, column: 27, scope: !1339)
!1339 = distinct !DILexicalBlock(scope: !1326, file: !17, line: 703, column: 13)
!1340 = !DILocation(line: 703, column: 20, scope: !1339, atomGroup: 80, atomRank: 2)
!1341 = !DILocation(line: 703, column: 46, scope: !1339, atomGroup: 80, atomRank: 1)
!1342 = !DILocation(line: 704, column: 31, scope: !1339)
!1343 = !DILocation(line: 704, column: 14, scope: !1339)
!1344 = !DILocation(line: 704, column: 14, scope: !1339, atomGroup: 81, atomRank: 2)
!1345 = !DILocation(line: 704, column: 47, scope: !1339, atomGroup: 81, atomRank: 1)
!1346 = !DILocation(line: 704, column: 78, scope: !1339)
!1347 = !DILocation(line: 704, column: 94, scope: !1339)
!1348 = !DILocation(line: 704, column: 50, scope: !1339)
!1349 = !DILocation(line: 704, column: 50, scope: !1339, atomGroup: 82, atomRank: 2)
!1350 = !DILocation(line: 703, column: 46, scope: !1339, atomGroup: 82, atomRank: 1)
!1351 = !DILocation(line: 701, column: 22, scope: !1327, atomGroup: 104, atomRank: 1)
!1352 = !DILocation(line: 701, column: 5, scope: !1321)
!1353 = !DILocation(line: 701, column: 19, scope: !1327, atomGroup: 71, atomRank: 1)
!1354 = !DILocation(line: 701, column: 5, scope: !1321, atomGroup: 72, atomRank: 1)
!1355 = !DILocation(line: 703, column: 20, scope: !1339, atomGroup: 8, atomRank: 2)
!1356 = !DILocation(line: 703, column: 46, scope: !1339, atomGroup: 8, atomRank: 1)
!1357 = !DILocation(line: 704, column: 14, scope: !1339, atomGroup: 9, atomRank: 2)
!1358 = !DILocation(line: 704, column: 47, scope: !1339, atomGroup: 9, atomRank: 1)
!1359 = !DILocation(line: 704, column: 50, scope: !1339, atomGroup: 10, atomRank: 2)
!1360 = !DILocation(line: 703, column: 46, scope: !1339, atomGroup: 10, atomRank: 1)
!1361 = !DILocation(line: 701, column: 63, scope: !1327, atomGroup: 12, atomRank: 2)
!1362 = !DILocation(line: 701, column: 22, scope: !1327, atomGroup: 3, atomRank: 1)
!1363 = distinct !{!1363, !1352, !1364, !1365}
!1364 = !DILocation(line: 707, column: 5, scope: !1321)
!1365 = !{!"llvm.loop.peeled.count", i32 2}
!1366 = !DILocation(line: 709, column: 1, scope: !1321, atomGroup: 15, atomRank: 1)
!1367 = !DISubprogram(name: "Port_QuadMode", scope: !17, file: !17, line: 695, type: !99, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1368 = !DISubprogram(name: "Port_QuadThree", scope: !17, file: !17, line: 700, type: !99, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1369 = !DISubprogram(name: "Port_Spectated", scope: !17, file: !17, line: 697, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1370 = !DISubprogram(name: "Port_QuarterFighter", scope: !17, file: !17, line: 696, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1371 = !DISubprogram(name: "Port_HudFighter", scope: !17, file: !17, line: 691, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1372 = !DISubprogram(name: "BtlChar_IsFrozen", scope: !17, file: !17, line: 692, type: !368, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1373 = distinct !DISubprogram(name: "Port_CutShownObj", scope: !17, file: !17, line: 713, type: !18, scopeLine: 713, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1374, keyInstructions: true)
!1374 = !{!1375, !1376}
!1375 = !DILocalVariable(name: "objId", arg: 1, scope: !1373, file: !17, line: 713, type: !20)
!1376 = !DILocalVariable(name: "chr", scope: !1373, file: !17, line: 714, type: !242)
!1377 = !DILocation(line: 0, scope: !1373)
!1378 = !DILocation(line: 716, column: 9, scope: !1379)
!1379 = distinct !DILexicalBlock(scope: !1373, file: !17, line: 716, column: 9)
!1380 = !DILocation(line: 716, column: 28, scope: !1379, atomGroup: 1, atomRank: 2)
!1381 = !DILocation(line: 716, column: 32, scope: !1379, atomGroup: 1, atomRank: 1)
!1382 = !DILocation(line: 723, column: 13, scope: !1383)
!1383 = distinct !DILexicalBlock(scope: !1384, file: !17, line: 723, column: 13)
!1384 = distinct !DILexicalBlock(scope: !1373, file: !17, line: 719, column: 5)
!1385 = !DILocation(line: 723, column: 13, scope: !1383, atomGroup: 4, atomRank: 2)
!1386 = !DILocation(line: 723, column: 13, scope: !1383, atomGroup: 4, atomRank: 1)
!1387 = !DILocation(line: 727, column: 11, scope: !1373, atomGroup: 6, atomRank: 3)
!1388 = !DILocation(line: 727, column: 11, scope: !1373, atomGroup: 6, atomRank: 2)
!1389 = !DILocation(line: 728, column: 16, scope: !1373, atomGroup: 8, atomRank: 2)
!1390 = !DILocation(line: 728, column: 21, scope: !1373, atomGroup: 8, atomRank: 1)
!1391 = !DILocation(line: 728, column: 43, scope: !1373)
!1392 = !DILocation(line: 728, column: 24, scope: !1373)
!1393 = !DILocation(line: 728, column: 21, scope: !1373)
!1394 = !DILocation(line: 729, column: 1, scope: !1373, atomGroup: 9, atomRank: 1)
!1395 = distinct !DISubprogram(name: "Port_CutShown", scope: !17, file: !17, line: 668, type: !18, scopeLine: 668, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1396, keyInstructions: true)
!1396 = !{!1397, !1398, !1399, !1401}
!1397 = !DILocalVariable(name: "i", arg: 1, scope: !1395, file: !17, line: 668, type: !20)
!1398 = !DILocalVariable(name: "shown", scope: !1395, file: !17, line: 669, type: !20)
!1399 = !DILocalVariable(name: "actor", scope: !1400, file: !17, line: 671, type: !21)
!1400 = distinct !DILexicalBlock(scope: !1395, file: !17, line: 671, column: 5)
!1401 = !DILocalVariable(name: "owner", scope: !1402, file: !17, line: 677, type: !20)
!1402 = distinct !DILexicalBlock(scope: !1395, file: !17, line: 677, column: 5)
!1403 = !DILocation(line: 0, scope: !1395)
!1404 = !DILocation(line: 670, column: 47, scope: !1405)
!1405 = distinct !DILexicalBlock(scope: !1406, file: !17, line: 670, column: 47)
!1406 = distinct !DILexicalBlock(scope: !1395, file: !17, line: 670, column: 5)
!1407 = !DILocation(line: 670, column: 47, scope: !1405, atomGroup: 1, atomRank: 2)
!1408 = !DILocation(line: 670, column: 47, scope: !1405, atomGroup: 1, atomRank: 1)
!1409 = !DILocation(line: 671, column: 55, scope: !1400, atomGroup: 3, atomRank: 2)
!1410 = !DILocation(line: 0, scope: !1400)
!1411 = !DILocation(line: 672, column: 14, scope: !1412, atomGroup: 4, atomRank: 2)
!1412 = distinct !DILexicalBlock(scope: !1400, file: !17, line: 672, column: 9)
!1413 = !DILocation(line: 672, column: 17, scope: !1412, atomGroup: 4, atomRank: 1)
!1414 = !DILocation(line: 672, column: 21, scope: !1412, atomGroup: 5, atomRank: 2)
!1415 = !DILocation(line: 672, column: 28, scope: !1412, atomGroup: 5, atomRank: 1)
!1416 = !DILocation(line: 672, column: 33, scope: !1412)
!1417 = !DILocation(line: 672, column: 31, scope: !1412, atomGroup: 6, atomRank: 2)
!1418 = !DILocation(line: 672, column: 17, scope: !1412, atomGroup: 6, atomRank: 1)
!1419 = !DILocation(line: 674, column: 9, scope: !1420)
!1420 = distinct !DILexicalBlock(scope: !1395, file: !17, line: 674, column: 9)
!1421 = !DILocation(line: 674, column: 28, scope: !1420, atomGroup: 8, atomRank: 2)
!1422 = !DILocation(line: 674, column: 32, scope: !1420, atomGroup: 8, atomRank: 1)
!1423 = !DILocation(line: 674, column: 50, scope: !1420)
!1424 = !DILocation(line: 674, column: 42, scope: !1420, atomGroup: 9, atomRank: 2)
!1425 = !DILocation(line: 674, column: 32, scope: !1420, atomGroup: 9, atomRank: 1)
!1426 = !DILocation(line: 677, column: 60, scope: !1402, atomGroup: 11, atomRank: 2)
!1427 = !DILocation(line: 0, scope: !1402)
!1428 = !DILocation(line: 678, column: 14, scope: !1429, atomGroup: 12, atomRank: 2)
!1429 = distinct !DILexicalBlock(scope: !1402, file: !17, line: 678, column: 9)
!1430 = !DILocation(line: 678, column: 14, scope: !1429, atomGroup: 12, atomRank: 1)
!1431 = !DILocation(line: 679, column: 13, scope: !1395, atomGroup: 14, atomRank: 2)
!1432 = !DILocation(line: 680, column: 20, scope: !1395)
!1433 = !DILocation(line: 680, column: 5, scope: !1395)
!1434 = !DILocation(line: 681, column: 5, scope: !1395, atomGroup: 15, atomRank: 1)
!1435 = !DILocation(line: 682, column: 1, scope: !1395, atomGroup: 16, atomRank: 1)
!1436 = distinct !DISubprogram(name: "BtlCharApi_HasCamPriority", scope: !17, file: !17, line: 733, type: !18, scopeLine: 733, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1437, keyInstructions: true)
!1437 = !{!1438, !1439}
!1438 = !DILocalVariable(name: "objId", arg: 1, scope: !1436, file: !17, line: 733, type: !20)
!1439 = !DILocalVariable(name: "chr", scope: !1436, file: !17, line: 734, type: !242)
!1440 = !DILocation(line: 0, scope: !1436)
!1441 = !DILocation(line: 734, column: 42, scope: !1436, atomGroup: 1, atomRank: 3)
!1442 = !DILocation(line: 734, column: 42, scope: !1436, atomGroup: 1, atomRank: 2)
!1443 = !DILocation(line: 736, column: 13, scope: !1444, atomGroup: 2, atomRank: 2)
!1444 = distinct !DILexicalBlock(scope: !1436, file: !17, line: 736, column: 9)
!1445 = !DILocation(line: 736, column: 13, scope: !1444, atomGroup: 2, atomRank: 1)
!1446 = !DILocation(line: 738, column: 16, scope: !1447)
!1447 = distinct !DILexicalBlock(scope: !1444, file: !17, line: 736, column: 19)
!1448 = !DILocation(line: 738, column: 44, scope: !1447, atomGroup: 4, atomRank: 2)
!1449 = !DILocation(line: 738, column: 49, scope: !1447, atomGroup: 4, atomRank: 1)
!1450 = !DILocation(line: 738, column: 71, scope: !1447)
!1451 = !DILocation(line: 738, column: 52, scope: !1447)
!1452 = !DILocation(line: 744, column: 1, scope: !1436, atomGroup: 6, atomRank: 1)
!1453 = distinct !DISubprogram(name: "BtlCharApi_ShakeCamsNear", scope: !17, file: !17, line: 747, type: !920, scopeLine: 747, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1454, keyInstructions: true)
!1454 = !{!1455, !1456, !1457, !1458, !1459, !1460, !1461, !1462, !1463}
!1455 = !DILocalVariable(name: "pos", arg: 1, scope: !1453, file: !17, line: 747, type: !550)
!1456 = !DILocalVariable(name: "near", arg: 2, scope: !1453, file: !17, line: 747, type: !6)
!1457 = !DILocalVariable(name: "far", arg: 3, scope: !1453, file: !17, line: 747, type: !6)
!1458 = !DILocalVariable(name: "arg3", arg: 4, scope: !1453, file: !17, line: 747, type: !6)
!1459 = !DILocalVariable(name: "arg4", arg: 5, scope: !1453, file: !17, line: 747, type: !6)
!1460 = !DILocalVariable(name: "i", scope: !1453, file: !17, line: 748, type: !20)
!1461 = !DILocalVariable(name: "chr", scope: !1453, file: !17, line: 749, type: !242)
!1462 = !DILocalVariable(name: "dist", scope: !1453, file: !17, line: 750, type: !6)
!1463 = !DILocalVariable(name: "rate", scope: !1453, file: !17, line: 751, type: !6)
!1464 = !DILocation(line: 0, scope: !1453)
!1465 = !DILocation(line: 753, column: 9, scope: !1466)
!1466 = distinct !DILexicalBlock(scope: !1453, file: !17, line: 753, column: 9)
!1467 = !DILocation(line: 753, column: 19, scope: !1466, atomGroup: 1, atomRank: 2)
!1468 = !DILocation(line: 753, column: 19, scope: !1466, atomGroup: 1, atomRank: 1)
!1469 = !DILocation(line: 756, column: 21, scope: !1470)
!1470 = distinct !DILexicalBlock(scope: !1453, file: !17, line: 756, column: 5)
!1471 = !DILocation(line: 756, column: 19, scope: !1470, atomGroup: 84, atomRank: 1)
!1472 = !DILocation(line: 756, column: 5, scope: !1453, atomGroup: 85, atomRank: 1)
!1473 = !DILocation(line: 757, column: 15, scope: !1474, atomGroup: 6, atomRank: 3)
!1474 = distinct !DILexicalBlock(scope: !1470, file: !17, line: 756, column: 46)
!1475 = !DILocation(line: 758, column: 13, scope: !1476)
!1476 = distinct !DILexicalBlock(scope: !1474, file: !17, line: 758, column: 13)
!1477 = !DILocation(line: 758, column: 13, scope: !1476, atomGroup: 7, atomRank: 2)
!1478 = !DILocation(line: 758, column: 13, scope: !1476, atomGroup: 7, atomRank: 1)
!1479 = !DILocation(line: 757, column: 15, scope: !1474, atomGroup: 6, atomRank: 2)
!1480 = !DILocation(line: 761, column: 32, scope: !1474)
!1481 = !DILocation(line: 761, column: 26, scope: !1474)
!1482 = !DILocation(line: 761, column: 16, scope: !1474, atomGroup: 9, atomRank: 2)
!1483 = !DILocation(line: 762, column: 18, scope: !1484, atomGroup: 10, atomRank: 2)
!1484 = distinct !DILexicalBlock(scope: !1474, file: !17, line: 762, column: 13)
!1485 = !DILocation(line: 762, column: 18, scope: !1484, atomGroup: 10, atomRank: 1)
!1486 = !DILocation(line: 763, column: 57, scope: !1487)
!1487 = distinct !DILexicalBlock(scope: !1484, file: !17, line: 762, column: 25)
!1488 = !DILocation(line: 763, column: 65, scope: !1487)
!1489 = !DILocation(line: 763, column: 49, scope: !1487)
!1490 = !DILocation(line: 763, column: 20, scope: !1487, atomGroup: 11, atomRank: 2)
!1491 = !DILocation(line: 764, column: 39, scope: !1487)
!1492 = !DILocation(line: 764, column: 52, scope: !1487)
!1493 = !DILocation(line: 764, column: 13, scope: !1487)
!1494 = !DILocation(line: 765, column: 9, scope: !1487)
!1495 = !DILocation(line: 756, column: 42, scope: !1470, atomGroup: 12, atomRank: 2)
!1496 = !DILocation(line: 756, column: 19, scope: !1470, atomGroup: 4, atomRank: 1)
!1497 = !DILocation(line: 756, column: 5, scope: !1453, atomGroup: 5, atomRank: 1)
!1498 = distinct !{!1498, !1499, !1500}
!1499 = !DILocation(line: 756, column: 5, scope: !1453)
!1500 = !DILocation(line: 766, column: 5, scope: !1453)
!1501 = !DILocation(line: 767, column: 1, scope: !1453, atomGroup: 14, atomRank: 1)
!1502 = !DISubprogram(name: "Vec3_Dist", scope: !17, file: !17, line: 36, type: !1503, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1503 = !DISubroutineType(types: !1504)
!1504 = !{!6, !550, !550}
!1505 = !DISubprogram(name: "ChrCam_AddShake", scope: !17, file: !17, line: 42, type: !990, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1506 = distinct !DISubprogram(name: "BtlCharApi_IsCamShown", scope: !17, file: !17, line: 770, type: !18, scopeLine: 770, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1507, keyInstructions: true)
!1507 = !{!1508, !1509, !1510, !1511}
!1508 = !DILocalVariable(name: "objId", arg: 1, scope: !1506, file: !17, line: 770, type: !20)
!1509 = !DILocalVariable(name: "chr", scope: !1506, file: !17, line: 771, type: !242)
!1510 = !DILocalVariable(name: "mine", scope: !1506, file: !17, line: 772, type: !20)
!1511 = !DILocalVariable(name: "other", scope: !1506, file: !17, line: 773, type: !20)
!1512 = !DILocation(line: 0, scope: !1506)
!1513 = !DILocation(line: 771, column: 42, scope: !1506, atomGroup: 1, atomRank: 3)
!1514 = !DILocation(line: 771, column: 42, scope: !1506, atomGroup: 1, atomRank: 2)
!1515 = !DILocation(line: 775, column: 13, scope: !1516, atomGroup: 2, atomRank: 2)
!1516 = distinct !DILexicalBlock(scope: !1506, file: !17, line: 775, column: 9)
!1517 = !DILocation(line: 775, column: 13, scope: !1516, atomGroup: 2, atomRank: 1)
!1518 = !DILocation(line: 778, column: 9, scope: !1519)
!1519 = distinct !DILexicalBlock(scope: !1506, file: !17, line: 778, column: 9)
!1520 = !DILocation(line: 778, column: 9, scope: !1519, atomGroup: 4, atomRank: 2)
!1521 = !DILocation(line: 778, column: 9, scope: !1519, atomGroup: 4, atomRank: 1)
!1522 = !DILocation(line: 781, column: 9, scope: !1523)
!1523 = distinct !DILexicalBlock(scope: !1506, file: !17, line: 781, column: 9)
!1524 = !DILocation(line: 781, column: 9, scope: !1523, atomGroup: 6, atomRank: 2)
!1525 = !DILocation(line: 781, column: 9, scope: !1523, atomGroup: 6, atomRank: 1)
!1526 = !DILocation(line: 784, column: 9, scope: !1527)
!1527 = distinct !DILexicalBlock(scope: !1506, file: !17, line: 784, column: 9)
!1528 = !DILocation(line: 784, column: 9, scope: !1527, atomGroup: 8, atomRank: 2)
!1529 = !DILocation(line: 784, column: 9, scope: !1527, atomGroup: 8, atomRank: 1)
!1530 = !DILocation(line: 0, scope: !1436, inlinedAt: !1531)
!1531 = distinct !DILocation(line: 787, column: 12, scope: !1506)
!1532 = !DILocation(line: 734, column: 42, scope: !1436, inlinedAt: !1531, atomGroup: 1, atomRank: 3)
!1533 = !DILocation(line: 734, column: 42, scope: !1436, inlinedAt: !1531, atomGroup: 1, atomRank: 2)
!1534 = !DILocation(line: 736, column: 13, scope: !1444, inlinedAt: !1531, atomGroup: 2, atomRank: 2)
!1535 = !DILocation(line: 736, column: 13, scope: !1444, inlinedAt: !1531, atomGroup: 2, atomRank: 1)
!1536 = !DILocation(line: 738, column: 16, scope: !1447, inlinedAt: !1531)
!1537 = !DILocation(line: 738, column: 44, scope: !1447, inlinedAt: !1531, atomGroup: 4, atomRank: 2)
!1538 = !DILocation(line: 738, column: 49, scope: !1447, inlinedAt: !1531, atomGroup: 4, atomRank: 1)
!1539 = !DILocation(line: 738, column: 71, scope: !1447, inlinedAt: !1531)
!1540 = !DILocation(line: 738, column: 52, scope: !1447, inlinedAt: !1531)
!1541 = !DILocation(line: 788, column: 39, scope: !1506)
!1542 = !DILocation(line: 0, scope: !1436, inlinedAt: !1543)
!1543 = distinct !DILocation(line: 788, column: 13, scope: !1506)
!1544 = !DILocation(line: 734, column: 42, scope: !1436, inlinedAt: !1543, atomGroup: 1, atomRank: 3)
!1545 = !DILocation(line: 734, column: 42, scope: !1436, inlinedAt: !1543, atomGroup: 1, atomRank: 2)
!1546 = !DILocation(line: 736, column: 13, scope: !1444, inlinedAt: !1543, atomGroup: 2, atomRank: 2)
!1547 = !DILocation(line: 736, column: 13, scope: !1444, inlinedAt: !1543, atomGroup: 2, atomRank: 1)
!1548 = !DILocation(line: 738, column: 16, scope: !1447, inlinedAt: !1543)
!1549 = !DILocation(line: 738, column: 44, scope: !1447, inlinedAt: !1543, atomGroup: 4, atomRank: 2)
!1550 = !DILocation(line: 738, column: 49, scope: !1447, inlinedAt: !1543, atomGroup: 4, atomRank: 1)
!1551 = !DILocation(line: 738, column: 71, scope: !1447, inlinedAt: !1543)
!1552 = !DILocation(line: 738, column: 52, scope: !1447, inlinedAt: !1543)
!1553 = !DILocation(line: 789, column: 15, scope: !1554, atomGroup: 12, atomRank: 2)
!1554 = distinct !DILexicalBlock(scope: !1506, file: !17, line: 789, column: 9)
!1555 = !DILocation(line: 789, column: 15, scope: !1554, atomGroup: 12, atomRank: 1)
!1556 = !DILocation(line: 792, column: 14, scope: !1557, atomGroup: 14, atomRank: 2)
!1557 = distinct !DILexicalBlock(scope: !1506, file: !17, line: 792, column: 9)
!1558 = !DILocation(line: 792, column: 14, scope: !1557, atomGroup: 14, atomRank: 1)
!1559 = !DILocation(line: 795, column: 9, scope: !1560)
!1560 = distinct !DILexicalBlock(scope: !1506, file: !17, line: 795, column: 9)
!1561 = !DILocation(line: 795, column: 9, scope: !1560, atomGroup: 16, atomRank: 2)
!1562 = !DILocation(line: 795, column: 9, scope: !1560, atomGroup: 16, atomRank: 1)
!1563 = !DILocation(line: 796, column: 14, scope: !1564)
!1564 = distinct !DILexicalBlock(scope: !1565, file: !17, line: 796, column: 13)
!1565 = distinct !DILexicalBlock(scope: !1560, file: !17, line: 795, column: 33)
!1566 = !DILocation(line: 796, column: 14, scope: !1564, atomGroup: 17, atomRank: 2)
!1567 = !DILocation(line: 796, column: 13, scope: !1564, atomGroup: 17, atomRank: 1)
!1568 = !DILocation(line: 800, column: 17, scope: !1506)
!1569 = !DILocation(line: 800, column: 25, scope: !1506)
!1570 = !DILocation(line: 800, column: 22, scope: !1506, atomGroup: 19, atomRank: 3)
!1571 = !DILocation(line: 800, column: 22, scope: !1506, atomGroup: 19, atomRank: 2)
!1572 = !DILocation(line: 800, column: 5, scope: !1506, atomGroup: 19, atomRank: 1)
!1573 = !DILocation(line: 801, column: 1, scope: !1506, atomGroup: 20, atomRank: 1)
!1574 = !DISubprogram(name: "BtlCharApi_IsInClashA", scope: !17, file: !17, line: 63, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1575 = !DISubprogram(name: "BtlCharApi_IsInClashBC", scope: !17, file: !17, line: 64, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1576 = !DISubprogram(name: "DemoCam_IsActive", scope: !17, file: !17, line: 75, type: !99, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1577 = !DISubprogram(name: "BtlOpp_GetObjId", scope: !17, file: !17, line: 49, type: !368, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1578 = !DISubprogram(name: "Battle_IsSplitScreen", scope: !17, file: !17, line: 76, type: !99, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1579 = !DISubprogram(name: "BtlCam_GetDefaultView", scope: !17, file: !17, line: 78, type: !99, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1580 = distinct !DISubprogram(name: "BtlCharApi_GetCamUnk460", scope: !17, file: !17, line: 804, type: !1581, scopeLine: 804, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1583, keyInstructions: true)
!1581 = !DISubroutineType(types: !1582)
!1582 = !{null, !20, !550}
!1583 = !{!1584, !1585, !1586}
!1584 = !DILocalVariable(name: "objId", arg: 1, scope: !1580, file: !17, line: 804, type: !20)
!1585 = !DILocalVariable(name: "out", arg: 2, scope: !1580, file: !17, line: 804, type: !550)
!1586 = !DILocalVariable(name: "chr", scope: !1580, file: !17, line: 805, type: !242)
!1587 = !DILocation(line: 0, scope: !1580)
!1588 = !DILocation(line: 805, column: 42, scope: !1580, atomGroup: 1, atomRank: 3)
!1589 = !DILocation(line: 805, column: 42, scope: !1580, atomGroup: 1, atomRank: 2)
!1590 = !DILocation(line: 807, column: 13, scope: !1591, atomGroup: 2, atomRank: 2)
!1591 = distinct !DILexicalBlock(scope: !1580, file: !17, line: 807, column: 9)
!1592 = !DILocation(line: 807, column: 13, scope: !1591, atomGroup: 2, atomRank: 1)
!1593 = !DILocation(line: 808, column: 30, scope: !1594)
!1594 = distinct !DILexicalBlock(scope: !1591, file: !17, line: 807, column: 19)
!1595 = !DILocation(line: 808, column: 24, scope: !1594)
!1596 = !DILocation(line: 808, column: 9, scope: !1594)
!1597 = !DILocation(line: 809, column: 5, scope: !1594)
!1598 = !DILocation(line: 810, column: 1, scope: !1580, atomGroup: 3, atomRank: 1)
!1599 = distinct !DISubprogram(name: "BtlCharApi_GetMgrUnk134", scope: !17, file: !17, line: 813, type: !99, scopeLine: 813, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, keyInstructions: true)
!1600 = !DILocation(line: 814, column: 12, scope: !1599, atomGroup: 1, atomRank: 2)
!1601 = !DILocation(line: 814, column: 5, scope: !1599, atomGroup: 1, atomRank: 1)
!1602 = !DISubprogram(name: "BtlReplay_GetViewSide", scope: !17, file: !17, line: 45, type: !99, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1603 = distinct !DISubprogram(name: "BtlCharApi_AnyCamPriority", scope: !17, file: !17, line: 818, type: !99, scopeLine: 818, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1604, keyInstructions: true)
!1604 = !{!1605, !1606}
!1605 = !DILocalVariable(name: "i", scope: !1603, file: !17, line: 819, type: !20)
!1606 = !DILocalVariable(name: "chr", scope: !1603, file: !17, line: 820, type: !242)
!1607 = !DILocation(line: 822, column: 9, scope: !1608)
!1608 = distinct !DILexicalBlock(scope: !1603, file: !17, line: 822, column: 9)
!1609 = !DILocation(line: 822, column: 19, scope: !1608, atomGroup: 1, atomRank: 2)
!1610 = !DILocation(line: 822, column: 19, scope: !1608, atomGroup: 1, atomRank: 1)
!1611 = !DILocation(line: 0, scope: !1603)
!1612 = !DILocation(line: 825, column: 32, scope: !1613)
!1613 = distinct !DILexicalBlock(scope: !1603, file: !17, line: 825, column: 5)
!1614 = !DILocation(line: 825, column: 19, scope: !1613, atomGroup: 86, atomRank: 1)
!1615 = !DILocation(line: 825, column: 5, scope: !1603, atomGroup: 87, atomRank: 1)
!1616 = !DILocation(line: 826, column: 15, scope: !1617, atomGroup: 6, atomRank: 3)
!1617 = distinct !DILexicalBlock(scope: !1613, file: !17, line: 825, column: 44)
!1618 = !DILocation(line: 826, column: 15, scope: !1617, atomGroup: 6, atomRank: 2)
!1619 = !DILocation(line: 828, column: 13, scope: !1620)
!1620 = distinct !DILexicalBlock(scope: !1617, file: !17, line: 828, column: 13)
!1621 = !DILocation(line: 828, column: 13, scope: !1620, atomGroup: 7, atomRank: 2)
!1622 = !DILocation(line: 828, column: 37, scope: !1620, atomGroup: 7, atomRank: 1)
!1623 = !DILocation(line: 828, column: 40, scope: !1620)
!1624 = !DILocation(line: 828, column: 40, scope: !1620, atomGroup: 8, atomRank: 2)
!1625 = !DILocation(line: 828, column: 68, scope: !1620, atomGroup: 8, atomRank: 1)
!1626 = !DILocation(line: 828, column: 90, scope: !1620)
!1627 = !DILocation(line: 828, column: 71, scope: !1620)
!1628 = !DILocation(line: 828, column: 71, scope: !1620, atomGroup: 9, atomRank: 2)
!1629 = !DILocation(line: 828, column: 68, scope: !1620, atomGroup: 9, atomRank: 1)
!1630 = !DILocation(line: 825, column: 40, scope: !1613, atomGroup: 11, atomRank: 2)
!1631 = !DILocation(line: 825, column: 21, scope: !1613)
!1632 = !DILocation(line: 825, column: 19, scope: !1613, atomGroup: 4, atomRank: 1)
!1633 = !DILocation(line: 825, column: 5, scope: !1603, atomGroup: 5, atomRank: 1)
!1634 = distinct !{!1634, !1635, !1636}
!1635 = !DILocation(line: 825, column: 5, scope: !1603)
!1636 = !DILocation(line: 834, column: 5, scope: !1603)
!1637 = !DILocation(line: 836, column: 1, scope: !1603, atomGroup: 14, atomRank: 1)
!1638 = !DISubprogram(name: "ChrCam_IsCutActive", scope: !17, file: !17, line: 43, type: !368, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1639 = distinct !DISubprogram(name: "BtlCharApi_IsInputInjected", scope: !17, file: !17, line: 839, type: !18, scopeLine: 839, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1640, keyInstructions: true)
!1640 = !{!1641, !1642}
!1641 = !DILocalVariable(name: "objId", arg: 1, scope: !1639, file: !17, line: 839, type: !20)
!1642 = !DILocalVariable(name: "chr", scope: !1639, file: !17, line: 840, type: !242)
!1643 = !DILocation(line: 0, scope: !1639)
!1644 = !DILocation(line: 840, column: 42, scope: !1639, atomGroup: 1, atomRank: 3)
!1645 = !DILocation(line: 840, column: 42, scope: !1639, atomGroup: 1, atomRank: 2)
!1646 = !DILocation(line: 842, column: 13, scope: !1647, atomGroup: 2, atomRank: 2)
!1647 = distinct !DILexicalBlock(scope: !1639, file: !17, line: 842, column: 9)
!1648 = !DILocation(line: 842, column: 13, scope: !1647, atomGroup: 2, atomRank: 1)
!1649 = !DILocation(line: 843, column: 21, scope: !1650)
!1650 = distinct !DILexicalBlock(scope: !1647, file: !17, line: 842, column: 19)
!1651 = !DILocation(line: 843, column: 21, scope: !1650, atomGroup: 3, atomRank: 2)
!1652 = !DILocation(line: 843, column: 9, scope: !1650, atomGroup: 3, atomRank: 1)
!1653 = !DILocation(line: 846, column: 1, scope: !1639, atomGroup: 5, atomRank: 1)
!1654 = distinct !DISubprogram(name: "BtlCharApi_SetInjectedInput", scope: !17, file: !17, line: 849, type: !1655, scopeLine: 849, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1657, keyInstructions: true)
!1655 = !DISubroutineType(types: !1656)
!1656 = !{null, !20, !3, !6, !6}
!1657 = !{!1658, !1659, !1660, !1661, !1662}
!1658 = !DILocalVariable(name: "objId", arg: 1, scope: !1654, file: !17, line: 849, type: !20)
!1659 = !DILocalVariable(name: "buttons", arg: 2, scope: !1654, file: !17, line: 849, type: !3)
!1660 = !DILocalVariable(name: "stickX", arg: 3, scope: !1654, file: !17, line: 849, type: !6)
!1661 = !DILocalVariable(name: "stickY", arg: 4, scope: !1654, file: !17, line: 849, type: !6)
!1662 = !DILocalVariable(name: "chr", scope: !1654, file: !17, line: 850, type: !242)
!1663 = !DILocation(line: 0, scope: !1654)
!1664 = !DILocation(line: 850, column: 42, scope: !1654, atomGroup: 1, atomRank: 3)
!1665 = !DILocation(line: 850, column: 42, scope: !1654, atomGroup: 1, atomRank: 2)
!1666 = !DILocation(line: 852, column: 13, scope: !1667, atomGroup: 2, atomRank: 2)
!1667 = distinct !DILexicalBlock(scope: !1654, file: !17, line: 852, column: 9)
!1668 = !DILocation(line: 852, column: 13, scope: !1667, atomGroup: 2, atomRank: 1)
!1669 = !DILocation(line: 853, column: 14, scope: !1670)
!1670 = distinct !DILexicalBlock(scope: !1667, file: !17, line: 852, column: 19)
!1671 = !DILocation(line: 853, column: 28, scope: !1670, atomGroup: 3, atomRank: 1)
!1672 = !DILocation(line: 854, column: 14, scope: !1670)
!1673 = !DILocation(line: 854, column: 27, scope: !1670, atomGroup: 4, atomRank: 1)
!1674 = !DILocation(line: 855, column: 14, scope: !1670)
!1675 = !DILocation(line: 855, column: 27, scope: !1670, atomGroup: 5, atomRank: 1)
!1676 = !DILocation(line: 856, column: 5, scope: !1670)
!1677 = !DILocation(line: 857, column: 1, scope: !1654, atomGroup: 6, atomRank: 1)
!1678 = distinct !DISubprogram(name: "BtlCharApi_TestFlag0F", scope: !17, file: !17, line: 860, type: !18, scopeLine: 860, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1679, keyInstructions: true)
!1679 = !{!1680, !1681}
!1680 = !DILocalVariable(name: "objId", arg: 1, scope: !1678, file: !17, line: 860, type: !20)
!1681 = !DILocalVariable(name: "chr", scope: !1678, file: !17, line: 861, type: !242)
!1682 = !DILocation(line: 0, scope: !1678)
!1683 = !DILocation(line: 861, column: 42, scope: !1678, atomGroup: 1, atomRank: 3)
!1684 = !DILocation(line: 861, column: 42, scope: !1678, atomGroup: 1, atomRank: 2)
!1685 = !DILocation(line: 863, column: 13, scope: !1686, atomGroup: 2, atomRank: 2)
!1686 = distinct !DILexicalBlock(scope: !1678, file: !17, line: 863, column: 9)
!1687 = !DILocation(line: 863, column: 13, scope: !1686, atomGroup: 2, atomRank: 1)
!1688 = !DILocation(line: 864, column: 16, scope: !1689, atomGroup: 3, atomRank: 2)
!1689 = distinct !DILexicalBlock(scope: !1686, file: !17, line: 863, column: 19)
!1690 = !DILocation(line: 864, column: 9, scope: !1689, atomGroup: 3, atomRank: 1)
!1691 = !DILocation(line: 867, column: 1, scope: !1678, atomGroup: 5, atomRank: 1)
!1692 = distinct !DISubprogram(name: "BtlCharApi_TestFlag05", scope: !17, file: !17, line: 870, type: !18, scopeLine: 870, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1693, keyInstructions: true)
!1693 = !{!1694, !1695}
!1694 = !DILocalVariable(name: "objId", arg: 1, scope: !1692, file: !17, line: 870, type: !20)
!1695 = !DILocalVariable(name: "chr", scope: !1692, file: !17, line: 871, type: !242)
!1696 = !DILocation(line: 0, scope: !1692)
!1697 = !DILocation(line: 871, column: 42, scope: !1692, atomGroup: 1, atomRank: 3)
!1698 = !DILocation(line: 871, column: 42, scope: !1692, atomGroup: 1, atomRank: 2)
!1699 = !DILocation(line: 873, column: 13, scope: !1700, atomGroup: 2, atomRank: 2)
!1700 = distinct !DILexicalBlock(scope: !1692, file: !17, line: 873, column: 9)
!1701 = !DILocation(line: 873, column: 13, scope: !1700, atomGroup: 2, atomRank: 1)
!1702 = !DILocation(line: 874, column: 16, scope: !1703, atomGroup: 3, atomRank: 2)
!1703 = distinct !DILexicalBlock(scope: !1700, file: !17, line: 873, column: 19)
!1704 = !DILocation(line: 874, column: 9, scope: !1703, atomGroup: 3, atomRank: 1)
!1705 = !DILocation(line: 877, column: 1, scope: !1692, atomGroup: 5, atomRank: 1)
!1706 = distinct !DISubprogram(name: "BtlCharApi_GetParamByte84", scope: !17, file: !17, line: 880, type: !562, scopeLine: 880, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1707, keyInstructions: true)
!1707 = !{!1708, !1709, !1710}
!1708 = !DILocalVariable(name: "objId", arg: 1, scope: !1706, file: !17, line: 880, type: !20)
!1709 = !DILocalVariable(name: "n", arg: 2, scope: !1706, file: !17, line: 880, type: !3)
!1710 = !DILocalVariable(name: "chr", scope: !1706, file: !17, line: 881, type: !242)
!1711 = !DILocation(line: 0, scope: !1706)
!1712 = !DILocation(line: 881, column: 42, scope: !1706, atomGroup: 1, atomRank: 3)
!1713 = !DILocation(line: 881, column: 42, scope: !1706, atomGroup: 1, atomRank: 2)
!1714 = !DILocation(line: 883, column: 13, scope: !1715, atomGroup: 2, atomRank: 2)
!1715 = distinct !DILexicalBlock(scope: !1706, file: !17, line: 883, column: 9)
!1716 = !DILocation(line: 883, column: 13, scope: !1715, atomGroup: 2, atomRank: 1)
!1717 = !DILocation(line: 884, column: 16, scope: !1718, atomGroup: 3, atomRank: 2)
!1718 = distinct !DILexicalBlock(scope: !1715, file: !17, line: 883, column: 19)
!1719 = !DILocation(line: 884, column: 9, scope: !1718, atomGroup: 3, atomRank: 1)
!1720 = !DILocation(line: 887, column: 1, scope: !1706, atomGroup: 5, atomRank: 1)
!1721 = !DISubprogram(name: "BtlParam_GetUnk84", scope: !17, file: !17, line: 65, type: !1722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1722 = !DISubroutineType(types: !1723)
!1723 = !{!20, !108, !3}
!1724 = distinct !DISubprogram(name: "BtlCharApi_GetParamByte8A", scope: !17, file: !17, line: 890, type: !18, scopeLine: 890, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1725, keyInstructions: true)
!1725 = !{!1726, !1727}
!1726 = !DILocalVariable(name: "objId", arg: 1, scope: !1724, file: !17, line: 890, type: !20)
!1727 = !DILocalVariable(name: "chr", scope: !1724, file: !17, line: 891, type: !242)
!1728 = !DILocation(line: 0, scope: !1724)
!1729 = !DILocation(line: 891, column: 42, scope: !1724, atomGroup: 1, atomRank: 3)
!1730 = !DILocation(line: 891, column: 42, scope: !1724, atomGroup: 1, atomRank: 2)
!1731 = !DILocation(line: 893, column: 13, scope: !1732, atomGroup: 2, atomRank: 2)
!1732 = distinct !DILexicalBlock(scope: !1724, file: !17, line: 893, column: 9)
!1733 = !DILocation(line: 893, column: 13, scope: !1732, atomGroup: 2, atomRank: 1)
!1734 = !DILocation(line: 894, column: 16, scope: !1735, atomGroup: 3, atomRank: 2)
!1735 = distinct !DILexicalBlock(scope: !1732, file: !17, line: 893, column: 19)
!1736 = !DILocation(line: 894, column: 9, scope: !1735, atomGroup: 3, atomRank: 1)
!1737 = !DILocation(line: 897, column: 1, scope: !1724, atomGroup: 5, atomRank: 1)
!1738 = !DISubprogram(name: "BtlParam_GetUnk8A", scope: !17, file: !17, line: 66, type: !1722, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1739 = distinct !DISubprogram(name: "BtlCharApi_GetParamByte8D", scope: !17, file: !17, line: 900, type: !18, scopeLine: 900, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1740, keyInstructions: true)
!1740 = !{!1741, !1742}
!1741 = !DILocalVariable(name: "objId", arg: 1, scope: !1739, file: !17, line: 900, type: !20)
!1742 = !DILocalVariable(name: "chr", scope: !1739, file: !17, line: 901, type: !242)
!1743 = !DILocation(line: 0, scope: !1739)
!1744 = !DILocation(line: 901, column: 42, scope: !1739, atomGroup: 1, atomRank: 3)
!1745 = !DILocation(line: 901, column: 42, scope: !1739, atomGroup: 1, atomRank: 2)
!1746 = !DILocation(line: 903, column: 13, scope: !1747, atomGroup: 2, atomRank: 2)
!1747 = distinct !DILexicalBlock(scope: !1739, file: !17, line: 903, column: 9)
!1748 = !DILocation(line: 903, column: 13, scope: !1747, atomGroup: 2, atomRank: 1)
!1749 = !DILocation(line: 904, column: 16, scope: !1750, atomGroup: 3, atomRank: 2)
!1750 = distinct !DILexicalBlock(scope: !1747, file: !17, line: 903, column: 19)
!1751 = !DILocation(line: 904, column: 9, scope: !1750, atomGroup: 3, atomRank: 1)
!1752 = !DILocation(line: 907, column: 1, scope: !1739, atomGroup: 5, atomRank: 1)
!1753 = distinct !DISubprogram(name: "BtlCharApi_GetUnk1288", scope: !17, file: !17, line: 910, type: !1754, scopeLine: 910, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1756, keyInstructions: true)
!1754 = !DISubroutineType(types: !1755)
!1755 = !{!40, !20}
!1756 = !{!1757, !1758}
!1757 = !DILocalVariable(name: "objId", arg: 1, scope: !1753, file: !17, line: 910, type: !20)
!1758 = !DILocalVariable(name: "chr", scope: !1753, file: !17, line: 911, type: !242)
!1759 = !DILocation(line: 0, scope: !1753)
!1760 = !DILocation(line: 911, column: 42, scope: !1753, atomGroup: 1, atomRank: 3)
!1761 = !DILocation(line: 911, column: 42, scope: !1753, atomGroup: 1, atomRank: 2)
!1762 = !DILocation(line: 913, column: 13, scope: !1763, atomGroup: 2, atomRank: 2)
!1763 = distinct !DILexicalBlock(scope: !1753, file: !17, line: 913, column: 9)
!1764 = !DILocation(line: 913, column: 13, scope: !1763, atomGroup: 2, atomRank: 1)
!1765 = !DILocation(line: 914, column: 21, scope: !1766)
!1766 = distinct !DILexicalBlock(scope: !1763, file: !17, line: 913, column: 19)
!1767 = !DILocation(line: 914, column: 21, scope: !1766, atomGroup: 3, atomRank: 2)
!1768 = !DILocation(line: 914, column: 9, scope: !1766, atomGroup: 3, atomRank: 1)
!1769 = !DILocation(line: 917, column: 1, scope: !1753, atomGroup: 5, atomRank: 1)
!1770 = distinct !DISubprogram(name: "BtlCharApi_CheckUnkCAC", scope: !17, file: !17, line: 920, type: !18, scopeLine: 920, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1771, keyInstructions: true)
!1771 = !{!1772, !1773, !1774}
!1772 = !DILocalVariable(name: "objId", arg: 1, scope: !1770, file: !17, line: 920, type: !20)
!1773 = !DILocalVariable(name: "chr", scope: !1770, file: !17, line: 921, type: !242)
!1774 = !DILocalVariable(name: "obj", scope: !1770, file: !17, line: 922, type: !25)
!1775 = !DILocation(line: 0, scope: !1770)
!1776 = !DILocation(line: 921, column: 42, scope: !1770, atomGroup: 1, atomRank: 3)
!1777 = !DILocation(line: 921, column: 42, scope: !1770, atomGroup: 1, atomRank: 2)
!1778 = !DILocation(line: 924, column: 13, scope: !1779, atomGroup: 2, atomRank: 2)
!1779 = distinct !DILexicalBlock(scope: !1770, file: !17, line: 924, column: 9)
!1780 = !DILocation(line: 924, column: 13, scope: !1779, atomGroup: 2, atomRank: 1)
!1781 = !DILocation(line: 927, column: 11, scope: !1770, atomGroup: 4, atomRank: 3)
!1782 = !DILocation(line: 927, column: 11, scope: !1770, atomGroup: 4, atomRank: 2)
!1783 = !DILocation(line: 928, column: 13, scope: !1784, atomGroup: 5, atomRank: 2)
!1784 = distinct !DILexicalBlock(scope: !1770, file: !17, line: 928, column: 9)
!1785 = !DILocation(line: 928, column: 13, scope: !1784, atomGroup: 5, atomRank: 1)
!1786 = !DILocation(line: 931, column: 14, scope: !1787)
!1787 = distinct !DILexicalBlock(scope: !1770, file: !17, line: 931, column: 9)
!1788 = !DILocation(line: 931, column: 30, scope: !1787)
!1789 = !DILocation(line: 931, column: 21, scope: !1787, atomGroup: 7, atomRank: 2)
!1790 = !DILocation(line: 931, column: 21, scope: !1787, atomGroup: 7, atomRank: 1)
!1791 = !DILocation(line: 934, column: 9, scope: !1792)
!1792 = distinct !DILexicalBlock(scope: !1770, file: !17, line: 934, column: 9)
!1793 = !DILocation(line: 934, column: 37, scope: !1792, atomGroup: 9, atomRank: 2)
!1794 = !DILocation(line: 934, column: 37, scope: !1792, atomGroup: 9, atomRank: 1)
!1795 = !DILocation(line: 937, column: 17, scope: !1770)
!1796 = !DILocation(line: 937, column: 24, scope: !1770, atomGroup: 11, atomRank: 3)
!1797 = !DILocation(line: 937, column: 24, scope: !1770, atomGroup: 11, atomRank: 2)
!1798 = !DILocation(line: 937, column: 5, scope: !1770, atomGroup: 11, atomRank: 1)
!1799 = !DILocation(line: 938, column: 1, scope: !1770, atomGroup: 12, atomRank: 1)
!1800 = !DISubprogram(name: "BtlChar_GetObj", scope: !17, file: !17, line: 51, type: !1801, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1801 = !DISubroutineType(types: !1802)
!1802 = !{!79, !108}
!1803 = distinct !DISubprogram(name: "BtlCharApi_TestFlag60", scope: !17, file: !17, line: 941, type: !18, scopeLine: 941, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1804, keyInstructions: true)
!1804 = !{!1805, !1806}
!1805 = !DILocalVariable(name: "objId", arg: 1, scope: !1803, file: !17, line: 941, type: !20)
!1806 = !DILocalVariable(name: "chr", scope: !1803, file: !17, line: 942, type: !242)
!1807 = !DILocation(line: 0, scope: !1803)
!1808 = !DILocation(line: 942, column: 42, scope: !1803, atomGroup: 1, atomRank: 3)
!1809 = !DILocation(line: 942, column: 42, scope: !1803, atomGroup: 1, atomRank: 2)
!1810 = !DILocation(line: 944, column: 13, scope: !1811, atomGroup: 2, atomRank: 2)
!1811 = distinct !DILexicalBlock(scope: !1803, file: !17, line: 944, column: 9)
!1812 = !DILocation(line: 944, column: 13, scope: !1811, atomGroup: 2, atomRank: 1)
!1813 = !DILocation(line: 945, column: 16, scope: !1814, atomGroup: 3, atomRank: 2)
!1814 = distinct !DILexicalBlock(scope: !1811, file: !17, line: 944, column: 19)
!1815 = !DILocation(line: 945, column: 9, scope: !1814, atomGroup: 3, atomRank: 1)
!1816 = !DILocation(line: 948, column: 1, scope: !1803, atomGroup: 5, atomRank: 1)
!1817 = !DISubprogram(name: "Port_SpectateOf", scope: !17, file: !17, line: 647, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1818 = !DISubprogram(name: "BattleSide_IsCpu", scope: !17, file: !17, line: 645, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1819 = !DISubprogram(name: "Port_TargetHuman", scope: !17, file: !17, line: 655, type: !18, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1820 = !DISubprogram(name: "Port_StoryCameraActor", scope: !17, file: !17, line: 671, type: !1821, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1821 = !DISubroutineType(types: !1822)
!1822 = !{!21}
!1823 = !DISubprogram(name: "Port_FormPresentationOwner", scope: !17, file: !17, line: 677, type: !1821, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1824 = !DISubprogram(name: "Port_CamLog", scope: !17, file: !17, line: 659, type: !1825, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1825 = !DISubroutineType(types: !1826)
!1826 = !{null, !21, !21, !21}
