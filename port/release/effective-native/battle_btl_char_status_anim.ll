; ModuleID = '/tmp/bt3-regresiones-010510/src/battle/btl_char_status_anim.c'
source_filename = "/tmp/bt3-regresiones-010510/src/battle/btl_char_status_anim.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

@gBtlChars = external local_unnamed_addr global i32, align 4

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_ApplyTableFlags(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !15 {
    #dbg_value(ptr %0, !21, !DIExpression(), !23)
    #dbg_value(i32 %1, !22, !DIExpression(), !23)
  %3 = icmp eq ptr %0, null, !dbg !24
  br i1 %3, label %36, label %4, !dbg !26

4:                                                ; preds = %2
    #dbg_value(i32 %1, !27, !DIExpression(), !49)
  %5 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !54
    #dbg_value(ptr addrspace(271) %5, !34, !DIExpression(), !49)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !55
  br i1 %6, label %36, label %7, !dbg !57

7:                                                ; preds = %4
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 32, !dbg !58
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !59
    #dbg_value(ptr addrspace(271) %9, !48, !DIExpression(), !49)
  %10 = icmp eq ptr addrspace(271) %9, null, !dbg !60
  %11 = icmp ugt i32 %1, 413
  %12 = or i1 %11, %10, !dbg !62
  br i1 %12, label %36, label %13, !dbg !62

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i32, ptr addrspace(271) %9, i32 %1, !dbg !63
  %15 = load i32, ptr addrspace(271) %14, align 4, !dbg !64
  %16 = and i32 %15, 1073741824, !dbg !65
  %17 = icmp eq i32 %16, 0, !dbg !66
  br i1 %17, label %19, label %18, !dbg !67

18:                                               ; preds = %13
  tail call void @BtlObjAnim_ZeroRootAxes(ptr noundef nonnull %0, i32 noundef 1, i32 noundef 1, i32 noundef 1) #5, !dbg !68
  br label %36, !dbg !70

19:                                               ; preds = %13
    #dbg_value(ptr addrspace(271) %9, !48, !DIExpression(), !71)
  %20 = getelementptr inbounds nuw i32, ptr addrspace(271) %9, i32 %1, !dbg !74
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !75
  %22 = icmp sgt i32 %21, -1, !dbg !76
  br i1 %22, label %36, label %23, !dbg !77

23:                                               ; preds = %19
  tail call void @BtlObjAnim_RebaseRoot(ptr noundef nonnull %0) #5, !dbg !78
    #dbg_value(i32 %1, !27, !DIExpression(), !80)
  %24 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !83
    #dbg_value(ptr addrspace(271) %24, !34, !DIExpression(), !80)
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !84
  br i1 %25, label %36, label %26, !dbg !85

26:                                               ; preds = %23
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %24, i32 32, !dbg !86
  %28 = load ptr addrspace(271), ptr addrspace(271) %27, align 4, !dbg !87
    #dbg_value(ptr addrspace(271) %28, !48, !DIExpression(), !80)
  %29 = icmp eq ptr addrspace(271) %28, null, !dbg !88
  br i1 %29, label %36, label %30, !dbg !89

30:                                               ; preds = %26
  %31 = getelementptr inbounds nuw i32, ptr addrspace(271) %28, i32 %1, !dbg !90
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !91
  %33 = and i32 %32, 2, !dbg !92
  %34 = icmp eq i32 %33, 0, !dbg !93
  br i1 %34, label %36, label %35, !dbg !94

35:                                               ; preds = %30
  tail call void @BtlObjAnim_ZeroRootAxes(ptr noundef nonnull %0, i32 noundef 1, i32 noundef 0, i32 noundef 0) #5, !dbg !95
  br label %36, !dbg !97

36:                                               ; preds = %7, %26, %23, %4, %19, %35, %30, %18, %2
  ret void, !dbg !98
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @BtlAnim_GetFlags(i32 noundef %0) local_unnamed_addr #1 !dbg !28 {
    #dbg_value(i32 %0, !27, !DIExpression(), !99)
  %2 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !100
    #dbg_value(ptr addrspace(271) %2, !34, !DIExpression(), !99)
  %3 = icmp eq ptr addrspace(271) %2, null, !dbg !101
  br i1 %3, label %13, label %4, !dbg !102

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %2, i32 32, !dbg !103
  %6 = load ptr addrspace(271), ptr addrspace(271) %5, align 4, !dbg !104
    #dbg_value(ptr addrspace(271) %6, !48, !DIExpression(), !99)
  %7 = icmp eq ptr addrspace(271) %6, null, !dbg !105
  %8 = icmp ugt i32 %0, 413
  %9 = or i1 %8, %7, !dbg !106
  br i1 %9, label %13, label %10, !dbg !106

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i32, ptr addrspace(271) %6, i32 %0, !dbg !107
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !108
  br label %13, !dbg !109

13:                                               ; preds = %4, %1, %10
  %14 = phi i32 [ %12, %10 ], [ 0, %1 ], [ 0, %4 ], !dbg !99
  ret i32 %14, !dbg !110
}

; Function Attrs: noimplicitfloat
declare !dbg !111 dso_local void @BtlObjAnim_ZeroRootAxes(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !114 dso_local void @BtlObjAnim_RebaseRoot(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_HideModelNodes(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !117 {
    #dbg_value(ptr %0, !119, !DIExpression(), !121)
    #dbg_value(i32 %1, !120, !DIExpression(), !121)
  %3 = icmp eq ptr %0, null, !dbg !122
  br i1 %3, label %13, label %4, !dbg !124

4:                                                ; preds = %2
  switch i32 %1, label %13 [
    i32 152, label %6
    i32 153, label %11
    i32 120, label %5
  ], !dbg !125

5:                                                ; preds = %4
  br label %6, !dbg !128

6:                                                ; preds = %4, %5
  %7 = phi i32 [ 17, %5 ], [ 16, %4 ]
  %8 = phi i32 [ 46, %5 ], [ 17, %4 ]
  %9 = phi i32 [ 35, %5 ], [ 46, %4 ]
  %10 = phi i32 [ 21, %5 ], [ 47, %4 ]
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %0, i32 noundef %7) #5, !dbg !130
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %0, i32 noundef %8) #5, !dbg !130
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %0, i32 noundef %9) #5, !dbg !130
  br label %11, !dbg !130

11:                                               ; preds = %6, %4
  %12 = phi i32 [ 17, %4 ], [ %10, %6 ]
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %0, i32 noundef %12) #5, !dbg !130
  br label %13, !dbg !131

13:                                               ; preds = %11, %4, %2
  ret void, !dbg !131
}

; Function Attrs: noimplicitfloat
declare !dbg !132 dso_local void @BtlObjAnim_ClearNodeRot(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_HideModelNode10(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !133 {
    #dbg_value(ptr %0, !135, !DIExpression(), !137)
    #dbg_value(i32 %1, !136, !DIExpression(), !137)
  %3 = icmp ne ptr %0, null, !dbg !138
  %4 = icmp eq i32 %1, 120
  %5 = and i1 %3, %4, !dbg !140
  br i1 %5, label %6, label %7, !dbg !140

6:                                                ; preds = %2
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %0, i32 noundef 16) #5, !dbg !141
  br label %7, !dbg !146

7:                                                ; preds = %6, %2
  ret void, !dbg !147
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_Play(ptr noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !148 {
    #dbg_value(ptr %0, !224, !DIExpression(), !290)
    #dbg_value(i32 %1, !225, !DIExpression(), !290)
    #dbg_value(float %2, !226, !DIExpression(), !290)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2420, !dbg !291
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !292
    #dbg_value(ptr addrspace(271) %5, !227, !DIExpression(), !290)
  %6 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !293
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !294
    #dbg_value(ptr addrspace(271) %7, !229, !DIExpression(), !290)
  %8 = addrspacecast ptr %0 to ptr addrspace(271), !dbg !295
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !295
  %10 = tail call i32 @Port_StoryMotionDonor(i32 noundef %9) #5, !dbg !296
    #dbg_value(i32 %10, !273, !DIExpression(), !297)
  %11 = icmp sgt i32 %10, -1, !dbg !298
  %12 = add i32 %1, -329, !dbg !299
  %13 = icmp ult i32 %12, 34, !dbg !299
  %14 = and i1 %13, %11, !dbg !299
  br i1 %14, label %15, label %39, !dbg !299

15:                                               ; preds = %3
    #dbg_value(i32 %1, !275, !DIExpression(), !300)
  %16 = tail call ptr @BtlChar_Get(i32 noundef %10) #5, !dbg !301
  %17 = tail call ptr @BtlChar_GetObj(ptr noundef %16) #5, !dbg !302
    #dbg_value(ptr %17, !279, !DIExpression(), !300)
    #dbg_value(ptr addrspace(271) %7, !281, !DIExpression(), !300)
  tail call void @BtlObjAnim_PlayFrom(ptr noundef %6, ptr noundef %17, i32 noundef %1, i32 noundef 0) #5, !dbg !303
    #dbg_value(i32 %1, !27, !DIExpression(), !304)
  %18 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !307
    #dbg_value(ptr addrspace(271) %18, !34, !DIExpression(), !304)
  %19 = icmp eq ptr addrspace(271) %18, null, !dbg !308
  br i1 %19, label %84, label %20, !dbg !309

20:                                               ; preds = %15
  %21 = getelementptr inbounds nuw i8, ptr addrspace(271) %18, i32 32, !dbg !310
  %22 = load ptr addrspace(271), ptr addrspace(271) %21, align 4, !dbg !311
    #dbg_value(ptr addrspace(271) %22, !48, !DIExpression(), !304)
  %23 = icmp eq ptr addrspace(271) %22, null, !dbg !312
  br i1 %23, label %84, label %24, !dbg !313

24:                                               ; preds = %20
  %25 = getelementptr inbounds nuw i32, ptr addrspace(271) %22, i32 %1, !dbg !314
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !315
  %27 = and i32 %26, 536870912, !dbg !316
  %28 = icmp eq i32 %27, 0, !dbg !317
  br i1 %28, label %84, label %29, !dbg !318

29:                                               ; preds = %24
  %30 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2880, !dbg !319
  %31 = load ptr addrspace(271), ptr addrspace(271) %30, align 4, !dbg !320
  %32 = addrspacecast ptr addrspace(271) %31 to ptr, !dbg !321
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !322
  %34 = load i32, ptr addrspace(271) %33, align 4, !dbg !322
    #dbg_value(ptr %32, !135, !DIExpression(), !323)
    #dbg_value(i32 %34, !136, !DIExpression(), !323)
  %35 = icmp ne ptr %32, null, !dbg !325
  %36 = icmp eq i32 %34, 120
  %37 = and i1 %35, %36, !dbg !326
  br i1 %37, label %38, label %84, !dbg !326

38:                                               ; preds = %29
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %32, i32 noundef 16) #5, !dbg !327
  br label %84, !dbg !328

39:                                               ; preds = %3
    #dbg_value(i32 %1, !27, !DIExpression(), !329)
  %40 = load ptr addrspace(271), ptr @gBtlChars, align 4, !dbg !331
    #dbg_value(ptr addrspace(271) %40, !34, !DIExpression(), !329)
  %41 = icmp eq ptr addrspace(271) %40, null, !dbg !332
  br i1 %41, label %83, label %42, !dbg !333

42:                                               ; preds = %39
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %40, i32 32, !dbg !334
  %44 = load ptr addrspace(271), ptr addrspace(271) %43, align 4, !dbg !335
    #dbg_value(ptr addrspace(271) %44, !48, !DIExpression(), !329)
  %45 = icmp eq ptr addrspace(271) %44, null, !dbg !336
  %46 = icmp ugt i32 %1, 413
  %47 = or i1 %46, %45, !dbg !337
  br i1 %47, label %83, label %48, !dbg !337

48:                                               ; preds = %42
  %49 = getelementptr inbounds nuw i32, ptr addrspace(271) %44, i32 %1, !dbg !338
  %50 = load i32, ptr addrspace(271) %49, align 4, !dbg !339
  %51 = and i32 %50, 536870912, !dbg !340
  %52 = icmp eq i32 %51, 0, !dbg !341
  br i1 %52, label %83, label %53, !dbg !342

53:                                               ; preds = %48
    #dbg_value(i32 0, !282, !DIExpression(), !343)
  %54 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !344
  %55 = load i32, ptr %54, align 4, !dbg !344
  %56 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %55) #5, !dbg !346
  %57 = icmp eq i32 %56, 0, !dbg !347
  br i1 %57, label %61, label %58, !dbg !348

58:                                               ; preds = %53
  %59 = getelementptr inbounds nuw i8, ptr %0, i64 3812, !dbg !349
  %60 = load i32, ptr %59, align 4, !dbg !351
    #dbg_value(i32 %60, !282, !DIExpression(), !343)
  br label %61, !dbg !352

61:                                               ; preds = %58, %53
  %62 = phi i32 [ %60, %58 ], [ 0, %53 ], !dbg !343
    #dbg_value(i32 %62, !282, !DIExpression(), !343)
  %63 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #5, !dbg !353
    #dbg_value(ptr addrspace(271) poison, !285, !DIExpression(), !343)
  %64 = load i32, ptr addrspace(271) %8, align 4, !dbg !354
  %65 = tail call i32 @Port_SequencePartner(i32 noundef %64) #5, !dbg !355
    #dbg_value(i32 %65, !286, !DIExpression(), !356)
  %66 = icmp sgt i32 %65, -1, !dbg !357
  br i1 %66, label %67, label %70, !dbg !358

67:                                               ; preds = %61
  %68 = tail call ptr @BtlChar_Get(i32 noundef %65) #5, !dbg !359
  %69 = tail call ptr @BtlChar_GetObj(ptr noundef %68) #5, !dbg !360
  br label %72, !dbg !361

70:                                               ; preds = %61
  %71 = tail call ptr @BtlOpp_GetObj(ptr noundef nonnull %0) #5, !dbg !362
  br label %72, !dbg !361

72:                                               ; preds = %70, %67
  %73 = phi ptr [ %69, %67 ], [ %71, %70 ], !dbg !363
    #dbg_value(ptr addrspace(271) poison, !288, !DIExpression(), !356)
  tail call void @BtlObjAnim_PlayFrom(ptr noundef %63, ptr noundef %73, i32 noundef %1, i32 noundef %62) #5, !dbg !364
  %74 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2880, !dbg !365
  %75 = load ptr addrspace(271), ptr addrspace(271) %74, align 4, !dbg !366
  %76 = addrspacecast ptr addrspace(271) %75 to ptr, !dbg !367
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !368
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !368
    #dbg_value(ptr %76, !135, !DIExpression(), !369)
    #dbg_value(i32 %78, !136, !DIExpression(), !369)
  %79 = icmp ne ptr %76, null, !dbg !371
  %80 = icmp eq i32 %78, 120
  %81 = and i1 %79, %80, !dbg !372
  br i1 %81, label %82, label %84, !dbg !372

82:                                               ; preds = %72
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %76, i32 noundef 16) #5, !dbg !373
  br label %84, !dbg !374

83:                                               ; preds = %42, %39, %48
  tail call void @BtlObjAnim_Play(ptr noundef %6, i32 noundef 0, i32 noundef %1, i32 noundef 1) #5, !dbg !375
  br label %84

84:                                               ; preds = %20, %15, %38, %29, %24, %82, %72, %83
    #dbg_label(!289, !377)
  %85 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2624, !dbg !378
  %86 = load i32, ptr addrspace(271) %85, align 4, !dbg !379
  %87 = and i32 %86, -97, !dbg !380
  store i32 %87, ptr addrspace(271) %85, align 4, !dbg !381
  %88 = tail call i32 @BtlObj_GetMouthMode(ptr noundef %6) #5, !dbg !382
    #dbg_value(i32 %88, !272, !DIExpression(), !290)
  %89 = add i32 %88, -9, !dbg !383
  %90 = icmp ult i32 %89, 4, !dbg !383
  br i1 %90, label %91, label %92, !dbg !383

91:                                               ; preds = %84
  tail call void @BtlObj_SetSubState(ptr noundef %6, i32 noundef 0, i32 noundef 0) #5, !dbg !385
  br label %92, !dbg !389

92:                                               ; preds = %91, %84
  tail call void @BtlObj_SetEyeFrame(ptr noundef %6, i32 noundef 9) #5, !dbg !390
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 48) #5, !dbg !391
  %93 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2880, !dbg !392
  %94 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !393
  %95 = addrspacecast ptr addrspace(271) %94 to ptr, !dbg !394
  tail call void @BtlAnim_ApplyTableFlags(ptr noundef %95, i32 noundef %1) #6, !dbg !395
  %96 = load ptr addrspace(271), ptr addrspace(271) %93, align 4, !dbg !396
  %97 = addrspacecast ptr addrspace(271) %96 to ptr, !dbg !397
    #dbg_value(ptr %97, !119, !DIExpression(), !398)
    #dbg_value(i32 poison, !120, !DIExpression(), !398)
  %98 = icmp eq ptr %97, null, !dbg !400
  br i1 %98, label %110, label %99, !dbg !401

99:                                               ; preds = %92
  %100 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 12, !dbg !402
  %101 = load i32, ptr addrspace(271) %100, align 4, !dbg !402
    #dbg_value(i32 %101, !120, !DIExpression(), !398)
  switch i32 %101, label %110 [
    i32 152, label %103
    i32 153, label %108
    i32 120, label %102
  ], !dbg !403

102:                                              ; preds = %99
  br label %103, !dbg !404

103:                                              ; preds = %102, %99
  %104 = phi i32 [ 17, %102 ], [ 16, %99 ]
  %105 = phi i32 [ 46, %102 ], [ 17, %99 ]
  %106 = phi i32 [ 35, %102 ], [ 46, %99 ]
  %107 = phi i32 [ 21, %102 ], [ 47, %99 ]
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %97, i32 noundef %104) #5, !dbg !405
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %97, i32 noundef %105) #5, !dbg !405
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %97, i32 noundef %106) #5, !dbg !405
  br label %108, !dbg !405

108:                                              ; preds = %103, %99
  %109 = phi i32 [ 17, %99 ], [ %107, %103 ]
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %97, i32 noundef %109) #5, !dbg !405
  br label %110, !dbg !406

110:                                              ; preds = %92, %99, %108
  tail call void @BtlChar_ClearFlagRange(ptr noundef %0, i32 noundef 45, i32 noundef 49) #5, !dbg !407
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 43) #5, !dbg !408
  %111 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !409
  store i32 -1, ptr addrspace(271) %111, align 4, !dbg !410
  store i32 %1, ptr addrspace(271) %5, align 4, !dbg !411
  %112 = getelementptr inbounds nuw i8, ptr %0, i64 2444, !dbg !412
  store i32 0, ptr %112, align 4, !dbg !413
  %113 = fcmp ogt float %2, 0.000000e+00, !dbg !414
  br i1 %113, label %114, label %116, !dbg !416

114:                                              ; preds = %110
    #dbg_value(ptr %0, !417, !DIExpression(), !423)
    #dbg_value(float %2, !422, !DIExpression(), !423)
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 50) #5, !dbg !426
  %115 = getelementptr inbounds nuw i8, ptr %0, i64 2436, !dbg !427
  store float %2, ptr %115, align 4, !dbg !428
  tail call void @BtlAnim_ApplyBlend(ptr noundef nonnull %0) #6, !dbg !429
  br label %116, !dbg !430

116:                                              ; preds = %114, %110
  ret void, !dbg !431
}

