; ModuleID = '/src/src/battle/btl_char_fx_c.c'
source_filename = "/src/src/battle/btl_char_fx_c.c"
target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-w64-windows-gnu"

%struct.FxPosArg = type { %struct.Vec4, %struct.Vec4, i32, i32, i32, i32 }
%struct.Vec4 = type { float, float, float, float }

@BtlFx_UpdateStageFx.storyWas = internal unnamed_addr global i32 0, align 4, !dbg !0
@BtlFx_UpdateStageFx.storyOn = internal unnamed_addr global i32 0, align 4, !dbg !77
@gSaveData = external local_unnamed_addr global i32, align 4
@sStorySbcRetained = internal unnamed_addr global i32 -1, align 4, !dbg !83
@sStorySbcReleasing = internal unnamed_addr global i1 false, align 4, !dbg !94
@sThirdState = internal unnamed_addr global i32 0, align 4, !dbg !81
@sThirdWait = internal unnamed_addr global i32 0, align 4, !dbg !85

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_HandleImpactEvents(ptr noundef %0) local_unnamed_addr #0 !dbg !103 {
  %2 = alloca %struct.FxPosArg, align 4, !DIAssignID !212
    #dbg_assign(i1 poison, !109, !DIExpression(), !212, ptr %2, !DIExpression(), !213)
    #dbg_value(ptr %0, !108, !DIExpression(), !213)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !214
    #dbg_value(float 0.000000e+00, !119, !DIExpression(), !213)
    #dbg_value(i32 0, !120, !DIExpression(), !213)
    #dbg_value(i32 0, !121, !DIExpression(), !213)
    #dbg_value(i32 0, !122, !DIExpression(), !213)
    #dbg_value(i32 0, !123, !DIExpression(), !213)
    #dbg_value(i32 0, !124, !DIExpression(), !213)
    #dbg_value(i32 0, !125, !DIExpression(), !213)
    #dbg_value(float 0.000000e+00, !126, !DIExpression(), !213)
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !215
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !216
    #dbg_value(ptr addrspace(271) %4, !127, !DIExpression(), !213)
  %5 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 256) #8, !dbg !217
  %6 = icmp eq i32 %5, 0, !dbg !219
  br i1 %6, label %7, label %10, !dbg !220

7:                                                ; preds = %1
    #dbg_value(float 0.000000e+00, !119, !DIExpression(), !213)
    #dbg_value(i32 0, !120, !DIExpression(), !213)
    #dbg_value(i32 poison, !121, !DIExpression(), !213)
    #dbg_value(i32 0, !122, !DIExpression(), !213)
    #dbg_value(float 0.000000e+00, !126, !DIExpression(), !213)
    #dbg_value(i32 0, !125, !DIExpression(), !213)
    #dbg_value(i32 poison, !124, !DIExpression(), !213)
    #dbg_value(i32 0, !123, !DIExpression(), !213)
  %8 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 128) #8, !dbg !221
  %9 = icmp eq i32 %8, 0, !dbg !223
  br i1 %9, label %100, label %18, !dbg !224

10:                                               ; preds = %1
    #dbg_value(i32 15, !122, !DIExpression(), !213)
  %11 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #8, !dbg !225
  %12 = icmp slt i32 %11, 0, !dbg !228
  %13 = select i1 %12, i32 0, i32 15, !dbg !229
    #dbg_value(i32 %13, !122, !DIExpression(), !213)
    #dbg_value(float 5.000000e+00, !126, !DIExpression(), !213)
  %14 = tail call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !230
  %15 = add nsw i32 %14, 2, !dbg !231
    #dbg_value(float 0x3FB9999980000000, !119, !DIExpression(), !213)
    #dbg_value(i32 77, !120, !DIExpression(), !213)
    #dbg_value(i32 poison, !121, !DIExpression(), !213)
    #dbg_value(i32 %15, !125, !DIExpression(), !213)
    #dbg_value(i32 poison, !124, !DIExpression(), !213)
    #dbg_value(i32 9, !123, !DIExpression(), !213)
  %16 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 128) #8, !dbg !221
  %17 = icmp eq i32 %16, 0, !dbg !232
  br i1 %17, label %22, label %18, !dbg !233

18:                                               ; preds = %10, %7
    #dbg_value(i32 3, !122, !DIExpression(), !213)
  %19 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #8, !dbg !234
  %20 = icmp slt i32 %19, 0, !dbg !237
  %21 = select i1 %20, i32 3, i32 16, !dbg !238
    #dbg_value(float 0x3FC9999980000000, !119, !DIExpression(), !213)
    #dbg_value(i32 54, !120, !DIExpression(), !213)
    #dbg_value(i32 1, !121, !DIExpression(), !213)
    #dbg_value(i32 %21, !122, !DIExpression(), !213)
    #dbg_value(float 1.000000e+01, !126, !DIExpression(), !213)
    #dbg_value(i32 73, !125, !DIExpression(), !213)
    #dbg_value(i32 poison, !124, !DIExpression(), !213)
    #dbg_value(i32 10, !123, !DIExpression(), !213)
  br label %22, !dbg !239

22:                                               ; preds = %10, %18
  %23 = phi float [ 0x3FC9999980000000, %18 ], [ 0x3FB9999980000000, %10 ]
  %24 = phi i32 [ 54, %18 ], [ 77, %10 ]
  %25 = phi i32 [ %21, %18 ], [ %13, %10 ]
  %26 = phi float [ 1.000000e+01, %18 ], [ 5.000000e+00, %10 ]
  %27 = phi i32 [ 73, %18 ], [ %15, %10 ]
  %28 = phi i64 [ 128, %18 ], [ 256, %10 ]
  %29 = phi i32 [ 10, %18 ], [ 9, %10 ]
  %30 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !240
  %31 = load i32, ptr %30, align 4, !dbg !240
  %32 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %31) #8, !dbg !242
  %33 = icmp eq i32 %32, 0, !dbg !243
  br i1 %33, label %34, label %40, !dbg !244

34:                                               ; preds = %22
  %35 = load i32, ptr %30, align 4, !dbg !245
  %36 = tail call i32 @BtlCharApi_HasWeaponOut(i32 noundef %35) #8, !dbg !246
  %37 = icmp eq i32 %36, 0, !dbg !247
  %38 = select i1 %37, i32 %27, i32 %24, !dbg !248
  %39 = select i1 %37, i32 %25, i32 %29, !dbg !248
  br label %40, !dbg !248

40:                                               ; preds = %34, %22
  %41 = phi i32 [ %27, %22 ], [ %38, %34 ], !dbg !213
  %42 = phi i32 [ %25, %22 ], [ %39, %34 ], !dbg !213
    #dbg_value(i32 %42, !122, !DIExpression(), !213)
    #dbg_value(i32 %41, !125, !DIExpression(), !213)
  %43 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 2624, !dbg !249
  %44 = load i32, ptr addrspace(271) %43, align 4, !dbg !249
  %45 = and i32 %44, 2, !dbg !250
  %46 = icmp eq i32 %45, 0, !dbg !251
  br i1 %46, label %72, label %47, !dbg !252

47:                                               ; preds = %40
  %48 = tail call i32 @BtlAnim_TestAttr(ptr noundef nonnull %0, i64 noundef 134217728) #8, !dbg !253
  %49 = icmp eq i32 %48, 0, !dbg !254
  br i1 %49, label %50, label %71, !dbg !255

50:                                               ; preds = %47
    #dbg_value(ptr %2, !201, !DIExpression(), !256)
  %51 = tail call i32 @BtlObjAnim_GetEventArg(ptr noundef %3, i64 noundef %28) #8, !dbg !257
  %52 = tail call i32 @BtlObjAnim_MaskToNode(i32 noundef %51) #8, !dbg !258
    #dbg_value(i32 %52, !210, !DIExpression(), !256)
  %53 = load i32, ptr %30, align 4, !dbg !259
    #dbg_value(i32 %53, !211, !DIExpression(), !256)
  call void @BtlCharApi_GetNodePos(i32 noundef %53, i32 noundef %52, ptr noundef nonnull %2) #8, !dbg !260
  %54 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !261
  store float 1.000000e+00, ptr %54, align 4, !dbg !262, !DIAssignID !263
    #dbg_assign(float 1.000000e+00, !109, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !263, ptr %54, !DIExpression(), !213)
  %55 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #8, !dbg !264
  %56 = getelementptr inbounds nuw i8, ptr %55, i64 20, !dbg !265
  %57 = load float, ptr %56, align 4, !dbg !265
  %58 = call float @Mathf_Sin(float noundef %57) #8, !dbg !266
  %59 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !267
  store float %58, ptr %59, align 4, !dbg !268, !DIAssignID !269
    #dbg_assign(float %58, !109, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !269, ptr %59, !DIExpression(), !213)
  %60 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !270
  store float 0.000000e+00, ptr %60, align 4, !dbg !271, !DIAssignID !272
    #dbg_assign(float 0.000000e+00, !109, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !272, ptr %60, !DIExpression(), !213)
  %61 = call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #8, !dbg !273
  %62 = getelementptr inbounds nuw i8, ptr %61, i64 20, !dbg !274
  %63 = load float, ptr %62, align 4, !dbg !274
  %64 = call float @Mathf_Cos(float noundef %63) #8, !dbg !275
  %65 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !276
  store float %64, ptr %65, align 4, !dbg !277, !DIAssignID !278
    #dbg_assign(float %64, !109, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !278, ptr %65, !DIExpression(), !213)
  %66 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !279
  store i32 %42, ptr %66, align 4, !dbg !280, !DIAssignID !281
    #dbg_assign(i32 %42, !109, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !281, ptr %66, !DIExpression(), !213)
  %67 = load i32, ptr %30, align 4, !dbg !282
  %68 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !283
  store i32 %67, ptr %68, align 4, !dbg !284, !DIAssignID !285
    #dbg_assign(i32 %67, !109, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !285, ptr %68, !DIExpression(), !213)
  %69 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !286
  store float 0.000000e+00, ptr %69, align 4, !dbg !287, !DIAssignID !288
    #dbg_assign(float 0.000000e+00, !109, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !288, ptr %69, !DIExpression(), !213)
  %70 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !289
  store i32 0, ptr %70, align 4, !dbg !290, !DIAssignID !291
    #dbg_assign(i32 0, !109, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !291, ptr %70, !DIExpression(), !213)
  call void @EftImpact_SpawnHit(ptr noundef nonnull %2) #8, !dbg !292
  br label %71, !dbg !293

71:                                               ; preds = %50, %47
  call void @ChrCam_AddShake(ptr noundef nonnull %0, float noundef %26, float noundef %23) #8, !dbg !294
  br label %72, !dbg !295

72:                                               ; preds = %71, %40
  call void @BtlCharSnd_PlayCommon(ptr noundef nonnull %0, i32 noundef %41) #8, !dbg !296
  %73 = call i32 @BtlAnim_GetId(ptr noundef nonnull %0) #8, !dbg !297
  %74 = call i32 @BtlAnim_GetFlags(i32 noundef %73) #8, !dbg !299
  %75 = and i32 %74, 16, !dbg !300
  %76 = icmp eq i32 %75, 0, !dbg !301
  br i1 %76, label %84, label %77, !dbg !302

77:                                               ; preds = %72
  %78 = ptrtoint ptr %0 to i64, !dbg !303
  %79 = trunc i64 %78 to i32, !dbg !303
    #dbg_value(i32 %79, !120, !DIExpression(), !213)
  %80 = inttoptr i32 %79 to ptr addrspace(271), !dbg !305
  %81 = addrspacecast ptr addrspace(271) %80 to ptr, !dbg !305
  %82 = call i32 @BtlOpp_GetPlayer(ptr noundef %81) #8, !dbg !306
  %83 = call ptr @BtlChar_Get(i32 noundef %82) #8, !dbg !307
    #dbg_value(ptr addrspace(271) poison, !199, !DIExpression(), !213)
  br label %91, !dbg !308

84:                                               ; preds = %72
    #dbg_value(ptr addrspace(271) poison, !199, !DIExpression(), !213)
  %85 = call i32 @BtlOpp_GetPlayer(ptr noundef nonnull %0) #8, !dbg !309
  %86 = call ptr @BtlChar_Get(i32 noundef %85) #8, !dbg !311
  %87 = ptrtoint ptr %86 to i64, !dbg !312
  %88 = trunc i64 %87 to i32, !dbg !312
    #dbg_value(i32 %88, !120, !DIExpression(), !213)
  %89 = inttoptr i32 %88 to ptr addrspace(271), !dbg !313
  %90 = addrspacecast ptr addrspace(271) %89 to ptr, !dbg !313
  br label %91

91:                                               ; preds = %84, %77
  %92 = phi ptr [ %90, %84 ], [ %81, %77 ], !dbg !313
  %93 = phi ptr [ %0, %84 ], [ %83, %77 ]
    #dbg_value(i32 poison, !120, !DIExpression(), !213)
    #dbg_value(ptr addrspace(271) poison, !199, !DIExpression(), !213)
  %94 = call i32 @BtlChar_TestFlag(ptr noundef %93, i32 noundef 315) #8, !dbg !315
  %95 = icmp ne i32 %94, 0, !dbg !316
    #dbg_value(i1 %95, !200, !DIExpression(DW_OP_not, DW_OP_LLVM_convert, 1, DW_ATE_unsigned, DW_OP_LLVM_convert, 32, DW_ATE_unsigned, DW_OP_stack_value), !213)
  %96 = call i32 @BtlChar_IsFrozen(ptr noundef %92) #8, !dbg !317
  %97 = icmp ne i32 %96, 0, !dbg !318
  %98 = select i1 %97, i1 true, i1 %95, !dbg !319
    #dbg_value(i32 poison, !200, !DIExpression(), !213)
  br i1 %98, label %100, label %99, !dbg !320

99:                                               ; preds = %91
  call void @BtlChar_PlayVoice(ptr noundef %92, i32 noundef 1) #8, !dbg !322
  br label %100, !dbg !324

100:                                              ; preds = %7, %91, %99
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !325
  ret void, !dbg !326
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !327 dso_local ptr @BtlChar_GetObj(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !331 dso_local i32 @BtlAnim_TestAttr(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !334 dso_local i32 @BtlAct_GetCurrentClass(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !337 dso_local i32 @BtlChar_FrameMod(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !340 dso_local i32 @BtlCharApi_IsInRushSequence(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !341 dso_local i32 @BtlCharApi_HasWeaponOut(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !342 dso_local i32 @BtlObjAnim_MaskToNode(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !343 dso_local i32 @BtlObjAnim_GetEventArg(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !346 dso_local void @BtlCharApi_GetNodePos(i32 noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(ptr captures(none)) #1

; Function Attrs: noimplicitfloat
declare !dbg !349 dso_local float @Mathf_Sin(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !352 dso_local ptr @BtlChar_GetPos(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !378 dso_local float @Mathf_Cos(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !379 dso_local void @EftImpact_SpawnHit(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !383 dso_local void @ChrCam_AddShake(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !386 dso_local void @BtlCharSnd_PlayCommon(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !389 dso_local i32 @BtlAnim_GetFlags(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !390 dso_local i32 @BtlAnim_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !391 dso_local ptr @BtlChar_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !394 dso_local i32 @BtlOpp_GetPlayer(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !395 dso_local i32 @BtlChar_TestFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !398 dso_local i32 @BtlChar_IsFrozen(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !399 dso_local void @BtlChar_PlayVoice(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_HandleEvent1(ptr noundef %0) local_unnamed_addr #0 !dbg !400 {
    #dbg_value(ptr %0, !402, !DIExpression(), !404)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !405
    #dbg_value(ptr addrspace(271) poison, !403, !DIExpression(), !404)
  %3 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 1) #8, !dbg !406
  %4 = icmp eq i32 %3, 0, !dbg !408
  br i1 %4, label %16, label %5, !dbg !409

5:                                                ; preds = %1
  %6 = tail call i32 @BtlAtk_GetId(ptr noundef %0) #8, !dbg !410
  %7 = icmp eq i32 %6, -1, !dbg !413
  br i1 %7, label %16, label %8, !dbg !414

8:                                                ; preds = %5
  %9 = tail call i32 @BtlAtk_GetFlags(ptr noundef %0) #8, !dbg !415
  %10 = and i32 %9, 524288, !dbg !418
  %11 = icmp eq i32 %10, 0, !dbg !419
  br i1 %11, label %16, label %12, !dbg !420

12:                                               ; preds = %8
  %13 = tail call i32 @BtlObjAnim_QueryEvent(ptr noundef %2, i64 noundef 1, i32 noundef 0, i32 noundef 5) #8, !dbg !421
  %14 = icmp eq i32 %13, 1, !dbg !424
  br i1 %14, label %15, label %16, !dbg !425

15:                                               ; preds = %12
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 27) #8, !dbg !426
  br label %16, !dbg !428

16:                                               ; preds = %5, %12, %15, %8, %1
  ret void, !dbg !429
}

; Function Attrs: noimplicitfloat
declare !dbg !430 dso_local i32 @BtlAtk_GetId(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !431 dso_local i32 @BtlAtk_GetFlags(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !432 dso_local i32 @BtlObjAnim_QueryEvent(ptr noundef, i64 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !435 dso_local void @BtlChar_SetFxBit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_HandleFlag30Events(ptr noundef %0) local_unnamed_addr #0 !dbg !436 {
    #dbg_value(ptr %0, !438, !DIExpression(), !439)
  %2 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 33554432) #8, !dbg !440
  %3 = icmp eq i32 %2, 0, !dbg !442
  br i1 %3, label %5, label %4, !dbg !443

4:                                                ; preds = %1
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 48) #8, !dbg !444
  br label %5, !dbg !446

5:                                                ; preds = %4, %1
  %6 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 67108864) #8, !dbg !447
  %7 = icmp eq i32 %6, 0, !dbg !449
  br i1 %7, label %9, label %8, !dbg !450

8:                                                ; preds = %5
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 48) #8, !dbg !451
  br label %9, !dbg !453

9:                                                ; preds = %8, %5
  ret void, !dbg !454
}

; Function Attrs: noimplicitfloat
declare !dbg !455 dso_local void @BtlChar_SetHeldFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !456 dso_local void @BtlChar_ClearFlag(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_PlaySwingSound(ptr noundef %0) local_unnamed_addr #0 !dbg !457 {
    #dbg_value(ptr %0, !459, !DIExpression(), !461)
  %2 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 145) #8, !dbg !462
  %3 = icmp eq i32 %2, 0, !dbg !464
  br i1 %3, label %4, label %18, !dbg !465

4:                                                ; preds = %1
  %5 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 2) #8, !dbg !466
  %6 = icmp eq i32 %5, 0, !dbg !469
  br i1 %6, label %18, label %7, !dbg !470

7:                                                ; preds = %4
  %8 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 96) #8, !dbg !471
  %9 = icmp eq i32 %8, 0, !dbg !474
  br i1 %9, label %13, label %10, !dbg !475

10:                                               ; preds = %7
  %11 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 92) #8, !dbg !476
  %12 = icmp eq i32 %11, 0, !dbg !477
  br i1 %12, label %18, label %13, !dbg !478

13:                                               ; preds = %10, %7
  %14 = tail call i32 @BtlAtk_GetHitSoundLevel(ptr noundef %0) #8, !dbg !479
  %15 = tail call i32 @BtlChar_GetHitSoundLine(i32 noundef %14) #8, !dbg !481
    #dbg_value(i32 %15, !460, !DIExpression(), !461)
  %16 = icmp sgt i32 %15, -1, !dbg !482
  br i1 %16, label %17, label %18, !dbg !484

17:                                               ; preds = %13
  tail call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef %15) #8, !dbg !485
  br label %18, !dbg !487

18:                                               ; preds = %4, %13, %17, %10, %1
  ret void, !dbg !488
}

; Function Attrs: noimplicitfloat
declare !dbg !489 dso_local i32 @BtlChar_GetHitSoundLine(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !490 dso_local i32 @BtlAtk_GetHitSoundLevel(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_SpawnPartFxEvent8(ptr noundef %0) local_unnamed_addr #0 !dbg !491 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !500
    #dbg_assign(i1 poison, !494, !DIExpression(), !500, ptr %2, !DIExpression(), !501)
    #dbg_value(ptr %0, !493, !DIExpression(), !501)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !502
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !503
    #dbg_value(ptr addrspace(271) poison, !495, !DIExpression(), !501)
  %4 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 8) #8, !dbg !504
  %5 = icmp eq i32 %4, 0, !dbg !506
  br i1 %5, label %24, label %6, !dbg !507

6:                                                ; preds = %1
  %7 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !508
    #dbg_value(ptr addrspace(271) %7, !495, !DIExpression(), !501)
  %8 = tail call i32 @BtlObjAnim_GetEventArg(ptr noundef %3, i64 noundef 8) #8, !dbg !509
    #dbg_value(i32 %8, !496, !DIExpression(), !501)
    #dbg_value(i32 0, !497, !DIExpression(), !501)
  %9 = getelementptr inbounds nuw i8, ptr %2, i64 12
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 2464
  %11 = addrspacecast ptr addrspace(271) %10 to ptr
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 12
  br label %13, !dbg !511

13:                                               ; preds = %6, %21
  %14 = phi i32 [ 0, %6 ], [ %22, %21 ]
    #dbg_value(i32 %14, !497, !DIExpression(), !501)
  %15 = shl nuw nsw i32 1, %14, !dbg !512
  %16 = and i32 %15, %8, !dbg !515
    #dbg_value(i32 %16, !499, !DIExpression(), !501)
  %17 = icmp eq i32 %16, 0, !dbg !516
  br i1 %17, label %21, label %18, !dbg !518

18:                                               ; preds = %13
  %19 = call i32 @BtlObjAnim_MaskToNode(i32 noundef %16) #8, !dbg !519
    #dbg_value(i32 %19, !498, !DIExpression(), !501)
  call void @BtlObj_GetNodeVelocity(ptr noundef %3, i32 noundef %19, ptr noundef nonnull %2) #8, !dbg !521
  store float 0.000000e+00, ptr %9, align 4, !dbg !522, !DIAssignID !523
    #dbg_assign(float 0.000000e+00, !494, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !523, ptr %9, !DIExpression(), !501)
  call void @Mtx_MulVec4(ptr noundef nonnull %2, ptr noundef %11, ptr noundef nonnull %2) #8, !dbg !524
  %20 = load i32, ptr %12, align 4, !dbg !525
  call void @EftSpdLine_SpawnPartStreaks(i32 noundef %20, ptr noundef nonnull %2, i32 noundef %19) #8, !dbg !526
  br label %21, !dbg !527

21:                                               ; preds = %13, %18
  %22 = add nuw nsw i32 %14, 1, !dbg !528
    #dbg_value(i32 %22, !497, !DIExpression(), !501)
  %23 = icmp eq i32 %22, 19, !dbg !529
  br i1 %23, label %24, label %13, !dbg !530, !llvm.loop !531

24:                                               ; preds = %21, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !534
  ret void, !dbg !535
}

; Function Attrs: noimplicitfloat
declare !dbg !536 dso_local void @BtlObj_GetNodeVelocity(ptr noundef, i32 noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !539 dso_local void @Mtx_MulVec4(ptr noundef, ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !543 dso_local void @EftSpdLine_SpawnPartStreaks(i32 noundef, ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_SpawnPartFlashes(ptr noundef %0) local_unnamed_addr #0 !dbg !546 {
  %2 = alloca %struct.FxPosArg, align 4, !DIAssignID !566
    #dbg_assign(i1 poison, !549, !DIExpression(), !566, ptr %2, !DIExpression(), !567)
    #dbg_value(ptr %0, !548, !DIExpression(), !567)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !568
  %3 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !569
    #dbg_value(ptr addrspace(271) poison, !550, !DIExpression(), !567)
  %4 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 16777216) #8, !dbg !570
  %5 = icmp eq i32 %4, 0, !dbg !571
  br i1 %5, label %40, label %6, !dbg !572

6:                                                ; preds = %1
  %7 = tail call i32 @BtlObjAnim_GetEventArg(ptr noundef %3, i64 noundef 16777216) #8, !dbg !573
    #dbg_value(i32 %7, !551, !DIExpression(), !567)
  %8 = icmp eq i32 %7, 0, !dbg !574
  br i1 %8, label %40, label %9, !dbg !575

9:                                                ; preds = %6
  %10 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !576
  %11 = getelementptr inbounds nuw i8, ptr %10, i64 20, !dbg !577
  %12 = load float, ptr %11, align 4, !dbg !577
  %13 = tail call float @Mathf_Sin(float noundef %12) #8, !dbg !578
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !579
  store float %13, ptr %14, align 4, !dbg !580, !DIAssignID !581
    #dbg_assign(float %13, !549, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !581, ptr %14, !DIExpression(), !567)
  %15 = getelementptr inbounds nuw i8, ptr %2, i64 20, !dbg !582
  store float 0.000000e+00, ptr %15, align 4, !dbg !583, !DIAssignID !584
    #dbg_assign(float 0.000000e+00, !549, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !584, ptr %15, !DIExpression(), !567)
  %16 = tail call ptr @BtlChar_GetPos(ptr noundef %0) #8, !dbg !585
  %17 = getelementptr inbounds nuw i8, ptr %16, i64 20, !dbg !586
  %18 = load float, ptr %17, align 4, !dbg !586
  %19 = tail call float @Mathf_Cos(float noundef %18) #8, !dbg !587
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !588
  store float %19, ptr %20, align 4, !dbg !589, !DIAssignID !590
    #dbg_assign(float %19, !549, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !590, ptr %20, !DIExpression(), !567)
  %21 = getelementptr inbounds nuw i8, ptr %2, i64 32, !dbg !591
  store i32 12, ptr %21, align 4, !dbg !592, !DIAssignID !593
    #dbg_assign(i32 12, !549, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !593, ptr %21, !DIExpression(), !567)
  %22 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !594
  %23 = load i32, ptr %22, align 4, !dbg !595
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 36, !dbg !596
  store i32 %23, ptr %24, align 4, !dbg !597, !DIAssignID !598
    #dbg_assign(i32 %23, !549, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !598, ptr %24, !DIExpression(), !567)
  %25 = getelementptr inbounds nuw i8, ptr %2, i64 28, !dbg !599
  store float 0.000000e+00, ptr %25, align 4, !dbg !600, !DIAssignID !601
    #dbg_assign(float 0.000000e+00, !549, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !601, ptr %25, !DIExpression(), !567)
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !602
  store i32 0, ptr %26, align 4, !dbg !603, !DIAssignID !604
    #dbg_assign(i32 0, !549, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !604, ptr %26, !DIExpression(), !567)
    #dbg_value(i32 0, !552, !DIExpression(), !567)
  %27 = getelementptr inbounds nuw i8, ptr %2, i64 12
  br label %28, !dbg !605

28:                                               ; preds = %9, %36
  %29 = phi i32 [ 0, %9 ], [ %37, %36 ]
    #dbg_value(i32 %29, !552, !DIExpression(), !567)
  %30 = shl nuw i32 1, %29, !dbg !606
  %31 = and i32 %30, %7, !dbg !607
    #dbg_value(i32 %31, !553, !DIExpression(), !567)
  %32 = icmp eq i32 %31, 0, !dbg !608
  br i1 %32, label %36, label %33, !dbg !609

33:                                               ; preds = %28
    #dbg_value(ptr %2, !554, !DIExpression(), !610)
  %34 = call i32 @BtlObjAnim_MaskToNode(i32 noundef %31) #8, !dbg !611
    #dbg_value(i32 %34, !564, !DIExpression(), !610)
  %35 = load i32, ptr %22, align 4, !dbg !612
    #dbg_value(i32 %35, !565, !DIExpression(), !610)
  call void @BtlCharApi_GetNodePos(i32 noundef %35, i32 noundef %34, ptr noundef nonnull %2) #8, !dbg !613
  store float 1.000000e+00, ptr %27, align 4, !dbg !614, !DIAssignID !615
    #dbg_assign(float 1.000000e+00, !549, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !615, ptr %27, !DIExpression(), !567)
  call void @EftImpact_SpawnHit(ptr noundef nonnull %2) #8, !dbg !616
  br label %36, !dbg !617

36:                                               ; preds = %28, %33
  %37 = add nuw nsw i32 %29, 1, !dbg !618
    #dbg_value(i32 %37, !552, !DIExpression(), !567)
  %38 = icmp eq i32 %37, 32, !dbg !619
  br i1 %38, label %39, label %28, !dbg !620, !llvm.loop !621

39:                                               ; preds = %36
  call void @BtlCharSnd_PlayCommon(ptr noundef %0, i32 noundef 75) #8, !dbg !624
  br label %40, !dbg !625

40:                                               ; preds = %6, %39, %1
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !626
  ret void, !dbg !627
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlFx_PushBackOnEvent400(ptr noundef %0) local_unnamed_addr #0 !dbg !628 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !654
    #dbg_value(ptr %0, !630, !DIExpression(), !655)
  %3 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #8, !dbg !656
  %4 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %3) #8, !dbg !657
  %5 = icmp eq i32 %4, 0, !dbg !658
  br i1 %5, label %51, label %6, !dbg !659

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !660
  %8 = load i32, ptr %7, align 4, !dbg !660
  %9 = tail call i32 @BtlCharApi_IsInRushSequence(i32 noundef %8) #8, !dbg !661
  %10 = icmp eq i32 %9, 0, !dbg !662
  br i1 %10, label %51, label %11, !dbg !663

11:                                               ; preds = %6
  %12 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef nonnull %0) #8, !dbg !664
    #dbg_value(i32 %12, !631, !DIExpression(), !665)
    #dbg_value(ptr %0, !638, !DIExpression(), !665)
  %13 = tail call i32 @BtlSuper_GetFlagsA(ptr noundef nonnull %0, i32 noundef %12) #8, !dbg !666
  %14 = and i32 %13, 16777216, !dbg !667
  %15 = icmp eq i32 %14, 0, !dbg !668
  br i1 %15, label %16, label %51, !dbg !669

16:                                               ; preds = %11
  %17 = tail call i32 @BtlAnim_TestAttr(ptr noundef nonnull %0, i64 noundef 1024) #8, !dbg !670
  %18 = icmp eq i32 %17, 0, !dbg !672
  br i1 %18, label %20, label %19, !dbg !673

19:                                               ; preds = %16
  tail call void @BtlChar_SetHeldFlag(ptr noundef nonnull %0, i32 noundef 159) #8, !dbg !674
  br label %20, !dbg !676

20:                                               ; preds = %19, %16
  %21 = tail call i32 @BtlChar_TestFlag(ptr noundef nonnull %0, i32 noundef 159) #8, !dbg !677
  %22 = icmp eq i32 %21, 0, !dbg !678
  br i1 %22, label %51, label %23, !dbg !679

23:                                               ; preds = %20
    #dbg_value(float 5.000000e+00, !639, !DIExpression(), !680)
    #dbg_value(float 1.000000e+00, !644, !DIExpression(), !680)
  %24 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #8, !dbg !681
  %25 = getelementptr inbounds nuw i8, ptr %24, i64 20, !dbg !682
  %26 = load float, ptr %25, align 4, !dbg !682
  %27 = fadd float %26, 0x400921FB40000000, !dbg !683
  %28 = tail call float @BtlUtil_WrapAngle(float noundef %27) #8, !dbg !684
    #dbg_value(float %28, !645, !DIExpression(), !680)
    #dbg_value(ptr %0, !646, !DIExpression(), !680)
  tail call void @BtlAct_PushAngle(ptr noundef nonnull %0, float noundef %28, float noundef 1.000000e+00, float noundef 5.000000e+00) #8, !dbg !685
    #dbg_value(ptr %0, !686, !DIExpression(), !689)
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !691
  %30 = load i32, ptr %29, align 4, !dbg !692
  %31 = icmp eq i32 %30, 0, !dbg !693
  br i1 %31, label %51, label %32, !dbg !694

32:                                               ; preds = %23
    #dbg_value(float 5.000000e+00, !647, !DIExpression(), !695)
    #dbg_value(float 1.000000e+00, !651, !DIExpression(), !695)
  %33 = tail call ptr @BtlChar_GetPos(ptr noundef nonnull %0) #8, !dbg !696
  %34 = getelementptr inbounds nuw i8, ptr %33, i64 20, !dbg !697
  %35 = load float, ptr %34, align 4, !dbg !697
  %36 = fadd float %35, 0x400921FB40000000, !dbg !698
  %37 = tail call float @BtlUtil_WrapAngle(float noundef %36) #8, !dbg !699
    #dbg_value(float %37, !652, !DIExpression(), !695)
    #dbg_value(ptr %0, !653, !DIExpression(), !695)
    #dbg_assign(i1 poison, !700, !DIExpression(), !654, ptr %2, !DIExpression(), !712)
    #dbg_value(ptr %0, !705, !DIExpression(), !712)
    #dbg_value(float %37, !706, !DIExpression(), !712)
    #dbg_value(float 1.000000e+00, !707, !DIExpression(), !712)
    #dbg_value(float 5.000000e+00, !708, !DIExpression(), !712)
  %38 = addrspacecast ptr %29 to ptr addrspace(271), !dbg !714
    #dbg_value(ptr addrspace(271) %38, !709, !DIExpression(), !712)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !715
  %39 = load i32, ptr addrspace(271) %38, align 4, !dbg !716
  %40 = icmp eq i32 %39, 0, !dbg !718
  br i1 %40, label %50, label %41, !dbg !719

41:                                               ; preds = %32
  %42 = getelementptr inbounds nuw i8, ptr addrspace(271) %38, i32 8, !dbg !720
  %43 = load i32, ptr addrspace(271) %42, align 4, !dbg !720
  %44 = tail call ptr @BtlObj_Get(i32 noundef %43) #8, !dbg !722
    #dbg_value(ptr addrspace(271) poison, !711, !DIExpression(), !712)
  %45 = tail call float @Mathf_Sin(float noundef %37) #8, !dbg !723
  store float %45, ptr %2, align 4, !dbg !724, !DIAssignID !725
    #dbg_assign(float %45, !700, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !725, ptr %2, !DIExpression(), !712)
  %46 = getelementptr inbounds nuw i8, ptr %2, i64 4, !dbg !726
  store float 0.000000e+00, ptr %46, align 4, !dbg !727, !DIAssignID !728
    #dbg_assign(float 0.000000e+00, !700, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !728, ptr %46, !DIExpression(), !712)
  %47 = tail call float @Mathf_Cos(float noundef %37) #8, !dbg !729
  %48 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !730
  store float %47, ptr %48, align 4, !dbg !731, !DIAssignID !732
    #dbg_assign(float %47, !700, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !732, ptr %48, !DIExpression(), !712)
  %49 = getelementptr inbounds nuw i8, ptr %2, i64 12, !dbg !733
  store float 0.000000e+00, ptr %49, align 4, !dbg !734, !DIAssignID !735
    #dbg_assign(float 0.000000e+00, !700, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !735, ptr %49, !DIExpression(), !712)
  call void @BtlObj_AddPush(ptr noundef %44, ptr noundef nonnull %2, float noundef 5.000000e+00) #8, !dbg !736
  br label %50, !dbg !737

50:                                               ; preds = %32, %41
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !738
  br label %51, !dbg !739

51:                                               ; preds = %6, %20, %50, %23, %11, %1
  ret i32 undef, !dbg !740
}

; Function Attrs: noimplicitfloat
declare !dbg !741 dso_local i32 @BtlAct_IsTechniqueId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !742 dso_local i32 @BtlAct_GetCurrent(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !743 dso_local i32 @BtlSuper_GetFlagsA(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !744 dso_local float @BtlUtil_WrapAngle(float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !745 dso_local void @BtlAct_PushAngle(ptr noundef, float noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable
define dso_local i32 @BtlPartner_IsActive(ptr noundef readonly captures(none) %0) local_unnamed_addr #3 !dbg !687 {
    #dbg_value(ptr %0, !686, !DIExpression(), !746)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !747
  %3 = load i32, ptr %2, align 4, !dbg !748
  ret i32 %3, !dbg !749
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPartner_PushAngle(ptr noundef readonly captures(none) %0, float noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !701 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !750
    #dbg_assign(i1 poison, !700, !DIExpression(), !750, ptr %5, !DIExpression(), !751)
    #dbg_value(ptr %0, !705, !DIExpression(), !751)
    #dbg_value(float %1, !706, !DIExpression(), !751)
    #dbg_value(float %2, !707, !DIExpression(), !751)
    #dbg_value(float %3, !708, !DIExpression(), !751)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !752
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !753
    #dbg_value(ptr addrspace(271) %7, !709, !DIExpression(), !751)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #7, !dbg !754
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !755
  %9 = icmp eq i32 %8, 0, !dbg !756
  br i1 %9, label %21, label %10, !dbg !757

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !758
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !758
  %13 = tail call ptr @BtlObj_Get(i32 noundef %12) #8, !dbg !759
    #dbg_value(ptr addrspace(271) poison, !711, !DIExpression(), !751)
  %14 = tail call float @Mathf_Sin(float noundef %1) #8, !dbg !760
  %15 = fmul float %2, %14, !dbg !761
  store float %15, ptr %5, align 4, !dbg !762, !DIAssignID !763
    #dbg_assign(float %15, !700, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !763, ptr %5, !DIExpression(), !751)
  %16 = getelementptr inbounds nuw i8, ptr %5, i64 4, !dbg !764
  store float 0.000000e+00, ptr %16, align 4, !dbg !765, !DIAssignID !766
    #dbg_assign(float 0.000000e+00, !700, !DIExpression(DW_OP_LLVM_fragment, 32, 32), !766, ptr %16, !DIExpression(), !751)
  %17 = tail call float @Mathf_Cos(float noundef %1) #8, !dbg !767
  %18 = fmul float %2, %17, !dbg !768
  %19 = getelementptr inbounds nuw i8, ptr %5, i64 8, !dbg !769
  store float %18, ptr %19, align 4, !dbg !770, !DIAssignID !771
    #dbg_assign(float %18, !700, !DIExpression(DW_OP_LLVM_fragment, 64, 32), !771, ptr %19, !DIExpression(), !751)
  %20 = getelementptr inbounds nuw i8, ptr %5, i64 12, !dbg !772
  store float 0.000000e+00, ptr %20, align 4, !dbg !773, !DIAssignID !774
    #dbg_assign(float 0.000000e+00, !700, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !774, ptr %20, !DIExpression(), !751)
  call void @BtlObj_AddPush(ptr noundef %13, ptr noundef nonnull %5, float noundef %3) #8, !dbg !775
  br label %21, !dbg !776

21:                                               ; preds = %10, %4
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #7, !dbg !777
  ret void, !dbg !778
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @BtlFx_SetObjMaskOnEvent400(ptr noundef %0) local_unnamed_addr #0 !dbg !779 {
    #dbg_value(ptr %0, !781, !DIExpression(), !789)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !790
    #dbg_value(ptr addrspace(271) poison, !782, !DIExpression(), !789)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !791
  %4 = load i32, ptr %3, align 4, !dbg !791
  %5 = tail call i32 @BtlCharApi_IsInSkill(i32 noundef %4) #8, !dbg !792
  %6 = icmp eq i32 %5, 0, !dbg !793
  br i1 %6, label %15, label %7, !dbg !794

7:                                                ; preds = %1
  %8 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef nonnull %0) #8, !dbg !795
    #dbg_value(i32 %8, !783, !DIExpression(), !796)
    #dbg_value(ptr %0, !788, !DIExpression(), !796)
  %9 = tail call i32 @BtlSkill_GetId(ptr noundef nonnull %0, i32 noundef %8) #8, !dbg !797
  %10 = icmp eq i32 %9, 24, !dbg !798
  br i1 %10, label %11, label %15, !dbg !799

11:                                               ; preds = %7
  %12 = tail call i32 @BtlAnim_TestAttr(ptr noundef nonnull %0, i64 noundef 1024) #8, !dbg !800
  %13 = icmp eq i32 %12, 0, !dbg !803
  br i1 %13, label %15, label %14, !dbg !804

14:                                               ; preds = %11
  tail call void @BtlObj_SetColorMode(ptr noundef %2, i32 noundef 2, i32 noundef 1) #8, !dbg !805
  br label %15, !dbg !807

15:                                               ; preds = %7, %14, %11, %1
  ret i32 undef, !dbg !808
}

; Function Attrs: noimplicitfloat
declare !dbg !809 dso_local i32 @BtlCharApi_IsInSkill(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !810 dso_local i32 @BtlSkill_GetId(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !811 dso_local void @BtlObj_SetColorMode(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_ShakeCamOnEvent(ptr noundef %0) local_unnamed_addr #0 !dbg !814 {
    #dbg_value(ptr %0, !816, !DIExpression(), !817)
  %2 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 70368744177664) #8, !dbg !818
  %3 = icmp eq i32 %2, 0, !dbg !820
  br i1 %3, label %5, label %4, !dbg !821

4:                                                ; preds = %1
    #dbg_value(ptr %0, !822, !DIExpression(), !828)
    #dbg_value(float 3.000000e+00, !827, !DIExpression(), !828)
  tail call void @ChrCam_AddShake(ptr noundef %0, float noundef 3.000000e+00, float noundef 0x3FD3333320000000) #8, !dbg !831
  br label %5, !dbg !832

5:                                                ; preds = %4, %1
  ret void, !dbg !833
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_VibrateOnEvent(ptr noundef %0) local_unnamed_addr #0 !dbg !834 {
    #dbg_value(ptr %0, !836, !DIExpression(), !837)
  %2 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 35184372088832) #8, !dbg !838
  %3 = icmp eq i32 %2, 0, !dbg !840
  br i1 %3, label %5, label %4, !dbg !841

4:                                                ; preds = %1
    #dbg_value(ptr %0, !842, !DIExpression(), !846)
    #dbg_value(float 1.000000e+00, !845, !DIExpression(), !846)
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FC9999980000000) #8, !dbg !849
  br label %5, !dbg !850

5:                                                ; preds = %4, %1
  ret void, !dbg !851
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFxObj_HandleFlagEvents(ptr noundef %0) local_unnamed_addr #0 !dbg !852 {
    #dbg_value(ptr %0, !856, !DIExpression(), !857)
  %2 = tail call i32 @BtlObjAnim_TestEvent(ptr noundef %0, i64 noundef 4398046511104) #8, !dbg !858
  %3 = icmp eq i32 %2, 0, !dbg !860
  br i1 %3, label %7, label %4, !dbg !861

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !862
  %6 = load i32, ptr %5, align 4, !dbg !862
  tail call void @EftShotFx_Start(i32 noundef %6, i32 noundef 0) #8, !dbg !864
  br label %7, !dbg !865

7:                                                ; preds = %4, %1
  %8 = tail call i32 @BtlObjAnim_TestEvent(ptr noundef %0, i64 noundef 32) #8, !dbg !866
  %9 = icmp eq i32 %8, 0, !dbg !868
  br i1 %9, label %14, label %10, !dbg !869

10:                                               ; preds = %7
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !870
  %12 = load i32, ptr %11, align 4, !dbg !872
  %13 = or i32 %12, 32, !dbg !873
  store i32 %13, ptr %11, align 4, !dbg !874
  br label %14, !dbg !875

14:                                               ; preds = %10, %7
  %15 = tail call i32 @BtlObjAnim_TestEvent(ptr noundef %0, i64 noundef 64) #8, !dbg !876
  %16 = icmp eq i32 %15, 0, !dbg !878
  br i1 %16, label %21, label %17, !dbg !879

17:                                               ; preds = %14
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !880
  %19 = load i32, ptr %18, align 4, !dbg !882
  %20 = and i32 %19, -33, !dbg !883
  store i32 %20, ptr %18, align 4, !dbg !884
  br label %21, !dbg !885

21:                                               ; preds = %17, %14
  %22 = tail call i32 @BtlObjAnim_TestEvent(ptr noundef %0, i64 noundef 8796093022208) #8, !dbg !886
  %23 = icmp eq i32 %22, 0, !dbg !888
  br i1 %23, label %28, label %24, !dbg !889

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !890
  %26 = load i32, ptr %25, align 4, !dbg !892
  %27 = or i32 %26, 64, !dbg !893
  store i32 %27, ptr %25, align 4, !dbg !894
  br label %28, !dbg !895

28:                                               ; preds = %24, %21
  %29 = tail call i32 @BtlObjAnim_TestEvent(ptr noundef %0, i64 noundef 17592186044416) #8, !dbg !896
  %30 = icmp eq i32 %29, 0, !dbg !898
  br i1 %30, label %35, label %31, !dbg !899

31:                                               ; preds = %28
  %32 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !900
  %33 = load i32, ptr %32, align 4, !dbg !902
  %34 = and i32 %33, -65, !dbg !903
  store i32 %34, ptr %32, align 4, !dbg !904
  br label %35, !dbg !905

35:                                               ; preds = %31, %28
  ret void, !dbg !906
}

; Function Attrs: noimplicitfloat
declare !dbg !907 dso_local i32 @BtlObjAnim_TestEvent(ptr noundef, i64 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !908 dso_local void @EftShotFx_Start(i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFxObj_PlayEventSounds(ptr noundef %0) local_unnamed_addr #0 !dbg !911 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !951
    #dbg_assign(i1 poison, !914, !DIExpression(), !951, ptr %2, !DIExpression(), !952)
    #dbg_value(ptr %0, !913, !DIExpression(), !952)
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !953
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !954
  %4 = load i32, ptr %3, align 4, !dbg !954
  call void @BtlCharApi_GetNodePos(i32 noundef %4, i32 noundef 3, ptr noundef nonnull %2) #8, !dbg !955
  %5 = call i32 @BtlObjAnim_TestEvent(ptr noundef %0, i64 noundef 16) #8, !dbg !956
  %6 = icmp eq i32 %5, 0, !dbg !957
  br i1 %6, label %10, label %7, !dbg !958

7:                                                ; preds = %1
    #dbg_value(float 1.500000e+03, !916, !DIExpression(), !959)
    #dbg_value(float 2.000000e+02, !920, !DIExpression(), !959)
  %8 = call i32 @BtlChar_FrameMod(i32 noundef 3) #8, !dbg !960
  %9 = add nsw i32 %8, 40, !dbg !961
    #dbg_value(i32 %9, !921, !DIExpression(), !959)
    #dbg_value(ptr %2, !922, !DIExpression(), !959)
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef %9, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !962
  br label %10, !dbg !963

10:                                               ; preds = %7, %1
  %11 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 268435456) #8, !dbg !964
  %12 = icmp eq i32 %11, 0, !dbg !966
  br i1 %12, label %14, label %13, !dbg !967

13:                                               ; preds = %10
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 30, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !968
  br label %14, !dbg !970

14:                                               ; preds = %13, %10
  %15 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 536870912) #8, !dbg !971
  %16 = icmp eq i32 %15, 0, !dbg !972
  br i1 %16, label %19, label %17, !dbg !973

17:                                               ; preds = %14
    #dbg_value(float 1.500000e+03, !923, !DIExpression(), !974)
    #dbg_value(float 2.000000e+02, !927, !DIExpression(), !974)
  %18 = call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !975
    #dbg_value(i32 %18, !928, !DIExpression(), !974)
    #dbg_value(ptr %2, !929, !DIExpression(), !974)
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef %18, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !976
  br label %19, !dbg !977

19:                                               ; preds = %17, %14
  %20 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 1073741824) #8, !dbg !978
  %21 = icmp eq i32 %20, 0, !dbg !979
  br i1 %21, label %25, label %22, !dbg !980

22:                                               ; preds = %19
    #dbg_value(float 1.500000e+03, !930, !DIExpression(), !981)
    #dbg_value(float 2.000000e+02, !934, !DIExpression(), !981)
  %23 = call i32 @BtlChar_FrameMod(i32 noundef 3) #8, !dbg !982
  %24 = add nsw i32 %23, 6, !dbg !983
    #dbg_value(i32 %24, !935, !DIExpression(), !981)
    #dbg_value(ptr %2, !936, !DIExpression(), !981)
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef %24, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !984
  br label %25, !dbg !985

25:                                               ; preds = %22, %19
  %26 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 34359738368) #8, !dbg !986
  %27 = icmp eq i32 %26, 0, !dbg !988
  br i1 %27, label %29, label %28, !dbg !989

28:                                               ; preds = %25
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 32, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !990
  br label %29, !dbg !992

29:                                               ; preds = %28, %25
  %30 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 68719476736) #8, !dbg !993
  %31 = icmp eq i32 %30, 0, !dbg !995
  br i1 %31, label %33, label %32, !dbg !996

32:                                               ; preds = %29
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 77, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !997
  br label %33, !dbg !999

33:                                               ; preds = %32, %29
  %34 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 137438953472) #8, !dbg !1000
  %35 = icmp eq i32 %34, 0, !dbg !1002
  br i1 %35, label %37, label %36, !dbg !1003

36:                                               ; preds = %33
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 37, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1004
  br label %37, !dbg !1006

37:                                               ; preds = %36, %33
  %38 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 274877906944) #8, !dbg !1007
  %39 = icmp eq i32 %38, 0, !dbg !1009
  br i1 %39, label %52, label %40, !dbg !1010

40:                                               ; preds = %37
    #dbg_value(i32 51, !915, !DIExpression(), !952)
  %41 = getelementptr inbounds nuw i8, ptr %0, i64 2332, !dbg !1011
  %42 = load ptr addrspace(271), ptr %41, align 4, !dbg !1011
  %43 = icmp eq ptr addrspace(271) %42, null, !dbg !1014
  br i1 %43, label %50, label %44, !dbg !1015

44:                                               ; preds = %40
  %45 = getelementptr inbounds nuw i8, ptr addrspace(271) %42, i32 16, !dbg !1016
  %46 = load i32, ptr addrspace(271) %45, align 4, !dbg !1016
  %47 = and i32 %46, 32768, !dbg !1019
  %48 = icmp eq i32 %47, 0, !dbg !1020
  %49 = select i1 %48, i32 51, i32 11, !dbg !1021
  br label %50, !dbg !1021

50:                                               ; preds = %44, %40
  %51 = phi i32 [ 51, %40 ], [ %49, %44 ], !dbg !1022
    #dbg_value(i32 %51, !915, !DIExpression(), !952)
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef %51, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1023
  br label %52, !dbg !1024

52:                                               ; preds = %50, %37
  %53 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 1099511627776) #8, !dbg !1025
  %54 = icmp eq i32 %53, 0, !dbg !1027
  br i1 %54, label %56, label %55, !dbg !1028

55:                                               ; preds = %52
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 48, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1029
  br label %56, !dbg !1031

56:                                               ; preds = %55, %52
  %57 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 2199023255552) #8, !dbg !1032
  %58 = icmp eq i32 %57, 0, !dbg !1034
  br i1 %58, label %60, label %59, !dbg !1035

59:                                               ; preds = %56
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 4, i32 noundef 36155, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1036
  br label %60, !dbg !1038

60:                                               ; preds = %59, %56
  %61 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 36028797018963968) #8, !dbg !1039
  %62 = icmp eq i32 %61, 0, !dbg !1041
  br i1 %62, label %64, label %63, !dbg !1042

63:                                               ; preds = %60
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 4, i32 noundef 36157, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1043
  br label %64, !dbg !1045

64:                                               ; preds = %63, %60
  %65 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 140737488355328) #8, !dbg !1046
  %66 = icmp eq i32 %65, 0, !dbg !1048
  br i1 %66, label %68, label %67, !dbg !1049

67:                                               ; preds = %64
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 72, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1050
  br label %68, !dbg !1052

68:                                               ; preds = %67, %64
  %69 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 281474976710656) #8, !dbg !1053
  %70 = icmp eq i32 %69, 0, !dbg !1055
  br i1 %70, label %72, label %71, !dbg !1056

71:                                               ; preds = %68
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 18, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1057
  br label %72, !dbg !1059

72:                                               ; preds = %71, %68
  %73 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 562949953421312) #8, !dbg !1060
  %74 = icmp eq i32 %73, 0, !dbg !1062
  br i1 %74, label %76, label %75, !dbg !1063

75:                                               ; preds = %72
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 24, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1064
  br label %76, !dbg !1066

76:                                               ; preds = %75, %72
  %77 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 1125899906842624) #8, !dbg !1067
  %78 = icmp eq i32 %77, 0, !dbg !1069
  br i1 %78, label %80, label %79, !dbg !1070

79:                                               ; preds = %76
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 44, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1071
  br label %80, !dbg !1073

80:                                               ; preds = %79, %76
  %81 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 2251799813685248) #8, !dbg !1074
  %82 = icmp eq i32 %81, 0, !dbg !1076
  br i1 %82, label %84, label %83, !dbg !1077

83:                                               ; preds = %80
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 31, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1078
  br label %84, !dbg !1080

84:                                               ; preds = %83, %80
  %85 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 4503599627370496) #8, !dbg !1081
  %86 = icmp eq i32 %85, 0, !dbg !1083
  br i1 %86, label %88, label %87, !dbg !1084

87:                                               ; preds = %84
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef 49, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1085
  br label %88, !dbg !1087

88:                                               ; preds = %87, %84
  %89 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 9007199254740992) #8, !dbg !1088
  %90 = icmp eq i32 %89, 0, !dbg !1089
  br i1 %90, label %94, label %91, !dbg !1090

91:                                               ; preds = %88
    #dbg_value(float 1.500000e+03, !937, !DIExpression(), !1091)
    #dbg_value(float 2.000000e+02, !941, !DIExpression(), !1091)
  %92 = call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !1092
  %93 = add nsw i32 %92, 4, !dbg !1093
    #dbg_value(i32 %93, !942, !DIExpression(), !1091)
    #dbg_value(ptr %2, !943, !DIExpression(), !1091)
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 0, i32 noundef %93, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1094
  br label %94, !dbg !1095

94:                                               ; preds = %91, %88
  %95 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 2147483648) #8, !dbg !1096
  %96 = icmp eq i32 %95, 0, !dbg !1097
  br i1 %96, label %99, label %97, !dbg !1098

97:                                               ; preds = %94
    #dbg_value(float 1.500000e+03, !944, !DIExpression(), !1099)
    #dbg_value(float 2.000000e+02, !948, !DIExpression(), !1099)
  %98 = call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !1100
    #dbg_value(i32 %98, !949, !DIExpression(), !1099)
    #dbg_value(ptr %2, !950, !DIExpression(), !1099)
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %2, i32 noundef 1, i32 noundef %98, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1101
  br label %99, !dbg !1102

99:                                               ; preds = %97, %94
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !1103
  ret void, !dbg !1104
}

; Function Attrs: noimplicitfloat
declare !dbg !1105 dso_local void @BtlCharSnd_RequestAt(ptr noundef, i32 noundef, i32 noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFxObj_HandleSubStateEvents(ptr noundef %0) local_unnamed_addr #0 !dbg !1108 {
    #dbg_value(ptr %0, !1110, !DIExpression(), !1111)
  %2 = tail call i32 @BtlObjAnim_TestEvent(ptr noundef %0, i64 noundef 72057594037927936) #8, !dbg !1112
  %3 = icmp eq i32 %2, 0, !dbg !1114
  br i1 %3, label %5, label %4, !dbg !1115

4:                                                ; preds = %1
  tail call void @BtlObj_SetSubState(ptr noundef %0, i32 noundef 9, i32 noundef 0) #8, !dbg !1116
  br label %5, !dbg !1118

5:                                                ; preds = %4, %1
  %6 = tail call i32 @BtlObjAnim_TestEvent(ptr noundef %0, i64 noundef 144115188075855872) #8, !dbg !1119
  %7 = icmp eq i32 %6, 0, !dbg !1121
  br i1 %7, label %9, label %8, !dbg !1122

8:                                                ; preds = %5
  tail call void @BtlObj_SetSubState(ptr noundef %0, i32 noundef 10, i32 noundef 0) #8, !dbg !1123
  br label %9, !dbg !1125

9:                                                ; preds = %8, %5
  %10 = tail call i32 @BtlObjAnim_TestEvent(ptr noundef %0, i64 noundef 288230376151711744) #8, !dbg !1126
  %11 = icmp eq i32 %10, 0, !dbg !1128
  br i1 %11, label %13, label %12, !dbg !1129

12:                                               ; preds = %9
  tail call void @BtlObj_SetSubState(ptr noundef %0, i32 noundef 11, i32 noundef 0) #8, !dbg !1130
  br label %13, !dbg !1132

13:                                               ; preds = %12, %9
  %14 = tail call i32 @BtlObjAnim_TestEvent(ptr noundef %0, i64 noundef 576460752303423488) #8, !dbg !1133
  %15 = icmp eq i32 %14, 0, !dbg !1135
  br i1 %15, label %17, label %16, !dbg !1136

16:                                               ; preds = %13
  tail call void @BtlObj_SetEyeFrame(ptr noundef %0, i32 noundef 2) #8, !dbg !1137
  br label %17, !dbg !1139

17:                                               ; preds = %16, %13
  %18 = tail call i32 @BtlObjAnim_TestEvent(ptr noundef %0, i64 noundef 1152921504606846976) #8, !dbg !1140
  %19 = icmp eq i32 %18, 0, !dbg !1142
  br i1 %19, label %26, label %20, !dbg !1143

20:                                               ; preds = %17
  %21 = tail call i32 @BtlObj_GetMouthMode(ptr noundef %0) #8, !dbg !1144
  %22 = add i32 %21, -9, !dbg !1146
  %23 = icmp ult i32 %22, 4, !dbg !1146
  br i1 %23, label %24, label %25, !dbg !1146

24:                                               ; preds = %20
  tail call void @BtlObj_SetSubState(ptr noundef %0, i32 noundef 0, i32 noundef 0) #8, !dbg !1147
  br label %25, !dbg !1149

25:                                               ; preds = %20, %24
  tail call void @BtlObj_SetEyeFrame(ptr noundef %0, i32 noundef 9) #8, !dbg !1150
  br label %26, !dbg !1151

26:                                               ; preds = %25, %17
  ret void, !dbg !1152
}

; Function Attrs: noimplicitfloat
declare !dbg !1153 dso_local void @BtlObj_SetSubState(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1154 dso_local void @BtlObj_SetEyeFrame(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1157 dso_local i32 @BtlObj_GetMouthMode(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateObjEvents(ptr noundef %0) local_unnamed_addr #0 !dbg !1160 {
    #dbg_value(ptr %0, !1162, !DIExpression(), !1163)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !1164
  tail call void @BtlFxObj_HandleSubStateEvents(ptr noundef %2) #9, !dbg !1165
  ret void, !dbg !1166
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateAll(ptr noundef %0) local_unnamed_addr #0 !dbg !1167 {
    #dbg_value(ptr %0, !1169, !DIExpression(), !1171)
  %2 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !1172
    #dbg_value(ptr addrspace(271) poison, !1170, !DIExpression(), !1171)
  %3 = tail call i32 @BtlFx_UpdateAura(ptr noundef %0) #8, !dbg !1173
  tail call void @BtlFx_UpdateChargeFx(ptr noundef %0) #8, !dbg !1174
  tail call void @BtlChar_SpawnFxBits3C(ptr noundef %0) #8, !dbg !1175
  tail call void @BtlFx_FireKiBlast(ptr noundef %0) #8, !dbg !1176
  tail call void @BtlFx_SpawnHitSparkReq17(ptr noundef %0) #8, !dbg !1177
  tail call void @BtlChar_SpawnFxBits0(ptr noundef %0) #8, !dbg !1178
  tail call void @BtlFx_UpdateObjFlagReq3(ptr noundef %0) #8, !dbg !1179
  tail call void @BtlFx_HandleImpactEvents(ptr noundef %0) #9, !dbg !1180
    #dbg_value(ptr %0, !438, !DIExpression(), !1181)
  %4 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 33554432) #8, !dbg !1183
  %5 = icmp eq i32 %4, 0, !dbg !1184
  br i1 %5, label %7, label %6, !dbg !1185

6:                                                ; preds = %1
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 48) #8, !dbg !1186
  br label %7, !dbg !1187

7:                                                ; preds = %6, %1
  %8 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 67108864) #8, !dbg !1188
  %9 = icmp eq i32 %8, 0, !dbg !1189
  br i1 %9, label %11, label %10, !dbg !1190

10:                                               ; preds = %7
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 48) #8, !dbg !1191
  br label %11, !dbg !1192

11:                                               ; preds = %7, %10
  tail call void @BtlFx_PlaySwingSound(ptr noundef %0) #9, !dbg !1193
  tail call void @BtlFxObj_HandleFlagEvents(ptr noundef %2) #9, !dbg !1194
  tail call void @BtlFxObj_PlayEventSounds(ptr noundef %2) #9, !dbg !1195
  %12 = tail call i32 @BtlFx_UpdatePowerUpLook(ptr noundef %0) #8, !dbg !1196
  tail call void @BtlFx_SpawnReq6(ptr noundef %0) #8, !dbg !1197
  tail call void @BtlFx_UpdateScreenFilter(ptr noundef %0) #8, !dbg !1198
  tail call void @BtlFx_SpawnBurstReqC(ptr noundef %0) #8, !dbg !1199
  tail call void @BtlFx_SpawnPartFxEvent8(ptr noundef %0) #9, !dbg !1200
  tail call void @BtlFx_SpawnFastMoveFx(ptr noundef %0) #8, !dbg !1201
  tail call void @BtlFx_SpawnSpeedLines(ptr noundef %0) #8, !dbg !1202
  tail call void @BtlFx_SpawnReq18(ptr noundef %0) #8, !dbg !1203
  tail call void @BtlFx_UpdateGroundFx(ptr noundef %0) #8, !dbg !1204
  tail call void @BtlFx_UpdateWaterFx(ptr noundef %0) #8, !dbg !1205
  tail call void @BtlFx_UpdateAimedFxReq28(ptr noundef %0) #8, !dbg !1206
  tail call void @BtlFx_UpdateReq1A(ptr noundef %0) #8, !dbg !1207
  tail call void @BtlFx_UpdateReq38(ptr noundef %0) #8, !dbg !1208
  tail call void @BtlFx_TriggerObjReq1E(ptr noundef %0) #8, !dbg !1209
  tail call void @BtlFx_TriggerObjReq1F(ptr noundef %0) #8, !dbg !1210
  tail call void @BtlFx_SpawnFlashReq2B(ptr noundef %0) #8, !dbg !1211
  tail call void @BtlFx_UpdateObjCmdFlag137(ptr noundef %0) #8, !dbg !1212
  tail call void @BtlFx_UpdateSubStateFlag96(ptr noundef %0) #8, !dbg !1213
  tail call void @BtlFx_UpdateObjFlag80(ptr noundef %0) #8, !dbg !1214
  tail call void @BtlFx_SpawnPartFlashes(ptr noundef %0) #9, !dbg !1215
  %13 = tail call i32 @BtlFx_PushBackOnEvent400(ptr noundef %0) #9, !dbg !1216
  %14 = tail call i32 @BtlFx_SetObjMaskOnEvent400(ptr noundef %0) #9, !dbg !1217
    #dbg_value(ptr %0, !816, !DIExpression(), !1218)
  %15 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 70368744177664) #8, !dbg !1220
  %16 = icmp eq i32 %15, 0, !dbg !1221
  br i1 %16, label %18, label %17, !dbg !1222

17:                                               ; preds = %11
    #dbg_value(ptr %0, !822, !DIExpression(), !1223)
    #dbg_value(float 3.000000e+00, !827, !DIExpression(), !1223)
  tail call void @ChrCam_AddShake(ptr noundef %0, float noundef 3.000000e+00, float noundef 0x3FD3333320000000) #8, !dbg !1225
  br label %18, !dbg !1226

18:                                               ; preds = %11, %17
    #dbg_value(ptr %0, !836, !DIExpression(), !1227)
  %19 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 35184372088832) #8, !dbg !1229
  %20 = icmp eq i32 %19, 0, !dbg !1230
  br i1 %20, label %22, label %21, !dbg !1231

21:                                               ; preds = %18
    #dbg_value(ptr %0, !842, !DIExpression(), !1232)
    #dbg_value(float 1.000000e+00, !845, !DIExpression(), !1232)
  tail call void @BtlChar_Vibrate(ptr noundef %0, float noundef 1.000000e+00, float noundef 0x3FC9999980000000) #8, !dbg !1234
  br label %22, !dbg !1235

22:                                               ; preds = %18, %21
  tail call void @BtlFx_UpdateCharaFx(ptr noundef %0) #8, !dbg !1236
  ret void, !dbg !1237
}

; Function Attrs: noimplicitfloat
declare !dbg !1238 dso_local i32 @BtlFx_UpdateAura(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1239 dso_local void @BtlFx_UpdateChargeFx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1240 dso_local void @BtlChar_SpawnFxBits3C(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1241 dso_local void @BtlFx_FireKiBlast(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1242 dso_local void @BtlFx_SpawnHitSparkReq17(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1243 dso_local void @BtlChar_SpawnFxBits0(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1244 dso_local void @BtlFx_UpdateObjFlagReq3(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1245 dso_local i32 @BtlFx_UpdatePowerUpLook(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1246 dso_local void @BtlFx_SpawnReq6(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1247 dso_local void @BtlFx_UpdateScreenFilter(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1248 dso_local void @BtlFx_SpawnBurstReqC(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1249 dso_local void @BtlFx_SpawnFastMoveFx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1250 dso_local void @BtlFx_SpawnSpeedLines(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1251 dso_local void @BtlFx_SpawnReq18(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1252 dso_local void @BtlFx_UpdateGroundFx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1253 dso_local void @BtlFx_UpdateWaterFx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1254 dso_local void @BtlFx_UpdateAimedFxReq28(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1255 dso_local void @BtlFx_UpdateReq1A(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1256 dso_local void @BtlFx_UpdateReq38(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1257 dso_local void @BtlFx_TriggerObjReq1E(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1258 dso_local void @BtlFx_TriggerObjReq1F(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1259 dso_local void @BtlFx_SpawnFlashReq2B(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1260 dso_local void @BtlFx_UpdateObjCmdFlag137(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1261 dso_local void @BtlFx_UpdateSubStateFlag96(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1262 dso_local void @BtlFx_UpdateObjFlag80(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1263 dso_local void @BtlFx_UpdateCharaFx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateAfterHits(ptr noundef %0) local_unnamed_addr #0 !dbg !1264 {
    #dbg_value(ptr %0, !1266, !DIExpression(), !1267)
  tail call void @BtlFx_TriggerObjReq1D(ptr noundef %0) #8, !dbg !1268
  tail call void @BtlFx_HandleEvent1(ptr noundef %0) #9, !dbg !1269
  tail call void @BtlChar_SpawnHitFx(ptr noundef %0) #8, !dbg !1270
  tail call void @BtlFx_SpawnFlashReq20(ptr noundef %0) #8, !dbg !1271
  tail call void @BtlFx_SpawnClashFlash(ptr noundef %0) #8, !dbg !1272
  ret void, !dbg !1273
}

; Function Attrs: noimplicitfloat
declare !dbg !1274 dso_local void @BtlFx_TriggerObjReq1D(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1275 dso_local void @BtlChar_SpawnHitFx(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1276 dso_local void @BtlFx_SpawnFlashReq20(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1277 dso_local void @BtlFx_SpawnClashFlash(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdatePostScene(ptr noundef %0) local_unnamed_addr #0 !dbg !1278 {
    #dbg_value(ptr %0, !1280, !DIExpression(), !1281)
  tail call void @BtlFx_SpawnReq37(ptr noundef %0) #8, !dbg !1282
  tail call void @BtlFx_SpawnFlashReq2E(ptr noundef %0) #8, !dbg !1283
  ret void, !dbg !1284
}

; Function Attrs: noimplicitfloat
declare !dbg !1285 dso_local void @BtlFx_SpawnReq37(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1286 dso_local void @BtlFx_SpawnFlashReq2E(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateLate(ptr noundef %0) local_unnamed_addr #0 !dbg !1287 {
    #dbg_value(ptr %0, !1289, !DIExpression(), !1290)
  tail call void @BtlFx_UpdateOccludedFlag(ptr noundef %0) #8, !dbg !1291
  ret void, !dbg !1292
}

; Function Attrs: noimplicitfloat
declare !dbg !1293 dso_local void @BtlFx_UpdateOccludedFlag(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateStageFxRequest(ptr noundef %0) local_unnamed_addr #0 !dbg !1294 {
    #dbg_value(ptr %0, !1296, !DIExpression(), !1304)
  %2 = tail call i32 @BtlChar_TestFxBit(ptr noundef %0, i32 noundef 16) #8, !dbg !1305
  %3 = icmp eq i32 %2, 0, !dbg !1306
  br i1 %3, label %13, label %4, !dbg !1307

4:                                                ; preds = %1
    #dbg_value(i32 0, !1297, !DIExpression(), !1304)
  %5 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #8, !dbg !1308
  %6 = tail call i32 @BtlAct_IsTechniqueId(i32 noundef %5) #8, !dbg !1309
  %7 = icmp eq i32 %6, 0, !dbg !1310
  br i1 %7, label %12, label %8, !dbg !1311

8:                                                ; preds = %4
  %9 = tail call i32 @BtlAct_GetCurrentClass(ptr noundef %0) #8, !dbg !1312
    #dbg_value(i32 %9, !1298, !DIExpression(), !1313)
    #dbg_value(ptr %0, !1303, !DIExpression(), !1313)
  %10 = tail call i32 @BtlSuper_GetFlagsA(ptr noundef %0, i32 noundef %9) #8, !dbg !1314
  %11 = icmp sgt i32 %10, -1, !dbg !1315
  br i1 %11, label %12, label %13, !dbg !1316

12:                                               ; preds = %8, %4
    #dbg_value(i32 1, !1297, !DIExpression(), !1304)
    #dbg_value(i32 poison, !1297, !DIExpression(), !1304)
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 18) #8, !dbg !1317
  br label %13, !dbg !1320

13:                                               ; preds = %8, %12, %1
  %14 = tail call i32 @BtlChar_TestFxBit(ptr noundef %0, i32 noundef 17) #8, !dbg !1321
  %15 = icmp eq i32 %14, 0, !dbg !1323
  br i1 %15, label %24, label %16, !dbg !1324

16:                                               ; preds = %13
  %17 = tail call i32 @BtlAnim_TestAttr(ptr noundef %0, i64 noundef 512) #8, !dbg !1325
  %18 = icmp eq i32 %17, 0, !dbg !1328
  br i1 %18, label %20, label %19, !dbg !1329

19:                                               ; preds = %16
  tail call void @BtlChar_SetHeldFlag(ptr noundef %0, i32 noundef 302) #8, !dbg !1330
  br label %20, !dbg !1332

20:                                               ; preds = %19, %16
  %21 = tail call i32 @BtlChar_TestFlag(ptr noundef %0, i32 noundef 302) #8, !dbg !1333
  %22 = icmp eq i32 %21, 0, !dbg !1335
  br i1 %22, label %25, label %23, !dbg !1336

23:                                               ; preds = %20
  tail call void @BtlChar_SetFxBit(ptr noundef %0, i32 noundef 18) #8, !dbg !1337
  br label %25, !dbg !1339

24:                                               ; preds = %13
  tail call void @BtlChar_ClearFlag(ptr noundef %0, i32 noundef 302) #8, !dbg !1340
  br label %25

25:                                               ; preds = %20, %23, %24
  ret void, !dbg !1342
}

; Function Attrs: noimplicitfloat
declare !dbg !1343 dso_local i32 @BtlChar_TestFxBit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateStageFx() local_unnamed_addr #0 !dbg !2 {
    #dbg_value(i32 0, !89, !DIExpression(), !1344)
    #dbg_value(i32 0, !90, !DIExpression(), !1344)
    #dbg_value(i32 0, !88, !DIExpression(), !1344)
  %1 = tail call i32 @BtlChar_GetCount() #8, !dbg !1345
  %2 = icmp sgt i32 %1, 0, !dbg !1347
  br i1 %2, label %6, label %3, !dbg !1348

3:                                                ; preds = %12, %0
    #dbg_value(i32 0, !88, !DIExpression(), !1344)
    #dbg_value(i32 0, !89, !DIExpression(), !1344)
    #dbg_value(i32 0, !90, !DIExpression(), !1344)
  %4 = tail call i32 @BtlChar_GetCount() #8, !dbg !1349
  %5 = icmp sgt i32 %4, 0, !dbg !1351
  br i1 %5, label %16, label %34, !dbg !1352

6:                                                ; preds = %0, %12
  %7 = phi i32 [ %13, %12 ], [ 0, %0 ]
    #dbg_value(i32 %7, !88, !DIExpression(), !1344)
  %8 = tail call i32 @Port_StorySceneParked(i32 noundef %7) #8, !dbg !1353
  %9 = icmp eq i32 %8, 0, !dbg !1357
  br i1 %9, label %10, label %12, !dbg !1358

10:                                               ; preds = %6
  %11 = tail call ptr @BtlChar_Get(i32 noundef %7) #8, !dbg !1359
  tail call void @BtlFx_UpdateStageFxRequest(ptr noundef %11) #9, !dbg !1360
  br label %12, !dbg !1361

12:                                               ; preds = %6, %10
  %13 = add nuw nsw i32 %7, 1, !dbg !1362
    #dbg_value(i32 %13, !88, !DIExpression(), !1344)
  %14 = tail call i32 @BtlChar_GetCount() #8, !dbg !1345
  %15 = icmp slt i32 %13, %14, !dbg !1363
  br i1 %15, label %6, label %3, !dbg !1364, !llvm.loop !1365

16:                                               ; preds = %3, %28
  %17 = phi i32 [ %31, %28 ], [ 0, %3 ]
  %18 = phi i32 [ %30, %28 ], [ 0, %3 ]
  %19 = phi i32 [ %29, %28 ], [ 0, %3 ]
    #dbg_value(i32 %17, !88, !DIExpression(), !1344)
    #dbg_value(i32 %18, !89, !DIExpression(), !1344)
    #dbg_value(i32 %19, !90, !DIExpression(), !1344)
  %20 = tail call ptr @BtlChar_Get(i32 noundef %17) #8, !dbg !1368
    #dbg_value(ptr addrspace(271) poison, !91, !DIExpression(), !1344)
  %21 = tail call i32 @Port_StorySceneParked(i32 noundef %17) #8, !dbg !1370
  %22 = icmp eq i32 %21, 0, !dbg !1373
  br i1 %22, label %23, label %28, !dbg !1374

23:                                               ; preds = %16
  %24 = tail call i32 @BtlChar_TestFxBit(ptr noundef %20, i32 noundef 18) #8, !dbg !1375
  %25 = or i32 %24, %19, !dbg !1376
    #dbg_value(i32 %25, !90, !DIExpression(), !1344)
  %26 = tail call i32 @BtlChar_TestPrevFxBit(ptr noundef %20, i32 noundef 18) #8, !dbg !1377
  %27 = or i32 %26, %18, !dbg !1378
    #dbg_value(i32 %27, !89, !DIExpression(), !1344)
  br label %28, !dbg !1379

28:                                               ; preds = %16, %23
  %29 = phi i32 [ %19, %16 ], [ %25, %23 ], !dbg !1344
  %30 = phi i32 [ %18, %16 ], [ %27, %23 ], !dbg !1344
    #dbg_value(i32 %30, !89, !DIExpression(), !1344)
    #dbg_value(i32 %29, !90, !DIExpression(), !1344)
  %31 = add nuw nsw i32 %17, 1, !dbg !1380
    #dbg_value(i32 %31, !88, !DIExpression(), !1344)
  %32 = tail call i32 @BtlChar_GetCount() #8, !dbg !1349
  %33 = icmp slt i32 %31, %32, !dbg !1381
  br i1 %33, label %16, label %34, !dbg !1382, !llvm.loop !1383

34:                                               ; preds = %28, %3
  %35 = phi i32 [ 0, %3 ], [ %29, %28 ], !dbg !1386
  %36 = phi i32 [ 0, %3 ], [ %30, %28 ], !dbg !1387
  %37 = tail call i32 @Port_StoryActive() #8, !dbg !1388
    #dbg_value(i32 %37, !92, !DIExpression(), !1389)
  %38 = icmp eq i32 %37, 0, !dbg !1390
  br i1 %38, label %44, label %39, !dbg !1392

39:                                               ; preds = %34
  %40 = load i32, ptr @BtlFx_UpdateStageFx.storyOn, align 4, !dbg !1393
  %41 = icmp eq i32 %40, 0, !dbg !1395
  %42 = load i32, ptr @BtlFx_UpdateStageFx.storyWas, align 4, !dbg !1396
  %43 = select i1 %41, i32 0, i32 %42, !dbg !1396
    #dbg_value(i32 %43, !89, !DIExpression(), !1344)
  store i32 %35, ptr @BtlFx_UpdateStageFx.storyWas, align 4, !dbg !1397
  br label %44, !dbg !1398

44:                                               ; preds = %39, %34
  %45 = phi i32 [ %43, %39 ], [ %36, %34 ], !dbg !1344
    #dbg_value(i32 %45, !89, !DIExpression(), !1344)
  store i32 %37, ptr @BtlFx_UpdateStageFx.storyOn, align 4, !dbg !1399
  %46 = icmp eq i32 %35, 0, !dbg !1400
  %47 = icmp ne i32 %45, 0
  %48 = select i1 %46, i1 true, i1 %47, !dbg !1402
  br i1 %48, label %49, label %51, !dbg !1402

49:                                               ; preds = %44
  %50 = select i1 %46, i1 %47, i1 false, !dbg !1403
  br i1 %50, label %51, label %53, !dbg !1403

51:                                               ; preds = %49, %44
  %52 = phi i32 [ 0, %44 ], [ 1, %49 ]
  tail call void @StgTint_Start(i32 noundef 0, i32 noundef %52, float noundef 0x3FC9999980000000) #8, !dbg !1344
  br label %53, !dbg !1405

53:                                               ; preds = %51, %49
  ret void, !dbg !1405
}

; Function Attrs: noimplicitfloat
declare !dbg !1406 dso_local i32 @BtlChar_GetCount() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1409 dso_local i32 @Port_StorySceneParked(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1412 dso_local i32 @BtlChar_TestPrevFxBit(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1413 dso_local i32 @Port_StoryActive() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1416 dso_local void @StgTint_Start(i32 noundef, i32 noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFx_UpdateRoster() local_unnamed_addr #0 !dbg !1419 {
  tail call void @BtlFx_UpdateStageFx() #9, !dbg !1420
  ret void, !dbg !1421
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlFxObj_Place(ptr noundef %0, ptr noundef %1, ptr noundef %2) local_unnamed_addr #0 !dbg !1422 {
    #dbg_value(ptr %0, !1426, !DIExpression(), !1429)
    #dbg_value(ptr %1, !1427, !DIExpression(), !1429)
    #dbg_value(ptr %2, !1428, !DIExpression(), !1429)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 2384, !dbg !1430
  tail call void @Vec4_Copy(ptr noundef nonnull %4, ptr noundef %1) #8, !dbg !1431
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 2400, !dbg !1432
  tail call void @Vec4_Copy(ptr noundef nonnull %5, ptr noundef %2) #8, !dbg !1433
  tail call void @BtlObjXf_Update(ptr noundef %0) #8, !dbg !1434
  ret void, !dbg !1435
}

; Function Attrs: noimplicitfloat
declare !dbg !1436 dso_local void @Vec4_Copy(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1439 dso_local void @BtlObjXf_Update(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPartner_HandleEvents(ptr noundef %0, ptr noundef %1) local_unnamed_addr #0 !dbg !1440 {
  %3 = alloca %struct.Vec4, align 4, !DIAssignID !1476
    #dbg_assign(i1 poison, !1446, !DIExpression(), !1476, ptr %3, !DIExpression(), !1477)
  %4 = alloca %struct.FxPosArg, align 4, !DIAssignID !1478
    #dbg_assign(i1 poison, !1447, !DIExpression(), !1478, ptr %4, !DIExpression(), !1477)
    #dbg_value(ptr %0, !1444, !DIExpression(), !1477)
    #dbg_value(ptr %1, !1445, !DIExpression(), !1477)
  call void @llvm.lifetime.start.p0(ptr nonnull %3) #7, !dbg !1479
  call void @llvm.lifetime.start.p0(ptr nonnull %4) #7, !dbg !1480
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !1481
  %6 = load i32, ptr %5, align 4, !dbg !1481
  call void @BtlCharApi_GetNodePos(i32 noundef %6, i32 noundef 3, ptr noundef nonnull %3) #8, !dbg !1482
  %7 = call i32 @BtlObjAnim_TestEvent(ptr noundef %0, i64 noundef 33554432) #8, !dbg !1483
  %8 = icmp eq i32 %7, 0, !dbg !1485
  br i1 %8, label %13, label %9, !dbg !1486

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !1487
  %11 = load i32, ptr %10, align 4, !dbg !1489
  %12 = and i32 %11, -3, !dbg !1490
  store i32 %12, ptr %10, align 4, !dbg !1491
  br label %13, !dbg !1492

13:                                               ; preds = %9, %2
  %14 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 67108864) #8, !dbg !1493
  %15 = icmp eq i32 %14, 0, !dbg !1495
  br i1 %15, label %20, label %16, !dbg !1496

16:                                               ; preds = %13
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 2624, !dbg !1497
  %18 = load i32, ptr %17, align 4, !dbg !1499
  %19 = or i32 %18, 2, !dbg !1500
  store i32 %19, ptr %17, align 4, !dbg !1501
  br label %20, !dbg !1502

20:                                               ; preds = %16, %13
    #dbg_value(i32 0, !1448, !DIExpression(), !1477)
    #dbg_value(i32 0, !1449, !DIExpression(), !1477)
    #dbg_value(i32 0, !1450, !DIExpression(), !1477)
    #dbg_value(i32 0, !1451, !DIExpression(), !1477)
  %21 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 256) #8, !dbg !1503
  %22 = icmp eq i32 %21, 0, !dbg !1505
  br i1 %22, label %26, label %23, !dbg !1506

23:                                               ; preds = %20
    #dbg_value(i32 1, !1448, !DIExpression(), !1477)
    #dbg_value(i32 256, !1449, !DIExpression(), !1477)
  %24 = call i32 @BtlChar_FrameMod(i32 noundef 2) #8, !dbg !1507
  %25 = add nsw i32 %24, 2, !dbg !1509
    #dbg_value(i32 %25, !1451, !DIExpression(), !1477)
    #dbg_value(i32 15, !1450, !DIExpression(), !1477)
  br label %26, !dbg !1510

26:                                               ; preds = %23, %20
  %27 = phi i32 [ %25, %23 ], [ 0, %20 ], !dbg !1477
  %28 = phi i32 [ 15, %23 ], [ 0, %20 ], !dbg !1477
  %29 = phi i64 [ 256, %23 ], [ 0, %20 ], !dbg !1477
    #dbg_value(i32 poison, !1448, !DIExpression(), !1477)
    #dbg_value(i32 poison, !1449, !DIExpression(), !1477)
    #dbg_value(i32 %28, !1450, !DIExpression(), !1477)
    #dbg_value(i32 %27, !1451, !DIExpression(), !1477)
  %30 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 128) #8, !dbg !1511
  %31 = or i32 %21, %30, !dbg !1513
  %32 = icmp eq i32 %31, 0, !dbg !1513
  br i1 %32, label %57, label %33, !dbg !1513

33:                                               ; preds = %26
  %34 = icmp eq i32 %30, 0, !dbg !1514
  %35 = select i1 %34, i32 %27, i32 73, !dbg !1513
  %36 = select i1 %34, i32 %28, i32 16, !dbg !1513
  %37 = select i1 %34, i64 %29, i64 128, !dbg !1513
    #dbg_value(ptr %4, !1452, !DIExpression(), !1515)
  %38 = call i32 @BtlObjAnim_GetEventArg(ptr noundef nonnull %0, i64 noundef %37) #8, !dbg !1516
  %39 = call i32 @BtlObjAnim_MaskToNode(i32 noundef %38) #8, !dbg !1517
    #dbg_value(i32 %39, !1456, !DIExpression(), !1515)
  %40 = load i32, ptr %5, align 4, !dbg !1518
    #dbg_value(i32 %40, !1457, !DIExpression(), !1515)
  call void @BtlCharApi_GetNodePos(i32 noundef %40, i32 noundef %39, ptr noundef nonnull %4) #8, !dbg !1519
  %41 = getelementptr inbounds nuw i8, ptr %4, i64 12, !dbg !1520
  store float 1.000000e+00, ptr %41, align 4, !dbg !1521, !DIAssignID !1522
    #dbg_assign(float 1.000000e+00, !1447, !DIExpression(DW_OP_LLVM_fragment, 96, 32), !1522, ptr %41, !DIExpression(), !1477)
  %42 = getelementptr inbounds nuw i8, ptr %0, i64 2404, !dbg !1523
  %43 = load float, ptr %42, align 4, !dbg !1523
  %44 = call float @Mathf_Sin(float noundef %43) #8, !dbg !1524
  %45 = getelementptr inbounds nuw i8, ptr %4, i64 16, !dbg !1525
  store float %44, ptr %45, align 4, !dbg !1526, !DIAssignID !1527
    #dbg_assign(float %44, !1447, !DIExpression(DW_OP_LLVM_fragment, 128, 32), !1527, ptr %45, !DIExpression(), !1477)
  %46 = getelementptr inbounds nuw i8, ptr %4, i64 20, !dbg !1528
  store float 0.000000e+00, ptr %46, align 4, !dbg !1529, !DIAssignID !1530
    #dbg_assign(float 0.000000e+00, !1447, !DIExpression(DW_OP_LLVM_fragment, 160, 32), !1530, ptr %46, !DIExpression(), !1477)
  %47 = load float, ptr %42, align 4, !dbg !1531
  %48 = call float @Mathf_Cos(float noundef %47) #8, !dbg !1532
  %49 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !1533
  store float %48, ptr %49, align 4, !dbg !1534, !DIAssignID !1535
    #dbg_assign(float %48, !1447, !DIExpression(DW_OP_LLVM_fragment, 192, 32), !1535, ptr %49, !DIExpression(), !1477)
  %50 = getelementptr inbounds nuw i8, ptr %4, i64 32, !dbg !1536
  store i32 %36, ptr %50, align 4, !dbg !1537, !DIAssignID !1538
    #dbg_assign(i32 %36, !1447, !DIExpression(DW_OP_LLVM_fragment, 256, 32), !1538, ptr %50, !DIExpression(), !1477)
  %51 = load i32, ptr %5, align 4, !dbg !1539
  %52 = getelementptr inbounds nuw i8, ptr %4, i64 36, !dbg !1540
  store i32 %51, ptr %52, align 4, !dbg !1541, !DIAssignID !1542
    #dbg_assign(i32 %51, !1447, !DIExpression(DW_OP_LLVM_fragment, 288, 32), !1542, ptr %52, !DIExpression(), !1477)
  %53 = getelementptr inbounds nuw i8, ptr %4, i64 28, !dbg !1543
  store float 0.000000e+00, ptr %53, align 4, !dbg !1544, !DIAssignID !1545
    #dbg_assign(float 0.000000e+00, !1447, !DIExpression(DW_OP_LLVM_fragment, 224, 32), !1545, ptr %53, !DIExpression(), !1477)
  %54 = getelementptr inbounds nuw i8, ptr %4, i64 40, !dbg !1546
  store i32 0, ptr %54, align 4, !dbg !1547, !DIAssignID !1548
    #dbg_assign(i32 0, !1447, !DIExpression(DW_OP_LLVM_fragment, 320, 32), !1548, ptr %54, !DIExpression(), !1477)
  call void @EftImpact_SpawnHit(ptr noundef nonnull %4) #8, !dbg !1549
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %3, i32 noundef 0, i32 noundef %35, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1550
  %55 = call i32 @BtlOpp_GetPlayer(ptr noundef %1) #8, !dbg !1551
  %56 = call ptr @BtlChar_Get(i32 noundef %55) #8, !dbg !1552
    #dbg_value(ptr %56, !1458, !DIExpression(), !1553)
  call void @BtlChar_PlayVoice(ptr noundef %56, i32 noundef 1) #8, !dbg !1554
  br label %57, !dbg !1555

57:                                               ; preds = %26, %33
  call void @BtlFxObj_HandleFlagEvents(ptr noundef nonnull %0) #9, !dbg !1556
  call void @BtlFxObj_PlayEventSounds(ptr noundef nonnull %0) #9, !dbg !1557
    #dbg_value(i32 52274, !1451, !DIExpression(), !1477)
  %58 = load ptr addrspace(271), ptr @gSaveData, align 4, !dbg !1558
  %59 = getelementptr inbounds nuw i8, ptr addrspace(271) %58, i32 5640, !dbg !1560
  %60 = load i32, ptr addrspace(271) %59, align 4, !dbg !1560
  %61 = and i32 %60, 1, !dbg !1561
  %62 = icmp eq i32 %61, 0, !dbg !1562
  %63 = select i1 %62, i32 36174, i32 52274, !dbg !1563
    #dbg_value(i32 %63, !1451, !DIExpression(), !1477)
    #dbg_value(i32 -1, !1450, !DIExpression(), !1477)
    #dbg_value(i32 -1, !1449, !DIExpression(), !1477)
    #dbg_value(i32 -1, !1448, !DIExpression(), !1477)
  %64 = call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 304) #8, !dbg !1564
  %65 = icmp eq i32 %64, 0, !dbg !1566
  br i1 %65, label %76, label %66, !dbg !1567

66:                                               ; preds = %57
    #dbg_value(i32 95, !1449, !DIExpression(), !1477)
  %67 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 32768) #8, !dbg !1568
  %68 = icmp eq i32 %67, 0, !dbg !1571
  %69 = select i1 %68, i32 -1, i32 95, !dbg !1572
    #dbg_value(i32 %69, !1449, !DIExpression(), !1477)
  %70 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 549755813888) #8, !dbg !1573
  %71 = icmp eq i32 %70, 0, !dbg !1575
  %72 = select i1 %71, i32 %69, i32 96, !dbg !1576
    #dbg_value(i32 %72, !1449, !DIExpression(), !1477)
  %73 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 131072) #8, !dbg !1577
  %74 = icmp eq i32 %73, 0, !dbg !1579
  %75 = select i1 %74, i32 %72, i32 97, !dbg !1580
  br label %76, !dbg !1580

76:                                               ; preds = %66, %57
  %77 = phi i32 [ -1, %57 ], [ %75, %66 ], !dbg !1477
    #dbg_value(i32 %77, !1449, !DIExpression(), !1477)
  %78 = call i32 @BtlChar_TestFlag(ptr noundef %1, i32 noundef 305) #8, !dbg !1581
  %79 = icmp eq i32 %78, 0, !dbg !1583
  br i1 %79, label %89, label %80, !dbg !1584

80:                                               ; preds = %76
  %81 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 549755846656) #8, !dbg !1585
  %82 = icmp eq i32 %81, 0, !dbg !1588
  br i1 %82, label %89, label %83, !dbg !1589

83:                                               ; preds = %80
    #dbg_value(i32 98, !1449, !DIExpression(), !1477)
    #dbg_value(i32 98, !1450, !DIExpression(), !1477)
  %84 = getelementptr inbounds nuw i8, ptr %0, i64 12, !dbg !1590
  %85 = load i32, ptr %84, align 4, !dbg !1590
  %86 = mul nsw i32 %85, 100, !dbg !1593
  %87 = add nuw nsw i32 %63, 98, !dbg !1594
  %88 = add i32 %87, %86, !dbg !1595
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %3, i32 noundef 7, i32 noundef %88, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1596
  br label %91, !dbg !1597

89:                                               ; preds = %80, %76
    #dbg_value(i32 %77, !1449, !DIExpression(), !1477)
    #dbg_value(i32 poison, !1450, !DIExpression(), !1477)
  %90 = icmp sgt i32 %77, -1, !dbg !1599
  br i1 %90, label %91, label %93, !dbg !1600

91:                                               ; preds = %83, %89
  %92 = phi i32 [ 98, %83 ], [ %77, %89 ]
  call void @BtlObj_SetSubState(ptr noundef nonnull %0, i32 noundef 2, i32 noundef %92) #8, !dbg !1601
  br label %93, !dbg !1603

93:                                               ; preds = %91, %89
  %94 = call i32 @BtlAct_GetCurrentClass(ptr noundef %1) #8, !dbg !1604
  %95 = add i32 %94, -2, !dbg !1605
  %96 = icmp ult i32 %95, 3, !dbg !1605
  br i1 %96, label %97, label %119, !dbg !1605

97:                                               ; preds = %93
  %98 = shl nuw nsw i32 %95, 1, !dbg !1605
  %99 = add nuw nsw i32 %98, 87, !dbg !1605
    #dbg_value(i32 %99, !1448, !DIExpression(), !1477)
  %100 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 32768) #8, !dbg !1606
  %101 = icmp eq i32 %100, 0, !dbg !1607
  br i1 %101, label %108, label %102, !dbg !1608

102:                                              ; preds = %97
    #dbg_value(float 1.500000e+03, !1460, !DIExpression(), !1609)
    #dbg_value(float 2.000000e+02, !1466, !DIExpression(), !1609)
  %103 = call ptr @BtlMember_GetActive(ptr noundef %1) #8, !dbg !1610
  %104 = load i32, ptr %103, align 4, !dbg !1611
  %105 = mul nsw i32 %104, 100, !dbg !1612
  %106 = add nuw nsw i32 %99, %63, !dbg !1613
  %107 = add i32 %106, %105, !dbg !1614
    #dbg_value(i32 %107, !1467, !DIExpression(), !1609)
    #dbg_value(ptr %3, !1468, !DIExpression(), !1609)
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %3, i32 noundef 7, i32 noundef %107, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1615
  call void @BtlObj_SetSubState(ptr noundef nonnull %0, i32 noundef 2, i32 noundef %99) #8, !dbg !1616
  br label %108, !dbg !1617

108:                                              ; preds = %102, %97
  %109 = call i32 @BtlObjAnim_TestEvent(ptr noundef nonnull %0, i64 noundef 549755813888) #8, !dbg !1618
  %110 = icmp eq i32 %109, 0, !dbg !1619
  br i1 %110, label %119, label %111, !dbg !1620

111:                                              ; preds = %108
    #dbg_value(float 1.500000e+03, !1469, !DIExpression(), !1621)
    #dbg_value(float 2.000000e+02, !1473, !DIExpression(), !1621)
  %112 = call ptr @BtlMember_GetActive(ptr noundef %1) #8, !dbg !1622
  %113 = load i32, ptr %112, align 4, !dbg !1623
  %114 = mul nsw i32 %113, 100, !dbg !1624
  %115 = or disjoint i32 %63, 1, !dbg !1625
  %116 = add nuw nsw i32 %115, %99, !dbg !1626
  %117 = add i32 %116, %114, !dbg !1627
    #dbg_value(i32 %117, !1474, !DIExpression(), !1621)
    #dbg_value(ptr %3, !1475, !DIExpression(), !1621)
  call void @BtlCharSnd_RequestAt(ptr noundef nonnull %3, i32 noundef 7, i32 noundef %117, float noundef 2.000000e+02, float noundef 1.500000e+03) #8, !dbg !1628
  %118 = or disjoint i32 %98, 88, !dbg !1629
  call void @BtlObj_SetSubState(ptr noundef nonnull %0, i32 noundef 2, i32 noundef %118) #8, !dbg !1630
  br label %119, !dbg !1631

119:                                              ; preds = %93, %108, %111
  call void @llvm.lifetime.end.p0(ptr nonnull %4) #7, !dbg !1632
  call void @llvm.lifetime.end.p0(ptr nonnull %3) #7, !dbg !1632
  ret void, !dbg !1633
}

; Function Attrs: noimplicitfloat
declare !dbg !1634 dso_local ptr @BtlMember_GetActive(ptr noundef) local_unnamed_addr #2

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable
define dso_local void @BtlPartner_Attach(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #4 !dbg !1638 {
    #dbg_value(ptr %0, !1642, !DIExpression(), !1646)
    #dbg_value(i32 %1, !1643, !DIExpression(), !1646)
    #dbg_value(i32 %2, !1644, !DIExpression(), !1646)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !1647
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1648
    #dbg_value(ptr addrspace(271) %5, !1645, !DIExpression(), !1646)
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !1649
  %7 = icmp eq i32 %6, 0, !dbg !1651
  br i1 %7, label %8, label %11, !dbg !1652

8:                                                ; preds = %3
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4, !dbg !1653
  store i32 %1, ptr addrspace(271) %9, align 4, !dbg !1655
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !1656
  store i32 %2, ptr addrspace(271) %10, align 4, !dbg !1657
  store i32 1, ptr addrspace(271) %5, align 4, !dbg !1658
  br label %11, !dbg !1659

11:                                               ; preds = %8, %3
  ret void, !dbg !1660
}

; Function Attrs: mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable
define dso_local i32 @Port_StorySbcRetainedOwner() local_unnamed_addr #5 !dbg !1661 {
  %1 = load i32, ptr @sStorySbcRetained, align 4, !dbg !1662
  ret i32 %1, !dbg !1663
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @Port_StorySbcReleaseRetained() local_unnamed_addr #0 !dbg !1664 {
  %1 = load i32, ptr @sStorySbcRetained, align 4, !dbg !1670
    #dbg_value(i32 %1, !1666, !DIExpression(), !1671)
  store i32 -1, ptr @sStorySbcRetained, align 4, !dbg !1672
  store i1 true, ptr @sStorySbcReleasing, align 4, !dbg !1673
  %2 = icmp sgt i32 %1, -1, !dbg !1674
  br i1 %2, label %3, label %36, !dbg !1675

3:                                                ; preds = %0
  %4 = tail call ptr @BtlChar_Get(i32 noundef %1) #8, !dbg !1676
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !1677
    #dbg_value(ptr addrspace(271) %5, !1667, !DIExpression(), !1678)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !1679
  br i1 %6, label %36, label %7, !dbg !1681

7:                                                ; preds = %3
    #dbg_value(ptr %4, !1682, !DIExpression(), !1686)
  %8 = getelementptr inbounds nuw i8, ptr %4, i64 4912, !dbg !1688
  %9 = addrspacecast ptr %8 to ptr addrspace(271), !dbg !1689
    #dbg_value(ptr addrspace(271) %9, !1685, !DIExpression(), !1686)
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !1690
  %11 = icmp eq i32 %10, 0, !dbg !1693
  %12 = load i1, ptr @sStorySbcReleasing, align 4
  %13 = select i1 %11, i1 true, i1 %12, !dbg !1694
  br i1 %13, label %27, label %14, !dbg !1694

14:                                               ; preds = %7
  %15 = load i32, ptr %4, align 4, !dbg !1695
  %16 = load i32, ptr @sStorySbcRetained, align 4, !dbg !1696
  %17 = icmp eq i32 %15, %16, !dbg !1697
  br i1 %17, label %23, label %18, !dbg !1698

18:                                               ; preds = %14
  %19 = tail call i32 @Port_StorySbcMovieOwner() #8, !dbg !1699
  %20 = icmp eq i32 %15, %19, !dbg !1700
  br i1 %20, label %21, label %25, !dbg !1701

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !1702
  br label %23, !dbg !1701

23:                                               ; preds = %21, %14
  %24 = phi i32 [ %22, %21 ], [ %15, %14 ], !dbg !1702
  store i32 %24, ptr @sStorySbcRetained, align 4, !dbg !1704
  br label %36, !dbg !1705

25:                                               ; preds = %18
  %26 = load i32, ptr addrspace(271) %9, align 4, !dbg !1706
  br label %27, !dbg !1706

27:                                               ; preds = %25, %7
  %28 = phi i32 [ %26, %25 ], [ %10, %7 ], !dbg !1706
  %29 = icmp eq i32 %28, 0, !dbg !1708
  br i1 %29, label %36, label %30, !dbg !1709

30:                                               ; preds = %27
  %31 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 8, !dbg !1710
  %32 = load i32, ptr addrspace(271) %31, align 4, !dbg !1710
  %33 = tail call i32 @BtlObj_Destroy(i32 noundef %32) #8, !dbg !1712
  %34 = getelementptr inbounds nuw i8, ptr addrspace(271) %9, i32 4, !dbg !1713
  %35 = load i32, ptr addrspace(271) %34, align 4, !dbg !1713
  tail call void @BtlRes_Free(i32 noundef %35) #8, !dbg !1714
  store i32 0, ptr addrspace(271) %34, align 4, !dbg !1715
  store i32 0, ptr addrspace(271) %31, align 4, !dbg !1716
  store i32 0, ptr addrspace(271) %9, align 4, !dbg !1717
  br label %36, !dbg !1718

36:                                               ; preds = %30, %27, %23, %3, %0
  store i1 false, ptr @sStorySbcReleasing, align 4, !dbg !1719
  ret void, !dbg !1720
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPartner_Release(ptr noundef captures(none) %0) local_unnamed_addr #0 !dbg !1683 {
    #dbg_value(ptr %0, !1682, !DIExpression(), !1721)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !1722
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1723
    #dbg_value(ptr addrspace(271) %3, !1685, !DIExpression(), !1721)
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !1724
  %5 = icmp eq i32 %4, 0, !dbg !1725
  %6 = load i1, ptr @sStorySbcReleasing, align 4
  %7 = select i1 %5, i1 true, i1 %6, !dbg !1726
  br i1 %7, label %21, label %8, !dbg !1726

8:                                                ; preds = %1
  %9 = load i32, ptr %0, align 4, !dbg !1727
  %10 = load i32, ptr @sStorySbcRetained, align 4, !dbg !1728
  %11 = icmp eq i32 %9, %10, !dbg !1729
  br i1 %11, label %17, label %12, !dbg !1730

12:                                               ; preds = %8
  %13 = tail call i32 @Port_StorySbcMovieOwner() #8, !dbg !1731
  %14 = icmp eq i32 %9, %13, !dbg !1732
  br i1 %14, label %15, label %19, !dbg !1733

15:                                               ; preds = %12
  %16 = load i32, ptr %0, align 4, !dbg !1734
  br label %17, !dbg !1733

17:                                               ; preds = %15, %8
  %18 = phi i32 [ %16, %15 ], [ %9, %8 ], !dbg !1734
  store i32 %18, ptr @sStorySbcRetained, align 4, !dbg !1735
  br label %30, !dbg !1736

19:                                               ; preds = %12
  %20 = load i32, ptr addrspace(271) %3, align 4, !dbg !1737
  br label %21, !dbg !1737

21:                                               ; preds = %19, %1
  %22 = phi i32 [ %20, %19 ], [ %4, %1 ], !dbg !1737
  %23 = icmp eq i32 %22, 0, !dbg !1738
  br i1 %23, label %30, label %24, !dbg !1739

24:                                               ; preds = %21
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1740
  %26 = load i32, ptr addrspace(271) %25, align 4, !dbg !1740
  %27 = tail call i32 @BtlObj_Destroy(i32 noundef %26) #8, !dbg !1741
  %28 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 4, !dbg !1742
  %29 = load i32, ptr addrspace(271) %28, align 4, !dbg !1742
  tail call void @BtlRes_Free(i32 noundef %29) #8, !dbg !1743
  store i32 0, ptr addrspace(271) %28, align 4, !dbg !1744
  store i32 0, ptr addrspace(271) %25, align 4, !dbg !1745
  store i32 0, ptr addrspace(271) %3, align 4, !dbg !1746
  br label %30, !dbg !1747

30:                                               ; preds = %21, %24, %17
  ret void, !dbg !1748
}

; Function Attrs: noimplicitfloat
declare !dbg !1749 dso_local i32 @Port_StorySbcMovieOwner() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1750 dso_local i32 @BtlObj_Destroy(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1751 dso_local void @BtlRes_Free(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPartner_Update(ptr noundef %0) local_unnamed_addr #0 !dbg !1754 {
  %2 = alloca %struct.Vec4, align 4, !DIAssignID !1767
    #dbg_assign(i1 poison, !1762, !DIExpression(), !1767, ptr %2, !DIExpression(), !1768)
    #dbg_value(ptr %0, !1756, !DIExpression(), !1769)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !1770
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1771
    #dbg_value(ptr addrspace(271) %4, !1757, !DIExpression(), !1769)
    #dbg_value(ptr %0, !1772, !DIExpression(), !1780)
    #dbg_value(ptr addrspace(271) %4, !1775, !DIExpression(), !1780)
  %5 = tail call i32 @Port_ThirdChara() #8, !dbg !1782
    #dbg_value(i32 %5, !1776, !DIExpression(), !1780)
  %6 = icmp slt i32 %5, 0, !dbg !1783
  br i1 %6, label %50, label %7, !dbg !1785

7:                                                ; preds = %1
  %8 = load i32, ptr %0, align 4, !dbg !1786
  %9 = icmp eq i32 %8, 1, !dbg !1787
  br i1 %9, label %10, label %50, !dbg !1788

10:                                               ; preds = %7
  %11 = load i32, ptr @sThirdState, align 4, !dbg !1789
  switch i32 %11, label %33 [
    i32 3, label %12
    i32 0, label %16
    i32 1, label %21
    i32 2, label %25
  ], !dbg !1791

12:                                               ; preds = %10
  %13 = load i32, ptr addrspace(271) %4, align 4, !dbg !1792
  %14 = icmp eq i32 %13, 0, !dbg !1793
  br i1 %14, label %15, label %29, !dbg !1794

15:                                               ; preds = %12
  store i32 0, ptr @sThirdState, align 4, !dbg !1795
  store i32 1, ptr @sThirdWait, align 4, !dbg !1797
  br label %50, !dbg !1800

16:                                               ; preds = %10
  %17 = load i32, ptr @sThirdWait, align 4, !dbg !1801
  %18 = add nsw i32 %17, 1, !dbg !1802
  store i32 %18, ptr @sThirdWait, align 4, !dbg !1803
  %19 = icmp sgt i32 %17, 89, !dbg !1804
  br i1 %19, label %20, label %34, !dbg !1805

20:                                               ; preds = %16
  tail call void @BtlChange_RequestObject(i32 noundef 1, i32 noundef %5, i32 noundef 0, i32 noundef 0, i32 noundef 2) #8, !dbg !1806
  store i32 1, ptr @sThirdState, align 4, !dbg !1808
  br label %50, !dbg !1809

21:                                               ; preds = %10
  %22 = tail call i32 @BtlChange_IsLoadedFor(i32 noundef 1) #8, !dbg !1810
  %23 = icmp eq i32 %22, 0, !dbg !1812
  br i1 %23, label %34, label %24, !dbg !1813

24:                                               ; preds = %21
  tail call void @BtlChange_SetReady(i32 noundef 1) #8, !dbg !1814
  store i32 2, ptr @sThirdState, align 4, !dbg !1816
  br label %50, !dbg !1817

25:                                               ; preds = %10
  %26 = load i32, ptr addrspace(271) %4, align 4, !dbg !1818
  %27 = icmp eq i32 %26, 0, !dbg !1820
  br i1 %27, label %50, label %28, !dbg !1821

28:                                               ; preds = %25
  tail call void @BtlChange_SetDone(i32 noundef 1) #8, !dbg !1822
  tail call void @BtlPartner_PlayAnim(ptr noundef nonnull %0, i32 noundef 418) #9, !dbg !1824
  store i32 3, ptr @sThirdState, align 4, !dbg !1825
  br label %37, !dbg !1826

29:                                               ; preds = %12
  %30 = tail call i32 @BtlPartner_StepAnim(ptr noundef nonnull %0) #9, !dbg !1827
  %31 = icmp eq i32 %30, 0, !dbg !1829
  br i1 %31, label %34, label %32, !dbg !1830

32:                                               ; preds = %29
  tail call void @BtlPartner_PlayAnim(ptr noundef nonnull %0, i32 noundef 418) #9, !dbg !1831
  br label %34, !dbg !1833

33:                                               ; preds = %10
  unreachable

34:                                               ; preds = %32, %29, %21, %16
  %35 = load i32, ptr @sThirdState, align 4, !dbg !1834
  %36 = icmp eq i32 %35, 3, !dbg !1835
  br i1 %36, label %37, label %50, !dbg !1836

37:                                               ; preds = %34, %28
  %38 = load i32, ptr addrspace(271) %4, align 4, !dbg !1837
  %39 = icmp eq i32 %38, 0, !dbg !1838
  br i1 %39, label %50, label %40, !dbg !1839

40:                                               ; preds = %37
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !1840
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !1840
  %43 = tail call ptr @BtlObj_Get(i32 noundef %42) #8, !dbg !1841
  %44 = addrspacecast ptr %43 to ptr addrspace(271), !dbg !1842
    #dbg_value(ptr addrspace(271) %44, !1777, !DIExpression(), !1843)
  %45 = icmp eq ptr addrspace(271) %44, null, !dbg !1844
  br i1 %45, label %50, label %46, !dbg !1846

46:                                               ; preds = %40
  %47 = getelementptr inbounds nuw i8, ptr addrspace(271) %44, i32 2624, !dbg !1847
  %48 = load i32, ptr addrspace(271) %47, align 4, !dbg !1849
  %49 = or i32 %48, 2, !dbg !1850
  store i32 %49, ptr addrspace(271) %47, align 4, !dbg !1851
  br label %50, !dbg !1852

50:                                               ; preds = %1, %7, %15, %20, %24, %25, %34, %37, %40, %46
  %51 = load i32, ptr %0, align 4, !dbg !1853
  %52 = load i32, ptr @sStorySbcRetained, align 4, !dbg !1855
  %53 = icmp eq i32 %51, %52, !dbg !1856
  br i1 %53, label %90, label %54, !dbg !1857

54:                                               ; preds = %50
  %55 = load i32, ptr addrspace(271) %4, align 4, !dbg !1858
  %56 = icmp eq i32 %55, 0, !dbg !1859
  br i1 %56, label %90, label %57, !dbg !1860

57:                                               ; preds = %54
  %58 = tail call ptr @BtlChar_GetObj(ptr noundef nonnull %0) #8, !dbg !1861
  %59 = addrspacecast ptr %58 to ptr addrspace(271), !dbg !1862
    #dbg_value(ptr addrspace(271) %59, !1758, !DIExpression(), !1769)
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 2384, !dbg !1863
    #dbg_value(ptr addrspace(271) %60, !1760, !DIExpression(), !1769)
  %61 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !1864
  %62 = load i32, ptr addrspace(271) %61, align 4, !dbg !1864
  %63 = tail call ptr @BtlObj_Get(i32 noundef %62) #8, !dbg !1865
  %64 = addrspacecast ptr %63 to ptr addrspace(271), !dbg !1866
    #dbg_value(ptr addrspace(271) %64, !1759, !DIExpression(), !1769)
  %65 = tail call i32 @Port_ThirdChara() #8, !dbg !1867
  %66 = icmp sgt i32 %65, -1, !dbg !1868
  br i1 %66, label %67, label %80, !dbg !1869

67:                                               ; preds = %57
  %68 = load i32, ptr %0, align 4, !dbg !1870
  %69 = icmp eq i32 %68, 1, !dbg !1871
  %70 = load i32, ptr @sThirdState, align 4
  %71 = icmp sgt i32 %70, 1
  %72 = select i1 %69, i1 %71, i1 false, !dbg !1872
  br i1 %72, label %73, label %80, !dbg !1872

73:                                               ; preds = %67
  call void @llvm.lifetime.start.p0(ptr nonnull %2) #7, !dbg !1873
  %p32fix.1 = addrspacecast ptr addrspace(271) %60 to ptr
  call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 4 dereferenceable(16) %2, ptr noundef nonnull align 4 dereferenceable(16) %p32fix.1, i64 16, i1 false), !dbg !1874, !DIAssignID !1875
    #dbg_assign(i1 poison, !1762, !DIExpression(), !1875, ptr %2, !DIExpression(), !1768)
  %74 = load float, ptr %2, align 4, !dbg !1876
  %75 = fadd float %74, 2.000000e+02, !dbg !1877
  store float %75, ptr %2, align 4, !dbg !1878, !DIAssignID !1879
    #dbg_assign(float %75, !1762, !DIExpression(DW_OP_LLVM_fragment, 0, 32), !1879, ptr %2, !DIExpression(), !1768)
  %76 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 2400, !dbg !1880
  %77 = addrspacecast ptr addrspace(271) %76 to ptr, !dbg !1881
    #dbg_value(ptr %63, !1426, !DIExpression(), !1882)
    #dbg_value(ptr %2, !1427, !DIExpression(), !1882)
    #dbg_value(ptr %77, !1428, !DIExpression(), !1882)
  %78 = getelementptr inbounds nuw i8, ptr %63, i64 2384, !dbg !1884
  call void @Vec4_Copy(ptr noundef nonnull %78, ptr noundef nonnull %2) #8, !dbg !1885
  %79 = getelementptr inbounds nuw i8, ptr %63, i64 2400, !dbg !1886
  call void @Vec4_Copy(ptr noundef nonnull %79, ptr noundef %77) #8, !dbg !1887
  call void @BtlObjXf_Update(ptr noundef %63) #8, !dbg !1888
  call void @llvm.lifetime.end.p0(ptr nonnull %2) #7, !dbg !1889
  br label %86, !dbg !1890

80:                                               ; preds = %67, %57
  %81 = addrspacecast ptr addrspace(271) %60 to ptr, !dbg !1891
  %82 = getelementptr inbounds nuw i8, ptr addrspace(271) %59, i32 2400, !dbg !1892
  %83 = addrspacecast ptr addrspace(271) %82 to ptr, !dbg !1893
    #dbg_value(ptr %63, !1426, !DIExpression(), !1894)
    #dbg_value(ptr %81, !1427, !DIExpression(), !1894)
    #dbg_value(ptr %83, !1428, !DIExpression(), !1894)
  %84 = getelementptr inbounds nuw i8, ptr %63, i64 2384, !dbg !1896
  tail call void @Vec4_Copy(ptr noundef nonnull %84, ptr noundef %81) #8, !dbg !1897
  %85 = getelementptr inbounds nuw i8, ptr %63, i64 2400, !dbg !1898
  tail call void @Vec4_Copy(ptr noundef nonnull %85, ptr noundef %83) #8, !dbg !1899
  tail call void @BtlObjXf_Update(ptr noundef %63) #8, !dbg !1900
  br label %86

86:                                               ; preds = %80, %73
  call void @BtlObj_SaveNodePositions(ptr noundef nonnull %63, i32 noundef 0) #8, !dbg !1901
  call void @BtlObjAnim_SamplePose(ptr noundef nonnull %63) #8, !dbg !1902
  call void @BtlObjAnim_UpdateEvents(ptr noundef nonnull %63) #8, !dbg !1903
  call void @BtlFxObj_HandleSubStateEvents(ptr noundef nonnull %63) #9, !dbg !1904
  call void @BtlObjPose_CalcMatrices(ptr noundef nonnull %63) #8, !dbg !1905
  call void @BtlObj_UpdateChains(ptr noundef nonnull %63) #8, !dbg !1906
  call void @BtlObjPose_CalcMatrices(ptr noundef nonnull %63) #8, !dbg !1907
  %87 = getelementptr inbounds nuw i8, ptr addrspace(271) %64, i32 2624, !dbg !1908
  %88 = load i32, ptr addrspace(271) %87, align 4, !dbg !1909
  %89 = and i32 %88, -33554433, !dbg !1910
  store i32 %89, ptr addrspace(271) %87, align 4, !dbg !1911
  br label %90, !dbg !1912

90:                                               ; preds = %54, %86, %50
  ret void, !dbg !1913
}

; Function Attrs: noimplicitfloat
declare !dbg !1914 dso_local ptr @BtlObj_Get(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1917 dso_local i32 @Port_ThirdChara() local_unnamed_addr #2

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p271.i64(ptr noalias writeonly captures(none), ptr addrspace(271) noalias readonly captures(none), i64, i1 immarg) #6

; Function Attrs: noimplicitfloat
declare !dbg !1918 dso_local void @BtlObj_SaveNodePositions(ptr noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1919 dso_local void @BtlObjAnim_SamplePose(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1920 dso_local void @BtlObjAnim_UpdateEvents(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1921 dso_local void @BtlObjPose_CalcMatrices(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !1922 dso_local void @BtlObj_UpdateChains(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPartner_UpdateEvents(ptr noundef %0) local_unnamed_addr #0 !dbg !1923 {
    #dbg_value(ptr %0, !1925, !DIExpression(), !1932)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !1933
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !1934
    #dbg_value(ptr addrspace(271) %3, !1926, !DIExpression(), !1932)
  %4 = load i32, ptr %0, align 4, !dbg !1935
  %5 = load i32, ptr @sStorySbcRetained, align 4, !dbg !1937
  %6 = icmp eq i32 %4, %5, !dbg !1938
  br i1 %6, label %14, label %7, !dbg !1939

7:                                                ; preds = %1
  %8 = load i32, ptr addrspace(271) %3, align 4, !dbg !1940
  %9 = icmp eq i32 %8, 0, !dbg !1941
  br i1 %9, label %14, label %10, !dbg !1942

10:                                               ; preds = %7
    #dbg_value(ptr %0, !1927, !DIExpression(), !1943)
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !1944
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !1944
  %13 = tail call ptr @BtlObj_Get(i32 noundef %12) #8, !dbg !1945
    #dbg_value(ptr %13, !1931, !DIExpression(), !1943)
  tail call void @BtlPartner_HandleEvents(ptr noundef %13, ptr noundef nonnull %0) #9, !dbg !1946
  br label %14, !dbg !1947

14:                                               ; preds = %7, %10, %1
  ret void, !dbg !1948
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPartner_PlayAnim(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !1949 {
    #dbg_value(ptr %0, !1951, !DIExpression(), !1955)
    #dbg_value(i32 %1, !1952, !DIExpression(), !1955)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !1956
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !1957
    #dbg_value(ptr addrspace(271) %4, !1953, !DIExpression(), !1955)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !1958
  %6 = icmp eq i32 %5, 0, !dbg !1960
  %7 = icmp slt i32 %1, 414
  %8 = or i1 %7, %6, !dbg !1961
  br i1 %8, label %40, label %9, !dbg !1961

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !1962
  %11 = load i32, ptr addrspace(271) %10, align 4, !dbg !1962
  %12 = tail call ptr @BtlObj_Get(i32 noundef %11) #8, !dbg !1963
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !1964
    #dbg_value(ptr addrspace(271) %13, !1954, !DIExpression(), !1955)
  %14 = add nsw i32 %1, -414, !dbg !1965
  tail call void @BtlObjAnim_PlayModel(ptr noundef %12, i32 noundef %14, i32 noundef 0) #8, !dbg !1966
  %15 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 2880, !dbg !1967
  %16 = load ptr addrspace(271), ptr addrspace(271) %15, align 4, !dbg !1969
  %17 = icmp eq ptr addrspace(271) %16, null, !dbg !1970
  br i1 %17, label %18, label %22, !dbg !1971

18:                                               ; preds = %9
  %19 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 2624, !dbg !1972
  %20 = load i32, ptr addrspace(271) %19, align 4, !dbg !1974
  %21 = and i32 %20, -3, !dbg !1975
  br label %30, !dbg !1976

22:                                               ; preds = %9
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %16, i32 2, !dbg !1977
  %24 = load i16, ptr addrspace(271) %23, align 2, !dbg !1977
  %25 = icmp eq i16 %24, 0, !dbg !1979
  %26 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 2624
  %27 = load i32, ptr addrspace(271) %26, align 4, !dbg !1955
  %28 = and i32 %27, -3
  %29 = select i1 %25, i32 %28, i32 %27, !dbg !1980
  br label %30, !dbg !1980

30:                                               ; preds = %22, %18
  %31 = phi i32 [ %21, %18 ], [ %29, %22 ], !dbg !1981
  %32 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 2624, !dbg !1982
  %33 = and i32 %31, -97, !dbg !1983
  store i32 %33, ptr addrspace(271) %32, align 4, !dbg !1984
  %34 = tail call i32 @BtlObj_GetMouthMode(ptr noundef %12) #8, !dbg !1985
  %35 = add i32 %34, -9, !dbg !1986
  %36 = icmp ult i32 %35, 4, !dbg !1986
  br i1 %36, label %37, label %38, !dbg !1986

37:                                               ; preds = %30
  tail call void @BtlObj_SetSubState(ptr noundef %12, i32 noundef 0, i32 noundef 0) #8, !dbg !1987
  br label %38, !dbg !1989

38:                                               ; preds = %30, %37
  %39 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 3184, !dbg !1990
  store i32 1, ptr addrspace(271) %39, align 4, !dbg !1991
  br label %40, !dbg !1992

40:                                               ; preds = %2, %38
  ret void, !dbg !1993
}

; Function Attrs: noimplicitfloat
declare !dbg !1994 dso_local void @BtlObjAnim_PlayModel(ptr noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @BtlPartner_StepAnim(ptr noundef %0) local_unnamed_addr #0 !dbg !1995 {
    #dbg_value(ptr %0, !1997, !DIExpression(), !2002)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !2003
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2004
    #dbg_value(ptr addrspace(271) %3, !1998, !DIExpression(), !2002)
    #dbg_value(i32 0, !1999, !DIExpression(), !2002)
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !2005
  %5 = icmp eq i32 %4, 0, !dbg !2007
  br i1 %5, label %39, label %6, !dbg !2008

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !2009
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2009
  %9 = tail call ptr @BtlObj_Get(i32 noundef %8) #8, !dbg !2010
  %10 = getelementptr inbounds nuw i8, ptr %9, i64 2880, !dbg !2011
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !2012
    #dbg_value(ptr addrspace(271) %11, !2000, !DIExpression(), !2002)
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 312, !dbg !2013
  %13 = load float, ptr addrspace(271) %12, align 4, !dbg !2014
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 316, !dbg !2015
  store float %13, ptr addrspace(271) %14, align 4, !dbg !2016
  %15 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #8, !dbg !2017
  %16 = icmp eq i32 %15, 241, !dbg !2019
  br i1 %16, label %20, label %17, !dbg !2020

17:                                               ; preds = %6
  %18 = tail call i32 @BtlAct_GetCurrent(ptr noundef %0) #8, !dbg !2021
  %19 = icmp eq i32 %18, 242, !dbg !2022
  br i1 %19, label %20, label %28, !dbg !2023

20:                                               ; preds = %17, %6
  %21 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #8, !dbg !2024
  %22 = icmp eq i32 %21, 418, !dbg !2025
  br i1 %22, label %26, label %23, !dbg !2026

23:                                               ; preds = %20
  %24 = tail call i32 @BtlAnim_GetId(ptr noundef %0) #8, !dbg !2027
  %25 = icmp eq i32 %24, 419, !dbg !2028
  br i1 %25, label %26, label %28, !dbg !2029

26:                                               ; preds = %23, %20
  %27 = tail call float @BtlAnim_GetFrame(ptr noundef %0) #8, !dbg !2030
  br label %33, !dbg !2032

28:                                               ; preds = %23, %17
  %29 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 320, !dbg !2033
  %30 = load float, ptr addrspace(271) %29, align 4, !dbg !2033
  %31 = load float, ptr addrspace(271) %12, align 4, !dbg !2034
  %32 = fadd float %30, %31, !dbg !2035
  br label %33

33:                                               ; preds = %28, %26
  %34 = phi float [ %32, %28 ], [ %27, %26 ], !dbg !2036
  store float %34, ptr addrspace(271) %12, align 4, !dbg !2036
  %35 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 4, !dbg !2037
  %36 = load float, ptr addrspace(271) %35, align 4, !dbg !2037
  %37 = fcmp ult float %34, %36, !dbg !2039
  br i1 %37, label %39, label %38, !dbg !2040

38:                                               ; preds = %33
  store float %36, ptr addrspace(271) %12, align 4, !dbg !2041
    #dbg_value(i32 1, !1999, !DIExpression(), !2002)
  br label %39, !dbg !2043

39:                                               ; preds = %33, %38, %1
  %40 = phi i32 [ 1, %1 ], [ 1, %38 ], [ 0, %33 ], !dbg !2002
  ret i32 %40, !dbg !2044
}

; Function Attrs: noimplicitfloat
declare !dbg !2045 dso_local float @BtlAnim_GetFrame(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPartner_SetFlag10(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2048 {
    #dbg_value(ptr %0, !2050, !DIExpression(), !2054)
    #dbg_value(i32 %1, !2051, !DIExpression(), !2054)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !2055
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2056
    #dbg_value(ptr addrspace(271) %4, !2052, !DIExpression(), !2054)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2057
  %6 = icmp eq i32 %5, 0, !dbg !2059
  br i1 %6, label %18, label %7, !dbg !2060

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !2061
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2061
  %10 = tail call ptr @BtlObj_Get(i32 noundef %9) #8, !dbg !2063
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !2064
    #dbg_value(ptr addrspace(271) %11, !2053, !DIExpression(), !2054)
  %12 = icmp eq i32 %1, 0, !dbg !2065
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 2624, !dbg !2067
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !2067
  %15 = and i32 %14, -17, !dbg !2068
  %16 = select i1 %12, i32 0, i32 16, !dbg !2068
  %17 = or disjoint i32 %15, %16, !dbg !2068
  store i32 %17, ptr addrspace(271) %13, align 4, !dbg !2067
  br label %18, !dbg !2069

18:                                               ; preds = %7, %2
  ret void, !dbg !2069
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPartner_LinkToOwner(ptr noundef %0) local_unnamed_addr #0 !dbg !2070 {
    #dbg_value(ptr %0, !2072, !DIExpression(), !2079)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !2080
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2081
    #dbg_value(ptr addrspace(271) %3, !2073, !DIExpression(), !2079)
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !2082
  %5 = icmp eq i32 %4, 0, !dbg !2083
  br i1 %5, label %11, label %6, !dbg !2084

6:                                                ; preds = %1
  %7 = tail call ptr @BtlChar_GetObj(ptr noundef %0) #8, !dbg !2085
    #dbg_value(ptr %7, !2074, !DIExpression(), !2086)
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !2087
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2087
  %10 = tail call ptr @BtlObj_Get(i32 noundef %9) #8, !dbg !2088
    #dbg_value(ptr %10, !2078, !DIExpression(), !2086)
  tail call void @BtlObj_CopyLipTables(ptr noundef %10, ptr noundef %7) #8, !dbg !2089
  br label %11, !dbg !2090

11:                                               ; preds = %6, %1
  ret void, !dbg !2091
}

; Function Attrs: noimplicitfloat
declare !dbg !2092 dso_local void @BtlObj_CopyLipTables(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @BtlPartner_GetObj(ptr noundef readonly captures(none) %0) local_unnamed_addr #0 !dbg !2095 {
    #dbg_value(ptr %0, !2097, !DIExpression(), !2099)
  %2 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !2100
  %3 = addrspacecast ptr %2 to ptr addrspace(271), !dbg !2101
    #dbg_value(ptr addrspace(271) %3, !2098, !DIExpression(), !2099)
  %4 = load i32, ptr addrspace(271) %3, align 4, !dbg !2102
  %5 = icmp eq i32 %4, 0, !dbg !2104
  br i1 %5, label %10, label %6, !dbg !2105

6:                                                ; preds = %1
  %7 = getelementptr inbounds nuw i8, ptr addrspace(271) %3, i32 8, !dbg !2106
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2106
  %9 = tail call ptr @BtlObj_Get(i32 noundef %8) #8, !dbg !2108
  br label %10, !dbg !2109

10:                                               ; preds = %1, %6
  %11 = phi ptr [ %9, %6 ], [ undef, %1 ]
  ret ptr %11, !dbg !2110
}

; Function Attrs: noimplicitfloat
declare !dbg !2111 dso_local void @BtlObj_AddPush(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPartner_PushDir(ptr noundef readonly captures(none) %0, ptr noundef %1, float noundef %2, float noundef %3) local_unnamed_addr #0 !dbg !2114 {
  %5 = alloca %struct.Vec4, align 4, !DIAssignID !2126
    #dbg_assign(i1 poison, !2123, !DIExpression(), !2126, ptr %5, !DIExpression(), !2127)
    #dbg_value(ptr %0, !2118, !DIExpression(), !2127)
    #dbg_value(ptr %1, !2119, !DIExpression(), !2127)
    #dbg_value(float %2, !2120, !DIExpression(), !2127)
    #dbg_value(float %3, !2121, !DIExpression(), !2127)
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !2128
  %7 = addrspacecast ptr %6 to ptr addrspace(271), !dbg !2129
    #dbg_value(ptr addrspace(271) %7, !2122, !DIExpression(), !2127)
  call void @llvm.lifetime.start.p0(ptr nonnull %5) #7, !dbg !2130
  %8 = load i32, ptr addrspace(271) %7, align 4, !dbg !2131
  %9 = icmp eq i32 %8, 0, !dbg !2133
  br i1 %9, label %18, label %10, !dbg !2134

10:                                               ; preds = %4
  %11 = getelementptr inbounds nuw i8, ptr addrspace(271) %7, i32 8, !dbg !2135
  %12 = load i32, ptr addrspace(271) %11, align 4, !dbg !2135
  %13 = tail call ptr @BtlObj_Get(i32 noundef %12) #8, !dbg !2137
    #dbg_value(ptr addrspace(271) poison, !2124, !DIExpression(), !2127)
  %14 = tail call float @Vec3_Length(ptr noundef %1) #8, !dbg !2138
    #dbg_value(float %14, !2125, !DIExpression(), !2127)
  %15 = fcmp olt float %14, 0x3F1A36E2E0000000, !dbg !2139
  br i1 %15, label %18, label %16, !dbg !2141

16:                                               ; preds = %10
  %17 = fdiv float 1.000000e+00, %14, !dbg !2142
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef %1, float noundef %17) #8, !dbg !2144
  call void @Vec4_Scale(ptr noundef nonnull %5, ptr noundef nonnull %5, float noundef %2) #8, !dbg !2145
  call void @BtlObj_AddPush(ptr noundef %13, ptr noundef nonnull %5, float noundef %3) #8, !dbg !2146
  br label %18, !dbg !2147

18:                                               ; preds = %10, %16, %4
  call void @llvm.lifetime.end.p0(ptr nonnull %5) #7, !dbg !2148
  ret void, !dbg !2149
}

; Function Attrs: noimplicitfloat
declare !dbg !2150 dso_local float @Vec3_Length(ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2153 dso_local void @Vec4_Scale(ptr noundef, ptr noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPartner_SetObjFloats(ptr noundef readonly captures(none) %0, float noundef %1, float noundef %2) local_unnamed_addr #0 !dbg !2156 {
    #dbg_value(ptr %0, !2158, !DIExpression(), !2168)
    #dbg_value(float %1, !2159, !DIExpression(), !2168)
    #dbg_value(float %2, !2160, !DIExpression(), !2168)
  %4 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !2169
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2170
    #dbg_value(ptr addrspace(271) %5, !2161, !DIExpression(), !2168)
  %6 = load i32, ptr addrspace(271) %5, align 4, !dbg !2171
  %7 = icmp eq i32 %6, 0, !dbg !2172
  br i1 %7, label %12, label %8, !dbg !2173

8:                                                ; preds = %3
    #dbg_value(float %2, !2162, !DIExpression(), !2174)
    #dbg_value(float %1, !2166, !DIExpression(), !2174)
  %9 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 8, !dbg !2175
  %10 = load i32, ptr addrspace(271) %9, align 4, !dbg !2175
  %11 = tail call ptr @BtlObj_Get(i32 noundef %10) #8, !dbg !2176
    #dbg_value(ptr %11, !2167, !DIExpression(), !2174)
  tail call void @BtlObj_AddSway(ptr noundef %11, float noundef %1, float noundef %2) #8, !dbg !2177
  br label %12, !dbg !2178

12:                                               ; preds = %8, %3
  ret void, !dbg !2179
}

; Function Attrs: noimplicitfloat
declare !dbg !2180 dso_local void @BtlObj_AddSway(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local void @BtlPartner_SetFlag80(ptr noundef readonly captures(none) %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2183 {
    #dbg_value(ptr %0, !2185, !DIExpression(), !2190)
    #dbg_value(i32 %1, !2186, !DIExpression(), !2190)
  %3 = getelementptr inbounds nuw i8, ptr %0, i64 4912, !dbg !2191
  %4 = addrspacecast ptr %3 to ptr addrspace(271), !dbg !2192
    #dbg_value(ptr addrspace(271) %4, !2187, !DIExpression(), !2190)
    #dbg_value(i32 0, !2188, !DIExpression(), !2190)
  %5 = load i32, ptr addrspace(271) %4, align 4, !dbg !2193
  %6 = icmp eq i32 %5, 0, !dbg !2195
  br i1 %6, label %40, label %7, !dbg !2196

7:                                                ; preds = %2
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %4, i32 8, !dbg !2197
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2197
  %10 = tail call ptr @BtlObj_Get(i32 noundef %9) #8, !dbg !2199
  %11 = addrspacecast ptr %10 to ptr addrspace(271), !dbg !2200
    #dbg_value(ptr addrspace(271) %11, !2189, !DIExpression(), !2190)
  %12 = icmp eq ptr addrspace(271) %11, null, !dbg !2201
  br i1 %12, label %32, label %13, !dbg !2203

13:                                               ; preds = %7
  %14 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 2332, !dbg !2204
  %15 = load ptr addrspace(271), ptr addrspace(271) %14, align 4, !dbg !2204
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !2205
  br i1 %16, label %32, label %17, !dbg !2206

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 16, !dbg !2207
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2207
  %20 = and i32 %19, 2097152, !dbg !2210
  %21 = icmp eq i32 %20, 0, !dbg !2211
  %22 = icmp eq i32 %1, 0
  %23 = or i1 %22, %21, !dbg !2212
    #dbg_value(i32 poison, !2188, !DIExpression(), !2190)
  br i1 %23, label %32, label %24, !dbg !2213

24:                                               ; preds = %17
  %25 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 2624, !dbg !2215
  %26 = load i64, ptr addrspace(271) %25, align 4, !dbg !2218
  %27 = and i64 %26, 130, !dbg !2219
  %28 = icmp eq i64 %27, 130, !dbg !2220
  br i1 %28, label %40, label %29, !dbg !2221

29:                                               ; preds = %24
  %30 = trunc i64 %26 to i32, !dbg !2221
  %31 = or i32 %30, 128, !dbg !2222
  store i32 %31, ptr addrspace(271) %25, align 4, !dbg !2224
  br label %40, !dbg !2225

32:                                               ; preds = %7, %13, %17
  %33 = getelementptr inbounds nuw i8, ptr addrspace(271) %11, i32 2624, !dbg !2226
  %34 = load i64, ptr addrspace(271) %33, align 4, !dbg !2229
  %35 = and i64 %34, 130, !dbg !2230
  %36 = icmp eq i64 %35, 130, !dbg !2231
  br i1 %36, label %37, label %40, !dbg !2232

37:                                               ; preds = %32
  %38 = trunc i64 %34 to i32, !dbg !2232
  %39 = and i32 %38, -129, !dbg !2233
  store i32 %39, ptr addrspace(271) %33, align 4, !dbg !2235
  br label %40, !dbg !2236

40:                                               ; preds = %29, %24, %37, %32, %2
  ret void, !dbg !2237
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Port_StoryGenkiRenderSource(ptr noundef readnone captures(address) %0) local_unnamed_addr #0 !dbg !2238 {
    #dbg_value(ptr %0, !2242, !DIExpression(), !2248)
  %2 = tail call i32 @Port_StoryChapter() #8, !dbg !2249
  %3 = icmp eq i32 %2, 11, !dbg !2251
  br i1 %3, label %4, label %32, !dbg !2252

4:                                                ; preds = %1
  %5 = tail call i32 @Port_StoryCastActor(i32 noundef 2) #8, !dbg !2253
    #dbg_value(i32 %5, !2243, !DIExpression(), !2248)
  %6 = tail call i32 @Port_StoryGenkiCast(i32 noundef %5) #8, !dbg !2254
    #dbg_value(i32 %6, !2244, !DIExpression(), !2248)
  %7 = icmp slt i32 %6, 0, !dbg !2255
  br i1 %7, label %32, label %8, !dbg !2257

8:                                                ; preds = %4
  %9 = tail call ptr @BtlChar_Get(i32 noundef %5) #8, !dbg !2258
  %10 = addrspacecast ptr %9 to ptr addrspace(271), !dbg !2259
    #dbg_value(ptr addrspace(271) %10, !2245, !DIExpression(), !2248)
  %11 = icmp eq ptr addrspace(271) %10, null, !dbg !2260
  br i1 %11, label %32, label %12, !dbg !2261

12:                                               ; preds = %8
  %13 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4912, !dbg !2262
  %14 = load i32, ptr addrspace(271) %13, align 4, !dbg !2263
  %15 = icmp eq i32 %14, 0, !dbg !2264
  br i1 %15, label %32, label %16, !dbg !2265

16:                                               ; preds = %12
  %17 = getelementptr inbounds nuw i8, ptr addrspace(271) %10, i32 4920, !dbg !2266
  %18 = load i32, ptr addrspace(271) %17, align 4, !dbg !2266
  %19 = tail call ptr @BtlObj_Get(i32 noundef %18) #8, !dbg !2267
  %20 = addrspacecast ptr %19 to ptr addrspace(271), !dbg !2268
    #dbg_value(ptr addrspace(271) %20, !2246, !DIExpression(), !2248)
  %21 = tail call i32 @Port_FighterObjId(i32 noundef %6) #8, !dbg !2269
  %22 = tail call ptr @BtlObj_Get(i32 noundef %21) #8, !dbg !2270
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !2271
    #dbg_value(ptr addrspace(271) %23, !2247, !DIExpression(), !2248)
  %24 = icmp eq ptr addrspace(271) %20, null, !dbg !2272
  %25 = icmp eq ptr addrspace(271) %23, null
  %26 = select i1 %24, i1 true, i1 %25, !dbg !2273
  %27 = icmp eq ptr addrspace(271) %20, %23
  %28 = select i1 %26, i1 true, i1 %27, !dbg !2273
  %29 = icmp eq ptr %0, %22, !dbg !2273
  %30 = select i1 %29, ptr %19, ptr addrspacecast (ptr addrspace(271) null to ptr), !dbg !2273
  %31 = select i1 %28, ptr addrspacecast (ptr addrspace(271) null to ptr), ptr %30, !dbg !2273
  br label %32, !dbg !2274

32:                                               ; preds = %4, %8, %12, %1, %16
  %33 = phi ptr [ %31, %16 ], [ null, %1 ], [ null, %12 ], [ null, %8 ], [ null, %4 ], !dbg !2248
  ret ptr %33, !dbg !2275
}

; Function Attrs: noimplicitfloat
declare !dbg !2276 dso_local i32 @Port_StoryChapter() local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2277 dso_local i32 @Port_StoryCastActor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2278 dso_local i32 @Port_StoryGenkiCast(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2279 dso_local i32 @Port_FighterObjId(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local ptr @Port_StoryGenkiDrawObject(ptr noundef readnone captures(address, ret: address, provenance) %0) local_unnamed_addr #0 !dbg !2280 {
    #dbg_value(ptr %0, !2282, !DIExpression(), !2288)
  %2 = tail call i32 @Port_StoryChapter() #8, !dbg !2289
  %3 = icmp eq i32 %2, 2, !dbg !2291
  br i1 %3, label %4, label %65, !dbg !2292

4:                                                ; preds = %1
  %5 = load i32, ptr @sStorySbcRetained, align 4, !dbg !2293
  %6 = icmp sgt i32 %5, -1, !dbg !2295
  br i1 %6, label %10, label %7, !dbg !2296

7:                                                ; preds = %4
  %8 = tail call i32 @Port_StorySbcMovieOwner() #8, !dbg !2297
    #dbg_value(i32 %8, !2283, !DIExpression(), !2288)
  %9 = icmp sgt i32 %8, -1, !dbg !2298
  br i1 %9, label %10, label %64, !dbg !2300

10:                                               ; preds = %4, %7
  %11 = phi i32 [ %8, %7 ], [ %5, %4 ]
  %12 = tail call ptr @BtlChar_Get(i32 noundef %11) #8, !dbg !2301
  %13 = addrspacecast ptr %12 to ptr addrspace(271), !dbg !2302
    #dbg_value(ptr addrspace(271) %13, !2285, !DIExpression(), !2288)
  %14 = icmp eq ptr addrspace(271) %13, null, !dbg !2303
  br i1 %14, label %64, label %15, !dbg !2304

15:                                               ; preds = %10
  %16 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4912, !dbg !2305
  %17 = load i32, ptr addrspace(271) %16, align 4, !dbg !2306
  %18 = icmp eq i32 %17, 0, !dbg !2307
  br i1 %18, label %64, label %19, !dbg !2308

19:                                               ; preds = %15
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %13, i32 4920, !dbg !2309
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !2309
  %22 = tail call ptr @BtlObj_Get(i32 noundef %21) #8, !dbg !2311
  %23 = addrspacecast ptr %22 to ptr addrspace(271), !dbg !2312
    #dbg_value(ptr addrspace(271) %23, !2286, !DIExpression(), !2288)
  %24 = tail call i32 @Port_StoryCastActor(i32 noundef 0) #8, !dbg !2313
  %25 = tail call i32 @Port_FighterObjId(i32 noundef %24) #8, !dbg !2314
  %26 = tail call ptr @BtlObj_Get(i32 noundef %25) #8, !dbg !2315
  %27 = addrspacecast ptr %26 to ptr addrspace(271), !dbg !2316
    #dbg_value(ptr addrspace(271) %27, !2287, !DIExpression(), !2288)
  %28 = icmp eq ptr addrspace(271) %23, null, !dbg !2317
  %29 = icmp eq ptr addrspace(271) %27, null
  %30 = select i1 %28, i1 true, i1 %29, !dbg !2319
  %31 = icmp eq ptr addrspace(271) %23, %27
  %32 = select i1 %30, i1 true, i1 %31, !dbg !2319
  br i1 %32, label %64, label %33, !dbg !2319

33:                                               ; preds = %19
  %34 = load i32, ptr @sStorySbcRetained, align 4, !dbg !2320
  %35 = icmp sgt i32 %34, -1, !dbg !2323
  %36 = icmp eq ptr %0, %22, !dbg !2324
  br i1 %35, label %37, label %44, !dbg !2325

37:                                               ; preds = %33
  br i1 %36, label %98, label %38, !dbg !2326

38:                                               ; preds = %37
  %39 = icmp eq ptr %0, %26, !dbg !2329
  br i1 %39, label %40, label %64, !dbg !2331

40:                                               ; preds = %38
  tail call void @Port_StoryCopyGenkiPose(ptr noundef %26, ptr noundef %22) #8, !dbg !2332
  %41 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 2624, !dbg !2334
  %42 = load i32, ptr addrspace(271) %41, align 4, !dbg !2335
  %43 = or i32 %42, 2, !dbg !2336
  store i32 %43, ptr addrspace(271) %41, align 4, !dbg !2337
  br label %98, !dbg !2338

44:                                               ; preds = %33
  br i1 %36, label %45, label %57, !dbg !2339

45:                                               ; preds = %44
  %46 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 2880, !dbg !2342
  %47 = load ptr addrspace(271), ptr addrspace(271) %46, align 4, !dbg !2343
  %48 = icmp eq ptr addrspace(271) %47, null, !dbg !2344
  br i1 %48, label %57, label %49, !dbg !2345

49:                                               ; preds = %45
  %50 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 3192, !dbg !2346
  %51 = load float, ptr addrspace(271) %50, align 4, !dbg !2346
  %52 = fcmp olt float %51, 1.000000e+00, !dbg !2349
  br i1 %52, label %56, label %53, !dbg !2350

53:                                               ; preds = %49
  %54 = tail call i32 @Port_StorySbcHasContact() #8, !dbg !2351
  %55 = icmp eq i32 %54, 0, !dbg !2352
  br i1 %55, label %56, label %57, !dbg !2353

56:                                               ; preds = %53, %49
  tail call void @Port_StoryCopyGenkiPose(ptr noundef %26, ptr noundef %22) #8, !dbg !2354
  br label %57, !dbg !2354

57:                                               ; preds = %53, %56, %45, %44
  %58 = icmp eq ptr %0, %26, !dbg !2355
  br i1 %58, label %59, label %64, !dbg !2357

59:                                               ; preds = %57
  %60 = getelementptr inbounds nuw i8, ptr addrspace(271) %23, i32 2624, !dbg !2358
  %61 = load i32, ptr addrspace(271) %60, align 4, !dbg !2358
  %62 = and i32 %61, 2, !dbg !2359
  %63 = icmp eq i32 %62, 0, !dbg !2360
  br i1 %63, label %64, label %98, !dbg !2361

64:                                               ; preds = %19, %57, %59, %38, %15, %10, %7
  br label %98, !dbg !2362

65:                                               ; preds = %1
  %66 = tail call i32 @Port_StoryChapter() #8, !dbg !2363
  %67 = icmp eq i32 %66, 11, !dbg !2365
  br i1 %67, label %68, label %98, !dbg !2366

68:                                               ; preds = %65
  %69 = tail call i32 @Port_StoryCastActor(i32 noundef 2) #8, !dbg !2367
    #dbg_value(i32 %69, !2283, !DIExpression(), !2288)
  %70 = tail call i32 @Port_StoryGenkiCast(i32 noundef %69) #8, !dbg !2368
    #dbg_value(i32 %70, !2284, !DIExpression(), !2288)
  %71 = icmp slt i32 %70, 0, !dbg !2369
  br i1 %71, label %98, label %72, !dbg !2371

72:                                               ; preds = %68
  %73 = tail call ptr @BtlChar_Get(i32 noundef %69) #8, !dbg !2372
  %74 = addrspacecast ptr %73 to ptr addrspace(271), !dbg !2373
    #dbg_value(ptr addrspace(271) %74, !2285, !DIExpression(), !2288)
  %75 = icmp eq ptr addrspace(271) %74, null, !dbg !2374
  br i1 %75, label %98, label %76, !dbg !2375

76:                                               ; preds = %72
  %77 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 4912, !dbg !2376
  %78 = load i32, ptr addrspace(271) %77, align 4, !dbg !2377
  %79 = icmp eq i32 %78, 0, !dbg !2378
  br i1 %79, label %98, label %80, !dbg !2379

80:                                               ; preds = %76
  %81 = getelementptr inbounds nuw i8, ptr addrspace(271) %74, i32 4920, !dbg !2380
  %82 = load i32, ptr addrspace(271) %81, align 4, !dbg !2380
  %83 = tail call ptr @BtlObj_Get(i32 noundef %82) #8, !dbg !2381
  %84 = addrspacecast ptr %83 to ptr addrspace(271), !dbg !2382
    #dbg_value(ptr addrspace(271) %84, !2286, !DIExpression(), !2288)
  %85 = tail call i32 @Port_FighterObjId(i32 noundef %70) #8, !dbg !2383
  %86 = tail call ptr @BtlObj_Get(i32 noundef %85) #8, !dbg !2384
  %87 = addrspacecast ptr %86 to ptr addrspace(271), !dbg !2385
    #dbg_value(ptr addrspace(271) %87, !2287, !DIExpression(), !2288)
  %88 = icmp eq ptr addrspace(271) %84, null, !dbg !2386
  %89 = icmp eq ptr addrspace(271) %87, null
  %90 = select i1 %88, i1 true, i1 %89, !dbg !2388
  %91 = icmp eq ptr addrspace(271) %84, %87
  %92 = select i1 %90, i1 true, i1 %91, !dbg !2388
  br i1 %92, label %98, label %93, !dbg !2388

93:                                               ; preds = %80
  %94 = icmp eq ptr %0, %86, !dbg !2389
  br i1 %94, label %98, label %95, !dbg !2391

95:                                               ; preds = %93
  %96 = icmp eq ptr %0, %83, !dbg !2392
  br i1 %96, label %97, label %98, !dbg !2394

97:                                               ; preds = %95
  tail call void @Port_StoryCopyGenkiPose(ptr noundef %83, ptr noundef %86) #8, !dbg !2395
  br label %98, !dbg !2397

98:                                               ; preds = %95, %93, %80, %68, %72, %76, %65, %59, %37, %97, %64, %40
  %99 = phi ptr [ null, %93 ], [ %22, %40 ], [ %0, %64 ], [ null, %37 ], [ null, %59 ], [ %0, %65 ], [ %0, %68 ], [ %0, %80 ], [ %86, %97 ], [ %0, %76 ], [ %0, %72 ], [ %0, %95 ], !dbg !2288
  ret ptr %99, !dbg !2398
}

; Function Attrs: noimplicitfloat
declare !dbg !2399 dso_local void @Port_StoryCopyGenkiPose(ptr noundef, ptr noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2402 dso_local i32 @Port_StorySbcHasContact() local_unnamed_addr #2

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local i32 @Port_StoryVisualObjectId(i32 noundef %0, i32 noundef %1) local_unnamed_addr #0 !dbg !2403 {
    #dbg_value(i32 %0, !2407, !DIExpression(), !2411)
    #dbg_value(i32 %1, !2408, !DIExpression(), !2411)
  %3 = tail call i32 @Port_StoryChapter() #8, !dbg !2412
  %4 = icmp eq i32 %3, 2, !dbg !2414
  br i1 %4, label %5, label %26, !dbg !2415

5:                                                ; preds = %2
  %6 = tail call i32 @Port_StoryCastActor(i32 noundef 0) #8, !dbg !2416
  %7 = icmp eq i32 %0, %6, !dbg !2417
  br i1 %7, label %8, label %26, !dbg !2418

8:                                                ; preds = %5
  %9 = load i32, ptr @sStorySbcRetained, align 4, !dbg !2419
  %10 = icmp sgt i32 %9, -1, !dbg !2420
  br i1 %10, label %14, label %11, !dbg !2421

11:                                               ; preds = %8
  %12 = tail call i32 @Port_StorySbcMovieOwner() #8, !dbg !2422
    #dbg_value(i32 %12, !2409, !DIExpression(), !2411)
  %13 = icmp slt i32 %12, 0, !dbg !2423
  br i1 %13, label %26, label %14, !dbg !2425

14:                                               ; preds = %8, %11
  %15 = phi i32 [ %12, %11 ], [ %9, %8 ]
  %16 = tail call ptr @BtlChar_Get(i32 noundef %15) #8, !dbg !2426
  %17 = addrspacecast ptr %16 to ptr addrspace(271), !dbg !2427
    #dbg_value(ptr addrspace(271) %17, !2410, !DIExpression(), !2411)
  %18 = icmp eq ptr addrspace(271) %17, null, !dbg !2428
  br i1 %18, label %26, label %19, !dbg !2429

19:                                               ; preds = %14
  %20 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4912, !dbg !2430
  %21 = load i32, ptr addrspace(271) %20, align 4, !dbg !2431
  %22 = icmp eq i32 %21, 0, !dbg !2432
  br i1 %22, label %26, label %23, !dbg !2433

23:                                               ; preds = %19
  %24 = getelementptr inbounds nuw i8, ptr addrspace(271) %17, i32 4920, !dbg !2434
  %25 = load i32, ptr addrspace(271) %24, align 4, !dbg !2435
  br label %26, !dbg !2436

26:                                               ; preds = %11, %14, %19, %2, %5, %23
  %27 = phi i32 [ %25, %23 ], [ %1, %2 ], [ %1, %5 ], [ %1, %19 ], [ %1, %14 ], [ %1, %11 ], !dbg !2411
  ret i32 %27, !dbg !2437
}

; Function Attrs: noimplicitfloat nounwind uwtable
define dso_local range(i32 0, 2) i32 @Port_StorySbcHelperVisible() local_unnamed_addr #0 !dbg !2438 {
  %1 = tail call i32 @Port_StorySbcMovieOwner() #8, !dbg !2443
    #dbg_value(i32 %1, !2440, !DIExpression(), !2444)
  %2 = icmp slt i32 %1, 0, !dbg !2445
  br i1 %2, label %31, label %3, !dbg !2447

3:                                                ; preds = %0
  %4 = tail call ptr @BtlChar_Get(i32 noundef %1) #8, !dbg !2448
  %5 = addrspacecast ptr %4 to ptr addrspace(271), !dbg !2449
    #dbg_value(ptr addrspace(271) %5, !2441, !DIExpression(), !2444)
  %6 = icmp eq ptr addrspace(271) %5, null, !dbg !2450
  br i1 %6, label %31, label %7, !dbg !2451

7:                                                ; preds = %3
  %8 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4912, !dbg !2452
  %9 = load i32, ptr addrspace(271) %8, align 4, !dbg !2453
  %10 = icmp eq i32 %9, 0, !dbg !2454
  br i1 %10, label %31, label %11, !dbg !2455

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw i8, ptr addrspace(271) %5, i32 4920, !dbg !2456
  %13 = load i32, ptr addrspace(271) %12, align 4, !dbg !2456
  %14 = tail call ptr @BtlObj_Get(i32 noundef %13) #8, !dbg !2457
  %15 = addrspacecast ptr %14 to ptr addrspace(271), !dbg !2458
    #dbg_value(ptr addrspace(271) %15, !2442, !DIExpression(), !2444)
  %16 = icmp eq ptr addrspace(271) %15, null, !dbg !2459
  br i1 %16, label %31, label %17, !dbg !2460

17:                                               ; preds = %11
  %18 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 2624, !dbg !2461
  %19 = load i32, ptr addrspace(271) %18, align 4, !dbg !2461
  %20 = and i32 %19, 2, !dbg !2462
  %21 = icmp eq i32 %20, 0, !dbg !2463
  br i1 %21, label %31, label %22, !dbg !2464

22:                                               ; preds = %17
  %23 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 2880, !dbg !2465
  %24 = load ptr addrspace(271), ptr addrspace(271) %23, align 4, !dbg !2466
  %25 = icmp eq ptr addrspace(271) %24, null, !dbg !2467
  br i1 %25, label %31, label %26, !dbg !2468

26:                                               ; preds = %22
  %27 = getelementptr inbounds nuw i8, ptr addrspace(271) %15, i32 3192, !dbg !2469
  %28 = load float, ptr addrspace(271) %27, align 4, !dbg !2469
  %29 = fcmp oge float %28, 1.000000e+00, !dbg !2470
  %30 = zext i1 %29 to i32, !dbg !2471
  br label %31

31:                                               ; preds = %11, %17, %22, %26, %0, %3, %7
  %32 = phi i32 [ 0, %0 ], [ 0, %7 ], [ 0, %3 ], [ 0, %22 ], [ 0, %17 ], [ 0, %11 ], [ %30, %26 ], !dbg !2444
  ret i32 %32, !dbg !2472
}

; Function Attrs: noimplicitfloat
declare !dbg !2473 dso_local void @BtlChar_Vibrate(ptr noundef, float noundef, float noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2474 dso_local void @BtlChange_RequestObject(i32 noundef, i32 noundef, i32 noundef, i32 noundef, i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2477 dso_local i32 @BtlChange_IsLoadedFor(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2478 dso_local void @BtlChange_SetReady(i32 noundef) local_unnamed_addr #2

; Function Attrs: noimplicitfloat
declare !dbg !2479 dso_local void @BtlChange_SetDone(i32 noundef) local_unnamed_addr #2

attributes #0 = { noimplicitfloat nounwind uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { noimplicitfloat "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #3 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: read) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #4 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(argmem: readwrite) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #5 = { mustprogress nofree noimplicitfloat norecurse nosync nounwind willreturn memory(read, argmem: none, inaccessiblemem: none, target_mem0: none, target_mem1: none) uwtable "min-legal-vector-width"="0" "no-builtins" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,-aes,-amx-avx512,-avx,-avx10.1,-avx10.2,-avx2,-avx512bf16,-avx512bitalg,-avx512bw,-avx512cd,-avx512dq,-avx512f,-avx512fp16,-avx512ifma,-avx512vbmi,-avx512vbmi2,-avx512vl,-avx512vnni,-avx512vp2intersect,-avx512vpopcntdq,-avxifma,-avxneconvert,-avxvnni,-avxvnniint16,-avxvnniint8,-f16c,-fma,-fma4,-gfni,-kl,-mmx,-pclmul,-sha,-sha512,-sm3,-sm4,-sse,-sse2,-sse3,-sse4.1,-sse4.2,-sse4a,-ssse3,-vaes,-vpclmulqdq,-widekl,-x87,-xop" "tune-cpu"="generic" }
attributes #6 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #7 = { nounwind }
attributes #8 = { nobuiltin noimplicitfloat nounwind "no-builtins" }
attributes #9 = { nobuiltin noimplicitfloat "no-builtins" }

!llvm.dbg.cu = !{!6}
!llvm.module.flags = !{!95, !96, !97, !98, !99, !100, !101}
!llvm.ident = !{!102}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "storyWas", scope: !2, file: !3, line: 556, type: !11, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "BtlFx_UpdateStageFx", scope: !3, file: !3, line: 535, type: !4, scopeLine: 535, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !87, keyInstructions: true)
!3 = !DIFile(filename: "src/battle/btl_char_fx_c.c", directory: "/src")
!4 = !DISubroutineType(types: !5)
!5 = !{null}
!6 = distinct !DICompileUnit(language: DW_LANG_C89, file: !7, producer: "Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !8, globals: !76, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "/src/src/battle/btl_char_fx_c.c", directory: "/src")
!8 = !{!9, !12, !73}
!9 = !DIDerivedType(tag: DW_TAG_typedef, name: "s32", file: !10, line: 17, baseType: !11)
!10 = !DIFile(filename: "port/include/port_compat.h", directory: "/src")
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 32)
!13 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxChr", file: !14, line: 126, baseType: !15)
!14 = !DIFile(filename: "include/battle/btl_char_fx.h", directory: "/src")
!15 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxChr", file: !14, line: 102, size: 39808, elements: !16)
!16 = !{!17, !18, !19, !20, !21, !27, !28, !32, !35, !39, !48, !52, !53, !57, !64, !65, !66, !67, !68, !69, !70, !71, !72}
!17 = !DIDerivedType(tag: DW_TAG_member, name: "player", scope: !15, file: !14, line: 103, baseType: !9, size: 32)
!18 = !DIDerivedType(tag: DW_TAG_member, name: "pad", scope: !15, file: !14, line: 104, baseType: !9, size: 32, offset: 32)
!19 = !DIDerivedType(tag: DW_TAG_member, name: "side", scope: !15, file: !14, line: 105, baseType: !9, size: 32, offset: 64)
!20 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !15, file: !14, line: 106, baseType: !9, size: 32, offset: 96)
!21 = !DIDerivedType(tag: DW_TAG_member, name: "unk10", scope: !15, file: !14, line: 107, baseType: !22, size: 9248, offset: 128)
!22 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 9248, elements: !25)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "u8", file: !10, line: 14, baseType: !24)
!24 = !DIBasicType(name: "unsigned char", size: 8, encoding: DW_ATE_unsigned_char)
!25 = !{!26}
!26 = !DISubrange(count: 1156)
!27 = !DIDerivedType(tag: DW_TAG_member, name: "camTrace", scope: !15, file: !14, line: 108, baseType: !9, size: 32, offset: 9376)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "unk498", scope: !15, file: !14, line: 109, baseType: !29, size: 64, offset: 9408)
!29 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 64, elements: !30)
!30 = !{!31}
!31 = !DISubrange(count: 8)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "camYaw", scope: !15, file: !14, line: 110, baseType: !33, size: 32, offset: 9472)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "f32", file: !10, line: 21, baseType: !34)
!34 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!35 = !DIDerivedType(tag: DW_TAG_member, name: "unk4A4", scope: !15, file: !14, line: 111, baseType: !36, size: 18784, offset: 9504)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 18784, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 2348)
!39 = !DIDerivedType(tag: DW_TAG_member, name: "hitPos", scope: !15, file: !14, line: 112, baseType: !40, size: 128, offset: 28288)
!40 = !DIDerivedType(tag: DW_TAG_typedef, name: "Vec4", file: !41, line: 13, baseType: !42)
!41 = !DIFile(filename: "include/sys/math3d.h", directory: "/src")
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Vec4", file: !41, line: 8, size: 128, elements: !43)
!43 = !{!44, !45, !46, !47}
!44 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !42, file: !41, line: 9, baseType: !34, size: 32)
!45 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !42, file: !41, line: 10, baseType: !34, size: 32, offset: 32)
!46 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !42, file: !41, line: 11, baseType: !34, size: 32, offset: 64)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "w", scope: !42, file: !41, line: 12, baseType: !34, size: 32, offset: 96)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "unkDE0", scope: !15, file: !14, line: 113, baseType: !49, size: 128, offset: 28416)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 128, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 16)
!52 = !DIDerivedType(tag: DW_TAG_member, name: "hitKind", scope: !15, file: !14, line: 114, baseType: !9, size: 32, offset: 28544)
!53 = !DIDerivedType(tag: DW_TAG_member, name: "unkDF4", scope: !15, file: !14, line: 115, baseType: !54, size: 10720, offset: 28576)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 10720, elements: !55)
!55 = !{!56}
!56 = !DISubrange(count: 1340)
!57 = !DIDerivedType(tag: DW_TAG_member, name: "partner", scope: !15, file: !14, line: 116, baseType: !58, size: 96, offset: 39296)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxPartner", file: !14, line: 99, baseType: !59)
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxPartner", file: !14, line: 95, size: 96, elements: !60)
!60 = !{!61, !62, !63}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "active", scope: !59, file: !14, line: 96, baseType: !9, size: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "res", scope: !59, file: !14, line: 97, baseType: !9, size: 32, offset: 32)
!63 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !59, file: !14, line: 98, baseType: !9, size: 32, offset: 64)
!64 = !DIDerivedType(tag: DW_TAG_member, name: "unk133C", scope: !15, file: !14, line: 117, baseType: !9, size: 32, offset: 39392)
!65 = !DIDerivedType(tag: DW_TAG_member, name: "filter", scope: !15, file: !14, line: 118, baseType: !33, size: 32, offset: 39424)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "unk1344", scope: !15, file: !14, line: 119, baseType: !9, size: 32, offset: 39456)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "charaFxOn", scope: !15, file: !14, line: 120, baseType: !9, size: 32, offset: 39488)
!68 = !DIDerivedType(tag: DW_TAG_member, name: "trigger1E", scope: !15, file: !14, line: 121, baseType: !9, size: 32, offset: 39520)
!69 = !DIDerivedType(tag: DW_TAG_member, name: "trigger1F", scope: !15, file: !14, line: 122, baseType: !9, size: 32, offset: 39552)
!70 = !DIDerivedType(tag: DW_TAG_member, name: "unk1354", scope: !15, file: !14, line: 123, baseType: !9, size: 32, offset: 39584)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "unk1358", scope: !15, file: !14, line: 124, baseType: !29, size: 64, offset: 39616)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "unk1360", scope: !15, file: !14, line: 125, baseType: !40, size: 128, offset: 39680)
!73 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !74, size: 32)
!74 = !DIDerivedType(tag: DW_TAG_typedef, name: "u64", file: !10, line: 20, baseType: !75)
!75 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!76 = !{!0, !77, !79, !81, !83, !85}
!77 = !DIGlobalVariableExpression(var: !78, expr: !DIExpression())
!78 = distinct !DIGlobalVariable(name: "storyOn", scope: !2, file: !3, line: 556, type: !11, isLocal: true, isDefinition: true)
!79 = !DIGlobalVariableExpression(var: !80, expr: !DIExpression())
!80 = distinct !DIGlobalVariable(name: "sStorySbcReleasing", scope: !6, file: !3, line: 705, type: !11, isLocal: true, isDefinition: true)
!81 = !DIGlobalVariableExpression(var: !82, expr: !DIExpression())
!82 = distinct !DIGlobalVariable(name: "sThirdState", scope: !6, file: !3, line: 747, type: !9, isLocal: true, isDefinition: true)
!83 = !DIGlobalVariableExpression(var: !84, expr: !DIExpression())
!84 = distinct !DIGlobalVariable(name: "sStorySbcRetained", scope: !6, file: !3, line: 705, type: !11, isLocal: true, isDefinition: true)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(name: "sThirdWait", scope: !6, file: !3, line: 747, type: !9, isLocal: true, isDefinition: true)
!87 = !{!88, !89, !90, !91, !92}
!88 = !DILocalVariable(name: "i", scope: !2, file: !3, line: 536, type: !9)
!89 = !DILocalVariable(name: "prev", scope: !2, file: !3, line: 537, type: !9)
!90 = !DILocalVariable(name: "now", scope: !2, file: !3, line: 538, type: !9)
!91 = !DILocalVariable(name: "chr", scope: !2, file: !3, line: 539, type: !12)
!92 = !DILocalVariable(name: "active", scope: !93, file: !3, line: 556, type: !11)
!93 = distinct !DILexicalBlock(scope: !2, file: !3, line: 556, column: 5)
!94 = !DIGlobalVariableExpression(var: !80, expr: !DIExpression(DW_OP_deref_size, 1, DW_OP_constu, 1, DW_OP_mul, DW_OP_constu, 0, DW_OP_plus, DW_OP_stack_value))
!95 = !{i32 7, !"Dwarf Version", i32 4}
!96 = !{i32 2, !"Debug Info Version", i32 3}
!97 = !{i32 1, !"wchar_size", i32 2}
!98 = !{i32 8, !"PIC Level", i32 2}
!99 = !{i32 7, !"uwtable", i32 2}
!100 = !{i32 1, !"MaxTLSAlign", i32 65536}
!101 = !{i32 7, !"debug-info-assignment-tracking", i1 true}
!102 = !{!"Ubuntu clang version 22.1.8 (++20260613092327+e80beda6e255-1~exp1~20260613092437.81)"}
!103 = distinct !DISubprogram(name: "BtlFx_HandleImpactEvents", scope: !3, file: !3, line: 93, type: !104, scopeLine: 93, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !107, keyInstructions: true)
!104 = !DISubroutineType(types: !105)
!105 = !{null, !106}
!106 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!107 = !{!108, !109, !119, !120, !121, !122, !123, !124, !125, !126, !127, !199, !200, !201, !210, !211}
!108 = !DILocalVariable(name: "chr", arg: 1, scope: !103, file: !3, line: 93, type: !106)
!109 = !DILocalVariable(name: "arg", scope: !103, file: !3, line: 94, type: !110)
!110 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxPosArg", file: !14, line: 136, baseType: !111)
!111 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxPosArg", file: !14, line: 129, size: 384, elements: !112)
!112 = !{!113, !114, !115, !116, !117, !118}
!113 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !111, file: !14, line: 130, baseType: !40, size: 128)
!114 = !DIDerivedType(tag: DW_TAG_member, name: "pos2", scope: !111, file: !14, line: 131, baseType: !40, size: 128, offset: 128)
!115 = !DIDerivedType(tag: DW_TAG_member, name: "kind", scope: !111, file: !14, line: 132, baseType: !9, size: 32, offset: 256)
!116 = !DIDerivedType(tag: DW_TAG_member, name: "objId", scope: !111, file: !14, line: 133, baseType: !9, size: 32, offset: 288)
!117 = !DIDerivedType(tag: DW_TAG_member, name: "unk28", scope: !111, file: !14, line: 134, baseType: !9, size: 32, offset: 320)
!118 = !DIDerivedType(tag: DW_TAG_member, name: "unk2C", scope: !111, file: !14, line: 135, baseType: !9, size: 32, offset: 352)
!119 = !DILocalVariable(name: "time", scope: !103, file: !3, line: 95, type: !33)
!120 = !DILocalVariable(name: "work", scope: !103, file: !3, line: 96, type: !9)
!121 = !DILocalVariable(name: "on", scope: !103, file: !3, line: 97, type: !9)
!122 = !DILocalVariable(name: "kind", scope: !103, file: !3, line: 98, type: !9)
!123 = !DILocalVariable(name: "altKind", scope: !103, file: !3, line: 99, type: !9)
!124 = !DILocalVariable(name: "mask", scope: !103, file: !3, line: 100, type: !9)
!125 = !DILocalVariable(name: "sound", scope: !103, file: !3, line: 101, type: !9)
!126 = !DILocalVariable(name: "strength", scope: !103, file: !3, line: 102, type: !33)
!127 = !DILocalVariable(name: "obj", scope: !103, file: !3, line: 103, type: !128)
!128 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !129, size: 32)
!129 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxObj", file: !14, line: 92, baseType: !130)
!130 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxObj", file: !14, line: 74, size: 25632, elements: !131)
!131 = !{!132, !136, !137, !138, !142, !151, !155, !156, !157, !158, !162, !166, !167, !171, !172, !176}
!132 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !130, file: !14, line: 75, baseType: !133, size: 96)
!133 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 96, elements: !134)
!134 = !{!135}
!135 = !DISubrange(count: 12)
!136 = !DIDerivedType(tag: DW_TAG_member, name: "chara", scope: !130, file: !14, line: 76, baseType: !9, size: 32, offset: 96)
!137 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !130, file: !14, line: 77, baseType: !9, size: 32, offset: 128)
!138 = !DIDerivedType(tag: DW_TAG_member, name: "unk14", scope: !130, file: !14, line: 78, baseType: !139, size: 18496, offset: 160)
!139 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 18496, elements: !140)
!140 = !{!141}
!141 = !DISubrange(count: 2312)
!142 = !DIDerivedType(tag: DW_TAG_member, name: "action", scope: !130, file: !14, line: 79, baseType: !143, size: 32, offset: 18656)
!143 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !144, size: 32)
!144 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxObjAction", file: !14, line: 43, baseType: !145)
!145 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxObjAction", file: !14, line: 40, size: 160, elements: !146)
!146 = !{!147, !148}
!147 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !145, file: !14, line: 41, baseType: !49, size: 128)
!148 = !DIDerivedType(tag: DW_TAG_member, name: "attr", scope: !145, file: !14, line: 42, baseType: !149, size: 32, offset: 128)
!149 = !DIDerivedType(tag: DW_TAG_typedef, name: "u32", file: !10, line: 18, baseType: !150)
!150 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!151 = !DIDerivedType(tag: DW_TAG_member, name: "unk920", scope: !130, file: !14, line: 80, baseType: !152, size: 384, offset: 18688)
!152 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 384, elements: !153)
!153 = !{!154}
!154 = !DISubrange(count: 48)
!155 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !130, file: !14, line: 81, baseType: !40, size: 128, offset: 19072)
!156 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !130, file: !14, line: 82, baseType: !40, size: 128, offset: 19200)
!157 = !DIDerivedType(tag: DW_TAG_member, name: "unk970", scope: !130, file: !14, line: 83, baseType: !152, size: 384, offset: 19328)
!158 = !DIDerivedType(tag: DW_TAG_member, name: "mtx", scope: !130, file: !14, line: 84, baseType: !159, size: 512, offset: 19712)
!159 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 512, elements: !160)
!160 = !{!161}
!161 = !DISubrange(count: 64)
!162 = !DIDerivedType(tag: DW_TAG_member, name: "unk9E0", scope: !130, file: !14, line: 85, baseType: !163, size: 544, offset: 20224)
!163 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 544, elements: !164)
!164 = !{!165}
!165 = !DISubrange(count: 68)
!166 = !DIDerivedType(tag: DW_TAG_member, name: "unkA24", scope: !130, file: !14, line: 86, baseType: !9, size: 32, offset: 20768)
!167 = !DIDerivedType(tag: DW_TAG_member, name: "unkA28", scope: !130, file: !14, line: 87, baseType: !168, size: 192, offset: 20800)
!168 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 192, elements: !169)
!169 = !{!170}
!170 = !DISubrange(count: 24)
!171 = !DIDerivedType(tag: DW_TAG_member, name: "flags", scope: !130, file: !14, line: 88, baseType: !149, size: 32, offset: 20992)
!172 = !DIDerivedType(tag: DW_TAG_member, name: "unkA44", scope: !130, file: !14, line: 90, baseType: !173, size: 2016, offset: 21024)
!173 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 2016, elements: !174)
!174 = !{!175}
!175 = !DISubrange(count: 252)
!176 = !DIDerivedType(tag: DW_TAG_member, name: "anim", scope: !130, file: !14, line: 91, baseType: !177, size: 2592, offset: 23040)
!177 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxObjAnim", file: !14, line: 61, baseType: !178)
!178 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxObjAnim", file: !14, line: 52, size: 2592, elements: !179)
!179 = !{!180, !189, !190, !194, !195, !196, !197, !198}
!180 = !DIDerivedType(tag: DW_TAG_member, name: "head", scope: !178, file: !14, line: 53, baseType: !181, size: 32)
!181 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !182, size: 32)
!182 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxAnimHead", file: !14, line: 49, baseType: !183)
!183 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxAnimHead", file: !14, line: 46, size: 32, elements: !184)
!184 = !{!185, !188}
!185 = !DIDerivedType(tag: DW_TAG_member, name: "unk0", scope: !183, file: !14, line: 47, baseType: !186, size: 16)
!186 = !DIDerivedType(tag: DW_TAG_typedef, name: "u16", file: !10, line: 16, baseType: !187)
!187 = !DIBasicType(name: "unsigned short", size: 16, encoding: DW_ATE_unsigned)
!188 = !DIDerivedType(tag: DW_TAG_member, name: "unk2", scope: !183, file: !14, line: 48, baseType: !186, size: 16, offset: 16)
!189 = !DIDerivedType(tag: DW_TAG_member, name: "end", scope: !178, file: !14, line: 54, baseType: !33, size: 32, offset: 32)
!190 = !DIDerivedType(tag: DW_TAG_member, name: "unk8", scope: !178, file: !14, line: 55, baseType: !191, size: 2368, offset: 64)
!191 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 2368, elements: !192)
!192 = !{!193}
!193 = !DISubrange(count: 296)
!194 = !DIDerivedType(tag: DW_TAG_member, name: "unk130", scope: !178, file: !14, line: 56, baseType: !9, size: 32, offset: 2432)
!195 = !DIDerivedType(tag: DW_TAG_member, name: "unk134", scope: !178, file: !14, line: 57, baseType: !9, size: 32, offset: 2464)
!196 = !DIDerivedType(tag: DW_TAG_member, name: "frame", scope: !178, file: !14, line: 58, baseType: !33, size: 32, offset: 2496)
!197 = !DIDerivedType(tag: DW_TAG_member, name: "prevFrame", scope: !178, file: !14, line: 59, baseType: !33, size: 32, offset: 2528)
!198 = !DIDerivedType(tag: DW_TAG_member, name: "step", scope: !178, file: !14, line: 60, baseType: !33, size: 32, offset: 2560)
!199 = !DILocalVariable(name: "other", scope: !103, file: !3, line: 104, type: !12)
!200 = !DILocalVariable(name: "ok", scope: !103, file: !3, line: 105, type: !9)
!201 = !DILocalVariable(name: "__r2l1", scope: !202, file: !3, line: 140, type: !209)
!202 = distinct !DILexicalBlock(scope: !203, file: !3, line: 140, column: 18)
!203 = distinct !DILexicalBlock(scope: !204, file: !3, line: 139, column: 52)
!204 = distinct !DILexicalBlock(scope: !205, file: !3, line: 139, column: 17)
!205 = distinct !DILexicalBlock(scope: !206, file: !3, line: 138, column: 29)
!206 = distinct !DILexicalBlock(scope: !207, file: !3, line: 138, column: 13)
!207 = distinct !DILexicalBlock(scope: !208, file: !3, line: 133, column: 13)
!208 = distinct !DILexicalBlock(scope: !103, file: !3, line: 133, column: 9)
!209 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 64)
!210 = !DILocalVariable(name: "__r2l2", scope: !202, file: !3, line: 140, type: !9)
!211 = !DILocalVariable(name: "__r2l3", scope: !202, file: !3, line: 140, type: !9)
!212 = distinct !DIAssignID()
!213 = !DILocation(line: 0, scope: !103)
!214 = !DILocation(line: 94, column: 5, scope: !103)
!215 = !DILocation(line: 103, column: 34, scope: !103, atomGroup: 9, atomRank: 3)
!216 = !DILocation(line: 103, column: 34, scope: !103, atomGroup: 9, atomRank: 2)
!217 = !DILocation(line: 107, column: 9, scope: !218)
!218 = distinct !DILexicalBlock(scope: !103, file: !3, line: 107, column: 9)
!219 = !DILocation(line: 107, column: 9, scope: !218, atomGroup: 10, atomRank: 2)
!220 = !DILocation(line: 107, column: 9, scope: !218, atomGroup: 10, atomRank: 1)
!221 = !DILocation(line: 120, column: 9, scope: !222)
!222 = distinct !DILexicalBlock(scope: !103, file: !3, line: 120, column: 9)
!223 = !DILocation(line: 120, column: 9, scope: !222, atomGroup: 21, atomRank: 2)
!224 = !DILocation(line: 120, column: 9, scope: !222, atomGroup: 21, atomRank: 1)
!225 = !DILocation(line: 109, column: 13, scope: !226)
!226 = distinct !DILexicalBlock(scope: !227, file: !3, line: 109, column: 13)
!227 = distinct !DILexicalBlock(scope: !218, file: !3, line: 107, column: 39)
!228 = !DILocation(line: 109, column: 41, scope: !226, atomGroup: 12, atomRank: 2)
!229 = !DILocation(line: 109, column: 41, scope: !226, atomGroup: 12, atomRank: 1)
!230 = !DILocation(line: 113, column: 17, scope: !227)
!231 = !DILocation(line: 113, column: 37, scope: !227, atomGroup: 15, atomRank: 2)
!232 = !DILocation(line: 120, column: 9, scope: !222, atomGroup: 72, atomRank: 2)
!233 = !DILocation(line: 120, column: 9, scope: !222, atomGroup: 72, atomRank: 1)
!234 = !DILocation(line: 122, column: 15, scope: !235)
!235 = distinct !DILexicalBlock(scope: !236, file: !3, line: 122, column: 13)
!236 = distinct !DILexicalBlock(scope: !222, file: !3, line: 120, column: 38)
!237 = !DILocation(line: 122, column: 43, scope: !235, atomGroup: 23, atomRank: 2)
!238 = !DILocation(line: 122, column: 13, scope: !235, atomGroup: 23, atomRank: 1)
!239 = !DILocation(line: 133, column: 9, scope: !208, atomGroup: 71, atomRank: 1)
!240 = !DILocation(line: 134, column: 47, scope: !241)
!241 = distinct !DILexicalBlock(scope: !207, file: !3, line: 134, column: 13)
!242 = !DILocation(line: 134, column: 14, scope: !241)
!243 = !DILocation(line: 134, column: 14, scope: !241, atomGroup: 33, atomRank: 2)
!244 = !DILocation(line: 134, column: 54, scope: !241, atomGroup: 33, atomRank: 1)
!245 = !DILocation(line: 134, column: 86, scope: !241)
!246 = !DILocation(line: 134, column: 57, scope: !241)
!247 = !DILocation(line: 134, column: 57, scope: !241, atomGroup: 34, atomRank: 2)
!248 = !DILocation(line: 134, column: 54, scope: !241, atomGroup: 34, atomRank: 1)
!249 = !DILocation(line: 138, column: 18, scope: !206)
!250 = !DILocation(line: 138, column: 24, scope: !206)
!251 = !DILocation(line: 138, column: 24, scope: !206, atomGroup: 37, atomRank: 2)
!252 = !DILocation(line: 138, column: 24, scope: !206, atomGroup: 37, atomRank: 1)
!253 = !DILocation(line: 139, column: 18, scope: !204)
!254 = !DILocation(line: 139, column: 18, scope: !204, atomGroup: 38, atomRank: 2)
!255 = !DILocation(line: 139, column: 17, scope: !204, atomGroup: 38, atomRank: 1)
!256 = !DILocation(line: 0, scope: !202)
!257 = !DILocation(line: 140, column: 97, scope: !202)
!258 = !DILocation(line: 140, column: 75, scope: !202, atomGroup: 40, atomRank: 2)
!259 = !DILocation(line: 140, column: 161, scope: !202, atomGroup: 41, atomRank: 2)
!260 = !DILocation(line: 140, column: 169, scope: !202)
!261 = !DILocation(line: 141, column: 25, scope: !203)
!262 = !DILocation(line: 141, column: 27, scope: !203, atomGroup: 42, atomRank: 1)
!263 = distinct !DIAssignID()
!264 = !DILocation(line: 142, column: 40, scope: !203)
!265 = !DILocation(line: 142, column: 65, scope: !203)
!266 = !DILocation(line: 142, column: 30, scope: !203, atomGroup: 43, atomRank: 2)
!267 = !DILocation(line: 142, column: 21, scope: !203)
!268 = !DILocation(line: 142, column: 28, scope: !203, atomGroup: 43, atomRank: 1)
!269 = distinct !DIAssignID()
!270 = !DILocation(line: 143, column: 26, scope: !203)
!271 = !DILocation(line: 143, column: 28, scope: !203, atomGroup: 44, atomRank: 1)
!272 = distinct !DIAssignID()
!273 = !DILocation(line: 144, column: 40, scope: !203)
!274 = !DILocation(line: 144, column: 65, scope: !203)
!275 = !DILocation(line: 144, column: 30, scope: !203, atomGroup: 45, atomRank: 2)
!276 = !DILocation(line: 144, column: 26, scope: !203)
!277 = !DILocation(line: 144, column: 28, scope: !203, atomGroup: 45, atomRank: 1)
!278 = distinct !DIAssignID()
!279 = !DILocation(line: 145, column: 21, scope: !203)
!280 = !DILocation(line: 145, column: 26, scope: !203, atomGroup: 46, atomRank: 1)
!281 = distinct !DIAssignID()
!282 = !DILocation(line: 146, column: 34, scope: !203, atomGroup: 47, atomRank: 2)
!283 = !DILocation(line: 146, column: 21, scope: !203)
!284 = !DILocation(line: 146, column: 27, scope: !203, atomGroup: 47, atomRank: 1)
!285 = distinct !DIAssignID()
!286 = !DILocation(line: 147, column: 26, scope: !203)
!287 = !DILocation(line: 147, column: 28, scope: !203, atomGroup: 48, atomRank: 1)
!288 = distinct !DIAssignID()
!289 = !DILocation(line: 148, column: 21, scope: !203)
!290 = !DILocation(line: 148, column: 27, scope: !203, atomGroup: 49, atomRank: 1)
!291 = distinct !DIAssignID()
!292 = !DILocation(line: 149, column: 17, scope: !203)
!293 = !DILocation(line: 150, column: 13, scope: !203)
!294 = !DILocation(line: 151, column: 13, scope: !205)
!295 = !DILocation(line: 152, column: 9, scope: !205)
!296 = !DILocation(line: 153, column: 9, scope: !207)
!297 = !DILocation(line: 154, column: 30, scope: !298)
!298 = distinct !DILexicalBlock(scope: !207, file: !3, line: 154, column: 13)
!299 = !DILocation(line: 154, column: 13, scope: !298)
!300 = !DILocation(line: 154, column: 50, scope: !298)
!301 = !DILocation(line: 154, column: 50, scope: !298, atomGroup: 50, atomRank: 2)
!302 = !DILocation(line: 154, column: 50, scope: !298, atomGroup: 50, atomRank: 1)
!303 = !DILocation(line: 155, column: 20, scope: !304, atomGroup: 51, atomRank: 2)
!304 = distinct !DILexicalBlock(scope: !298, file: !3, line: 154, column: 58)
!305 = !DILocation(line: 156, column: 50, scope: !304)
!306 = !DILocation(line: 156, column: 33, scope: !304)
!307 = !DILocation(line: 156, column: 21, scope: !304, atomGroup: 52, atomRank: 3)
!308 = !DILocation(line: 157, column: 9, scope: !304)
!309 = !DILocation(line: 159, column: 37, scope: !310)
!310 = distinct !DILexicalBlock(scope: !298, file: !3, line: 157, column: 16)
!311 = !DILocation(line: 159, column: 25, scope: !310, atomGroup: 54, atomRank: 3)
!312 = !DILocation(line: 159, column: 20, scope: !310, atomGroup: 54, atomRank: 2)
!313 = !DILocation(line: 162, column: 30, scope: !314)
!314 = distinct !DILexicalBlock(scope: !207, file: !3, line: 162, column: 13)
!315 = !DILocation(line: 161, column: 15, scope: !207)
!316 = !DILocation(line: 161, column: 14, scope: !207)
!317 = !DILocation(line: 162, column: 13, scope: !314)
!318 = !DILocation(line: 162, column: 13, scope: !314, atomGroup: 56, atomRank: 2)
!319 = !DILocation(line: 162, column: 13, scope: !314, atomGroup: 56, atomRank: 1)
!320 = !DILocation(line: 165, column: 13, scope: !321, atomGroup: 58, atomRank: 1)
!321 = distinct !DILexicalBlock(scope: !207, file: !3, line: 165, column: 13)
!322 = !DILocation(line: 166, column: 13, scope: !323)
!323 = distinct !DILexicalBlock(scope: !321, file: !3, line: 165, column: 17)
!324 = !DILocation(line: 167, column: 9, scope: !323)
!325 = !DILocation(line: 169, column: 1, scope: !103)
!326 = !DILocation(line: 169, column: 1, scope: !103, atomGroup: 59, atomRank: 1)
!327 = !DISubprogram(name: "BtlChar_GetObj", scope: !3, file: !3, line: 16, type: !328, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!328 = !DISubroutineType(types: !329)
!329 = !{!330, !106}
!330 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !129, size: 64)
!331 = !DISubprogram(name: "BtlAnim_TestAttr", scope: !3, file: !3, line: 30, type: !332, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!332 = !DISubroutineType(types: !333)
!333 = !{!9, !106, !74}
!334 = !DISubprogram(name: "BtlAct_GetCurrentClass", scope: !3, file: !3, line: 37, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!335 = !DISubroutineType(types: !336)
!336 = !{!9, !106}
!337 = !DISubprogram(name: "BtlChar_FrameMod", scope: !3, file: !3, line: 54, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!338 = !DISubroutineType(types: !339)
!339 = !{!9, !9}
!340 = !DISubprogram(name: "BtlCharApi_IsInRushSequence", scope: !3, file: !3, line: 39, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!341 = !DISubprogram(name: "BtlCharApi_HasWeaponOut", scope: !3, file: !3, line: 41, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!342 = !DISubprogram(name: "BtlObjAnim_MaskToNode", scope: !3, file: !3, line: 49, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!343 = !DISubprogram(name: "BtlObjAnim_GetEventArg", scope: !3, file: !3, line: 48, type: !344, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!344 = !DISubroutineType(types: !345)
!345 = !{!9, !330, !74}
!346 = !DISubprogram(name: "BtlCharApi_GetNodePos", scope: !3, file: !3, line: 21, type: !347, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!347 = !DISubroutineType(types: !348)
!348 = !{null, !9, !9, !209}
!349 = !DISubprogram(name: "Mathf_Sin", scope: !3, file: !3, line: 13, type: !350, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!350 = !DISubroutineType(types: !351)
!351 = !{!33, !33}
!352 = !DISubprogram(name: "BtlChar_GetPos", scope: !3, file: !3, line: 17, type: !353, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!353 = !DISubroutineType(types: !354)
!354 = !{!355, !106}
!355 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !356, size: 64)
!356 = !DIDerivedType(tag: DW_TAG_typedef, name: "FxPose", file: !14, line: 28, baseType: !357)
!357 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "FxPose", file: !14, line: 14, size: 1696, elements: !358)
!358 = !{!359, !360, !361, !365, !366, !367, !368, !369, !370, !371, !375, !376, !377}
!359 = !DIDerivedType(tag: DW_TAG_member, name: "pos", scope: !357, file: !14, line: 15, baseType: !40, size: 128)
!360 = !DIDerivedType(tag: DW_TAG_member, name: "rot", scope: !357, file: !14, line: 16, baseType: !40, size: 128, offset: 128)
!361 = !DIDerivedType(tag: DW_TAG_member, name: "unk20", scope: !357, file: !14, line: 17, baseType: !362, size: 256, offset: 256)
!362 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 256, elements: !363)
!363 = !{!364}
!364 = !DISubrange(count: 32)
!365 = !DIDerivedType(tag: DW_TAG_member, name: "vel", scope: !357, file: !14, line: 18, baseType: !40, size: 128, offset: 512)
!366 = !DIDerivedType(tag: DW_TAG_member, name: "unk50", scope: !357, file: !14, line: 19, baseType: !152, size: 384, offset: 640)
!367 = !DIDerivedType(tag: DW_TAG_member, name: "unk80", scope: !357, file: !14, line: 20, baseType: !40, size: 128, offset: 1024)
!368 = !DIDerivedType(tag: DW_TAG_member, name: "unk90", scope: !357, file: !14, line: 21, baseType: !33, size: 32, offset: 1152)
!369 = !DIDerivedType(tag: DW_TAG_member, name: "yaw", scope: !357, file: !14, line: 22, baseType: !33, size: 32, offset: 1184)
!370 = !DIDerivedType(tag: DW_TAG_member, name: "unk98", scope: !357, file: !14, line: 23, baseType: !33, size: 32, offset: 1216)
!371 = !DIDerivedType(tag: DW_TAG_member, name: "unk9C", scope: !357, file: !14, line: 24, baseType: !372, size: 160, offset: 1248)
!372 = !DICompositeType(tag: DW_TAG_array_type, baseType: !23, size: 160, elements: !373)
!373 = !{!374}
!374 = !DISubrange(count: 20)
!375 = !DIDerivedType(tag: DW_TAG_member, name: "unkB0", scope: !357, file: !14, line: 25, baseType: !40, size: 128, offset: 1408)
!376 = !DIDerivedType(tag: DW_TAG_member, name: "unkC0", scope: !357, file: !14, line: 26, baseType: !40, size: 128, offset: 1536)
!377 = !DIDerivedType(tag: DW_TAG_member, name: "unkD0", scope: !357, file: !14, line: 27, baseType: !149, size: 32, offset: 1664)
!378 = !DISubprogram(name: "Mathf_Cos", scope: !3, file: !3, line: 14, type: !350, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!379 = !DISubprogram(name: "EftImpact_SpawnHit", scope: !3, file: !3, line: 25, type: !380, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!380 = !DISubroutineType(types: !381)
!381 = !{null, !382}
!382 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !110, size: 64)
!383 = !DISubprogram(name: "ChrCam_AddShake", scope: !3, file: !3, line: 61, type: !384, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!384 = !DISubroutineType(types: !385)
!385 = !{null, !106, !33, !33}
!386 = !DISubprogram(name: "BtlCharSnd_PlayCommon", scope: !3, file: !3, line: 22, type: !387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!387 = !DISubroutineType(types: !388)
!388 = !{null, !106, !9}
!389 = !DISubprogram(name: "BtlAnim_GetFlags", scope: !3, file: !3, line: 33, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!390 = !DISubprogram(name: "BtlAnim_GetId", scope: !3, file: !3, line: 32, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!391 = !DISubprogram(name: "BtlChar_Get", scope: !3, file: !3, line: 58, type: !392, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!392 = !DISubroutineType(types: !393)
!393 = !{!106, !9}
!394 = !DISubprogram(name: "BtlOpp_GetPlayer", scope: !3, file: !3, line: 34, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!395 = !DISubprogram(name: "BtlChar_TestFlag", scope: !3, file: !3, line: 18, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!396 = !DISubroutineType(types: !397)
!397 = !{!9, !106, !9}
!398 = !DISubprogram(name: "BtlChar_IsFrozen", scope: !3, file: !3, line: 59, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!399 = !DISubprogram(name: "BtlChar_PlayVoice", scope: !3, file: !3, line: 60, type: !387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!400 = distinct !DISubprogram(name: "BtlFx_HandleEvent1", scope: !3, file: !3, line: 172, type: !104, scopeLine: 172, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !401, keyInstructions: true)
!401 = !{!402, !403}
!402 = !DILocalVariable(name: "chr", arg: 1, scope: !400, file: !3, line: 172, type: !106)
!403 = !DILocalVariable(name: "obj", scope: !400, file: !3, line: 173, type: !128)
!404 = !DILocation(line: 0, scope: !400)
!405 = !DILocation(line: 173, column: 34, scope: !400, atomGroup: 1, atomRank: 3)
!406 = !DILocation(line: 175, column: 9, scope: !407)
!407 = distinct !DILexicalBlock(scope: !400, file: !3, line: 175, column: 9)
!408 = !DILocation(line: 175, column: 9, scope: !407, atomGroup: 2, atomRank: 2)
!409 = !DILocation(line: 175, column: 9, scope: !407, atomGroup: 2, atomRank: 1)
!410 = !DILocation(line: 176, column: 13, scope: !411)
!411 = distinct !DILexicalBlock(scope: !412, file: !3, line: 176, column: 13)
!412 = distinct !DILexicalBlock(scope: !407, file: !3, line: 175, column: 35)
!413 = !DILocation(line: 176, column: 31, scope: !411, atomGroup: 3, atomRank: 2)
!414 = !DILocation(line: 176, column: 31, scope: !411, atomGroup: 3, atomRank: 1)
!415 = !DILocation(line: 177, column: 17, scope: !416)
!416 = distinct !DILexicalBlock(scope: !417, file: !3, line: 177, column: 17)
!417 = distinct !DILexicalBlock(scope: !411, file: !3, line: 176, column: 38)
!418 = !DILocation(line: 177, column: 38, scope: !416)
!419 = !DILocation(line: 177, column: 38, scope: !416, atomGroup: 4, atomRank: 2)
!420 = !DILocation(line: 177, column: 38, scope: !416, atomGroup: 4, atomRank: 1)
!421 = !DILocation(line: 178, column: 21, scope: !422)
!422 = distinct !DILexicalBlock(scope: !423, file: !3, line: 178, column: 21)
!423 = distinct !DILexicalBlock(scope: !416, file: !3, line: 177, column: 49)
!424 = !DILocation(line: 178, column: 57, scope: !422, atomGroup: 5, atomRank: 2)
!425 = !DILocation(line: 178, column: 57, scope: !422, atomGroup: 5, atomRank: 1)
!426 = !DILocation(line: 179, column: 21, scope: !427)
!427 = distinct !DILexicalBlock(scope: !422, file: !3, line: 178, column: 63)
!428 = !DILocation(line: 180, column: 17, scope: !427)
!429 = !DILocation(line: 184, column: 1, scope: !400, atomGroup: 6, atomRank: 1)
!430 = !DISubprogram(name: "BtlAtk_GetId", scope: !3, file: !3, line: 42, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!431 = !DISubprogram(name: "BtlAtk_GetFlags", scope: !3, file: !3, line: 43, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!432 = !DISubprogram(name: "BtlObjAnim_QueryEvent", scope: !3, file: !3, line: 50, type: !433, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!433 = !DISubroutineType(types: !434)
!434 = !{!9, !330, !74, !9, !9}
!435 = !DISubprogram(name: "BtlChar_SetFxBit", scope: !3, file: !3, line: 19, type: !387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!436 = distinct !DISubprogram(name: "BtlFx_HandleFlag30Events", scope: !3, file: !3, line: 187, type: !104, scopeLine: 187, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !437, keyInstructions: true)
!437 = !{!438}
!438 = !DILocalVariable(name: "chr", arg: 1, scope: !436, file: !3, line: 187, type: !106)
!439 = !DILocation(line: 0, scope: !436)
!440 = !DILocation(line: 188, column: 9, scope: !441)
!441 = distinct !DILexicalBlock(scope: !436, file: !3, line: 188, column: 9)
!442 = !DILocation(line: 188, column: 9, scope: !441, atomGroup: 1, atomRank: 2)
!443 = !DILocation(line: 188, column: 9, scope: !441, atomGroup: 1, atomRank: 1)
!444 = !DILocation(line: 189, column: 9, scope: !445)
!445 = distinct !DILexicalBlock(scope: !441, file: !3, line: 188, column: 43)
!446 = !DILocation(line: 190, column: 5, scope: !445)
!447 = !DILocation(line: 191, column: 9, scope: !448)
!448 = distinct !DILexicalBlock(scope: !436, file: !3, line: 191, column: 9)
!449 = !DILocation(line: 191, column: 9, scope: !448, atomGroup: 2, atomRank: 2)
!450 = !DILocation(line: 191, column: 9, scope: !448, atomGroup: 2, atomRank: 1)
!451 = !DILocation(line: 192, column: 9, scope: !452)
!452 = distinct !DILexicalBlock(scope: !448, file: !3, line: 191, column: 43)
!453 = !DILocation(line: 193, column: 5, scope: !452)
!454 = !DILocation(line: 194, column: 1, scope: !436, atomGroup: 3, atomRank: 1)
!455 = !DISubprogram(name: "BtlChar_SetHeldFlag", scope: !3, file: !3, line: 56, type: !387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!456 = !DISubprogram(name: "BtlChar_ClearFlag", scope: !3, file: !3, line: 57, type: !387, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!457 = distinct !DISubprogram(name: "BtlFx_PlaySwingSound", scope: !3, file: !3, line: 197, type: !104, scopeLine: 197, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !458, keyInstructions: true)
!458 = !{!459, !460}
!459 = !DILocalVariable(name: "chr", arg: 1, scope: !457, file: !3, line: 197, type: !106)
!460 = !DILocalVariable(name: "sound", scope: !457, file: !3, line: 198, type: !9)
!461 = !DILocation(line: 0, scope: !457)
!462 = !DILocation(line: 200, column: 10, scope: !463)
!463 = distinct !DILexicalBlock(scope: !457, file: !3, line: 200, column: 9)
!464 = !DILocation(line: 200, column: 10, scope: !463, atomGroup: 1, atomRank: 2)
!465 = !DILocation(line: 200, column: 9, scope: !463, atomGroup: 1, atomRank: 1)
!466 = !DILocation(line: 201, column: 13, scope: !467)
!467 = distinct !DILexicalBlock(scope: !468, file: !3, line: 201, column: 13)
!468 = distinct !DILexicalBlock(scope: !463, file: !3, line: 200, column: 39)
!469 = !DILocation(line: 201, column: 13, scope: !467, atomGroup: 2, atomRank: 2)
!470 = !DILocation(line: 201, column: 13, scope: !467, atomGroup: 2, atomRank: 1)
!471 = !DILocation(line: 202, column: 18, scope: !472)
!472 = distinct !DILexicalBlock(scope: !473, file: !3, line: 202, column: 17)
!473 = distinct !DILexicalBlock(scope: !467, file: !3, line: 201, column: 39)
!474 = !DILocation(line: 202, column: 18, scope: !472, atomGroup: 3, atomRank: 2)
!475 = !DILocation(line: 202, column: 46, scope: !472, atomGroup: 3, atomRank: 1)
!476 = !DILocation(line: 202, column: 49, scope: !472)
!477 = !DILocation(line: 202, column: 49, scope: !472, atomGroup: 4, atomRank: 2)
!478 = !DILocation(line: 202, column: 46, scope: !472, atomGroup: 4, atomRank: 1)
!479 = !DILocation(line: 203, column: 49, scope: !480)
!480 = distinct !DILexicalBlock(scope: !472, file: !3, line: 202, column: 78)
!481 = !DILocation(line: 203, column: 25, scope: !480, atomGroup: 5, atomRank: 2)
!482 = !DILocation(line: 204, column: 27, scope: !483, atomGroup: 6, atomRank: 2)
!483 = distinct !DILexicalBlock(scope: !480, file: !3, line: 204, column: 21)
!484 = !DILocation(line: 204, column: 27, scope: !483, atomGroup: 6, atomRank: 1)
!485 = !DILocation(line: 205, column: 21, scope: !486)
!486 = distinct !DILexicalBlock(scope: !483, file: !3, line: 204, column: 33)
!487 = !DILocation(line: 206, column: 17, scope: !486)
!488 = !DILocation(line: 210, column: 1, scope: !457, atomGroup: 7, atomRank: 1)
!489 = !DISubprogram(name: "BtlChar_GetHitSoundLine", scope: !3, file: !3, line: 47, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!490 = !DISubprogram(name: "BtlAtk_GetHitSoundLevel", scope: !3, file: !3, line: 44, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!491 = distinct !DISubprogram(name: "BtlFx_SpawnPartFxEvent8", scope: !3, file: !3, line: 213, type: !104, scopeLine: 213, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !492, keyInstructions: true)
!492 = !{!493, !494, !495, !496, !497, !498, !499}
!493 = !DILocalVariable(name: "chr", arg: 1, scope: !491, file: !3, line: 213, type: !106)
!494 = !DILocalVariable(name: "pos", scope: !491, file: !3, line: 214, type: !40)
!495 = !DILocalVariable(name: "obj", scope: !491, file: !3, line: 215, type: !128)
!496 = !DILocalVariable(name: "bits", scope: !491, file: !3, line: 216, type: !9)
!497 = !DILocalVariable(name: "i", scope: !491, file: !3, line: 217, type: !9)
!498 = !DILocalVariable(name: "part", scope: !491, file: !3, line: 218, type: !9)
!499 = !DILocalVariable(name: "bit", scope: !491, file: !3, line: 219, type: !9)
!500 = distinct !DIAssignID()
!501 = !DILocation(line: 0, scope: !491)
!502 = !DILocation(line: 214, column: 5, scope: !491)
!503 = !DILocation(line: 215, column: 34, scope: !491, atomGroup: 1, atomRank: 3)
!504 = !DILocation(line: 221, column: 9, scope: !505)
!505 = distinct !DILexicalBlock(scope: !491, file: !3, line: 221, column: 9)
!506 = !DILocation(line: 221, column: 9, scope: !505, atomGroup: 2, atomRank: 2)
!507 = !DILocation(line: 221, column: 9, scope: !505, atomGroup: 2, atomRank: 1)
!508 = !DILocation(line: 215, column: 34, scope: !491, atomGroup: 1, atomRank: 2)
!509 = !DILocation(line: 222, column: 16, scope: !510, atomGroup: 3, atomRank: 2)
!510 = distinct !DILexicalBlock(scope: !505, file: !3, line: 221, column: 35)
!511 = !DILocation(line: 223, column: 9, scope: !510, atomGroup: 74, atomRank: 1)
!512 = !DILocation(line: 224, column: 30, scope: !513)
!513 = distinct !DILexicalBlock(scope: !514, file: !3, line: 223, column: 36)
!514 = distinct !DILexicalBlock(scope: !510, file: !3, line: 223, column: 9)
!515 = !DILocation(line: 224, column: 24, scope: !513, atomGroup: 7, atomRank: 2)
!516 = !DILocation(line: 225, column: 21, scope: !517, atomGroup: 8, atomRank: 2)
!517 = distinct !DILexicalBlock(scope: !513, file: !3, line: 225, column: 17)
!518 = !DILocation(line: 225, column: 21, scope: !517, atomGroup: 8, atomRank: 1)
!519 = !DILocation(line: 226, column: 24, scope: !520, atomGroup: 9, atomRank: 2)
!520 = distinct !DILexicalBlock(scope: !517, file: !3, line: 225, column: 27)
!521 = !DILocation(line: 227, column: 17, scope: !520)
!522 = !DILocation(line: 228, column: 23, scope: !520, atomGroup: 10, atomRank: 1)
!523 = distinct !DIAssignID()
!524 = !DILocation(line: 229, column: 17, scope: !520)
!525 = !DILocation(line: 230, column: 50, scope: !520)
!526 = !DILocation(line: 230, column: 17, scope: !520)
!527 = !DILocation(line: 231, column: 13, scope: !520)
!528 = !DILocation(line: 223, column: 32, scope: !514, atomGroup: 11, atomRank: 2)
!529 = !DILocation(line: 223, column: 23, scope: !514, atomGroup: 5, atomRank: 1)
!530 = !DILocation(line: 223, column: 9, scope: !510, atomGroup: 6, atomRank: 1)
!531 = distinct !{!531, !532, !533}
!532 = !DILocation(line: 223, column: 9, scope: !510)
!533 = !DILocation(line: 232, column: 9, scope: !510)
!534 = !DILocation(line: 234, column: 1, scope: !491)
!535 = !DILocation(line: 234, column: 1, scope: !491, atomGroup: 13, atomRank: 1)
!536 = !DISubprogram(name: "BtlObj_GetNodeVelocity", scope: !3, file: !3, line: 51, type: !537, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!537 = !DISubroutineType(types: !538)
!538 = !{null, !330, !9, !209}
!539 = !DISubprogram(name: "Mtx_MulVec4", scope: !3, file: !3, line: 52, type: !540, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!540 = !DISubroutineType(types: !541)
!541 = !{null, !209, !542, !209}
!542 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!543 = !DISubprogram(name: "EftSpdLine_SpawnPartStreaks", scope: !3, file: !3, line: 53, type: !544, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!544 = !DISubroutineType(types: !545)
!545 = !{null, !9, !209, !9}
!546 = distinct !DISubprogram(name: "BtlFx_SpawnPartFlashes", scope: !3, file: !3, line: 237, type: !104, scopeLine: 237, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !547, keyInstructions: true)
!547 = !{!548, !549, !550, !551, !552, !553, !554, !564, !565}
!548 = !DILocalVariable(name: "chr", arg: 1, scope: !546, file: !3, line: 237, type: !106)
!549 = !DILocalVariable(name: "arg", scope: !546, file: !3, line: 238, type: !110)
!550 = !DILocalVariable(name: "obj", scope: !546, file: !3, line: 239, type: !128)
!551 = !DILocalVariable(name: "bits", scope: !546, file: !3, line: 240, type: !9)
!552 = !DILocalVariable(name: "i", scope: !546, file: !3, line: 241, type: !9)
!553 = !DILocalVariable(name: "bit", scope: !546, file: !3, line: 242, type: !9)
!554 = !DILocalVariable(name: "__r2l4", scope: !555, file: !3, line: 257, type: !209)
!555 = distinct !DILexicalBlock(scope: !556, file: !3, line: 257, column: 22)
!556 = distinct !DILexicalBlock(scope: !557, file: !3, line: 256, column: 31)
!557 = distinct !DILexicalBlock(scope: !558, file: !3, line: 256, column: 21)
!558 = distinct !DILexicalBlock(scope: !559, file: !3, line: 254, column: 40)
!559 = distinct !DILexicalBlock(scope: !560, file: !3, line: 254, column: 13)
!560 = distinct !DILexicalBlock(scope: !561, file: !3, line: 246, column: 24)
!561 = distinct !DILexicalBlock(scope: !562, file: !3, line: 246, column: 13)
!562 = distinct !DILexicalBlock(scope: !563, file: !3, line: 244, column: 43)
!563 = distinct !DILexicalBlock(scope: !546, file: !3, line: 244, column: 9)
!564 = !DILocalVariable(name: "__r2l5", scope: !555, file: !3, line: 257, type: !9)
!565 = !DILocalVariable(name: "__r2l6", scope: !555, file: !3, line: 257, type: !9)
!566 = distinct !DIAssignID()
!567 = !DILocation(line: 0, scope: !546)
!568 = !DILocation(line: 238, column: 5, scope: !546)
!569 = !DILocation(line: 239, column: 34, scope: !546, atomGroup: 1, atomRank: 3)
!570 = !DILocation(line: 244, column: 9, scope: !563)
!571 = !DILocation(line: 244, column: 9, scope: !563, atomGroup: 2, atomRank: 2)
!572 = !DILocation(line: 244, column: 9, scope: !563, atomGroup: 2, atomRank: 1)
!573 = !DILocation(line: 245, column: 16, scope: !562, atomGroup: 3, atomRank: 2)
!574 = !DILocation(line: 246, column: 18, scope: !561, atomGroup: 4, atomRank: 2)
!575 = !DILocation(line: 246, column: 18, scope: !561, atomGroup: 4, atomRank: 1)
!576 = !DILocation(line: 247, column: 36, scope: !560)
!577 = !DILocation(line: 247, column: 61, scope: !560)
!578 = !DILocation(line: 247, column: 26, scope: !560, atomGroup: 5, atomRank: 2)
!579 = !DILocation(line: 247, column: 17, scope: !560)
!580 = !DILocation(line: 247, column: 24, scope: !560, atomGroup: 5, atomRank: 1)
!581 = distinct !DIAssignID()
!582 = !DILocation(line: 248, column: 22, scope: !560)
!583 = !DILocation(line: 248, column: 24, scope: !560, atomGroup: 6, atomRank: 1)
!584 = distinct !DIAssignID()
!585 = !DILocation(line: 249, column: 36, scope: !560)
!586 = !DILocation(line: 249, column: 61, scope: !560)
!587 = !DILocation(line: 249, column: 26, scope: !560, atomGroup: 7, atomRank: 2)
!588 = !DILocation(line: 249, column: 22, scope: !560)
!589 = !DILocation(line: 249, column: 24, scope: !560, atomGroup: 7, atomRank: 1)
!590 = distinct !DIAssignID()
!591 = !DILocation(line: 250, column: 17, scope: !560)
!592 = !DILocation(line: 250, column: 22, scope: !560, atomGroup: 8, atomRank: 1)
!593 = distinct !DIAssignID()
!594 = !DILocation(line: 251, column: 30, scope: !560)
!595 = !DILocation(line: 251, column: 30, scope: !560, atomGroup: 9, atomRank: 2)
!596 = !DILocation(line: 251, column: 17, scope: !560)
!597 = !DILocation(line: 251, column: 23, scope: !560, atomGroup: 9, atomRank: 1)
!598 = distinct !DIAssignID()
!599 = !DILocation(line: 252, column: 22, scope: !560)
!600 = !DILocation(line: 252, column: 24, scope: !560, atomGroup: 10, atomRank: 1)
!601 = distinct !DIAssignID()
!602 = !DILocation(line: 253, column: 17, scope: !560)
!603 = !DILocation(line: 253, column: 23, scope: !560, atomGroup: 11, atomRank: 1)
!604 = distinct !DIAssignID()
!605 = !DILocation(line: 254, column: 13, scope: !560, atomGroup: 76, atomRank: 1)
!606 = !DILocation(line: 255, column: 34, scope: !558)
!607 = !DILocation(line: 255, column: 28, scope: !558, atomGroup: 15, atomRank: 2)
!608 = !DILocation(line: 256, column: 25, scope: !557, atomGroup: 16, atomRank: 2)
!609 = !DILocation(line: 256, column: 25, scope: !557, atomGroup: 16, atomRank: 1)
!610 = !DILocation(line: 0, scope: !555)
!611 = !DILocation(line: 257, column: 79, scope: !555, atomGroup: 18, atomRank: 2)
!612 = !DILocation(line: 257, column: 135, scope: !555, atomGroup: 19, atomRank: 2)
!613 = !DILocation(line: 257, column: 143, scope: !555)
!614 = !DILocation(line: 258, column: 31, scope: !556, atomGroup: 20, atomRank: 1)
!615 = distinct !DIAssignID()
!616 = !DILocation(line: 259, column: 21, scope: !556)
!617 = !DILocation(line: 260, column: 17, scope: !556)
!618 = !DILocation(line: 254, column: 36, scope: !559, atomGroup: 21, atomRank: 2)
!619 = !DILocation(line: 254, column: 27, scope: !559, atomGroup: 13, atomRank: 1)
!620 = !DILocation(line: 254, column: 13, scope: !560, atomGroup: 14, atomRank: 1)
!621 = distinct !{!621, !622, !623}
!622 = !DILocation(line: 254, column: 13, scope: !560)
!623 = !DILocation(line: 261, column: 13, scope: !560)
!624 = !DILocation(line: 262, column: 13, scope: !560)
!625 = !DILocation(line: 263, column: 9, scope: !560)
!626 = !DILocation(line: 265, column: 1, scope: !546)
!627 = !DILocation(line: 265, column: 1, scope: !546, atomGroup: 23, atomRank: 1)
!628 = distinct !DISubprogram(name: "BtlFx_PushBackOnEvent400", scope: !3, file: !3, line: 271, type: !335, scopeLine: 271, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !629, keyInstructions: true)
!629 = !{!630, !631, !638, !639, !644, !645, !646, !647, !651, !652, !653}
!630 = !DILocalVariable(name: "chr", arg: 1, scope: !628, file: !3, line: 271, type: !106)
!631 = !DILocalVariable(name: "__r2l7", scope: !632, file: !3, line: 274, type: !9)
!632 = distinct !DILexicalBlock(scope: !633, file: !3, line: 274, column: 20)
!633 = distinct !DILexicalBlock(scope: !634, file: !3, line: 274, column: 17)
!634 = distinct !DILexicalBlock(scope: !635, file: !3, line: 273, column: 54)
!635 = distinct !DILexicalBlock(scope: !636, file: !3, line: 273, column: 13)
!636 = distinct !DILexicalBlock(scope: !637, file: !3, line: 272, column: 55)
!637 = distinct !DILexicalBlock(scope: !628, file: !3, line: 272, column: 9)
!638 = !DILocalVariable(name: "__r2l8", scope: !632, file: !3, line: 274, type: !106)
!639 = !DILocalVariable(name: "__r2l9", scope: !640, file: !3, line: 279, type: !34)
!640 = distinct !DILexicalBlock(scope: !641, file: !3, line: 279, column: 22)
!641 = distinct !DILexicalBlock(scope: !642, file: !3, line: 278, column: 50)
!642 = distinct !DILexicalBlock(scope: !643, file: !3, line: 278, column: 21)
!643 = distinct !DILexicalBlock(scope: !633, file: !3, line: 274, column: 155)
!644 = !DILocalVariable(name: "__r2l10", scope: !640, file: !3, line: 279, type: !34)
!645 = !DILocalVariable(name: "__r2l11", scope: !640, file: !3, line: 279, type: !33)
!646 = !DILocalVariable(name: "__r2l12", scope: !640, file: !3, line: 279, type: !106)
!647 = !DILocalVariable(name: "__r2l13", scope: !648, file: !3, line: 281, type: !34)
!648 = distinct !DILexicalBlock(scope: !649, file: !3, line: 281, column: 26)
!649 = distinct !DILexicalBlock(scope: !650, file: !3, line: 280, column: 51)
!650 = distinct !DILexicalBlock(scope: !641, file: !3, line: 280, column: 25)
!651 = !DILocalVariable(name: "__r2l14", scope: !648, file: !3, line: 281, type: !34)
!652 = !DILocalVariable(name: "__r2l15", scope: !648, file: !3, line: 281, type: !33)
!653 = !DILocalVariable(name: "__r2l16", scope: !648, file: !3, line: 281, type: !106)
!654 = distinct !DIAssignID()
!655 = !DILocation(line: 0, scope: !628)
!656 = !DILocation(line: 272, column: 30, scope: !637)
!657 = !DILocation(line: 272, column: 9, scope: !637)
!658 = !DILocation(line: 272, column: 9, scope: !637, atomGroup: 1, atomRank: 2)
!659 = !DILocation(line: 272, column: 9, scope: !637, atomGroup: 1, atomRank: 1)
!660 = !DILocation(line: 273, column: 46, scope: !635)
!661 = !DILocation(line: 273, column: 13, scope: !635)
!662 = !DILocation(line: 273, column: 13, scope: !635, atomGroup: 2, atomRank: 2)
!663 = !DILocation(line: 273, column: 13, scope: !635, atomGroup: 2, atomRank: 1)
!664 = !DILocation(line: 274, column: 44, scope: !632, atomGroup: 3, atomRank: 2)
!665 = !DILocation(line: 0, scope: !632)
!666 = !DILocation(line: 274, column: 102, scope: !632)
!667 = !DILocation(line: 274, column: 141, scope: !633)
!668 = !DILocation(line: 274, column: 141, scope: !633, atomGroup: 5, atomRank: 2)
!669 = !DILocation(line: 274, column: 17, scope: !633, atomGroup: 5, atomRank: 1)
!670 = !DILocation(line: 275, column: 21, scope: !671)
!671 = distinct !DILexicalBlock(scope: !643, file: !3, line: 275, column: 21)
!672 = !DILocation(line: 275, column: 21, scope: !671, atomGroup: 6, atomRank: 2)
!673 = !DILocation(line: 275, column: 21, scope: !671, atomGroup: 6, atomRank: 1)
!674 = !DILocation(line: 276, column: 21, scope: !675)
!675 = distinct !DILexicalBlock(scope: !671, file: !3, line: 275, column: 51)
!676 = !DILocation(line: 277, column: 17, scope: !675)
!677 = !DILocation(line: 278, column: 21, scope: !642)
!678 = !DILocation(line: 278, column: 21, scope: !642, atomGroup: 7, atomRank: 2)
!679 = !DILocation(line: 278, column: 21, scope: !642, atomGroup: 7, atomRank: 1)
!680 = !DILocation(line: 0, scope: !640)
!681 = !DILocation(line: 279, column: 142, scope: !640)
!682 = !DILocation(line: 279, column: 167, scope: !640)
!683 = !DILocation(line: 279, column: 169, scope: !640)
!684 = !DILocation(line: 279, column: 124, scope: !640, atomGroup: 10, atomRank: 2)
!685 = !DILocation(line: 279, column: 217, scope: !640)
!686 = !DILocalVariable(name: "chr", arg: 1, scope: !687, file: !3, line: 687, type: !106)
!687 = distinct !DISubprogram(name: "BtlPartner_IsActive", scope: !3, file: !3, line: 687, type: !335, scopeLine: 687, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !688, keyInstructions: true)
!688 = !{!686}
!689 = !DILocation(line: 0, scope: !687, inlinedAt: !690)
!690 = distinct !DILocation(line: 280, column: 25, scope: !650)
!691 = !DILocation(line: 688, column: 17, scope: !687, inlinedAt: !690)
!692 = !DILocation(line: 688, column: 25, scope: !687, inlinedAt: !690, atomGroup: 1, atomRank: 2)
!693 = !DILocation(line: 280, column: 25, scope: !650, atomGroup: 12, atomRank: 2)
!694 = !DILocation(line: 280, column: 25, scope: !650, atomGroup: 12, atomRank: 1)
!695 = !DILocation(line: 0, scope: !648)
!696 = !DILocation(line: 281, column: 147, scope: !648)
!697 = !DILocation(line: 281, column: 172, scope: !648)
!698 = !DILocation(line: 281, column: 174, scope: !648)
!699 = !DILocation(line: 281, column: 129, scope: !648, atomGroup: 15, atomRank: 2)
!700 = !DILocalVariable(name: "v", scope: !701, file: !3, line: 935, type: !40)
!701 = distinct !DISubprogram(name: "BtlPartner_PushAngle", scope: !3, file: !3, line: 933, type: !702, scopeLine: 933, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !704, keyInstructions: true)
!702 = !DISubroutineType(types: !703)
!703 = !{null, !106, !33, !33, !33}
!704 = !{!705, !706, !707, !708, !709, !700, !711}
!705 = !DILocalVariable(name: "chr", arg: 1, scope: !701, file: !3, line: 933, type: !106)
!706 = !DILocalVariable(name: "yaw", arg: 2, scope: !701, file: !3, line: 933, type: !33)
!707 = !DILocalVariable(name: "speed", arg: 3, scope: !701, file: !3, line: 933, type: !33)
!708 = !DILocalVariable(name: "arg", arg: 4, scope: !701, file: !3, line: 933, type: !33)
!709 = !DILocalVariable(name: "p", scope: !701, file: !3, line: 934, type: !710)
!710 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 32)
!711 = !DILocalVariable(name: "obj", scope: !701, file: !3, line: 936, type: !128)
!712 = !DILocation(line: 0, scope: !701, inlinedAt: !713)
!713 = distinct !DILocation(line: 281, column: 222, scope: !648)
!714 = !DILocation(line: 934, column: 36, scope: !701, inlinedAt: !713, atomGroup: 1, atomRank: 2)
!715 = !DILocation(line: 935, column: 5, scope: !701, inlinedAt: !713)
!716 = !DILocation(line: 938, column: 12, scope: !717, inlinedAt: !713)
!717 = distinct !DILexicalBlock(scope: !701, file: !3, line: 938, column: 9)
!718 = !DILocation(line: 938, column: 9, scope: !717, inlinedAt: !713, atomGroup: 2, atomRank: 2)
!719 = !DILocation(line: 938, column: 9, scope: !717, inlinedAt: !713, atomGroup: 2, atomRank: 1)
!720 = !DILocation(line: 939, column: 29, scope: !721, inlinedAt: !713)
!721 = distinct !DILexicalBlock(scope: !717, file: !3, line: 938, column: 20)
!722 = !DILocation(line: 939, column: 15, scope: !721, inlinedAt: !713, atomGroup: 3, atomRank: 3)
!723 = !DILocation(line: 940, column: 15, scope: !721, inlinedAt: !713)
!724 = !DILocation(line: 940, column: 13, scope: !721, inlinedAt: !713, atomGroup: 4, atomRank: 1)
!725 = distinct !DIAssignID()
!726 = !DILocation(line: 941, column: 11, scope: !721, inlinedAt: !713)
!727 = !DILocation(line: 941, column: 13, scope: !721, inlinedAt: !713, atomGroup: 5, atomRank: 1)
!728 = distinct !DIAssignID()
!729 = !DILocation(line: 942, column: 15, scope: !721, inlinedAt: !713)
!730 = !DILocation(line: 942, column: 11, scope: !721, inlinedAt: !713)
!731 = !DILocation(line: 942, column: 13, scope: !721, inlinedAt: !713, atomGroup: 6, atomRank: 1)
!732 = distinct !DIAssignID()
!733 = !DILocation(line: 943, column: 11, scope: !721, inlinedAt: !713)
!734 = !DILocation(line: 943, column: 13, scope: !721, inlinedAt: !713, atomGroup: 7, atomRank: 1)
!735 = distinct !DIAssignID()
!736 = !DILocation(line: 944, column: 9, scope: !721, inlinedAt: !713)
!737 = !DILocation(line: 945, column: 5, scope: !721, inlinedAt: !713)
!738 = !DILocation(line: 946, column: 1, scope: !701, inlinedAt: !713)
!739 = !DILocation(line: 282, column: 21, scope: !649)
!740 = !DILocation(line: 287, column: 1, scope: !628, atomGroup: 17, atomRank: 1)
!741 = !DISubprogram(name: "BtlAct_IsTechniqueId", scope: !3, file: !3, line: 36, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!742 = !DISubprogram(name: "BtlAct_GetCurrent", scope: !3, file: !3, line: 35, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!743 = !DISubprogram(name: "BtlSuper_GetFlagsA", scope: !3, file: !3, line: 45, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!744 = !DISubprogram(name: "BtlUtil_WrapAngle", scope: !3, file: !3, line: 15, type: !350, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!745 = !DISubprogram(name: "BtlAct_PushAngle", scope: !3, file: !3, line: 38, type: !702, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!746 = !DILocation(line: 0, scope: !687)
!747 = !DILocation(line: 688, column: 17, scope: !687)
!748 = !DILocation(line: 688, column: 25, scope: !687, atomGroup: 1, atomRank: 2)
!749 = !DILocation(line: 688, column: 5, scope: !687, atomGroup: 1, atomRank: 1)
!750 = distinct !DIAssignID()
!751 = !DILocation(line: 0, scope: !701)
!752 = !DILocation(line: 934, column: 42, scope: !701, atomGroup: 1, atomRank: 3)
!753 = !DILocation(line: 934, column: 36, scope: !701, atomGroup: 1, atomRank: 2)
!754 = !DILocation(line: 935, column: 5, scope: !701)
!755 = !DILocation(line: 938, column: 12, scope: !717)
!756 = !DILocation(line: 938, column: 9, scope: !717, atomGroup: 2, atomRank: 2)
!757 = !DILocation(line: 938, column: 9, scope: !717, atomGroup: 2, atomRank: 1)
!758 = !DILocation(line: 939, column: 29, scope: !721)
!759 = !DILocation(line: 939, column: 15, scope: !721, atomGroup: 3, atomRank: 3)
!760 = !DILocation(line: 940, column: 15, scope: !721)
!761 = !DILocation(line: 940, column: 30, scope: !721, atomGroup: 4, atomRank: 2)
!762 = !DILocation(line: 940, column: 13, scope: !721, atomGroup: 4, atomRank: 1)
!763 = distinct !DIAssignID()
!764 = !DILocation(line: 941, column: 11, scope: !721)
!765 = !DILocation(line: 941, column: 13, scope: !721, atomGroup: 5, atomRank: 1)
!766 = distinct !DIAssignID()
!767 = !DILocation(line: 942, column: 15, scope: !721)
!768 = !DILocation(line: 942, column: 30, scope: !721, atomGroup: 6, atomRank: 2)
!769 = !DILocation(line: 942, column: 11, scope: !721)
!770 = !DILocation(line: 942, column: 13, scope: !721, atomGroup: 6, atomRank: 1)
!771 = distinct !DIAssignID()
!772 = !DILocation(line: 943, column: 11, scope: !721)
!773 = !DILocation(line: 943, column: 13, scope: !721, atomGroup: 7, atomRank: 1)
!774 = distinct !DIAssignID()
!775 = !DILocation(line: 944, column: 9, scope: !721)
!776 = !DILocation(line: 945, column: 5, scope: !721)
!777 = !DILocation(line: 946, column: 1, scope: !701)
!778 = !DILocation(line: 946, column: 1, scope: !701, atomGroup: 8, atomRank: 1)
!779 = distinct !DISubprogram(name: "BtlFx_SetObjMaskOnEvent400", scope: !3, file: !3, line: 290, type: !335, scopeLine: 290, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !780, keyInstructions: true)
!780 = !{!781, !782, !783, !788}
!781 = !DILocalVariable(name: "chr", arg: 1, scope: !779, file: !3, line: 290, type: !106)
!782 = !DILocalVariable(name: "obj", scope: !779, file: !3, line: 291, type: !128)
!783 = !DILocalVariable(name: "__r2l17", scope: !784, file: !3, line: 294, type: !9)
!784 = distinct !DILexicalBlock(scope: !785, file: !3, line: 294, column: 14)
!785 = distinct !DILexicalBlock(scope: !786, file: !3, line: 294, column: 13)
!786 = distinct !DILexicalBlock(scope: !787, file: !3, line: 293, column: 43)
!787 = distinct !DILexicalBlock(scope: !779, file: !3, line: 293, column: 9)
!788 = !DILocalVariable(name: "__r2l18", scope: !784, file: !3, line: 294, type: !106)
!789 = !DILocation(line: 0, scope: !779)
!790 = !DILocation(line: 291, column: 34, scope: !779, atomGroup: 1, atomRank: 3)
!791 = !DILocation(line: 293, column: 35, scope: !787)
!792 = !DILocation(line: 293, column: 9, scope: !787)
!793 = !DILocation(line: 293, column: 9, scope: !787, atomGroup: 2, atomRank: 2)
!794 = !DILocation(line: 293, column: 9, scope: !787, atomGroup: 2, atomRank: 1)
!795 = !DILocation(line: 294, column: 39, scope: !784, atomGroup: 3, atomRank: 2)
!796 = !DILocation(line: 0, scope: !784)
!797 = !DILocation(line: 294, column: 98, scope: !784)
!798 = !DILocation(line: 294, column: 135, scope: !785, atomGroup: 5, atomRank: 2)
!799 = !DILocation(line: 294, column: 135, scope: !785, atomGroup: 5, atomRank: 1)
!800 = !DILocation(line: 295, column: 17, scope: !801)
!801 = distinct !DILexicalBlock(scope: !802, file: !3, line: 295, column: 17)
!802 = distinct !DILexicalBlock(scope: !785, file: !3, line: 294, column: 144)
!803 = !DILocation(line: 295, column: 17, scope: !801, atomGroup: 6, atomRank: 2)
!804 = !DILocation(line: 295, column: 17, scope: !801, atomGroup: 6, atomRank: 1)
!805 = !DILocation(line: 296, column: 17, scope: !806)
!806 = distinct !DILexicalBlock(scope: !801, file: !3, line: 295, column: 47)
!807 = !DILocation(line: 297, column: 13, scope: !806)
!808 = !DILocation(line: 300, column: 1, scope: !779, atomGroup: 7, atomRank: 1)
!809 = !DISubprogram(name: "BtlCharApi_IsInSkill", scope: !3, file: !3, line: 40, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!810 = !DISubprogram(name: "BtlSkill_GetId", scope: !3, file: !3, line: 46, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!811 = !DISubprogram(name: "BtlObj_SetColorMode", scope: !3, file: !3, line: 23, type: !812, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!812 = !DISubroutineType(types: !813)
!813 = !{null, !330, !9, !9}
!814 = distinct !DISubprogram(name: "BtlFx_ShakeCamOnEvent", scope: !3, file: !3, line: 307, type: !104, scopeLine: 307, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !815, keyInstructions: true)
!815 = !{!816}
!816 = !DILocalVariable(name: "chr", arg: 1, scope: !814, file: !3, line: 307, type: !106)
!817 = !DILocation(line: 0, scope: !814)
!818 = !DILocation(line: 308, column: 9, scope: !819)
!819 = distinct !DILexicalBlock(scope: !814, file: !3, line: 308, column: 9)
!820 = !DILocation(line: 308, column: 9, scope: !819, atomGroup: 1, atomRank: 2)
!821 = !DILocation(line: 308, column: 9, scope: !819, atomGroup: 1, atomRank: 1)
!822 = !DILocalVariable(name: "chr", arg: 1, scope: !823, file: !3, line: 302, type: !106)
!823 = distinct !DISubprogram(name: "Fx_ShakeCam", scope: !3, file: !3, line: 302, type: !824, scopeLine: 302, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !826, keyInstructions: true)
!824 = !DISubroutineType(types: !825)
!825 = !{null, !106, !33}
!826 = !{!822, !827}
!827 = !DILocalVariable(name: "strength", arg: 2, scope: !823, file: !3, line: 302, type: !33)
!828 = !DILocation(line: 0, scope: !823, inlinedAt: !829)
!829 = distinct !DILocation(line: 309, column: 9, scope: !830)
!830 = distinct !DILexicalBlock(scope: !819, file: !3, line: 308, column: 48)
!831 = !DILocation(line: 303, column: 5, scope: !823, inlinedAt: !829)
!832 = !DILocation(line: 310, column: 5, scope: !830)
!833 = !DILocation(line: 311, column: 1, scope: !814, atomGroup: 2, atomRank: 1)
!834 = distinct !DISubprogram(name: "BtlFx_VibrateOnEvent", scope: !3, file: !3, line: 318, type: !104, scopeLine: 318, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !835, keyInstructions: true)
!835 = !{!836}
!836 = !DILocalVariable(name: "chr", arg: 1, scope: !834, file: !3, line: 318, type: !106)
!837 = !DILocation(line: 0, scope: !834)
!838 = !DILocation(line: 319, column: 9, scope: !839)
!839 = distinct !DILexicalBlock(scope: !834, file: !3, line: 319, column: 9)
!840 = !DILocation(line: 319, column: 9, scope: !839, atomGroup: 1, atomRank: 2)
!841 = !DILocation(line: 319, column: 9, scope: !839, atomGroup: 1, atomRank: 1)
!842 = !DILocalVariable(name: "chr", arg: 1, scope: !843, file: !3, line: 313, type: !106)
!843 = distinct !DISubprogram(name: "Fx_Vibrate", scope: !3, file: !3, line: 313, type: !824, scopeLine: 313, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !844, keyInstructions: true)
!844 = !{!842, !845}
!845 = !DILocalVariable(name: "power", arg: 2, scope: !843, file: !3, line: 313, type: !33)
!846 = !DILocation(line: 0, scope: !843, inlinedAt: !847)
!847 = distinct !DILocation(line: 320, column: 9, scope: !848)
!848 = distinct !DILexicalBlock(scope: !839, file: !3, line: 319, column: 48)
!849 = !DILocation(line: 314, column: 5, scope: !843, inlinedAt: !847)
!850 = !DILocation(line: 321, column: 5, scope: !848)
!851 = !DILocation(line: 322, column: 1, scope: !834, atomGroup: 2, atomRank: 1)
!852 = distinct !DISubprogram(name: "BtlFxObj_HandleFlagEvents", scope: !3, file: !3, line: 325, type: !853, scopeLine: 325, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !855, keyInstructions: true)
!853 = !DISubroutineType(types: !854)
!854 = !{null, !330}
!855 = !{!856}
!856 = !DILocalVariable(name: "obj", arg: 1, scope: !852, file: !3, line: 325, type: !330)
!857 = !DILocation(line: 0, scope: !852)
!858 = !DILocation(line: 326, column: 9, scope: !859)
!859 = distinct !DILexicalBlock(scope: !852, file: !3, line: 326, column: 9)
!860 = !DILocation(line: 326, column: 9, scope: !859, atomGroup: 1, atomRank: 2)
!861 = !DILocation(line: 326, column: 9, scope: !859, atomGroup: 1, atomRank: 1)
!862 = !DILocation(line: 327, column: 30, scope: !863)
!863 = distinct !DILexicalBlock(scope: !859, file: !3, line: 326, column: 51)
!864 = !DILocation(line: 327, column: 9, scope: !863)
!865 = !DILocation(line: 328, column: 5, scope: !863)
!866 = !DILocation(line: 329, column: 9, scope: !867)
!867 = distinct !DILexicalBlock(scope: !852, file: !3, line: 329, column: 9)
!868 = !DILocation(line: 329, column: 9, scope: !867, atomGroup: 2, atomRank: 2)
!869 = !DILocation(line: 329, column: 9, scope: !867, atomGroup: 2, atomRank: 1)
!870 = !DILocation(line: 330, column: 14, scope: !871)
!871 = distinct !DILexicalBlock(scope: !867, file: !3, line: 329, column: 42)
!872 = !DILocation(line: 330, column: 20, scope: !871)
!873 = !DILocation(line: 330, column: 20, scope: !871, atomGroup: 3, atomRank: 2)
!874 = !DILocation(line: 330, column: 20, scope: !871, atomGroup: 3, atomRank: 1)
!875 = !DILocation(line: 331, column: 5, scope: !871)
!876 = !DILocation(line: 332, column: 9, scope: !877)
!877 = distinct !DILexicalBlock(scope: !852, file: !3, line: 332, column: 9)
!878 = !DILocation(line: 332, column: 9, scope: !877, atomGroup: 4, atomRank: 2)
!879 = !DILocation(line: 332, column: 9, scope: !877, atomGroup: 4, atomRank: 1)
!880 = !DILocation(line: 333, column: 14, scope: !881)
!881 = distinct !DILexicalBlock(scope: !877, file: !3, line: 332, column: 42)
!882 = !DILocation(line: 333, column: 20, scope: !881)
!883 = !DILocation(line: 333, column: 20, scope: !881, atomGroup: 5, atomRank: 2)
!884 = !DILocation(line: 333, column: 20, scope: !881, atomGroup: 5, atomRank: 1)
!885 = !DILocation(line: 334, column: 5, scope: !881)
!886 = !DILocation(line: 335, column: 9, scope: !887)
!887 = distinct !DILexicalBlock(scope: !852, file: !3, line: 335, column: 9)
!888 = !DILocation(line: 335, column: 9, scope: !887, atomGroup: 6, atomRank: 2)
!889 = !DILocation(line: 335, column: 9, scope: !887, atomGroup: 6, atomRank: 1)
!890 = !DILocation(line: 336, column: 14, scope: !891)
!891 = distinct !DILexicalBlock(scope: !887, file: !3, line: 335, column: 51)
!892 = !DILocation(line: 336, column: 20, scope: !891)
!893 = !DILocation(line: 336, column: 20, scope: !891, atomGroup: 7, atomRank: 2)
!894 = !DILocation(line: 336, column: 20, scope: !891, atomGroup: 7, atomRank: 1)
!895 = !DILocation(line: 337, column: 5, scope: !891)
!896 = !DILocation(line: 338, column: 9, scope: !897)
!897 = distinct !DILexicalBlock(scope: !852, file: !3, line: 338, column: 9)
!898 = !DILocation(line: 338, column: 9, scope: !897, atomGroup: 8, atomRank: 2)
!899 = !DILocation(line: 338, column: 9, scope: !897, atomGroup: 8, atomRank: 1)
!900 = !DILocation(line: 339, column: 14, scope: !901)
!901 = distinct !DILexicalBlock(scope: !897, file: !3, line: 338, column: 52)
!902 = !DILocation(line: 339, column: 20, scope: !901)
!903 = !DILocation(line: 339, column: 20, scope: !901, atomGroup: 9, atomRank: 2)
!904 = !DILocation(line: 339, column: 20, scope: !901, atomGroup: 9, atomRank: 1)
!905 = !DILocation(line: 340, column: 5, scope: !901)
!906 = !DILocation(line: 341, column: 1, scope: !852, atomGroup: 10, atomRank: 1)
!907 = !DISubprogram(name: "BtlObjAnim_TestEvent", scope: !3, file: !3, line: 62, type: !344, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!908 = !DISubprogram(name: "EftShotFx_Start", scope: !3, file: !3, line: 24, type: !909, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!909 = !DISubroutineType(types: !910)
!910 = !{null, !9, !9}
!911 = distinct !DISubprogram(name: "BtlFxObj_PlayEventSounds", scope: !3, file: !3, line: 344, type: !853, scopeLine: 344, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !912, keyInstructions: true)
!912 = !{!913, !914, !915, !916, !920, !921, !922, !923, !927, !928, !929, !930, !934, !935, !936, !937, !941, !942, !943, !944, !948, !949, !950}
!913 = !DILocalVariable(name: "obj", arg: 1, scope: !911, file: !3, line: 344, type: !330)
!914 = !DILocalVariable(name: "pos", scope: !911, file: !3, line: 345, type: !40)
!915 = !DILocalVariable(name: "id", scope: !911, file: !3, line: 346, type: !9)
!916 = !DILocalVariable(name: "__r2l19", scope: !917, file: !3, line: 350, type: !34)
!917 = distinct !DILexicalBlock(scope: !918, file: !3, line: 350, column: 10)
!918 = distinct !DILexicalBlock(scope: !919, file: !3, line: 349, column: 42)
!919 = distinct !DILexicalBlock(scope: !911, file: !3, line: 349, column: 9)
!920 = !DILocalVariable(name: "__r2l20", scope: !917, file: !3, line: 350, type: !34)
!921 = !DILocalVariable(name: "__r2l21", scope: !917, file: !3, line: 350, type: !11)
!922 = !DILocalVariable(name: "__r2l22", scope: !917, file: !3, line: 350, type: !209)
!923 = !DILocalVariable(name: "__r2l23", scope: !924, file: !3, line: 356, type: !34)
!924 = distinct !DILexicalBlock(scope: !925, file: !3, line: 356, column: 10)
!925 = distinct !DILexicalBlock(scope: !926, file: !3, line: 355, column: 48)
!926 = distinct !DILexicalBlock(scope: !911, file: !3, line: 355, column: 9)
!927 = !DILocalVariable(name: "__r2l24", scope: !924, file: !3, line: 356, type: !34)
!928 = !DILocalVariable(name: "__r2l25", scope: !924, file: !3, line: 356, type: !9)
!929 = !DILocalVariable(name: "__r2l26", scope: !924, file: !3, line: 356, type: !209)
!930 = !DILocalVariable(name: "__r2l27", scope: !931, file: !3, line: 359, type: !34)
!931 = distinct !DILexicalBlock(scope: !932, file: !3, line: 359, column: 10)
!932 = distinct !DILexicalBlock(scope: !933, file: !3, line: 358, column: 48)
!933 = distinct !DILexicalBlock(scope: !911, file: !3, line: 358, column: 9)
!934 = !DILocalVariable(name: "__r2l28", scope: !931, file: !3, line: 359, type: !34)
!935 = !DILocalVariable(name: "__r2l29", scope: !931, file: !3, line: 359, type: !11)
!936 = !DILocalVariable(name: "__r2l30", scope: !931, file: !3, line: 359, type: !209)
!937 = !DILocalVariable(name: "__r2l31", scope: !938, file: !3, line: 407, type: !34)
!938 = distinct !DILexicalBlock(scope: !939, file: !3, line: 407, column: 10)
!939 = distinct !DILexicalBlock(scope: !940, file: !3, line: 406, column: 54)
!940 = distinct !DILexicalBlock(scope: !911, file: !3, line: 406, column: 9)
!941 = !DILocalVariable(name: "__r2l32", scope: !938, file: !3, line: 407, type: !34)
!942 = !DILocalVariable(name: "__r2l33", scope: !938, file: !3, line: 407, type: !11)
!943 = !DILocalVariable(name: "__r2l34", scope: !938, file: !3, line: 407, type: !209)
!944 = !DILocalVariable(name: "__r2l35", scope: !945, file: !3, line: 410, type: !34)
!945 = distinct !DILexicalBlock(scope: !946, file: !3, line: 410, column: 10)
!946 = distinct !DILexicalBlock(scope: !947, file: !3, line: 409, column: 48)
!947 = distinct !DILexicalBlock(scope: !911, file: !3, line: 409, column: 9)
!948 = !DILocalVariable(name: "__r2l36", scope: !945, file: !3, line: 410, type: !34)
!949 = !DILocalVariable(name: "__r2l37", scope: !945, file: !3, line: 410, type: !9)
!950 = !DILocalVariable(name: "__r2l38", scope: !945, file: !3, line: 410, type: !209)
!951 = distinct !DIAssignID()
!952 = !DILocation(line: 0, scope: !911)
!953 = !DILocation(line: 345, column: 5, scope: !911)
!954 = !DILocation(line: 348, column: 32, scope: !911)
!955 = !DILocation(line: 348, column: 5, scope: !911)
!956 = !DILocation(line: 349, column: 9, scope: !919)
!957 = !DILocation(line: 349, column: 9, scope: !919, atomGroup: 1, atomRank: 2)
!958 = !DILocation(line: 349, column: 9, scope: !919, atomGroup: 1, atomRank: 1)
!959 = !DILocation(line: 0, scope: !917)
!960 = !DILocation(line: 350, column: 113, scope: !917)
!961 = !DILocation(line: 350, column: 133, scope: !917, atomGroup: 4, atomRank: 2)
!962 = !DILocation(line: 350, column: 172, scope: !917)
!963 = !DILocation(line: 351, column: 5, scope: !918)
!964 = !DILocation(line: 352, column: 9, scope: !965)
!965 = distinct !DILexicalBlock(scope: !911, file: !3, line: 352, column: 9)
!966 = !DILocation(line: 352, column: 9, scope: !965, atomGroup: 6, atomRank: 2)
!967 = !DILocation(line: 352, column: 9, scope: !965, atomGroup: 6, atomRank: 1)
!968 = !DILocation(line: 353, column: 9, scope: !969)
!969 = distinct !DILexicalBlock(scope: !965, file: !3, line: 352, column: 48)
!970 = !DILocation(line: 354, column: 5, scope: !969)
!971 = !DILocation(line: 355, column: 9, scope: !926)
!972 = !DILocation(line: 355, column: 9, scope: !926, atomGroup: 7, atomRank: 2)
!973 = !DILocation(line: 355, column: 9, scope: !926, atomGroup: 7, atomRank: 1)
!974 = !DILocation(line: 0, scope: !924)
!975 = !DILocation(line: 356, column: 113, scope: !924, atomGroup: 10, atomRank: 2)
!976 = !DILocation(line: 356, column: 165, scope: !924)
!977 = !DILocation(line: 357, column: 5, scope: !925)
!978 = !DILocation(line: 358, column: 9, scope: !933)
!979 = !DILocation(line: 358, column: 9, scope: !933, atomGroup: 12, atomRank: 2)
!980 = !DILocation(line: 358, column: 9, scope: !933, atomGroup: 12, atomRank: 1)
!981 = !DILocation(line: 0, scope: !931)
!982 = !DILocation(line: 359, column: 113, scope: !931)
!983 = !DILocation(line: 359, column: 133, scope: !931, atomGroup: 15, atomRank: 2)
!984 = !DILocation(line: 359, column: 169, scope: !931)
!985 = !DILocation(line: 360, column: 5, scope: !932)
!986 = !DILocation(line: 361, column: 9, scope: !987)
!987 = distinct !DILexicalBlock(scope: !911, file: !3, line: 361, column: 9)
!988 = !DILocation(line: 361, column: 9, scope: !987, atomGroup: 17, atomRank: 2)
!989 = !DILocation(line: 361, column: 9, scope: !987, atomGroup: 17, atomRank: 1)
!990 = !DILocation(line: 362, column: 9, scope: !991)
!991 = distinct !DILexicalBlock(scope: !987, file: !3, line: 361, column: 49)
!992 = !DILocation(line: 363, column: 5, scope: !991)
!993 = !DILocation(line: 364, column: 9, scope: !994)
!994 = distinct !DILexicalBlock(scope: !911, file: !3, line: 364, column: 9)
!995 = !DILocation(line: 364, column: 9, scope: !994, atomGroup: 18, atomRank: 2)
!996 = !DILocation(line: 364, column: 9, scope: !994, atomGroup: 18, atomRank: 1)
!997 = !DILocation(line: 365, column: 9, scope: !998)
!998 = distinct !DILexicalBlock(scope: !994, file: !3, line: 364, column: 50)
!999 = !DILocation(line: 366, column: 5, scope: !998)
!1000 = !DILocation(line: 367, column: 9, scope: !1001)
!1001 = distinct !DILexicalBlock(scope: !911, file: !3, line: 367, column: 9)
!1002 = !DILocation(line: 367, column: 9, scope: !1001, atomGroup: 19, atomRank: 2)
!1003 = !DILocation(line: 367, column: 9, scope: !1001, atomGroup: 19, atomRank: 1)
!1004 = !DILocation(line: 368, column: 9, scope: !1005)
!1005 = distinct !DILexicalBlock(scope: !1001, file: !3, line: 367, column: 50)
!1006 = !DILocation(line: 369, column: 5, scope: !1005)
!1007 = !DILocation(line: 370, column: 9, scope: !1008)
!1008 = distinct !DILexicalBlock(scope: !911, file: !3, line: 370, column: 9)
!1009 = !DILocation(line: 370, column: 9, scope: !1008, atomGroup: 20, atomRank: 2)
!1010 = !DILocation(line: 370, column: 9, scope: !1008, atomGroup: 20, atomRank: 1)
!1011 = !DILocation(line: 372, column: 18, scope: !1012)
!1012 = distinct !DILexicalBlock(scope: !1013, file: !3, line: 372, column: 13)
!1013 = distinct !DILexicalBlock(scope: !1008, file: !3, line: 370, column: 50)
!1014 = !DILocation(line: 372, column: 25, scope: !1012, atomGroup: 22, atomRank: 2)
!1015 = !DILocation(line: 372, column: 25, scope: !1012, atomGroup: 22, atomRank: 1)
!1016 = !DILocation(line: 373, column: 30, scope: !1017)
!1017 = distinct !DILexicalBlock(scope: !1018, file: !3, line: 373, column: 17)
!1018 = distinct !DILexicalBlock(scope: !1012, file: !3, line: 372, column: 31)
!1019 = !DILocation(line: 373, column: 35, scope: !1017)
!1020 = !DILocation(line: 373, column: 35, scope: !1017, atomGroup: 23, atomRank: 2)
!1021 = !DILocation(line: 373, column: 35, scope: !1017, atomGroup: 23, atomRank: 1)
!1022 = !DILocation(line: 0, scope: !1013)
!1023 = !DILocation(line: 377, column: 9, scope: !1013)
!1024 = !DILocation(line: 378, column: 5, scope: !1013)
!1025 = !DILocation(line: 379, column: 9, scope: !1026)
!1026 = distinct !DILexicalBlock(scope: !911, file: !3, line: 379, column: 9)
!1027 = !DILocation(line: 379, column: 9, scope: !1026, atomGroup: 25, atomRank: 2)
!1028 = !DILocation(line: 379, column: 9, scope: !1026, atomGroup: 25, atomRank: 1)
!1029 = !DILocation(line: 380, column: 9, scope: !1030)
!1030 = distinct !DILexicalBlock(scope: !1026, file: !3, line: 379, column: 51)
!1031 = !DILocation(line: 381, column: 5, scope: !1030)
!1032 = !DILocation(line: 382, column: 9, scope: !1033)
!1033 = distinct !DILexicalBlock(scope: !911, file: !3, line: 382, column: 9)
!1034 = !DILocation(line: 382, column: 9, scope: !1033, atomGroup: 26, atomRank: 2)
!1035 = !DILocation(line: 382, column: 9, scope: !1033, atomGroup: 26, atomRank: 1)
!1036 = !DILocation(line: 383, column: 9, scope: !1037)
!1037 = distinct !DILexicalBlock(scope: !1033, file: !3, line: 382, column: 51)
!1038 = !DILocation(line: 384, column: 5, scope: !1037)
!1039 = !DILocation(line: 385, column: 9, scope: !1040)
!1040 = distinct !DILexicalBlock(scope: !911, file: !3, line: 385, column: 9)
!1041 = !DILocation(line: 385, column: 9, scope: !1040, atomGroup: 27, atomRank: 2)
!1042 = !DILocation(line: 385, column: 9, scope: !1040, atomGroup: 27, atomRank: 1)
!1043 = !DILocation(line: 386, column: 9, scope: !1044)
!1044 = distinct !DILexicalBlock(scope: !1040, file: !3, line: 385, column: 54)
!1045 = !DILocation(line: 387, column: 5, scope: !1044)
!1046 = !DILocation(line: 388, column: 9, scope: !1047)
!1047 = distinct !DILexicalBlock(scope: !911, file: !3, line: 388, column: 9)
!1048 = !DILocation(line: 388, column: 9, scope: !1047, atomGroup: 28, atomRank: 2)
!1049 = !DILocation(line: 388, column: 9, scope: !1047, atomGroup: 28, atomRank: 1)
!1050 = !DILocation(line: 389, column: 9, scope: !1051)
!1051 = distinct !DILexicalBlock(scope: !1047, file: !3, line: 388, column: 52)
!1052 = !DILocation(line: 390, column: 5, scope: !1051)
!1053 = !DILocation(line: 391, column: 9, scope: !1054)
!1054 = distinct !DILexicalBlock(scope: !911, file: !3, line: 391, column: 9)
!1055 = !DILocation(line: 391, column: 9, scope: !1054, atomGroup: 29, atomRank: 2)
!1056 = !DILocation(line: 391, column: 9, scope: !1054, atomGroup: 29, atomRank: 1)
!1057 = !DILocation(line: 392, column: 9, scope: !1058)
!1058 = distinct !DILexicalBlock(scope: !1054, file: !3, line: 391, column: 53)
!1059 = !DILocation(line: 393, column: 5, scope: !1058)
!1060 = !DILocation(line: 394, column: 9, scope: !1061)
!1061 = distinct !DILexicalBlock(scope: !911, file: !3, line: 394, column: 9)
!1062 = !DILocation(line: 394, column: 9, scope: !1061, atomGroup: 30, atomRank: 2)
!1063 = !DILocation(line: 394, column: 9, scope: !1061, atomGroup: 30, atomRank: 1)
!1064 = !DILocation(line: 395, column: 9, scope: !1065)
!1065 = distinct !DILexicalBlock(scope: !1061, file: !3, line: 394, column: 53)
!1066 = !DILocation(line: 396, column: 5, scope: !1065)
!1067 = !DILocation(line: 397, column: 9, scope: !1068)
!1068 = distinct !DILexicalBlock(scope: !911, file: !3, line: 397, column: 9)
!1069 = !DILocation(line: 397, column: 9, scope: !1068, atomGroup: 31, atomRank: 2)
!1070 = !DILocation(line: 397, column: 9, scope: !1068, atomGroup: 31, atomRank: 1)
!1071 = !DILocation(line: 398, column: 9, scope: !1072)
!1072 = distinct !DILexicalBlock(scope: !1068, file: !3, line: 397, column: 53)
!1073 = !DILocation(line: 399, column: 5, scope: !1072)
!1074 = !DILocation(line: 400, column: 9, scope: !1075)
!1075 = distinct !DILexicalBlock(scope: !911, file: !3, line: 400, column: 9)
!1076 = !DILocation(line: 400, column: 9, scope: !1075, atomGroup: 32, atomRank: 2)
!1077 = !DILocation(line: 400, column: 9, scope: !1075, atomGroup: 32, atomRank: 1)
!1078 = !DILocation(line: 401, column: 9, scope: !1079)
!1079 = distinct !DILexicalBlock(scope: !1075, file: !3, line: 400, column: 53)
!1080 = !DILocation(line: 402, column: 5, scope: !1079)
!1081 = !DILocation(line: 403, column: 9, scope: !1082)
!1082 = distinct !DILexicalBlock(scope: !911, file: !3, line: 403, column: 9)
!1083 = !DILocation(line: 403, column: 9, scope: !1082, atomGroup: 33, atomRank: 2)
!1084 = !DILocation(line: 403, column: 9, scope: !1082, atomGroup: 33, atomRank: 1)
!1085 = !DILocation(line: 404, column: 9, scope: !1086)
!1086 = distinct !DILexicalBlock(scope: !1082, file: !3, line: 403, column: 54)
!1087 = !DILocation(line: 405, column: 5, scope: !1086)
!1088 = !DILocation(line: 406, column: 9, scope: !940)
!1089 = !DILocation(line: 406, column: 9, scope: !940, atomGroup: 34, atomRank: 2)
!1090 = !DILocation(line: 406, column: 9, scope: !940, atomGroup: 34, atomRank: 1)
!1091 = !DILocation(line: 0, scope: !938)
!1092 = !DILocation(line: 407, column: 113, scope: !938)
!1093 = !DILocation(line: 407, column: 133, scope: !938, atomGroup: 37, atomRank: 2)
!1094 = !DILocation(line: 407, column: 169, scope: !938)
!1095 = !DILocation(line: 408, column: 5, scope: !939)
!1096 = !DILocation(line: 409, column: 9, scope: !947)
!1097 = !DILocation(line: 409, column: 9, scope: !947, atomGroup: 39, atomRank: 2)
!1098 = !DILocation(line: 409, column: 9, scope: !947, atomGroup: 39, atomRank: 1)
!1099 = !DILocation(line: 0, scope: !945)
!1100 = !DILocation(line: 410, column: 113, scope: !945, atomGroup: 42, atomRank: 2)
!1101 = !DILocation(line: 410, column: 165, scope: !945)
!1102 = !DILocation(line: 411, column: 5, scope: !946)
!1103 = !DILocation(line: 412, column: 1, scope: !911)
!1104 = !DILocation(line: 412, column: 1, scope: !911, atomGroup: 44, atomRank: 1)
!1105 = !DISubprogram(name: "BtlCharSnd_RequestAt", scope: !3, file: !3, line: 63, type: !1106, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1106 = !DISubroutineType(types: !1107)
!1107 = !{null, !209, !9, !9, !33, !33}
!1108 = distinct !DISubprogram(name: "BtlFxObj_HandleSubStateEvents", scope: !3, file: !3, line: 415, type: !853, scopeLine: 415, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1109, keyInstructions: true)
!1109 = !{!1110}
!1110 = !DILocalVariable(name: "obj", arg: 1, scope: !1108, file: !3, line: 415, type: !330)
!1111 = !DILocation(line: 0, scope: !1108)
!1112 = !DILocation(line: 416, column: 9, scope: !1113)
!1113 = distinct !DILexicalBlock(scope: !1108, file: !3, line: 416, column: 9)
!1114 = !DILocation(line: 416, column: 9, scope: !1113, atomGroup: 1, atomRank: 2)
!1115 = !DILocation(line: 416, column: 9, scope: !1113, atomGroup: 1, atomRank: 1)
!1116 = !DILocation(line: 417, column: 9, scope: !1117)
!1117 = distinct !DILexicalBlock(scope: !1113, file: !3, line: 416, column: 55)
!1118 = !DILocation(line: 418, column: 5, scope: !1117)
!1119 = !DILocation(line: 419, column: 9, scope: !1120)
!1120 = distinct !DILexicalBlock(scope: !1108, file: !3, line: 419, column: 9)
!1121 = !DILocation(line: 419, column: 9, scope: !1120, atomGroup: 2, atomRank: 2)
!1122 = !DILocation(line: 419, column: 9, scope: !1120, atomGroup: 2, atomRank: 1)
!1123 = !DILocation(line: 420, column: 9, scope: !1124)
!1124 = distinct !DILexicalBlock(scope: !1120, file: !3, line: 419, column: 55)
!1125 = !DILocation(line: 421, column: 5, scope: !1124)
!1126 = !DILocation(line: 422, column: 9, scope: !1127)
!1127 = distinct !DILexicalBlock(scope: !1108, file: !3, line: 422, column: 9)
!1128 = !DILocation(line: 422, column: 9, scope: !1127, atomGroup: 3, atomRank: 2)
!1129 = !DILocation(line: 422, column: 9, scope: !1127, atomGroup: 3, atomRank: 1)
!1130 = !DILocation(line: 423, column: 9, scope: !1131)
!1131 = distinct !DILexicalBlock(scope: !1127, file: !3, line: 422, column: 55)
!1132 = !DILocation(line: 424, column: 5, scope: !1131)
!1133 = !DILocation(line: 425, column: 9, scope: !1134)
!1134 = distinct !DILexicalBlock(scope: !1108, file: !3, line: 425, column: 9)
!1135 = !DILocation(line: 425, column: 9, scope: !1134, atomGroup: 4, atomRank: 2)
!1136 = !DILocation(line: 425, column: 9, scope: !1134, atomGroup: 4, atomRank: 1)
!1137 = !DILocation(line: 426, column: 9, scope: !1138)
!1138 = distinct !DILexicalBlock(scope: !1134, file: !3, line: 425, column: 55)
!1139 = !DILocation(line: 427, column: 5, scope: !1138)
!1140 = !DILocation(line: 428, column: 9, scope: !1141)
!1141 = distinct !DILexicalBlock(scope: !1108, file: !3, line: 428, column: 9)
!1142 = !DILocation(line: 428, column: 9, scope: !1141, atomGroup: 5, atomRank: 2)
!1143 = !DILocation(line: 428, column: 9, scope: !1141, atomGroup: 5, atomRank: 1)
!1144 = !DILocation(line: 429, column: 17, scope: !1145, atomGroup: 6, atomRank: 2)
!1145 = distinct !DILexicalBlock(scope: !1141, file: !3, line: 428, column: 56)
!1146 = !DILocation(line: 429, column: 9, scope: !1145, atomGroup: 6, atomRank: 1)
!1147 = !DILocation(line: 434, column: 13, scope: !1148)
!1148 = distinct !DILexicalBlock(scope: !1145, file: !3, line: 429, column: 43)
!1149 = !DILocation(line: 435, column: 13, scope: !1148, atomGroup: 7, atomRank: 1)
!1150 = !DILocation(line: 437, column: 9, scope: !1145)
!1151 = !DILocation(line: 438, column: 5, scope: !1145)
!1152 = !DILocation(line: 439, column: 1, scope: !1108, atomGroup: 8, atomRank: 1)
!1153 = !DISubprogram(name: "BtlObj_SetSubState", scope: !3, file: !3, line: 29, type: !812, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1154 = !DISubprogram(name: "BtlObj_SetEyeFrame", scope: !3, file: !3, line: 27, type: !1155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1155 = !DISubroutineType(types: !1156)
!1156 = !{null, !330, !9}
!1157 = !DISubprogram(name: "BtlObj_GetMouthMode", scope: !3, file: !3, line: 28, type: !1158, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1158 = !DISubroutineType(types: !1159)
!1159 = !{!9, !330}
!1160 = distinct !DISubprogram(name: "BtlFx_UpdateObjEvents", scope: !3, file: !3, line: 442, type: !104, scopeLine: 442, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1161, keyInstructions: true)
!1161 = !{!1162}
!1162 = !DILocalVariable(name: "chr", arg: 1, scope: !1160, file: !3, line: 442, type: !106)
!1163 = !DILocation(line: 0, scope: !1160)
!1164 = !DILocation(line: 443, column: 35, scope: !1160)
!1165 = !DILocation(line: 443, column: 5, scope: !1160)
!1166 = !DILocation(line: 444, column: 1, scope: !1160, atomGroup: 1, atomRank: 1)
!1167 = distinct !DISubprogram(name: "BtlFx_UpdateAll", scope: !3, file: !3, line: 447, type: !104, scopeLine: 447, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1168, keyInstructions: true)
!1168 = !{!1169, !1170}
!1169 = !DILocalVariable(name: "chr", arg: 1, scope: !1167, file: !3, line: 447, type: !106)
!1170 = !DILocalVariable(name: "obj", scope: !1167, file: !3, line: 448, type: !128)
!1171 = !DILocation(line: 0, scope: !1167)
!1172 = !DILocation(line: 448, column: 34, scope: !1167, atomGroup: 1, atomRank: 3)
!1173 = !DILocation(line: 450, column: 5, scope: !1167)
!1174 = !DILocation(line: 451, column: 5, scope: !1167)
!1175 = !DILocation(line: 452, column: 5, scope: !1167)
!1176 = !DILocation(line: 453, column: 5, scope: !1167)
!1177 = !DILocation(line: 454, column: 5, scope: !1167)
!1178 = !DILocation(line: 455, column: 5, scope: !1167)
!1179 = !DILocation(line: 456, column: 5, scope: !1167)
!1180 = !DILocation(line: 457, column: 5, scope: !1167)
!1181 = !DILocation(line: 0, scope: !436, inlinedAt: !1182)
!1182 = distinct !DILocation(line: 458, column: 5, scope: !1167)
!1183 = !DILocation(line: 188, column: 9, scope: !441, inlinedAt: !1182)
!1184 = !DILocation(line: 188, column: 9, scope: !441, inlinedAt: !1182, atomGroup: 1, atomRank: 2)
!1185 = !DILocation(line: 188, column: 9, scope: !441, inlinedAt: !1182, atomGroup: 1, atomRank: 1)
!1186 = !DILocation(line: 189, column: 9, scope: !445, inlinedAt: !1182)
!1187 = !DILocation(line: 190, column: 5, scope: !445, inlinedAt: !1182)
!1188 = !DILocation(line: 191, column: 9, scope: !448, inlinedAt: !1182)
!1189 = !DILocation(line: 191, column: 9, scope: !448, inlinedAt: !1182, atomGroup: 2, atomRank: 2)
!1190 = !DILocation(line: 191, column: 9, scope: !448, inlinedAt: !1182, atomGroup: 2, atomRank: 1)
!1191 = !DILocation(line: 192, column: 9, scope: !452, inlinedAt: !1182)
!1192 = !DILocation(line: 193, column: 5, scope: !452, inlinedAt: !1182)
!1193 = !DILocation(line: 459, column: 5, scope: !1167)
!1194 = !DILocation(line: 460, column: 5, scope: !1167)
!1195 = !DILocation(line: 461, column: 5, scope: !1167)
!1196 = !DILocation(line: 462, column: 5, scope: !1167)
!1197 = !DILocation(line: 463, column: 5, scope: !1167)
!1198 = !DILocation(line: 464, column: 5, scope: !1167)
!1199 = !DILocation(line: 465, column: 5, scope: !1167)
!1200 = !DILocation(line: 466, column: 5, scope: !1167)
!1201 = !DILocation(line: 467, column: 5, scope: !1167)
!1202 = !DILocation(line: 468, column: 5, scope: !1167)
!1203 = !DILocation(line: 469, column: 5, scope: !1167)
!1204 = !DILocation(line: 470, column: 5, scope: !1167)
!1205 = !DILocation(line: 471, column: 5, scope: !1167)
!1206 = !DILocation(line: 472, column: 5, scope: !1167)
!1207 = !DILocation(line: 473, column: 5, scope: !1167)
!1208 = !DILocation(line: 474, column: 5, scope: !1167)
!1209 = !DILocation(line: 475, column: 5, scope: !1167)
!1210 = !DILocation(line: 476, column: 5, scope: !1167)
!1211 = !DILocation(line: 477, column: 5, scope: !1167)
!1212 = !DILocation(line: 478, column: 5, scope: !1167)
!1213 = !DILocation(line: 479, column: 5, scope: !1167)
!1214 = !DILocation(line: 480, column: 5, scope: !1167)
!1215 = !DILocation(line: 481, column: 5, scope: !1167)
!1216 = !DILocation(line: 482, column: 5, scope: !1167)
!1217 = !DILocation(line: 483, column: 5, scope: !1167)
!1218 = !DILocation(line: 0, scope: !814, inlinedAt: !1219)
!1219 = distinct !DILocation(line: 484, column: 5, scope: !1167)
!1220 = !DILocation(line: 308, column: 9, scope: !819, inlinedAt: !1219)
!1221 = !DILocation(line: 308, column: 9, scope: !819, inlinedAt: !1219, atomGroup: 1, atomRank: 2)
!1222 = !DILocation(line: 308, column: 9, scope: !819, inlinedAt: !1219, atomGroup: 1, atomRank: 1)
!1223 = !DILocation(line: 0, scope: !823, inlinedAt: !1224)
!1224 = distinct !DILocation(line: 309, column: 9, scope: !830, inlinedAt: !1219)
!1225 = !DILocation(line: 303, column: 5, scope: !823, inlinedAt: !1224)
!1226 = !DILocation(line: 310, column: 5, scope: !830, inlinedAt: !1219)
!1227 = !DILocation(line: 0, scope: !834, inlinedAt: !1228)
!1228 = distinct !DILocation(line: 485, column: 5, scope: !1167)
!1229 = !DILocation(line: 319, column: 9, scope: !839, inlinedAt: !1228)
!1230 = !DILocation(line: 319, column: 9, scope: !839, inlinedAt: !1228, atomGroup: 1, atomRank: 2)
!1231 = !DILocation(line: 319, column: 9, scope: !839, inlinedAt: !1228, atomGroup: 1, atomRank: 1)
!1232 = !DILocation(line: 0, scope: !843, inlinedAt: !1233)
!1233 = distinct !DILocation(line: 320, column: 9, scope: !848, inlinedAt: !1228)
!1234 = !DILocation(line: 314, column: 5, scope: !843, inlinedAt: !1233)
!1235 = !DILocation(line: 321, column: 5, scope: !848, inlinedAt: !1228)
!1236 = !DILocation(line: 486, column: 5, scope: !1167)
!1237 = !DILocation(line: 487, column: 1, scope: !1167, atomGroup: 2, atomRank: 1)
!1238 = !DISubprogram(name: "BtlFx_UpdateAura", scope: !14, file: !14, line: 226, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1239 = !DISubprogram(name: "BtlFx_UpdateChargeFx", scope: !14, file: !14, line: 227, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1240 = !DISubprogram(name: "BtlChar_SpawnFxBits3C", scope: !3, file: !3, line: 75, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1241 = !DISubprogram(name: "BtlFx_FireKiBlast", scope: !14, file: !14, line: 254, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1242 = !DISubprogram(name: "BtlFx_SpawnHitSparkReq17", scope: !14, file: !14, line: 225, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1243 = !DISubprogram(name: "BtlChar_SpawnFxBits0", scope: !3, file: !3, line: 76, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1244 = !DISubprogram(name: "BtlFx_UpdateObjFlagReq3", scope: !14, file: !14, line: 249, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1245 = !DISubprogram(name: "BtlFx_UpdatePowerUpLook", scope: !14, file: !14, line: 228, type: !335, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1246 = !DISubprogram(name: "BtlFx_SpawnReq6", scope: !14, file: !14, line: 229, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1247 = !DISubprogram(name: "BtlFx_UpdateScreenFilter", scope: !14, file: !14, line: 230, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1248 = !DISubprogram(name: "BtlFx_SpawnBurstReqC", scope: !14, file: !14, line: 231, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1249 = !DISubprogram(name: "BtlFx_SpawnFastMoveFx", scope: !14, file: !14, line: 232, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1250 = !DISubprogram(name: "BtlFx_SpawnSpeedLines", scope: !14, file: !14, line: 233, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1251 = !DISubprogram(name: "BtlFx_SpawnReq18", scope: !14, file: !14, line: 236, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1252 = !DISubprogram(name: "BtlFx_UpdateGroundFx", scope: !14, file: !14, line: 237, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1253 = !DISubprogram(name: "BtlFx_UpdateWaterFx", scope: !14, file: !14, line: 238, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1254 = !DISubprogram(name: "BtlFx_UpdateAimedFxReq28", scope: !14, file: !14, line: 239, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1255 = !DISubprogram(name: "BtlFx_UpdateReq1A", scope: !14, file: !14, line: 240, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1256 = !DISubprogram(name: "BtlFx_UpdateReq38", scope: !14, file: !14, line: 241, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1257 = !DISubprogram(name: "BtlFx_TriggerObjReq1E", scope: !14, file: !14, line: 247, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1258 = !DISubprogram(name: "BtlFx_TriggerObjReq1F", scope: !14, file: !14, line: 248, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1259 = !DISubprogram(name: "BtlFx_SpawnFlashReq2B", scope: !14, file: !14, line: 224, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1260 = !DISubprogram(name: "BtlFx_UpdateObjCmdFlag137", scope: !14, file: !14, line: 251, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1261 = !DISubprogram(name: "BtlFx_UpdateSubStateFlag96", scope: !14, file: !14, line: 252, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1262 = !DISubprogram(name: "BtlFx_UpdateObjFlag80", scope: !14, file: !14, line: 253, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1263 = !DISubprogram(name: "BtlFx_UpdateCharaFx", scope: !14, file: !14, line: 244, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1264 = distinct !DISubprogram(name: "BtlFx_UpdateAfterHits", scope: !3, file: !3, line: 490, type: !104, scopeLine: 490, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1265, keyInstructions: true)
!1265 = !{!1266}
!1266 = !DILocalVariable(name: "chr", arg: 1, scope: !1264, file: !3, line: 490, type: !106)
!1267 = !DILocation(line: 0, scope: !1264)
!1268 = !DILocation(line: 491, column: 5, scope: !1264)
!1269 = !DILocation(line: 492, column: 5, scope: !1264)
!1270 = !DILocation(line: 493, column: 5, scope: !1264)
!1271 = !DILocation(line: 494, column: 5, scope: !1264)
!1272 = !DILocation(line: 495, column: 5, scope: !1264)
!1273 = !DILocation(line: 496, column: 1, scope: !1264, atomGroup: 1, atomRank: 1)
!1274 = !DISubprogram(name: "BtlFx_TriggerObjReq1D", scope: !14, file: !14, line: 246, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1275 = !DISubprogram(name: "BtlChar_SpawnHitFx", scope: !3, file: !3, line: 77, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1276 = !DISubprogram(name: "BtlFx_SpawnFlashReq20", scope: !14, file: !14, line: 223, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1277 = !DISubprogram(name: "BtlFx_SpawnClashFlash", scope: !14, file: !14, line: 245, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1278 = distinct !DISubprogram(name: "BtlFx_UpdatePostScene", scope: !3, file: !3, line: 499, type: !104, scopeLine: 499, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1279, keyInstructions: true)
!1279 = !{!1280}
!1280 = !DILocalVariable(name: "chr", arg: 1, scope: !1278, file: !3, line: 499, type: !106)
!1281 = !DILocation(line: 0, scope: !1278)
!1282 = !DILocation(line: 500, column: 5, scope: !1278)
!1283 = !DILocation(line: 501, column: 5, scope: !1278)
!1284 = !DILocation(line: 502, column: 1, scope: !1278, atomGroup: 1, atomRank: 1)
!1285 = !DISubprogram(name: "BtlFx_SpawnReq37", scope: !14, file: !14, line: 242, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1286 = !DISubprogram(name: "BtlFx_SpawnFlashReq2E", scope: !14, file: !14, line: 243, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1287 = distinct !DISubprogram(name: "BtlFx_UpdateLate", scope: !3, file: !3, line: 505, type: !104, scopeLine: 505, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1288, keyInstructions: true)
!1288 = !{!1289}
!1289 = !DILocalVariable(name: "chr", arg: 1, scope: !1287, file: !3, line: 505, type: !106)
!1290 = !DILocation(line: 0, scope: !1287)
!1291 = !DILocation(line: 506, column: 5, scope: !1287)
!1292 = !DILocation(line: 507, column: 1, scope: !1287, atomGroup: 1, atomRank: 1)
!1293 = !DISubprogram(name: "BtlFx_UpdateOccludedFlag", scope: !14, file: !14, line: 250, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1294 = distinct !DISubprogram(name: "BtlFx_UpdateStageFxRequest", scope: !3, file: !3, line: 510, type: !104, scopeLine: 510, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1295, keyInstructions: true)
!1295 = !{!1296, !1297, !1298, !1303}
!1296 = !DILocalVariable(name: "chr", arg: 1, scope: !1294, file: !3, line: 510, type: !106)
!1297 = !DILocalVariable(name: "on", scope: !1294, file: !3, line: 511, type: !9)
!1298 = !DILocalVariable(name: "__r2l39", scope: !1299, file: !3, line: 515, type: !9)
!1299 = distinct !DILexicalBlock(scope: !1300, file: !3, line: 515, column: 63)
!1300 = distinct !DILexicalBlock(scope: !1301, file: !3, line: 515, column: 13)
!1301 = distinct !DILexicalBlock(scope: !1302, file: !3, line: 513, column: 39)
!1302 = distinct !DILexicalBlock(scope: !1294, file: !3, line: 513, column: 9)
!1303 = !DILocalVariable(name: "__r2l40", scope: !1299, file: !3, line: 515, type: !106)
!1304 = !DILocation(line: 0, scope: !1294)
!1305 = !DILocation(line: 513, column: 9, scope: !1302)
!1306 = !DILocation(line: 513, column: 9, scope: !1302, atomGroup: 1, atomRank: 2)
!1307 = !DILocation(line: 513, column: 9, scope: !1302, atomGroup: 1, atomRank: 1)
!1308 = !DILocation(line: 515, column: 35, scope: !1300)
!1309 = !DILocation(line: 515, column: 14, scope: !1300)
!1310 = !DILocation(line: 515, column: 14, scope: !1300, atomGroup: 3, atomRank: 2)
!1311 = !DILocation(line: 515, column: 59, scope: !1300, atomGroup: 3, atomRank: 1)
!1312 = !DILocation(line: 515, column: 88, scope: !1299, atomGroup: 4, atomRank: 2)
!1313 = !DILocation(line: 0, scope: !1299)
!1314 = !DILocation(line: 515, column: 147, scope: !1299)
!1315 = !DILocation(line: 515, column: 188, scope: !1300, atomGroup: 6, atomRank: 2)
!1316 = !DILocation(line: 515, column: 59, scope: !1300, atomGroup: 6, atomRank: 1)
!1317 = !DILocation(line: 519, column: 13, scope: !1318)
!1318 = distinct !DILexicalBlock(scope: !1319, file: !3, line: 518, column: 17)
!1319 = distinct !DILexicalBlock(scope: !1301, file: !3, line: 518, column: 13)
!1320 = !DILocation(line: 520, column: 9, scope: !1318)
!1321 = !DILocation(line: 522, column: 9, scope: !1322)
!1322 = distinct !DILexicalBlock(scope: !1294, file: !3, line: 522, column: 9)
!1323 = !DILocation(line: 522, column: 9, scope: !1322, atomGroup: 9, atomRank: 2)
!1324 = !DILocation(line: 522, column: 9, scope: !1322, atomGroup: 9, atomRank: 1)
!1325 = !DILocation(line: 523, column: 13, scope: !1326)
!1326 = distinct !DILexicalBlock(scope: !1327, file: !3, line: 523, column: 13)
!1327 = distinct !DILexicalBlock(scope: !1322, file: !3, line: 522, column: 39)
!1328 = !DILocation(line: 523, column: 13, scope: !1326, atomGroup: 10, atomRank: 2)
!1329 = !DILocation(line: 523, column: 13, scope: !1326, atomGroup: 10, atomRank: 1)
!1330 = !DILocation(line: 524, column: 13, scope: !1331)
!1331 = distinct !DILexicalBlock(scope: !1326, file: !3, line: 523, column: 43)
!1332 = !DILocation(line: 525, column: 9, scope: !1331)
!1333 = !DILocation(line: 526, column: 13, scope: !1334)
!1334 = distinct !DILexicalBlock(scope: !1327, file: !3, line: 526, column: 13)
!1335 = !DILocation(line: 526, column: 13, scope: !1334, atomGroup: 11, atomRank: 2)
!1336 = !DILocation(line: 526, column: 13, scope: !1334, atomGroup: 11, atomRank: 1)
!1337 = !DILocation(line: 527, column: 13, scope: !1338)
!1338 = distinct !DILexicalBlock(scope: !1334, file: !3, line: 526, column: 43)
!1339 = !DILocation(line: 528, column: 9, scope: !1338)
!1340 = !DILocation(line: 530, column: 9, scope: !1341)
!1341 = distinct !DILexicalBlock(scope: !1322, file: !3, line: 529, column: 12)
!1342 = !DILocation(line: 532, column: 1, scope: !1294, atomGroup: 12, atomRank: 1)
!1343 = !DISubprogram(name: "BtlChar_TestFxBit", scope: !3, file: !3, line: 20, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1344 = !DILocation(line: 0, scope: !2)
!1345 = !DILocation(line: 541, column: 21, scope: !1346)
!1346 = distinct !DILexicalBlock(scope: !2, file: !3, line: 541, column: 5)
!1347 = !DILocation(line: 541, column: 19, scope: !1346, atomGroup: 78, atomRank: 1)
!1348 = !DILocation(line: 541, column: 5, scope: !2, atomGroup: 79, atomRank: 1)
!1349 = !DILocation(line: 547, column: 21, scope: !1350)
!1350 = distinct !DILexicalBlock(scope: !2, file: !3, line: 547, column: 5)
!1351 = !DILocation(line: 547, column: 19, scope: !1350, atomGroup: 80, atomRank: 1)
!1352 = !DILocation(line: 547, column: 5, scope: !2, atomGroup: 81, atomRank: 1)
!1353 = !DILocation(line: 543, column: 51, scope: !1354)
!1354 = distinct !DILexicalBlock(scope: !1355, file: !3, line: 543, column: 51)
!1355 = distinct !DILexicalBlock(scope: !1356, file: !3, line: 543, column: 9)
!1356 = distinct !DILexicalBlock(scope: !1346, file: !3, line: 541, column: 46)
!1357 = !DILocation(line: 543, column: 51, scope: !1354, atomGroup: 6, atomRank: 2)
!1358 = !DILocation(line: 543, column: 51, scope: !1354, atomGroup: 6, atomRank: 1)
!1359 = !DILocation(line: 545, column: 36, scope: !1356)
!1360 = !DILocation(line: 545, column: 9, scope: !1356)
!1361 = !DILocation(line: 546, column: 5, scope: !1356, atomGroup: 9, atomRank: 1)
!1362 = !DILocation(line: 541, column: 42, scope: !1346, atomGroup: 8, atomRank: 2)
!1363 = !DILocation(line: 541, column: 19, scope: !1346, atomGroup: 4, atomRank: 1)
!1364 = !DILocation(line: 541, column: 5, scope: !2, atomGroup: 5, atomRank: 1)
!1365 = distinct !{!1365, !1366, !1367}
!1366 = !DILocation(line: 541, column: 5, scope: !2)
!1367 = !DILocation(line: 546, column: 5, scope: !2)
!1368 = !DILocation(line: 548, column: 15, scope: !1369, atomGroup: 13, atomRank: 3)
!1369 = distinct !DILexicalBlock(scope: !1350, file: !3, line: 547, column: 46)
!1370 = !DILocation(line: 550, column: 51, scope: !1371)
!1371 = distinct !DILexicalBlock(scope: !1372, file: !3, line: 550, column: 51)
!1372 = distinct !DILexicalBlock(scope: !1369, file: !3, line: 550, column: 9)
!1373 = !DILocation(line: 550, column: 51, scope: !1371, atomGroup: 14, atomRank: 2)
!1374 = !DILocation(line: 550, column: 51, scope: !1371, atomGroup: 14, atomRank: 1)
!1375 = !DILocation(line: 552, column: 16, scope: !1369)
!1376 = !DILocation(line: 552, column: 13, scope: !1369, atomGroup: 16, atomRank: 2)
!1377 = !DILocation(line: 553, column: 17, scope: !1369)
!1378 = !DILocation(line: 553, column: 14, scope: !1369, atomGroup: 17, atomRank: 2)
!1379 = !DILocation(line: 554, column: 5, scope: !1369, atomGroup: 19, atomRank: 1)
!1380 = !DILocation(line: 547, column: 42, scope: !1350, atomGroup: 18, atomRank: 2)
!1381 = !DILocation(line: 547, column: 19, scope: !1350, atomGroup: 11, atomRank: 1)
!1382 = !DILocation(line: 547, column: 5, scope: !2, atomGroup: 12, atomRank: 1)
!1383 = distinct !{!1383, !1384, !1385}
!1384 = !DILocation(line: 547, column: 5, scope: !2)
!1385 = !DILocation(line: 554, column: 5, scope: !2)
!1386 = !DILocation(line: 538, column: 9, scope: !2, atomGroup: 2, atomRank: 1)
!1387 = !DILocation(line: 537, column: 9, scope: !2, atomGroup: 1, atomRank: 1)
!1388 = !DILocation(line: 556, column: 79, scope: !93, atomGroup: 20, atomRank: 2)
!1389 = !DILocation(line: 0, scope: !93)
!1390 = !DILocation(line: 556, column: 101, scope: !1391, atomGroup: 21, atomRank: 2)
!1391 = distinct !DILexicalBlock(scope: !93, file: !3, line: 556, column: 101)
!1392 = !DILocation(line: 556, column: 101, scope: !1391, atomGroup: 21, atomRank: 1)
!1393 = !DILocation(line: 556, column: 114, scope: !1394)
!1394 = distinct !DILexicalBlock(scope: !1391, file: !3, line: 556, column: 108)
!1395 = !DILocation(line: 556, column: 114, scope: !1394, atomGroup: 23, atomRank: 2)
!1396 = !DILocation(line: 556, column: 114, scope: !1394, atomGroup: 23, atomRank: 1)
!1397 = !DILocation(line: 556, column: 141, scope: !1394, atomGroup: 24, atomRank: 1)
!1398 = !DILocation(line: 556, column: 146, scope: !1394)
!1399 = !DILocation(line: 556, column: 154, scope: !93, atomGroup: 25, atomRank: 1)
!1400 = !DILocation(line: 558, column: 9, scope: !1401, atomGroup: 26, atomRank: 2)
!1401 = distinct !DILexicalBlock(scope: !2, file: !3, line: 558, column: 9)
!1402 = !DILocation(line: 558, column: 13, scope: !1401, atomGroup: 26, atomRank: 1)
!1403 = !DILocation(line: 561, column: 14, scope: !1404, atomGroup: 28, atomRank: 1)
!1404 = distinct !DILexicalBlock(scope: !2, file: !3, line: 561, column: 9)
!1405 = !DILocation(line: 564, column: 1, scope: !2, atomGroup: 30, atomRank: 1)
!1406 = !DISubprogram(name: "BtlChar_GetCount", scope: !3, file: !3, line: 79, type: !1407, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1407 = !DISubroutineType(types: !1408)
!1408 = !{!9}
!1409 = !DISubprogram(name: "Port_StorySceneParked", scope: !3, file: !3, line: 543, type: !1410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1410 = !DISubroutineType(types: !1411)
!1411 = !{!11, !11}
!1412 = !DISubprogram(name: "BtlChar_TestPrevFxBit", scope: !3, file: !3, line: 78, type: !396, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1413 = !DISubprogram(name: "Port_StoryActive", scope: !3, file: !3, line: 556, type: !1414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1414 = !DISubroutineType(types: !1415)
!1415 = !{!11}
!1416 = !DISubprogram(name: "StgTint_Start", scope: !3, file: !3, line: 74, type: !1417, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1417 = !DISubroutineType(types: !1418)
!1418 = !{null, !9, !9, !33}
!1419 = distinct !DISubprogram(name: "BtlFx_UpdateRoster", scope: !3, file: !3, line: 567, type: !4, scopeLine: 567, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1420 = !DILocation(line: 568, column: 5, scope: !1419)
!1421 = !DILocation(line: 569, column: 1, scope: !1419, atomGroup: 1, atomRank: 1)
!1422 = distinct !DISubprogram(name: "BtlFxObj_Place", scope: !3, file: !3, line: 572, type: !1423, scopeLine: 572, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1425, keyInstructions: true)
!1423 = !DISubroutineType(types: !1424)
!1424 = !{null, !330, !209, !209}
!1425 = !{!1426, !1427, !1428}
!1426 = !DILocalVariable(name: "obj", arg: 1, scope: !1422, file: !3, line: 572, type: !330)
!1427 = !DILocalVariable(name: "pos", arg: 2, scope: !1422, file: !3, line: 572, type: !209)
!1428 = !DILocalVariable(name: "rot", arg: 3, scope: !1422, file: !3, line: 572, type: !209)
!1429 = !DILocation(line: 0, scope: !1422)
!1430 = !DILocation(line: 573, column: 21, scope: !1422)
!1431 = !DILocation(line: 573, column: 5, scope: !1422)
!1432 = !DILocation(line: 574, column: 21, scope: !1422)
!1433 = !DILocation(line: 574, column: 5, scope: !1422)
!1434 = !DILocation(line: 575, column: 5, scope: !1422)
!1435 = !DILocation(line: 576, column: 1, scope: !1422, atomGroup: 1, atomRank: 1)
!1436 = !DISubprogram(name: "Vec4_Copy", scope: !3, file: !3, line: 11, type: !1437, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1437 = !DISubroutineType(types: !1438)
!1438 = !{null, !209, !209}
!1439 = !DISubprogram(name: "BtlObjXf_Update", scope: !3, file: !3, line: 64, type: !853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1440 = distinct !DISubprogram(name: "BtlPartner_HandleEvents", scope: !3, file: !3, line: 585, type: !1441, scopeLine: 585, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1443, keyInstructions: true)
!1441 = !DISubroutineType(types: !1442)
!1442 = !{null, !330, !106}
!1443 = !{!1444, !1445, !1446, !1447, !1448, !1449, !1450, !1451, !1452, !1456, !1457, !1458, !1460, !1466, !1467, !1468, !1469, !1473, !1474, !1475}
!1444 = !DILocalVariable(name: "obj", arg: 1, scope: !1440, file: !3, line: 585, type: !330)
!1445 = !DILocalVariable(name: "chr", arg: 2, scope: !1440, file: !3, line: 585, type: !106)
!1446 = !DILocalVariable(name: "pos", scope: !1440, file: !3, line: 586, type: !40)
!1447 = !DILocalVariable(name: "arg", scope: !1440, file: !3, line: 587, type: !110)
!1448 = !DILocalVariable(name: "on", scope: !1440, file: !3, line: 588, type: !9)
!1449 = !DILocalVariable(name: "mask", scope: !1440, file: !3, line: 589, type: !9)
!1450 = !DILocalVariable(name: "kind", scope: !1440, file: !3, line: 590, type: !9)
!1451 = !DILocalVariable(name: "sound", scope: !1440, file: !3, line: 591, type: !9)
!1452 = !DILocalVariable(name: "__r2l41", scope: !1453, file: !3, line: 617, type: !209)
!1453 = distinct !DILexicalBlock(scope: !1454, file: !3, line: 617, column: 10)
!1454 = distinct !DILexicalBlock(scope: !1455, file: !3, line: 616, column: 13)
!1455 = distinct !DILexicalBlock(scope: !1440, file: !3, line: 616, column: 9)
!1456 = !DILocalVariable(name: "__r2l42", scope: !1453, file: !3, line: 617, type: !9)
!1457 = !DILocalVariable(name: "__r2l43", scope: !1453, file: !3, line: 617, type: !9)
!1458 = !DILocalVariable(name: "__r2l44", scope: !1459, file: !3, line: 628, type: !106)
!1459 = distinct !DILexicalBlock(scope: !1454, file: !3, line: 628, column: 10)
!1460 = !DILocalVariable(name: "__r2l45", scope: !1461, file: !3, line: 676, type: !34)
!1461 = distinct !DILexicalBlock(scope: !1462, file: !3, line: 676, column: 14)
!1462 = distinct !DILexicalBlock(scope: !1463, file: !3, line: 675, column: 48)
!1463 = distinct !DILexicalBlock(scope: !1464, file: !3, line: 675, column: 13)
!1464 = distinct !DILexicalBlock(scope: !1465, file: !3, line: 674, column: 18)
!1465 = distinct !DILexicalBlock(scope: !1440, file: !3, line: 674, column: 9)
!1466 = !DILocalVariable(name: "__r2l46", scope: !1461, file: !3, line: 676, type: !34)
!1467 = !DILocalVariable(name: "__r2l47", scope: !1461, file: !3, line: 676, type: !11)
!1468 = !DILocalVariable(name: "__r2l48", scope: !1461, file: !3, line: 676, type: !209)
!1469 = !DILocalVariable(name: "__r2l49", scope: !1470, file: !3, line: 680, type: !34)
!1470 = distinct !DILexicalBlock(scope: !1471, file: !3, line: 680, column: 14)
!1471 = distinct !DILexicalBlock(scope: !1472, file: !3, line: 679, column: 54)
!1472 = distinct !DILexicalBlock(scope: !1464, file: !3, line: 679, column: 13)
!1473 = !DILocalVariable(name: "__r2l50", scope: !1470, file: !3, line: 680, type: !34)
!1474 = !DILocalVariable(name: "__r2l51", scope: !1470, file: !3, line: 680, type: !11)
!1475 = !DILocalVariable(name: "__r2l52", scope: !1470, file: !3, line: 680, type: !209)
!1476 = distinct !DIAssignID()
!1477 = !DILocation(line: 0, scope: !1440)
!1478 = distinct !DIAssignID()
!1479 = !DILocation(line: 586, column: 5, scope: !1440)
!1480 = !DILocation(line: 587, column: 5, scope: !1440)
!1481 = !DILocation(line: 593, column: 32, scope: !1440)
!1482 = !DILocation(line: 593, column: 5, scope: !1440)
!1483 = !DILocation(line: 594, column: 9, scope: !1484)
!1484 = distinct !DILexicalBlock(scope: !1440, file: !3, line: 594, column: 9)
!1485 = !DILocation(line: 594, column: 9, scope: !1484, atomGroup: 1, atomRank: 2)
!1486 = !DILocation(line: 594, column: 9, scope: !1484, atomGroup: 1, atomRank: 1)
!1487 = !DILocation(line: 595, column: 14, scope: !1488)
!1488 = distinct !DILexicalBlock(scope: !1484, file: !3, line: 594, column: 47)
!1489 = !DILocation(line: 595, column: 20, scope: !1488)
!1490 = !DILocation(line: 595, column: 20, scope: !1488, atomGroup: 2, atomRank: 2)
!1491 = !DILocation(line: 595, column: 20, scope: !1488, atomGroup: 2, atomRank: 1)
!1492 = !DILocation(line: 596, column: 5, scope: !1488)
!1493 = !DILocation(line: 597, column: 9, scope: !1494)
!1494 = distinct !DILexicalBlock(scope: !1440, file: !3, line: 597, column: 9)
!1495 = !DILocation(line: 597, column: 9, scope: !1494, atomGroup: 3, atomRank: 2)
!1496 = !DILocation(line: 597, column: 9, scope: !1494, atomGroup: 3, atomRank: 1)
!1497 = !DILocation(line: 598, column: 14, scope: !1498)
!1498 = distinct !DILexicalBlock(scope: !1494, file: !3, line: 597, column: 47)
!1499 = !DILocation(line: 598, column: 20, scope: !1498)
!1500 = !DILocation(line: 598, column: 20, scope: !1498, atomGroup: 4, atomRank: 2)
!1501 = !DILocation(line: 598, column: 20, scope: !1498, atomGroup: 4, atomRank: 1)
!1502 = !DILocation(line: 599, column: 5, scope: !1498)
!1503 = !DILocation(line: 604, column: 9, scope: !1504)
!1504 = distinct !DILexicalBlock(scope: !1440, file: !3, line: 604, column: 9)
!1505 = !DILocation(line: 604, column: 9, scope: !1504, atomGroup: 9, atomRank: 2)
!1506 = !DILocation(line: 604, column: 9, scope: !1504, atomGroup: 9, atomRank: 1)
!1507 = !DILocation(line: 607, column: 17, scope: !1508)
!1508 = distinct !DILexicalBlock(scope: !1504, file: !3, line: 604, column: 43)
!1509 = !DILocation(line: 607, column: 37, scope: !1508, atomGroup: 12, atomRank: 2)
!1510 = !DILocation(line: 609, column: 5, scope: !1508)
!1511 = !DILocation(line: 610, column: 9, scope: !1512)
!1512 = distinct !DILexicalBlock(scope: !1440, file: !3, line: 610, column: 9)
!1513 = !DILocation(line: 610, column: 9, scope: !1512, atomGroup: 14, atomRank: 1)
!1514 = !DILocation(line: 610, column: 9, scope: !1512, atomGroup: 14, atomRank: 2)
!1515 = !DILocation(line: 0, scope: !1453)
!1516 = !DILocation(line: 617, column: 91, scope: !1453)
!1517 = !DILocation(line: 617, column: 69, scope: !1453, atomGroup: 21, atomRank: 2)
!1518 = !DILocation(line: 617, column: 156, scope: !1453, atomGroup: 22, atomRank: 2)
!1519 = !DILocation(line: 617, column: 161, scope: !1453)
!1520 = !DILocation(line: 618, column: 17, scope: !1454)
!1521 = !DILocation(line: 618, column: 19, scope: !1454, atomGroup: 23, atomRank: 1)
!1522 = distinct !DIAssignID()
!1523 = !DILocation(line: 619, column: 41, scope: !1454)
!1524 = !DILocation(line: 619, column: 22, scope: !1454, atomGroup: 24, atomRank: 2)
!1525 = !DILocation(line: 619, column: 13, scope: !1454)
!1526 = !DILocation(line: 619, column: 20, scope: !1454, atomGroup: 24, atomRank: 1)
!1527 = distinct !DIAssignID()
!1528 = !DILocation(line: 620, column: 18, scope: !1454)
!1529 = !DILocation(line: 620, column: 20, scope: !1454, atomGroup: 25, atomRank: 1)
!1530 = distinct !DIAssignID()
!1531 = !DILocation(line: 621, column: 41, scope: !1454)
!1532 = !DILocation(line: 621, column: 22, scope: !1454, atomGroup: 26, atomRank: 2)
!1533 = !DILocation(line: 621, column: 18, scope: !1454)
!1534 = !DILocation(line: 621, column: 20, scope: !1454, atomGroup: 26, atomRank: 1)
!1535 = distinct !DIAssignID()
!1536 = !DILocation(line: 622, column: 13, scope: !1454)
!1537 = !DILocation(line: 622, column: 18, scope: !1454, atomGroup: 27, atomRank: 1)
!1538 = distinct !DIAssignID()
!1539 = !DILocation(line: 623, column: 26, scope: !1454, atomGroup: 28, atomRank: 2)
!1540 = !DILocation(line: 623, column: 13, scope: !1454)
!1541 = !DILocation(line: 623, column: 19, scope: !1454, atomGroup: 28, atomRank: 1)
!1542 = distinct !DIAssignID()
!1543 = !DILocation(line: 624, column: 18, scope: !1454)
!1544 = !DILocation(line: 624, column: 20, scope: !1454, atomGroup: 29, atomRank: 1)
!1545 = distinct !DIAssignID()
!1546 = !DILocation(line: 625, column: 13, scope: !1454)
!1547 = !DILocation(line: 625, column: 19, scope: !1454, atomGroup: 30, atomRank: 1)
!1548 = distinct !DIAssignID()
!1549 = !DILocation(line: 626, column: 9, scope: !1454)
!1550 = !DILocation(line: 627, column: 9, scope: !1454)
!1551 = !DILocation(line: 628, column: 47, scope: !1459)
!1552 = !DILocation(line: 628, column: 35, scope: !1459, atomGroup: 31, atomRank: 2)
!1553 = !DILocation(line: 0, scope: !1459)
!1554 = !DILocation(line: 628, column: 72, scope: !1459)
!1555 = !DILocation(line: 629, column: 5, scope: !1454)
!1556 = !DILocation(line: 630, column: 5, scope: !1440)
!1557 = !DILocation(line: 631, column: 5, scope: !1440)
!1558 = !DILocation(line: 633, column: 11, scope: !1559)
!1559 = distinct !DILexicalBlock(scope: !1440, file: !3, line: 633, column: 9)
!1560 = !DILocation(line: 633, column: 22, scope: !1559)
!1561 = !DILocation(line: 633, column: 28, scope: !1559)
!1562 = !DILocation(line: 633, column: 28, scope: !1559, atomGroup: 33, atomRank: 2)
!1563 = !DILocation(line: 633, column: 9, scope: !1559, atomGroup: 33, atomRank: 1)
!1564 = !DILocation(line: 639, column: 9, scope: !1565)
!1565 = distinct !DILexicalBlock(scope: !1440, file: !3, line: 639, column: 9)
!1566 = !DILocation(line: 639, column: 9, scope: !1565, atomGroup: 38, atomRank: 2)
!1567 = !DILocation(line: 639, column: 9, scope: !1565, atomGroup: 38, atomRank: 1)
!1568 = !DILocation(line: 641, column: 14, scope: !1569)
!1569 = distinct !DILexicalBlock(scope: !1570, file: !3, line: 641, column: 13)
!1570 = distinct !DILexicalBlock(scope: !1565, file: !3, line: 639, column: 39)
!1571 = !DILocation(line: 641, column: 14, scope: !1569, atomGroup: 40, atomRank: 2)
!1572 = !DILocation(line: 641, column: 13, scope: !1569, atomGroup: 40, atomRank: 1)
!1573 = !DILocation(line: 644, column: 13, scope: !1574)
!1574 = distinct !DILexicalBlock(scope: !1570, file: !3, line: 644, column: 13)
!1575 = !DILocation(line: 644, column: 13, scope: !1574, atomGroup: 42, atomRank: 2)
!1576 = !DILocation(line: 644, column: 13, scope: !1574, atomGroup: 42, atomRank: 1)
!1577 = !DILocation(line: 647, column: 13, scope: !1578)
!1578 = distinct !DILexicalBlock(scope: !1570, file: !3, line: 647, column: 13)
!1579 = !DILocation(line: 647, column: 13, scope: !1578, atomGroup: 44, atomRank: 2)
!1580 = !DILocation(line: 647, column: 13, scope: !1578, atomGroup: 44, atomRank: 1)
!1581 = !DILocation(line: 651, column: 9, scope: !1582)
!1582 = distinct !DILexicalBlock(scope: !1440, file: !3, line: 651, column: 9)
!1583 = !DILocation(line: 651, column: 9, scope: !1582, atomGroup: 46, atomRank: 2)
!1584 = !DILocation(line: 651, column: 9, scope: !1582, atomGroup: 46, atomRank: 1)
!1585 = !DILocation(line: 652, column: 13, scope: !1586)
!1586 = distinct !DILexicalBlock(scope: !1587, file: !3, line: 652, column: 13)
!1587 = distinct !DILexicalBlock(scope: !1582, file: !3, line: 651, column: 39)
!1588 = !DILocation(line: 652, column: 13, scope: !1586, atomGroup: 47, atomRank: 2)
!1589 = !DILocation(line: 652, column: 13, scope: !1586, atomGroup: 47, atomRank: 1)
!1590 = !DILocation(line: 658, column: 52, scope: !1591)
!1591 = distinct !DILexicalBlock(scope: !1592, file: !3, line: 657, column: 20)
!1592 = distinct !DILexicalBlock(scope: !1440, file: !3, line: 657, column: 9)
!1593 = !DILocation(line: 658, column: 58, scope: !1591)
!1594 = !DILocation(line: 658, column: 45, scope: !1591)
!1595 = !DILocation(line: 658, column: 64, scope: !1591)
!1596 = !DILocation(line: 658, column: 9, scope: !1591)
!1597 = !DILocation(line: 660, column: 14, scope: !1598, atomGroup: 83, atomRank: 1)
!1598 = distinct !DILexicalBlock(scope: !1440, file: !3, line: 660, column: 9)
!1599 = !DILocation(line: 660, column: 14, scope: !1598, atomGroup: 51, atomRank: 2)
!1600 = !DILocation(line: 660, column: 14, scope: !1598, atomGroup: 51, atomRank: 1)
!1601 = !DILocation(line: 661, column: 9, scope: !1602)
!1602 = distinct !DILexicalBlock(scope: !1598, file: !3, line: 660, column: 20)
!1603 = !DILocation(line: 662, column: 5, scope: !1602)
!1604 = !DILocation(line: 663, column: 13, scope: !1440, atomGroup: 52, atomRank: 2)
!1605 = !DILocation(line: 663, column: 5, scope: !1440, atomGroup: 52, atomRank: 1)
!1606 = !DILocation(line: 675, column: 13, scope: !1463)
!1607 = !DILocation(line: 675, column: 13, scope: !1463, atomGroup: 60, atomRank: 2)
!1608 = !DILocation(line: 675, column: 13, scope: !1463, atomGroup: 60, atomRank: 1)
!1609 = !DILocation(line: 0, scope: !1461)
!1610 = !DILocation(line: 676, column: 126, scope: !1461)
!1611 = !DILocation(line: 676, column: 125, scope: !1461)
!1612 = !DILocation(line: 676, column: 151, scope: !1461)
!1613 = !DILocation(line: 676, column: 123, scope: !1461)
!1614 = !DILocation(line: 676, column: 157, scope: !1461, atomGroup: 63, atomRank: 2)
!1615 = !DILocation(line: 676, column: 194, scope: !1461)
!1616 = !DILocation(line: 677, column: 13, scope: !1462)
!1617 = !DILocation(line: 678, column: 9, scope: !1462)
!1618 = !DILocation(line: 679, column: 13, scope: !1472)
!1619 = !DILocation(line: 679, column: 13, scope: !1472, atomGroup: 65, atomRank: 2)
!1620 = !DILocation(line: 679, column: 13, scope: !1472, atomGroup: 65, atomRank: 1)
!1621 = !DILocation(line: 0, scope: !1470)
!1622 = !DILocation(line: 680, column: 132, scope: !1470)
!1623 = !DILocation(line: 680, column: 131, scope: !1470)
!1624 = !DILocation(line: 680, column: 157, scope: !1470)
!1625 = !DILocation(line: 680, column: 129, scope: !1470)
!1626 = !DILocation(line: 680, column: 123, scope: !1470)
!1627 = !DILocation(line: 680, column: 164, scope: !1470, atomGroup: 68, atomRank: 2)
!1628 = !DILocation(line: 680, column: 200, scope: !1470)
!1629 = !DILocation(line: 681, column: 43, scope: !1471)
!1630 = !DILocation(line: 681, column: 13, scope: !1471)
!1631 = !DILocation(line: 682, column: 9, scope: !1471)
!1632 = !DILocation(line: 684, column: 1, scope: !1440)
!1633 = !DILocation(line: 684, column: 1, scope: !1440, atomGroup: 70, atomRank: 1)
!1634 = !DISubprogram(name: "BtlMember_GetActive", scope: !3, file: !3, line: 26, type: !1635, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1635 = !DISubroutineType(types: !1636)
!1636 = !{!1637, !106}
!1637 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !9, size: 64)
!1638 = distinct !DISubprogram(name: "BtlPartner_Attach", scope: !3, file: !3, line: 692, type: !1639, scopeLine: 692, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1641, keyInstructions: true)
!1639 = !DISubroutineType(types: !1640)
!1640 = !{null, !106, !9, !9}
!1641 = !{!1642, !1643, !1644, !1645}
!1642 = !DILocalVariable(name: "chr", arg: 1, scope: !1638, file: !3, line: 692, type: !106)
!1643 = !DILocalVariable(name: "res", arg: 2, scope: !1638, file: !3, line: 692, type: !9)
!1644 = !DILocalVariable(name: "objId", arg: 3, scope: !1638, file: !3, line: 692, type: !9)
!1645 = !DILocalVariable(name: "p", scope: !1638, file: !3, line: 693, type: !710)
!1646 = !DILocation(line: 0, scope: !1638)
!1647 = !DILocation(line: 693, column: 42, scope: !1638, atomGroup: 1, atomRank: 3)
!1648 = !DILocation(line: 693, column: 36, scope: !1638, atomGroup: 1, atomRank: 2)
!1649 = !DILocation(line: 695, column: 13, scope: !1650)
!1650 = distinct !DILexicalBlock(scope: !1638, file: !3, line: 695, column: 9)
!1651 = !DILocation(line: 695, column: 10, scope: !1650, atomGroup: 2, atomRank: 2)
!1652 = !DILocation(line: 695, column: 9, scope: !1650, atomGroup: 2, atomRank: 1)
!1653 = !DILocation(line: 696, column: 12, scope: !1654)
!1654 = distinct !DILexicalBlock(scope: !1650, file: !3, line: 695, column: 21)
!1655 = !DILocation(line: 696, column: 16, scope: !1654, atomGroup: 3, atomRank: 1)
!1656 = !DILocation(line: 697, column: 12, scope: !1654)
!1657 = !DILocation(line: 697, column: 18, scope: !1654, atomGroup: 4, atomRank: 1)
!1658 = !DILocation(line: 698, column: 19, scope: !1654, atomGroup: 5, atomRank: 1)
!1659 = !DILocation(line: 699, column: 5, scope: !1654)
!1660 = !DILocation(line: 700, column: 1, scope: !1638, atomGroup: 6, atomRank: 1)
!1661 = distinct !DISubprogram(name: "Port_StorySbcRetainedOwner", scope: !3, file: !3, line: 706, type: !1414, scopeLine: 706, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, keyInstructions: true)
!1662 = !DILocation(line: 706, column: 45, scope: !1661, atomGroup: 1, atomRank: 2)
!1663 = !DILocation(line: 706, column: 38, scope: !1661, atomGroup: 1, atomRank: 1)
!1664 = distinct !DISubprogram(name: "Port_StorySbcReleaseRetained", scope: !3, file: !3, line: 707, type: !4, scopeLine: 707, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1665, keyInstructions: true)
!1665 = !{!1666, !1667}
!1666 = !DILocalVariable(name: "owner", scope: !1664, file: !3, line: 708, type: !11)
!1667 = !DILocalVariable(name: "c", scope: !1668, file: !3, line: 710, type: !12)
!1668 = distinct !DILexicalBlock(scope: !1669, file: !3, line: 710, column: 14)
!1669 = distinct !DILexicalBlock(scope: !1664, file: !3, line: 710, column: 5)
!1670 = !DILocation(line: 708, column: 12, scope: !1664, atomGroup: 1, atomRank: 2)
!1671 = !DILocation(line: 0, scope: !1664)
!1672 = !DILocation(line: 709, column: 19, scope: !1664, atomGroup: 2, atomRank: 1)
!1673 = !DILocation(line: 709, column: 41, scope: !1664, atomGroup: 3, atomRank: 1)
!1674 = !DILocation(line: 710, column: 10, scope: !1669, atomGroup: 4, atomRank: 2)
!1675 = !DILocation(line: 710, column: 10, scope: !1669, atomGroup: 4, atomRank: 1)
!1676 = !DILocation(line: 710, column: 39, scope: !1668, atomGroup: 5, atomRank: 3)
!1677 = !DILocation(line: 710, column: 39, scope: !1668, atomGroup: 5, atomRank: 2)
!1678 = !DILocation(line: 0, scope: !1668)
!1679 = !DILocation(line: 710, column: 61, scope: !1680, atomGroup: 6, atomRank: 2)
!1680 = distinct !DILexicalBlock(scope: !1668, file: !3, line: 710, column: 61)
!1681 = !DILocation(line: 710, column: 61, scope: !1680, atomGroup: 6, atomRank: 1)
!1682 = !DILocalVariable(name: "chr", arg: 1, scope: !1683, file: !3, line: 715, type: !106)
!1683 = distinct !DISubprogram(name: "BtlPartner_Release", scope: !3, file: !3, line: 715, type: !104, scopeLine: 715, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1684, keyInstructions: true)
!1684 = !{!1682, !1685}
!1685 = !DILocalVariable(name: "p", scope: !1683, file: !3, line: 716, type: !710)
!1686 = !DILocation(line: 0, scope: !1683, inlinedAt: !1687)
!1687 = distinct !DILocation(line: 710, column: 63, scope: !1680)
!1688 = !DILocation(line: 716, column: 42, scope: !1683, inlinedAt: !1687, atomGroup: 1, atomRank: 3)
!1689 = !DILocation(line: 716, column: 36, scope: !1683, inlinedAt: !1687, atomGroup: 1, atomRank: 2)
!1690 = !DILocation(line: 719, column: 12, scope: !1691, inlinedAt: !1687)
!1691 = distinct !DILexicalBlock(scope: !1692, file: !3, line: 719, column: 9)
!1692 = distinct !DILexicalBlock(scope: !1683, file: !3, line: 718, column: 5)
!1693 = !DILocation(line: 719, column: 9, scope: !1691, inlinedAt: !1687, atomGroup: 2, atomRank: 2)
!1694 = !DILocation(line: 719, column: 18, scope: !1691, inlinedAt: !1687, atomGroup: 2, atomRank: 1)
!1695 = !DILocation(line: 719, column: 47, scope: !1691, inlinedAt: !1687)
!1696 = !DILocation(line: 719, column: 55, scope: !1691, inlinedAt: !1687)
!1697 = !DILocation(line: 719, column: 53, scope: !1691, inlinedAt: !1687, atomGroup: 4, atomRank: 2)
!1698 = !DILocation(line: 719, column: 72, scope: !1691, inlinedAt: !1687, atomGroup: 4, atomRank: 1)
!1699 = !DILocation(line: 719, column: 87, scope: !1691, inlinedAt: !1687)
!1700 = !DILocation(line: 719, column: 85, scope: !1691, inlinedAt: !1687, atomGroup: 5, atomRank: 2)
!1701 = !DILocation(line: 719, column: 39, scope: !1691, inlinedAt: !1687, atomGroup: 5, atomRank: 1)
!1702 = !DILocation(line: 720, column: 31, scope: !1703, inlinedAt: !1687, atomGroup: 6, atomRank: 2)
!1703 = distinct !DILexicalBlock(scope: !1691, file: !3, line: 719, column: 114)
!1704 = !DILocation(line: 720, column: 25, scope: !1703, inlinedAt: !1687, atomGroup: 6, atomRank: 1)
!1705 = !DILocation(line: 720, column: 38, scope: !1703, inlinedAt: !1687, atomGroup: 7, atomRank: 1)
!1706 = !DILocation(line: 724, column: 12, scope: !1707, inlinedAt: !1687)
!1707 = distinct !DILexicalBlock(scope: !1683, file: !3, line: 724, column: 9)
!1708 = !DILocation(line: 724, column: 9, scope: !1707, inlinedAt: !1687, atomGroup: 8, atomRank: 2)
!1709 = !DILocation(line: 724, column: 9, scope: !1707, inlinedAt: !1687, atomGroup: 8, atomRank: 1)
!1710 = !DILocation(line: 725, column: 27, scope: !1711, inlinedAt: !1687)
!1711 = distinct !DILexicalBlock(scope: !1707, file: !3, line: 724, column: 20)
!1712 = !DILocation(line: 725, column: 9, scope: !1711, inlinedAt: !1687)
!1713 = !DILocation(line: 726, column: 24, scope: !1711, inlinedAt: !1687)
!1714 = !DILocation(line: 726, column: 9, scope: !1711, inlinedAt: !1687)
!1715 = !DILocation(line: 727, column: 16, scope: !1711, inlinedAt: !1687, atomGroup: 9, atomRank: 1)
!1716 = !DILocation(line: 728, column: 18, scope: !1711, inlinedAt: !1687, atomGroup: 10, atomRank: 1)
!1717 = !DILocation(line: 729, column: 19, scope: !1711, inlinedAt: !1687, atomGroup: 11, atomRank: 1)
!1718 = !DILocation(line: 730, column: 5, scope: !1711, inlinedAt: !1687)
!1719 = !DILocation(line: 711, column: 20, scope: !1664, atomGroup: 7, atomRank: 1)
!1720 = !DILocation(line: 712, column: 1, scope: !1664, atomGroup: 8, atomRank: 1)
!1721 = !DILocation(line: 0, scope: !1683)
!1722 = !DILocation(line: 716, column: 42, scope: !1683, atomGroup: 1, atomRank: 3)
!1723 = !DILocation(line: 716, column: 36, scope: !1683, atomGroup: 1, atomRank: 2)
!1724 = !DILocation(line: 719, column: 12, scope: !1691)
!1725 = !DILocation(line: 719, column: 9, scope: !1691, atomGroup: 2, atomRank: 2)
!1726 = !DILocation(line: 719, column: 18, scope: !1691, atomGroup: 2, atomRank: 1)
!1727 = !DILocation(line: 719, column: 47, scope: !1691)
!1728 = !DILocation(line: 719, column: 55, scope: !1691)
!1729 = !DILocation(line: 719, column: 53, scope: !1691, atomGroup: 4, atomRank: 2)
!1730 = !DILocation(line: 719, column: 72, scope: !1691, atomGroup: 4, atomRank: 1)
!1731 = !DILocation(line: 719, column: 87, scope: !1691)
!1732 = !DILocation(line: 719, column: 85, scope: !1691, atomGroup: 5, atomRank: 2)
!1733 = !DILocation(line: 719, column: 39, scope: !1691, atomGroup: 5, atomRank: 1)
!1734 = !DILocation(line: 720, column: 31, scope: !1703, atomGroup: 6, atomRank: 2)
!1735 = !DILocation(line: 720, column: 25, scope: !1703, atomGroup: 6, atomRank: 1)
!1736 = !DILocation(line: 720, column: 38, scope: !1703, atomGroup: 7, atomRank: 1)
!1737 = !DILocation(line: 724, column: 12, scope: !1707)
!1738 = !DILocation(line: 724, column: 9, scope: !1707, atomGroup: 8, atomRank: 2)
!1739 = !DILocation(line: 724, column: 9, scope: !1707, atomGroup: 8, atomRank: 1)
!1740 = !DILocation(line: 725, column: 27, scope: !1711)
!1741 = !DILocation(line: 725, column: 9, scope: !1711)
!1742 = !DILocation(line: 726, column: 24, scope: !1711)
!1743 = !DILocation(line: 726, column: 9, scope: !1711)
!1744 = !DILocation(line: 727, column: 16, scope: !1711, atomGroup: 9, atomRank: 1)
!1745 = !DILocation(line: 728, column: 18, scope: !1711, atomGroup: 10, atomRank: 1)
!1746 = !DILocation(line: 729, column: 19, scope: !1711, atomGroup: 11, atomRank: 1)
!1747 = !DILocation(line: 730, column: 5, scope: !1711)
!1748 = !DILocation(line: 731, column: 1, scope: !1683, atomGroup: 12, atomRank: 1)
!1749 = !DISubprogram(name: "Port_StorySbcMovieOwner", scope: !3, file: !3, line: 718, type: !1414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1750 = !DISubprogram(name: "BtlObj_Destroy", scope: !3, file: !3, line: 81, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1751 = !DISubprogram(name: "BtlRes_Free", scope: !3, file: !3, line: 82, type: !1752, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1752 = !DISubroutineType(types: !1753)
!1753 = !{null, !9}
!1754 = distinct !DISubprogram(name: "BtlPartner_Update", scope: !3, file: !3, line: 796, type: !104, scopeLine: 796, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1755, keyInstructions: true)
!1755 = !{!1756, !1757, !1758, !1759, !1760, !1762}
!1756 = !DILocalVariable(name: "chr", arg: 1, scope: !1754, file: !3, line: 796, type: !106)
!1757 = !DILocalVariable(name: "p", scope: !1754, file: !3, line: 797, type: !710)
!1758 = !DILocalVariable(name: "obj", scope: !1754, file: !3, line: 798, type: !128)
!1759 = !DILocalVariable(name: "partner", scope: !1754, file: !3, line: 799, type: !128)
!1760 = !DILocalVariable(name: "pos", scope: !1754, file: !3, line: 800, type: !1761)
!1761 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !40, size: 32)
!1762 = !DILocalVariable(name: "beside", scope: !1763, file: !3, line: 812, type: !40)
!1763 = distinct !DILexicalBlock(scope: !1764, file: !3, line: 811, column: 77)
!1764 = distinct !DILexicalBlock(scope: !1765, file: !3, line: 811, column: 13)
!1765 = distinct !DILexicalBlock(scope: !1766, file: !3, line: 806, column: 20)
!1766 = distinct !DILexicalBlock(scope: !1754, file: !3, line: 806, column: 9)
!1767 = distinct !DIAssignID()
!1768 = !DILocation(line: 0, scope: !1763)
!1769 = !DILocation(line: 0, scope: !1754)
!1770 = !DILocation(line: 797, column: 42, scope: !1754, atomGroup: 1, atomRank: 3)
!1771 = !DILocation(line: 797, column: 36, scope: !1754, atomGroup: 1, atomRank: 2)
!1772 = !DILocalVariable(name: "chr", arg: 1, scope: !1773, file: !3, line: 748, type: !106)
!1773 = distinct !DISubprogram(name: "Port_ThirdBody", scope: !3, file: !3, line: 748, type: !104, scopeLine: 748, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1774, keyInstructions: true)
!1774 = !{!1772, !1775, !1776, !1777}
!1775 = !DILocalVariable(name: "p", scope: !1773, file: !3, line: 749, type: !710)
!1776 = !DILocalVariable(name: "chara", scope: !1773, file: !3, line: 750, type: !9)
!1777 = !DILocalVariable(name: "body", scope: !1778, file: !3, line: 788, type: !128)
!1778 = distinct !DILexicalBlock(scope: !1779, file: !3, line: 785, column: 40)
!1779 = distinct !DILexicalBlock(scope: !1773, file: !3, line: 785, column: 9)
!1780 = !DILocation(line: 0, scope: !1773, inlinedAt: !1781)
!1781 = distinct !DILocation(line: 803, column: 5, scope: !1754)
!1782 = !DILocation(line: 750, column: 17, scope: !1773, inlinedAt: !1781, atomGroup: 2, atomRank: 2)
!1783 = !DILocation(line: 752, column: 15, scope: !1784, inlinedAt: !1781, atomGroup: 3, atomRank: 2)
!1784 = distinct !DILexicalBlock(scope: !1773, file: !3, line: 752, column: 9)
!1785 = !DILocation(line: 752, column: 19, scope: !1784, inlinedAt: !1781, atomGroup: 3, atomRank: 1)
!1786 = !DILocation(line: 752, column: 27, scope: !1784, inlinedAt: !1781)
!1787 = !DILocation(line: 752, column: 34, scope: !1784, inlinedAt: !1781, atomGroup: 4, atomRank: 2)
!1788 = !DILocation(line: 752, column: 19, scope: !1784, inlinedAt: !1781, atomGroup: 4, atomRank: 1)
!1789 = !DILocation(line: 755, column: 9, scope: !1790, inlinedAt: !1781)
!1790 = distinct !DILexicalBlock(scope: !1773, file: !3, line: 755, column: 9)
!1791 = !DILocation(line: 755, column: 26, scope: !1790, inlinedAt: !1781, atomGroup: 6, atomRank: 1)
!1792 = !DILocation(line: 755, column: 33, scope: !1790, inlinedAt: !1781)
!1793 = !DILocation(line: 755, column: 30, scope: !1790, inlinedAt: !1781, atomGroup: 7, atomRank: 2)
!1794 = !DILocation(line: 755, column: 26, scope: !1790, inlinedAt: !1781, atomGroup: 7, atomRank: 1)
!1795 = !DILocation(line: 756, column: 21, scope: !1796, inlinedAt: !1781, atomGroup: 8, atomRank: 1)
!1796 = distinct !DILexicalBlock(scope: !1790, file: !3, line: 755, column: 41)
!1797 = !DILocation(line: 761, column: 13, scope: !1798, inlinedAt: !1781, atomGroup: 86, atomRank: 1)
!1798 = distinct !DILexicalBlock(scope: !1799, file: !3, line: 761, column: 13)
!1799 = distinct !DILexicalBlock(scope: !1773, file: !3, line: 759, column: 26)
!1800 = !DILocation(line: 761, column: 26, scope: !1798, inlinedAt: !1781, atomGroup: 87, atomRank: 1)
!1801 = !DILocation(line: 761, column: 13, scope: !1798, inlinedAt: !1781)
!1802 = !DILocation(line: 761, column: 13, scope: !1798, inlinedAt: !1781, atomGroup: 11, atomRank: 2)
!1803 = !DILocation(line: 761, column: 13, scope: !1798, inlinedAt: !1781, atomGroup: 11, atomRank: 1)
!1804 = !DILocation(line: 761, column: 26, scope: !1798, inlinedAt: !1781, atomGroup: 12, atomRank: 2)
!1805 = !DILocation(line: 761, column: 26, scope: !1798, inlinedAt: !1781, atomGroup: 12, atomRank: 1)
!1806 = !DILocation(line: 762, column: 13, scope: !1807, inlinedAt: !1781)
!1807 = distinct !DILexicalBlock(scope: !1798, file: !3, line: 761, column: 32)
!1808 = !DILocation(line: 763, column: 25, scope: !1807, inlinedAt: !1781, atomGroup: 13, atomRank: 1)
!1809 = !DILocation(line: 764, column: 9, scope: !1807, inlinedAt: !1781)
!1810 = !DILocation(line: 767, column: 13, scope: !1811, inlinedAt: !1781)
!1811 = distinct !DILexicalBlock(scope: !1799, file: !3, line: 767, column: 13)
!1812 = !DILocation(line: 767, column: 13, scope: !1811, inlinedAt: !1781, atomGroup: 15, atomRank: 2)
!1813 = !DILocation(line: 767, column: 13, scope: !1811, inlinedAt: !1781, atomGroup: 15, atomRank: 1)
!1814 = !DILocation(line: 768, column: 13, scope: !1815, inlinedAt: !1781)
!1815 = distinct !DILexicalBlock(scope: !1811, file: !3, line: 767, column: 39)
!1816 = !DILocation(line: 769, column: 25, scope: !1815, inlinedAt: !1781, atomGroup: 16, atomRank: 1)
!1817 = !DILocation(line: 770, column: 9, scope: !1815, inlinedAt: !1781)
!1818 = !DILocation(line: 773, column: 16, scope: !1819, inlinedAt: !1781)
!1819 = distinct !DILexicalBlock(scope: !1799, file: !3, line: 773, column: 13)
!1820 = !DILocation(line: 773, column: 13, scope: !1819, inlinedAt: !1781, atomGroup: 18, atomRank: 2)
!1821 = !DILocation(line: 773, column: 13, scope: !1819, inlinedAt: !1781, atomGroup: 18, atomRank: 1)
!1822 = !DILocation(line: 774, column: 13, scope: !1823, inlinedAt: !1781)
!1823 = distinct !DILexicalBlock(scope: !1819, file: !3, line: 773, column: 24)
!1824 = !DILocation(line: 775, column: 13, scope: !1823, inlinedAt: !1781)
!1825 = !DILocation(line: 776, column: 25, scope: !1823, inlinedAt: !1781, atomGroup: 19, atomRank: 1)
!1826 = !DILocation(line: 785, column: 26, scope: !1779, inlinedAt: !1781, atomGroup: 89, atomRank: 1)
!1827 = !DILocation(line: 780, column: 13, scope: !1828, inlinedAt: !1781)
!1828 = distinct !DILexicalBlock(scope: !1799, file: !3, line: 780, column: 13)
!1829 = !DILocation(line: 780, column: 13, scope: !1828, inlinedAt: !1781, atomGroup: 21, atomRank: 2)
!1830 = !DILocation(line: 780, column: 13, scope: !1828, inlinedAt: !1781, atomGroup: 21, atomRank: 1)
!1831 = !DILocation(line: 781, column: 13, scope: !1832, inlinedAt: !1781)
!1832 = distinct !DILexicalBlock(scope: !1828, file: !3, line: 780, column: 39)
!1833 = !DILocation(line: 782, column: 9, scope: !1832, inlinedAt: !1781)
!1834 = !DILocation(line: 785, column: 9, scope: !1779, inlinedAt: !1781)
!1835 = !DILocation(line: 785, column: 21, scope: !1779, inlinedAt: !1781, atomGroup: 23, atomRank: 2)
!1836 = !DILocation(line: 785, column: 26, scope: !1779, inlinedAt: !1781, atomGroup: 23, atomRank: 1)
!1837 = !DILocation(line: 785, column: 32, scope: !1779, inlinedAt: !1781)
!1838 = !DILocation(line: 785, column: 29, scope: !1779, inlinedAt: !1781, atomGroup: 24, atomRank: 2)
!1839 = !DILocation(line: 785, column: 26, scope: !1779, inlinedAt: !1781, atomGroup: 24, atomRank: 1)
!1840 = !DILocation(line: 788, column: 53, scope: !1778, inlinedAt: !1781)
!1841 = !DILocation(line: 788, column: 39, scope: !1778, inlinedAt: !1781, atomGroup: 25, atomRank: 3)
!1842 = !DILocation(line: 788, column: 39, scope: !1778, inlinedAt: !1781, atomGroup: 25, atomRank: 2)
!1843 = !DILocation(line: 0, scope: !1778, inlinedAt: !1781)
!1844 = !DILocation(line: 789, column: 18, scope: !1845, inlinedAt: !1781, atomGroup: 26, atomRank: 2)
!1845 = distinct !DILexicalBlock(scope: !1778, file: !3, line: 789, column: 13)
!1846 = !DILocation(line: 789, column: 18, scope: !1845, inlinedAt: !1781, atomGroup: 26, atomRank: 1)
!1847 = !DILocation(line: 790, column: 19, scope: !1848, inlinedAt: !1781)
!1848 = distinct !DILexicalBlock(scope: !1845, file: !3, line: 789, column: 24)
!1849 = !DILocation(line: 790, column: 25, scope: !1848, inlinedAt: !1781)
!1850 = !DILocation(line: 790, column: 25, scope: !1848, inlinedAt: !1781, atomGroup: 27, atomRank: 2)
!1851 = !DILocation(line: 790, column: 25, scope: !1848, inlinedAt: !1781, atomGroup: 27, atomRank: 1)
!1852 = !DILocation(line: 791, column: 9, scope: !1848, inlinedAt: !1781)
!1853 = !DILocation(line: 804, column: 13, scope: !1854)
!1854 = distinct !DILexicalBlock(scope: !1754, file: !3, line: 804, column: 8)
!1855 = !DILocation(line: 804, column: 21, scope: !1854)
!1856 = !DILocation(line: 804, column: 19, scope: !1854, atomGroup: 2, atomRank: 2)
!1857 = !DILocation(line: 804, column: 19, scope: !1854, atomGroup: 2, atomRank: 1)
!1858 = !DILocation(line: 806, column: 12, scope: !1766)
!1859 = !DILocation(line: 806, column: 9, scope: !1766, atomGroup: 4, atomRank: 2)
!1860 = !DILocation(line: 806, column: 9, scope: !1766, atomGroup: 4, atomRank: 1)
!1861 = !DILocation(line: 807, column: 15, scope: !1765, atomGroup: 5, atomRank: 3)
!1862 = !DILocation(line: 807, column: 15, scope: !1765, atomGroup: 5, atomRank: 2)
!1863 = !DILocation(line: 808, column: 21, scope: !1765, atomGroup: 6, atomRank: 2)
!1864 = !DILocation(line: 809, column: 33, scope: !1765)
!1865 = !DILocation(line: 809, column: 19, scope: !1765, atomGroup: 7, atomRank: 3)
!1866 = !DILocation(line: 809, column: 19, scope: !1765, atomGroup: 7, atomRank: 2)
!1867 = !DILocation(line: 811, column: 13, scope: !1764)
!1868 = !DILocation(line: 811, column: 31, scope: !1764, atomGroup: 8, atomRank: 2)
!1869 = !DILocation(line: 811, column: 36, scope: !1764, atomGroup: 8, atomRank: 1)
!1870 = !DILocation(line: 811, column: 44, scope: !1764)
!1871 = !DILocation(line: 811, column: 51, scope: !1764, atomGroup: 9, atomRank: 2)
!1872 = !DILocation(line: 811, column: 56, scope: !1764, atomGroup: 9, atomRank: 1)
!1873 = !DILocation(line: 812, column: 13, scope: !1763)
!1874 = !DILocation(line: 812, column: 27, scope: !1763, atomGroup: 11, atomRank: 1)
!1875 = distinct !DIAssignID()
!1876 = !DILocation(line: 813, column: 22, scope: !1763)
!1877 = !DILocation(line: 813, column: 22, scope: !1763, atomGroup: 12, atomRank: 2)
!1878 = !DILocation(line: 813, column: 22, scope: !1763, atomGroup: 12, atomRank: 1)
!1879 = distinct !DIAssignID()
!1880 = !DILocation(line: 814, column: 52, scope: !1763)
!1881 = !DILocation(line: 814, column: 46, scope: !1763)
!1882 = !DILocation(line: 0, scope: !1422, inlinedAt: !1883)
!1883 = distinct !DILocation(line: 814, column: 13, scope: !1763)
!1884 = !DILocation(line: 573, column: 21, scope: !1422, inlinedAt: !1883)
!1885 = !DILocation(line: 573, column: 5, scope: !1422, inlinedAt: !1883)
!1886 = !DILocation(line: 574, column: 21, scope: !1422, inlinedAt: !1883)
!1887 = !DILocation(line: 574, column: 5, scope: !1422, inlinedAt: !1883)
!1888 = !DILocation(line: 575, column: 5, scope: !1422, inlinedAt: !1883)
!1889 = !DILocation(line: 815, column: 9, scope: !1764)
!1890 = !DILocation(line: 815, column: 9, scope: !1763)
!1891 = !DILocation(line: 817, column: 33, scope: !1764)
!1892 = !DILocation(line: 817, column: 44, scope: !1764)
!1893 = !DILocation(line: 817, column: 38, scope: !1764)
!1894 = !DILocation(line: 0, scope: !1422, inlinedAt: !1895)
!1895 = distinct !DILocation(line: 817, column: 9, scope: !1764)
!1896 = !DILocation(line: 573, column: 21, scope: !1422, inlinedAt: !1895)
!1897 = !DILocation(line: 573, column: 5, scope: !1422, inlinedAt: !1895)
!1898 = !DILocation(line: 574, column: 21, scope: !1422, inlinedAt: !1895)
!1899 = !DILocation(line: 574, column: 5, scope: !1422, inlinedAt: !1895)
!1900 = !DILocation(line: 575, column: 5, scope: !1422, inlinedAt: !1895)
!1901 = !DILocation(line: 818, column: 9, scope: !1765)
!1902 = !DILocation(line: 819, column: 9, scope: !1765)
!1903 = !DILocation(line: 820, column: 9, scope: !1765)
!1904 = !DILocation(line: 821, column: 9, scope: !1765)
!1905 = !DILocation(line: 822, column: 9, scope: !1765)
!1906 = !DILocation(line: 823, column: 9, scope: !1765)
!1907 = !DILocation(line: 824, column: 9, scope: !1765)
!1908 = !DILocation(line: 825, column: 18, scope: !1765)
!1909 = !DILocation(line: 825, column: 24, scope: !1765)
!1910 = !DILocation(line: 825, column: 24, scope: !1765, atomGroup: 13, atomRank: 2)
!1911 = !DILocation(line: 825, column: 24, scope: !1765, atomGroup: 13, atomRank: 1)
!1912 = !DILocation(line: 826, column: 5, scope: !1765)
!1913 = !DILocation(line: 827, column: 1, scope: !1754, atomGroup: 14, atomRank: 1)
!1914 = !DISubprogram(name: "BtlObj_Get", scope: !3, file: !3, line: 80, type: !1915, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1915 = !DISubroutineType(types: !1916)
!1916 = !{!330, !9}
!1917 = !DISubprogram(name: "Port_ThirdChara", scope: !3, file: !3, line: 740, type: !1414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1918 = !DISubprogram(name: "BtlObj_SaveNodePositions", scope: !3, file: !3, line: 66, type: !1155, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1919 = !DISubprogram(name: "BtlObjAnim_SamplePose", scope: !3, file: !3, line: 67, type: !853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1920 = !DISubprogram(name: "BtlObjAnim_UpdateEvents", scope: !3, file: !3, line: 68, type: !853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1921 = !DISubprogram(name: "BtlObjPose_CalcMatrices", scope: !3, file: !3, line: 69, type: !853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1922 = !DISubprogram(name: "BtlObj_UpdateChains", scope: !3, file: !3, line: 70, type: !853, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1923 = distinct !DISubprogram(name: "BtlPartner_UpdateEvents", scope: !3, file: !3, line: 830, type: !104, scopeLine: 830, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1924, keyInstructions: true)
!1924 = !{!1925, !1926, !1927, !1931}
!1925 = !DILocalVariable(name: "chr", arg: 1, scope: !1923, file: !3, line: 830, type: !106)
!1926 = !DILocalVariable(name: "p", scope: !1923, file: !3, line: 831, type: !710)
!1927 = !DILocalVariable(name: "__r2l53", scope: !1928, file: !3, line: 837, type: !106)
!1928 = distinct !DILexicalBlock(scope: !1929, file: !3, line: 837, column: 10)
!1929 = distinct !DILexicalBlock(scope: !1930, file: !3, line: 836, column: 20)
!1930 = distinct !DILexicalBlock(scope: !1923, file: !3, line: 836, column: 9)
!1931 = !DILocalVariable(name: "__r2l54", scope: !1928, file: !3, line: 837, type: !330)
!1932 = !DILocation(line: 0, scope: !1923)
!1933 = !DILocation(line: 831, column: 42, scope: !1923, atomGroup: 1, atomRank: 3)
!1934 = !DILocation(line: 831, column: 36, scope: !1923, atomGroup: 1, atomRank: 2)
!1935 = !DILocation(line: 834, column: 13, scope: !1936)
!1936 = distinct !DILexicalBlock(scope: !1923, file: !3, line: 834, column: 8)
!1937 = !DILocation(line: 834, column: 21, scope: !1936)
!1938 = !DILocation(line: 834, column: 19, scope: !1936, atomGroup: 2, atomRank: 2)
!1939 = !DILocation(line: 834, column: 19, scope: !1936, atomGroup: 2, atomRank: 1)
!1940 = !DILocation(line: 836, column: 12, scope: !1930)
!1941 = !DILocation(line: 836, column: 9, scope: !1930, atomGroup: 4, atomRank: 2)
!1942 = !DILocation(line: 836, column: 9, scope: !1930, atomGroup: 4, atomRank: 1)
!1943 = !DILocation(line: 0, scope: !1928)
!1944 = !DILocation(line: 837, column: 78, scope: !1928)
!1945 = !DILocation(line: 837, column: 64, scope: !1928, atomGroup: 6, atomRank: 2)
!1946 = !DILocation(line: 837, column: 87, scope: !1928)
!1947 = !DILocation(line: 838, column: 5, scope: !1929)
!1948 = !DILocation(line: 839, column: 1, scope: !1923, atomGroup: 7, atomRank: 1)
!1949 = distinct !DISubprogram(name: "BtlPartner_PlayAnim", scope: !3, file: !3, line: 842, type: !387, scopeLine: 842, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1950, keyInstructions: true)
!1950 = !{!1951, !1952, !1953, !1954}
!1951 = !DILocalVariable(name: "chr", arg: 1, scope: !1949, file: !3, line: 842, type: !106)
!1952 = !DILocalVariable(name: "anim", arg: 2, scope: !1949, file: !3, line: 842, type: !9)
!1953 = !DILocalVariable(name: "p", scope: !1949, file: !3, line: 843, type: !710)
!1954 = !DILocalVariable(name: "obj", scope: !1949, file: !3, line: 844, type: !128)
!1955 = !DILocation(line: 0, scope: !1949)
!1956 = !DILocation(line: 843, column: 42, scope: !1949, atomGroup: 1, atomRank: 3)
!1957 = !DILocation(line: 843, column: 36, scope: !1949, atomGroup: 1, atomRank: 2)
!1958 = !DILocation(line: 846, column: 13, scope: !1959)
!1959 = distinct !DILexicalBlock(scope: !1949, file: !3, line: 846, column: 9)
!1960 = !DILocation(line: 846, column: 10, scope: !1959, atomGroup: 2, atomRank: 2)
!1961 = !DILocation(line: 846, column: 9, scope: !1959, atomGroup: 2, atomRank: 1)
!1962 = !DILocation(line: 852, column: 25, scope: !1949)
!1963 = !DILocation(line: 852, column: 11, scope: !1949, atomGroup: 6, atomRank: 3)
!1964 = !DILocation(line: 852, column: 11, scope: !1949, atomGroup: 6, atomRank: 2)
!1965 = !DILocation(line: 853, column: 36, scope: !1949)
!1966 = !DILocation(line: 853, column: 5, scope: !1949)
!1967 = !DILocation(line: 854, column: 14, scope: !1968)
!1968 = distinct !DILexicalBlock(scope: !1949, file: !3, line: 854, column: 9)
!1969 = !DILocation(line: 854, column: 19, scope: !1968)
!1970 = !DILocation(line: 854, column: 24, scope: !1968, atomGroup: 7, atomRank: 2)
!1971 = !DILocation(line: 854, column: 24, scope: !1968, atomGroup: 7, atomRank: 1)
!1972 = !DILocation(line: 855, column: 14, scope: !1973)
!1973 = distinct !DILexicalBlock(scope: !1968, file: !3, line: 854, column: 30)
!1974 = !DILocation(line: 855, column: 20, scope: !1973)
!1975 = !DILocation(line: 855, column: 20, scope: !1973, atomGroup: 8, atomRank: 2)
!1976 = !DILocation(line: 856, column: 5, scope: !1973)
!1977 = !DILocation(line: 856, column: 32, scope: !1978)
!1978 = distinct !DILexicalBlock(scope: !1968, file: !3, line: 856, column: 16)
!1979 = !DILocation(line: 856, column: 37, scope: !1978, atomGroup: 9, atomRank: 2)
!1980 = !DILocation(line: 856, column: 37, scope: !1978, atomGroup: 9, atomRank: 1)
!1981 = !DILocation(line: 859, column: 16, scope: !1949)
!1982 = !DILocation(line: 859, column: 10, scope: !1949)
!1983 = !DILocation(line: 860, column: 16, scope: !1949, atomGroup: 12, atomRank: 2)
!1984 = !DILocation(line: 860, column: 16, scope: !1949, atomGroup: 12, atomRank: 1)
!1985 = !DILocation(line: 861, column: 13, scope: !1949, atomGroup: 13, atomRank: 2)
!1986 = !DILocation(line: 861, column: 5, scope: !1949, atomGroup: 13, atomRank: 1)
!1987 = !DILocation(line: 866, column: 9, scope: !1988)
!1988 = distinct !DILexicalBlock(scope: !1949, file: !3, line: 861, column: 39)
!1989 = !DILocation(line: 867, column: 9, scope: !1988, atomGroup: 14, atomRank: 1)
!1990 = !DILocation(line: 869, column: 15, scope: !1949)
!1991 = !DILocation(line: 869, column: 22, scope: !1949, atomGroup: 15, atomRank: 1)
!1992 = !DILocation(line: 870, column: 1, scope: !1949)
!1993 = !DILocation(line: 870, column: 1, scope: !1949, atomGroup: 16, atomRank: 1)
!1994 = !DISubprogram(name: "BtlObjAnim_PlayModel", scope: !3, file: !3, line: 65, type: !812, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!1995 = distinct !DISubprogram(name: "BtlPartner_StepAnim", scope: !3, file: !3, line: 873, type: !335, scopeLine: 873, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !1996, keyInstructions: true)
!1996 = !{!1997, !1998, !1999, !2000}
!1997 = !DILocalVariable(name: "chr", arg: 1, scope: !1995, file: !3, line: 873, type: !106)
!1998 = !DILocalVariable(name: "p", scope: !1995, file: !3, line: 874, type: !710)
!1999 = !DILocalVariable(name: "done", scope: !1995, file: !3, line: 875, type: !9)
!2000 = !DILocalVariable(name: "anim", scope: !1995, file: !3, line: 876, type: !2001)
!2001 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !177, size: 32)
!2002 = !DILocation(line: 0, scope: !1995)
!2003 = !DILocation(line: 874, column: 42, scope: !1995, atomGroup: 1, atomRank: 3)
!2004 = !DILocation(line: 874, column: 36, scope: !1995, atomGroup: 1, atomRank: 2)
!2005 = !DILocation(line: 878, column: 13, scope: !2006)
!2006 = distinct !DILexicalBlock(scope: !1995, file: !3, line: 878, column: 9)
!2007 = !DILocation(line: 878, column: 10, scope: !2006, atomGroup: 3, atomRank: 2)
!2008 = !DILocation(line: 878, column: 9, scope: !2006, atomGroup: 3, atomRank: 1)
!2009 = !DILocation(line: 881, column: 27, scope: !1995)
!2010 = !DILocation(line: 881, column: 13, scope: !1995)
!2011 = !DILocation(line: 881, column: 35, scope: !1995, atomGroup: 5, atomRank: 3)
!2012 = !DILocation(line: 881, column: 12, scope: !1995, atomGroup: 5, atomRank: 2)
!2013 = !DILocation(line: 882, column: 29, scope: !1995)
!2014 = !DILocation(line: 882, column: 29, scope: !1995, atomGroup: 6, atomRank: 2)
!2015 = !DILocation(line: 882, column: 11, scope: !1995)
!2016 = !DILocation(line: 882, column: 21, scope: !1995, atomGroup: 6, atomRank: 1)
!2017 = !DILocation(line: 886, column: 10, scope: !2018)
!2018 = distinct !DILexicalBlock(scope: !1995, file: !3, line: 886, column: 9)
!2019 = !DILocation(line: 886, column: 32, scope: !2018, atomGroup: 7, atomRank: 2)
!2020 = !DILocation(line: 886, column: 39, scope: !2018, atomGroup: 7, atomRank: 1)
!2021 = !DILocation(line: 886, column: 42, scope: !2018)
!2022 = !DILocation(line: 886, column: 64, scope: !2018, atomGroup: 8, atomRank: 2)
!2023 = !DILocation(line: 886, column: 72, scope: !2018, atomGroup: 8, atomRank: 1)
!2024 = !DILocation(line: 887, column: 10, scope: !2018)
!2025 = !DILocation(line: 887, column: 28, scope: !2018, atomGroup: 9, atomRank: 2)
!2026 = !DILocation(line: 887, column: 36, scope: !2018, atomGroup: 9, atomRank: 1)
!2027 = !DILocation(line: 887, column: 39, scope: !2018)
!2028 = !DILocation(line: 887, column: 57, scope: !2018, atomGroup: 10, atomRank: 2)
!2029 = !DILocation(line: 886, column: 72, scope: !2018, atomGroup: 10, atomRank: 1)
!2030 = !DILocation(line: 888, column: 21, scope: !2031, atomGroup: 11, atomRank: 2)
!2031 = distinct !DILexicalBlock(scope: !2018, file: !3, line: 887, column: 67)
!2032 = !DILocation(line: 889, column: 5, scope: !2031)
!2033 = !DILocation(line: 891, column: 26, scope: !2018)
!2034 = !DILocation(line: 891, column: 17, scope: !2018)
!2035 = !DILocation(line: 891, column: 17, scope: !2018, atomGroup: 12, atomRank: 2)
!2036 = !DILocation(line: 0, scope: !2018)
!2037 = !DILocation(line: 892, column: 30, scope: !2038)
!2038 = distinct !DILexicalBlock(scope: !1995, file: !3, line: 892, column: 9)
!2039 = !DILocation(line: 892, column: 21, scope: !2038, atomGroup: 13, atomRank: 2)
!2040 = !DILocation(line: 892, column: 21, scope: !2038, atomGroup: 13, atomRank: 1)
!2041 = !DILocation(line: 893, column: 21, scope: !2042, atomGroup: 14, atomRank: 1)
!2042 = distinct !DILexicalBlock(scope: !2038, file: !3, line: 892, column: 35)
!2043 = !DILocation(line: 895, column: 5, scope: !2042)
!2044 = !DILocation(line: 897, column: 1, scope: !1995, atomGroup: 17, atomRank: 1)
!2045 = !DISubprogram(name: "BtlAnim_GetFrame", scope: !3, file: !3, line: 31, type: !2046, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2046 = !DISubroutineType(types: !2047)
!2047 = !{!33, !106}
!2048 = distinct !DISubprogram(name: "BtlPartner_SetFlag10", scope: !3, file: !3, line: 900, type: !387, scopeLine: 900, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2049, keyInstructions: true)
!2049 = !{!2050, !2051, !2052, !2053}
!2050 = !DILocalVariable(name: "chr", arg: 1, scope: !2048, file: !3, line: 900, type: !106)
!2051 = !DILocalVariable(name: "on", arg: 2, scope: !2048, file: !3, line: 900, type: !9)
!2052 = !DILocalVariable(name: "p", scope: !2048, file: !3, line: 901, type: !710)
!2053 = !DILocalVariable(name: "obj", scope: !2048, file: !3, line: 902, type: !128)
!2054 = !DILocation(line: 0, scope: !2048)
!2055 = !DILocation(line: 901, column: 42, scope: !2048, atomGroup: 1, atomRank: 3)
!2056 = !DILocation(line: 901, column: 36, scope: !2048, atomGroup: 1, atomRank: 2)
!2057 = !DILocation(line: 904, column: 12, scope: !2058)
!2058 = distinct !DILexicalBlock(scope: !2048, file: !3, line: 904, column: 9)
!2059 = !DILocation(line: 904, column: 9, scope: !2058, atomGroup: 2, atomRank: 2)
!2060 = !DILocation(line: 904, column: 9, scope: !2058, atomGroup: 2, atomRank: 1)
!2061 = !DILocation(line: 905, column: 29, scope: !2062)
!2062 = distinct !DILexicalBlock(scope: !2058, file: !3, line: 904, column: 20)
!2063 = !DILocation(line: 905, column: 15, scope: !2062, atomGroup: 3, atomRank: 3)
!2064 = !DILocation(line: 905, column: 15, scope: !2062, atomGroup: 3, atomRank: 2)
!2065 = !DILocation(line: 906, column: 13, scope: !2066, atomGroup: 4, atomRank: 2)
!2066 = distinct !DILexicalBlock(scope: !2062, file: !3, line: 906, column: 13)
!2067 = !DILocation(line: 0, scope: !2066)
!2068 = !DILocation(line: 906, column: 13, scope: !2066, atomGroup: 4, atomRank: 1)
!2069 = !DILocation(line: 912, column: 1, scope: !2048, atomGroup: 7, atomRank: 1)
!2070 = distinct !DISubprogram(name: "BtlPartner_LinkToOwner", scope: !3, file: !3, line: 915, type: !104, scopeLine: 915, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2071, keyInstructions: true)
!2071 = !{!2072, !2073, !2074, !2078}
!2072 = !DILocalVariable(name: "chr", arg: 1, scope: !2070, file: !3, line: 915, type: !106)
!2073 = !DILocalVariable(name: "p", scope: !2070, file: !3, line: 916, type: !710)
!2074 = !DILocalVariable(name: "__r2l55", scope: !2075, file: !3, line: 919, type: !330)
!2075 = distinct !DILexicalBlock(scope: !2076, file: !3, line: 919, column: 10)
!2076 = distinct !DILexicalBlock(scope: !2077, file: !3, line: 918, column: 20)
!2077 = distinct !DILexicalBlock(scope: !2070, file: !3, line: 918, column: 9)
!2078 = !DILocalVariable(name: "__r2l56", scope: !2075, file: !3, line: 919, type: !330)
!2079 = !DILocation(line: 0, scope: !2070)
!2080 = !DILocation(line: 916, column: 42, scope: !2070, atomGroup: 1, atomRank: 3)
!2081 = !DILocation(line: 916, column: 36, scope: !2070, atomGroup: 1, atomRank: 2)
!2082 = !DILocation(line: 918, column: 12, scope: !2077)
!2083 = !DILocation(line: 918, column: 9, scope: !2077, atomGroup: 2, atomRank: 2)
!2084 = !DILocation(line: 918, column: 9, scope: !2077, atomGroup: 2, atomRank: 1)
!2085 = !DILocation(line: 919, column: 35, scope: !2075, atomGroup: 3, atomRank: 2)
!2086 = !DILocation(line: 0, scope: !2075)
!2087 = !DILocation(line: 919, column: 94, scope: !2075)
!2088 = !DILocation(line: 919, column: 80, scope: !2075, atomGroup: 4, atomRank: 2)
!2089 = !DILocation(line: 919, column: 103, scope: !2075)
!2090 = !DILocation(line: 920, column: 5, scope: !2076)
!2091 = !DILocation(line: 921, column: 1, scope: !2070, atomGroup: 5, atomRank: 1)
!2092 = !DISubprogram(name: "BtlObj_CopyLipTables", scope: !3, file: !3, line: 71, type: !2093, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2093 = !DISubroutineType(types: !2094)
!2094 = !{null, !330, !330}
!2095 = distinct !DISubprogram(name: "BtlPartner_GetObj", scope: !3, file: !3, line: 924, type: !328, scopeLine: 924, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2096, keyInstructions: true)
!2096 = !{!2097, !2098}
!2097 = !DILocalVariable(name: "chr", arg: 1, scope: !2095, file: !3, line: 924, type: !106)
!2098 = !DILocalVariable(name: "p", scope: !2095, file: !3, line: 925, type: !710)
!2099 = !DILocation(line: 0, scope: !2095)
!2100 = !DILocation(line: 925, column: 42, scope: !2095, atomGroup: 1, atomRank: 3)
!2101 = !DILocation(line: 925, column: 36, scope: !2095, atomGroup: 1, atomRank: 2)
!2102 = !DILocation(line: 927, column: 12, scope: !2103)
!2103 = distinct !DILexicalBlock(scope: !2095, file: !3, line: 927, column: 9)
!2104 = !DILocation(line: 927, column: 9, scope: !2103, atomGroup: 2, atomRank: 2)
!2105 = !DILocation(line: 927, column: 9, scope: !2103, atomGroup: 2, atomRank: 1)
!2106 = !DILocation(line: 928, column: 30, scope: !2107)
!2107 = distinct !DILexicalBlock(scope: !2103, file: !3, line: 927, column: 20)
!2108 = !DILocation(line: 928, column: 16, scope: !2107, atomGroup: 3, atomRank: 2)
!2109 = !DILocation(line: 928, column: 9, scope: !2107, atomGroup: 3, atomRank: 1)
!2110 = !DILocation(line: 930, column: 1, scope: !2095, atomGroup: 4, atomRank: 1)
!2111 = !DISubprogram(name: "BtlObj_AddPush", scope: !3, file: !3, line: 72, type: !2112, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2112 = !DISubroutineType(types: !2113)
!2113 = !{null, !330, !209, !33}
!2114 = distinct !DISubprogram(name: "BtlPartner_PushDir", scope: !3, file: !3, line: 949, type: !2115, scopeLine: 949, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2117, keyInstructions: true)
!2115 = !DISubroutineType(types: !2116)
!2116 = !{null, !106, !209, !33, !33}
!2117 = !{!2118, !2119, !2120, !2121, !2122, !2123, !2124, !2125}
!2118 = !DILocalVariable(name: "chr", arg: 1, scope: !2114, file: !3, line: 949, type: !106)
!2119 = !DILocalVariable(name: "dir", arg: 2, scope: !2114, file: !3, line: 949, type: !209)
!2120 = !DILocalVariable(name: "speed", arg: 3, scope: !2114, file: !3, line: 949, type: !33)
!2121 = !DILocalVariable(name: "arg", arg: 4, scope: !2114, file: !3, line: 949, type: !33)
!2122 = !DILocalVariable(name: "p", scope: !2114, file: !3, line: 950, type: !710)
!2123 = !DILocalVariable(name: "v", scope: !2114, file: !3, line: 951, type: !40)
!2124 = !DILocalVariable(name: "obj", scope: !2114, file: !3, line: 952, type: !128)
!2125 = !DILocalVariable(name: "len", scope: !2114, file: !3, line: 953, type: !33)
!2126 = distinct !DIAssignID()
!2127 = !DILocation(line: 0, scope: !2114)
!2128 = !DILocation(line: 950, column: 42, scope: !2114, atomGroup: 1, atomRank: 3)
!2129 = !DILocation(line: 950, column: 36, scope: !2114, atomGroup: 1, atomRank: 2)
!2130 = !DILocation(line: 951, column: 5, scope: !2114)
!2131 = !DILocation(line: 955, column: 12, scope: !2132)
!2132 = distinct !DILexicalBlock(scope: !2114, file: !3, line: 955, column: 9)
!2133 = !DILocation(line: 955, column: 9, scope: !2132, atomGroup: 2, atomRank: 2)
!2134 = !DILocation(line: 955, column: 9, scope: !2132, atomGroup: 2, atomRank: 1)
!2135 = !DILocation(line: 956, column: 29, scope: !2136)
!2136 = distinct !DILexicalBlock(scope: !2132, file: !3, line: 955, column: 20)
!2137 = !DILocation(line: 956, column: 15, scope: !2136, atomGroup: 3, atomRank: 3)
!2138 = !DILocation(line: 957, column: 15, scope: !2136, atomGroup: 4, atomRank: 2)
!2139 = !DILocation(line: 958, column: 19, scope: !2140, atomGroup: 5, atomRank: 2)
!2140 = distinct !DILexicalBlock(scope: !2136, file: !3, line: 958, column: 13)
!2141 = !DILocation(line: 958, column: 13, scope: !2140, atomGroup: 5, atomRank: 1)
!2142 = !DILocation(line: 959, column: 47, scope: !2143)
!2143 = distinct !DILexicalBlock(scope: !2140, file: !3, line: 958, column: 37)
!2144 = !DILocation(line: 959, column: 13, scope: !2143)
!2145 = !DILocation(line: 960, column: 13, scope: !2143)
!2146 = !DILocation(line: 961, column: 13, scope: !2143)
!2147 = !DILocation(line: 962, column: 9, scope: !2143)
!2148 = !DILocation(line: 964, column: 1, scope: !2114)
!2149 = !DILocation(line: 964, column: 1, scope: !2114, atomGroup: 6, atomRank: 1)
!2150 = !DISubprogram(name: "Vec3_Length", scope: !3, file: !3, line: 12, type: !2151, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2151 = !DISubroutineType(types: !2152)
!2152 = !{!33, !209}
!2153 = !DISubprogram(name: "Vec4_Scale", scope: !3, file: !3, line: 83, type: !2154, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2154 = !DISubroutineType(types: !2155)
!2155 = !{null, !209, !209, !33}
!2156 = distinct !DISubprogram(name: "BtlPartner_SetObjFloats", scope: !3, file: !3, line: 967, type: !384, scopeLine: 967, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2157, keyInstructions: true)
!2157 = !{!2158, !2159, !2160, !2161, !2162, !2166, !2167}
!2158 = !DILocalVariable(name: "chr", arg: 1, scope: !2156, file: !3, line: 967, type: !106)
!2159 = !DILocalVariable(name: "a", arg: 2, scope: !2156, file: !3, line: 967, type: !33)
!2160 = !DILocalVariable(name: "b", arg: 3, scope: !2156, file: !3, line: 967, type: !33)
!2161 = !DILocalVariable(name: "p", scope: !2156, file: !3, line: 968, type: !710)
!2162 = !DILocalVariable(name: "__r2l57", scope: !2163, file: !3, line: 971, type: !33)
!2163 = distinct !DILexicalBlock(scope: !2164, file: !3, line: 971, column: 10)
!2164 = distinct !DILexicalBlock(scope: !2165, file: !3, line: 970, column: 20)
!2165 = distinct !DILexicalBlock(scope: !2156, file: !3, line: 970, column: 9)
!2166 = !DILocalVariable(name: "__r2l58", scope: !2163, file: !3, line: 971, type: !33)
!2167 = !DILocalVariable(name: "__r2l59", scope: !2163, file: !3, line: 971, type: !330)
!2168 = !DILocation(line: 0, scope: !2156)
!2169 = !DILocation(line: 968, column: 42, scope: !2156, atomGroup: 1, atomRank: 3)
!2170 = !DILocation(line: 968, column: 36, scope: !2156, atomGroup: 1, atomRank: 2)
!2171 = !DILocation(line: 970, column: 12, scope: !2165)
!2172 = !DILocation(line: 970, column: 9, scope: !2165, atomGroup: 2, atomRank: 2)
!2173 = !DILocation(line: 970, column: 9, scope: !2165, atomGroup: 2, atomRank: 1)
!2174 = !DILocation(line: 0, scope: !2163)
!2175 = !DILocation(line: 971, column: 103, scope: !2163)
!2176 = !DILocation(line: 971, column: 89, scope: !2163, atomGroup: 5, atomRank: 2)
!2177 = !DILocation(line: 971, column: 112, scope: !2163)
!2178 = !DILocation(line: 972, column: 5, scope: !2164)
!2179 = !DILocation(line: 973, column: 1, scope: !2156, atomGroup: 6, atomRank: 1)
!2180 = !DISubprogram(name: "BtlObj_AddSway", scope: !3, file: !3, line: 73, type: !2181, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2181 = !DISubroutineType(types: !2182)
!2182 = !{null, !330, !33, !33}
!2183 = distinct !DISubprogram(name: "BtlPartner_SetFlag80", scope: !3, file: !3, line: 976, type: !387, scopeLine: 976, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2184, keyInstructions: true)
!2184 = !{!2185, !2186, !2187, !2188, !2189}
!2185 = !DILocalVariable(name: "chr", arg: 1, scope: !2183, file: !3, line: 976, type: !106)
!2186 = !DILocalVariable(name: "on", arg: 2, scope: !2183, file: !3, line: 976, type: !9)
!2187 = !DILocalVariable(name: "p", scope: !2183, file: !3, line: 977, type: !710)
!2188 = !DILocalVariable(name: "set", scope: !2183, file: !3, line: 978, type: !9)
!2189 = !DILocalVariable(name: "obj", scope: !2183, file: !3, line: 979, type: !128)
!2190 = !DILocation(line: 0, scope: !2183)
!2191 = !DILocation(line: 977, column: 42, scope: !2183, atomGroup: 1, atomRank: 3)
!2192 = !DILocation(line: 977, column: 36, scope: !2183, atomGroup: 1, atomRank: 2)
!2193 = !DILocation(line: 981, column: 12, scope: !2194)
!2194 = distinct !DILexicalBlock(scope: !2183, file: !3, line: 981, column: 9)
!2195 = !DILocation(line: 981, column: 9, scope: !2194, atomGroup: 3, atomRank: 2)
!2196 = !DILocation(line: 981, column: 9, scope: !2194, atomGroup: 3, atomRank: 1)
!2197 = !DILocation(line: 982, column: 29, scope: !2198)
!2198 = distinct !DILexicalBlock(scope: !2194, file: !3, line: 981, column: 20)
!2199 = !DILocation(line: 982, column: 15, scope: !2198, atomGroup: 4, atomRank: 3)
!2200 = !DILocation(line: 982, column: 15, scope: !2198, atomGroup: 4, atomRank: 2)
!2201 = !DILocation(line: 983, column: 17, scope: !2202, atomGroup: 5, atomRank: 2)
!2202 = distinct !DILexicalBlock(scope: !2198, file: !3, line: 983, column: 13)
!2203 = !DILocation(line: 983, column: 22, scope: !2202, atomGroup: 5, atomRank: 1)
!2204 = !DILocation(line: 983, column: 30, scope: !2202)
!2205 = !DILocation(line: 983, column: 37, scope: !2202, atomGroup: 6, atomRank: 2)
!2206 = !DILocation(line: 983, column: 22, scope: !2202, atomGroup: 6, atomRank: 1)
!2207 = !DILocation(line: 984, column: 30, scope: !2208)
!2208 = distinct !DILexicalBlock(scope: !2209, file: !3, line: 984, column: 17)
!2209 = distinct !DILexicalBlock(scope: !2202, file: !3, line: 983, column: 43)
!2210 = !DILocation(line: 984, column: 35, scope: !2208)
!2211 = !DILocation(line: 984, column: 35, scope: !2208, atomGroup: 7, atomRank: 2)
!2212 = !DILocation(line: 984, column: 35, scope: !2208, atomGroup: 7, atomRank: 1)
!2213 = !DILocation(line: 988, column: 13, scope: !2214, atomGroup: 9, atomRank: 1)
!2214 = distinct !DILexicalBlock(scope: !2198, file: !3, line: 988, column: 13)
!2215 = !DILocation(line: 989, column: 48, scope: !2216)
!2216 = distinct !DILexicalBlock(scope: !2217, file: !3, line: 989, column: 17)
!2217 = distinct !DILexicalBlock(scope: !2214, file: !3, line: 988, column: 18)
!2218 = !DILocation(line: 989, column: 18, scope: !2216)
!2219 = !DILocation(line: 989, column: 54, scope: !2216)
!2220 = !DILocation(line: 989, column: 62, scope: !2216, atomGroup: 10, atomRank: 2)
!2221 = !DILocation(line: 989, column: 62, scope: !2216, atomGroup: 10, atomRank: 1)
!2222 = !DILocation(line: 990, column: 28, scope: !2223, atomGroup: 11, atomRank: 2)
!2223 = distinct !DILexicalBlock(scope: !2216, file: !3, line: 989, column: 71)
!2224 = !DILocation(line: 990, column: 28, scope: !2223, atomGroup: 11, atomRank: 1)
!2225 = !DILocation(line: 991, column: 13, scope: !2223)
!2226 = !DILocation(line: 993, column: 48, scope: !2227)
!2227 = distinct !DILexicalBlock(scope: !2228, file: !3, line: 993, column: 17)
!2228 = distinct !DILexicalBlock(scope: !2214, file: !3, line: 992, column: 16)
!2229 = !DILocation(line: 993, column: 18, scope: !2227)
!2230 = !DILocation(line: 993, column: 54, scope: !2227)
!2231 = !DILocation(line: 993, column: 62, scope: !2227, atomGroup: 12, atomRank: 2)
!2232 = !DILocation(line: 993, column: 62, scope: !2227, atomGroup: 12, atomRank: 1)
!2233 = !DILocation(line: 994, column: 28, scope: !2234, atomGroup: 13, atomRank: 2)
!2234 = distinct !DILexicalBlock(scope: !2227, file: !3, line: 993, column: 71)
!2235 = !DILocation(line: 994, column: 28, scope: !2234, atomGroup: 13, atomRank: 1)
!2236 = !DILocation(line: 995, column: 13, scope: !2234)
!2237 = !DILocation(line: 998, column: 1, scope: !2183, atomGroup: 14, atomRank: 1)
!2238 = distinct !DISubprogram(name: "Port_StoryGenkiRenderSource", scope: !3, file: !3, line: 1006, type: !2239, scopeLine: 1006, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2241, keyInstructions: true)
!2239 = !DISubroutineType(types: !2240)
!2240 = !{!542, !542}
!2241 = !{!2242, !2243, !2244, !2245, !2246, !2247}
!2242 = !DILocalVariable(name: "raw", arg: 1, scope: !2238, file: !3, line: 1006, type: !542)
!2243 = !DILocalVariable(name: "owner", scope: !2238, file: !3, line: 1008, type: !11)
!2244 = !DILocalVariable(name: "kid", scope: !2238, file: !3, line: 1008, type: !11)
!2245 = !DILocalVariable(name: "c", scope: !2238, file: !3, line: 1008, type: !12)
!2246 = !DILocalVariable(name: "partner", scope: !2238, file: !3, line: 1008, type: !128)
!2247 = !DILocalVariable(name: "real", scope: !2238, file: !3, line: 1008, type: !128)
!2248 = !DILocation(line: 0, scope: !2238)
!2249 = !DILocation(line: 1009, column: 5, scope: !2250)
!2250 = distinct !DILexicalBlock(scope: !2238, file: !3, line: 1009, column: 5)
!2251 = !DILocation(line: 1009, column: 24, scope: !2250, atomGroup: 1, atomRank: 2)
!2252 = !DILocation(line: 1009, column: 24, scope: !2250, atomGroup: 1, atomRank: 1)
!2253 = !DILocation(line: 1010, column: 8, scope: !2238, atomGroup: 3, atomRank: 2)
!2254 = !DILocation(line: 1010, column: 35, scope: !2238, atomGroup: 4, atomRank: 2)
!2255 = !DILocation(line: 1011, column: 8, scope: !2256, atomGroup: 5, atomRank: 2)
!2256 = distinct !DILexicalBlock(scope: !2238, file: !3, line: 1011, column: 5)
!2257 = !DILocation(line: 1011, column: 10, scope: !2256, atomGroup: 5, atomRank: 1)
!2258 = !DILocation(line: 1011, column: 15, scope: !2256, atomGroup: 6, atomRank: 3)
!2259 = !DILocation(line: 1011, column: 15, scope: !2256, atomGroup: 6, atomRank: 2)
!2260 = !DILocation(line: 1011, column: 34, scope: !2256, atomGroup: 7, atomRank: 2)
!2261 = !DILocation(line: 1011, column: 37, scope: !2256, atomGroup: 7, atomRank: 1)
!2262 = !DILocation(line: 1011, column: 43, scope: !2256)
!2263 = !DILocation(line: 1011, column: 51, scope: !2256)
!2264 = !DILocation(line: 1011, column: 40, scope: !2256, atomGroup: 8, atomRank: 2)
!2265 = !DILocation(line: 1011, column: 37, scope: !2256, atomGroup: 8, atomRank: 1)
!2266 = !DILocation(line: 1012, column: 32, scope: !2238)
!2267 = !DILocation(line: 1012, column: 10, scope: !2238, atomGroup: 10, atomRank: 3)
!2268 = !DILocation(line: 1012, column: 10, scope: !2238, atomGroup: 10, atomRank: 2)
!2269 = !DILocation(line: 1012, column: 55, scope: !2238)
!2270 = !DILocation(line: 1012, column: 44, scope: !2238, atomGroup: 11, atomRank: 3)
!2271 = !DILocation(line: 1012, column: 44, scope: !2238, atomGroup: 11, atomRank: 2)
!2272 = !DILocation(line: 1013, column: 9, scope: !2238, atomGroup: 13, atomRank: 2)
!2273 = !DILocation(line: 1013, column: 16, scope: !2238, atomGroup: 13, atomRank: 1)
!2274 = !DILocation(line: 1013, column: 2, scope: !2238, atomGroup: 12, atomRank: 1)
!2275 = !DILocation(line: 1014, column: 1, scope: !2238, atomGroup: 17, atomRank: 1)
!2276 = !DISubprogram(name: "Port_StoryChapter", scope: !3, file: !3, line: 1007, type: !1414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2277 = !DISubprogram(name: "Port_StoryCastActor", scope: !3, file: !3, line: 1007, type: !1410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2278 = !DISubprogram(name: "Port_StoryGenkiCast", scope: !3, file: !3, line: 1007, type: !1410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2279 = !DISubprogram(name: "Port_FighterObjId", scope: !3, file: !3, line: 1007, type: !1410, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2280 = distinct !DISubprogram(name: "Port_StoryGenkiDrawObject", scope: !3, file: !3, line: 1015, type: !2239, scopeLine: 1015, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2281, keyInstructions: true)
!2281 = !{!2282, !2283, !2284, !2285, !2286, !2287}
!2282 = !DILocalVariable(name: "raw", arg: 1, scope: !2280, file: !3, line: 1015, type: !542)
!2283 = !DILocalVariable(name: "owner", scope: !2280, file: !3, line: 1018, type: !11)
!2284 = !DILocalVariable(name: "kid", scope: !2280, file: !3, line: 1018, type: !11)
!2285 = !DILocalVariable(name: "c", scope: !2280, file: !3, line: 1018, type: !12)
!2286 = !DILocalVariable(name: "partner", scope: !2280, file: !3, line: 1018, type: !128)
!2287 = !DILocalVariable(name: "real", scope: !2280, file: !3, line: 1018, type: !128)
!2288 = !DILocation(line: 0, scope: !2280)
!2289 = !DILocation(line: 1019, column: 5, scope: !2290)
!2290 = distinct !DILexicalBlock(scope: !2280, file: !3, line: 1019, column: 5)
!2291 = !DILocation(line: 1019, column: 24, scope: !2290, atomGroup: 1, atomRank: 2)
!2292 = !DILocation(line: 1019, column: 24, scope: !2290, atomGroup: 1, atomRank: 1)
!2293 = !DILocation(line: 1021, column: 9, scope: !2294)
!2294 = distinct !DILexicalBlock(scope: !2290, file: !3, line: 1019, column: 28)
!2295 = !DILocation(line: 1021, column: 26, scope: !2294, atomGroup: 3, atomRank: 2)
!2296 = !DILocation(line: 1021, column: 9, scope: !2294, atomGroup: 3, atomRank: 1)
!2297 = !DILocation(line: 1021, column: 48, scope: !2294)
!2298 = !DILocation(line: 1022, column: 11, scope: !2299, atomGroup: 4, atomRank: 2)
!2299 = distinct !DILexicalBlock(scope: !2294, file: !3, line: 1022, column: 6)
!2300 = !DILocation(line: 1022, column: 14, scope: !2299, atomGroup: 4, atomRank: 1)
!2301 = !DILocation(line: 1022, column: 19, scope: !2299, atomGroup: 5, atomRank: 3)
!2302 = !DILocation(line: 1022, column: 19, scope: !2299, atomGroup: 5, atomRank: 2)
!2303 = !DILocation(line: 1022, column: 38, scope: !2299, atomGroup: 6, atomRank: 2)
!2304 = !DILocation(line: 1022, column: 41, scope: !2299, atomGroup: 6, atomRank: 1)
!2305 = !DILocation(line: 1022, column: 46, scope: !2299)
!2306 = !DILocation(line: 1022, column: 54, scope: !2299)
!2307 = !DILocation(line: 1022, column: 43, scope: !2299, atomGroup: 7, atomRank: 2)
!2308 = !DILocation(line: 1022, column: 41, scope: !2299, atomGroup: 7, atomRank: 1)
!2309 = !DILocation(line: 1023, column: 34, scope: !2310)
!2310 = distinct !DILexicalBlock(scope: !2299, file: !3, line: 1022, column: 61)
!2311 = !DILocation(line: 1023, column: 12, scope: !2310, atomGroup: 8, atomRank: 3)
!2312 = !DILocation(line: 1023, column: 12, scope: !2310, atomGroup: 8, atomRank: 2)
!2313 = !DILocation(line: 1023, column: 75, scope: !2310)
!2314 = !DILocation(line: 1023, column: 57, scope: !2310)
!2315 = !DILocation(line: 1023, column: 46, scope: !2310, atomGroup: 9, atomRank: 3)
!2316 = !DILocation(line: 1023, column: 46, scope: !2310, atomGroup: 9, atomRank: 2)
!2317 = !DILocation(line: 1026, column: 7, scope: !2318, atomGroup: 10, atomRank: 2)
!2318 = distinct !DILexicalBlock(scope: !2310, file: !3, line: 1026, column: 7)
!2319 = !DILocation(line: 1026, column: 14, scope: !2318, atomGroup: 10, atomRank: 1)
!2320 = !DILocation(line: 1027, column: 8, scope: !2321)
!2321 = distinct !DILexicalBlock(scope: !2322, file: !3, line: 1027, column: 8)
!2322 = distinct !DILexicalBlock(scope: !2318, file: !3, line: 1026, column: 36)
!2323 = !DILocation(line: 1027, column: 25, scope: !2321, atomGroup: 13, atomRank: 2)
!2324 = !DILocation(line: 0, scope: !2321)
!2325 = !DILocation(line: 1027, column: 25, scope: !2321, atomGroup: 13, atomRank: 1)
!2326 = !DILocation(line: 1028, column: 12, scope: !2327, atomGroup: 14, atomRank: 1)
!2327 = distinct !DILexicalBlock(scope: !2328, file: !3, line: 1028, column: 9)
!2328 = distinct !DILexicalBlock(scope: !2321, file: !3, line: 1027, column: 29)
!2329 = !DILocation(line: 1029, column: 12, scope: !2330, atomGroup: 16, atomRank: 2)
!2330 = distinct !DILexicalBlock(scope: !2328, file: !3, line: 1029, column: 9)
!2331 = !DILocation(line: 1029, column: 12, scope: !2330, atomGroup: 16, atomRank: 1)
!2332 = !DILocation(line: 1029, column: 20, scope: !2333)
!2333 = distinct !DILexicalBlock(scope: !2330, file: !3, line: 1029, column: 19)
!2334 = !DILocation(line: 1029, column: 67, scope: !2333)
!2335 = !DILocation(line: 1029, column: 72, scope: !2333)
!2336 = !DILocation(line: 1029, column: 72, scope: !2333, atomGroup: 17, atomRank: 2)
!2337 = !DILocation(line: 1029, column: 72, scope: !2333, atomGroup: 17, atomRank: 1)
!2338 = !DILocation(line: 1029, column: 76, scope: !2333, atomGroup: 18, atomRank: 1)
!2339 = !DILocation(line: 1034, column: 21, scope: !2340, atomGroup: 19, atomRank: 1)
!2340 = distinct !DILexicalBlock(scope: !2341, file: !3, line: 1034, column: 9)
!2341 = distinct !DILexicalBlock(scope: !2321, file: !3, line: 1030, column: 10)
!2342 = !DILocation(line: 1034, column: 32, scope: !2340)
!2343 = !DILocation(line: 1034, column: 37, scope: !2340)
!2344 = !DILocation(line: 1034, column: 23, scope: !2340, atomGroup: 20, atomRank: 2)
!2345 = !DILocation(line: 1034, column: 21, scope: !2340, atomGroup: 20, atomRank: 1)
!2346 = !DILocation(line: 1034, column: 101, scope: !2347)
!2347 = distinct !DILexicalBlock(scope: !2348, file: !3, line: 1034, column: 87)
!2348 = distinct !DILexicalBlock(scope: !2340, file: !3, line: 1034, column: 42)
!2349 = !DILocation(line: 1034, column: 106, scope: !2347, atomGroup: 21, atomRank: 2)
!2350 = !DILocation(line: 1034, column: 120, scope: !2347, atomGroup: 21, atomRank: 1)
!2351 = !DILocation(line: 1034, column: 123, scope: !2347)
!2352 = !DILocation(line: 1034, column: 123, scope: !2347, atomGroup: 22, atomRank: 2)
!2353 = !DILocation(line: 1034, column: 120, scope: !2347, atomGroup: 22, atomRank: 1)
!2354 = !DILocation(line: 1034, column: 149, scope: !2347)
!2355 = !DILocation(line: 1035, column: 12, scope: !2356, atomGroup: 23, atomRank: 2)
!2356 = distinct !DILexicalBlock(scope: !2341, file: !3, line: 1035, column: 9)
!2357 = !DILocation(line: 1035, column: 18, scope: !2356, atomGroup: 23, atomRank: 1)
!2358 = !DILocation(line: 1035, column: 30, scope: !2356)
!2359 = !DILocation(line: 1035, column: 35, scope: !2356)
!2360 = !DILocation(line: 1035, column: 35, scope: !2356, atomGroup: 24, atomRank: 2)
!2361 = !DILocation(line: 1035, column: 18, scope: !2356, atomGroup: 24, atomRank: 1)
!2362 = !DILocation(line: 1039, column: 3, scope: !2294, atomGroup: 26, atomRank: 1)
!2363 = !DILocation(line: 1041, column: 5, scope: !2364)
!2364 = distinct !DILexicalBlock(scope: !2280, file: !3, line: 1041, column: 5)
!2365 = !DILocation(line: 1041, column: 24, scope: !2364, atomGroup: 27, atomRank: 2)
!2366 = !DILocation(line: 1041, column: 24, scope: !2364, atomGroup: 27, atomRank: 1)
!2367 = !DILocation(line: 1042, column: 8, scope: !2280, atomGroup: 29, atomRank: 2)
!2368 = !DILocation(line: 1042, column: 35, scope: !2280, atomGroup: 30, atomRank: 2)
!2369 = !DILocation(line: 1043, column: 8, scope: !2370, atomGroup: 31, atomRank: 2)
!2370 = distinct !DILexicalBlock(scope: !2280, file: !3, line: 1043, column: 5)
!2371 = !DILocation(line: 1043, column: 10, scope: !2370, atomGroup: 31, atomRank: 1)
!2372 = !DILocation(line: 1043, column: 15, scope: !2370, atomGroup: 32, atomRank: 3)
!2373 = !DILocation(line: 1043, column: 15, scope: !2370, atomGroup: 32, atomRank: 2)
!2374 = !DILocation(line: 1043, column: 34, scope: !2370, atomGroup: 33, atomRank: 2)
!2375 = !DILocation(line: 1043, column: 37, scope: !2370, atomGroup: 33, atomRank: 1)
!2376 = !DILocation(line: 1043, column: 43, scope: !2370)
!2377 = !DILocation(line: 1043, column: 51, scope: !2370)
!2378 = !DILocation(line: 1043, column: 40, scope: !2370, atomGroup: 34, atomRank: 2)
!2379 = !DILocation(line: 1043, column: 37, scope: !2370, atomGroup: 34, atomRank: 1)
!2380 = !DILocation(line: 1044, column: 32, scope: !2280)
!2381 = !DILocation(line: 1044, column: 10, scope: !2280, atomGroup: 36, atomRank: 3)
!2382 = !DILocation(line: 1044, column: 10, scope: !2280, atomGroup: 36, atomRank: 2)
!2383 = !DILocation(line: 1044, column: 55, scope: !2280)
!2384 = !DILocation(line: 1044, column: 44, scope: !2280, atomGroup: 37, atomRank: 3)
!2385 = !DILocation(line: 1044, column: 44, scope: !2280, atomGroup: 37, atomRank: 2)
!2386 = !DILocation(line: 1045, column: 6, scope: !2387, atomGroup: 38, atomRank: 2)
!2387 = distinct !DILexicalBlock(scope: !2280, file: !3, line: 1045, column: 5)
!2388 = !DILocation(line: 1045, column: 13, scope: !2387, atomGroup: 38, atomRank: 1)
!2389 = !DILocation(line: 1046, column: 8, scope: !2390, atomGroup: 42, atomRank: 2)
!2390 = distinct !DILexicalBlock(scope: !2280, file: !3, line: 1046, column: 5)
!2391 = !DILocation(line: 1046, column: 8, scope: !2390, atomGroup: 42, atomRank: 1)
!2392 = !DILocation(line: 1047, column: 8, scope: !2393, atomGroup: 44, atomRank: 2)
!2393 = distinct !DILexicalBlock(scope: !2280, file: !3, line: 1047, column: 5)
!2394 = !DILocation(line: 1047, column: 8, scope: !2393, atomGroup: 44, atomRank: 1)
!2395 = !DILocation(line: 1047, column: 19, scope: !2396)
!2396 = distinct !DILexicalBlock(scope: !2393, file: !3, line: 1047, column: 18)
!2397 = !DILocation(line: 1047, column: 57, scope: !2396, atomGroup: 45, atomRank: 1)
!2398 = !DILocation(line: 1049, column: 1, scope: !2280, atomGroup: 47, atomRank: 1)
!2399 = !DISubprogram(name: "Port_StoryCopyGenkiPose", scope: !3, file: !3, line: 1017, type: !2400, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2400 = !DISubroutineType(types: !2401)
!2401 = !{null, !542, !542}
!2402 = !DISubprogram(name: "Port_StorySbcHasContact", scope: !3, file: !3, line: 1034, type: !1414, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2403 = distinct !DISubprogram(name: "Port_StoryVisualObjectId", scope: !3, file: !3, line: 1053, type: !2404, scopeLine: 1053, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2406, keyInstructions: true)
!2404 = !DISubroutineType(types: !2405)
!2405 = !{!11, !11, !11}
!2406 = !{!2407, !2408, !2409, !2410}
!2407 = !DILocalVariable(name: "actor", arg: 1, scope: !2403, file: !3, line: 1053, type: !11)
!2408 = !DILocalVariable(name: "fallback", arg: 2, scope: !2403, file: !3, line: 1053, type: !11)
!2409 = !DILocalVariable(name: "owner", scope: !2403, file: !3, line: 1055, type: !11)
!2410 = !DILocalVariable(name: "c", scope: !2403, file: !3, line: 1055, type: !12)
!2411 = !DILocation(line: 0, scope: !2403)
!2412 = !DILocation(line: 1056, column: 5, scope: !2413)
!2413 = distinct !DILexicalBlock(scope: !2403, file: !3, line: 1056, column: 5)
!2414 = !DILocation(line: 1056, column: 24, scope: !2413, atomGroup: 1, atomRank: 2)
!2415 = !DILocation(line: 1056, column: 27, scope: !2413, atomGroup: 1, atomRank: 1)
!2416 = !DILocation(line: 1056, column: 36, scope: !2413)
!2417 = !DILocation(line: 1056, column: 34, scope: !2413, atomGroup: 2, atomRank: 2)
!2418 = !DILocation(line: 1056, column: 27, scope: !2413, atomGroup: 2, atomRank: 1)
!2419 = !DILocation(line: 1057, column: 8, scope: !2403)
!2420 = !DILocation(line: 1057, column: 25, scope: !2403, atomGroup: 5, atomRank: 2)
!2421 = !DILocation(line: 1057, column: 8, scope: !2403, atomGroup: 5, atomRank: 1)
!2422 = !DILocation(line: 1057, column: 47, scope: !2403)
!2423 = !DILocation(line: 1058, column: 10, scope: !2424, atomGroup: 6, atomRank: 2)
!2424 = distinct !DILexicalBlock(scope: !2403, file: !3, line: 1058, column: 5)
!2425 = !DILocation(line: 1058, column: 12, scope: !2424, atomGroup: 6, atomRank: 1)
!2426 = !DILocation(line: 1058, column: 17, scope: !2424, atomGroup: 7, atomRank: 3)
!2427 = !DILocation(line: 1058, column: 17, scope: !2424, atomGroup: 7, atomRank: 2)
!2428 = !DILocation(line: 1058, column: 36, scope: !2424, atomGroup: 8, atomRank: 2)
!2429 = !DILocation(line: 1058, column: 39, scope: !2424, atomGroup: 8, atomRank: 1)
!2430 = !DILocation(line: 1058, column: 45, scope: !2424)
!2431 = !DILocation(line: 1058, column: 53, scope: !2424)
!2432 = !DILocation(line: 1058, column: 42, scope: !2424, atomGroup: 9, atomRank: 2)
!2433 = !DILocation(line: 1058, column: 39, scope: !2424, atomGroup: 9, atomRank: 1)
!2434 = !DILocation(line: 1059, column: 20, scope: !2403)
!2435 = !DILocation(line: 1059, column: 20, scope: !2403, atomGroup: 11, atomRank: 2)
!2436 = !DILocation(line: 1059, column: 2, scope: !2403, atomGroup: 11, atomRank: 1)
!2437 = !DILocation(line: 1060, column: 1, scope: !2403, atomGroup: 12, atomRank: 1)
!2438 = distinct !DISubprogram(name: "Port_StorySbcHelperVisible", scope: !3, file: !3, line: 1064, type: !1414, scopeLine: 1064, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6, retainedNodes: !2439, keyInstructions: true)
!2439 = !{!2440, !2441, !2442}
!2440 = !DILocalVariable(name: "owner", scope: !2438, file: !3, line: 1065, type: !11)
!2441 = !DILocalVariable(name: "c", scope: !2438, file: !3, line: 1065, type: !12)
!2442 = !DILocalVariable(name: "p", scope: !2438, file: !3, line: 1065, type: !128)
!2443 = !DILocation(line: 1065, column: 53, scope: !2438, atomGroup: 1, atomRank: 2)
!2444 = !DILocation(line: 0, scope: !2438)
!2445 = !DILocation(line: 1066, column: 10, scope: !2446, atomGroup: 2, atomRank: 2)
!2446 = distinct !DILexicalBlock(scope: !2438, file: !3, line: 1066, column: 5)
!2447 = !DILocation(line: 1066, column: 12, scope: !2446, atomGroup: 2, atomRank: 1)
!2448 = !DILocation(line: 1066, column: 18, scope: !2446, atomGroup: 3, atomRank: 3)
!2449 = !DILocation(line: 1066, column: 18, scope: !2446, atomGroup: 3, atomRank: 2)
!2450 = !DILocation(line: 1066, column: 17, scope: !2446, atomGroup: 4, atomRank: 2)
!2451 = !DILocation(line: 1066, column: 37, scope: !2446, atomGroup: 4, atomRank: 1)
!2452 = !DILocation(line: 1066, column: 43, scope: !2446)
!2453 = !DILocation(line: 1066, column: 51, scope: !2446)
!2454 = !DILocation(line: 1066, column: 40, scope: !2446, atomGroup: 5, atomRank: 2)
!2455 = !DILocation(line: 1066, column: 37, scope: !2446, atomGroup: 5, atomRank: 1)
!2456 = !DILocation(line: 1067, column: 26, scope: !2438)
!2457 = !DILocation(line: 1067, column: 4, scope: !2438, atomGroup: 7, atomRank: 3)
!2458 = !DILocation(line: 1067, column: 4, scope: !2438, atomGroup: 7, atomRank: 2)
!2459 = !DILocation(line: 1067, column: 40, scope: !2438, atomGroup: 9, atomRank: 2)
!2460 = !DILocation(line: 1067, column: 41, scope: !2438, atomGroup: 9, atomRank: 1)
!2461 = !DILocation(line: 1067, column: 47, scope: !2438)
!2462 = !DILocation(line: 1067, column: 52, scope: !2438)
!2463 = !DILocation(line: 1067, column: 52, scope: !2438, atomGroup: 10, atomRank: 2)
!2464 = !DILocation(line: 1067, column: 55, scope: !2438, atomGroup: 10, atomRank: 1)
!2465 = !DILocation(line: 1067, column: 60, scope: !2438)
!2466 = !DILocation(line: 1067, column: 65, scope: !2438)
!2467 = !DILocation(line: 1067, column: 57, scope: !2438, atomGroup: 11, atomRank: 2)
!2468 = !DILocation(line: 1067, column: 69, scope: !2438, atomGroup: 11, atomRank: 1)
!2469 = !DILocation(line: 1067, column: 79, scope: !2438)
!2470 = !DILocation(line: 1067, column: 84, scope: !2438)
!2471 = !DILocation(line: 1067, column: 69, scope: !2438, atomGroup: 8, atomRank: 2)
!2472 = !DILocation(line: 1068, column: 1, scope: !2438, atomGroup: 12, atomRank: 1)
!2473 = !DISubprogram(name: "BtlChar_Vibrate", scope: !3, file: !3, line: 55, type: !384, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2474 = !DISubprogram(name: "BtlChange_RequestObject", scope: !3, file: !3, line: 741, type: !2475, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2475 = !DISubroutineType(types: !2476)
!2476 = !{null, !9, !9, !9, !9, !9}
!2477 = !DISubprogram(name: "BtlChange_IsLoadedFor", scope: !3, file: !3, line: 742, type: !338, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2478 = !DISubprogram(name: "BtlChange_SetReady", scope: !3, file: !3, line: 743, type: !1752, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)
!2479 = !DISubprogram(name: "BtlChange_SetDone", scope: !3, file: !3, line: 744, type: !1752, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)