; Function Attrs: noimplicitfloat
declare !dbg !432 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !435 dso_local i32 @Port_StoryMotionDonor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !438 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !441 dso_local void @BtlObjAnim_PlayFrom(ptr noundef, ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !444 dso_local i32 @BtlCharApi_IsInRushSequence(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !447 dso_local i32 @Port_SequencePartner(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !448 dso_local ptr @BtlOpp_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !449 dso_local void @BtlObjAnim_Play(ptr noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !452 dso_local i32 @BtlObj_GetMouthMode(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !455 dso_local void @BtlObj_SetSubState(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !458 dso_local void @BtlObj_SetEyeFrame(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !461 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !464 dso_local void @BtlChar_ClearFlagRange(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !467 dso_local void @BtlChar_SetFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_SetBlend(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !418 {
    #dbg_value(ptr %0, !417, !DIExpression(), !468)
    #dbg_value(float %1, !422, !DIExpression(), !468)
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 50) #5, !dbg !469
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2436, !dbg !470
  store float %1, ptr %3, align 4, !dbg !471
  ret void, !dbg !472
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_ApplyBlend(ptr noundef %0) local_unnamed_addr #0 !dbg !473 {
    #dbg_value(ptr %0, !477, !DIExpression(), !484)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !485
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !486
    #dbg_value(ptr addrspace(271) %3, !478, !DIExpression(), !484)
  %4 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 55) #5, !dbg !487
  %5 = icmp eq i32 %4, 0, !dbg !488
  br i1 %5, label %8, label %6, !dbg !489

6:                                                ; preds = %1
  tail call void @BtlObjAnim_StartBlend(ptr noundef %2, float noundef 0.000000e+00) #5, !dbg !490
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 50) #5, !dbg !492
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2436, !dbg !493
  store float 0.000000e+00, ptr %7, align 4, !dbg !494
  br label %21, !dbg !495

8:                                                ; preds = %1
  %9 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 50) #5, !dbg !496
  %10 = icmp eq i32 %9, 0, !dbg !497
  br i1 %10, label %21, label %11, !dbg !498

11:                                               ; preds = %8
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 2436, !dbg !499
  %13 = load float, ptr %12, align 4, !dbg !499
  tail call void @BtlObjAnim_StartBlend(ptr noundef %2, float noundef %13) #5, !dbg !500
    #dbg_value(ptr addrspace(271) %3, !479, !DIExpression(DW_OP_plus_uconst, 2880, DW_OP_stack_value), !501)
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 50) #5, !dbg !502
  store float 0.000000e+00, ptr %12, align 4, !dbg !503
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3208, !dbg !504
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !504
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 3204, !dbg !505
  %17 = load float, ptr addrspace(271) %16, align 4, !dbg !506
  %18 = fsub float %17, %15, !dbg !507
  %19 = fcmp olt float %18, 0.000000e+00, !dbg !508
  %20 = select i1 %19, float 0.000000e+00, float %18, !dbg !510
  store float %20, ptr addrspace(271) %16, align 4, !dbg !501
  br label %21, !dbg !511

21:                                               ; preds = %8, %11, %6
  ret void, !dbg !512
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_PlayKeep(ptr noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !513 {
    #dbg_value(ptr %0, !515, !DIExpression(), !520)
    #dbg_value(i32 %1, !516, !DIExpression(), !520)
    #dbg_value(float %2, !517, !DIExpression(), !520)
  %4 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !521
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !522
    #dbg_value(ptr addrspace(271) %5, !518, !DIExpression(), !520)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 2420, !dbg !523
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !524
    #dbg_value(ptr addrspace(271) %7, !519, !DIExpression(), !520)
  tail call void @BtlObjAnim_Play(ptr noundef %4, i32 noundef 0, i32 noundef %1, i32 noundef 0) #5, !dbg !525
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 2880, !dbg !526
  %9 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !527
  %10 = addrspacecast ptr addrspace(271) %9 to ptr, !dbg !528
  tail call void @BtlAnim_ApplyTableFlags(ptr noundef %10, i32 noundef %1) #6, !dbg !529
  %11 = load ptr addrspace(271), ptr addrspace(271) %8, align 4, !dbg !530
  %12 = addrspacecast ptr addrspace(271) %11 to ptr, !dbg !531
    #dbg_value(ptr %12, !119, !DIExpression(), !532)
    #dbg_value(i32 poison, !120, !DIExpression(), !532)
  %13 = icmp eq ptr %12, null, !dbg !534
  br i1 %13, label %25, label %14, !dbg !535

14:                                               ; preds = %3
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !536
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !536
    #dbg_value(i32 %16, !120, !DIExpression(), !532)
  switch i32 %16, label %25 [
    i32 152, label %18
    i32 153, label %23
    i32 120, label %17
  ], !dbg !537

17:                                               ; preds = %14
  br label %18, !dbg !538

18:                                               ; preds = %17, %14
  %19 = phi i32 [ 17, %17 ], [ 16, %14 ]
  %20 = phi i32 [ 46, %17 ], [ 17, %14 ]
  %21 = phi i32 [ 35, %17 ], [ 46, %14 ]
  %22 = phi i32 [ 21, %17 ], [ 47, %14 ]
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %12, i32 noundef %19) #5, !dbg !539
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %12, i32 noundef %20) #5, !dbg !539
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %12, i32 noundef %21) #5, !dbg !539
  br label %23, !dbg !539

23:                                               ; preds = %18, %14
  %24 = phi i32 [ 17, %14 ], [ %22, %18 ]
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %12, i32 noundef %24) #5, !dbg !539
  br label %25, !dbg !540

25:                                               ; preds = %3, %14, %23
  tail call void @BtlChar_ClearFlagRange(ptr noundef %0, i32 noundef 45, i32 noundef 49) #5, !dbg !541
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 44) #5, !dbg !542
  store i32 %1, ptr addrspace(271) %7, align 4, !dbg !543
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 4, !dbg !544
  store i32 -1, ptr addrspace(271) %26, align 4, !dbg !545
  %27 = fcmp ogt float %2, 0.000000e+00, !dbg !546
  br i1 %27, label %28, label %30, !dbg !548

28:                                               ; preds = %25
    #dbg_value(ptr %0, !417, !DIExpression(), !549)
    #dbg_value(float %2, !422, !DIExpression(), !549)
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 50) #5, !dbg !552
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 2436, !dbg !553
  store float %2, ptr %29, align 4, !dbg !554
  tail call void @BtlAnim_ApplyBlend(ptr noundef %0) #6, !dbg !555
  br label %30, !dbg !556

30:                                               ; preds = %28, %25
  ret void, !dbg !557
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_SubToMain(ptr noundef %0) local_unnamed_addr #0 !dbg !558 {
    #dbg_value(ptr %0, !560, !DIExpression(), !563)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !564
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !565
    #dbg_value(ptr addrspace(271) %3, !561, !DIExpression(), !563)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2420, !dbg !566
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !567
    #dbg_value(ptr addrspace(271) %5, !562, !DIExpression(), !563)
  tail call void @BtlObjAnim_PromoteLayer(ptr noundef %2) #5, !dbg !568
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 12, !dbg !569
  %7 = load i32, ptr addrspace(271) %6, align 4, !dbg !570
  store i32 %7, ptr addrspace(271) %5, align 4, !dbg !571
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 2624, !dbg !572
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !573
  %10 = and i32 %9, -97, !dbg !574
  store i32 %10, ptr addrspace(271) %8, align 4, !dbg !575
  tail call void @BtlChar_ClearFlagRange(ptr noundef %0, i32 noundef 45, i32 noundef 49) #5, !dbg !576
  tail call void @BtlChar_SetFlag(ptr noundef %0, i32 noundef 43) #5, !dbg !577
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 2444, !dbg !578
  store i32 0, ptr %11, align 4, !dbg !579
  ret void, !dbg !580
}

; Function Attrs: noimplicitfloat
declare !dbg !581 dso_local void @BtlObjAnim_PromoteLayer(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_Request(ptr noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !584 {
    #dbg_value(ptr %0, !586, !DIExpression(), !589)
    #dbg_value(i32 %1, !587, !DIExpression(), !589)
    #dbg_value(float %2, !588, !DIExpression(), !589)
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 45) #5, !dbg !590
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2424, !dbg !591
  store i32 %1, ptr %4, align 4, !dbg !592
    #dbg_value(ptr %0, !417, !DIExpression(), !593)
    #dbg_value(float %2, !422, !DIExpression(), !593)
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 50) #5, !dbg !595
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2436, !dbg !596
  store float %2, ptr %5, align 4, !dbg !597
  ret void, !dbg !598
}

; Function Attrs: noimplicitfloat
declare !dbg !599 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_RequestKeep(ptr noundef %0, i32 noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !600 {
    #dbg_value(ptr %0, !602, !DIExpression(), !605)
    #dbg_value(i32 %1, !603, !DIExpression(), !605)
    #dbg_value(float %2, !604, !DIExpression(), !605)
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 46) #5, !dbg !606
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2424, !dbg !607
  store i32 %1, ptr %4, align 4, !dbg !608
    #dbg_value(ptr %0, !417, !DIExpression(), !609)
    #dbg_value(float %2, !422, !DIExpression(), !609)
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 50) #5, !dbg !611
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2436, !dbg !612
  store float %2, ptr %5, align 4, !dbg !613
  ret void, !dbg !614
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_RequestSubToMain(ptr noundef %0) local_unnamed_addr #0 !dbg !615 {
    #dbg_value(ptr %0, !617, !DIExpression(), !618)
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 47) #5, !dbg !619
  ret void, !dbg !620
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_SetNoBlend(ptr noundef %0) local_unnamed_addr #0 !dbg !621 {
    #dbg_value(ptr %0, !623, !DIExpression(), !624)
    #dbg_value(ptr %0, !417, !DIExpression(), !625)
    #dbg_value(float 0.000000e+00, !422, !DIExpression(), !625)
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 50) #5, !dbg !627
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2436, !dbg !628
  store float 0.000000e+00, ptr %2, align 4, !dbg !629
  ret void, !dbg !630
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_FlushRequest(ptr noundef %0) local_unnamed_addr #0 !dbg !631 {
    #dbg_value(ptr %0, !633, !DIExpression(), !634)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 45) #5, !dbg !635
  %3 = icmp eq i32 %2, 0, !dbg !637
  br i1 %3, label %9, label %4, !dbg !638

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2424, !dbg !639
  %6 = load i32, ptr %5, align 4, !dbg !639
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2436, !dbg !641
  %8 = load float, ptr %7, align 4, !dbg !641
  tail call void @BtlAnim_Play(ptr noundef %0, i32 noundef %6, float noundef %8) #6, !dbg !642
  br label %9, !dbg !643

9:                                                ; preds = %4, %1
  ret void, !dbg !644
}

; Function Attrs: noimplicitfloat
declare !dbg !645 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_FlushRequestKeep(ptr noundef %0) local_unnamed_addr #0 !dbg !648 {
    #dbg_value(ptr %0, !650, !DIExpression(), !651)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 46) #5, !dbg !652
  %3 = icmp eq i32 %2, 0, !dbg !654
  br i1 %3, label %9, label %4, !dbg !655

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2424, !dbg !656
  %6 = load i32, ptr %5, align 4, !dbg !656
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2436, !dbg !658
  %8 = load float, ptr %7, align 4, !dbg !658
  tail call void @BtlAnim_PlayKeep(ptr noundef %0, i32 noundef %6, float noundef %8) #6, !dbg !659
  br label %9, !dbg !660

9:                                                ; preds = %4, %1
  ret void, !dbg !661
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_FlushSubToMain(ptr noundef %0) local_unnamed_addr #0 !dbg !662 {
    #dbg_value(ptr %0, !664, !DIExpression(), !665)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 47) #5, !dbg !666
  %3 = icmp eq i32 %2, 0, !dbg !668
  br i1 %3, label %19, label %4, !dbg !669

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2432, !dbg !670
  %6 = load i32, ptr %5, align 4, !dbg !670
  %7 = icmp sgt i32 %6, -1, !dbg !673
  br i1 %7, label %8, label %19, !dbg !674

8:                                                ; preds = %4
    #dbg_value(ptr %0, !560, !DIExpression(), !675)
  %9 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #5, !dbg !678
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !679
    #dbg_value(ptr addrspace(271) %10, !561, !DIExpression(), !675)
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 2420, !dbg !680
  %12 = addrspacecast ptr %11 to ptr addrspace(271), !dbg !681
    #dbg_value(ptr addrspace(271) %12, !562, !DIExpression(), !675)
  tail call void @BtlObjAnim_PromoteLayer(ptr noundef %9) #5, !dbg !682
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %12, i32 12, !dbg !683
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !684
  store i32 %14, ptr addrspace(271) %12, align 4, !dbg !685
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 2624, !dbg !686
  %16 = load i32, ptr addrspace(271) %15, align 4, !dbg !687
  %17 = and i32 %16, -97, !dbg !688
  store i32 %17, ptr addrspace(271) %15, align 4, !dbg !689
  tail call void @BtlChar_ClearFlagRange(ptr noundef nonnull %0, i32 noundef 45, i32 noundef 49) #5, !dbg !690
  tail call void @BtlChar_SetFlag(ptr noundef nonnull %0, i32 noundef 43) #5, !dbg !691
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 2444, !dbg !692
  store i32 0, ptr %18, align 4, !dbg !693
  br label %19, !dbg !694

19:                                               ; preds = %4, %8, %1
  ret void, !dbg !695
}

; Function Attrs: noimplicitfloat
declare !dbg !696 dso_local void @BtlObjAnim_StartBlend(ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_PlaySub(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !699 {
    #dbg_value(ptr %0, !701, !DIExpression(), !707)
    #dbg_value(i32 %1, !702, !DIExpression(), !707)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2432, !dbg !708
  %4 = load i32, ptr %3, align 4, !dbg !708
  %5 = icmp eq i32 %4, %1, !dbg !709
  br i1 %5, label %30, label %6, !dbg !710

6:                                                ; preds = %2
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 2420, !dbg !711
  %8 = addrspacecast ptr %7 to ptr addrspace(271), !dbg !712
    #dbg_value(ptr addrspace(271) %8, !703, !DIExpression(), !713)
  %9 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #5, !dbg !714
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !715
    #dbg_value(ptr addrspace(271) %10, !706, !DIExpression(), !713)
  tail call void @BtlObjAnim_Play(ptr noundef %9, i32 noundef 1, i32 noundef %1, i32 noundef 0) #5, !dbg !716
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 3032, !dbg !717
  %12 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !717
  %13 = addrspacecast ptr addrspace(271) %12 to ptr, !dbg !718
  tail call void @BtlAnim_ApplyTableFlags(ptr noundef %13, i32 noundef %1) #6, !dbg !719
  %14 = load ptr addrspace(271), ptr addrspace(271) %11, align 4, !dbg !720
  %15 = addrspacecast ptr addrspace(271) %14 to ptr, !dbg !721
    #dbg_value(ptr %15, !119, !DIExpression(), !722)
    #dbg_value(i32 poison, !120, !DIExpression(), !722)
  %16 = icmp eq ptr %15, null, !dbg !724
  br i1 %16, label %28, label %17, !dbg !725

17:                                               ; preds = %6
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 12, !dbg !726
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !726
    #dbg_value(i32 %19, !120, !DIExpression(), !722)
  switch i32 %19, label %28 [
    i32 152, label %21
    i32 153, label %26
    i32 120, label %20
  ], !dbg !727

20:                                               ; preds = %17
  br label %21, !dbg !728

21:                                               ; preds = %20, %17
  %22 = phi i32 [ 17, %20 ], [ 16, %17 ]
  %23 = phi i32 [ 46, %20 ], [ 17, %17 ]
  %24 = phi i32 [ 35, %20 ], [ 46, %17 ]
  %25 = phi i32 [ 21, %20 ], [ 47, %17 ]
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %15, i32 noundef %22) #5, !dbg !729
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %15, i32 noundef %23) #5, !dbg !729
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %15, i32 noundef %24) #5, !dbg !729
  br label %26, !dbg !729

26:                                               ; preds = %21, %17
  %27 = phi i32 [ 17, %17 ], [ %25, %21 ]
  tail call void @BtlObjAnim_ClearNodeRot(ptr noundef nonnull %15, i32 noundef %27) #5, !dbg !729
  br label %28, !dbg !730

28:                                               ; preds = %6, %17, %26
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %8, i32 12, !dbg !731
  store i32 %1, ptr addrspace(271) %29, align 4, !dbg !732
  br label %30, !dbg !733

30:                                               ; preds = %28, %2
  ret void, !dbg !734
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_SetUnkC8C(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !735 {
    #dbg_value(ptr %0, !737, !DIExpression(), !739)
    #dbg_value(float %1, !738, !DIExpression(), !739)
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !740
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 3212, !dbg !741
  store float %1, ptr %4, align 4, !dbg !742
  ret void, !dbg !743
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_SetStep(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !744 {
    #dbg_value(ptr %0, !746, !DIExpression(), !748)
    #dbg_value(float %1, !747, !DIExpression(), !748)
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !749
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 3200, !dbg !750
  store float %1, ptr %4, align 4, !dbg !751
  ret void, !dbg !752
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_SetDuration(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !753 {
    #dbg_value(ptr %0, !755, !DIExpression(), !758)
    #dbg_value(float %1, !756, !DIExpression(), !758)
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !759
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 2880, !dbg !760
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !761
    #dbg_value(ptr addrspace(271) %5, !757, !DIExpression(), !758)
  %6 = fcmp olt float %1, 0x3FA1111100000000, !dbg !762
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !764
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !764
  br i1 %6, label %12, label %9, !dbg !765

9:                                                ; preds = %2
  %10 = fmul float %1, 3.000000e+01, !dbg !766
  %11 = fdiv float %8, %10, !dbg !768
  br label %12

12:                                               ; preds = %2, %9
  %13 = phi float [ %11, %9 ], [ %8, %2 ], !dbg !764
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 320, !dbg !764
  store float %13, ptr addrspace(271) %14, align 4, !dbg !764
  ret void, !dbg !769
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_SetObjRate(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !770 {
    #dbg_value(ptr %0, !772, !DIExpression(), !774)
    #dbg_value(float %1, !773, !DIExpression(), !774)
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !775
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 3256, !dbg !776
  store float %1, ptr %4, align 4, !dbg !777
  ret void, !dbg !778
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable
define dso_local void @BtlAnim_SetRate(ptr noundef writeonly captures(none) initializes((2440, 2444)) %0, float noundef %1) local_unnamed_addr #3 !dbg !779 {
    #dbg_value(ptr %0, !781, !DIExpression(), !783)
    #dbg_value(float %1, !782, !DIExpression(), !783)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 2440, !dbg !784
  store float %1, ptr %3, align 4, !dbg !785
  ret void, !dbg !786
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_JumpToEnd(ptr noundef %0) local_unnamed_addr #0 !dbg !787 {
    #dbg_value(ptr %0, !789, !DIExpression(), !791)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !792
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 2880, !dbg !793
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !794
    #dbg_value(ptr addrspace(271) %4, !790, !DIExpression(), !791)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 324, !dbg !795
  store float 0.000000e+00, ptr addrspace(271) %5, align 4, !dbg !796
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 52) #5, !dbg !797
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 49) #5, !dbg !798
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !799
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !800
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 312, !dbg !801
  store float %7, ptr addrspace(271) %8, align 4, !dbg !802
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 316, !dbg !803
  store float %7, ptr addrspace(271) %9, align 4, !dbg !804
  ret void, !dbg !805
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_EnableHandle(ptr noundef %0) local_unnamed_addr #0 !dbg !806 {
    #dbg_value(ptr %0, !808, !DIExpression(), !811)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !812
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 2880, !dbg !813
  %4 = load ptr addrspace(271), ptr %3, align 4, !dbg !814
    #dbg_value(ptr addrspace(271) %4, !809, !DIExpression(), !815)
  %5 = addrspacecast ptr addrspace(271) %4 to ptr, !dbg !816
  tail call void @BtlObjAnim_ZeroRootAxes(ptr noundef %5, i32 noundef 1, i32 noundef 1, i32 noundef 1) #5, !dbg !817
  ret void, !dbg !818
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @BtlAnim_GetId(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !819 {
    #dbg_value(ptr %0, !823, !DIExpression(), !824)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2420, !dbg !825
  %3 = load i32, ptr %2, align 4, !dbg !826
  ret i32 %3, !dbg !827
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @BtlAnim_GetNextId(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !828 {
    #dbg_value(ptr %0, !830, !DIExpression(), !831)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2424, !dbg !832
  %3 = load i32, ptr %2, align 4, !dbg !833
  ret i32 %3, !dbg !834
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @BtlAnim_GetPrevId(ptr noundef readonly captures(none) %0) local_unnamed_addr #4 !dbg !835 {
    #dbg_value(ptr %0, !837, !DIExpression(), !838)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 2428, !dbg !839
  %3 = load i32, ptr %2, align 4, !dbg !840
  ret i32 %3, !dbg !841
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAnim_GetFrame(ptr noundef %0) local_unnamed_addr #0 !dbg !842 {
    #dbg_value(ptr %0, !846, !DIExpression(), !847)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !848
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 3192, !dbg !849
  %4 = load float, ptr %3, align 4, !dbg !850
  ret float %4, !dbg !851
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAnim_GetProgress(ptr noundef %0) local_unnamed_addr #0 !dbg !852 {
    #dbg_value(ptr %0, !854, !DIExpression(), !856)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !857
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 2880, !dbg !858
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !859
    #dbg_value(ptr addrspace(271) %4, !855, !DIExpression(), !856)
  %5 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 312, !dbg !860
  %6 = load float, ptr addrspace(271) %5, align 4, !dbg !860
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 4, !dbg !861
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !861
  %9 = fdiv float %6, %8, !dbg !862
  ret float %9, !dbg !863
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAnim_GetLength(ptr noundef %0) local_unnamed_addr #0 !dbg !864 {
    #dbg_value(ptr %0, !866, !DIExpression(), !867)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !868
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 2884, !dbg !869
  %4 = load float, ptr %3, align 4, !dbg !870
  ret float %4, !dbg !871
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAnim_GetStep(ptr noundef %0) local_unnamed_addr #0 !dbg !872 {
    #dbg_value(ptr %0, !874, !DIExpression(), !875)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !876
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 3200, !dbg !877
  %4 = load float, ptr %3, align 4, !dbg !878
  ret float %4, !dbg !879
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local float @BtlAnim_GetObjRate(ptr noundef %0) local_unnamed_addr #0 !dbg !880 {
    #dbg_value(ptr %0, !882, !DIExpression(), !883)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !884
  %3 = getelementptr inbounds nuw i8, ptr %2, i64 3256, !dbg !885
  %4 = load float, ptr %3, align 4, !dbg !886
  ret float %4, !dbg !887
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef %1) local_unnamed_addr #0 !dbg !888 {
    #dbg_value(ptr %0, !894, !DIExpression(), !899)
    #dbg_value(i64 %1, !895, !DIExpression(), !899)
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !900
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2448, !dbg !901
  %5 = load i32, ptr %4, align 4, !dbg !901
  %6 = icmp sgt i32 %5, 0, !dbg !903
  br i1 %6, label %10, label %7, !dbg !904

7:                                                ; preds = %2
    #dbg_value(i64 %1, !896, !DIExpression(), !905)
  %8 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #5, !dbg !906
    #dbg_value(ptr %8, !898, !DIExpression(), !905)
  %9 = tail call i32 @BtlObjAnim_TestEvent(ptr noundef %8, i64 noundef %1) #5, !dbg !907
  br label %10, !dbg !908

10:                                               ; preds = %2, %7
  %11 = phi i32 [ %9, %7 ], [ 0, %2 ], !dbg !899
  ret i32 %11, !dbg !909
}

; Function Attrs: noimplicitfloat
declare !dbg !910 dso_local i32 @BtlObjAnim_TestEvent(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !913 {
    #dbg_value(ptr %0, !915, !DIExpression(), !919)
    #dbg_value(i32 %1, !916, !DIExpression(), !919)
    #dbg_value(i32 0, !917, !DIExpression(), !919)
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !920
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 2880, !dbg !921
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !922
    #dbg_value(ptr addrspace(271) %5, !918, !DIExpression(), !919)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 328, !dbg !923
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !923
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 324, !dbg !924
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !925
  %10 = fsub float %9, %7, !dbg !926
  store float %10, ptr addrspace(271) %8, align 4, !dbg !927
  %11 = fcmp olt float %10, 0.000000e+00, !dbg !928
  br i1 %11, label %12, label %13, !dbg !930

12:                                               ; preds = %2
  store float 0.000000e+00, ptr addrspace(271) %8, align 4, !dbg !931
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 52) #5, !dbg !933
  br label %14, !dbg !934

13:                                               ; preds = %2
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 52) #5, !dbg !935
  br label %14

14:                                               ; preds = %13, %12
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !937
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !938
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 316, !dbg !939
  store float %16, ptr addrspace(271) %17, align 4, !dbg !940
  %18 = and i32 %1, 1, !dbg !941
  %19 = icmp eq i32 %18, 0, !dbg !943
  br i1 %19, label %23, label %20, !dbg !944

20:                                               ; preds = %14
  %21 = load float, ptr addrspace(271) %8, align 4, !dbg !945
  %22 = fcmp oeq float %21, 0.000000e+00, !dbg !946
  br i1 %22, label %23, label %33, !dbg !947

23:                                               ; preds = %20, %14
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 320, !dbg !948
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !948
  %26 = fadd float %16, %25, !dbg !950
  store float %26, ptr addrspace(271) %15, align 4, !dbg !951
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !952
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !952
  %29 = fadd float %28, 0xBFB9999980000000, !dbg !954
  %30 = fcmp ult float %26, %29, !dbg !955
  br i1 %30, label %33, label %31, !dbg !956

31:                                               ; preds = %23
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 49) #5, !dbg !957
    #dbg_value(i32 1, !917, !DIExpression(), !919)
  %32 = load float, ptr addrspace(271) %27, align 4, !dbg !959
  store float %32, ptr addrspace(271) %15, align 4, !dbg !960
  br label %33, !dbg !961

33:                                               ; preds = %23, %31, %20
  %34 = phi i32 [ 1, %31 ], [ 0, %23 ], [ 0, %20 ], !dbg !919
    #dbg_value(i32 %34, !917, !DIExpression(), !919)
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 2444, !dbg !962
  %36 = load i32, ptr %35, align 4, !dbg !963
  %37 = getelementptr inbounds nuw i8, ptr %0, i64 2448, !dbg !964
  store i32 %36, ptr %37, align 4, !dbg !965
  %38 = load float, ptr addrspace(271) %17, align 4, !dbg !966
  %39 = load float, ptr addrspace(271) %15, align 4, !dbg !968
  %40 = fcmp oeq float %38, %39, !dbg !969
  %41 = add nsw i32 %36, 1, !dbg !970
  %42 = select i1 %40, i32 %41, i32 0, !dbg !970
  store i32 %42, ptr %35, align 4, !dbg !971
  ret i32 %34, !dbg !972
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAnim_AdvanceThen(ptr noundef %0, i32 noundef %1, float noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !973 {
    #dbg_value(ptr %0, !977, !DIExpression(), !982)
    #dbg_value(i32 %1, !978, !DIExpression(), !982)
    #dbg_value(float %2, !979, !DIExpression(), !982)
    #dbg_value(i32 %3, !980, !DIExpression(), !982)
  %5 = tail call i32 @BtlAnim_Advance(ptr noundef %0, i32 noundef %3) #6, !dbg !983
    #dbg_value(i32 %5, !981, !DIExpression(), !982)
  %6 = icmp eq i32 %5, 0, !dbg !984
  br i1 %6, label %10, label %7, !dbg !986

7:                                                ; preds = %4
    #dbg_value(ptr %0, !586, !DIExpression(), !987)
    #dbg_value(i32 %1, !587, !DIExpression(), !987)
    #dbg_value(float %2, !588, !DIExpression(), !987)
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 45) #5, !dbg !990
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 2424, !dbg !991
  store i32 %1, ptr %8, align 4, !dbg !992
    #dbg_value(ptr %0, !417, !DIExpression(), !993)
    #dbg_value(float %2, !422, !DIExpression(), !993)
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 50) #5, !dbg !995
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 2436, !dbg !996
  store float %2, ptr %9, align 4, !dbg !997
  br label %10, !dbg !998

10:                                               ; preds = %7, %4
  ret i32 %5, !dbg !999
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlAnim_AdvanceLoop(ptr noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1000 {
    #dbg_value(ptr %0, !1002, !DIExpression(), !1005)
    #dbg_value(i32 %1, !1003, !DIExpression(), !1005)
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !1006
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 2880, !dbg !1007
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1008
    #dbg_value(ptr addrspace(271) %5, !1004, !DIExpression(), !1005)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 328, !dbg !1009
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !1009
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 324, !dbg !1010
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !1011
  %10 = fsub float %9, %7, !dbg !1012
  store float %10, ptr addrspace(271) %8, align 4, !dbg !1013
  %11 = fcmp olt float %10, 0.000000e+00, !dbg !1014
  br i1 %11, label %12, label %13, !dbg !1016

12:                                               ; preds = %2
  store float 0.000000e+00, ptr addrspace(271) %8, align 4, !dbg !1017
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 52) #5, !dbg !1019
  br label %14, !dbg !1020

13:                                               ; preds = %2
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 52) #5, !dbg !1021
  br label %14

14:                                               ; preds = %13, %12
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !1023
  %16 = load float, ptr addrspace(271) %15, align 4, !dbg !1024
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 316, !dbg !1025
  store float %16, ptr addrspace(271) %17, align 4, !dbg !1026
  %18 = and i32 %1, 1, !dbg !1027
  %19 = icmp eq i32 %18, 0, !dbg !1029
  br i1 %19, label %23, label %20, !dbg !1030

20:                                               ; preds = %14
  %21 = load float, ptr addrspace(271) %8, align 4, !dbg !1031
  %22 = fcmp oeq float %21, 0.000000e+00, !dbg !1032
  br i1 %22, label %23, label %32, !dbg !1033

23:                                               ; preds = %20, %14
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 320, !dbg !1034
  %25 = load float, ptr addrspace(271) %24, align 4, !dbg !1034
  %26 = fadd float %16, %25, !dbg !1036
  store float %26, ptr addrspace(271) %15, align 4, !dbg !1037
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1038
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !1038
  %29 = fadd float %28, 0xBFB9999980000000, !dbg !1040
  %30 = fcmp ult float %26, %29, !dbg !1041
  br i1 %30, label %32, label %31, !dbg !1042

31:                                               ; preds = %23
  store float 0.000000e+00, ptr addrspace(271) %15, align 4, !dbg !1043
  br label %32, !dbg !1045

32:                                               ; preds = %23, %31, %20
  %33 = getelementptr inbounds nuw i8, ptr %0, i64 2444, !dbg !1046
  %34 = load i32, ptr %33, align 4, !dbg !1047
  %35 = getelementptr inbounds nuw i8, ptr %0, i64 2448, !dbg !1048
  store i32 %34, ptr %35, align 4, !dbg !1049
  %36 = load float, ptr addrspace(271) %17, align 4, !dbg !1050
  %37 = load float, ptr addrspace(271) %15, align 4, !dbg !1052
  %38 = fcmp oeq float %36, %37, !dbg !1053
  %39 = add nsw i32 %34, 1, !dbg !1054
  %40 = select i1 %38, i32 %39, i32 0, !dbg !1054
  store i32 %40, ptr %33, align 4, !dbg !1055
  ret void, !dbg !1056
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAnim_PassedRatio(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !1057 {
    #dbg_value(ptr %0, !1061, !DIExpression(), !1065)
    #dbg_value(float %1, !1062, !DIExpression(), !1065)
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !1066
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 2880, !dbg !1067
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1068
    #dbg_value(ptr addrspace(271) %5, !1063, !DIExpression(), !1065)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1069
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !1069
  %8 = fmul float %1, %7, !dbg !1070
    #dbg_value(float %8, !1064, !DIExpression(), !1065)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !1071
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !1071
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 316, !dbg !1073
  %12 = load float, ptr addrspace(271) %11, align 4, !dbg !1073
  %13 = fcmp ult float %10, %12, !dbg !1074
  %14 = fcmp ole float %12, %8, !dbg !1075
  %15 = fcmp olt float %8, %10
  br i1 %13, label %18, label %16, !dbg !1076

16:                                               ; preds = %2
  %17 = and i1 %15, %14, !dbg !1077
  br i1 %17, label %21, label %20, !dbg !1077

18:                                               ; preds = %2
  %19 = or i1 %15, %14, !dbg !1080
  br i1 %19, label %21, label %20, !dbg !1080

20:                                               ; preds = %18, %16
  br label %21, !dbg !1083

21:                                               ; preds = %18, %16, %20
  %22 = phi i32 [ 1, %16 ], [ 0, %20 ], [ 1, %18 ], !dbg !1065
  ret i32 %22, !dbg !1084
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAnim_PassedFrame(ptr noundef %0, float noundef %1) local_unnamed_addr #0 !dbg !1085 {
    #dbg_value(ptr %0, !1087, !DIExpression(), !1090)
    #dbg_value(float %1, !1088, !DIExpression(), !1090)
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !1091
  %4 = getelementptr inbounds nuw i8, ptr %3, i64 2880, !dbg !1092
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1093
    #dbg_value(ptr addrspace(271) %5, !1089, !DIExpression(), !1090)
  %6 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 312, !dbg !1094
  %7 = load float, ptr addrspace(271) %6, align 4, !dbg !1094
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 316, !dbg !1096
  %9 = load float, ptr addrspace(271) %8, align 4, !dbg !1096
  %10 = fcmp ult float %7, %9, !dbg !1097
  %11 = fcmp ole float %9, %1, !dbg !1098
  %12 = fcmp olt float %1, %7
  br i1 %10, label %15, label %13, !dbg !1099

13:                                               ; preds = %2
  %14 = and i1 %12, %11, !dbg !1100
  br i1 %14, label %18, label %17, !dbg !1100

15:                                               ; preds = %2
  %16 = or i1 %12, %11, !dbg !1103
  br i1 %16, label %18, label %17, !dbg !1103

17:                                               ; preds = %15, %13
  br label %18, !dbg !1106

18:                                               ; preds = %15, %13, %17
  %19 = phi i32 [ 1, %13 ], [ 0, %17 ], [ 1, %15 ], !dbg !1090
  ret i32 %19, !dbg !1107
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAnim_InRatioRange(ptr noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !1108 {
    #dbg_value(ptr %0, !1112, !DIExpression(), !1116)
    #dbg_value(float %1, !1113, !DIExpression(), !1116)
    #dbg_value(float %2, !1114, !DIExpression(), !1116)
  %4 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !1117
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 2884, !dbg !1118
  %6 = load float, ptr %5, align 4, !dbg !1119
    #dbg_value(float %6, !1115, !DIExpression(), !1116)
  %7 = fmul float %1, %6, !dbg !1120
  %8 = fmul float %2, %6, !dbg !1121
    #dbg_value(ptr %0, !1122, !DIExpression(), !1128)
    #dbg_value(float %7, !1125, !DIExpression(), !1128)
    #dbg_value(float %8, !1126, !DIExpression(), !1128)
  %9 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !1130
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 2880, !dbg !1131
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !1132
    #dbg_value(ptr addrspace(271) %11, !1127, !DIExpression(), !1128)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 312, !dbg !1133
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !1133
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 316, !dbg !1135
  %15 = load float, ptr addrspace(271) %14, align 4, !dbg !1135
  %16 = fcmp ult float %13, %15, !dbg !1136
  %17 = fcmp ugt float %15, %8, !dbg !1137
  %18 = fcmp ugt float %7, %13
  br i1 %16, label %21, label %19, !dbg !1138

19:                                               ; preds = %3
  %20 = or i1 %18, %17, !dbg !1139
  br i1 %20, label %23, label %24, !dbg !1139

21:                                               ; preds = %3
  %22 = and i1 %18, %17, !dbg !1142
  br i1 %22, label %23, label %24, !dbg !1142

23:                                               ; preds = %21, %19
  br label %24, !dbg !1145

24:                                               ; preds = %19, %21, %23
  %25 = phi i32 [ 1, %19 ], [ 0, %23 ], [ 1, %21 ], !dbg !1128
  ret i32 %25, !dbg !1146
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAnim_InFrameRange(ptr noundef %0, float noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !1123 {
    #dbg_value(ptr %0, !1122, !DIExpression(), !1147)
    #dbg_value(float %1, !1125, !DIExpression(), !1147)
    #dbg_value(float %2, !1126, !DIExpression(), !1147)
  %4 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #5, !dbg !1148
  %5 = getelementptr inbounds nuw i8, ptr %4, i64 2880, !dbg !1149
  %6 = addrspacecast ptr %5 to ptr addrspace(271), !dbg !1150
    #dbg_value(ptr addrspace(271) %6, !1127, !DIExpression(), !1147)
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 312, !dbg !1151
  %8 = load float, ptr addrspace(271) %7, align 4, !dbg !1151
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %6, i32 316, !dbg !1152
  %10 = load float, ptr addrspace(271) %9, align 4, !dbg !1152
  %11 = fcmp ult float %8, %10, !dbg !1153
  %12 = fcmp ugt float %10, %2, !dbg !1154
  %13 = fcmp ugt float %1, %8
  br i1 %11, label %16, label %14, !dbg !1155

14:                                               ; preds = %3
  %15 = or i1 %13, %12, !dbg !1156
  br i1 %15, label %18, label %19, !dbg !1156

16:                                               ; preds = %3
  %17 = and i1 %13, %12, !dbg !1157
  br i1 %17, label %18, label %19, !dbg !1157

18:                                               ; preds = %16, %14
  br label %19, !dbg !1158

19:                                               ; preds = %16, %14, %18
  %20 = phi i32 [ 1, %14 ], [ 0, %18 ], [ 1, %16 ], !dbg !1147
  ret i32 %20, !dbg !1159
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAnim_IsNew(ptr noundef %0) local_unnamed_addr #0 !dbg !1160 {
    #dbg_value(ptr %0, !1162, !DIExpression(), !1163)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 43) #5, !dbg !1164
  %3 = icmp ne i32 %2, 0, !dbg !1165
  %4 = zext i1 %3 to i32, !dbg !1166
  ret i32 %4, !dbg !1167
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlAnim_WasNew(ptr noundef %0) local_unnamed_addr #0 !dbg !1168 {
    #dbg_value(ptr %0, !1170, !DIExpression(), !1171)
  %2 = tail call i32 @BtlChar_TestPrevFlag(ptr noundef %0, i32 noundef 43) #5, !dbg !1172
  %3 = icmp ne i32 %2, 0, !dbg !1173
  %4 = zext i1 %3 to i32, !dbg !1174
  ret i32 %4, !dbg !1175
}

; Function Attrs: noimplicitfloat
declare !dbg !1176 dso_local i32 @BtlChar_TestPrevFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: write) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #6 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!0}
!llvm.module.flags = !{!7, !8, !9, !10, !11, !12, !13}
!llvm.ident = !{!14}

!0 = distinct !DICompileUnit(language: DW_LANG_C89, file: !1, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !2, splitDebugInlining: false, nameTableKind: None)
!1 = !DIFile(filename: "/tmp/bt3-regresiones-010510/src/battle/btl_char_status_anim.c", directory: "/tmp/bt3-regresiones-010510")
!2 = !{!3}
!3 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !4, size: 32)
!4 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !5, line: 17, baseType: !6)
!5 = !DIFile(filename: "port/include/port_compat.h", directory: "/tmp/bt3-regresiones-010510")
!6 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!7 = !{i32 7, !"Dwarf Version", i32 4}
!8 = !{i32 2, !"Debug Info Version", i32 3}
!9 = !{i32 1, !"wchar_size", i32 2}
!10 = !{i32 8, !"PIC Level", i32 2}
!11 = !{i32 7, !"uwtable", i32 2}
!12 = !{i32 1, !"MaxTLSAlign", i32 65536}
!13 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!14 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!15 = distinct !DISubprogram(name: "BtlAnim_ApplyTableFlags", scope: !16, file: !16, line: 45, type: !17, scopeLine: 45, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !20, keyInstructions: true)
!16 = !DIFile(filename: "src/battle/btl_char_status_anim.c", directory: "/tmp/bt3-regresiones-010510")
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19, !4}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !{!21, !22}
!21 = !DILocalVariable(name: "handle", arg: 1, scope: !15, file: !16, line: 45, type: !19)
!22 = !DILocalVariable(name: "anim", arg: 2, scope: !15, file: !16, line: 45, type: !4)
!23 = !DILocation(line: 0, scope: !15)
!24 = !DILocation(line: 46, column: 16, scope: !25, atomGroup: 1, atomRank: 2)
!25 = distinct !DILexicalBlock(scope: !15, file: !16, line: 46, column: 9)
!26 = !DILocation(line: 46, column: 16, scope: !25, atomGroup: 1, atomRank: 1)
!27 = !DILocalVariable(name: "anim", arg: 1, scope: !28, file: !16, line: 343, type: !31)
!28 = distinct !DISubprogram(name: "BtlAnim_GetFlags", scope: !16, file: !16, line: 343, type: !29, scopeLine: 343, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !33, keyInstructions: true)
!29 = !DISubroutineType(types: !30)
!30 = !{!31, !31}
!31 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !5, line: 18, baseType: !32)
!32 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!33 = !{!27, !34, !48}
!34 = !DILocalVariable(name: "roster", scope: !28, file: !16, line: 344, type: !35)
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 32)
!36 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlStatRoster", file: !37, line: 148, baseType: !38)
!37 = !DIFile(filename: "include/battle/btl_char_status.h", directory: "/tmp/bt3-regresiones-010510")
!38 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlStatRoster", file: !37, line: 145, size: 288, elements: !39)
!39 = !{!40, !46}
!40 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !38, file: !37, line: 146, baseType: !41, size: 256)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 256, elements: !44)
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !5, line: 14, baseType: !43)
!43 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!44 = !{!45}
!45 = !DISubrange(count: 32)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "animFlags", scope: !38, file: !37, line: 147, baseType: !47, size: 32, offset: 256)
!47 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !31, size: 32)
!48 = !DILocalVariable(name: "tbl", scope: !28, file: !16, line: 345, type: !47)
!49 = !DILocation(line: 0, scope: !28, inlinedAt: !50)
!50 = distinct !DILocation(line: 48, column: 17, scope: !51)
!51 = distinct !DILexicalBlock(scope: !52, file: !16, line: 48, column: 17)
!52 = distinct !DILexicalBlock(scope: !53, file: !16, line: 47, column: 12)
!53 = distinct !DILexicalBlock(scope: !25, file: !16, line: 46, column: 22)
!54 = !DILocation(line: 344, column: 45, scope: !28, inlinedAt: !50, atomGroup: 1, atomRank: 2)
!55 = !DILocation(line: 347, column: 16, scope: !56, inlinedAt: !50, atomGroup: 2, atomRank: 2)
!56 = distinct !DILexicalBlock(scope: !28, file: !16, line: 347, column: 9)
!57 = !DILocation(line: 347, column: 16, scope: !56, inlinedAt: !50, atomGroup: 2, atomRank: 1)
!58 = !DILocation(line: 350, column: 19, scope: !28, inlinedAt: !50)
!59 = !DILocation(line: 350, column: 19, scope: !28, inlinedAt: !50, atomGroup: 4, atomRank: 2)
!60 = !DILocation(line: 351, column: 13, scope: !61, inlinedAt: !50, atomGroup: 5, atomRank: 2)
!61 = distinct !DILexicalBlock(scope: !28, file: !16, line: 351, column: 9)
!62 = !DILocation(line: 351, column: 13, scope: !61, inlinedAt: !50, atomGroup: 5, atomRank: 1)
!63 = !DILocation(line: 357, column: 12, scope: !28, inlinedAt: !50)
!64 = !DILocation(line: 357, column: 12, scope: !28, inlinedAt: !50, atomGroup: 9, atomRank: 2)
!65 = !DILocation(line: 48, column: 40, scope: !51)
!66 = !DILocation(line: 48, column: 40, scope: !51, atomGroup: 2, atomRank: 2)
!67 = !DILocation(line: 48, column: 40, scope: !51, atomGroup: 2, atomRank: 1)
!68 = !DILocation(line: 49, column: 17, scope: !69)
!69 = distinct !DILexicalBlock(scope: !51, file: !16, line: 48, column: 54)
!70 = !DILocation(line: 50, column: 13, scope: !69)
!71 = !DILocation(line: 0, scope: !28, inlinedAt: !72)
!72 = distinct !DILocation(line: 50, column: 24, scope: !73)
!73 = distinct !DILexicalBlock(scope: !51, file: !16, line: 50, column: 24)
!74 = !DILocation(line: 357, column: 12, scope: !28, inlinedAt: !72)
!75 = !DILocation(line: 357, column: 12, scope: !28, inlinedAt: !72, atomGroup: 9, atomRank: 2)
!76 = !DILocation(line: 50, column: 47, scope: !73, atomGroup: 3, atomRank: 2)
!77 = !DILocation(line: 50, column: 47, scope: !73, atomGroup: 3, atomRank: 1)
!78 = !DILocation(line: 51, column: 17, scope: !79)
!79 = distinct !DILexicalBlock(scope: !73, file: !16, line: 50, column: 61)
!80 = !DILocation(line: 0, scope: !28, inlinedAt: !81)
!81 = distinct !DILocation(line: 52, column: 21, scope: !82)
!82 = distinct !DILexicalBlock(scope: !79, file: !16, line: 52, column: 21)
!83 = !DILocation(line: 344, column: 45, scope: !28, inlinedAt: !81, atomGroup: 1, atomRank: 2)
!84 = !DILocation(line: 347, column: 16, scope: !56, inlinedAt: !81, atomGroup: 2, atomRank: 2)
!85 = !DILocation(line: 347, column: 16, scope: !56, inlinedAt: !81, atomGroup: 2, atomRank: 1)
!86 = !DILocation(line: 350, column: 19, scope: !28, inlinedAt: !81)
!87 = !DILocation(line: 350, column: 19, scope: !28, inlinedAt: !81, atomGroup: 4, atomRank: 2)
!88 = !DILocation(line: 351, column: 13, scope: !61, inlinedAt: !81, atomGroup: 5, atomRank: 2)
!89 = !DILocation(line: 351, column: 13, scope: !61, inlinedAt: !81, atomGroup: 5, atomRank: 1)
!90 = !DILocation(line: 357, column: 12, scope: !28, inlinedAt: !81)
!91 = !DILocation(line: 357, column: 12, scope: !28, inlinedAt: !81, atomGroup: 9, atomRank: 2)
!92 = !DILocation(line: 52, column: 44, scope: !82)
!93 = !DILocation(line: 52, column: 44, scope: !82, atomGroup: 4, atomRank: 2)
!94 = !DILocation(line: 52, column: 44, scope: !82, atomGroup: 4, atomRank: 1)
!95 = !DILocation(line: 53, column: 21, scope: !96)
!96 = distinct !DILexicalBlock(scope: !82, file: !16, line: 52, column: 58)
!97 = !DILocation(line: 54, column: 17, scope: !96)
!98 = !DILocation(line: 58, column: 1, scope: !15, atomGroup: 5, atomRank: 1)
!99 = !DILocation(line: 0, scope: !28)
!100 = !DILocation(line: 344, column: 45, scope: !28, atomGroup: 1, atomRank: 2)
!101 = !DILocation(line: 347, column: 16, scope: !56, atomGroup: 2, atomRank: 2)
!102 = !DILocation(line: 347, column: 16, scope: !56, atomGroup: 2, atomRank: 1)
!103 = !DILocation(line: 350, column: 19, scope: !28)
!104 = !DILocation(line: 350, column: 19, scope: !28, atomGroup: 4, atomRank: 2)
!105 = !DILocation(line: 351, column: 13, scope: !61, atomGroup: 5, atomRank: 2)
!106 = !DILocation(line: 351, column: 13, scope: !61, atomGroup: 5, atomRank: 1)
!107 = !DILocation(line: 357, column: 12, scope: !28)
!108 = !DILocation(line: 357, column: 12, scope: !28, atomGroup: 9, atomRank: 2)
!109 = !DILocation(line: 357, column: 5, scope: !28, atomGroup: 9, atomRank: 1)
!110 = !DILocation(line: 358, column: 1, scope: !28, atomGroup: 10, atomRank: 1)
!111 = !DISubprogram(name: "BtlObjAnim_ZeroRootAxes", scope: !16, file: !16, line: 32, type: !112, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!112 = !DISubroutineType(types: !113)
!113 = !{null, !19, !4, !4, !4}
!114 = !DISubprogram(name: "BtlObjAnim_RebaseRoot", scope: !16, file: !16, line: 33, type: !115, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!115 = !DISubroutineType(types: !116)
!116 = !{null, !19}
!117 = distinct !DISubprogram(name: "BtlAnim_HideModelNodes", scope: !16, file: !16, line: 61, type: !17, scopeLine: 61, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !118, keyInstructions: true)
!118 = !{!119, !120}
!119 = !DILocalVariable(name: "handle", arg: 1, scope: !117, file: !16, line: 61, type: !19)
!120 = !DILocalVariable(name: "model", arg: 2, scope: !117, file: !16, line: 61, type: !4)
!121 = !DILocation(line: 0, scope: !117)
!122 = !DILocation(line: 62, column: 16, scope: !123, atomGroup: 1, atomRank: 2)
!123 = distinct !DILexicalBlock(scope: !117, file: !16, line: 62, column: 9)
!124 = !DILocation(line: 62, column: 16, scope: !123, atomGroup: 1, atomRank: 1)
!125 = !DILocation(line: 64, column: 13, scope: !126, atomGroup: 2, atomRank: 1)
!126 = distinct !DILexicalBlock(scope: !127, file: !16, line: 63, column: 12)
!127 = distinct !DILexicalBlock(scope: !123, file: !16, line: 62, column: 22)
!128 = !DILocation(line: 79, column: 21, scope: !129, atomGroup: 5, atomRank: 1)
!129 = distinct !DILexicalBlock(scope: !126, file: !16, line: 64, column: 28)
!130 = !DILocation(line: 0, scope: !129)
!131 = !DILocation(line: 83, column: 1, scope: !117, atomGroup: 6, atomRank: 1)
!132 = !DISubprogram(name: "BtlObjAnim_ClearNodeRot", scope: !16, file: !16, line: 34, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!133 = distinct !DISubprogram(name: "BtlAnim_HideModelNode10", scope: !16, file: !16, line: 86, type: !17, scopeLine: 86, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !134, keyInstructions: true)
!134 = !{!135, !136}
!135 = !DILocalVariable(name: "handle", arg: 1, scope: !133, file: !16, line: 86, type: !19)
!136 = !DILocalVariable(name: "model", arg: 2, scope: !133, file: !16, line: 86, type: !4)
!137 = !DILocation(line: 0, scope: !133)
!138 = !DILocation(line: 87, column: 16, scope: !139, atomGroup: 1, atomRank: 2)
!139 = distinct !DILexicalBlock(scope: !133, file: !16, line: 87, column: 9)
!140 = !DILocation(line: 87, column: 16, scope: !139, atomGroup: 1, atomRank: 1)
!141 = !DILocation(line: 90, column: 17, scope: !142)
!142 = distinct !DILexicalBlock(scope: !143, file: !16, line: 89, column: 32)
!143 = distinct !DILexicalBlock(scope: !144, file: !16, line: 89, column: 17)
!144 = distinct !DILexicalBlock(scope: !145, file: !16, line: 88, column: 12)
!145 = distinct !DILexicalBlock(scope: !139, file: !16, line: 87, column: 22)
!146 = !DILocation(line: 91, column: 13, scope: !142)
!147 = !DILocation(line: 94, column: 1, scope: !133, atomGroup: 3, atomRank: 1)
!148 = distinct !DISubprogram(name: "BtlAnim_Play", scope: !16, file: !16, line: 97, type: !149, scopeLine: 97, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !223, keyInstructions: true)
!149 = !DISubroutineType(types: !150)
!150 = !{null, !151, !4, !173}
!151 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !152, size: 64)
!152 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlStatChr", file: !37, line: 142, baseType: !153)
!153 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlStatChr", file: !37, line: 124, size: 45056, elements: !154)
!154 = !{!155, !159, !160, !164, !172, !175, !176, !177, !178, !182, !183, !184, !188, !192, !193, !197, !219}
!155 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !153, file: !37, line: 125, baseType: !156, size: 96)
!156 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 96, elements: !157)
!157 = !{!158}
!158 = !DISubrange(count: 12)
!159 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !153, file: !37, line: 126, baseType: !4, size: 32, offset: 96)
!160 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !153, file: !37, line: 127, baseType: !161, size: 19232, offset: 128)
!161 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 19232, elements: !162)
!162 = !{!163}
!163 = !DISubrange(count: 2404)
!164 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !153, file: !37, line: 128, baseType: !165, size: 128, offset: 19360)
!165 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAnimIds", file: !37, line: 80, baseType: !166)
!166 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAnimIds", file: !37, line: 75, size: 128, elements: !167)
!167 = !{!168, !169, !170, !171}
!168 = !DIDerivedType(tag: DW_TAG_member, name: "cur", scope: !166, file: !37, line: 76, baseType: !4, size: 32)
!169 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !166, file: !37, line: 77, baseType: !4, size: 32, offset: 32)
!170 = !DIDerivedType(tag: DW_TAG_member, name: "prev", scope: !166, file: !37, line: 78, baseType: !4, size: 32, offset: 64)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "sub", scope: !166, file: !37, line: 79, baseType: !4, size: 32, offset: 96)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "blendTime", scope: !153, file: !37, line: 129, baseType: !173, size: 32, offset: 19488)
!173 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !5, line: 21, baseType: !174)
!174 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!175 = !DIDerivedType(tag: DW_TAG_member, name: "animRate", scope: !153, file: !37, line: 130, baseType: !173, size: 32, offset: 19520)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "stall", scope: !153, file: !37, line: 131, baseType: !4, size: 32, offset: 19552)
!177 = !DIDerivedType(tag: DW_TAG_member, name: "prevStall", scope: !153, file: !37, line: 132, baseType: !4, size: 32, offset: 19584)
!178 = !DIDerivedType(tag: DW_TAG_member, name: "unk994", scope: !153, file: !37, line: 133, baseType: !179, size: 9440, offset: 19616)
!179 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 9440, elements: !180)
!180 = !{!181}
!181 = !DISubrange(count: 1180)
!182 = !DIDerivedType(tag: DW_TAG_member, name: "kind2On", scope: !153, file: !37, line: 134, baseType: !4, size: 32, offset: 29056)
!183 = !DIDerivedType(tag: DW_TAG_member, name: "kind3On", scope: !153, file: !37, line: 135, baseType: !4, size: 32, offset: 29088)
!184 = !DIDerivedType(tag: DW_TAG_member, name: "slotOn", scope: !153, file: !37, line: 136, baseType: !185, size: 64, offset: 29120)
!185 = !DICompositeType(tag: DW_TAG_array_type, baseType: !4, size: 64, elements: !186)
!186 = !{!187}
!187 = !DISubrange(count: 2)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "unkE40", scope: !153, file: !37, line: 137, baseType: !189, size: 1312, offset: 29184)
!189 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 1312, elements: !190)
!190 = !{!191}
!191 = !DISubrange(count: 164)
!192 = !DIDerivedType(tag: DW_TAG_member, name: "unkEE4", scope: !153, file: !37, line: 138, baseType: !4, size: 32, offset: 30496)
!193 = !DIDerivedType(tag: DW_TAG_member, name: "unkEE8", scope: !153, file: !37, line: 139, baseType: !194, size: 832, offset: 30528)
!194 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 832, elements: !195)
!195 = !{!196}
!196 = !DISubrange(count: 104)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "stat", scope: !153, file: !37, line: 140, baseType: !198, size: 768, offset: 31360)
!198 = !DICompositeType(tag: DW_TAG_array_type, baseType: !199, size: 768, elements: !217)
!199 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlStatMod", file: !37, line: 43, baseType: !200)
!200 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlStatMod", file: !37, line: 33, size: 192, elements: !201)
!201 = !{!202, !206, !207, !208, !209, !210, !211, !212, !216}
!202 = !DIDerivedType(tag: DW_TAG_member, name: "base", scope: !200, file: !37, line: 34, baseType: !203, size: 16)
!203 = !DICompositeType(tag: DW_TAG_array_type, baseType: !204, size: 16, elements: !186)
!204 = !DIDerivedType(tag: DW_TAG_typedef, name: "s8", file: !5, line: 13, baseType: !205)
!205 = !DIBasicType(name: "signed char", size: 8, encoding: DW_ATE_signed_char)
!206 = !DIDerivedType(tag: DW_TAG_member, name: "timed", scope: !200, file: !37, line: 35, baseType: !203, size: 16, offset: 16)
!207 = !DIDerivedType(tag: DW_TAG_member, name: "untilA", scope: !200, file: !37, line: 36, baseType: !203, size: 16, offset: 32)
!208 = !DIDerivedType(tag: DW_TAG_member, name: "untilB", scope: !200, file: !37, line: 37, baseType: !203, size: 16, offset: 48)
!209 = !DIDerivedType(tag: DW_TAG_member, name: "untilC", scope: !200, file: !37, line: 38, baseType: !203, size: 16, offset: 64)
!210 = !DIDerivedType(tag: DW_TAG_member, name: "penalty", scope: !200, file: !37, line: 39, baseType: !203, size: 16, offset: 80)
!211 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !200, file: !37, line: 40, baseType: !204, size: 8, offset: 96)
!212 = !DIDerivedType(tag: DW_TAG_member, name: "unkD", scope: !200, file: !37, line: 41, baseType: !213, size: 24, offset: 104)
!213 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 24, elements: !214)
!214 = !{!215}
!215 = !DISubrange(count: 3)
!216 = !DIDerivedType(tag: DW_TAG_member, name: "timer", scope: !200, file: !37, line: 42, baseType: !185, size: 64, offset: 128)
!217 = !{!218}
!218 = !DISubrange(count: 4)
!219 = !DIDerivedType(tag: DW_TAG_member, name: "unkFB0", scope: !153, file: !37, line: 141, baseType: !220, size: 12928, offset: 32128)
!220 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 12928, elements: !221)
!221 = !{!222}
!222 = !DISubrange(count: 1616)
!223 = !{!224, !225, !226, !227, !229, !272, !273, !275, !279, !281, !282, !285, !286, !288, !289}
!224 = !DILocalVariable(name: "chr", arg: 1, scope: !148, file: !16, line: 97, type: !151)
!225 = !DILocalVariable(name: "anim", arg: 2, scope: !148, file: !16, line: 97, type: !4)
!226 = !DILocalVariable(name: "blend", arg: 3, scope: !148, file: !16, line: 97, type: !173)
!227 = !DILocalVariable(name: "ids", scope: !148, file: !16, line: 98, type: !228)
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !165, size: 32)
!229 = !DILocalVariable(name: "obj", scope: !148, file: !16, line: 99, type: !230)
!230 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !231, size: 32)
!231 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlStatObj", file: !37, line: 107, baseType: !232)
!232 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlStatObj", file: !37, line: 100, size: 26080, elements: !233)
!233 = !{!234, !235, !236, !240, !241, !245}
!234 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !232, file: !37, line: 101, baseType: !156, size: 96)
!235 = !DIDerivedType(tag: DW_TAG_member, name: "model", scope: !232, file: !37, line: 102, baseType: !4, size: 32, offset: 96)
!236 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !232, file: !37, line: 103, baseType: !237, size: 20864, offset: 128)
!237 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 20864, elements: !238)
!238 = !{!239}
!239 = !DISubrange(count: 2608)
!240 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !232, file: !37, line: 104, baseType: !31, size: 32, offset: 20992)
!241 = !DIDerivedType(tag: DW_TAG_member, name: "unkA44", scope: !232, file: !37, line: 105, baseType: !242, size: 2016, offset: 21024)
!242 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 2016, elements: !243)
!243 = !{!244}
!244 = !DISubrange(count: 252)
!245 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !232, file: !37, line: 106, baseType: !246, size: 3040, offset: 23040)
!246 = !DIDerivedType(tag: DW_TAG_typedef, name: "BtlAnimObj", file: !37, line: 97, baseType: !247)
!247 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "BtlAnimObj", file: !37, line: 83, size: 3040, elements: !248)
!248 = !{!249, !251, !252, !256, !257, !261, !262, !263, !264, !265, !266, !267, !271}
!249 = !DIDerivedType(tag: DW_TAG_member, name: "handle", scope: !247, file: !37, line: 84, baseType: !250, size: 32)
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!251 = !DIDerivedType(tag: DW_TAG_member, name: "length", scope: !247, file: !37, line: 85, baseType: !173, size: 32, offset: 32)
!252 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !247, file: !37, line: 86, baseType: !253, size: 1152, offset: 64)
!253 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 1152, elements: !254)
!254 = !{!255}
!255 = !DISubrange(count: 144)
!256 = !DIDerivedType(tag: DW_TAG_member, name: "subHandle", scope: !247, file: !37, line: 87, baseType: !250, size: 32, offset: 1216)
!257 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !247, file: !37, line: 88, baseType: !258, size: 1248, offset: 1248)
!258 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 1248, elements: !259)
!259 = !{!260}
!260 = !DISubrange(count: 156)
!261 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !247, file: !37, line: 89, baseType: !173, size: 32, offset: 2496)
!262 = !DIDerivedType(tag: DW_TAG_member, name: "prevFrame", scope: !247, file: !37, line: 90, baseType: !173, size: 32, offset: 2528)
!263 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !247, file: !37, line: 91, baseType: !173, size: 32, offset: 2560)
!264 = !DIDerivedType(tag: DW_TAG_member, name: "blend", scope: !247, file: !37, line: 92, baseType: !173, size: 32, offset: 2592)
!265 = !DIDerivedType(tag: DW_TAG_member, name: "blendStep", scope: !247, file: !37, line: 93, baseType: !173, size: 32, offset: 2624)
!266 = !DIDerivedType(tag: DW_TAG_member, name: "unk14C", scope: !247, file: !37, line: 94, baseType: !173, size: 32, offset: 2656)
!267 = !DIDerivedType(tag: DW_TAG_member, name: "unk150", scope: !247, file: !37, line: 95, baseType: !268, size: 320, offset: 2688)
!268 = !DICompositeType(tag: DW_TAG_array_type, baseType: !42, size: 320, elements: !269)
!269 = !{!270}
!270 = !DISubrange(count: 40)
!271 = !DIDerivedType(tag: DW_TAG_member, name: "rate", scope: !247, file: !37, line: 96, baseType: !173, size: 32, offset: 3008)
!272 = !DILocalVariable(name: "n", scope: !148, file: !16, line: 100, type: !4)
!273 = !DILocalVariable(name: "donor", scope: !274, file: !16, line: 103, type: !6)
!274 = distinct !DILexicalBlock(scope: !148, file: !16, line: 103, column: 5)
!275 = !DILocalVariable(name: "__r2l1", scope: !276, file: !16, line: 105, type: !4)
!276 = distinct !DILexicalBlock(scope: !277, file: !16, line: 105, column: 8)
!277 = distinct !DILexicalBlock(scope: !278, file: !16, line: 104, column: 43)
!278 = distinct !DILexicalBlock(scope: !274, file: !16, line: 104, column: 9)
!279 = !DILocalVariable(name: "__r2l2", scope: !276, file: !16, line: 105, type: !280)
!280 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !231, size: 64)
!281 = !DILocalVariable(name: "__r2l3", scope: !276, file: !16, line: 105, type: !230)
!282 = !DILocalVariable(name: "arg", scope: !283, file: !16, line: 111, type: !4)
!283 = distinct !DILexicalBlock(scope: !284, file: !16, line: 110, column: 46)
!284 = distinct !DILexicalBlock(scope: !148, file: !16, line: 110, column: 9)
!285 = !DILocalVariable(name: "obj2", scope: !283, file: !16, line: 112, type: !230)
!286 = !DILocalVariable(name: "partner", scope: !287, file: !16, line: 121, type: !4)
!287 = distinct !DILexicalBlock(scope: !283, file: !16, line: 119, column: 9)
!288 = !DILocalVariable(name: "donor", scope: !287, file: !16, line: 124, type: !230)
!289 = !DILabel(scope: !148, name: "story_motion_started", file: !16, line: 136, column: 1)
!290 = !DILocation(line: 0, scope: !148)
!291 = !DILocation(line: 98, column: 45, scope: !148, atomGroup: 1, atomRank: 3)
!292 = !DILocation(line: 98, column: 39, scope: !148, atomGroup: 1, atomRank: 2)
!293 = !DILocation(line: 99, column: 39, scope: !148, atomGroup: 2, atomRank: 3)
!294 = !DILocation(line: 99, column: 39, scope: !148, atomGroup: 2, atomRank: 2)
!295 = !DILocation(line: 103, column: 76, scope: !274)
!296 = !DILocation(line: 103, column: 54, scope: !274, atomGroup: 3, atomRank: 2)
!297 = !DILocation(line: 0, scope: !274)
!298 = !DILocation(line: 104, column: 14, scope: !278, atomGroup: 4, atomRank: 2)
!299 = !DILocation(line: 104, column: 17, scope: !278, atomGroup: 4, atomRank: 1)
!300 = !DILocation(line: 0, scope: !276)
!301 = !DILocation(line: 105, column: 76, scope: !276)
!302 = !DILocation(line: 105, column: 61, scope: !276, atomGroup: 8, atomRank: 2)
!303 = !DILocation(line: 105, column: 126, scope: !276)
!304 = !DILocation(line: 0, scope: !28, inlinedAt: !305)
!305 = distinct !DILocation(line: 106, column: 10, scope: !306)
!306 = distinct !DILexicalBlock(scope: !277, file: !16, line: 106, column: 10)
!307 = !DILocation(line: 344, column: 45, scope: !28, inlinedAt: !305, atomGroup: 1, atomRank: 2)
!308 = !DILocation(line: 347, column: 16, scope: !56, inlinedAt: !305, atomGroup: 2, atomRank: 2)
!309 = !DILocation(line: 347, column: 16, scope: !56, inlinedAt: !305, atomGroup: 2, atomRank: 1)
!310 = !DILocation(line: 350, column: 19, scope: !28, inlinedAt: !305)
!311 = !DILocation(line: 350, column: 19, scope: !28, inlinedAt: !305, atomGroup: 4, atomRank: 2)
!312 = !DILocation(line: 351, column: 13, scope: !61, inlinedAt: !305, atomGroup: 5, atomRank: 2)
!313 = !DILocation(line: 351, column: 13, scope: !61, inlinedAt: !305, atomGroup: 5, atomRank: 1)
!314 = !DILocation(line: 357, column: 12, scope: !28, inlinedAt: !305)
!315 = !DILocation(line: 357, column: 12, scope: !28, inlinedAt: !305, atomGroup: 9, atomRank: 2)
!316 = !DILocation(line: 106, column: 32, scope: !306)
!317 = !DILocation(line: 106, column: 32, scope: !306, atomGroup: 10, atomRank: 2)
!318 = !DILocation(line: 106, column: 32, scope: !306, atomGroup: 10, atomRank: 1)
!319 = !DILocation(line: 106, column: 73, scope: !306)
!320 = !DILocation(line: 106, column: 78, scope: !306)
!321 = !DILocation(line: 106, column: 68, scope: !306)
!322 = !DILocation(line: 106, column: 90, scope: !306)
!323 = !DILocation(line: 0, scope: !133, inlinedAt: !324)
!324 = distinct !DILocation(line: 106, column: 44, scope: !306)
!325 = !DILocation(line: 87, column: 16, scope: !139, inlinedAt: !324, atomGroup: 1, atomRank: 2)
!326 = !DILocation(line: 87, column: 16, scope: !139, inlinedAt: !324, atomGroup: 1, atomRank: 1)
!327 = !DILocation(line: 90, column: 17, scope: !142, inlinedAt: !324)
!328 = !DILocation(line: 91, column: 13, scope: !142, inlinedAt: !324)
!329 = !DILocation(line: 0, scope: !28, inlinedAt: !330)
!330 = distinct !DILocation(line: 110, column: 9, scope: !284)
!331 = !DILocation(line: 344, column: 45, scope: !28, inlinedAt: !330, atomGroup: 1, atomRank: 2)
!332 = !DILocation(line: 347, column: 16, scope: !56, inlinedAt: !330, atomGroup: 2, atomRank: 2)
!333 = !DILocation(line: 347, column: 16, scope: !56, inlinedAt: !330, atomGroup: 2, atomRank: 1)
!334 = !DILocation(line: 350, column: 19, scope: !28, inlinedAt: !330)
!335 = !DILocation(line: 350, column: 19, scope: !28, inlinedAt: !330, atomGroup: 4, atomRank: 2)
!336 = !DILocation(line: 351, column: 13, scope: !61, inlinedAt: !330, atomGroup: 5, atomRank: 2)
!337 = !DILocation(line: 351, column: 13, scope: !61, inlinedAt: !330, atomGroup: 5, atomRank: 1)
!338 = !DILocation(line: 357, column: 12, scope: !28, inlinedAt: !330)
!339 = !DILocation(line: 357, column: 12, scope: !28, inlinedAt: !330, atomGroup: 9, atomRank: 2)
!340 = !DILocation(line: 110, column: 32, scope: !284)
!341 = !DILocation(line: 110, column: 32, scope: !284, atomGroup: 12, atomRank: 2)
!342 = !DILocation(line: 110, column: 32, scope: !284, atomGroup: 12, atomRank: 1)
!343 = !DILocation(line: 0, scope: !283)
!344 = !DILocation(line: 114, column: 46, scope: !345)
!345 = distinct !DILexicalBlock(scope: !283, file: !16, line: 114, column: 13)
!346 = !DILocation(line: 114, column: 13, scope: !345)
!347 = !DILocation(line: 114, column: 13, scope: !345, atomGroup: 14, atomRank: 2)
!348 = !DILocation(line: 114, column: 13, scope: !345, atomGroup: 14, atomRank: 1)
!349 = !DILocation(line: 115, column: 24, scope: !350)
!350 = distinct !DILexicalBlock(scope: !345, file: !16, line: 114, column: 54)
!351 = !DILocation(line: 115, column: 24, scope: !350, atomGroup: 15, atomRank: 2)
!352 = !DILocation(line: 116, column: 9, scope: !350)
!353 = !DILocation(line: 117, column: 16, scope: !283, atomGroup: 16, atomRank: 3)
!354 = !DILocation(line: 121, column: 48, scope: !287)
!355 = !DILocation(line: 121, column: 27, scope: !287, atomGroup: 17, atomRank: 2)
!356 = !DILocation(line: 0, scope: !287)
!357 = !DILocation(line: 124, column: 57, scope: !287, atomGroup: 19, atomRank: 2)
!358 = !DILocation(line: 124, column: 49, scope: !287, atomGroup: 19, atomRank: 1)
!359 = !DILocation(line: 125, column: 34, scope: !287)
!360 = !DILocation(line: 125, column: 19, scope: !287)
!361 = !DILocation(line: 124, column: 49, scope: !287)
!362 = !DILocation(line: 125, column: 58, scope: !287)
!363 = !DILocation(line: 124, column: 49, scope: !287, atomGroup: 18, atomRank: 3)
!364 = !DILocation(line: 126, column: 13, scope: !287)
!365 = !DILocation(line: 131, column: 38, scope: !283)
!366 = !DILocation(line: 131, column: 43, scope: !283)
!367 = !DILocation(line: 131, column: 33, scope: !283)
!368 = !DILocation(line: 131, column: 56, scope: !283)
!369 = !DILocation(line: 0, scope: !133, inlinedAt: !370)
!370 = distinct !DILocation(line: 131, column: 9, scope: !283)
!371 = !DILocation(line: 87, column: 16, scope: !139, inlinedAt: !370, atomGroup: 1, atomRank: 2)
!372 = !DILocation(line: 87, column: 16, scope: !139, inlinedAt: !370, atomGroup: 1, atomRank: 1)
!373 = !DILocation(line: 90, column: 17, scope: !142, inlinedAt: !370)
!374 = !DILocation(line: 91, column: 13, scope: !142, inlinedAt: !370)
!375 = !DILocation(line: 133, column: 9, scope: !376)
!376 = distinct !DILexicalBlock(scope: !284, file: !16, line: 132, column: 12)
!377 = !DILocation(line: 136, column: 1, scope: !148)
!378 = !DILocation(line: 138, column: 10, scope: !148)
!379 = !DILocation(line: 138, column: 16, scope: !148)
!380 = !DILocation(line: 139, column: 16, scope: !148, atomGroup: 21, atomRank: 2)
!381 = !DILocation(line: 139, column: 16, scope: !148, atomGroup: 21, atomRank: 1)
!382 = !DILocation(line: 140, column: 9, scope: !148, atomGroup: 22, atomRank: 2)
!383 = !DILocation(line: 141, column: 11, scope: !384, atomGroup: 23, atomRank: 1)
!384 = distinct !DILexicalBlock(scope: !148, file: !16, line: 141, column: 9)
!385 = !DILocation(line: 143, column: 13, scope: !386)
!386 = distinct !DILexicalBlock(scope: !387, file: !16, line: 142, column: 21)
!387 = distinct !DILexicalBlock(scope: !388, file: !16, line: 142, column: 13)
!388 = distinct !DILexicalBlock(scope: !384, file: !16, line: 141, column: 17)
!389 = !DILocation(line: 144, column: 9, scope: !386)
!390 = !DILocation(line: 146, column: 5, scope: !148)
!391 = !DILocation(line: 147, column: 5, scope: !148)
!392 = !DILocation(line: 148, column: 34, scope: !148)
!393 = !DILocation(line: 148, column: 39, scope: !148)
!394 = !DILocation(line: 148, column: 29, scope: !148)
!395 = !DILocation(line: 148, column: 5, scope: !148)
!396 = !DILocation(line: 149, column: 38, scope: !148)
!397 = !DILocation(line: 149, column: 28, scope: !148)
!398 = !DILocation(line: 0, scope: !117, inlinedAt: !399)
!399 = distinct !DILocation(line: 149, column: 5, scope: !148)
!400 = !DILocation(line: 62, column: 16, scope: !123, inlinedAt: !399, atomGroup: 1, atomRank: 2)
!401 = !DILocation(line: 62, column: 16, scope: !123, inlinedAt: !399, atomGroup: 1, atomRank: 1)
!402 = !DILocation(line: 149, column: 51, scope: !148)
!403 = !DILocation(line: 64, column: 13, scope: !126, inlinedAt: !399, atomGroup: 2, atomRank: 1)
!404 = !DILocation(line: 79, column: 21, scope: !129, inlinedAt: !399, atomGroup: 5, atomRank: 1)
!405 = !DILocation(line: 0, scope: !129, inlinedAt: !399)
!406 = !DILocation(line: 83, column: 1, scope: !117, inlinedAt: !399, atomGroup: 6, atomRank: 1)
!407 = !DILocation(line: 150, column: 5, scope: !148)
!408 = !DILocation(line: 151, column: 5, scope: !148)
!409 = !DILocation(line: 152, column: 10, scope: !148)
!410 = !DILocation(line: 152, column: 15, scope: !148, atomGroup: 25, atomRank: 1)
!411 = !DILocation(line: 153, column: 14, scope: !148, atomGroup: 26, atomRank: 1)
!412 = !DILocation(line: 154, column: 10, scope: !148)
!413 = !DILocation(line: 154, column: 16, scope: !148, atomGroup: 27, atomRank: 1)
!414 = !DILocation(line: 155, column: 15, scope: !415, atomGroup: 28, atomRank: 2)
!415 = distinct !DILexicalBlock(scope: !148, file: !16, line: 155, column: 9)
!416 = !DILocation(line: 155, column: 15, scope: !415, atomGroup: 28, atomRank: 1)
!417 = !DILocalVariable(name: "chr", arg: 1, scope: !418, file: !16, line: 213, type: !151)
!418 = distinct !DISubprogram(name: "BtlAnim_SetBlend", scope: !16, file: !16, line: 213, type: !419, scopeLine: 213, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !421, keyInstructions: true)
!419 = !DISubroutineType(types: !420)
!420 = !{null, !151, !173}
!421 = !{!417, !422}
!422 = !DILocalVariable(name: "blend", arg: 2, scope: !418, file: !16, line: 213, type: !173)
!423 = !DILocation(line: 0, scope: !418, inlinedAt: !424)
!424 = distinct !DILocation(line: 156, column: 9, scope: !425)
!425 = distinct !DILexicalBlock(scope: !415, file: !16, line: 155, column: 25)
!426 = !DILocation(line: 214, column: 5, scope: !418, inlinedAt: !424)
!427 = !DILocation(line: 215, column: 10, scope: !418, inlinedAt: !424)
!428 = !DILocation(line: 215, column: 20, scope: !418, inlinedAt: !424, atomGroup: 1, atomRank: 1)
!429 = !DILocation(line: 157, column: 9, scope: !425)
!430 = !DILocation(line: 158, column: 5, scope: !425)
!431 = !DILocation(line: 159, column: 1, scope: !148, atomGroup: 29, atomRank: 1)
!432 = !DISubprogram(name: "BtlChar_GetObj", scope: !16, file: !16, line: 20, type: !433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!433 = !DISubroutineType(types: !434)
!434 = !{!280, !151}
!435 = !DISubprogram(name: "Port_StoryMotionDonor", scope: !16, file: !16, line: 103, type: !436, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!436 = !DISubroutineType(types: !437)
!437 = !{!6, !6}
!438 = !DISubprogram(name: "BtlChar_Get", scope: !16, file: !16, line: 28, type: !439, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!439 = !DISubroutineType(types: !440)
!440 = !{!151, !4}
!441 = !DISubprogram(name: "BtlObjAnim_PlayFrom", scope: !16, file: !16, line: 36, type: !442, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!442 = !DISubroutineType(types: !443)
!443 = !{null, !280, !280, !4, !4}
!444 = !DISubprogram(name: "BtlCharApi_IsInRushSequence", scope: !16, file: !16, line: 29, type: !445, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!445 = !DISubroutineType(types: !446)
!446 = !{!4, !4}
!447 = !DISubprogram(name: "Port_SequencePartner", scope: !16, file: !16, line: 120, type: !445, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!448 = !DISubprogram(name: "BtlOpp_GetObj", scope: !16, file: !16, line: 27, type: !433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!449 = !DISubprogram(name: "BtlObjAnim_Play", scope: !16, file: !16, line: 35, type: !450, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!450 = !DISubroutineType(types: !451)
!451 = !{null, !280, !4, !4, !4}
!452 = !DISubprogram(name: "BtlObj_GetMouthMode", scope: !16, file: !16, line: 40, type: !453, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!453 = !DISubroutineType(types: !454)
!454 = !{!4, !280}
!455 = !DISubprogram(name: "BtlObj_SetSubState", scope: !16, file: !16, line: 30, type: !456, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!456 = !DISubroutineType(types: !457)
!457 = !{null, !280, !4, !4}
!458 = !DISubprogram(name: "BtlObj_SetEyeFrame", scope: !16, file: !16, line: 39, type: !459, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!459 = !DISubroutineType(types: !460)
!460 = !{null, !280, !4}
!461 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !16, file: !16, line: 24, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!462 = !DISubroutineType(types: !463)
!463 = !{null, !151, !4}
!464 = !DISubprogram(name: "BtlChar_ClearFlagRange", scope: !16, file: !16, line: 26, type: !465, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!465 = !DISubroutineType(types: !466)
!466 = !{null, !151, !4, !4}
!467 = !DISubprogram(name: "BtlChar_SetFlag", scope: !16, file: !16, line: 22, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!468 = !DILocation(line: 0, scope: !418)
!469 = !DILocation(line: 214, column: 5, scope: !418)
!470 = !DILocation(line: 215, column: 10, scope: !418)
!471 = !DILocation(line: 215, column: 20, scope: !418, atomGroup: 1, atomRank: 1)
!472 = !DILocation(line: 216, column: 1, scope: !418, atomGroup: 2, atomRank: 1)
!473 = distinct !DISubprogram(name: "BtlAnim_ApplyBlend", scope: !16, file: !16, line: 247, type: !474, scopeLine: 247, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !476, keyInstructions: true)
!474 = !DISubroutineType(types: !475)
!475 = !{null, !151}
!476 = !{!477, !478, !479}
!477 = !DILocalVariable(name: "chr", arg: 1, scope: !473, file: !16, line: 247, type: !151)
!478 = !DILocalVariable(name: "obj", scope: !473, file: !16, line: 248, type: !230)
!479 = !DILocalVariable(name: "a", scope: !480, file: !16, line: 255, type: !483)
!480 = distinct !DILexicalBlock(scope: !481, file: !16, line: 254, column: 45)
!481 = distinct !DILexicalBlock(scope: !482, file: !16, line: 254, column: 16)
!482 = distinct !DILexicalBlock(scope: !473, file: !16, line: 250, column: 9)
!483 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !246, size: 32)
!484 = !DILocation(line: 0, scope: !473)
!485 = !DILocation(line: 248, column: 39, scope: !473, atomGroup: 1, atomRank: 3)
!486 = !DILocation(line: 248, column: 39, scope: !473, atomGroup: 1, atomRank: 2)
!487 = !DILocation(line: 250, column: 9, scope: !482)
!488 = !DILocation(line: 250, column: 9, scope: !482, atomGroup: 2, atomRank: 2)
!489 = !DILocation(line: 250, column: 9, scope: !482, atomGroup: 2, atomRank: 1)
!490 = !DILocation(line: 251, column: 9, scope: !491)
!491 = distinct !DILexicalBlock(scope: !482, file: !16, line: 250, column: 38)
!492 = !DILocation(line: 252, column: 9, scope: !491)
!493 = !DILocation(line: 253, column: 14, scope: !491)
!494 = !DILocation(line: 253, column: 24, scope: !491, atomGroup: 3, atomRank: 1)
!495 = !DILocation(line: 254, column: 5, scope: !491)
!496 = !DILocation(line: 254, column: 16, scope: !481)
!497 = !DILocation(line: 254, column: 16, scope: !481, atomGroup: 4, atomRank: 2)
!498 = !DILocation(line: 254, column: 16, scope: !481, atomGroup: 4, atomRank: 1)
!499 = !DILocation(line: 257, column: 41, scope: !480)
!500 = !DILocation(line: 257, column: 9, scope: !480)
!501 = !DILocation(line: 0, scope: !480)
!502 = !DILocation(line: 259, column: 9, scope: !480)
!503 = !DILocation(line: 260, column: 24, scope: !480, atomGroup: 6, atomRank: 1)
!504 = !DILocation(line: 261, column: 24, scope: !480)
!505 = !DILocation(line: 261, column: 12, scope: !480)
!506 = !DILocation(line: 261, column: 18, scope: !480)
!507 = !DILocation(line: 261, column: 18, scope: !480, atomGroup: 7, atomRank: 2)
!508 = !DILocation(line: 262, column: 22, scope: !509, atomGroup: 8, atomRank: 2)
!509 = distinct !DILexicalBlock(scope: !480, file: !16, line: 262, column: 13)
!510 = !DILocation(line: 262, column: 22, scope: !509, atomGroup: 8, atomRank: 1)
!511 = !DILocation(line: 265, column: 5, scope: !480)
!512 = !DILocation(line: 266, column: 1, scope: !473, atomGroup: 10, atomRank: 1)
!513 = distinct !DISubprogram(name: "BtlAnim_PlayKeep", scope: !16, file: !16, line: 162, type: !149, scopeLine: 162, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !514, keyInstructions: true)
!514 = !{!515, !516, !517, !518, !519}
!515 = !DILocalVariable(name: "chr", arg: 1, scope: !513, file: !16, line: 162, type: !151)
!516 = !DILocalVariable(name: "anim", arg: 2, scope: !513, file: !16, line: 162, type: !4)
!517 = !DILocalVariable(name: "blend", arg: 3, scope: !513, file: !16, line: 162, type: !173)
!518 = !DILocalVariable(name: "obj", scope: !513, file: !16, line: 163, type: !230)
!519 = !DILocalVariable(name: "ids", scope: !513, file: !16, line: 164, type: !228)
!520 = !DILocation(line: 0, scope: !513)
!521 = !DILocation(line: 163, column: 39, scope: !513, atomGroup: 1, atomRank: 3)
!522 = !DILocation(line: 163, column: 39, scope: !513, atomGroup: 1, atomRank: 2)
!523 = !DILocation(line: 164, column: 45, scope: !513, atomGroup: 2, atomRank: 3)
!524 = !DILocation(line: 164, column: 39, scope: !513, atomGroup: 2, atomRank: 2)
!525 = !DILocation(line: 166, column: 5, scope: !513)
!526 = !DILocation(line: 167, column: 34, scope: !513)
!527 = !DILocation(line: 167, column: 39, scope: !513)
!528 = !DILocation(line: 167, column: 29, scope: !513)
!529 = !DILocation(line: 167, column: 5, scope: !513)
!530 = !DILocation(line: 168, column: 38, scope: !513)
!531 = !DILocation(line: 168, column: 28, scope: !513)
!532 = !DILocation(line: 0, scope: !117, inlinedAt: !533)
!533 = distinct !DILocation(line: 168, column: 5, scope: !513)
!534 = !DILocation(line: 62, column: 16, scope: !123, inlinedAt: !533, atomGroup: 1, atomRank: 2)
!535 = !DILocation(line: 62, column: 16, scope: !123, inlinedAt: !533, atomGroup: 1, atomRank: 1)
!536 = !DILocation(line: 168, column: 51, scope: !513)
!537 = !DILocation(line: 64, column: 13, scope: !126, inlinedAt: !533, atomGroup: 2, atomRank: 1)
!538 = !DILocation(line: 79, column: 21, scope: !129, inlinedAt: !533, atomGroup: 5, atomRank: 1)
!539 = !DILocation(line: 0, scope: !129, inlinedAt: !533)
!540 = !DILocation(line: 83, column: 1, scope: !117, inlinedAt: !533, atomGroup: 6, atomRank: 1)
!541 = !DILocation(line: 169, column: 5, scope: !513)
!542 = !DILocation(line: 170, column: 5, scope: !513)
!543 = !DILocation(line: 171, column: 14, scope: !513, atomGroup: 3, atomRank: 1)
!544 = !DILocation(line: 172, column: 10, scope: !513)
!545 = !DILocation(line: 172, column: 15, scope: !513, atomGroup: 4, atomRank: 1)
!546 = !DILocation(line: 173, column: 15, scope: !547, atomGroup: 5, atomRank: 2)
!547 = distinct !DILexicalBlock(scope: !513, file: !16, line: 173, column: 9)
!548 = !DILocation(line: 173, column: 15, scope: !547, atomGroup: 5, atomRank: 1)
!549 = !DILocation(line: 0, scope: !418, inlinedAt: !550)
!550 = distinct !DILocation(line: 174, column: 9, scope: !551)
!551 = distinct !DILexicalBlock(scope: !547, file: !16, line: 173, column: 25)
!552 = !DILocation(line: 214, column: 5, scope: !418, inlinedAt: !550)
!553 = !DILocation(line: 215, column: 10, scope: !418, inlinedAt: !550)
!554 = !DILocation(line: 215, column: 20, scope: !418, inlinedAt: !550, atomGroup: 1, atomRank: 1)
!555 = !DILocation(line: 175, column: 9, scope: !551)
!556 = !DILocation(line: 176, column: 5, scope: !551)
!557 = !DILocation(line: 177, column: 1, scope: !513, atomGroup: 6, atomRank: 1)
!558 = distinct !DISubprogram(name: "BtlAnim_SubToMain", scope: !16, file: !16, line: 180, type: !474, scopeLine: 180, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !559, keyInstructions: true)
!559 = !{!560, !561, !562}
!560 = !DILocalVariable(name: "chr", arg: 1, scope: !558, file: !16, line: 180, type: !151)
!561 = !DILocalVariable(name: "obj", scope: !558, file: !16, line: 181, type: !230)
!562 = !DILocalVariable(name: "ids", scope: !558, file: !16, line: 182, type: !228)
!563 = !DILocation(line: 0, scope: !558)
!564 = !DILocation(line: 181, column: 39, scope: !558, atomGroup: 1, atomRank: 3)
!565 = !DILocation(line: 181, column: 39, scope: !558, atomGroup: 1, atomRank: 2)
!566 = !DILocation(line: 182, column: 45, scope: !558, atomGroup: 2, atomRank: 3)
!567 = !DILocation(line: 182, column: 39, scope: !558, atomGroup: 2, atomRank: 2)
!568 = !DILocation(line: 184, column: 5, scope: !558)
!569 = !DILocation(line: 185, column: 21, scope: !558)
!570 = !DILocation(line: 185, column: 21, scope: !558, atomGroup: 3, atomRank: 2)
!571 = !DILocation(line: 185, column: 14, scope: !558, atomGroup: 3, atomRank: 1)
!572 = !DILocation(line: 186, column: 10, scope: !558)
!573 = !DILocation(line: 186, column: 16, scope: !558)
!574 = !DILocation(line: 187, column: 16, scope: !558, atomGroup: 5, atomRank: 2)
!575 = !DILocation(line: 187, column: 16, scope: !558, atomGroup: 5, atomRank: 1)
!576 = !DILocation(line: 188, column: 5, scope: !558)
!577 = !DILocation(line: 189, column: 5, scope: !558)
!578 = !DILocation(line: 190, column: 10, scope: !558)
!579 = !DILocation(line: 190, column: 16, scope: !558, atomGroup: 6, atomRank: 1)
!580 = !DILocation(line: 191, column: 1, scope: !558, atomGroup: 7, atomRank: 1)
!581 = !DISubprogram(name: "BtlObjAnim_PromoteLayer", scope: !16, file: !16, line: 37, type: !582, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!582 = !DISubroutineType(types: !583)
!583 = !{null, !280}
!584 = distinct !DISubprogram(name: "BtlAnim_Request", scope: !16, file: !16, line: 194, type: !149, scopeLine: 194, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !585, keyInstructions: true)
!585 = !{!586, !587, !588}
!586 = !DILocalVariable(name: "chr", arg: 1, scope: !584, file: !16, line: 194, type: !151)
!587 = !DILocalVariable(name: "anim", arg: 2, scope: !584, file: !16, line: 194, type: !4)
!588 = !DILocalVariable(name: "blend", arg: 3, scope: !584, file: !16, line: 194, type: !173)
!589 = !DILocation(line: 0, scope: !584)
!590 = !DILocation(line: 195, column: 5, scope: !584)
!591 = !DILocation(line: 196, column: 15, scope: !584)
!592 = !DILocation(line: 196, column: 20, scope: !584, atomGroup: 1, atomRank: 1)
!593 = !DILocation(line: 0, scope: !418, inlinedAt: !594)
!594 = distinct !DILocation(line: 197, column: 5, scope: !584)
!595 = !DILocation(line: 214, column: 5, scope: !418, inlinedAt: !594)
!596 = !DILocation(line: 215, column: 10, scope: !418, inlinedAt: !594)
!597 = !DILocation(line: 215, column: 20, scope: !418, inlinedAt: !594, atomGroup: 1, atomRank: 1)
!598 = !DILocation(line: 198, column: 1, scope: !584, atomGroup: 2, atomRank: 1)
!599 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !16, file: !16, line: 23, type: !462, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!600 = distinct !DISubprogram(name: "BtlAnim_RequestKeep", scope: !16, file: !16, line: 201, type: !149, scopeLine: 201, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !601, keyInstructions: true)
!601 = !{!602, !603, !604}
!602 = !DILocalVariable(name: "chr", arg: 1, scope: !600, file: !16, line: 201, type: !151)
!603 = !DILocalVariable(name: "anim", arg: 2, scope: !600, file: !16, line: 201, type: !4)
!604 = !DILocalVariable(name: "blend", arg: 3, scope: !600, file: !16, line: 201, type: !173)
!605 = !DILocation(line: 0, scope: !600)
!606 = !DILocation(line: 202, column: 5, scope: !600)
!607 = !DILocation(line: 203, column: 15, scope: !600)
!608 = !DILocation(line: 203, column: 20, scope: !600, atomGroup: 1, atomRank: 1)
!609 = !DILocation(line: 0, scope: !418, inlinedAt: !610)
!610 = distinct !DILocation(line: 204, column: 5, scope: !600)
!611 = !DILocation(line: 214, column: 5, scope: !418, inlinedAt: !610)
!612 = !DILocation(line: 215, column: 10, scope: !418, inlinedAt: !610)
!613 = !DILocation(line: 215, column: 20, scope: !418, inlinedAt: !610, atomGroup: 1, atomRank: 1)
!614 = !DILocation(line: 205, column: 1, scope: !600, atomGroup: 2, atomRank: 1)
!615 = distinct !DISubprogram(name: "BtlAnim_RequestSubToMain", scope: !16, file: !16, line: 208, type: !474, scopeLine: 208, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !616, keyInstructions: true)
!616 = !{!617}
!617 = !DILocalVariable(name: "chr", arg: 1, scope: !615, file: !16, line: 208, type: !151)
!618 = !DILocation(line: 0, scope: !615)
!619 = !DILocation(line: 209, column: 5, scope: !615)
!620 = !DILocation(line: 210, column: 1, scope: !615, atomGroup: 1, atomRank: 1)
!621 = distinct !DISubprogram(name: "BtlAnim_SetNoBlend", scope: !16, file: !16, line: 219, type: !474, scopeLine: 219, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !622, keyInstructions: true)
!622 = !{!623}
!623 = !DILocalVariable(name: "chr", arg: 1, scope: !621, file: !16, line: 219, type: !151)
!624 = !DILocation(line: 0, scope: !621)
!625 = !DILocation(line: 0, scope: !418, inlinedAt: !626)
!626 = distinct !DILocation(line: 220, column: 5, scope: !621)
!627 = !DILocation(line: 214, column: 5, scope: !418, inlinedAt: !626)
!628 = !DILocation(line: 215, column: 10, scope: !418, inlinedAt: !626)
!629 = !DILocation(line: 215, column: 20, scope: !418, inlinedAt: !626, atomGroup: 1, atomRank: 1)
!630 = !DILocation(line: 221, column: 1, scope: !621, atomGroup: 1, atomRank: 1)
!631 = distinct !DISubprogram(name: "BtlAnim_FlushRequest", scope: !16, file: !16, line: 224, type: !474, scopeLine: 224, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !632, keyInstructions: true)
!632 = !{!633}
!633 = !DILocalVariable(name: "chr", arg: 1, scope: !631, file: !16, line: 224, type: !151)
!634 = !DILocation(line: 0, scope: !631)
!635 = !DILocation(line: 225, column: 9, scope: !636)
!636 = distinct !DILexicalBlock(scope: !631, file: !16, line: 225, column: 9)
!637 = !DILocation(line: 225, column: 9, scope: !636, atomGroup: 1, atomRank: 2)
!638 = !DILocation(line: 225, column: 9, scope: !636, atomGroup: 1, atomRank: 1)
!639 = !DILocation(line: 226, column: 37, scope: !640)
!640 = distinct !DILexicalBlock(scope: !636, file: !16, line: 225, column: 38)
!641 = !DILocation(line: 226, column: 48, scope: !640)
!642 = !DILocation(line: 226, column: 9, scope: !640)
!643 = !DILocation(line: 227, column: 5, scope: !640)
!644 = !DILocation(line: 228, column: 1, scope: !631, atomGroup: 2, atomRank: 1)
!645 = !DISubprogram(name: "BtlChar_TestFlag", scope: !16, file: !16, line: 21, type: !646, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!646 = !DISubroutineType(types: !647)
!647 = !{!4, !151, !4}
!648 = distinct !DISubprogram(name: "BtlAnim_FlushRequestKeep", scope: !16, file: !16, line: 231, type: !474, scopeLine: 231, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !649, keyInstructions: true)
!649 = !{!650}
!650 = !DILocalVariable(name: "chr", arg: 1, scope: !648, file: !16, line: 231, type: !151)
!651 = !DILocation(line: 0, scope: !648)
!652 = !DILocation(line: 232, column: 9, scope: !653)
!653 = distinct !DILexicalBlock(scope: !648, file: !16, line: 232, column: 9)
!654 = !DILocation(line: 232, column: 9, scope: !653, atomGroup: 1, atomRank: 2)
!655 = !DILocation(line: 232, column: 9, scope: !653, atomGroup: 1, atomRank: 1)
!656 = !DILocation(line: 233, column: 41, scope: !657)
!657 = distinct !DILexicalBlock(scope: !653, file: !16, line: 232, column: 38)
!658 = !DILocation(line: 233, column: 52, scope: !657)
!659 = !DILocation(line: 233, column: 9, scope: !657)
!660 = !DILocation(line: 234, column: 5, scope: !657)
!661 = !DILocation(line: 235, column: 1, scope: !648, atomGroup: 2, atomRank: 1)
!662 = distinct !DISubprogram(name: "BtlAnim_FlushSubToMain", scope: !16, file: !16, line: 238, type: !474, scopeLine: 238, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !663, keyInstructions: true)
!663 = !{!664}
!664 = !DILocalVariable(name: "chr", arg: 1, scope: !662, file: !16, line: 238, type: !151)
!665 = !DILocation(line: 0, scope: !662)
!666 = !DILocation(line: 239, column: 9, scope: !667)
!667 = distinct !DILexicalBlock(scope: !662, file: !16, line: 239, column: 9)
!668 = !DILocation(line: 239, column: 9, scope: !667, atomGroup: 1, atomRank: 2)
!669 = !DILocation(line: 239, column: 9, scope: !667, atomGroup: 1, atomRank: 1)
!670 = !DILocation(line: 240, column: 23, scope: !671)
!671 = distinct !DILexicalBlock(scope: !672, file: !16, line: 240, column: 13)
!672 = distinct !DILexicalBlock(scope: !667, file: !16, line: 239, column: 38)
!673 = !DILocation(line: 240, column: 27, scope: !671, atomGroup: 2, atomRank: 2)
!674 = !DILocation(line: 240, column: 27, scope: !671, atomGroup: 2, atomRank: 1)
!675 = !DILocation(line: 0, scope: !558, inlinedAt: !676)
!676 = distinct !DILocation(line: 241, column: 13, scope: !677)
!677 = distinct !DILexicalBlock(scope: !671, file: !16, line: 240, column: 33)
!678 = !DILocation(line: 181, column: 39, scope: !558, inlinedAt: !676, atomGroup: 1, atomRank: 3)
!679 = !DILocation(line: 181, column: 39, scope: !558, inlinedAt: !676, atomGroup: 1, atomRank: 2)
!680 = !DILocation(line: 182, column: 45, scope: !558, inlinedAt: !676, atomGroup: 2, atomRank: 3)
!681 = !DILocation(line: 182, column: 39, scope: !558, inlinedAt: !676, atomGroup: 2, atomRank: 2)
!682 = !DILocation(line: 184, column: 5, scope: !558, inlinedAt: !676)
!683 = !DILocation(line: 185, column: 21, scope: !558, inlinedAt: !676)
!684 = !DILocation(line: 185, column: 21, scope: !558, inlinedAt: !676, atomGroup: 3, atomRank: 2)
!685 = !DILocation(line: 185, column: 14, scope: !558, inlinedAt: !676, atomGroup: 3, atomRank: 1)
!686 = !DILocation(line: 186, column: 10, scope: !558, inlinedAt: !676)
!687 = !DILocation(line: 186, column: 16, scope: !558, inlinedAt: !676)
!688 = !DILocation(line: 187, column: 16, scope: !558, inlinedAt: !676, atomGroup: 5, atomRank: 2)
!689 = !DILocation(line: 187, column: 16, scope: !558, inlinedAt: !676, atomGroup: 5, atomRank: 1)
!690 = !DILocation(line: 188, column: 5, scope: !558, inlinedAt: !676)
!691 = !DILocation(line: 189, column: 5, scope: !558, inlinedAt: !676)
!692 = !DILocation(line: 190, column: 10, scope: !558, inlinedAt: !676)
!693 = !DILocation(line: 190, column: 16, scope: !558, inlinedAt: !676, atomGroup: 6, atomRank: 1)
!694 = !DILocation(line: 242, column: 9, scope: !677)
!695 = !DILocation(line: 244, column: 1, scope: !662, atomGroup: 3, atomRank: 1)
!696 = !DISubprogram(name: "BtlObjAnim_StartBlend", scope: !16, file: !16, line: 31, type: !697, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!697 = !DISubroutineType(types: !698)
!698 = !{null, !280, !173}
!699 = distinct !DISubprogram(name: "BtlAnim_PlaySub", scope: !16, file: !16, line: 269, type: !462, scopeLine: 269, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !700, keyInstructions: true)
!700 = !{!701, !702, !703, !706}
!701 = !DILocalVariable(name: "chr", arg: 1, scope: !699, file: !16, line: 269, type: !151)
!702 = !DILocalVariable(name: "anim", arg: 2, scope: !699, file: !16, line: 269, type: !4)
!703 = !DILocalVariable(name: "ids", scope: !704, file: !16, line: 271, type: !228)
!704 = distinct !DILexicalBlock(scope: !705, file: !16, line: 270, column: 32)
!705 = distinct !DILexicalBlock(scope: !699, file: !16, line: 270, column: 9)
!706 = !DILocalVariable(name: "obj", scope: !704, file: !16, line: 272, type: !230)
!707 = !DILocation(line: 0, scope: !699)
!708 = !DILocation(line: 270, column: 19, scope: !705)
!709 = !DILocation(line: 270, column: 23, scope: !705, atomGroup: 1, atomRank: 2)
!710 = !DILocation(line: 270, column: 23, scope: !705, atomGroup: 1, atomRank: 1)
!711 = !DILocation(line: 270, column: 14, scope: !705)
!712 = !DILocation(line: 271, column: 43, scope: !704, atomGroup: 2, atomRank: 2)
!713 = !DILocation(line: 0, scope: !704)
!714 = !DILocation(line: 272, column: 43, scope: !704, atomGroup: 3, atomRank: 3)
!715 = !DILocation(line: 272, column: 43, scope: !704, atomGroup: 3, atomRank: 2)
!716 = !DILocation(line: 274, column: 9, scope: !704)
!717 = !DILocation(line: 275, column: 43, scope: !704)
!718 = !DILocation(line: 275, column: 33, scope: !704)
!719 = !DILocation(line: 275, column: 9, scope: !704)
!720 = !DILocation(line: 276, column: 42, scope: !704)
!721 = !DILocation(line: 276, column: 32, scope: !704)
!722 = !DILocation(line: 0, scope: !117, inlinedAt: !723)
!723 = distinct !DILocation(line: 276, column: 9, scope: !704)
!724 = !DILocation(line: 62, column: 16, scope: !123, inlinedAt: !723, atomGroup: 1, atomRank: 2)
!725 = !DILocation(line: 62, column: 16, scope: !123, inlinedAt: !723, atomGroup: 1, atomRank: 1)
!726 = !DILocation(line: 276, column: 58, scope: !704)
!727 = !DILocation(line: 64, column: 13, scope: !126, inlinedAt: !723, atomGroup: 2, atomRank: 1)
!728 = !DILocation(line: 79, column: 21, scope: !129, inlinedAt: !723, atomGroup: 5, atomRank: 1)
!729 = !DILocation(line: 0, scope: !129, inlinedAt: !723)
!730 = !DILocation(line: 83, column: 1, scope: !117, inlinedAt: !723, atomGroup: 6, atomRank: 1)
!731 = !DILocation(line: 277, column: 14, scope: !704)
!732 = !DILocation(line: 277, column: 18, scope: !704, atomGroup: 4, atomRank: 1)
!733 = !DILocation(line: 278, column: 5, scope: !704)
!734 = !DILocation(line: 279, column: 1, scope: !699, atomGroup: 5, atomRank: 1)
!735 = distinct !DISubprogram(name: "BtlAnim_SetUnkC8C", scope: !16, file: !16, line: 282, type: !419, scopeLine: 282, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !736, keyInstructions: true)
!736 = !{!737, !738}
!737 = !DILocalVariable(name: "chr", arg: 1, scope: !735, file: !16, line: 282, type: !151)
!738 = !DILocalVariable(name: "v", arg: 2, scope: !735, file: !16, line: 282, type: !173)
!739 = !DILocation(line: 0, scope: !735)
!740 = !DILocation(line: 283, column: 5, scope: !735)
!741 = !DILocation(line: 283, column: 31, scope: !735)
!742 = !DILocation(line: 283, column: 38, scope: !735, atomGroup: 1, atomRank: 1)
!743 = !DILocation(line: 284, column: 1, scope: !735, atomGroup: 2, atomRank: 1)
!744 = distinct !DISubprogram(name: "BtlAnim_SetStep", scope: !16, file: !16, line: 287, type: !419, scopeLine: 287, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !745, keyInstructions: true)
!745 = !{!746, !747}
!746 = !DILocalVariable(name: "chr", arg: 1, scope: !744, file: !16, line: 287, type: !151)
!747 = !DILocalVariable(name: "step", arg: 2, scope: !744, file: !16, line: 287, type: !173)
!748 = !DILocation(line: 0, scope: !744)
!749 = !DILocation(line: 288, column: 5, scope: !744)
!750 = !DILocation(line: 288, column: 31, scope: !744)
!751 = !DILocation(line: 288, column: 36, scope: !744, atomGroup: 1, atomRank: 1)
!752 = !DILocation(line: 289, column: 1, scope: !744, atomGroup: 2, atomRank: 1)
!753 = distinct !DISubprogram(name: "BtlAnim_SetDuration", scope: !16, file: !16, line: 292, type: !419, scopeLine: 292, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !754, keyInstructions: true)
!754 = !{!755, !756, !757}
!755 = !DILocalVariable(name: "chr", arg: 1, scope: !753, file: !16, line: 292, type: !151)
!756 = !DILocalVariable(name: "seconds", arg: 2, scope: !753, file: !16, line: 292, type: !173)
!757 = !DILocalVariable(name: "a", scope: !753, file: !16, line: 293, type: !483)
!758 = !DILocation(line: 0, scope: !753)
!759 = !DILocation(line: 293, column: 38, scope: !753)
!760 = !DILocation(line: 293, column: 59, scope: !753, atomGroup: 1, atomRank: 3)
!761 = !DILocation(line: 293, column: 37, scope: !753, atomGroup: 1, atomRank: 2)
!762 = !DILocation(line: 295, column: 17, scope: !763, atomGroup: 2, atomRank: 2)
!763 = distinct !DILexicalBlock(scope: !753, file: !16, line: 295, column: 9)
!764 = !DILocation(line: 0, scope: !763)
!765 = !DILocation(line: 295, column: 17, scope: !763, atomGroup: 2, atomRank: 1)
!766 = !DILocation(line: 298, column: 40, scope: !767)
!767 = distinct !DILexicalBlock(scope: !763, file: !16, line: 297, column: 12)
!768 = !DILocation(line: 298, column: 29, scope: !767, atomGroup: 4, atomRank: 2)
!769 = !DILocation(line: 300, column: 1, scope: !753, atomGroup: 5, atomRank: 1)
!770 = distinct !DISubprogram(name: "BtlAnim_SetObjRate", scope: !16, file: !16, line: 303, type: !419, scopeLine: 303, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !771, keyInstructions: true)
!771 = !{!772, !773}
!772 = !DILocalVariable(name: "chr", arg: 1, scope: !770, file: !16, line: 303, type: !151)
!773 = !DILocalVariable(name: "rate", arg: 2, scope: !770, file: !16, line: 303, type: !173)
!774 = !DILocation(line: 0, scope: !770)
!775 = !DILocation(line: 304, column: 5, scope: !770)
!776 = !DILocation(line: 304, column: 31, scope: !770)
!777 = !DILocation(line: 304, column: 36, scope: !770, atomGroup: 1, atomRank: 1)
!778 = !DILocation(line: 305, column: 1, scope: !770, atomGroup: 2, atomRank: 1)
!779 = distinct !DISubprogram(name: "BtlAnim_SetRate", scope: !16, file: !16, line: 308, type: !419, scopeLine: 308, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !780, keyInstructions: true)
!780 = !{!781, !782}
!781 = !DILocalVariable(name: "chr", arg: 1, scope: !779, file: !16, line: 308, type: !151)
!782 = !DILocalVariable(name: "rate", arg: 2, scope: !779, file: !16, line: 308, type: !173)
!783 = !DILocation(line: 0, scope: !779)
!784 = !DILocation(line: 309, column: 10, scope: !779)
!785 = !DILocation(line: 309, column: 19, scope: !779, atomGroup: 1, atomRank: 1)
!786 = !DILocation(line: 310, column: 1, scope: !779, atomGroup: 2, atomRank: 1)
!787 = distinct !DISubprogram(name: "BtlAnim_JumpToEnd", scope: !16, file: !16, line: 313, type: !474, scopeLine: 313, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !788, keyInstructions: true)
!788 = !{!789, !790}
!789 = !DILocalVariable(name: "chr", arg: 1, scope: !787, file: !16, line: 313, type: !151)
!790 = !DILocalVariable(name: "a", scope: !787, file: !16, line: 314, type: !483)
!791 = !DILocation(line: 0, scope: !787)
!792 = !DILocation(line: 314, column: 38, scope: !787)
!793 = !DILocation(line: 314, column: 59, scope: !787, atomGroup: 1, atomRank: 3)
!794 = !DILocation(line: 314, column: 37, scope: !787, atomGroup: 1, atomRank: 2)
!795 = !DILocation(line: 316, column: 8, scope: !787)
!796 = !DILocation(line: 316, column: 14, scope: !787, atomGroup: 2, atomRank: 1)
!797 = !DILocation(line: 317, column: 5, scope: !787)
!798 = !DILocation(line: 318, column: 5, scope: !787)
!799 = !DILocation(line: 319, column: 34, scope: !787)
!800 = !DILocation(line: 319, column: 34, scope: !787, atomGroup: 3, atomRank: 2)
!801 = !DILocation(line: 319, column: 23, scope: !787)
!802 = !DILocation(line: 319, column: 29, scope: !787, atomGroup: 4, atomRank: 1)
!803 = !DILocation(line: 319, column: 8, scope: !787)
!804 = !DILocation(line: 319, column: 18, scope: !787, atomGroup: 3, atomRank: 1)
!805 = !DILocation(line: 320, column: 1, scope: !787, atomGroup: 5, atomRank: 1)
!806 = distinct !DISubprogram(name: "BtlAnim_EnableHandle", scope: !16, file: !16, line: 323, type: !474, scopeLine: 323, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !807, keyInstructions: true)
!807 = !{!808, !809}
!808 = !DILocalVariable(name: "chr", arg: 1, scope: !806, file: !16, line: 323, type: !151)
!809 = !DILocalVariable(name: "__r2l4", scope: !810, file: !16, line: 324, type: !250)
!810 = distinct !DILexicalBlock(scope: !806, file: !16, line: 324, column: 6)
!811 = !DILocation(line: 0, scope: !806)
!812 = !DILocation(line: 324, column: 30, scope: !810)
!813 = !DILocation(line: 324, column: 51, scope: !810)
!814 = !DILocation(line: 324, column: 56, scope: !810, atomGroup: 1, atomRank: 2)
!815 = !DILocation(line: 0, scope: !810)
!816 = !DILocation(line: 324, column: 89, scope: !810)
!817 = !DILocation(line: 324, column: 65, scope: !810)
!818 = !DILocation(line: 325, column: 1, scope: !806, atomGroup: 2, atomRank: 1)
!819 = distinct !DISubprogram(name: "BtlAnim_GetId", scope: !16, file: !16, line: 328, type: !820, scopeLine: 328, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !822, keyInstructions: true)
!820 = !DISubroutineType(types: !821)
!821 = !{!4, !151}
!822 = !{!823}
!823 = !DILocalVariable(name: "chr", arg: 1, scope: !819, file: !16, line: 328, type: !151)
!824 = !DILocation(line: 0, scope: !819)
!825 = !DILocation(line: 329, column: 17, scope: !819)
!826 = !DILocation(line: 329, column: 22, scope: !819, atomGroup: 1, atomRank: 2)
!827 = !DILocation(line: 329, column: 5, scope: !819, atomGroup: 1, atomRank: 1)
!828 = distinct !DISubprogram(name: "BtlAnim_GetNextId", scope: !16, file: !16, line: 333, type: !820, scopeLine: 333, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !829, keyInstructions: true)
!829 = !{!830}
!830 = !DILocalVariable(name: "chr", arg: 1, scope: !828, file: !16, line: 333, type: !151)
!831 = !DILocation(line: 0, scope: !828)
!832 = !DILocation(line: 334, column: 22, scope: !828)
!833 = !DILocation(line: 334, column: 22, scope: !828, atomGroup: 1, atomRank: 2)
!834 = !DILocation(line: 334, column: 5, scope: !828, atomGroup: 1, atomRank: 1)
!835 = distinct !DISubprogram(name: "BtlAnim_GetPrevId", scope: !16, file: !16, line: 338, type: !820, scopeLine: 338, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !836, keyInstructions: true)
!836 = !{!837}
!837 = !DILocalVariable(name: "chr", arg: 1, scope: !835, file: !16, line: 338, type: !151)
!838 = !DILocation(line: 0, scope: !835)
!839 = !DILocation(line: 339, column: 22, scope: !835)
!840 = !DILocation(line: 339, column: 22, scope: !835, atomGroup: 1, atomRank: 2)
!841 = !DILocation(line: 339, column: 5, scope: !835, atomGroup: 1, atomRank: 1)
!842 = distinct !DISubprogram(name: "BtlAnim_GetFrame", scope: !16, file: !16, line: 361, type: !843, scopeLine: 361, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !845, keyInstructions: true)
!843 = !DISubroutineType(types: !844)
!844 = !{!173, !151}
!845 = !{!846}
!846 = !DILocalVariable(name: "chr", arg: 1, scope: !842, file: !16, line: 361, type: !151)
!847 = !DILocation(line: 0, scope: !842)
!848 = !DILocation(line: 362, column: 12, scope: !842)
!849 = !DILocation(line: 362, column: 38, scope: !842)
!850 = !DILocation(line: 362, column: 38, scope: !842, atomGroup: 1, atomRank: 2)
!851 = !DILocation(line: 362, column: 5, scope: !842, atomGroup: 1, atomRank: 1)
!852 = distinct !DISubprogram(name: "BtlAnim_GetProgress", scope: !16, file: !16, line: 366, type: !843, scopeLine: 366, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !853, keyInstructions: true)
!853 = !{!854, !855}
!854 = !DILocalVariable(name: "chr", arg: 1, scope: !852, file: !16, line: 366, type: !151)
!855 = !DILocalVariable(name: "a", scope: !852, file: !16, line: 367, type: !483)
!856 = !DILocation(line: 0, scope: !852)
!857 = !DILocation(line: 367, column: 38, scope: !852)
!858 = !DILocation(line: 367, column: 59, scope: !852, atomGroup: 1, atomRank: 3)
!859 = !DILocation(line: 367, column: 37, scope: !852, atomGroup: 1, atomRank: 2)
!860 = !DILocation(line: 369, column: 15, scope: !852)
!861 = !DILocation(line: 369, column: 26, scope: !852)
!862 = !DILocation(line: 369, column: 21, scope: !852, atomGroup: 3, atomRank: 2)
!863 = !DILocation(line: 369, column: 5, scope: !852, atomGroup: 3, atomRank: 1)
!864 = distinct !DISubprogram(name: "BtlAnim_GetLength", scope: !16, file: !16, line: 373, type: !843, scopeLine: 373, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !865, keyInstructions: true)
!865 = !{!866}
!866 = !DILocalVariable(name: "chr", arg: 1, scope: !864, file: !16, line: 373, type: !151)
!867 = !DILocation(line: 0, scope: !864)
!868 = !DILocation(line: 374, column: 12, scope: !864)
!869 = !DILocation(line: 374, column: 38, scope: !864)
!870 = !DILocation(line: 374, column: 38, scope: !864, atomGroup: 1, atomRank: 2)
!871 = !DILocation(line: 374, column: 5, scope: !864, atomGroup: 1, atomRank: 1)
!872 = distinct !DISubprogram(name: "BtlAnim_GetStep", scope: !16, file: !16, line: 378, type: !843, scopeLine: 378, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !873, keyInstructions: true)
!873 = !{!874}
!874 = !DILocalVariable(name: "chr", arg: 1, scope: !872, file: !16, line: 378, type: !151)
!875 = !DILocation(line: 0, scope: !872)
!876 = !DILocation(line: 379, column: 12, scope: !872)
!877 = !DILocation(line: 379, column: 38, scope: !872)
!878 = !DILocation(line: 379, column: 38, scope: !872, atomGroup: 1, atomRank: 2)
!879 = !DILocation(line: 379, column: 5, scope: !872, atomGroup: 1, atomRank: 1)
!880 = distinct !DISubprogram(name: "BtlAnim_GetObjRate", scope: !16, file: !16, line: 383, type: !843, scopeLine: 383, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !881, keyInstructions: true)
!881 = !{!882}
!882 = !DILocalVariable(name: "chr", arg: 1, scope: !880, file: !16, line: 383, type: !151)
!883 = !DILocation(line: 0, scope: !880)
!884 = !DILocation(line: 384, column: 12, scope: !880)
!885 = !DILocation(line: 384, column: 38, scope: !880)
!886 = !DILocation(line: 384, column: 38, scope: !880, atomGroup: 1, atomRank: 2)
!887 = !DILocation(line: 384, column: 5, scope: !880, atomGroup: 1, atomRank: 1)
!888 = distinct !DISubprogram(name: "BtlAnim_TestAttr", scope: !16, file: !16, line: 388, type: !889, scopeLine: 388, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !893, keyInstructions: true)
!889 = !DISubroutineType(types: !890)
!890 = !{!4, !151, !891}
!891 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !5, line: 20, baseType: !892)
!892 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!893 = !{!894, !895, !896, !898}
!894 = !DILocalVariable(name: "chr", arg: 1, scope: !888, file: !16, line: 388, type: !151)
!895 = !DILocalVariable(name: "mask", arg: 2, scope: !888, file: !16, line: 388, type: !891)
!896 = !DILocalVariable(name: "__r2l5", scope: !897, file: !16, line: 393, type: !891)
!897 = distinct !DILexicalBlock(scope: !888, file: !16, line: 393, column: 13)
!898 = !DILocalVariable(name: "__r2l6", scope: !897, file: !16, line: 393, type: !280)
!899 = !DILocation(line: 0, scope: !888)
!900 = !DILocation(line: 389, column: 5, scope: !888)
!901 = !DILocation(line: 390, column: 14, scope: !902)
!902 = distinct !DILexicalBlock(scope: !888, file: !16, line: 390, column: 9)
!903 = !DILocation(line: 390, column: 24, scope: !902, atomGroup: 1, atomRank: 2)
!904 = !DILocation(line: 390, column: 24, scope: !902, atomGroup: 1, atomRank: 1)
!905 = !DILocation(line: 0, scope: !897)
!906 = !DILocation(line: 393, column: 66, scope: !897, atomGroup: 5, atomRank: 2)
!907 = !DILocation(line: 393, column: 88, scope: !897, atomGroup: 3, atomRank: 2)
!908 = !DILocation(line: 393, column: 5, scope: !888, atomGroup: 3, atomRank: 1)
!909 = !DILocation(line: 394, column: 1, scope: !888, atomGroup: 6, atomRank: 1)
!910 = !DISubprogram(name: "BtlObjAnim_TestEvent", scope: !16, file: !16, line: 38, type: !911, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!911 = !DISubroutineType(types: !912)
!912 = !{!4, !280, !891}
!913 = distinct !DISubprogram(name: "BtlAnim_Advance", scope: !16, file: !16, line: 397, type: !646, scopeLine: 397, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !914, keyInstructions: true)
!914 = !{!915, !916, !917, !918}
!915 = !DILocalVariable(name: "chr", arg: 1, scope: !913, file: !16, line: 397, type: !151)
!916 = !DILocalVariable(name: "flags", arg: 2, scope: !913, file: !16, line: 397, type: !4)
!917 = !DILocalVariable(name: "done", scope: !913, file: !16, line: 398, type: !4)
!918 = !DILocalVariable(name: "a", scope: !913, file: !16, line: 399, type: !483)
!919 = !DILocation(line: 0, scope: !913)
!920 = !DILocation(line: 399, column: 38, scope: !913)
!921 = !DILocation(line: 399, column: 59, scope: !913, atomGroup: 2, atomRank: 3)
!922 = !DILocation(line: 399, column: 37, scope: !913, atomGroup: 2, atomRank: 2)
!923 = !DILocation(line: 401, column: 20, scope: !913)
!924 = !DILocation(line: 401, column: 8, scope: !913)
!925 = !DILocation(line: 401, column: 14, scope: !913)
!926 = !DILocation(line: 401, column: 14, scope: !913, atomGroup: 3, atomRank: 2)
!927 = !DILocation(line: 401, column: 14, scope: !913, atomGroup: 3, atomRank: 1)
!928 = !DILocation(line: 402, column: 18, scope: !929, atomGroup: 4, atomRank: 2)
!929 = distinct !DILexicalBlock(scope: !913, file: !16, line: 402, column: 9)
!930 = !DILocation(line: 402, column: 18, scope: !929, atomGroup: 4, atomRank: 1)
!931 = !DILocation(line: 403, column: 18, scope: !932, atomGroup: 5, atomRank: 1)
!932 = distinct !DILexicalBlock(scope: !929, file: !16, line: 402, column: 28)
!933 = !DILocation(line: 404, column: 9, scope: !932)
!934 = !DILocation(line: 405, column: 5, scope: !932)
!935 = !DILocation(line: 406, column: 9, scope: !936)
!936 = distinct !DILexicalBlock(scope: !929, file: !16, line: 405, column: 12)
!937 = !DILocation(line: 408, column: 23, scope: !913)
!938 = !DILocation(line: 408, column: 23, scope: !913, atomGroup: 6, atomRank: 2)
!939 = !DILocation(line: 408, column: 8, scope: !913)
!940 = !DILocation(line: 408, column: 18, scope: !913, atomGroup: 6, atomRank: 1)
!941 = !DILocation(line: 409, column: 17, scope: !942)
!942 = distinct !DILexicalBlock(scope: !913, file: !16, line: 409, column: 9)
!943 = !DILocation(line: 409, column: 17, scope: !942, atomGroup: 7, atomRank: 2)
!944 = !DILocation(line: 409, column: 22, scope: !942, atomGroup: 7, atomRank: 1)
!945 = !DILocation(line: 409, column: 28, scope: !942)
!946 = !DILocation(line: 409, column: 34, scope: !942, atomGroup: 8, atomRank: 2)
!947 = !DILocation(line: 409, column: 22, scope: !942, atomGroup: 8, atomRank: 1)
!948 = !DILocation(line: 410, column: 24, scope: !949)
!949 = distinct !DILexicalBlock(scope: !942, file: !16, line: 409, column: 45)
!950 = !DILocation(line: 410, column: 18, scope: !949, atomGroup: 9, atomRank: 2)
!951 = !DILocation(line: 410, column: 18, scope: !949, atomGroup: 9, atomRank: 1)
!952 = !DILocation(line: 411, column: 28, scope: !953)
!953 = distinct !DILexicalBlock(scope: !949, file: !16, line: 411, column: 13)
!954 = !DILocation(line: 411, column: 35, scope: !953)
!955 = !DILocation(line: 411, column: 22, scope: !953, atomGroup: 10, atomRank: 2)
!956 = !DILocation(line: 411, column: 22, scope: !953, atomGroup: 10, atomRank: 1)
!957 = !DILocation(line: 412, column: 13, scope: !958)
!958 = distinct !DILexicalBlock(scope: !953, file: !16, line: 411, column: 52)
!959 = !DILocation(line: 414, column: 27, scope: !958, atomGroup: 12, atomRank: 2)
!960 = !DILocation(line: 414, column: 22, scope: !958, atomGroup: 12, atomRank: 1)
!961 = !DILocation(line: 415, column: 9, scope: !958)
!962 = !DILocation(line: 417, column: 27, scope: !913)
!963 = !DILocation(line: 417, column: 27, scope: !913, atomGroup: 13, atomRank: 2)
!964 = !DILocation(line: 417, column: 10, scope: !913)
!965 = !DILocation(line: 417, column: 20, scope: !913, atomGroup: 13, atomRank: 1)
!966 = !DILocation(line: 418, column: 12, scope: !967)
!967 = distinct !DILexicalBlock(scope: !913, file: !16, line: 418, column: 9)
!968 = !DILocation(line: 418, column: 28, scope: !967)
!969 = !DILocation(line: 418, column: 22, scope: !967, atomGroup: 14, atomRank: 2)
!970 = !DILocation(line: 418, column: 22, scope: !967, atomGroup: 14, atomRank: 1)
!971 = !DILocation(line: 0, scope: !967)
!972 = !DILocation(line: 423, column: 5, scope: !913, atomGroup: 18, atomRank: 1)
!973 = distinct !DISubprogram(name: "BtlAnim_AdvanceThen", scope: !16, file: !16, line: 427, type: !974, scopeLine: 427, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !976, keyInstructions: true)
!974 = !DISubroutineType(types: !975)
!975 = !{!4, !151, !4, !173, !4}
!976 = !{!977, !978, !979, !980, !981}
!977 = !DILocalVariable(name: "chr", arg: 1, scope: !973, file: !16, line: 427, type: !151)
!978 = !DILocalVariable(name: "next", arg: 2, scope: !973, file: !16, line: 427, type: !4)
!979 = !DILocalVariable(name: "blend", arg: 3, scope: !973, file: !16, line: 427, type: !173)
!980 = !DILocalVariable(name: "flags", arg: 4, scope: !973, file: !16, line: 427, type: !4)
!981 = !DILocalVariable(name: "done", scope: !973, file: !16, line: 428, type: !4)
!982 = !DILocation(line: 0, scope: !973)
!983 = !DILocation(line: 428, column: 16, scope: !973, atomGroup: 1, atomRank: 2)
!984 = !DILocation(line: 430, column: 9, scope: !985, atomGroup: 2, atomRank: 2)
!985 = distinct !DILexicalBlock(scope: !973, file: !16, line: 430, column: 9)
!986 = !DILocation(line: 430, column: 9, scope: !985, atomGroup: 2, atomRank: 1)
!987 = !DILocation(line: 0, scope: !584, inlinedAt: !988)
!988 = distinct !DILocation(line: 431, column: 9, scope: !989)
!989 = distinct !DILexicalBlock(scope: !985, file: !16, line: 430, column: 15)
!990 = !DILocation(line: 195, column: 5, scope: !584, inlinedAt: !988)
!991 = !DILocation(line: 196, column: 15, scope: !584, inlinedAt: !988)
!992 = !DILocation(line: 196, column: 20, scope: !584, inlinedAt: !988, atomGroup: 1, atomRank: 1)
!993 = !DILocation(line: 0, scope: !418, inlinedAt: !994)
!994 = distinct !DILocation(line: 197, column: 5, scope: !584, inlinedAt: !988)
!995 = !DILocation(line: 214, column: 5, scope: !418, inlinedAt: !994)
!996 = !DILocation(line: 215, column: 10, scope: !418, inlinedAt: !994)
!997 = !DILocation(line: 215, column: 20, scope: !418, inlinedAt: !994, atomGroup: 1, atomRank: 1)
!998 = !DILocation(line: 432, column: 5, scope: !989)
!999 = !DILocation(line: 433, column: 5, scope: !973, atomGroup: 4, atomRank: 1)
!1000 = distinct !DISubprogram(name: "BtlAnim_AdvanceLoop", scope: !16, file: !16, line: 437, type: !462, scopeLine: 437, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1001, keyInstructions: true)
!1001 = !{!1002, !1003, !1004}
!1002 = !DILocalVariable(name: "chr", arg: 1, scope: !1000, file: !16, line: 437, type: !151)
!1003 = !DILocalVariable(name: "flags", arg: 2, scope: !1000, file: !16, line: 437, type: !4)
!1004 = !DILocalVariable(name: "a", scope: !1000, file: !16, line: 438, type: !483)
!1005 = !DILocation(line: 0, scope: !1000)
!1006 = !DILocation(line: 438, column: 38, scope: !1000)
!1007 = !DILocation(line: 438, column: 59, scope: !1000, atomGroup: 1, atomRank: 3)
!1008 = !DILocation(line: 438, column: 37, scope: !1000, atomGroup: 1, atomRank: 2)
!1009 = !DILocation(line: 440, column: 20, scope: !1000)
!1010 = !DILocation(line: 440, column: 8, scope: !1000)
!1011 = !DILocation(line: 440, column: 14, scope: !1000)
!1012 = !DILocation(line: 440, column: 14, scope: !1000, atomGroup: 2, atomRank: 2)
!1013 = !DILocation(line: 440, column: 14, scope: !1000, atomGroup: 2, atomRank: 1)
!1014 = !DILocation(line: 441, column: 18, scope: !1015, atomGroup: 3, atomRank: 2)
!1015 = distinct !DILexicalBlock(scope: !1000, file: !16, line: 441, column: 9)
!1016 = !DILocation(line: 441, column: 18, scope: !1015, atomGroup: 3, atomRank: 1)
!1017 = !DILocation(line: 442, column: 18, scope: !1018, atomGroup: 4, atomRank: 1)
!1018 = distinct !DILexicalBlock(scope: !1015, file: !16, line: 441, column: 28)
!1019 = !DILocation(line: 443, column: 9, scope: !1018)
!1020 = !DILocation(line: 444, column: 5, scope: !1018)
!1021 = !DILocation(line: 445, column: 9, scope: !1022)
!1022 = distinct !DILexicalBlock(scope: !1015, file: !16, line: 444, column: 12)
!1023 = !DILocation(line: 447, column: 23, scope: !1000)
!1024 = !DILocation(line: 447, column: 23, scope: !1000, atomGroup: 5, atomRank: 2)
!1025 = !DILocation(line: 447, column: 8, scope: !1000)
!1026 = !DILocation(line: 447, column: 18, scope: !1000, atomGroup: 5, atomRank: 1)
!1027 = !DILocation(line: 448, column: 17, scope: !1028)
!1028 = distinct !DILexicalBlock(scope: !1000, file: !16, line: 448, column: 9)
!1029 = !DILocation(line: 448, column: 17, scope: !1028, atomGroup: 6, atomRank: 2)
!1030 = !DILocation(line: 448, column: 22, scope: !1028, atomGroup: 6, atomRank: 1)
!1031 = !DILocation(line: 448, column: 28, scope: !1028)
!1032 = !DILocation(line: 448, column: 34, scope: !1028, atomGroup: 7, atomRank: 2)
!1033 = !DILocation(line: 448, column: 22, scope: !1028, atomGroup: 7, atomRank: 1)
!1034 = !DILocation(line: 449, column: 24, scope: !1035)
!1035 = distinct !DILexicalBlock(scope: !1028, file: !16, line: 448, column: 45)
!1036 = !DILocation(line: 449, column: 18, scope: !1035, atomGroup: 8, atomRank: 2)
!1037 = !DILocation(line: 449, column: 18, scope: !1035, atomGroup: 8, atomRank: 1)
!1038 = !DILocation(line: 450, column: 28, scope: !1039)
!1039 = distinct !DILexicalBlock(scope: !1035, file: !16, line: 450, column: 13)
!1040 = !DILocation(line: 450, column: 35, scope: !1039)
!1041 = !DILocation(line: 450, column: 22, scope: !1039, atomGroup: 9, atomRank: 2)
!1042 = !DILocation(line: 450, column: 22, scope: !1039, atomGroup: 9, atomRank: 1)
!1043 = !DILocation(line: 451, column: 22, scope: !1044, atomGroup: 10, atomRank: 1)
!1044 = distinct !DILexicalBlock(scope: !1039, file: !16, line: 450, column: 52)
!1045 = !DILocation(line: 452, column: 9, scope: !1044)
!1046 = !DILocation(line: 454, column: 27, scope: !1000)
!1047 = !DILocation(line: 454, column: 27, scope: !1000, atomGroup: 11, atomRank: 2)
!1048 = !DILocation(line: 454, column: 10, scope: !1000)
!1049 = !DILocation(line: 454, column: 20, scope: !1000, atomGroup: 11, atomRank: 1)
!1050 = !DILocation(line: 455, column: 12, scope: !1051)
!1051 = distinct !DILexicalBlock(scope: !1000, file: !16, line: 455, column: 9)
!1052 = !DILocation(line: 455, column: 28, scope: !1051)
!1053 = !DILocation(line: 455, column: 22, scope: !1051, atomGroup: 12, atomRank: 2)
!1054 = !DILocation(line: 455, column: 22, scope: !1051, atomGroup: 12, atomRank: 1)
!1055 = !DILocation(line: 0, scope: !1051)
!1056 = !DILocation(line: 460, column: 1, scope: !1000, atomGroup: 15, atomRank: 1)
!1057 = distinct !DISubprogram(name: "BtlAnim_PassedRatio", scope: !16, file: !16, line: 463, type: !1058, scopeLine: 463, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1060, keyInstructions: true)
!1058 = !DISubroutineType(types: !1059)
!1059 = !{!4, !151, !173}
!1060 = !{!1061, !1062, !1063, !1064}
!1061 = !DILocalVariable(name: "chr", arg: 1, scope: !1057, file: !16, line: 463, type: !151)
!1062 = !DILocalVariable(name: "ratio", arg: 2, scope: !1057, file: !16, line: 463, type: !173)
!1063 = !DILocalVariable(name: "a", scope: !1057, file: !16, line: 464, type: !483)
!1064 = !DILocalVariable(name: "t", scope: !1057, file: !16, line: 465, type: !173)
!1065 = !DILocation(line: 0, scope: !1057)
!1066 = !DILocation(line: 464, column: 38, scope: !1057)
!1067 = !DILocation(line: 464, column: 59, scope: !1057, atomGroup: 1, atomRank: 3)
!1068 = !DILocation(line: 464, column: 37, scope: !1057, atomGroup: 1, atomRank: 2)
!1069 = !DILocation(line: 465, column: 16, scope: !1057)
!1070 = !DILocation(line: 465, column: 23, scope: !1057, atomGroup: 2, atomRank: 2)
!1071 = !DILocation(line: 467, column: 12, scope: !1072)
!1072 = distinct !DILexicalBlock(scope: !1057, file: !16, line: 467, column: 9)
!1073 = !DILocation(line: 467, column: 24, scope: !1072)
!1074 = !DILocation(line: 467, column: 18, scope: !1072, atomGroup: 3, atomRank: 2)
!1075 = !DILocation(line: 0, scope: !1072)
!1076 = !DILocation(line: 467, column: 18, scope: !1072, atomGroup: 3, atomRank: 1)
!1077 = !DILocation(line: 468, column: 31, scope: !1078, atomGroup: 4, atomRank: 1)
!1078 = distinct !DILexicalBlock(scope: !1079, file: !16, line: 468, column: 13)
!1079 = distinct !DILexicalBlock(scope: !1072, file: !16, line: 467, column: 35)
!1080 = !DILocation(line: 472, column: 31, scope: !1081, atomGroup: 7, atomRank: 1)
!1081 = distinct !DILexicalBlock(scope: !1082, file: !16, line: 472, column: 13)
!1082 = distinct !DILexicalBlock(scope: !1072, file: !16, line: 471, column: 12)
!1083 = !DILocation(line: 476, column: 5, scope: !1057, atomGroup: 10, atomRank: 1)
!1084 = !DILocation(line: 477, column: 1, scope: !1057, atomGroup: 11, atomRank: 1)
!1085 = distinct !DISubprogram(name: "BtlAnim_PassedFrame", scope: !16, file: !16, line: 480, type: !1058, scopeLine: 480, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1086, keyInstructions: true)
!1086 = !{!1087, !1088, !1089}
!1087 = !DILocalVariable(name: "chr", arg: 1, scope: !1085, file: !16, line: 480, type: !151)
!1088 = !DILocalVariable(name: "frame", arg: 2, scope: !1085, file: !16, line: 480, type: !173)
!1089 = !DILocalVariable(name: "a", scope: !1085, file: !16, line: 481, type: !483)
!1090 = !DILocation(line: 0, scope: !1085)
!1091 = !DILocation(line: 481, column: 38, scope: !1085)
!1092 = !DILocation(line: 481, column: 59, scope: !1085, atomGroup: 1, atomRank: 3)
!1093 = !DILocation(line: 481, column: 37, scope: !1085, atomGroup: 1, atomRank: 2)
!1094 = !DILocation(line: 483, column: 12, scope: !1095)
!1095 = distinct !DILexicalBlock(scope: !1085, file: !16, line: 483, column: 9)
!1096 = !DILocation(line: 483, column: 24, scope: !1095)
!1097 = !DILocation(line: 483, column: 18, scope: !1095, atomGroup: 2, atomRank: 2)
!1098 = !DILocation(line: 0, scope: !1095)
!1099 = !DILocation(line: 483, column: 18, scope: !1095, atomGroup: 2, atomRank: 1)
!1100 = !DILocation(line: 484, column: 35, scope: !1101, atomGroup: 3, atomRank: 1)
!1101 = distinct !DILexicalBlock(scope: !1102, file: !16, line: 484, column: 13)
!1102 = distinct !DILexicalBlock(scope: !1095, file: !16, line: 483, column: 35)
!1103 = !DILocation(line: 488, column: 35, scope: !1104, atomGroup: 6, atomRank: 1)
!1104 = distinct !DILexicalBlock(scope: !1105, file: !16, line: 488, column: 13)
!1105 = distinct !DILexicalBlock(scope: !1095, file: !16, line: 487, column: 12)
!1106 = !DILocation(line: 492, column: 5, scope: !1085, atomGroup: 9, atomRank: 1)
!1107 = !DILocation(line: 493, column: 1, scope: !1085, atomGroup: 10, atomRank: 1)
!1108 = distinct !DISubprogram(name: "BtlAnim_InRatioRange", scope: !16, file: !16, line: 496, type: !1109, scopeLine: 496, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1111, keyInstructions: true)
!1109 = !DISubroutineType(types: !1110)
!1110 = !{!4, !151, !173, !173}
!1111 = !{!1112, !1113, !1114, !1115}
!1112 = !DILocalVariable(name: "chr", arg: 1, scope: !1108, file: !16, line: 496, type: !151)
!1113 = !DILocalVariable(name: "lo", arg: 2, scope: !1108, file: !16, line: 496, type: !173)
!1114 = !DILocalVariable(name: "hi", arg: 3, scope: !1108, file: !16, line: 496, type: !173)
!1115 = !DILocalVariable(name: "len", scope: !1108, file: !16, line: 497, type: !173)
!1116 = !DILocation(line: 0, scope: !1108)
!1117 = !DILocation(line: 497, column: 15, scope: !1108)
!1118 = !DILocation(line: 497, column: 41, scope: !1108)
!1119 = !DILocation(line: 497, column: 41, scope: !1108, atomGroup: 1, atomRank: 2)
!1120 = !DILocation(line: 499, column: 42, scope: !1108)
!1121 = !DILocation(line: 499, column: 52, scope: !1108)
!1122 = !DILocalVariable(name: "chr", arg: 1, scope: !1123, file: !16, line: 503, type: !151)
!1123 = distinct !DISubprogram(name: "BtlAnim_InFrameRange", scope: !16, file: !16, line: 503, type: !1109, scopeLine: 503, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1124, keyInstructions: true)
!1124 = !{!1122, !1125, !1126, !1127}
!1125 = !DILocalVariable(name: "lo", arg: 2, scope: !1123, file: !16, line: 503, type: !173)
!1126 = !DILocalVariable(name: "hi", arg: 3, scope: !1123, file: !16, line: 503, type: !173)
!1127 = !DILocalVariable(name: "a", scope: !1123, file: !16, line: 504, type: !483)
!1128 = !DILocation(line: 0, scope: !1123, inlinedAt: !1129)
!1129 = distinct !DILocation(line: 499, column: 12, scope: !1108)
!1130 = !DILocation(line: 504, column: 38, scope: !1123, inlinedAt: !1129)
!1131 = !DILocation(line: 504, column: 59, scope: !1123, inlinedAt: !1129, atomGroup: 1, atomRank: 3)
!1132 = !DILocation(line: 504, column: 37, scope: !1123, inlinedAt: !1129, atomGroup: 1, atomRank: 2)
!1133 = !DILocation(line: 506, column: 12, scope: !1134, inlinedAt: !1129)
!1134 = distinct !DILexicalBlock(scope: !1123, file: !16, line: 506, column: 9)
!1135 = !DILocation(line: 506, column: 24, scope: !1134, inlinedAt: !1129)
!1136 = !DILocation(line: 506, column: 18, scope: !1134, inlinedAt: !1129, atomGroup: 2, atomRank: 2)
!1137 = !DILocation(line: 0, scope: !1134, inlinedAt: !1129)
!1138 = !DILocation(line: 506, column: 18, scope: !1134, inlinedAt: !1129, atomGroup: 2, atomRank: 1)
!1139 = !DILocation(line: 507, column: 32, scope: !1140, inlinedAt: !1129, atomGroup: 3, atomRank: 1)
!1140 = distinct !DILexicalBlock(scope: !1141, file: !16, line: 507, column: 13)
!1141 = distinct !DILexicalBlock(scope: !1134, file: !16, line: 506, column: 35)
!1142 = !DILocation(line: 511, column: 32, scope: !1143, inlinedAt: !1129, atomGroup: 6, atomRank: 1)
!1143 = distinct !DILexicalBlock(scope: !1144, file: !16, line: 511, column: 13)
!1144 = distinct !DILexicalBlock(scope: !1134, file: !16, line: 510, column: 12)
!1145 = !DILocation(line: 515, column: 5, scope: !1123, inlinedAt: !1129, atomGroup: 9, atomRank: 1)
!1146 = !DILocation(line: 499, column: 5, scope: !1108, atomGroup: 3, atomRank: 1)
!1147 = !DILocation(line: 0, scope: !1123)
!1148 = !DILocation(line: 504, column: 38, scope: !1123)
!1149 = !DILocation(line: 504, column: 59, scope: !1123, atomGroup: 1, atomRank: 3)
!1150 = !DILocation(line: 504, column: 37, scope: !1123, atomGroup: 1, atomRank: 2)
!1151 = !DILocation(line: 506, column: 12, scope: !1134)
!1152 = !DILocation(line: 506, column: 24, scope: !1134)
!1153 = !DILocation(line: 506, column: 18, scope: !1134, atomGroup: 2, atomRank: 2)
!1154 = !DILocation(line: 0, scope: !1134)
!1155 = !DILocation(line: 506, column: 18, scope: !1134, atomGroup: 2, atomRank: 1)
!1156 = !DILocation(line: 507, column: 32, scope: !1140, atomGroup: 3, atomRank: 1)
!1157 = !DILocation(line: 511, column: 32, scope: !1143, atomGroup: 6, atomRank: 1)
!1158 = !DILocation(line: 515, column: 5, scope: !1123, atomGroup: 9, atomRank: 1)
!1159 = !DILocation(line: 516, column: 1, scope: !1123, atomGroup: 10, atomRank: 1)
!1160 = distinct !DISubprogram(name: "BtlAnim_IsNew", scope: !16, file: !16, line: 519, type: !820, scopeLine: 519, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1161, keyInstructions: true)
!1161 = !{!1162}
!1162 = !DILocalVariable(name: "chr", arg: 1, scope: !1160, file: !16, line: 519, type: !151)
!1163 = !DILocation(line: 0, scope: !1160)
!1164 = !DILocation(line: 520, column: 12, scope: !1160)
!1165 = !DILocation(line: 520, column: 40, scope: !1160, atomGroup: 1, atomRank: 3)
!1166 = !DILocation(line: 520, column: 40, scope: !1160, atomGroup: 1, atomRank: 2)
!1167 = !DILocation(line: 520, column: 5, scope: !1160, atomGroup: 1, atomRank: 1)
!1168 = distinct !DISubprogram(name: "BtlAnim_WasNew", scope: !16, file: !16, line: 524, type: !820, scopeLine: 524, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !0, retainedNodes: !1169, keyInstructions: true)
!1169 = !{!1170}
!1170 = !DILocalVariable(name: "chr", arg: 1, scope: !1168, file: !16, line: 524, type: !151)
!1171 = !DILocation(line: 0, scope: !1168)
!1172 = !DILocation(line: 525, column: 12, scope: !1168)
!1173 = !DILocation(line: 525, column: 44, scope: !1168, atomGroup: 1, atomRank: 3)
!1174 = !DILocation(line: 525, column: 44, scope: !1168, atomGroup: 1, atomRank: 2)
!1175 = !DILocation(line: 525, column: 5, scope: !1168, atomGroup: 1, atomRank: 1)
!1176 = !DISubprogram(name: "BtlChar_TestPrevFlag", scope: !16, file: !16, line: 25, type: !646, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
